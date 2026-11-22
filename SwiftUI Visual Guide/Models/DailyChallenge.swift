//
//  DailyChallenge.swift
//  SwiftUI Visual Guide
//
//  One practice question a day, and the days it was answered.
//

import Foundation

enum DailyChallenge {
    /// The question for a date: a different chapter each day, and a different
    /// question within that chapter on each pass through the chapters.
    static func entry(for date: Date = Date()) -> (question: ChallengeQuestion, chapter: Chapter)? {
        let chapters = Curriculum.chapters.filter { !Challenges.questions(for: $0.id).isEmpty }
        guard !chapters.isEmpty else { return nil }

        let day = Calendar.current.ordinality(of: .day, in: .year, for: date) ?? 1
        let chapter = chapters[day % chapters.count]
        let questions = Challenges.questions(for: chapter.id)
        guard !questions.isEmpty else { return nil }

        let question = questions[(day / chapters.count) % questions.count]
        return (question, chapter)
    }
}

/// Remembers which answer was given on each day, so the card survives a relaunch.
final class DailyChallengeStore: ObservableObject {
    /// Day key (yyyy-MM-dd) to the answer index picked that day.
    @Published private(set) var answers: [String: Int] = [:]

    /// The days the daily challenge was answered correctly.
    @Published private(set) var correctDays: Set<String> = []

    private let answersKey = "dailyChallenge.answers"
    private let correctKey = "dailyChallenge.correct"

    init() {
        if let raw = UserDefaults.standard.dictionary(forKey: answersKey) {
            var loaded: [String: Int] = [:]
            for (key, value) in raw {
                if let index = value as? Int {
                    loaded[key] = index
                }
            }
            answers = loaded
        }

        if let days = UserDefaults.standard.array(forKey: correctKey) as? [String] {
            correctDays = Set(days)
        }
    }

    func selection(on date: Date = Date()) -> Int? {
        answers[DailyTips.dayKey(for: date)]
    }

    func isCorrect(on date: Date = Date()) -> Bool {
        correctDays.contains(DailyTips.dayKey(for: date))
    }

    /// Days in a row answered, ending today or yesterday.
    var streak: Int {
        let calendar = Calendar.current
        var day = calendar.startOfDay(for: Date())

        if answers[DailyTips.dayKey(for: day)] == nil {
            guard let yesterday = calendar.date(byAdding: .day, value: -1, to: day) else { return 0 }
            day = yesterday
        }

        var count = 0
        while answers[DailyTips.dayKey(for: day)] != nil {
            count += 1
            guard let previous = calendar.date(byAdding: .day, value: -1, to: day) else { break }
            day = previous
        }

        return count
    }

    func record(_ index: Int, correct: Bool, date: Date = Date()) {
        let key = DailyTips.dayKey(for: date)
        answers[key] = index

        if correct {
            correctDays.insert(key)
        }

        save()
    }

    private func save() {
        var stamps: [String: Int] = [:]
        for (key, value) in answers {
            stamps[key] = value
        }

        UserDefaults.standard.set(stamps, forKey: answersKey)
        UserDefaults.standard.set(Array(correctDays), forKey: correctKey)
    }
}
