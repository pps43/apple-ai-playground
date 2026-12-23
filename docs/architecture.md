# Apple 跨平台架构指南（iOS、watchOS、macOS）

本仓库采用 **共享核心 Swift Package + 轻量平台应用外壳** 模式。这样可以让业务逻辑无需启动模拟器即可通过 `swift test` 快速验证，也更便于 AI 编程智能体理解和维护。

## 推荐分层

```text
Shared Swift Package (AppCore)
├── Models/          # Sendable 值类型、SwiftData 模型（按需添加）
├── State/           # @Observable 特性状态（UI 相关状态标记 @MainActor）
├── Services/        # 协议与实现（网络、持久化、同步）
└── Platform/        # 轻量的 #if os(...) 能力适配层

Platform App Targets（通过 XcodeGen 从 project.yml 生成）
├── Apps/iOS/        # Tab/NavigationStack 界面、小组件、实时活动、WatchConnectivity
├── Apps/watchOS/    # 适合速览与数码表冠的界面、复杂功能、轻量同步
└── Apps/macOS/      # NavigationSplitView、菜单栏/Commands、设置场景、AppKit 桥接
```

## 面向 AI 智能体的工程生成工具

AI 智能体不擅长手动编辑 `.xcodeproj/project.pbxproj`，建议使用声明式工程生成工具：

- **[XcodeGen](https://github.com/yonaskolb/XcodeGen)**（9,056 stars）：YAML 驱动、轻量快速、无强绑定。
  ```bash
  brew install xcodegen
  xcodegen generate   # 读取 project.yml
  ```
  [`templates/project.yml`](../templates/project.yml) 提供了多平台起始配置模板。

- **[Tuist](https://github.com/tuist/tuist)**（5,887 stars）：使用 Swift 定义工程清单，并提供缓存与适合大型团队的工作流。
  ```bash
  mise use tuist@latest
  tuist generate
  ```

## 跨平台开发原则

1. **共享逻辑，定制体验。** 在所有平台复用 `AppCore` 的模型、状态与服务，但为各平台设计符合原生习惯的导航与交互控件。
2. **隔离 watchOS 限制。** 保持手表视图简洁，避免在手表端执行重型网络请求，通过 `WatchConnectivity` 或 CloudKit 同步精简数据。
3. **从第一天启用严格并发。** 尽早启用 Swift 6 语言模式，避免后期大规模并发重构。
4. **规范化接入持久化。** 后续可采用兼容 CloudKit 的 SwiftData Schema（使用可选/带默认值的属性，避免唯一约束），以便在 iOS、watchOS 与 macOS 间无缝同步。
5. **尽早暴露 App Intents。** 通过一份共享定义即可同时驱动 Siri、快捷指令、Spotlight、小组件与 Apple Intelligence。
