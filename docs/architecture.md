# Cross-Platform Apple Architecture (iOS, watchOS, macOS)

This playground uses a **shared-core Swift Package + thin platform app shells** pattern. It keeps business logic fast to test with `swift test` (no simulator boot required) and easy for AI coding agents to reason about.

## Recommended Layering

```text
Shared Swift Package (AppCore)
├── Models/          # Sendable value types, SwiftData schemas (when added)
├── State/           # @Observable feature models (@MainActor where UI-facing)
├── Services/        # Protocols + implementations (Networking, Persistence, Sync)
└── Platform/        # Tiny #if os(...) capability helpers

Platform App Targets (generated via XcodeGen from project.yml)
├── Apps/iOS/        # Tab/NavigationStack UI, Widgets, Live Activities, WatchConnectivity
├── Apps/watchOS/    # Glanceable Digital Crown UI, Complications, lightweight sync
└── Apps/macOS/      # NavigationSplitView, MenuBar/Commands, Settings scene, AppKit bridges
```

## Project Generation for AI Agents

AI agents struggle with hand-editing `.xcodeproj/project.pbxproj`. Use a declarative generator instead:

- **[XcodeGen](https://github.com/yonaskolb/XcodeGen)** (9,056 stars): YAML-driven, zero lock-in, fast.
  ```bash
  brew install xcodegen
  xcodegen generate   # reads project.yml
  ```
  A starter multiplatform spec is included at [`templates/project.yml`](../templates/project.yml).

- **[Tuist](https://github.com/tuist/tuist)** (5,887 stars): Swift-defined manifests, caching, and larger-team workflows.
  ```bash
  mise use tuist@latest
  tuist generate
  ```

## Cross-Platform Guidelines

1. **Share logic, tailor UX.** Reuse `AppCore` models, state, and services across all platforms, but build platform-native navigation and controls per target.
2. **Isolate watchOS constraints.** Keep watch views minimal, avoid heavy networking on the watch, and sync compact payloads via `WatchConnectivity` or CloudKit.
3. **Design for strict concurrency from day one.** Enabling Swift 6 language mode early avoids painful refactors later.
4. **Add persistence cleanly.** When ready, adopt SwiftData with CloudKit-compatible schemas (optional/defaulted properties, no unique constraints) so iOS, watchOS, and macOS sync seamlessly.
5. **Expose App Intents early.** App Intents power Siri, Shortcuts, Spotlight, widgets, and Apple Intelligence from a single shared definition.
