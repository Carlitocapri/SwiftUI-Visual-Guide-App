//
//  ExamplesGalleryView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct ExamplesGalleryView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                header

                ForEach(ExampleScreens.all) { screen in
                    NavigationLink {
                        ExampleScreenViewer(screen: screen)
                    } label: {
                        ExampleGalleryCard(screen: screen)
                    }
                    .buttonStyle(.plain)
                }

                Text("Tap any screen to explore the code.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 8)
            }
            .padding(.horizontal, 20)
            .padding(.top, 6)
            .padding(.bottom, 40)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Example screens")
                .font(.system(size: 34, weight: .bold))
                .foregroundStyle(.primary)

            Text("Real layouts, annotated line by line.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

struct ExampleGalleryCard: View {
    let screen: ExampleScreen

    var body: some View {
        HStack(spacing: 14) {
            thumbnail

            HStack(spacing: 6) {
                Text(screen.name)
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(.primary)
                    .lineLimit(1)

                Text("\(screen.hotspots.count) hotspots")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)

                Spacer(minLength: 0)

                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(14)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 24))
        .shadow(color: .black.opacity(0.06), radius: 12, y: 6)
    }

    private var thumbnail: some View {
        let tileWidth: CGFloat = 168
        let tileHeight: CGFloat = 150
        let scale = min(tileWidth / screen.designSize.width, tileHeight / screen.designSize.height)

        return ZStack {
            screen.content()
                .frame(width: screen.designSize.width, height: screen.designSize.height)
                .scaleEffect(scale)
                .frame(
                    width: screen.designSize.width * scale,
                    height: screen.designSize.height * scale
                )
                .allowsHitTesting(false)
        }
        .frame(width: tileWidth, height: tileHeight)
        .background(Color(uiColor: .secondarySystemBackground), in: .rect(cornerRadius: 18))
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .strokeBorder(Color.primary.opacity(0.06), lineWidth: 1)
        }
    }
}

#Preview {
    NavigationStack {
        ExamplesGalleryView()
            .previewStores()
    }
}
