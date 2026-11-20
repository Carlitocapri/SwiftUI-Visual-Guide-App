//
//  ModifierDetailView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct ModifierDetailView: View {
    let entry: ModifierEntry

    @Environment(\.colorScheme) private var scheme
    @State private var values: DemoValues

    init(entry: ModifierEntry) {
        self.entry = entry
        _values = State(initialValue: entry.initial)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                header
                ComparePair(before: entry.before(values), after: entry.after(values), height: 152)

                Text("The left tile is the plain view. The right one is the same view with \(entry.name) applied.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                if !entry.params.isEmpty {
                    ParameterControls(values: $values, params: entry.params)
                }

                codeSection
            }
            .padding(20)
            .padding(.bottom, 24)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle(entry.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if !entry.params.isEmpty {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        withAnimation(.snappy) { values = entry.initial }
                    } label: {
                        Image(systemName: "arrow.counterclockwise")
                    }
                    .disabled(values == entry.initial)
                    .accessibilityLabel("Reset the effect")
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(entry.name)
                .font(.system(size: 24, weight: .bold, design: .monospaced))
                .foregroundStyle(.primary)

            Text(entry.signature)
                .font(.system(size: 13, design: .monospaced))
                .foregroundStyle(Theme.accent)
                .fixedSize(horizontal: false, vertical: true)

            Text(entry.category.uppercased())
                .font(.caption2.weight(.bold))
                .tracking(1.2)
                .foregroundStyle(.secondary)
                .padding(.top, 2)

            Text(entry.summary)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 2)
        }
    }

    private var codeSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Code", systemImage: "chevron.left.forwardslash.chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            ScrollView(.horizontal, showsIndicators: false) {
                Text(CodeHighlighter.highlight(entry.code, scheme: scheme))
                    .font(.system(size: 13, weight: .regular, design: .monospaced))
                    .lineSpacing(3)
                    .textSelection(.enabled)
                    .padding(14)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.codeBackground(scheme), in: .rect(cornerRadius: 16))
            .overlay {
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(Color.primary.opacity(0.07), lineWidth: 1)
            }
        }
    }
}

#Preview {
    NavigationStack {
        ModifierDetailView(entry: ModifierLibrary.entries[4])
    }
}
