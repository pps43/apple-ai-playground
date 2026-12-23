# Local Xcode 27 AdditionalDocumentation Index

Xcode 27.1 ships official agent-friendly Markdown guides inside the app bundle at:

```text
/Applications/Xcode.app/Contents/PlugIns/IDEIntelligenceChat.framework/Versions/A/Resources/AdditionalDocumentation/
```

Because those files are copyrighted by Apple, **they are not committed to this repository**. Run:

```bash
./scripts/export-xcode-resources.sh
```

This creates two gitignored folders inside `.local/`:
- `.local/xcode-docs/` — symlink to Xcode's bundled `AdditionalDocumentation/`
- `.local/xcode-skills/` — exported via `xcrun agent skills export --replace-existing .local/xcode-skills`

## Guides Found in Xcode 27.1

- `AppIntents-Updates.md`
- `AppKit-Implementing-Liquid-Glass-Design.md`
- `Foundation-AttributedString-Updates.md`
- `FoundationModels-Using-on-device-LLM-in-your-app.md`
- `Implementing-Assistive-Access-in-iOS.md`
- `Implementing-Visual-Intelligence-in-iOS.md`
- `MapKit-GeoToolbox-PlaceDescriptors.md`
- `StoreKit-Updates.md`
- `Swift-Charts-3D-Visualization.md`
- `Swift-Concurrency-Updates.md`
- `Swift-InlineArray-Span.md`
- `SwiftData-Class-Inheritance.md`
- `SwiftUI-AlarmKit-Integration.md`
- `SwiftUI-Implementing-Liquid-Glass-Design.md`
- `SwiftUI-New-Toolbar-Features.md`
- `SwiftUI-Styled-Text-Editing.md`
- `SwiftUI-WebKit-Integration.md`
- `UIKit-Implementing-Liquid-Glass-Design.md`
- `WidgetKit-Implementing-Liquid-Glass-Design.md`
- `Widgets-for-visionOS.md`
