//
//  InteractiveDemos.swift
//  SwiftUI Visual Guide
//

import SwiftUI

// MARK: - Foundations

struct StackDemo: View {
    let horizontal: Bool
    let spacing: Double

    private let tints: [Color] = [.indigo, .pink, .teal]

    var body: some View {
        Group {
            if horizontal {
                HStack(spacing: CGFloat(spacing)) { squares }
            } else {
                VStack(spacing: CGFloat(spacing)) { squares }
            }
        }
    }

    private var squares: some View {
        ForEach(0..<3, id: \.self) { index in
            RoundedRectangle(cornerRadius: 12)
                .fill(tints[index])
                .frame(width: 52, height: 52)
        }
    }
}

// MARK: - Layout

struct GridDemo: View {
    let columns: Int
    let spacing: Double

    var body: some View {
        LazyVGrid(
            columns: Array(repeating: GridItem(.flexible(), spacing: CGFloat(spacing)), count: columns),
            spacing: CGFloat(spacing)
        ) {
            ForEach(0..<9, id: \.self) { index in
                RoundedRectangle(cornerRadius: 10)
                    .fill(.teal.opacity(0.85))
                    .frame(height: 52)
                    .overlay {
                        Text("\(index + 1)")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(.white)
                    }
            }
        }
        .frame(maxWidth: 300)
    }
}

struct TintCard: View {
    let index: Int

    private let tints: [Color] = [.teal, .indigo, .pink, .orange, .purple, .blue]

    var body: some View {
        RoundedRectangle(cornerRadius: 18)
            .fill(tints[index % tints.count].opacity(0.85))
            .frame(width: 110, height: 140)
            .overlay {
                Text("\(index + 1)")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
            }
    }
}

// MARK: - Controls

/// The button styles the Buttons lesson lists, in the order its menu shows them.
enum DemoButtonStyle: Int, CaseIterable, Identifiable {
    case bordered, prominent, plain, borderless, glass, glassProminent

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .bordered: return "Bordered"
        case .prominent: return "Prominent"
        case .plain: return "Plain"
        case .borderless: return "Borderless"
        case .glass: return "Glass"
        case .glassProminent: return "Glass prominent"
        }
    }

    /// The name the generated code uses.
    var code: String {
        switch self {
        case .bordered: return "bordered"
        case .prominent: return "borderedProminent"
        case .plain: return "plain"
        case .borderless: return "borderless"
        case .glass: return "glass"
        case .glassProminent: return "glassProminent"
        }
    }

    /// Whether the style draws a bezel of its own behind the label. Plain and
    /// borderless draw nothing, so the label's own fill is the whole button.
    var drawsBezel: Bool {
        switch self {
        case .bordered, .prominent, .glass, .glassProminent: return true
        case .plain, .borderless: return false
        }
    }
}

/// The outlines a button can take, matched by `.buttonBorderShape` and by the
/// chip drawn inside the label.
enum DemoBorderShape: Int, CaseIterable, Identifiable {
    case rounded, capsule, square

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .rounded: return "Rounded"
        case .capsule: return "Capsule"
        case .square: return "Square"
        }
    }

    /// The outline the style's own bezel takes.
    func borderShape(radius: Double) -> ButtonBorderShape {
        switch self {
        case .rounded: return .roundedRectangle(radius: CGFloat(radius))
        case .capsule: return .capsule
        case .square: return .roundedRectangle(radius: 0)
        }
    }

    /// The same outline, written the way the snippet shows it.
    func borderShapeCode(radius: Double) -> String {
        switch self {
        case .rounded: return ".roundedRectangle(radius: \(Fmt.num(radius)))"
        case .capsule: return ".capsule"
        case .square: return ".roundedRectangle(radius: 0)"
        }
    }

    /// The chip the label fills.
    func chipShape(radius: Double) -> AnyShape {
        switch self {
        case .rounded: return AnyShape(RoundedRectangle(cornerRadius: CGFloat(radius)))
        case .capsule: return AnyShape(Capsule())
        case .square: return AnyShape(RoundedRectangle(cornerRadius: 0))
        }
    }

    /// The same chip, written the way the snippet shows it.
    func chipCode(radius: Double) -> String {
        switch self {
        case .rounded: return ".rect(cornerRadius: \(Fmt.num(radius)))"
        case .capsule: return ".capsule"
        case .square: return ".rect(cornerRadius: 0)"
        }
    }

    /// Only the rounded shape has corners for the radius slider to move.
    var usesRadius: Bool { self == .rounded }
}

/// The size presets a button can take, plus a custom size the reader sets.
enum DemoButtonSize: Int, CaseIterable, Identifiable {
    case mini, small, regular, large, extraLarge, custom

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .mini: return "Mini"
        case .small: return "Small"
        case .regular: return "Regular"
        case .large: return "Large"
        case .extraLarge: return "Extra large"
        case .custom: return "Custom"
        }
    }

    /// The padding for the preset, or the reader's own numbers when it is custom.
    func padding(customX: Double, customY: Double) -> (width: Double, height: Double) {
        switch self {
        case .mini: return (10, 6)
        case .small: return (14, 8)
        case .regular: return (20, 12)
        case .large: return (26, 16)
        case .extraLarge: return (32, 20)
        case .custom: return (customX, customY)
        }
    }

    /// The system size the preset maps to, so the label scales with it.
    var controlSize: ControlSize {
        switch self {
        case .mini: return .mini
        case .small: return .small
        case .regular, .custom: return .regular
        case .large: return .large
        case .extraLarge: return .extraLarge
        }
    }

    /// The snippet's `.controlSize` name. A custom size keeps the regular text
    /// and takes its padding from the reader's sliders instead.
    var controlSizeCode: String {
        switch self {
        case .mini: return "mini"
        case .small: return "small"
        case .regular, .custom: return "regular"
        case .large: return "large"
        case .extraLarge: return "extraLarge"
        }
    }
}

/// The colours a button can be tinted, as `.tint()` and as the label's fill.
enum DemoButtonTint: Int, CaseIterable, Identifiable {
    case indigo, pink, teal, orange, green, purple, red, grey

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .indigo: return "Indigo"
        case .pink: return "Pink"
        case .teal: return "Teal"
        case .orange: return "Orange"
        case .green: return "Green"
        case .purple: return "Purple"
        case .red: return "Red"
        case .grey: return "Grey"
        }
    }

    var code: String {
        switch self {
        case .indigo: return "indigo"
        case .pink: return "pink"
        case .teal: return "teal"
        case .orange: return "orange"
        case .green: return "green"
        case .purple: return "purple"
        case .red: return "red"
        case .grey: return "gray"
        }
    }

    var color: Color {
        switch self {
        case .indigo: return .indigo
        case .pink: return .pink
        case .teal: return .teal
        case .orange: return .orange
        case .green: return .green
        case .purple: return .purple
        case .red: return .red
        case .grey: return .gray
        }
    }
}

/// Everything a set of lesson controls says about one button. Both the live
/// demo and the snippet under it read this, so the two cannot drift apart.
struct ButtonLook {
    let style: DemoButtonStyle
    let border: DemoBorderShape
    let size: DemoButtonSize
    let tint: DemoButtonTint
    let radius: Double
    let horizontalPadding: Double
    let verticalPadding: Double
    let showsIcon: Bool

    init(values: DemoValues) {
        style = DemoButtonStyle(rawValue: values.choice) ?? .bordered
        border = DemoBorderShape(rawValue: values.borderShape) ?? .rounded
        size = DemoButtonSize(rawValue: values.sizeIndex) ?? .regular
        tint = DemoButtonTint(rawValue: values.tintIndex) ?? .indigo
        radius = values.radius

        let padding = size.padding(customX: values.widthPadding, customY: values.heightPadding)
        horizontalPadding = padding.width
        verticalPadding = padding.height

        showsIcon = values.isOn
    }

    /// The label on its own: a bezel style draws the button around it, and the
    /// glass style gives it the Liquid Glass capsule that contains it.
    var code: String {
        var lines = [
            "@State private var taps = 0",
            "",
            "Button {",
            "    withAnimation(.snappy) { taps += 1 }",
            "} label: {",
            showsIcon
                ? "    Label(\"Tap\", systemImage: \"hand.tap\")"
                : "    Text(\"Tap\")"
        ]

        if style.drawsBezel {
            // The system draws the button itself: the outline, the size and the
            // tint are its own, so the label only gains padding when it is given
            // a custom size.
            if size == .custom {
                lines.append("        .padding(.horizontal, \(Fmt.num(horizontalPadding)))")
                lines.append("        .padding(.vertical, \(Fmt.num(verticalPadding)))")
            }

            lines.append("}")
            lines.append(".buttonStyle(.\(style.code))")
            lines.append(".buttonBorderShape(\(border.borderShapeCode(radius: radius)))")

            if size != .custom {
                lines.append(".controlSize(.\(size.controlSizeCode))")
            }

            lines.append(".tint(.\(tint.code))")
        } else {
            // Plain and borderless draw nothing, so the label carries the chip.
            lines.append("        .padding(.horizontal, \(Fmt.num(horizontalPadding)))")
            lines.append("        .padding(.vertical, \(Fmt.num(verticalPadding)))")
            lines.append("        .foregroundStyle(.white)")
            lines.append("        .background(.\(tint.code), in: \(border.chipCode(radius: radius)))")
            lines.append("}")
            lines.append(".buttonStyle(.\(style.code))")
            lines.append(".tint(.\(tint.code))")
        }

        lines.append("")
        lines.append("Text(\"Tapped \\(taps) times\")")
        lines.append("    .font(.caption)")
        lines.append("    .foregroundStyle(.secondary)")

        return lines.joined(separator: "\n")
    }
}

struct ButtonDemo: View {
    var values: DemoValues = DemoValues()

    @State private var taps = 0

    private var look: ButtonLook { ButtonLook(values: values) }

    var body: some View {
        VStack(spacing: 14) {
            styledButton

            Text("Tapped \(taps) times")
                .font(.caption)
                .foregroundStyle(.secondary)
                .contentTransition(.numericText())
        }
    }

    @ViewBuilder
    private var styledButton: some View {
        switch look.style {
        case .bordered:
            systemButton.buttonStyle(.bordered)
        case .prominent:
            systemButton.buttonStyle(.borderedProminent)
        case .glass:
            systemButton.buttonStyle(.glass)
        case .glassProminent:
            systemButton.buttonStyle(.glassProminent)
        case .plain:
            chipButton.buttonStyle(.plain)
        case .borderless:
            chipButton.buttonStyle(.borderless)
        }
    }

    /// A bezel style draws the whole button, so the label stays plain — with
    /// the reader's own padding when the size is set to Custom.
    private var systemButton: some View {
        Button {
            withAnimation(.snappy) { taps += 1 }
        } label: {
            if look.size == .custom {
                labelContent
                    .padding(.horizontal, CGFloat(look.horizontalPadding))
                    .padding(.vertical, CGFloat(look.verticalPadding))
            } else {
                labelContent
            }
        }
        .buttonBorderShape(look.border.borderShape(radius: look.radius))
        .controlSize(look.size.controlSize)
        .tint(look.tint.color)
    }

    /// Plain and borderless draw nothing themselves, so the label fills a chip
    /// in the chosen shape, size and colour.
    private var chipButton: some View {
        Button {
            withAnimation(.snappy) { taps += 1 }
        } label: {
            labelContent
                .padding(.horizontal, CGFloat(look.horizontalPadding))
                .padding(.vertical, CGFloat(look.verticalPadding))
                .foregroundStyle(.white)
                .background(look.tint.color, in: look.border.chipShape(radius: look.radius))
        }
        .tint(look.tint.color)
    }

    private var labelContent: AnyView {
        look.showsIcon
            ? AnyView(Label("Tap", systemImage: "hand.tap"))
            : AnyView(Text("Tap"))
    }
}

struct ToggleSliderDemo: View {
    @State private var lightsOn = true
    @State private var level = 0.6

    var body: some View {
        VStack(spacing: 22) {
            HStack(spacing: 14) {
                Image(systemName: lightsOn ? "sun.max.fill" : "moon.fill")
                    .font(.title2)
                    .foregroundStyle(lightsOn ? Color.orange : Color.indigo)
                    .frame(width: 30)

                Toggle("Lights", isOn: $lightsOn)
                    .labelsHidden()
                    .tint(.orange)
            }

            Slider(value: $level)
                .tint(.orange)
                .frame(width: 230)

            RoundedRectangle(cornerRadius: 6)
                .fill(.orange)
                .frame(width: CGFloat(220 * level), height: 10)
                .frame(width: 220, alignment: .leading)
        }
    }
}

struct TextFieldDemo: View {
    @State private var name = ""

    var body: some View {
        VStack(spacing: 18) {
            TextField("Your name", text: $name)
                .textFieldStyle(.roundedBorder)
                .autocorrectionDisabled()
                .frame(width: 240)

            Text(name.isEmpty ? "Start typing…" : "Hello, \(name)!")
                .font(.title3.weight(.semibold))
                .foregroundStyle(name.isEmpty ? Color.secondary : Color.primary)
                .animation(.snappy, value: name)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .padding(.horizontal, 20)
        }
    }
}

enum DemoShape: String, CaseIterable, Identifiable {
    case circle, square, capsule

    var id: String { rawValue }

    var title: String { rawValue.capitalized }

    /// Each shape is drawn in the frame that makes it recognisable. A capsule in a
    /// square frame has no straight sides left, so it looks exactly like a circle —
    /// which is why the capsule gets a wide, short frame of its own.
    var size: CGSize {
        switch self {
        case .circle, .square: return CGSize(width: 88, height: 88)
        case .capsule: return CGSize(width: 156, height: 76)
        }
    }

    var shape: AnyShape {
        switch self {
        case .circle: return AnyShape(Circle())
        case .square: return AnyShape(RoundedRectangle(cornerRadius: 8))
        case .capsule: return AnyShape(Capsule())
        }
    }
}

struct PickerDemo: View {
    /// 0 segmented, 1 menu, 2 wheel, 3 inline — set by the lesson's style control.
    var styleIndex: Int = 0

    @State private var shape: DemoShape = .circle

    var body: some View {
        VStack(spacing: 12) {
            picker

            shape.shape
                .fill(.orange)
                .frame(width: shape.size.width, height: shape.size.height)
                .animation(.snappy(duration: 0.3), value: shape)
        }
    }

    @ViewBuilder
    private var picker: some View {
        switch styleIndex {
        case 1:
            Picker("Shape", selection: $shape) { options }
                .pickerStyle(.menu)
                .tint(.orange)

        case 2:
            Picker("Shape", selection: $shape) { options }
                .pickerStyle(.wheel)
                .frame(height: 100)
                .clipped()

        case 3:
            // `.inline` draws the options as rows, so it belongs inside a Form or List.
            List {
                Section("Shape") {
                    Picker("Shape", selection: $shape) { options }
                        .pickerStyle(.inline)
                }
            }
            .listStyle(.insetGrouped)
            .scrollDisabled(true)
            .scrollContentBackground(.hidden)
            .frame(height: 126)
            .clipShape(.rect(cornerRadius: 14))

        default:
            Picker("Shape", selection: $shape) { options }
                .pickerStyle(.segmented)
                .frame(width: 270)
        }
    }

    @ViewBuilder
    private var options: some View {
        ForEach(DemoShape.allCases, id: \.self) { option in
            Text(option.title).tag(option)
        }
    }
}

// MARK: - Motion

struct AnimateDemo: View {
    let values: DemoValues

    @State private var pass = 0

    private var even: Bool { pass.isMultiple(of: 2) }

    var body: some View {
        VStack(spacing: 22) {
            subject
                .offset(x: even ? -64 : 64)
                .scaleEffect(even ? 1 : 1.08)
                .animation(MotionChapter.motionCurve(values.animationStyle), value: pass)

            Button("Animate") {
                pass += 1
            }
            .buttonStyle(.borderedProminent)
            .tint(.purple)
        }
        .frame(maxWidth: .infinity)
        .onChange(of: values.animationStyle) { _, _ in
            // Picking a curve plays it straight away, so each button shows itself.
            pass += 1
        }
        .onChange(of: values.textTransition) { _, _ in
            // A text effect needs the text to change to show itself too.
            pass += 1
        }
    }

    @ViewBuilder
    private var subject: some View {
        switch values.previewSubject {
        case 1:
            Circle()
                .fill(.purple)
                .frame(width: 100, height: 100)

        case 2:
            Text(values.textTransition == 0 ? "\(pass)" : (even ? "Animate" : "SwiftUI"))
                .font(.system(size: 30, weight: .bold))
                .foregroundStyle(.purple)
                .contentTransition(MotionChapter.textContentTransition(values.textTransition))

        case 3:
            Image(systemName: "wand.and.stars")
                .font(.system(size: 54))
                .foregroundStyle(.purple)

        case 4:
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(uiColor: .secondarySystemBackground))
                .frame(width: 140, height: 84)
                .overlay {
                    Text("Card")
                        .font(.headline)
                        .foregroundStyle(.purple)
                }

        default:
            RoundedRectangle(cornerRadius: 24)
                .fill(.purple)
                .frame(width: 100, height: 100)
        }
    }
}

struct SpringDemo: View {
    @State private var moved = false

    var body: some View {
        VStack(spacing: 26) {
            Circle()
                .fill(.pink)
                .frame(width: 68, height: 68)
                .offset(x: moved ? 86 : -86)
                .animation(.spring(response: 0.42, dampingFraction: 0.5), value: moved)

            Button("Bounce") {
                moved.toggle()
            }
            .buttonStyle(.bordered)
            .tint(.pink)
        }
    }
}

struct TransitionDemo: View {
    @State private var shown = true

    var body: some View {
        VStack(spacing: 22) {
            ZStack {
                if shown {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(.purple)
                        .frame(width: 210, height: 110)
                        .overlay {
                            Text("Hello")
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                        .transition(.scale.combined(with: .opacity))
                }
            }
            .frame(height: 120)

            Button(shown ? "Remove" : "Insert") {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                    shown.toggle()
                }
            }
            .buttonStyle(.borderedProminent)
            .tint(.purple)
        }
    }
}

// MARK: - Data

struct StateDemo: View {
    @State private var count = 0

    var body: some View {
        VStack(spacing: 16) {
            Text("\(count)")
                .font(.system(size: 54, weight: .bold, design: .rounded))
                .contentTransition(.numericText())

            HStack(spacing: 14) {
                Button {
                    withAnimation(.snappy) { count -= 1 }
                } label: {
                    Image(systemName: "minus")
                        .font(.title3.bold())
                        .frame(width: 48, height: 42)
                }
                .buttonStyle(.bordered)
                .tint(.blue)

                Button {
                    withAnimation(.snappy) { count += 1 }
                } label: {
                    Image(systemName: "plus")
                        .font(.title3.bold())
                        .frame(width: 48, height: 42)
                }
                .buttonStyle(.borderedProminent)
                .tint(.blue)
            }
        }
    }
}

struct RatingStars: View {
    @Binding var rating: Int

    var body: some View {
        HStack(spacing: 10) {
            ForEach(1...5, id: \.self) { index in
                Image(systemName: index <= rating ? "star.fill" : "star")
                    .font(.title2)
                    .foregroundStyle(.yellow)
                    .onTapGesture { rating = index }
            }
        }
    }
}

struct BindingDemo: View {
    @State private var rating = 3

    var body: some View {
        VStack(spacing: 16) {
            Text(rating >= 4 ? "Loving it" : (rating >= 2 ? "It's okay" : "Not for me"))
                .font(.headline)

            RatingStars(rating: $rating)
                .animation(.snappy, value: rating)
        }
    }
}

struct ForEachDemo: View {
    @State private var favourites: Set<String> = ["Grids"]

    private let items = ["Layers", "Grids", "Motion", "Data"]

    var body: some View {
        VStack(spacing: 10) {
            ForEach(items, id: \.self) { item in
                HStack {
                    Text(item)
                        .font(.subheadline.weight(.medium))
                    Spacer()
                    Button {
                        withAnimation(.snappy) { toggle(item) }
                    } label: {
                        Image(systemName: favourites.contains(item) ? "heart.fill" : "heart")
                            .foregroundStyle(.pink)
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color(uiColor: .secondarySystemBackground), in: .rect(cornerRadius: 14))
            }
        }
        .frame(width: 280)
    }

    private func toggle(_ item: String) {
        if favourites.contains(item) {
            favourites.remove(item)
        } else {
            favourites.insert(item)
        }
    }
}


#Preview("Lesson demos") {
    ScrollView {
        VStack(spacing: 26) {
            StackDemo(horizontal: true, spacing: 12)
            StackDemo(horizontal: false, spacing: 12)
            GridDemo(columns: 3, spacing: 8)
            TintCard(index: 0)
            ButtonDemo()
            ToggleSliderDemo()
            TextFieldDemo()
            PickerDemo(styleIndex: 0)
            AnimateDemo(values: DemoValues())
            SpringDemo()
            TransitionDemo()
            StateDemo()
            RatingStars(rating: .constant(3))
            BindingDemo()
            ForEachDemo()
        }
        .padding(20)
    }
    .previewStores()
}
