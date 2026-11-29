//
//  WelcomeTour.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// The four-step welcome shown once, on the first launch.
struct WelcomeTour: View {
    let onFinish: () -> Void

    @State private var step = 0

    private let stepCount = 4

    private var eyebrow: String {
        switch step {
        case 1: return "LEARN"
        case 2: return "LOOK IT UP"
        case 3: return "BUILD"
        default: return "WELCOME"
        }
    }

    private var title: String {
        switch step {
        case 1: return "Learn at your own pace"
        case 2: return "Modifiers or cheat sheet?"
        case 3: return "The playground is yours"
        default: return "A visual way to learn SwiftUI"
        }
    }

    private var bodyCopy: String {
        switch step {
        case 1:
            return "Six chapters, and every lesson is one live example you can change. Keep notes, bookmark what matters, and mark lessons learned as you go."
        case 2:
            return "Modifiers shows the same view before and after one change, so the effect is obvious. The cheat sheet is the full index: every entry, its signature, and a live example."
        case 3:
            return "Add parts, nest stacks, style them and read the SwiftUI it writes. Follow a recipe when you want a starting point, or save a setup to come back to."
        default:
            return "Every example runs live, so you can move a control and watch the code change underneath it."
        }
    }

    var body: some View {
        ZStack {
            Color.black.opacity(0.35)
                .ignoresSafeArea()
                .onTapGesture { }

            VStack(alignment: .leading, spacing: 18) {
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        Text(eyebrow)
                            .font(.caption.weight(.bold))
                            .tracking(1.2)
                            .foregroundStyle(Theme.accent)

                        Text(title)
                            .font(.system(size: 28, weight: .bold))
                            .foregroundStyle(.primary)
                            .fixedSize(horizontal: false, vertical: true)

                        if step == 0 {
                            Text(bodyCopy)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .fixedSize(horizontal: false, vertical: true)

                            VStack(spacing: 16) {
                                tourRow(
                                    symbol: "book.fill",
                                    tint: Theme.accent,
                                    title: "Learn",
                                    copy: "Lessons built around one live example."
                                )
                                tourRow(
                                    symbol: "wand.and.stars",
                                    tint: .teal,
                                    title: "Modifiers",
                                    copy: "\(ModifierLibrary.entries.count) before-and-after effects side by side."
                                )
                                tourRow(
                                    symbol: "square.stack.3d.up.fill",
                                    tint: .purple,
                                    title: "Playground",
                                    copy: "Build a view, read its code, keep what you make."
                                )
                                tourRow(
                                    symbol: "text.book.closed.fill",
                                    tint: .orange,
                                    title: "Cheat sheet",
                                    copy: "\(Glossary.entries.count) entries, each one live."
                                )
                            }
                        } else {
                            tourRow(
                                symbol: iconName,
                                tint: tint,
                                title: title,
                                copy: bodyCopy
                            )
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 24)
                }

                dots
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 24)

                Button {
                    next()
                } label: {
                    HStack(spacing: 8) {
                        Text("Next")
                            .font(.headline)

                        Image(systemName: "chevron.right")
                            .font(.headline.weight(.semibold))
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 17)
                    .background(Theme.accent, in: .capsule)
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 24)
                .accessibilityLabel(step == stepCount - 1 ? "Finish the tour" : "Next step")

                Button {
                    onFinish()
                } label: {
                    Text("Skip")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(Theme.accent)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 24)
                .padding(.bottom, 18)
            }
            .padding(.vertical, 4)
            .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 28))
            .padding(24)
        }
    }

    private var iconName: String {
        switch step {
        case 1: return "book.fill"
        case 2: return "wand.and.stars"
        default: return "square.stack.3d.up.fill"
        }
    }

    private var tint: Color {
        switch step {
        case 1: return Theme.accent
        case 2: return .teal
        default: return .purple
        }
    }

    private var dots: some View {
        HStack(spacing: 8) {
            ForEach(0..<stepCount, id: \.self) { index in
                Circle()
                    .fill(index == step ? Theme.accent : Color.primary.opacity(0.12))
                    .frame(width: 8, height: 8)
            }
        }
        .animation(.snappy, value: step)
        .accessibilityLabel("Step \(step + 1) of \(stepCount)")
    }

    private func tourRow(symbol: String, tint: Color, title: String, copy: String) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: symbol)
                .font(.system(size: 22, weight: .medium))
                .foregroundStyle(tint)
                .frame(width: 48, height: 48)
                .background(tint.opacity(0.14), in: .rect(cornerRadius: 14))

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(copy)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
    }

    private func next() {
        if step < stepCount - 1 {
            withAnimation(.snappy) { step += 1 }
        } else {
            onFinish()
        }
    }
}

#Preview {
    WelcomeTour(onFinish: {})
        .previewStores()
}
