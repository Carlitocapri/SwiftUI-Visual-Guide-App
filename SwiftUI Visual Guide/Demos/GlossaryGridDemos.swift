//
//  GlossaryGridDemos.swift
//  SwiftUI Visual Guide
//
//  Grid cells, menus, tints and the last modifiers the sheet was missing.
//

import SwiftUI

// MARK: - Grid

/// Four cells in a Grid: two of them span two columns, one is pinned to the
/// bottom of its row, and one keeps its own size whatever the row does.
struct GlossaryGridCellsDemo: View {
    @State private var spanning = true

    var body: some View {
        VStack(spacing: 10) {
            Grid(alignment: .leading, horizontalSpacing: 8, verticalSpacing: 8) {
                GridRow {
                    cell("A", tint: .indigo)
                    cell("B", tint: .pink)
                    cell("C", tint: .teal)
                }

                GridRow {
                    cell(spanning ? "spans two columns" : "one column", tint: .orange)
                        .gridCellColumns(spanning ? 2 : 1)

                    cell("D", tint: .purple)
                        .gridCellAnchor(.bottomTrailing)
                }

                GridRow {
                    cell("E", tint: .mint)
                        .gridCellUnsizedAxes(.horizontal)
                    cell("F", tint: .blue)
                    cell("G", tint: .indigo)
                }
            }
            .gridColumnAlignment(.leading)

            Toggle("Let the orange cell span two columns", isOn: $spanning)
                .fixedSize()
        }
    }

    private func cell(_ title: String, tint: Color) -> some View {
        Text(title)
            .font(.caption.weight(.semibold))
            .foregroundStyle(.white)
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(tint, in: .rect(cornerRadius: 8))
    }
}

// MARK: - Menus

struct GlossaryMenuOrderDemo: View {
    @State private var fixed = true

    var body: some View {
        VStack(spacing: 10) {
            Menu("Sort by") {
                Button("Name") { }
                Button("Date") { }
                Button("Size") { }
                Divider()
                Button("Reset") { }
            }
            .menuOrder(fixed ? .fixed : .priority)
            .buttonStyle(.bordered)
            .tint(Theme.accent)

            Toggle("Keep the order I wrote", isOn: $fixed)
                .fixedSize()
        }
    }
}

struct GlossaryMenuIndicatorDemo: View {
    @State private var shown = true

    var body: some View {
        VStack(spacing: 10) {
            Menu("Options") {
                Button("Rename") { }
                Button("Delete", role: .destructive) { }
            }
            .menuIndicator(shown ? .visible : .hidden)
            .buttonStyle(.bordered)
            .tint(Theme.accent)

            Toggle("Show the chevron", isOn: $shown)
                .fixedSize()
        }
    }
}

// MARK: - Rows and tints

struct GlossaryListItemTintDemo: View {
    @State private var tinted = true

    var body: some View {
        VStack(spacing: 10) {
            List {
                ForEach(1...3, id: \.self) { index in
                    Label("Row \(index)", systemImage: "circle.fill")
                        .listItemTint(tinted ? Theme.accent : Color.gray)
                }
            }
            .listStyle(.insetGrouped)
            .frame(height: 150)
            .clipShape(.rect(cornerRadius: 14))

            Toggle("Tint the icons", isOn: $tinted)
                .fixedSize()
        }
    }
}

struct GlossarySectionIndexVisibilityDemo: View {
    @State private var shown = true

    var body: some View {
        VStack(spacing: 10) {
            List {
                ForEach(["Ada", "Alan", "Grace", "Linus"], id: \.self) { name in
                    Text(name)
                }
            }
            .listStyle(.plain)
            .listSectionIndexVisibility(shown ? .visible : .hidden)
            .frame(height: 140)
            .clipShape(.rect(cornerRadius: 14))

            Toggle("Show the index", isOn: $shown)
                .fixedSize()
        }
    }
}

// MARK: - Split views and toolbars

struct GlossarySplitColumnWidthDemo: View {
    @State private var width = 200.0

    var body: some View {
        VStack(spacing: 10) {
            NavigationSplitView {
                List(["Chapters", "Cheat sheet"], id: \.self) { item in
                    Text(item)
                }
                .navigationSplitViewColumnWidth(min: 130, ideal: width, max: 260)
            } detail: {
                Text("Detail")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            .navigationSplitViewStyle(.balanced)
            .frame(height: 170)
            .clipShape(.rect(cornerRadius: 14))

            Slider(value: $width, in: 140...260)
                .tint(Theme.accent)
                .frame(width: 200)
        }
    }
}

struct GlossaryToolbarRoleDemo: View {
    var body: some View {
        NavigationStack {
            Text("A browser-style bar")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .navigationTitle("Role")
                .navigationBarTitleDisplayMode(.inline)
                .toolbarRole(.browser)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button { } label: { Image(systemName: "ellipsis.circle") }
                    }
                }
        }
        .frame(height: 160)
        .clipShape(.rect(cornerRadius: 14))
    }
}

// MARK: - Pickers, buttons and overlays

struct GlossaryButtonRepeatDemo: View {
    @State private var count = 0

    var body: some View {
        VStack(spacing: 10) {
            Button {
                count += 1
            } label: {
                Label("Hold to repeat", systemImage: "plus.circle.fill")
            }
            .buttonStyle(.borderedProminent)
            .buttonRepeatBehavior(.enabled)
            .tint(Theme.accent)

            Text("\(count)")
                .font(.title3.weight(.semibold))
                .contentTransition(.numericText())

            Text("Press and hold: it keeps firing")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}

struct GlossaryPersistentOverlaysDemo: View {
    @State private var hidden = true

    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                LinearGradient(colors: [.indigo, .teal], startPoint: .top, endPoint: .bottom)
                    .clipShape(.rect(cornerRadius: 14))

                Text("Look at the bottom edge")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
            }
            .frame(height: 130)
            .persistentSystemOverlays(hidden ? .hidden : .automatic)

            Toggle("Hide the home indicator", isOn: $hidden)
                .fixedSize()
        }
    }
}

