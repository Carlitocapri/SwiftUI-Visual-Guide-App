//
//  FlashCardsView.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import Foundation

struct FlashCardsView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var queue: [FlashCard]
    @State private var total: Int
    @State private var known: [GlossaryEntry] = []
    @State private var revisit: [GlossaryEntry] = []
    @State private var repassed: Set<String> = []

    @State private var options: [String]
    @State private var pickedOption: String?
    @State private var cardOffset: CGSize = .zero
    @State private var locked = false

    init() {
        let deck = FlashCard.makeDeck()
        _queue = State(initialValue: deck)
        _total = State(initialValue: deck.count)
        _options = State(initialValue: deck.first.map { FlashCardsView.options(for: $0) } ?? [])
    }

    private var resolved: Int {
        known.count + revisit.count
    }

    private var fraction: Double {
        guard total > 0 else { return 0 }
        return Double(resolved) / Double(total)
    }

    private var isAnswered: Bool {
        pickedOption != nil
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                header

                if total == 0 {
                    ContentUnavailableView(
                        "No cards yet",
                        systemImage: "rectangle.stack",
                        description: Text("The cheat sheet needs a few more entries.")
                    )
                    .padding(.top, 40)
                } else if queue.isEmpty {
                    summary
                } else if let card = queue.first {
                    progressBlock
                    cardView(card)
                    answerList(card)
                    actions(card)
                    hint
                }
            }
            .padding(20)
            .padding(.bottom, 40)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Header

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Flash cards")
                .font(.system(size: 34, weight: .bold))
                .foregroundStyle(.primary)

            Text("\(total) cards from your cheat sheet")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private var progressBlock: some View {
        VStack(spacing: 10) {
            Text("Card \(min(resolved + 1, total)) of \(total)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .contentTransition(.numericText())

            GeometryReader { proxy in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.primary.opacity(0.08))

                    Capsule()
                        .fill(Theme.accent)
                        .frame(width: proxy.size.width * CGFloat(min(max(fraction, 0), 1)))
                }
            }
            .frame(height: 6)
        }
        .padding(.top, 2)
    }

    // MARK: - Card

    private func cardView(_ card: FlashCard) -> some View {
        VStack(spacing: 16) {
            Text(card.entry.name)
                .font(.system(size: 15, weight: .medium, design: .monospaced))
                .foregroundStyle(.secondary)

            Text("What does this modifier do?")
                .font(.system(size: 21, weight: .bold))
                .foregroundStyle(.primary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)

            demoArea(card)

            Text(card.entry.category)
                .font(.caption2.weight(.semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(Color.primary.opacity(0.05), in: .capsule)
        }
        .padding(22)
        .frame(maxWidth: .infinity)
        .frame(height: 330)
        .background {
            CanvasBackground()
        }
        .clipShape(.rect(cornerRadius: 24))
        .overlay {
            RoundedRectangle(cornerRadius: 24)
                .strokeBorder(Color.primary.opacity(0.06), lineWidth: 1)
        }
        .shadow(color: .black.opacity(0.08), radius: 14, y: 8)
        .offset(x: cardOffset.width, y: cardOffset.height)
        .rotationEffect(.degrees(Double(cardOffset.width) / 30))
    }

    private func demoArea(_ card: FlashCard) -> some View {
        GeometryReader { proxy in
            let scale = min(proxy.size.width / 300, proxy.size.height / 150)

            ZStack {
                card.demo.view(card.demo.initial)
                    .frame(width: 300, height: 150)
                    .scaleEffect(scale)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
            .allowsHitTesting(false)
        }
        .frame(height: 130)
        .frame(maxWidth: .infinity)
    }

    // MARK: - Answers

    private func answerList(_ card: FlashCard) -> some View {
        VStack(spacing: 10) {
            ForEach(options, id: \.self) { option in
                Button {
                    pick(option)
                } label: {
                    answerRow(option, card: card)
                }
                .buttonStyle(.plain)
                .disabled(locked || isAnswered)
            }
        }
    }

    private func answerRow(_ option: String, card: FlashCard) -> some View {
        let correct = option == card.entry.note
        let picked = option == pickedOption
        let revealed = isAnswered

        let fill: Color = {
            if revealed && correct { return Color.green.opacity(0.14) }
            if revealed && picked { return Color.red.opacity(0.12) }
            return Color(uiColor: .secondarySystemGroupedBackground)
        }()

        let border: Color = {
            if revealed && correct { return Color.green.opacity(0.7) }
            if revealed && picked { return Color.red.opacity(0.6) }
            return Theme.accent.opacity(0.14)
        }()

        return HStack(alignment: .top, spacing: 10) {
            Text(LocalizedStringKey(option))
                .font(.subheadline)
                .foregroundStyle(.primary)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)

            if revealed && correct {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 18))
                    .foregroundStyle(.green)
            } else if revealed && picked {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 18))
                    .foregroundStyle(.red)
            }
        }
        .padding(14)
        .background(fill, in: .rect(cornerRadius: 16))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .strokeBorder(border, lineWidth: 1)
        }
        .opacity(revealed && !correct && !picked ? 0.55 : 1)
    }

    // MARK: - Actions

    @ViewBuilder
    private func actions(_ card: FlashCard) -> some View {
        if isAnswered {
            Button {
                advance(known: pickedOption == card.entry.note)
            } label: {
                HStack(spacing: 8) {
                    Text(queue.count > 1 ? "Next card" : "See results")
                        .font(.headline)

                    Image(systemName: "chevron.right")
                        .font(.headline.weight(.semibold))
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(Theme.accent, in: .capsule)
            }
            .buttonStyle(.plain)
            .disabled(locked)
        }
    }

    private var hint: some View {
        Text(isAnswered
             ? "The right answer is marked in green."
             : "Pick the answer that matches what the modifier does.")
            .font(.footnote)
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .padding(.top, 2)
    }

    // MARK: - Flow

    private func pick(_ option: String) {
        guard pickedOption == nil, !locked, let card = queue.first else { return }

        pickedOption = option
        UINotificationFeedbackGenerator().notificationOccurred(
            option == card.entry.note ? .success : .error
        )
    }

    private func advance(known isKnown: Bool) {
        guard !locked, let card = queue.first else { return }
        locked = true

        withAnimation(.easeIn(duration: 0.22)) {
            cardOffset = CGSize(width: isKnown ? 520 : -520, height: 30)
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.24) {
            if isKnown {
                known.append(card.entry)
                queue.removeFirst()
            } else if repassed.contains(card.id) {
                revisit.append(card.entry)
                queue.removeFirst()
            } else {
                repassed.insert(card.id)
                queue.removeFirst()
                queue.append(card)
            }

            cardOffset = .zero
            pickedOption = nil
            options = queue.first.map { FlashCardsView.options(for: $0) } ?? []
            locked = false
        }
    }

    private func restart() {
        let deck = FlashCard.makeDeck()

        withAnimation(.snappy) {
            queue = deck
            total = deck.count
            known = []
            revisit = []
            repassed = []
            cardOffset = .zero
            pickedOption = nil
            options = deck.first.map { FlashCardsView.options(for: $0) } ?? []
            locked = false
        }
    }

    /// Three other definitions from the cheat sheet, shuffled in with the right one.
    private static func options(for card: FlashCard) -> [String] {
        var seen: Set<String> = [card.entry.note]
        var distractors: [String] = []

        for entry in Glossary.entries.shuffled() {
            if distractors.count >= 3 { break }
            guard !seen.contains(entry.note) else { continue }
            seen.insert(entry.note)
            distractors.append(entry.note)
        }

        return ([card.entry.note] + distractors).shuffled()
    }

    // MARK: - Summary

    private var summary: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Session complete")
                    .font(.system(size: 28, weight: .heavy))
                    .foregroundStyle(.primary)

                Text("You went through \(total) cards.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.top, 8)

            HStack(spacing: 10) {
                statCard(value: "\(known.count)", label: "known", tint: Theme.accent)
                statCard(value: "\(revisit.count)", label: "to revisit", tint: .orange)
            }

            if !revisit.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("To revisit")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)

                    ForEach(revisit) { entry in
                        HStack(spacing: 8) {
                            Circle()
                                .fill(Theme.accent)
                                .frame(width: 6, height: 6)

                            Text(entry.name)
                                .font(.subheadline.monospaced())
                                .foregroundStyle(.primary)
                        }
                    }
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    Color(uiColor: .secondarySystemGroupedBackground),
                    in: .rect(cornerRadius: 18)
                )
            }

            VStack(spacing: 10) {
                Button {
                    restart()
                } label: {
                    Text("Study again")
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
    }

    private func statCard(value: String, label: String, tint: Color) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value)
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(.primary)

            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Color(uiColor: .secondarySystemGroupedBackground),
            in: .rect(cornerRadius: 18)
        )
        .overlay(alignment: .topTrailing) {
            Circle()
                .fill(tint)
                .frame(width: 9, height: 9)
                .padding(12)
        }
    }
}

#Preview {
    NavigationStack {
        FlashCardsView()
    }
}
