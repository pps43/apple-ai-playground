import AppCore
import SwiftUI

@main
struct ApplePlaygroundiOSApp: App {
    @State private var feature = AppFeature(
        items: [
            SampleItem(title: "Try Swift 6 strict concurrency"),
            SampleItem(title: "Explore Liquid Glass & SwiftUI"),
            SampleItem(title: "Run tests with Swift Testing", isCompleted: true),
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
    @State private var newItemTitle = ""

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack {
                        TextField("Add item…", text: $newItemTitle)
                            .submitLabel(.done)
                            .onSubmit(addItem)
                        Button("Add", action: addItem)
                            .disabled(newItemTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    }
                }

                Section("Items (\(feature.completedCount)/\(feature.items.count) done)") {
                    ForEach(feature.items) { item in
                        Button {
                            feature.toggleCompletion(id: item.id)
                        } label: {
                            HStack {
                                Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                                    .foregroundStyle(item.isCompleted ? .green : .secondary)
                                Text(item.title)
                                    .strikethrough(item.isCompleted)
                                    .foregroundStyle(item.isCompleted ? .secondary : .primary)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .navigationTitle("Hello, \(feature.platform.rawValue)!")
        }
    }

    private func addItem() {
        if feature.addItem(title: newItemTitle) != nil {
            newItemTitle = ""
        }
    }
}
