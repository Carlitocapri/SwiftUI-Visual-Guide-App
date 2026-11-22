//
//  NavigationChapter.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// Moving between screens, and the lists people move through them with.
enum NavigationChapter {
    static let chapter = Chapter(
        id: "navigation",
        title: "Navigation & lists",
        subtitle: "Screens that push, sheets that rise, and the rows between them.",
        symbol: "arrow.triangle.branch",
        tint: Color(red: 0.20, green: 0.62, blue: 0.42),
        lessons: [
            stackLesson,
            pushValueLesson,
            presentLesson,
            listLesson,
            formLesson
        ]
    )

    // MARK: - NavigationStack

    static let stackLesson = Lesson(
        id: "navigation.stack",
        title: "NavigationStack",
        subtitle: "A stack of screens with a title bar and a back button, for free.",
        bullets: [
            "Wrap the screen in a `NavigationStack` and you get the navigation bar, the title and the back gesture.",
            "`.navigationTitle()` sets the text in the bar; `.navigationBarTitleDisplayMode(.inline)` makes it small.",
            "Every push is a screen added to the stack — the back button pops it off again."
        ],
        tip: "One `NavigationStack` per tab, at the top. Nesting them is the most common navigation bug.",
        code: { _ in
            """
            NavigationStack {
                List {
                    NavigationLink("Open the detail") {
                        Text("Detail screen")
                            .navigationTitle("Detail")
                    }
                }
                .navigationTitle("Home")
            }
            """
        },
        demo: { _ in
            AnyView(
                NavigationStack {
                    List {
                        NavigationLink("Open the detail") {
                            Text("Detail screen")
                                .font(.headline)
                                .navigationTitle("Detail")
                        }
                    }
                    .listStyle(.insetGrouped)
                    .navigationTitle("Home")
                    .navigationBarTitleDisplayMode(.inline)
                }
                .frame(height: 190)
            )
        }
    )

    // MARK: - Pushing values

    static let pushValueLesson = Lesson(
        id: "navigation.value",
        title: "Push a value",
        subtitle: "Links that carry data, and one place that maps a value to a screen.",
        bullets: [
            "`NavigationLink(value:)` pushes a value; `.navigationDestination(for:)` decides which screen that value opens.",
            "The value has to be `Hashable` — a `String`, a model's `id`, or an enum.",
            "Keeping the mapping in one place means many links can reach the same screen."
        ],
        tip: "Bind a `NavigationPath` to drive the stack from code, so a deep link can push two screens at once.",
        code: { _ in
            """
            NavigationStack {
                List {
                    NavigationLink("Pears", value: "Pears")
                    NavigationLink("Plums", value: "Plums")
                }
                .navigationDestination(for: String.self) { name in
                    Text(name).font(.largeTitle)
                }
            }
            """
        },
        demo: { _ in
            AnyView(
                NavigationStack {
                    List {
                        NavigationLink("Pears", value: "Pears")
                        NavigationLink("Plums", value: "Plums")
                    }
                    .listStyle(.insetGrouped)
                    .navigationDestination(for: String.self) { name in
                        VStack(spacing: 6) {
                            Image(systemName: "leaf.fill")
                                .font(.system(size: 34))
                                .foregroundStyle(.green)
                            Text(name).font(.title2.weight(.semibold))
                        }
                        .navigationTitle(name)
                    }
                }
                .frame(height: 190)
            )
        }
    )

    // MARK: - Sheets and alerts

    struct PresentDemo: View {
        @State private var showingSheet = false
        @State private var showingAlert = false

        var body: some View {
            VStack(spacing: 12) {
                Button("Open a sheet") { showingSheet = true }
                    .buttonStyle(.borderedProminent)
                    .tint(Theme.accent)

                Button("Ask first") { showingAlert = true }
                    .buttonStyle(.bordered)
                    .tint(Theme.accent)
            }
            .sheet(isPresented: $showingSheet) {
                VStack(spacing: 10) {
                    Text("A sheet").font(.headline)
                    Text("Dismiss it with a swipe down.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .presentationDetents([.medium])
            }
            .alert("Delete this row?", isPresented: $showingAlert) {
                Button("Delete", role: .destructive) { }
                Button("Cancel", role: .cancel) { }
            } message: {
                Text("This cannot be undone.")
            }
        }
    }

    static let presentLesson = Lesson(
        id: "navigation.present",
        title: "Sheets & alerts",
        subtitle: "Two ways to interrupt: a screen that rises, and a question that stops the flow.",
        bullets: [
            "`.sheet(isPresented:)` slides a screen up over the current one. Swipe down to dismiss.",
            "`.presentationDetents([.medium])` makes it rest half way instead of covering the screen.",
            "`.alert` is for a decision, with a button for each outcome — keep it to one question."
        ],
        tip: "Prefer `.sheet(item:)` when the sheet shows a selected value: it opens only when the value exists.",
        code: { _ in
            """
            @State private var showingSheet = false

            Button("Open a sheet") { showingSheet = true }
                .sheet(isPresented: $showingSheet) {
                    Text("A sheet")
                        .presentationDetents([.medium])
                }
            """
        },
        demo: { _ in
            AnyView(PresentDemo())
        }
    )

    // MARK: - Lists

    struct ListDemo: View {
        var body: some View {
            List {
                Section("Fruit") {
                    ForEach(["Pears", "Plums", "Figs"], id: \.self) { name in
                        Label(name, systemImage: "leaf.fill")
                    }
                }

                Section("Done") {
                    Text("Bread")
                    Text("Milk")
                }
            }
            .listStyle(.insetGrouped)
            .frame(height: 210)
        }
    }

    static let listLesson = Lesson(
        id: "navigation.list",
        title: "List & Section",
        subtitle: "The table every settings screen and inbox is built from.",
        bullets: [
            "`List` draws scrolling rows with separators, background and selection already handled.",
            "`Section(\"Title\")` groups rows under a header, with an optional footer.",
            "`.listStyle(.insetGrouped)` gives the rounded card look used across iOS."
        ],
        tip: "Rows are ordinary views: a `Label`, an `HStack` or a whole card. The list supplies the chrome.",
        code: { _ in
            """
            List {
                Section("Fruit") {
                    ForEach(items, id: \\.self) { name in
                        Label(name, systemImage: "leaf.fill")
                    }
                }
            }
            .listStyle(.insetGrouped)
            """
        },
        demo: { _ in
            AnyView(ListDemo())
        }
    )

    // MARK: - Forms

    struct FormDemo: View {
        @State private var name = "Ada"
        @State private var dark = false
        @State private var size = 12.0

        var body: some View {
            Form {
                Section("About you") {
                    TextField("Name", text: $name)
                    Toggle("Dark header", isOn: $dark)
                }

                Section("Text size") {
                    Slider(value: $size, in: 10...20, step: 1)
                    Text("\(Int(size)) pt")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(height: 230)
        }
    }

    static let formLesson = Lesson(
        id: "navigation.form",
        title: "Forms",
        subtitle: "Settings and input, grouped with the platform's own row styling.",
        bullets: [
            "`Form` is a `List` tuned for input: rows are controls, grouped into sections.",
            "Controls bind straight to state — a `TextField` to a `String`, a `Toggle` to a `Bool`.",
            "Add a `Section` footer for the sentence that explains what a group of settings does."
        ],
        tip: "Wrap a submit button outside the form, or use `.safeAreaInset` so it stays reachable.",
        code: { _ in
            """
            @State private var name = "Ada"

            Form {
                Section("About you") {
                    TextField("Name", text: $name)
                }
            }
            """
        },
        demo: { _ in
            AnyView(FormDemo())
        }
    )
}
