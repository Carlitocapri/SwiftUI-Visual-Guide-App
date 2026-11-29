//
//  ModifierDemoTiles.swift
//  SwiftUI Visual Guide
//

import SwiftUI

// MARK: - Interaction

struct TapGestureTile: View {
    let active: Bool

    @State private var taps = 0

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "hand.tap")
                .font(.title2)
                .foregroundStyle(Theme.accent)

            Text(taps == 0 ? "Tap me" : "Tapped \(taps)×")
                .font(.subheadline.weight(.semibold))
                .contentTransition(.numericText())
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Theme.accent.opacity(0.10), in: .rect(cornerRadius: 12))
        .onTapGesture {
            guard active else { return }
            withAnimation(.snappy) { taps += 1 }
        }
    }
}

struct LongPressTile: View {
    let active: Bool

    @State private var pressed = false

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 14)
                .fill(pressed ? Theme.accent : Theme.accent.opacity(0.12))

            Text(pressed ? "Held" : "Hold me")
                .font(.caption.weight(.semibold))
                .foregroundStyle(pressed ? .white : Theme.accent)
        }
        .frame(width: 96, height: 66)
        .onLongPressGesture(minimumDuration: 0.35, perform: {
            guard active else { return }
            withAnimation(.snappy) { pressed = true }
        }, onPressingChanged: { isPressing in
            guard active else { return }
            withAnimation(.snappy) {
                pressed = isPressing
            }
        })
    }
}

struct SheetTile: View {
    let presents: Bool

    @State private var showing = false

    var body: some View {
        VStack(spacing: 10) {
            Button("Show sheet") {
                guard presents else { return }
                showing = true
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)

            Text(presents ? "A sheet slides up" : "Nothing happens")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .sheet(isPresented: $showing) {
            VStack(spacing: 10) {
                Text("Sheets are modifiers")
                    .font(.headline)
                Text("Attach .sheet to any view, bind a Bool, and SwiftUI presents the content you return.")
                    .font(.subheadline)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
            }
            .padding(24)
            .presentationDetents([.height(210)])
        }
    }
}

struct AlertTile: View {
    let presents: Bool

    @State private var showing = false

    var body: some View {
        VStack(spacing: 10) {
            Button("Show alert") {
                guard presents else { return }
                showing = true
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)

            Text(presents ? "An alert asks first" : "Nothing happens")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .alert("Delete it?", isPresented: $showing) {
            Button("Cancel", role: .cancel) { }
            Button("Delete", role: .destructive) { }
        } message: {
            Text("An alert stops everything until someone chooses.")
        }
    }
}

// MARK: - Motion

struct AnimationTile: View {
    let animated: Bool

    @State private var wide = false

    var body: some View {
        VStack(spacing: 10) {
            RoundedRectangle(cornerRadius: 10)
                .fill(Theme.accent)
                .frame(width: wide ? 96 : 44, height: 40)
                .animation(animated ? .snappy : nil, value: wide)

            Text("Tap to resize")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .contentShape(Rectangle())
        .onTapGesture { wide.toggle() }
    }
}

struct TransitionTile: View {
    let animated: Bool

    @State private var shown = true

    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                if shown {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.purple)
                        .frame(width: 66, height: 44)
                        .transition(.scale.combined(with: .opacity))
                }
            }
            .frame(height: 46)

            Text(shown ? "Tap to remove" : "Tap to insert")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .contentShape(Rectangle())
        .onTapGesture {
            if animated {
                withAnimation(.snappy) { shown.toggle() }
            } else {
                shown.toggle()
            }
        }
    }
}

struct NumericTile: View {
    let animated: Bool

    @State private var value = 42

    var body: some View {
        VStack(spacing: 10) {
            Text("\(value)")
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .contentTransition(animated ? .numericText() : .identity)

            Text("Tap to add one")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .contentShape(Rectangle())
        .onTapGesture {
            withAnimation(.snappy) { value += 1 }
        }
    }
}

struct BounceTile: View {
    let active: Bool

    @State private var taps = 0

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: "bell.fill")
                .font(.system(size: 38))
                .foregroundStyle(Theme.accent)
                .symbolEffect(.bounce, value: active ? taps : 0)

            Text("Tap the bell")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .contentShape(Rectangle())
        .onTapGesture { taps += 1 }
    }
}


#Preview("Effect tiles") {
    ScrollView {
        VStack(spacing: 24) {
            TapGestureTile(active: false)
            TapGestureTile(active: true)
            LongPressTile(active: true)
            SheetTile(presents: false)
            AlertTile(presents: false)
            AnimationTile(animated: true)
            TransitionTile(animated: true)
            NumericTile(animated: true)
            BounceTile(active: true)
        }
        .padding(20)
    }
    .previewStores()
}
