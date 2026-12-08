//
//  ModifierLibrary.swift
//  SwiftUI Visual Guide
//

import SwiftUI

private func demoText(
    _ text: String,
    size: CGFloat = 20,
    weight: Font.Weight = .semibold,
    design: Font.Design = .rounded
) -> Text {
    Text(text).font(.system(size: size, weight: weight, design: design))
}

private func demoBlock(_ color: Color, side: CGFloat = 56) -> some View {
    RoundedRectangle(cornerRadius: 14)
        .fill(color)
        .frame(width: side, height: side)
}

/// A shape held at one ratio inside a dashed frame of the space it is offered,
/// so a fitted shape and a filled one can be told apart.
private func aspectDemo(ratio: Double, filling: Bool = false) -> some View {
    ZStack {
        RoundedRectangle(cornerRadius: 12)
            .strokeBorder(.indigo.opacity(0.4), style: StrokeStyle(lineWidth: 1.5, dash: [5, 4]))
            .frame(width: 220, height: 130)

        RoundedRectangle(cornerRadius: 12)
            .fill(.indigo)
            .aspectRatio(ratio, contentMode: filling ? .fill : .fit)
            .frame(width: 220, height: 130)
            .clipShape(.rect(cornerRadius: 12))
    }
    .frame(height: 170)
}

/// How wide the row in the layout-priority demo is, so the three cards have to
/// compete for the space and the winner's face is worth watching.
private let layoutPriorityWidth: CGFloat = 170

/// One of the three cards in the layout-priority row.
private func layoutPill(_ title: String, filled: Bool) -> some View {
    Text(title)
        .font(.caption.weight(.semibold))
        .lineLimit(1)
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .frame(maxHeight: .infinity)
        .foregroundStyle(filled ? Color.white : Color.primary)
        .background(filled ? Theme.accent : Color.indigo.opacity(0.18), in: .rect(cornerRadius: 10))
}

/// Three cards in a dashed frame that is too narrow for all of them, with the
/// chosen one given first claim on the space and the other two squeezed.
private func layoutPriorityDemo(_ winner: Int) -> some View {
    ZStack {
        RoundedRectangle(cornerRadius: 12)
            .strokeBorder(.indigo.opacity(0.4), style: StrokeStyle(lineWidth: 1.5, dash: [5, 4]))
            .frame(width: layoutPriorityWidth, height: 46)

        HStack(spacing: 8) {
            layoutPill("Learn", filled: winner == 1)
                .layoutPriority(winner == 1 ? 1 : 0)
            layoutPill("Practice", filled: winner == 2)
                .layoutPriority(winner == 2 ? 1 : 0)
            layoutPill("Notes", filled: winner == 3)
                .layoutPriority(winner == 3 ? 1 : 0)
        }
        .frame(width: layoutPriorityWidth, height: 46)
    }
    .frame(height: 170)
}

// MARK: - Width, digits & a pinned bar

/// The four widths as they are written in code, in the order the control lists them.
private let fontWidthChoices = ["compressed", "condensed", "standard", "expanded"]

private func fontWidthOption(_ index: Int) -> Font.Width {
    let values: [Font.Width] = [.compressed, .condensed, .standard, .expanded]
    return values[min(max(index, 0), values.count - 1)]
}

/// A number that changes on a tap, so the jitter `.monospacedDigit()` removes
/// can be seen rather than described.
private struct MonospacedDigitDemo: View {
    let usesFixedWidths: Bool

    @State private var step = 0

    private let samples = ["1,111", "8,888", "4,444", "9,999"]

    var body: some View {
        VStack(spacing: 12) {
            number

            Button("Next number") {
                step = (step + 1) % samples.count
            }
            .buttonStyle(.bordered)
            .controlSize(.small)
            .tint(Theme.accent)
        }
    }

    private var text: Text {
        Text("\(samples[step]) m")
            .font(.system(size: 34, weight: .bold, design: .rounded))
    }

    @ViewBuilder
    private var number: some View {
        if usesFixedWidths {
            text.monospacedDigit()
        } else {
            text
        }
    }
}

/// A scrolling list with a bar pinned to one edge of it, so the rows scroll
/// clear of the bar instead of sliding underneath it.
private func safeAreaInsetDemo(_ edge: Int) -> some View {
    ScrollView {
        VStack(spacing: 8) {
            ForEach(1...8, id: \.self) { index in
                Text("Row \(index)")
                    .font(.callout)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.indigo.opacity(0.10), in: .rect(cornerRadius: 8))
            }
        }
        .padding(.horizontal, 6)
    }
    .frame(width: 240, height: 168)
    .safeAreaInset(edge: edge == 1 ? .top : .bottom, spacing: 0) {
        Text("Saved automatically")
            .font(.caption.weight(.semibold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(Theme.accent)
    }
    .frame(height: 192)
}

/// A mock screen: a strong colour behind the content, a status strip above and a
/// home-indicator strip below. With `.ignoresSafeArea` the colour runs under both
/// strips and fills the whole preview; without it, it stops behind the content.
private func ignoresSafeAreaDemo(_ edges: Int) -> some View {
    let ignoring = edges != 2

    return ZStack {
        if ignoring {
            // Runs under the status and home strips, right to the preview's edge.
            Color.orange
                .ignoresSafeArea(edges: edges == 1 ? .bottom : .all)
        } else {
            // Stays behind the content only: the strips keep the tile's own colour.
            Color.orange
                .padding(.top, 26)
                .padding(.bottom, 22)
        }

        VStack(spacing: 6) {
            Text("Content")
                .font(.headline.weight(.semibold))
                .foregroundStyle(.white)
            Text(ignoring ? "The colour runs to every edge" : "The colour stops at the bars")
                .font(.caption2)
                .foregroundStyle(.white.opacity(0.85))
                .multilineTextAlignment(.center)
                .frame(width: 190)
        }
    }
    .frame(height: 190)
    .clipShape(.rect(cornerRadius: 16))
    .overlay {
        VStack(spacing: 0) {
            strip("9:41")
            Spacer(minLength: 0)
            strip(nil)
        }
        .clipShape(.rect(cornerRadius: 16))
    }
}

/// One of the mock screen's system strips, drawn over whatever is behind it.
private func strip(_ title: String?) -> some View {
    HStack {
        if let title {
            Text(title)
                .font(.caption2.weight(.semibold))
        }
        Spacer(minLength: 0)
        if title != nil {
            Image(systemName: "wifi")
                .font(.caption2)
        }
    }
    .foregroundStyle(.white)
    .padding(.horizontal, 10)
    .frame(height: title == nil ? 22 : 26)
    .frame(maxWidth: .infinity)
    .background(Color.black.opacity(0.28))
}

/// A ratio written the way a person would type it: 1.6, not 1.60.
private func ratioText(_ value: Double) -> String {
    let rounded = (value * 10).rounded() / 10
    return rounded == rounded.rounded() ? String(Int(rounded)) : String(format: "%.1f", rounded)
}


/// A row of three blocks with the middle one pulled about by `.offset`, and the
/// outline it was laid out in left behind, so the reader can see that neither
/// the space it takes nor the blocks beside it move.
private func offsetDemo(_ x: Double = 0, _ y: Double = 0) -> some View {
    HStack(spacing: 16) {
        RoundedRectangle(cornerRadius: 10)
            .fill(.indigo.opacity(0.22))
            .frame(width: 44, height: 44)

        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .strokeBorder(.indigo.opacity(0.45), style: StrokeStyle(lineWidth: 1.5, dash: [4, 3]))
                .frame(width: 44, height: 44)

            RoundedRectangle(cornerRadius: 10)
                .fill(.indigo)
                .frame(width: 44, height: 44)
                .offset(x: x, y: y)
        }

        RoundedRectangle(cornerRadius: 10)
            .fill(.indigo.opacity(0.22))
            .frame(width: 44, height: 44)
    }
    .frame(height: 170)
}

private let demoParagraph = "SwiftUI describes the view you want, then lays it out."

private func demoModeCard(forcedDark: Bool) -> some View {
    ZStack {
        RoundedRectangle(cornerRadius: 14)
            .fill(Color(uiColor: .systemBackground))
            .frame(width: 118, height: 68)

        Text("SwiftUI")
            .font(.headline)
            .foregroundStyle(.primary)
    }
    .colorScheme(forcedDark ? .dark : .light)
}

// MARK: - Option helpers
//
// The library's controls are plain sliders, toggles and choices, so each one
// needs a small lookup from the chosen index back to the SwiftUI value.

private let tintChoices: [(name: String, colour: Color)] = [
    ("indigo", .indigo),
    ("pink", .pink),
    ("teal", .teal),
    ("orange", .orange)
]

private func palette(_ index: Int) -> Color {
    tintChoices[min(max(index, 0), tintChoices.count - 1)].colour
}

private func foregroundOption(_ index: Int) -> AnyShapeStyle {
    switch index {
    case 1: return AnyShapeStyle(Color.indigo)
    case 2: return AnyShapeStyle(Color.pink)
    case 3: return AnyShapeStyle(Color.orange)
    default: return AnyShapeStyle(HierarchicalShapeStyle.secondary)
    }
}

// MARK: - Font lab
//
// The eleven text styles, every weight and every design, so `.font` can be
// tried as a whole. The weight and the design drop out of the code when they
// are left at their defaults, so the snippet is the shortest one that matches.

private let fontStyleChoices: [(name: String, font: Font, code: String)] = [
    ("Caption 2", .caption2, ".caption2"),
    ("Caption", .caption, ".caption"),
    ("Footnote", .footnote, ".footnote"),
    ("Callout", .callout, ".callout"),
    ("Subheadline", .subheadline, ".subheadline"),
    ("Body", .body, ".body"),
    ("Headline", .headline, ".headline"),
    ("Title 3", .title3, ".title3"),
    ("Title 2", .title2, ".title2"),
    ("Title", .title, ".title"),
    ("Large title", .largeTitle, ".largeTitle")
]

private let fontWeightChoices: [(name: String, weight: Font.Weight, code: String?)] = [
    ("Regular", .regular, nil),
    ("Light", .light, ".light"),
    ("Medium", .medium, ".medium"),
    ("Semibold", .semibold, ".semibold"),
    ("Bold", .bold, ".bold"),
    ("Heavy", .heavy, ".heavy"),
    ("Black", .black, ".black")
]

private let fontDesignChoices: [(name: String, design: Font.Design, code: String?)] = [
    ("Default", .default, nil),
    ("Serif", .serif, ".serif"),
    ("Rounded", .rounded, ".rounded"),
    ("Monospaced", .monospaced, ".monospaced")
]

private func fontChoice(_ index: Int, _ count: Int) -> Int {
    min(max(index, 0), count - 1)
}

private func fontLab(_ values: DemoValues) -> Font {
    let style = fontStyleChoices[fontChoice(values.choice, fontStyleChoices.count)]
    let weight = fontWeightChoices[fontChoice(values.weightIndex, fontWeightChoices.count)]

    let font = style.font.weight(weight.weight)
    return values.isOn ? font.italic() : font
}

/// The style, the weight and the italics in one `.font` call, with the design
/// beside it, because a `Font` has no design of its own to set.
private func fontLabView(_ values: DemoValues) -> AnyView {
    let design = fontDesignChoices[fontChoice(values.designIndex, fontDesignChoices.count)]
    let text = Text("SwiftUI").font(fontLab(values))

    return design.code == nil ? AnyView(text) : AnyView(text.fontDesign(design.design))
}

private func fontLabCode(_ values: DemoValues) -> String {
    let style = fontStyleChoices[fontChoice(values.choice, fontStyleChoices.count)]
    let weight = fontWeightChoices[fontChoice(values.weightIndex, fontWeightChoices.count)]
    let design = fontDesignChoices[fontChoice(values.designIndex, fontDesignChoices.count)]

    var call = style.code
    if let weightCode = weight.code { call += ".weight(\(weightCode))" }
    if values.isOn { call += ".italic()" }

    var code = "Text(\"SwiftUI\")\n    .font(\(call))"
    if let designCode = design.code { code += "\n    .fontDesign(\(designCode))" }

    return code
}

private func weightOption(_ index: Int) -> Font.Weight {
    let weights: [Font.Weight] = [.light, .regular, .semibold, .bold, .heavy]
    return weights[min(max(index, 0), weights.count - 1)]
}

private func alignmentOption(_ index: Int) -> TextAlignment {
    let values: [TextAlignment] = [.leading, .center, .trailing]
    return values[min(max(index, 0), values.count - 1)]
}

private func truncationOption(_ index: Int) -> Text.TruncationMode {
    let values: [Text.TruncationMode] = [.tail, .middle, .head]
    return values[min(max(index, 0), values.count - 1)]
}

private func caseOption(_ index: Int) -> Text.Case? {
    let values: [Text.Case?] = [nil, .uppercase, .lowercase]
    return values[min(max(index, 0), values.count - 1)]
}

private func designOption(_ index: Int) -> Font.Design {
    let values: [Font.Design] = [.default, .serif, .rounded, .monospaced]
    return values[min(max(index, 0), values.count - 1)]
}

private func blendOption(_ index: Int) -> BlendMode {
    let values: [BlendMode] = [.multiply, .screen, .overlay, .softLight]
    return values[min(max(index, 0), values.count - 1)]
}

private func renderingOption(_ index: Int) -> SymbolRenderingMode {
    let values: [SymbolRenderingMode] = [.monochrome, .hierarchical, .palette, .multicolor]
    return values[min(max(index, 0), values.count - 1)]
}

/// The four sizes as they are written in code, in the order the control lists them.
private let controlSizeChoices = ["small", "regular", "large", "extraLarge"]

private func controlSizeOption(_ index: Int) -> ControlSize {
    let values: [ControlSize] = [.small, .regular, .large, .extraLarge]
    return values[min(max(index, 0), values.count - 1)]
}

/// The button at one of the four sizes. Extra large is nudged up a little,
/// because a bordered button on iPhone hardly grows past large on its own.
private func controlSizeButton(_ index: Int) -> some View {
    Button("Continue") { }
        .buttonStyle(.bordered)
        .tint(Theme.accent)
        .controlSize(controlSizeOption(index))
        .scaleEffect(index == 3 ? 1.12 : 1)
        .animation(.snappy, value: index)
}

private func dynamicTypeOption(_ index: Int) -> DynamicTypeSize {
    let values: [DynamicTypeSize] = [.xSmall, .medium, .xxxLarge]
    return values[min(max(index, 0), values.count - 1)]
}

private func symbolVariantOption(_ index: Int) -> SymbolVariants {
    switch index {
    case 2: return .circle
    case 3: return .square
    default: return .fill
    }
}

// MARK: - Button lab
//
// Every button style SwiftUI ships, so the chrome and the press feedback can be
// compared. The demo is a real button, so the reader can press it and count.

private let buttonStyleChoices: [(name: String, code: String)] = [
    ("Automatic", "automatic"),
    ("Bordered", "bordered"),
    ("Prominent", "borderedProminent"),
    ("Borderless", "borderless"),
    ("Plain", "plain"),
    ("Glass", "glass"),
    ("Glass prominent", "glassProminent")
]

private struct ButtonStyleDemo: View {
    let styleIndex: Int

    @State private var taps = 0

    private var index: Int {
        min(max(styleIndex, 0), buttonStyleChoices.count - 1)
    }

    var body: some View {
        VStack(spacing: 14) {
            styled

            Text(taps == 0 ? "Press it" : "Pressed \(taps) \(taps == 1 ? "time" : "times")")
                .font(.caption2.weight(.semibold))
                .foregroundStyle(.secondary)
                .contentTransition(.numericText())
                .animation(.snappy, value: taps)
        }
    }

    private var button: some View {
        Button("Continue") { taps += 1 }
            .controlSize(.large)
    }

    @ViewBuilder
    private var styled: some View {
        switch index {
        case 1: button.buttonStyle(.bordered)
        case 2: button.buttonStyle(.borderedProminent)
        case 3: button.buttonStyle(.borderless)
        case 4: button.buttonStyle(.plain)
        case 5: button.buttonStyle(.glass)
        case 6: button.buttonStyle(.glassProminent)
        default: button.buttonStyle(.automatic)
        }
    }
}

enum ModifierLibrary {
    static let categories = [
        "Colour & fill",
        "Type & text",
        "Size & placement",
        "Clip & mask",
        "Effects",
        "Interaction",
        "Motion"
    ]

    static let entries: [ModifierEntry] = colour + type + size + clip + effects + interaction + motion + extra

    // MARK: - Factory

    private static func m(
        _ id: String,
        _ name: String,
        _ signature: String,
        _ category: String,
        _ summary: String,
        _ code: String,
        params: [ParamSpec] = [],
        initial: DemoValues = DemoValues(),
        codeFor: ((DemoValues) -> String)? = nil,
        before: @escaping (DemoValues) -> AnyView,
        after: @escaping (DemoValues) -> AnyView
    ) -> ModifierEntry {
        ModifierEntry(
            id: id,
            name: name,
            signature: signature,
            category: category,
            summary: summary,
            code: code,
            params: params,
            initial: initial,
            codeFor: codeFor,
            before: before,
            after: after
        )
    }

    // MARK: - Colour & fill

    private static let colour: [ModifierEntry] = [
        m("foregroundStyle", ".foregroundStyle", ".foregroundStyle(_ style: some ShapeStyle)", "Colour & fill",
          "Colours text and symbols. `.secondary` makes a view recede without hiding it.",
          "Text(\"SwiftUI\")\n    .foregroundStyle(.secondary)",
          params: [.choice("Colour", \DemoValues.choice, ["Secondary", "Indigo", "Pink", "Orange"])],
          initial: DemoValues(),
          before: { _ in AnyView(demoText("SwiftUI")) },
          after: { v in AnyView(demoText("SwiftUI").foregroundStyle(foregroundOption(v.choice))) }),

        m("background", ".background", ".background(_ style: S, in shape: S)", "Colour & fill",
          "Paints a flat layer behind the view, sized to it. Give it a shape to round the corners; the material entry blurs the backdrop instead.",
          "Text(\"SwiftUI\")\n    .padding(12)\n    .background(.indigo.opacity(0.18), in: .rect(cornerRadius: 12))",
          params: [.slider("Corner radius", \DemoValues.radius, 0...30, 1)],
          initial: DemoValues(radius: 12),
          before: {
              _ in AnyView(demoText("SwiftUI").padding(12))
          },
          after: {
              v in AnyView(
                  demoText("SwiftUI")
                      .padding(12)
                      .background(.indigo.opacity(0.18), in: .rect(cornerRadius: v.radius))
              )
          }),

        m("background-material", ".background(.thinMaterial)", ".background(.thinMaterial, in: shape)", "Colour & fill",
          "The same call with a material: it blurs whatever is behind the view, so a panel stays legible over any backdrop.",
          "Text(\"SwiftUI\")\n    .padding(10)\n    .background(.thinMaterial, in: .rect(cornerRadius: 10))",
          params: [.slider("Corner radius", \DemoValues.radius, 0...20, 1)],
          initial: DemoValues(radius: 10),
          before: {
              _ in AnyView(
                  ZStack {
                      RoundedRectangle(cornerRadius: 16).fill(.indigo).frame(width: 168, height: 84)
                      Text("SwiftUI").font(.headline).foregroundStyle(.white)
                  }
              )
          },
          after: {
              v in AnyView(
                  ZStack {
                      RoundedRectangle(cornerRadius: 16).fill(.indigo).frame(width: 168, height: 84)
                      Text("SwiftUI")
                          .font(.headline)
                          .padding(.horizontal, 14)
                          .padding(.vertical, 8)
                          .background(.thinMaterial, in: .rect(cornerRadius: v.radius))
                  }
              )
          }),

        m("tint", ".tint", ".tint(_ tint: Color?)", "Colour & fill",
          "Sets the accent colour of the controls inside a view, without changing the app's tint.",
          "Button(\"Continue\") { }\n    .buttonStyle(.bordered)\n    .tint(.orange)",
          params: [.choice("Tint", \DemoValues.choice, ["Indigo", "Pink", "Teal", "Orange"])],
          initial: DemoValues(choice: 3),
          before: { _ in AnyView(Button("Continue") { }.buttonStyle(.bordered)) },
          after: { v in AnyView(Button("Continue") { }.buttonStyle(.bordered).tint(palette(v.choice))) }),

        m("opacity", ".opacity", ".opacity(_ opacity: Double)", "Colour & fill",
          "Fades the view and everything inside it, from solid to invisible.",
          "Text(\"SwiftUI\")\n    .opacity(0.4)",
          params: [.slider("Opacity", \DemoValues.opacity, 0...1, 0.05)],
          initial: DemoValues(opacity: 0.4),
          before: { _ in AnyView(demoText("SwiftUI")) },
          after: { v in AnyView(demoText("SwiftUI").opacity(v.opacity)) }),

        m("brightness", ".brightness", ".brightness(_ amount: Double)", "Colour & fill",
          "Lightens or darkens the colours. Try a negative number to sink a view into the dark.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.pink)\n    .brightness(0.35)",
          params: [.slider("Brightness", \DemoValues.brightness, 0...0.6, 0.05)],
          initial: DemoValues(brightness: 0.35),
          before: { _ in AnyView(demoBlock(.pink)) },
          after: { v in AnyView(demoBlock(.pink).brightness(v.brightness)) }),

        m("saturation", ".saturation", ".saturation(_ amount: Double)", "Colour & fill",
          "Pulls colour out of a view. Zero leaves it completely grey.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.teal)\n    .saturation(0.35)",
          params: [.slider("Saturation", \DemoValues.saturation, 0...1, 0.05)],
          initial: DemoValues(saturation: 0.35),
          before: { _ in AnyView(demoBlock(.teal)) },
          after: { v in AnyView(demoBlock(.teal).saturation(v.saturation)) }),

        m("contrast", ".contrast", ".contrast(_ amount: Double)", "Colour & fill",
          "Increases the distance between light and dark. Values above one crush the tones together.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.purple)\n    .contrast(1.8)",
          params: [.slider("Contrast", \DemoValues.contrast, 0.5...2, 0.1)],
          initial: DemoValues(contrast: 1.8),
          before: { _ in AnyView(demoBlock(.purple)) },
          after: { v in AnyView(demoBlock(.purple).contrast(v.contrast)) }),

        m("grayscale", ".grayscale", ".grayscale(_ amount: Double)", "Colour & fill",
          "Drains the colour from a view. One is fully grey, zero leaves it alone.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.pink)\n    .grayscale(0.8)",
          params: [.slider("Amount", \DemoValues.opacity, 0...1, 0.05)],
          initial: DemoValues(opacity: 0.8),
          before: { _ in AnyView(demoBlock(.pink)) },
          after: { v in AnyView(demoBlock(.pink).grayscale(v.opacity)) }),

        m("hueRotation", ".hueRotation", ".hueRotation(_ angle: Angle)", "Colour & fill",
          "Rotates every hue around the colour wheel by an angle. A cheap way to recolour artwork.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.teal)\n    .hueRotation(.degrees(60))",
          params: [.slider("Degrees", \DemoValues.rotation, 0...180, 5)],
          initial: DemoValues(rotation: 60),
          before: { _ in AnyView(demoBlock(.teal)) },
          after: { v in AnyView(demoBlock(.teal).hueRotation(.degrees(v.rotation))) }),

        m("colorMultiply", ".colorMultiply", ".colorMultiply(_ color: Color)", "Colour & fill",
          "Tints a view by multiplying each pixel with a colour, so white areas take the tint.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.teal)\n    .colorMultiply(.pink)",
          params: [.choice("Multiply with", \DemoValues.choice, ["Pink", "Orange", "Indigo", "Teal"])],
          initial: DemoValues(choice: 0),
          before: { _ in AnyView(demoBlock(.teal)) },
          after: { v in AnyView(demoBlock(.teal).colorMultiply(palette(v.choice))) }),

        m("colorInvert", ".colorInvert", ".colorInvert()", "Colour & fill",
          "Inverts every colour in the view, the way a photographic negative does.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.orange)\n    .colorInvert()",
          params: [.toggle("Invert", \DemoValues.isOn)],
          initial: DemoValues(isOn: true),
          before: { _ in AnyView(demoBlock(.orange)) },
          after: { v in
              let block = demoBlock(.orange)
              return v.isOn ? AnyView(block.colorInvert()) : AnyView(block)
          })
    ]

    // MARK: - Type & text

    private static let type: [ModifierEntry] = [
        m("font", ".font", ".font(_ font: Font?)", "Type & text",
          "Sets the typeface: any of the eleven text styles, plus a weight, a design and italics — though rounded has no italic face.",
          "Text(\"SwiftUI\")\n    .font(.title2.weight(.semibold))",
          params: [
              .choice("Style", \DemoValues.choice, fontStyleChoices.map { $0.name }),
              .choice("Weight", \DemoValues.weightIndex, fontWeightChoices.map { $0.name }),
              .choice("Design", \DemoValues.designIndex, fontDesignChoices.map { $0.name }),
              .toggle("Italic", \DemoValues.isOn)
          ],
          initial: DemoValues(isOn: false, choice: 8, weightIndex: 3),
          codeFor: { v in fontLabCode(v) },
          before: { _ in AnyView(demoText("SwiftUI", size: 20, weight: .regular)) },
          after: { v in fontLabView(v) }),

        m("fontWeight", ".fontWeight", ".fontWeight(_ weight: Font.Weight?)", "Type & text",
          "Picks the weight of the current font, from `.ultraLight` to `.black`.",
          "Text(\"SwiftUI\")\n    .fontWeight(.heavy)",
          params: [.choice("Weight", \DemoValues.choice, ["Light", "Regular", "Semibold", "Bold", "Heavy"])],
          initial: DemoValues(choice: 4),
          before: { _ in AnyView(demoText("SwiftUI", size: 22, weight: .regular)) },
          after: { v in AnyView(demoText("SwiftUI", size: 22, weight: weightOption(v.choice))) }),

        m("fontWidth", ".fontWidth", ".fontWidth(_ width: Font.Width?)", "Type & text",
          "Squeezes or stretches the letterforms — compressed, condensed, standard or expanded — at the same size.",
          "Text(\"SwiftUI\")\n    .font(.title2.weight(.semibold))\n    .fontWidth(.condensed)",
          params: [.choice("Width", \DemoValues.choice, ["Compressed", "Condensed", "Standard", "Expanded"])],
          initial: DemoValues(choice: 1),
          codeFor: { v in
              let width = fontWidthChoices[min(max(v.choice, 0), fontWidthChoices.count - 1)]
              return "Text(\"SwiftUI\")\n    .font(.title2.weight(.semibold))\n    .fontWidth(.\(width))"
          },
          before: { _ in AnyView(Text("SwiftUI").font(.title2.weight(.semibold))) },
          after: {
              v in AnyView(
                  Text("SwiftUI")
                      .font(.title2.weight(.semibold))
                      .fontWidth(fontWidthOption(v.choice))
              )
          }),

        m("bold", ".bold", ".bold()", "Type & text",
          "The shortcut for a bolder version of whatever font is already applied.",
          "Text(\"SwiftUI\")\n    .bold()",
          params: [.toggle("Bold", \DemoValues.isOn)],
          initial: DemoValues(isOn: true),
          before: { _ in AnyView(demoText("SwiftUI", weight: .regular)) },
          after: { v in AnyView(v.isOn ? demoText("SwiftUI", weight: .regular).bold() : demoText("SwiftUI", weight: .regular)) }),

        m("italic", ".italic", ".italic()", "Type & text",
          "Slants the text, on top of any weight. The rounded design has no italic face, so a rounded font stays upright.",
          "Text(\"SwiftUI\")\n    .italic()",
          params: [.toggle("Italic", \DemoValues.isOn)],
          initial: DemoValues(isOn: true),
          before: { _ in AnyView(demoText("SwiftUI", design: .default)) },
          after: { v in AnyView(v.isOn ? demoText("SwiftUI", design: .default).italic() : demoText("SwiftUI", design: .default)) }),

        m("underline", ".underline", ".underline(_ isActive: Bool = true)", "Type & text",
          "Draws a line under the text, in the same colour.",
          "Text(\"SwiftUI\")\n    .underline()",
          params: [.toggle("Underline", \DemoValues.isOn)],
          initial: DemoValues(isOn: true),
          before: { _ in AnyView(demoText("SwiftUI")) },
          after: { v in AnyView(v.isOn ? demoText("SwiftUI").underline() : demoText("SwiftUI")) }),

        m("strikethrough", ".strikethrough", ".strikethrough(_ isActive: Bool = true)", "Type & text",
          "Draws a line through the text — the everyday way to show something is done.",
          "Text(\"Ship it\")\n    .strikethrough()",
          params: [.toggle("Strike through", \DemoValues.isOn)],
          initial: DemoValues(isOn: true),
          before: { _ in AnyView(demoText("Ship it")) },
          after: { v in AnyView(v.isOn ? demoText("Ship it").strikethrough() : demoText("Ship it")) }),

        m("kerning", ".kerning", ".kerning(_ kerning: CGFloat)", "Type & text",
          "Adds space between pairs of letters, which suits headings and all-caps labels.",
          "Text(\"SWIFTUI\")\n    .kerning(8)",
          params: [.slider("Kerning", \DemoValues.kerning, 0...12, 1)],
          initial: DemoValues(kerning: 8),
          before: { _ in AnyView(demoText("SWIFTUI", size: 18)) },
          after: { v in AnyView(demoText("SWIFTUI", size: 18).kerning(v.kerning)) }),

        m("tracking", ".tracking", ".tracking(_ tracking: CGFloat)", "Type & text",
          "Like kerning, but it adds the same space after every character rather than between pairs.",
          "Text(\"SWIFTUI\")\n    .tracking(8)",
          params: [.slider("Tracking", \DemoValues.tracking, 0...12, 1)],
          initial: DemoValues(tracking: 8),
          before: { _ in AnyView(demoText("SWIFTUI", size: 18)) },
          after: { v in AnyView(demoText("SWIFTUI", size: 18).tracking(v.tracking)) }),

        m("lineSpacing", ".lineSpacing", ".lineSpacing(_ spacing: CGFloat)", "Type & text",
          "Adds air between the lines of a multi-line paragraph.",
          "Text(paragraph)\n    .lineSpacing(14)",
          params: [.slider("Line spacing", \DemoValues.lineGap, 0...24, 1)],
          initial: DemoValues(lineGap: 14),
          before: { _ in AnyView(demoText(demoParagraph, size: 13, weight: .regular, design: .default).frame(width: 140)) },
          after: {
              v in AnyView(
                  demoText(demoParagraph, size: 13, weight: .regular, design: .default)
                      .lineSpacing(v.lineGap)
                      .frame(width: 140)
              )
          }),

        m("multilineTextAlignment", ".multilineTextAlignment", ".multilineTextAlignment(_ alignment: TextAlignment)", "Type & text",
          "Decides whether wrapped lines line up on the leading edge, the centre or the trailing edge.",
          "Text(paragraph)\n    .multilineTextAlignment(.center)\n    .frame(width: 160)",
          params: [.choice("Alignment", \DemoValues.choice, ["Leading", "Centre", "Trailing"])],
          initial: DemoValues(choice: 1),
          before: {
              _ in AnyView(
                  demoText(demoParagraph, size: 13, weight: .regular, design: .default).frame(width: 150)
              )
          },
          after: {
              v in AnyView(
                  demoText(demoParagraph, size: 13, weight: .regular, design: .default)
                      .multilineTextAlignment(alignmentOption(v.choice))
                      .frame(width: 150)
              )
          }),

        m("lineLimit", ".lineLimit", ".lineLimit(_ limit: Int?)", "Type & text",
          "Caps how many lines a paragraph may take. The overflow is truncated.",
          "Text(paragraph)\n    .lineLimit(2)",
          params: [.stepper("Lines", \DemoValues.count, 1...3)],
          initial: DemoValues(count: 2),
          before: {
              _ in AnyView(
                  demoText(demoParagraph, size: 13, weight: .regular, design: .default).frame(width: 130)
              )
          },
          after: {
              v in AnyView(
                  demoText(demoParagraph, size: 13, weight: .regular, design: .default)
                      .lineLimit(v.count)
                      .frame(width: 130)
              )
          }),

        m("truncationMode", ".truncationMode", ".truncationMode(_ mode: Text.TruncationMode)", "Type & text",
          "Chooses where the ellipsis goes when text does not fit: at the end, the start or the middle.",
          "Text(longName)\n    .lineLimit(1)\n    .truncationMode(.middle)",
          params: [.choice("Cuts at", \DemoValues.choice, ["End", "Middle", "Start"])],
          initial: DemoValues(choice: 1),
          before: {
              _ in AnyView(
                  demoText("SwiftUIVisualGuide.swift", size: 14, weight: .regular, design: .monospaced)
                      .lineLimit(1)
                      .frame(width: 120)
              )
          },
          after: {
              v in AnyView(
                  demoText("SwiftUIVisualGuide.swift", size: 14, weight: .regular, design: .monospaced)
                      .lineLimit(1)
                      .truncationMode(truncationOption(v.choice))
                      .frame(width: 120)
              )
          }),

        m("minimumScaleFactor", ".minimumScaleFactor", ".minimumScaleFactor(_ factor: CGFloat)", "Type & text",
          "Lets text shrink instead of truncating, down to a fraction of its size.",
          "Text(\"Responsive headline\")\n    .lineLimit(1)\n    .minimumScaleFactor(0.5)",
          params: [.slider("Smallest", \DemoValues.scale, 0.1...1, 0.05)],
          initial: DemoValues(scale: 0.5),
          before: {
              _ in AnyView(
                  demoText("Responsive headline", size: 22).lineLimit(1).frame(width: 120)
              )
          },
          after: {
              v in AnyView(
                  demoText("Responsive headline", size: 22)
                      .lineLimit(1)
                      .minimumScaleFactor(v.scale)
                      .frame(width: 120)
              )
          }),

        m("textCase", ".textCase", ".textCase(_ textCase: Text.Case?)", "Type & text",
          "Forces uppercase or lowercase without touching the stored string.",
          "Text(\"SwiftUI guide\")\n    .textCase(.uppercase)",
          params: [.choice("Case", \DemoValues.choice, ["As written", "UPPERCASE", "lowercase"])],
          initial: DemoValues(choice: 1),
          before: { _ in AnyView(demoText("SwiftUI guide", size: 18)) },
          after: { v in AnyView(demoText("SwiftUI guide", size: 18).textCase(caseOption(v.choice))) }),

        m("monospacedDigit", ".monospacedDigit", ".monospacedDigit()", "Type & text",
          "Gives every digit the same width, so a number that changes does not shove the text around it.",
          "Text(\"1,111 m\")\n    .font(.system(size: 34, weight: .bold, design: .rounded))\n    .monospacedDigit()",
          params: [.toggle("Fixed digit widths", \DemoValues.isOn)],
          initial: DemoValues(isOn: true),
          before: { _ in AnyView(MonospacedDigitDemo(usesFixedWidths: false)) },
          after: { v in AnyView(MonospacedDigitDemo(usesFixedWidths: v.isOn)) })
    ]

    // MARK: - Size & placement

    private static let size: [ModifierEntry] = [
        m("frame", ".frame", ".frame(width:height:)", "Size & placement",
          "Fixes a size in points. The frame wraps the view; it does not stretch it.",
          "Text(\"SwiftUI\")\n    .frame(width: 120, height: 68)\n    .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 12))",
          params: [.slider("Width", \DemoValues.padding, 80...190, 1)],
          initial: DemoValues(padding: 130),
          before: { _ in AnyView(demoText("SwiftUI")) },
          after: {
              v in AnyView(
                  demoText("SwiftUI")
                      .frame(width: v.padding, height: 68)
                      .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 12))
              )
          }),

        m("frame-max", ".frame(maxWidth:)", ".frame(maxWidth: .infinity)", "Size & placement",
          "Instead of a fixed number, let the view grow to fill the space its parent offers.",
          "Text(\"SwiftUI\")\n    .padding(10)\n    .frame(maxWidth: .infinity)\n    .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 10))",
          params: [.slider("Space offered", \DemoValues.padding, 90...220, 1)],
          initial: DemoValues(padding: 140),
          before: {
              v in AnyView(
                  demoText("SwiftUI")
                      .padding(10)
                      .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 10))
                      .frame(width: v.padding, alignment: .leading)
              )
          },
          after: {
              v in AnyView(
                  demoText("SwiftUI")
                      .padding(10)
                      .frame(maxWidth: .infinity, alignment: .leading)
                      .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 10))
                      .frame(width: v.padding)
              )
          }),

        m("padding", ".padding", ".padding(_ edges: Edge.Set = .all, _ length: CGFloat?)", "Size & placement",
          "Reserves space around the view. Put it before a background and the colour grows with it.",
          "Text(\"SwiftUI\")\n    .padding(20)\n    .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 12))",
          params: [.slider("Padding", \DemoValues.padding, 0...36, 1)],
          initial: DemoValues(padding: 20),
          before: { _ in AnyView(demoText("SwiftUI")) },
          after: {
              v in AnyView(
                  demoText("SwiftUI")
                      .padding(v.padding)
                      .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 12))
              )
          }),

        m("fixedSize", ".fixedSize", ".fixedSize()", "Size & placement",
          "Tells a view to use its ideal size and ignore the space it was offered, even if it overflows.",
          "Text(\"No room at all\")\n    .frame(width: 90)\n    .fixedSize()",
          params: [.slider("Frame", \DemoValues.padding, 60...140, 1)],
          initial: DemoValues(padding: 90),
          before: {
              v in AnyView(
                  demoText("No room at all", size: 15)
                      .frame(width: v.padding)
                      .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 10))
              )
          },
          after: {
              v in AnyView(
                  demoText("No room at all", size: 15)
                      .frame(width: v.padding)
                      .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 10))
                      .fixedSize()
              )
          }),

        m("offset", ".offset", ".offset(x:y:)", "Size & placement",
          "Moves a view where it is drawn, leaving the space it was laid out in behind — the blocks beside it never move.",
          "RoundedRectangle(cornerRadius: 10)\n    .fill(.indigo)\n    .frame(width: 44, height: 44)\n    .offset(x: 24, y: -16)",
          params: [
              .slider("X", \DemoValues.offsetX, -60...60, 1),
              .slider("Y", \DemoValues.offsetY, -50...50, 1)
          ],
          initial: DemoValues(offsetX: 24, offsetY: -16),
          codeFor: { v in
              "RoundedRectangle(cornerRadius: 10)\n    .fill(.indigo)\n    .frame(width: 44, height: 44)\n    .offset(x: \(Fmt.num(v.offsetX)), y: \(Fmt.num(v.offsetY)))"
          },
          before: { _ in AnyView(offsetDemo()) },
          after: { v in AnyView(offsetDemo(v.offsetX, v.offsetY)) }),

        m("position", ".position", ".position(x:y:)", "Size & placement",
          "Pins the view's centre to a point inside its parent, ignoring the space it would have taken.",
          "RoundedRectangle(cornerRadius: 10)\n    .fill(.indigo)\n    .frame(width: 40, height: 40)\n    .position(x: 45, y: 32)",
          params: [
              .slider("X", \DemoValues.offsetX, 20...150, 1),
              .slider("Y", \DemoValues.offsetY, 15...95, 1)
          ],
          initial: DemoValues(offsetX: 45, offsetY: 32),
          before: {
              _ in AnyView(
                  ZStack {
                      RoundedRectangle(cornerRadius: 16).fill(.indigo.opacity(0.12)).frame(width: 170, height: 110)
                      RoundedRectangle(cornerRadius: 10).fill(.indigo).frame(width: 40, height: 40)
                  }
              )
          },
          after: {
              v in AnyView(
                  ZStack {
                      RoundedRectangle(cornerRadius: 16).fill(.indigo.opacity(0.12)).frame(width: 170, height: 110)
                      RoundedRectangle(cornerRadius: 10)
                          .fill(.indigo)
                          .frame(width: 40, height: 40)
                          .position(x: v.offsetX, y: v.offsetY)
                  }
              )
          }),

        m("scaleEffect", ".scaleEffect", ".scaleEffect(_ scale: CGFloat)", "Size & placement",
          "Scales the rendered view up or down. It does not change the space the view reserves.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.pink)\n    .scaleEffect(1.3)",
          params: [.slider("Scale", \DemoValues.scale, 0.5...1.4, 0.1)],
          initial: DemoValues(scale: 1.3),
          before: { _ in AnyView(demoBlock(.pink)) },
          after: { v in AnyView(demoBlock(.pink).scaleEffect(v.scale)) }),

        m("rotationEffect", ".rotationEffect", ".rotationEffect(_ angle: Angle)", "Size & placement",
          "Spins a view around its anchor point, which can give a badge or a sticker some life.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.orange)\n    .rotationEffect(.degrees(20))",
          params: [.slider("Degrees", \DemoValues.rotation, 0...45, 1)],
          initial: DemoValues(rotation: 20),
          before: { _ in AnyView(demoBlock(.orange)) },
          after: { v in AnyView(demoBlock(.orange).rotationEffect(.degrees(v.rotation))) }),

        m("rotation3DEffect", ".rotation3DEffect", ".rotation3DEffect(_ angle: Angle, axis: (x:y:z:))", "Size & placement",
          "Tilts a view in three dimensions, which reads as a card flipping away from you.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.indigo)\n    .rotation3DEffect(.degrees(55), axis: (x: 0, y: 1, z: 0), perspective: 0.7)",
          params: [.slider("Degrees", \DemoValues.rotation, 0...80, 1)],
          initial: DemoValues(rotation: 55),
          before: { _ in AnyView(demoBlock(.indigo, side: 64)) },
          after: {
              v in AnyView(
                  demoBlock(.indigo, side: 64)
                      .rotation3DEffect(
                          .degrees(v.rotation),
                          axis: (x: 0, y: 1, z: 0),
                          perspective: 0.7
                      )
              )
          }),

        m("zIndex", ".zIndex", ".zIndex(_ value: Double)", "Size & placement",
          "Decides which of several overlapping views is drawn on top inside a stack.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.pink)\n    .zIndex(1)",
          params: [.toggle("Bring pink forward", \DemoValues.isOn)],
          initial: DemoValues(isOn: true),
          before: {
              _ in AnyView(
                  ZStack {
                      demoBlock(.pink, side: 64).offset(x: -18)
                      demoBlock(.indigo, side: 64).offset(x: 18)
                  }
              )
          },
          after: {
              v in AnyView(
                  ZStack {
                      demoBlock(.pink, side: 64).offset(x: -18).zIndex(v.isOn ? 1 : 0)
                      demoBlock(.indigo, side: 64).offset(x: 18)
                  }
              )
          }),

        m("clipped", ".clipped", ".clipped()", "Size & placement",
          "Cuts off anything that spills outside the view's frame, including shadows and children.",
          "HStack { ... }\n    .frame(width: 110, height: 60)\n    .clipped()",
          params: [.slider("Frame", \DemoValues.padding, 70...150, 1)],
          initial: DemoValues(padding: 110),
          before: {
              v in AnyView(
                  HStack(spacing: 6) {
                      demoBlock(.indigo, side: 40)
                      demoBlock(.pink, side: 40)
                      demoBlock(.teal, side: 40)
                  }
                  .frame(width: v.padding, height: 60)
                  .background(.indigo.opacity(0.12), in: .rect(cornerRadius: 8))
              )
          },
          after: {
              v in AnyView(
                  HStack(spacing: 6) {
                      demoBlock(.indigo, side: 40)
                      demoBlock(.pink, side: 40)
                      demoBlock(.teal, side: 40)
                  }
                  .frame(width: v.padding, height: 60)
                  .background(.indigo.opacity(0.12), in: .rect(cornerRadius: 8))
                  .clipped()
              )
          })
    ]

    // MARK: - Clip & mask

    private static let clip: [ModifierEntry] = [
        m("clipShape", ".clipShape", ".clipShape(_ shape: some Shape, style: FillStyle)", "Clip & mask",
          "Cuts the view to any shape. A rounded rectangle gives corners, `.circle` gives a disc.",
          "Rectangle()\n    .fill(.indigo)\n    .frame(width: 70, height: 70)\n    .clipShape(.rect(cornerRadius: 18))",
          params: [.slider("Corner radius", \DemoValues.radius, 0...34, 1)],
          initial: DemoValues(radius: 18),
          before: {
              _ in AnyView(
                  Rectangle().fill(.indigo).frame(width: 66, height: 66)
              )
          },
          after: {
              v in AnyView(
                  Rectangle()
                      .fill(.indigo)
                      .frame(width: 66, height: 66)
                      .clipShape(.rect(cornerRadius: v.radius))
              )
          }),

        m("mask", ".mask", ".mask(alignment:_:)", "Clip & mask",
          "Lets another view's shape decide where the content shows through, like a stencil.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.pink)\n    .mask {\n        Image(systemName: \"heart.fill\")\n    }",
          params: [.toggle("Stencil", \DemoValues.isOn)],
          initial: DemoValues(isOn: true),
          before: { _ in AnyView(demoBlock(.pink, side: 78)) },
          after: {
              v in
              let block = demoBlock(.pink, side: 78)

              if v.isOn {
                  return AnyView(
                      block.mask {
                          Image(systemName: "heart.fill").font(.system(size: 80))
                      }
                  )
              }

              return AnyView(block)
          }),

        m("overlay", ".overlay", ".overlay(alignment:_:)", "Clip & mask",
          "Draws a layer in front of the view, sized to it. A badge in a corner is the classic use.",
          "Circle()\n    .fill(.indigo)\n    .overlay(alignment: .bottomTrailing) {\n        Image(systemName: \"checkmark.seal.fill\")\n    }",
          params: [.toggle("Badge", \DemoValues.isOn)],
          initial: DemoValues(isOn: true),
          before: { _ in AnyView(demoBlock(.indigo, side: 78)) },
          after: {
              v in
              let block = demoBlock(.indigo, side: 78)

              if v.isOn {
                  return AnyView(
                      block.overlay(alignment: .bottomTrailing) {
                          Image(systemName: "checkmark.seal.fill")
                              .font(.system(size: 26))
                              .foregroundStyle(.white, .green)
                              .padding(4)
                      }
                  )
              }

              return AnyView(block)
          }),

        m("border", ".border", ".border(_ content: some ShapeStyle, width: CGFloat)", "Clip & mask",
          "Draws a rectangular outline just inside the view's bounds. It never rounds the corners.",
          "RoundedRectangle(cornerRadius: 12)\n    .fill(.indigo.opacity(0.15))\n    .border(.indigo, width: 2)",
          params: [.slider("Width", \DemoValues.lineWidth, 1...8, 0.5)],
          initial: DemoValues(lineWidth: 2),
          before: {
              _ in AnyView(
                  RoundedRectangle(cornerRadius: 12)
                      .fill(.indigo.opacity(0.15))
                      .frame(width: 90, height: 66)
              )
          },
          after: {
              v in AnyView(
                  RoundedRectangle(cornerRadius: 12)
                      .fill(.indigo.opacity(0.15))
                      .frame(width: 90, height: 66)
                      .border(.indigo, width: v.lineWidth)
              )
          })
    ]

    // MARK: - Effects

    private static let effects: [ModifierEntry] = [
        m("shadow", ".shadow", ".shadow(color:radius:x:y:)", "Effects",
          "Draws a blurred copy of the view's silhouette behind it. A wide, soft shadow reads as depth.",
          "RoundedRectangle(cornerRadius: 16)\n    .fill(.white)\n    .shadow(color: .black.opacity(0.2), radius: 12, y: 8)",
          params: [.slider("Radius", \DemoValues.shadow, 0...24, 1)],
          initial: DemoValues(shadow: 12),
          before: {
              _ in AnyView(
                  RoundedRectangle(cornerRadius: 16)
                      .fill(Color(uiColor: .systemBackground))
                      .frame(width: 84, height: 84)
              )
          },
          after: {
              v in AnyView(
                  RoundedRectangle(cornerRadius: 16)
                      .fill(Color(uiColor: .systemBackground))
                      .frame(width: 84, height: 84)
                      .shadow(color: .black.opacity(0.2), radius: v.shadow, y: 8)
              )
          }),

        m("blur", ".blur", ".blur(radius:opaque:)", "Effects",
          "Softens everything in the view. Even a small radius makes a background sit back.",
          "Image(\"sunset\")\n    .blur(radius: 6)",
          params: [.slider("Radius", \DemoValues.blur, 0...10, 1)],
          initial: DemoValues(blur: 6),
          before: { _ in AnyView(demoText("SwiftUI", size: 24)) },
          after: { v in AnyView(demoText("SwiftUI", size: 24).blur(radius: v.blur)) }),

        m("blendMode", ".blendMode", ".blendMode(_ mode: BlendMode)", "Effects",
          "Mixes the view's colours with what is already drawn under it. `.multiply` darkens the overlap.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.indigo)\n    .blendMode(.multiply)",
          params: [.choice("Blend", \DemoValues.choice, ["Multiply", "Screen", "Overlay", "Soft light"])],
          initial: DemoValues(choice: 0),
          before: {
              _ in AnyView(
                  ZStack {
                      demoBlock(.pink, side: 64)
                      demoBlock(.indigo, side: 64).offset(x: 24)
                  }
              )
          },
          after: {
              v in AnyView(
                  ZStack {
                      demoBlock(.pink, side: 64)
                      demoBlock(.indigo, side: 64).offset(x: 24).blendMode(blendOption(v.choice))
                  }
              )
          }),

        m("compositingGroup", ".compositingGroup", ".compositingGroup()", "Effects",
          "Flattens a stack first, so one opacity applies to the group rather than to each child.",
          "ZStack { ... }\n    .compositingGroup()",
          params: [.slider("Opacity", \DemoValues.opacity, 0.2...1, 0.05)],
          initial: DemoValues(opacity: 0.6),
          before: {
              _ in AnyView(
                  ZStack {
                      demoBlock(.indigo, side: 62).opacity(0.6)
                      demoBlock(.pink, side: 62).opacity(0.6).offset(x: 26)
                  }
              )
          },
          after: {
              v in AnyView(
                  ZStack {
                      demoBlock(.indigo, side: 62).opacity(v.opacity)
                      demoBlock(.pink, side: 62).opacity(v.opacity).offset(x: 26)
                  }
                  .compositingGroup()
              )
          }),

        m("redacted", ".redacted", ".redacted(reason:)", "Effects",
          "Replaces the content with placeholder shapes while it loads, keeping the layout intact.",
          "VStack { ... }\n    .redacted(reason: .placeholder)",
          params: [.toggle("Redacted", \DemoValues.isOn)],
          initial: DemoValues(isOn: true),
          before: {
              _ in AnyView(
                  VStack(alignment: .leading, spacing: 6) {
                      Text("SwiftUI Visual Guide").font(.headline)
                      Text("Placeholders hold the space while content loads.").font(.caption)
                  }
              )
          },
          after: {
              v in AnyView(
                  VStack(alignment: .leading, spacing: 6) {
                      Text("SwiftUI Visual Guide").font(.headline)
                      Text("Placeholders hold the space while content loads.").font(.caption)
                  }
                  .redacted(reason: v.isOn ? .placeholder : [])
              )
          }),

        m("symbolRenderingMode", ".symbolRenderingMode", ".symbolRenderingMode(_ mode: SymbolRenderingMode?)", "Effects",
          "Chooses how a multi-layer SF Symbol is inked. `.hierarchical` varies the strength of each layer.",
          "Image(systemName: \"cloud.sun.rain.fill\")\n    .symbolRenderingMode(.hierarchical)",
          params: [.choice("Mode", \DemoValues.choice, ["Monochrome", "Hierarchical", "Palette", "Multicolor"])],
          initial: DemoValues(choice: 1),
          before: {
              _ in AnyView(
                  Image(systemName: "cloud.sun.rain.fill")
                      .font(.system(size: 52))
                      .foregroundStyle(.teal)
              )
          },
          after: {
              v in AnyView(
                  Image(systemName: "cloud.sun.rain.fill")
                      .font(.system(size: 52))
                      .foregroundStyle(.teal)
                      .symbolRenderingMode(renderingOption(v.choice))
              )
          })
    ]

    // MARK: - Interaction

    private static let interaction: [ModifierEntry] = [
        m("onTapGesture", ".onTapGesture", ".onTapGesture(count:perform:)", "Interaction",
          "Runs a closure when the view is tapped, without giving it button styling.",
          "Text(\"Tap me\")\n    .onTapGesture {\n        taps += 1\n    }",
          before: { _ in AnyView(TapGestureTile(active: false)) },
          after: { _ in AnyView(TapGestureTile(active: true)) }),

        m("onLongPressGesture", ".onLongPressGesture", ".onLongPressGesture(minimumDuration:perform:)", "Interaction",
          "Responds to a press that is held, which is how long-press menus are built.",
          "RoundedRectangle(cornerRadius: 14)\n    .onLongPressGesture(minimumDuration: 0.35) {\n        held = true\n    }",
          before: { _ in AnyView(LongPressTile(active: false)) },
          after: { _ in AnyView(LongPressTile(active: true)) }),

        m("disabled", ".disabled", ".disabled(_ isDisabled: Bool = true)", "Interaction",
          "Stops the view from responding at all, and dims it so people can see that.",
          "Button(\"Continue\") { }\n    .buttonStyle(.borderedProminent)\n    .disabled(true)",
          params: [.toggle("Disabled", \DemoValues.isOn)],
          initial: DemoValues(isOn: true),
          before: { _ in AnyView(Button("Continue") { }.buttonStyle(.borderedProminent).tint(Theme.accent)) },
          after: {
              v in AnyView(
                  Button("Continue") { }
                      .buttonStyle(.borderedProminent)
                      .tint(Theme.accent)
                      .disabled(v.isOn)
              )
          }),

        m("buttonStyle", ".buttonStyle", ".buttonStyle(_ style: some ButtonStyle)", "Interaction",
          "Hands a button its chrome — bordered, prominent, plain, borderless or glass — and the press feedback that comes with it.",
          "Button(\"Continue\") { }\n    .buttonStyle(.borderedProminent)\n    .controlSize(.large)",
          params: [.choice("Style", \DemoValues.choice, buttonStyleChoices.map { $0.name })],
          initial: DemoValues(choice: 2),
          codeFor: { v in
              let code = buttonStyleChoices[min(max(v.choice, 0), buttonStyleChoices.count - 1)].code
              return "Button(\"Continue\") { }\n    .buttonStyle(.\(code))\n    .controlSize(.large)"
          },
          before: { _ in AnyView(Button("Continue") { }.controlSize(.large)) },
          after: { v in AnyView(ButtonStyleDemo(styleIndex: v.choice)) }),

        m("labelStyle", ".labelStyle", ".labelStyle(_ style: some LabelStyle)", "Interaction",
          "Decides whether a Label draws its icon, its title or both.",
          "Label(\"Favourite\", systemImage: \"heart.fill\")\n    .labelStyle(.iconOnly)",
          params: [.choice("Shows", \DemoValues.choice, ["Both", "Icon only", "Title only"])],
          initial: DemoValues(choice: 1),
          before: {
              _ in AnyView(
                  Label("Favourite", systemImage: "heart.fill")
                      .font(.headline)
                      .foregroundStyle(Theme.accent)
              )
          },
          after: {
              v in AnyView(
                  Group {
                      switch v.choice {
                      case 1:
                          Label("Favourite", systemImage: "heart.fill").labelStyle(.iconOnly)
                      case 2:
                          Label("Favourite", systemImage: "heart.fill").labelStyle(.titleOnly)
                      default:
                          Label("Favourite", systemImage: "heart.fill")
                      }
                  }
                  .font(.headline)
                  .foregroundStyle(Theme.accent)
              )
          }),

        m("symbolVariant", ".symbolVariant", ".symbolVariant(_ variant: SymbolVariants)", "Interaction",
          "Switches a symbol to its filled version without changing its name.",
          "Image(systemName: \"heart\")\n    .symbolVariant(.fill)",
          params: [.choice("Variant", \DemoValues.choice, ["None", "Fill", "Circle", "Square"])],
          initial: DemoValues(choice: 1),
          before: {
              _ in AnyView(
                  Image(systemName: "heart")
                      .font(.system(size: 46))
                      .foregroundStyle(.pink)
              )
          },
          after: {
              v in
              let symbol = Image(systemName: "heart")
                  .font(.system(size: 46))
                  .foregroundStyle(.pink)

              if v.choice == 0 {
                  return AnyView(symbol)
              }

              return AnyView(symbol.symbolVariant(symbolVariantOption(v.choice)))
          }),

        m("sheet", ".sheet", ".sheet(isPresented:onDismiss:content:)", "Interaction",
          "Presents a new screen over the current one, bound to a Bool. Swipe down to dismiss.",
          "Button(\"Show sheet\") { showing = true }\n    .sheet(isPresented: $showing) {\n        SheetView()\n    }",
          before: { _ in AnyView(SheetTile(presents: false)) },
          after: { _ in AnyView(SheetTile(presents: true)) }),

        m("alert", ".alert", ".alert(_:isPresented:actions:message:)", "Interaction",
          "Stops the flow to confirm something, with buttons for each choice.",
          "Button(\"Show alert\") { showing = true }\n    .alert(\"Delete it?\", isPresented: $showing) {\n        Button(\"Delete\", role: .destructive) { }\n    }",
          before: { _ in AnyView(AlertTile(presents: false)) },
          after: { _ in AnyView(AlertTile(presents: true)) })
    ]

    // MARK: - Motion

    private static let motion: [ModifierEntry] = [
        m("animation", ".animation", ".animation(_ animation: Animation?, value: V)", "Motion",
          "Animates that value's changes. Leave it out and the same change happens instantly.",
          "RoundedRectangle(cornerRadius: 10)\n    .frame(width: wide ? 96 : 44)\n    .animation(.snappy, value: wide)",
          before: { _ in AnyView(AnimationTile(animated: false)) },
          after: { _ in AnyView(AnimationTile(animated: true)) }),

        m("transition", ".transition", ".transition(_ t: AnyTransition)", "Motion",
          "Decides how a view enters and leaves when it is inserted or removed inside an animation.",
          "RoundedRectangle(cornerRadius: 10)\n    .transition(.scale.combined(with: .opacity))",
          before: { _ in AnyView(TransitionTile(animated: false)) },
          after: { _ in AnyView(TransitionTile(animated: true)) }),

        m("contentTransition", ".contentTransition", ".contentTransition(_ transition: ContentTransition)", "Motion",
          "Animates the contents changing in place, such as a number rolling to its new value.",
          "Text(\"\\(value)\")\n    .contentTransition(.numericText())",
          before: { _ in AnyView(NumericTile(animated: false)) },
          after: { _ in AnyView(NumericTile(animated: true)) }),

        m("symbolEffect", ".symbolEffect", ".symbolEffect(_ effect: some DiscreteSymbolEffect, value: V)", "Motion",
          "Gives an SF Symbol a discrete animation — a bounce, a pulse, a wiggle — each time a value changes.",
          "Image(systemName: \"bell.fill\")\n    .symbolEffect(.bounce, value: taps)",
          before: { _ in AnyView(BounceTile(active: false)) },
          after: { _ in AnyView(BounceTile(active: true)) })
    ]

    // MARK: - More

    private static let extra: [ModifierEntry] = [
        m("fontDesign", ".fontDesign", ".fontDesign(_ design: Font.Design?)", "Type & text",
          "Chooses the shape of the letterforms — default, serif, rounded or monospaced — without changing the size.",
          "Text(\"SwiftUI\")\n    .fontDesign(.serif)",
          params: [.choice("Design", \DemoValues.choice, ["Default", "Serif", "Rounded", "Mono"])],
          initial: DemoValues(choice: 1),
          before: { _ in AnyView(demoText("SwiftUI", size: 22, design: .default)) },
          after: { v in AnyView(demoText("SwiftUI", size: 22, design: designOption(v.choice))) }),

        m("dynamicTypeSize", ".dynamicTypeSize", ".dynamicTypeSize(_ size: DynamicTypeSize)", "Type & text",
          "Caps how large dynamic type may grow for a subtree, so a label cannot outgrow its layout.",
          "Text(\"SwiftUI\")\n    .font(.body)\n    .dynamicTypeSize(.xSmall)",
          params: [.choice("Size", \DemoValues.choice, ["X Small", "Medium", "XXX Large"])],
          initial: DemoValues(choice: 0),
          before: { _ in AnyView(Text("SwiftUI").font(.body)) },
          after: { v in AnyView(Text("SwiftUI").font(.body).dynamicTypeSize(dynamicTypeOption(v.choice))) }),

        m("aspectRatio", ".aspectRatio", ".aspectRatio(_ ratio: CGFloat?, contentMode: ContentMode)", "Size & placement",
          "Holds a view at one ratio inside the space it is offered: fitted inside it, or filled to the edges and clipped.",
          "RoundedRectangle(cornerRadius: 12)\n    .fill(.indigo)\n    .aspectRatio(1.6, contentMode: .fit)\n    .frame(width: 220, height: 130)\n    .clipShape(.rect(cornerRadius: 12))",
          params: [
              .slider("Ratio", \DemoValues.scale, 0.5...2.5, 0.1),
              .choice("Space", \DemoValues.choice, ["Fit inside", "Fill and clip"])
          ],
          initial: DemoValues(scale: 1.6, choice: 0),
          codeFor: { v in
              let mode = v.choice == 1 ? "fill" : "fit"
              return "RoundedRectangle(cornerRadius: 12)\n    .fill(.indigo)\n    .aspectRatio(\(ratioText(v.scale)), contentMode: .\(mode))\n    .frame(width: 220, height: 130)\n    .clipShape(.rect(cornerRadius: 12))"
          },
          before: {
              _ in AnyView(
                  RoundedRectangle(cornerRadius: 12)
                      .fill(.indigo)
                      .frame(width: 220, height: 130)
              )
          },
          after: { v in AnyView(aspectDemo(ratio: v.scale, filling: v.choice == 1)) }),

        m("ignoresSafeArea", ".ignoresSafeArea", ".ignoresSafeArea(_ regions: SafeAreaRegions, edges: Edge.Set)", "Size & placement",
          "Lets a view run past the safe area — under the status bar, the home indicator or the keyboard — instead of being inset by it. Watch the orange fill the whole preview, then fall back behind the content.",
          "Color.orange\n    .ignoresSafeArea()",
          params: [.choice("Edges", \DemoValues.choice, ["All", "Bottom", "None"])],
          initial: DemoValues(choice: 0),
          codeFor: { v in
              switch v.choice {
              case 1: return "Color.orange\n    .ignoresSafeArea(edges: .bottom)"
              case 2: return "Color.orange"
              default: return "Color.orange\n    .ignoresSafeArea()"
              }
          },
          before: { _ in AnyView(ignoresSafeAreaDemo(2)) },
          after: { v in AnyView(ignoresSafeAreaDemo(v.choice)) }),

        m("safeAreaInset", ".safeAreaInset", ".safeAreaInset(edge:content:)", "Size & placement",
          "Pins a bar against one edge of the view and insets the content behind it, so nothing ever scrolls under the bar.",
          "ScrollView {\n    ForEach(1...8, id: \\.self) { index in\n        Text(\"Row \\(index)\")\n    }\n}\n.safeAreaInset(edge: .bottom) {\n    Text(\"Saved automatically\")\n}",
          params: [.choice("Edge", \DemoValues.choice, ["Bottom", "Top"])],
          initial: DemoValues(choice: 0),
          codeFor: { v in
              let edge = v.choice == 1 ? "top" : "bottom"
              return "ScrollView {\n    ForEach(1...8, id: \\.self) { index in\n        Text(\"Row \\(index)\")\n    }\n}\n.safeAreaInset(edge: .\(edge)) {\n    Text(\"Saved automatically\")\n}"
          },
          before: { _ in AnyView(safeAreaInsetDemo(0)) },
          after: { v in AnyView(safeAreaInsetDemo(v.choice)) }),

        m("layoutPriority", ".layoutPriority", ".layoutPriority(_ value: Double)", "Size & placement",
          "Gives one view in a row first claim on the space, so the others make do with what is left of it.",
          "HStack(spacing: 8) {\n    Text(\"Learn\")\n    Text(\"Practice\")\n        .layoutPriority(1)\n    Text(\"Notes\")\n}\n.frame(width: 170)",
          params: [.choice("Takes the space", \DemoValues.choice, ["Nobody", "Learn", "Practice", "Notes"])],
          initial: DemoValues(choice: 2),
          codeFor: { v in
              func card(_ title: String, index: Int) -> String {
                  let priority = v.choice == index ? "\n        .layoutPriority(1)" : ""
                  return "    Text(\"\(title)\")" + priority
              }

              let cards = [
                  card("Learn", index: 1),
                  card("Practice", index: 2),
                  card("Notes", index: 3)
              ]

              return "HStack(spacing: 8) {\n\(cards.joined(separator: "\n"))\n}\n.frame(width: \(Int(layoutPriorityWidth)))"
          },
          before: { _ in AnyView(layoutPriorityDemo(0)) },
          after: { v in AnyView(layoutPriorityDemo(v.choice)) }),

        m("hidden", ".hidden", ".hidden()", "Effects",
          "Hides the view but keeps the space it reserves, so nothing else moves.",
          "RoundedRectangle(cornerRadius: 12)\n    .hidden()",
          params: [.toggle("Hide the middle one", \DemoValues.isOn)],
          initial: DemoValues(isOn: true),
          before: {
              _ in AnyView(
                  HStack(spacing: 8) {
                      demoBlock(.indigo, side: 44)
                      demoBlock(.pink, side: 44)
                      demoBlock(.teal, side: 44)
                  }
              )
          },
          after: {
              v in AnyView(
                  HStack(spacing: 8) {
                      demoBlock(.indigo, side: 44)

                      if v.isOn {
                          demoBlock(.pink, side: 44).hidden()
                      } else {
                          demoBlock(.pink, side: 44)
                      }

                      demoBlock(.teal, side: 44)
                  }
              )
          }),

        m("colorScheme", ".colorScheme", ".colorScheme(_ colorScheme: ColorScheme)", "Colour & fill",
          "Sets the colour scheme for a subtree, so one card can go dark while the rest of the app stays light.",
          "Card()\n    .colorScheme(.dark)",
          params: [.choice("Scheme", \DemoValues.choice, ["Light", "Dark"])],
          initial: DemoValues(choice: 1),
          before: { _ in AnyView(demoModeCard(forcedDark: false)) },
          after: { v in AnyView(demoModeCard(forcedDark: v.choice == 1)) }),

        m("controlSize", ".controlSize", ".controlSize(_ size: ControlSize)", "Interaction",
          "Changes how big the controls inside are: small, regular, large or extra large. Extra large is nudged up a little, since a bordered button on iPhone barely grows past large.",
          "Button(\"Continue\") { }\n    .buttonStyle(.bordered)\n    .controlSize(.large)",
          params: [.choice("Size", \DemoValues.choice, ["Small", "Regular", "Large", "Extra large"])],
          initial: DemoValues(choice: 2),
          codeFor: { v in
              let index = min(max(v.choice, 0), controlSizeChoices.count - 1)
              let nudge = index == 3 ? "\n    .scaleEffect(1.12)" : ""
              return "Button(\"Continue\") { }\n    .buttonStyle(.bordered)\n    .controlSize(.\(controlSizeChoices[index]))\(nudge)"
          },
          before: {
              _ in AnyView(
                  Button("Continue") { }
                      .buttonStyle(.bordered)
                      .tint(Theme.accent)
              )
          },
          after: { v in AnyView(controlSizeButton(v.choice)) })
    ]
}
