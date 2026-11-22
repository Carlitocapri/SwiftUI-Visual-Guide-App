//
//  ChallengesContent.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// Nine practice questions per chapter: a live preview, a question,
/// four snippets, and a one-line explanation on every answer.
enum Challenges {
    static func questions(for chapterID: String) -> [ChallengeQuestion] {
        switch chapterID {
        case "foundations": return foundations
        case "layout": return layout
        case "modifiers": return modifiers
        case "controls": return controls
        case "motion": return motion
        case "data": return data
        case "navigation": return navigation
        case "advanced": return advanced
        default: return []
        }
    }

    // MARK: - Foundations

    private static let foundations: [ChallengeQuestion] = [
        ChallengeQuestion(
            prompt: "Three indigo squares sit in a column with even gaps. Which snippet builds them?",
            preview: {
                AnyView(
                    VStack(spacing: 12) {
                        ForEach(0..<3, id: \.self) { _ in
                            RoundedRectangle(cornerRadius: 12)
                                .fill(.indigo)
                                .frame(width: 60, height: 60)
                        }
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: """
                    VStack(spacing: 12) {
                        ForEach(0..<3) { _ in
                            RoundedRectangle(cornerRadius: 12)
                        }
                    }
                    """,
                    isCorrect: true,
                    note: "A `VStack` stacks the squares top to bottom, and `spacing: 12` sets the gap between them."
                ),
                ChallengeAnswer(
                    code: """
                    HStack(spacing: 12) {
                        ForEach(0..<3) { _ in
                            RoundedRectangle(cornerRadius: 12)
                        }
                    }
                    """,
                    isCorrect: false,
                    note: "An `HStack` would lay the squares out side by side, left to right."
                ),
                ChallengeAnswer(
                    code: """
                    ZStack {
                        ForEach(0..<3) { _ in
                            RoundedRectangle(cornerRadius: 12)
                        }
                    }
                    """,
                    isCorrect: false,
                    note: "A `ZStack` puts every square in the same place, one on top of another."
                ),
                ChallengeAnswer(
                    code: """
                    VStack(spacing: 0) {
                        ForEach(0..<3) { _ in
                            RoundedRectangle(cornerRadius: 12)
                        }
                    }
                    """,
                    isCorrect: false,
                    note: "The stack is right, but `spacing: 0` would press the squares together with no gaps."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which snippet draws this icon?",
            preview: {
                AnyView(
                    Image(systemName: "sparkles")
                        .font(.system(size: 64))
                        .foregroundStyle(.purple)
                        .symbolRenderingMode(.hierarchical)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "Image(systemName: \"sparkles\")\n    .font(.system(size: 64))",
                    isCorrect: true,
                    note: "`Image(systemName:)` loads an SF Symbol, and `.font()` sizes it like text."
                ),
                ChallengeAnswer(
                    code: "Text(\"sparkles\")\n    .font(.system(size: 64))",
                    isCorrect: false,
                    note: "`Text` draws the word itself, not the symbol. Symbols need `Image(systemName:)`."
                ),
                ChallengeAnswer(
                    code: "Image(\"sparkles\")\n    .resizable()",
                    isCorrect: false,
                    note: "Without `systemName:`, `Image` looks for an asset in your asset catalog."
                ),
                ChallengeAnswer(
                    code: "Label(\"sparkles\", systemImage: \"star\")",
                    isCorrect: false,
                    note: "`Label` draws the symbol and the text together, so you would see both."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which line gives this label its indigo capsule?",
            preview: {
                AnyView(
                    Text("SwiftUI")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 22)
                        .padding(.vertical, 12)
                        .background(.indigo, in: .capsule)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".padding(12).background(.indigo, in: .capsule)",
                    isCorrect: true,
                    note: "Padding first, then background: the colour wraps the padding, so the capsule is bigger than the text."
                ),
                ChallengeAnswer(
                    code: ".background(.indigo, in: .capsule).padding(12)",
                    isCorrect: false,
                    note: "This order paints the capsule tight around the text, then adds clear space outside it."
                ),
                ChallengeAnswer(
                    code: ".padding(12).border(.indigo)",
                    isCorrect: false,
                    note: "`border` draws a rectangle outline, not a filled capsule."
                ),
                ChallengeAnswer(
                    code: ".frame(height: 44).background(.indigo)",
                    isCorrect: false,
                    note: "A plain `.background` fills a rectangle, so the corners would stay square."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which stack puts the text on top of the circle?",
            preview: {
                AnyView(
                    ZStack {
                        Circle()
                            .fill(.indigo)
                            .frame(width: 140, height: 140)
                        Text("SwiftUI")
                            .font(.title3.bold())
                            .foregroundStyle(.white)
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "ZStack {\n    Circle().fill(.indigo)\n    Text(\"SwiftUI\")\n}",
                    isCorrect: true,
                    note: "A `ZStack` layers its children along the z axis: the first view sits at the back."
                ),
                ChallengeAnswer(
                    code: "VStack {\n    Circle().fill(.indigo)\n    Text(\"SwiftUI\")\n}",
                    isCorrect: false,
                    note: "A `VStack` stacks them vertically, so the text would sit below the circle."
                ),
                ChallengeAnswer(
                    code: "HStack {\n    Circle().fill(.indigo)\n    Text(\"SwiftUI\")\n}",
                    isCorrect: false,
                    note: "An `HStack` puts them side by side, not on top of each other."
                ),
                ChallengeAnswer(
                    code: "ZStack {\n    Text(\"SwiftUI\")\n    Circle().fill(.indigo)\n}",
                    isCorrect: false,
                    note: "The order is reversed, so the circle would cover the text."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which snippet draws only the heart?",
            preview: {
                AnyView(
                    Label("Favourite", systemImage: "heart.fill")
                        .labelStyle(.iconOnly)
                        .font(.system(size: 56))
                        .foregroundStyle(.pink)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "Label(\"Favourite\", systemImage: \"heart.fill\")\n    .labelStyle(.iconOnly)",
                    isCorrect: true,
                    note: "`.iconOnly` tells the label to draw the symbol and drop its title."
                ),
                ChallengeAnswer(
                    code: "Label(\"Favourite\", systemImage: \"heart.fill\")",
                    isCorrect: false,
                    note: "Without a label style you get the symbol and the word together."
                ),
                ChallengeAnswer(
                    code: "Image(\"heart.fill\")",
                    isCorrect: false,
                    note: "`Image` without `systemName:` looks in your asset catalog, not at the symbols."
                ),
                ChallengeAnswer(
                    code: "Text(\"Favourite\")",
                    isCorrect: false,
                    note: "That draws the word. It has no symbol at all."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which modifier cuts this paragraph to two lines?",
            preview: {
                AnyView(
                    Text("SwiftUI lays out views in stacks, grids and overlays, then animates between them.")
                        .font(.subheadline)
                        .frame(width: 220)
                        .lineLimit(2)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".lineLimit(2)",
                    isCorrect: true,
                    note: "`lineLimit` caps how many lines a paragraph may take and truncates the rest."
                ),
                ChallengeAnswer(
                    code: ".multilineTextAlignment(.center)",
                    isCorrect: false,
                    note: "That changes where lines line up, not how many lines there are."
                ),
                ChallengeAnswer(
                    code: ".fixedSize()",
                    isCorrect: false,
                    note: "`fixedSize` does the opposite: it lets the text take the height it wants."
                ),
                ChallengeAnswer(
                    code: ".truncationMode(.middle)",
                    isCorrect: false,
                    note: "Truncation decides where the ellipsis goes, once a limit is in place."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which view draws this progress bar?",
            preview: {
                AnyView(
                    ProgressView(value: 0.6)
                        .tint(.indigo)
                        .frame(width: 220)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "ProgressView(value: 0.6)",
                    isCorrect: true,
                    note: "Given a value, `ProgressView` draws a determinate bar filled to that fraction."
                ),
                ChallengeAnswer(
                    code: "ProgressView()",
                    isCorrect: false,
                    note: "With no value it draws an indeterminate spinner instead of a bar."
                ),
                ChallengeAnswer(
                    code: "Slider(value: .constant(0.6))",
                    isCorrect: false,
                    note: "A slider is a control you drag, not a read-only bar."
                ),
                ChallengeAnswer(
                    code: "Gauge(value: 0.6) { }",
                    isCorrect: false,
                    note: "`Gauge` draws a dial or a ring, not this straight bar."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which view draws the hairline between the labels?",
            preview: {
                AnyView(
                    VStack(spacing: 0) {
                        Text("Up").padding(12)
                        Divider()
                        Text("Down").padding(12)
                    }
                    .frame(width: 180)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "Divider()",
                    isCorrect: true,
                    note: "`Divider` draws a hairline that runs across the axis of the stack it sits in."
                ),
                ChallengeAnswer(
                    code: "Spacer()",
                    isCorrect: false,
                    note: "A spacer is empty space: it separates without drawing anything."
                ),
                ChallengeAnswer(
                    code: "RoundedRectangle(cornerRadius: 1)",
                    isCorrect: false,
                    note: "A shape needs a fill and a size before it shows a line."
                ),
                ChallengeAnswer(
                    code: "Color.gray",
                    isCorrect: false,
                    note: "A colour fills whatever space it is given, which here would be a tall block."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which modifier gives this text its serif letterforms?",
            preview: {
                AnyView(
                    Text("SwiftUI")
                        .font(.system(size: 40, weight: .semibold, design: .serif))
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".fontDesign(.serif)",
                    isCorrect: true,
                    note: "`fontDesign` swaps the letterforms — serif, rounded or monospaced — at the same size."
                ),
                ChallengeAnswer(
                    code: ".italic()",
                    isCorrect: false,
                    note: "Italic slants the letters; they keep their shape."
                ),
                ChallengeAnswer(
                    code: ".tracking(2)",
                    isCorrect: false,
                    note: "Tracking spreads the letters apart without changing their design."
                ),
                ChallengeAnswer(
                    code: ".fontWeight(.serif)",
                    isCorrect: false,
                    note: "Weight is light to black. Serif is a design, not a weight."
                )
            ]
        )
    ]

    // MARK: - Layout

    private static let layout: [ChallengeQuestion] = [
        ChallengeQuestion(
            prompt: "Which grid builds these three columns?",
            preview: {
                AnyView(
                    LazyVGrid(
                        columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 3),
                        spacing: 8
                    ) {
                        ForEach(0..<9, id: \.self) { _ in
                            RoundedRectangle(cornerRadius: 8)
                                .fill(.teal.opacity(0.85))
                                .frame(height: 40)
                        }
                    }
                    .frame(width: 240)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "LazyVGrid(columns: Array(repeating:\n    GridItem(.flexible()), count: 3))",
                    isCorrect: true,
                    note: "Three flexible columns fill the width evenly, and the cells wrap into rows."
                ),
                ChallengeAnswer(
                    code: "LazyVGrid(columns: Array(repeating:\n    GridItem(.flexible()), count: 9))",
                    isCorrect: false,
                    note: "Nine columns would squeeze every cell into one thin row."
                ),
                ChallengeAnswer(
                    code: "LazyHGrid(rows: Array(repeating:\n    GridItem(.flexible()), count: 3))",
                    isCorrect: false,
                    note: "`LazyHGrid` scrolls sideways and fills rows, not columns."
                ),
                ChallengeAnswer(
                    code: "LazyVGrid(columns: [GridItem(.adaptive(minimum: 240))])",
                    isCorrect: false,
                    note: "An adaptive column of 240 points would fit only one cell per row here."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which frame lets this bar fill the width?",
            preview: {
                AnyView(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(.indigo)
                        .frame(maxWidth: .infinity)
                        .frame(height: 64)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".frame(maxWidth: .infinity)",
                    isCorrect: true,
                    note: "`maxWidth: .infinity` lets the view grow to fill whatever width its parent offers."
                ),
                ChallengeAnswer(
                    code: ".frame(width: 320)",
                    isCorrect: false,
                    note: "A fixed width is a number, not the space available, so it clips on a narrower screen."
                ),
                ChallengeAnswer(
                    code: ".fixedSize()",
                    isCorrect: false,
                    note: "`fixedSize()` does the opposite: it refuses to stretch or shrink."
                ),
                ChallengeAnswer(
                    code: ".padding(.horizontal, 20)",
                    isCorrect: false,
                    note: "Padding adds space around the view without making the view itself bigger."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which ScrollView scrolls these cards sideways?",
            preview: {
                AnyView(
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(0..<5, id: \.self) { _ in
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(.pink.opacity(0.85))
                                    .frame(width: 96, height: 118)
                            }
                        }
                        .padding(.horizontal, 8)
                    }
                    .frame(height: 130)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "ScrollView(.horizontal) { … }",
                    isCorrect: true,
                    note: "The `.horizontal` axis is what lets the row of cards run past the right edge."
                ),
                ChallengeAnswer(
                    code: "ScrollView(.vertical) { … }",
                    isCorrect: false,
                    note: "A vertical ScrollView moves up and down, so the cards would be cut off instead."
                ),
                ChallengeAnswer(
                    code: "ScrollView { … }",
                    isCorrect: false,
                    note: "The default axis is vertical, so this behaves just like `.vertical`."
                ),
                ChallengeAnswer(
                    code: "LazyVGrid(columns: [GridItem(.flexible())]) { … }",
                    isCorrect: false,
                    note: "A grid wraps its cells into rows. It never scrolls sideways on its own."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which modifier pins the badge to the corner?",
            preview: {
                AnyView(
                    Circle()
                        .fill(.indigo)
                        .frame(width: 128, height: 128)
                        .overlay(alignment: .bottomTrailing) {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.system(size: 34))
                                .foregroundStyle(.white, .green)
                        }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".overlay(alignment: .bottomTrailing) { badge }",
                    isCorrect: true,
                    note: "An overlay draws in front of the view and `alignment` pins the extra layer to a corner."
                ),
                ChallengeAnswer(
                    code: ".background(alignment: .bottomTrailing) { badge }",
                    isCorrect: false,
                    note: "A background sits behind the view, so the badge would be hidden by the circle."
                ),
                ChallengeAnswer(
                    code: ".overlay { badge }",
                    isCorrect: false,
                    note: "Without an alignment the overlay is centred, so the badge lands in the middle."
                ),
                ChallengeAnswer(
                    code: ".mask { badge }",
                    isCorrect: false,
                    note: "`mask` cuts the view to the badge's shape; it does not place a badge on it."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "What spreads the two labels to the edges?",
            preview: {
                AnyView(
                    HStack {
                        Text("Left")
                        Spacer()
                        Text("Right")
                    }
                    .padding()
                    .frame(width: 240)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "Spacer()",
                    isCorrect: true,
                    note: "A `Spacer` eats the free width, which pushes its neighbours to the two edges."
                ),
                ChallengeAnswer(
                    code: ".padding(.horizontal, 80)",
                    isCorrect: false,
                    note: "Padding is a fixed amount of space; it cannot stretch to fill the row."
                ),
                ChallengeAnswer(
                    code: ".offset(x: 60)",
                    isCorrect: false,
                    note: "An offset slides a view from where it sits and changes nothing for the others."
                ),
                ChallengeAnswer(
                    code: ".frame(width: 240)",
                    isCorrect: false,
                    note: "A frame sizes the view; it does not distribute space inside a stack."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which stack lines the two texts up on the left?",
            preview: {
                AnyView(
                    VStack(alignment: .leading, spacing: 4) {
                        Text("SwiftUI")
                            .font(.headline)
                        Text("Stacks")
                            .font(.caption)
                    }
                    .frame(width: 160, alignment: .leading)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "VStack(alignment: .leading)",
                    isCorrect: true,
                    note: "`alignment` decides how the children line up across the stack, here on the left."
                ),
                ChallengeAnswer(
                    code: "VStack(alignment: .trailing)",
                    isCorrect: false,
                    note: "Trailing would line them up on the right edge instead."
                ),
                ChallengeAnswer(
                    code: "HStack(alignment: .leading)",
                    isCorrect: false,
                    note: "An `HStack` lays them out side by side, not one above the other."
                ),
                ChallengeAnswer(
                    code: "ZStack(alignment: .leading)",
                    isCorrect: false,
                    note: "A `ZStack` layers them on top of each other."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which container keeps these two rows in matching columns?",
            preview: {
                AnyView(
                    Grid(horizontalSpacing: 12, verticalSpacing: 8) {
                        GridRow {
                            Text("A")
                            Text("B")
                        }
                        GridRow {
                            Text("C")
                            Text("D")
                        }
                    }
                    .font(.headline)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "Grid {\n    GridRow { Text(\"A\"); Text(\"B\") }\n    GridRow { Text(\"C\"); Text(\"D\") }\n}",
                    isCorrect: true,
                    note: "A `Grid` lines its rows up into columns that share the same widths."
                ),
                ChallengeAnswer(
                    code: "LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())]) { … }",
                    isCorrect: false,
                    note: "A lazy grid wraps cells itself; you do not give it rows to align."
                ),
                ChallengeAnswer(
                    code: "VStack {\n    Text(\"A\"); Text(\"B\")\n    Text(\"C\"); Text(\"D\")\n}",
                    isCorrect: false,
                    note: "A `VStack` stacks everything in one column."
                ),
                ChallengeAnswer(
                    code: "HStack {\n    Text(\"A\"); Text(\"B\")\n    Text(\"C\"); Text(\"D\")\n}",
                    isCorrect: false,
                    note: "An `HStack` makes one row, not two aligned ones."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which snippet scrolls these cards sideways?",
            preview: {
                AnyView(
                    ScrollView(.horizontal, showsIndicators: false) {
                        LazyHStack(spacing: 10) {
                            ForEach(0..<6, id: \.self) { _ in
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(.teal.opacity(0.85))
                                    .frame(width: 70, height: 90)
                            }
                        }
                        .padding(.horizontal, 8)
                    }
                    .frame(height: 100)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "ScrollView(.horizontal) {\n    LazyHStack { cards }\n}",
                    isCorrect: true,
                    note: "A horizontal `ScrollView` with a `LazyHStack` builds only the cards you can see."
                ),
                ChallengeAnswer(
                    code: "ScrollView(.vertical) {\n    LazyVStack { cards }\n}",
                    isCorrect: false,
                    note: "A vertical scroll and stack would run the cards down the screen."
                ),
                ChallengeAnswer(
                    code: "LazyVGrid(columns: [GridItem(.flexible())]) { cards }",
                    isCorrect: false,
                    note: "A grid wraps cells into rows; it does not scroll sideways."
                ),
                ChallengeAnswer(
                    code: "HStack { cards }",
                    isCorrect: false,
                    note: "Without a `ScrollView` the row overflows with no way to reach the rest."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which wrapper hands the view its proposed size?",
            preview: {
                AnyView(
                    GeometryReader { proxy in
                        RoundedRectangle(cornerRadius: 12)
                            .fill(.indigo)
                            .frame(
                                width: proxy.size.width * 0.5,
                                height: proxy.size.width * 0.5
                            )
                    }
                    .frame(height: 140)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "GeometryReader { proxy in … }",
                    isCorrect: true,
                    note: "`GeometryReader` passes the space it was offered into its closure as `proxy.size`."
                ),
                ChallengeAnswer(
                    code: "Spacer()",
                    isCorrect: false,
                    note: "A spacer takes free space; it hands nothing to its children."
                ),
                ChallengeAnswer(
                    code: ".frame(maxWidth: .infinity)",
                    isCorrect: false,
                    note: "A frame sets a size. It does not measure the space for you."
                ),
                ChallengeAnswer(
                    code: ".overlay { … }",
                    isCorrect: false,
                    note: "An overlay is sized to the view it decorates and reports no size."
                )
            ]
        )
    ]

    // MARK: - Modifiers

    private static let modifiers: [ChallengeQuestion] = [
        ChallengeQuestion(
            prompt: "Which modifier rounds the corners of this card?",
            preview: {
                AnyView(
                    RoundedRectangle(cornerRadius: 28)
                        .fill(.indigo)
                        .frame(width: 200, height: 118)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".clipShape(.rect(cornerRadius: 28))",
                    isCorrect: true,
                    note: "`clipShape` cuts the view to a shape, and a rounded rectangle is the shape you want here."
                ),
                ChallengeAnswer(
                    code: ".shadow(radius: 28)",
                    isCorrect: false,
                    note: "A shadow blurs a copy behind the view. The corners stay square."
                ),
                ChallengeAnswer(
                    code: ".padding(28)",
                    isCorrect: false,
                    note: "Padding adds space around the view; it never changes the shape of its corners."
                ),
                ChallengeAnswer(
                    code: ".blur(radius: 28)",
                    isCorrect: false,
                    note: "`blur` softens the whole view, which is very different from rounding a corner."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which line lifts this card off the page?",
            preview: {
                AnyView(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color(uiColor: .systemBackground))
                        .frame(width: 200, height: 116)
                        .shadow(color: .black.opacity(0.18), radius: 14, y: 10)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".shadow(color: .black.opacity(0.18),\n    radius: 14, y: 10)",
                    isCorrect: true,
                    note: "A wide, low-opacity shadow pushed down by `y` reads as depth under the card."
                ),
                ChallengeAnswer(
                    code: ".border(.gray, width: 1)",
                    isCorrect: false,
                    note: "A border is a crisp outline. It adds no sense of height."
                ),
                ChallengeAnswer(
                    code: ".opacity(0.14)",
                    isCorrect: false,
                    note: "Opacity fades the card itself instead of adding anything behind it."
                ),
                ChallengeAnswer(
                    code: ".blur(radius: 14)",
                    isCorrect: false,
                    note: "`blur` softens the card's own edges, so it looks out of focus, not lifted."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which modifier outlines this shape?",
            preview: {
                AnyView(
                    RoundedRectangle(cornerRadius: 20)
                        .strokeBorder(.indigo, lineWidth: 3)
                        .frame(width: 200, height: 116)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".strokeBorder(.indigo, lineWidth: 3)",
                    isCorrect: true,
                    note: "`strokeBorder` draws the line inside the shape's bounds, so the outline stays put."
                ),
                ChallengeAnswer(
                    code: ".fill(.indigo)",
                    isCorrect: false,
                    note: "`fill` paints the whole shape solid, so there would be no outline at all."
                ),
                ChallengeAnswer(
                    code: ".shadow(color: .indigo, radius: 3)",
                    isCorrect: false,
                    note: "A shadow repeats the silhouette behind the view rather than drawing a line."
                ),
                ChallengeAnswer(
                    code: ".overlay(.indigo)",
                    isCorrect: false,
                    note: "An overlay colour covers the shape instead of tracing its edge."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which line makes the indigo circle see-through?",
            preview: {
                AnyView(
                    ZStack {
                        Circle()
                            .fill(.pink)
                            .frame(width: 110, height: 110)
                            .offset(x: -36)

                        Circle()
                            .fill(.indigo)
                            .frame(width: 110, height: 110)
                            .offset(x: 36)
                            .opacity(0.5)
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".opacity(0.5)",
                    isCorrect: true,
                    note: "`opacity` takes 0 to 1 and lets whatever is behind the view show through."
                ),
                ChallengeAnswer(
                    code: ".saturation(0.5)",
                    isCorrect: false,
                    note: "Saturation washes the colour out; the circle stays fully solid."
                ),
                ChallengeAnswer(
                    code: ".brightness(0.5)",
                    isCorrect: false,
                    note: "Brightness lightens the colour. It does not make the view transparent."
                ),
                ChallengeAnswer(
                    code: ".blendMode(.destinationOver)",
                    isCorrect: false,
                    note: "A blend mode mixes colours, but on a solid circle you still see no second shape."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which modifier turns this square into a circle?",
            preview: {
                AnyView(
                    RoundedRectangle(cornerRadius: 0)
                        .fill(.indigo)
                        .frame(width: 120, height: 120)
                        .clipShape(.circle)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".clipShape(.circle)",
                    isCorrect: true,
                    note: "`clipShape` cuts the view to any shape, and `.circle` is the one drawn here."
                ),
                ChallengeAnswer(
                    code: ".overlay(Circle())",
                    isCorrect: false,
                    note: "An overlay draws a second, clear circle on top and leaves the square underneath."
                ),
                ChallengeAnswer(
                    code: ".background(Circle())",
                    isCorrect: false,
                    note: "That puts a circle behind the square, where you cannot see it."
                ),
                ChallengeAnswer(
                    code: ".mask { Circle() }",
                    isCorrect: false,
                    note: "A mask does cut to a shape, but the question is about the one-line clip above."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which line drains the colour from these circles?",
            preview: {
                AnyView(
                    HStack(spacing: 12) {
                        Circle().fill(.pink).frame(width: 54, height: 54)
                        Circle().fill(.teal).frame(width: 54, height: 54)
                    }
                    .grayscale(0.9)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".grayscale(0.9)",
                    isCorrect: true,
                    note: "`grayscale` takes colour out towards grey, from 0 to 1."
                ),
                ChallengeAnswer(
                    code: ".opacity(0.9)",
                    isCorrect: false,
                    note: "Opacity makes the circles see-through; the colours stay."
                ),
                ChallengeAnswer(
                    code: ".brightness(0.9)",
                    isCorrect: false,
                    note: "Brightness lightens everything rather than removing colour."
                ),
                ChallengeAnswer(
                    code: ".contrast(2)",
                    isCorrect: false,
                    note: "Contrast pushes light and dark apart and leaves the hues alone."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which modifier rotates the colours of these circles?",
            preview: {
                AnyView(
                    HStack(spacing: 12) {
                        Circle().fill(.indigo).frame(width: 54, height: 54)
                        Circle().fill(.pink).frame(width: 54, height: 54)
                    }
                    .hueRotation(.degrees(120))
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".hueRotation(.degrees(120))",
                    isCorrect: true,
                    note: "`hueRotation` turns every colour around the wheel by the angle you give it."
                ),
                ChallengeAnswer(
                    code: ".rotationEffect(.degrees(120))",
                    isCorrect: false,
                    note: "That spins the shapes themselves. The colours do not move."
                ),
                ChallengeAnswer(
                    code: ".colorMultiply(.green)",
                    isCorrect: false,
                    note: "Multiplying with green tints everything green instead of shifting each hue."
                ),
                ChallengeAnswer(
                    code: ".blendMode(.hue)",
                    isCorrect: false,
                    note: "Blending mixes with what is behind the view, not with the colour wheel."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which modifier softens this shape?",
            preview: {
                AnyView(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(.purple)
                        .frame(width: 170, height: 100)
                        .blur(radius: 10)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".blur(radius: 10)",
                    isCorrect: true,
                    note: "`blur` smears the whole view, edges and fill together."
                ),
                ChallengeAnswer(
                    code: ".opacity(0.4)",
                    isCorrect: false,
                    note: "Opacity fades the shape; its edges stay perfectly sharp."
                ),
                ChallengeAnswer(
                    code: ".shadow(radius: 10)",
                    isCorrect: false,
                    note: "A shadow blurs a copy behind the shape, so the shape itself stays crisp."
                ),
                ChallengeAnswer(
                    code: ".grayscale(1)",
                    isCorrect: false,
                    note: "Grayscale removes colour; it does not soften anything."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which line frosts the glass behind this label?",
            preview: {
                AnyView(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(.indigo.opacity(0.25))
                        .frame(width: 200, height: 110)
                        .background(.thinMaterial, in: .rect(cornerRadius: 18))
                        .overlay {
                            Text("Frosted")
                                .font(.headline)
                        }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".background(.thinMaterial, in: .rect(cornerRadius: 18))",
                    isCorrect: true,
                    note: "A material background blurs what is behind it, which is what makes glass."
                ),
                ChallengeAnswer(
                    code: ".background(.indigo)",
                    isCorrect: false,
                    note: "A plain colour hides what is behind instead of blurring it."
                ),
                ChallengeAnswer(
                    code: ".blur(radius: 10)",
                    isCorrect: false,
                    note: "`blur` blurs the card itself, not the surface behind it."
                ),
                ChallengeAnswer(
                    code: ".opacity(0.5)",
                    isCorrect: false,
                    note: "Opacity lets the background show through sharply, with no frost."
                )
            ]
        )
    ]

    // MARK: - Controls

    private static let controls: [ChallengeQuestion] = [
        ChallengeQuestion(
            prompt: "Which view makes this tappable?",
            preview: {
                AnyView(
                    Label("Tapped 3×", systemImage: "hand.tap")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 22)
                        .padding(.vertical, 14)
                        .background(.indigo, in: .capsule)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "Button { } label: {\n    Label(\"Tapped 3×\", systemImage: \"hand.tap\")\n}",
                    isCorrect: true,
                    note: "`Button` takes an action and a label, and the label can be any view you like."
                ),
                ChallengeAnswer(
                    code: "Text(\"Tapped 3×\")\n    .onTapGesture { }",
                    isCorrect: false,
                    note: "A tap gesture runs code, but it gives you no button behaviour, style or accessibility."
                ),
                ChallengeAnswer(
                    code: "Toggle(\"Tapped 3×\", isOn: $on)",
                    isCorrect: false,
                    note: "A toggle is a switch: it edits a Bool instead of running an action."
                ),
                ChallengeAnswer(
                    code: "Picker(\"Tapped 3×\", selection: $value) { }",
                    isCorrect: false,
                    note: "A picker chooses one option from a set; it does not tap to act."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "A switch sits beside a sun icon. Which control is it?",
            preview: {
                AnyView(
                    HStack(spacing: 14) {
                        Image(systemName: "sun.max.fill")
                            .foregroundStyle(.orange)

                        Toggle("Lights", isOn: .constant(true))
                            .labelsHidden()
                            .tint(.orange)
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "Toggle(\"Lights\", isOn: $lightsOn)",
                    isCorrect: true,
                    note: "A `Toggle` binds a Bool and shows it as a switch, flicked on or off."
                ),
                ChallengeAnswer(
                    code: "Slider(value: $lightsOn)",
                    isCorrect: false,
                    note: "A slider shows a position along a track, not an on and off switch."
                ),
                ChallengeAnswer(
                    code: "Picker(\"Lights\", selection: $lightsOn) { }",
                    isCorrect: false,
                    note: "A picker offers a list of choices; it is not a switch."
                ),
                ChallengeAnswer(
                    code: "Button(\"Lights\") { }",
                    isCorrect: false,
                    note: "A button performs an action when tapped. It has no on and off state."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which view edits a single line of text?",
            preview: {
                AnyView(
                    TextField("Your name", text: .constant("Ada"))
                        .textFieldStyle(.roundedBorder)
                        .frame(width: 230)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "TextField(\"Your name\", text: $name)",
                    isCorrect: true,
                    note: "`TextField` binds a String and edits it in place, raising the keyboard on tap."
                ),
                ChallengeAnswer(
                    code: "Text(\"Ada\")",
                    isCorrect: false,
                    note: "`Text` only draws a string. Nobody can type into it."
                ),
                ChallengeAnswer(
                    code: "Label(\"Ada\", systemImage: \"person\")",
                    isCorrect: false,
                    note: "A label pairs an icon with text for display; it is not editable."
                ),
                ChallengeAnswer(
                    code: "Toggle(\"Ada\", isOn: $flag)",
                    isCorrect: false,
                    note: "A toggle edits a Bool, not a line of text."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which picker style shows every option at once?",
            preview: {
                AnyView(
                    Picker("Shape", selection: .constant(DemoShape.circle)) {
                        Text("Circle").tag(DemoShape.circle)
                        Text("Square").tag(DemoShape.square)
                        Text("Capsule").tag(DemoShape.capsule)
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 260)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".pickerStyle(.segmented)",
                    isCorrect: true,
                    note: "A segmented picker lays every option out side by side, with one selected."
                ),
                ChallengeAnswer(
                    code: ".pickerStyle(.menu)",
                    isCorrect: false,
                    note: "A menu picker hides the options behind a button and a pop-up list."
                ),
                ChallengeAnswer(
                    code: ".pickerStyle(.wheel)",
                    isCorrect: false,
                    note: "The wheel shows a scrolling drum, which is perfect for long lists, not three options."
                ),
                ChallengeAnswer(
                    code: ".pickerStyle(.inline)",
                    isCorrect: false,
                    note: "An inline picker lists the options as rows in the surrounding form."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "A handle moves along a track to set a value. Which control is it?",
            preview: {
                AnyView(
                    Slider(value: .constant(0.6))
                        .tint(.indigo)
                        .frame(width: 220)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "Slider(value: $level)",
                    isCorrect: true,
                    note: "A `Slider` binds a number and lets you drag it between two bounds."
                ),
                ChallengeAnswer(
                    code: "Stepper(\"\\(level)\", value: $level)",
                    isCorrect: false,
                    note: "A stepper changes its value with plus and minus buttons, not by dragging."
                ),
                ChallengeAnswer(
                    code: "Toggle(\"Level\", isOn: $on)",
                    isCorrect: false,
                    note: "A toggle is a switch between two states; this control has a whole range."
                ),
                ChallengeAnswer(
                    code: "ProgressView(value: level)",
                    isCorrect: false,
                    note: "That bar looks similar, but it cannot be dragged."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which control steps the guest count up and down?",
            preview: {
                AnyView(
                    Stepper("Guests: 4", value: .constant(4), in: 0...10)
                        .frame(width: 220)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "Stepper(\"Guests: \\(count)\", value: $count, in: 0...10)",
                    isCorrect: true,
                    note: "`Stepper` moves a number one step at a time inside the range you give it."
                ),
                ChallengeAnswer(
                    code: "Slider(value: $count, in: 0...10)",
                    isCorrect: false,
                    note: "A slider changes the number by dragging, with no plus or minus buttons."
                ),
                ChallengeAnswer(
                    code: "TextField(\"Guests\", text: $count)",
                    isCorrect: false,
                    note: "A text field edits a string and expects a keyboard."
                ),
                ChallengeAnswer(
                    code: "Picker(\"Guests\", selection: $count) { }",
                    isCorrect: false,
                    note: "A picker chooses among listed options rather than counting up."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which view edits several lines of text?",
            preview: {
                AnyView(
                    TextEditor(text: .constant("Notes go here"))
                        .frame(width: 220, height: 90)
                        .scrollContentBackground(.hidden)
                        .background(
                            Color(uiColor: .secondarySystemBackground),
                            in: .rect(cornerRadius: 12)
                        )
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "TextEditor(text: $notes)",
                    isCorrect: true,
                    note: "`TextEditor` edits a string over several lines and fills the space it is given."
                ),
                ChallengeAnswer(
                    code: "TextField(\"Notes\", text: $notes)",
                    isCorrect: false,
                    note: "A text field is built for one line, so it never grows into a paragraph box."
                ),
                ChallengeAnswer(
                    code: "Text($notes)",
                    isCorrect: false,
                    note: "That only draws the string. Nothing can be typed into it."
                ),
                ChallengeAnswer(
                    code: "Label($notes, systemImage: \"note\")",
                    isCorrect: false,
                    note: "A label displays an icon with text; it is not an editor."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which control picks a date?",
            preview: {
                AnyView(
                    DatePicker("Day", selection: .constant(Date()), displayedComponents: .date)
                        .frame(width: 220)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "DatePicker(\"Day\", selection: $date, displayedComponents: .date)",
                    isCorrect: true,
                    note: "`DatePicker` binds a `Date` and shows a calendar for the parts you ask for."
                ),
                ChallengeAnswer(
                    code: "Picker(\"Day\", selection: $date) { }",
                    isCorrect: false,
                    note: "A plain picker lists options you supply; it has no calendar of its own."
                ),
                ChallengeAnswer(
                    code: "TextField(\"Day\", text: $date)",
                    isCorrect: false,
                    note: "A text field binds a string, and a date is not one."
                ),
                ChallengeAnswer(
                    code: "Stepper(\"Day\", value: $date)",
                    isCorrect: false,
                    note: "A stepper nudges a number; it cannot choose a day."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which view hides these actions behind a button?",
            preview: {
                AnyView(
                    Menu {
                        Button("Rename") {}
                        Button("Duplicate") {}
                    } label: {
                        Label("Options", systemImage: "ellipsis.circle")
                            .font(.headline)
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "Menu {\n    Button(\"Rename\") { }\n} label: {\n    Label(\"Options\", systemImage: \"ellipsis.circle\")\n}",
                    isCorrect: true,
                    note: "`Menu` keeps its actions behind a label and reveals them when tapped."
                ),
                ChallengeAnswer(
                    code: "HStack {\n    Button(\"Rename\") { }\n    Button(\"Duplicate\") { }\n}",
                    isCorrect: false,
                    note: "Two buttons side by side are always visible; nothing is hidden."
                ),
                ChallengeAnswer(
                    code: "Button(\"Options\") { }",
                    isCorrect: false,
                    note: "A single button runs its action at once; it has no list attached."
                ),
                ChallengeAnswer(
                    code: "Picker(\"Options\", selection: $choice) { }",
                    isCorrect: false,
                    note: "A picker chooses a value, not a menu of actions."
                )
            ]
        )
    ]

    // MARK: - Motion

    private static let motion: [ChallengeQuestion] = [
        ChallengeQuestion(
            prompt: "The rectangle grows and shrinks. Which line makes that width change animate?",
            preview: { AnyView(PulseWidthDemo()) },
            answers: [
                ChallengeAnswer(
                    code: ".animation(.easeInOut(duration: 0.45),\n    value: wide)",
                    isCorrect: true,
                    note: "Naming the value tells SwiftUI exactly which change to animate, and nothing else."
                ),
                ChallengeAnswer(
                    code: ".transition(.opacity)",
                    isCorrect: false,
                    note: "A transition decides how a view enters and leaves. This view never leaves."
                ),
                ChallengeAnswer(
                    code: ".brightness(0.45)",
                    isCorrect: false,
                    note: "Brightness is a colour effect, not a timing curve."
                ),
                ChallengeAnswer(
                    code: ".spring(response: 0.45)",
                    isCorrect: false,
                    note: "`.spring(...)` builds an animation; it has to be handed to `.animation` before it runs."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "The circle overshoots its target and settles back. Which animation does that?",
            preview: { AnyView(BouncyCircleDemo()) },
            answers: [
                ChallengeAnswer(
                    code: ".animation(.spring(response: 0.42,\n    dampingFraction: 0.5), value: moved)",
                    isCorrect: true,
                    note: "Below a damping fraction of about 0.6 a spring overshoots, then settles back."
                ),
                ChallengeAnswer(
                    code: ".animation(.linear(duration: 0.42), value: moved)",
                    isCorrect: false,
                    note: "Linear moves at a constant speed and stops dead on the value. No bounce."
                ),
                ChallengeAnswer(
                    code: ".animation(.easeInOut(duration: 0.42), value: moved)",
                    isCorrect: false,
                    note: "Ease in and out is gentle at both ends, but it never passes the target."
                ),
                ChallengeAnswer(
                    code: ".animation(nil, value: moved)",
                    isCorrect: false,
                    note: "`nil` means no animation at all: the change happens instantly."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "The card scales out and fades as it leaves. Which transition does both at once?",
            preview: { AnyView(ScaleFadeCardDemo()) },
            answers: [
                ChallengeAnswer(
                    code: ".transition(.scale.combined(with: .opacity))",
                    isCorrect: true,
                    note: "`.combined(with:)` runs two transitions together — here, growth and fade."
                ),
                ChallengeAnswer(
                    code: ".transition(.opacity)",
                    isCorrect: false,
                    note: "This one only fades; there is no change of size."
                ),
                ChallengeAnswer(
                    code: ".transition(.identity)",
                    isCorrect: false,
                    note: "`.identity` does nothing at all — the view simply appears."
                ),
                ChallengeAnswer(
                    code: ".transition(.offset(y: 40))",
                    isCorrect: false,
                    note: "An offset slides the view in from a direction instead of scaling it."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "The card appears and disappears with an animation. Which snippet wraps the state change?",
            preview: { AnyView(ScaleFadeCardDemo()) },
            answers: [
                ChallengeAnswer(
                    code: "withAnimation(.spring()) {\n    shown.toggle()\n}",
                    isCorrect: true,
                    note: "`withAnimation` wraps the state change, so any insert or remove inside it animates."
                ),
                ChallengeAnswer(
                    code: "shown.toggle()",
                    isCorrect: false,
                    note: "Without an animation the view pops in and out instantly, and the transition is skipped."
                ),
                ChallengeAnswer(
                    code: "let shown = true",
                    isCorrect: false,
                    note: "This declares a constant. It cannot change, so there is nothing to animate."
                ),
                ChallengeAnswer(
                    code: "Task {\n    shown.toggle()\n}",
                    isCorrect: false,
                    note: "A task changes the value off the animation's timing, so the transition still does not play."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "The star bounces each time the number changes. Which modifier does that?",
            preview: { AnyView(BounceSymbolDemo()) },
            answers: [
                ChallengeAnswer(
                    code: ".symbolEffect(.bounce, value: taps)",
                    isCorrect: true,
                    note: "`symbolEffect` animates an SF Symbol itself, and `value` says when to play it."
                ),
                ChallengeAnswer(
                    code: ".scaleEffect(1.2)",
                    isCorrect: false,
                    note: "Scale changes the size and holds it there; nothing plays on a change."
                ),
                ChallengeAnswer(
                    code: ".animation(.spring(), value: taps)",
                    isCorrect: false,
                    note: "That animates layout changes. The symbol's own motion needs `symbolEffect`."
                ),
                ChallengeAnswer(
                    code: ".contentTransition(.symbolEffect(.bounce))",
                    isCorrect: false,
                    note: "`contentTransition` animates a view's contents changing, not a symbol reacting to a value."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "The number rolls to its next value. Which line does that?",
            preview: { AnyView(RollingNumberDemo()) },
            answers: [
                ChallengeAnswer(
                    code: ".contentTransition(.numericText())",
                    isCorrect: true,
                    note: "`numericText` slides the digits when the number changes in place."
                ),
                ChallengeAnswer(
                    code: ".transition(.numericText())",
                    isCorrect: false,
                    note: "`transition` plays when a view is inserted or removed, not when its value changes."
                ),
                ChallengeAnswer(
                    code: ".animation(.numericText(), value: count)",
                    isCorrect: false,
                    note: "`.numericText()` is a content transition, not an animation curve."
                ),
                ChallengeAnswer(
                    code: ".contentTransition(.opacity)",
                    isCorrect: false,
                    note: "That fades the text; the digits do not roll."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "The teal card drops in from above and returns. Which transition does that?",
            preview: { AnyView(SlideInCardDemo()) },
            answers: [
                ChallengeAnswer(
                    code: ".transition(.move(edge: .top))",
                    isCorrect: true,
                    note: "`.move(edge:)` slides the view in from the edge you name as it appears."
                ),
                ChallengeAnswer(
                    code: ".transition(.opacity)",
                    isCorrect: false,
                    note: "Opacity fades the card in place; it never travels."
                ),
                ChallengeAnswer(
                    code: ".transition(.scale)",
                    isCorrect: false,
                    note: "Scale grows the card from its centre."
                ),
                ChallengeAnswer(
                    code: ".offset(y: -40)",
                    isCorrect: false,
                    note: "An offset moves the view for good. It is not a transition."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "The circle pulses with no end. Which animation keeps it going?",
            preview: { AnyView(PulseRepeatCircleDemo()) },
            answers: [
                ChallengeAnswer(
                    code: ".animation(.linear(duration: 1).repeatForever(autoreverses: true), value: x)",
                    isCorrect: true,
                    note: "`repeatForever` turns a one-second curve into a loop that never stops."
                ),
                ChallengeAnswer(
                    code: ".animation(.linear(duration: 1), value: x)",
                    isCorrect: false,
                    note: "Without `repeatForever` it runs once and settles."
                ),
                ChallengeAnswer(
                    code: ".animation(.easeInOut, value: x)",
                    isCorrect: false,
                    note: "A different curve, still a single run."
                ),
                ChallengeAnswer(
                    code: ".transition(.linear)",
                    isCorrect: false,
                    note: "There is no linear transition; transitions describe entering and leaving."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "The label keeps switching between two sizes. Which snippet does that?",
            preview: {
                AnyView(
                    Text("Pulse")
                        .font(.headline)
                        .phaseAnimator([false, true]) { content, phase in
                            content.scaleEffect(phase ? 1.15 : 1)
                        } animation: { _ in
                            .easeInOut(duration: 0.8)
                        }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".phaseAnimator([false, true]) { content, phase in\n    content.scaleEffect(phase ? 1.15 : 1)\n}",
                    isCorrect: true,
                    note: "`phaseAnimator` steps a view through a list of phases on a loop, with no timers."
                ),
                ChallengeAnswer(
                    code: ".animation(.easeInOut(duration: 0.8), value: pulse)",
                    isCorrect: false,
                    note: "That animates one change of a value; it does not loop on its own."
                ),
                ChallengeAnswer(
                    code: ".transition(.scale)",
                    isCorrect: false,
                    note: "A transition only plays when the view is added or removed."
                ),
                ChallengeAnswer(
                    code: ".repeatForever(.scale)",
                    isCorrect: false,
                    note: "There is no such modifier. `repeatForever` belongs to an animation curve."
                )
            ]
        )
    ]

    // MARK: - Data

    private static let data: [ChallengeQuestion] = [
        ChallengeQuestion(
            prompt: "Which declaration lets this counter update itself?",
            preview: {
                AnyView(
                    VStack(spacing: 14) {
                        Text("7")
                            .font(.system(size: 52, weight: .bold, design: .rounded))

                        HStack(spacing: 14) {
                            Image(systemName: "minus.circle.fill")
                                .font(.title2)
                                .foregroundStyle(.blue.opacity(0.35))

                            Image(systemName: "plus.circle.fill")
                                .font(.title2)
                                .foregroundStyle(.blue)
                        }
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "@State private var count = 0",
                    isCorrect: true,
                    note: "`@State` gives the view its own storage, and writing to it redraws the view."
                ),
                ChallengeAnswer(
                    code: "let count = 0",
                    isCorrect: false,
                    note: "A `let` cannot change, so the counter would be frozen at zero."
                ),
                ChallengeAnswer(
                    code: "private var count = 0",
                    isCorrect: false,
                    note: "A plain property changes, but SwiftUI is not watching it, so the view never redraws."
                ),
                ChallengeAnswer(
                    code: "@Binding private var count = 0",
                    isCorrect: false,
                    note: "A binding points at state someone else owns; it cannot create its own starting value."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which declaration lets a star view edit the parent's rating?",
            preview: {
                AnyView(
                    HStack(spacing: 8) {
                        ForEach(1...5, id: \.self) { index in
                            Image(systemName: index <= 4 ? "star.fill" : "star")
                                .font(.title2)
                                .foregroundStyle(.yellow)
                        }
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "@Binding var rating: Int",
                    isCorrect: true,
                    note: "A binding is a two-way link: the child edits the value the parent owns."
                ),
                ChallengeAnswer(
                    code: "@State private var rating = 4",
                    isCorrect: false,
                    note: "The child would own a private copy, so the parent's value would never change."
                ),
                ChallengeAnswer(
                    code: "let rating: Int",
                    isCorrect: false,
                    note: "A constant can be read but never written, so tapping a star would do nothing."
                ),
                ChallengeAnswer(
                    code: "@Environment(\\.dismiss) private var rating",
                    isCorrect: false,
                    note: "That reads the dismiss action from the environment, not a rating."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which ForEach keeps each row's identity stable?",
            preview: {
                AnyView(
                    VStack(spacing: 8) {
                        ForEach(["Layers", "Grids", "Motion"], id: \.self) { item in
                            HStack {
                                Text(item)
                                    .font(.subheadline.weight(.medium))
                                Spacer(minLength: 0)
                            }
                            .padding(12)
                            .background(
                                Color(uiColor: .secondarySystemBackground),
                                in: .rect(cornerRadius: 12)
                            )
                        }
                    }
                    .frame(width: 250)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "ForEach(items, id: \\.self) { item in\n    Row(item)\n}",
                    isCorrect: true,
                    note: "A stable id lets SwiftUI tell which rows moved, changed or disappeared."
                ),
                ChallengeAnswer(
                    code: "ForEach(items.shuffled(), id: \\.self) { item in\n    Row(item)\n}",
                    isCorrect: false,
                    note: "A reshuffled array changes the order, so rows jump around instead of moving."
                ),
                ChallengeAnswer(
                    code: "ForEach(0..<items.count) { index in\n    Row(items[index])\n}",
                    isCorrect: false,
                    note: "Index ranges reorder badly: remove the first item and every row below it gets a new id."
                ),
                ChallengeAnswer(
                    code: "ForEach(0..<3) { index in\n    Row(index)\n}",
                    isCorrect: false,
                    note: "A hard-coded range ignores the array entirely, so the list cannot grow or shrink."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which modifier rebuilds the view with a new identity?",
            preview: {
                AnyView(
                    HStack(spacing: 10) {
                        ForEach(0..<3, id: \.self) { _ in
                            RoundedRectangle(cornerRadius: 12)
                                .fill(.blue.opacity(0.85))
                                .frame(width: 64, height: 84)
                        }
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".id(selectedDay)",
                    isCorrect: true,
                    note: "Changing a view's id makes SwiftUI throw the old view away and build a new one."
                ),
                ChallengeAnswer(
                    code: ".tag(selectedDay)",
                    isCorrect: false,
                    note: "`tag` labels a view for a picker or list selection; it leaves identity alone."
                ),
                ChallengeAnswer(
                    code: ".onChange(of: selectedDay) { }",
                    isCorrect: false,
                    note: "`onChange` runs code when a value changes, but the view keeps its identity."
                ),
                ChallengeAnswer(
                    code: ".transition(.identity)",
                    isCorrect: false,
                    note: "`.identity` is a transition that does nothing — it is not a way to set an id."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which declaration lets this counter own its model?",
            preview: {
                AnyView(
                    VStack(spacing: 10) {
                        Text("3")
                            .font(.system(size: 44, weight: .bold, design: .rounded))
                        HStack(spacing: 16) {
                            Image(systemName: "minus.circle.fill")
                            Image(systemName: "plus.circle.fill")
                        }
                        .font(.title2)
                        .foregroundStyle(.indigo)
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "@StateObject private var model = Model()",
                    isCorrect: true,
                    note: "`@StateObject` creates the object once and keeps it alive as long as the view exists."
                ),
                ChallengeAnswer(
                    code: "@ObservedObject private var model = Model()",
                    isCorrect: false,
                    note: "An observed object is owned elsewhere; creating one here rebuilds it on every redraw."
                ),
                ChallengeAnswer(
                    code: "@State private var model = Model()",
                    isCorrect: false,
                    note: "`@State` is for values. A reference type needs `@StateObject`."
                ),
                ChallengeAnswer(
                    code: "let model = Model()",
                    isCorrect: false,
                    note: "A constant model is never watched, so the view never updates."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which declaration reads a store passed down from above?",
            preview: {
                AnyView(
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(["One", "Two", "Three"], id: \.self) { item in
                            Text(item)
                                .font(.subheadline)
                        }
                    }
                    .frame(width: 150, alignment: .leading)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "@EnvironmentObject var store: Store",
                    isCorrect: true,
                    note: "An environment object is injected once above and read by any view below it."
                ),
                ChallengeAnswer(
                    code: "@StateObject var store = Store()",
                    isCorrect: false,
                    note: "That creates a new store instead of reading the shared one."
                ),
                ChallengeAnswer(
                    code: "@Binding var store: Store",
                    isCorrect: false,
                    note: "A binding links to a value, not to an observable object from the environment."
                ),
                ChallengeAnswer(
                    code: "let store: Store",
                    isCorrect: false,
                    note: "A plain property has to be passed in by hand and is never observed."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which declaration makes this toggle redraw when the model changes?",
            preview: {
                AnyView(
                    HStack {
                        Text("Dark mode")
                            .font(.subheadline)
                        Spacer(minLength: 12)
                        Toggle("", isOn: .constant(true))
                            .labelsHidden()
                    }
                    .frame(width: 220)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "@Observable final class Model {\n    var isOn = false\n}",
                    isCorrect: true,
                    note: "The `@Observable` macro tracks each property a view reads and redraws it on change."
                ),
                ChallengeAnswer(
                    code: "@Published class Model { }",
                    isCorrect: false,
                    note: "`@Published` belongs to a property inside an observable object, not to the class."
                ),
                ChallengeAnswer(
                    code: "@State class Model { }",
                    isCorrect: false,
                    note: "`@State` wraps a value. A class needs the observation macro."
                ),
                ChallengeAnswer(
                    code: "struct Model: ObservableObject { }",
                    isCorrect: false,
                    note: "`ObservableObject` is a protocol for classes; a struct cannot conform."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which modifier runs code each time this view appears?",
            preview: {
                AnyView(
                    VStack(spacing: 6) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 40))
                            .foregroundStyle(.green)
                        Text("Loaded")
                            .font(.headline)
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".onAppear { load() }",
                    isCorrect: true,
                    note: "`onAppear` runs its closure every time the view comes on screen."
                ),
                ChallengeAnswer(
                    code: ".onChange(of: loaded) { }",
                    isCorrect: false,
                    note: "`onChange` needs a value that changes; it does not fire on appearing."
                ),
                ChallengeAnswer(
                    code: ".onTapGesture { load() }",
                    isCorrect: false,
                    note: "That waits for a tap, which may never come."
                ),
                ChallengeAnswer(
                    code: ".onDelete { load() }",
                    isCorrect: false,
                    note: "`onDelete` belongs to list rows and their swipe action."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Which modifier starts async work and cancels it when the view goes away?",
            preview: {
                AnyView(
                    VStack(spacing: 10) {
                        ProgressView()
                        Text("Loading")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".task { await load() }",
                    isCorrect: true,
                    note: "`.task` runs its async work when the view appears and cancels it on disappear."
                ),
                ChallengeAnswer(
                    code: ".onAppear { load() }",
                    isCorrect: false,
                    note: "It starts the work but never cancels it, so it can outlive the view."
                ),
                ChallengeAnswer(
                    code: ".onChange(of: loaded) { _, _ in load() }",
                    isCorrect: false,
                    note: "That fires on a change, not when the view appears."
                ),
                ChallengeAnswer(
                    code: ".onSubmit { load() }",
                    isCorrect: false,
                    note: "`onSubmit` fires when the return key is pressed."
                )
            ]
        )
    ]

    // MARK: - Beyond the basics

    private static let advanced: [ChallengeQuestion] = [
        ChallengeQuestion(
            prompt: "Which type decides where the children go?",
            preview: {
                AnyView(
                    VStack(alignment: .leading, spacing: 6) {
                        ForEach(["One", "Two", "Three"], id: \.self) { tag in
                            Text(tag)
                                .font(.caption.weight(.semibold))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(Theme.accent.opacity(0.12), in: .capsule)
                        }
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "struct FlowLayout: Layout { }",
                    isCorrect: true,
                    note: "A `Layout` receives the subviews and returns each child's position inside the bounds."
                ),
                ChallengeAnswer(
                    code: "struct FlowLayout: View { }",
                    isCorrect: false,
                    note: "A plain view draws itself; it cannot place other views for you."
                ),
                ChallengeAnswer(
                    code: "struct FlowLayout: Shape { }",
                    isCorrect: false,
                    note: "A shape knows how to draw a path, not how to arrange its children."
                ),
                ChallengeAnswer(
                    code: "struct FlowLayout: ViewModifier { }",
                    isCorrect: false,
                    note: "A modifier wraps a single view; it does not lay out a list of subviews."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "What does this declaration give the two views?",
            preview: {
                AnyView(
                    Text("Tap me")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 22)
                        .padding(.vertical, 12)
                        .background(Theme.accent, in: .capsule)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "@Namespace private var namespace",
                    isCorrect: true,
                    note: "A namespace is the shared space two views need for `matchedGeometryEffect` to morph between them."
                ),
                ChallengeAnswer(
                    code: "@State private var namespace = false",
                    isCorrect: false,
                    note: "`@State` holds a value; it cannot identify a matched geometry pair."
                ),
                ChallengeAnswer(
                    code: "@Environment(\\.namespace) private var namespace",
                    isCorrect: false,
                    note: "There is no namespace environment value to read."
                ),
                ChallengeAnswer(
                    code: "let namespace = UUID()",
                    isCorrect: false,
                    note: "A constant id changes nothing when the view moves; the geometry pair needs a namespace."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "This summary stays small however large the system text is set. Which modifier caps it?",
            preview: {
                AnyView(
                    VStack(spacing: 4) {
                        Text("Weekly summary")
                            .font(.headline)
                        Text("12 lessons learned this week")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .dynamicTypeSize(.xSmall)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".dynamicTypeSize(.xSmall)",
                    isCorrect: true,
                    note: "It caps how large dynamic type may grow for the views inside, so the layout keeps its shape."
                ),
                ChallengeAnswer(
                    code: ".font(.caption)",
                    isCorrect: false,
                    note: "A text style still scales with the reader's setting; it does not put a ceiling on it."
                ),
                ChallengeAnswer(
                    code: ".minimumScaleFactor(0.5)",
                    isCorrect: false,
                    note: "That shrinks text to fit a narrow width, not in response to the accessibility setting."
                ),
                ChallengeAnswer(
                    code: ".environment(\\.sizeCategory, .small)",
                    isCorrect: false,
                    note: "`sizeCategory` is the UIKit name; SwiftUI 4 and later use `dynamicTypeSize`."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "The picture is given a wide frame but should stay square inside it. Which modifier does that?",
            preview: {
                AnyView(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.indigo.opacity(0.2))
                        .frame(width: 160, height: 64)
                        .overlay {
                            Image(systemName: "photo")
                                .foregroundStyle(.indigo)
                        }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".aspectRatio(1, contentMode: .fit)",
                    isCorrect: true,
                    note: "`aspectRatio` keeps the width-to-height ratio, and `.fit` leaves the spare width empty."
                ),
                ChallengeAnswer(
                    code: ".frame(width: 160, height: 64)",
                    isCorrect: false,
                    note: "That is the wide frame itself — it is what makes the picture non-square."
                ),
                ChallengeAnswer(
                    code: ".scaleEffect(1)",
                    isCorrect: false,
                    note: "Scaling by one changes nothing at all."
                ),
                ChallengeAnswer(
                    code: ".clipped()",
                    isCorrect: false,
                    note: "Clipping cuts off the overflow; it does not reshape the view into a square."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Space is short here. One label keeps its full text while the other truncates. Which snippet does it?",
            preview: {
                AnyView(
                    HStack(spacing: 6) {
                        Text("SwiftUI")
                            .font(.system(size: 16, weight: .semibold))
                            .lineLimit(1)
                            .layoutPriority(1)
                        Text("A long caption that squeezes")
                            .font(.system(size: 16))
                            .lineLimit(1)
                    }
                    .frame(width: 150)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "Text(\"SwiftUI\")\n    .lineLimit(1)\n    .layoutPriority(1)",
                    isCorrect: true,
                    note: "`layoutPriority` tells the stack who gets the space when there is not enough for everyone."
                ),
                ChallengeAnswer(
                    code: "Text(\"SwiftUI\")\n    .lineLimit(1)",
                    isCorrect: false,
                    note: "Both labels share the shortfall equally, so both get truncated."
                ),
                ChallengeAnswer(
                    code: "Text(\"SwiftUI\")\n    .fixedSize()",
                    isCorrect: false,
                    note: "`fixedSize` ignores the offer entirely and can push the other label off the edge."
                ),
                ChallengeAnswer(
                    code: "Text(\"SwiftUI\")\n    .minimumScaleFactor(0.5)",
                    isCorrect: false,
                    note: "That shrinks the text within its own box rather than winning space from its neighbour."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "One card on this light screen is drawn in dark colours. Which modifier does that?",
            preview: {
                AnyView(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.black)
                        .frame(width: 160, height: 80)
                        .overlay {
                            Text("Dark card")
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".colorScheme(.dark)",
                    isCorrect: true,
                    note: "`colorScheme` switches the environment for that subtree, so semantic colours resolve dark."
                ),
                ChallengeAnswer(
                    code: ".foregroundStyle(.white)",
                    isCorrect: false,
                    note: "That only colours the text white; the surrounding surfaces stay light."
                ),
                ChallengeAnswer(
                    code: ".preferredColorScheme(.dark)",
                    isCorrect: false,
                    note: "`preferredColorScheme` is applied at the window level and flips the whole app."
                ),
                ChallengeAnswer(
                    code: ".background(.black)",
                    isCorrect: false,
                    note: "A black background is paint, not a colour scheme — its text would still pick light-mode colours."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "This card holds the text's shape while it loads, with no words showing. Which modifier does that?",
            preview: {
                AnyView(
                    VStack(alignment: .leading, spacing: 6) {
                        Text("SwiftUI Visual Guide")
                            .font(.headline)
                        Text("Placeholders hold the space while content loads.")
                            .font(.caption)
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".redacted(reason: .placeholder)",
                    isCorrect: true,
                    note: "`redacted` swaps the content for shapes of the same size, so the layout never jumps."
                ),
                ChallengeAnswer(
                    code: ".opacity(0.3)",
                    isCorrect: false,
                    note: "Faded text still reads; the words are visible, just faint."
                ),
                ChallengeAnswer(
                    code: ".hidden()",
                    isCorrect: false,
                    note: "Hidden removes the drawing entirely, so the card shows nothing at all."
                ),
                ChallengeAnswer(
                    code: ".blur(radius: 6)",
                    isCorrect: false,
                    note: "A blur smears the words rather than replacing them with placeholder blocks."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "The two circles overlap at 60% opacity and read as two shapes. Which snippet makes them fade as one?",
            preview: {
                AnyView(
                    ZStack {
                        Circle()
                            .fill(.indigo.opacity(0.6))
                            .frame(width: 80, height: 80)
                        Circle()
                            .fill(.pink.opacity(0.6))
                            .frame(width: 80, height: 80)
                            .offset(x: 26)
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "ZStack { ... }\n    .compositingGroup()",
                    isCorrect: true,
                    note: "`compositingGroup` flattens the stack first, so one opacity applies to the pair as a whole."
                ),
                ChallengeAnswer(
                    code: "ZStack { ... }\n    .opacity(0.6)",
                    isCorrect: false,
                    note: "Applied to the stack alone it still fades each child separately, so the overlap shows."
                ),
                ChallengeAnswer(
                    code: "ZStack { ... }\n    .blur(radius: 6)",
                    isCorrect: false,
                    note: "That softens the edges; it does not join the two shapes into one layer."
                ),
                ChallengeAnswer(
                    code: "ZStack { ... }\n    .clipped()",
                    isCorrect: false,
                    note: "Clipping trims the bounds and leaves the double overlap just as it was."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "The pink square should sit in front of the blue one. Which snippet raises it?",
            preview: {
                AnyView(
                    ZStack {
                        RoundedRectangle(cornerRadius: 14).fill(.pink).frame(width: 64, height: 64).offset(x: -18)
                        RoundedRectangle(cornerRadius: 14).fill(.indigo).frame(width: 64, height: 64).offset(x: 18)
                    }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "RoundedRectangle(cornerRadius: 14)\n    .fill(.pink)\n    .zIndex(1)",
                    isCorrect: true,
                    note: "`zIndex` decides who is drawn on top among siblings in the same stack."
                ),
                ChallengeAnswer(
                    code: "RoundedRectangle(cornerRadius: 14)\n    .fill(.pink)\n    .offset(x: -18)",
                    isCorrect: false,
                    note: "Moving it sideways does not change which sibling is painted last."
                ),
                ChallengeAnswer(
                    code: "RoundedRectangle(cornerRadius: 14)\n    .fill(.pink)\n    .scaleEffect(1.4)",
                    isCorrect: false,
                    note: "A bigger square still sits behind the one drawn after it."
                ),
                ChallengeAnswer(
                    code: "RoundedRectangle(cornerRadius: 14)\n    .fill(.pink)\n    .shadow(radius: 6)",
                    isCorrect: false,
                    note: "A shadow draws behind the view; it does not lift it above its neighbours."
                )
            ]
        )
    ]

    // MARK: - Navigation & lists

    private static let navigation: [ChallengeQuestion] = [
        ChallengeQuestion(
            prompt: "A back button and a title appear above this list. Which wrapper supplies them?",
            preview: {
                AnyView(
                    NavigationStack {
                        List {
                            Text("Pears")
                            Text("Plums")
                        }
                        .listStyle(.insetGrouped)
                        .navigationTitle("Fruit")
                        .navigationBarTitleDisplayMode(.inline)
                    }
                    .frame(height: 150)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "NavigationStack { List { } }",
                    isCorrect: true,
                    note: "`NavigationStack` gives the bar, the title and the back button; `List` only draws the rows."
                ),
                ChallengeAnswer(
                    code: "List { }",
                    isCorrect: false,
                    note: "A bare list has no navigation bar and no back button."
                ),
                ChallengeAnswer(
                    code: "ScrollView { List { } }",
                    isCorrect: false,
                    note: "Scrolling adds no bar. Navigation needs a `NavigationStack`."
                ),
                ChallengeAnswer(
                    code: "VStack { Text(\"Fruit\"); List { } }",
                    isCorrect: false,
                    note: "A `Text` above the list is not the system title, and nothing pops back."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Tapping a row opens the screen named by the value. Which pairing does that?",
            preview: {
                AnyView(
                    NavigationStack {
                        List {
                            NavigationLink("Open", value: "Detail")
                        }
                        .navigationDestination(for: String.self) { name in
                            Text(name).font(.headline)
                        }
                        .navigationBarTitleDisplayMode(.inline)
                    }
                    .frame(height: 140)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "NavigationLink(value: name)\n    .navigationDestination(for: String.self) { }",
                    isCorrect: true,
                    note: "The link pushes a value and `navigationDestination` maps that value to a screen."
                ),
                ChallengeAnswer(
                    code: "NavigationLink(\"Open\") { Text(name) }",
                    isCorrect: false,
                    note: "That is the inline form: it carries no value and needs no destination mapping."
                ),
                ChallengeAnswer(
                    code: "Button(\"Open\") { }\n    .sheet(isPresented: $showing) { }",
                    isCorrect: false,
                    note: "A sheet rises over the screen instead of pushing it onto the stack."
                ),
                ChallengeAnswer(
                    code: "Text(name)\n    .navigationDestination(for: String.self) { }",
                    isCorrect: false,
                    note: "A destination alone pushes nothing — there is no link to trigger it."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "The screen below rises over the current one and rests half way. Which modifier does that?",
            preview: {
                AnyView(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Theme.accent.opacity(0.18))
                        .frame(width: 210, height: 90)
                        .overlay {
                            Text("Half-height panel")
                                .font(.subheadline)
                        }
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".sheet(isPresented: $showing) { }\n    .presentationDetents([.medium])",
                    isCorrect: true,
                    note: "A sheet presents over the screen, and `presentationDetents` sets its resting heights."
                ),
                ChallengeAnswer(
                    code: ".fullScreenCover(isPresented: $showing) { }",
                    isCorrect: false,
                    note: "A full-screen cover hides everything; it cannot rest half way."
                ),
                ChallengeAnswer(
                    code: ".navigationDestination(for: Sheet.self) { }",
                    isCorrect: false,
                    note: "That pushes a screen into the navigation stack rather than presenting one."
                ),
                ChallengeAnswer(
                    code: ".overlay { Panel() }",
                    isCorrect: false,
                    note: "An overlay is drawn inside the current screen; it cannot be swiped away."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "These rows are grouped under a header inside a table. Which container is it?",
            preview: {
                AnyView(
                    List {
                        Section("Fruit") {
                            Text("Pears")
                            Text("Plums")
                        }
                        Section("Done") {
                            Text("Bread")
                        }
                    }
                    .listStyle(.insetGrouped)
                    .frame(height: 180)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: "List { Section(\"Fruit\") { } }",
                    isCorrect: true,
                    note: "`List` draws the rows and `Section` groups them under a header and footer."
                ),
                ChallengeAnswer(
                    code: "ScrollView { VStack { Text(\"Fruit\") } }",
                    isCorrect: false,
                    note: "A stack draws plain views with no row separators, headers or selection."
                ),
                ChallengeAnswer(
                    code: "Form { VStack { } }",
                    isCorrect: false,
                    note: "A `Form` is a list tuned for input; the grouped table here is a plain `List`."
                ),
                ChallengeAnswer(
                    code: "Grid { GridRow { } }",
                    isCorrect: false,
                    note: "A `Grid` lines up columns; it does not scroll or group sections."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Each screen in this stack shows a small, centred title in the bar. Which pair does that?",
            preview: {
                AnyView(
                    NavigationStack {
                        List {
                            Label("Inbox", systemImage: "tray")
                            Label("Sent", systemImage: "paperplane")
                        }
                        .navigationTitle("Mail")
                        .navigationBarTitleDisplayMode(.inline)
                    }
                    .frame(height: 140)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".navigationTitle(\"Mail\")\n    .navigationBarTitleDisplayMode(.inline)",
                    isCorrect: true,
                    note: "`navigationTitle` names the screen and `.inline` draws it small and centred in the bar."
                ),
                ChallengeAnswer(
                    code: ".navigationTitle(\"Mail\")",
                    isCorrect: false,
                    note: "That names the screen but keeps the large title, which scrolls away as you read."
                ),
                ChallengeAnswer(
                    code: "Text(\"Mail\")\n    .font(.headline)",
                    isCorrect: false,
                    note: "A text view inside the list is a row, not the system title in the bar."
                ),
                ChallengeAnswer(
                    code: ".navigationBarTitleDisplayMode(.large)",
                    isCorrect: false,
                    note: "`.large` makes the title big and left-aligned, not small and centred."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "A Done button sits at the top trailing corner of this screen's bar. Which snippet puts it there?",
            preview: {
                AnyView(
                    NavigationStack {
                        Text("Edit your profile")
                            .padding()
                            .navigationTitle("Profile")
                            .toolbar {
                                ToolbarItem(placement: .topBarTrailing) {
                                    Button("Done") { }
                                }
                            }
                    }
                    .frame(height: 140)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".toolbar {\n    ToolbarItem(placement: .topBarTrailing) {\n        Button(\"Done\") { }\n    }\n}",
                    isCorrect: true,
                    note: "A `ToolbarItem` with `.topBarTrailing` anchors the button to that corner of the bar."
                ),
                ChallengeAnswer(
                    code: ".overlay(alignment: .topTrailing) {\n    Button(\"Done\") { }\n}",
                    isCorrect: false,
                    note: "An overlay floats over the content, not in the navigation bar, so it scrolls away with it."
                ),
                ChallengeAnswer(
                    code: "HStack {\n    Spacer()\n    Button(\"Done\") { }\n}",
                    isCorrect: false,
                    note: "A stack draws the button in the content; the bar does not know it exists."
                ),
                ChallengeAnswer(
                    code: ".toolbar {\n    Button(\"Done\") { }\n}",
                    isCorrect: false,
                    note: "It compiles, but without a placement SwiftUI chooses the spot; it is not pinned trailing."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "A search field sits under the title and filters this list. Which modifier adds it?",
            preview: {
                AnyView(
                    NavigationStack {
                        List {
                            Text("Apples")
                            Text("Pears")
                        }
                        .navigationTitle("Fruit")
                        .searchable(text: .constant("pea"))
                    }
                    .frame(height: 160)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".searchable(text: $query)",
                    isCorrect: true,
                    note: "`searchable` puts the system search field in the navigation bar and binds its text."
                ),
                ChallengeAnswer(
                    code: "TextField(\"Search\", text: $query)",
                    isCorrect: false,
                    note: "A text field in the content scrolls away and never filters the list for you."
                ),
                ChallengeAnswer(
                    code: ".refreshable { await load() }",
                    isCorrect: false,
                    note: "`refreshable` adds pull-to-refresh, not a search field."
                ),
                ChallengeAnswer(
                    code: ".toolbar { TextField(\"Search\", text: $query) }",
                    isCorrect: false,
                    note: "A bare view in a toolbar is not the search field, and it gets no results behaviour."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "Pressing return in this field should add the item above it. Which modifier handles return?",
            preview: {
                AnyView(
                    VStack(spacing: 10) {
                        HStack(spacing: 6) {
                            Text("Milk")
                                .font(.caption)

                            Image(systemName: "plus.circle.fill")
                                .foregroundStyle(.teal)
                        }

                        TextField("Add an item", text: .constant(""))
                            .textFieldStyle(.roundedBorder)
                    }
                    .frame(width: 190)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".onSubmit { add() }",
                    isCorrect: true,
                    note: "`onSubmit` fires when the return key is pressed in a text field it is attached to."
                ),
                ChallengeAnswer(
                    code: ".onTapGesture { add() }",
                    isCorrect: false,
                    note: "That fires on a tap anywhere on the field, not on return."
                ),
                ChallengeAnswer(
                    code: ".onChange(of: text) { _, _ in add() }",
                    isCorrect: false,
                    note: "That fires on every keystroke, so it would add a row per letter."
                ),
                ChallengeAnswer(
                    code: ".task { add() }",
                    isCorrect: false,
                    note: "`task` runs once when the view appears, whatever the keyboard does."
                )
            ]
        ),
        ChallengeQuestion(
            prompt: "The rows below are grouped with rounded corners and indented from the edges. Which style draws that?",
            preview: {
                AnyView(
                    List {
                        Text("Pears")
                        Text("Plums")
                    }
                    .listStyle(.insetGrouped)
                    .frame(height: 120)
                )
            },
            answers: [
                ChallengeAnswer(
                    code: ".listStyle(.insetGrouped)",
                    isCorrect: true,
                    note: "`.insetGrouped` pulls the rows into a rounded card with a margin at each side."
                ),
                ChallengeAnswer(
                    code: ".listStyle(.plain)",
                    isCorrect: false,
                    note: "`.plain` runs the rows edge to edge with no grouping and square corners."
                ),
                ChallengeAnswer(
                    code: ".listStyle(.sidebar)",
                    isCorrect: false,
                    note: "`.sidebar` is tuned for the iPad's side column, not for a card of rows."
                ),
                ChallengeAnswer(
                    code: ".padding(12)\n    .background(.thinMaterial)",
                    isCorrect: false,
                    note: "Padding and a material wrap the list; they do not restyle the rows themselves."
                )
            ]
        )
    ]
}
