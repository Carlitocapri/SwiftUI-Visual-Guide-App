//
//  NotebookView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct NoteGroup: Identifiable {
    let id: String
    let title: String
    let tint: Color
    let notes: [LessonNote]
}

struct NotebookEditTarget: Identifiable {
    let lesson: Lesson
    var id: String { lesson.id }
}

struct NotebookView: View {
    @EnvironmentObject private var notes: NotesStore

    @State private var query = ""
    @State private var editing: NotebookEditTarget?

    private var trimmedQuery: String {
        query.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var filtered: [LessonNote] {
        let q = trimmedQuery
        guard !q.isEmpty else { return notes.notes }

        return notes.notes.filter { note in
            let title = lesson(for: note)?.title ?? ""
            return note.text.localizedCaseInsensitiveContains(q)
                || title.localizedCaseInsensitiveContains(q)
        }
    }

    private var groups: [NoteGroup] {
        let visible = filtered

        return Curriculum.chapters.compactMap { chapter in
            let chapterNotes = visible
                .filter { note in chapter.lessons.contains { $0.id == note.lessonID } }
                .sorted { $0.updatedAt > $1.updatedAt }

            guard !chapterNotes.isEmpty else { return nil }
            return NoteGroup(id: chapter.id, title: chapter.title, tint: chapter.tint, notes: chapterNotes)
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                header
                searchField

                if notes.notes.isEmpty {
                    emptyState
                } else if groups.isEmpty {
                    ContentUnavailableView.search(text: trimmedQuery)
                        .padding(.top, 40)
                } else {
                    ForEach(groups) { group in
                        section(group)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 6)
            .padding(.bottom, 40)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(item: $editing) { target in
            LessonNoteEditor(
                lesson: target.lesson,
                initialText: notes.note(for: target.lesson.id)?.text ?? ""
            )
        }
    }

    // MARK: - Header

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Notebook")
                .font(.system(size: 34, weight: .bold))
                .foregroundStyle(.primary)

            Text("Everything you wrote down, in one place.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private var searchField: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .font(.title3)
                .foregroundStyle(Theme.accent)

            TextField("Search your notes", text: $query)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

            if !query.isEmpty {
                Button {
                    query = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.tertiary)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Clear the search")
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 13)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 16))
    }

    // MARK: - Sections

    private func section(_ group: NoteGroup) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Circle()
                    .fill(group.tint)
                    .frame(width: 9, height: 9)

                Text(group.title)
                    .font(.title3.weight(.bold))
                    .foregroundStyle(.primary)
            }
            .padding(.top, 4)

            ForEach(group.notes) { note in
                SwipeToRemove(onRemove: {
                    withAnimation(.snappy) {
                        notes.delete(lessonID: note.lessonID)
                    }
                }) {
                    noteCard(note)
                        .onTapGesture {
                            if let lesson = lesson(for: note) {
                                editing = NotebookEditTarget(lesson: lesson)
                            }
                        }
                }
            }
        }
    }

    private func noteCard(_ note: LessonNote) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text(lesson(for: note)?.title ?? "Lesson")
                    .font(.headline)
                    .foregroundStyle(.primary)

                Spacer(minLength: 8)

                Text(relativeDate(note.updatedAt))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Text(note.text)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(3)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 18))
    }

    // MARK: - Empty

    private var emptyState: some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Theme.accent.opacity(0.10))
                    .frame(width: 132, height: 132)

                Image(systemName: "pencil.tip")
                    .font(.system(size: 52))
                    .foregroundStyle(Theme.accent)
            }

            Text("No notes yet — open a lesson and tap Note.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 60)
    }

    // MARK: - Helpers

    private func lesson(for note: LessonNote) -> Lesson? {
        Curriculum.allLessons.first { $0.id == note.lessonID }
    }

    private func relativeDate(_ date: Date) -> String {
        date.formatted(.relative(presentation: .named, unitsStyle: .wide))
    }
}

#Preview {
    NavigationStack {
        NotebookView()
            .environmentObject(NotesStore())
    }
}
