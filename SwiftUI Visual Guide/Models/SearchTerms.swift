//
//  SearchTerms.swift
//  SwiftUI Visual Guide
//

import Foundation

/// How every search field in the app turns what the reader typed into the words
/// it actually looks for, so a phrase with filler in it still finds its entry.
enum SearchTerms {
    /// Words that only glue a request together.
    static let glue: Set<String> = [
        "a", "an", "the", "to", "in", "on", "of", "for", "with", "at", "by", "as",
        "my", "me", "i", "we", "you", "it", "is", "are", "be", "that", "this",
        "and", "or", "but", "if", "so",
        "how", "what", "which", "when", "where", "who", "why",
        "can", "could", "would", "should", "do", "does", "did", "will", "just", "also",
        "want", "need", "like", "please", "help",
        "put", "make", "add", "change", "turn", "set", "get", "give", "show",
        "something", "anything", "thing", "things", "stuff", "some", "any",
        "view", "views"
    ]

    static func terms(_ query: String) -> [String] {
        query.lowercased()
            .split { !$0.isLetter && !$0.isNumber }
            .map(String.init)
            .filter { !$0.isEmpty && !glue.contains($0) }
    }

    /// True when every meaningful word appears in one of the fields, so a
    /// half-remembered phrase does not pull in everything that shares a word.
    static func matches(_ query: String, in fields: [String]) -> Bool {
        let words = terms(query)

        guard !words.isEmpty else {
            // Nothing but filler: fall back to the phrase as typed.
            let phrase = query.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !phrase.isEmpty else { return true }
            return fields.contains { $0.localizedCaseInsensitiveContains(phrase) }
        }

        let lowered = fields.map { $0.lowercased() }

        return words.allSatisfy { word in
            lowered.contains { $0.contains(word) }
        }
    }
}
