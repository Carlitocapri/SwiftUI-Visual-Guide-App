//
//  SymbolBrowserView.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import UIKit

/// Every SF Symbol this device can draw, searchable by name, with the one that is
/// tapped handed straight back to whatever opened the browser.
struct SymbolBrowserView: View {
    let onPick: (String) -> Void

    @Environment(\.dismiss) private var dismiss

    @State private var query = ""
    @State private var symbols: [String] = []
    @State private var isLoading = true

    private let columns = [GridItem(.adaptive(minimum: 74), spacing: 8)]

    private var results: [String] {
        let tokens = query.lowercased()
            .split { $0.isWhitespace || $0 == "." }
            .map(String.init)

        guard !tokens.isEmpty else { return symbols }

        return symbols.filter { name in
            let lowered = name.lowercased()
            return tokens.allSatisfy { lowered.contains($0) }
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    if isLoading {
                        ProgressView("Loading symbols…")
                            .frame(maxWidth: .infinity)
                            .padding(.top, 60)
                    } else if query.isEmpty {
                        popularSection
                        allSection
                    } else if results.isEmpty {
                        ContentUnavailableView.search(text: query)
                            .padding(.top, 40)
                    } else {
                        grid(results)
                    }
                }
                .padding(16)
            }
            .searchable(text: $query, prompt: "Search \(symbols.count) symbols")
            .navigationTitle("SF Symbols")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
            }
            .task {
                guard isLoading else { return }

                let loaded = await Task.detached { SymbolLibrary.available }.value
                symbols = loaded
                isLoading = false
            }
        }
    }

    // MARK: - Sections

    private var popularSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            heading("Popular")

            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(SymbolLibrary.popular, id: \.self) { name in
                    tile(name)
                }
            }
        }
    }

    private var allSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            heading("All \(symbols.count) symbols")

            Text("Search by name, or scroll the whole catalogue.")
                .font(.caption)
                .foregroundStyle(.secondary)

            grid(symbols)
        }
    }

    private func heading(_ title: String) -> some View {
        Text(title)
            .font(.title3.weight(.bold))
            .foregroundStyle(.primary)
    }

    private func grid(_ names: [String]) -> some View {
        LazyVGrid(columns: columns, spacing: 8) {
            ForEach(names, id: \.self) { name in
                tile(name)
            }
        }
    }

    private func tile(_ name: String) -> some View {
        Button {
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
            onPick(name)
            dismiss()
        } label: {
            VStack(spacing: 6) {
                Image(systemName: name)
                    .font(.system(size: 24))
                    .foregroundStyle(Theme.accent)
                    .frame(height: 28)

                Text(name)
                    .font(.system(size: 9, weight: .medium, design: .monospaced))
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
                    .minimumScaleFactor(0.8)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .padding(.horizontal, 4)
            .background(
                Color(uiColor: .secondarySystemGroupedBackground),
                in: .rect(cornerRadius: 12)
            )
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(name)
    }
}

#Preview {
    SymbolBrowserView { _ in }
        .previewStores()
}
