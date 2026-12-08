//
//  PlaygroundModels.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// Every kind of piece the playground can hold. Stacks are pieces too, which is
/// what lets a stack be built inside another stack.
enum PlaygroundPartKind: String, Codable, CaseIterable, Identifiable {
    case hStack
    case vStack
    case zStack
    case roundedRectangle
    case rectangle
    case circle
    case ellipse
    case capsule
    case text
    case image
    case spacer
    case drawing
    case gradient
    case photo

    var id: String { rawValue }

    var isStack: Bool {
        self == .hStack || self == .vStack || self == .zStack
    }

    var isShape: Bool {
        self == .roundedRectangle || self == .rectangle || self == .circle || self == .ellipse || self == .capsule
    }

    var title: String {
        switch self {
        case .hStack: return "HStack"
        case .vStack: return "VStack"
        case .zStack: return "ZStack"
        case .roundedRectangle: return "RoundedRectangle"
        case .rectangle: return "Rectangle"
        case .circle: return "Circle"
        case .ellipse: return "Ellipse"
        case .capsule: return "Capsule"
        case .text: return "Text"
        case .image: return "Image"
        case .spacer: return "Spacer"
        case .drawing: return "Drawing"
        case .gradient: return "Gradient"
        case .photo: return "Photo"
        }
    }

    /// Short name used on chips.
    var chipTitle: String {
        switch self {
        case .roundedRectangle: return "Round"
        case .rectangle: return "Rect"
        default: return title
        }
    }

    /// What the add menu calls it.
    var menuTitle: String {
        switch self {
        case .roundedRectangle: return "Shape"
        default: return title
        }
    }
}

/// How a shape draws the line around it: as one solid stroke, or broken up.
enum PlaygroundOutlineStyle: String, Codable, CaseIterable, Identifiable {
    case solid
    case dashed
    case dotted

    var id: String { rawValue }

    var title: String {
        switch self {
        case .solid: return "Solid"
        case .dashed: return "Dashed"
        case .dotted: return "Dotted"
        }
    }

    /// The gaps between the pieces of line; empty means one unbroken line.
    var dash: [CGFloat] {
        switch self {
        case .solid: return []
        case .dashed: return [7, 4]
        case .dotted: return [1.5, 4]
        }
    }
}

/// A text style preset, or a custom size.
enum PlaygroundTextStyle: String, Codable, CaseIterable, Identifiable {
    case largeTitle
    case title
    case title2
    case title3
    case headline
    case subheadline
    case body
    case callout
    case footnote
    case caption
    case custom

    var id: String { rawValue }

    var title: String {
        switch self {
        case .largeTitle: return "Large"
        case .title: return "Title"
        case .title2: return "Title 2"
        case .title3: return "Title 3"
        case .headline: return "Headline"
        case .subheadline: return "Sub"
        case .body: return "Body"
        case .callout: return "Callout"
        case .footnote: return "Foot"
        case .caption: return "Caption"
        case .custom: return "Custom"
        }
    }

    var textStyle: Font.TextStyle? {
        switch self {
        case .largeTitle: return .largeTitle
        case .title: return .title
        case .title2: return .title2
        case .title3: return .title3
        case .headline: return .headline
        case .subheadline: return .subheadline
        case .body: return .body
        case .callout: return .callout
        case .footnote: return .footnote
        case .caption: return .caption
        case .custom: return nil
        }
    }

    /// Written into the generated code.
    var code: String {
        ".\(rawValue)"
    }
}

enum PlaygroundFontWeight: String, Codable, CaseIterable, Identifiable {
    case light
    case regular
    case medium
    case semibold
    case bold
    case heavy

    var id: String { rawValue }

    var title: String {
        switch self {
        case .light: return "Light"
        case .regular: return "Regular"
        case .medium: return "Medium"
        case .semibold: return "Semi"
        case .bold: return "Bold"
        case .heavy: return "Heavy"
        }
    }

    var weight: Font.Weight {
        switch self {
        case .light: return .light
        case .regular: return .regular
        case .medium: return .medium
        case .semibold: return .semibold
        case .bold: return .bold
        case .heavy: return .heavy
        }
    }

    var code: String {
        ".\(rawValue)"
    }
}

enum PlaygroundFontDesign: String, Codable, CaseIterable, Identifiable {
    case `default`
    case serif
    case rounded
    case monospaced

    var id: String { rawValue }

    var title: String {
        switch self {
        case .default: return "Default"
        case .serif: return "Serif"
        case .rounded: return "Rounded"
        case .monospaced: return "Mono"
        }
    }

    var design: Font.Design {
        switch self {
        case .default: return .default
        case .serif: return .serif
        case .rounded: return .rounded
        case .monospaced: return .monospaced
        }
    }

    var code: String {
        ".\(rawValue)"
    }
}

/// The tints a part can take. Stored as a token so the document stays codable.
enum PlaygroundTint: String, Codable, CaseIterable, Identifiable {
    case indigo
    case pink
    case teal
    case orange
    case purple
    case blue
    case red
    case green
    case yellow
    case mint

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .indigo: return .indigo
        case .pink: return .pink
        case .teal: return .teal
        case .orange: return .orange
        case .purple: return .purple
        case .blue: return .blue
        case .red: return .red
        case .green: return .green
        case .yellow: return .yellow
        case .mint: return .mint
        }
    }

    var codeName: String { rawValue }

    /// The tint the next added part receives, cycling through the palette.
    static func tint(after count: Int) -> PlaygroundTint {
        let all = PlaygroundTint.allCases
        return all[count % all.count]
    }
}

/// The looping motion a part can play, chosen per part. Each one moves differently.
enum PlaygroundAnimation: String, Codable, CaseIterable, Identifiable {
    case none
    case pulse
    case squash
    case float
    case drift
    case swing
    case tilt
    case fade

    var id: String { rawValue }

    var title: String {
        switch self {
        case .none: return "None"
        case .pulse: return "Pulse"
        case .squash: return "Squash"
        case .float: return "Float"
        case .drift: return "Drift"
        case .swing: return "Swing"
        case .tilt: return "Tilt"
        case .fade: return "Fade"
        }
    }

    /// The timing curve each kind uses — picked to suit the motion.
    var curve: Animation {
        switch self {
        case .none: return .linear(duration: 0.01)
        case .pulse: return .snappy
        case .squash: return .easeInOut(duration: 0.8)
        case .float: return .easeInOut(duration: 1.4)
        case .drift: return .easeInOut(duration: 1.6)
        case .swing: return .spring(response: 0.8, dampingFraction: 0.5)
        case .tilt: return .spring(response: 0.9, dampingFraction: 0.6)
        case .fade: return .easeInOut(duration: 1.2)
        }
    }

    /// Written into the generated code as the `animation:` closure body.
    var curveCode: String {
        switch self {
        case .none: return ".linear(duration: 0.01)"
        case .pulse: return ".snappy"
        case .squash: return ".easeInOut(duration: 0.8)"
        case .float: return ".easeInOut(duration: 1.4)"
        case .drift: return ".easeInOut(duration: 1.6)"
        case .swing: return ".spring(response: 0.8, dampingFraction: 0.5)"
        case .tilt: return ".spring(response: 0.9, dampingFraction: 0.6)"
        case .fade: return ".easeInOut(duration: 1.2)"
        }
    }

    /// The line inside the `content, phase` closure of `phaseAnimator`.
    var effectCode: String {
        switch self {
        case .none: return "content"
        case .pulse: return "content.scaleEffect(phase ? 1.09 : 1)"
        case .squash: return "content.scaleEffect(x: phase ? 1.08 : 0.94, y: phase ? 0.94 : 1.08)"
        case .float: return "content.offset(y: phase ? -7 : 7)"
        case .drift: return "content.offset(x: phase ? 9 : -9)"
        case .swing: return "content.rotationEffect(.degrees(phase ? 8 : -8))"
        case .tilt: return "content.rotation3DEffect(.degrees(phase ? 22 : -22), axis: (x: 0, y: 1, z: 0), perspective: 0.6)"
        case .fade: return "content.opacity(phase ? 0.35 : 1)"
        }
    }
}

/// One point of a drawn stroke, stored from 0 to 1 so it scales with its frame.
struct PlaygroundPoint: Codable, Equatable {
    var x: Double
    var y: Double
}

/// A continuous line drawn with a finger.
struct PlaygroundStroke: Codable, Equatable {
    var points: [PlaygroundPoint]
}

/// Where a stack lines its children up: at the start, the middle or the end of
/// its cross axis.
enum PlaygroundStackAlignment: String, Codable, CaseIterable, Identifiable {
    case start
    case center
    case end

    var id: String { rawValue }

    var title: String {
        switch self {
        case .start: return "Start"
        case .center: return "Centre"
        case .end: return "End"
        }
    }

    /// The alignment, written as the code a stack of this kind takes.
    func code(for kind: PlaygroundPartKind) -> String {
        switch (kind, self) {
        case (.hStack, .start): return ".top"
        case (.hStack, .end): return ".bottom"
        case (.vStack, .start): return ".leading"
        case (.vStack, .end): return ".trailing"
        default: return ".center"
        }
    }

    /// The alignment a stack of this kind uses, so a row lines up on its
    /// vertical axis and a column on its horizontal one.
    func alignment(for kind: PlaygroundPartKind) -> Alignment {
        switch (kind, self) {
        case (.hStack, .start): return .top
        case (.hStack, .end): return .bottom
        case (.vStack, .start): return .leading
        case (.vStack, .end): return .trailing
        default: return .center
        }
    }
}

/// How a stack spreads its children along its own axis.
enum PlaygroundDistribution: String, Codable, CaseIterable, Identifiable {
    /// The spacing you set, and nothing more.
    case spacing
    /// Pushes the children to the two ends.
    case between
    /// Equal gaps between and around the children.
    case around
    /// Equal gaps between the children only.
    case evenly

    var id: String { rawValue }

    var title: String {
        switch self {
        case .spacing: return "Spacing"
        case .between: return "Between"
        case .around: return "Around"
        case .evenly: return "Evenly"
        }
    }

    /// Whether a `Spacer()` goes in front of the first child.
    var needsLeadingSpacer: Bool { self == .around }

    /// Whether a `Spacer()` goes between two children.
    var needsInnerSpacers: Bool { self != .spacing }

    /// Whether a `Spacer()` goes after the last child.
    var needsTrailingSpacer: Bool { self == .around || self == .evenly }
}

struct PlaygroundPart: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var kind: PlaygroundPartKind
    var text: String = "Hello"
    var symbol: String = "star.fill"
    var tint: PlaygroundTint = .indigo
    /// Only stacks use this: the gap between their children.
    var spacing: Double = 12
    /// Only stacks use this: the pieces laid out inside them.
    var children: [PlaygroundPart] = []
    var fontSize: Double = 28
    var size: Double = 60
    var opacity: Double = 1
    var background: PlaygroundTint? = nil
    var animation: PlaygroundAnimation = .none
    var textStyle: PlaygroundTextStyle = .custom
    var fontWeight: PlaygroundFontWeight = .regular
    var fontDesign: PlaygroundFontDesign = .default
    var isItalic: Bool = false
    var strokes: [PlaygroundStroke] = []
    var lineWidth: Double = 4
    /// Space inside the part's own edges.
    var padding: Double = 0
    var rotation: Double = 0
    var scale: Double = 1
    var offsetX: Double = 0
    var offsetY: Double = 0
    /// Liquid Glass around the part, new in iOS 26.
    var glass: Bool = false
    /// The rounding a rounded rectangle draws with.
    var cornerRadius: Double = 18
    /// When set, the shape is drawn as an outline in this tint instead of filled.
    var strokeTint: PlaygroundTint? = nil
    var strokeWidth: Double = 2
    /// Solid, dashed or dotted: which kind of line an outline draws with.
    var outlineStyle: PlaygroundOutlineStyle = .solid
    /// Whether the outline sits inside the shape's bounds or straddles the edge.
    var outlineInside: Bool = true
    /// A gradient part fades from its tint to this second colour.
    var gradientEnd: PlaygroundTint = .purple
    /// The direction a gradient runs in, in degrees.
    var gradientAngle: Double = 45
    /// The softness of the drop shadow under a part; 0 turns it off.
    var shadowRadius: Double = 0
    /// How much a part is blurred; 0 keeps it sharp.
    var blurRadius: Double = 0
    /// Where a stack lines its children up on the cross axis.
    var alignment: PlaygroundStackAlignment = .center
    /// How a stack spreads its children along its own axis.
    var distribution: PlaygroundDistribution = .spacing
    /// A fixed width for any part; 0 lets it size itself.
    var frameWidth: Double = 0
    /// A fixed height for any part; 0 lets it size itself.
    var frameHeight: Double = 0
    /// Grow to fill the space the parent offers, the way `.frame(maxWidth:)` does.
    var fillsWidth: Bool = false
    /// Grow to fill the height the parent offers, so a stack can be a whole screen.
    var fillsHeight: Bool = false
    /// A second colour blended into the part's tint.
    var mixTint: PlaygroundTint? = nil
    /// How much of that second colour goes in, from none to all of it.
    var mixAmount: Double = 0.5
    /// Positive mixes the colour toward white, negative toward black.
    var lighten: Double = 0

    var isStack: Bool { kind.isStack }

    /// Where a gradient starts, worked out from its angle.
    var gradientStart: UnitPoint {
        UnitPoint(x: 0.5 - 0.5 * Foundation.cos(radians), y: 0.5 - 0.5 * Foundation.sin(radians))
    }

    /// Where a gradient ends, opposite its start.
    var gradientEndPoint: UnitPoint {
        UnitPoint(x: 0.5 + 0.5 * Foundation.cos(radians), y: 0.5 + 0.5 * Foundation.sin(radians))
    }

    private var radians: Double {
        gradientAngle * .pi / 180
    }

    /// The start of a gradient, written as code.
    var gradientStartCode: String {
        "UnitPoint(x: \(Fmt.num(gradientStart.x)), y: \(Fmt.num(gradientStart.y)))"
    }

    /// The end of a gradient, written as code.
    var gradientEndCode: String {
        "UnitPoint(x: \(Fmt.num(gradientEndPoint.x)), y: \(Fmt.num(gradientEndPoint.y)))"
    }

    /// The font a text part draws with.
    var textFont: Font {
        var font: Font

        if let style = textStyle.textStyle {
            font = .system(style, design: fontDesign.design)
            font = font.weight(fontWeight.weight)
        } else {
            font = .system(size: fontSize, weight: fontWeight.weight, design: fontDesign.design)
        }

        if isItalic {
            font = font.italic()
        }

        return font
    }

    /// The part's colour with its mix and its lightness applied, which is what
    /// every fill, stroke and gradient actually draws.
    var tintColor: Color {
        var color = tint.color

        if let mixTint {
            color = color.mix(with: mixTint.color, by: min(max(mixAmount, 0), 1))
        }

        if lighten > 0.01 {
            color = color.mix(with: .white, by: min(lighten, 1))
        } else if lighten < -0.01 {
            color = color.mix(with: .black, by: min(-lighten, 1))
        }

        return color
    }

    /// That same colour, written as the code that makes it.
    var tintCode: String {
        var code = ".\(tint.codeName)"

        if let mixTint {
            code += ".mix(with: .\(mixTint.codeName), by: \(Fmt.num(min(max(mixAmount, 0), 1))))"
        }

        if lighten > 0.01 {
            code += ".mix(with: .white, by: \(Fmt.num(min(lighten, 1))))"
        } else if lighten < -0.01 {
            code += ".mix(with: .black, by: \(Fmt.num(min(-lighten, 1))))"
        }

        return code
    }

    var name: String {
        switch kind {
        case .text: return "Text “\(text)”"
        case .image: return "Image “\(symbol)”"
        case .photo: return "Photo “\(symbol)”"
        default: return kind.title
        }
    }

    /// The width and height a shape draws at.
    var shapeSize: CGSize {
        switch kind {
        case .capsule, .ellipse:
            return CGSize(width: size, height: size * 0.62)
        case .photo:
            return CGSize(width: size * 1.35, height: size)
        default:
            return CGSize(width: size, height: size)
        }
    }

    /// The frame a drawing is scaled into.
    var drawingSize: CGSize {
        CGSize(width: size, height: size * 0.66)
    }

    init(
        kind: PlaygroundPartKind,
        text: String = "Hello",
        symbol: String = "star.fill",
        tint: PlaygroundTint = .indigo,
        spacing: Double = 12,
        children: [PlaygroundPart] = [],
        fontSize: Double = 28,
        size: Double = 60,
        opacity: Double = 1,
        background: PlaygroundTint? = nil,
        animation: PlaygroundAnimation = .none,
        textStyle: PlaygroundTextStyle = .custom,
        fontWeight: PlaygroundFontWeight = .regular,
        fontDesign: PlaygroundFontDesign = .default,
        isItalic: Bool = false,
        strokes: [PlaygroundStroke] = [],
        lineWidth: Double = 4,
        padding: Double = 0,
        rotation: Double = 0,
        scale: Double = 1,
        offsetX: Double = 0,
        offsetY: Double = 0,
        glass: Bool = false,
        cornerRadius: Double = 18,
        strokeTint: PlaygroundTint? = nil,
        strokeWidth: Double = 2,
        gradientEnd: PlaygroundTint = .purple,
        gradientAngle: Double = 45,
        shadowRadius: Double = 0,
        blurRadius: Double = 0,
        outlineStyle: PlaygroundOutlineStyle = .solid,
        outlineInside: Bool = true,
        alignment: PlaygroundStackAlignment = .center,
        distribution: PlaygroundDistribution = .spacing,
        frameWidth: Double = 0,
        frameHeight: Double = 0,
        fillsWidth: Bool = false,
        fillsHeight: Bool = false,
        mixTint: PlaygroundTint? = nil,
        mixAmount: Double = 0.5,
        lighten: Double = 0
    ) {
        self.kind = kind
        self.text = text
        self.symbol = symbol
        self.tint = tint
        self.spacing = spacing
        self.children = children
        self.fontSize = fontSize
        self.size = size
        self.opacity = opacity
        self.background = background
        self.animation = animation
        self.textStyle = textStyle
        self.fontWeight = fontWeight
        self.fontDesign = fontDesign
        self.isItalic = isItalic
        self.strokes = strokes
        self.lineWidth = lineWidth
        self.padding = padding
        self.rotation = rotation
        self.scale = scale
        self.offsetX = offsetX
        self.offsetY = offsetY
        self.glass = glass
        self.cornerRadius = cornerRadius
        self.strokeTint = strokeTint
        self.strokeWidth = strokeWidth
        self.gradientEnd = gradientEnd
        self.gradientAngle = gradientAngle
        self.shadowRadius = shadowRadius
        self.blurRadius = blurRadius
        self.outlineStyle = outlineStyle
        self.outlineInside = outlineInside
        self.alignment = alignment
        self.distribution = distribution
        self.frameWidth = frameWidth
        self.frameHeight = frameHeight
        self.fillsWidth = fillsWidth
        self.fillsHeight = fillsHeight
        self.mixTint = mixTint
        self.mixAmount = mixAmount
        self.lighten = lighten
    }

    /// A deep copy with new identities, used when code repeats a view.
    func freshCopy() -> PlaygroundPart {
        var copy = self
        copy.id = UUID()
        copy.children = children.map { $0.freshCopy() }
        return copy
    }

    private enum CodingKeys: String, CodingKey {
        case id, kind, text, symbol, tint, spacing, children
        case fontSize, size, opacity, background, animation
        case textStyle, fontWeight, fontDesign, isItalic
        case strokes, lineWidth
        case padding, rotation, scale
        case offsetX, offsetY
        case glass
        case cornerRadius, strokeTint, strokeWidth
        case outlineStyle, outlineInside
        case gradientEnd, gradientAngle
        case shadowRadius, blurRadius
        case alignment, distribution, frameWidth, frameHeight, fillsWidth, fillsHeight
        case mixTint, mixAmount, lighten
    }

    /// Tolerant decoding so documents saved before parts could be styled still load.
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decodeIfPresent(UUID.self, forKey: .id) ?? UUID()
        kind = try container.decode(PlaygroundPartKind.self, forKey: .kind)
        text = try container.decodeIfPresent(String.self, forKey: .text) ?? "Hello"
        symbol = try container.decodeIfPresent(String.self, forKey: .symbol) ?? "star.fill"
        tint = try container.decodeIfPresent(PlaygroundTint.self, forKey: .tint) ?? .indigo
        spacing = try container.decodeIfPresent(Double.self, forKey: .spacing) ?? 12
        children = try container.decodeIfPresent([PlaygroundPart].self, forKey: .children) ?? []
        fontSize = try container.decodeIfPresent(Double.self, forKey: .fontSize) ?? 28
        size = try container.decodeIfPresent(Double.self, forKey: .size) ?? 60
        opacity = try container.decodeIfPresent(Double.self, forKey: .opacity) ?? 1
        background = try container.decodeIfPresent(PlaygroundTint.self, forKey: .background)
        animation = PlaygroundAnimation(rawValue: try container.decodeIfPresent(String.self, forKey: .animation) ?? "") ?? .none
        textStyle = PlaygroundTextStyle(rawValue: try container.decodeIfPresent(String.self, forKey: .textStyle) ?? "") ?? .custom
        fontWeight = PlaygroundFontWeight(rawValue: try container.decodeIfPresent(String.self, forKey: .fontWeight) ?? "") ?? .regular
        fontDesign = PlaygroundFontDesign(rawValue: try container.decodeIfPresent(String.self, forKey: .fontDesign) ?? "") ?? .default
        isItalic = try container.decodeIfPresent(Bool.self, forKey: .isItalic) ?? false
        strokes = try container.decodeIfPresent([PlaygroundStroke].self, forKey: .strokes) ?? []
        lineWidth = try container.decodeIfPresent(Double.self, forKey: .lineWidth) ?? 4
        padding = try container.decodeIfPresent(Double.self, forKey: .padding) ?? 0
        rotation = try container.decodeIfPresent(Double.self, forKey: .rotation) ?? 0
        scale = try container.decodeIfPresent(Double.self, forKey: .scale) ?? 1
        offsetX = try container.decodeIfPresent(Double.self, forKey: .offsetX) ?? 0
        offsetY = try container.decodeIfPresent(Double.self, forKey: .offsetY) ?? 0
        glass = try container.decodeIfPresent(Bool.self, forKey: .glass) ?? false
        cornerRadius = try container.decodeIfPresent(Double.self, forKey: .cornerRadius) ?? 18
        strokeTint = try container.decodeIfPresent(PlaygroundTint.self, forKey: .strokeTint)
        strokeWidth = try container.decodeIfPresent(Double.self, forKey: .strokeWidth) ?? 2
        outlineStyle = PlaygroundOutlineStyle(rawValue: try container.decodeIfPresent(String.self, forKey: .outlineStyle) ?? "") ?? .solid
        outlineInside = try container.decodeIfPresent(Bool.self, forKey: .outlineInside) ?? true
        gradientEnd = try container.decodeIfPresent(PlaygroundTint.self, forKey: .gradientEnd) ?? .purple
        gradientAngle = try container.decodeIfPresent(Double.self, forKey: .gradientAngle) ?? 45
        shadowRadius = try container.decodeIfPresent(Double.self, forKey: .shadowRadius) ?? 0
        blurRadius = try container.decodeIfPresent(Double.self, forKey: .blurRadius) ?? 0
        alignment = PlaygroundStackAlignment(rawValue: try container.decodeIfPresent(String.self, forKey: .alignment) ?? "") ?? .center
        distribution = PlaygroundDistribution(rawValue: try container.decodeIfPresent(String.self, forKey: .distribution) ?? "") ?? .spacing
        frameWidth = try container.decodeIfPresent(Double.self, forKey: .frameWidth) ?? 0
        frameHeight = try container.decodeIfPresent(Double.self, forKey: .frameHeight) ?? 0
        fillsWidth = try container.decodeIfPresent(Bool.self, forKey: .fillsWidth) ?? false
        fillsHeight = try container.decodeIfPresent(Bool.self, forKey: .fillsHeight) ?? false
        mixTint = try container.decodeIfPresent(PlaygroundTint.self, forKey: .mixTint)
        mixAmount = try container.decodeIfPresent(Double.self, forKey: .mixAmount) ?? 0.5
        lighten = try container.decodeIfPresent(Double.self, forKey: .lighten) ?? 0
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(kind, forKey: .kind)
        try container.encode(text, forKey: .text)
        try container.encode(symbol, forKey: .symbol)
        try container.encode(tint, forKey: .tint)
        try container.encode(spacing, forKey: .spacing)
        try container.encode(children, forKey: .children)
        try container.encode(fontSize, forKey: .fontSize)
        try container.encode(size, forKey: .size)
        try container.encode(opacity, forKey: .opacity)
        try container.encodeIfPresent(background, forKey: .background)
        try container.encode(animation, forKey: .animation)
        try container.encode(textStyle, forKey: .textStyle)
        try container.encode(fontWeight, forKey: .fontWeight)
        try container.encode(fontDesign, forKey: .fontDesign)
        try container.encode(isItalic, forKey: .isItalic)
        try container.encode(strokes, forKey: .strokes)
        try container.encode(lineWidth, forKey: .lineWidth)
        try container.encode(padding, forKey: .padding)
        try container.encode(rotation, forKey: .rotation)
        try container.encode(scale, forKey: .scale)
        try container.encode(offsetX, forKey: .offsetX)
        try container.encode(offsetY, forKey: .offsetY)
        try container.encode(glass, forKey: .glass)
        try container.encode(cornerRadius, forKey: .cornerRadius)
        try container.encodeIfPresent(strokeTint, forKey: .strokeTint)
        try container.encode(strokeWidth, forKey: .strokeWidth)
        try container.encode(outlineStyle, forKey: .outlineStyle)
        try container.encode(outlineInside, forKey: .outlineInside)
        try container.encode(gradientEnd, forKey: .gradientEnd)
        try container.encode(gradientAngle, forKey: .gradientAngle)
        try container.encode(shadowRadius, forKey: .shadowRadius)
        try container.encode(blurRadius, forKey: .blurRadius)
        try container.encode(alignment, forKey: .alignment)
        try container.encode(distribution, forKey: .distribution)
        try container.encode(frameWidth, forKey: .frameWidth)
        try container.encode(frameHeight, forKey: .frameHeight)
        try container.encode(fillsWidth, forKey: .fillsWidth)
        try container.encode(fillsHeight, forKey: .fillsHeight)
        try container.encodeIfPresent(mixTint, forKey: .mixTint)
        try container.encode(mixAmount, forKey: .mixAmount)
        try container.encode(lighten, forKey: .lighten)
    }
}

struct PlaygroundDocument: Codable, Equatable {
    var root: PlaygroundPart
    var cornerRadius: Double

    init(root: PlaygroundPart, cornerRadius: Double = 18) {
        self.root = root
        self.cornerRadius = cornerRadius
    }

    static var starter: PlaygroundDocument {
        PlaygroundDocument(
            root: PlaygroundPart(
                kind: .hStack,
                spacing: 16,
                children: [
                    PlaygroundPart(kind: .roundedRectangle, tint: .indigo),
                    PlaygroundPart(kind: .circle, tint: .pink),
                    PlaygroundPart(kind: .text, text: "Hello", tint: .pink)
                ]
            ),
            cornerRadius: 18
        )
    }

    // MARK: - Generated code

    var code: String {
        var lines: [String] = ["var body: some View {"]
        appendCode(for: root, indent: 1, into: &lines)
        lines.append("}")
        return lines.joined(separator: "\n")
    }

    private func appendCode(for part: PlaygroundPart, indent: Int, into lines: inout [String]) {
        let pad = String(repeating: "    ", count: indent)
        let modifierPad = indent + 1
        let modifierPadString = String(repeating: "    ", count: modifierPad)

        if part.isStack {
            let spacing = part.distribution == .spacing ? Fmt.num(part.spacing) : "0"
            let alignment = part.alignment.code(for: part.kind)

            switch part.kind {
            case .vStack:
                lines.append("\(pad)VStack(alignment: \(alignment), spacing: \(spacing)) {")
            case .zStack:
                lines.append("\(pad)ZStack(alignment: \(alignment)) {")
            default:
                lines.append("\(pad)HStack(alignment: \(alignment), spacing: \(spacing)) {")
            }

            appendChildren(of: part, indent: modifierPad, into: &lines)
            lines.append("\(pad)}")

            appendExtras(for: part, pad: modifierPadString, into: &lines)
            return
        }

        switch part.kind {
        case .text:
            lines.append("\(pad)Text(\"\(part.text)\")")

            if let style = part.textStyle.textStyle {
                lines.append("\(modifierPadString).font(.system(\(part.textStyle.code), design: \(part.fontDesign.code)))")
                _ = style
            } else {
                lines.append("\(modifierPadString).font(.system(size: \(Fmt.num(part.fontSize))))")
            }

            if part.fontWeight != .regular {
                lines.append("\(modifierPadString).fontWeight(\(part.fontWeight.code))")
            }

            if part.fontDesign != .default {
                lines.append("\(modifierPadString).fontDesign(\(part.fontDesign.code))")
            }

            if part.isItalic {
                lines.append("\(modifierPadString).italic()")
            }
        case .image:
            lines.append("\(pad)Image(systemName: \"\(part.symbol)\")")
            lines.append("\(modifierPadString).font(.system(size: \(Fmt.num(part.size))))")
            lines.append("\(modifierPadString).foregroundStyle(\(part.tintCode))")
        case .circle, .roundedRectangle, .capsule, .rectangle, .ellipse:
            switch part.kind {
            case .circle:
                lines.append("\(pad)Circle()")
            case .capsule:
                lines.append("\(pad)Capsule()")
            case .rectangle:
                lines.append("\(pad)Rectangle()")
            case .ellipse:
                lines.append("\(pad)Ellipse()")
            default:
                lines.append("\(pad)RoundedRectangle(cornerRadius: \(Fmt.num(part.cornerRadius)))")
            }

            if let strokeTint = part.strokeTint {
                let method = part.outlineInside ? "strokeBorder" : "stroke"
                lines.append("\(modifierPadString).\(method)(.\(strokeTint.codeName), style: \(PlaygroundDocument.outlineStyleCode(part)))")
            } else {
                lines.append("\(modifierPadString).fill(\(part.tintCode))")
            }
            lines.append("\(modifierPadString)\(shapeFrameCode(for: part))")
        case .spacer:
            lines.append("\(pad)Spacer()")
        case .gradient:
            lines.append("\(pad)RoundedRectangle(cornerRadius: \(Fmt.num(part.cornerRadius)))")
            lines.append("\(modifierPadString).fill(.linearGradient(colors: [\(part.tintCode), .\(part.gradientEnd.codeName)], startPoint: \(part.gradientStartCode), endPoint: \(part.gradientEndCode)))")
            lines.append("\(modifierPadString)\(shapeFrameCode(for: part))")
        case .photo:
            lines.append("\(pad)Image(systemName: \"\(part.symbol)\")")
            lines.append("\(modifierPadString).font(.system(size: \(Fmt.num(part.size * 0.34))))")
            lines.append("\(modifierPadString).foregroundStyle(\(part.tintCode))")
            lines.append("\(modifierPadString)\(shapeFrameCode(for: part))")
            lines.append("\(modifierPadString).background(\(part.tintCode).opacity(0.15), in: .rect(cornerRadius: \(Fmt.num(part.cornerRadius))))")
        case .drawing:
            let size = part.drawingSize

            lines.append("\(pad)Path { path in")

            for stroke in part.strokes {
                let points = PlaygroundDocument.sampled(stroke.points)

                guard let first = points.first else { continue }

                lines.append("\(modifierPadString)path.move(to: CGPoint(x: \(Fmt.num(first.x * size.width)), y: \(Fmt.num(first.y * size.height))))")

                if points.count > 1 {
                    lines.append("\(modifierPadString)path.addLines(between: [")

                    for point in points.dropFirst() {
                        lines.append("\(modifierPadString)    CGPoint(x: \(Fmt.num(point.x * size.width)), y: \(Fmt.num(point.y * size.height))),")
                    }

                    lines.append("\(modifierPadString)])")
                }
            }

            lines.append("\(pad)}")
            lines.append("\(modifierPadString).stroke(\(part.tintCode), style: StrokeStyle(lineWidth: \(Fmt.num(part.lineWidth)), lineCap: .round, lineJoin: .round))")
            lines.append("\(modifierPadString).frame(width: \(Fmt.num(size.width)), height: \(Fmt.num(size.height)))")
        case .hStack, .vStack, .zStack:
            break
        }

        appendExtras(for: part, pad: modifierPadString, into: &lines)
    }

    /// The `StrokeStyle` an outline draws with, written as code.
    private static func outlineStyleCode(_ part: PlaygroundPart) -> String {
        if part.outlineStyle.dash.isEmpty {
            return "StrokeStyle(lineWidth: \(Fmt.num(part.strokeWidth)))"
        }

        let dash = part.outlineStyle.dash.map { Fmt.num($0) }.joined(separator: ", ")
        return "StrokeStyle(lineWidth: \(Fmt.num(part.strokeWidth)), lineCap: .round, dash: [\(dash)])"
    }

    /// Thins a stroke down so the generated code stays readable.
    private static func sampled(_ points: [PlaygroundPoint], limit: Int = 40) -> [PlaygroundPoint] {
        guard points.count > limit else { return points }

        let step = Double(points.count - 1) / Double(limit - 1)
        var result: [PlaygroundPoint] = []

        for index in 0..<limit {
            let position = Int((Double(index) * step).rounded())
            result.append(points[min(position, points.count - 1)])
        }

        return result
    }

    /// The frame a shape, gradient or photo draws with: its own size, or the
    /// space it is offered when it fills.
    private func shapeFrameCode(for part: PlaygroundPart) -> String {
        frameLines(
            sizedWidth: part.frameWidth > 0.5 ? part.frameWidth : nil,
            sizedHeight: part.frameHeight > 0.5 ? part.frameHeight : nil,
            fillsWidth: part.fillsWidth,
            fillsHeight: part.fillsHeight,
            natural: part.shapeSize
        )
    }

    /// The frame a part draws with, one axis at a time: a size you set wins,
    /// a fill stretches that axis, and anything left over keeps its natural size.
    private func frameLines(
        sizedWidth: Double?,
        sizedHeight: Double?,
        fillsWidth: Bool,
        fillsHeight: Bool,
        natural: CGSize?
    ) -> String {
        if let sizedWidth, let sizedHeight {
            return ".frame(width: \(Fmt.num(sizedWidth)), height: \(Fmt.num(sizedHeight)))"
        }

        if let sizedWidth {
            let tail = fillsHeight ? "\n    .frame(maxHeight: .infinity)" : ""
            return ".frame(width: \(Fmt.num(sizedWidth)))" + tail
        }

        if let sizedHeight {
            let tail = fillsWidth ? "\n    .frame(maxWidth: .infinity)" : ""
            return ".frame(height: \(Fmt.num(sizedHeight)))" + tail
        }

        if fillsWidth && fillsHeight {
            return ".frame(maxWidth: .infinity, maxHeight: .infinity)"
        }

        if fillsWidth {
            return ".frame(maxWidth: .infinity)"
        }

        if fillsHeight {
            return ".frame(maxHeight: .infinity)"
        }

        guard let natural else { return "" }
        return ".frame(width: \(Fmt.num(natural.width)), height: \(Fmt.num(natural.height)))"
    }

    /// The `.frame` a part asks for, or nothing when it sizes itself.
    private func frameCode(for part: PlaygroundPart) -> String? {
        // A shape, gradient or photo already carries its own frame above.
        if part.kind.isShape || part.kind == .gradient || part.kind == .photo {
            return nil
        }

        if part.frameWidth > 0.5 || part.frameHeight > 0.5 || part.fillsWidth || part.fillsHeight {
            return frameLines(
                sizedWidth: part.frameWidth > 0.5 ? part.frameWidth : nil,
                sizedHeight: part.frameHeight > 0.5 ? part.frameHeight : nil,
                fillsWidth: part.fillsWidth,
                fillsHeight: part.fillsHeight,
                natural: nil
            )
        }

        return nil
    }

    /// The children of a stack, written as code, with the spacers a
    /// distribution needs between them.
    private func appendChildren(of part: PlaygroundPart, indent: Int, into lines: inout [String]) {
        let pad = String(repeating: "    ", count: indent)
        let needsSpacers = part.distribution.needsInnerSpacers

        if part.distribution.needsLeadingSpacer {
            lines.append("\(pad)Spacer()")
        }

        for (index, child) in part.children.enumerated() {
            appendCode(for: child, indent: indent, into: &lines)

            if needsSpacers, index < part.children.count - 1 {
                lines.append("\(pad)Spacer()")
            }
        }

        if part.distribution.needsTrailingSpacer {
            lines.append("\(pad)Spacer()")
        }
    }

    private func appendExtras(for part: PlaygroundPart, pad: String, into lines: inout [String]) {
        if let frame = frameCode(for: part) {
            lines.append("\(pad)\(frame)")
        }

        if part.padding > 0.5 {
            lines.append("\(pad).padding(\(Fmt.num(part.padding)))")
        }

        if part.opacity < 0.99 {
            lines.append("\(pad).opacity(\(Fmt.num(part.opacity)))")
        }

        if let background = part.background, part.kind != .spacer {
            lines.append("\(pad).padding(8)")
            lines.append("\(pad).background(.\(background.codeName).opacity(0.18), in: .rect(cornerRadius: 12))")
        }

        if part.scale != 1 {
            lines.append("\(pad).scaleEffect(\(Fmt.num(part.scale)))")
        }

        if part.rotation != 0 {
            lines.append("\(pad).rotationEffect(.degrees(\(Fmt.num(part.rotation))))")
        }

        if part.offsetX != 0 || part.offsetY != 0 {
            lines.append("\(pad).offset(x: \(Fmt.num(part.offsetX)), y: \(Fmt.num(part.offsetY)))")
        }

        if part.glass {
            lines.append("\(pad).glassEffect(.regular, in: .rect(cornerRadius: 16))")
        }

        if part.shadowRadius > 0.01 {
            lines.append("\(pad).shadow(color: .black.opacity(0.2), radius: \(Fmt.num(part.shadowRadius)), y: \(Fmt.num(part.shadowRadius / 3)))")
        }

        if part.blurRadius > 0.01 {
            lines.append("\(pad).blur(radius: \(Fmt.num(part.blurRadius)))")
        }

        guard part.animation != .none else { return }

        let inner = pad + "    "
        lines.append("\(pad).phaseAnimator([false, true]) { content, phase in")
        lines.append("\(inner)\(part.animation.effectCode)")
        lines.append("\(pad)} animation: { _ in")
        lines.append("\(inner)\(part.animation.curveCode)")
        lines.append("\(pad)}")
    }

    // MARK: - Persistence

    private static let storageKey = "playground.document"

    static func load() -> PlaygroundDocument {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode(PlaygroundDocument.self, from: data) else {
            return .starter
        }
        return decoded
    }

    static func save(_ document: PlaygroundDocument) {
        guard let data = try? JSONEncoder().encode(document) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }

    private enum CodingKeys: String, CodingKey {
        case root, cornerRadius
        // The flat shape saved before stacks could nest.
        case axis, spacing, parts
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        cornerRadius = try container.decodeIfPresent(Double.self, forKey: .cornerRadius) ?? 18

        if let root = try container.decodeIfPresent(PlaygroundPart.self, forKey: .root) {
            self.root = root
            return
        }

        let axis = try container.decodeIfPresent(String.self, forKey: .axis) ?? "horizontal"
        let spacing = try container.decodeIfPresent(Double.self, forKey: .spacing) ?? 16
        let parts = try container.decodeIfPresent([PlaygroundPart].self, forKey: .parts) ?? []
        root = PlaygroundPart(
            kind: axis == "vertical" ? .vStack : .hStack,
            spacing: spacing,
            children: parts
        )
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(root, forKey: .root)
        try container.encode(cornerRadius, forKey: .cornerRadius)
    }
}
