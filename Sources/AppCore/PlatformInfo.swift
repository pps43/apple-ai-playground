import Foundation

public enum ApplePlatform: String, CaseIterable, Sendable {
    case iOS
    case watchOS
    case macOS
    case other
}

public enum PlatformInfo {
    public static var current: ApplePlatform {
        #if os(iOS)
        .iOS
        #elseif os(watchOS)
        .watchOS
        #elseif os(macOS)
        .macOS
        #else
        .other
        #endif
    }

    public static var supportsRichToolbar: Bool {
        current != .watchOS
    }
}
