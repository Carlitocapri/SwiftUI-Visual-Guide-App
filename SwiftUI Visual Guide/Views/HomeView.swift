//
//  HomeView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var progress: ProgressStore

    @AppStorage("reminder.choice") private var reminderRaw = ReminderChoice.off.rawValue
    @State private var showingReminderDenied = false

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
                VStack(alignment: .leading, spacing: 22) {
                    hero
                    dailyGoalCard
                    savedSection
                    summaryCard

                    if let next = Curriculum.nextLesson(afterCompleted: progress.completed) {
                        NavigationLink {
                            LessonView(lesson: next)
                        } label: {
                            continueCard(next)
                        }
                        .buttonStyle(.plain)
                    }

                    practiceCard
                    chaptersSection
                    notebookCard
                    examplesCard
                    footer
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 40)
            }
            .background(Color(uiColor: .systemGroupedBackground))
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
            HStack(alignment: .firstTextBaseline) {
                Circle()
                    .fill(Theme.neon)
                    .frame(width: 6, height: 6)
                    .shadow(color: Theme.neon.opacity(0.9), radius: 4)

                Text("SWIFTUI, MADE VISIBLE")
                    .font(.caption.weight(.bold))
                    .tracking(1.6)
                    .foregroundStyle(Theme.accent)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)

                Spacer(minLength: 8)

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

    // MARK: - Daily goal

    private var dailyGoalCard: some View {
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
        .padding(14)
        .hudSurface(radius: 20, tint: Theme.accent)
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

    private func continueCard(_ lesson: Lesson) -> some View {
        HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 5) {
                Text(completedCount == 0 ? "START HERE" : "UP NEXT")
                    .font(.caption2.weight(.bold))
                    .tracking(1.2)
                    .foregroundStyle(Theme.accent)

                Text(lesson.title)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(lesson.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
            }

            Spacer(minLength: 0)

            Image(systemName: "arrow.right")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 42, height: 42)
                .background(Theme.accent, in: .circle)
        }
        .padding(16)
        .background(Theme.accent.opacity(0.10), in: .rect(cornerRadius: Theme.cardRadius))
        .overlay {
            RoundedRectangle(cornerRadius: Theme.cardRadius)
                .strokeBorder(Theme.accent.opacity(0.18), lineWidth: 1)
        }
        .shadow(color: Theme.accent.opacity(0.20), radius: 16, y: 8)
    }

    private var chaptersSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .firstTextBaseline) {
                Text("Chapters")
                    .font(.title3.weight(.bold))
                Spacer()
                Text("\(Curriculum.chapters.count) parts")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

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

    private var practiceCard: some View {
        NavigationLink {
            MixedPracticeView()
        } label: {
            HStack(spacing: 14) {
                Image(systemName: "dice")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 42, height: 42)
                    .background(Theme.accent, in: .circle)
                    .shadow(color: Theme.accent.opacity(0.5), radius: 8, y: 4)

                VStack(alignment: .leading, spacing: 2) {
                    Text("Practice me")
                        .font(.headline)
                        .foregroundStyle(.primary)

                    Text("10 mixed questions from every chapter")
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
            .hudSurface(radius: 20, tint: Theme.accent)
        }
        .buttonStyle(.plain)
    }

    private var notebookCard: some View {
        NavigationLink {
            NotebookView()
        } label: {
            HStack(spacing: 12) {
                Image(systemName: "book.closed")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.teal)
                    .frame(width: 44, height: 44)
                    .background(Color.teal.opacity(0.14), in: .rect(cornerRadius: 14))

                VStack(alignment: .leading, spacing: 2) {
                    Text("Notebook")
                        .font(.headline)
                        .foregroundStyle(.primary)

                    Text("Everything you wrote down, in one place.")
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
            .hudSurface(radius: 20, tint: Color.teal)
        }
        .buttonStyle(.plain)
    }

    private var examplesCard: some View {
        NavigationLink {
            ExamplesGalleryView()
        } label: {
            HStack(spacing: 12) {
                Image(systemName: "rectangle.on.rectangle.angled")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.orange)
                    .frame(width: 44, height: 44)
                    .background(Color.orange.opacity(0.14), in: .rect(cornerRadius: 14))

                VStack(alignment: .leading, spacing: 2) {
                    Text("Example screens")
                        .font(.headline)
                        .foregroundStyle(.primary)

                    Text("Three real layouts, annotated line by line.")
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
            .hudSurface(radius: 20, tint: Color.orange)
        }
        .buttonStyle(.plain)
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
