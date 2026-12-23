# AI Coding Agent Skills for Apple Platforms

Start small: pick **one SwiftUI skill** plus **Swift Concurrency**, then add narrower suites as your project grows.

> **Security tip:** Always inspect third-party skill files and scripts before installing or executing them, and verify generated APIs against your deployment target.

*Stars and activity noted as of December 23, 2026.*

| Repository | Best For | Stars / Activity | Install Command |
|---|---|---|---|
| [twostraws/SwiftUI-Agent-Skill](https://github.com/twostraws/SwiftUI-Agent-Skill) | Paul Hudson's **SwiftUI Pro**: modern APIs, navigation, performance, accessibility | 6,815 stars; active | `npx skills add https://github.com/twostraws/swiftui-agent-skill --skill swiftui-pro` |
| [AvdLee/SwiftUI-Agent-Skill](https://github.com/AvdLee/SwiftUI-Agent-Skill) | SwiftUI state, composition, performance, API migration (iOS & macOS) | 3,993 stars; active | `npx skills@latest add https://github.com/avdlee/swiftui-agent-skill --skill swiftui-expert-skill` |
| [AvdLee/Swift-Concurrency-Agent-Skill](https://github.com/AvdLee/Swift-Concurrency-Agent-Skill) | Swift 6 concurrency, actors, tasks, `Sendable` | 1,746 stars; active | `npx skills@latest add https://github.com/avdlee/swift-concurrency-agent-skill --skill swift-concurrency` |
| [CharlesWiltgen/Axiom](https://github.com/CharlesWiltgen/Axiom) | Broad Apple-platform suite incl. build/test & simulator accessibility tooling | 1,289 stars; active | `npx skills add CharlesWiltgen/Axiom -a codex -g` |
| [dpearson2699/swift-ios-skills](https://github.com/dpearson2699/swift-ios-skills) | Broad iOS/iPadOS collection (Copilot, Claude Code, Codex, Cursor) | 1,373 stars; active | `npx skills add dpearson2699/swift-ios-skills` |
| [conorluddy/ios-simulator-skill](https://github.com/conorluddy/ios-simulator-skill) | iOS simulator interaction & builds via `simctl`, `idb`, `xcodebuild` | 1,371 stars; active | `npx skills add conorluddy/ios-simulator-skill` |
| [Dimillian/Skills](https://github.com/Dimillian/Skills) | SwiftUI perf/refactoring, macOS packaging, iOS debugging | 4,072 stars; older (Mar 2026) | Copy selected folders into your agent's skills directory (note: debugger references old `XcodeBuildMCP` tool names) |

## Discovery Directory

- [twostraws/Swift-Agent-Skills](https://github.com/twostraws/Swift-Agent-Skills) — Curated index of community Swift agent skills.

## Built-In Xcode Skills

Xcode 27.1 ships official built-in agent skills you can export locally without cloning anything:

```bash
./scripts/export-xcode-resources.sh
# Runs: xcrun agent skills export --replace-existing .local/xcode-skills
```

## Repo-Local Skills

This repository includes two concise, original skills in `.github/skills/`:
- [`apple-cross-platform`](../.github/skills/apple-cross-platform/SKILL.md) — Shared-core Swift 6 + SwiftUI architecture across iOS, watchOS, and macOS.
- [`verify-apple-build`](../.github/skills/verify-apple-build/SKILL.md) — Fast verification checklist for Swift packages and multiplatform Xcode targets.
