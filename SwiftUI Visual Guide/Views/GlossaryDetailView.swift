//
//  GlossaryDetailView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct GlossaryDetailView: View {
    let entry: GlossaryEntry

    @EnvironmentObject private var progress: ProgressStore

    @State private var values: DemoValues

    private let demo: GlossaryDemo?
    private let variantGroups: [GlossaryVariantGroup]

    init(entry: GlossaryEntry) {
        self.entry = entry

        let resolved = GlossaryLibrary.demo(for: entry.name)
        self.demo = resolved
        self.variantGroups = resolved?.variantGroups ?? []
        _values = State(initialValue: resolved?.initial ?? DemoValues())
    }

    private var lesson: Lesson? {
        guard let lessonID = demo?.lessonID else { return nil }
        return Curriculum.allLessons.first { $0.id == lessonID }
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
                        variantsSection(variantGroups)
                    }

                    if !demo.params.isEmpty {
                        Text("Tap the example, or move the controls, to see it change.")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)

                        ParameterControls(values: $values, params: demo.params)
                    }
                }

                noteCard

                if let lesson {
                    lessonLink(lesson)
                }
            }
            .padding(20)
            .padding(.bottom, 24)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle(entry.name)
        .navigationBarTitleDisplayMode(.inline)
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
                        withAnimation(.snappy) { values = demo.initial }
                    } label: {
                        Image(systemName: "arrow.counterclockwise")
                    }
                    .disabled(values == demo.initial)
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

                Text("Every setting of this modifier, side by side.")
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
                            variantTile(variant)
                        }
                    }
                }
            }
        }
    }

    private func variantTile(_ variant: GlossaryVariant) -> some View {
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
                        .strokeBorder(Color.primary.opacity(0.06), lineWidth: 1)
                }
                .allowsHitTesting(false)
            }
            .frame(height: 108)

            Text(variant.label)
                .font(.caption2.weight(.medium))
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    NavigationStack {
        GlossaryDetailView(entry: Glossary.entries[14])
            .environmentObject(ProgressStore())
    }
}
