# 本地 Xcode 27 AdditionalDocumentation 索引

Xcode 27.1 在应用包内自带面向智能体的官方 Markdown 指南，路径为：

```text
/Applications/Xcode.app/Contents/PlugIns/IDEIntelligenceChat.framework/Versions/A/Resources/AdditionalDocumentation/
```

由于这些文件受 Apple 版权保护，**不会提交到本仓库中**。请在本地运行：

```bash
./scripts/export-xcode-resources.sh
```

该脚本会在 `.local/` 下创建两个已被 Git 忽略的目录：
- `.local/xcode-docs/` — 指向 Xcode 内置 `AdditionalDocumentation/` 的软链接
- `.local/xcode-skills/` — 通过 `xcrun agent skills export --replace-existing .local/xcode-skills` 导出的官方技能

## Xcode 27.1 内置指南列表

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
