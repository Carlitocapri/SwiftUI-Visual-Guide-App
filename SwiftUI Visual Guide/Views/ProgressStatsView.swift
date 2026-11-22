//
//  ProgressStatsView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct ProgressStatsView: View {
    @EnvironmentObject private var progress: ProgressStore

    private var total: Int { Curriculum.lessonCount }

    private var learned: Int { progress.lessonsLearned }

    private var fraction: Double {
        guard total > 0 else { return 0 }
        return Double(learned) / Double(total)
    }

    private var masteredChallenges: Int {
        Curriculum.chapters.filter { chapter in
            let count = Challenges.questions(for: chapter.id).count
            guard count > 0, let best = progress.challengeScore(for: chapter.id) else { return false }
            return best >= count
        }.count
    }

    private var days: [DailyCount] {
        progress.dailyCounts(lastDays: 7)
    }

    private var weekRunCount: Int {
        let weekAgo = Calendar.current.date(byAdding: .day, value: -7, to: Date()) ?? Date()
        return progress.runs(since: weekAgo).count
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                Text("Progress")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundStyle(.primary)

                ringCard

                VStack(alignment: .leading, spacing: 8) {
                    statsRow

                    Text("A day counts towards your streak once you finish \(progress.dailyGoal) \(progress.dailyGoal == 1 ? "lesson" : "lessons").")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.horizontal, 2)
                }

                NavigationLink {
                    StreakView()
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: "flame.fill")
                            .foregroundStyle(.orange)
                            .frame(width: 38, height: 38)
                            .background(Color.orange.opacity(0.14), in: .circle)

                        VStack(alignment: .leading, spacing: 2) {
                            Text("Streak calendar")
                                .font(.headline)
                                .foregroundStyle(.primary)

                            Text("\(progress.currentStreak) day\(progress.currentStreak == 1 ? "" : "s") in a row so far")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Spacer(minLength: 0)

                        Image(systemName: "chevron.right")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)
                    }
                    .padding(14)
                    .hudSurface(radius: 20, tint: .orange)
                }
                .buttonStyle(.plain)

                NavigationLink {
                    WeeklyRecapView()
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: "newspaper")
                            .foregroundStyle(.blue)
                            .frame(width: 38, height: 38)
                            .background(Color.blue.opacity(0.14), in: .circle)

                        VStack(alignment: .leading, spacing: 2) {
                            Text("Weekly recap")
                                .font(.headline)
                                .foregroundStyle(.primary)

                            Text("\(weekRunCount) practice \(weekRunCount == 1 ? "run" : "runs") in the last seven days")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Spacer(minLength: 0)

                        Image(systemName: "chevron.right")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)
                    }
                    .padding(14)
                    .hudSurface(radius: 20, tint: .blue)
                }
                .buttonStyle(.plain)

                NavigationLink {
                    AchievementsView()
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: "rosette")
                            .foregroundStyle(.purple)
                            .frame(width: 38, height: 38)
                            .background(Color.purple.opacity(0.14), in: .circle)

                        VStack(alignment: .leading, spacing: 2) {
                            Text("Achievements")
                                .font(.headline)
                                .foregroundStyle(.primary)

                            Text("\(progress.earnedAchievementCount) of \(Achievement.all.count) badges earned")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Spacer(minLength: 0)

                        Image(systemName: "chevron.right")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)
                    }
                    .padding(14)
                    .hudSurface(radius: 20, tint: .purple)
                }
                .buttonStyle(.plain)

                byChapterSection
                lastSevenDaysSection
            }
            .padding(20)
            .padding(.bottom, 40)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Ring

    private var ringCard: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .stroke(Theme.accent.opacity(0.15), lineWidth: 16)

                Circle()
                    .trim(from: 0, to: max(0.002, fraction))
                    .stroke(Theme.accent, style: StrokeStyle(lineWidth: 16, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .shadow(color: Theme.accent.opacity(0.55), radius: 10)

                VStack(spacing: 0) {
                    Text("\(learned)")
                        .font(.system(size: 46, weight: .bold, design: .rounded))
                        .foregroundStyle(.primary)
                        .contentTransition(.numericText())

                    Text("of \(total)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text("concepts")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(width: 200, height: 200)

            Text("\(progress.chaptersMastered) chapters mastered")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .hudSurface(radius: 24, tint: Theme.accent)
        .animation(.snappy, value: fraction)
    }

    // MARK: - Stats

    private var statsRow: some View {
        HStack(spacing: 10) {
            statCard(value: "\(learned)", label: "lessons", symbol: "book", tint: Theme.accent)
            statCard(value: "\(masteredChallenges)", label: "challenges", symbol: "bolt.fill", tint: .pink)
            statCard(value: "\(progress.bestStreak)", label: "day streak", symbol: "flame.fill", tint: .orange)
        }
    }

    private func statCard(value: String, label: String, symbol: String, tint: Color) -> some View {
        HStack(spacing: 8) {
            Image(systemName: symbol)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(tint)
                .frame(width: 36, height: 36)
                .background(tint.opacity(0.14), in: .rect(cornerRadius: 11))

            VStack(alignment: .leading, spacing: 1) {
                Text(value)
                    .font(.title3.weight(.bold))
                    .foregroundStyle(.primary)
                    .contentTransition(.numericText())

                Text(label)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)
            }

            Spacer(minLength: 0)
        }
        .padding(11)
        .frame(maxWidth: .infinity, alignment: .leading)
        .hudSurface(radius: 18, tint: tint)
    }

    // MARK: - By chapter

    private var byChapterSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("By chapter")
                .font(.title3.weight(.bold))

            VStack(spacing: 16) {
                ForEach(Curriculum.chapters) { chapter in
                    chapterRow(chapter)
                }
            }
            .padding(16)
            .hudSurface(radius: 24)
        }
    }

    private func chapterRow(_ chapter: Chapter) -> some View {
        let done = progress.completedCount(in: chapter)
        let count = chapter.lessons.count
        let value = count == 0 ? 0 : Double(done) / Double(count)

        return HStack(spacing: 10) {
            Circle()
                .fill(chapter.tint)
                .frame(width: 10, height: 10)

            Text(chapter.title)
                .font(.subheadline)
                .foregroundStyle(.primary)
                .lineLimit(1)
                .frame(width: 118, alignment: .leading)

            GeometryReader { proxy in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(chapter.tint.opacity(0.16))

                    Capsule()
                        .fill(chapter.tint)
                        .frame(width: proxy.size.width * CGFloat(min(max(value, 0), 1)))
                }
            }
            .frame(height: 8)

            Text("\(done)/\(count)")
                .font(.subheadline.monospacedDigit())
                .foregroundStyle(.secondary)
                .frame(width: 34, alignment: .trailing)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(chapter.title), \(done) of \(count) lessons")
    }

    // MARK: - Last 7 days

    private var lastSevenDaysSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Last 7 days")
                .font(.title3.weight(.bold))

            HStack(alignment: .bottom, spacing: 10) {
                ForEach(days) { day in
                    dayColumn(day)
                }
            }
            .frame(height: 148, alignment: .bottom)
            .padding(16)
            .hudSurface(radius: 24)
        }
    }

    private func dayColumn(_ day: DailyCount) -> some View {
        let maxCount = max(days.map(\.count).max() ?? 0, 1)
        let isToday = Calendar.current.isDateInToday(day.date)
        let height = 12 + 96 * (Double(day.count) / Double(maxCount))

        return VStack(spacing: 8) {
            RoundedRectangle(cornerRadius: 6)
                .fill(isToday ? Theme.accent : Theme.accent.opacity(0.18))
                .frame(height: height)

            Text(day.date.formatted(.dateTime.weekday(.abbreviated)))
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    NavigationStack {
        ProgressStatsView()
            .environmentObject(ProgressStore())
    }
}
