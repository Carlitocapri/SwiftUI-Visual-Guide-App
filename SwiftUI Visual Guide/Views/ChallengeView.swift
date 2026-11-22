//
//  ChallengeView.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import Foundation
import UIKit

struct ChallengeView: View {
    let chapter: Chapter

    @EnvironmentObject private var progress: ProgressStore
    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) private var scheme

    @State private var questions: [ChallengeQuestion]
    @State private var index = 0
    @State private var selection: Int?
    @State private var correctCount = 0
    @State private var showingResult = false

    init(chapter: Chapter) {
        self.chapter = chapter
        _questions = State(initialValue: Challenges.questions(for: chapter.id))
    }

    private var current: ChallengeQuestion? {
        questions.indices.contains(index) ? questions[index] : nil
    }

    private var isLastQuestion: Bool {
        index + 1 >= questions.count
    }

    var body: some View {
        Group {
            if showingResult {
                ChallengeResultView(
                    chapter: chapter,
                    score: correctCount,
                    total: questions.count,
                    onRetry: { restart() },
                    onDone: { dismiss() }
                )
            } else if let question = current {
                quiz(question)
            } else {
                ContentUnavailableView(
                    "No challenge yet",
                    systemImage: "questionmark.circle",
                    description: Text("This chapter's questions are still being written.")
                )
            }
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Quiz

    private func quiz(_ question: ChallengeQuestion) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                header
                previewCanvas(question)

                VStack(alignment: .leading, spacing: 6) {
                    Text(question.prompt)
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("Choose the snippet that produces what you see above.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, 2)

                VStack(spacing: 12) {
                    ForEach(question.answers.indices, id: \.self) { answerIndex in
                        answerCard(question: question, answerIndex: answerIndex)
                    }
                }

                if let selection {
                    VStack(spacing: 8) {
                        if question.answers[selection].isCorrect {
                            noteCard(
                                "Why this works",
                                question.answers[selection].note,
                                tint: Theme.accent
                            )
                        } else {
                            noteCard(
                                "Why not this one",
                                question.answers[selection].note,
                                tint: .red
                            )

                            noteCard(
                                "The right answer",
                                question.answers[question.correctIndex].note,
                                tint: Theme.accent
                            )
                        }
                    }
                    .transition(.opacity.combined(with: .move(edge: .top)))
                }

                Button(action: advance) {
                    nextLabel
                }
                .buttonStyle(.plain)
                .disabled(selection == nil)
                .opacity(selection == nil ? 0.45 : 1)

                Button("Skip this one") {
                    advance()
                }
                .font(.subheadline.weight(.medium))
                .foregroundStyle(Theme.accent)
                .frame(maxWidth: .infinity)
            }
            .padding(.horizontal, 20)
            .padding(.top, 6)
            .padding(.bottom, 32)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .animation(.snappy, value: selection)
    }

    private var header: some View {
        VStack(spacing: 10) {
            Text("\(chapter.title) · Question \(index + 1) of \(questions.count)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .contentTransition(.numericText())

            HStack(spacing: 6) {
                ForEach(questions.indices, id: \.self) { slot in
                    Capsule()
                        .fill(slot <= index ? Theme.accent : Color.primary.opacity(0.08))
                        .frame(maxWidth: .infinity)
                        .frame(height: 5)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 4)
    }

    private func previewCanvas(_ question: ChallengeQuestion) -> some View {
        ZStack {
            CanvasBackground()
            question.preview()
                .padding(16)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 190)
        .clipShape(.rect(cornerRadius: 20))
        .padding(12)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 24))
    }

    private func answerCard(question: ChallengeQuestion, answerIndex: Int) -> some View {
        let answer = question.answers[answerIndex]
        let answered = selection != nil
        let isPicked = selection == answerIndex
        let revealCorrect = answered && answer.isCorrect

        let border: Color = revealCorrect
            ? Theme.accent
            : (answered && isPicked ? Color.red.opacity(0.55) : Color.primary.opacity(0.08))

        let cardBackground: Color = revealCorrect
            ? Theme.accent.opacity(0.06)
            : (answered && isPicked ? Color.red.opacity(0.05) : Color(uiColor: .secondarySystemGroupedBackground))

        let chipBackground: Color = revealCorrect
            ? Theme.accent.opacity(0.14)
            : (answered && isPicked ? Color.red.opacity(0.14) : Color.primary.opacity(0.06))

        let chipForeground: Color = revealCorrect
            ? Theme.accent
            : (answered && isPicked ? Color.red : Color.primary.opacity(0.55))

        return Button {
            pick(answerIndex)
        } label: {
            HStack(alignment: .top, spacing: 12) {
                Text(letter(for: answerIndex))
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundStyle(chipForeground)
                    .frame(width: 34, height: 34)
                    .background(chipBackground, in: .circle)

                Text(CodeHighlighter.highlight(answer.code, scheme: scheme))
                    .font(.system(size: 13, design: .monospaced))
                    .lineSpacing(2)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)

                if revealCorrect {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 22))
                        .foregroundStyle(.green)
                } else if answered && isPicked {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 22))
                        .foregroundStyle(.red)
                }
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(cardBackground, in: .rect(cornerRadius: 16))
            .overlay {
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(border, lineWidth: revealCorrect || (answered && isPicked) ? 1.5 : 1)
            }
        }
        .buttonStyle(.plain)
        .disabled(answered)
        .accessibilityLabel("Answer \(letter(for: answerIndex))")
    }

    private func noteCard(_ title: String, _ note: String, tint: Color) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "info.circle.fill")
                .font(.subheadline)
                .foregroundStyle(tint)

            VStack(alignment: .leading, spacing: 3) {
                Text(title.uppercased())
                    .font(.caption2.weight(.bold))
                    .tracking(0.8)
                    .foregroundStyle(tint)

                Text(LocalizedStringKey(note))
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(tint.opacity(0.08), in: .rect(cornerRadius: 14))
    }

    private var nextLabel: some View {
        HStack(spacing: 8) {
            Text(isLastQuestion ? "See results" : "Next question")
                .font(.headline)

            Image(systemName: "chevron.right")
                .font(.headline.weight(.semibold))
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 17)
        .background(Theme.accent, in: .capsule)
    }

    private func letter(for answerIndex: Int) -> String {
        let letters = ["A", "B", "C", "D"]
        return letters[min(max(answerIndex, 0), letters.count - 1)]
    }

    // MARK: - Flow

    private func pick(_ answerIndex: Int) {
        guard selection == nil, let question = current else { return }
        let correct = question.answers[answerIndex].isCorrect

        Haptics.notify(success: correct)

        withAnimation(.snappy) {
            selection = answerIndex
            if correct {
                correctCount += 1
            }
        }
    }

    private func advance() {
        guard !showingResult else { return }

        if isLastQuestion {
            progress.completeChallenge(chapter.id, score: correctCount)
            withAnimation(.snappy) {
                showingResult = true
            }
        } else {
            withAnimation(.easeInOut(duration: 0.2)) {
                index += 1
                selection = nil
            }
        }
    }

    private func restart() {
        withAnimation(.snappy) {
            index = 0
            selection = nil
            correctCount = 0
            showingResult = false
        }
    }
}

struct ChallengeResultView: View {
    let chapter: Chapter
    let score: Int
    let total: Int
    let onRetry: () -> Void
    let onDone: () -> Void

    @State private var celebrating = false

    private var perfect: Bool {
        total > 0 && score == total
    }

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            ZStack {
                ForEach(0..<12, id: \.self) { index in
                    Circle()
                        .fill(Theme.accent.opacity(0.35))
                        .frame(width: 8, height: 8)
                        .offset(
                            x: CGFloat(cos(Double(index) / 12 * 2 * .pi)) * (celebrating ? 100 : 18),
                            y: CGFloat(sin(Double(index) / 12 * 2 * .pi)) * (celebrating ? 100 : 18)
                        )
                        .opacity(celebrating ? 0 : 1)
                        .scaleEffect(celebrating ? 0.4 : 1)
                }

                Image(systemName: perfect ? "checkmark.seal.fill" : "arrow.counterclockwise.circle.fill")
                    .font(.system(size: 82))
                    .foregroundStyle(Theme.accent)
                    .scaleEffect(celebrating ? 1 : 0.4)
                    .opacity(celebrating ? 1 : 0)
            }
            .frame(height: 210)

            Text(perfect ? "Chapter mastered" : "\(score) of \(total) correct")
                .font(.system(size: 28, weight: .heavy))
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)

            Text(
                perfect
                    ? "You answered every question in \(chapter.title) correctly."
                    : "Review \(chapter.title) and try the challenge again to master it."
            )
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
            .fixedSize(horizontal: false, vertical: true)
            .padding(.top, 8)
            .padding(.horizontal, 32)

            Spacer()

            VStack(spacing: 10) {
                Button {
                    onRetry()
                } label: {
                    Text("Practice again")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Theme.accent, in: .capsule)
                }
                .buttonStyle(.plain)

                Button {
                    onDone()
                } label: {
                    Text("Back to the chapter")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(Theme.accent)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 28)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear {
            celebrating = false
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                celebrating = true
            }
        }
    }
}

#Preview {
    NavigationStack {
        ChallengeView(chapter: FoundationsChapter.chapter)
            .environmentObject(ProgressStore())
    }
}
