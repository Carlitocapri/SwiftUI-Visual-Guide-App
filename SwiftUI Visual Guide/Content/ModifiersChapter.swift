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

    static let shapeLesson = Lesson(
        id: "modifiers.shape",
        title: "Shapes & Corners",
        subtitle: "Circles, rectangles and every corner radius between.",
        bullets: [
            "`RoundedRectangle(cornerRadius:)` is a shape you `fill`, `stroke` or use as a clip.",
            "`.clipShape(.rect(cornerRadius:))` rounds off any view, not just a rectangle.",
            "`.fill()` paints the inside; the shape stays a layout citizen with its own frame."
        ],
        tip: "`.rect(cornerRadius:)` and `.capsule` are shapes too — any view can be clipped to them.",
        params: [
            .slider("Corner radius", \DemoValues.radius, 0...60, 1)
        ],
        initial: DemoValues(radius: 24),
        code: { v in
            """
            RoundedRectangle(cornerRadius: \(Fmt.num(v.radius)))
                .fill(.indigo)
                .frame(width: 220, height: 140)
            """
        },
        demo: { v in
            AnyView(
                RoundedRectangle(cornerRadius: v.radius)
                    .fill(.indigo)
                    .frame(width: 220, height: 140)
                    .overlay {
                        Image(systemName: "swift")
                            .font(.system(size: 44, weight: .semibold))
                            .foregroundStyle(.white.opacity(0.9))
                    }
            )
        }
    )

    // MARK: - Shadows

    static let shadowLesson = Lesson(
        id: "modifiers.shadow",
        title: "Shadows",
        subtitle: "Lift a view off the page with a soft, wide glow.",
        bullets: [
            "`.shadow(color:radius:x:y:)` draws a blurred copy of the view's silhouette behind it.",
            "A large radius with low opacity reads as depth. A small radius with high opacity reads as an outline.",
            "Push the shadow down with a positive `y` so the light appears to come from above."
        ],
        tip: "Shadows follow the shape of the view's alpha, so a rounded card casts a rounded shadow for free.",
        params: [
            .slider("Radius", \DemoValues.shadow, 0...30, 1)
        ],
        initial: DemoValues(shadow: 14),
        code: { v in
            """
            RoundedRectangle(cornerRadius: 22)
                .fill(Color(uiColor: .systemBackground))
                .frame(width: 220, height: 130)
                .shadow(color: .black.opacity(0.18), radius: \(Fmt.num(v.shadow)), y: 12)
            """
        },
        demo: { v in
            AnyView(
                RoundedRectangle(cornerRadius: 22)
                    .fill(Color(uiColor: .systemBackground))
                    .frame(width: 220, height: 130)
                    .overlay {
                        Text("shadow")
                            .font(.headline)
                            .foregroundStyle(.secondary)
                    }
                    .shadow(color: .black.opacity(0.18), radius: v.shadow, y: 12)
                    .padding(.vertical, 20)
            )
        }
    )

    // MARK: - Strokes

    static let strokeLesson = Lesson(
        id: "modifiers.stroke",
        title: "Strokes & Borders",
        subtitle: "Draw the outline instead of filling the shape.",
        bullets: [
            "`.strokeBorder()` draws the line inside the shape's bounds; `.stroke()` straddles the edge.",
            "Use `lineWidth` for thickness — thin for a hairline, thick for a bold ring.",
            "Combine a light fill with a stronger border to get the classic outlined card."
        ],
        tip: "`.strokeBorder` needs a shape, not any view. For a view, use `.overlay { shape.strokeBorder(...) }`.",
        params: [
            .slider("Line width", \DemoValues.lineWidth, 1...16, 1),
            .slider("Corner radius", \DemoValues.radius, 0...44, 1)
        ],
        initial: DemoValues(radius: 20, lineWidth: 3),
        code: { v in
            """
            RoundedRectangle(cornerRadius: \(Fmt.num(v.radius)))
                .strokeBorder(.indigo, lineWidth: \(Fmt.num(v.lineWidth)))
                .frame(width: 220, height: 130)
            """
        },
        demo: { v in
            AnyView(
                RoundedRectangle(cornerRadius: v.radius)
                    .strokeBorder(.indigo, lineWidth: v.lineWidth)
                    .background(.indigo.opacity(0.07), in: .rect(cornerRadius: v.radius))
                    .frame(width: 220, height: 130)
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
