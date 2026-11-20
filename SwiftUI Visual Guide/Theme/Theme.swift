//
//  Theme.swift
//  SwiftUI Visual Guide
//

import SwiftUI

enum Theme {
    static let accent = Color(red: 0.40, green: 0.30, blue: 0.99)

    /// A colder second accent for the console details: the grid ticks and the
    /// eyebrow dot on the Learn screen.
    static let neon = Color(red: 0.24, green: 0.86, blue: 1.0)

    static let cardRadius: CGFloat = 22

    /// The surface the live preview sits on: a cool, faintly tinted paper.
    static func canvasBackground(_ scheme: ColorScheme) -> Color {
        scheme == .dark
            ? Color(red: 0.06, green: 0.07, blue: 0.11)
            : Color(red: 0.955, green: 0.955, blue: 0.99)
    }

    static func codeBackground(_ scheme: ColorScheme) -> Color {
        scheme == .dark
            ? Color(red: 0.09, green: 0.10, blue: 0.15)
            : Color(red: 0.95, green: 0.95, blue: 0.985)
    }

    static func cardBackground(_ scheme: ColorScheme) -> Color {
        scheme == .dark
            ? Color(red: 0.13, green: 0.13, blue: 0.17)
            : Color(white: 1.0)
    }

    /// The accent of a card's hairline border.
    static func hairline(_ scheme: ColorScheme) -> Color {
        accent.opacity(scheme == .dark ? 0.30 : 0.16)
    }
}

/// A card surface with the app's HUD language: a hairline in the accent, an
/// optional wash of colour, and two shadows so the card reads as a raised slab.
struct HudSurface: ViewModifier {
    var radius: CGFloat = Theme.cardRadius
    var tint: Color?

    @Environment(\.colorScheme) private var scheme

    func body(content: Content) -> some View {
        content
            .background {
                ZStack {
                    Color(uiColor: .secondarySystemGroupedBackground)

                    if let tint {
                        tint.opacity(scheme == .dark ? 0.16 : 0.08)
                    }
                }
                .clipShape(.rect(cornerRadius: radius))
            }
            .overlay {
                RoundedRectangle(cornerRadius: radius)
                    .strokeBorder(Theme.hairline(scheme), lineWidth: 1)
            }
            .shadow(color: .black.opacity(scheme == .dark ? 0.45 : 0.10), radius: 18, y: 10)
            .shadow(color: Theme.accent.opacity(scheme == .dark ? 0.30 : 0.10), radius: 4, y: 2)
    }
}

extension View {
    /// The standard card surface used across the app.
    func cardSurface(padding: CGFloat = 16) -> some View {
        self
            .padding(padding)
            .hudSurface()
    }

    func hudSurface(radius: CGFloat = Theme.cardRadius, tint: Color? = nil) -> some View {
        modifier(HudSurface(radius: radius, tint: tint))
    }
}
