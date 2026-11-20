//
//  PlaygroundDrawingPad.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// A pad for drawing one shape with a finger, which then joins the stack as a
/// part that can take colour, opacity, backgrounds and animations.
struct PlaygroundDrawingPad: View {
    @Environment(\.dismiss) private var dismiss

    let onAdd: ([PlaygroundStroke], PlaygroundTint, Double) -> Void

    @State private var strokes: [PlaygroundStroke] = []
    @State private var current: [PlaygroundPoint] = []
    @State private var colour: PlaygroundTint = .indigo
    @State private var lineWidth: Double = 5
    @State private var canvasSize: CGSize = .zero

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                canvas
                controls
            }
            .padding(20)
            .navigationTitle("Draw a shape")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        onAdd(strokes, colour, lineWidth)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                    .disabled(strokes.isEmpty)
                }
            }
        }
    }

    // MARK: - Canvas

    private var canvas: some View {
        GeometryReader { proxy in
            ZStack {
                CanvasBackground()

                strokeLayer
            }
            .onAppear { canvasSize = proxy.size }
            .onChange(of: proxy.size) { _, newValue in
                canvasSize = newValue
            }
        }
        .frame(height: 360)
        .clipShape(.rect(cornerRadius: 22))
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .strokeBorder(Color.primary.opacity(0.07), lineWidth: 1)
        }
        .contentShape(Rectangle())
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { value in
                    let point = normalize(value.location)

                    if let last = current.last {
                        let dx = last.x - point.x
                        let dy = last.y - point.y
                        if (dx * dx + dy * dy).squareRoot() < 0.008 { return }
                    }

                    current.append(point)
                }
                .onEnded { _ in
                    if current.count > 1 {
                        strokes.append(PlaygroundStroke(points: current))
                    }
                    current = []
                }
        )
        .overlay(alignment: .topLeading) {
            if strokes.isEmpty && current.isEmpty {
                Text("Draw with your finger")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(12)
            }
        }
    }

    private var strokeLayer: some View {
        Canvas { context, size in
            var all = strokes
            if !current.isEmpty {
                all.append(PlaygroundStroke(points: current))
            }

            for stroke in all {
                guard let first = stroke.points.first else { continue }

                var path = Path()
                path.move(to: CGPoint(x: first.x * size.width, y: first.y * size.height))

                for point in stroke.points.dropFirst() {
                    path.addLine(to: CGPoint(x: point.x * size.width, y: point.y * size.height))
                }

                context.stroke(
                    path,
                    with: .color(colour.color),
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round, lineJoin: .round)
                )
            }
        }
    }

    // MARK: - Controls

    private var controls: some View {
        VStack(spacing: 14) {
            HStack(spacing: 8) {
                ForEach(PlaygroundTint.allCases) { tint in
                    Button {
                        colour = tint
                    } label: {
                        Circle()
                            .fill(tint.color)
                            .frame(width: 30, height: 30)
                            .overlay {
                                if colour == tint {
                                    Image(systemName: "checkmark")
                                        .font(.system(size: 12, weight: .bold))
                                        .foregroundStyle(.white)
                                }
                            }
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(tint.rawValue.capitalized)
                }

                Spacer(minLength: 0)
            }

            HStack(spacing: 10) {
                Text("Width")
                    .font(.subheadline)

                Slider(value: $lineWidth, in: 1...16, step: 0.5)
                    .tint(Theme.accent)

                Text(Fmt.num(lineWidth))
                    .font(.caption.monospacedDigit())
                    .foregroundStyle(.secondary)
                    .frame(width: 30, alignment: .trailing)
            }

            HStack(spacing: 12) {
                Button("Undo") {
                    if !strokes.isEmpty {
                        strokes.removeLast()
                    }
                }
                .buttonStyle(.bordered)
                .disabled(strokes.isEmpty)

                Button("Clear") {
                    strokes = []
                    current = []
                }
                .buttonStyle(.bordered)
                .disabled(strokes.isEmpty)

                Spacer(minLength: 0)
            }
            .font(.subheadline)
            .tint(Theme.accent)
        }
    }

    private func normalize(_ location: CGPoint) -> PlaygroundPoint {
        guard canvasSize.width > 0, canvasSize.height > 0 else {
            return PlaygroundPoint(x: 0, y: 0)
        }

        return PlaygroundPoint(
            x: min(max(Double(location.x / canvasSize.width), 0), 1),
            y: min(max(Double(location.y / canvasSize.height), 0), 1)
        )
    }
}

#Preview {
    PlaygroundDrawingPad { _, _, _ in }
}
