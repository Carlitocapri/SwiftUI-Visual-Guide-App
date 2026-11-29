//
//  PreviewCanvas.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// The surface a lesson's real view runs on: a soft paper with a faint grid,
/// so it reads as a design canvas rather than another piece of chrome.
struct PreviewCanvas<Content: View>: View {
    let height: CGFloat
    let content: Content

    init(height: CGFloat = 270, @ViewBuilder content: () -> Content) {
        self.height = height
        self.content = content()
    }

    var body: some View {
        ZStack {
            CanvasBackground()

            content
                .padding(16)
        }
        .frame(maxWidth: .infinity)
        .frame(height: height)
        .clipShape(.rect(cornerRadius: 26))
        .overlay {
            RoundedRectangle(cornerRadius: 26)
                .strokeBorder(Color.primary.opacity(0.08), lineWidth: 1)
        }
    }
}

struct CanvasBackground: View {
    @Environment(\.colorScheme) private var scheme

    var body: some View {
        ZStack {
            Theme.canvasBackground(scheme)

            Canvas { context, size in
                let step: CGFloat = 22
                var path = Path()
                var x = step

                while x < size.width {
                    path.move(to: CGPoint(x: x, y: 0))
                    path.addLine(to: CGPoint(x: x, y: size.height))
                    x += step
                }

                var y = step
                while y < size.height {
                    path.move(to: CGPoint(x: 0, y: y))
                    path.addLine(to: CGPoint(x: size.width, y: y))
                    y += step
                }

                context.stroke(
                    path,
                    with: .color(Theme.accent.opacity(scheme == .dark ? 0.18 : 0.10)),
                    lineWidth: 1
                )

                // Corner ticks, so every canvas reads as a live console.
                let inset: CGFloat = 14
                let length: CGFloat = 16
                guard size.width > (inset + length) * 2, size.height > (inset + length) * 2 else { return }

                var ticks = Path()

                ticks.move(to: CGPoint(x: inset, y: inset + length))
                ticks.addLine(to: CGPoint(x: inset, y: inset))
                ticks.addLine(to: CGPoint(x: inset + length, y: inset))

                ticks.move(to: CGPoint(x: size.width - inset - length, y: inset))
                ticks.addLine(to: CGPoint(x: size.width - inset, y: inset))
                ticks.addLine(to: CGPoint(x: size.width - inset, y: inset + length))

                ticks.move(to: CGPoint(x: inset, y: size.height - inset - length))
                ticks.addLine(to: CGPoint(x: inset, y: size.height - inset))
                ticks.addLine(to: CGPoint(x: inset + length, y: size.height - inset))

                ticks.move(to: CGPoint(x: size.width - inset - length, y: size.height - inset))
                ticks.addLine(to: CGPoint(x: size.width - inset, y: size.height - inset))
                ticks.addLine(to: CGPoint(x: size.width - inset, y: size.height - inset - length))

                context.stroke(
                    ticks,
                    with: .color(scheme == .dark ? Theme.neon.opacity(0.45) : Theme.accent.opacity(0.30)),
                    lineWidth: 1.5
                )
            }
        }
    }
}

/// A ring that fills as the reader learns lessons.
struct ProgressRing: View {
    let progress: Double
    var size: CGFloat = 62

    var body: some View {
        ZStack {
            Circle()
                .stroke(Theme.accent.opacity(0.16), lineWidth: 7)

            Circle()
                .trim(from: 0, to: max(0.002, min(progress, 1)))
                .stroke(Theme.accent, style: StrokeStyle(lineWidth: 7, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .shadow(color: Theme.accent.opacity(0.55), radius: 6)

            Text("\(Int((min(max(progress, 0), 1) * 100).rounded()))%")
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .foregroundStyle(.primary)
                .contentTransition(.numericText())
        }
        .frame(width: size, height: size)
    }
}


#Preview {
    VStack(spacing: 22) {
        PreviewCanvas {
            Text("A live view")
                .font(.title2.weight(.semibold))
                .foregroundStyle(Theme.accent)
        }

        ProgressRing(progress: 0.42)
    }
    .padding()
    .previewStores()
}
