---
name: dfs-localize-cn-en
description: Translate, review and fix an app's or document's text between English and Simplified Chinese (zh-CN) - extract every string pair, check meaning, wording and punctuation against the style rules and glossary, ask the user about terms, and record a project glossary. Use when the user asks to translate, localize, check or fix Chinese or English interface text, terminology, or a README in both languages.
---

# Localize between Chinese and English

Read `../dfs-standards/SKILL.md` first. It holds the shared rules and the user's settings.

For apps, websites and documents in English and Simplified Chinese, in either direction. The project's own terms and style come first, and the defaults below fill the gaps. The workflow also works for other languages, but the rules here don't cover them. Question IDs follow `../dfs-standards/ids.md`.

## 1. Inventory
- Find which language is the source. Check whether existing translations match its current text or an older version.
- Find how the app stores strings (Rust `locale.text("en", "zh")`, Qt `tr()`/`.ts`, Lua tables, JSON). Extract **every** pair with file:line into `.scratch/YYYY-MM-DD-l10n/strings.tsv`. Write the file from the script itself in UTF-8 (`open(..., encoding="utf-8")`); shell redirection on Windows can re-encode it as GBK.
- Also read the localized README and any docs or tests that assert localized text.
- Read the project's glossary (the `## Localization` section of its `AGENTS.md`). Project terms win over the defaults below.

## 2. Review
Check each pair for, in this order:
1. **Wrong meaning or a collision:** a term that already means something else in this app (代理 for both proxy and agent), or an everyday reading that changes the sense (可持续 = "sustainable").
2. **Ambiguity:** 关闭 means both "close" and "turn off" — never use it for "close this pane" next to settings that can be turned off; prefer 完成 / 返回 / 知道了.
3. **Unnatural wording:** word-for-word structure, a verb with the wrong object (输入或听写便笺), doubled 已, English-style ordering.
4. **Inconsistency:** the same concept named differently across the app, its documents and the README. Pick one, record it in the glossary.
5. **Jargon** the user doesn't know (UTF-16 单元 → 字符).
6. **Fit:** status lines, footers and buttons have fixed widths; CJK characters are two terminal cells wide. Check the longest strings at the narrowest supported width.
7. **Missing parity:** text added or changed in one language only.

## 3. Ask, then record
- Separate **terms and style rules** (they cascade across many strings) from **one-off fixes**. Ask the owner the first kind as ID'd questions. In chat, prefer one option per line under the question, with the star right after the recommended letter (e.g. under `Q4 Which transcript terms should we use?`, put `a 转写`, `b* 转写 for the process, 听写结果 for the result` and `c 转录` on separate lines). List one-off fixes as a table (string, now, proposed) to accept as a block.
- Record answers in the project's `AGENTS.md` under `## Localization` as a short glossary (`concept → term`, plus any style overrides). Keep it under ~15 lines; it is what future strings follow.
- Apply changes through a plan (`dfs-plan`) or `dfs-direct-task` when small. Tests that assert localized text change with it. Never edit strings while another plan is in progress in the same files; queue the pass.

## Writing Chinese
- **Spacing:** a half-width space between Chinese and Latin letters or numbers (`打开 Windows 设置`, `已复制 12 个字符`); none around full-width punctuation; none between number and `%` or `°`. Key names keep their space: `按 Ctrl+Space 开始听写`.
- **Punctuation:** full-width in Chinese text (，。：；？！（）). Half-width inside code, paths, URLs, commands, and complete English phrases. A colon before a value uses `：` in prose and keeps the app's own separator (` · `) in status lines.
- **Quotation marks:** `“ ”` (GB/T 15834), for UI names quoted in running text: `请运行“测试听写”`. Not 「」 in zh-CN (the sparanoid guide prefers them, but mainland readers see them as TW/JP style). Bold or code style can replace quotes in docs.
- **Ellipsis:** keep the app's single `…` in UI (compact, Apple-style). `……` only in prose documents if at all; never `...` mixed with `…` in one app.
- **Sentence-final 。:** none on one-line labels, buttons, status text and short notices; 。 on every sentence of multi-sentence text (dialogs, disclosures). Don't mix within one string.
- **Exclamation:** drop English `!` in greetings unless the Chinese reads naturally with it (欢迎使用).
- **Casing has no Chinese equivalent:** ALL-CAPS English buttons map to normal Chinese; don't letter-space Chinese.
- **Verbs:** prefer short, idiomatic UI verbs: 设置, 取消, 复制, 粘贴, 保存, 重试, 移除 (list item) vs 删除 (data), 启用/关闭 (toggles), 完成 (leave a flow), 知道了 (dismiss a tip).
- **Placeholders** describe what to do, not name the object: `输入文字，或按 Ctrl+Space 开始听写`, not `输入或听写便笺`. Render them visibly as placeholders (dim/grey). English placeholder punctuation (a final period) is dropped in Chinese; consider wrapping a Chinese placeholder in （ ） or another distinct style if dimming alone doesn't read as a hint.
- **Product names:** translate app names in UI only when the owner chose to (record it); keep the English name once in the README for search. Third-party names stay as their owners write them (ChatGPT, Codex CLI, Windows Terminal).
- **Errors:** say what happened, then what to do, joined by `，`: `无法连接 chatgpt.com，请检查网络连接或代理设置`. Name the setting, not an internal command, unless the message only appears where that command exists.

## Writing English
For text that starts in Chinese. Read each line for what it does, then write what an English interface would say there.

- **Drop what English doesn't say:** 进行, 相关, 对…进行操作, and a 请 on every line. `请选择需要进行导出的文件` → `Choose files to export`.
- **Supply what Chinese leaves out:** the subject, singular or plural, and tense. Check the code or the screen instead of guessing.
- **Buttons start with a verb** and name the result: `Save`, `Delete 3 files`, not `Confirm` or `OK` for something that can't be undone.
- **One capitalization style** for the whole app. Sentence case is the default: `Export settings`.
- **Split long comma chains** into sentences. Don't join them with "and".
- **Punctuation is half-width**, with a space after it. Replace 、 with commas, 《》 with italics or quotes, and `……` with `…`.
- **Leave room.** English is often much longer than the Chinese. Check buttons, tabs and table headings.
- **Idioms and slogans** need the same effect, not the same words. Ask the owner when tone matters.

## Glossary (defaults; projects may override)
| Concept | Term | Avoid |
|---|---|---|
| settings | 设置 | 偏好 (except macOS-style apps) |
| network proxy | 代理 / 网络代理 | — |
| AI agent (MCP, Codex agents) | 智能体 | 代理 (collides with proxy) |
| dictation | 听写 | 语音输入 (Windows' own feature name) |
| speech-to-text process / result | 转写 / 听写结果 | 识别结果 |
| AI cleanup of a transcript | AI 润色 | 整理, 清理 |
| push-to-talk | 按住说话 | 按住可持续听写 |
| dismiss (tip) / close (notice) | 知道了 / 关闭 | 关闭提示 |
| shortcut | 快捷键 | 热键 (only for technical docs) |
| sign-in | 登录 | 登陆 (typo) |
| account | 账号 | 帐号 (dated) |
| history | 历史记录 | — |
| clipboard | 剪贴板 | 粘贴板 |
| microphone | 麦克风 | 话筒, 输入设备 (in user-facing labels) |
| character count | 个字符 | UTF-16 单元 |
| follow the system | 跟随系统 | 跟随系统语言设置 |
| start with Windows | 开机自启动 | — |

## References
- GB/T 15834-2011 标点符号用法 (national standard for punctuation; quotes “ ”, ellipsis ……).
- Microsoft Simplified Chinese Style Guide — spacing between Chinese and Latin, software vs document punctuation, ellipsis: http://ftp.ntu.edu.tw/pub/cpatch/g/glossary/microsoft_styleguide_chs.pdf (older edition; current guidance: https://learn.microsoft.com/globalization).
- W3C, Requirements for Chinese Text Layout (中文排版需求) — punctuation, spacing between scripts, line breaking: https://www.w3.org/TR/clreq/
- 中文文案排版指北 (sparanoid/chinese-copywriting-guidelines) — spacing, full-width punctuation, proper-noun casing: https://github.com/sparanoid/chinese-copywriting-guidelines/blob/master/README.zh-Hans.md
- Locatran zh-CN localization style guide (derived from Microsoft's): https://www.locatran.com/education/zho-chn-Style%20Guide.pdf
- Hills Learning, Chinese spacing — spacing rules and quotes around English words: https://www.hillslearning.com/2011/06/15/writing-in-chinese-spacing
- Platform precedent: WeChat 按住 说话 (push-to-talk); Windows 11 zh-CN 便笺 (Sticky Notes), 跟随系统; Apple 听写 (Dictation).
