//
//  GlossarySubject.swift
//  SwiftUI Visual Guide
//
//  What each cheat sheet entry modifies, so the sheet can be read by the thing
//  you are working on — an image, a list row, a sheet — instead of by category.
//

import Foundation

enum GlossarySubject {
    /// The subjects in the order the sheet shows them, broad ones first.
    static let all = [
        "Text",
        "Images & symbols",
        "Controls",
        "Colour & effects",
        "Layout & sizing",
        "Lists & rows",
        "Scrolling",
        "Navigation & bars",
        "Search",
        "Sheets & presentations",
        "Motion",
        "State & data",
        "Input & keyboard",
        "Accessibility",
        "System"
    ]

    /// Prefixes that decide the subject, checked in order, so a more specific
    /// family such as `.listRow` wins over the general `.list`.
    private static let rules: [(prefixes: [String], subject: String)] = [
        ([".listRow", ".listSection", ".onDelete", ".onMove", ".swipeActions", ".refreshable"], "Lists & rows"),
        ([".accessibility"], "Accessibility"),
        ([".keyboard", ".submitLabel", ".textContentType", ".textInputAutocapitalization",
          ".autocorrection", ".onSubmit", ".writingTools", ".focusable", ".defaultFocus"], "Input & keyboard"),
        ([".searchable", ".searchSuggestions", ".searchScopes", ".searchToolbar"], "Search"),
        ([".navigation", ".toolbar", ".tabItem", ".tabView", ".badge"], "Navigation & bars"),
        ([".presentation", ".sheet", ".fullScreenCover", ".popover", ".alert",
          ".confirmationDialog", ".interactiveDismiss"], "Sheets & presentations"),
        ([".scroll"], "Scrolling"),
        ([".grid", ".lazyVGrid", ".lazyHGrid", ".containerRelativeFrame"], "Layout & sizing"),
        ([".resizable", ".scaledTo", ".interpolation", ".antialiased", ".imageScale",
          ".symbol"], "Images & symbols"),
        ([".font", ".text", ".line", ".bold", ".italic", ".underline", ".strikethrough",
          ".kerning", ".tracking", ".truncation", ".minimumScale", ".monospaced",
          ".baseline", ".allowsTightening", ".flipsForRightToLeft", ".textRenderer",
          ".textCase", ".multilineTextAlignment"], "Text"),
        ([".animation", ".transition", ".keyframe", ".phaseAnimator", ".contentTransition",
          ".matchedGeometry", ".matchedTransition", ".navigationTransition", ".transaction",
          ".spring", ".symbolEffect"], "Motion"),
        ([".button", ".controlSize", ".labelStyle", ".picker", ".toggle", ".menu",
          ".gauge", ".progressView", ".datePicker", ".textField", ".stepper",
          ".labeledContent", ".controlGroup", ".form", ".labelsHidden"], "Controls"),
        ([".fill", ".stroke", ".trim", ".inset", ".clip", ".mask", ".overlay", ".background",
          ".border", ".shadow", ".blur", ".opacity", ".brightness", ".saturation", ".contrast",
          ".grayscale", ".hueRotation", ".colorMultiply", ".colorInvert", ".blendMode",
          ".drawingGroup", ".luminanceToAlpha", ".compositingGroup", ".redacted", ".visualEffect",
          ".layerEffect", ".distortionEffect", ".colorEffect", ".projectionEffect",
          ".transformEffect", ".glassEffect", ".tint", ".accentColor", ".foregroundStyle",
          ".backgroundStyle", ".backgroundExtension"], "Colour & effects"),
        ([".frame", ".padding", ".offset", ".position", ".scaleEffect", ".rotation",
          ".aspectRatio", ".fixedSize", ".layoutPriority", ".zIndex", ".clipped", ".hidden",
          ".ignoresSafeArea", ".safeArea", ".contentMargins", ".scenePadding", ".coordinateSpace",
          ".geometryGroup", ".containerShape", ".layoutDirection", ".contentShape", ".spacing",
          ".alignmentGuide", ".layout"], "Layout & sizing"),
        ([".task", ".onChange", ".onAppear", ".onDisappear", ".environment", ".id",
          ".onReceive", ".onGeometryChange", "@"], "State & data")
    ]

    /// The subject for one entry: the first rule that matches its name, and the
    /// entry's category when none does.
    static func subject(for name: String, category: String) -> String {
        for rule in rules where rule.prefixes.contains(where: { name.hasPrefix($0) }) {
            return rule.subject
        }

        switch category {
        case "Text & typography", "Text input": return "Text"
        case "Views": return "Controls"
        case "Shapes & effects": return "Colour & effects"
        case "Layout": return "Layout & sizing"
        case "Lists & navigation": return "Navigation & bars"
        case "Interaction": return "Input & keyboard"
        case "Styles": return "Controls"
        case "State & data": return "State & data"
        case "Animation": return "Motion"
        case "Accessibility & system": return "System"
        case "Colour & appearance": return "Colour & effects"
        case "Advanced SwiftUI", "iOS 26 & newer": return "System"
        default: return "System"
        }
    }

    /// The words a reader would type to mean each subject, so "text" or "image"
    /// brings back everything that works with them.
    private static let keywords: [String: [String]] = [
        "Text": ["text", "font", "typography", "label", "paragraph", "string", "type"],
        "Images & symbols": ["image", "images", "picture", "pictures", "photo", "photos", "symbol",
                             "symbols", "icon", "icons", "sf symbol", "logo", "graphic"],
        "Controls": ["control", "controls", "button", "buttons", "toggle", "picker", "slider", "stepper",
                     "form", "gauge", "menu", "progress", "switch", "checkbox", "field"],
        "Shapes": ["shape", "shapes", "circle", "rectangle", "capsule", "stroke", "fill", "border"],
        "Colour & effects": ["colour", "color", "colours", "colors", "effect", "effects", "gradient",
                             "shadow", "blur", "glow", "glass", "tint", "style", "filter"],
        "Layout & sizing": ["layout", "size", "sizing", "frame", "spacing", "position", "offset",
                            "padding", "align", "alignment", "resize", "dimensions",
                            "safe area", "notch", "home indicator", "edge", "edges", "margin", "margins",
                            "width", "height", "center", "centre"],
        "Lists & rows": ["list", "lists", "row", "rows", "section", "sections", "table", "cell"],
        "Scrolling": ["scroll", "scrolling", "scrollview", "paging"],
        "Navigation & bars": ["navigation", "navigate", "bar", "bars", "tab", "tabs", "toolbar",
                              "title", "push", "back"],
        "Search": ["search", "filter", "find", "query"],
        "Sheets & presentations": ["sheet", "sheets", "popover", "alert", "dialog", "modal",
                                   "presentation", "present", "cover", "inspector", "popup",
                                   "half sheet", "detents"],
        "Motion": ["motion", "animation", "animate", "animated", "transition", "spring", "ease",
                   "keyframe", "bounce", "fade", "move", "wiggle", "pulse", "shake", "spin"],
        "State & data": ["state", "data", "binding", "observable", "environment", "storage",
                         "model", "store", "value"],
        "Input & keyboard": ["input", "keyboard", "typing", "focus", "textfield", "texteditor",
                             "autocorrect", "submit", "field"],
        "Accessibility": ["accessibility", "voiceover", "a11y", "screen reader", "trait"],
        "System": ["system", "app", "scene", "device", "screen", "window", "orientation"]
    ]

    /// Every subject a typed word refers to, so the sheet can answer "text" with
    /// all the text modifiers rather than only the entries named after it.
    static func subjects(matching query: String) -> Set<String> {
        let lowered = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !lowered.isEmpty else { return [] }

        var found: Set<String> = []

        for (subject, words) in keywords {
            if subject.lowercased() == lowered || words.contains(lowered) {
                found.insert(subject)
            }
        }

        // A typed subject name that is not in the keyword table still counts.
        for subject in all where subject.lowercased() == lowered {
            found.insert(subject)
        }

        return found
    }
}
