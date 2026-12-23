---
name: apple-cross-platform
description: Guide architectural decisions and code changes for cross-platform Swift 6 apps targeting iOS, watchOS, and macOS using a shared Swift Package core.
---

# Apple Cross-Platform Architecture

When implementing or modifying features in this repository:

1. **Keep logic in `Sources/AppCore`.** Domain models, validation, service protocols, and `@Observable` feature state belong in the shared Swift package so they compile on iOS, watchOS, and macOS and stay testable via `swift test`.
2. **Use Swift 6 strict concurrency.** Make value types `Sendable`, isolate UI-facing `@Observable` state with `@MainActor`, and prefer `async`/`await` + `TaskGroup`.
3. **Avoid `ObservableObject`.** Use `@Observable` from the `Observation` framework for new state types.
4. **Isolate platform differences.** Put `#if os(iOS)`, `#if os(watchOS)`, and `#if os(macOS)` checks behind small adapter types like `PlatformInfo` rather than scattering conditionals through business logic.
5. **Respect each platform's UX.** Use SwiftUI as the default UI layer, but tailor navigation and density per platform (tabs/sheets on iOS, glanceable views on watchOS, split views/menus/keyboard shortcuts on macOS).
6. **Use `docs/official-docs.md` and `.local/xcode-docs/`** when adopting newer APIs such as Liquid Glass, Foundation Models, SwiftData CloudKit sync, WidgetKit, or App Intents.
