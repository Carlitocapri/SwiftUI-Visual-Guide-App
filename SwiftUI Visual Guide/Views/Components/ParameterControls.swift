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

        case let .choice(label, key, options):
            VStack(alignment: .leading, spacing: 6) {
                Text(label)
                    .font(.subheadline.weight(.medium))

                Picker(label, selection: binding(for: key)) {
                    ForEach(options.indices, id: \.self) { index in
                        Text(options[index]).tag(index)
                    }
                }
                .pickerStyle(.segmented)
                .labelsHidden()
            }
        }
    }

    private func binding<V>(for key: WritableKeyPath<DemoValues, V>) -> Binding<V> {
        Binding(
            get: { values[keyPath: key] },
            set: { values[keyPath: key] = $0 }
        )
    }
}
