//
//  CompareEntriesView.swift
//  SwiftUI Visual Guide
//
//  Two cheat sheet entries side by side, so similar modifiers can be told apart.
//

import SwiftUI

struct CompareEntriesView: View {
    @Environment(\.colorScheme) private var scheme

    @SceneStorage("compare.left") private var leftName = ".padding"
    @SceneStorage("compare.right") private var rightName = ".frame"

    @State private var pickingLeft = false
    @State private var pickingRight = false

    private var left: GlossaryEntry? {
        Glossary.entries.first { $0.name == leftName }
    }

    private var right: GlossaryEntry? {
        Glossary.entries.first { $0.name == rightName }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                intro
                HStack(alignment: .top, spacing: 12) {
                    column(left, isLeft: true)
                    column(right, isLeft: false)
                }
                differenceCard
            }
            .padding(20)
            .padding(.bottom, 24)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("Compare")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $pickingLeft) {
            ComparePickerSheet(title: "First entry") { name in
                leftName = name
            }
        }
        .sheet(isPresented: $pickingRight) {
            ComparePickerSheet(title: "Second entry") { name in
                rightName = name
            }
        }
    }

    private var intro: some View {
        Text("Pick any two cheat sheet entries to see their examples, signatures and notes next to each other.")
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .fixedSize(horizontal: false, vertical: true)
    }

    @ViewBuilder
    private func column(_ entry: GlossaryEntry?, isLeft: Bool) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Button {
                if isLeft { pickingLeft = true } else { pickingRight = true }
            } label: {
                HStack(spacing: 6) {
                    Text(entry?.name ?? "Pick an entry")
                        .font(.system(size: 14, weight: .semibold, design: .monospaced))
                        .foregroundStyle(Theme.accent)
                        .lineLimit(1)

                    Spacer(minLength: 0)

                    Image(systemName: "chevron.down")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(Theme.accent)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 9)
                .background(Theme.accent.opacity(0.10), in: .rect(cornerRadius: 12))
            }
            .buttonStyle(.plain)
            .accessibilityLabel(isLeft ? "Choose the first entry" : "Choose the second entry")

            if let entry {
                entryBody(entry)
            } else {
                Text("Nothing picked yet.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    @ViewBuilder
    private func entryBody(_ entry: GlossaryEntry) -> some View {
        let demo = GlossaryLibrary.demo(for: entry.name)

        if let demo {
            PreviewCanvas(height: 150) {
                demo.view(demo.initial)
            }
        } else {
            GlossarySignatureCard(entry: entry)
        }

        Text(entry.signature)
            .font(.system(size: 11, design: .monospaced))
            .foregroundStyle(Theme.accent)
            .fixedSize(horizontal: false, vertical: true)

        Text(LocalizedStringKey(entry.note))
            .font(.caption)
            .foregroundStyle(.secondary)
            .fixedSize(horizontal: false, vertical: true)

        Text(entry.category.uppercased())
            .font(.caption2.weight(.bold))
            .tracking(0.8)
            .foregroundStyle(.tertiary)
    }

    @ViewBuilder
    private var differenceCard: some View {
        if let left, let right {
            VStack(alignment: .leading, spacing: 6) {
                Text("WHAT DIFFERS")
                    .font(.caption2.weight(.bold))
                    .tracking(1.2)
                    .foregroundStyle(.secondary)

                Text(difference(between: left, and: right))
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 18))
        }
    }

    private func difference(between left: GlossaryEntry, and right: GlossaryEntry) -> String {
        var sentences: [String] = []

        if left.category == right.category {
            sentences.append("Both sit in \(left.category).")
        } else {
            sentences.append("\(left.name) is listed under \(left.category), while \(right.name) is under \(right.category).")
        }

        let leftDemo = GlossaryLibrary.demo(for: left.name) != nil
        let rightDemo = GlossaryLibrary.demo(for: right.name) != nil

        switch (leftDemo, rightDemo) {
        case (true, true):
            sentences.append("Both have a live example above, so the difference is easiest to see in what changes.")
        case (true, false):
            sentences.append("Only \(left.name) can be shown as a single picture; \(right.name) does its work inside a host view.")
        case (false, true):
            sentences.append("Only \(right.name) can be shown as a single picture; \(left.name) does its work inside a host view.")
        case (false, false):
            sentences.append("Neither has a single picture; read their notes for the difference in what they do.")
        }

        return sentences.joined(separator: " ")
    }
}

/// The searchable list of entries one side of the comparison can be.
struct ComparePickerSheet: View {
    let title: String
    let onPick: (String) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var query = ""

    private var filtered: [GlossaryEntry] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return Glossary.entries }
        return Glossary.entries.filter { entry in
            SearchTerms.matches(trimmed, in: [entry.name, entry.signature, entry.note])
        }
    }

    var body: some View {
        NavigationStack {
            List(filtered) { entry in
                Button {
                    onPick(entry.name)
                    dismiss()
                } label: {
                    VStack(alignment: .leading, spacing: 3) {
                        Text(entry.name)
                            .font(.system(size: 14, weight: .semibold, design: .monospaced))
                            .foregroundStyle(.primary)

                        Text(entry.note)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                    }
                    .padding(.vertical, 2)
                }
                .buttonStyle(.plain)
            }
            .listStyle(.plain)
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $query, prompt: "Search entries")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        CompareEntriesView()
            .previewStores()
    }
}
