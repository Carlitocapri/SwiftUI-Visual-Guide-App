//
//  FoundationsChapter.swift
//  SwiftUI Visual Guide
//

import SwiftUI

enum FoundationsChapter {
    static let chapter = Chapter(
        id: "foundations",
        title: "Foundations",
        subtitle: "The handful of views every SwiftUI screen is built from.",
        symbol: "square.grid.2x2",
        tint: Color(red: 0.38, green: 0.34, blue: 0.95),
        lessons: [
            textLesson,
            symbolsLesson,
            stackLesson,
            zStackLesson,
            paddingLesson
        ]
    )

    // MARK: - Text

    static let textLesson = Lesson(
        id: "foundations.text",
        title: "Text & Fonts",
        subtitle: "Draw words, then control exactly how they look.",
        bullets: [
            "`Text` is the simplest view: hand it a string and it draws it.",
            "Everything you chain after the dot is a modifier — `.font()` picks the typeface, `.foregroundStyle()` the colour.",
            "`.system(size:weight:design:)` gives full control. Try `.rounded` for a softer look."
        ],
        tip: "Text wraps on its own. Add `.multilineTextAlignment(.center)` to centre each line.",
        params: [
            .text("Message", \DemoValues.text),
            .slider("Font size", \DemoValues.fontSize, 14...40, 1)
        ],
        initial: DemoValues(text: "Hello, SwiftUI"),
        code: { v in
            """
            Text("\(v.text)")
                .font(.system(size: \(Fmt.num(v.fontSize)), weight: .semibold, design: .rounded))
                .multilineTextAlignment(.center)
            """
        },
        demo: { v in
            AnyView(
                Text(v.text)
                    .font(.system(size: v.fontSize, weight: .semibold, design: .rounded))
                    .multilineTextAlignment(.center)
                    .padding(24)
            )
        }
    )

    // MARK: - SF Symbols

    static let symbolsLesson = Lesson(
        id: "foundations.symbols",
        title: "SF Symbols",
        subtitle: "Thousands of free icons that scale and tint like text.",
        bullets: [
            "`Image(systemName:)` takes the name of an SF Symbol. The SF Symbols app lists every one on your Mac.",
            "Symbols are glyphs, so `.font()` sizes them and `.foregroundStyle()` colours them.",
            "`.symbolRenderingMode(.hierarchical)` inks the layers of a multi-tone symbol at different strengths."
        ],
        tip: "Tap Browse to search every SF Symbol this device has — thousands of them — or type a name such as sparkles, heart.fill or camera.macro.",
        params: [
            .text("Symbol name", \DemoValues.text),
            .slider("Hue", \DemoValues.hue, 0...1, 0.01),
            .slider("Size", \DemoValues.fontSize, 28...96, 1)
        ],
        initial: DemoValues(fontSize: 72, hue: 0.62, text: "sparkles"),
        code: { v in
            """
            Image(systemName: "\(v.text)")
                .font(.system(size: \(Fmt.num(v.fontSize))))
                .foregroundStyle(Color(hue: \(Fmt.num(v.hue)), saturation: 0.7, brightness: 0.95))
                .symbolRenderingMode(.hierarchical)
            """
        },
        demo: { v in
            AnyView(
                Image(systemName: v.text)
                    .font(.system(size: v.fontSize))
                    .foregroundStyle(Color(hue: v.hue, saturation: 0.7, brightness: 0.95))
                    .symbolRenderingMode(.hierarchical)
                    .frame(width: 240, height: 150)
            )
        }
    )

    // MARK: - Stacks

    static let stackLesson = Lesson(
        id: "foundations.stacks",
        title: "VStack & HStack",
        subtitle: "Stacks arrange views vertically or horizontally.",
        bullets: [
            "A stack takes the spacing between its children and lays them out in order.",
            "Swap the container and the same children rearrange — that is the whole idea.",
            "`VStack(spacing: 0)` packs them tight; a bigger number adds air."
        ],
        tip: "Use `.frame(maxWidth: .infinity, alignment: .leading)` on a stack's children when you want them to stretch.",
        params: [
            .toggle("Lay out horizontally", \DemoValues.isOn),
            .slider("Spacing", \DemoValues.spacing, 0...40, 1)
        ],
        initial: DemoValues(spacing: 12, isOn: false),
        code: { v in
            let container = v.isOn ? "HStack" : "VStack"
            return """
            \(container)(spacing: \(Fmt.num(v.spacing))) {
                ForEach(0..<3) { index in
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.indigo)
                        .frame(width: 56, height: 56)
                }
            }
            """
        },
        demo: { v in
            AnyView(StackDemo(horizontal: v.isOn, spacing: v.spacing))
        }
    )

    // MARK: - ZStack

    static let zStackLesson = Lesson(
        id: "foundations.zstack",
        title: "ZStack",
        subtitle: "Pile views on top of each other, back to front.",
        bullets: [
            "ZStack layers its children along the z axis: the first view you list sits furthest back.",
            "It is the everyday tool for badges, avatars and text over a shape.",
            "The stack is only as big as its biggest child, so give shapes a frame."
        ],
        tip: "`.overlay` and `.background` are ZStacks that follow another view's size — try them in Layout.",
        params: [
            .slider("Circle size", \DemoValues.radius, 120...240, 1),
            .slider("Text size", \DemoValues.fontSize, 16...44, 1)
        ],
        initial: DemoValues(radius: 180, fontSize: 30),
        code: { v in
            """
            ZStack {
                Circle()
                    .fill(.indigo.opacity(0.18))
                    .frame(width: \(Fmt.num(v.radius)), height: \(Fmt.num(v.radius)))

                Text("SwiftUI")
                    .font(.system(size: \(Fmt.num(v.fontSize)), weight: .bold, design: .rounded))
            }
            """
        },
        demo: { v in
            AnyView(
                ZStack {
                    Circle()
                        .fill(.indigo.opacity(0.18))
                        .frame(width: v.radius, height: v.radius)

                    Circle()
                        .fill(.indigo.opacity(0.14))
                        .frame(width: v.radius * 0.62, height: v.radius * 0.62)

                    Text("SwiftUI")
                        .font(.system(size: v.fontSize, weight: .bold, design: .rounded))
                }
            )
        }
    )

    // MARK: - Padding

    static let paddingLesson = Lesson(
        id: "foundations.padding",
        title: "Padding & Background",
        subtitle: "Give a view breathing room, then paint behind it.",
        bullets: [
            "`.padding(20)` reserves 20 points of space on every side, inside the view's own frame.",
            "Order matters: padding before `.background` puts the colour around the padding, not inside it.",
            "A `Spacer` pushes views apart inside a stack by eating all the free space."
        ],
        tip: "Use `.padding(.horizontal, 40)` to add air on one axis only.",
        params: [
            .slider("Padding", \DemoValues.padding, 0...48, 1)
        ],
        initial: DemoValues(padding: 20),
        code: { v in
            """
            Text("SwiftUI")
                .font(.title3.weight(.semibold))
                .padding(\(Fmt.num(v.padding)))
                .background(.indigo.opacity(0.14), in: .rect(cornerRadius: 16))
            """
        },
        demo: { v in
            AnyView(
                Text("SwiftUI")
                    .font(.title3.weight(.semibold))
                    .padding(v.padding)
                    .background(.indigo.opacity(0.14), in: .rect(cornerRadius: 16))
                    .overlay {
                        RoundedRectangle(cornerRadius: 16)
                            .strokeBorder(.indigo.opacity(0.35), lineWidth: 1)
                    }
            )
        }
    )
}
