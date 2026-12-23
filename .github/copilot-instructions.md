# GitHub Copilot Instructions

Follow [`AGENTS.md`](../AGENTS.md) as the single source of truth for architecture, Swift 6 concurrency, SwiftUI, testing, and verification conventions in this repository.

## Quick Checklist

- Keep shared logic in `Sources/AppCore` (must compile for iOS, watchOS, and macOS).
- Use `@Observable` and `Sendable` types; avoid `ObservableObject` for new code.
- Use Swift Testing (`@Test`, `#expect`) in `Tests/AppCoreTests/`.
- Run `swift test` after code changes.
- Never commit `.local/` (exported Xcode docs/skills) or signing credentials.
