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
            forEachLesson
        ]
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
