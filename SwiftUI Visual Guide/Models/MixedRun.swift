//
//  MixedRun.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// One question in a mixed run, together with the chapter it came from.
struct MixedQuestion: Identifiable {
    var id: UUID { question.id }
    let question: ChallengeQuestion
    let chapter: Chapter
}

/// A question answered wrongly, kept so the reader can review it after the run.
struct PracticeMistake: Identifiable {
    var id: UUID { question.id }
    let question: ChallengeQuestion
    let chapter: Chapter
    let picked: Int
}

enum MixedRun {    static let questionCount = 10

    /// Ten questions, at least one from every chapter, in a mixed order.
    static func make() -> [MixedQuestion] {
        var all: [MixedQuestion] = []
        var picks: [MixedQuestion] = []

        for chapter in Curriculum.chapters {
            let questions = Challenges.questions(for: chapter.id)
                .map { MixedQuestion(question: $0, chapter: chapter) }

            all.append(contentsOf: questions)

            if let one = questions.randomElement() {
                picks.append(one)
            }
        }

        let pickedIDs = Set(picks.map(\.id))
        let remaining = all.filter { !pickedIDs.contains($0.id) }.shuffled()
        picks.append(contentsOf: remaining.prefix(max(0, questionCount - picks.count)))

        return picks.shuffled()
    }

    /// Every question in the bank, shuffled, for the three-minute speed round.
    static func speedPool() -> [MixedQuestion] {
        Curriculum.chapters
            .flatMap { chapter in
                Challenges.questions(for: chapter.id).map {
                    MixedQuestion(question: $0, chapter: chapter)
                }
            }
            .shuffled()
    }

    /// A shorter run drawn only from the chapters that came out weakest, with the
    /// questions spread across them rather than taken from one.
    static func drill(chapterIDs: [String], count: Int = 5) -> [MixedQuestion] {
        let chapters = Curriculum.chapters.filter { chapterIDs.contains($0.id) }
        guard !chapters.isEmpty, count > 0 else { return [] }

        var pools: [[MixedQuestion]] = chapters.map { chapter in
            Challenges.questions(for: chapter.id)
                .shuffled()
                .map { MixedQuestion(question: $0, chapter: chapter) }
        }

        var picks: [MixedQuestion] = []
        var cursor = 0

        while picks.count < count {
            guard !pools.allSatisfy({ $0.isEmpty }) else { break }

            let pool = cursor % pools.count
            if let next = pools[pool].popLast() {
                picks.append(next)
            }
            cursor += 1
        }

        return picks.shuffled()
    }
}
