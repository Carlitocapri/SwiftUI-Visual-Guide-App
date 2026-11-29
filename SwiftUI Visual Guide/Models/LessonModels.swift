//
//  LessonModels.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// The knobs a lesson's live preview can respond to.
/// Each lesson starts from its own `initial` values and lets the reader drag them.
struct DemoValues: Equatable {
    var radius: Double = 14
    var padding: Double = 20
    var spacing: Double = 12
    var scale: Double = 1
    var rotation: Double = 0
    var opacity: Double = 1
    var fontSize: Double = 26
    var shadow: Double = 10
    var lineWidth: Double = 4
    var offsetX: Double = 0
    var hue: Double = 0.62
    var count: Int = 3
    var isOn: Bool = true
    var text: String = "Hello, SwiftUI"
    var brightness: Double = 0.35
    var contrast: Double = 1.8
    var saturation: Double = 0.35
    var blur: Double = 6
    var kerning: Double = 8
    var tracking: Double = 8
    var lineGap: Double = 14
    var offsetY: Double = 0
    var choice: Int = 0
    var priority: Double = 1
    /// A second shape's own size, for lessons that compare two.
    var innerSize: Double = 110
    /// The tint picked for a shadow, as an index into the lesson's list.
    var shadowHue: Int = 0
    /// A size preset for a control, as an index into the lesson's list.
    var sizeIndex: Int = 2
    /// A colour from the lesson's palette, as an index into its list.
    var tintIndex: Int = 0
    /// The shape of a control's border or background, as an index into its list.
    var borderShape: Int = 0
    /// Side padding for a control the reader sizes themselves.
    var widthPadding: Double = 24
    /// Top and bottom padding for a control the reader sizes themselves.
    var heightPadding: Double = 14
    /// The outline a shape is traced with, as an index into the lesson's list.
    var borderStyle: Int = 0
    /// Solid, dashed or dotted, as an index into the lesson's list.
    var lineStyle: Int = 0
    /// The curve an animation travels on, as an index into the lesson's list.
    var animationStyle: Int = 0
    /// What an animation moves, as an index into the lesson's list.
    var previewSubject: Int = 0
    /// Which text animation runs, as an index into the lesson's list.
    var textTransition: Int = 0
    /// The weight picked in the font lab, as an index into its list.
    var weightIndex: Int = 0
    /// The font design picked in the font lab, as an index into its list.
    var designIndex: Int = 0
}

/// A control the reader can move, wired to a value in `DemoValues`.
enum ParamSpec {
    case text(String, WritableKeyPath<DemoValues, String>)
    case slider(String, WritableKeyPath<DemoValues, Double>, ClosedRange<Double>, Double)
    case toggle(String, WritableKeyPath<DemoValues, Bool>)
    /// A toggle whose label names the state it is in: on title and off title.
    case switchToggle(on: String, off: String, WritableKeyPath<DemoValues, Bool>)
    case stepper(String, WritableKeyPath<DemoValues, Int>, ClosedRange<Int>)
    case choice(String, WritableKeyPath<DemoValues, Int>, [String])
    /// A drop-down menu for a list too long to show all at once.
    case menu(String, WritableKeyPath<DemoValues, Int>, [String])
}

struct Lesson: Identifiable {
    let id: String
    let title: String
    let subtitle: String
    let bullets: [String]
    let tip: String?
    let params: [ParamSpec]
    let initial: DemoValues

    /// The controls that make sense right now: a size slider appears only once
    /// the reader picks a custom size, and a corner slider only once the shape
    /// has corners to round.
    let visibleParams: (DemoValues) -> [ParamSpec]

    /// The snippet shown under the preview. It is generated from the same values,
    /// so the code rewrites itself as the reader drags a control.
    let code: (DemoValues) -> String

    /// The real, running SwiftUI view shown in the preview canvas.
    let demo: (DemoValues) -> AnyView

    init(
        id: String,
        title: String,
        subtitle: String,
        bullets: [String],
        tip: String? = nil,
        params: [ParamSpec] = [],
        visibleParams: ((DemoValues) -> [ParamSpec])? = nil,
        initial: DemoValues = DemoValues(),
        code: @escaping (DemoValues) -> String,
        demo: @escaping (DemoValues) -> AnyView
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.bullets = bullets
        self.tip = tip
        self.params = params
        self.visibleParams = visibleParams ?? { _ in params }
        self.initial = initial
        self.code = code
        self.demo = demo
    }
}

struct Chapter: Identifiable {
    let id: String
    let title: String
    let subtitle: String
    let symbol: String
    let tint: Color
    let lessons: [Lesson]
}

/// Number formatting for the generated code: 16 rather than 16.0.
enum Fmt {
    static func num(_ value: Double) -> String {
        if abs(value.rounded() - value) < 0.001 {
            return String(Int(value.rounded()))
        }
        return String(format: "%.2f", value)
    }
}

enum Curriculum {
    static let chapters: [Chapter] = [
        FoundationsChapter.chapter,
        LayoutChapter.chapter,
        ModifiersChapter.chapter,
        ControlsChapter.chapter,
        MotionChapter.chapter,
        DataChapter.chapter,
        NavigationChapter.chapter,
        AdvancedChapter.chapter
    ]

    static var allLessons: [Lesson] {
        chapters.flatMap(\.lessons)
    }

    static var lessonCount: Int {
        allLessons.count
    }

    static func nextLesson(afterCompleted completed: Set<String>) -> Lesson? {
        allLessons.first { !completed.contains($0.id) }
    }

    static func lesson(after lesson: Lesson) -> Lesson? {
        guard let index = allLessons.firstIndex(where: { $0.id == lesson.id }),
              index + 1 < allLessons.count else { return nil }
        return allLessons[index + 1]
    }

    static func chapter(for lesson: Lesson) -> Chapter? {
        chapters.first { chapter in
            chapter.lessons.contains { $0.id == lesson.id }
        }
    }
}
