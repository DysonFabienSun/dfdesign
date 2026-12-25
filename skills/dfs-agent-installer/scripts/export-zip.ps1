# Stages a project's shipped files, scans them for personal data, and zips them when the scan is clean.
#   pwsh export-zip.ps1 -Project <folder> [-OutDir <folder>] [-NoZip] [-AllowDirty] [-AcceptFindings]
# Reads release/release.json (see ../reference/release.example.json). Needs PowerShell 7 and git.
# -NoZip stops after the scan, for projects delivered another way. Exit code 1 means there are findings.
param(
    [string] $Project = $PWD.Path,
    [string] $OutDir,
    [switch] $AllowDirty,
    [switch] $AcceptFindings,
    [switch] $NoZip
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$Project = (Resolve-Path -LiteralPath $Project).Path
$manifestPath = Join-Path $Project 'release/release.json'
if (-not (Test-Path -LiteralPath $manifestPath)) { throw "No release/release.json in $Project." }
$manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json

function Invoke-Git([string] $Repo, [string[]] $GitArgs) {
    $output = & git -C $Repo -c core.quotepath=off @GitArgs
    if ($LASTEXITCODE -ne 0) { throw "git $($GitArgs -join ' ') failed in $Repo." }
    $output
}

function Test-Included([string] $File, [string[]] $Include, [string[]] $Exclude) {
    $match = { param($prefix) $File -eq $prefix -or ($prefix.EndsWith('/') -and $File.StartsWith($prefix)) }
    (@($Include | Where-Object { & $match $_ }).Count -gt 0) -and (@($Exclude | Where-Object { & $match $_ }).Count -eq 0)
}

# --- select files ---
$include = @($manifest.include)
$exclude = @($manifest.PSObject.Properties['exclude'] ? $manifest.exclude : @())
$tracked = (Invoke-Git $Project @('ls-files', '-z')) -join '' -split "`0" | Where-Object { $_ }
$files = @($tracked | Where-Object { Test-Included $_ $include $exclude })
if (-not $files) { throw 'The include list matched no tracked files.' }

# The wizard and start files ship too, so they have to be committed as well, not just present.
$wizard = @($manifest.adapt) + @($manifest.PSObject.Properties['agentStart'] ? $manifest.agentStart : @())
$dirty = @(Invoke-Git $Project (@('status', '--porcelain', '--untracked-files=all', '--') + $wizard + $files) |
    ForEach-Object { $_.Substring(3) })
if ($dirty -and -not $AllowDirty) {
    throw "Uncommitted changes in included files (commit them or pass -AllowDirty):`n  $($dirty -join "`n  ")"
}

$commit = (Invoke-Git $Project @('rev-parse', '--short', 'HEAD')) | Select-Object -First 1
$version = $manifest.PSObject.Properties['version'] ? $manifest.version :
    (Get-Content -LiteralPath (Join-Path $Project 'package.json') -Raw | ConvertFrom-Json).version
if ($version -notmatch '^\d+\.\d+\.\d+$') { throw "Version '$version' is not MAJOR.MINOR.PATCH." }
$stageName = '{0}-{1}{2}' -f $manifest.name, $version, ($dirty ? '-dirty' : '')
if (-not $OutDir) { $OutDir = Join-Path $Project ('.scratch/{0:yyyy-MM-dd}-release' -f (Get-Date)) }
$stage = Join-Path $OutDir $stageName
if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
[void] (New-Item -ItemType Directory -Force -Path $stage)

foreach ($file in $files) {
    $target = Join-Path $stage $file
    [void] (New-Item -ItemType Directory -Force -Path (Split-Path $target))
    Copy-Item -LiteralPath (Join-Path $Project $file) -Destination $target
}
Copy-Item -LiteralPath (Join-Path $Project $manifest.adapt) -Destination (Join-Path $stage 'ADAPT.md')
# Agents load AGENTS.md or CLAUDE.md from the folder they open, so "install <app>" starts the wizard.
if ($manifest.PSObject.Properties['agentStart']) {
    Copy-Item -LiteralPath (Join-Path $Project $manifest.agentStart) -Destination (Join-Path $stage 'AGENTS.md')
    Set-Content -LiteralPath (Join-Path $stage 'CLAUDE.md') -Value '@AGENTS.md'
}

# --- bundles: other repos at a pinned ref, and verified binaries ---
$bundleLines = @()
foreach ($bundle in @($manifest.PSObject.Properties['bundles'] ? $manifest.bundles : @())) {
    $dir = Join-Path $stage $bundle.dir
    [void] (New-Item -ItemType Directory -Force -Path $dir)
    if ($bundle.PSObject.Properties['source']) {
        $tar = Join-Path $OutDir "$($bundle.dir)-source.tar"
        Invoke-Git $bundle.source.repo @('archive', '--format=tar', '-o', $tar, $bundle.source.ref) | Out-Null
        $sourceDir = Join-Path $dir 'source'
        [void] (New-Item -ItemType Directory -Force -Path $sourceDir)
        # Git Bash's tar reads a drive letter as a remote host, so name the Windows one.
        & ($IsWindows ? "$env:SystemRoot\System32\tar.exe" : 'tar') -xf $tar -C $sourceDir
        if ($LASTEXITCODE -ne 0) { throw "Could not extract $tar." }
        Remove-Item -LiteralPath $tar
        $bundleLines += "$($bundle.dir) source: $($bundle.source.ref)"
    }
    $sums = @()
    foreach ($item in @($bundle.PSObject.Properties['files'] ? $bundle.files : @())) {
        $name = Split-Path $item.path -Leaf
        $hash = (Get-FileHash -LiteralPath $item.path -Algorithm SHA256).Hash
        if ($item.PSObject.Properties['sha256'] -and $hash -ne $item.sha256.ToUpperInvariant()) {
            throw "SHA-256 mismatch for $($item.path): expected $($item.sha256), got $hash."
        }
        Copy-Item -LiteralPath $item.path -Destination (Join-Path $dir $name)
        $sums += "$hash  $name"
        if ($name -match '\.(exe|dll)$') {
            $label = $bundle.PSObject.Properties['version'] ? " $($bundle.version)" : ''
            $bundleLines += "$($bundle.dir)$label $name sha256: $hash"
        }
    }
    if ($sums) { Set-Content -LiteralPath (Join-Path $dir 'SHA256.txt') -Value $sums }
}

Set-Content -LiteralPath (Join-Path $stage 'RELEASE.txt') -Value (@(
    "$($manifest.name) $version",
    "commit: $commit$($dirty ? ' (with uncommitted changes)' : '')",
    "built: $(Get-Date -Format 'yyyy-MM-dd')"
) + $bundleLines)

# --- personal-data scan ---
# Identity always counts as unexpected. Personal paths are expected only in files ADAPT.md lists.
# Names in publicNames are ones the owner chose to publish (for example the licence holder).
$publicNames = @($manifest.PSObject.Properties['publicNames'] ? $manifest.publicNames : @())
$identity = @((git -C $Project config user.name), (git -C $Project config user.email), [Environment]::UserName) +
    @($manifest.PSObject.Properties['identity'] ? $manifest.identity : @()) |
    Where-Object { $_ -and $publicNames -notcontains $_ } | Sort-Object -Unique
$patterns = @($identity | ForEach-Object { @{ Kind = 'identity'; Regex = [regex]::Escape($_) } }) +
    @{ Kind = 'path'; Regex = [regex]::Escape($HOME).Replace('\\', '[\\/]') } +
    @(@($manifest.PSObject.Properties['personalPatterns'] ? $manifest.personalPatterns : @()) |
        ForEach-Object { @{ Kind = 'path'; Regex = $_ } })
$expected = @($manifest.PSObject.Properties['expected'] ? $manifest.expected : @())
$findings = @()
foreach ($item in Get-ChildItem -LiteralPath $stage -Recurse -File) {
    $relative = [IO.Path]::GetRelativePath($stage, $item.FullName).Replace('\', '/')
    $bytes = [IO.File]::ReadAllBytes($item.FullName)
    if ($bytes.Length -gt 4MB -or [Array]::IndexOf($bytes, [byte] 0) -ge 0) { continue }
    $lines = [Text.Encoding]::UTF8.GetString($bytes) -split "`n"
    for ($i = 0; $i -lt $lines.Count; $i++) {
        foreach ($pattern in $patterns) {
            if ($lines[$i] -match "(?i)$($pattern.Regex)") {
                $ok = $pattern.Kind -eq 'path' -and $expected -contains $relative
                $findings += [pscustomobject]@{
                    Status = $ok ? 'expected' : 'UNEXPECTED'; Kind = $pattern.Kind
                    Where = "${relative}:$($i + 1)"; Text = $lines[$i].Trim().Substring(0, [Math]::Min(100, $lines[$i].Trim().Length))
                }
                break  # one finding per line
            }
        }
    }
}
$findings | Sort-Object Status, Where | Format-Table -AutoSize -Wrap | Out-String -Width 220 | Write-Host
$unexpected = @($findings | Where-Object Status -eq 'UNEXPECTED')

$fileCount = @(Get-ChildItem -LiteralPath $stage -Recurse -File).Count
Write-Host "Staged $fileCount files in $stage"
if ($unexpected -and -not $AcceptFindings) {
    Write-Host "$($unexpected.Count) unexpected finding(s). Fix them, list the file in 'expected' (paths only), or rerun with -AcceptFindings. No zip written."
    exit 1
}
if ($NoZip) { exit 0 }
$zip = "$stage.zip"
if (Test-Path -LiteralPath $zip) { Remove-Item -LiteralPath $zip }
Compress-Archive -Path $stage -DestinationPath $zip
Write-Host ("Wrote {0} ({1:N1} MB)" -f $zip, ((Get-Item -LiteralPath $zip).Length / 1MB))
