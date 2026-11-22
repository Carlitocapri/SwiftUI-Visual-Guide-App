//
//  DailyTips.swift
//  SwiftUI Visual Guide
//
//  One short, useful SwiftUI tip for each day of the month-ish rotation.
//

import Foundation

/// A tip shown on the Learn screen, rotating by the day of the year.
struct DailyTip: Identifiable {
    var id: String { title }
    let title: String
    let body: String
    let code: String
    /// The cheat sheet entry behind the tip, when there is one.
    let entry: String?
}

enum DailyTips {
    static let all: [DailyTip] = [
        DailyTip(
            title: "Start spacing at 12",
            body: "A stack's spacing is the gap between its children, not padding around them. Two steps — 8 and 12 — cover most screens.",
            code: "VStack(spacing: 12) {\n    Text(\"One\")\n    Text(\"Two\")\n}",
            entry: "VStack"
        ),
        DailyTip(
            title: "Let the stack do the work",
            body: "A Spacer in an HStack pushes the views either side apart. It is the cheapest way to put one thing on the left and another on the right.",
            code: "HStack {\n    Text(\"Title\")\n    Spacer()\n    Image(systemName: \"chevron.right\")\n}",
            entry: "Spacer"
        ),
        DailyTip(
            title: "Fill the width, not the height",
            body: "`.frame(maxWidth: .infinity)` stretches a view across the space it is offered. Add `.alignment` when the content inside should stay leading.",
            code: "Text(\"Full width\")\n    .frame(maxWidth: .infinity, alignment: .leading)",
            entry: ".frame(maxWidth:)"
        ),
        DailyTip(
            title: "Use semantic colours",
            body: "`.primary`, `.secondary` and `.background` follow light and dark mode for you. A hard-coded black text colour does not.",
            code: "Text(\"Reads in both modes\")\n    .foregroundStyle(.secondary)",
            entry: ".foregroundStyle"
        ),
        DailyTip(
            title: "Animate the value, not the view",
            body: "`.animation(_:value:)` only animates when that value changes, which stops unrelated redraws from flickering.",
            code: "RoundedRectangle(cornerRadius: 12)\n    .frame(width: wide ? 120 : 60)\n    .animation(.snappy, value: wide)",
            entry: ".animation"
        ),
        DailyTip(
            title: "Tidy up async work with .task",
            body: "`.task` starts its async closure when the view appears and cancels it when the view goes away — no manual bookkeeping.",
            code: "Text(title)\n    .task {\n        title = await load()\n    }",
            entry: ".task"
        ),
        DailyTip(
            title: "Lazy stacks for long lists",
            body: "A LazyVStack inside a ScrollView only builds the rows near the screen, which keeps long feeds smooth.",
            code: "ScrollView {\n    LazyVStack {\n        ForEach(items) { ItemRow($0) }\n    }\n}",
            entry: "LazyVStack"
        ),
        DailyTip(
            title: "Round the corners of anything",
            body: "`.clipShape(.rect(cornerRadius: 16))` rounds any view, not just a shape. Use it on images, code blocks and cards alike.",
            code: "Image(systemName: \"photo\")\n    .frame(width: 120, height: 80)\n    .clipShape(.rect(cornerRadius: 16))",
            entry: ".clipShape"
        ),
        DailyTip(
            title: "Layer with ZStack",
            body: "A ZStack draws its children back to front, centred by default. It is how badges, overlays and image text sit on top.",
            code: "ZStack {\n    Color.indigo\n    Text(\"On top\").foregroundStyle(.white)\n}",
            entry: "ZStack"
        ),
        DailyTip(
            title: "Pad before the background",
            body: "Put `.padding()` before `.background` and the colour grows with the content. After it, the colour hugs the text.",
            code: "Text(\"Pill\")\n    .padding(.horizontal, 16)\n    .padding(.vertical, 8)\n    .background(.indigo, in: .capsule)",
            entry: ".padding"
        ),
        DailyTip(
            title: "Cap a paragraph with lineLimit",
            body: "`.lineLimit(2)` keeps previews even. Add `.truncationMode(.middle)` when the middle of a path matters more than its end.",
            code: "Text(summary)\n    .lineLimit(2)\n    .truncationMode(.tail)",
            entry: ".lineLimit"
        ),
        DailyTip(
            title: "One action, one prominent button",
            body: "`.borderedProminent` is for the screen's main action. Everything else is `.bordered` or plain, so the choice stays obvious.",
            code: "Button(\"Save\") { save() }\n    .buttonStyle(.borderedProminent)\n\nButton(\"Cancel\") { }\n    .buttonStyle(.bordered)",
            entry: "Button"
        ),
        DailyTip(
            title: "Sheets need one Bool",
            body: "`.sheet(isPresented:)` takes a binding. Flip it anywhere in the view and the sheet appears, then swipe down to close.",
            code: "Button(\"Details\") { showing = true }\n    .sheet(isPresented: $showing) {\n        DetailView()\n    }",
            entry: ".sheet"
        ),
        DailyTip(
            title: "Search belongs in the bar",
            body: "`.searchable(text:)` puts the system search field in the navigation bar and keeps it out of your layout.",
            code: "List(rows) { row in }\n    .searchable(text: $query)\n    .navigationTitle(\"Library\")",
            entry: ".searchable"
        ),
        DailyTip(
            title: "Inset grouped for cards of rows",
            body: "`.listStyle(.insetGrouped)` draws rows as a rounded card with a margin, which suits settings screens best.",
            code: "List {\n    Text(\"Account\")\n    Text(\"Privacy\")\n}\n.listStyle(.insetGrouped)",
            entry: ".listStyle"
        ),
        DailyTip(
            title: "State lives in the view that owns it",
            body: "`@State` is for values the view itself changes. Push shared models up with `@StateObject` or `@Observable` instead.",
            code: "@State private var isOn = false\n\nToggle(\"On\", isOn: $isOn)",
            entry: "@State"
        ),
        DailyTip(
            title: "Bindings out of an @Observable",
            body: "Mark a model `@Observable`, hold it with `@State`, and use `@Bindable` where a control needs a binding into it.",
            code: "@State private var model = Model()\n\nTextField(\"Name\", text: $model.name)",
            entry: "@Bindable"
        ),
        DailyTip(
            title: "A badge without a second view",
            body: "`.overlay(alignment:)` draws a layer sized to the view underneath — the tidy way to add a count or a status dot.",
            code: "Image(systemName: \"bell\")\n    .overlay(alignment: .topTrailing) {\n        Circle().fill(.red).frame(width: 8, height: 8)\n    }",
            entry: ".overlay"
        ),
        DailyTip(
            title: "Shadows want a direction",
            body: "A shadow with `y` larger than its blur reads as light from above. Keep the opacity low — 0.15 is usually enough.",
            code: "RoundedRectangle(cornerRadius: 16)\n    .fill(.background)\n    .shadow(color: .black.opacity(0.15), radius: 10, y: 6)",
            entry: ".shadow"
        ),
        DailyTip(
            title: "Gauges are already styled",
            body: "A Gauge draws a dial for a value in a range. `.gaugeStyle` picks circular, linear or an accessory look.",
            code: "Gauge(value: 0.6) {\n    Text(\"Progress\")\n}\n.gaugeStyle(.accessoryCircular)",
            entry: "Gauge"
        ),
        DailyTip(
            title: "Snap a scroll view to its cards",
            body: "`.scrollTargetBehavior(.viewAligned)` makes a carousel stop with its children lined up instead of mid-card.",
            code: "ScrollView(.horizontal) {\n    LazyHStack { Card() }\n        .scrollTargetLayout()\n}\n.scrollTargetBehavior(.viewAligned)",
            entry: ".scrollTargetBehavior"
        ),
        DailyTip(
            title: "A bar that never covers content",
            body: "`.safeAreaInset(edge: .bottom)` pins a bar to an edge and shrinks the content's safe area, so nothing hides behind it.",
            code: "ScrollView { }\n    .safeAreaInset(edge: .bottom) {\n        BuyBar()\n    }",
            entry: ".safeAreaInset"
        ),
        DailyTip(
            title: "A haptic in one line",
            body: "`.sensoryFeedback(.impact, trigger:)` plays a haptic when a value changes — no UIKit call needed.",
            code: "Picker(\"Size\", selection: $size) { }\n    .sensoryFeedback(.selection, trigger: size)",
            entry: ".sensoryFeedback"
        ),
        DailyTip(
            title: "Let a symbol move",
            body: "`.symbolEffect(.bounce, value:)` animates an SF Symbol when the value changes, which is a cheap way to confirm an action.",
            code: "Image(systemName: \"heart.fill\")\n    .symbolEffect(.bounce, value: likes)",
            entry: ".symbolEffect"
        ),
        DailyTip(
            title: "Placeholder shapes while loading",
            body: "`.redacted(reason: .placeholder)` swaps content for shapes of the same size, so the layout never jumps when data arrives.",
            code: "ArticleCard()\n    .redacted(reason: isLoading ? .placeholder : [])",
            entry: ".redacted"
        ),
        DailyTip(
            title: "Make text selectable",
            body: "`.textSelection(.enabled)` lets people select and copy text that is only being displayed, without a TextField.",
            code: "Text(code)\n    .textSelection(.enabled)",
            entry: ".textSelection"
        ),
        DailyTip(
            title: "Grids that line up",
            body: "`Grid` and `GridRow` align columns with each other, which lazy grids deliberately do not do.",
            code: "Grid {\n    GridRow { Text(\"Name\"); Text(\"Score\") }\n    GridRow { Text(\"Ada\"); Text(\"42\") }\n}",
            entry: "Grid"
        ),
        DailyTip(
            title: "Third-of-a-row, no GeometryReader",
            body: "`.containerRelativeFrame(.horizontal, count: 3, spacing: 8)` splits the container into three equal parts.",
            code: "ForEach(items) { item in\n    Cell(item)\n        .containerRelativeFrame(.horizontal, count: 3, spacing: 8)\n}",
            entry: ".containerRelativeFrame"
        ),
        DailyTip(
            title: "Read the environment, don't pass it",
            body: "`@Environment` reads values the app already provides — the colour scheme, dynamic type size, dismiss and more.",
            code: "@Environment(\\.colorScheme) private var scheme\n\nvar background: Color {\n    scheme == .dark ? .black : .white\n}",
            entry: "@Environment"
        ),
        DailyTip(
            title: "Name the whole area for VoiceOver",
            body: "`.accessibilityElement(children: .combine)` reads a card as one item instead of one per label, which is much quicker.",
            code: "Card()\n    .accessibilityElement(children: .combine)",
            entry: ".accessibilityElement"
        )
    ]

    /// The tip for a date, rotating through the list by day of the year.
    static func tip(for date: Date = Date()) -> DailyTip {
        guard !all.isEmpty else {
            return DailyTip(title: "Tip", body: "", code: "", entry: nil)
        }

        let day = Calendar.current.ordinality(of: .day, in: .year, for: date) ?? 1
        return all[(day - 1) % all.count]
    }

    /// A date string that changes at midnight, used to remember a dismissal.
    static func dayKey(for date: Date = Date()) -> String {
        let formatter = DateFormatter()
        formatter.calendar = Calendar.current
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }
}
