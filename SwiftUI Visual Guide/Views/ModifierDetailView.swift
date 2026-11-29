//
//  ModifierDetailView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct ModifierDetailView: View {
    let entry: ModifierEntry

    @Environment(\.colorScheme) private var scheme
    @State private var values: DemoValues

    init(entry: ModifierEntry) {
        self.entry = entry
        _values = State(initialValue: entry.initial)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                header
                ComparePair(after: entry.after(values), height: 232)

                Text(caption)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                if !entry.params.isEmpty {
                    ParameterControls(values: $values, params: entry.params)
                }

                codeSection
                deeperSection
            }
            .padding(20)
            .padding(.bottom, 24)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle(entry.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if !entry.params.isEmpty {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        withAnimation(.snappy) { values = entry.initial }
                    } label: {
                        Image(systemName: "arrow.counterclockwise")
                    }
                    .disabled(values == entry.initial)
                    .accessibilityLabel("Reset the effect")
                }
            }
        }
    }

    private var caption: String {
        let base = "The tile above is the view with \(entry.name) applied."
        return entry.isAdjustable ? base + " Move a control to watch it change." : base
    }

    private var code: String {
        entry.codeFor?(values) ?? entry.code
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

            Text(entry.summary)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 2)
        }
    }

    private var codeSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Code", systemImage: "chevron.left.forwardslash.chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            ScrollView(.horizontal, showsIndicators: false) {
                Text(CodeHighlighter.highlight(code, scheme: scheme))
                    .font(.system(size: 13, weight: .regular, design: .monospaced))
                    .lineSpacing(3)
                    .textSelection(.enabled)
                    .padding(14)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.codeBackground(scheme), in: .rect(cornerRadius: 16))
            .overlay {
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(Color.primary.opacity(0.07), lineWidth: 1)
            }
        }
    }

    // MARK: - Deeper

    private var glossaryEntry: GlossaryEntry? {
        Glossary.entries.first { $0.name == entry.name }
    }

    private var lesson: Lesson? {
        guard let name = glossaryEntry?.name,
              let lessonID = GlossaryLibrary.demo(for: name)?.lessonID else {
            return nil
        }

        return Curriculum.allLessons.first { $0.id == lessonID }
    }

    private var deeperSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Go deeper", systemImage: "arrow.triangle.branch")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            if let glossaryEntry {
                linkRow(
                    "text.book.closed",
                    "Open in the cheat sheet",
                    glossaryEntry.name,
                    destination: AnyView(GlossaryDetailView(entry: glossaryEntry))
                )
            }

            if let lesson {
                linkRow(
                    "book.pages",
                    "Read the lesson",
                    lesson.title,
                    destination: AnyView(LessonView(lesson: lesson))
                )
            }

            HStack(spacing: 10) {
                OpenInPlaygroundButton(code: code)

                Text("Try the modifier yourself.")
                    .font(.caption2)
                    .foregroundStyle(.secondary)

                Spacer(minLength: 0)
            }
            .padding(.top, 2)
        }
        .padding(.top, 4)
    }

    private func linkRow(
        _ symbol: String,
        _ title: String,
        _ detail: String,
        destination: AnyView
    ) -> some View {
        NavigationLink {
            destination
        } label: {
            HStack(spacing: 12) {
                Image(systemName: symbol)
                    .font(.system(size: 17))
                    .foregroundStyle(Theme.accent)
                    .frame(width: 34, height: 34)
                    .background(Theme.accent.opacity(0.12), in: .rect(cornerRadius: 10))

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)

                    Text(detail)
                        .font(.caption.monospaced())
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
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
}

#Preview {
    NavigationStack {
        ModifierDetailView(entry: ModifierLibrary.entries[4])
            .previewStores()
    }
}
