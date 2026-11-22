//
//  Achievements.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// One milestone the reader can cross, and the test that says whether they have.
struct Achievement: Identifiable, Equatable {
    let id: String
    let title: String
    let detail: String
    let symbol: String
    let tint: Color

    /// Whether the reader has met this badge's condition yet.
    func isEarned(by progress: ProgressStore) -> Bool {
        switch id {
        case "first-lesson":
            return progress.lessonsLearned >= 1

        case "ten-lessons":
            return progress.lessonsLearned >= 10

        case "halfway":
            return progress.chaptersMastered >= 4

        case "challenge-won":
            return Curriculum.chapters.contains { chapter in
                let count = Challenges.questions(for: chapter.id).count
                guard count > 0, let best = progress.challengeScore(for: chapter.id) else { return false }
                return best >= count
            }

        case "perfect-run":
            return progress.bestMixedTotal >= MixedRun.questionCount
                && progress.bestMixedScore >= progress.bestMixedTotal

        case "week-streak":
            return progress.bestStreak >= 7

        case "builder":
            return progress.builtRecipeCount >= 10

        case "explorer":
            return progress.openedEntries.count >= 100

        default:
            return false
        }
    }

    static let all: [Achievement] = [
        Achievement(
            id: "first-lesson",
            title: "First lesson",
            detail: "Learn one lesson",
            symbol: "book",
            tint: Theme.accent
        ),
        Achievement(
            id: "ten-lessons",
            title: "Ten lessons",
            detail: "Learn ten lessons",
            symbol: "book.pages",
            tint: Theme.accent
        ),
        Achievement(
            id: "halfway",
            title: "Halfway",
            detail: "Finish four chapters",
            symbol: "flag.checkered",
            tint: .teal
        ),
        Achievement(
            id: "challenge-won",
            title: "Challenge won",
            detail: "Win a chapter challenge",
            symbol: "bolt.fill",
            tint: .pink
        ),
        Achievement(
            id: "perfect-run",
            title: "Perfect run",
            detail: "Score ten in a mixed run",
            symbol: "dice.fill",
            tint: .purple
        ),
        Achievement(
            id: "week-streak",
            title: "Week streak",
            detail: "Meet your goal seven days running",
            symbol: "flame.fill",
            tint: .orange
        ),
        Achievement(
            id: "builder",
            title: "Builder",
            detail: "Build ten recipes",
            symbol: "hammer.fill",
            tint: .brown
        ),
        Achievement(
            id: "explorer",
            title: "Explorer",
            detail: "Open a hundred cheat sheet entries",
            symbol: "magnifyingglass",
            tint: .indigo
        )
    ]
}
