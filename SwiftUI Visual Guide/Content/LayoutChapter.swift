//
//  LayoutChapter.swift
//  SwiftUI Visual Guide
//

import SwiftUI

enum LayoutChapter {
    static let chapter = Chapter(
        id: "layout",
        title: "Layout",
        subtitle: "Deciding how much space a view gets, and where it sits.",
        symbol: "rectangle.3.group",
        tint: Color(red: 0.05, green: 0.55, blue: 0.55),
        lessons: [
            frameLesson,
            gridLesson,
            scrollLesson,
            overlayLesson
        ]
    )

    // MARK: - Frames

    private static func frameAlignment(_ index: Int) -> Alignment {
        switch index {
        case 1: return .top
        case 2: return .bottom
        case 3: return .leading
        case 4: return .trailing
        case 5: return .topLeading
        case 6: return .bottomTrailing
        default: return .center
        }
    }

    private static func frameAlignmentCode(_ index: Int) -> String {
        switch index {
        case 1: return ".top"
        case 2: return ".bottom"
        case 3: return ".leading"
        case 4: return ".trailing"
        case 5: return ".topLeading"
        case 6: return ".bottomTrailing"
        default: return ".center"
        }
    }

    static let frameLesson = Lesson(
        id: "layout.frame",
        title: "Frames",
        subtitle: "Ask a view to be a particular size, or to fill the space.",
        bullets: [
            "`.frame(width:height:)` fixes a size in points.",
            "`.frame(maxWidth: .infinity)` instead lets the view grow to fill its parent.",
            "`.frame(width:height:alignment:)` decides where a smaller view sits inside the bigger frame.",
            "The alignment only moves the content inside the frame — the box itself stays where the layout put it."
        ],
        tip: "A frame does not stretch the content — it wraps it. The tint here is on the frame's background, so it fills the whole box.",
        params: [
            .slider("Width", \DemoValues.padding, 60...300, 1),
            .slider("Height", \DemoValues.radius, 40...180, 1),
            .choice(
                "Alignment",
                \DemoValues.choice,
                ["Centre", "Top", "Bottom", "Leading", "Trailing", "Top leading", "Bottom trailing"]
            )
        ],
        initial: DemoValues(radius: 110, padding: 210),
        code: { v in
            """
            Text("SwiftUI")
                .frame(width: \(Fmt.num(v.padding)), height: \(Fmt.num(v.radius)), alignment: \(frameAlignmentCode(v.choice)))
                .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 16))
            """
        },
        demo: { v in
            AnyView(
                Text("SwiftUI")
                    .font(.headline)
                    .frame(
                        width: v.padding,
                        height: v.radius,
                        alignment: frameAlignment(v.choice)
                    )
                    .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 16))
                    .overlay {
                        RoundedRectangle(cornerRadius: 16)
                            .strokeBorder(.indigo.opacity(0.3), style: StrokeStyle(lineWidth: 1, dash: [5, 4]))
                    }
                    .animation(.snappy, value: v.choice)
            )
        }
    )

    // MARK: - Grids

    static let gridLesson = Lesson(
        id: "layout.grid",
        title: "LazyVGrid",
        subtitle: "Columns that wrap into rows automatically.",
        bullets: [
            "`GridItem(.flexible())` describes one column. Repeat it once per column you want.",
            "The grid only builds the cells it needs, so it stays fast with long content.",
            "Change the column count and every row reflows instantly."
        ],
        tip: "`.adaptive(minimum:)` makes the number of columns follow the available width instead — great for galleries.",
        params: [
            .stepper("Columns", \DemoValues.count, 1...4),
            .slider("Spacing", \DemoValues.spacing, 0...24, 1)
        ],
        initial: DemoValues(spacing: 8, count: 3),
        code: { v in
            """
            LazyVGrid(
                columns: Array(repeating: GridItem(.flexible(), spacing: \(Fmt.num(v.spacing))), count: \(v.count)),
                spacing: \(Fmt.num(v.spacing))
            ) {
                ForEach(0..<9) { index in
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.teal.opacity(0.85))
                        .frame(height: 52)
                }
            }
            """
        },
        demo: { v in
            AnyView(GridDemo(columns: v.count, spacing: v.spacing))
        }
    )

    // MARK: - ScrollView

    static let scrollLesson = Lesson(
        id: "layout.scroll",
        title: "ScrollView",
        subtitle: "Content that runs off the edge and slides under your finger.",
        bullets: [
            "`ScrollView(.horizontal)` scrolls sideways. The default axis is vertical.",
            "A ScrollView is greedy: give its content a size and let it overflow.",
            "`showsIndicators: false` hides the scroll bar for a cleaner look."
        ],
        tip: "Inside a horizontal ScrollView, an HStack lays the cards out and `.padding(.horizontal)` gives them an edge margin.",
        params: [
            .slider("Card spacing", \DemoValues.spacing, 4...40, 1)
        ],
        initial: DemoValues(spacing: 14),
        code: { v in
            """
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: \(Fmt.num(v.spacing))) {
                    ForEach(0..<6) { index in
                        RoundedRectangle(cornerRadius: 18)
                            .fill(.teal.opacity(0.85))
                            .frame(width: 110, height: 140)
                    }
                }
                .padding(.horizontal, 20)
            }
            """
        },
        demo: { v in
            AnyView(
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: v.spacing) {
                        ForEach(0..<6, id: \.self) { index in
                            TintCard(index: index)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 6)
                }
            )
        }
    )

    // MARK: - Overlay & background

    static let overlayLesson = Lesson(
        id: "layout.overlay",
        title: "Overlay & Background",
        subtitle: "Layers that follow another view's size automatically.",
        bullets: [
            "`.background` draws behind a view, `.overlay` draws in front of it.",
            "Both take the size of the view they modify, so a badge always lands on the corner.",
            "`.overlay(alignment: .bottomTrailing)` pins the extra layer to a corner."
        ],
        tip: "These are ZStacks that inherit a size. Prefer them over wrapping everything in a ZStack with a fixed frame.",
        params: [
            .slider("Avatar size", \DemoValues.radius, 100...180, 1)
        ],
        initial: DemoValues(radius: 130),
        code: { v in
            """
            Circle()
                .fill(.indigo)
                .frame(width: \(Fmt.num(v.radius)), height: \(Fmt.num(v.radius)))
                .overlay(alignment: .bottomTrailing) {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 38))
                        .foregroundStyle(.white, .green)
                }
                .background {
                    Circle()
                        .fill(.indigo.opacity(0.12))
                        .padding(-18)
                }
            """
        },
        demo: { v in
            AnyView(
                Circle()
                    .fill(.indigo)
                    .frame(width: v.radius, height: v.radius)
                    .overlay(alignment: .bottomTrailing) {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 38))
                            .foregroundStyle(.white, .green)
                    }
                    .background {
                        Circle()
                            .fill(.indigo.opacity(0.12))
                            .padding(-18)
                    }
                    .padding(24)
            )
        }
    )
}
