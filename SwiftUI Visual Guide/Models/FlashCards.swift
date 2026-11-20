//
//  FlashCards.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// One card in a study session: a cheat sheet entry and its live example.
struct FlashCard: Identifiable {
    let id: String
    let entry: GlossaryEntry
    let demo: GlossaryDemo

    /// A shuffled deck of cheat sheet entries that have a live example.
    static func makeDeck(limit: Int = 12) -> [FlashCard] {
        let cards: [FlashCard] = Glossary.entries.compactMap { entry in
            guard let demo = GlossaryLibrary.demo(for: entry.name) else { return nil }
            return FlashCard(id: entry.name, entry: entry, demo: demo)
        }

        return Array(cards.shuffled().prefix(limit))
    }
}
