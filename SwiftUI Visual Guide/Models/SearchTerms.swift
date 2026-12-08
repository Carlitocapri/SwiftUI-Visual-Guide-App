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

    /// A word close enough to a field's word to count as the same: one letter
    /// out, or a letter missing, as in "sacer" for "Spacer".
    private static func isClose(_ word: String, to candidate: String) -> Bool {
        guard word.count >= 4, abs(word.count - candidate.count) <= 1 else { return false }
        return distance(word, candidate) <= 1
    }

    /// Levenshtein distance: how many insertions, deletions or substitutions
    /// turn one word into the other.
    private static func distance(_ left: String, _ right: String) -> Int {
        let a = Array(left)
        let b = Array(right)

        var previous = Array(0...b.count)

        for i in 1...max(a.count, 1) where !a.isEmpty {
            var current = [i]

            for j in 1...max(b.count, 1) where !b.isEmpty {
                let cost = a[i - 1] == b[j - 1] ? 0 : 1
                current.append(min(previous[j] + 1, current[j - 1] + 1, previous[j - 1] + cost))
            }

            previous = current
        }

        return previous.last ?? max(a.count, b.count)
    }

    /// True when every word is found in the fields, exactly or one letter out,
    /// so a small typo still finds its entry.
    static func matchesLoosely(_ query: String, in fields: [String]) -> Bool {
        let words = terms(query)
        guard !words.isEmpty else { return false }

        let lowered = fields.map { $0.lowercased() }

        return words.allSatisfy { word in
            if lowered.contains(where: { $0.contains(word) }) { return true }

            return lowered.contains { field in
                field
                    .split { !$0.isLetter && !$0.isNumber }
                    .map(String.init)
                    .contains { isClose(word, to: $0) }
            }
        }
    }
}
