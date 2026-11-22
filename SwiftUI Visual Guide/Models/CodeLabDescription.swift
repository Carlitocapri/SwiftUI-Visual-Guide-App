//
//  CodeLabDescription.swift
//  SwiftUI Visual Guide
//
//  Turns a parsed playground document into a plain-language sentence, so the
//  code lab can say what the code makes as well as showing it.
//

import Foundation

enum CodeLabDescription {
    /// One sentence describing the document, plus a note about skipped modifiers.
    static func summary(for document: PlaygroundDocument, warnings: [String]) -> String {
        var sentence = describe(document.root)
        sentence = sentence.prefix(1).uppercased() + sentence.dropFirst()
        sentence += "."

        let skipped = skippedNames(in: warnings)

        if !skipped.isEmpty {
            let list = skipped.joined(separator: ", ")
            sentence += " It also skipped \(list), which the lab cannot draw yet."
        }

        return sentence
    }

    /// The whole sentence for a document with no parse warnings.
    static func summary(for document: PlaygroundDocument) -> String {
        summary(for: document, warnings: [])
    }

    // MARK: - Parts

    private static func describe(_ part: PlaygroundPart) -> String {
        switch part.kind {
        case .vStack, .hStack, .zStack:
            return describeStack(part)

        case .text:
            return "\(article(for: styleWord(part)))\(styleWord(part)) that says “\(part.text)”"

        case .image:
            return "a “\(part.symbol)” symbol"

        case .photo:
            return "a photo placeholder using the “\(part.symbol)” symbol"

        case .gradient:
            return "a gradient from \(part.tint.rawValue) to \(part.gradientEnd.rawValue)"

        case .circle:
            return "a \(part.tint.rawValue) circle"

        case .ellipse:
            return "a \(part.tint.rawValue) ellipse"

        case .capsule:
            return "a \(part.tint.rawValue) capsule"

        case .rectangle:
            return "a \(part.tint.rawValue) rectangle"

        case .roundedRectangle:
            return "a \(part.tint.rawValue) rectangle with \(Int(part.cornerRadius.rounded()))-point rounded corners"

        case .spacer:
            return "a spacer"

        case .drawing:
            return "a freehand drawing"
        }
    }

    private static func describeStack(_ part: PlaygroundPart) -> String {
        let name: String

        switch part.kind {
        case .hStack: name = "horizontal stack"
        case .zStack: name = "layered stack"
        default: name = "vertical stack"
        }

        let children = part.children

        guard !children.isEmpty else {
            return "an empty \(name)"
        }

        let described = children.map(describe)
        let list = listSentence(described)

        return "a \(name) with \(children.count) \(children.count == 1 ? "part" : "parts"): \(list)"
    }

    /// Joins descriptions as "a, b and c".
    private static func listSentence(_ items: [String]) -> String {
        switch items.count {
        case 0: return ""
        case 1: return items[0]
        case 2: return "\(items[0]) and \(items[1])"
        default:
            let head = items.dropLast().joined(separator: ", ")
            return "\(head) and \(items.last ?? "")"
        }
    }

    /// "an " for vowel sounds, "a " otherwise.
    private static func article(for word: String) -> String {
        guard let first = word.lowercased().first else { return "a " }
        return "aeiou".contains(first) ? "an " : "a "
    }

    private static func styleWord(_ part: PlaygroundPart) -> String {
        switch part.textStyle {
        case .largeTitle: return "large title"
        case .title: return "title"
        case .title2: return "second-level title"
        case .title3: return "third-level title"
        case .headline: return "heading"
        case .subheadline: return "subheading"
        case .body: return "line of body text"
        case .callout: return "callout"
        case .footnote: return "footnote"
        case .caption: return "caption"
        case .custom: return "line of text"
        }
    }

    // MARK: - Warnings

    /// The modifier names a parse warning mentions, without repeats.
    private static func skippedNames(in warnings: [String]) -> [String] {
        var names: [String] = []

        for warning in warnings {
            guard let range = warning.range(of: "\\.[A-Za-z0-9_]+", options: .regularExpression) else {
                continue
            }

            let name = String(warning[range])

            if !names.contains(name) {
                names.append(name)
            }
        }

        return names
    }
}
