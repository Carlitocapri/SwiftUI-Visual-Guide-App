//
//  WeeklyRecapView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// The week just gone: how much was learned, how it was practised, and the one
/// thing worth doing next.
struct WeeklyRecapView: View {
    @EnvironmentObject private var progress: ProgressStore

    private var days: [DailyCount] {
        progress.dailyCounts(lastDays: 7)
    }

    private var startDate: Date {
        days.first?.date ?? Calendar.current.startOfDay(for: Date())
    }

    private var weekRangeText: String {
        guard let end = days.last?.date else { return "" }

        let start = startDate.formatted(.dateTime.weekday(.wide).day())
        let finish = end.formatted(.dateTime.weekday(.wide).day().month(.wide))
        return "\(start) – \(finish)"
    }

    private var lessonsThisWeek: Int {
        days.reduce(0) { $0 + $1.count }
    }

    private var runsThisWeek: [PracticeRun] {
        progress.runs(since: startDate)
    }

    private var bestScoreThisWeek: PracticeRun? {
        runsThisWeek.max { lhs, rhs in
            let lhsRatio = lhs.total == 0 ? 0 : Double(lhs.score) / Double(lhs.total)
            let rhsRatio = rhs.total == 0 ? 0 : Double(rhs.score) / Double(rhs.total)
            if lhsRatio == rhsRatio { return lhs.score < rhs.score }
            return lhsRatio < rhsRatio
        }
    }

    private var daysOnGoal: Int {
        days.reduce(0) { partial, day in
            partial + (progress.metGoal(on: day.date) ? 1 : 0)
        }
    }

    private var weakestChapter: Chapter? {
        let scored = Curriculum.chapters.compactMap { chapter -> (Chapter, Double)? in
            let count = Challenges.questions(for: chapter.id).count
            guard count > 0, let best = progress.challengeScore(for: chapter.id) else { return nil }
            return (chapter, Double(best) / Double(count))
        }

        if let weakest = scored.min(by: { $0.1 < $1.1 }), weakest.1 < 1 {
            return weakest.0
        }

        // No challenge played yet: point at the chapter with the most left to learn.
        return Curriculum.chapters
            .filter { progress.fractionComplete(in: $0) < 1 }
            .min { progress.fractionComplete(in: $0) < progress.fractionComplete(in: $1) }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Your week")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .tracking(-0.4)

                    Text(weekRangeText)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                heroCard
                weekBars
                statsGrid
                suggestionCard
            }
            .padding(20)
            .padding(.bottom, 40)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Hero

    private var heroCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text("\(daysOnGoal) of \(days.count)")
                    .font(.system(size: 44, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.accent)
                    .contentTransition(.numericText())

                Text("days on goal")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.secondary)
            }

            Text(heroSentence)
                .font(.subheadline)
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .hudSurface(radius: 24, tint: Theme.accent)
    }

    private var heroSentence: String {
        switch daysOnGoal {
        case 7:
            return "Seven days, seven goals. That is a perfect week."
        case 1...6:
            return "You met your goal on \(daysOnGoal) \(daysOnGoal == 1 ? "day" : "days"). Keep the run going."
        default:
            return "No goal met this week yet — one lesson today starts the streak again."
        }
    }

    // MARK: - Bars

    private var weekBars: some View {
        HStack(alignment: .bottom, spacing: 10) {
            ForEach(days) { day in
                dayBar(day)
            }
        }
        .frame(height: 150, alignment: .bottom)
        .padding(16)
        .hudSurface(radius: 24)
    }

    private func dayBar(_ day: DailyCount) -> some View {
        let maxCount = max(days.map(\.count).max() ?? 0, 1)
        let isToday = Calendar.current.isDateInToday(day.date)
        let metGoal = progress.metGoal(on: day.date)
        let height = 10 + 94 * (Double(day.count) / Double(maxCount))

        return VStack(spacing: 8) {
            Text("\(day.count)")
                .font(.caption2.monospacedDigit())
                .foregroundStyle(.secondary)

            RoundedRectangle(cornerRadius: 6)
                .fill(isToday ? Theme.accent : (metGoal ? Theme.accent.opacity(0.55) : Theme.accent.opacity(0.16)))
                .frame(height: height)

            Text(day.date.formatted(.dateTime.weekday(.narrow)))
                .font(.caption2.weight(isToday ? .bold : .regular))
                .foregroundStyle(isToday ? Theme.accent : Color.secondary)
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(day.date.formatted(.dateTime.weekday(.wide))), \(day.count) lessons")
    }

    // MARK: - Stats

    private var statsGrid: some View {
        LazyVGrid(
            columns: [
                GridItem(.flexible(), spacing: 10),
                GridItem(.flexible(), spacing: 10)
            ],
            spacing: 10
        ) {
            statTile(
                eyebrow: "LESSONS FINISHED",
                value: "\(lessonsThisWeek)",
                symbol: "book.fill",
                tint: Theme.accent
            )
            statTile(
                eyebrow: "PRACTICE RUNS",
                value: "\(runsThisWeek.count)",
                symbol: "dice.fill",
                tint: .pink
            )
            statTile(
                eyebrow: "BEST SCORE",
                value: bestScoreThisWeek.map { "\($0.score) of \($0.total)" } ?? "—",
                symbol: "star.fill",
                tint: .orange
            )
            statTile(
                eyebrow: "DAY STREAK",
                value: "\(progress.currentStreak)",
                symbol: "flame.fill",
                tint: .purple
            )
        }
    }

    private func statTile(eyebrow: String, value: String, symbol: String, tint: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: symbol)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(tint)
                .frame(width: 30, height: 30)
                .background(tint.opacity(0.14), in: .rect(cornerRadius: 9))

            Text(value)
                .font(.title3.weight(.bold))
                .foregroundStyle(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)

            Text(eyebrow)
                .font(.caption2.weight(.bold))
                .tracking(1.0)
                .foregroundStyle(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .hudSurface(radius: 20, tint: tint)
    }

    // MARK: - Suggestion

    @ViewBuilder
    private var suggestionCard: some View {
        if let chapter = weakestChapter {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 6) {
                    Image(systemName: "scope")
                        .font(.caption)
                        .foregroundStyle(Theme.accent)

                    Text("NEXT UP")
                        .font(.caption2.weight(.bold))
                        .tracking(1.2)
                        .foregroundStyle(.secondary)
                }

                Text("Your weakest chapter is \(chapter.title). A five-question drill will sharpen it.")
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)

                NavigationLink {
                    MixedPracticeView(chapterIDs: [chapter.id])
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "scope")
                        Text("Drill \(chapter.title)")
                    }
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
                    .background(Theme.accent, in: .capsule)
                }
                .buttonStyle(.plain)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .hudShape()
        } else {
            HStack(spacing: 10) {
                Image(systemName: "checkmark.seal.fill")
                    .foregroundStyle(.green)

                Text("Every chapter is finished. Keep it sharp with a mixed run.")
                    .font(.subheadline)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .hudShape()
        }
    }
}

private extension View {
    func hudShape() -> some View {
        background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 24))
    }
}

#Preview {
    NavigationStack {
        WeeklyRecapView()
            .environmentObject(ProgressStore())
    }
}
