# 💤 LazyVim

A starter template for [LazyVim](https://github.com/LazyVim/LazyVim).
Refer to the [documentation](https://lazyvim.github.io/installation) to get started.

## Markdown 预览

在 Markdown 文件里按 `<leader>cp`，或运行 `:MarkdownPreview`，打开独立 macOS WebView。
使用系统 WKWebView，保留 markdown-preview.nvim 的实时刷新，不调用默认浏览器。
`Cmd+C` 复制，`Cmd+R` 刷新，`Cmd+Q` 退出。

源码在 `scripts/markdown-webview/`；启动脚本是 `scripts/markdown-webview.sh`。
首次启动会使用 Xcode Command Line Tools 的 Swift 编译器编译，后续复用缓存。
更新源码后自动重新编译。缓存默认在 `~/.cache/nvim/markdown-webview/`，
也可以通过 `MARKDOWN_WEBVIEW_CACHE_DIR` 指定位置。

终端内的 `image.nvim` 仍启用。SVG（包括远程徽章）先经 `rsvg-convert`
转为缓存 PNG，绕过 ImageMagick SVG 字体解析错误；实现见 `lua/config/image_svg.lua`。
需要 `rsvg-convert`（由 librsvg 提供），本机已安装。

## AI 编程

Avante 的原生依赖按当前插件源码构建，单独允许最多 30 分钟；首次构建较慢，后续复用 Cargo 缓存。
若更新时构建失败，可运行 `:Lazy build avante.nvim` 重试。此设置不改变 Lazy 的 Git 操作时限。

- Avante 负责对话与 agent 工具，默认使用 ChatGPT 订阅。首次使用运行 `:Avante chatgpt login`。
  模型使用插件默认值，可按 `<leader>a?` 切换。当前版本的订阅模型列表内置于插件，
  不会随登录按账户筛选，实际可用性以请求结果为准。
  `<leader>aa` 打开，`<leader>as` 停止请求。
- Cursor ACP 的定义保留，但不作为默认 provider；需要时手动运行 `:AvanteSwitchProvider cursor`。
- 原生 Copilot LSP 负责行内补全。在插入模式按 `Ctrl+L` 接受建议。Tab / Shift+Tab 用于 Blink 补全菜单与 snippet。
- Sidekick NES 使用同一个 Copilot LSP。退出插入模式或在普通模式修改文本时会自动请求建议，也可以运行
  `:Sidekick nes update` 手动请求。出现建议后，按 `<leader>aN` 跳到建议位置或应用建议。
- 如需登录，在 Copilot LSP 已附加的文件中运行 `:LspCopilotSignIn`。
  若将 Avante 切回 Copilot 后端，使用 `:Avante copilot login` 单独授权。

其它插件的选择：

| 插件 | 更适合的工作流 |
| --- | --- |
| [CodeCompanion](https://github.com/olimorris/codecompanion.nvim) | Neovim 聊天、行内修改、ACP agent 与多模型接入 |
| [Sidekick](https://github.com/folke/sidekick.nvim) | agent CLI 集成，以及可选的 Copilot Next Edit Suggestions |
| [opencode.nvim](https://github.com/nickjvandyke/opencode.nvim) | 围绕 OpenCode TUI/API 工作 |

目前保留 Avante，没有同时安装第二套 agent 聊天插件。
