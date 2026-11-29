//
//  GlossaryMoreDemos.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import Combine

/// Reports its own size with `onGeometryChange`, without a GeometryReader.
struct GeometryReport: View {
    @State private var size: CGSize = .zero

    var body: some View {
        VStack(spacing: 6) {
            RoundedRectangle(cornerRadius: 16)
                .fill(Theme.accent.opacity(0.16))
                .frame(width: 170, height: 96)
                .overlay {
                    Text("I measure myself")
                        .font(.subheadline.weight(.medium))
                }
                .onGeometryChange(for: CGSize.self) { proxy in
                    proxy.size
                } action: { newSize in
                    size = newSize
                }

            Text("\(Int(size.width)) × \(Int(size.height))")
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)
                .contentTransition(.numericText())
        }
    }
}

/// A counter kept in AppStorage, so it survives a relaunch.
struct StoredCounterDemo: View {
    @AppStorage("demo.storedCounter") private var count = 0

    var body: some View {
        VStack(spacing: 10) {
            Text("\(count)")
                .font(.system(size: 40, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.accent)
                .contentTransition(.numericText())

            Button("Add one") { count += 1 }
                .buttonStyle(.borderedProminent)
                .tint(Theme.accent)
        }
    }
}

/// A clock ticked by a publisher and read with onReceive.
struct TimerDemo: View {
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    @State private var seconds = 0

    var body: some View {
        VStack(spacing: 6) {
            Text("\(seconds)s")
                .font(.system(size: 38, weight: .semibold, design: .rounded))
                .monospacedDigit()
                .contentTransition(.numericText())

            Text("onReceive fires every second")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .onReceive(timer) { _ in
            seconds += 1
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Timer, \(seconds) seconds")
    }
}

/// A card that drops in from the top and fades away.
struct AsymmetricTransitionDemo: View {
    @State private var shown = true

    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                if shown {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(.indigo)
                        .frame(width: 170, height: 84)
                        .transition(
                            .asymmetric(
                                insertion: .move(edge: .top),
                                removal: .opacity
                            )
                        )
                }
            }
            .frame(height: 100)

            Button(shown ? "Send it away" : "Bring it back") {
                withAnimation(.spring(response: 0.45, dampingFraction: 0.8)) {
                    shown.toggle()
                }
            }
            .font(.caption.weight(.semibold))
            .foregroundStyle(Theme.accent)
        }
    }
}

/// A circle moved by a spring built from stiffness and damping.
struct StiffSpringDemo: View {
    @State private var moved = false

    var body: some View {
        Circle()
            .fill(.pink)
            .frame(width: 62, height: 62)
            .offset(x: moved ? 58 : -58)
            .animation(.spring(duration: 0.6, bounce: 0.45), value: moved)
            .frame(width: 190)
            .repeatingAction(every: 1.1) { moved.toggle() }
    }
}

/// A symbol drawn on as it appears.
struct DrawOnSymbolDemo: View {
    @State private var shown = false

    var body: some View {
        Image(systemName: "scribble.variable")
            .font(.system(size: 62))
            .foregroundStyle(Theme.accent)
            .symbolEffect(.drawOn, isActive: shown)
            .repeatingAction(every: 1.4) { shown.toggle() }
            .accessibilityLabel("A symbol drawing itself on")
    }
}


#Preview("More demos") {
    ScrollView {
        VStack(spacing: 24) {
            GeometryReport()
            StoredCounterDemo()
            TimerDemo()
            AsymmetricTransitionDemo()
            StiffSpringDemo()
            DrawOnSymbolDemo()
        }
        .padding(20)
    }
    .previewStores()
}
