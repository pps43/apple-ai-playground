# AGENTS.md

Instructions for AI coding agents working in `apple-ai-playground`.

## Purpose

This repository is a cross-platform Apple (**iOS, watchOS, macOS**) playground combining curated documentation, MCP configs, agent skills, and a shared Swift 6 package (`AppCore`).

## Core Conventions

- **Language & concurrency:** Use Swift 6 strict concurrency. Prefer `Sendable` value types, `@MainActor` for UI state, and structured concurrency (`async`/`await`, `TaskGroup`) over unstructured tasks or legacy GCD.
- **State management:** Prefer `@Observable` (Observation framework) over `ObservableObject` / `@Published` for new models.
- **Shared-first architecture:** Put domain models, validation, networking, persistence protocols, and view-model logic in `Sources/AppCore`. Isolate platform-specific UI/capabilities behind small `#if os(iOS)`, `#if os(watchOS)`, or `#if os(macOS)` adapters.
- **UI & design:** Prefer SwiftUI across all three platforms, following platform-appropriate Human Interface Guidelines rather than forcing identical layouts on phone, watch, and desktop. Use AppKit/UIKit bridges only where SwiftUI lacks a capability.
- **Testing:** Write unit tests with **Swift Testing** (`import Testing`, `@Test`, `#expect`) in `Tests/AppCoreTests`. Use XCTest only for UI/performance tests.
- **Project files:** Do not hand-edit `.xcodeproj/project.pbxproj`. When adding multiplatform app targets, update `templates/project.yml` (or root `project.yml`) and run `xcodegen generate`.

## Before Coding

1. Check `docs/official-docs.md` for authoritative Apple API references.
2. If local Xcode docs were exported, search `.local/xcode-docs/` and `.local/xcode-skills/` for the latest SDK guidance (Liquid Glass, Foundation Models, Swift Concurrency updates, SwiftData, App Intents, WidgetKit).
3. Prefer MCP tools in this order:
   - **Xcode MCP (`xcrun mcpbridge`)** when Xcode is open on the project.
   - **MobileBuildMCP** for simulator/CLI builds and tests.
   - **Sosumi** for looking up up-to-date Apple API docs, HIG, and WWDC transcripts.

## Verification

- Always run `swift test` after changing `Package.swift`, `Sources/`, or `Tests/`.
- For multiplatform app changes generated with XcodeGen, verify builds for each affected platform (iOS, watchOS, macOS) using `xcodebuild` or MobileBuildMCP.

## Safety & Hygiene

- Never commit `.local/`, Xcode-exported skills, Apple's bundled `AdditionalDocumentation`, `DerivedData/`, or signing secrets.
- Inspect third-party skills and scripts before installing or executing them.
