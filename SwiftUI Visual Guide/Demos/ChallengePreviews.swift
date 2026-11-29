//
//  ChallengePreviews.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// Runs an action on a loop while the view is on screen, so a motion question
/// can show the motion rather than a still frame of it.
struct RepeatingAction: ViewModifier {
    let interval: TimeInterval
    let action: () -> Void

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func body(content: Content) -> some View {
        content
            .task {
                guard !reduceMotion else { return }

                while !Task.isCancelled {
                    try? await Task.sleep(for: .seconds(interval))
                    guard !Task.isCancelled else { return }
                    action()
                }
            }
            .accessibilityLabel("Animated example")
    }
}

extension View {
    func repeatingAction(every interval: TimeInterval, _ action: @escaping () -> Void) -> some View {
        modifier(RepeatingAction(interval: interval, action: action))
    }
}

/// A rectangle whose width changes, shown animated.
struct PulseWidthDemo: View {
    @State private var wide = false

    var body: some View {
        RoundedRectangle(cornerRadius: 24)
            .fill(.purple)
            .frame(width: wide ? 220 : 120, height: 100)
            .animation(.easeInOut(duration: 0.45), value: wide)
            .repeatingAction(every: 1.1) { wide.toggle() }
    }
}

/// A circle that moves to a new spot with a spring that overshoots.
struct BouncyCircleDemo: View {
    @State private var moved = false

    var body: some View {
        Circle()
            .fill(.pink)
            .frame(width: 72, height: 72)
            .offset(x: moved ? 52 : -52)
            .animation(.spring(response: 0.42, dampingFraction: 0.45), value: moved)
            .repeatingAction(every: 1.0) { moved.toggle() }
    }
}

/// A card removed and returned with a scale-and-fade transition.
struct ScaleFadeCardDemo: View {
    @State private var shown = true

    var body: some View {
        ZStack {
            if shown {
                RoundedRectangle(cornerRadius: 20)
                    .fill(.purple)
                    .frame(width: 190, height: 96)
                    .transition(.scale.combined(with: .opacity))
            }
        }
        .frame(height: 120)
        .repeatingAction(every: 1.2) {
            withAnimation(.spring(response: 0.45, dampingFraction: 0.75)) {
                shown.toggle()
            }
        }
    }
}

/// A card that slides away and returns from above.
struct SlideInCardDemo: View {
    @State private var shown = true

    var body: some View {
        ZStack {
            if shown {
                RoundedRectangle(cornerRadius: 16)
                    .fill(.teal)
                    .frame(width: 180, height: 80)
                    .transition(.move(edge: .top))
            }
        }
        .frame(height: 130, alignment: .top)
        .clipped()
        .repeatingAction(every: 1.2) {
            withAnimation(.snappy) { shown.toggle() }
        }
    }
}

/// A circle that pulses endlessly, with no one-shot curve behind it.
struct PulseRepeatCircleDemo: View {
    @State private var big = false

    var body: some View {
        Circle()
            .fill(.pink)
            .frame(width: 70, height: 70)
            .scaleEffect(big ? 1.25 : 1)
            .animation(.easeInOut(duration: 0.9), value: big)
            .repeatingAction(every: 0.8) { big.toggle() }
    }
}

/// A symbol that bounces each time a value changes.
struct BounceSymbolDemo: View {
    @State private var taps = 0

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "star.fill")
                .font(.system(size: 54))
                .foregroundStyle(.yellow)
                .symbolEffect(.bounce, value: taps)

            Text("value: \(taps)")
                .font(.caption2.monospacedDigit())
                .foregroundStyle(.secondary)
        }
        .repeatingAction(every: 0.9) { taps += 1 }
    }
}

/// A number that rolls to a new value.
struct RollingNumberDemo: View {
    @State private var count = 42

    var body: some View {
        Text("\(count)")
            .font(.system(size: 48, weight: .bold, design: .rounded))
            .contentTransition(.numericText())
            .animation(.snappy, value: count)
            .repeatingAction(every: 1.0) { count += 1 }
    }
}


#Preview("Challenge previews") {
    ScrollView {
        VStack(spacing: 24) {
            PulseWidthDemo()
            BouncyCircleDemo()
            ScaleFadeCardDemo()
            SlideInCardDemo()
            PulseRepeatCircleDemo()
            BounceSymbolDemo()
            RollingNumberDemo()
        }
        .padding(20)
    }
    .previewStores()
}
