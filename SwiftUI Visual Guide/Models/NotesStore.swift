//
//  NotesStore.swift
//  SwiftUI Visual Guide
//

import Foundation
import Combine

/// One saved note, tied to the lesson it was written about.
struct LessonNote: Codable, Identifiable, Equatable {
    var id: String { lessonID }
    let lessonID: String
    var text: String
    var updatedAt: Date
}

/// The reader's lesson notes, kept between launches.
final class NotesStore: ObservableObject {
    @Published private(set) var notes: [LessonNote] = []

    private let storageKey = "lesson.notes"

    init() {
        if let data = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode([LessonNote].self, from: data) {
            notes = decoded
        }
    }

    func note(for lessonID: String) -> LessonNote? {
        notes.first { $0.lessonID == lessonID }
    }

    /// Saves a note, or removes it when the text is empty.
    func save(_ text: String, for lessonID: String) {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)

        if trimmed.isEmpty {
            delete(lessonID: lessonID)
            return
        }

        if let index = notes.firstIndex(where: { $0.lessonID == lessonID }) {
            notes[index].text = trimmed
            notes[index].updatedAt = Date()
        } else {
            notes.append(LessonNote(lessonID: lessonID, text: trimmed, updatedAt: Date()))
        }

        persist()
    }

    func delete(lessonID: String) {
        notes.removeAll { $0.lessonID == lessonID }
        persist()
    }

    private func persist() {
        guard let data = try? JSONEncoder().encode(notes) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }
}
