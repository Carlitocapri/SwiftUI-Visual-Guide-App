//
//  PlaygroundPartInspector.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// Everything you can change about one piece: its text, shape, size, colour,
/// background, opacity and animation.
struct PlaygroundPartInspector: View {
    @ObservedObject var store: PlaygroundStore
    let partID: UUID
    let onClose: () -> Void

    @State private var browsingSymbols = false

    var body: some View {
        if let part = store.part(id: partID) {
            card(part)
        }
    }

    @ViewBuilder
    private func card(_ part: PlaygroundPart) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 1) {
                    Text("EDITING")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(.secondary)

                    Text(part.name)
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                }

                Spacer(minLength: 8)

                Button("Done") { onClose() }
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Theme.accent)
            }

            if part.kind == .text {
                textControls(part)
            }

            if part.kind == .image || part.kind == .photo {
                imageControls(part)
            }

            if part.kind == .gradient {
                gradientControls(part)
            }

            if part.kind.isShape {
                shapeControls(part)
            }

            if part.kind == .drawing {
                slider(title: "Size", value: doubleBinding(\.size), range: 80...260)
                slider(title: "Line width", value: doubleBinding(\.lineWidth), range: 1...16, step: 0.5)
            }

            if part.isStack {
                Text("\(part.children.count) parts inside")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                layoutControls(part)
            }

            sizeControls(part)

            if part.kind != .spacer && !part.kind.isStack {
                colourControls(part)
            }

            if part.kind.isShape {
                outlineControls(part)
            }

            if part.kind != .spacer {
                backgroundControls(part)
            }

            if part.kind != .spacer {
                slider(title: "Padding", value: doubleBinding(\.padding), range: 0...40)
                slider(title: "Rotation", value: doubleBinding(\.rotation), range: -180...180)
                slider(title: "Scale", value: doubleBinding(\.scale), range: 0.3...2, step: 0.05)
                slider(title: "Nudge X", value: doubleBinding(\.offsetX), range: -80...80)
                slider(title: "Nudge Y", value: doubleBinding(\.offsetY), range: -80...80)
                glassControls(part)
                slider(title: "Shadow", value: doubleBinding(\.shadowRadius), range: 0...24)
                slider(title: "Blur", value: doubleBinding(\.blurRadius), range: 0...12, step: 0.5)
            }

            slider(title: "Opacity", value: doubleBinding(\.opacity), range: 0.1...1, step: 0.05)
            animationControls(part)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 20))
        .sheet(isPresented: $browsingSymbols) {
            SymbolBrowserView { name in
                store.update(id: partID) { $0.symbol = name }
            }
        }
    }

    // MARK: - Kind-specific

    private func textControls(_ part: PlaygroundPart) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 5) {
                label("Text")
                TextField("Hello", text: stringBinding(\.text))
                    .textFieldStyle(.roundedBorder)
            }

            VStack(alignment: .leading, spacing: 6) {
                label("Style")

                LazyVGrid(
                    columns: Array(repeating: GridItem(.flexible(), spacing: 6), count: 3),
                    spacing: 6
                ) {
                    ForEach(PlaygroundTextStyle.allCases) { style in
                        chip(style.title, selected: part.textStyle == style) {
                            store.update(id: partID) { $0.textStyle = style }
                        }
                    }
                }
            }

            if part.textStyle == .custom {
                slider(title: "Font size", value: doubleBinding(\.fontSize), range: 12...72)
            }

            VStack(alignment: .leading, spacing: 6) {
                label("Weight")

                LazyVGrid(
                    columns: Array(repeating: GridItem(.flexible(), spacing: 6), count: 3),
                    spacing: 6
                ) {
                    ForEach(PlaygroundFontWeight.allCases) { weight in
                        chip(weight.title, selected: part.fontWeight == weight) {
                            store.update(id: partID) { $0.fontWeight = weight }
                        }
                    }
                }
            }

            VStack(alignment: .leading, spacing: 6) {
                label("Design")

                LazyVGrid(
                    columns: Array(repeating: GridItem(.flexible(), spacing: 6), count: 4),
                    spacing: 6
                ) {
                    ForEach(PlaygroundFontDesign.allCases) { design in
                        chip(design.title, selected: part.fontDesign == design) {
                            store.update(id: partID) { $0.fontDesign = design }
                        }
                    }

                    chip("Italic", selected: part.isItalic) {
                        store.update(id: partID) { $0.isItalic.toggle() }
                    }
                }
            }
        }
    }

    private func outlineControls(_ part: PlaygroundPart) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            label("Outline")

            swatches(selection: part.strokeTint, allowsNone: true) { tint in
                store.update(id: part.id) { shape in
                    shape.strokeTint = tint

                    if tint != nil, shape.strokeWidth < 1 {
                        shape.strokeWidth = 2
                    }
                }
            }

            if part.strokeTint != nil {
                HStack(spacing: 6) {
                    chip("Inside", selected: part.outlineInside) {
                        store.update(id: part.id) { $0.outlineInside = true }
                    }

                    chip("On the edge", selected: !part.outlineInside) {
                        store.update(id: part.id) { $0.outlineInside = false }
                    }
                }

                HStack(spacing: 6) {
                    ForEach(PlaygroundOutlineStyle.allCases) { style in
                        chip(style.title, selected: part.outlineStyle == style) {
                            store.update(id: part.id) { $0.outlineStyle = style }
                        }
                    }
                }

                slider(title: "Outline width", value: doubleBinding(\.strokeWidth), range: 1...12)
            }
        }
    }

    private func glassControls(_ part: PlaygroundPart) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            label("Liquid Glass")

            Button {
                store.update(id: part.id) { $0.glass.toggle() }
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: part.glass ? "circle.hexagongrid.fill" : "circle.hexagongrid")
                    Text(part.glass ? "On" : "Off")
                }
                .font(.caption2.weight(.semibold))
                .foregroundStyle(part.glass ? Color.white : Theme.accent)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 7)
                .background(part.glass ? Theme.accent : Theme.accent.opacity(0.12), in: .capsule)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(part.glass ? "Turn Liquid Glass off" : "Turn Liquid Glass on")
        }
    }

    private func chip(_ title: String, selected: Bool, action: @escaping () -> Void) -> some View {        Button(action: action) {
            Text(title)
                .font(.caption2.weight(.semibold))
                .foregroundStyle(selected ? .white : Theme.accent)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 7)
                .background(
                    selected ? Theme.accent : Theme.accent.opacity(0.12),
                    in: .capsule
                )
        }
        .buttonStyle(.plain)
    }

    private func imageControls(_ part: PlaygroundPart) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(alignment: .leading, spacing: 5) {
                HStack {
                    label("Symbol name")

                    Spacer(minLength: 8)

                    Button {
                        browsingSymbols = true
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "square.grid.2x2")
                            Text("Browse")
                        }
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Theme.accent)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Theme.accent.opacity(0.12), in: .capsule)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Browse every SF Symbol")
                }

                TextField("star.fill", text: stringBinding(\.symbol))
                    .textFieldStyle(.roundedBorder)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
            }

            slider(title: "Size", value: doubleBinding(\.size), range: 16...96)
        }
    }

    private func shapeControls(_ part: PlaygroundPart) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(alignment: .leading, spacing: 6) {
                label("Shape")

                LazyVGrid(
                    columns: Array(repeating: GridItem(.flexible(), spacing: 6), count: 3),
                    spacing: 6
                ) {
                    ForEach([PlaygroundPartKind.rectangle, .roundedRectangle, .circle, .ellipse, .capsule], id: \.self) { kind in
                        chip(kind.chipTitle, selected: part.kind == kind) {
                            store.update(id: part.id) { $0.kind = kind }
                        }
                    }
                }
            }

            if part.kind == .roundedRectangle {
                slider(title: "Corner radius", value: doubleBinding(\.cornerRadius), range: 0...60)
            }

            Slider(
                value: Binding(
                    get: { part.size },
                    set: { value in store.update(id: part.id) { $0.size = value } }
                ),
                in: 30...140,
                step: 1
            )
            .tint(Theme.accent)
            .accessibilityLabel("Size")

            Text("Size \(Fmt.num(part.size))")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }

    private func gradientControls(_ part: PlaygroundPart) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(alignment: .leading, spacing: 6) {
                label("To colour")

                swatches(selection: part.gradientEnd, allowsNone: false) { tint in
                    guard let tint else { return }
                    store.update(id: part.id) { $0.gradientEnd = tint }
                }
            }

            slider(title: "Angle", value: doubleBinding(\.gradientAngle), range: 0...360)
            slider(title: "Corner radius", value: doubleBinding(\.cornerRadius), range: 0...60)
            slider(title: "Size", value: doubleBinding(\.size), range: 30...140)
        }
    }

    // MARK: - Colour and background

    private func colourControls(_ part: PlaygroundPart) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            label(part.kind == .gradient ? "From colour" : "Colour")
            swatches(selection: part.tint, allowsNone: false) { tint in
                guard let tint else { return }
                store.update(id: part.id) { $0.tint = tint }
            }

            mixControls(part)

            slider(title: "Lighter / darker", value: doubleBinding(\.lighten), range: -1...1, step: 0.05)

            HStack(spacing: 8) {
                RoundedRectangle(cornerRadius: 6)
                    .fill(part.tintColor)
                    .frame(width: 26, height: 26)
                    .overlay {
                        RoundedRectangle(cornerRadius: 6)
                            .strokeBorder(Color.primary.opacity(0.12))
                    }

                Text(part.tintCode)
                    .font(.caption2.monospaced())
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
        }
    }

    /// A second colour to blend in, and how much of it.
    private func mixControls(_ part: PlaygroundPart) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            label("Mix with")
            swatches(selection: part.mixTint, allowsNone: true) { tint in
                store.update(id: part.id) { $0.mixTint = tint }
            }

            if part.mixTint != nil {
                slider(title: "Mix amount", value: doubleBinding(\.mixAmount), range: 0...1, step: 0.05)
            }
        }
    }

    private func backgroundControls(_ part: PlaygroundPart) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            label("Background")
            swatches(selection: part.background, allowsNone: true) { tint in
                store.update(id: part.id) { $0.background = tint }
            }
        }
    }

    private func swatches(
        selection: PlaygroundTint?,
        allowsNone: Bool,
        onSelect: @escaping (PlaygroundTint?) -> Void
    ) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                if allowsNone {
                    Button {
                        onSelect(nil)
                    } label: {
                        Text("None")
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(selection == nil ? .white : Theme.accent)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(selection == nil ? Theme.accent : Theme.accent.opacity(0.12), in: .capsule)
                    }
                    .buttonStyle(.plain)
                }

                ForEach(PlaygroundTint.allCases) { tint in
                    Button {
                        onSelect(tint)
                    } label: {
                        Circle()
                            .fill(tint.color)
                            .frame(width: 26, height: 26)
                            .overlay {
                                if selection == tint {
                                    Image(systemName: "checkmark")
                                        .font(.system(size: 11, weight: .bold))
                                        .foregroundStyle(.white)
                                }
                            }
                            .overlay {
                                Circle().strokeBorder(Color.primary.opacity(0.08), lineWidth: 1)
                            }
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(tint.rawValue.capitalized)
                }

                Spacer(minLength: 0)
            }
        }
    }

    // MARK: - Layout and size

    /// How a stack lines its children up and spreads them out.
    private func layoutControls(_ part: PlaygroundPart) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            label("Alignment")

            HStack(spacing: 6) {
                ForEach(PlaygroundStackAlignment.allCases) { option in
                    chip(
                        option.title,
                        selected: part.alignment == option
                    ) {
                        store.update(id: partID) { $0.alignment = option }
                    }
                }
            }

            label("Distribution")

            HStack(spacing: 6) {
                ForEach(PlaygroundDistribution.allCases) { option in
                    chip(
                        option.title,
                        selected: part.distribution == option
                    ) {
                        store.update(id: partID) { $0.distribution = option }
                    }
                }
            }

            if part.distribution != .spacing {
                Text("Spacers spread the children out; the spacing slider is ignored.")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    /// A fixed width and height, or a fill of the space offered.
    private func sizeControls(_ part: PlaygroundPart) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            label("Size")

            slider(title: "Width", value: doubleBinding(\.frameWidth), range: 0...320)
            slider(title: "Height", value: doubleBinding(\.frameHeight), range: 0...320)

            Toggle("Fill the width offered", isOn: boolBinding(\.fillsWidth))
                .font(.subheadline)
                .tint(Theme.accent)

            Toggle("Fill the height offered", isOn: boolBinding(\.fillsHeight))
                .font(.subheadline)
                .tint(Theme.accent)

            Text("0 lets the part size itself. A width or height you set wins over filling on that side, so a filling stack can still be a size you choose.")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private func boolBinding(_ key: WritableKeyPath<PlaygroundPart, Bool>) -> Binding<Bool> {
        Binding(
            get: { store.part(id: partID)?[keyPath: key] ?? false },
            set: { value in store.update(id: partID) { $0[keyPath: key] = value } }
        )
    }

    // MARK: - Animation

    private func animationControls(_ part: PlaygroundPart) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            label("Animation")

            LazyVGrid(
                columns: Array(repeating: GridItem(.flexible(), spacing: 6), count: 4),
                spacing: 6
            ) {
                ForEach(PlaygroundAnimation.allCases) { animation in
                    let selected = part.animation == animation

                    Button {
                        store.update(id: partID) { $0.animation = animation }
                    } label: {
                        Text(animation.title)
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(selected ? .white : Theme.accent)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 7)
                            .background(
                                selected ? Theme.accent : Theme.accent.opacity(0.12),
                                in: .capsule
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    // MARK: - Bindings and small pieces

    private func label(_ text: String) -> some View {
        Text(text)
            .font(.caption.weight(.semibold))
            .foregroundStyle(.secondary)
    }

    private func stringBinding(_ key: WritableKeyPath<PlaygroundPart, String>) -> Binding<String> {
        Binding(
            get: { store.part(id: partID)?[keyPath: key] ?? "" },
            set: { value in store.update(id: partID) { $0[keyPath: key] = value } }
        )
    }

    private func doubleBinding(_ key: WritableKeyPath<PlaygroundPart, Double>) -> Binding<Double> {
        Binding(
            get: { store.part(id: partID)?[keyPath: key] ?? 0 },
            set: { value in store.update(id: partID) { $0[keyPath: key] = value } }
        )
    }

    private func slider(
        title: String,
        value: Binding<Double>,
        range: ClosedRange<Double>,
        step: Double = 1
    ) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack {
                Text(title)
                    .font(.subheadline)
                Spacer()
                Text(Fmt.num(value.wrappedValue))
                    .font(.caption.monospacedDigit())
                    .foregroundStyle(.secondary)
            }

            Slider(value: value, in: range, step: step)
                .tint(Theme.accent)
        }
    }
}


#Preview("Part inspector") {
    PlaygroundInspectorPreview()
        .previewStores()
}

private struct PlaygroundInspectorPreview: View {
    @StateObject private var store = PlaygroundStore()

    var body: some View {
        ScrollView {
            PlaygroundPartInspector(store: store, partID: store.document.root.id) { }
                .padding(20)
        }
    }
}
