//
//  MixedPracticeView.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import UIKit

struct ChapterScore {
    var correct: Int = 0
    var total: Int = 0

    var ratio: Double {
        total == 0 ? 1 : Double(correct) / Double(total)
    }
}

struct MixedPracticeView: View {
    @EnvironmentObject private var progress: ProgressStore
    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) private var scheme

    /// The chapters to draw from, or nil for a run across every chapter.
    private let chapterIDs: [String]?

    /// Whether this is the three-minute speed round.
    private let speed: Bool

    /// Whether this run re-answers questions a previous run got wrong.
    private let isReplay: Bool

    @State private var questions: [MixedQuestion]
    @State private var index = 0
    @State private var selection: Int?
    @State private var correctCount = 0
    @State private var answered = 0
    @State private var remaining = 180
    @State private var chapterScores: [String: ChapterScore] = [:]
    @State private var mistakes: [PracticeMistake] = []
    @State private var showingResult = false

    init(chapterIDs: [String]? = nil, speed: Bool = false) {
        self.chapterIDs = chapterIDs
        self.speed = speed
        self.isReplay = false
        _questions = State(
            initialValue: MixedPracticeView.questions(for: chapterIDs, speed: speed)
        )
    }

    /// A short retry built only from the questions a run got wrong, in the order
    /// they came up, so a mistake review turns into a targeted second attempt.
    init(replay questions: [MixedQuestion]) {
        self.chapterIDs = nil
        self.speed = false
        self.isReplay = true
        _questions = State(initialValue: questions)
    }

    private static func questions(for chapterIDs: [String]?, speed: Bool) -> [MixedQuestion] {
        if speed { return MixedRun.speedPool() }

        guard let chapterIDs, !chapterIDs.isEmpty else { return MixedRun.make() }
        return MixedRun.drill(chapterIDs: chapterIDs)
    }

    private var isDrill: Bool { chapterIDs != nil }

    private var current: MixedQuestion? {
        questions.indices.contains(index) ? questions[index] : nil
    }

    private var isLastQuestion: Bool {
        index + 1 >= questions.count
    }

    var body: some View {
        Group {
            if showingResult {
                resultView
            } else if let current {
                quiz(current)
            } else {
                ContentUnavailableView(
                    "No questions yet",
                    systemImage: "questionmark.circle",
                    description: Text("The question sets are still being written.")
                )
            }
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle(navigationTitle)
        .navigationBarTitleDisplayMode(.inline)
        .task(id: showingResult) {
            guard speed, !showingResult else { return }

            while remaining > 0, !showingResult {
                try? await Task.sleep(for: .seconds(1))

                guard !Task.isCancelled else { return }

                remaining -= 1
            }

            if remaining <= 0, !showingResult {
                finishSpeedRound()
            }
        }
    }

    private var navigationTitle: String {
        if speed { return "Speed round" }
        if isReplay { return "Retry" }
        return isDrill ? "Drill" : "Practice run"
    }

    // MARK: - Quiz

    private func quiz(_ item: MixedQuestion) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                header
                previewCanvas(item)

                VStack(alignment: .leading, spacing: 6) {
                    Text(item.question.prompt)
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
                    ForEach(item.question.answers.indices, id: \.self) { answerIndex in
                        answerCard(item.question, answerIndex: answerIndex)
                    }
                }

                if let selection {
                    VStack(spacing: 8) {
                        if item.question.answers[selection].isCorrect {
                            noteCard("Why this works", item.question.answers[selection].note, tint: Theme.accent)
                        } else {
                            noteCard("Why not this one", item.question.answers[selection].note, tint: .red)

                            noteCard(
                                "The right answer",
                                item.question.answers[item.question.correctIndex].note,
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
            HStack {
                if speed {
                    HStack(spacing: 8) {
                        countdownRing

                        Text(timeText)
                            .font(.subheadline.weight(.semibold).monospacedDigit())
                            .foregroundStyle(remaining <= 30 ? Color.red : Color.primary)
                            .contentTransition(.numericText())
                    }

                    Spacer()
                } else {
                    Text("Question \(index + 1) of \(questions.count)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Spacer()
                }

                Text("\(correctCount) correct")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Theme.accent)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Theme.accent.opacity(0.12), in: .capsule)
                    .contentTransition(.numericText())
            }

            if !speed {
                HStack(spacing: 6) {
                    ForEach(questions.indices, id: \.self) { slot in
                        Capsule()
                            .fill(slot <= index ? Theme.accent : Color.primary.opacity(0.08))
                            .frame(maxWidth: .infinity)
                            .frame(height: 5)
                    }
                }
            }
        }
        .padding(.top, 4)
    }

    private var countdownRing: some View {
        ZStack {
            Circle()
                .stroke(Color.orange.opacity(0.2), lineWidth: 4)

            Circle()
                .trim(from: 0, to: min(max(Double(remaining) / 180, 0), 1))
                .stroke(
                    remaining <= 30 ? Color.red : Color.orange,
                    style: StrokeStyle(lineWidth: 4, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
        }
        .frame(width: 26, height: 26)
    }

    private var timeText: String {
        let minutes = remaining / 60
        let seconds = remaining % 60
        return String(format: "%d:%02d", minutes, seconds)
    }

    private func previewCanvas(_ item: MixedQuestion) -> some View {
        ZStack {
            CanvasBackground()
            item.question.preview()
                .padding(16)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 190)
        .clipShape(.rect(cornerRadius: 20))
        .padding(12)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 24))
    }

    private func answerCard(_ question: ChallengeQuestion, answerIndex: Int) -> some View {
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
        guard selection == nil, let item = current else { return }
        let answer = item.question.answers[answerIndex]

        Haptics.notify(success: answer.isCorrect)

        var score = chapterScores[item.chapter.id] ?? ChapterScore()
        score.total += 1
        if answer.isCorrect {
            correctCount += 1
            score.correct += 1
        } else {
            mistakes.append(
                PracticeMistake(question: item.question, chapter: item.chapter, picked: answerIndex)
            )
        }

        withAnimation(.snappy) {
            selection = answerIndex
            answered += 1
            chapterScores[item.chapter.id] = score
        }

        if speed {
            Task {
                try? await Task.sleep(for: .seconds(0.7))

                guard selection == answerIndex else { return }
                advance()
            }
        }
    }

    private func advance() {
        guard !showingResult else { return }

        if speed {
            if isLastQuestion {
                finishSpeedRound()
            } else {
                withAnimation(.easeInOut(duration: 0.2)) {
                    index += 1
                    selection = nil
                }
            }
            return
        }

        if isLastQuestion {
            if isReplay {
                progress.recordReplayRun(score: correctCount, outOf: questions.count)
            } else if isDrill {
                progress.recordDrillRun(score: correctCount, outOf: questions.count)
            } else {
                progress.recordMixedRun(score: correctCount, outOf: questions.count)
            }
            withAnimation(.snappy) { showingResult = true }
        } else {
            withAnimation(.easeInOut(duration: 0.2)) {
                index += 1
                selection = nil
            }
        }
    }

    private func finishSpeedRound() {
        guard !showingResult else { return }

        progress.recordSpeedRun(score: correctCount, outOf: max(answered, 1))

        withAnimation(.snappy) { showingResult = true }
    }

    private func restart() {
        withAnimation(.snappy) {
            questions = isReplay
                ? questions.shuffled()
                : MixedPracticeView.questions(for: chapterIDs, speed: speed)
            index = 0
            selection = nil
            correctCount = 0
            answered = 0
            remaining = 180
            chapterScores = [:]
            mistakes = []
            showingResult = false
        }
    }

    // MARK: - Results

    private var resultEyebrow: String {
        if speed { return "SPEED ROUND OVER" }
        if isReplay { return "RETRY COMPLETE" }
        return isDrill ? "DRILL COMPLETE" : "RUN COMPLETE"
    }

    private var resultHeadline: String {
        if speed {
            return "\(correctCount) correct of \(answered) answered"
        }
        if isReplay {
            return "\(correctCount) of \(questions.count) now right"
        }
        return "\(correctCount) of \(questions.count) correct"
    }

    private var weakest: [(chapter: Chapter, score: ChapterScore)] {
        let list: [(chapter: Chapter, score: ChapterScore)] = chapterScores.compactMap { key, score in
            guard score.correct < score.total,
                  let chapter = Curriculum.chapters.first(where: { $0.id == key }) else { return nil }
            return (chapter, score)
        }

        return Array(
            list.sorted { lhs, rhs in
                if lhs.score.ratio == rhs.score.ratio {
                    return lhs.score.correct < rhs.score.correct
                }
                return lhs.score.ratio < rhs.score.ratio
            }
            .prefix(3)
        )
    }

    private var weakestChapterIDs: [String] {
        weakest.map(\.chapter.id)
    }

    private var resultView: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(resultEyebrow)
                        .font(.caption.weight(.bold))
                        .tracking(1.2)
                        .foregroundStyle(Theme.accent)

                    Text(resultHeadline)
                        .font(.system(size: 30, weight: .heavy))
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.top, 8)

                if speed {
                    if progress.bestSpeedTotal > 0 {
                        Text("Best speed round: \(progress.bestSpeedScore) of \(progress.bestSpeedTotal)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                } else if isDrill {
                    if progress.bestDrillTotal > 0 {
                        Text("Best drill: \(progress.bestDrillScore) of \(progress.bestDrillTotal)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                } else if progress.bestMixedTotal > 0 {
                    Text("Best run: \(progress.bestMixedScore) of \(progress.bestMixedTotal)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                weakestSection

                if !mistakes.isEmpty {
                    NavigationLink {
                        MistakeReviewView(mistakes: mistakes, total: questions.count, isDrill: isDrill)
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: "magnifyingglass")
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundStyle(Theme.accent)
                                .frame(width: 38, height: 38)
                                .background(Theme.accent.opacity(0.12), in: .circle)

                            VStack(alignment: .leading, spacing: 2) {
                                Text("Review mistakes")
                                    .font(.headline)
                                    .foregroundStyle(.primary)

                                Text("\(mistakes.count) to look at")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer(minLength: 0)

                            Image(systemName: "chevron.right")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.tertiary)
                        }
                        .padding(14)
                        .background(
                            Color(uiColor: .secondarySystemGroupedBackground),
                            in: .rect(cornerRadius: 20)
                        )
                    }
                    .buttonStyle(.plain)
                }

                if !speed, !isDrill, !weakestChapterIDs.isEmpty {
                    NavigationLink {
                        MixedPracticeView(chapterIDs: weakestChapterIDs)
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "scope")
                            Text("Drill these")
                        }
                        .font(.headline)
                        .foregroundStyle(Theme.accent)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Theme.accent.opacity(0.12), in: .capsule)
                    }
                    .buttonStyle(.plain)
                }

                VStack(spacing: 10) {
                    Button {
                        restart()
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
                        dismiss()
                    } label: {
                        Text("Done")
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(Theme.accent)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                    }
                    .buttonStyle(.plain)
                }
                .padding(.top, 4)
            }
            .padding(20)
            .padding(.bottom, 24)
        }
    }

    private var weakestSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Weakest chapters")
                .font(.title3.weight(.bold))

            if weakest.isEmpty {
                HStack(spacing: 10) {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(.green)

                    Text("No weak spots — every chapter answered correctly.")
                        .font(.subheadline)
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    Color(uiColor: .secondarySystemGroupedBackground),
                    in: .rect(cornerRadius: 18)
                )
            } else {
                VStack(spacing: 0) {
                    ForEach(weakest.indices, id: \.self) { position in
                        let item = weakest[position]

                        HStack(spacing: 10) {
                            Circle()
                                .fill(item.chapter.tint)
                                .frame(width: 9, height: 9)

                            Text(item.chapter.title)
                                .font(.subheadline)
                                .foregroundStyle(.primary)

                            Spacer(minLength: 8)

                            Text("\(item.score.correct) of \(item.score.total)")
                                .font(.subheadline.monospacedDigit())
                                .foregroundStyle(.secondary)
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 12)

                        if position < weakest.count - 1 {
                            Divider()
                                .padding(.leading, 33)
                        }
                    }
                }
                .background(
                    Color(uiColor: .secondarySystemGroupedBackground),
                    in: .rect(cornerRadius: 20)
                )
            }
        }
    }
}

#Preview {
    NavigationStack {
        MixedPracticeView()
            .environmentObject(ProgressStore())
    }
}
