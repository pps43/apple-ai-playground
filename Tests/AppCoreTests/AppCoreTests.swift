import Testing
@testable import AppCore

@Suite("AppFeature")
struct AppFeatureTests {
    @MainActor
    @Test("Adds trimmed non-empty items and rejects blank input")
    func addItemValidation() {
        let feature = AppFeature()

        #expect(feature.addItem(title: "   ") == nil)
        #expect(feature.items.isEmpty)

        let added = feature.addItem(title: "  Ship cross-platform app  ")
        #expect(added?.title == "Ship cross-platform app")
        #expect(feature.items.count == 1)
    }

    @MainActor
    @Test("Toggles completion state and updates completedCount")
    func toggleCompletion() {
        let feature = AppFeature()
        let item = feature.addItem(title: "Test on watchOS")

        #expect(feature.completedCount == 0)
        if let id = item?.id {
            feature.toggleCompletion(id: id)
            #expect(feature.completedCount == 1)
            feature.toggleCompletion(id: id)
            #expect(feature.completedCount == 0)
        } else {
            Issue.record("Expected item to be added")
        }
    }

    @Test("PlatformInfo reports a known platform")
    func platformInfo() {
        #expect(ApplePlatform.allCases.contains(PlatformInfo.current))
        #expect(PlatformInfo.supportsRichToolbar == (PlatformInfo.current != .watchOS))
    }
}
