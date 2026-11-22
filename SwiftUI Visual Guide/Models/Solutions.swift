//
//  Solutions.swift
//  SwiftUI Visual Guide
//

import Foundation

/// A plain-language answer to a request such as "put text in the background".
struct Solution: Identifiable {
    let id: String
    let title: String
    let summary: String
    let code: String
    let keywords: [String]
    let glossaryNames: [String]
}

/// Matches what the reader says they want to do against a set of prepared answers.
enum Solutions {
    static let all: [Solution] = [
        Solution(
            id: "text-on-background",
            title: "Put text on a background",
            summary: "Lay a Text over a shape in a ZStack, or give the Text itself a background — whichever you want to sit behind it.",
            code: """
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(.indigo)
                    .frame(width: 220, height: 120)

                Text("On a background")
                    .font(.headline)
                    .foregroundStyle(.white)
            }

            // or, keeping the text's own size:
            Text("Chip")
                .padding(12)
                .background(.indigo, in: .capsule)
            """,
            keywords: ["background", "behind text", "text on a background", "over a shape", "on a background"],
            glossaryNames: ["ZStack", ".background", "Text"]
        ),
        Solution(
            id: "text-over-image",
            title: "Put text over an image",
            summary: "A ZStack draws the image first and the text on top; an overlay does the same while keeping the image's size.",
            code: """
            ZStack(alignment: .bottomLeading) {
                RoundedRectangle(cornerRadius: 18)
                    .fill(.teal)
                    .frame(width: 260, height: 160)

                Text("Caption")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(14)
            }
            """,
            keywords: ["image", "over an image", "text over image", "caption", "on top of an image"],
            glossaryNames: [".overlay", "ZStack", "Image"]
        ),
        Solution(
            id: "center",
            title: "Centre a view on the screen",
            summary: "A ZStack or a frame with `maxWidth: .infinity, maxHeight: .infinity` centres whatever is inside.",
            code: """
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()

                Text("Centred")
                    .font(.largeTitle)
            }
            """,
            keywords: ["centre", "center", "in the middle", "centre a view", "middle of the screen"],
            glossaryNames: ["ZStack", ".frame", ".ignoresSafeArea"]
        ),
        Solution(
            id: "space-apart",
            title: "Push two views apart",
            summary: "A Spacer eats the free space between them, so one view pins to each edge.",
            code: """
            HStack {
                Text("Left")
                Spacer()
                Text("Right")
            }
            .padding()
            """,
            keywords: ["space between", "push apart", "apart", "edges", "spread out", "space out", "side by side"],
            glossaryNames: ["Spacer", "HStack", ".padding"]
        ),
        Solution(
            id: "button",
            title: "Make a button",
            summary: "A Button takes an action and any view as its label; style the label with padding and a background.",
            code: """
            Button {
                print("Tapped")
            } label: {
                Text("Save")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 22)
                    .padding(.vertical, 12)
                    .background(.indigo, in: .capsule)
            }
            .buttonStyle(.plain)
            """,
            keywords: ["button", "tap", "tappable", "action", "click"],
            glossaryNames: ["Button", ".buttonStyle", "Label"]
        ),
        Solution(
            id: "rounded-corners",
            title: "Round the corners of a view",
            summary: "`clipShape` cuts a view to a rounded rectangle; a RoundedRectangle draws one directly.",
            code: """
            Color.indigo
                .frame(width: 200, height: 120)
                .clipShape(.rect(cornerRadius: 24))

            RoundedRectangle(cornerRadius: 24)
                .fill(.indigo)
                .frame(width: 200, height: 120)
            """,
            keywords: ["rounded corners", "round corners", "corner radius", "rounded", "corners"],
            glossaryNames: [".clipShape", "RoundedRectangle", "Capsule"]
        ),
        Solution(
            id: "border",
            title: "Add a border to a view",
            summary: "`strokeBorder` outlines a shape, `overlay` adds a stroke over any view, and `.border` draws a square outline.",
            code: """
            RoundedRectangle(cornerRadius: 18)
                .fill(.indigo.opacity(0.12))
                .frame(width: 220, height: 120)
                .overlay {
                    RoundedRectangle(cornerRadius: 18)
                        .strokeBorder(.indigo, lineWidth: 2)
                }
            """,
            keywords: ["border", "outline", "stroke", "edge", "frame around"],
            glossaryNames: [".overlay", ".border", "RoundedRectangle"]
        ),
        Solution(
            id: "shadow",
            title: "Add a shadow",
            summary: "A shadow copies the view's silhouette behind it; a wide blur pushed down by `y` reads as height.",
            code: """
            RoundedRectangle(cornerRadius: 20)
                .fill(.white)
                .frame(width: 220, height: 120)
                .shadow(color: .black.opacity(0.15), radius: 14, y: 8)
            """,
            keywords: ["shadow", "drop shadow", "lift", "depth", "elevation"],
            glossaryNames: [".shadow", ".background"]
        ),
        Solution(
            id: "frosted",
            title: "Blur what is behind a view",
            summary: "A material background blurs and tints whatever sits behind it — that is the frosted glass look.",
            code: """
            Text("Frosted")
                .font(.headline)
                .padding(20)
                .background(.thinMaterial, in: .rect(cornerRadius: 18))
            """,
            keywords: ["blur", "frosted", "glass background", "blurred background", "translucent"],
            glossaryNames: [".blur", ".background", ".glassEffect"]
        ),
        Solution(
            id: "gradient",
            title: "Fill a shape with a gradient",
            summary: "Use a gradient where a shape takes its fill, or as a background behind any view.",
            code: """
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        colors: [.indigo, .pink],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 240, height: 140)
            """,
            keywords: ["gradient", "fade colour", "colour blend", "rainbow", "linear gradient"],
            glossaryNames: ["Color", ".background", "RoundedRectangle"]
        ),
        Solution(
            id: "scroll",
            title: "Make content scroll",
            summary: "A ScrollView scrolls along one axis; a List gives you rows, separators and swipe actions for free.",
            code: """
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(0..<20) { index in
                        Text("Row \\(index)")
                            .frame(maxWidth: .infinity)
                    }
                }
                .padding()
            }
            """,
            keywords: ["scroll", "scrolling", "scrollview", "long content", "list", "many items"],
            glossaryNames: ["ScrollView", "List", "ForEach"]
        ),
        Solution(
            id: "sheet",
            title: "Show a screen in a sheet",
            summary: "`.sheet` presents a view over the current one, bound to a Bool or to an optional item.",
            code: """
            @State private var showing = false

            Button("Open") { showing = true }
                .sheet(isPresented: $showing) {
                    Text("Sheet")
                        .presentationDetents([.medium])
                }
            """,
            keywords: ["sheet", "modal", "popup", "present", "slide up"],
            glossaryNames: [".sheet", "Button", "@State"]
        ),
        Solution(
            id: "navigate",
            title: "Go to another screen",
            summary: "A NavigationStack gives you a back button and a title; NavigationLink pushes the next screen.",
            code: """
            NavigationStack {
                NavigationLink("Details") {
                    Text("Detail screen")
                        .navigationTitle("Details")
                }
                .navigationTitle("Home")
            }
            """,
            keywords: ["navigate", "navigation", "go to another screen", "push", "back button", "next screen"],
            glossaryNames: ["NavigationStack", "NavigationLink", ".navigationTitle"]
        ),
        Solution(
            id: "animate",
            title: "Animate a value change",
            summary: "Wrap the state change in `withAnimation`, or attach `.animation(value:)` to the view or shape that changes.",
            code: """
            @State private var wide = false

            RoundedRectangle(cornerRadius: 20)
                .fill(.indigo)
                .frame(width: wide ? 240 : 120, height: 90)
                .animation(.snappy, value: wide)
                .onTapGesture { wide.toggle() }
            """,
            keywords: ["animate", "animation", "smooth", "transition", "move smoothly"],
            glossaryNames: [".animation", "withAnimation", "@State"]
        ),
        Solution(
            id: "fade",
            title: "Fade a view in and out",
            summary: "Change its opacity, or give it a transition so it fades as it is inserted and removed.",
            code: """
            Text("Fading")
                .opacity(visible ? 1 : 0)
                .animation(.easeInOut(duration: 0.3), value: visible)
            """,
            keywords: ["fade", "transparent", "opacity", "see through", "fade in", "fade out"],
            glossaryNames: [".opacity", ".transition", ".animation"]
        ),
        Solution(
            id: "repeat",
            title: "Loop an animation forever",
            summary: "Add `.repeatForever(autoreverses:)` to the animation curve.",
            code: """
            Circle()
                .fill(.pink)
                .frame(width: 80, height: 80)
                .scaleEffect(pulsing ? 1.15 : 1)
                .animation(
                    .easeInOut(duration: 0.9).repeatForever(autoreverses: true),
                    value: pulsing
                )
            """,
            keywords: ["forever", "loop", "repeat", "pulse", "keep animating"],
            glossaryNames: [".animation", ".scaleEffect", ".phaseAnimator"]
        ),
        Solution(
            id: "tap",
            title: "React to a tap",
            summary: "`onTapGesture` runs code when a view is tapped; a Button gives you the same tap with button behaviour.",
            code: """
            Text("Tap me")
                .padding()
                .background(.indigo.opacity(0.12), in: .capsule)
                .onTapGesture {
                    print("Tapped")
                }
            """,
            keywords: ["tap", "touch", "on tap", "click", "press"],
            glossaryNames: [".onTapGesture", "Button", ".contentShape"]
        ),
        Solution(
            id: "state",
            title: "Keep a value the view can change",
            summary: "`@State` gives a view its own storage; writing to it redraws the view.",
            code: """
            @State private var count = 0

            Button("Tapped \\(count) times") {
                count += 1
            }
            """,
            keywords: ["state", "change value", "counter", "update the screen", "remember a value", "variable"],
            glossaryNames: ["@State", "Button", "@Binding"]
        ),
        Solution(
            id: "share-state",
            title: "Share a value between views",
            summary: "Pass a `@Binding` to a child, or put an object in the environment with `.environmentObject`.",
            code: """
            // Parent
            @State private var rating = 0
            StarRow(rating: $rating)

            // Child
            struct StarRow: View {
                @Binding var rating: Int
            }
            """,
            keywords: ["binding", "share state", "pass a value", "child view", "environment object", "between views"],
            glossaryNames: ["@Binding", "@EnvironmentObject", "@State"]
        ),
        Solution(
            id: "text-style",
            title: "Make text bold, italic or bigger",
            summary: "`.font` picks the size and style; `.bold()` and `.italic()` layer on top of whatever font is set.",
            code: """
            Text("SwiftUI")
                .font(.title2)
                .bold()
                .italic()
            """,
            keywords: ["bold", "italic", "font", "bigger text", "font size", "text style", "underline"],
            glossaryNames: [".font", ".bold", ".italic", ".fontWeight"]
        ),
        Solution(
            id: "colour",
            title: "Colour text and shapes",
            summary: "`.foregroundStyle` colours text and symbols; shapes take colour through `.fill`.",
            code: """
            Text("Indigo")
                .foregroundStyle(.indigo)

            Circle()
                .fill(.pink)
                .frame(width: 60, height: 60)
            """,
            keywords: ["colour", "color", "tint", "change colour", "text colour"],
            glossaryNames: [".foregroundStyle", "Color", "Circle"]
        ),
        Solution(
            id: "symbol",
            title: "Show an icon",
            summary: "SF Symbols are drawn with `Image(systemName:)` and sized like text.",
            code: """
            Image(systemName: "star.fill")
                .font(.system(size: 44))
                .foregroundStyle(.yellow)
            """,
            keywords: ["icon", "symbol", "sf symbol", "image", "glyph", "picture"],
            glossaryNames: ["Image", ".font", ".foregroundStyle"]
        ),
        Solution(
            id: "card",
            title: "Build a card",
            summary: "A VStack with padding, a rounded background and a soft shadow is the whole recipe.",
            code: """
            VStack(alignment: .leading, spacing: 8) {
                Text("Card title").font(.headline)
                Text("Supporting line").font(.subheadline).foregroundStyle(.secondary)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.white, in: .rect(cornerRadius: 22))
            .shadow(color: .black.opacity(0.08), radius: 12, y: 6)
            """,
            keywords: ["card", "panel", "tile", "box", "container"],
            glossaryNames: ["VStack", ".padding", ".background", ".shadow"]
        ),
        Solution(
            id: "badge",
            title: "Pin a badge to a corner",
            summary: "An overlay with an alignment puts the badge in a corner and follows the view's size.",
            code: """
            Circle()
                .fill(.indigo)
                .frame(width: 120, height: 120)
                .overlay(alignment: .bottomTrailing) {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 30))
                        .foregroundStyle(.white, .green)
                }
            """,
            keywords: ["badge", "corner", "pin", "overlay", "top right", "notification dot"],
            glossaryNames: [".overlay", "Circle", "Image"]
        ),
        Solution(
            id: "grid",
            title: "Lay things out in a grid",
            summary: "LazyVGrid wraps cells into columns; Grid aligns rows you define yourself.",
            code: """
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(0..<6) { index in
                    RoundedRectangle(cornerRadius: 14)
                        .fill(.teal)
                        .frame(height: 80)
                }
            }
            """,
            keywords: ["grid", "columns", "rows", "masonry", "tiles", "cards"],
            glossaryNames: ["LazyVGrid", "Grid", "GridItem"]
        ),
        Solution(
            id: "progress",
            title: "Show progress",
            summary: "A ProgressView with a value draws a bar; without one it spins.",
            code: """
            ProgressView(value: 0.6)
                .tint(.indigo)
                .padding()
            """,
            keywords: ["progress", "loading", "progress bar", "spinner", "percentage"],
            glossaryNames: ["ProgressView", ".tint", "Gauge"]
        ),
        Solution(
            id: "text-input",
            title: "Let the reader type",
            summary: "A TextField edits one line bound to a String; TextEditor edits several.",
            code: """
            @State private var name = ""

            TextField("Your name", text: $name)
                .textFieldStyle(.roundedBorder)
            """,
            keywords: ["text field", "input", "type", "enter text", "textbox", "form field"],
            glossaryNames: ["TextField", "TextEditor", "@State"]
        ),
        Solution(
            id: "toggle",
            title: "Add a switch",
            summary: "A Toggle binds a Bool and shows it as a switch you can flick.",
            code: """
            @State private var on = true

            Toggle("Lights", isOn: $on)
                .tint(.orange)
            """,
            keywords: ["toggle", "switch", "on off", "setting", "boolean"],
            glossaryNames: ["Toggle", "@State", ".tint"]
        ),
        Solution(
            id: "picker",
            title: "Let the reader choose an option",
            summary: "A Picker binds a selection; `.pickerStyle(.segmented)` shows every option at once.",
            code: """
            @State private var shape = 0

            Picker("Shape", selection: $shape) {
                Text("Circle").tag(0)
                Text("Square").tag(1)
            }
            .pickerStyle(.segmented)
            """,
            keywords: ["picker", "choose", "selection", "options", "dropdown", "segmented"],
            glossaryNames: ["Picker", ".pickerStyle", "@State"]
        ),
        Solution(
            id: "glass",
            title: "Give a view Liquid Glass",
            summary: "On iOS 26, `glassEffect` wraps a view in the Liquid Glass material.",
            code: """
            Text("Liquid Glass")
                .font(.headline)
                .padding(.horizontal, 22)
                .padding(.vertical, 12)
                .glassEffect(.regular, in: .capsule)
            """,
            keywords: ["liquid glass", "glass", "frosted", "new material", "ios 26"],
            glossaryNames: [".glassEffect", "GlassEffectContainer", ".buttonStyle(.glass)"]
        )
    ]

    // MARK: - Matching

    /// Words that only glue a request together: they never decide an answer.
    private static let stopWords: Set<String> = [
        "a", "an", "the", "to", "in", "on", "of", "for", "from", "with", "at", "by", "as",
        "my", "me", "i", "we", "you", "it", "its", "this", "that", "these", "those",
        "is", "are", "am", "be", "been", "being", "was", "were",
        "and", "or", "but", "if", "so", "then",
        "how", "what", "which", "when", "where", "who", "why",
        "can", "could", "would", "should", "do", "does", "did", "will", "just", "also",
        "want", "wanna", "need", "like", "please", "help",
        "put", "make", "making", "add", "change", "turn", "set", "get", "give", "show",
        "open", "close", "something", "anything", "thing", "things", "stuff",
        "some", "any", "one", "two", "three", "multiple", "way", "properly", "correctly",
        "best", "view", "views", "look", "looks",
        "nice", "cool", "good", "great", "pretty", "beautiful", "clean", "simple",
        "modern", "fancy", "neat", "awesome",
        "red", "green", "blue", "yellow", "orange", "pink", "purple", "teal", "indigo",
        "black", "white", "gray", "grey", "brown", "cyan", "mint", "clear"
    ]

    /// How a reader puts the same idea in different words.
    private static let synonyms: [String: String] = [
        "colour": "color", "colours": "color", "colors": "color", "coloured": "color",
        "centre": "center", "centred": "center", "centered": "center", "middle": "center",
        "bigger": "large", "biggest": "large", "big": "large", "smaller": "small", "tiny": "small",
        "picture": "image", "pictures": "image", "photo": "image", "photos": "image",
        "icon": "symbol", "icons": "symbol", "symbols": "symbol", "glyph": "symbol",
        "circle": "shape", "rectangle": "shape", "square": "shape", "capsule": "shape",
        "ellipse": "shape",
        "modal": "sheet", "popup": "sheet",
        "rounded": "round", "rounding": "round",
        "tapping": "tap", "tapped": "tap", "touch": "tap", "click": "tap", "press": "tap",
        "scrollable": "scroll", "scrolling": "scroll",
        "animate": "animation", "animated": "animation", "animating": "animation", "motion": "animation",
        "spacing": "space", "gap": "space", "apart": "space",
        "outline": "border", "stroke": "border", "edge": "border",
        "frosted": "blur", "frost": "blur", "translucent": "blur",
        "behind": "background", "backdrop": "background"
    ]

    private struct Profile {
        let solution: Solution
        let title: Set<String>
        let keywords: Set<String>
        let summary: Set<String>
        let names: Set<String>
        let phrases: Set<String>
    }

    private struct ScoredSolution {
        let solution: Solution
        let score: Double
    }

    private static let profiles: [Profile] = all.map { profile(for: $0) }

    private static func profile(for solution: Solution) -> Profile {
        let keywordPhrases = solution.keywords.map { words(in: $0) }
        let namePhrases = solution.glossaryNames.map { words(in: $0) }

        let phraseTexts = ([solution.title] + solution.keywords + solution.glossaryNames)
            .map { words(in: $0).joined(separator: " ") }
            .filter { !$0.isEmpty }

        return Profile(
            solution: solution,
            title: Set(words(in: solution.title)),
            keywords: Set(keywordPhrases.flatMap { $0 }),
            summary: Set(words(in: solution.summary)),
            names: Set(namePhrases.flatMap { $0 }),
            phrases: Set(phraseTexts)
        )
    }

    /// How many answers use each word, so a rare word counts for more.
    private static let documentFrequency: [String: Int] = {
        var counts: [String: Int] = [:]

        for profile in profiles {
            let vocabulary = profile.title
                .union(profile.keywords)
                .union(profile.summary)
                .union(profile.names)

            for word in vocabulary {
                counts[word, default: 0] += 1
            }
        }

        return counts
    }()

    /// The answers that fit what the reader described, strongest first.
    ///
    /// A one-word query is treated as a lookup and left to the reference search,
    /// and an answer only appears when most of the description matches it and at
    /// least one of the words names it in its title or keywords. That keeps the
    /// answers from drifting into loosely-related advice.
    static func match(_ query: String, limit: Int = 3) -> [Solution] {
        let rawCount = rawWords(in: query).count
        let terms = words(in: query)

        guard rawCount >= 2, !terms.isEmpty else { return [] }

        let totalWeight = terms.reduce(0.0) { $0 + weight(of: $1) }
        guard totalWeight > 0 else { return [] }

        let scored: [ScoredSolution] = profiles.compactMap { profile in
            guard let score = score(profile, terms: terms, totalWeight: totalWeight) else {
                return nil
            }

            return ScoredSolution(solution: profile.solution, score: score)
        }

        guard let top = scored.map({ $0.score }).max() else { return [] }

        // Drop the also-rans: an answer has to be nearly as good as the best one.
        let floor = max(4.0, top * 0.55)

        return scored
            .filter { $0.score >= floor }
            .sorted { $0.score > $1.score }
            .prefix(limit)
            .map { $0.solution }
    }

    private static func score(
        _ profile: Profile,
        terms: [String],
        totalWeight: Double
    ) -> Double? {
        var score = 0.0
        var matchedWeight = 0.0
        var matchedTitleOrKeyword = false

        for term in terms {
            let termWeight = weight(of: term)

            if profile.title.contains(term) {
                score += termWeight * 2
                matchedWeight += termWeight
                matchedTitleOrKeyword = true
            } else if profile.keywords.contains(term) {
                score += termWeight * 1.6
                matchedWeight += termWeight
                matchedTitleOrKeyword = true
            } else if profile.names.contains(term) {
                score += termWeight * 0.9
                matchedWeight += termWeight
            } else if profile.summary.contains(term) {
                score += termWeight * 0.7
                matchedWeight += termWeight
            }
        }

        guard matchedWeight > 0 else { return nil }

        // Most of what the reader wrote has to point at this answer.
        guard matchedWeight / totalWeight >= 0.6 else { return nil }

        // A single word only answers when it names the answer's own subject.
        if terms.count == 1, !matchedTitleOrKeyword { return nil }

        score += phraseBonus(profile, terms: terms)

        return score
    }

    private static func phraseBonus(_ profile: Profile, terms: [String]) -> Double {
        guard terms.count >= 2 else { return 0 }

        let phrase = terms.joined(separator: " ")

        if profile.phrases.contains(phrase) { return 5 }
        if profile.phrases.contains(where: { $0.contains(phrase) }) { return 4 }

        for length in stride(from: min(3, terms.count), through: 2, by: -1) {
            for start in 0...(terms.count - length) {
                let window = terms[start..<(start + length)].joined(separator: " ")

                if profile.phrases.contains(where: { $0.contains(window) }) {
                    return 3
                }
            }
        }

        return 0
    }

    private static func weight(of word: String) -> Double {
        switch documentFrequency[word] ?? 0 {
        case ...1: return 3
        case 2...3: return 2.5
        case 4...6: return 2
        default: return 1
        }
    }

    private static func rawWords(in text: String) -> [String] {
        text.split { !$0.isLetter && !$0.isNumber }.map(String.init)
    }

    private static func words(in text: String) -> [String] {
        rawWords(in: text)
            .map { fold($0) }
            .filter { $0.count > 1 && !stopWords.contains($0) }
    }

    private static func fold(_ word: String) -> String {
        var folded = word.lowercased()

        if folded.count > 4, folded.hasSuffix("s"),
           !folded.hasSuffix("ss"), !folded.hasSuffix("us"), !folded.hasSuffix("is") {
            if folded.hasSuffix("ses"), folded.hasSuffix("xes"), folded.hasSuffix("zes"),
               folded.hasSuffix("ches"), folded.hasSuffix("shes") {
                folded.removeLast(2)
            } else {
                folded.removeLast()
            }
        }

        return synonyms[folded] ?? folded
    }
}
