//
//  MotionChapter.swift
//  SwiftUI Visual Guide
//

import SwiftUI

enum MotionChapter {
    static let chapter = Chapter(
        id: "motion",
        title: "Motion",
        subtitle: "Change anything smoothly, then give it some character.",
        symbol: "wand.and.stars",
        tint: Color(red: 0.62, green: 0.30, blue: 0.85),
        lessons: [
            animateLesson,
            springLesson,
            transitionLesson
        ]
    )

    // MARK: - Animations

    /// Every animation SwiftUI ships, in the order the buttons list them.
    static let animationNames = [
        "Linear", "Ease in", "Ease out", "Ease in out", "Default",
        "Spring", "Spring bounce", "Bouncy", "Snappy", "Smooth",
        "Interactive", "Interpolating", "Spring blend", "Custom curve",
        "Slow motion", "Delayed", "Repeats", "Repeat forever",
        "Classic spring", "Slow spring"
    ]

    /// One plain sentence per curve, for the preview under the track.
    static let animationNotes = [
        "Constant speed from start to finish.",
        "Starts slowly, then accelerates.",
        "Starts quickly, then eases in.",
        "Slow at both ends, quickest in the middle.",
        "The system's own default: a short, smooth spring.",
        "A classic spring, with the response and damping you name.",
        "A spring that overshoots and settles back.",
        "A spring with a livelier overshoot.",
        "Quick and slightly springy — the system's usual choice.",
        "No overshoot, just a soft stop.",
        "Follows a drag, for gestures you are still making.",
        "A spring you shape by stiffness and damping.",
        "Blends from the current animation into the new spring.",
        "A curve of your own, through two control points.",
        "The same ease, played at a fraction of its speed.",
        "The same ease, held back for a moment before it starts.",
        "Three passes, there and back each time.",
        "Never stops: it keeps going back and forth.",
        "A spring described the old way, by mass, stiffness and damping.",
        "The same spring stretched out, for a slower, softer settle."
    ]

    /// What the animation moves.
    private static let previewNames = ["Shape", "Circle", "Text", "Icon", "Card"]

    /// The animations only text has, in the order the buttons list them.
    private static let textNames = ["Numbers", "Interpolate", "Opacity", "Instant"]

    private static func contentTransitionCode(_ index: Int) -> String {
        switch index {
        case 1: return ".interpolate"
        case 2: return ".opacity"
        case 3: return ".identity"
        default: return ".numericText()"
        }
    }

    /// The real content transition behind that code, for the text on screen.
    static func textContentTransition(_ index: Int) -> ContentTransition {
        switch index {
        case 1: return .interpolate
        case 2: return .opacity
        case 3: return .identity
        default: return .numericText()
        }
    }

    static func animationCode(_ index: Int) -> String {
        switch index {
        case 1: return ".easeIn(duration: 0.6)"
        case 2: return ".easeOut(duration: 0.6)"
        case 3: return ".easeInOut(duration: 0.6)"
        case 4: return ".default"
        case 5: return ".spring(response: 0.5, dampingFraction: 0.7)"
        case 6: return ".spring(duration: 0.6, bounce: 0.35)"
        case 7: return ".bouncy(duration: 0.6)"
        case 8: return ".snappy(duration: 0.55)"
        case 9: return ".smooth(duration: 0.6)"
        case 10: return ".interactiveSpring(response: 0.45, dampingFraction: 0.6)"
        case 11: return ".interpolatingSpring(stiffness: 120, damping: 12)"
        case 12: return ".spring(response: 0.5, dampingFraction: 0.7, blendDuration: 0.4)"
        case 13: return ".timingCurve(0.2, 0.9, 0.1, 1, duration: 0.6)"
        case 14: return ".easeInOut(duration: 0.6).speed(0.35)"
        case 15: return ".easeInOut(duration: 0.5).delay(0.35)"
        case 16: return ".easeInOut(duration: 0.5).repeatCount(3, autoreverses: true)"
        case 17: return ".easeInOut(duration: 0.6).repeatForever(autoreverses: true)"
        case 18: return ".interpolatingSpring(mass: 1, stiffness: 120, damping: 12)"
        case 19: return ".spring(duration: 1.4, bounce: 0.2)"
        default: return ".linear(duration: 0.6)"
        }
    }

    /// The real animation behind that code, so the preview plays what it prints.
    static func motionCurve(_ index: Int) -> Animation {
        switch index {
        case 1: return .easeIn(duration: 0.6)
        case 2: return .easeOut(duration: 0.6)
        case 3: return .easeInOut(duration: 0.6)
        case 4: return .default
        case 5: return .spring(response: 0.5, dampingFraction: 0.7)
        case 6: return .spring(duration: 0.6, bounce: 0.35)
        case 7: return .bouncy(duration: 0.6)
        case 8: return .snappy(duration: 0.55)
        case 9: return .smooth(duration: 0.6)
        case 10: return .interactiveSpring(response: 0.45, dampingFraction: 0.6)
        case 11: return .interpolatingSpring(stiffness: 120, damping: 12)
        case 12: return .spring(response: 0.5, dampingFraction: 0.7, blendDuration: 0.4)
        case 13: return .timingCurve(0.2, 0.9, 0.1, 1, duration: 0.6)
        case 14: return .easeInOut(duration: 0.6).speed(0.35)
        case 15: return .easeInOut(duration: 0.5).delay(0.35)
        case 16: return .easeInOut(duration: 0.5).repeatCount(3, autoreverses: true)
        case 17: return .easeInOut(duration: 0.6).repeatForever(autoreverses: true)
        case 18: return .interpolatingSpring(mass: 1, stiffness: 120, damping: 12)
        case 19: return .spring(duration: 1.4, bounce: 0.2)
        default: return .linear(duration: 0.6)
        }
    }

    /// The thing that moves, written as code before any motion is added.
    private static func previewLines(_ v: DemoValues) -> [String] {
        switch v.previewSubject {
        case 1:
            return [
                "Circle()",
                "    .fill(.purple)",
                "    .frame(width: 100, height: 100)"
            ]
        case 2:
            let source = v.textTransition == 0
                ? "Text(\"\\(pass)\")"
                : "Text(pass.isMultiple(of: 2) ? \"Animate\" : \"SwiftUI\")"

            return [
                source,
                "    .font(.system(size: 30, weight: .bold))",
                "    .foregroundStyle(.purple)",
                "    .contentTransition(\(contentTransitionCode(v.textTransition)))"
            ]
        case 3:
            return [
                "Image(systemName: \"wand.and.stars\")",
                "    .font(.system(size: 54))",
                "    .foregroundStyle(.purple)"
            ]
        case 4:
            return [
                "RoundedRectangle(cornerRadius: 20)",
                "    .fill(Color(uiColor: .secondarySystemBackground))",
                "    .frame(width: 140, height: 84)",
                "    .overlay {",
                "        Text(\"Card\")",
                "            .font(.headline)",
                "            .foregroundStyle(.purple)",
                "    }"
            ]
        default:
            return [
                "RoundedRectangle(cornerRadius: 24)",
                "    .fill(.purple)",
                "    .frame(width: 100, height: 100)"
            ]
        }
    }

    private static func animateCode(_ v: DemoValues) -> String {
        var lines = ["VStack(spacing: 22) {"]
        lines += previewLines(v).map { "    " + $0 }
        lines.append("        .offset(x: pass.isMultiple(of: 2) ? -64 : 64)")
        lines.append("        .scaleEffect(pass.isMultiple(of: 2) ? 1 : 1.08)")
        lines.append("        .animation(\(animationCode(v.animationStyle)), value: pass)")
        lines.append("")
        lines.append("    Button(\"Animate\") { pass += 1 }")
        lines.append("}")
        return lines.joined(separator: "\n")
    }

    static let animateLesson = Lesson(
        id: "motion.animate",
        title: "Animation",
        subtitle: "Tell SwiftUI how a change should travel, not how to draw it.",
        bullets: [
            "`.animation(_:value:)` animates whenever the value you name changes — you only set the end state.",
            "The glides: `.linear` moves at one speed, `.easeIn` starts slow, `.easeOut` stops slowly, `.easeInOut` does both and `.default` is SwiftUI's own choice.",
            "The springs: `.spring(response:dampingFraction:)`, `.spring(duration:bounce:)`, `.bouncy`, `.snappy` and `.smooth` are the built-in feel; `.interactiveSpring` is tuned for a finger and `.interpolatingSpring` takes stiffness and damping instead.",
            "`.timingCurve` draws a curve by hand from two control points, when one of the presets is not quite right.",
            "`.speed`, `.delay` and `.repeatCount` change any animation rather than replacing it — slow motion, a late start, or a few passes back and forth.",
            "Text has animations of its own: `.contentTransition(.numericText())` rolls digits, `.interpolate` morphs one word into another, `.opacity` fades it and `.identity` swaps with no effect at all.",
            "The buttons under What moves keep the same curve and swap only the view — a shape, a circle, text, an icon or a card — so an animation can be moved onto anything."
        ],
        tip: "Pick Text under What moves to get the text buttons, then try Numbers and Interpolate: the curve drives how fast the text changes, the content transition decides what changes about it.",
        params: [
            .choice("Animation", \DemoValues.animationStyle, animationNames),
            .choice("What moves", \DemoValues.previewSubject, previewNames),
            .choice("Text effect", \DemoValues.textTransition, textNames)
        ],
        visibleParams: { v in
            var controls: [ParamSpec] = [
                .choice("Animation", \DemoValues.animationStyle, animationNames),
                .choice("What moves", \DemoValues.previewSubject, previewNames)
            ]

            // The text effects only mean something while text is what moves.
            if v.previewSubject == 2 {
                controls.append(.choice("Text effect", \DemoValues.textTransition, textNames))
            }

            return controls
        },
        initial: DemoValues(animationStyle: 3, previewSubject: 0),
        code: { v in
            animateCode(v)
        },
        demo: { v in
            AnyView(AnimateDemo(values: v))
        }
    )

    // MARK: - Springs

    static let springLesson = Lesson(
        id: "motion.spring",
        title: "Springs",
        subtitle: "The animation that feels physical, because it is modelled on a spring.",
        bullets: [
            "`.spring(response:dampingFraction:)` is the practical spring: response is the speed, damping is the bounce.",
            "Damping below about 0.6 overshoots and wobbles; 1.0 settles with no bounce at all.",
            "Springs are the default choice for anything that moves under a finger."
        ],
        tip: "Tap Bounce and watch the overshoot. Then imagine damping at 0.9 — the same motion, just calmer.",
        code: { _ in
            """
            Circle()
                .fill(.pink)
                .frame(width: 68, height: 68)
                .offset(x: moved ? 86 : -86)
                .animation(.spring(response: 0.42, dampingFraction: 0.5), value: moved)
            """
        },
        demo: { _ in
            AnyView(SpringDemo())
        }
    )

    // MARK: - Transitions

    static let transitionLesson = Lesson(
        id: "motion.transition",
        title: "Transitions",
        subtitle: "How a view enters and leaves when it is inserted or removed.",
        bullets: [
            "`if` inside a view builds and destroys the conditional view — a `.transition` decides how that looks.",
            "`.scale`, `.opacity` and `.move` are the building blocks; `.combined(with:)` runs two at once.",
            "A transition only plays inside an animation, so wrap the insert or remove in `withAnimation`."
        ],
        tip: "Without `withAnimation`, the view pops in and out with no transition at all. That is the most common transition bug.",
        code: { _ in
            """
            ZStack {
                if shown {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(.purple)
                        .transition(.scale.combined(with: .opacity))
                }
            }

            Button("Toggle") {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                    shown.toggle()
                }
            }
            """
        },
        demo: { _ in
            AnyView(TransitionDemo())
        }
    )
}
