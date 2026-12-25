# Links the dfs- skills into an agent skill folder.
#   pwsh -File scripts/install-skills.ps1 -Target <skills folder> [-Remove]
# Safe to run again. Anything already at a target that isn't a link to this folder is left alone and reported.
# -Remove takes away only the links that point to this folder. Exit code 1 means something was skipped.
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string[]] $Target,
    [switch] $Remove
)
$ErrorActionPreference = 'Stop'
$source = Join-Path (Split-Path -Parent $PSScriptRoot) 'skills'
$skipped = 0

foreach ($folder in $Target) {
    $folder = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($folder)
    Write-Host "Skills folder: $folder"
    if (-not $Remove) { New-Item -ItemType Directory -Force -Path $folder | Out-Null }
    foreach ($skill in Get-ChildItem -LiteralPath $source -Directory) {
        $link = Join-Path $folder $skill.Name
        $item = Get-Item -LiteralPath $link -Force -ErrorAction Ignore
        $ours = $item -and $item.LinkType -and
            ("$($item.Target)".TrimEnd('\', '/') -eq $skill.FullName.TrimEnd('\', '/'))
        if ($Remove) {
            if ($ours) { $item.Delete(); Write-Host "  removed $($skill.Name)" }
            elseif ($item) { Write-Host "  kept    $($skill.Name) (not a link to this folder)" }
        } elseif ($ours) {
            Write-Host "  ok      $($skill.Name)"
        } elseif ($item) {
            Write-Warning "skipped $($skill.Name): $link already exists and isn't a link to this folder"
            $skipped++
        } else {
            # Junctions need no administrator rights on Windows.
            New-Item -ItemType ($IsWindows ? 'Junction' : 'SymbolicLink') -Path $link -Target $skill.FullName | Out-Null
            Write-Host "  linked  $($skill.Name)"
        }
    }
}
exit ($skipped ? 1 : 0)
