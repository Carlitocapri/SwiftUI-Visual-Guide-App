//
//  SearchView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct SearchView: View {
    @EnvironmentObject private var notes: NotesStore

    @State private var query = ""
    @State private var editingNote: NotebookEditTarget?

    private var trimmed: String {
        query.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var lessons: [Lesson] {
        guard !trimmed.isEmpty else { return [] }
        let q = trimmed

        return Curriculum.allLessons.filter { lesson in
            lesson.title.localizedCaseInsensitiveContains(q)
                || lesson.subtitle.localizedCaseInsensitiveContains(q)
                || lesson.bullets.contains { $0.localizedCaseInsensitiveContains(q) }
                || (lesson.tip?.localizedCaseInsensitiveContains(q) ?? false)
        }
    }

    private var entries: [GlossaryEntry] {
        guard !trimmed.isEmpty else { return [] }
        let q = trimmed

        return Glossary.entries.filter { entry in
            entry.name.localizedCaseInsensitiveContains(q)
                || entry.signature.localizedCaseInsensitiveContains(q)
                || entry.note.localizedCaseInsensitiveContains(q)
        }
    }

    private var examples: [ExampleScreen] {
        guard !trimmed.isEmpty else { return [] }
        let q = trimmed

        return ExampleScreens.all.filter { screen in
            screen.name.localizedCaseInsensitiveContains(q)
                || screen.summary.localizedCaseInsensitiveContains(q)
        }
    }

    private var noteResults: [LessonNote] {
        guard !trimmed.isEmpty else { return [] }
        let q = trimmed

        return notes.notes
            .filter { note in
                note.text.localizedCaseInsensitiveContains(trimmed)
                    || (lesson(for: note)?.title.localizedCaseInsensitiveContains(q) ?? false)
            }
            .sorted { $0.updatedAt > $1.updatedAt }
    }

    private var hasResults: Bool {
        !lessons.isEmpty || !entries.isEmpty || !examples.isEmpty || !noteResults.isEmpty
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
                        .padding(.top, 30)
                } else {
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
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(item: $editingNote) { target in
            LessonNoteEditor(
                lesson: target.lesson,
                initialText: notes.note(for: target.lesson.id)?.text ?? ""
            )
        }
    }

    // MARK: - Field

    private var searchField: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .font(.title3)
                .foregroundStyle(Theme.accent)

            TextField("Lessons, cheat sheet, notes", text: $query)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.search)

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
        VStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .font(.largeTitle)
                .foregroundStyle(Theme.accent.opacity(0.4))

            Text("Search lessons, the cheat sheet, example screens and your notes.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 60)
    }

    // MARK: - Sections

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
                        editingNote = NotebookEditTarget(lesson: lesson)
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
        Text("Searches \(Curriculum.lessonCount) lessons, \(Glossary.entries.count) cheat sheet entries and your notes.")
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
            .environmentObject(NotesStore())
            .environmentObject(ProgressStore())
            .environmentObject(SessionSettings())
    }
}
