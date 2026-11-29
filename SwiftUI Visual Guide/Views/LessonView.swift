//
//  LessonView.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import UIKit

struct LessonView: View {
    let lesson: Lesson

    @EnvironmentObject private var progress: ProgressStore
    @EnvironmentObject private var settings: SessionSettings
    @EnvironmentObject private var notes: NotesStore
    @Environment(\.colorScheme) private var scheme

    @State private var values: DemoValues
    @State private var activeSheet: LessonSheet?
    @State private var showingGoalCelebration = false
    @State private var checkSelection: Int?

    init(lesson: Lesson) {
        self.lesson = lesson
        _values = State(initialValue: lesson.initial)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                previewSection

                if !lesson.visibleParams(values).isEmpty {
                    ParameterControls(values: $values, params: lesson.visibleParams(values))
                }

                codeSection
                notesSection
                checkSection
                actions
            }
            .padding(20)
            .padding(.bottom, 24)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle(lesson.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    withAnimation(.snappy) { values = lesson.initial }
                } label: {
                    Image(systemName: "arrow.counterclockwise")
                }
                .disabled(values == lesson.initial)
                .accessibilityLabel("Reset the example")
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    withAnimation(.snappy) { progress.toggleBookmark(lesson.id) }
                    Haptics.success()
                } label: {
                    Image(systemName: progress.isBookmarked(lesson.id) ? "bookmark.fill" : "bookmark")
                }
                .tint(Theme.accent)
                .accessibilityLabel(
                    progress.isBookmarked(lesson.id) ? "Remove from saved" : "Save this lesson"
                )
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    activeSheet = .note
                } label: {
                    Image(systemName: "square.and.pencil")
                }
                .tint(Theme.accent)
                .accessibilityLabel(notes.note(for: lesson.id) == nil ? "Note" : "Edit your note")
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    activeSheet = .share
                } label: {
                    Image(systemName: "square.and.arrow.up")
                }
                .tint(Theme.accent)
                .accessibilityLabel("Share this lesson")
            }
        }
        .sheet(item: $activeSheet) { sheet in
            switch sheet {
            case .note:
                LessonNoteEditor(
                    lesson: lesson,
                    initialText: notes.note(for: lesson.id)?.text ?? ""
                )
            case .share:
                LessonShareView(lesson: lesson, values: values)
            }
        }
        .overlay {
            if showingGoalCelebration {
                DailyGoalCelebration(goal: progress.dailyGoal) {
                    withAnimation(.snappy) { showingGoalCelebration = false }
                }
                .transition(.opacity)
            }
        }
    }

    private var previewSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Label("Live preview", systemImage: "play.rectangle")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)

                Spacer()

                Button {
                    withAnimation(.snappy) { settings.comparesAppearance.toggle() }
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "circle.lefthalf.filled")
                        Text("Light / Dark")
                    }
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(settings.comparesAppearance ? Color.white : Theme.accent)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(
                        settings.comparesAppearance ? Theme.accent : Theme.accent.opacity(0.12),
                        in: .capsule
                    )
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Compare light and dark")
                .accessibilityAddTraits(settings.comparesAppearance ? [.isSelected] : [])
            }

            if settings.comparesAppearance {
                LightDarkCanvas {
                    lesson.demo(values)
                }
                .animation(.snappy(duration: 0.3), value: values)
            } else {
                PreviewCanvas {
                    lesson.demo(values)
                }
                .animation(.snappy(duration: 0.3), value: values)
            }

            Text(lesson.subtitle)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 2)
        }
    }

    private var codeSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Label("Code", systemImage: "chevron.left.forwardslash.chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)

                Spacer()

                OpenInPlaygroundButton(code: lesson.code(values))

                if !lesson.params.isEmpty {
                    Text("updates as you tweak")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }

            Text(CodeHighlighter.highlight(lesson.code(values), scheme: scheme))
                .font(.system(size: 13, weight: .regular, design: .monospaced))
                .lineSpacing(3)
                .textSelection(.enabled)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(14)
                .background(Theme.codeBackground(scheme), in: .rect(cornerRadius: 16))
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color.primary.opacity(0.07), lineWidth: 1)
                }
        }
    }

    private var notesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach(lesson.bullets.indices, id: \.self) { index in
                bulletRow(lesson.bullets[index])
            }

            if let tip = lesson.tip {
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "lightbulb.fill")
                        .font(.caption)
                        .foregroundStyle(.orange)
                        .padding(.top, 2)

                    Text(LocalizedStringKey(tip))
                        .font(.subheadline)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Theme.accent.opacity(0.08), in: .rect(cornerRadius: 14))
            }
        }
    }

    private func bulletRow(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Circle()
                .fill(Theme.accent)
                .frame(width: 5, height: 5)
                .padding(.top, 7)

            Text(LocalizedStringKey(text))
                .font(.subheadline)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    // MARK: - Check yourself

    private var chapterQuestions: [ChallengeQuestion] {
        guard let chapter = Curriculum.chapter(for: lesson) else { return [] }
        return Challenges.questions(for: chapter.id)
    }

    /// The question for this lesson: the same one each time, picked by its place
    /// in the chapter so no two lessons share it.
    private var checkQuestion: ChallengeQuestion? {
        guard let chapter = Curriculum.chapter(for: lesson),
              let index = chapter.lessons.firstIndex(where: { $0.id == lesson.id }),
              !chapterQuestions.isEmpty else {
            return nil
        }

        return chapterQuestions[index % chapterQuestions.count]
    }

    @ViewBuilder
    private var checkSection: some View {
        if let question = checkQuestion {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 6) {
                    Label("Check yourself", systemImage: "questionmark.bubble")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)

                    Spacer(minLength: 0)

                    if progress.lessonCheck(for: lesson.id) == true {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.subheadline)
                            .foregroundStyle(.green)
                    }
                }

                Text(question.prompt)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)

                VStack(spacing: 8) {
                    ForEach(question.answers.indices, id: \.self) { index in
                        checkAnswerRow(question, index: index)
                    }
                }

                if let checkSelection {
                    let picked = question.answers[checkSelection]
                    let correct = picked.isCorrect

                    HStack(alignment: .top, spacing: 8) {
                        Image(systemName: correct ? "checkmark.circle.fill" : "info.circle.fill")
                            .font(.caption)
                            .foregroundStyle(correct ? Color.green : Theme.accent)
                            .padding(.top, 2)

                        Text(
                            LocalizedStringKey(
                                correct
                                    ? picked.note
                                    : question.answers[question.correctIndex].note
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
                } else if progress.lessonCheck(for: lesson.id) == true {
                    Text("You got this right earlier. Answer again to be sure.")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 18))
        }
    }

    private func checkAnswerRow(_ question: ChallengeQuestion, index: Int) -> some View {
        let answered = checkSelection != nil
        let picked = checkSelection == index
        let correct = question.answers[index].isCorrect

        return Button {
            guard checkSelection == nil else { return }

            withAnimation(.snappy) {
                checkSelection = index
                progress.recordLessonCheck(lesson.id, correct: correct)
            }

            Haptics.notify(success: correct)
        } label: {
            Text(CodeHighlighter.highlight(question.answers[index].code, scheme: scheme))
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
        .disabled(answered)
    }

    private var actions: some View {
        VStack(spacing: 10) {
            Button {
                let wasCompleted = progress.isCompleted(lesson.id)
                let metGoalBefore = progress.hasMetDailyGoal

                withAnimation(.snappy) { progress.toggle(lesson.id) }
                Haptics.success()

                if !wasCompleted,
                   !metGoalBefore,
                   progress.hasMetDailyGoal,
                   !progress.hasCelebratedGoalToday {
                    progress.markGoalCelebrated()
                    Haptics.success()

                    withAnimation(.spring(response: 0.45, dampingFraction: 0.75)) {
                        showingGoalCelebration = true
                    }
                }
            } label: {
                Label(
                    progress.isCompleted(lesson.id) ? "Learned" : "Mark as learned",
                    systemImage: progress.isCompleted(lesson.id) ? "checkmark.circle.fill" : "circle"
                )
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
            .tint(progress.isCompleted(lesson.id) ? Color.green : Theme.accent)

            if let next = Curriculum.lesson(after: lesson) {
                NavigationLink {
                    LessonView(lesson: next)
                } label: {
                    HStack(spacing: 12) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("NEXT UP")
                                .font(.caption2.weight(.bold))
                                .tracking(1.2)
                                .foregroundStyle(.secondary)

                            Text(next.title)
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(.primary)
                        }

                        Spacer(minLength: 0)

                        Image(systemName: "arrow.right")
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(Theme.accent)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity)
                    .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 16))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.top, 4)
    }
}

#Preview {
    NavigationStack {
        LessonView(lesson: FoundationsChapter.textLesson)
            .environmentObject(ProgressStore())
            .environmentObject(SessionSettings())
            .environmentObject(NotesStore())
    }
}

private enum LessonSheet: String, Identifiable {
    case note
    case share

    var id: String { rawValue }
}
