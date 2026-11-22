//
//  GlossaryDetailView.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import UIKit

struct GlossaryDetailView: View {
    let entry: GlossaryEntry

    @EnvironmentObject private var progress: ProgressStore
    @Environment(\.colorScheme) private var colorScheme

    @State private var values: DemoValues
    @State private var selectedID: String?
    @State private var copied = false

    private let demo: GlossaryDemo?
    private let variantGroups: [GlossaryVariantGroup]

    init(entry: GlossaryEntry) {
        self.entry = entry

        let resolved = GlossaryLibrary.demo(for: entry.name)
        let groups = resolved?.variantGroups ?? []
        let initial = resolved?.initial ?? DemoValues()

        self.demo = resolved
        self.variantGroups = groups
        _values = State(initialValue: initial)

        // Start on the tile that matches the values the example opens with.
        let matching = groups
            .flatMap { $0.variants }
            .first { $0.values == initial }

        _selectedID = State(initialValue: matching?.id)
    }

    private var lesson: Lesson? {
        guard let lessonID = demo?.lessonID else { return nil }
        return Curriculum.allLessons.first { $0.id == lessonID }
    }

    /// The controls that stay useful beside the effect tiles: free text only.
    private var manualParams: [ParamSpec] {
        guard let demo else { return [] }
        guard !variantGroups.isEmpty else { return demo.params }

        return demo.params.filter { param in
            if case .text = param { return true }
            return false
        }
    }

    private var currentCode: String {
        demo?.code?(values) ?? entry.signature
    }

    /// The tile that matches the values the example opens with.
    private var initialSelection: String? {
        variantGroups
            .flatMap { $0.variants }
            .first { $0.values == (demo?.initial ?? DemoValues()) }?
            .id
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                header

                if let demo {
                    PreviewCanvas {
                        demo.view(values)
                    }
                    .animation(.snappy, value: values)

                    if !variantGroups.isEmpty {
                        Text("Tap an example to try it.")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)

                        variantsSection(variantGroups)
                    }

                    if !manualParams.isEmpty {
                        if variantGroups.isEmpty {
                            Text("Tap the example, or move the controls, to see it change.")
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }

                        ParameterControls(values: $values, params: manualParams)
                    }
                } else {
                    GlossarySignatureCard(entry: entry)
                }

                noteCard

                if let modifierPage {
                    sideBySideLink(modifierPage)
                }

                if let lesson {
                    lessonLink(lesson)
                }

                codeCard
            }
            .padding(20)
            .padding(.bottom, 24)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle(entry.name)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            progress.recordEntryOpen(entry.name)
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    withAnimation(.snappy) { progress.toggleStar(entry.name) }
                } label: {
                    Image(systemName: progress.isStarred(entry.name) ? "star.fill" : "star")
                }
                .tint(Theme.accent)
                .accessibilityLabel(
                    progress.isStarred(entry.name) ? "Remove from favourites" : "Star this entry"
                )
            }

            if let demo, !demo.params.isEmpty {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        withAnimation(.snappy) {
                            values = demo.initial
                            selectedID = initialSelection
                        }
                    } label: {
                        Image(systemName: "arrow.counterclockwise")
                    }
                    .disabled(values == demo.initial && selectedID == initialSelection)
                    .accessibilityLabel("Reset the example")
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(entry.name)
                .font(.system(size: 24, weight: .bold, design: .monospaced))
                .foregroundStyle(.primary)

            Text(entry.signature)
                .font(.system(size: 13, design: .monospaced))
                .foregroundStyle(Theme.accent)
                .fixedSize(horizontal: false, vertical: true)

            Text(entry.category.uppercased())
                .font(.caption2.weight(.bold))
                .tracking(1.2)
                .foregroundStyle(.secondary)
                .padding(.top, 2)
        }
    }

    private var modifierPage: ModifierEntry? {
        ModifierLibrary.entries.first { $0.name == entry.name }
    }

    private func sideBySideLink(_ modifier: ModifierEntry) -> some View {
        NavigationLink {
            ModifierDetailView(entry: modifier)
        } label: {
            HStack(spacing: 12) {
                Image(systemName: "rectangle.split.3x1.fill")
                    .font(.system(size: 17))
                    .foregroundStyle(Theme.accent)
                    .frame(width: 34, height: 34)
                    .background(Theme.accent.opacity(0.12), in: .rect(cornerRadius: 10))

                VStack(alignment: .leading, spacing: 2) {
                    Text("See it side by side")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)

                    Text("Before and after, with controls")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer(minLength: 0)

                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.tertiary)
            }
            .padding(12)
            .background(
                Color(uiColor: .secondarySystemGroupedBackground),
                in: .rect(cornerRadius: 16)
            )
        }
        .buttonStyle(.plain)
    }

    private var noteCard: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "text.book.closed.fill")
                .font(.subheadline)
                .foregroundStyle(Theme.accent)
                .padding(.top, 1)

            Text(LocalizedStringKey(entry.note))
                .font(.subheadline)
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.accent.opacity(0.08), in: .rect(cornerRadius: 14))
    }

    private func lessonLink(_ lesson: Lesson) -> some View {
        NavigationLink {
            LessonView(lesson: lesson)
        } label: {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 3) {
                    Text("TAUGHT IN")
                        .font(.caption2.weight(.bold))
                        .tracking(1.2)
                        .foregroundStyle(.secondary)

                    Text(lesson.title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)

                    if let chapter = Curriculum.chapter(for: lesson) {
                        Text(chapter.title)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer(minLength: 0)

                Image(systemName: "arrow.right")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(Theme.accent)
            }
            .padding(14)
            .frame(maxWidth: .infinity)
            .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 16))
        }
        .buttonStyle(.plain)
    }

    // MARK: - All effects

    private func variantsSection(_ groups: [GlossaryVariantGroup]) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            VStack(alignment: .leading, spacing: 2) {
                Text("All effects")
                    .font(.title3.weight(.bold))
                    .foregroundStyle(.primary)

                Text("Tap one to apply it and see its code.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            ForEach(groups) { group in
                VStack(alignment: .leading, spacing: 8) {
                    Text(group.title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.secondary)

                    LazyVGrid(
                        columns: [
                            GridItem(.flexible(), spacing: 10),
                            GridItem(.flexible(), spacing: 10)
                        ],
                        spacing: 10
                    ) {
                        ForEach(group.variants) { variant in
                            Button {
                                withAnimation(.snappy) {
                                    var updated = values
                                    variant.apply(&updated)
                                    values = updated
                                    selectedID = variant.id
                                }
                            } label: {
                                variantTile(variant, isSelected: isSelected(variant))
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel("Show \(variant.label)")
                            .accessibilityAddTraits(isSelected(variant) ? .isSelected : [])
                        }
                    }
                }
            }
        }
    }

    private func isSelected(_ variant: GlossaryVariant) -> Bool {
        selectedID == variant.id
    }

    private func variantTile(_ variant: GlossaryVariant, isSelected: Bool) -> some View {
        VStack(spacing: 6) {
            GeometryReader { proxy in
                let scale = min(proxy.size.width / 300, 108 / 220)

                ZStack {
                    CanvasBackground()

                    variant.view
                        .frame(width: 300, height: 220)
                        .scaleEffect(scale)
                }
                .frame(width: proxy.size.width, height: 108)
                .clipShape(.rect(cornerRadius: 16))
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(
                            isSelected ? Theme.accent : Color.primary.opacity(0.06),
                            lineWidth: isSelected ? 2 : 1
                        )
                }
                .overlay(alignment: .topTrailing) {
                    if isSelected {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.title3)
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(.white, Theme.accent)
                            .padding(6)
                    }
                }
                .allowsHitTesting(false)
            }
            .frame(height: 108)

            Text(variant.label)
                .font(.caption2.weight(isSelected ? .semibold : .medium))
                .foregroundStyle(isSelected ? Theme.accent : Color.secondary)
                .lineLimit(1)
        }
        .contentShape(Rectangle())
    }

    // MARK: - Code

    private var codeCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Text("CODE")
                    .font(.caption2.weight(.bold))
                    .tracking(1.2)
                    .foregroundStyle(.secondary)

                Spacer(minLength: 0)

                OpenInPlaygroundButton(code: currentCode)

                Button {
                    copy()
                } label: {
                    Image(systemName: copied ? "checkmark" : "doc.on.doc")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(Theme.accent)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(copied ? "Code copied" : "Copy the code")
            }

            Text(CodeHighlighter.highlight(currentCode, scheme: colorScheme))
                .font(.system(size: 13, design: .monospaced))
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
                .textSelection(.enabled)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.codeBackground(colorScheme), in: .rect(cornerRadius: 18))
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .strokeBorder(Theme.hairline(colorScheme), lineWidth: 1)
        }
        .animation(.snappy, value: currentCode)
    }

    private func copy() {
        UIPasteboard.general.string = currentCode

        withAnimation(.snappy) { copied = true }

        Task {
            try? await Task.sleep(for: .seconds(1.6))

            withAnimation(.snappy) { copied = false }
        }
    }
}

#Preview {
    NavigationStack {
        GlossaryDetailView(entry: Glossary.entries[14])
            .environmentObject(ProgressStore())
    }
}
