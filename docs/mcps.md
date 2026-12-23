# MCP Servers for Apple Development

Recommended starting set:

1. **Apple's official Xcode MCP (`xcrun mcpbridge`)** for work inside an open Xcode project.
2. **MobileBuildMCP** for CLI/MCP builds, tests, and simulator automation.
3. **Sosumi** for live Markdown lookup of Apple API docs, HIG, and WWDC transcripts.

Pre-wired configs are already in [`.mcp.json`](../.mcp.json) and [`.vscode/mcp.json`](../.vscode/mcp.json).

---

## 1. Apple's Official Xcode MCP (`xcrun mcpbridge`)

- **Requirement:** Xcode 26.3+ (tested locally with Xcode 27.1).
- **Enable in Xcode:** Open your project in Xcode, then enable **Settings → Intelligence → Model Context Protocol → Allow External Agents to Use Xcode Tools**.
- **Built-in companion tools (Xcode 27.1):**
  - `xcrun mcpbridge` — STDIO MCP bridge for external agents.
  - `xcrun mcp-server` — Manage/open workspaces and optional headless mode (`xcrun mcp-server status`).
  - `xcrun lldb-mcp` — LLDB MCP integration.
  - `xcrun agent skills export` — Export Xcode's built-in skills locally.

### Setup commands

```bash
# Claude Code
claude mcp add --transport stdio xcode -- xcrun mcpbridge

# Codex
codex mcp add xcode -- xcrun mcpbridge
```

Verify with `claude mcp list` or `codex mcp list`.

Sources:
- [Giving external agents access to Xcode](https://developer.apple.com/documentation/xcode/giving-external-agents-access-to-xcode)
- [Extending and customizing agents](https://developer.apple.com/documentation/xcode/extending-and-customizing-agents)
- [Xcode 26.3 Release Notes](https://developer.apple.com/documentation/xcode-release-notes/xcode-26_3-release-notes)

---

## 2. MobileBuildMCP (formerly XcodeBuildMCP)

- **Repository:** [getsentry/MobileBuildMCP](https://github.com/getsentry/MobileBuildMCP)
- **Stars / activity (Dec 2026):** 6,685 stars; actively maintained.
- **Purpose:** MCP server and CLI for iOS/macOS builds, tests, simulators, and related workflows.
- **Requirements:** macOS 14.5+, Xcode 16+, Node 18+ (for `npx`).
- **Note:** Physical-device workflows require signing. Check the project README for telemetry opt-out details.

### Setup commands

```bash
# Claude Code
claude mcp add MobileBuildMCP -- npx -y mobilebuildmcp@latest mcp

# Codex
codex mcp add MobileBuildMCP -- npx -y mobilebuildmcp@latest mcp

# Optional Homebrew install
brew tap getsentry/xcodebuildmcp && brew install mobilebuildmcp

# Optional skill installation
mobilebuildmcp init
```

*(Specific watchOS simulator-automation coverage varies — verify your target scheme directly with `xcodebuild` when needed.)*

---

## 3. Sosumi (Apple Docs as Markdown — Unofficial)

- **Repository:** [NSHipster/sosumi.ai](https://github.com/NSHipster/sosumi.ai)
- **Stars / activity (Dec 2026):** 506 stars; actively maintained.
- **Purpose:** Converts Apple API documentation, HIG pages, and WWDC transcripts to Markdown for LLM context. Covers iOS, watchOS, and macOS.
- **Transport:** Streamable HTTP (`https://sosumi.ai/mcp`) or `stdio` via `mcp-remote`.

### STDIO config (`.mcp.json`)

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

### Optional CLI & skill

```bash
npm i -g @nshipster/sosumi
npx skills add https://sosumi.ai
```
