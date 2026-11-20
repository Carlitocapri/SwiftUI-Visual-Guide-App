//
//  CodeHighlighter.swift
//  SwiftUI Visual Guide
//

import SwiftUI

enum CodeStyle {
    case plain, keyword, type, string, number, attribute, comment, modifier
}

struct CodePalette {
    let plain: Color
    let keyword: Color
    let type: Color
    let string: Color
    let number: Color
    let attribute: Color
    let comment: Color
    let modifier: Color

    func color(for style: CodeStyle) -> Color {
        switch style {
        case .plain: return plain
        case .keyword: return keyword
        case .type: return type
        case .string: return string
        case .number: return number
        case .attribute: return attribute
        case .comment: return comment
        case .modifier: return modifier
        }
    }

    static func palette(for scheme: ColorScheme) -> CodePalette {
        if scheme == .dark {
            return CodePalette(
                plain: Color(white: 0.93),
                keyword: Color(red: 1.00, green: 0.48, blue: 0.72),
                type: Color(red: 0.55, green: 0.85, blue: 1.00),
                string: Color(red: 0.62, green: 0.90, blue: 0.60),
                number: Color(red: 1.00, green: 0.79, blue: 0.52),
                attribute: Color(red: 0.86, green: 0.68, blue: 1.00),
                comment: Color(white: 0.55),
                modifier: Color(red: 0.60, green: 0.72, blue: 1.00)
            )
        } else {
            return CodePalette(
                plain: Color(white: 0.14),
                keyword: Color(red: 0.70, green: 0.10, blue: 0.42),
                type: Color(red: 0.05, green: 0.42, blue: 0.62),
                string: Color(red: 0.12, green: 0.45, blue: 0.20),
                number: Color(red: 0.72, green: 0.34, blue: 0.04),
                attribute: Color(red: 0.47, green: 0.20, blue: 0.72),
                comment: Color(white: 0.50),
                modifier: Color(red: 0.18, green: 0.30, blue: 0.72)
            )
        }
    }
}

/// A small hand-written Swift tokenizer — enough colour to make a snippet readable,
/// with no regex and no surprises.
enum CodeHighlighter {
    private static let keywords: Set<String> = [
        "struct", "class", "enum", "let", "var", "func", "init", "if", "else", "for", "in",
        "return", "some", "true", "false", "switch", "case", "default", "self", "private",
        "public", "import", "nil", "while", "guard", "as", "static"
    ]

    static func highlight(_ code: String, scheme: ColorScheme) -> AttributedString {
        let palette = CodePalette.palette(for: scheme)
        var result = AttributedString()
        let lines = code.split(separator: "\n", omittingEmptySubsequences: false)

        for (index, line) in lines.enumerated() {
            if index > 0 {
                result.append(AttributedString("\n"))
            }
            result.append(render(String(line), palette: palette))
        }

        return result
    }

    private static func render(_ line: String, palette: CodePalette) -> AttributedString {
        var output = AttributedString()
        var index = line.startIndex
        var previousWasDot = false

        while index < line.endIndex {
            let character = line[index]

            // Comment: everything to the end of the line.
            if character == "/" {
                let next = line.index(after: index)
                if next < line.endIndex, line[next] == "/" {
                    output.append(styled(String(line[index...]), .comment, palette))
                    break
                }
            }

            // String literal, with escaped quotes.
            if character == "\"" {
                var cursor = line.index(after: index)
                var text = "\""
                var closed = false

                while cursor < line.endIndex {
                    let current = line[cursor]
                    text.append(current)

                    if current == "\\" {
                        let escaped = line.index(after: cursor)
                        if escaped < line.endIndex {
                            text.append(line[escaped])
                            cursor = escaped
                        }
                    } else if current == "\"" {
                        closed = true
                        break
                    }

                    cursor = line.index(after: cursor)
                }

                output.append(styled(text, .string, palette))
                index = closed ? line.index(after: cursor) : line.endIndex
                previousWasDot = false
                continue
            }

            // Property wrapper such as @State.
            if character == "@" {
                var cursor = line.index(after: index)
                var text = "@"
                while cursor < line.endIndex, isIdentifier(line[cursor]) {
                    text.append(line[cursor])
                    cursor = line.index(after: cursor)
                }
                output.append(styled(text, .attribute, palette))
                index = cursor
                previousWasDot = false
                continue
            }

            // Identifier: keyword, type, modifier after a dot, or plain name.
            if isIdentifier(character) {
                var cursor = index
                var text = ""
                while cursor < line.endIndex, isIdentifier(line[cursor]) {
                    text.append(line[cursor])
                    cursor = line.index(after: cursor)
                }

                var style: CodeStyle = .plain
                if keywords.contains(text) {
                    style = .keyword
                } else if previousWasDot {
                    style = .modifier
                } else if let first = text.first, first.isUppercase {
                    style = .type
                }

                output.append(styled(text, style, palette))
                index = cursor
                previousWasDot = false
                continue
            }

            // Number, including decimals like 0.5 but stopping before a range operator.
            if character.isNumber {
                var cursor = index
                var text = ""

                while cursor < line.endIndex {
                    let current = line[cursor]
                    if current.isNumber || current == "_" {
                        text.append(current)
                        cursor = line.index(after: cursor)
                    } else if current == "." {
                        let afterDot = line.index(after: cursor)
                        if afterDot < line.endIndex, line[afterDot].isNumber {
                            text.append(current)
                            cursor = afterDot
                        } else {
                            break
                        }
                    } else {
                        break
                    }
                }

                output.append(styled(text, .number, palette))
                index = cursor
                previousWasDot = false
                continue
            }

            previousWasDot = character == "."
            output.append(styled(String(character), .plain, palette))
            index = line.index(after: index)
        }

        return output
    }

    private static func isIdentifier(_ character: Character) -> Bool {
        character.isLetter || character.isNumber || character == "_"
    }

    private static func styled(_ text: String, _ style: CodeStyle, _ palette: CodePalette) -> AttributedString {
        var attributed = AttributedString(text)
        attributed.foregroundColor = palette.color(for: style)
        return attributed
    }
}
