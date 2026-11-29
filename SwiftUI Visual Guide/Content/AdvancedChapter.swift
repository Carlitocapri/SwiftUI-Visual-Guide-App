//
//  AdvancedChapter.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import Charts

// MARK: - A flow layout

/// Wraps its children onto as many rows as they need.
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) -> CGSize {
        let width = proposal.width ?? 260
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(ProposedViewSize(width: width, height: nil))

            if x + size.width > width, x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }

            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }

        return CGSize(width: width, height: y + rowHeight)
    }

    func placeSubviews(
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) {
        var x = bounds.minX
        var y = bounds.minY
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(ProposedViewSize(width: bounds.width, height: nil))

            if x + size.width > bounds.maxX, x > bounds.minX {
                x = bounds.minX
                y += rowHeight + spacing
                rowHeight = 0
            }

            subview.place(
                at: CGPoint(x: x, y: y),
                proposal: ProposedViewSize(width: size.width, height: size.height)
            )

            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}

// MARK: - A measured card

private struct HeightKey: PreferenceKey {
    static var defaultValue: CGFloat { 0 }

    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = max(value, nextValue())
    }
}

struct MeasuredCard: View {
    @State private var height: CGFloat = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("SwiftUI lays this card out on its own, then reports the height it used.")
                .font(.subheadline)
                .fixedSize(horizontal: false, vertical: true)

            Text("Measured: \(Int(height)) pt")
                .font(.caption.weight(.semibold))
                .foregroundStyle(Theme.accent)
        }
        .padding(16)
        .background(Theme.accent.opacity(0.10), in: .rect(cornerRadius: 16))
        .background {
            GeometryReader { proxy in
                Color.clear.preference(key: HeightKey.self, value: proxy.size.height)
            }
        }
        .onPreferenceChange(HeightKey.self) { height = $0 }
        .frame(width: 250)
    }
}

// MARK: - A ring drawn with Canvas

struct CanvasRings: View {
    var count: Int

    var body: some View {
        Canvas { context, size in
            let center = CGPoint(x: size.width / 2, y: size.height / 2)
            let rings = max(count, 1)

            for index in 0..<rings {
                let radius = size.width / 2 * (1 - CGFloat(index) / CGFloat(rings + 1))
                let rect = CGRect(
                    x: center.x - radius,
                    y: center.y - radius,
                    width: radius * 2,
                    height: radius * 2
                )
                let path = Path(ellipseIn: rect)

                context.stroke(
                    path,
                    with: .color(
                        Color(
                            hue: Double(index) / Double(rings),
                            saturation: 0.7,
                            brightness: 0.95
                        )
                    ),
                    lineWidth: 3
                )
            }
        }
        .frame(width: 210, height: 210)
    }
}

// MARK: - A matched geometry card

struct MatchedCard: View {
    @State private var isExpanded = false
    @Namespace private var namespace

    var body: some View {
        ZStack {
            if isExpanded {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Theme.accent.gradient)
                    .matchedGeometryEffect(id: "card", in: namespace)
                    .overlay {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Matched geometry")
                                .font(.headline.bold())
                                .foregroundStyle(.white)

                            Text("One view morphs into another as the state changes.")
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.85))
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(16)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .frame(width: 240, height: 130)
            } else {
                Text("Tap me")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(width: 130, height: 46)
                    .background(Theme.accent, in: .capsule)
                    .matchedGeometryEffect(id: "card", in: namespace)
            }
        }
        .onTapGesture {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                isExpanded.toggle()
            }
        }
    }
}

enum AdvancedChapter {
    static let chapter = Chapter(
        id: "advanced",
        title: "Beyond the basics",
        subtitle: "Layout, preferences, canvas and the views that make a screen feel alive.",
        symbol: "square.3.stack.3d.up",
        tint: Color(red: 0.18, green: 0.62, blue: 0.78),
        lessons: [
            layoutLesson,
            preferencesLesson,
            canvasLesson,
            matchedLesson,
            gaugeLesson,
            shareLesson,
            accessibilityLesson,
            chartLesson
        ]
    )

    private static let tags = [
        "VStack", "HStack", "Layout", "Canvas", "Gestures",
        "Animation", "Preferences", "Matched geometry"
    ]

    // MARK: - Custom layout

    static let layoutLesson = Lesson(
        id: "advanced.layout",
        title: "Custom Layout",
        subtitle: "Write the layout once, then let any content flow through it.",
        bullets: [
            "A type that conforms to `Layout` receives the proposed size and the list of subviews, and decides where each one goes.",
            "`sizeThatFits` answers how big the container wants to be; `placeSubviews` hands each child a position.",
            "The same layout works for chips, tags and photo grids — the children never change."
        ],
        tip: "Measure each subview with `subview.sizeThatFits` before placing it, or the children overlap.",
        params: [
            .slider("Spacing", \DemoValues.spacing, 4...20, 1)
        ],
        initial: DemoValues(spacing: 8),
        code: { v in
            """
            struct FlowLayout: Layout {
                var spacing: CGFloat = \(Fmt.num(v.spacing))

                func sizeThatFits(proposal: ProposedViewSize,
                                   subviews: Subviews,
                                   cache: inout ()) -> CGSize {
                    // wrap each child onto the next row when it does not fit
                }

                func placeSubviews(in bounds: CGRect,
                                   proposal: ProposedViewSize,
                                   subviews: Subviews,
                                   cache: inout ()) {
                    // hand every child a position inside `bounds`
                }
            }

            FlowLayout(spacing: \(Fmt.num(v.spacing))) {
                ForEach(tags, id: \\.self) { tag in
                    Text(tag)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .background(.indigo.opacity(0.12), in: .capsule)
                }
            }
            .frame(width: 260)
            """
        },
        demo: { v in
            AnyView(
                FlowLayout(spacing: v.spacing) {
                    ForEach(tags, id: \.self) { tag in
                        Text(tag)
                            .font(.caption.weight(.semibold))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 7)
                            .background(Theme.accent.opacity(0.12), in: .capsule)
                    }
                }
                .frame(width: 260)
                .padding(12)
            )
        }
    )

    // MARK: - Preferences

    static let preferencesLesson = Lesson(
        id: "advanced.preferences",
        title: "PreferenceKey",
        subtitle: "Let children report a value back up to their parent.",
        bullets: [
            "A `PreferenceKey` describes a value that flows up the view tree — the reverse of the environment.",
            "`GeometryReader` can publish a height with `.preference(key:value:)`, and the parent reads it.",
            "`.onPreferenceChange` fires when that combined value changes, which is how a screen learns how big its content is."
        ],
        tip: "Reduce with `max` or `+` to combine what several children report; the parent sees one value.",
        params: [],
        initial: DemoValues(),
        code: { _ in
            """
            struct HeightKey: PreferenceKey {
                static var defaultValue: CGFloat { 0 }
                static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
                    value = max(value, nextValue())
                }
            }

            content
                .background {
                    GeometryReader { proxy in
                        Color.clear.preference(key: HeightKey.self, value: proxy.size.height)
                    }
                }
                .onPreferenceChange(HeightKey.self) { height = $0 }
            """
        },
        demo: { _ in
            AnyView(MeasuredCard())
        }
    )

    // MARK: - Canvas

    static let canvasLesson = Lesson(
        id: "advanced.canvas",
        title: "Canvas",
        subtitle: "Draw with paths and a context, without a view for every shape.",
        bullets: [
            "`Canvas` gives you a `GraphicsContext` and the size it was offered, then you stroke or fill paths.",
            "It is the right tool for hundreds of shapes: one draw call instead of a view tree.",
            "The drawing is real SwiftUI — you can put a Canvas in a ZStack with any other view."
        ],
        tip: "Use `context.stroke(path, with: .color(…), lineWidth:)` for an outline and `.fill` for a solid shape.",
        params: [
            .stepper("Rings", \DemoValues.count, 1...8)
        ],
        initial: DemoValues(count: 5),
        code: { v in
            """
            Canvas { context, size in
                for index in 0..<\(v.count) {
                    let radius = size.width / 2 * (1 - CGFloat(index) / CGFloat(\(v.count) + 1))
                    let rect = CGRect(
                        x: size.width / 2 - radius,
                        y: size.height / 2 - radius,
                        width: radius * 2,
                        height: radius * 2
                    )

                    context.stroke(
                        Path(ellipseIn: rect),
                        with: .color(Color(hue: Double(index) / Double(\(v.count)), saturation: 0.7, brightness: 0.95)),
                        lineWidth: 3
                    )
                }
            }
            .frame(width: 210, height: 210)
            """
        },
        demo: { v in
            AnyView(CanvasRings(count: v.count))
        }
    )

    // MARK: - Matched geometry

    static let matchedLesson = Lesson(
        id: "advanced.matched",
        title: "matchedGeometryEffect",
        subtitle: "Morph one view into another with a shared identity.",
        bullets: [
            "Give two views the same id in the same `@Namespace`, and SwiftUI animates between their frames.",
            "Only one of them should be on screen at a time — an if/else is the usual pattern.",
            "It is how a thumbnail grows into a full card without any manual frame maths."
        ],
        tip: "Wrap the state change in `withAnimation`, or the two views simply swap.",
        params: [],
        initial: DemoValues(),
        code: { _ in
            """
            @Namespace private var namespace

            ZStack {
                if isExpanded {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Theme.accent.gradient)
                        .matchedGeometryEffect(id: "card", in: namespace)
                        .frame(width: 240, height: 130)
                } else {
                    Text("Tap me")
                        .padding()
                        .background(Theme.accent, in: .capsule)
                        .matchedGeometryEffect(id: "card", in: namespace)
                }
            }
            .onTapGesture {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                    isExpanded.toggle()
                }
            }
            """
        },
        demo: { _ in
            AnyView(MatchedCard())
        }
    )

    // MARK: - Gauge

    static let gaugeLesson = Lesson(
        id: "advanced.gauge",
        title: "Gauge",
        subtitle: "A dial for a value inside a range.",
        bullets: [
            "`Gauge(value:in:)` takes a number and the range it lives in, plus an optional label.",
            "`.gaugeStyle` picks the look: a circular capacity dial, an accessory ring, a bar.",
            "The tint follows `.tint()`, so one gauge can read as warning or success."
        ],
        tip: "Use `.accessoryCircularCapacity` for a compact dial inside a list row.",
        params: [
            .slider("Level", \DemoValues.opacity, 0...1, 0.01)
        ],
        initial: DemoValues(opacity: 0.65),
        code: { v in
            """
            Gauge(value: \(Fmt.num(v.opacity)), in: 0...1) {
                Text("Level")
            }
            .gaugeStyle(.accessoryCircularCapacity)
            .tint(.indigo)
            .frame(width: 180)
            """
        },
        demo: { v in
            AnyView(
                Gauge(value: v.opacity, in: 0...1) {
                    Text("Level")
                        .font(.caption)
                }
                .gaugeStyle(.accessoryCircularCapacity)
                .tint(.indigo)
                .frame(width: 180)
            )
        }
    )

    // MARK: - Share & pick

    static let shareLesson = Lesson(
        id: "advanced.share",
        title: "ShareLink & ColorPicker",
        subtitle: "Two controls that come built in, with no UIKit behind them.",
        bullets: [
            "`ShareLink(item:)` presents the system share sheet for whatever you hand it.",
            "`ColorPicker` binds a `Color` and opens the system picker when tapped.",
            "Both look native in every context because they are native."
        ],
        tip: "A `ShareLink` can carry a URL, a string or any `Transferable` value.",
        params: [
            .text("Message", \DemoValues.text)
        ],
        initial: DemoValues(text: "Made with SwiftUI"),
        code: { v in
            """
            ShareLink(item: "\(v.text)") {
                Label("Share", systemImage: "square.and.arrow.up")
            }

            ColorPicker("Accent", selection: $accent)
                .labelsHidden()
            """
        },
        demo: { v in
            AnyView(
                VStack(spacing: 14) {
                    ShareLink(item: v.text) {
                        Label("Share", systemImage: "square.and.arrow.up")
                            .font(.headline)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(Theme.accent)

                    HStack(spacing: 10) {
                        Text(v.text)
                            .font(.subheadline)

                        ColorPicker("Accent", selection: .constant(Color.indigo))
                            .labelsHidden()
                    }
                }
            )
        }
    )

    // MARK: - Accessibility

    struct AccessibilityDemo: View {
        var body: some View {
            VStack(spacing: 14) {
                HStack(spacing: 10) {
                    Image(systemName: "heart.fill")
                        .font(.title2)
                        .foregroundStyle(.pink)
                        .accessibilityLabel("Favourite")
                        .accessibilityHint("Adds it to your saved items")

                    Text("A labelled icon")
                        .font(.subheadline)
                }

                HStack(spacing: 10) {
                    Image(systemName: "star.fill")
                        .font(.title2)
                        .foregroundStyle(.yellow)

                    Text("An icon with no label")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }

    static let accessibilityLesson = Lesson(
        id: "advanced.accessibility",
        title: "Accessibility",
        subtitle: "An icon with no label is a mystery to VoiceOver — give it words.",
        bullets: [
            "`.accessibilityLabel()` is what VoiceOver reads. Every icon-only control needs one.",
            "`.accessibilityHint()` adds the sentence about what happens; `.accessibilityValue()` reports a control's value.",
            "`.accessibilityHidden(true)` removes decoration, and `.dynamicTypeSize()` keeps layouts usable at large text sizes."
        ],
        tip: "Turn VoiceOver on and swipe through your own screen: if an element says only \"button\", it needs a label.",
        code: { _ in
            """
            Image(systemName: "heart.fill")
                .accessibilityLabel("Favourite")
                .accessibilityHint("Adds it to your saved items")
            """
        },
        demo: { _ in
            AnyView(AccessibilityDemo())
        }
    )

    // MARK: - Charts

    struct ChartDemo: View {
        private let week = [("Mon", 3), ("Tue", 5), ("Wed", 2), ("Thu", 6), ("Fri", 4)]

        var body: some View {
            Chart {
                ForEach(Array(week.enumerated()), id: \.offset) { pair in
                    BarMark(
                        x: .value("Day", pair.element.0),
                        y: .value("Lessons", pair.element.1)
                    )
                    .foregroundStyle(Theme.accent)
                    .cornerRadius(4)
                }
            }
            .frame(height: 170)
            .padding(.horizontal, 20)
        }
    }

    static let chartLesson = Lesson(
        id: "advanced.charts",
        title: "Swift Charts",
        subtitle: "Declare the marks and get a full, interactive chart.",
        bullets: [
            "`Chart { }` takes marks: `BarMark`, `LineMark`, `PointMark`, `AreaMark`.",
            "Values are wrapped with `.value(\"Label\", value)` so the axes are named for you.",
            "`.foregroundStyle()` colours a mark, and charts animate when the data changes."
        ],
        tip: "Prefer `.chartXAxis`, `.chartYAxis` and `.chartLegend` over drawing your own labels.",
        code: { _ in
            """
            Chart {
                BarMark(
                    x: .value("Day", "Mon"),
                    y: .value("Lessons", 3)
                )
            }
            """
        },
        demo: { _ in
            AnyView(ChartDemo())
        }
    )
}


#Preview("Advanced demos") {
    ScrollView {
        VStack(spacing: 24) {
            MeasuredCard()
            CanvasRings(count: 9)
            MatchedCard()
            AdvancedChapter.AccessibilityDemo()
            AdvancedChapter.ChartDemo()
        }
        .padding(20)
    }
    .previewStores()
}
