//
//  ExampleScreens.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// One numbered annotation over an example screen.
struct ExampleHotspot: Identifiable {
    let id: String
    let number: Int
    let title: String
    let detail: String
    let position: CGPoint
    let lessonID: String?
    let glossaryName: String?

    var lesson: Lesson? {
        guard let lessonID else { return nil }
        return Curriculum.allLessons.first { $0.id == lessonID }
    }

    var glossaryEntry: GlossaryEntry? {
        guard let glossaryName else { return nil }
        return Glossary.entries.first { $0.name == glossaryName }
    }
}

/// A realistic screen built entirely in SwiftUI, with the parts that made it annotated.
struct ExampleScreen: Identifiable {
    let id: String
    let name: String
    let summary: String
    let designSize: CGSize
    let content: () -> AnyView
    let hotspots: [ExampleHotspot]
}

enum ExampleScreens {
    static let all: [ExampleScreen] = [profile, settings, feed]

    // MARK: - Profile

    private static let profile = ExampleScreen(
        id: "profile",
        name: "Profile",
        summary: "A header card with an avatar, a stat row and one filled button.",
        designSize: CGSize(width: 330, height: 244),
        content: { AnyView(ExampleProfileScreen()) },
        hotspots: [
            ExampleHotspot(
                id: "avatar", number: 1,
                title: "Avatar",
                detail: "A `Circle` filled with the accent tint, with an `Image(systemName:)` centred inside it by a `ZStack` and given a `frame`.",
                position: CGPoint(x: 48, y: 48),
                lessonID: "foundations.zstack", glossaryName: "Circle"
            ),
            ExampleHotspot(
                id: "name", number: 2,
                title: "Name and place",
                detail: "A `VStack` of two `Text` views — one at `.title3` weight bold, one `.subheadline` in `.secondary`.",
                position: CGPoint(x: 215, y: 36),
                lessonID: "foundations.text", glossaryName: ".font"
            ),
            ExampleHotspot(
                id: "bio", number: 3,
                title: "Bio line",
                detail: "Ordinary `Text` with `.subheadline`, left to wrap with the card's width.",
                position: CGPoint(x: 140, y: 96),
                lessonID: "foundations.text", glossaryName: ".foregroundStyle"
            ),
            ExampleHotspot(
                id: "stats", number: 4,
                title: "Stat row",
                detail: "An `HStack` of three equal columns built with `.frame(maxWidth: .infinity)`, separated by hairline `Divider` rectangles.",
                position: CGPoint(x: 165, y: 140),
                lessonID: "foundations.stacks", glossaryName: "HStack"
            ),
            ExampleHotspot(
                id: "follow", number: 5,
                title: "Follow button",
                detail: "A `Button` whose label is a `Text` stretched full width, padded and painted with `.background(.indigo, in: .capsule)`.",
                position: CGPoint(x: 165, y: 205),
                lessonID: "controls.button", glossaryName: "Button"
            ),
            ExampleHotspot(
                id: "card", number: 6,
                title: "Card container",
                detail: "The whole thing is a `VStack` with `.padding(16)` and `.background(_:in:)`, which is what gives it the rounded card look.",
                position: CGPoint(x: 306, y: 118),
                lessonID: "foundations.padding", glossaryName: ".background"
            )
        ]
    )

    // MARK: - Settings

    private static let settings = ExampleScreen(
        id: "settings",
        name: "Settings",
        summary: "Grouped rows: an icon, a label, and a switch or value on the right.",
        designSize: CGSize(width: 330, height: 250),
        content: { AnyView(ExampleSettingsScreen()) },
        hotspots: [
            ExampleHotspot(
                id: "title", number: 1,
                title: "Title",
                detail: "One `Text` at `.title3` bold, sitting above the grouped rows.",
                position: CGPoint(x: 55, y: 26),
                lessonID: "foundations.text", glossaryName: "Text"
            ),
            ExampleHotspot(
                id: "icon", number: 2,
                title: "Row icon",
                detail: "`Image(systemName:)` sized with `.font`, tinted with the accent and placed on a rounded `.background`.",
                position: CGPoint(x: 36, y: 70),
                lessonID: "foundations.symbols", glossaryName: "Image"
            ),
            ExampleHotspot(
                id: "toggle", number: 3,
                title: "Switch",
                detail: "A `Toggle` with `.labelsHidden()` so the row supplies the label, coloured with `.tint`.",
                position: CGPoint(x: 296, y: 70),
                lessonID: "controls.toggle", glossaryName: "Toggle"
            ),
            ExampleHotspot(
                id: "row", number: 4,
                title: "Row layout",
                detail: "Each row is an `HStack` with a `Spacer` between the label and whatever sits on the right.",
                position: CGPoint(x: 100, y: 118),
                lessonID: "foundations.stacks", glossaryName: "HStack"
            ),
            ExampleHotspot(
                id: "divider", number: 5,
                title: "Separators",
                detail: "`Divider()` between rows, inset to the row's padding so it lines up with the text.",
                position: CGPoint(x: 165, y: 182),
                lessonID: nil, glossaryName: "Divider"
            ),
            ExampleHotspot(
                id: "group", number: 6,
                title: "Grouped container",
                detail: "The rows live in a `VStack(spacing: 0)` on a `.background(_:in:)`, which reads as one grouped card.",
                position: CGPoint(x: 300, y: 236),
                lessonID: "foundations.padding", glossaryName: ".background"
            )
        ]
    )

    // MARK: - Feed card

    private static let feed = ExampleScreen(
        id: "feed",
        name: "Feed card",
        summary: "An image, a title, two lines of copy and a quiet footer row.",
        designSize: CGSize(width: 330, height: 288),
        content: { AnyView(ExampleFeedScreen()) },
        hotspots: [
            ExampleHotspot(
                id: "photo", number: 1,
                title: "Picture area",
                detail: "Shapes in a `ZStack` stand in for a photo here; in a real app this is an `Image` with `.resizable()` and `.clipShape`.",
                position: CGPoint(x: 165, y: 72),
                lessonID: "modifiers.shape", glossaryName: ".clipShape"
            ),
            ExampleHotspot(
                id: "headline", number: 2,
                title: "Headline",
                detail: "A `Text` at `.headline` — the largest type in the card after the picture.",
                position: CGPoint(x: 90, y: 152),
                lessonID: "foundations.text", glossaryName: ".font"
            ),
            ExampleHotspot(
                id: "body", number: 3,
                title: "Body copy",
                detail: "`Text` at `.subheadline` in `.secondary`, allowed to wrap to as many lines as it needs.",
                position: CGPoint(x: 120, y: 196),
                lessonID: "foundations.text", glossaryName: ".foregroundStyle"
            ),
            ExampleHotspot(
                id: "rule", number: 4,
                title: "Rule",
                detail: "A `Divider` separates the copy from the footer and takes its width from the card.",
                position: CGPoint(x: 165, y: 230),
                lessonID: nil, glossaryName: "Divider"
            ),
            ExampleHotspot(
                id: "footer", number: 5,
                title: "Footer row",
                detail: "An `HStack` with the heart symbol, a count, a `Spacer` and the time on the right.",
                position: CGPoint(x: 70, y: 254),
                lessonID: "foundations.stacks", glossaryName: "HStack"
            ),
            ExampleHotspot(
                id: "card", number: 6,
                title: "Card",
                detail: "`.padding(14)` inside, then `.background(_:in:)` for the surface and its rounded corners.",
                position: CGPoint(x: 302, y: 272),
                lessonID: "foundations.padding", glossaryName: ".background"
            )
        ]
    )
}
