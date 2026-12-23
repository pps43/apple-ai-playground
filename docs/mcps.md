# 适用于 Apple 开发的 MCP 服务器

推荐起步组合：

1. **Apple 官方 Xcode MCP（`xcrun mcpbridge`）**：用于在已打开的 Xcode 工程中执行操作。
2. **MobileBuildMCP**：用于 CLI/MCP 构建、测试与模拟器自动化。
3. **Sosumi**：用于实时以 Markdown 格式查询 Apple API 文档、HIG 与 WWDC 字幕。

仓库已预置配置文件：[`.mcp.json`](../.mcp.json) 与 [`.vscode/mcp.json`](../.vscode/mcp.json)。

---

## 1. Apple 官方 Xcode MCP（`xcrun mcpbridge`）

- **环境要求：** Xcode 26.3+（本地已在 Xcode 27.1 验证）。
- **在 Xcode 中启用：** 打开项目后，前往 **Settings → Intelligence → Model Context Protocol → Allow External Agents to Use Xcode Tools**。
- **内置配套工具（Xcode 27.1）：**
  - `xcrun mcpbridge` — 面向外部智能体的 STDIO MCP 桥接工具。
  - `xcrun mcp-server` — 管理/打开工作区及可选无头模式（`xcrun mcp-server status`）。
  - `xcrun lldb-mcp` — LLDB MCP 集成。
  - `xcrun agent skills export` — 将 Xcode 内置技能导出到本地目录。

### 配置命令

```bash
# Claude Code
claude mcp add --transport stdio xcode -- xcrun mcpbridge

# Codex
codex mcp add xcode -- xcrun mcpbridge
```

使用 `claude mcp list` 或 `codex mcp list` 验证配置。

参考资料：
- [Giving external agents access to Xcode](https://developer.apple.com/documentation/xcode/giving-external-agents-access-to-xcode)
- [Extending and customizing agents](https://developer.apple.com/documentation/xcode/extending-and-customizing-agents)
- [Xcode 26.3 Release Notes](https://developer.apple.com/documentation/xcode-release-notes/xcode-26_3-release-notes)

---

## 2. MobileBuildMCP（原 XcodeBuildMCP）

- **仓库：** [getsentry/MobileBuildMCP](https://github.com/getsentry/MobileBuildMCP)
- **Star 与活跃度（2026 年 12 月）：** 6,685 stars；持续活跃维护。
- **用途：** 提供用于 iOS/macOS 构建、测试、模拟器及常用工作流的 MCP 服务与 CLI。
- **环境要求：** macOS 14.5+、Xcode 16+、Node 18+（使用 `npx` 时需要）。
- **说明：** 真机调试需要配置签名；遥测退出方式请查阅项目 README。

### 配置命令

```bash
# Claude Code
claude mcp add MobileBuildMCP -- npx -y mobilebuildmcp@latest mcp

# Codex
codex mcp add MobileBuildMCP -- npx -y mobilebuildmcp@latest mcp

# 可选：通过 Homebrew 安装
brew tap getsentry/xcodebuildmcp && brew install mobilebuildmcp

# 可选：安装其内置技能
mobilebuildmcp init
```

*（watchOS 模拟器自动化覆盖情况因场景而异，必要时请直接用 `xcodebuild` 验证对应 Scheme。）*

---

## 3. Sosumi（Apple 文档转 Markdown —— 非官方）

- **仓库：** [NSHipster/sosumi.ai](https://github.com/NSHipster/sosumi.ai)
- **Star 与活跃度（2026 年 12 月）：** 506 stars；持续活跃维护。
- **用途：** 将 Apple API 文档、HIG 页面与 WWDC 字幕转换为适合 LLM 上下文的 Markdown，覆盖 iOS、watchOS 与 macOS。
- **传输方式：** Streamable HTTP（`https://sosumi.ai/mcp`）或通过 `mcp-remote` 使用 `stdio`。

### STDIO 配置（`.mcp.json`）

```json
{
  "mcpServers": {
    "sosumi": {
      "command": "npx",
      "args": ["-y", "mcp-remote", "https://sosumi.ai/mcp"]
    }
  }
}
```

### 可选 CLI 与技能

```bash
npm i -g @nshipster/sosumi
npx skills add https://sosumi.ai
```
