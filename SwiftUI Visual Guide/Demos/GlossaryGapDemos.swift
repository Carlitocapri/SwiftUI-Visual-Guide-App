//
//  GlossaryGapDemos.swift
//  SwiftUI Visual Guide
//

import SwiftUI

// MARK: - Accessibility

struct AccessibilityGapDemo: View {
    var variant: Int

    var body: some View {
        switch variant {
        case 0:
            HStack(spacing: 14) {
                Image(systemName: "heart.fill")
                    .font(.title2)
                    .foregroundStyle(.pink)
                    .accessibilityLabel("Favourite")
                    .accessibilityHint("Adds it to your saved items")

                Image(systemName: "star.fill")
                    .font(.title2)
                    .foregroundStyle(.yellow)
            }
        case 1:
            VStack(spacing: 10) {
                Text("Section heading")
                    .font(.headline)
                    .accessibilityAddTraits(.isHeader)

                Text("A row that VoiceOver reads as a button")
                    .accessibilityAddTraits(.isButton)
                    .accessibilityIdentifier("row.button")
            }
        case 2:
            VStack(spacing: 8) {
                Slider(value: .constant(0.6), in: 0...1)
                    .tint(Theme.accent)
                    .accessibilityLabel("Volume")
                    .accessibilityValue("60 percent")
            }
            .frame(width: 210)
        default:
            VStack(spacing: 8) {
                Text("Two elements, read as one")
                    .font(.subheadline)
                Text("with a combined label")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .accessibilityElement(children: .combine)
        }
    }
}

// MARK: - Navigation chrome

struct NavigationChromeDemo: View {
    var showsBackButtonHidden: Bool
    var largeTitle = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 8) {
                Text(showsBackButtonHidden ? "Back button hidden" : (largeTitle ? "Large title" : "Inline title"))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                NavigationLink("Go deeper") {
                    Text("Deeper screen")
                        .navigationBarBackButtonHidden(showsBackButtonHidden)
                        .navigationTitle("Deeper")
                }
                .font(.footnote.weight(.semibold))
                .foregroundStyle(Theme.accent)
            }
            .frame(maxWidth: .infinity)
            .navigationTitle("Title")
            .navigationBarTitleDisplayMode(largeTitle ? .large : .inline)
        }
        .frame(height: 180)
    }
}

// MARK: - Presentation

struct PresentationStyleDemo: View {
    @State private var showing = false

    var body: some View {
        Button("Present the sheet") { showing = true }
            .buttonStyle(.borderedProminent)
            .tint(Theme.accent)
            .sheet(isPresented: $showing) {
                VStack(spacing: 8) {
                    Text("A medium sheet")
                        .font(.headline)
                    Text("Rounded corners, its own background.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .presentationDetents([.medium])
                .presentationCornerRadius(28)
                .presentationBackground(.regularMaterial)
            }
    }
}

// MARK: - Scrolling

struct ScrollSnapDemo: View {
    var body: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: 12) {
                ForEach(0..<6, id: \.self) { index in
                    RoundedRectangle(cornerRadius: 16)
                        .fill(index.isMultiple(of: 2) ? Theme.accent : Color.pink)
                        .frame(width: 120, height: 100)
                }
            }
            .scrollTargetLayout()
            .padding(.horizontal, 16)
        }
        .scrollTargetBehavior(.viewAligned)
        .frame(height: 120)
    }
}

struct ScrollBounceDemo: View {
    var body: some View {
        ScrollView {
            Text("Short content")
                .font(.subheadline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 40)
        }
        .scrollBounceBehavior(.basedOnSize)
        .frame(height: 120)
    }
}

// MARK: - Search

struct SearchSuggestionsDemo: View {
    @State private var query = ""
    @State private var scope = 0

    private let items = ["Text", "Toggle", "TextField", "Image", "Picker"]

    private var matches: [String] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return items }
        return items.filter { $0.localizedCaseInsensitiveContains(trimmed) }
    }

    var body: some View {
        NavigationStack {
            List(matches, id: \.self) { item in
                Text(item)
            }
            .listStyle(.plain)
            .navigationTitle("Search")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $query, prompt: "Find a view")
            .searchScopes($scope) {
                Text("All").tag(0)
                Text("Views").tag(1)
            }
            .searchSuggestions {
                Text("TextField").searchCompletion("TextField")
                Text("Toggle").searchCompletion("Toggle")
            }
        }
        .frame(height: 210)
    }
}

// MARK: - Structure

struct DisclosureGapDemo: View {
    var body: some View {
        VStack(spacing: 10) {
            DisclosureGroup("Details") {
                Text("Hidden until you tap the chevron.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 6)
            }
            .font(.subheadline.weight(.medium))
            .tint(Theme.accent)
        }
        .padding(14)
        .frame(width: 230)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 14))
    }
}

struct MenuStyleDemo: View {
    var body: some View {
        Menu("Options") {
            Button("Rename") { }
            Button("Duplicate") { }
        }
        .menuStyle(.button)
        .buttonStyle(.bordered)
        .tint(Theme.accent)
    }
}

struct ListSectionSeparatorDemo: View {
    var body: some View {
        List {
            Section("Fruit") {
                Text("Pears")
                Text("Plums")
            }
            .listSectionSeparator(.hidden)

            Section("Done") {
                Text("Bread")
            }
        }
        .listStyle(.insetGrouped)
        .frame(height: 190)
    }
}

// MARK: - State

struct OnChangeInitialDemo: View {
    @State private var query = ""
    @State private var runs = 0

    var body: some View {
        VStack(spacing: 10) {
            TextField("Type", text: $query)
                .textFieldStyle(.roundedBorder)
                .frame(width: 200)

            Text("Runs: \(runs)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .onChange(of: query, initial: true) { _, _ in
            runs += 1
        }
    }
}

// MARK: - Drag and drop

struct DragDropDemo: View {
    @State private var dropped = "Nothing yet"

    var body: some View {
        VStack(spacing: 14) {
            RoundedRectangle(cornerRadius: 14)
                .fill(Theme.accent)
                .frame(width: 90, height: 60)
                .overlay {
                    Text("Drag me")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white)
                }
                .draggable("A card")

            RoundedRectangle(cornerRadius: 14)
                .strokeBorder(Theme.accent, style: StrokeStyle(lineWidth: 1.5, dash: [5]))
                .frame(width: 190, height: 60)
                .overlay {
                    Text(dropped)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .dropDestination(for: String.self) { items, _ in
                    dropped = items.first ?? "Dropped"
                    return true
                }
        }
    }
}

// MARK: - Liquid Glass

struct GlassIDDemo: View {
    @Namespace private var namespace

    var body: some View {
        GlassEffectContainer(spacing: 18) {
            HStack(spacing: 18) {
                Image(systemName: "square.and.pencil")
                    .font(.title3)
                    .padding(14)
                    .glassEffect(.regular.interactive(), in: .circle)
                    .glassEffectID("edit", in: namespace)

                Image(systemName: "heart.fill")
                    .font(.title3)
                    .foregroundStyle(.pink)
                    .padding(14)
                    .glassEffect(.regular, in: .circle)
                    .glassEffectID("like", in: namespace)
            }
        }
    }
}


#Preview("Coverage demos") {
    ScrollView {
        VStack(spacing: 24) {
            AccessibilityGapDemo(variant: 0)
            NavigationChromeDemo(showsBackButtonHidden: false)
            PresentationStyleDemo()
            ScrollSnapDemo()
            ScrollBounceDemo()
            SearchSuggestionsDemo()
            DisclosureGapDemo()
            MenuStyleDemo()
            ListSectionSeparatorDemo()
            OnChangeInitialDemo()
            DragDropDemo()
            GlassIDDemo()
        }
        .padding(20)
    }
    .previewStores()
}
