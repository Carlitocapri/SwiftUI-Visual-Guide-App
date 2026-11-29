//
//  ComparePair.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// The live preview of a modifier: the changed view on its own, or beside the
/// plain one when a `before` view is handed in.
struct ComparePair: View {
    var before: AnyView?
    let after: AnyView
    var height: CGFloat = 148

    var body: some View {
        if let before {
            HStack(spacing: 10) {
                tile(title: "Before", content: before, highlighted: false)
                tile(title: "After", content: after, highlighted: true)
            }
        } else {
            tile(title: nil, content: after, highlighted: true)
        }
    }

    private func tile(title: String?, content: AnyView, highlighted: Bool) -> some View {
        VStack(spacing: 6) {
            ZStack {
                CanvasBackground()
                content
                    .padding(8)
            }
            .frame(maxWidth: .infinity)
            .frame(height: height)
            .clipShape(.rect(cornerRadius: 18))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .strokeBorder(
                        highlighted ? Theme.accent.opacity(0.4) : Color.primary.opacity(0.06),
                        lineWidth: highlighted ? 1.5 : 1
                    )
            }

            if let title {
                Text(title)
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(highlighted ? Theme.accent : Color.secondary)
            }
        }
    }
}

/// The small live preview shown beside a modifier's name in the list.
struct MiniEffectTile: View {
    let content: AnyView

    var body: some View {
        ZStack {
            CanvasBackground()
            content
                .padding(3)
                .allowsHitTesting(false)
        }
        .frame(width: 62, height: 62)
        .clipShape(.rect(cornerRadius: 14))
        .overlay {
            RoundedRectangle(cornerRadius: 14)
                .strokeBorder(Color.primary.opacity(0.06), lineWidth: 1)
        }
    }
}


#Preview {
    VStack(spacing: 20) {
        ComparePair(
            before: AnyView(Text("Before").font(.headline).padding()),
            after: AnyView(Text("After").font(.headline).foregroundStyle(Theme.accent).padding()),
            height: 130
        )

        MiniEffectTile(content: AnyView(Text("Tile").font(.subheadline)))
    }
    .padding()
    .previewStores()
}
