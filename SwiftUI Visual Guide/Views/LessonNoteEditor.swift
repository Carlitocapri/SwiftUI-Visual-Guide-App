//
//  LessonNoteEditor.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// The small editor behind the Note button and the notebook rows.
struct LessonNoteEditor: View {
    @EnvironmentObject private var notes: NotesStore
    @Environment(\.dismiss) private var dismiss

    let lesson: Lesson

    @State private var text: String
    @FocusState private var focused: Bool

    init(lesson: Lesson, initialText: String) {
        self.lesson = lesson
        _text = State(initialValue: initialText)
    }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 10) {
                Text(lesson.title)
                    .font(.headline)
                    .foregroundStyle(.primary)

                TextEditor(text: $text)
                    .font(.body)
                    .focused($focused)
                    .scrollContentBackground(.hidden)
                    .padding(8)
                    .frame(minHeight: 140)
                    .background(
                        Color(uiColor: .secondarySystemGroupedBackground),
                        in: .rect(cornerRadius: 12)
                    )
                    .overlay {
                        RoundedRectangle(cornerRadius: 12)
                            .strokeBorder(Color.primary.opacity(0.06), lineWidth: 1)
                    }

                Text("Notes are saved on this device.")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            .padding(20)
            .navigationTitle("Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        notes.save(text, for: lesson.id)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                    .disabled(canSave == false)
                }
            }
            .onAppear { focused = true }
        }
        .presentationDetents([.medium, .large])
    }

    private var canSave: Bool {
        !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            || notes.note(for: lesson.id) != nil
    }
}


#Preview {
    LessonNoteEditor(lesson: FoundationsChapter.textLesson, initialText: "")
        .previewStores()
}
