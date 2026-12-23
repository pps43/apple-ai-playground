---
name: verify-apple-build
description: Verify changes to the shared Swift package and any multiplatform XcodeGen-generated iOS, watchOS, or macOS app targets.
---

# Verify Apple Build

Run the smallest verification command covering the change:

1. **Shared Swift package (`Package.swift`, `Sources/`, `Tests/`):**
   ```bash
   swift test
   ```
2. **If an Xcode project has been generated from `project.yml`:**
   - Regenerate first if targets/sources changed: `xcodegen generate`
   - Prefer **Xcode MCP (`xcrun mcpbridge`)** if Xcode is open, or **MobileBuildMCP** for simulator workflows.
   - Otherwise verify affected platforms with `xcodebuild` (for example `-destination 'platform=macOS'` and `-destination 'generic/platform=iOS Simulator'` / `'generic/platform=watchOS Simulator'`).
3. **Never** hand-edit `.xcodeproj/project.pbxproj`.
