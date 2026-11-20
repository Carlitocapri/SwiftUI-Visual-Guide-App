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

    static let buttonLesson = Lesson(
        id: "controls.button",
        title: "Buttons",
        subtitle: "A tappable view, built from whatever you put in its label.",
        bullets: [
            "`Button` takes an action closure and a label. The label is ordinary SwiftUI — text, an icon, or a whole styled stack.",
            "`.buttonStyle(.bordered)` and `.borderedProminent` give you system styling; `.plain` hands the look entirely to you.",
            "`.tint()` colours the system styles without changing the shape."
        ],
        tip: "Tap the big button in the preview — the label reads `@State`, so it updates itself.",
        params: [
            .slider("Corner radius", \DemoValues.radius, 0...34, 1)
        ],
        initial: DemoValues(radius: 14),
        code: { v in
            """
            Button {
                withAnimation(.snappy) { taps += 1 }
            } label: {
                Label("Tapped \\(taps)×", systemImage: "hand.tap")
                    .padding(.horizontal, 24)
                    .padding(.vertical, 14)
                    .background(.indigo, in: .rect(cornerRadius: \(Fmt.num(v.radius))))
                    .foregroundStyle(.white)
            }
            .buttonStyle(.plain)
            """
        },
        demo: { v in
            AnyView(ButtonDemo(cornerRadius: v.radius))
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
            "The options must match the selection's type, so give the model an `Identifiable` enum."
        ],
        tip: "The selection can be anything `Hashable` — an enum, a string, an index. An enum keeps it type-safe.",
        code: { _ in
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
            .pickerStyle(.segmented)
            """
        },
        demo: { _ in
            AnyView(PickerDemo())
        }
    )
}
