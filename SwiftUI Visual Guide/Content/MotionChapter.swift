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

    static let animateLesson = Lesson(
        id: "motion.animate",
        title: "Animation",
        subtitle: "Tell SwiftUI how a change should travel, not how to draw it.",
        bullets: [
            "`.animation(_:value:)` animates whenever the value you name changes — you only set the end state.",
            "`.easeInOut` is the safe default: gentle acceleration, gentle stop.",
            "`withAnimation { ... }` does the same for one specific change, which is often clearer to read."
        ],
        tip: "Animate only what changes. Everything else inside the block re-lays out too, which is usually what you want — but check it.",
        code: { _ in
            """
            RoundedRectangle(cornerRadius: 24)
                .fill(.purple)
                .frame(width: wide ? 250 : 110, height: 118)
                .animation(.easeInOut(duration: 0.45), value: wide)

            Button("Animate") { wide.toggle() }
            """
        },
        demo: { _ in
            AnyView(AnimateDemo())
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
