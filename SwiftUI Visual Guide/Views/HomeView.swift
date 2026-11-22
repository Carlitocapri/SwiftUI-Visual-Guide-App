//
//  HomeView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var progress: ProgressStore
    @Environment(\.colorScheme) private var scheme

    @AppStorage("reminder.choice") private var reminderRaw = ReminderChoice.off.rawValue
    @AppStorage("tip.dismissed.on") private var dismissedTipOn = ""
    @AppStorage("home.showTip") private var showTip = true
    @AppStorage("home.showDailyChallenge") private var showDailyChallenge = true
    @State private var showingReminderDenied = false
    @State private var dailySelection: Int?
    @StateObject private var dailyChallenge = DailyChallengeStore()

    private var total: Int { Curriculum.lessonCount }

    private var reminderChoice: ReminderChoice {
        ReminderChoice(rawValue: reminderRaw) ?? .off
    }

    private var completedCount: Int { progress.completed.count }

    private var overallProgress: Double {
        guard total > 0 else { return 0 }
        return Double(completedCount) / Double(total)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 26) {
                    hero

                    VStack(alignment: .leading, spacing: 10) {
                        sectionHeader("Today")
                        todayCard
                        summaryCard
                        tipCard
                        dailyChallengeCard
                    }

                    savedSection

                    VStack(alignment: .leading, spacing: 10) {
                        sectionHeader("Practise", "Questions from every chapter")
                        practiceGroup
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        sectionHeader("Library", "Chapters, examples and your notes")
                        chaptersSection

                        VStack(spacing: 0) {
                            NavigationLink {
                                NotebookView()
                            } label: {
                                linkRow(
                                    icon: "book.closed",
                                    tint: .teal,
                                    title: "Notebook",
                                    subtitle: "Everything you wrote down, in one place."
                                )
                            }
                            .buttonStyle(.plain)

                            rowDivider

                            NavigationLink {
                                ExamplesGalleryView()
                            } label: {
                                linkRow(
                                    icon: "rectangle.on.rectangle.angled",
                                    tint: .orange,
                                    title: "Example screens",
                                    subtitle: "Three real layouts, annotated line by line."
                                )
                            }
                            .buttonStyle(.plain)

                            rowDivider

                            NavigationLink {
                                SettingsView()
                            } label: {
                                linkRow(
                                    icon: "gearshape",
                                    tint: .secondary,
                                    title: "Settings",
                                    subtitle: "Appearance, daily goal, reminders and reset."
                                )
                            }
                            .buttonStyle(.plain)
                        }
                        .hudSurface(radius: 24)
                    }

                    footer
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 40)
            }
            .background(Color(uiColor: .systemGroupedBackground))
            .onAppear {
                dailySelection = dailyChallenge.selection()
            }
            .toolbar(.hidden, for: .navigationBar)
            .onChange(of: progress.dailyGoal) { _, goal in
                guard reminderChoice != .off else { return }
                Task { await PracticeReminders.apply(reminderChoice, goal: goal) }
            }
            .alert("Notifications are off", isPresented: $showingReminderDenied) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("Allow notifications for this app in Settings to get a daily practice reminder.")
            }
        }
    }

    // MARK: - Header

    private var hero: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .center, spacing: 8) {
                Spacer(minLength: 0)

                settingsButton

                NavigationLink {
                    SearchView()
                } label: {
                    Image(systemName: "magnifyingglass")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Theme.accent)
                        .frame(width: 28, height: 28)
                        .background(Theme.accent.opacity(0.12), in: .circle)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Search everything")

                NavigationLink {
                    ProgressStatsView()
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "chart.bar.xaxis")
                        Text("Progress")
                    }
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Theme.accent)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Theme.accent.opacity(0.12), in: .capsule)
                }
                .buttonStyle(.plain)
            }

            Text("SwiftUI Visual Guide")
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .tracking(-0.6)
                .fixedSize(horizontal: false, vertical: true)

            Text("Every example in this app is real SwiftUI running live. Move a control and the code rewrites itself.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.top, 12)
    }

    // MARK: - Settings

    private var settingsButton: some View {
        NavigationLink {
            SettingsView()
        } label: {
            Image(systemName: "gearshape.fill")
                .font(.caption.weight(.semibold))
                .foregroundStyle(Theme.accent)
                .frame(width: 28, height: 28)
                .background(Theme.accent.opacity(0.12), in: .circle)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Settings")
    }

    // MARK: - Daily goal

    // MARK: - Section pieces

    private func sectionHeader(_ title: String, _ detail: String? = nil) -> some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .font(.footnote.weight(.semibold))
                .textCase(.uppercase)
                .tracking(1.2)
                .foregroundStyle(.secondary)

            Spacer(minLength: 8)

            if let detail {
                Text(detail)
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
        }
        .padding(.horizontal, 4)
    }

    private var rowDivider: some View {
        Rectangle()
            .fill(Color.primary.opacity(0.06))
            .frame(height: 1)
            .padding(.leading, 70)
    }

    /// The goal and the next lesson, in one calm card.
    private var todayCard: some View {
        VStack(spacing: 0) {
            goalRow
                .padding(16)

            Rectangle()
                .fill(Color.primary.opacity(0.06))
                .frame(height: 1)
                .padding(.leading, 16)

            if let next = Curriculum.nextLesson(afterCompleted: progress.completed) {
                NavigationLink {
                    LessonView(lesson: next)
                } label: {
                    continueRow(next)
                }
                .buttonStyle(.plain)
            } else {
                NavigationLink {
                    MixedPracticeView()
                } label: {
                    practiceInsteadRow
                }
                .buttonStyle(.plain)
            }
        }
        .hudSurface(radius: 24, tint: Theme.accent)
    }

    private var goalRow: some View {
        HStack(spacing: 14) {
            DailyGoalRing(count: progress.todayCount, goal: progress.dailyGoal)
                .animation(.snappy, value: progress.todayCount)

            VStack(alignment: .leading, spacing: 3) {
                Text(progress.hasMetDailyGoal ? "Daily goal met" : "Daily goal")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)

                Text(dailyGoalSubtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)

            reminderMenu

            dailyGoalPicker
        }
    }

    private var reminderMenu: some View {
        Menu {
            ForEach(ReminderChoice.allCases) { choice in
                Button {
                    setReminder(choice)
                } label: {
                    if choice == reminderChoice {
                        Label(choice.title, systemImage: "checkmark")
                    } else {
                        Text(choice.title)
                    }
                }
            }
        } label: {
            Image(systemName: reminderChoice == .off ? "bell" : "bell.badge.fill")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(reminderChoice == .off ? Color.secondary : Theme.accent)
                .frame(width: 34, height: 34)
                .background(
                    reminderChoice == .off ? Color.primary.opacity(0.06) : Theme.accent.opacity(0.12),
                    in: .circle
                )
        }
        .accessibilityLabel("Practice reminder")
    }

    private func setReminder(_ choice: ReminderChoice) {
        reminderRaw = choice.rawValue
        let goal = progress.dailyGoal

        Task {
            let scheduled = await PracticeReminders.apply(choice, goal: goal)

            if choice != .off, !scheduled {
                await MainActor.run {
                    reminderRaw = ReminderChoice.off.rawValue
                    showingReminderDenied = true
                }
            }
        }
    }

    private var dailyGoalSubtitle: String {
        let count = progress.todayCount
        let goal = progress.dailyGoal

        if count >= goal {
            return count == goal
                ? "\(count) of \(goal) today — that's the streak kept."
                : "\(count) of \(goal) today — well past your goal."
        }

        let remaining = goal - count
        return "\(count) of \(goal) today — \(remaining) more to keep the streak."
    }

    private var dailyGoalPicker: some View {
        Menu {
            ForEach(ProgressStore.goalChoices, id: \.self) { choice in
                Button {
                    withAnimation(.snappy) { progress.setDailyGoal(choice) }
                } label: {
                    if choice == progress.dailyGoal {
                        Label("\(choice) a day", systemImage: "checkmark")
                    } else {
                        Text("\(choice) a day")
                    }
                }
            }
        } label: {
            HStack(spacing: 4) {
                Image(systemName: "target")
                Text("\(progress.dailyGoal) a day")
                    .lineLimit(1)
                Image(systemName: "chevron.down")
                    .font(.system(size: 9, weight: .bold))
            }
            .font(.caption.weight(.semibold))
            .foregroundStyle(Theme.accent)
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background(Theme.accent.opacity(0.12), in: .capsule)
        }
        .accessibilityLabel("Daily goal, \(progress.dailyGoal) lessons a day")
    }

    // MARK: - Saved

    @ViewBuilder
    private var savedSection: some View {
        if !progress.bookmarkedLessonList.isEmpty {
            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .firstTextBaseline) {
                    Text("Saved")
                        .font(.title3.weight(.bold))

                    Spacer()

                    Text("\(progress.bookmarkedLessonList.count)")
                        .font(.caption.monospacedDigit())
                        .foregroundStyle(.secondary)
                }

                VStack(spacing: 10) {
                    ForEach(progress.bookmarkedLessonList) { lesson in
                        SwipeToRemove(onRemove: {
                            withAnimation(.snappy) {
                                progress.removeBookmark(lesson.id)
                            }
                        }) {
                            NavigationLink {
                                LessonView(lesson: lesson)
                            } label: {
                                LessonLinkRow(
                                    lesson: lesson,
                                    chapter: Curriculum.chapter(for: lesson),
                                    done: progress.isCompleted(lesson.id)
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
        }
    }

    // MARK: - Progress & chapters

    private var summaryCard: some View {
        HStack(spacing: 16) {
            ProgressRing(progress: overallProgress, size: 66)
                .animation(.snappy, value: overallProgress)

            VStack(alignment: .leading, spacing: 4) {
                Text("\(completedCount) of \(total) concepts")
                    .font(.headline)
                    .contentTransition(.numericText())
                Text("Mark a lesson as learned to fill the ring.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding(16)
        .hudSurface(radius: Theme.cardRadius, tint: Theme.accent)
    }

    // MARK: - Tip of the day

    private var tip: DailyTip { DailyTips.tip() }

    private var tipEntry: GlossaryEntry? {
        guard let name = tip.entry else { return nil }
        return Glossary.entries.first { $0.name == name }
    }

    @ViewBuilder
    private var tipCard: some View {
        if showTip, dismissedTipOn != DailyTips.dayKey() {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 8) {
                    Image(systemName: "lightbulb.max.fill")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.orange)

                    Text("TIP OF THE DAY")
                        .font(.caption2.weight(.bold))
                        .tracking(1.2)
                        .foregroundStyle(.secondary)

                    Spacer(minLength: 0)

                    Button {
                        withAnimation(.snappy) {
                            dismissedTipOn = DailyTips.dayKey()
                        }
                    } label: {
                        Image(systemName: "xmark")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.secondary)
                            .frame(width: 28, height: 28)
                            .contentShape(.circle)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Dismiss today's tip")
                }

                Text(tip.title)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(tip.body)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                ScrollView(.horizontal, showsIndicators: false) {
                    Text(tip.code)
                        .font(.system(size: 12, design: .monospaced))
                        .foregroundStyle(.primary)
                        .padding(12)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Theme.codeBackground(scheme), in: .rect(cornerRadius: 12))

                if let entry = tipEntry {
                    NavigationLink {
                        GlossaryDetailView(entry: entry)
                    } label: {
                        HStack(spacing: 6) {
                            Text("Read the cheat sheet entry")
                            Image(systemName: "arrow.right")
                        }
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(Theme.accent)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .hudSurface(radius: 24, tint: .orange)
        }
    }

    // MARK: - Daily challenge

    @ViewBuilder
    private var dailyChallengeCard: some View {
        if showDailyChallenge, let entry = DailyChallenge.entry() {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 8) {
                    Image(systemName: "calendar")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Theme.accent)

                    Text("DAILY CHALLENGE")
                        .font(.caption2.weight(.bold))
                        .tracking(1.2)
                        .foregroundStyle(.secondary)

                    Spacer(minLength: 0)

                    if dailySelection != nil {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.caption)
                            .foregroundStyle(.green)
                    }

                    if dailyChallenge.streak > 1 {
                        Text("\(dailyChallenge.streak)-day streak")
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(.orange)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Color.orange.opacity(0.12), in: .capsule)
                    }
                }

                Text(entry.question.prompt)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)

                VStack(spacing: 8) {
                    ForEach(entry.question.answers.indices, id: \.self) { index in
                        dailyChallengeAnswer(entry, index: index)
                    }
                }

                if let selection = dailySelection {
                    let correct = entry.question.answers[selection].isCorrect

                    HStack(alignment: .top, spacing: 8) {
                        Image(systemName: correct ? "checkmark.circle.fill" : "info.circle.fill")
                            .font(.caption)
                            .foregroundStyle(correct ? Color.green : Theme.accent)
                            .padding(.top, 2)

                        Text(
                            LocalizedStringKey(
                                correct
                                    ? entry.question.answers[selection].note
                                    : entry.question.answers[entry.question.correctIndex].note
                            )
                        )
                        .font(.caption)
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        (correct ? Color.green : Theme.accent).opacity(0.08),
                        in: .rect(cornerRadius: 10)
                    )
                } else {
                    Text("Tap an answer. One question a day, from \(entry.chapter.title).")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }

                if dailySelection != nil {
                    Text("Tap another answer to try it again — your best result is kept.")
                        .font(.caption2)
                        .foregroundStyle(.tertiary)
                }
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .hudSurface(radius: 24, tint: Theme.accent)
        }
    }

    private func dailyChallengeAnswer(
        _ entry: (question: ChallengeQuestion, chapter: Chapter),
        index: Int
    ) -> some View {
        let answered = dailySelection != nil
        let picked = dailySelection == index
        let correct = entry.question.answers[index].isCorrect

        return Button {
            guard dailySelection != index else { return }

            withAnimation(.snappy) {
                dailySelection = index
                dailyChallenge.record(index, correct: correct)
            }

            Haptics.notify(success: correct)
        } label: {
            Text(CodeHighlighter.highlight(entry.question.answers[index].code, scheme: scheme))
                .font(.system(size: 12, design: .monospaced))
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(10)
                .background(
                    answered && correct
                        ? Color.green.opacity(0.12)
                        : (answered && picked ? Color.red.opacity(0.10) : Color.primary.opacity(0.04)),
                    in: .rect(cornerRadius: 10)
                )
                .overlay {
                    RoundedRectangle(cornerRadius: 10)
                        .strokeBorder(
                            answered && correct ? Color.green.opacity(0.5) : Color.clear,
                            lineWidth: 1
                        )
                }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Answer \(["A", "B", "C", "D"][min(max(index, 0), 3)])")
    }

    private func continueRow(_ lesson: Lesson) -> some View {
        let chapter = Curriculum.chapter(for: lesson)
        let position = chapter?
            .lessons
            .firstIndex(where: { $0.id == lesson.id })
            .map { $0 + 1 }
        let fraction = chapter.map { progress.fractionComplete(in: $0) } ?? 0

        return VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 14) {
                VStack(alignment: .leading, spacing: 5) {
                    Text(completedCount == 0 ? "START HERE" : "UP NEXT")
                        .font(.caption2.weight(.bold))
                        .tracking(1.2)
                        .foregroundStyle(Theme.accent)

                    Text(lesson.title)
                        .font(.headline)
                        .foregroundStyle(.primary)

                    if let chapter, let position {
                        Text("Lesson \(position) of \(chapter.lessons.count) in \(chapter.title)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    } else {
                        Text(lesson.subtitle)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                            .multilineTextAlignment(.leading)
                    }
                }

                Spacer(minLength: 0)

                Image(systemName: "arrow.right")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 42, height: 42)
                    .background(Theme.accent, in: .circle)
            }

            ProgressBar(value: fraction, tint: chapter?.tint ?? Theme.accent)
        }
        .padding(16)
    }

    private var practiceInsteadRow: some View {
        NavigationLink {
            MixedPracticeView()
        } label: {
            HStack(spacing: 14) {
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 42, height: 42)
                    .background(Color.green, in: .circle)

                VStack(alignment: .leading, spacing: 2) {
                    Text("Every lesson learned")
                        .font(.headline)
                        .foregroundStyle(.primary)

                    Text("Keep it sharp with a mixed run or a drill.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                        .multilineTextAlignment(.leading)
                }

                Spacer(minLength: 0)

                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.tertiary)
            }
            .padding(14)
        }
        .buttonStyle(.plain)
    }

    private var chaptersSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .firstTextBaseline) {
                Text("Chapters")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)
                Spacer()
                Text("\(Curriculum.chapters.count) parts")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 4)

            ForEach(Curriculum.chapters) { chapter in
                NavigationLink {
                    ChapterDetailView(chapter: chapter)
                } label: {
                    ChapterCard(chapter: chapter, completed: progress.completedCount(in: chapter))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var footer: some View {
        Text("No images, no web views — every pixel here is drawn by the framework you are learning.")
            .font(.caption2)
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .padding(.top, 8)
    }

    /// The two practice routes, as one calm group of rows.
    private var practiceGroup: some View {
        VStack(spacing: 0) {
            NavigationLink {
                MixedPracticeView()
            } label: {
                practiceRow(
                    icon: "dice",
                    tint: Theme.accent,
                    title: "Practice me",
                    subtitle: "10 questions from every chapter"
                )
            }
            .buttonStyle(.plain)

            rowDivider

            NavigationLink {
                MixedPracticeView(speed: true)
            } label: {
                practiceRow(
                    icon: "stopwatch",
                    tint: .orange,
                    title: "Speed round",
                    subtitle: "Three minutes, as many questions as you can.",
                    trailing: progress.bestSpeedTotal > 0 ? "\(progress.bestSpeedScore)" : nil
                )
            }
            .buttonStyle(.plain)
        }
        .hudSurface(radius: 24)
    }

    private func practiceRow(
        icon: String,
        tint: Color,
        title: String,
        subtitle: String,
        trailing: String? = nil
    ) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.white)
                .frame(width: 40, height: 40)
                .background(tint, in: .circle)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)

                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                    .multilineTextAlignment(.leading)
            }

            Spacer(minLength: 8)

            if let trailing {
                Text(trailing)
                    .font(.subheadline.weight(.semibold).monospacedDigit())
                    .foregroundStyle(tint)
            }

            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .contentShape(Rectangle())
    }

    private func linkRow(icon: String, tint: Color, title: String, subtitle: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(tint)
                .frame(width: 40, height: 40)
                .background(tint.opacity(0.12), in: .rect(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)

                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                    .multilineTextAlignment(.leading)
            }

            Spacer(minLength: 8)

            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .contentShape(Rectangle())
    }
}

/// A compact row for a lesson, used by the Saved section and by search results.
struct LessonLinkRow: View {
    let lesson: Lesson
    let chapter: Chapter?
    let done: Bool

    private var tint: Color {
        chapter?.tint ?? Theme.accent
    }

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(done ? tint : tint.opacity(0.12))
                    .frame(width: 30, height: 30)

                if done {
                    Image(systemName: "checkmark")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(.white)
                } else {
                    Image(systemName: "play.fill")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(tint)
                }
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(lesson.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)
                    .lineLimit(1)

                Text(lesson.subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)

                if let chapter {
                    Text(chapter.title)
                        .font(.caption2)
                        .foregroundStyle(.tertiary)
                }
            }

            Spacer(minLength: 4)

            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .padding(12)
        .hudSurface(radius: 16, tint: tint)
    }
}

/// Wraps a row so that swiping it left reveals a Remove button.
struct SwipeToRemove<Content: View>: View {
    let onRemove: () -> Void
    let content: Content

    @State private var offset: CGFloat = 0
    @State private var isOpen = false

    private let actionWidth: CGFloat = 92

    init(onRemove: @escaping () -> Void, @ViewBuilder content: () -> Content) {
        self.onRemove = onRemove
        self.content = content()
    }

    var body: some View {
        ZStack(alignment: .trailing) {
            Button(role: .destructive) {
                onRemove()
            } label: {
                VStack(spacing: 3) {
                    Image(systemName: "trash")
                    Text("Remove")
                        .font(.caption2.weight(.semibold))
                }
                .foregroundStyle(.white)
                .frame(width: actionWidth - 10)
                .frame(maxHeight: .infinity)
                .background(Color.red, in: .rect(cornerRadius: 16))
            }
            .buttonStyle(.plain)
            .opacity(offset < -4 ? 1 : 0)

            content
                .offset(x: offset)
                .simultaneousGesture(
                    DragGesture(minimumDistance: 16)
                        .onChanged { value in
                            let width = value.translation.width
                            guard abs(width) > abs(value.translation.height) else { return }
                            let base = isOpen ? -actionWidth : 0
                            offset = min(0, max(-actionWidth, base + width))
                        }
                        .onEnded { value in
                            let width = value.translation.width
                            withAnimation(.snappy) {
                                if width < -actionWidth * 0.4 {
                                    offset = -actionWidth
                                    isOpen = true
                                } else {
                                    offset = 0
                                    isOpen = false
                                }
                            }
                        }
                )
        }
    }
}

struct ChapterCard: View {
    let chapter: Chapter
    let completed: Int

    private var fraction: Double {
        chapter.lessons.isEmpty ? 0 : Double(completed) / Double(chapter.lessons.count)
    }

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: chapter.symbol)
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(chapter.tint)
                .frame(width: 50, height: 50)
                .background(chapter.tint.opacity(0.14), in: .rect(cornerRadius: 16))
                .shadow(color: chapter.tint.opacity(0.35), radius: 6, y: 3)

            VStack(alignment: .leading, spacing: 5) {
                HStack(alignment: .firstTextBaseline) {
                    Text(chapter.title)
                        .font(.headline)
                        .foregroundStyle(.primary)
                    Spacer(minLength: 8)
                    Text("\(completed)/\(chapter.lessons.count)")
                        .font(.caption.monospacedDigit())
                        .foregroundStyle(.secondary)
                }

                Text(chapter.subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)

                ProgressBar(value: fraction, tint: chapter.tint)
                    .padding(.top, 4)
            }
        }
        .padding(14)
        .hudSurface(radius: 20, tint: chapter.tint)
    }
}

struct ProgressBar: View {
    let value: Double
    var tint: Color = Theme.accent

    var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(tint.opacity(0.16))

                Capsule()
                    .fill(tint)
                    .frame(width: proxy.size.width * CGFloat(min(max(value, 0), 1)))
            }
        }
        .frame(height: 6)
    }
}

#Preview {
    HomeView()
        .environmentObject(ProgressStore())
}
