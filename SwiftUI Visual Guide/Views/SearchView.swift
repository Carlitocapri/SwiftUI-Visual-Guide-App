//
//  SearchView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// The two things the search can present: the note editor, and a how-to answer.
private enum SearchSheet: Identifiable {
    case note(Lesson)
    case solution(Solution)

    var id: String {
        switch self {
        case .note(let lesson): return "note-\(lesson.id)"
        case .solution(let solution): return "solution-\(solution.id)"
        }
    }
}

struct SearchView: View {
    @EnvironmentObject private var notes: NotesStore

    @State private var query = ""
    @State private var activeSheet: SearchSheet?
    @FocusState private var typing: Bool

    private let suggestions = [
        "put text in the background",
        "make a card",
        "round the corners",
        "animate a shape",
        "show an icon"
    ]

    private var trimmed: String {
        query.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var queryWords: [String] {
        SearchTerms.terms(trimmed)
    }

    /// Scores the query against a set of fields. Every word must appear
    /// somewhere, and a hit in a field that names the thing counts for more
    /// than one buried in its description.
    private func relevance(_ fields: [(text: String, weight: Int)]) -> Int? {
        let lowered = fields.map { (text: $0.text.lowercased(), weight: $0.weight) }
        let terms = queryWords.isEmpty ? [trimmed.lowercased()] : queryWords

        var total = 0

        for term in terms {
            var best = 0

            for field in lowered where field.text.contains(term) {
                best = max(best, field.weight)
            }

            guard best > 0 else { return nil }

            total += best
        }

        if lowered.contains(where: { $0.text == trimmed.lowercased() }) {
            total += 12
        }

        return total
    }

    private var solutions: [Solution] {
        guard !trimmed.isEmpty else { return [] }
        return Solutions.match(trimmed)
    }

    private var lessons: [Lesson] {
        guard !trimmed.isEmpty else { return [] }

        return Curriculum.allLessons
            .compactMap { lesson -> (score: Int, lesson: Lesson)? in
                guard let score = relevance([
                    (lesson.title, 6),
                    (lesson.subtitle, 4),
                    (lesson.bullets.joined(separator: " "), 2),
                    (lesson.tip ?? "", 1)
                ]) else {
                    return nil
                }

                return (score, lesson)
            }
            .sorted { $0.score > $1.score }
            .map { $0.lesson }
    }

    private var entries: [GlossaryEntry] {
        guard !trimmed.isEmpty else { return [] }

        return Glossary.entries
            .compactMap { entry -> (score: Int, entry: GlossaryEntry)? in
                guard let score = relevance([
                    (entry.name, 8),
                    (entry.signature, 3),
                    (entry.note, 2),
                    (entry.category, 1)
                ]) else {
                    return nil
                }

                return (score, entry)
            }
            .sorted { $0.score > $1.score }
            .map { $0.entry }
    }

    private var examples: [ExampleScreen] {
        guard !trimmed.isEmpty else { return [] }

        return ExampleScreens.all
            .compactMap { screen -> (score: Int, screen: ExampleScreen)? in
                guard let score = relevance([
                    (screen.name, 8),
                    (screen.summary, 2)
                ]) else {
                    return nil
                }

                return (score, screen)
            }
            .sorted { $0.score > $1.score }
            .map { $0.screen }
    }

    private var noteResults: [LessonNote] {
        guard !trimmed.isEmpty else { return [] }

        return notes.notes
            .compactMap { note -> (score: Int, note: LessonNote)? in
                guard let score = relevance([
                    (note.text, 4),
                    (lesson(for: note)?.title ?? "", 2)
                ]) else {
                    return nil
                }

                return (score, note)
            }
            .sorted { lhs, rhs in
                if lhs.score != rhs.score { return lhs.score > rhs.score }
                return lhs.note.updatedAt > rhs.note.updatedAt
            }
            .map { $0.note }
    }

    private var hasResults: Bool {
        !solutions.isEmpty || !lessons.isEmpty || !entries.isEmpty
            || !examples.isEmpty || !noteResults.isEmpty
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("Search")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundStyle(.primary)

                searchField

                if trimmed.isEmpty {
                    hint
                } else if !hasResults {
                    ContentUnavailableView.search(text: trimmed)
                        .padding(.top, 20)

                    suggestionsBlock
                } else {
                    if !solutions.isEmpty { solutionsSection }
                    if !lessons.isEmpty { lessonsSection }
                    if !entries.isEmpty { entriesSection }
                    if !examples.isEmpty { examplesSection }
                    if !noteResults.isEmpty { notesSection }

                    footer
                }
            }
            .padding(20)
            .padding(.bottom, 40)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .scrollDismissesKeyboard(.immediately)
        .contentShape(Rectangle())
        .onTapGesture { typing = false }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(item: $activeSheet) { sheet in
            switch sheet {
            case .note(let lesson):
                LessonNoteEditor(
                    lesson: lesson,
                    initialText: notes.note(for: lesson.id)?.text ?? ""
                )
            case .solution(let solution):
                SolutionDetailView(solution: solution)
            }
        }
    }

    // MARK: - Field

    private var searchField: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .font(.title3)
                .foregroundStyle(Theme.accent)

            TextField("Describe what you want to make", text: $query)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.search)
                .focused($typing)
                .onSubmit { typing = false }

            if !query.isEmpty {
                Button {
                    query = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(Color(uiColor: .tertiaryLabel))
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Clear the search")
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(Theme.accent.opacity(0.08), in: .rect(cornerRadius: 16))
    }

    private var hint: some View {
        VStack(spacing: 16) {
            VStack(spacing: 10) {
                Image(systemName: "text.bubble")
                    .font(.largeTitle)
                    .foregroundStyle(Theme.accent.opacity(0.4))

                Text("Describe what you are trying to do, in your own words.")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.primary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)

                Text("Ask for \u{201C}put text in the background\u{201D} and you get the code, the explanation and the cheat sheet entries behind it — or search lessons, the cheat sheet, example screens and your notes by name.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
            }

            suggestionsBlock
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 40)
    }

    private var suggestionsBlock: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("TRY ASKING")
                .font(.caption2.weight(.bold))
                .tracking(1.2)
                .foregroundStyle(.secondary)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(suggestions, id: \.self) { suggestion in
                        Button {
                            query = suggestion
                        } label: {
                            Text(suggestion)
                                .font(.footnote.weight(.medium))
                                .foregroundStyle(Theme.accent)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(Theme.accent.opacity(0.10), in: .capsule)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.vertical, 2)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: - Sections

    private var solutionsSection: some View {
        section("How to") {
            ForEach(solutions.indices, id: \.self) { index in
                let solution = solutions[index]

                Button {
                    activeSheet = .solution(solution)
                } label: {
                    solutionRow(solution)
                }
                .buttonStyle(.plain)
                .accessibilityHint("Opens the answer and its code")

                if index < solutions.count - 1 { divider }
            }
        }
    }

    private var lessonsSection: some View {
        section("Lessons") {
            ForEach(lessons.indices, id: \.self) { index in
                let lesson = lessons[index]

                NavigationLink {
                    LessonView(lesson: lesson)
                } label: {
                    resultRow(
                        symbol: "play.fill",
                        circular: true,
                        title: lesson.title,
                        subtitle: lesson.subtitle
                    )
                }
                .buttonStyle(.plain)

                if index < lessons.count - 1 { divider }
            }
        }
    }

    private var entriesSection: some View {
        section("Cheat sheet") {
            ForEach(entries.indices, id: \.self) { index in
                let entry = entries[index]

                NavigationLink {
                    GlossaryDetailView(entry: entry)
                } label: {
                    resultRow(
                        symbol: "chevron.left.forwardslash.chevron.right",
                        title: entry.name,
                        subtitle: entry.signature,
                        subtitleMonospaced: true
                    )
                }
                .buttonStyle(.plain)

                if index < entries.count - 1 { divider }
            }
        }
    }

    private var examplesSection: some View {
        section("Example screens") {
            ForEach(examples.indices, id: \.self) { index in
                let screen = examples[index]

                NavigationLink {
                    ExampleScreenViewer(screen: screen)
                } label: {
                    resultRow(
                        symbol: "rectangle.on.rectangle.angled",
                        title: screen.name,
                        subtitle: screen.summary
                    )
                }
                .buttonStyle(.plain)

                if index < examples.count - 1 { divider }
            }
        }
    }

    private var notesSection: some View {
        section("Notes") {
            ForEach(noteResults.indices, id: \.self) { index in
                let note = noteResults[index]

                Button {
                    if let lesson = lesson(for: note) {
                        activeSheet = .note(lesson)
                    }
                } label: {
                    resultRow(
                        symbol: "note.text",
                        title: lesson(for: note)?.title ?? "Note",
                        subtitle: note.text,
                        trailing: relativeDate(note.updatedAt)
                    )
                }
                .buttonStyle(.plain)
                .accessibilityHint("Opens the note editor")

                if index < noteResults.count - 1 { divider }
            }
        }
    }

    private var footer: some View {
        Text("Searches \(Curriculum.lessonCount) lessons, \(Glossary.entries.count) cheat sheet entries, \(Solutions.all.count) how-to answers and your notes.")
            .font(.footnote)
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .padding(.top, 8)
    }

    // MARK: - Pieces

    private func section<Content: View>(
        _ title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.title3.weight(.bold))
                .foregroundStyle(.secondary)

            VStack(spacing: 0) {
                content()
            }
            .padding(.vertical, 2)
            .background(
                Color(uiColor: .secondarySystemGroupedBackground),
                in: .rect(cornerRadius: 20)
            )
        }
    }

    private func solutionRow(_ solution: Solution) -> some View {
        HStack(spacing: 12) {
            Image(systemName: "lightbulb.fill")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Theme.accent)
                .frame(width: 44, height: 44)
                .background(Theme.accent.opacity(0.12), in: .rect(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 3) {
                Text(solution.title)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(.primary)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)

                Text(LocalizedStringKey(solution.summary))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 6)

            Image(systemName: "arrow.up.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(Theme.accent)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .contentShape(Rectangle())
    }

    private func resultRow(
        symbol: String,
        circular: Bool = false,
        title: String,
        subtitle: String,
        subtitleMonospaced: Bool = false,
        trailing: String? = nil
    ) -> some View {
        HStack(spacing: 12) {
            iconTile(symbol: symbol, circular: circular)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .lineLimit(1)

                Text(subtitle)
                    .font(subtitleMonospaced ? .system(size: 12, design: .monospaced) : .caption)
                    .foregroundStyle(subtitleMonospaced ? Theme.accent : Color.secondary)
                    .lineLimit(1)
            }

            Spacer(minLength: 6)

            if let trailing {
                Text(trailing)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .contentShape(Rectangle())
    }

    private func iconTile(symbol: String, circular: Bool) -> some View {
        Group {
            if circular {
                Image(systemName: symbol)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Theme.accent)
                    .frame(width: 42, height: 42)
                    .background(Theme.accent.opacity(0.12), in: .circle)
            } else {
                Image(systemName: symbol)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(Theme.accent)
                    .frame(width: 44, height: 44)
                    .background(Theme.accent.opacity(0.12), in: .rect(cornerRadius: 12))
            }
        }
    }

    private var divider: some View {
        Rectangle()
            .fill(Color.primary.opacity(0.06))
            .frame(height: 1)
            .padding(.leading, 62)
    }

    private func lesson(for note: LessonNote) -> Lesson? {
        Curriculum.allLessons.first { $0.id == note.lessonID }
    }

    private func relativeDate(_ date: Date) -> String {
        date.formatted(.relative(presentation: .named, unitsStyle: .wide))
    }
}

#Preview {
    NavigationStack {
        SearchView()
            .previewStores()
    }
}
