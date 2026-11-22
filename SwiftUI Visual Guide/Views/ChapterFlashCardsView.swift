//
//  ChapterFlashCardsView.swift
//  SwiftUI Visual Guide
//
//  One chapter's lessons as a deck of flash cards.
//

import SwiftUI

struct ChapterFlashCardsView: View {
    let chapter: Chapter

    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) private var scheme

    @State private var deck: [Lesson]
    @State private var known: [Lesson] = []
    @State private var missed: [Lesson] = []
    @State private var revealed = false
    @State private var finished = false
    @State private var drag: CGFloat = 0

    init(chapter: Chapter) {
        self.chapter = chapter
        _deck = State(initialValue: chapter.lessons)
    }

    private var current: Lesson? {
        deck.first
    }

    private var total: Int {
        max(chapter.lessons.count, 1)
    }

    var body: some View {
        Group {
            if finished {
                summary
            } else if let card = current {
                cardScreen(card)
            } else {
                summary
            }
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle(chapter.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Card

    private func cardScreen(_ card: Lesson) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            header

            Spacer(minLength: 0)

            flashCard(card)
                .offset(x: drag)
                .rotationEffect(.degrees(Double(drag) / 28))
                .gesture(
                    DragGesture()
                        .onChanged { value in drag = value.translation.width }
                        .onEnded { value in
                            if value.translation.width > 90 {
                                mark(card, known: true)
                            } else if value.translation.width < -90 {
                                mark(card, known: false)
                            }

                            withAnimation(.snappy) { drag = 0 }
                        }
                )

            Spacer(minLength: 0)

            actions(card)
        }
        .padding(20)
        .padding(.bottom, 12)
        .animation(.snappy, value: revealed)
    }

    private var header: some View {
        VStack(spacing: 8) {
            HStack(spacing: 8) {
                Circle()
                    .fill(chapter.tint)
                    .frame(width: 8, height: 8)

                Text(chapter.title)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(chapter.tint)

                Spacer(minLength: 0)

                Text("Card \(known.count + missed.count + 1) of \(total)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .contentTransition(.numericText())
            }

            HStack(spacing: 5) {
                ForEach(0..<total, id: \.self) { slot in
                    Capsule()
                        .fill(slot < known.count + missed.count ? chapter.tint : Color.primary.opacity(0.08))
                        .frame(maxWidth: .infinity)
                        .frame(height: 4)
                }
            }
        }
    }

    private func flashCard(_ card: Lesson) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(revealed ? "THE ANSWER" : "LESSON")
                .font(.caption2.weight(.bold))
                .tracking(1.2)
                .foregroundStyle(.secondary)

            Text(card.title)
                .font(.system(size: 26, weight: .bold, design: .rounded))
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)

            if revealed {
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(card.bullets.indices, id: \.self) { index in
                        HStack(alignment: .top, spacing: 8) {
                            Circle()
                                .fill(chapter.tint)
                                .frame(width: 5, height: 5)
                                .padding(.top, 7)

                            Text(LocalizedStringKey(card.bullets[index]))
                                .font(.subheadline)
                                .foregroundStyle(.primary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }

                    if let tip = card.tip {
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "lightbulb.fill")
                                .font(.caption)
                                .foregroundStyle(.orange)
                                .padding(.top, 2)

                            Text(LocalizedStringKey(tip))
                                .font(.subheadline)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(chapter.tint.opacity(0.10), in: .rect(cornerRadius: 12))
                    }

                    NavigationLink {
                        LessonView(lesson: card)
                    } label: {
                        Text("Read the full lesson")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(Theme.accent)
                    }
                    .buttonStyle(.plain)
                }
                .transition(.opacity)
            } else {
                Text(card.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                Text("Could you explain this one?")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Theme.accent)
                    .padding(.top, 4)
            }

            Spacer(minLength: 0)
        }
        .padding(20)
        .frame(maxWidth: .infinity, minHeight: 320, alignment: .topLeading)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 24))
        .overlay {
            RoundedRectangle(cornerRadius: 24)
                .strokeBorder(Color.primary.opacity(0.06), lineWidth: 1)
        }
        .shadow(color: .black.opacity(scheme == .dark ? 0.35 : 0.08), radius: 14, y: 8)
        .contentShape(Rectangle())
        .onTapGesture {
            withAnimation(.snappy) { revealed.toggle() }
        }
        .accessibilityHint(revealed ? "Hides the answer" : "Shows the answer")
    }

    private func actions(_ card: Lesson) -> some View {
        VStack(spacing: 8) {
            HStack(spacing: 10) {
                Button {
                    mark(card, known: false)
                } label: {
                    Text("Again")
                        .font(.headline)
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.red.opacity(0.10), in: .capsule)
                        .overlay { Capsule().strokeBorder(Color.red.opacity(0.35), lineWidth: 1) }
                }
                .buttonStyle(.plain)

                Button {
                    mark(card, known: true)
                } label: {
                    Text("Got it")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Theme.accent, in: .capsule)
                }
                .buttonStyle(.plain)
            }

            Text("Swipe right if you could explain it, left to see it again.")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
        }
    }

    // MARK: - Flow

    private func mark(_ card: Lesson, known isKnown: Bool) {
        guard !deck.isEmpty else { return }

        Haptics.success()

        withAnimation(.snappy) {
            deck.removeFirst()

            if isKnown {
                self.known.append(card)
            } else {
                missed.append(card)
            }

            revealed = false

            if deck.isEmpty {
                finished = true
            }
        }
    }

    private var summary: some View {
        ScrollView {
            VStack(spacing: 16) {
                Image(systemName: missed.isEmpty ? "checkmark.seal.fill" : "rectangle.stack.fill")
                    .font(.system(size: 54))
                    .foregroundStyle(missed.isEmpty ? .green : chapter.tint)

                Text("You knew \(known.count) of \(total)")
                    .font(.system(size: 28, weight: .heavy))
                    .multilineTextAlignment(.center)

                Text(
                    missed.isEmpty
                        ? "Every lesson in \(chapter.title) explained back. Try the practice challenge next."
                        : "The ones you put back are worth another pass."
                )
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)

                VStack(spacing: 10) {
                    if !missed.isEmpty {
                        Button {
                            withAnimation(.snappy) {
                                deck = missed
                                missed = []
                                known = []
                                revealed = false
                                finished = false
                            }
                        } label: {
                            Text("Study the ones to revisit")
                                .font(.headline)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Theme.accent, in: .capsule)
                        }
                        .buttonStyle(.plain)
                    } else {
                        NavigationLink {
                            ChallengeView(chapter: chapter)
                        } label: {
                            Text("Take the practice challenge")
                                .font(.headline)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Theme.accent, in: .capsule)
                        }
                        .buttonStyle(.plain)
                    }

                    Button {
                        dismiss()
                    } label: {
                        Text("Back to the chapter")
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(Theme.accent)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(20)
        }
    }
}

#Preview {
    NavigationStack {
        ChapterFlashCardsView(chapter: FoundationsChapter.chapter)
            .environmentObject(ProgressStore())
            .environmentObject(SessionSettings())
            .environmentObject(NotesStore())
    }
}
