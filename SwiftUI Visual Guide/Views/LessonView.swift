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

    init(lesson: Lesson) {
        self.lesson = lesson
        _values = State(initialValue: lesson.initial)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                previewSection

                if !lesson.params.isEmpty {
                    ParameterControls(values: $values, params: lesson.params)
                }

                codeSection
                notesSection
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
                    UINotificationFeedbackGenerator().notificationOccurred(.success)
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

                if !lesson.params.isEmpty {
                    Text("updates as you tweak")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }

            ScrollView(.horizontal, showsIndicators: false) {
                Text(CodeHighlighter.highlight(lesson.code(values), scheme: scheme))
                    .font(.system(size: 13, weight: .regular, design: .monospaced))
                    .lineSpacing(3)
                    .textSelection(.enabled)
                    .padding(14)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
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

    private var actions: some View {
        VStack(spacing: 10) {
            Button {
                let wasCompleted = progress.isCompleted(lesson.id)
                let metGoalBefore = progress.hasMetDailyGoal

                withAnimation(.snappy) { progress.toggle(lesson.id) }
                UINotificationFeedbackGenerator().notificationOccurred(.success)

                if !wasCompleted,
                   !metGoalBefore,
                   progress.hasMetDailyGoal,
                   !progress.hasCelebratedGoalToday {
                    progress.markGoalCelebrated()
                    UINotificationFeedbackGenerator().notificationOccurred(.success)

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
