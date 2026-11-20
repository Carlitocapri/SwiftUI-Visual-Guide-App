//
//  CodeLabParser.swift
//  SwiftUI Visual Guide
//

import Foundation
import SwiftUI

/// The outcome of reading a small SwiftUI-like snippet.
struct CodeLabResult {
    var document: PlaygroundDocument?
    var warnings: [String] = []
    var error: String?

    var canAdd: Bool { document != nil }
}

struct CodeLabError: Error {
    let message: String
}

/// Reads a deliberately small slice of SwiftUI — stacks, shapes, text, images and
/// a handful of modifiers — into playground parts, so the reader's code can be
/// previewed and then added to the playground.
enum CodeLabParser {
    static let example = """
    VStack(spacing: 12) {
        Circle()
            .foregroundStyle(.pink)
            .frame(width: 70, height: 70)

        Text("Made in code")
            .font(.headline)
            .bold()
    }
    """

    static func parse(_ source: String) -> CodeLabResult {
        var scanner = CodeScanner(source)

        do {
            let parts = try scanner.parseBlock(until: nil)
            guard let first = parts.first else {
                return CodeLabResult(
                    document: nil,
                    warnings: scanner.warnings,
                    error: "Nothing to draw yet."
                )
            }

            let document: PlaygroundDocument
            if parts.count == 1, first.isStack {
                document = PlaygroundDocument(root: first)
            } else {
                document = PlaygroundDocument(
                    root: PlaygroundPart(kind: .vStack, spacing: 12, children: parts)
                )
            }

            return CodeLabResult(document: document, warnings: scanner.warnings, error: nil)
        } catch let error as CodeLabError {
            return CodeLabResult(document: nil, warnings: scanner.warnings, error: error.message)
        } catch {
            return CodeLabResult(
                document: nil,
                warnings: scanner.warnings,
                error: "That code couldn't be read."
            )
        }
    }
}

// MARK: - Scanner

private struct CodeScanner {
    private let chars: [Character]
    private var index = 0
    private var line = 1
    private(set) var warnings: [String] = []

    init(_ source: String) {
        chars = Array(source)
    }

    // MARK: Blocks

    mutating func parseBlock(until closing: Character?) throws -> [PlaygroundPart] {
        var parts: [PlaygroundPart] = []
        skipClosureParameter()

        while true {
            guard let next = peekNonSpace() else {
                if closing != nil {
                    throw CodeLabError(message: "Line \(line): a { is missing its closing }.")
                }
                break
            }

            if let closing, next == closing {
                index += 1
                break
            }

            if next == "}" {
                throw CodeLabError(message: "Line \(line): there is an extra }.")
            }

            parts.append(contentsOf: try parseView())
        }

        return parts
    }

    /// Steps over the optional `index in` a closure such as ForEach opens with.
    private mutating func skipClosureParameter() {
        let savedIndex = index
        let savedLine = line

        let name = readIdentifier()
        guard !name.isEmpty, peekNonSpace() == "i" else {
            index = savedIndex
            line = savedLine
            return
        }

        if readIdentifier() == "in" { return }

        index = savedIndex
        line = savedLine
    }

    // MARK: Views

    private mutating func parseView() throws -> [PlaygroundPart] {
        let name = readIdentifier()
        guard !name.isEmpty else {
            throw CodeLabError(message: "Line \(line): expected a view like Text or Circle.")
        }

        var rawArguments = ""
        if peekNonSpace() == "(" {
            rawArguments = try readBalanced()
        }

        var children: [PlaygroundPart] = []
        if peekNonSpace() == "{" {
            index += 1
            children = try parseBlock(until: "}")
        }

        if name == "ForEach" {
            let count = rangeCount(rawArguments) ?? 1
            var repeated: [PlaygroundPart] = []

            for _ in 0..<count {
                repeated.append(contentsOf: children.map { $0.freshCopy() })
            }

            return repeated
        }

        if name == "Group" {
            return children
        }

        var part = try makePart(named: name, arguments: rawArguments, children: children)

        while peekNonSpace() == "." {
            index += 1
            let modifier = readIdentifier()
            var arguments = ""
            if peekNonSpace() == "(" {
                arguments = try readBalanced()
            }
            apply(modifier, arguments: arguments, to: &part)
        }

        return [part]
    }

    private mutating func makePart(
        named name: String,
        arguments: String,
        children: [PlaygroundPart]
    ) throws -> PlaygroundPart {
        switch name {
        case "VStack":
            return PlaygroundPart(
                kind: .vStack,
                spacing: numberValue(named("spacing", in: arguments)) ?? 12,
                children: children
            )

        case "HStack":
            return PlaygroundPart(
                kind: .hStack,
                spacing: numberValue(named("spacing", in: arguments)) ?? 12,
                children: children
            )

        case "ZStack":
            return PlaygroundPart(kind: .zStack, spacing: 0, children: children)

        case "Text":
            let text = stringLiteral(splitArguments(arguments).first) ?? "Text"
            return PlaygroundPart(kind: .text, text: text, textStyle: .body)

        case "Image":
            let symbol = stringLiteral(named("systemName", in: arguments))
                ?? stringLiteral(splitArguments(arguments).first)
                ?? "star.fill"
            return PlaygroundPart(kind: .image, symbol: symbol, size: 30)

        case "Circle":
            return PlaygroundPart(kind: .circle, size: 60)

        case "Rectangle":
            return PlaygroundPart(kind: .rectangle, size: 60)

        case "RoundedRectangle":
            return PlaygroundPart(
                kind: .roundedRectangle,
                size: 70,
                cornerRadius: numberValue(named("cornerRadius", in: arguments)) ?? 18
            )

        case "Capsule":
            return PlaygroundPart(kind: .capsule, size: 90)

        case "Ellipse":
            return PlaygroundPart(kind: .ellipse, size: 70)

        case "Color":
            return PlaygroundPart(kind: .rectangle, size: 60)

        case "Spacer":
            return PlaygroundPart(kind: .spacer)

        default:
            throw CodeLabError(message: "Line \(line): I don't know a view called \(name).")
        }
    }

    // MARK: Modifiers

    private mutating func apply(_ modifier: String, arguments: String, to part: inout PlaygroundPart) {
        switch modifier {
        case "foregroundStyle", "fill":
            if let tint = tint(in: arguments) { part.tint = tint }

        case "strokeBorder", "stroke":
            if let tint = tint(in: arguments) {
                part.strokeTint = tint
                part.strokeWidth = numberValue(named("lineWidth", in: arguments)) ?? 2
            }

        case "font":
            if let style = textStyle(in: arguments) {
                part.textStyle = style
            } else if let size = numberValue(splitArguments(arguments).first) {
                part.textStyle = .custom
                part.fontSize = size
            }

            if let weight = fontWeight(in: arguments) { part.fontWeight = weight }
            if let design = fontDesign(in: arguments) { part.fontDesign = design }

            if part.kind == .image, let size = numberValue(splitArguments(arguments).first) {
                part.size = size
            }

        case "bold":
            part.fontWeight = .bold

        case "italic":
            part.isItalic = true

        case "opacity":
            if let value = numberValue(splitArguments(arguments).first) {
                part.opacity = min(max(value, 0), 1)
            }

        case "background":
            if let tint = tint(in: arguments) { part.background = tint }

        case "animation":
            if let animation = animation(in: arguments) { part.animation = animation }

        case "frame":
            if let width = numberValue(named("width", in: arguments)) {
                part.size = width
            } else if let height = numberValue(named("height", in: arguments)) {
                part.size = height
            }

        case "padding":
            if let value = numberValue(splitArguments(arguments).first) {
                part.padding = min(max(value, 0), 60)
            }

        case "rotationEffect":
            if let degrees = numberValue(splitArguments(arguments).first) {
                part.rotation = degrees
            }

        case "scaleEffect":
            if arguments.contains("x:") || arguments.contains("y:") {
                warnings.append("Line \(line): .scaleEffect(x:y:) is skipped — use one number for now.")
            } else if let value = numberValue(splitArguments(arguments).first) {
                part.scale = min(max(value, 0.1), 4)
            }

        case "fontWeight":
            if let weight = fontWeight(in: arguments) { part.fontWeight = weight }

        case "fontDesign":
            if let design = fontDesign(in: arguments) { part.fontDesign = design }

        case "offset":
            if let x = numberValue(named("x", in: arguments)) { part.offsetX = x }
            if let y = numberValue(named("y", in: arguments)) { part.offsetY = y }

        case "glassEffect":
            part.glass = true

        case "cornerRadius":
            break

        default:
            if let tint = PlaygroundTint(rawValue: modifier) {
                part.tint = tint
            } else {
                warnings.append("Line \(line): .\(modifier)() is skipped — the code lab doesn't support it yet.")
            }
        }
    }

    // MARK: Reading

    private mutating func skipTrivia() {
        while index < chars.count {
            let character = chars[index]

            if character == "\n" {
                line += 1
                index += 1
                continue
            }

            if character.isWhitespace {
                index += 1
                continue
            }

            if character == "/", index + 1 < chars.count, chars[index + 1] == "/" {
                while index < chars.count, chars[index] != "\n" {
                    index += 1
                }
                continue
            }

            break
        }
    }

    private mutating func peekNonSpace() -> Character? {
        skipTrivia()
        return index < chars.count ? chars[index] : nil
    }

    private mutating func readIdentifier() -> String {
        skipTrivia()
        var name = ""

        while index < chars.count {
            let character = chars[index]
            if character.isLetter || character.isNumber || character == "_" {
                name.append(character)
                index += 1
            } else {
                break
            }
        }

        return name
    }

    private mutating func readBalanced() throws -> String {
        // The current non-space character is the opening paren.
        index += 1
        var depth = 1
        var result = ""
        var inString = false

        while index < chars.count {
            let character = chars[index]

            if character == "\n" { line += 1 }

            if inString {
                result.append(character)
                if character == "\\", index + 1 < chars.count {
                    index += 1
                    result.append(chars[index])
                } else if character == "\"" {
                    inString = false
                }
                index += 1
                continue
            }

            if character == "\"" {
                inString = true
                result.append(character)
                index += 1
                continue
            }

            if character == "(" {
                depth += 1
            } else if character == ")" {
                depth -= 1
                if depth == 0 {
                    index += 1
                    return result
                }
            }

            result.append(character)
            index += 1
        }

        throw CodeLabError(message: "Line \(line): a ( is missing its closing ).")
    }
}

// MARK: - Argument helpers

private func splitArguments(_ raw: String) -> [String] {
    var parts: [String] = []
    var current = ""
    var depth = 0
    var inString = false

    for character in raw {
        if inString {
            current.append(character)
            if character == "\"" { inString = false }
            continue
        }

        switch character {
        case "\"":
            inString = true
            current.append(character)

        case "(", "[", "{":
            depth += 1
            current.append(character)

        case ")", "]", "}":
            depth -= 1
            current.append(character)

        case "," where depth == 0:
            parts.append(current.trimmingCharacters(in: .whitespacesAndNewlines))
            current = ""

        default:
            current.append(character)
        }
    }

    let last = current.trimmingCharacters(in: .whitespacesAndNewlines)
    if !last.isEmpty { parts.append(last) }
    return parts
}

private func named(_ name: String, in raw: String) -> String? {
    for argument in splitArguments(raw) {
        let trimmed = argument.trimmingCharacters(in: .whitespaces)
        if trimmed.hasPrefix(name + ":") {
            return String(trimmed.dropFirst(name.count + 1))
                .trimmingCharacters(in: .whitespaces)
        }
    }
    return nil
}

private func numberValue(_ value: String?) -> Double? {
    guard let value else { return nil }
    let digits = value.filter { "0123456789.-".contains($0) }
    return Double(digits)
}

private func stringLiteral(_ value: String?) -> String? {
    guard let value else { return nil }
    let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
    guard trimmed.hasPrefix("\""), trimmed.hasSuffix("\""), trimmed.count >= 2 else { return nil }
    return String(trimmed.dropFirst().dropLast())
}

private func tint(in raw: String) -> PlaygroundTint? {
    let lower = raw.lowercased()
    return PlaygroundTint.allCases.first { lower.contains($0.rawValue.lowercased()) }
}

private func textStyle(in raw: String) -> PlaygroundTextStyle? {
    let names = [
        "largeTitle", "title3", "title2", "title",
        "headline", "subheadline", "body", "callout", "footnote", "caption"
    ]

    for name in names where raw.contains(name) {
        return PlaygroundTextStyle(rawValue: name)
    }

    return nil
}

private func animation(in raw: String) -> PlaygroundAnimation? {
    let lower = raw.lowercased()
    return PlaygroundAnimation.allCases.first { $0 != .none && lower.contains($0.rawValue) }
}

private func fontWeight(in raw: String) -> PlaygroundFontWeight? {
    let lower = raw.lowercased()
    return PlaygroundFontWeight.allCases.first { lower.contains($0.rawValue) }
}

private func fontDesign(in raw: String) -> PlaygroundFontDesign? {
    let lower = raw.lowercased()
    return PlaygroundFontDesign.allCases.first { lower.contains($0.rawValue) }
}

/// Reads the count out of a range such as 0..<3 or 1...4.
private func rangeCount(_ raw: String) -> Int? {
    let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
    let separator = trimmed.contains("..<") ? "..<" : "..."
    let bounds = trimmed.components(separatedBy: separator)

    guard bounds.count == 2 else { return nil }

    let lower = Int(bounds[0].trimmingCharacters(in: .whitespaces)) ?? 0
    guard let upper = Int(bounds[1].trimmingCharacters(in: .whitespaces)), upper > lower else {
        return nil
    }

    return min(upper - lower, 12)
}
