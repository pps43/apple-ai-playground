import AppCore
import SwiftUI

@main
struct ApplePlaygroundMacApp: App {
    @State private var feature = AppFeature(
        items: [
            SampleItem(title: "Try Swift 6 strict concurrency"),
            SampleItem(title: "Build native macOS window"),
            SampleItem(title: "Run swift test", isCompleted: true),
        ]
    )

    var body: some Scene {
        WindowGroup {
            ContentView(feature: feature)
                .frame(minWidth: 420, minHeight: 320)
        }
        .commands {
            CommandGroup(after: .newItem) {
                Button("Add Quick Item") {
                    feature.addItem(title: "Mac Task #\(feature.items.count + 1)")
                }
                .keyboardShortcut("n", modifiers: [.command, .shift])
            }
        }
    }
}

private struct ContentView: View {
    @Bindable var feature: AppFeature
    @State private var newItemTitle = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Hello, \(feature.platform.rawValue)!")
                    .font(.title2.bold())
                Spacer()
                Text("\(feature.completedCount)/\(feature.items.count) done")
                    .foregroundStyle(.secondary)
            }

            HStack {
                TextField("Add item…", text: $newItemTitle)
                    .textFieldStyle(.roundedBorder)
                    .onSubmit(addItem)
                Button("Add", action: addItem)
                    .disabled(newItemTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }

            List(feature.items) { item in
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
            .listStyle(.inset)
        }
        .padding()
    }

    private func addItem() {
        if feature.addItem(title: newItemTitle) != nil {
            newItemTitle = ""
        }
    }
}
