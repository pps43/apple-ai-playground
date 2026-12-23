# Apple AI Playground

A batteries-included playground and starter repository for building modern **iOS, watchOS, and macOS** apps with AI coding agents (GitHub Copilot CLI, Claude Code, Codex, Cursor, and Xcode's built-in intelligence).

It bundles:
- **Verified official Apple & Swift documentation** (`docs/official-docs.md`)
- **MCP server configurations** for Xcode's official `xcrun mcpbridge`, `MobileBuildMCP`, and `Sosumi` (`docs/mcps.md`, `.mcp.json`, `.vscode/mcp.json`)
- **Curated AI coding agent skills** (`docs/skills.md`, `.github/skills/`, `scripts/install-skills.sh`)
- **Local Xcode resource export scripts** so you can use Xcode's bundled skills and `AdditionalDocumentation` without committing copyrighted files (`scripts/export-xcode-resources.sh`, `docs/local-xcode-resources.md`)
- **A cross-platform Swift 6 starter package (`AppCore`)** with Swift Testing unit tests
- **Runnable SwiftUI Hello World app shells** for **iOS, watchOS, and macOS** (`project.yml`, `Apps/iOS/`, `Apps/watchOS/`, `Apps/macOS/`)

## Quick Start

```bash
# 1. Verify your toolchain and run the shared Swift package tests
./scripts/bootstrap.sh

# 2. (Optional) Export Xcode's built-in skills and link local AdditionalDocumentation into .local/
./scripts/export-xcode-resources.sh

# 3. (Optional) Generate the multiplatform Xcode project (requires XcodeGen)
xcodegen generate && open ApplePlayground.xcodeproj

# 4. (Optional) Print or run curated skill installs via `npx skills`
./scripts/install-skills.sh --dry-run
```

## MCP Quick Setup

This repo includes ready-to-use configs in `.mcp.json` and `.vscode/mcp.json`:

| MCP Server | Purpose | Transport |
|---|---|---|
| **Xcode MCP (`xcrun mcpbridge`)** | Official bridge to an open Xcode workspace/project | `stdio` |
| **MobileBuildMCP** | CLI/MCP builds, tests, and simulator workflows | `stdio` (`npx`) |
| **Sosumi** | Apple API docs, HIG, and WWDC transcripts as Markdown (unofficial) | `http` / `stdio` |

See [`docs/mcps.md`](docs/mcps.md) for per-agent commands (Claude Code, Codex, Copilot/VS Code).

## Repository Layout

```text
.
├── AGENTS.md                         # Shared agent instructions (all coding agents)
├── .github/
│   ├── copilot-instructions.md       # GitHub Copilot instructions
│   ├── skills/                       # Repo-local starter skills
│   └── workflows/swift-ci.yml        # macOS CI build & test workflow
├── .mcp.json                         # Standard MCP server config
├── .vscode/mcp.json                  # VS Code / Copilot MCP server config
├── docs/
│   ├── official-docs.md              # Curated official Apple & Swift docs
│   ├── mcps.md                       # MCP server setup & comparison
│   ├── skills.md                     # Curated agent skill repositories
│   ├── architecture.md               # Cross-platform iOS/watchOS/macOS architecture guide
│   └── local-xcode-resources.md      # Local Xcode 27 AdditionalDocumentation index
├── scripts/
│   ├── bootstrap.sh                  # Check tools & run swift test
│   ├── export-xcode-resources.sh     # Export Xcode skills & link local docs to .local/
│   └── install-skills.sh             # Helper for installing community skills
├── Package.swift                     # Cross-platform Swift 6 package (AppCore)
├── Sources/AppCore/                  # Shared model & @Observable state starter
├── Tests/AppCoreTests/               # Swift Testing suite
└── templates/project.yml             # Starter XcodeGen multiplatform spec
```

## Notes

- **Copyright safety:** Apple's bundled `AdditionalDocumentation` and exported Xcode skills are intentionally gitignored under `.local/`. Run `./scripts/export-xcode-resources.sh` locally to populate them.
- **When you start your real app:** Copy `templates/project.yml` to the root (or fork/clone this repo), rename `AppCore` and bundle identifiers, and replace the starter models with your domain.
