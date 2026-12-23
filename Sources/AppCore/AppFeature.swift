import Foundation
import Observation

@MainActor
@Observable
public final class AppFeature {
    public private(set) var items: [SampleItem]
    public let platform: ApplePlatform

    public init(items: [SampleItem] = [], platform: ApplePlatform = PlatformInfo.current) {
        self.items = items
        self.platform = platform
    }

    public var completedCount: Int {
        items.filter(\.isCompleted).count
    }

    @discardableResult
    public func addItem(title: String) -> SampleItem? {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        let item = SampleItem(title: trimmed)
        items.append(item)
        return item
    }

    public func toggleCompletion(id: SampleItem.ID) {
        guard let index = items.firstIndex(where: { $0.id == id }) else { return }
        items[index].isCompleted.toggle()
    }
}
