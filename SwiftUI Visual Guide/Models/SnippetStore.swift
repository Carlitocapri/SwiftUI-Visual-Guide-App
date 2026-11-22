//
//  SnippetStore.swift
//  SwiftUI Visual Guide
//
//  Named snippets the reader keeps in the code lab.
//

import Foundation

struct CodeSnippet: Identifiable, Codable, Equatable {
    var id = UUID()
    var name: String
    var source: String
    var savedAt: Date

    /// The first non-empty line, for the shelf.
    var firstLine: String {
        source
            .split(separator: "\n")
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .first { !$0.isEmpty } ?? ""
    }
}

/// Keeps the code lab's named snippets between launches.
final class SnippetStore: ObservableObject {
    @Published private(set) var snippets: [CodeSnippet] = []

    private let storageKey = "codeLab.snippets"

    init() {
        if let data = UserDefaults.standard.data(forKey: storageKey),
           let saved = try? JSONDecoder().decode([CodeSnippet].self, from: data) {
            snippets = saved
        }
    }

    /// Saves under a name, replacing a snippet of the same name.
    func save(name: String, source: String) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let finalName = trimmed.isEmpty ? "Untitled snippet" : trimmed

        if let index = snippets.firstIndex(where: { $0.name.caseInsensitiveCompare(finalName) == .orderedSame }) {
            snippets[index].source = source
            snippets[index].savedAt = Date()
        } else {
            snippets.insert(
                CodeSnippet(name: finalName, source: source, savedAt: Date()),
                at: 0
            )
        }

        persist()
    }

    func rename(_ id: UUID, to name: String) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty,
              let index = snippets.firstIndex(where: { $0.id == id }) else { return }

        snippets[index].name = trimmed
        persist()
    }

    func remove(_ id: UUID) {
        snippets.removeAll { $0.id == id }
        persist()
    }

    private func persist() {
        guard let data = try? JSONEncoder().encode(snippets) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }
}
