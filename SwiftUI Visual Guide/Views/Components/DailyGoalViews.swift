//
//  DailyGoalViews.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// A small ring for today's goal: it fills as lessons are marked learned.
struct DailyGoalRing: View {
    let count: Int
    let goal: Int
    var size: CGFloat = 52

    private var fraction: Double {
        guard goal > 0 else { return 0 }
        return min(Double(count) / Double(goal), 1)
    }

    var body: some View {
        ZStack {
            Circle()
                .stroke(Theme.accent.opacity(0.16), lineWidth: 6)

            Circle()
                .trim(from: 0, to: max(0.002, fraction))
                .stroke(Theme.accent, style: StrokeStyle(lineWidth: 6, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .shadow(color: Theme.accent.opacity(0.55), radius: 5)

            Text("\(count)/\(goal)")
                .font(.system(size: 13, weight: .bold, design: .rounded))
                .foregroundStyle(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .contentTransition(.numericText())
                .padding(.horizontal, 4)
        }
        .frame(width: size, height: size)
        .accessibilityElement()
        .accessibilityLabel("\(count) of \(goal) lessons today")
    }
}

/// The short celebration shown the moment a day's goal is reached.
struct DailyGoalCelebration: View {
    let goal: Int
    let onDismiss: () -> Void

    @State private var burst = false

    var body: some View {
        ZStack {
            Color.black.opacity(0.26)
                .ignoresSafeArea()
                .onTapGesture(perform: onDismiss)

            VStack(spacing: 8) {
                ZStack {
                    ForEach(0..<12, id: \.self) { index in
                        Circle()
                            .fill(Theme.accent.opacity(0.35))
                            .frame(width: 7, height: 7)
                            .offset(
                                x: CGFloat(cos(Double(index) / 12 * 2 * .pi)) * (burst ? 60 : 10),
                                y: CGFloat(sin(Double(index) / 12 * 2 * .pi)) * (burst ? 60 : 10)
                            )
                            .opacity(burst ? 0 : 1)
                            .scaleEffect(burst ? 0.4 : 1)
                    }

                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 44))
                        .foregroundStyle(Theme.accent)
                        .scaleEffect(burst ? 1 : 0.5)
                        .opacity(burst ? 1 : 0)
                }
                .frame(width: 92, height: 92)

                Text("Daily goal reached")
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text("\(goal) lesson\(goal == 1 ? "" : "s") today. Your streak keeps growing.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.horizontal, 26)
            .padding(.vertical, 22)
            .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 26))
            .shadow(color: .black.opacity(0.16), radius: 24, y: 12)
            .padding(.horizontal, 44)
        }
        .onAppear {
            burst = false
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                burst = true
            }
        }
        .task {
            try? await Task.sleep(for: .seconds(2.4))
            onDismiss()
        }
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isModal)
    }
}

#Preview {
    VStack(spacing: 22) {
        DailyGoalRing(count: 2, goal: 3)
        DailyGoalRing(count: 5, goal: 5)
    }
    .previewStores()
}
