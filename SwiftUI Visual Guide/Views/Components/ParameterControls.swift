//
//  ParameterControls.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// The sliders, toggles and fields that rewrite the lesson's preview and its code.
struct ParameterControls: View {
    @Binding var values: DemoValues
    let params: [ParamSpec]

    @State private var browsingSymbols = false

    /// The text field behind the symbol name, when this set of controls has one.
    private var symbolKeyPath: WritableKeyPath<DemoValues, String>? {
        for param in params {
            if case let .text(label, key) = param, label == "Symbol name" {
                return key
            }
        }

        return nil
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Label("Adjust & watch", systemImage: "slider.horizontal.3")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            ForEach(params.indices, id: \.self) { index in
                control(for: params[index])
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
        .sheet(isPresented: $browsingSymbols) {
            if let key = symbolKeyPath {
                SymbolBrowserView { name in
                    values[keyPath: key] = name
                }
            }
        }
    }

    @ViewBuilder
    private func control(for param: ParamSpec) -> some View {
        switch param {
        case let .slider(label, key, range, step):
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(label)
                        .font(.subheadline.weight(.medium))
                    Spacer()
                    Text(Fmt.num(values[keyPath: key]))
                        .font(.caption.monospacedDigit())
                        .foregroundStyle(.secondary)
                }

                Slider(value: binding(for: key), in: range, step: step)
                    .tint(Theme.accent)
            }

        case let .toggle(label, key):
            Toggle(label, isOn: binding(for: key))
                .font(.subheadline.weight(.medium))
                .tint(Theme.accent)

        case let .switchToggle(on, off, key):
            let isOn = values[keyPath: key]

            Toggle(isOn ? on : off, isOn: binding(for: key))
                .font(.subheadline.weight(.medium))
                .tint(Theme.accent)
                .contentTransition(.opacity)
                .animation(.snappy, value: isOn)

        case let .stepper(label, key, range):
            Stepper(value: binding(for: key), in: range) {
                HStack {
                    Text(label)
                        .font(.subheadline.weight(.medium))
                    Spacer()
                    Text("\(values[keyPath: key])")
                        .font(.caption.monospacedDigit())
                        .foregroundStyle(.secondary)
                }
            }
            .tint(Theme.accent)

        case let .text(label, key):
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(label)
                        .font(.subheadline.weight(.medium))

                    Spacer(minLength: 8)

                    if label == "Symbol name" {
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
                }

                TextField(label, text: binding(for: key))
                    .textFieldStyle(.roundedBorder)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
            }

        case let .menu(label, key, options):
            let selected = options.indices.contains(values[keyPath: key]) ? values[keyPath: key] : 0

            VStack(alignment: .leading, spacing: 6) {
                Text(label)
                    .font(.subheadline.weight(.medium))

                Menu {
                    ForEach(options.indices, id: \.self) { index in
                        Button {
                            withAnimation(.snappy) { values[keyPath: key] = index }
                        } label: {
                            if index == selected {
                                Label(options[index], systemImage: "checkmark")
                            } else {
                                Text(options[index])
                            }
                        }
                    }
                } label: {
                    HStack(spacing: 8) {
                        Text(options.isEmpty ? "—" : options[selected])
                            .font(.subheadline.weight(.semibold))
                            .contentTransition(.opacity)

                        Spacer(minLength: 0)

                        Image(systemName: "chevron.up.chevron.down")
                            .font(.caption2.weight(.bold))
                    }
                    .foregroundStyle(Theme.accent)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 9)
                    .frame(maxWidth: .infinity)
                    .background(Theme.accent.opacity(0.12), in: .rect(cornerRadius: 12))
                    .contentShape(.rect(cornerRadius: 12))
                }
                .accessibilityLabel(label)
                .accessibilityValue(options.isEmpty ? "" : options[selected])
            }

        case let .choice(label, key, options):
            VStack(alignment: .leading, spacing: 6) {
                Text(label)
                    .font(.subheadline.weight(.medium))

                if options.count <= 4 {
                    Picker(label, selection: binding(for: key)) {
                        ForEach(options.indices, id: \.self) { index in
                            Text(options[index]).tag(index)
                        }
                    }
                    .pickerStyle(.segmented)
                    .labelsHidden()
                } else {
                    // More options than a segmented control can hold: wrap them
                    // as chips so every word stays readable.
                    LazyVGrid(
                        columns: [GridItem(.adaptive(minimum: 92), spacing: 6)],
                        alignment: .leading,
                        spacing: 6
                    ) {
                        ForEach(options.indices, id: \.self) { index in
                            choiceChip(
                                options[index],
                                selected: values[keyPath: key] == index
                            ) {
                                withAnimation(.snappy) {
                                    values[keyPath: key] = index
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    private func choiceChip(
        _ title: String,
        selected: Bool,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(selected ? Color.white : Theme.accent)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 7)
                .padding(.horizontal, 6)
                .background(selected ? Theme.accent : Theme.accent.opacity(0.12), in: .capsule)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(selected ? [.isSelected] : [])
    }

    private func binding<V>(for key: WritableKeyPath<DemoValues, V>) -> Binding<V> {
        Binding(
            get: { values[keyPath: key] },
            set: { values[keyPath: key] = $0 }
        )
    }
}


#Preview {
    ParameterControls(
        values: .constant(DemoValues()),
        params: [
            .slider("Corner radius", \DemoValues.radius, 0...40, 1),
            .toggle("Shadow on the word", \DemoValues.isOn),
            .choice("Shape", \DemoValues.choice, ["Rounded", "Capsule", "Circle", "Rectangle", "Star"]),
            .menu("Size", \DemoValues.sizeIndex, ["Mini", "Small", "Regular", "Large"])
        ]
    )
    .padding()
    .previewStores()
}
