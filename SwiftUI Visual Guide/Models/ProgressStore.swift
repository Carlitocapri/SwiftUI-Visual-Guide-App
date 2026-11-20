//
//  ProgressStore.swift
//  SwiftUI Visual Guide
//

import Foundation
import Combine

/// Which lessons the reader has marked as learned, kept between launches.
final class ProgressStore: ObservableObject {
    @Published private(set) var completed: Set<String> = []

    /// Best score per chapter for the practice challenges. Kept apart from the
    /// lessons a reader has marked as learned.
    @Published private(set) var challengeScores: [String: Int] = [:]

    /// Lessons saved for later. Kept between launches and removed by swiping.
    @Published private(set) var bookmarkedLessons: Set<String> = []

    /// When each lesson was marked as learned, used for the streak and the
    /// last-seven-days chart.
    @Published private(set) var completionDates: [String: Date] = [:]

    /// The best mixed practice run, recorded when a run finishes.
    @Published private(set) var bestMixedScore: Int = 0
    @Published private(set) var bestMixedTotal: Int = 0

    /// The best drill run, kept apart from the full mixed run.
    @Published private(set) var bestDrillScore: Int = 0
    @Published private(set) var bestDrillTotal: Int = 0

    /// Playground recipes the reader has built. Kept apart from lessons learned.
    @Published private(set) var builtRecipes: Set<String> = []

    /// Cheat sheet entries the reader starred, kept by entry name.
    @Published private(set) var starredEntries: Set<String> = []

    /// How many lessons the reader wants to finish each day.
    @Published private(set) var dailyGoal: Int = 3

    static let goalChoices = [1, 3, 5]

    private let storageKey = "learned.lessons"
    private let challengeKey = "challenges.scores"
    private let bookmarkKey = "bookmarked.lessons"
    private let datesKey = "completion.dates"
    private let mixedScoreKey = "mixed.run.best.score"
    private let mixedTotalKey = "mixed.run.best.total"
    private let drillScoreKey = "drill.run.best.score"
    private let drillTotalKey = "drill.run.best.total"
    private let goalKey = "daily.goal"
    private let goalCelebrationKey = "daily.goal.celebrated"
    private let recipesKey = "recipes.built"
    private let starKey = "glossary.stars"

    init() {
        if let saved = UserDefaults.standard.array(forKey: storageKey) as? [String] {
            completed = Set(saved)
        }

        if let raw = UserDefaults.standard.dictionary(forKey: challengeKey) {
            var loaded: [String: Int] = [:]
            for (key, value) in raw {
                if let score = value as? Int {
                    loaded[key] = score
                }
            }
            challengeScores = loaded
        }

        if let bookmarks = UserDefaults.standard.array(forKey: bookmarkKey) as? [String] {
            bookmarkedLessons = Set(bookmarks)
        }

        if let raw = UserDefaults.standard.dictionary(forKey: datesKey) {
            var loaded: [String: Date] = [:]
            for (key, value) in raw {
                if let interval = value as? Double {
                    loaded[key] = Date(timeIntervalSince1970: interval)
                }
            }
            completionDates = loaded
        }

        bestMixedScore = UserDefaults.standard.integer(forKey: mixedScoreKey)
        bestMixedTotal = UserDefaults.standard.integer(forKey: mixedTotalKey)
        bestDrillScore = UserDefaults.standard.integer(forKey: drillScoreKey)
        bestDrillTotal = UserDefaults.standard.integer(forKey: drillTotalKey)

        let savedGoal = UserDefaults.standard.integer(forKey: goalKey)
        if ProgressStore.goalChoices.contains(savedGoal) {
            dailyGoal = savedGoal
        }

        if let recipes = UserDefaults.standard.array(forKey: recipesKey) as? [String] {
            builtRecipes = Set(recipes)
        }

        if let stars = UserDefaults.standard.array(forKey: starKey) as? [String] {
            starredEntries = Set(stars)
        }
    }

    func isCompleted(_ lessonID: String) -> Bool {
        completed.contains(lessonID)
    }

    func toggle(_ lessonID: String) {
        if completed.contains(lessonID) {
            completed.remove(lessonID)
            completionDates[lessonID] = nil
        } else {
            completed.insert(lessonID)
            completionDates[lessonID] = Date()
        }
        save()
        saveDates()
    }

    func completedCount(in chapter: Chapter) -> Int {
        chapter.lessons.reduce(0) { partial, lesson in
            partial + (completed.contains(lesson.id) ? 1 : 0)
        }
    }

    func fractionComplete(in chapter: Chapter) -> Double {
        guard !chapter.lessons.isEmpty else { return 0 }
        return Double(completedCount(in: chapter)) / Double(chapter.lessons.count)
    }

    func reset() {
        completed.removeAll()
        challengeScores.removeAll()
        bookmarkedLessons.removeAll()
        completionDates.removeAll()
        bestMixedScore = 0
        bestMixedTotal = 0
        bestDrillScore = 0
        bestDrillTotal = 0
        save()
        saveChallenges()
        saveBookmarks()
        saveDates()
        UserDefaults.standard.set(0, forKey: mixedScoreKey)
        UserDefaults.standard.set(0, forKey: mixedTotalKey)
        UserDefaults.standard.set(0, forKey: drillScoreKey)
        UserDefaults.standard.set(0, forKey: drillTotalKey)
        UserDefaults.standard.removeObject(forKey: goalCelebrationKey)
    }

    // MARK: - Daily goal

    func setDailyGoal(_ lessons: Int) {
        guard ProgressStore.goalChoices.contains(lessons), lessons != dailyGoal else { return }
        dailyGoal = lessons
        UserDefaults.standard.set(lessons, forKey: goalKey)
    }

    /// Lessons finished today.
    var todayCount: Int {
        dayCounts[Calendar.current.startOfDay(for: Date())] ?? 0
    }

    var hasMetDailyGoal: Bool {
        todayCount >= dailyGoal
    }

    /// Whether a given day met the goal, for the streak calendar.
    func metGoal(on date: Date) -> Bool {
        let day = Calendar.current.startOfDay(for: date)
        return (dayCounts[day] ?? 0) >= dailyGoal
    }

    /// Whether the app has already played today's celebration, so it runs once.
    var hasCelebratedGoalToday: Bool {
        let stamp = UserDefaults.standard.double(forKey: goalCelebrationKey)
        guard stamp > 0 else { return false }
        return Calendar.current.isDateInToday(Date(timeIntervalSince1970: stamp))
    }

    func markGoalCelebrated() {
        UserDefaults.standard.set(Date().timeIntervalSince1970, forKey: goalCelebrationKey)
    }

    // MARK: - Recipes

    func isRecipeBuilt(_ recipeID: String) -> Bool {
        builtRecipes.contains(recipeID)
    }

    func toggleRecipe(_ recipeID: String) {
        if builtRecipes.contains(recipeID) {
            builtRecipes.remove(recipeID)
        } else {
            builtRecipes.insert(recipeID)
        }
        UserDefaults.standard.set(Array(builtRecipes), forKey: recipesKey)
    }

    /// How many of the playground recipes have been built.
    var builtRecipeCount: Int {
        Recipes.all.reduce(0) { partial, recipe in
            partial + (builtRecipes.contains(recipe.id) ? 1 : 0)
        }
    }

    // MARK: - Cheat sheet stars

    func isStarred(_ entryName: String) -> Bool {
        starredEntries.contains(entryName)
    }

    func toggleStar(_ entryName: String) {
        if starredEntries.contains(entryName) {
            starredEntries.remove(entryName)
        } else {
            starredEntries.insert(entryName)
        }
        UserDefaults.standard.set(Array(starredEntries), forKey: starKey)
    }

    // MARK: - Mixed practice run

    func recordMixedRun(score: Int, outOf total: Int) {
        guard total > 0 else { return }

        if score > bestMixedScore || (score == bestMixedScore && total > bestMixedTotal) {
            bestMixedScore = score
            bestMixedTotal = total
            UserDefaults.standard.set(score, forKey: mixedScoreKey)
            UserDefaults.standard.set(total, forKey: mixedTotalKey)
        }
    }

    func recordDrillRun(score: Int, outOf total: Int) {
        guard total > 0 else { return }

        if score > bestDrillScore || (score == bestDrillScore && total > bestDrillTotal) {
            bestDrillScore = score
            bestDrillTotal = total
            UserDefaults.standard.set(score, forKey: drillScoreKey)
            UserDefaults.standard.set(total, forKey: drillTotalKey)
        }
    }

    // MARK: - Statistics

    var lessonsLearned: Int {
        completed.count
    }

    var chaptersMastered: Int {
        Curriculum.chapters.filter { chapter in
            !chapter.lessons.isEmpty && chapter.lessons.allSatisfy { completed.contains($0.id) }
        }.count
    }

    private var dayCounts: [Date: Int] {
        var counts: [Date: Int] = [:]
        let calendar = Calendar.current

        for date in completionDates.values {
            let day = calendar.startOfDay(for: date)
            counts[day, default: 0] += 1
        }
        return counts
    }

    /// The days that met the daily goal — what the streak counts.
    private var goalDays: Set<Date> {
        Set(dayCounts.filter { $0.value >= dailyGoal }.keys)
    }

    /// Days in a row that reached the daily goal, ending today or yesterday.
    var currentStreak: Int {
        let calendar = Calendar.current
        let days = goalDays
        var day = calendar.startOfDay(for: Date())

        if !days.contains(day) {
            guard let yesterday = calendar.date(byAdding: .day, value: -1, to: day) else { return 0 }
            day = yesterday
        }

        var streak = 0
        while days.contains(day) {
            streak += 1
            guard let previous = calendar.date(byAdding: .day, value: -1, to: day) else { break }
            day = previous
        }
        return streak
    }

    /// The longest run of consecutive days that reached the goal.
    var bestStreak: Int {
        let calendar = Calendar.current
        let days = goalDays.sorted()

        var best = 0
        var run = 0
        var previous: Date?

        for day in days {
            if let previous,
               let difference = calendar.dateComponents([.day], from: previous, to: day).day,
               difference == 1 {
                run += 1
            } else {
                run = 1
            }
            best = max(best, run)
            previous = day
        }

        return best
    }

    /// Lessons finished on each of the last days, oldest first.
    func dailyCounts(lastDays: Int = 7) -> [DailyCount] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        let counts = dayCounts

        return (0..<lastDays).reversed().compactMap { offset in
            guard let day = calendar.date(byAdding: .day, value: -offset, to: today) else { return nil }
            return DailyCount(date: day, count: counts[day] ?? 0)
        }
    }

    // MARK: - Bookmarks

    func isBookmarked(_ lessonID: String) -> Bool {
        bookmarkedLessons.contains(lessonID)
    }

    func toggleBookmark(_ lessonID: String) {
        if bookmarkedLessons.contains(lessonID) {
            bookmarkedLessons.remove(lessonID)
        } else {
            bookmarkedLessons.insert(lessonID)
        }
        saveBookmarks()
    }

    func removeBookmark(_ lessonID: String) {
        bookmarkedLessons.remove(lessonID)
        saveBookmarks()
    }

    /// The saved lessons, in the order the curriculum teaches them.
    var bookmarkedLessonList: [Lesson] {
        Curriculum.allLessons.filter { bookmarkedLessons.contains($0.id) }
    }

    func challengeScore(for chapterID: String) -> Int? {
        challengeScores[chapterID]
    }

    func completeChallenge(_ chapterID: String, score: Int) {
        let best = max(score, challengeScores[chapterID] ?? 0)
        challengeScores[chapterID] = best
        saveChallenges()
    }

    private func save() {
        UserDefaults.standard.set(Array(completed), forKey: storageKey)
    }

    private func saveChallenges() {
        UserDefaults.standard.set(challengeScores, forKey: challengeKey)
    }

    private func saveBookmarks() {
        UserDefaults.standard.set(Array(bookmarkedLessons), forKey: bookmarkKey)
    }

    private func saveDates() {
        var stamps: [String: Double] = [:]
        for (key, date) in completionDates {
            stamps[key] = date.timeIntervalSince1970
        }
        UserDefaults.standard.set(stamps, forKey: datesKey)
    }
}

/// One day's count in the last-seven-days chart.
struct DailyCount: Identifiable {
    var id: Date { date }
    let date: Date
    let count: Int
}
