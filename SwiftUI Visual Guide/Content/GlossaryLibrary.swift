//
//  GlossaryLibrary.swift
//  SwiftUI Visual Guide
//

import SwiftUI

private func glText(_ text: String = "SwiftUI", size: CGFloat = 22) -> Text {
    Text(text).font(.system(size: size, weight: .semibold, design: .rounded))
}

private let glParagraph = "SwiftUI describes the view you want, then lays it out for you."

private let glColours: [Color] = [.indigo, .pink, .teal, .orange, .purple]
private let glColourNames = ["Indigo", "Pink", "Teal", "Orange", "Purple"]

private func glPick<T>(_ options: [T], _ index: Int) -> T {
    options[min(max(index, 0), options.count - 1)]
}

private func glBlock(_ color: Color, side: CGFloat = 64) -> some View {
    RoundedRectangle(cornerRadius: 14)
        .fill(color)
        .frame(width: side, height: side)
}

/// The live example behind each cheat sheet entry, plus the lesson that teaches it.
/// Most entries have a visible example and something to change or tap; the newest
/// APIs show their code even where a still example cannot demonstrate the effect.
enum GlossaryLibrary {
    private static func d(
        _ params: [ParamSpec] = [],
        _ initial: DemoValues = DemoValues(),
        lesson: String? = nil,
        view: @escaping (DemoValues) -> AnyView
    ) -> GlossaryDemo {
        GlossaryDemo(params: params, initial: initial, view: view, lessonID: lesson)
    }

    static func demo(for name: String) -> GlossaryDemo? {
        switch name {
        // MARK: - Views
        case "Text":
            return d(
                [.text("Message", \DemoValues.text), .slider("Size", \DemoValues.fontSize, 14...40, 1)],
                DemoValues(fontSize: 28, text: "Hello, SwiftUI"),
                lesson: "foundations.text"
            ) { v in
                AnyView(
                    Text(v.text)
                        .font(.system(size: v.fontSize, weight: .semibold, design: .rounded))
                        .multilineTextAlignment(.center)
                        .padding(20)
                )
            }

        case "Label":
            return d([.slider("Icon size", \DemoValues.fontSize, 14...34, 1)], DemoValues(fontSize: 24)) { v in
                AnyView(
                    Label("Favourite", systemImage: "heart.fill")
                        .font(.system(size: v.fontSize, weight: .semibold))
                        .foregroundStyle(Theme.accent)
                )
            }

        case "Image":
            return d(
                [.text("Symbol name", \DemoValues.text), .slider("Size", \DemoValues.fontSize, 20...80, 1)],
                DemoValues(fontSize: 56, text: "star.fill"),
                lesson: "foundations.symbols"
            ) { v in
                AnyView(
                    Image(systemName: v.text)
                        .font(.system(size: v.fontSize))
                        .foregroundStyle(.indigo)
                        .symbolRenderingMode(.hierarchical)
                )
            }

        case "Button":
            return d([.slider("Corner radius", \DemoValues.radius, 0...30, 1)], DemoValues(radius: 14), lesson: "controls.button") { v in
                AnyView(ButtonDemo(cornerRadius: v.radius))
            }

        case "Toggle":
            return d(lesson: "controls.toggle") { _ in AnyView(GlossaryToggleView()) }

        case "Slider":
            return d(lesson: "controls.toggle") { _ in AnyView(GlossarySliderView()) }

        case "Stepper":
            return d { _ in AnyView(GlossaryStepperView()) }

        case "TextField":
            return d(lesson: "controls.textfield") { _ in AnyView(TextFieldDemo()) }

        case "SecureField":
            return d { _ in AnyView(GlossarySecureFieldView()) }

        case "TextEditor":
            return d { _ in AnyView(GlossaryTextEditorView()) }

        case "Picker":
            return d(lesson: "controls.picker") { _ in AnyView(PickerDemo()) }

        case "DatePicker":
            return d { _ in AnyView(GlossaryDatePickerView()) }

        case "ProgressView":
            return d([.slider("Progress", \DemoValues.opacity, 0...1, 0.05)], DemoValues(opacity: 0.6)) { v in
                AnyView(
                    VStack(spacing: 14) {
                        ProgressView(value: v.opacity)
                            .progressViewStyle(.linear)
                            .frame(width: 210)
                        ProgressView()
                    }
                )
            }

        case "Menu":
            return d { _ in
                AnyView(
                    Menu("Options") {
                        Button("Rename") { }
                        Button("Duplicate") { }
                        Button("Delete", role: .destructive) { }
                    }
                    .buttonStyle(.bordered)
                    .tint(Theme.accent)
                )
            }

        case "Link":
            return d { _ in
                AnyView(
                    Link("Open the Apple developer site", destination: URL(string: "https://developer.apple.com")!)
                        .font(.subheadline.weight(.semibold))
                        .padding(10)
                        .background(Theme.accent.opacity(0.10), in: .rect(cornerRadius: 12))
                )
            }

        case "Divider":
            return d([.slider("Space", \DemoValues.padding, 0...30, 1)], DemoValues(padding: 12)) { v in
                AnyView(
                    VStack(spacing: v.padding) {
                        Text("Above the rule").font(.subheadline)
                        Divider()
                        Text("Below the rule").font(.subheadline)
                    }
                    .padding(.horizontal, 40)
                )
            }

        // MARK: - Text & typography
        case ".font":
            return d([.choice("Style", \DemoValues.choice, ["Title", "Body", "Caption"])], lesson: "foundations.text") { v in
                AnyView(
                    Text("SwiftUI")
                        .font(glPick([Font.title, .body, .caption], v.choice))
                )
            }

        case ".fontWeight":
            return d([.choice("Weight", \DemoValues.choice, ["Light", "Regular", "Semi", "Heavy"])]) { v in
                AnyView(
                    Text("SwiftUI")
                        .font(.system(size: 24))
                        .fontWeight(glPick([Font.Weight.light, .regular, .semibold, .heavy], v.choice))
                )
            }

        case ".fontDesign":
            return d([.choice("Design", \DemoValues.choice, ["Default", "Serif", "Rounded", "Mono"])]) { v in
                AnyView(
                    Text("SwiftUI")
                        .font(.system(size: 24, design: glPick([Font.Design.default, .serif, .rounded, .monospaced], v.choice)))
                )
            }

        case ".bold":
            return d([.toggle("Bold", \DemoValues.isOn)], DemoValues(isOn: true)) { v in
                if v.isOn {
                    return AnyView(Text("SwiftUI").font(.system(size: 24)).bold())
                }
                return AnyView(Text("SwiftUI").font(.system(size: 24)))
            }

        case ".italic":
            return d([.toggle("Italic", \DemoValues.isOn)], DemoValues(isOn: true)) { v in
                if v.isOn {
                    return AnyView(Text("SwiftUI").font(.system(size: 24)).italic())
                }
                return AnyView(Text("SwiftUI").font(.system(size: 24)))
            }

        case ".underline":
            return d([.toggle("Underline", \DemoValues.isOn)], DemoValues(isOn: true)) { v in
                AnyView(Text("SwiftUI").font(.system(size: 24)).underline(v.isOn, color: .blue))
            }

        case ".strikethrough":
            return d([.toggle("Strike through", \DemoValues.isOn)], DemoValues(isOn: true)) { v in
                AnyView(Text("Ship it").font(.system(size: 24)).strikethrough(v.isOn))
            }

        case ".foregroundStyle":
            return d([.choice("Style", \DemoValues.choice, ["Primary", "Secondary", "Gray"])]) { v in
                AnyView(
                    Text("SwiftUI")
                        .font(.system(size: 24))
                        .foregroundStyle(glPick([Color.primary, Color.secondary, Color.gray], v.choice))
                )
            }

        case ".kerning":
            return d([.slider("Kerning", \DemoValues.kerning, 0...12, 1)], DemoValues(kerning: 6)) { v in
                AnyView(glText("SWIFTUI", size: 18).kerning(v.kerning))
            }

        case ".tracking":
            return d([.slider("Tracking", \DemoValues.tracking, 0...12, 1)], DemoValues(tracking: 6)) { v in
                AnyView(glText("SWIFTUI", size: 18).tracking(v.tracking))
            }

        case ".lineSpacing":
            return d([.slider("Line spacing", \DemoValues.lineGap, 0...20, 1)], DemoValues(lineGap: 8)) { v in
                AnyView(
                    Text(glParagraph)
                        .font(.system(size: 14))
                        .lineSpacing(v.lineGap)
                        .frame(width: 150)
                )
            }

        case ".multilineTextAlignment":
            return d([.choice("Align", \DemoValues.choice, ["Leading", "Center", "Trailing"])]) { v in
                AnyView(
                    Text(glParagraph)
                        .font(.system(size: 14))
                        .multilineTextAlignment(glPick([TextAlignment.leading, .center, .trailing], v.choice))
                        .frame(width: 150)
                )
            }

        case ".lineLimit":
            return d([.stepper("Lines", \DemoValues.count, 1...4)], DemoValues(count: 2)) { v in
                AnyView(
                    Text(glParagraph)
                        .font(.system(size: 14))
                        .lineLimit(v.count)
                        .frame(width: 150)
                )
            }

        case ".truncationMode":
            return d([.choice("Truncate", \DemoValues.choice, ["Tail", "Middle", "Head"])]) { v in
                AnyView(
                    Text("SwiftUIVisualGuide.swift")
                        .font(.system(size: 14, design: .monospaced))
                        .lineLimit(1)
                        .truncationMode(glPick([Text.TruncationMode.tail, .middle, .head], v.choice))
                        .frame(width: 130)
                )
            }

        case ".minimumScaleFactor":
            return d([.slider("Min scale", \DemoValues.scale, 0.2...1, 0.05)], DemoValues(scale: 0.5)) { v in
                AnyView(
                    Text("Responsive headline")
                        .font(.system(size: 24, weight: .semibold, design: .rounded))
                        .lineLimit(1)
                        .minimumScaleFactor(v.scale)
                        .frame(width: 130)
                )
            }

        case ".textCase":
            return d([.choice("Case", \DemoValues.choice, ["None", "Upper", "Lower"])]) { v in
                let cases: [Text.Case?] = [nil, .uppercase, .lowercase]
                return AnyView(
                    Text("SwiftUI guide")
                        .font(.system(size: 18))
                        .textCase(cases[min(max(v.choice, 0), 2)])
                )
            }

        case ".monospacedDigit":
            return d { _ in AnyView(GlossaryMonospacedDigitView()) }

        // MARK: - Layout
        case "VStack":
            return d([.slider("Spacing", \DemoValues.spacing, 0...28, 1)], DemoValues(spacing: 10), lesson: "foundations.stacks") { v in
                AnyView(
                    VStack(spacing: CGFloat(v.spacing)) {
                        glBlock(.indigo, side: 56)
                        glBlock(.pink, side: 56)
                    }
                )
            }

        case "HStack":
            return d([.slider("Spacing", \DemoValues.spacing, 0...28, 1)], DemoValues(spacing: 10), lesson: "foundations.stacks") { v in
                AnyView(
                    HStack(spacing: CGFloat(v.spacing)) {
                        glBlock(.indigo, side: 56)
                        glBlock(.pink, side: 56)
                    }
                )
            }

        case "ZStack":
            return d([.slider("Offset", \DemoValues.offsetX, -40...40, 1)], DemoValues(offsetX: 26), lesson: "foundations.zstack") { v in
                AnyView(
                    ZStack {
                        Circle().fill(.indigo.opacity(0.85)).frame(width: 90, height: 90)
                        Circle()
                            .fill(.pink.opacity(0.9))
                            .frame(width: 90, height: 90)
                            .offset(x: v.offsetX)
                    }
                )
            }

        case "LazyVStack":
            return d([.stepper("Rows", \DemoValues.count, 3...20)], DemoValues(count: 8)) { v in
                AnyView(
                    ScrollView {
                        LazyVStack(spacing: 8) {
                            ForEach(0..<v.count, id: \.self) { index in
                                Text("Row \(index + 1)")
                                    .font(.subheadline)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.vertical, 6)
                                    .padding(.horizontal, 12)
                                    .background(Color.primary.opacity(0.04), in: .rect(cornerRadius: 8))
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                )
            }

        case "LazyHStack":
            return d([.stepper("Cards", \DemoValues.count, 3...12)], DemoValues(count: 8)) { v in
                AnyView(
                    ScrollView(.horizontal, showsIndicators: false) {
                        LazyHStack(spacing: 10) {
                            ForEach(0..<v.count, id: \.self) { index in
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(glPick(glColours, index).opacity(0.8))
                                    .frame(width: 70, height: 90)
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                )
            }

        case "LazyVGrid":
            return d([.stepper("Columns", \DemoValues.count, 1...4)], DemoValues(count: 3), lesson: "layout.grid") { v in
                AnyView(
                    LazyVGrid(
                        columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: v.count),
                        spacing: 8
                    ) {
                        ForEach(0..<8, id: \.self) { _ in
                            RoundedRectangle(cornerRadius: 8)
                                .fill(.teal.opacity(0.8))
                                .frame(height: 40)
                        }
                    }
                    .frame(width: 240)
                )
            }

        case "LazyHGrid":
            return d([.stepper("Rows", \DemoValues.count, 1...3)], DemoValues(count: 2)) { v in
                AnyView(
                    ScrollView(.horizontal, showsIndicators: false) {
                        LazyHGrid(
                            rows: Array(repeating: GridItem(.flexible(), spacing: 8), count: v.count),
                            spacing: 8
                        ) {
                            ForEach(0..<12, id: \.self) { _ in
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(.teal.opacity(0.8))
                                    .frame(width: 56, height: 40)
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                )
            }

        case "Grid":
            return d([.slider("Column gap", \DemoValues.spacing, 0...30, 1)], DemoValues(spacing: 12)) { v in
                AnyView(
                    Grid(horizontalSpacing: v.spacing, verticalSpacing: 8) {
                        GridRow {
                            Text("Name").font(.caption.weight(.semibold))
                            Text("Ready").font(.caption)
                        }
                        Divider()
                        GridRow {
                            Text("Build").font(.caption.weight(.semibold))
                            Text("12s").font(.caption)
                        }
                    }
                )
            }

        case "ViewThatFits":
            return d([.slider("Space", \DemoValues.padding, 90...300, 1)], DemoValues(padding: 200)) { v in
                AnyView(
                    ViewThatFits {
                        Text("Everything fits on one line").font(.subheadline).lineLimit(1)
                        Text("Everything fits in two").font(.subheadline)
                        Text("Fits").font(.subheadline)
                    }
                    .frame(width: v.padding)
                )
            }

        case "GeometryReader":
            return d([.slider("Padding", \DemoValues.padding, 0...40, 1)], DemoValues(padding: 16)) { v in
                AnyView(
                    GeometryReader { proxy in
                        VStack(spacing: 4) {
                            Text("\(Int(proxy.size.width)) × \(Int(proxy.size.height))")
                                .font(.title3.weight(.semibold))
                            Text("the space I was given")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Theme.accent.opacity(0.08), in: .rect(cornerRadius: 12))
                    }
                    .padding(v.padding)
                )
            }

        case "Spacer":
            return d([.slider("Width", \DemoValues.padding, 160...320, 1)], DemoValues(padding: 240), lesson: "foundations.padding") { v in
                AnyView(
                    HStack {
                        glBlock(.indigo, side: 40)
                        Spacer()
                        glBlock(.pink, side: 40)
                        Spacer()
                        glBlock(.teal, side: 40)
                    }
                    .frame(width: v.padding)
                )
            }

        case ".padding":
            return d([.slider("Padding", \DemoValues.padding, 0...40, 1)], DemoValues(padding: 20), lesson: "foundations.padding") { v in
                AnyView(
                    Text("SwiftUI")
                        .font(.headline)
                        .padding(v.padding)
                        .background(.indigo.opacity(0.14), in: .rect(cornerRadius: 12))
                )
            }

        case ".frame":
            return d([.slider("Width", \DemoValues.padding, 80...300, 1)], DemoValues(padding: 200), lesson: "layout.frame") { v in
                AnyView(
                    Text("SwiftUI")
                        .font(.headline)
                        .frame(width: v.padding, height: 100)
                        .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 14))
                )
            }

        case ".fixedSize":
            return d([.slider("Width", \DemoValues.padding, 60...200, 1)], DemoValues(padding: 90)) { v in
                AnyView(
                    Text("No room at all")
                        .font(.system(size: 15, weight: .semibold))
                        .frame(width: v.padding)
                        .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 10))
                        .fixedSize()
                )
            }

        case ".layoutPriority":
            return d([.slider("Priority", \DemoValues.priority, 0...2, 1)], DemoValues(priority: 1)) { v in
                AnyView(
                    HStack(spacing: 6) {
                        Text("SwiftUI")
                            .font(.subheadline.weight(.semibold))
                            .lineLimit(1)
                            .layoutPriority(v.priority)
                        Text("a long caption that squeezes")
                            .font(.subheadline)
                            .lineLimit(1)
                    }
                    .frame(width: 170)
                )
            }

        case ".offset":
            return d(
                [.slider("X", \DemoValues.offsetX, -40...40, 1), .slider("Y", \DemoValues.offsetY, -40...40, 1)],
                DemoValues(offsetX: 24, offsetY: -12)
            ) { v in
                AnyView(glBlock(.pink, side: 56).offset(x: v.offsetX, y: v.offsetY))
            }

        case ".position":
            return d(
                [.slider("X", \DemoValues.offsetX, -60...60, 1), .slider("Y", \DemoValues.offsetY, -40...40, 1)],
                DemoValues(offsetX: 0, offsetY: 10)
            ) { v in
                AnyView(
                    ZStack {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(.indigo.opacity(0.12))
                            .frame(width: 180, height: 110)
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.indigo)
                            .frame(width: 40, height: 40)
                            .position(x: 90 + v.offsetX, y: 55 + v.offsetY)
                    }
                )
            }

        case ".scaleEffect":
            return d([.slider("Scale", \DemoValues.scale, 0.5...1.4, 0.1)], DemoValues(scale: 1.3)) { v in
                AnyView(glBlock(.pink, side: 56).scaleEffect(v.scale))
            }

        case ".rotationEffect":
            return d([.slider("Degrees", \DemoValues.rotation, 0...45, 1)], DemoValues(rotation: 20)) { v in
                AnyView(glBlock(.orange, side: 56).rotationEffect(.degrees(v.rotation)))
            }

        case ".rotation3DEffect":
            return d([.slider("Degrees", \DemoValues.rotation, 0...80, 1)], DemoValues(rotation: 55)) { v in
                AnyView(
                    glBlock(.indigo, side: 56)
                        .rotation3DEffect(.degrees(v.rotation), axis: (x: 0, y: 1, z: 0), perspective: 0.7)
                )
            }

        case ".clipped":
            return d([.slider("Frame width", \DemoValues.padding, 90...200, 1)], DemoValues(padding: 110)) { v in
                AnyView(
                    HStack(spacing: 6) {
                        glBlock(.indigo, side: 40)
                        glBlock(.pink, side: 40)
                        glBlock(.teal, side: 40)
                    }
                    .frame(width: v.padding, height: 60)
                    .background(.indigo.opacity(0.12), in: .rect(cornerRadius: 8))
                    .clipped()
                )
            }

        case ".hidden":
            return d([.toggle("Hide the middle", \DemoValues.isOn)], DemoValues(isOn: true)) { v in
                if v.isOn {
                    return AnyView(
                        HStack(spacing: 8) {
                            glBlock(.indigo, side: 44)
                            glBlock(.pink, side: 44).hidden()
                            glBlock(.teal, side: 44)
                        }
                    )
                }
                return AnyView(
                    HStack(spacing: 8) {
                        glBlock(.indigo, side: 44)
                        glBlock(.pink, side: 44)
                        glBlock(.teal, side: 44)
                    }
                )
            }

        case ".aspectRatio":
            return d([.toggle("Square", \DemoValues.isOn)], DemoValues(isOn: true)) { v in
                AnyView(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.indigo)
                        .frame(width: 140, height: 56)
                        .aspectRatio(v.isOn ? 1 : nil, contentMode: .fit)
                )
            }

        case ".ignoresSafeArea":
            return d { _ in AnyView(GlossaryIgnoresSafeAreaDemo()) }

        case ".safeAreaInset":
            return d([.toggle("Show the bar", \DemoValues.isOn)], DemoValues(isOn: true)) { v in
                AnyView(
                    Text("Content")
                        .font(.subheadline)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .safeAreaInset(edge: .bottom, spacing: 0) {
                            if v.isOn {
                                Text("Pinned bar")
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 10)
                                    .background(.indigo)
                            }
                        }
                )
            }

        case ".zIndex":
            return d([.toggle("Pink on top", \DemoValues.isOn)], DemoValues(isOn: true)) { v in
                AnyView(
                    ZStack {
                        glBlock(.pink).offset(x: -18).zIndex(v.isOn ? 1 : 0)
                        glBlock(.indigo).offset(x: 18).zIndex(v.isOn ? 0 : 1)
                    }
                )
            }

        // MARK: - Shapes & effects
        case "Circle":
            return d([.slider("Size", \DemoValues.radius, 40...120, 1)], DemoValues(radius: 90)) { v in
                AnyView(Circle().fill(.indigo).frame(width: v.radius, height: v.radius))
            }

        case "RoundedRectangle":
            return d([.slider("Corner radius", \DemoValues.radius, 0...50, 1)], DemoValues(radius: 20)) { v in
                AnyView(
                    RoundedRectangle(cornerRadius: v.radius)
                        .fill(.pink)
                        .frame(width: 130, height: 90)
                )
            }

        case "Capsule":
            return d([.slider("Height", \DemoValues.fontSize, 30...100, 1)], DemoValues(fontSize: 50)) { v in
                AnyView(Capsule().fill(.teal).frame(width: 130, height: v.fontSize))
            }

        case ".clipShape":
            return d([.slider("Corner radius", \DemoValues.radius, 0...40, 1)], DemoValues(radius: 18), lesson: "modifiers.shape") { v in
                AnyView(
                    Rectangle()
                        .fill(.indigo)
                        .frame(width: 140, height: 100)
                        .clipShape(.rect(cornerRadius: v.radius))
                )
            }

        case ".mask":
            return d([.choice("Mask", \DemoValues.choice, ["Heart", "Star", "Circle"])]) { v in
                let symbols = ["heart.fill", "star.fill", "circle.fill"]
                return AnyView(
                    glBlock(.pink, side: 80)
                        .mask {
                            Image(systemName: glPick(symbols, v.choice)).font(.system(size: 82))
                        }
                )
            }

        case ".overlay":
            return d([.slider("Badge size", \DemoValues.fontSize, 20...44, 1)], DemoValues(fontSize: 30), lesson: "layout.overlay") { v in
                AnyView(
                    Circle()
                        .fill(.indigo)
                        .frame(width: 120, height: 120)
                        .overlay(alignment: .bottomTrailing) {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.system(size: v.fontSize))
                                .foregroundStyle(.white, .green)
                        }
                )
            }

        case ".background":
            return d([.slider("Corner radius", \DemoValues.radius, 0...34, 1)], DemoValues(radius: 14), lesson: "foundations.padding") { v in
                AnyView(
                    Text("SwiftUI")
                        .font(.headline)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 12)
                        .background(.indigo.opacity(0.16), in: .rect(cornerRadius: v.radius))
                )
            }

        case ".border":
            return d([.slider("Width", \DemoValues.lineWidth, 1...8, 1)], DemoValues(lineWidth: 2)) { v in
                AnyView(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.indigo.opacity(0.15))
                        .frame(width: 110, height: 76)
                        .border(.indigo, width: v.lineWidth)
                )
            }

        case ".shadow":
            return d([.slider("Radius", \DemoValues.shadow, 0...30, 1)], DemoValues(shadow: 14), lesson: "modifiers.shadow") { v in
                AnyView(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color(uiColor: .systemBackground))
                        .frame(width: 160, height: 96)
                        .shadow(color: .black.opacity(0.2), radius: v.shadow, y: 10)
                )
            }

        case ".blur":
            return d([.slider("Radius", \DemoValues.blur, 0...10, 1)], DemoValues(blur: 4)) { v in
                AnyView(glText(size: 26).blur(radius: v.blur))
            }

        case ".compositingGroup":
            return d([.toggle("Group first", \DemoValues.isOn)], DemoValues(isOn: true)) { v in
                if v.isOn {
                    return AnyView(
                        ZStack {
                            glBlock(.indigo, side: 68).opacity(0.6)
                            glBlock(.pink, side: 68).opacity(0.6).offset(x: 28)
                        }
                        .compositingGroup()
                    )
                }
                return AnyView(
                    ZStack {
                        glBlock(.indigo, side: 68).opacity(0.6)
                        glBlock(.pink, side: 68).opacity(0.6).offset(x: 28)
                    }
                )
            }

        case ".redacted":
            return d([.toggle("Placeholder", \DemoValues.isOn)], DemoValues(isOn: true)) { v in
                AnyView(
                    VStack(alignment: .leading, spacing: 6) {
                        Text("SwiftUI Visual Guide").font(.headline)
                        Text("Placeholders hold the space while content loads.").font(.caption)
                    }
                    .redacted(reason: v.isOn ? .placeholder : [])
                )
            }

        case ".symbolRenderingMode":
            return d([.choice("Rendering", \DemoValues.choice, ["Mono", "Hier", "Palette", "Multi"])]) { v in
                AnyView(
                    Image(systemName: "cloud.sun.rain.fill")
                        .font(.system(size: 52))
                        .foregroundStyle(.teal)
                        .symbolRenderingMode(glPick([SymbolRenderingMode.monochrome, .hierarchical, .palette, .multicolor], v.choice))
                )
            }

        // MARK: - Colour & appearance
        case "Color":
            return d([.choice("Colour", \DemoValues.choice, ["Indigo", "Pink", "Teal", "Orange", "Purple"])]) { v in
                AnyView(
                    VStack(spacing: 10) {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(glPick(glColours, v.choice))
                            .frame(width: 110, height: 80)
                        Text(glPick(glColourNames, v.choice))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                )
            }

        case ".opacity":
            return d([.slider("Opacity", \DemoValues.opacity, 0...1, 0.05)], DemoValues(opacity: 0.5), lesson: "modifiers.opacity") { v in
                AnyView(
                    HStack(spacing: -30) {
                        Circle().fill(.pink).frame(width: 100, height: 100)
                        Circle().fill(.indigo).frame(width: 100, height: 100).opacity(v.opacity)
                    }
                )
            }

        case ".brightness":
            return d([.slider("Brightness", \DemoValues.brightness, -0.4...0.4, 0.05)], DemoValues(brightness: 0.3)) { v in
                AnyView(glBlock(.pink, side: 68).brightness(v.brightness))
            }

        case ".saturation":
            return d([.slider("Saturation", \DemoValues.saturation, 0...1, 0.05)], DemoValues(saturation: 0.3)) { v in
                AnyView(glBlock(.teal, side: 68).saturation(v.saturation))
            }

        case ".contrast":
            return d([.slider("Contrast", \DemoValues.contrast, 0.5...2, 0.1)], DemoValues(contrast: 1.6)) { v in
                AnyView(glBlock(.purple, side: 68).contrast(v.contrast))
            }

        case ".grayscale":
            return d([.slider("Amount", \DemoValues.opacity, 0...1, 0.05)], DemoValues(opacity: 0.85)) { v in
                AnyView(glBlock(.pink, side: 68).grayscale(v.opacity))
            }

        case ".hueRotation":
            return d([.slider("Degrees", \DemoValues.rotation, 0...360, 5)], DemoValues(rotation: 60)) { v in
                AnyView(glBlock(.teal, side: 68).hueRotation(.degrees(v.rotation)))
            }

        case ".colorMultiply":
            return d([.choice("Multiply by", \DemoValues.choice, ["Pink", "Indigo", "Teal", "Orange"])]) { v in
                AnyView(glBlock(.teal, side: 68).colorMultiply(glPick([Color.pink, .indigo, .teal, .orange], v.choice)))
            }

        case ".colorInvert":
            return d([.toggle("Invert", \DemoValues.isOn)], DemoValues(isOn: true)) { v in
                if v.isOn {
                    return AnyView(glBlock(.orange, side: 68).colorInvert())
                }
                return AnyView(glBlock(.orange, side: 68))
            }

        case ".blendMode":
            return d([.choice("Mode", \DemoValues.choice, ["Normal", "Multiply", "Screen", "Overlay"])]) { v in
                AnyView(
                    ZStack {
                        Circle().fill(.pink).frame(width: 84, height: 84)
                        Circle()
                            .fill(.indigo)
                            .frame(width: 84, height: 84)
                            .offset(x: 28)
                            .blendMode(glPick([BlendMode.normal, .multiply, .screen, .overlay], v.choice))
                    }
                )
            }

        case ".tint":
            return d([.choice("Tint", \DemoValues.choice, ["Blue", "Orange", "Green", "Pink"])]) { v in
                AnyView(
                    Button("Continue") { }
                        .buttonStyle(.bordered)
                        .tint(glPick([Color.blue, .orange, .green, .pink], v.choice))
                )
            }

        case ".colorScheme":
            return d([.choice("Scheme", \DemoValues.choice, ["Light", "Dark"])], DemoValues(choice: 1)) { v in
                AnyView(
                    ZStack {
                        RoundedRectangle(cornerRadius: 14)
                            .fill(Color(uiColor: .systemBackground))
                            .frame(width: 120, height: 70)
                        Text("SwiftUI")
                            .font(.headline)
                            .foregroundStyle(.primary)
                    }
                    .colorScheme(glPick([ColorScheme.light, .dark], v.choice))
                )
            }

        // MARK: - Lists & navigation
        case "List":
            return d { _ in AnyView(GlossaryListSelectDemo()) }

        case "Section":
            return d { _ in AnyView(GlossarySectionDemo()) }

        case "Form":
            return d { _ in AnyView(GlossaryFormDemo()) }

        case "ScrollView":
            return d([.stepper("Cards", \DemoValues.count, 3...8)], DemoValues(count: 5), lesson: "layout.scroll") { v in
                AnyView(
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(0..<v.count, id: \.self) { index in
                                TintCard(index: index)
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                )
            }

        case "NavigationStack":
            return d { _ in AnyView(GlossaryNavigationPushDemo()) }

        case "NavigationLink":
            return d { _ in AnyView(GlossaryNavigationPushDemo()) }

        case "TabView":
            return d { _ in AnyView(GlossaryTabDemo()) }

        case ".navigationTitle":
            return d { _ in AnyView(GlossaryNavTitleDemo()) }

        case ".navigationDestination":
            return d { _ in AnyView(GlossaryNavigationDestinationDemo()) }

        case ".toolbar":
            return d { _ in AnyView(GlossaryToolbarDemo()) }

        case ".sheet":
            return d(lesson: nil) { _ in AnyView(SheetTile(presents: true)) }

        case ".fullScreenCover":
            return d { _ in AnyView(GlossaryFullScreenCoverDemo()) }

        case ".alert":
            return d { _ in AnyView(AlertTile(presents: true)) }

        case ".confirmationDialog":
            return d { _ in AnyView(GlossaryConfirmationDialogDemo()) }

        case ".searchable":
            return d { _ in AnyView(GlossarySearchableDemo()) }

        case ".listRowInsets":
            return d([.slider("Inset", \DemoValues.padding, 0...30, 1)], DemoValues(padding: 12)) { v in
                AnyView(
                    List {
                        ForEach(0..<3, id: \.self) { index in
                            Text("Row \(index + 1)")
                                .listRowInsets(
                                    EdgeInsets(top: 4, leading: v.padding, bottom: 4, trailing: v.padding)
                                )
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                )
            }

        case ".listRowBackground":
            return d([.choice("Tint", \DemoValues.choice, ["Indigo", "Pink", "Teal", "Orange"])]) { v in
                AnyView(
                    List {
                        ForEach(0..<3, id: \.self) { index in
                            Text("Row \(index + 1)")
                                .listRowBackground(glPick(glColours, v.choice).opacity(0.22))
                        }
                    }
                    .listStyle(.insetGrouped)
                    .scrollContentBackground(.hidden)
                )
            }

        case ".swipeActions":
            return d { _ in AnyView(GlossarySwipeActionsDemo()) }

        case ".onDelete":
            return d { _ in AnyView(GlossaryOnDeleteDemo()) }

        case ".onMove":
            return d { _ in AnyView(GlossaryOnMoveDemo()) }

        case ".refreshable":
            return d { _ in AnyView(GlossaryRefreshableDemo()) }

        // MARK: - Interaction
        case ".onTapGesture":
            return d { _ in AnyView(TapGestureTile(active: true)) }

        case ".onLongPressGesture":
            return d { _ in AnyView(LongPressTile(active: true)) }

        case ".gesture":
            return d { _ in AnyView(GlossaryDragView()) }

        case ".simultaneousGesture":
            return d { _ in AnyView(GlossarySimultaneousGestureDemo()) }

        case ".allowsHitTesting":
            return d { _ in AnyView(GlossaryHitTestingView()) }

        case ".disabled":
            return d([.toggle("Disabled", \DemoValues.isOn)], DemoValues(isOn: true)) { v in
                AnyView(
                    Button("Continue") { }
                        .buttonStyle(.borderedProminent)
                        .tint(Theme.accent)
                        .disabled(v.isOn)
                )
            }

        case ".buttonStyle":
            return d([.choice("Style", \DemoValues.choice, ["Auto", "Bordered", "Prominent", "Plain"])], DemoValues(choice: 2)) { v in
                switch v.choice {
                case 0:
                    return AnyView(Button("Continue") { }.buttonStyle(.automatic).tint(Theme.accent))
                case 1:
                    return AnyView(Button("Continue") { }.buttonStyle(.bordered).tint(Theme.accent))
                case 2:
                    return AnyView(Button("Continue") { }.buttonStyle(.borderedProminent).tint(Theme.accent))
                default:
                    return AnyView(Button("Continue") { }.buttonStyle(.plain).foregroundStyle(Theme.accent))
                }
            }

        case ".labelStyle":
            return d([.choice("Show", \DemoValues.choice, ["Both", "Title", "Icon"])]) { v in
                let label = Label("Favourite", systemImage: "heart.fill")
                    .font(.headline)
                    .foregroundStyle(Theme.accent)
                switch v.choice {
                case 0:
                    return AnyView(label.labelStyle(.titleAndIcon))
                case 1:
                    return AnyView(label.labelStyle(.titleOnly))
                default:
                    return AnyView(label.labelStyle(.iconOnly))
                }
            }

        case ".contentShape":
            return d { _ in AnyView(GlossaryContentShapeDemo()) }

        case ".contextMenu":
            return d { _ in AnyView(GlossaryContextMenuDemo()) }

        // MARK: - State & data
        case "@State":
            return d(lesson: "data.state") { _ in AnyView(StateDemo()) }

        case "@Binding":
            return d(lesson: "data.binding") { _ in AnyView(BindingDemo()) }

        case "@StateObject":
            return d { _ in AnyView(GlossaryStateObjectView()) }

        case "@ObservedObject":
            return d { _ in AnyView(GlossaryObservedHost()) }

        case "@EnvironmentObject":
            return d { _ in AnyView(GlossaryEnvironmentObjectHost()) }

        case "@Environment":
            return d { _ in AnyView(GlossaryEnvironmentDemo(mode: .colorSchemeModifier)) }

        case "@Observable":
            return d { _ in AnyView(GlossaryObservableView()) }

        case "ForEach":
            return d(lesson: "data.foreach") { _ in AnyView(ForEachDemo()) }

        case ".id":
            return d { _ in AnyView(GlossaryIDView()) }

        case ".task":
            return d { _ in AnyView(GlossaryTaskView()) }

        case ".onAppear":
            return d { _ in AnyView(GlossaryOnAppearView()) }

        case ".onChange":
            return d { _ in AnyView(GlossaryOnChangeView()) }

        case "@FocusState":
            return d { _ in AnyView(GlossaryFocusView()) }

        case ".environment":
            return d { _ in AnyView(GlossaryEnvironmentDemo(mode: .environmentKey)) }

        // MARK: - Animation
        case ".animation":
            return d(lesson: "motion.animate") { _ in AnyView(AnimationTile(animated: true)) }

        case "withAnimation":
            return d { _ in AnyView(GlossaryWithAnimationDemo()) }

        case ".transition":
            return d(lesson: "motion.transition") { _ in AnyView(TransitionTile(animated: true)) }

        case ".contentTransition":
            return d { _ in AnyView(NumericTile(animated: true)) }

        case ".symbolEffect":
            return d { _ in AnyView(BounceTile(active: true)) }

        case ".matchedGeometryEffect":
            return d { _ in AnyView(GlossaryMatchedGeometryDemo()) }

        case ".phaseAnimator":
            return d { _ in AnyView(GlossaryPhaseAnimatorDemo()) }

        case ".transaction":
            return d { _ in AnyView(GlossaryTransactionDemo()) }

        // MARK: - Accessibility & system
        case ".accessibilityLabel":
            return d { _ in AnyView(GlossaryAccessibilityDemo(mode: .label)) }

        case ".accessibilityHint":
            return d { _ in AnyView(GlossaryAccessibilityDemo(mode: .hint)) }

        case ".accessibilityValue":
            return d { _ in AnyView(GlossaryAccessibilityDemo(mode: .value)) }

        case ".accessibilityHidden":
            return d { _ in AnyView(GlossaryAccessibilityDemo(mode: .hidden)) }

        case ".dynamicTypeSize":
            return d([.choice("Type size", \DemoValues.choice, ["xSmall", "Large", "Access3"])]) { v in
                AnyView(
                    Text("SwiftUI")
                        .font(.body)
                        .dynamicTypeSize(glPick([DynamicTypeSize.xSmall, .large, .accessibility1], v.choice))
                )
            }

        case ".controlSize":
            return d([.choice("Size", \DemoValues.choice, ["Small", "Regular", "Large"])]) { v in
                AnyView(
                    Button("Continue") { }
                        .buttonStyle(.bordered)
                        .tint(Theme.accent)
                        .controlSize(glPick([ControlSize.small, .regular, .large], v.choice))
                )
            }

        case ".preferredColorScheme":
            return d { _ in AnyView(GlossarySystemPresentationDemo(mode: .scheme)) }

        case ".statusBarHidden":
            return d { _ in AnyView(GlossarySystemPresentationDemo(mode: .statusBar)) }

        // MARK: - iOS 26 & newer
        case ".glassEffect":
            return d { _ in
                AnyView(
                    Text("Liquid Glass")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .glassEffect(.regular, in: .capsule)
                        .padding(20)
                )
            }

        case "GlassEffectContainer":
            return d { _ in
                AnyView(
                    GlassEffectContainer(spacing: 16) {
                        HStack(spacing: 16) {
                            Image(systemName: "square.and.pencil")
                                .font(.title2)
                                .padding(16)
                                .glassEffect(.regular, in: .circle)

                            Image(systemName: "heart.fill")
                                .font(.title2)
                                .foregroundStyle(.pink)
                                .padding(16)
                                .glassEffect(.regular, in: .circle)
                        }
                    }
                )
            }

        case ".buttonStyle(.glass)":
            return d { _ in
                AnyView(
                    Button("Glass button") { }
                        .font(.headline)
                        .padding(.horizontal, 22)
                        .padding(.vertical, 12)
                        .buttonStyle(.glass)
                )
            }

        case ".buttonStyle(.glassProminent)":
            return d { _ in
                AnyView(
                    Button("Continue") { }
                        .font(.headline)
                        .padding(.horizontal, 22)
                        .padding(.vertical, 12)
                        .buttonStyle(.glassProminent)
                        .tint(Theme.accent)
                )
            }

        case ".symbolEffect":
            return d { _ in
                AnyView(
                    Image(systemName: "sparkles")
                        .font(.system(size: 64))
                        .foregroundStyle(.purple)
                        .symbolEffect(.pulse)
                )
            }

        case "MeshGradient":
            return d { _ in
                AnyView(
                    MeshGradient(
                        width: 3,
                        height: 3,
                        points: [
                            SIMD2<Float>(0, 0), SIMD2<Float>(0.5, 0), SIMD2<Float>(1, 0),
                            SIMD2<Float>(0, 0.5), SIMD2<Float>(0.5, 0.5), SIMD2<Float>(1, 0.5),
                            SIMD2<Float>(0, 1), SIMD2<Float>(0.5, 1), SIMD2<Float>(1, 1)
                        ],
                        colors: [
                            .indigo, .purple, .pink,
                            .blue, .teal, .orange,
                            .yellow, .green, .mint
                        ]
                    )
                    .frame(width: 240, height: 160)
                    .clipShape(.rect(cornerRadius: 18))
                )
            }

        case "ContentUnavailableView":
            return d { _ in
                AnyView(
                    ContentUnavailableView(
                        "No results",
                        systemImage: "magnifyingglass",
                        description: Text("Try another search.")
                    )
                )
            }

        case ".sensoryFeedback":
            return d([.stepper("Trigger", \DemoValues.count, 0...3)]) { v in
                AnyView(
                    Button("Tap me") { }
                        .buttonStyle(.borderedProminent)
                        .tint(Theme.accent)
                        .sensoryFeedback(.impact, trigger: v.count)
                )
            }

        // MARK: - Advanced SwiftUI
        case "Canvas":
            return d([.stepper("Rings", \DemoValues.count, 1...8)], DemoValues(count: 5)) { v in
                AnyView(CanvasRings(count: v.count))
            }

        case "TimelineView":
            return d { _ in
                AnyView(
                    TimelineView(.animation) { context in
                        Text(context.date.formatted(.dateTime.second()))
                            .font(.system(size: 46, weight: .bold, design: .rounded))
                            .monospacedDigit()
                    }
                )
            }

        case "matchedGeometryEffect":
            return d { _ in
                AnyView(MatchedCard())
            }

        case "Gauge":
            return d([.slider("Value", \DemoValues.opacity, 0...1, 0.01)], DemoValues(opacity: 0.65)) { v in
                AnyView(
                    Gauge(value: v.opacity, in: 0...1) {
                        Text("Level")
                            .font(.caption)
                    }
                    .gaugeStyle(.accessoryCircularCapacity)
                    .tint(Theme.accent)
                    .frame(width: 180)
                )
            }

        case "ColorPicker":
            return d { _ in
                AnyView(
                    HStack(spacing: 12) {
                        Text("Accent")
                            .font(.subheadline)

                        ColorPicker("Accent", selection: .constant(Color.indigo))
                            .labelsHidden()
                    }
                )
            }

        case "ShareLink":
            return d { _ in
                AnyView(
                    ShareLink(item: "SwiftUI Visual Guide") {
                        Label("Share", systemImage: "square.and.arrow.up")
                            .font(.headline)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(Theme.accent)
                )
            }

        case "OutlineGroup":
            return d { _ in
                AnyView(
                    OutlineGroup(glOutline, children: \.children) { item in
                        Label(item.name, systemImage: "folder")
                            .font(.subheadline)
                    }
                    .frame(width: 230, alignment: .leading)
                )
            }

        default:
            return nil
        }
    }
}

private struct GLOutlineItem: Identifiable {
    let id = UUID()
    let name: String
    var children: [GLOutlineItem]? = nil
}

private let glOutline: [GLOutlineItem] = [
    GLOutlineItem(name: "Foundations", children: [
        GLOutlineItem(name: "Text"),
        GLOutlineItem(name: "Stacks")
    ]),
    GLOutlineItem(name: "Layout", children: [
        GLOutlineItem(name: "Grid")
    ])
]
