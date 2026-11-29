//
//  DataChapter.swift
//  SwiftUI Visual Guide
//

import SwiftUI

enum DataChapter {
    static let chapter = Chapter(
        id: "data",
        title: "Data",
        subtitle: "Where a screen keeps the values it draws, and how they travel.",
        symbol: "cylinder.split.1x2",
        tint: Color(red: 0.16, green: 0.42, blue: 0.92),
        lessons: [
            stateLesson,
            bindingLesson,
            forEachLesson,
            asyncLesson,
            observableLesson,
            storageLesson
        ]
    )

    // MARK: - Async work

    struct AsyncDemo: View {
        @State private var loading = true
        @State private var value: Int?

        var body: some View {
            VStack(spacing: 10) {
                if loading {
                    ProgressView("Loading…")
                } else if let value {
                    Text("Loaded \(value)")
                        .font(.headline)
                }

                Button("Load again") {
                    Task { await load() }
                }
                .buttonStyle(.bordered)
                .tint(Theme.accent)
            }
            .task {
                await load()
            }
        }

        private func load() async {
            loading = true
            try? await Task.sleep(for: .seconds(0.8))
            value = Int.random(in: 1...99)
            loading = false
        }
    }

    static let asyncLesson = Lesson(
        id: "data.async",
        title: "Async work",
        subtitle: "Load something, show that it is loading, then show the result.",
        bullets: [
            "`.task` runs async work when the view appears and cancels it when the view goes away.",
            "Use a loading `Bool` and an optional result: every async screen has three states — loading, loaded, failed.",
            "`.task(id:)` restarts the work when a value changes, which suits a search field."
        ],
        tip: "Never block the main thread with a long loop. `await` an async call and let the view stay responsive.",
        code: { _ in
            """
            @State private var loading = true
            @State private var value: Int?

            Text(loading ? "Loading…" : "\\(value ?? 0)")
                .task {
                    value = await load()
                    loading = false
                }
            """
        },
        demo: { _ in
            AnyView(AsyncDemo())
        }
    )

    // MARK: - Observable models

    @Observable
    final class CounterModel {
        var count = 0
        var step = 1

        func add() {
            count += step
        }
    }

    struct ObservableDemo: View {
        @State private var model = CounterModel()

        var body: some View {
            VStack(spacing: 10) {
                Text("\(model.count)")
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.accent)
                    .contentTransition(.numericText())

                Stepper("Step \(model.step)", value: $model.step, in: 1...5)
                    .frame(width: 200)

                Button("Add") { model.add() }
                    .buttonStyle(.borderedProminent)
                    .tint(Theme.accent)
            }
        }
    }

    static let observableLesson = Lesson(
        id: "data.observable",
        title: "@Observable models",
        subtitle: "Put the logic in a class, and let the view read it.",
        bullets: [
            "`@Observable` marks a class so any view that reads a property redraws when it changes.",
            "The view owns it with `@State`; a child that needs to edit it takes a `@Bindable` copy.",
            "All the rules — clamping, saving, formatting — live in the model instead of the view."
        ],
        tip: "`@Observable` replaces `ObservableObject` and `@Published` in iOS 17 and later, with less code.",
        code: { _ in
            """
            @Observable
            final class CounterModel {
                var count = 0
                func add() { count += 1 }
            }

            @State private var model = CounterModel()
            Text("\\(model.count)")
            Button("Add") { model.add() }
            """
        },
        demo: { _ in
            AnyView(ObservableDemo())
        }
    )

    // MARK: - Storage

    struct StorageDemo: View {
        @AppStorage("lesson.storage.count") private var count = 0

        var body: some View {
            VStack(spacing: 10) {
                Text("\(count)")
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.accent)
                    .contentTransition(.numericText())

                Button("Save another") { count += 1 }
                    .buttonStyle(.borderedProminent)
                    .tint(Theme.accent)

                Text("Kept between launches")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
    }

    static let storageLesson = Lesson(
        id: "data.storage",
        title: "Keeping values",
        subtitle: "Small settings survive a relaunch with one property wrapper.",
        bullets: [
            "`@AppStorage(\"key\")` reads and writes `UserDefaults` and redraws the view when the value changes.",
            "It suits settings and small counters — a theme, a goal, a last-used tab.",
            "Larger data — a list of notes — belongs in SwiftData or a file, not in `UserDefaults`."
        ],
        tip: "Keys are strings shared across the app: pick one style, such as `feature.setting`, and stay with it.",
        code: { _ in
            """
            @AppStorage("count") private var count = 0

            Text("\\(count)")
            Button("Add") { count += 1 }
            """
        },
        demo: { _ in
            AnyView(StorageDemo())
        }
    )

    // MARK: - State

    static let stateLesson = Lesson(
        id: "data.state",
        title: "@State",
        subtitle: "A view's own memory: change it, and the view redraws itself.",
        bullets: [
            "`@State` stores a value for as long as the view is on screen.",
            "Writing to it is the only thing you do — SwiftUI works out which parts to redraw.",
            "Mark the property `private` and give it a starting value: the view owns it."
        ],
        tip: "Simple, view-local values belong in `@State`. Shared app-wide models belong somewhere else, further up the tree.",
        code: { _ in
            """
            @State private var count = 0

            Text("\\(count)")
                .font(.system(size: 54, weight: .bold, design: .rounded))
                .contentTransition(.numericText())

            Button { count += 1 } label: {
                Image(systemName: "plus")
            }
            """
        },
        demo: { _ in
            AnyView(StateDemo())
        }
    )

    // MARK: - Bindings

    static let bindingLesson = Lesson(
        id: "data.binding",
        title: "@Binding",
        subtitle: "Let a child view read and write the parent's state.",
        bullets: [
            "`@Binding` is a two-way reference: the child does not own the value, it edits it.",
            "The parent passes it with `$rating`; the child declares `@Binding var rating`.",
            "This is how a small reusable control stays stateless but still works."
        ],
        tip: "Tap the stars. The child view writes the value and the parent's `Text` reacts — neither one owns the other.",
        code: { _ in
            """
            struct RatingStars: View {
                @Binding var rating: Int

                var body: some View {
                    ForEach(1...5, id: \\.self) { index in
                        Image(systemName: index <= rating ? "star.fill" : "star")
                            .onTapGesture { rating = index }
                    }
                }
            }

            @State private var rating = 3
            RatingStars(rating: $rating)
            """
        },
        demo: { _ in
            AnyView(BindingDemo())
        }
    )

    // MARK: - ForEach

    static let forEachLesson = Lesson(
        id: "data.foreach",
        title: "Lists with ForEach",
        subtitle: "Turn a collection into one view per element.",
        bullets: [
            "`ForEach(items, id: \\.self)` builds a view per element and keeps them in order.",
            "The `id` must be stable: a `Set` of favourite names here, a real identifier in most apps.",
            "Change the array and SwiftUI animates only the rows that appeared or disappeared."
        ],
        tip: "In a real app, make your model `Identifiable` and use `ForEach(items)` — the id comes for free.",
        code: { _ in
            """
            ForEach(items, id: \\.self) { item in
                HStack {
                    Text(item)
                    Spacer()
                    Button {
                        toggleFavorite(item)
                    } label: {
                        Image(systemName: isFavorite(item) ? "heart.fill" : "heart")
                    }
                }
                .padding()
            }
            """
        },
        demo: { _ in
            AnyView(ForEachDemo())
        }
    )
}


#Preview("Data demos") {
    ScrollView {
        VStack(spacing: 24) {
            DataChapter.AsyncDemo()
            DataChapter.ObservableDemo()
            DataChapter.StorageDemo()
        }
        .padding(20)
    }
    .previewStores()
}
