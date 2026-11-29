//
//  LightDarkCanvas.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// The same live view rendered twice, once in light and once in dark, so the
/// semantic colours can be compared at a glance.
struct LightDarkCanvas<Content: View>: View {
    let height: CGFloat
    let designWidth: CGFloat
    let content: Content

    init(height: CGFloat = 240, designWidth: CGFloat = 320, @ViewBuilder content: () -> Content) {
        self.height = height
        self.designWidth = designWidth
        self.content = content()
    }

    var body: some View {
        HStack(spacing: 0) {
            half(scheme: .light, title: "Light", symbol: "sun.max.fill")

            Rectangle()
                .fill(Color.primary.opacity(0.12))
                .frame(width: 1)

            half(scheme: .dark, title: "Dark", symbol: "moon.fill")
        }
        .frame(maxWidth: .infinity)
        .frame(height: height)
        .clipShape(.rect(cornerRadius: 26))
        .overlay {
            RoundedRectangle(cornerRadius: 26)
                .strokeBorder(Color.primary.opacity(0.08), lineWidth: 1)
        }
    }

    private func half(scheme: ColorScheme, title: String, symbol: String) -> some View {
        GeometryReader { proxy in
            ZStack {
                CanvasBackground()

                content
                    .frame(width: designWidth, height: proxy.size.height)
                    .scaleEffect(scale(for: proxy.size.width), anchor: .center)
                    .frame(width: proxy.size.width, height: proxy.size.height, alignment: .center)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
            .clipped()
            .overlay(alignment: .topLeading) {
                HStack(spacing: 3) {
                    Image(systemName: symbol)
                    Text(title)
                }
                .font(.system(size: 9, weight: .semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 6)
                .padding(.vertical, 3)
                .background(Color.primary.opacity(0.06), in: .capsule)
                .padding(8)
            }
        }
        .colorScheme(scheme)
    }

    private func scale(for width: CGFloat) -> CGFloat {
        guard width > 0 else { return 1 }
        return min(1, width / designWidth)
    }
}


#Preview {
    LightDarkCanvas {
        VStack(spacing: 8) {
            Text("Light and dark")
                .font(.headline)

            Text("The same view, side by side.")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
    .padding()
    .previewStores()
}
