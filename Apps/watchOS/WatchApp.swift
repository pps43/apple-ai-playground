import AppCore
import SwiftUI

@main
struct ApplePlaygroundWatchApp: App {
    @State private var feature = AppFeature(
        items: [
            SampleItem(title: "Glanceable UI"),
            SampleItem(title: "Shared AppCore", isCompleted: true),
        ]
    )

    var body: some Scene {
        WindowGroup {
            ContentView(feature: feature)
        }
    }
}

private struct ContentView: View {
    @Bindable var feature: AppFeature

    var body: some View {
        NavigationStack {
            List {
                Text("\(feature.completedCount)/\(feature.items.count) done")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                ForEach(feature.items) { item in
                    Button {
                        feature.toggleCompletion(id: item.id)
                    } label: {
                        Label(
                            item.title,
                            systemImage: item.isCompleted ? "checkmark.circle.fill" : "circle"
                        )
                    }
                }

                Button("Add Quick Item") {
                    feature.addItem(title: "Watch Task #\(feature.items.count + 1)")
                }
            }
            .navigationTitle(feature.platform.rawValue)
        }
    }
}
