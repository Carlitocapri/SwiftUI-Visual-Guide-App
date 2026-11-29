//
//  GlossaryDemo.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// One rendered setting of a demonstration, shown in the "All effects" grid.
struct GlossaryVariant: Identifiable {
    let id: String
    let label: String

    /// The values this tile was rendered from.
    let values: DemoValues

    /// Puts this tile's setting onto the live values, leaving everything else alone.
    let apply: (inout DemoValues) -> Void

    /// The code behind this setting, when the entry knows how to write it.
    let code: String?

    let view: AnyView
}

/// The variants that come from a single control, under that control's name.
struct GlossaryVariantGroup: Identifiable {
    var id: String { title }
    let title: String
    let variants: [GlossaryVariant]
}

/// The live example behind a cheat sheet entry: a rendered view, optional
/// controls, and the lesson that teaches it.
struct GlossaryDemo {
    var params: [ParamSpec] = []
    var initial: DemoValues = DemoValues()
    let view: (DemoValues) -> AnyView
    var lessonID: String? = nil

    /// The code for the current values, when the entry has one. It is generated
    /// from the same values the preview renders.
    var code: ((DemoValues) -> String)? = nil

    /// Every setting this demonstration can take, rendered side by side.
    var variantGroups: [GlossaryVariantGroup] {
        var groups: [GlossaryVariantGroup] = []

        for param in params {
            switch param {
            case let .slider(label, key, range, step):
                let values = GlossaryDemo.stops(in: range, step: step)
                guard values.count > 1 else { continue }

                groups.append(
                    GlossaryVariantGroup(
                        title: label,
                        variants: values.map { value in
                            var values = initial
                            values[keyPath: key] = value
                            return variant(
                                group: label,
                                label: Fmt.num(value),
                                values: values,
                                apply: { $0[keyPath: key] = value }
                            )
                        }
                    )
                )

            case let .choice(label, key, options):
                guard options.count > 1 else { continue }

                groups.append(
                    GlossaryVariantGroup(
                        title: label,
                        variants: options.indices.map { index in
                            var values = initial
                            values[keyPath: key] = index
                            return variant(
                                group: label,
                                label: options[index],
                                values: values,
                                apply: { $0[keyPath: key] = index }
                            )
                        }
                    )
                )

            case let .menu(label, key, options):
                guard options.count > 1 else { continue }

                groups.append(
                    GlossaryVariantGroup(
                        title: label,
                        variants: options.indices.map { index in
                            var values = initial
                            values[keyPath: key] = index
                            return variant(
                                group: label,
                                label: options[index],
                                values: values,
                                apply: { $0[keyPath: key] = index }
                            )
                        }
                    )
                )

            case let .toggle(label, key):
                groups.append(
                    GlossaryVariantGroup(
                        title: label,
                        variants: [false, true].map { isOn in
                            var values = initial
                            values[keyPath: key] = isOn
                            return variant(
                                group: label,
                                label: isOn ? "On" : "Off",
                                values: values,
                                apply: { $0[keyPath: key] = isOn }
                            )
                        }
                    )
                )

            case let .switchToggle(on, off, key):
                groups.append(
                    GlossaryVariantGroup(
                        title: "Toggle",
                        variants: [(false, off), (true, on)].map { isOn, label in
                            var values = initial
                            values[keyPath: key] = isOn
                            return variant(
                                group: "Toggle",
                                label: label,
                                values: values,
                                apply: { $0[keyPath: key] = isOn }
                            )
                        }
                    )
                )

            case let .stepper(label, key, range):
                var candidates: [Int] = []
                for value in [range.lowerBound, (range.lowerBound + range.upperBound) / 2, range.upperBound] {
                    if !candidates.contains(value) {
                        candidates.append(value)
                    }
                }
                guard candidates.count > 1 else { continue }

                groups.append(
                    GlossaryVariantGroup(
                        title: label,
                        variants: candidates.map { value in
                            var values = initial
                            values[keyPath: key] = value
                            return variant(
                                group: label,
                                label: "\(value)",
                                values: values,
                                apply: { $0[keyPath: key] = value }
                            )
                        }
                    )
                )

            case .text:
                continue
            }
        }

        return groups
    }

    private func variant(
        group: String,
        label: String,
        values: DemoValues,
        apply: @escaping (inout DemoValues) -> Void
    ) -> GlossaryVariant {
        GlossaryVariant(
            id: "\(group)-\(label)",
            label: label,
            values: values,
            apply: apply,
            code: code?(values),
            view: view(values)
        )
    }

    /// Five evenly spaced, step-aligned values across a slider's range.
    private static func stops(in range: ClosedRange<Double>, step: Double) -> [Double] {
        let span = range.upperBound - range.lowerBound
        guard span > 0 else { return [range.lowerBound] }

        var result: [Double] = []

        for fraction in [0.0, 0.25, 0.5, 0.75, 1.0] {
            let raw = range.lowerBound + span * fraction
            let snapped: Double
            if step > 0 {
                snapped = ((raw - range.lowerBound) / step).rounded() * step + range.lowerBound
            } else {
                snapped = raw
            }

            let clamped = min(max(snapped, range.lowerBound), range.upperBound)
            if !result.contains(where: { abs($0 - clamped) < 0.0001 }) {
                result.append(clamped)
            }
        }

        return result
    }
}
