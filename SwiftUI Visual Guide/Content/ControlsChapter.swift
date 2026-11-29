//
//  ControlsChapter.swift
//  SwiftUI Visual Guide
//

import SwiftUI

enum ControlsChapter {
    static let chapter = Chapter(
        id: "controls",
        title: "Controls",
        subtitle: "The buttons, switches and fields people actually touch.",
        symbol: "slider.horizontal.3",
        tint: Color(red: 0.95, green: 0.55, blue: 0.10),
        lessons: [
            buttonLesson,
            toggleLesson,
            textFieldLesson,
            pickerLesson
        ]
    )

    // MARK: - Buttons

    /// Every control the Buttons lesson can offer. The size and corner sliders
    /// are dropped until the choices above them make them mean something.
    private static var buttonParams: [ParamSpec] {
        [
            .menu("Button style", \DemoValues.choice, DemoButtonStyle.allCases.map(\.title)),
            .menu("Border shape", \DemoValues.borderShape, DemoBorderShape.allCases.map(\.title)),
            .slider("Corner radius", \DemoValues.radius, 0...34, 1),
            .menu("Size", \DemoValues.sizeIndex, DemoButtonSize.allCases.map(\.title)),
            .slider("Width padding", \DemoValues.widthPadding, 6...48, 1),
            .slider("Height padding", \DemoValues.heightPadding, 4...32, 1),
            .menu("Colour", \DemoValues.tintIndex, DemoButtonTint.allCases.map(\.title)),
            .switchToggle(on: "Icon and text", off: "Text only", \DemoValues.isOn)
        ]
    }

    static let buttonLesson = Lesson(
        id: "controls.button",
        title: "Buttons",
        subtitle: "A tappable view, built from whatever you put in its label.",
        bullets: [
            "`Button` takes an action closure and a label. The label is ordinary SwiftUI — text, an icon, or a whole styled stack.",
            "`.buttonStyle()` picks the chrome: `.bordered`, `.borderedProminent`, `.glass` and `.glassProminent` draw the button themselves around your label, while `.plain` and `.borderless` draw nothing at all.",
            "`.buttonBorderShape()` decides the outline a drawn button takes — `.roundedRectangle(radius:)` or `.capsule` — and `.tint()` colours it. A glass button takes the tint as the colour of its glass.",
            "`.controlSize()` scales a drawn button; with plain and borderless nothing is drawn for you, so the label's own padding is the size. Custom under Size gives the label your own padding whatever the style.",
            "A drop-down is just a `Menu` of `Button`s, one per option, so a long list of styles stays folded away until someone opens it."
        ],
        tip: "A bezel style draws the whole button: the outline, the size and the tint all come from those selectors, and the label stays plain. Switch to Plain or Borderless and nothing is drawn for you, so the label fills a chip in the same shape, size and colour. Custom under Size puts your own padding inside the label whichever style is picked.",
        params: buttonParams,
        visibleParams: { v in
            let border = DemoBorderShape(rawValue: v.borderShape) ?? .rounded
            let isCustomSize = v.sizeIndex == DemoButtonSize.custom.rawValue

            return buttonParams.filter { param in
                switch param {
                case .slider("Corner radius", _, _, _):
                    return border.usesRadius
                case .slider("Width padding", _, _, _), .slider("Height padding", _, _, _):
                    return isCustomSize
                default:
                    return true
                }
            }
        },
        initial: DemoValues(
            radius: 14,
            choice: 1,
            sizeIndex: 2,
            tintIndex: 0,
            borderShape: 0,
            widthPadding: 24,
            heightPadding: 14
        ),
        code: { v in
            ButtonLook(values: v).code
        },
        demo: { v in
            AnyView(ButtonDemo(values: v))
        }
    )

    // MARK: - Toggles & sliders

    static let toggleLesson = Lesson(
        id: "controls.toggle",
        title: "Toggles & Sliders",
        subtitle: "Switches for yes and no, sliders for somewhere in between.",
        bullets: [
            "Both take a `@Binding` — pass `$value` and the control edits the state you own.",
            "`.labelsHidden()` keeps the control but drops the text, for compact rows.",
            "`.tint()` sets the fill of the switch and the track of the slider in one line."
        ],
        tip: "A slider's value is a Double from 0 to 1 by default. Multiply it to drive a width, a volume or an opacity.",
        code: { _ in
            """
            @State private var lightsOn = true
            @State private var level = 0.6

            HStack {
                Image(systemName: lightsOn ? "sun.max.fill" : "moon.fill")
                Toggle("Lights", isOn: $lightsOn)
                    .labelsHidden()
                    .tint(.orange)
            }

            Slider(value: $level)
                .tint(.orange)
            """
        },
        demo: { _ in
            AnyView(ToggleSliderDemo())
        }
    )

    // MARK: - Text fields

    static let textFieldLesson = Lesson(
        id: "controls.textfield",
        title: "Text Fields",
        subtitle: "Where the keyboard comes in and a string comes out.",
        bullets: [
            "`TextField` takes a placeholder and a `Binding<String>`, and edits it in place.",
            "`.textFieldStyle(.roundedBorder)` gives the familiar inset box.",
            "`.autocorrectionDisabled()` and `.textInputAutocapitalization(.never)` matter for names, codes and searches."
        ],
        tip: "Type in the field — the greeting below is computed from the same `@State`, so it changes as you type.",
        code: { _ in
            """
            @State private var name = ""

            TextField("Your name", text: $name)
                .textFieldStyle(.roundedBorder)
                .autocorrectionDisabled()

            Text(name.isEmpty ? "Start typing…" : "Hello, \\(name)!")
                .font(.title3.weight(.semibold))
            """
        },
        demo: { _ in
            AnyView(TextFieldDemo())
        }
    )

    // MARK: - Pickers

    static let pickerLesson = Lesson(
        id: "controls.picker",
        title: "Pickers",
        subtitle: "One choice out of a set, shown in whatever style fits.",
        bullets: [
            "`Picker` binds a selection and lists its options with `.tag()` — the tag is what gets stored.",
            "`.pickerStyle(.segmented)` shows every option at once, which is perfect for two to four choices.",
            "`.pickerStyle(.menu)` hides the options behind a button that opens a pop-up list, and `.wheel` gives you a scrolling drum for longer lists.",
            "`.pickerStyle(.inline)` lays the options out as rows, so it is meant to sit inside a `Form` or a `List`.",
            "The options must match the selection's type, so give the model an `Identifiable` enum."
        ],
        tip: "Switch the style control under the preview: the same three options drawn four different ways. Pick Capsule to see the shape change.",
        params: [
            .choice("Picker style", \DemoValues.choice, ["Segmented", "Menu", "Wheel", "Inline"])
        ],
        initial: DemoValues(choice: 0),
        code: { v in
            """
            enum DemoShape: String, CaseIterable {
                case circle, square, capsule
            }

            @State private var shape: DemoShape = .circle

            Picker("Shape", selection: $shape) {
                ForEach(DemoShape.allCases, id: \\.self) { option in
                    Text(option.rawValue.capitalized).tag(option)
                }
            }
            .pickerStyle(.\(pickerStyleCode(v.choice)))
            """
        },
        demo: { values in
            AnyView(PickerDemo(styleIndex: values.choice))
        }
    )

    /// The style name that matches the reader's choice in the control above.
    private static func pickerStyleCode(_ index: Int) -> String {
        let styles = ["segmented", "menu", "wheel", "inline"]
        return styles[min(max(index, 0), styles.count - 1)]
    }
}
