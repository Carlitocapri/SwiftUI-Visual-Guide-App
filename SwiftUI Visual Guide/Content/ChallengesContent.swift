//
//  ChallengesContent.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// Four practice questions per chapter: a live preview, a question,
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
        default: return []
        }
    }

    // MARK: - Foundations

    private static let foundations: [ChallengeQuestion] = [
        ChallengeQuestion(
            prompt: "Which code builds this view?",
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
            prompt: "Which control is this?",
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
        )
    ]

    // MARK: - Motion

    private static let motion: [ChallengeQuestion] = [
        ChallengeQuestion(
            prompt: "Which line animates the width change as `wide` flips?",
            preview: {
                AnyView(
                    RoundedRectangle(cornerRadius: 24)
                        .fill(.purple)
                        .frame(width: 220, height: 110)
                )
            },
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
            prompt: "Which animation bounces past its target?",
            preview: {
                AnyView(
                    Circle()
                        .fill(.pink)
                        .frame(width: 76, height: 76)
                )
            },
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
            prompt: "Which transition scales the view out and fades it at once?",
            preview: {
                AnyView(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(.purple)
                        .frame(width: 200, height: 106)
                )
            },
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
            prompt: "Which snippet animates the change that inserts the view?",
            preview: {
                AnyView(
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(.purple.opacity(0.85))
                            .frame(width: 180, height: 100)
                    }
                )
            },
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
        )
    ]
}
