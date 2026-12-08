//
//  Recipes.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// One step of a build-along recipe: it changes the playground document a little,
/// and explains why in one sentence.
struct RecipeStep: Identifiable {
    let id: Int
    let title: String
    let explanation: String
    let apply: (inout PlaygroundDocument) -> Void
}

struct Recipe: Identifiable {
    let id: String
    let name: String
    let base: PlaygroundDocument
    let steps: [RecipeStep]

    /// The document after the first `count` steps.
    func document(upTo count: Int) -> PlaygroundDocument {
        var document = base
        for step in steps.prefix(count) {
            step.apply(&document)
        }
        return document
    }

    var finalDocument: PlaygroundDocument {
        document(upTo: steps.count)
    }

    var partCount: Int {
        finalDocument.root.children.count
    }
}

enum Recipes {
    static let all: [Recipe] = [
        profile,
        pillButton,
        statRow,
        featureCard,
        songRow,
        ratingRow,
        quoteCard,
        loadingDots,
        tagChips,
        badge,
        iconButton,
        logoTile,
        sectionHeader,
        settingsRow,
        weatherTile,
        trafficLight,
        pageDots,
        playerControls,
        featureList,
        emptyState,
        priceTag,
        messageBubble,
        signal,
        appBar,
        centredHero,
        statCells,
        listRows,
        equalTiles
    ]

    // MARK: - Helpers

    private static func emptyDocument(_ kind: PlaygroundPartKind, spacing: Double = 12) -> PlaygroundDocument {
        PlaygroundDocument(root: PlaygroundPart(kind: kind, spacing: spacing), cornerRadius: 18)
    }

    private static func step(
        _ id: Int,
        _ title: String,
        _ explanation: String,
        apply: @escaping (inout PlaygroundDocument) -> Void
    ) -> RecipeStep {
        RecipeStep(id: id, title: title, explanation: explanation, apply: apply)
    }

    /// A sine wave stored from 0 to 1, so the drawing scales with its frame.
    private static func waveStroke(samples: Int = 40) -> PlaygroundStroke {
        var points: [PlaygroundPoint] = []

        for index in 0..<samples {
            let t = Double(index) / Double(samples - 1)
            points.append(PlaygroundPoint(x: t, y: 0.5 + 0.34 * sin(t * .pi * 2)))
        }

        return PlaygroundStroke(points: points)
    }

    // MARK: - Layout: alignment, distribution and frames

    private static let appBar = Recipe(
        id: "app-bar",
        name: "App bar",
        base: emptyDocument(.hStack, spacing: 12),
        steps: [
            step(1, "A row, filled",
                 "A bar spans the screen, so the row fills the width offered instead of hugging its children.") { document in
                document.root.fillsWidth = true
                document.root.alignment = .center
            },
            step(2, "Put the title at the start",
                 "With the row set to start, the first child sits against the leading edge.") { document in
                document.root.alignment = .start
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Inbox", textStyle: .title3, fontWeight: .bold)
                )
            },
            step(3, "Push the rest away",
                 "A Spacer eats the free space, which is the only thing that moves the next part to the far end.") { document in
                document.root.children.append(PlaygroundPart(kind: .spacer))
            },
            step(4, "Add the trailing action",
                 "An icon at the end of the row is the action a navigation bar carries.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "plus.circle.fill", tint: .indigo, size: 26)
                )
            },
            step(5, "Give it a background",
                 "A background behind the row separates the bar from the content that will scroll under it.") { document in
                document.root.padding = 12
                document.root.background = .indigo
            }
        ]
    )

    private static let centredHero = Recipe(
        id: "centred-hero",
        name: "Centred hero",
        base: emptyDocument(.vStack),
        steps: [
            step(1, "Fill the space",
                 "A hero block takes the whole width and a set height, so it reads as a banner rather than a line.") { document in
                document.root.fillsWidth = true
                document.root.frameHeight = 170
            },
            step(2, "Centre everything",
                 "Alignment centre on both axes puts each part in the middle of the block.") { document in
                document.root.alignment = .center
                document.root.distribution = .evenly
            },
            step(3, "The headline",
                 "The largest text in the block is what the reader sees first.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Build it live", textStyle: .title, fontWeight: .bold)
                )
            },
            step(4, "The line under it",
                 "One quieter sentence explains the headline without competing with it.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Every part you add writes its own code.", textStyle: .subheadline)
                )
            },
            step(5, "A gradient behind it",
                 "A background tint and generous padding turn the block into a card.") { document in
                document.root.padding = 18
                document.root.background = .purple
                document.root.cornerRadius = 24
            }
        ]
    )

    private static let statCells = Recipe(
        id: "stat-cells",
        name: "Stat cells",
        base: emptyDocument(.hStack, spacing: 0),
        steps: [
            step(1, "Spread them evenly",
                 "Distribution evenly puts equal gaps between the cells, so three of them share the row without arithmetic.") { document in
                document.root.distribution = .evenly
                document.root.fillsWidth = true
            },
            step(2, "The first cell",
                 "Each cell is a column of its own: a number, then the label under it.") { document in
                var cell = PlaygroundPart(kind: .vStack, spacing: 2)
                cell.alignment = .center
                cell.children = [
                    PlaygroundPart(kind: .text, text: "12", textStyle: .title2, fontWeight: .bold),
                    PlaygroundPart(kind: .text, text: "Streak", textStyle: .caption)
                ]
                document.root.children.append(cell)
            },
            step(3, "Two more cells",
                 "Copy the shape of the first cell so the row reads as one set of numbers.") { document in
                for (number, label) in [("48", "Lessons"), ("9", "Badges")] {
                    var cell = PlaygroundPart(kind: .vStack, spacing: 2)
                    cell.alignment = .center
                    cell.children = [
                        PlaygroundPart(kind: .text, text: number, textStyle: .title2, fontWeight: .bold),
                        PlaygroundPart(kind: .text, text: label, textStyle: .caption)
                    ]
                    document.root.children.append(cell)
                }
            },
            step(4, "A card around them",
                 "Padding and a background give the row the shape of a summary card.") { document in
                document.root.padding = 16
                document.root.background = .indigo
                document.root.cornerRadius = 20
            }
        ]
    )

    private static let listRows = Recipe(
        id: "list-rows",
        name: "List rows",
        base: emptyDocument(.vStack, spacing: 8),
        steps: [
            step(1, "A leading column",
                 "Rows line up on their leading edge, so the column is set to start rather than centre.") { document in
                document.root.alignment = .start
                document.root.fillsWidth = true
            },
            step(2, "The first row",
                 "A row fills the width so its background reads as a band, not a label.") { document in
                var row = PlaygroundPart(kind: .hStack, spacing: 10)
                row.fillsWidth = true
                row.padding = 12
                row.background = .indigo
                row.cornerRadius = 14
                row.children = [
                    PlaygroundPart(kind: .image, symbol: "tray.fill", tint: .indigo, size: 20),
                    PlaygroundPart(kind: .text, text: "Inbox", textStyle: .body),
                    PlaygroundPart(kind: .spacer),
                    PlaygroundPart(kind: .text, text: "3", tint: .pink, textStyle: .caption)
                ]
                document.root.children.append(row)
            },
            step(3, "Two more rows",
                 "Repeating the row keeps the rhythm, and only the icon and label change.") { document in
                for (symbol, label) in [("paperplane.fill", "Sent"), ("doc.fill", "Drafts")] {
                    var row = PlaygroundPart(kind: .hStack, spacing: 10)
                    row.fillsWidth = true
                    row.padding = 12
                    row.background = .indigo
                    row.cornerRadius = 14
                    row.children = [
                        PlaygroundPart(kind: .image, symbol: symbol, tint: .indigo, size: 20),
                        PlaygroundPart(kind: .text, text: label, textStyle: .body),
                        PlaygroundPart(kind: .spacer)
                    ]
                    document.root.children.append(row)
                }
            },
            step(4, "Space them out",
                 "A little spacing between the bands is what turns them into separate rows.") { document in
                document.root.spacing = 8
                document.root.padding = 12
            }
        ]
    )

    private static let equalTiles = Recipe(
        id: "equal-tiles",
        name: "Equal tiles",
        base: emptyDocument(.hStack, spacing: 10),
        steps: [
            step(1, "Fix the width",
                 "Giving every tile the same fixed width is the simplest way to make a row of equals.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .roundedRectangle, tint: .indigo, frameWidth: 72, frameHeight: 72)
                )
            },
            step(2, "Match it twice",
                 "The same frame on the next two tiles lines all three up without a grid.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .roundedRectangle, tint: .pink, frameWidth: 72, frameHeight: 72)
                )
                document.root.children.append(
                    PlaygroundPart(kind: .roundedRectangle, tint: .teal, frameWidth: 72, frameHeight: 72)
                )
            },
            step(3, "Round them",
                 "A corner radius softens the tiles, and a shadow lifts them off the page.") { document in
                for index in document.root.children.indices {
                    document.root.children[index].cornerRadius = 18
                    document.root.children[index].shadowRadius = 8
                }
            },
            step(4, "Centre the row",
                 "With the tiles fixed, the row's alignment only decides how it sits in the canvas.") { document in
                document.root.alignment = .center
                document.root.padding = 16
            }
        ]
    )

    // MARK: - Profile card

    private static let profile = Recipe(
        id: "profile",
        name: "Profile card",
        base: emptyDocument(.vStack),
        steps: [
            step(1, "Start with a column",
                 "A card reads top to bottom, so the root is a VStack and every part sits under the one before it.") { document in
                document.root.spacing = 12
            },
            step(2, "Add the avatar",
                 "A Circle with a fixed size reserves the photo's place, and the stack centres it without any alignment work.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .circle, tint: .purple, size: 76)
                )
            },
            step(3, "Add the name",
                 "A Text at .title3 in bold is the loudest line in the card, so the eye lands there first.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Taylor Kim", textStyle: .title3, fontWeight: .bold)
                )
            },
            step(4, "Add the bio",
                 "One more Text at .subheadline in the regular weight gives the quiet supporting line.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Designing calm, useful things.", textStyle: .subheadline)
                )
            },
            step(5, "Add the follow pill",
                 "A Capsule filled with the accent colour reads as a button, and its width gives it presence at the foot of the card.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .capsule, tint: .indigo, size: 150)
                )
            }
        ]
    )

    // MARK: - Pill button

    private static let pillButton = Recipe(
        id: "pill",
        name: "Pill button",
        base: emptyDocument(.zStack),
        steps: [
            step(1, "Layer, don't stack",
                 "A button is text on top of a shape, so the root becomes a ZStack: its children share the same space.") { document in
                document.root.kind = .zStack
            },
            step(2, "Draw the pill",
                 "A Capsule gives a pill whatever height you give it, which is why it is the shape every button reaches for.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .capsule, tint: .indigo, size: 200)
                )
            },
            step(3, "Add the label",
                 "The Text comes after the shape, and a ZStack draws later children on top — so the label lands on the pill.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Get Started", textStyle: .headline, fontWeight: .semibold)
                )
            },
            step(4, "Trim the pill",
                 "The label sets the size the pill really needs, so trimming the capsule makes the padding feel deliberate.") { document in
                document.root.children[0].size = 170
            },
            step(5, "Set it on a soft plate",
                 "A background on the stack puts a faint tinted plate behind the button so it does not float on nothing.") { document in
                document.root.background = .indigo
            }
        ]
    )

    // MARK: - Stat row

    private static let statRow = Recipe(
        id: "stats",
        name: "Stat row",
        base: emptyDocument(.hStack),
        steps: [
            step(1, "Start with a row",
                 "Three numbers side by side need an HStack, so the root changes from a column to a row.") { document in
                document.root.spacing = 18
            },
            step(2, "Add the first stat",
                 "Each stat is its own little VStack — a number over a label — so the pair stays together as one part.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .vStack, spacing: 2, children: [
                        PlaygroundPart(kind: .text, text: "124", textStyle: .title3, fontWeight: .bold),
                        PlaygroundPart(kind: .text, text: "Posts", textStyle: .caption)
                    ])
                )
            },
            step(3, "Add the second",
                 "Repeat the same VStack with new words: a pattern beats a new layout every time.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .vStack, spacing: 2, children: [
                        PlaygroundPart(kind: .text, text: "2.8K", textStyle: .title3, fontWeight: .bold),
                        PlaygroundPart(kind: .text, text: "Likes", textStyle: .caption)
                    ])
                )
            },
            step(4, "Add the third",
                 "With three identical parts, the row's spacing is now the only thing controlling the rhythm.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .vStack, spacing: 2, children: [
                        PlaygroundPart(kind: .text, text: "391", textStyle: .title3, fontWeight: .bold),
                        PlaygroundPart(kind: .text, text: "Following", textStyle: .caption)
                    ])
                )
            },
            step(5, "Open up the gaps",
                 "A few more points of spacing is what turns three cramped groups into a row you can read at a glance.") { document in
                document.root.spacing = 26
            }
        ]
    )

    // MARK: - Feature card

    private static let featureCard = Recipe(
        id: "feature",
        name: "Feature card",
        base: emptyDocument(.vStack, spacing: 8),
        steps: [
            step(1, "Start with a column",
                 "A card stacks an icon, a title and a line of text, so its root is a VStack.") { document in
                document.root.spacing = 8
            },
            step(2, "Add the icon",
                 "An Image named by a symbol gives the card a mark the eye catches before it reads a word.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "sparkles", tint: .orange, size: 34)
                )
            },
            step(3, "Name the feature",
                 "A Text at .headline is the card's title, and it sits directly under the icon it belongs to.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Make it yours", textStyle: .headline)
                )
            },
            step(4, "Add the quiet line",
                 "A second Text at .subheadline gives the detail without competing with the title.") { document in
                document.root.children.append(
                    PlaygroundPart(
                        kind: .text,
                        text: "Every piece here is a view you can move.",
                        textStyle: .subheadline
                    )
                )
            },
            step(5, "Sit it on a plate",
                 "A tinted background behind the column turns three loose parts into one card.") { document in
                document.root.background = .indigo
            }
        ]
    )

    // MARK: - Song row

    private static let songRow = Recipe(
        id: "song",
        name: "Song row",
        base: emptyDocument(.hStack, spacing: 10),
        steps: [
            step(1, "Start with a row",
                 "A play button and two lines of text sit side by side, so the root is an HStack.") { document in
                document.root.spacing = 10
            },
            step(2, "Drop in the play button",
                 "A Circle at a fixed size is the button: its height also sets the height of the whole row.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .circle, tint: .teal, size: 52)
                )
            },
            step(3, "Nest the title and artist",
                 "A VStack inside the row keeps two texts together as one part, so the title never drifts from the artist.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .vStack, spacing: 2, children: [
                        PlaygroundPart(
                            kind: .text,
                            text: "Out of the Blue",
                            textStyle: .subheadline,
                            fontWeight: .semibold
                        ),
                        PlaygroundPart(kind: .text, text: "Taylor Kim", textStyle: .caption)
                    ])
                )
            },
            step(4, "Pin the row to the start",
                 "Without a Spacer the row floats in the middle; a Spacer eats the leftover width and pushes everything left.") { document in
                document.root.children.append(PlaygroundPart(kind: .spacer))
            },
            step(5, "Give the row a plate",
                 "A faint background behind the row turns it into a row in a list rather than text on a canvas.") { document in
                document.root.background = .teal
            }
        ]
    )

    // MARK: - Rating row

    private static let ratingRow = Recipe(
        id: "rating",
        name: "Rating row",
        base: emptyDocument(.hStack, spacing: 6),
        steps: [
            step(1, "Start with a row",
                 "Five stars stand in a line, so the root is an HStack and its spacing sets the gap between them.") { document in
                document.root.spacing = 6
            },
            step(2, "Add the first star",
                 "A star is an Image with a symbol name, filled with the orange tint that reads as a score.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "star.fill", tint: .orange, size: 26)
                )
            },
            step(3, "Fill the row",
                 "Two more stars at the same size and tint: a rating is one part repeated, not a new layout.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "star.fill", tint: .orange, size: 26)
                )
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "star.fill", tint: .orange, size: 26)
                )
            },
            step(4, "Complete the five",
                 "The last two finish the row — five is the count a reader expects before reading the number.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "star.fill", tint: .orange, size: 26)
                )
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "star.fill", tint: .orange, size: 26)
                )
            },
            step(5, "Leave one unearned",
                 "Dropping the last star to 30% opacity is how a missing point reads: still there, but quiet.") { document in
                guard document.root.children.count > 4 else { return }
                document.root.children[4].opacity = 0.3
            }
        ]
    )

    // MARK: - Quote card

    private static let quoteCard = Recipe(
        id: "quote",
        name: "Quote card",
        base: emptyDocument(.vStack, spacing: 10),
        steps: [
            step(1, "Start with a column",
                 "A quote sits above its author, so the root is a VStack and the words come first.") { document in
                document.root.spacing = 10
            },
            step(2, "Set the line",
                 "A .title3 Text switched to a serif design gives the sentence a book's voice instead of the app's.") { document in
                document.root.children.append(
                    PlaygroundPart(
                        kind: .text,
                        text: "Simplicity is the soul of efficiency.",
                        textStyle: .title3,
                        fontDesign: .serif
                    )
                )
            },
            step(3, "Make it a quotation",
                 "Italic is one more modifier on the same Text, and it is what marks the sentence as someone else's words.") { document in
                guard !document.root.children.isEmpty else { return }
                document.root.children[0].isItalic = true
            },
            step(4, "Sign it",
                 "A .caption Text is the quietest style in the set, which is exactly what an attribution should be.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Austin Freeman", textStyle: .caption)
                )
            },
            step(5, "Give the words a page",
                 "A tinted plate behind the column separates the quote from everything around it.") { document in
                document.root.background = .indigo
            }
        ]
    )

    // MARK: - Loading dots

    private static let loadingDots = Recipe(
        id: "loading",
        name: "Loading dots",
        base: emptyDocument(.hStack, spacing: 8),
        steps: [
            step(1, "Start with a row",
                 "Three dots in a line are an HStack, and the spacing between them is the rhythm.") { document in
                document.root.spacing = 8
            },
            step(2, "Add a dot",
                 "A small Circle is the dot; its size, not its contents, is what makes it read as one.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .circle, tint: .indigo, size: 14)
                )
            },
            step(3, "Repeat it twice",
                 "Two more copies of the same circle: a loading indicator is a shape repeated until it looks like a heartbeat.") { document in
                document.root.children.append(PlaygroundPart(kind: .circle, tint: .indigo, size: 14))
                document.root.children.append(PlaygroundPart(kind: .circle, tint: .indigo, size: 14))
            },
            step(4, "Make them breathe",
                 "Every part carries its own animation. Pulse is the simplest: the circle grows and shrinks in a loop.") { document in
                for index in document.root.children.indices {
                    document.root.children[index].animation = .pulse
                }
            },
            step(5, "Open up the gaps",
                 "A little more space lets the motion register; cramped dots blur into one shape.") { document in
                document.root.spacing = 16
            }
        ]
    )

    // MARK: - Tag chips

    private static let tagChips = Recipe(
        id: "tags",
        name: "Tag chips",
        base: emptyDocument(.hStack, spacing: 8),
        steps: [
            step(1, "Start with a row",
                 "Tags sit next to each other, so the root is an HStack.") { document in
                document.root.spacing = 8
            },
            step(2, "Add the first tag",
                 "A Text has no edge of its own. A background pads it and draws a plate behind it, which is what makes it a chip.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "SwiftUI", background: .indigo, textStyle: .subheadline)
                )
            },
            step(3, "Add a second",
                 "The same Text with another tint is all a second tag needs.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Layout", background: .pink, textStyle: .subheadline)
                )
            },
            step(4, "Add a third",
                 "Three tags make the row read as a set rather than a label.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Motion", background: .teal, textStyle: .subheadline)
                )
            },
            step(5, "Tighten the row",
                 "A wider gap between chips than inside them keeps each tag its own object.") { document in
                document.root.spacing = 6
            }
        ]
    )

    // MARK: - Badge

    private static let badge = Recipe(
        id: "badge",
        name: "Badge",
        base: emptyDocument(.zStack, spacing: 0),
        steps: [
            step(1, "Layer, don't stack",
                 "A badge is a word on top of a pill, so the root becomes a ZStack: both children occupy the same space.") { document in
                document.root.kind = .zStack
            },
            step(2, "Draw the pill",
                 "A Capsule filled with pink is the badge's background, and its size sets the badge's width.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .capsule, tint: .pink, size: 92)
                )
            },
            step(3, "Put the word on it",
                 "The label comes after the pill, and a ZStack draws later children on top — so the word lands inside the badge.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "NEW", textStyle: .caption, fontWeight: .bold)
                )
            },
            step(4, "Trim the pill",
                 "The word is small, so trimming the capsule tightens the badge around it.") { document in
                guard !document.root.children.isEmpty else { return }
                document.root.children[0].size = 78
            },
            step(5, "Let it pulse",
                 "A badge is meant to be noticed, so both parts share a pulse animation and breathe in place.") { document in
                for index in document.root.children.indices {
                    document.root.children[index].animation = .pulse
                }
            }
        ]
    )

    // MARK: - Icon button

    private static let iconButton = Recipe(
        id: "iconButton",
        name: "Icon button",
        base: emptyDocument(.zStack, spacing: 0),
        steps: [
            step(1, "Layer, don't stack",
                 "An icon on a circle is two views in one space, which is exactly what a ZStack does.") { document in
                document.root.kind = .zStack
            },
            step(2, "Draw the circle",
                 "A Circle with a fixed size is the button's body, and that size is what makes it feel tappable.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .circle, tint: .indigo, size: 58)
                )
            },
            step(3, "Drop the symbol in",
                 "An Image on top of the circle gives the button its meaning, and a contrasting tint keeps it visible.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "play.fill", tint: .pink, size: 20)
                )
            },
            step(4, "Give it room",
                 "A few more points of circle is the padding you would otherwise write by hand.") { document in
                guard !document.root.children.isEmpty else { return }
                document.root.children[0].size = 66
            },
            step(5, "Let it breathe",
                 "Both parts carry the same pulse animation, so the circle and its symbol move as one button.") { document in
                for index in document.root.children.indices {
                    document.root.children[index].animation = .pulse
                }
            }
        ]
    )

    // MARK: - Logo tile

    private static let logoTile = Recipe(
        id: "logo",
        name: "Logo tile",
        base: emptyDocument(.zStack, spacing: 0),
        steps: [
            step(1, "Start with a layer",
                 "A mark and its plate share one square, so the root is a ZStack.") { document in
                document.root.spacing = 0
            },
            step(2, "Draw the plate",
                 "A RoundedRectangle is the app-tile shape, and its size is the whole tile — no frame needed.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .roundedRectangle, tint: .indigo, size: 96)
                )
            },
            step(3, "Set the mark",
                 "A bolt at a smaller size sits on the plate, and a contrasting tint keeps it legible.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "bolt.fill", tint: .pink, size: 38)
                )
            },
            step(4, "Trim the tile",
                 "Trimming the plate tightens the padding around the mark, the way a real icon is drawn.") { document in
                guard !document.root.children.isEmpty else { return }
                document.root.children[0].size = 88
            },
            step(5, "Tilt it",
                 "A tilt animation on the mark alone makes the tile feel alive without moving the plate.") { document in
                guard document.root.children.count > 1 else { return }
                document.root.children[1].animation = .tilt
            }
        ]
    )

    // MARK: - Section header

    private static let sectionHeader = Recipe(
        id: "section",
        name: "Section header",
        base: emptyDocument(.hStack, spacing: 8),
        steps: [
            step(1, "Start with a row",
                 "A heading and its trailing action sit on one line, so the root is an HStack.") { document in
                document.root.spacing = 8
            },
            step(2, "Add the heading",
                 "A Text at .title3 starts a section without competing with the screen's own title.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Popular", textStyle: .title3, fontWeight: .bold)
                )
            },
            step(3, "Add the caption",
                 "A second, quieter Text explains what the section holds.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Picked for you this week", textStyle: .caption)
                )
            },
            step(4, "Group the two lines",
                 "Wrapping both texts in a VStack turns them into one part, so the row treats them as a single block.") { document in
                guard document.root.children.count >= 2 else { return }
                let title = document.root.children[0]
                let caption = document.root.children[1]
                document.root.children.removeFirst(2)
                document.root.children.insert(
                    PlaygroundPart(kind: .vStack, spacing: 2, children: [title, caption]),
                    at: 0
                )
            },
            step(5, "Add the action",
                 "A short 'See all' Text at the end of the row is the affordance that says there is more.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "See all", textStyle: .subheadline)
                )
            },
            step(6, "Push them apart",
                 "A Spacer between the heading and the action takes the leftover width, which pins them to the two edges.") { document in
                guard document.root.children.count >= 2 else { return }
                document.root.children.insert(PlaygroundPart(kind: .spacer), at: 1)
            }
        ]
    )

    // MARK: - Settings row

    private static let settingsRow = Recipe(
        id: "settings",
        name: "Settings row",
        base: emptyDocument(.hStack, spacing: 10),
        steps: [
            step(1, "Start with a row",
                 "Icon, label and chevron sit on one line, so the root is an HStack.") { document in
                document.root.spacing = 10
            },
            step(2, "Add the icon",
                 "A small symbol at 22 points reads as an icon rather than an illustration.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "gearshape.fill", tint: .indigo, size: 22)
                )
            },
            step(3, "Name the setting",
                 "A Text at the body style is the row's label.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Notifications", textStyle: .body)
                )
            },
            step(4, "Point the way",
                 "A chevron at the end says the row opens something.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "chevron.right", tint: .indigo, size: 13)
                )
            },
            step(5, "Spread the row",
                 "A Spacer between the label and the chevron is what pushes the chevron to the trailing edge.") { document in
                guard document.root.children.count >= 2 else { return }
                document.root.children.insert(PlaygroundPart(kind: .spacer), at: 2)
            }
        ]
    )

    // MARK: - Weather tile

    private static let weatherTile = Recipe(
        id: "weather",
        name: "Weather tile",
        base: emptyDocument(.vStack, spacing: 4),
        steps: [
            step(1, "Start with a column",
                 "A weather tile reads top to bottom: sky, temperature, then a word about it.") { document in
                document.root.spacing = 4
            },
            step(2, "Add the sun",
                 "A Symbol Image at 44 points is the whole illustration — no artwork needed.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "sun.max.fill", tint: .orange, size: 44)
                )
            },
            step(3, "Set the temperature",
                 "A .largeTitle Text is the loudest thing in the tile, which the number deserves.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "24°", textStyle: .largeTitle, fontWeight: .bold)
                )
            },
            step(4, "Say what it is",
                 "A .caption Text underneath names the weather without stealing attention.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Sunny", textStyle: .caption)
                )
            },
            step(5, "Give it a sky",
                 "A tinted plate behind the column turns the three parts into a tile.") { document in
                document.root.background = .orange
            }
        ]
    )

    // MARK: - Traffic light

    private static let trafficLight = Recipe(
        id: "traffic",
        name: "Traffic light",
        base: emptyDocument(.vStack, spacing: 10),
        steps: [
            step(1, "Start with a column",
                 "Three lights stack vertically, so the root is a VStack.") { document in
                document.root.spacing = 10
            },
            step(2, "Add the first light",
                 "A Circle at 44 points is a light; its tint carries the meaning.") { document in
                document.root.children.append(PlaygroundPart(kind: .circle, tint: .pink, size: 44))
            },
            step(3, "Add the second",
                 "The middle light repeats the same Circle — the tint is the only thing that changes.") { document in
                document.root.children.append(PlaygroundPart(kind: .circle, tint: .orange, size: 44))
            },
            step(4, "Add the third",
                 "The third light completes the set, and now the column reads as a signal.") { document in
                document.root.children.append(PlaygroundPart(kind: .circle, tint: .teal, size: 44))
            },
            step(5, "Hang them on a post",
                 "A background plate behind the column gives the three lights something to live on.") { document in
                document.root.background = .indigo
            }
        ]
    )

    // MARK: - Page dots

    private static let pageDots = Recipe(
        id: "pageDots",
        name: "Page dots",
        base: emptyDocument(.hStack, spacing: 8),
        steps: [
            step(1, "Start with a row",
                 "Page dots run sideways, so the root is an HStack.") { document in
                document.root.spacing = 8
            },
            step(2, "Add a dot",
                 "A tiny Circle at 8 points is one dot.") { document in
                document.root.children.append(PlaygroundPart(kind: .circle, tint: .indigo, size: 8))
            },
            step(3, "Widen the current dot",
                 "An Ellipse is less tall than it is wide, which is how a page indicator marks the page you are on.") { document in
                document.root.children.append(PlaygroundPart(kind: .ellipse, tint: .indigo, size: 18))
            },
            step(4, "Close the row",
                 "A third Circle finishes the three-dot indicator.") { document in
                document.root.children.append(PlaygroundPart(kind: .circle, tint: .indigo, size: 8))
            },
            step(5, "Soften the others",
                 "Dropping the inactive dots to 40% opacity is what makes the current page stand out.") { document in
                guard document.root.children.count > 2 else { return }
                document.root.children[0].opacity = 0.4
                document.root.children[2].opacity = 0.4
            }
        ]
    )

    // MARK: - Player controls

    private static let playerControls = Recipe(
        id: "player",
        name: "Player controls",
        base: emptyDocument(.hStack, spacing: 18),
        steps: [
            step(1, "Start with a row",
                 "Transport controls sit side by side, so the root is an HStack.") { document in
                document.root.spacing = 18
            },
            step(2, "Build the play button",
                 "The main button is a self-contained part: a ZStack holding one circle is the start of it.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .zStack, spacing: 0, children: [
                        PlaygroundPart(kind: .circle, tint: .indigo, size: 56)
                    ])
                )
            },
            step(3, "Put the symbol on it",
                 "Appending to the ZStack inside the row puts the triangle on top of the circle.") { document in
                guard !document.root.children.isEmpty else { return }
                document.root.children[0].children.append(
                    PlaygroundPart(kind: .image, symbol: "play.fill", tint: .pink, size: 18)
                )
            },
            step(4, "Add skip back",
                 "A symbol on its own, at 20 points, is all a transport button needs.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "backward.fill", tint: .indigo, size: 20)
                )
            },
            step(5, "Add skip forward",
                 "The matching symbol on the other side balances the row.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "forward.fill", tint: .indigo, size: 20)
                )
            },
            step(6, "Open the gaps",
                 "More spacing lets the main button stand apart from the skips.") { document in
                document.root.spacing = 24
            }
        ]
    )

    // MARK: - Feature list

    private static let featureList = Recipe(
        id: "features",
        name: "Feature list",
        base: emptyDocument(.vStack, spacing: 10),
        steps: [
            step(1, "Start with a column",
                 "A list of promises reads top to bottom, so the root is a VStack.") { document in
                document.root.spacing = 10
            },
            step(2, "Add the first row",
                 "Each row is its own HStack — a symbol and a line of text — so the pair stays together.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .hStack, spacing: 8, children: [
                        PlaygroundPart(kind: .image, symbol: "checkmark.circle.fill", tint: .teal, size: 20),
                        PlaygroundPart(kind: .text, text: "Free updates forever", textStyle: .subheadline)
                    ])
                )
            },
            step(3, "Add the second",
                 "Repeating the same HStack with new words is how a list gets built.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .hStack, spacing: 8, children: [
                        PlaygroundPart(kind: .image, symbol: "checkmark.circle.fill", tint: .teal, size: 20),
                        PlaygroundPart(kind: .text, text: "No account needed", textStyle: .subheadline)
                    ])
                )
            },
            step(4, "Add the third",
                 "Three rows are enough to look like a list, and one more would need a reason.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .hStack, spacing: 8, children: [
                        PlaygroundPart(kind: .image, symbol: "checkmark.circle.fill", tint: .teal, size: 20),
                        PlaygroundPart(kind: .text, text: "Your notes stay yours", textStyle: .subheadline)
                    ])
                )
            },
            step(5, "Give the list a plate",
                 "A faint background behind the column binds the rows into one card.") { document in
                document.root.background = .teal
            }
        ]
    )

    // MARK: - Empty state

    private static let emptyState = Recipe(
        id: "empty",
        name: "Empty state",
        base: emptyDocument(.vStack, spacing: 6),
        steps: [
            step(1, "Start with a column",
                 "An empty state is text under an icon, so the root is a VStack.") { document in
                document.root.spacing = 6
            },
            step(2, "Add the icon",
                 "A Symbol Image at 40 points gives the screen something to look at while it has nothing else.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .image, symbol: "tray", tint: .indigo, size: 40)
                )
            },
            step(3, "Say what is missing",
                 "A .headline Text names the situation in a few words.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Nothing here yet", textStyle: .headline)
                )
            },
            step(4, "Tell them what to do",
                 "A .caption Text supplies the next step, quieter than the headline.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Add your first item to get started.", textStyle: .caption)
                )
            },
            step(5, "Soften the icon",
                 "Dropping the icon to 35% opacity keeps it decorative rather than loud.") { document in
                guard !document.root.children.isEmpty else { return }
                document.root.children[0].opacity = 0.35
            }
        ]
    )

    // MARK: - Price tag

    private static let priceTag = Recipe(
        id: "price",
        name: "Price tag",
        base: emptyDocument(.vStack, spacing: 2),
        steps: [
            step(1, "Start with a column",
                 "A price over its period is a VStack with almost no spacing.") { document in
                document.root.spacing = 2
            },
            step(2, "Set the price",
                 "A .title Text in bold is the number the reader is looking for.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "$9", textStyle: .title, fontWeight: .bold)
                )
            },
            step(3, "Add the period",
                 "A .caption Text answers 'per what?' without repeating the number.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "per month", textStyle: .caption)
                )
            },
            step(4, "Add the reassurance",
                 "One more caption takes the risk out of the number.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Cancel anytime", textStyle: .caption)
                )
            },
            step(5, "Put a tag behind it",
                 "A tinted plate makes the three lines read as one price tag.") { document in
                document.root.background = .pink
            }
        ]
    )

    // MARK: - Message bubble

    private static let messageBubble = Recipe(
        id: "bubble",
        name: "Message bubble",
        base: emptyDocument(.vStack, spacing: 6),
        steps: [
            step(1, "Start with a column",
                 "A message and its timestamp stack, so the root is a VStack.") { document in
                document.root.spacing = 6
            },
            step(2, "Add the message",
                 "A Text at the body style is the message itself.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Hey — how's it going?", textStyle: .body)
                )
            },
            step(3, "Make it a bubble",
                 "The background modifier pads the Text and draws a rounded plate behind it, which is all a bubble is.") { document in
                guard !document.root.children.isEmpty else { return }
                document.root.children[0].background = .teal
            },
            step(4, "Stamp the time",
                 "A .caption Text under the bubble says when it arrived.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Sent just now", textStyle: .caption)
                )
            },
            step(5, "Tighten the pair",
                 "Less spacing binds the bubble and its stamp together.") { document in
                document.root.spacing = 4
            }
        ]
    )

    // MARK: - Signal

    private static let signal = Recipe(
        id: "signal",
        name: "Signal",
        base: emptyDocument(.vStack, spacing: 8),
        steps: [
            step(1, "Start with a column",
                 "A drawn line with a label under it is a VStack.") { document in
                document.root.spacing = 8
            },
            step(2, "Draw the line",
                 "A Drawing part holds points stored from 0 to 1, so the line scales with whatever frame it gets.") { document in
                document.root.children.append(
                    PlaygroundPart(
                        kind: .drawing,
                        tint: .teal,
                        size: 200,
                        strokes: [waveStroke()],
                        lineWidth: 3
                    )
                )
            },
            step(3, "Thicken it",
                 "lineWidth is the stroke's weight; a few more points makes it read as a chart line.") { document in
                guard !document.root.children.isEmpty else { return }
                document.root.children[0].lineWidth = 6
            },
            step(4, "Colour the line",
                 "Changing the tint recolours the stroke — the drawn shape stays exactly where it is.") { document in
                guard !document.root.children.isEmpty else { return }
                document.root.children[0].tint = .pink
            },
            step(5, "Name it",
                 "A .caption Text gives the line a title.") { document in
                document.root.children.append(
                    PlaygroundPart(kind: .text, text: "Signal", textStyle: .caption)
                )
            }
        ]
    )
}
