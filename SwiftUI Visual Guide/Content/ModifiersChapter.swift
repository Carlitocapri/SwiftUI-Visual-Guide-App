//
//  ModifiersChapter.swift
//  SwiftUI Visual Guide
//

import SwiftUI

enum ModifiersChapter {
    static let chapter = Chapter(
        id: "modifiers",
        title: "Modifiers",
        subtitle: "One line each, and a view completely changes character.",
        symbol: "paintbrush.pointed",
        tint: Color(red: 0.85, green: 0.30, blue: 0.50),
        lessons: [
            shapeLesson,
            shadowLesson,
            strokeLesson,
            opacityLesson
        ]
    )

    // MARK: - Shapes

    /// A five-pointed star, drawn by hand to show that any `Shape` is just a path.
    struct StarShape: Shape {
        var points = 5
        var innerRatio: CGFloat = 0.45

        func path(in rect: CGRect) -> Path {
            var path = Path()
            let outer = min(rect.width, rect.height) / 2
            let inner = outer * innerRatio
            let centre = CGPoint(x: rect.midX, y: rect.midY)

            for step in 0..<(points * 2) {
                let radius = step.isMultiple(of: 2) ? outer : inner
                let angle = -CGFloat.pi / 2 + CGFloat(step) * .pi / CGFloat(points)
                let point = CGPoint(
                    x: centre.x + cos(angle) * radius,
                    y: centre.y + sin(angle) * radius
                )

                if step == 0 {
                    path.move(to: point)
                } else {
                    path.addLine(to: point)
                }
            }

            path.closeSubpath()
            return path
        }
    }

    /// The shapes the lesson cycles through, in menu order.
    private static let shapeNames = [
        "Rectangle", "Rounded", "Circle", "Capsule", "Ellipse", "Uneven", "Star"
    ]

    private static func shapeCodeName(_ index: Int, radius: Double) -> String {
        switch index {
        case 2: return "Circle()"
        case 3: return "Capsule()"
        case 4: return "Ellipse()"
        case 5:
            return "UnevenRoundedRectangle(topLeadingRadius: 48, bottomLeadingRadius: 4, bottomTrailingRadius: 48, topTrailingRadius: 4)"
        case 6: return "StarShape()"
        case 0: return "Rectangle()"
        default: return "RoundedRectangle(cornerRadius: \\(Fmt.num(radius)))"
        }
    }

    private static func shapeCode(_ v: DemoValues) -> String {
        let name = shapeCodeName(v.choice, radius: v.radius)
        return """
        \(name)
            .fill(.indigo)
            .frame(width: 220, height: 140)
        """
    }

    /// Draws the chosen shape, so the menu shows what each one actually looks like.
    private static func shapeView(_ v: DemoValues) -> AnyView {
        let shape: AnyShape

        switch v.choice {
        case 2:
            shape = AnyShape(Circle())
        case 3:
            shape = AnyShape(Capsule())
        case 4:
            shape = AnyShape(Ellipse())
        case 5:
            shape = AnyShape(
                UnevenRoundedRectangle(
                    topLeadingRadius: 48,
                    bottomLeadingRadius: 4,
                    bottomTrailingRadius: 48,
                    topTrailingRadius: 4
                )
            )
        case 6:
            shape = AnyShape(StarShape())
        case 0:
            shape = AnyShape(Rectangle())
        default:
            shape = AnyShape(RoundedRectangle(cornerRadius: v.radius))
        }

        return AnyView(
            shape
                .fill(.indigo)
                .frame(width: 220, height: 140)
                .overlay {
                    Image(systemName: "swift")
                        .font(.system(size: 44, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.9))
                }
        )
    }

    static let shapeLesson = Lesson(
        id: "modifiers.shape",
        title: "Shapes & Corners",
        subtitle: "Seven shapes, one way to fill them, and every corner radius between.",
        bullets: [
            "`Rectangle()` and `Circle()` take all the space they are offered — give them a `frame` to size them.",
            "`RoundedRectangle(cornerRadius:)` rounds its corners; the slider shows how the same shape changes from square to pill.",
            "`Capsule()` is a rectangle whose corners are exactly half its height — the pill behind most buttons.",
            "`Ellipse()` is a circle squashed to the frame, so it fills a wide box where a `Circle` would leave gaps.",
            "`UnevenRoundedRectangle` rounds each corner by its own amount, which is how chat bubbles and shaped cards are made.",
            "`StarShape` is a custom `Shape` drawn with a `Path` — any shape you can describe in a path can be filled and clipped like these.",
            "Every one of them is filled with `.fill()`, traced with `.stroke` or `.strokeBorder`, or used to cut another view with `.clipShape()`."
        ],
        tip: "`.rect(cornerRadius:)` and `.capsule` are shorthand shapes too — any view can be clipped to them, not just a shape.",
        params: [
            .choice("Shape", \DemoValues.choice, shapeNames),
            .slider("Corner radius", \DemoValues.radius, 0...60, 1)
        ],
        initial: DemoValues(radius: 24, choice: 1),
        code: { v in
            shapeCode(v)
        },
        demo: { v in
            shapeView(v)
        }
    )

    // MARK: - Shadows

    private static let shadowPlacements = ["Below", "Above", "Right", "Left", "Around"]
    private static let shadowHues = ["Grey", "Indigo", "Pink", "Teal", "Orange"]

    private static func shadowOffset(_ index: Int) -> (x: Double, y: Double) {
        switch index {
        case 1: return (0, -12)
        case 2: return (12, 0)
        case 3: return (-12, 0)
        case 4: return (0, 0)
        default: return (0, 12)
        }
    }

    private static func shadowColor(_ index: Int) -> Color {
        switch index {
        case 1: return .indigo
        case 2: return .pink
        case 3: return .teal
        case 4: return .orange
        default: return .black
        }
    }

    private static func shadowColorCode(_ index: Int) -> String {
        switch index {
        case 1: return ".indigo"
        case 2: return ".pink"
        case 3: return ".teal"
        case 4: return ".orange"
        default: return ".black"
        }
    }

    static let shadowLesson = Lesson(
        id: "modifiers.shadow",
        title: "Shadows",
        subtitle: "Lift a view off the page, in any direction and any tint.",
        bullets: [
            "`.shadow(color:radius:x:y:)` draws a blurred copy of the view's silhouette behind it.",
            "`x` and `y` decide which way the light falls: a positive `y` puts the shadow below, a positive `x` puts it to the right.",
            "`radius` is how far the blur spreads — a wide, soft shadow reads as height; a tight one reads as an outline.",
            "The colour sets the mood: grey for realism, a tint for a glow that matches the card.",
            "It works on any view, text included — the switch puts a shadow behind the word inside the card."
        ],
        tip: "Shadows follow the shape of the view's alpha, so a rounded card casts a rounded shadow for free.",
        params: [
            .choice("Placement", \DemoValues.choice, shadowPlacements),
            .choice("Hue", \DemoValues.shadowHue, shadowHues),
            .toggle("Shadow on the word", \DemoValues.isOn)
        ],
        initial: DemoValues(isOn: false, choice: 0, shadowHue: 0),
        code: { v in
            let offset = shadowOffset(v.choice)
            let spread = v.choice == 4 ? 20 : 14
            let wordShadow = v.isOn
                ? "\n                .shadow(color: \(shadowColorCode(v.shadowHue)).opacity(0.5), radius: 6, x: 0, y: 3)"
                : ""

            return """
            RoundedRectangle(cornerRadius: 22)
                .fill(Color(uiColor: .systemBackground))
                .frame(width: 220, height: 130)
                .overlay {
                    Text("shadow")
                        .font(.headline)
                        .foregroundStyle(.secondary)\(wordShadow)
                }
                .shadow(
                    color: \(shadowColorCode(v.shadowHue)).opacity(0.30),
                    radius: \(spread),
                    x: \(Fmt.num(offset.x)),
                    y: \(Fmt.num(offset.y))
                )
            """
        },
        demo: { v in
            let offset = shadowOffset(v.choice)
            let spread = v.choice == 4 ? 20.0 : 14.0

            return AnyView(
                RoundedRectangle(cornerRadius: 22)
                    .fill(Color(uiColor: .systemBackground))
                    .frame(width: 220, height: 130)
                    .overlay {
                        Text("shadow")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                            .shadow(
                                color: shadowColor(v.shadowHue).opacity(v.isOn ? 0.5 : 0),
                                radius: v.isOn ? 6 : 0,
                                x: 0,
                                y: v.isOn ? 3 : 0
                            )
                    }
                    .shadow(
                        color: shadowColor(v.shadowHue).opacity(0.30),
                        radius: spread,
                        x: offset.x,
                        y: offset.y
                    )
                    .padding(.vertical, 20)
                    .animation(.snappy, value: v.choice)
                    .animation(.snappy, value: v.shadowHue)
                    .animation(.snappy, value: v.isOn)
            )
        }
    )

    // MARK: - Strokes

    private static let strokeShapes = ["Rounded", "Capsule", "Circle", "Rectangle"]
    private static let outlineStyles = ["StrokeBorder", "Stroke", "Fill"]
    private static let strokeColors = ["Indigo", "Pink", "Teal", "Orange", "Green", "Grey"]
    private static let strokeLines = ["Solid", "Dashed", "Dotted"]

    private static func strokeColor(_ index: Int) -> Color {
        switch index {
        case 1: return .pink
        case 2: return .teal
        case 3: return .orange
        case 4: return .green
        case 5: return .gray
        default: return .indigo
        }
    }

    private static func strokeColorCode(_ index: Int) -> String {
        switch index {
        case 1: return ".pink"
        case 2: return ".teal"
        case 3: return ".orange"
        case 4: return ".green"
        case 5: return ".gray"
        default: return ".indigo"
        }
    }

    private static func strokeShapeName(_ v: DemoValues) -> String {
        switch v.choice {
        case 1: return "Capsule()"
        case 2: return "Circle()"
        case 3: return "Rectangle()"
        default: return "RoundedRectangle(cornerRadius: \(Fmt.num(v.radius)))"
        }
    }

    /// The frame the traced shape draws in; a circle keeps its sides equal.
    private static func strokeSize(_ v: DemoValues) -> CGSize {
        v.choice == 2 ? CGSize(width: 130, height: 130) : CGSize(width: 220, height: 130)
    }

    private static func strokeFrameCode(_ v: DemoValues) -> String {
        let size = strokeSize(v)
        return ".frame(width: \(Fmt.num(size.width)), height: \(Fmt.num(size.height)))"
    }

    /// The gaps in the line, or nothing at all when it is solid.
    private static func strokeDash(_ index: Int) -> [CGFloat]? {
        switch index {
        case 1: return [8, 5]
        case 2: return [1.5, 4]
        default: return nil
        }
    }

    private static func strokeStyle(_ v: DemoValues) -> StrokeStyle {
        StrokeStyle(
            lineWidth: v.lineWidth,
            lineCap: .round,
            dash: strokeDash(v.lineStyle) ?? []
        )
    }

    /// The stroke's second argument: a plain width, or a whole style when dashed.
    private static func strokeArguments(_ v: DemoValues) -> String {
        guard let dash = strokeDash(v.lineStyle) else {
            return "lineWidth: \(Fmt.num(v.lineWidth))"
        }

        let list = dash.map { Fmt.num($0) }.joined(separator: ", ")
        return "style: StrokeStyle(lineWidth: \(Fmt.num(v.lineWidth)), lineCap: .round, dash: [\(list)])"
    }

    /// The traced shape, so the menu can swap the path without touching the line.
    private static func strokeView(_ v: DemoValues) -> AnyView {
        switch v.choice {
        case 1:
            return tracedShape(Capsule(), v)
        case 2:
            return tracedShape(Circle(), v)
        case 3:
            return tracedShape(Rectangle(), v)
        default:
            return tracedShape(RoundedRectangle(cornerRadius: v.radius), v)
        }
    }

    /// Fill, outline, or the card that is both — all from the same settings.
    private static func tracedShape<S: InsettableShape>(_ shape: S, _ v: DemoValues) -> AnyView {
        let colour = strokeColor(v.tintIndex)
        let style = strokeStyle(v)
        let size = strokeSize(v)

        if v.borderStyle == 2 {
            return AnyView(
                shape
                    .fill(colour)
                    .frame(width: size.width, height: size.height)
            )
        }

        if v.borderStyle == 1 {
            return AnyView(
                shape
                    .stroke(colour, style: style)
                    .frame(width: size.width, height: size.height)
            )
        }

        if v.isOn {
            return AnyView(
                ZStack {
                    shape
                        .fill(colour.opacity(0.14))
                        .frame(width: size.width, height: size.height)

                    shape
                        .strokeBorder(colour, style: style)
                        .frame(width: size.width, height: size.height)
                }
            )
        }

        return AnyView(
            shape
                .strokeBorder(colour, style: style)
                .frame(width: size.width, height: size.height)
        )
    }

    private static func strokeCode(_ v: DemoValues) -> String {
        let name = strokeShapeName(v)
        let colour = strokeColorCode(v.tintIndex)
        let frame = strokeFrameCode(v)

        switch v.borderStyle {
        case 2:
            return """
            \(name)
                .fill(\(colour))
                \(frame)
            """
        case 1:
            return """
            \(name)
                .stroke(\(colour), \(strokeArguments(v)))
                \(frame)
            """
        default:
            guard v.isOn else {
                return """
                \(name)
                    .strokeBorder(\(colour), \(strokeArguments(v)))
                    \(frame)
                """
            }

            return """
            \(name)
                .fill(\(colour).opacity(0.14))
                \(frame)
                .overlay {
                    \(name)
                        .strokeBorder(\(colour), \(strokeArguments(v)))
                }
            """
        }
    }

    static let strokeLesson = Lesson(
        id: "modifiers.stroke",
        title: "Strokes & Borders",
        subtitle: "Trace a shape instead of filling it, then make the line your own.",
        bullets: [
            "`.strokeBorder()` keeps the whole line inside the shape's bounds; `.stroke()` centres it on the edge, so the outer half is hidden.",
            "`.fill()` behind the outline makes the classic card — a light fill under a stronger border is what reads as depth.",
            "`StrokeStyle` carries the `lineWidth`, the `lineCap` and a `dash` list, which turns a solid line into a dashed or a dotted one.",
            "The Shape menu keeps every line setting and swaps only the path it traces — a capsule, a circle or a rectangle.",
            "The Outline menu switches between the border, the edge and a plain fill, so you can see what each one does to the same shape."
        ],
        tip: "`strokeBorder` needs a shape, not any view. For a view, wrap it: `.overlay { RoundedRectangle(cornerRadius: 20).strokeBorder(.indigo, lineWidth: 2) }`.",
        params: [
            .menu("Shape", \DemoValues.choice, strokeShapes),
            .menu("Outline", \DemoValues.borderStyle, outlineStyles),
            .menu("Colour", \DemoValues.tintIndex, strokeColors),
            .menu("Line", \DemoValues.lineStyle, strokeLines),
            .slider("Line width", \DemoValues.lineWidth, 1...16, 1),
            .slider("Corner radius", \DemoValues.radius, 0...60, 1),
            .toggle("Fill behind the border", \DemoValues.isOn)
        ],
        visibleParams: { v in
            var controls: [ParamSpec] = [
                .menu("Shape", \DemoValues.choice, strokeShapes)
            ]

            if v.choice == 0 {
                controls.append(.slider("Corner radius", \DemoValues.radius, 0...60, 1))
            }

            controls.append(.menu("Outline", \DemoValues.borderStyle, outlineStyles))
            controls.append(.menu("Colour", \DemoValues.tintIndex, strokeColors))

            if v.borderStyle != 2 {
                controls.append(.menu("Line", \DemoValues.lineStyle, strokeLines))
                controls.append(.slider("Line width", \DemoValues.lineWidth, 1...16, 1))
            }

            if v.borderStyle == 0 {
                controls.append(.toggle("Fill behind the border", \DemoValues.isOn))
            }

            return controls
        },
        initial: DemoValues(
            radius: 24,
            lineWidth: 3,
            isOn: true,
            choice: 0,
            tintIndex: 0,
            borderStyle: 0,
            lineStyle: 0
        ),
        code: { v in
            strokeCode(v)
        },
        demo: { v in
            AnyView(
                strokeView(v)
                    .padding(.vertical, 12)
                    .animation(.snappy, value: v)
            )
        }
    )

    // MARK: - Opacity

    static let opacityLesson = Lesson(
        id: "modifiers.opacity",
        title: "Opacity",
        subtitle: "Make a view see-through without moving it.",
        bullets: [
            "`.opacity()` takes 0 (invisible) to 1 (solid) and affects the whole view, children included.",
            "Overlapping translucent shapes mix their colours where they cross.",
            "`.blendMode(.multiply)` gives a more painterly mix than plain opacity."
        ],
        tip: "Prefer `.opacity` for whole-view fading and `.foregroundStyle(.secondary)` for text that should just recede.",
        params: [
            .slider("Opacity", \DemoValues.opacity, 0...1, 0.05)
        ],
        initial: DemoValues(opacity: 0.55),
        code: { v in
            """
            ZStack {
                Circle().fill(.pink)
                    .frame(width: 120, height: 120)
                    .offset(x: -40)

                Circle().fill(.indigo)
                    .frame(width: 120, height: 120)
                    .offset(x: 40)
                    .opacity(\(Fmt.num(v.opacity)))
            }
            """
        },
        demo: { v in
            AnyView(
                ZStack {
                    Circle()
                        .fill(.pink)
                        .frame(width: 120, height: 120)
                        .offset(x: -40)

                    Circle()
                        .fill(.indigo)
                        .frame(width: 120, height: 120)
                        .offset(x: 40)
                        .opacity(v.opacity)
                }
            )
        }
    )
}


#Preview("Hand-drawn shapes") {
    VStack(spacing: 20) {
        ModifiersChapter.StarShape()
            .fill(.indigo)
            .frame(width: 160, height: 160)

        ModifiersChapter.StarShape(points: 8, innerRatio: 0.7)
            .stroke(.pink, lineWidth: 3)
            .frame(width: 160, height: 160)
    }
    .padding()
    .previewStores()
}
