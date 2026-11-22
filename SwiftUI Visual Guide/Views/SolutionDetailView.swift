//
//  SolutionDetailView.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import UIKit

/// The full answer to a plain-language request: what to do, the code for it, and
/// the cheat sheet entries that explain each piece.
struct SolutionDetailView: View {
    let solution: Solution

    @Environment(\.colorScheme) private var scheme
    @Environment(\.dismiss) private var dismiss

    @State private var copied = false

    private var linkedEntries: [GlossaryEntry] {
        solution.glossaryNames.compactMap { name in
            Glossary.entries.first { $0.name == name }
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    header
                    codeCard

                    HStack(spacing: 8) {
                        OpenInPlaygroundButton(code: solution.code)
                        Spacer(minLength: 0)
                    }

                    if !linkedEntries.isEmpty { referenceSection }
                }
                .padding(20)
                .padding(.bottom, 30)
            }
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Done") { dismiss() }
                        .tint(Theme.accent)
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        copy()
                    } label: {
                        Image(systemName: copied ? "checkmark" : "doc.on.doc")
                    }
                    .tint(Theme.accent)
                    .accessibilityLabel(copied ? "Code copied" : "Copy the code")
                }
            }
        }
    }

    // MARK: - Pieces

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 7) {
                Image(systemName: "lightbulb.fill")
                    .font(.caption)
                    .foregroundStyle(Theme.accent)

                Text("HOW TO")
                    .font(.caption2.weight(.bold))
                    .tracking(1.2)
                    .foregroundStyle(.secondary)
            }

            Text(solution.title)
                .font(.system(size: 26, weight: .bold))
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)

            Text(LocalizedStringKey(solution.summary))
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var codeCard: some View {
        Text(CodeHighlighter.highlight(solution.code, scheme: scheme))
            .font(.system(size: 13, design: .monospaced))
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(Theme.codeBackground(scheme), in: .rect(cornerRadius: 18))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .strokeBorder(Theme.hairline(scheme), lineWidth: 1)
            }
            .textSelection(.enabled)
    }

    private var referenceSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("IN THE CHEAT SHEET")
                .font(.caption2.weight(.bold))
                .tracking(1.2)
                .foregroundStyle(.secondary)

            VStack(spacing: 0) {
                ForEach(linkedEntries.indices, id: \.self) { index in
                    let entry = linkedEntries[index]

                    NavigationLink {
                        GlossaryDetailView(entry: entry)
                    } label: {
                        HStack(spacing: 12) {
                            Text(entry.name)
                                .font(.system(size: 14, weight: .semibold, design: .monospaced))
                                .foregroundStyle(Theme.accent)
                                .fixedSize(horizontal: false, vertical: true)

                            Spacer(minLength: 8)

                            Image(systemName: "chevron.right")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.tertiary)
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 12)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)

                    if index < linkedEntries.count - 1 {
                        Rectangle()
                            .fill(Color.primary.opacity(0.06))
                            .frame(height: 1)
                            .padding(.leading, 14)
                    }
                }
            }
            .background(
                Color(uiColor: .secondarySystemGroupedBackground),
                in: .rect(cornerRadius: 18)
            )
        }
    }

    // MARK: - Copy

    private func copy() {
        UIPasteboard.general.string = solution.code

        withAnimation(.snappy) { copied = true }

        Task {
            try? await Task.sleep(for: .seconds(1.6))

            withAnimation(.snappy) { copied = false }
        }
    }
}

#Preview {
    SolutionDetailView(solution: Solutions.all[0])
        .environmentObject(ProgressStore())
}
