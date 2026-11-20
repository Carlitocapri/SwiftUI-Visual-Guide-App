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
            before: before,
            after: after
        )
    }

    // MARK: - Colour & fill

    private static let colour: [ModifierEntry] = [
        m("foregroundStyle", ".foregroundStyle", ".foregroundStyle(_ style: some ShapeStyle)", "Colour & fill",
          "Colours text and symbols. `.secondary` makes a view recede without hiding it.",
          "Text(\"SwiftUI\")\n    .foregroundStyle(.secondary)",
          before: { _ in AnyView(demoText("SwiftUI")) },
          after: { _ in AnyView(demoText("SwiftUI").foregroundStyle(.secondary)) }),

        m("background", ".background", ".background(_ style: S, in shape: S)", "Colour & fill",
          "Paints a layer behind the view, sized to it. Give it a shape to round the corners.",
          "Text(\"SwiftUI\")\n    .padding(12)\n    .background(.indigo.opacity(0.18), in: .rect(cornerRadius: 12))",
          before: {
              _ in AnyView(demoText("SwiftUI").padding(12))
          },
          after: {
              _ in AnyView(
                  demoText("SwiftUI")
                      .padding(12)
                      .background(.indigo.opacity(0.18), in: .rect(cornerRadius: 12))
              )
          }),

        m("background-material", ".background", ".background(.thinMaterial, in: shape)", "Colour & fill",
          "A material blurs whatever is behind it, so a panel stays legible over any backdrop.",
          "Text(\"SwiftUI\")\n    .padding(10)\n    .background(.thinMaterial, in: .rect(cornerRadius: 10))",
          before: {
              _ in AnyView(
                  ZStack {
                      RoundedRectangle(cornerRadius: 16).fill(.indigo).frame(width: 168, height: 84)
                      Text("SwiftUI").font(.headline).foregroundStyle(.white)
                  }
              )
          },
          after: {
              _ in AnyView(
                  ZStack {
                      RoundedRectangle(cornerRadius: 16).fill(.indigo).frame(width: 168, height: 84)
                      Text("SwiftUI")
                          .font(.headline)
                          .padding(.horizontal, 14)
                          .padding(.vertical, 8)
                          .background(.thinMaterial, in: .rect(cornerRadius: 10))
                  }
              )
          }),

        m("tint", ".tint", ".tint(_ tint: Color?)", "Colour & fill",
          "Sets the accent colour of the controls inside a view, without changing the app's tint.",
          "Button(\"Continue\") { }\n    .buttonStyle(.bordered)\n    .tint(.orange)",
          before: { _ in AnyView(Button("Continue") { }.buttonStyle(.bordered)) },
          after: { _ in AnyView(Button("Continue") { }.buttonStyle(.bordered).tint(.orange)) }),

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
          before: { _ in AnyView(demoBlock(.teal)) },
          after: { _ in AnyView(demoBlock(.teal).colorMultiply(.pink)) }),

        m("colorInvert", ".colorInvert", ".colorInvert()", "Colour & fill",
          "Inverts every colour in the view, the way a photographic negative does.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.orange)\n    .colorInvert()",
          before: { _ in AnyView(demoBlock(.orange)) },
          after: { _ in AnyView(demoBlock(.orange).colorInvert()) })
    ]

    // MARK: - Type & text

    private static let type: [ModifierEntry] = [
        m("font", ".font", ".font(_ font: Font?)", "Type & text",
          "Sets the typeface and size: a text style such as `.title`, or a system font you size yourself.",
          "Text(\"SwiftUI\")\n    .font(.title)",
          before: { _ in AnyView(demoText("SwiftUI", size: 15)) },
          after: { _ in AnyView(demoText("SwiftUI", size: 15).font(.title)) }),

        m("fontWeight", ".fontWeight", ".fontWeight(_ weight: Font.Weight?)", "Type & text",
          "Picks the weight of the current font, from `.ultraLight` to `.black`.",
          "Text(\"SwiftUI\")\n    .fontWeight(.heavy)",
          before: { _ in AnyView(demoText("SwiftUI", size: 22, weight: .regular)) },
          after: { _ in AnyView(demoText("SwiftUI", size: 22, weight: .regular).fontWeight(.heavy)) }),

        m("bold", ".bold", ".bold()", "Type & text",
          "The shortcut for a bolder version of whatever font is already applied.",
          "Text(\"SwiftUI\")\n    .bold()",
          before: { _ in AnyView(demoText("SwiftUI", weight: .regular)) },
          after: { _ in AnyView(demoText("SwiftUI", weight: .regular).bold()) }),

        m("italic", ".italic", ".italic()", "Type & text",
          "Slants the text. It stacks with bold and with any custom font.",
          "Text(\"SwiftUI\")\n    .italic()",
          before: { _ in AnyView(demoText("SwiftUI")) },
          after: { _ in AnyView(demoText("SwiftUI").italic()) }),

        m("underline", ".underline", ".underline(_ isActive: Bool = true)", "Type & text",
          "Draws a line under the text, in the same colour.",
          "Text(\"SwiftUI\")\n    .underline()",
          before: { _ in AnyView(demoText("SwiftUI")) },
          after: { _ in AnyView(demoText("SwiftUI").underline()) }),

        m("strikethrough", ".strikethrough", ".strikethrough(_ isActive: Bool = true)", "Type & text",
          "Draws a line through the text — the everyday way to show something is done.",
          "Text(\"Ship it\")\n    .strikethrough()",
          before: { _ in AnyView(demoText("Ship it")) },
          after: { _ in AnyView(demoText("Ship it").strikethrough()) }),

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
          before: {
              _ in AnyView(
                  demoText(demoParagraph, size: 13, weight: .regular, design: .default).frame(width: 150)
              )
          },
          after: {
              _ in AnyView(
                  demoText(demoParagraph, size: 13, weight: .regular, design: .default)
                      .multilineTextAlignment(.center)
                      .frame(width: 150)
              )
          }),

        m("lineLimit", ".lineLimit", ".lineLimit(_ limit: Int?)", "Type & text",
          "Caps how many lines a paragraph may take. The overflow is truncated.",
          "Text(paragraph)\n    .lineLimit(2)",
          before: {
              _ in AnyView(
                  demoText(demoParagraph, size: 13, weight: .regular, design: .default).frame(width: 130)
              )
          },
          after: {
              _ in AnyView(
                  demoText(demoParagraph, size: 13, weight: .regular, design: .default)
                      .lineLimit(2)
                      .frame(width: 130)
              )
          }),

        m("truncationMode", ".truncationMode", ".truncationMode(_ mode: Text.TruncationMode)", "Type & text",
          "Chooses where the ellipsis goes when text does not fit: at the end, the start or the middle.",
          "Text(longName)\n    .lineLimit(1)\n    .truncationMode(.middle)",
          before: {
              _ in AnyView(
                  demoText("SwiftUIVisualGuide.swift", size: 14, weight: .regular, design: .monospaced)
                      .lineLimit(1)
                      .frame(width: 120)
              )
          },
          after: {
              _ in AnyView(
                  demoText("SwiftUIVisualGuide.swift", size: 14, weight: .regular, design: .monospaced)
                      .lineLimit(1)
                      .truncationMode(.middle)
                      .frame(width: 120)
              )
          }),

        m("minimumScaleFactor", ".minimumScaleFactor", ".minimumScaleFactor(_ factor: CGFloat)", "Type & text",
          "Lets text shrink instead of truncating, down to a fraction of its size.",
          "Text(\"Responsive headline\")\n    .lineLimit(1)\n    .minimumScaleFactor(0.5)",
          before: {
              _ in AnyView(
                  demoText("Responsive headline", size: 22).lineLimit(1).frame(width: 120)
              )
          },
          after: {
              _ in AnyView(
                  demoText("Responsive headline", size: 22)
                      .lineLimit(1)
                      .minimumScaleFactor(0.5)
                      .frame(width: 120)
              )
          }),

        m("textCase", ".textCase", ".textCase(_ textCase: Text.Case?)", "Type & text",
          "Forces uppercase or lowercase without touching the stored string.",
          "Text(\"SwiftUI guide\")\n    .textCase(.uppercase)",
          before: { _ in AnyView(demoText("SwiftUI guide", size: 18)) },
          after: { _ in AnyView(demoText("SwiftUI guide", size: 18).textCase(.uppercase)) })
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
          before: {
              _ in AnyView(
                  demoText("SwiftUI")
                      .padding(10)
                      .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 10))
              )
          },
          after: {
              _ in AnyView(
                  demoText("SwiftUI")
                      .padding(10)
                      .frame(maxWidth: .infinity)
                      .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 10))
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
          before: {
              _ in AnyView(
                  demoText("No room at all", size: 15)
                      .frame(width: 90)
                      .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 10))
              )
          },
          after: {
              _ in AnyView(
                  demoText("No room at all", size: 15)
                      .frame(width: 90)
                      .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 10))
                      .fixedSize()
              )
          }),

        m("offset", ".offset", ".offset(x:y:)", "Size & placement",
          "Moves a view from where it was laid out, without changing the layout for anything else.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.indigo)\n    .offset(x: 24)",
          params: [.slider("Offset", \DemoValues.offsetX, -40...40, 1)],
          initial: DemoValues(offsetX: 24),
          before: { _ in AnyView(demoBlock(.indigo)) },
          after: { v in AnyView(demoBlock(.indigo).offset(x: v.offsetX)) }),

        m("position", ".position", ".position(x:y:)", "Size & placement",
          "Pins the view's centre to a point inside its parent, ignoring the space it would have taken.",
          "RoundedRectangle(cornerRadius: 10)\n    .fill(.indigo)\n    .frame(width: 40, height: 40)\n    .position(x: 45, y: 32)",
          before: {
              _ in AnyView(
                  ZStack {
                      RoundedRectangle(cornerRadius: 16).fill(.indigo.opacity(0.12)).frame(width: 170, height: 110)
                      RoundedRectangle(cornerRadius: 10).fill(.indigo).frame(width: 40, height: 40)
                  }
              )
          },
          after: {
              _ in AnyView(
                  ZStack {
                      RoundedRectangle(cornerRadius: 16).fill(.indigo.opacity(0.12)).frame(width: 170, height: 110)
                      RoundedRectangle(cornerRadius: 10)
                          .fill(.indigo)
                          .frame(width: 40, height: 40)
                          .position(x: 45, y: 32)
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
          before: { _ in AnyView(demoBlock(.indigo, side: 64)) },
          after: {
              _ in AnyView(
                  demoBlock(.indigo, side: 64)
                      .rotation3DEffect(.degrees(55), axis: (x: 0, y: 1, z: 0), perspective: 0.7)
              )
          }),

        m("zIndex", ".zIndex", ".zIndex(_ value: Double)", "Size & placement",
          "Decides which of several overlapping views is drawn on top inside a stack.",
          "RoundedRectangle(cornerRadius: 14)\n    .fill(.pink)\n    .zIndex(1)",
          before: {
              _ in AnyView(
                  ZStack {
                      demoBlock(.pink, side: 64).offset(x: -18)
                      demoBlock(.indigo, side: 64).offset(x: 18)
                  }
              )
          },
          after: {
              _ in AnyView(
                  ZStack {
                      demoBlock(.pink, side: 64).offset(x: -18).zIndex(1)
                      demoBlock(.indigo, side: 64).offset(x: 18)
                  }
              )
          }),

        m("clipped", ".clipped", ".clipped()", "Size & placement",
          "Cuts off anything that spills outside the view's frame, including shadows and children.",
          "HStack { ... }\n    .frame(width: 110, height: 60)\n    .clipped()",
          before: {
              _ in AnyView(
                  HStack(spacing: 6) {
                      demoBlock(.indigo, side: 40)
                      demoBlock(.pink, side: 40)
                      demoBlock(.teal, side: 40)
                  }
                  .frame(width: 110, height: 60)
                  .background(.indigo.opacity(0.12), in: .rect(cornerRadius: 8))
              )
          },
          after: {
              _ in AnyView(
                  HStack(spacing: 6) {
                      demoBlock(.indigo, side: 40)
                      demoBlock(.pink, side: 40)
                      demoBlock(.teal, side: 40)
                  }
                  .frame(width: 110, height: 60)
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
          before: { _ in AnyView(demoBlock(.pink, side: 78)) },
          after: {
              _ in AnyView(
                  demoBlock(.pink, side: 78)
                      .mask {
                          Image(systemName: "heart.fill").font(.system(size: 80))
                      }
              )
          }),

        m("overlay", ".overlay", ".overlay(alignment:_:)", "Clip & mask",
          "Draws a layer in front of the view, sized to it. A badge in a corner is the classic use.",
          "Circle()\n    .fill(.indigo)\n    .overlay(alignment: .bottomTrailing) {\n        Image(systemName: \"checkmark.seal.fill\")\n    }",
          before: { _ in AnyView(demoBlock(.indigo, side: 78)) },
          after: {
              _ in AnyView(
                  demoBlock(.indigo, side: 78)
                      .overlay(alignment: .bottomTrailing) {
                          Image(systemName: "checkmark.seal.fill")
                              .font(.system(size: 26))
                              .foregroundStyle(.white, .green)
                              .padding(4)
                      }
              )
          }),

        m("border", ".border", ".border(_ content: some ShapeStyle, width: CGFloat)", "Clip & mask",
          "Draws a rectangular outline just inside the view's bounds. It never rounds the corners.",
          "RoundedRectangle(cornerRadius: 12)\n    .fill(.indigo.opacity(0.15))\n    .border(.indigo, width: 2)",
          before: {
              _ in AnyView(
                  RoundedRectangle(cornerRadius: 12)
                      .fill(.indigo.opacity(0.15))
                      .frame(width: 90, height: 66)
              )
          },
          after: {
              _ in AnyView(
                  RoundedRectangle(cornerRadius: 12)
                      .fill(.indigo.opacity(0.15))
                      .frame(width: 90, height: 66)
                      .border(.indigo, width: 2)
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
          before: {
              _ in AnyView(
                  ZStack {
                      demoBlock(.pink, side: 64)
                      demoBlock(.indigo, side: 64).offset(x: 24)
                  }
              )
          },
          after: {
              _ in AnyView(
                  ZStack {
                      demoBlock(.pink, side: 64)
                      demoBlock(.indigo, side: 64).offset(x: 24).blendMode(.multiply)
                  }
              )
          }),

        m("compositingGroup", ".compositingGroup", ".compositingGroup()", "Effects",
          "Flattens a stack first, so one opacity applies to the group rather than to each child.",
          "ZStack { ... }\n    .compositingGroup()",
          before: {
              _ in AnyView(
                  ZStack {
                      demoBlock(.indigo, side: 62).opacity(0.6)
                      demoBlock(.pink, side: 62).opacity(0.6).offset(x: 26)
                  }
              )
          },
          after: {
              _ in AnyView(
                  ZStack {
                      demoBlock(.indigo, side: 62).opacity(0.6)
                      demoBlock(.pink, side: 62).opacity(0.6).offset(x: 26)
                  }
                  .compositingGroup()
              )
          }),

        m("redacted", ".redacted", ".redacted(reason:)", "Effects",
          "Replaces the content with placeholder shapes while it loads, keeping the layout intact.",
          "VStack { ... }\n    .redacted(reason: .placeholder)",
          before: {
              _ in AnyView(
                  VStack(alignment: .leading, spacing: 6) {
                      Text("SwiftUI Visual Guide").font(.headline)
                      Text("Placeholders hold the space while content loads.").font(.caption)
                  }
              )
          },
          after: {
              _ in AnyView(
                  VStack(alignment: .leading, spacing: 6) {
                      Text("SwiftUI Visual Guide").font(.headline)
                      Text("Placeholders hold the space while content loads.").font(.caption)
                  }
                  .redacted(reason: .placeholder)
              )
          }),

        m("symbolRenderingMode", ".symbolRenderingMode", ".symbolRenderingMode(_ mode: SymbolRenderingMode?)", "Effects",
          "Chooses how a multi-layer SF Symbol is inked. `.hierarchical` varies the strength of each layer.",
          "Image(systemName: \"cloud.sun.rain.fill\")\n    .symbolRenderingMode(.hierarchical)",
          before: {
              _ in AnyView(
                  Image(systemName: "cloud.sun.rain.fill")
                      .font(.system(size: 52))
                      .foregroundStyle(.teal)
              )
          },
          after: {
              _ in AnyView(
                  Image(systemName: "cloud.sun.rain.fill")
                      .font(.system(size: 52))
                      .foregroundStyle(.teal)
                      .symbolRenderingMode(.hierarchical)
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
          before: { _ in AnyView(Button("Continue") { }.buttonStyle(.borderedProminent).tint(Theme.accent)) },
          after: {
              _ in AnyView(
                  Button("Continue") { }
                      .buttonStyle(.borderedProminent)
                      .tint(Theme.accent)
                      .disabled(true)
              )
          }),

        m("buttonStyle", ".buttonStyle", ".buttonStyle(_ style: some ButtonStyle)", "Interaction",
          "Changes how a button draws itself without changing what it does when tapped.",
          "Button(\"Continue\") { }\n    .buttonStyle(.borderedProminent)",
          before: { _ in AnyView(Button("Continue") { }.buttonStyle(.plain).foregroundStyle(Theme.accent)) },
          after: { _ in AnyView(Button("Continue") { }.buttonStyle(.borderedProminent).tint(Theme.accent)) }),

        m("labelStyle", ".labelStyle", ".labelStyle(_ style: some LabelStyle)", "Interaction",
          "Decides whether a Label draws its icon, its title or both.",
          "Label(\"Favourite\", systemImage: \"heart.fill\")\n    .labelStyle(.iconOnly)",
          before: {
              _ in AnyView(
                  Label("Favourite", systemImage: "heart.fill")
                      .font(.headline)
                      .foregroundStyle(Theme.accent)
              )
          },
          after: {
              _ in AnyView(
                  Label("Favourite", systemImage: "heart.fill")
                      .font(.headline)
                      .foregroundStyle(Theme.accent)
                      .labelStyle(.iconOnly)
              )
          }),

        m("symbolVariant", ".symbolVariant", ".symbolVariant(_ variant: SymbolVariants)", "Interaction",
          "Switches a symbol to its filled version without changing its name.",
          "Image(systemName: \"heart\")\n    .symbolVariant(.fill)",
          before: {
              _ in AnyView(
                  Image(systemName: "heart")
                      .font(.system(size: 46))
                      .foregroundStyle(.pink)
              )
          },
          after: {
              _ in AnyView(
                  Image(systemName: "heart")
                      .font(.system(size: 46))
                      .foregroundStyle(.pink)
                      .symbolVariant(.fill)
              )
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
          before: { _ in AnyView(demoText("SwiftUI", size: 22, design: .default)) },
          after: { _ in AnyView(demoText("SwiftUI", size: 22, design: .default).fontDesign(.serif)) }),

        m("dynamicTypeSize", ".dynamicTypeSize", ".dynamicTypeSize(_ size: DynamicTypeSize)", "Type & text",
          "Caps how large dynamic type may grow for a subtree, so a label cannot outgrow its layout.",
          "Text(\"SwiftUI\")\n    .font(.body)\n    .dynamicTypeSize(.xSmall)",
          before: { _ in AnyView(Text("SwiftUI").font(.body)) },
          after: { _ in AnyView(Text("SwiftUI").font(.body).dynamicTypeSize(.xSmall)) }),

        m("aspectRatio", ".aspectRatio", ".aspectRatio(_ ratio: CGFloat?, contentMode: ContentMode)", "Size & placement",
          "Keeps a view at a width-to-height ratio inside whatever space it is offered.",
          "RoundedRectangle(cornerRadius: 12)\n    .fill(.indigo)\n    .aspectRatio(1, contentMode: .fit)",
          before: {
              _ in AnyView(
                  RoundedRectangle(cornerRadius: 12)
                      .fill(.indigo)
                      .frame(width: 140, height: 56)
              )
          },
          after: {
              _ in AnyView(
                  RoundedRectangle(cornerRadius: 12)
                      .fill(.indigo)
                      .frame(width: 140, height: 56)
                      .aspectRatio(1, contentMode: .fit)
              )
          }),

        m("layoutPriority", ".layoutPriority", ".layoutPriority(_ value: Double)", "Size & placement",
          "When space is short, the view with the higher priority keeps its size and the others truncate instead.",
          "HStack {\n    Text(\"SwiftUI\").layoutPriority(1)\n    Text(caption)\n}",
          before: {
              _ in AnyView(
                  HStack(spacing: 6) {
                      demoText("SwiftUI", size: 16, weight: .semibold).lineLimit(1)
                      demoText("A long caption that squeezes", size: 16, weight: .regular).lineLimit(1)
                  }
                  .frame(width: 150)
              )
          },
          after: {
              _ in AnyView(
                  HStack(spacing: 6) {
                      demoText("SwiftUI", size: 16, weight: .semibold)
                          .lineLimit(1)
                          .layoutPriority(1)
                      demoText("A long caption that squeezes", size: 16, weight: .regular).lineLimit(1)
                  }
                  .frame(width: 150)
              )
          }),

        m("hidden", ".hidden", ".hidden()", "Effects",
          "Hides the view but keeps the space it reserves, so nothing else moves.",
          "RoundedRectangle(cornerRadius: 12)\n    .hidden()",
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
              _ in AnyView(
                  HStack(spacing: 8) {
                      demoBlock(.indigo, side: 44)
                      demoBlock(.pink, side: 44).hidden()
                      demoBlock(.teal, side: 44)
                  }
              )
          }),

        m("colorScheme", ".colorScheme", ".colorScheme(_ colorScheme: ColorScheme)", "Colour & fill",
          "Sets the colour scheme for a subtree, so one card can go dark while the rest of the app stays light.",
          "Card()\n    .colorScheme(.dark)",
          before: { _ in AnyView(demoModeCard(forcedDark: false)) },
          after: { _ in AnyView(demoModeCard(forcedDark: true)) }),

        m("controlSize", ".controlSize", ".controlSize(_ size: ControlSize)", "Interaction",
          "Changes how big the controls inside are: small, regular, large or extra large.",
          "Button(\"Continue\") { }\n    .buttonStyle(.bordered)\n    .controlSize(.large)",
          before: {
              _ in AnyView(
                  Button("Continue") { }
                      .buttonStyle(.bordered)
                      .tint(Theme.accent)
              )
          },
          after: {
              _ in AnyView(
                  Button("Continue") { }
                      .buttonStyle(.bordered)
                      .tint(Theme.accent)
                      .controlSize(.large)
              )
          })
    ]
}
