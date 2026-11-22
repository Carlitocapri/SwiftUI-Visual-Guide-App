//
//  MistakeReviewView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// A read-only review of the questions a run got wrong: what was picked, what was
/// right, why, and where to read it.
struct MistakeReviewView: View {
    let mistakes: [PracticeMistake]
    let total: Int
    var isDrill: Bool = false

    @Environment(\.colorScheme) private var scheme

    /// The app's dark code panel colour, used for both answer blocks.
    private let codeSurface = Color(red: 0.10, green: 0.11, blue: 0.15)
    private let wrongTint = Color(red: 0.93, green: 0.42, blue: 0.45)

    private var ordered: [PracticeMistake] {
        mistakes.sorted { lhs, rhs in
            let left = Curriculum.chapters.firstIndex { $0.id == lhs.chapter.id } ?? 0
            let right = Curriculum.chapters.firstIndex { $0.id == rhs.chapter.id } ?? 0
            return left < right
        }
    }

    private var drillChapterIDs: [String] {
        var seen: [String] = []
        for mistake in ordered where !seen.contains(mistake.chapter.id) {
            seen.append(mistake.chapter.id)
        }
        return seen
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                header

                if ordered.isEmpty {
                    emptyState
                } else {
                    ForEach(ordered) { mistake in
                        card(mistake)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 110)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .overlay(alignment: .bottom) {
            if !ordered.isEmpty {
                drillButton
                    .padding(.horizontal, 20)
                    .padding(.bottom, 8)
            }
        }
    }

    // MARK: - Header

    private var eyebrow: String {
        isDrill ? "DRILL" : "PRACTICE RUN"
    }

    private var subtitle: String {
        switch mistakes.count {
        case 0: return "Everything landed. Nothing to review."
        case 1: return "One slipped past you. Here's why."
        case 2: return "Two slipped past you. Here's why."
        case 3: return "Three slipped past you. Here's why."
        default: return "\(mistakes.count) slipped past you. Here's why."
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(eyebrow)
                .font(.caption.weight(.bold))
                .tracking(1.2)
                .foregroundStyle(Theme.accent)

            HStack(alignment: .firstTextBaseline, spacing: 12) {
                Text("Review")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundStyle(.primary)

                Spacer(minLength: 0)

                Text("\(mistakes.count) of \(total) wrong")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Theme.accent)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Theme.accent.opacity(0.10), in: .capsule)
                    .fixedSize()
            }

            Text(subtitle)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.top, 4)
    }

    private var emptyState: some View {
        HStack(spacing: 10) {
            Image(systemName: "checkmark.seal.fill")
                .foregroundStyle(.green)

            Text("No mistakes in this run.")
                .font(.subheadline)
                .foregroundStyle(.primary)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 18))
    }

    // MARK: - One mistake

    private func card(_ mistake: PracticeMistake) -> some View {
        let correctIndex = mistake.question.correctIndex
        let picked = mistake.question.answers.indices.contains(mistake.picked)
            ? mistake.question.answers[mistake.picked]
            : mistake.question.answers[0]
        let correct = mistake.question.answers[correctIndex]

        return VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 6) {
                Circle()
                    .fill(mistake.chapter.tint)
                    .frame(width: 9, height: 9)

                Text(mistake.chapter.title)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(mistake.chapter.tint)
            }

            Text(mistake.question.prompt)
                .font(.headline)
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 6)

            Text("Your answer")
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.top, 12)

            answerBlock(picked.code, chip: .wrong(letter: letter(for: mistake.picked), tint: wrongTint))
                .padding(.top, 6)

            Text("Correct")
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.top, 14)

            answerBlock(correct.code, chip: .correct)
                .padding(.top, 6)

            Text(LocalizedStringKey(correct.note))
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 12)

            Divider()
                .padding(.top, 16)

            lessonLink(for: mistake.chapter)
                .padding(.top, 12)
        }
        .padding(16)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 24))
    }

    @ViewBuilder
    private func lessonLink(for chapter: Chapter) -> some View {
        if let lesson = chapter.lessons.first {
            NavigationLink {
                LessonView(lesson: lesson)
            } label: {
                HStack(spacing: 8) {
                    Text("Read the lesson")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(Theme.accent)

                    Spacer(minLength: 0)

                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Theme.accent)
                }
                .contentShape(.rect)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Read the lesson that teaches \(chapter.title)")
        }
    }

    // MARK: - Answer block

    private enum Chip {
        case wrong(letter: String, tint: Color)
        case correct
    }

    private func answerBlock(_ code: String, chip: Chip) -> some View {
        let border: Color

        switch chip {
        case .wrong(_, let tint):
            border = tint.opacity(0.55)
        case .correct:
            border = Theme.accent.opacity(0.7)
        }

        return HStack(spacing: 10) {
            chipView(chip)

            Text(CodeHighlighter.highlight(code, scheme: .dark))
                .font(.system(size: 13, design: .monospaced))
                .lineSpacing(2)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(12)
        .background(codeSurface, in: .rect(cornerRadius: 14))
        .overlay {
            RoundedRectangle(cornerRadius: 14)
                .strokeBorder(border, lineWidth: 1)
        }
    }

    @ViewBuilder
    private func chipView(_ chip: Chip) -> some View {
        switch chip {
        case .wrong(let letter, let tint):
            Text(letter)
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .foregroundStyle(.white)
                .frame(width: 30, height: 30)
                .background(tint, in: .circle)

        case .correct:
            Image(systemName: "checkmark")
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 30, height: 30)
                .background(Theme.accent, in: .circle)
        }
    }

    private func letter(for answerIndex: Int) -> String {
        let letters = ["A", "B", "C", "D"]
        return letters[min(max(answerIndex, 0), letters.count - 1)]
    }

    // MARK: - Bottom action

    private var drillButton: some View {
        VStack(spacing: 8) {
            NavigationLink {
                MixedPracticeView(replay: ordered.map {
                    MixedQuestion(question: $0.question, chapter: $0.chapter)
                })
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "arrow.counterclockwise")
                    Text("Practice these \(ordered.count) again")
                }
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 17)
                .background(Theme.accent, in: .capsule)
                .shadow(color: Theme.accent.opacity(0.28), radius: 14, y: 8)
            }
            .buttonStyle(.plain)

            NavigationLink {
                MixedPracticeView(chapterIDs: drillChapterIDs)
            } label: {
                Text("Or drill the \(drillChapterIDs.count == 1 ? "chapter" : "chapters") instead")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(Theme.accent)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 8)
    }
}

#Preview {
    NavigationStack {
        MistakeReviewView(
            mistakes: [],
            total: 10,
            isDrill: false
        )
        .environmentObject(ProgressStore())
        .environmentObject(SessionSettings())
        .environmentObject(NotesStore())
    }
}
