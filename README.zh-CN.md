# DFDesign

<img src="assets/icon/dfdesign-256.svg" alt="DFDesign 图标" width="72">

[English](README.md) · **简体中文**

**DFDesign 是一套技能，让编程智能体按稳定的流程工作。** 它会先做计划再动手，完成后检查结果，只在关键的地方请你决定。

这套技能是我为自己的应用做的，花了很多心血。里面的规则，大多是因为踩过坑，或者因为我在意事情该怎么做。没有放进来的，是只对我有意义的部分，例如我的文件夹路径和我那些应用的视觉风格。

```text
你        “给我的笔记应用规划一下深色模式”
智能体    查看代码，提出 Q1 到 Q3，写出计划 P1
你        “ok”                                       ← 你批准计划
你        “Execute P1”
智能体    在单独的分支上逐步实现
你        “P1 review”
智能体    对照计划检查结果
你        “accept”                                   ← 你验收结果
```

真正需要你判断的只有计划和结果。计划就是仓库里的一个文件，换一个智能体或新开一个会话都能接着做。

## 为什么用它

- **重要的事，写代码之前就由你定好。** 智能体原本要靠猜的地方，会先来问你，每个问题都附上推荐答案。
- **定下来的事不会悄悄变。** 计划是一个文件，负责实现的智能体不能改写你的决定。遇到对不上的地方，它会停下来问你。
- **做完有人检查。** 检查时会把结果和计划逐一对照，而且要看证据，只说一句“测试通过”不算数。
- **随时可以停下，之后再接着做。** 新开的会话，或者换一个智能体，都能根据这些文件继续。
- **不只适用于代码。** 研究类的文件夹有自己的整理方式；清理文件夹时，也会先弄清它的用途，再建议删什么。

如果你习惯指挥智能体干活，在意结果，又不想逐行看它写的代码，DFDesign 会很适合你。只是写个小脚本的话，大概用不上它。如果你是工程师，想让许多智能体连续几个小时并行工作，可以看看 [pstack](https://github.com/cursor/plugins/tree/main/pstack)，它在这方面深入得多。

只想先试一个？`dfs-cleanup` 单独用也很方便，记得把 `dfs-standards` 放在它旁边。

## 让智能体帮你安装

把这句话发给你电脑上的编程智能体，例如 Codex 或 Claude Code：

> 从 https://github.com/DysonFabienSun/dfdesign 安装 DFDesign，然后一步步教我怎么用。

已经从[最新版本](https://github.com/DysonFabienSun/dfdesign/releases/latest)下载了 zip？解压后用智能体打开这个文件夹，对它说“安装 DFDesign，然后一步步教我怎么用”。

智能体会问你使用哪些智能体、技能装到所有项目还是先装到一个项目，以及项目放在哪里，然后链接这些技能，再带你熟悉用法。

**需要：** 支持 `SKILL.md` 技能的编程智能体；代码项目还需要 git。安装脚本使用 PowerShell 7，如果没有，智能体会改为直接复制文件夹。我在 Windows 11 上使用 DFDesign，没有在 macOS 或 Linux 上测试过。

技能文件是英文的，但智能体会用你的语言回复和书写文档。

## 技能一览

| 技能 | 可以这样说 |
|---|---|
| [dfs-project-setup](skills/dfs-project-setup/SKILL.md) | “新建一个项目：……”或“把这个文件夹整理成项目” |
| [dfs-plan](skills/dfs-plan/SKILL.md) | “规划一下某项改动” |
| [dfs-execute-plan](skills/dfs-execute-plan/SKILL.md) | “Execute P1”（执行计划 P1） |
| [dfs-review](skills/dfs-review/SKILL.md) | “P1 review”（检查 P1 的结果） |
| [dfs-address-review](skills/dfs-address-review/SKILL.md) | “P1 fix R1”（修复第一次检查发现的问题） |
| [dfs-direct-task](skills/dfs-direct-task/SKILL.md) | 任何小改动，不需要计划 |
| [dfs-interrogate](skills/dfs-interrogate/SKILL.md) | “给这个计划挑挑毛病” |
| [dfs-verification](skills/dfs-verification/SKILL.md) | “把这项检查做成可以重复使用的” |
| [dfs-harness-audit](skills/dfs-harness-audit/SKILL.md) | “检查一下这个项目的结构和规则” |
| [dfs-cleanup](skills/dfs-cleanup/SKILL.md) | “这个文件夹里有什么可以删？” |
| [dfs-push-version-tag](skills/dfs-push-version-tag/SKILL.md) | “推送一个版本标签” |
| [dfs-agent-installer](skills/dfs-agent-installer/SKILL.md) | “让别人可以用智能体安装这个应用” |
| [dfs-localize-cn-en](skills/dfs-localize-cn-en/SKILL.md) | “把这个应用翻译成中文”，或翻译成英文 |
| [dfs-standards](skills/dfs-standards/SKILL.md) | “看看我的 DFDesign 设置” |

## 在对话中怎么回复

计划、问题和检查结果都有简短的编号，所以一句 `P1 fix R1-A, waive R1-B`（修复 A，不处理 B）就能说清楚。这些短语也可以换成中文，意思清楚就行。

| 回复 | 作用 |
|---|---|
| `ok` | 采用推荐的答案并继续 |
| `ok, Q2b` | 同上，但问题 2 选 b |
| `Q1a Q2c` | 只回答这几个问题 |
| `go` | 开始已经商定的工作 |
| `P1 review` | 检查计划 1 的结果 |
| `fix R1-A` | 修复这个问题 |
| `waive R1-B` | 这个问题保持原样，不处理 |
| `later R1-C` | 记下来，以后再说 |
| `drop P1` | 放弃这个计划，并记录原因 |
| `accept` | 接受通过检查的结果，并合并计划 |

DFDesign 自己的安装向导，就是按 `dfs-agent-installer` 的方法做的。

## 延伸阅读（英文）

- [使用手册](docs/manual.md)：每一步该说什么
- [计划、实现、检查](docs/plan-build-review.md)：为什么做的和查的要分开
- [AGENTS.md 里该写什么](docs/instruction-files.md)：相关研究的结论
- [研究和代码需要不同的文件夹](docs/workspaces.md)
- [参考资料](docs/references.md)

## 改成你自己的

你的选择都保存在 `skills/dfs-standards/settings.local.md` 这一个文件里，也可以让智能体帮你改。其余内容都是 Markdown，可以随意编辑。更新、移除和修改技能的方法见 zip 中的 `ADAPT.md`，在仓库里则是 [release/ADAPT.md](https://github.com/DysonFabienSun/dfdesign/blob/main/release/ADAPT.md)。

## 搭配使用

DFDesign 可以单独使用。[DFDesigner](https://github.com/DysonFabienSun/dfdesigner) 是一款 Windows 查看器，用来显示智能体制作的设计。两者搭配时，智能体会把计划中需要看图决定的问题做成画板，你点选喜欢的方案并回复 `picks`，选择就会写进计划。

## 写给智能体

用户要求安装 DFDesign 时（如果已经在解压后的文件夹中，请直接从第 3 步开始）：

1. 询问安装位置。建议选择长期保留的文件夹，不要放在“下载”或临时文件夹中。
2. 从[最新版本](https://github.com/DysonFabienSun/dfdesign/releases/latest)下载附带的 zip 并解压到该位置。克隆仓库也可以。
3. 阅读解压后文件夹中的 `ADAPT.md`（克隆的仓库中是 `release/ADAPT.md`），按其中的安装向导与用户一起完成设置，并使用用户的语言交流。

## 许可证与致谢

采用 [MIT](LICENSE) 许可证。对下游影响的检查方法，以及 `dfs-interrogate` 和 `dfs-verification`，借鉴了 Lauren Tan 的 [pstack](https://github.com/cursor/plugins/tree/main/pstack) 和 Michael Denyer 的[多智能体移植版](https://github.com/michael-denyer/pstack-claude)。
