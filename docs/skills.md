# 适用于 Apple 平台的 AI 编程智能体技能（Skills）

建议从精简组合开始：先选 **1 个 SwiftUI 技能** + **Swift Concurrency**，再随着项目增长按需添加更细分的技能包。

> **安全提示：** 安装或执行第三方技能文件与脚本前，请先审阅其内容，并根据目标部署版本核对生成的 API。

*Star 数与活跃度统计截至 2026 年 12 月 23 日。*

| 仓库 | 适用场景 | Star / 活跃度 | 安装命令 |
|---|---|---|---|
| [twostraws/SwiftUI-Agent-Skill](https://github.com/twostraws/SwiftUI-Agent-Skill) | Paul Hudson 的 **SwiftUI Pro**：现代 API、导航、性能与无障碍 | 6,815 stars；活跃 | `npx skills add https://github.com/twostraws/swiftui-agent-skill --skill swiftui-pro` |
| [AvdLee/SwiftUI-Agent-Skill](https://github.com/AvdLee/SwiftUI-Agent-Skill) | SwiftUI 状态管理、组合、性能与 API 迁移（覆盖 iOS 与 macOS） | 3,993 stars；活跃 | `npx skills@latest add https://github.com/avdlee/swiftui-agent-skill --skill swiftui-expert-skill` |
| [AvdLee/Swift-Concurrency-Agent-Skill](https://github.com/AvdLee/Swift-Concurrency-Agent-Skill) | Swift 6 并发、actor、Task 与 `Sendable` | 1,746 stars；活跃 | `npx skills@latest add https://github.com/avdlee/swift-concurrency-agent-skill --skill swift-concurrency` |
| [CharlesWiltgen/Axiom](https://github.com/CharlesWiltgen/Axiom) | 覆盖面广的 Apple 平台技能集，含构建/测试与模拟器无障碍工具 | 1,289 stars；活跃 | `npx skills add CharlesWiltgen/Axiom -a codex -g` |
| [dpearson2699/swift-ios-skills](https://github.com/dpearson2699/swift-ios-skills) | 丰富的 iOS/iPadOS 技能集合（支持 Copilot、Claude Code、Codex、Cursor） | 1,373 stars；活跃 | `npx skills add dpearson2699/swift-ios-skills` |
| [conorluddy/ios-simulator-skill](https://github.com/conorluddy/ios-simulator-skill) | 基于 `simctl`、`idb`、`xcodebuild` 的 iOS 模拟器交互与构建 | 1,371 stars；活跃 | `npx skills add conorluddy/ios-simulator-skill` |
| [Dimillian/Skills](https://github.com/Dimillian/Skills) | SwiftUI 性能/重构、macOS 打包与 iOS 调试 | 4,072 stars；较早更新（2026 年 3 月） | 手动复制所选目录到智能体 skills 目录（注意：调试器仍引用旧版 `XcodeBuildMCP` 工具名） |

## 发现更多技能

- [twostraws/Swift-Agent-Skills](https://github.com/twostraws/Swift-Agent-Skills) — 社区 Swift 智能体技能精选目录。

## Xcode 内置技能

Xcode 27.1 自带官方内置智能体技能，无需克隆仓库即可导出到本地：

```bash
./scripts/export-xcode-resources.sh
# 实际执行：xcrun agent skills export --replace-existing .local/xcode-skills
```

## 本仓库内置技能

本仓库在 `.github/skills/` 中提供了两个简洁的原创技能：
- [`apple-cross-platform`](../.github/skills/apple-cross-platform/SKILL.md) — 面向 iOS、watchOS 与 macOS 的共享核心 Swift 6 + SwiftUI 架构规范。
- [`verify-apple-build`](../.github/skills/verify-apple-build/SKILL.md) — Swift Package 与多平台 Xcode Target 的快速验证清单。
