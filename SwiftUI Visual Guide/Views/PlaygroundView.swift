//
//  PlaygroundView.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import UIKit

struct PlaygroundView: View {
    @EnvironmentObject private var store: PlaygroundStore
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @State private var selectedPartID: UUID?
    @State private var showingDrawPad = false
    @State private var copied = false

    private var isWide: Bool { horizontalSizeClass == .regular }

    var body: some View {
        NavigationStack {
            ScrollView {
                if isWide {
                    HStack(alignment: .top, spacing: 20) {
                        mainColumn
                        sideColumn
                            .frame(width: 400)
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 8)
                    .padding(.bottom, 44)
                } else {
                    VStack(alignment: .leading, spacing: 18) {
                        mainColumn
                        inspector
                        codePanel
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 8)
                    .padding(.bottom, 44)
                }
            }
            .background(Color(uiColor: .systemGroupedBackground))
            .toolbar(.hidden, for: .navigationBar)
        }
        .onChange(of: store.document) { _, _ in
            copied = false

            if let id = selectedPartID, store.part(id: id) == nil {
                withAnimation(.snappy) { selectedPartID = nil }
            }
        }
        .sheet(isPresented: $showingDrawPad) {
            PlaygroundDrawingPad { strokes, colour, lineWidth in
                withAnimation(.snappy) {
                    if let id = store.addDrawing(
                        strokes,
                        colour: colour,
                        lineWidth: lineWidth,
                        to: store.document.root.id
                    ) {
                        selectedPartID = id
                    }
                }
            }
        }
    }

    // MARK: - Layout

    @ViewBuilder
    private var mainColumn: some View {
        VStack(alignment: .leading, spacing: 18) {
            header
            previewCard
            PlaygroundAddBar(store: store, stackID: store.document.root.id) { id in
                withAnimation(.snappy) { selectedPartID = id }
            }
            stackSection
            slidersCard
        }
    }

    @ViewBuilder
    private var sideColumn: some View {
        VStack(alignment: .leading, spacing: 18) {
            inspector
            codePanel
        }
    }

    @ViewBuilder
    private var inspector: some View {
        if let selectedPartID {
            PlaygroundPartInspector(store: store, partID: selectedPartID) {
                withAnimation(.snappy) { self.selectedPartID = nil }
            }
            .transition(.opacity.combined(with: .move(edge: .bottom)))
        }
    }

    // MARK: - Header

    private var header: some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Playground")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundStyle(.primary)

                Text("Stack parts, tweak them, read the code.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            HStack(spacing: 8) {
                NavigationLink {
                    RecipesView()
                        .environmentObject(store)
                } label: {
                    pill("book.closed", "Recipes")
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Build-along recipes")

                NavigationLink {
                    SetupsView()
                        .environmentObject(store)
                } label: {
                    pill("tray", "Setups")
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Saved setups")

                NavigationLink {
                    CodeLabView()
                        .environmentObject(store)
                } label: {
                    pill("curlybraces", "Code")
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Code lab")
            }
        }
        .padding(.top, 10)
    }

    private func pill(_ symbol: String, _ title: String) -> some View {
        HStack(spacing: 5) {
            Image(systemName: symbol)
            Text(title)
        }
        .font(.caption.weight(.semibold))
        .foregroundStyle(Theme.accent)
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Theme.accent.opacity(0.10), in: .capsule)
    }

    // MARK: - Preview

    private var previewCard: some View {
        ZStack {
            CanvasBackground()

            PlaygroundPreview(document: store.document)
                .padding(20)
                .animation(.snappy, value: store.document)

            VStack {
                HStack(alignment: .top, spacing: 6) {
                    liveBadge
                    Spacer(minLength: 8)
                    undoButton
                    redoButton
                    drawButton
                    resetButton
                }
                Spacer(minLength: 0)
            }
            .padding(14)
        }
        .frame(maxWidth: .infinity)
        .frame(height: isWide ? 320 : 196)
        .clipShape(.rect(cornerRadius: 24))
        .overlay {
            RoundedRectangle(cornerRadius: 24)
                .strokeBorder(Color.primary.opacity(0.06), lineWidth: 1)
        }
    }

    private var liveBadge: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(Theme.accent)
                .frame(width: 7, height: 7)

            Text("LIVE")
                .font(.caption2.weight(.bold))
                .tracking(0.8)
                .foregroundStyle(Theme.accent)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(Theme.accent.opacity(0.10), in: .capsule)
    }

    private var undoButton: some View {
        Button {
            withAnimation(.snappy) { store.undo() }
        } label: {
            Image(systemName: "arrow.uturn.backward")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Theme.accent)
                .frame(width: 32, height: 32)
                .background(Theme.accent.opacity(0.10), in: .circle)
        }
        .buttonStyle(.plain)
        .disabled(!store.canUndo)
        .opacity(store.canUndo ? 1 : 0.35)
        .accessibilityLabel("Undo the last change")
    }

    private var redoButton: some View {
        Button {
            withAnimation(.snappy) { store.redo() }
        } label: {
            Image(systemName: "arrow.uturn.forward")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Theme.accent)
                .frame(width: 32, height: 32)
                .background(Theme.accent.opacity(0.10), in: .circle)
        }
        .buttonStyle(.plain)
        .disabled(!store.canRedo)
        .opacity(store.canRedo ? 1 : 0.35)
        .accessibilityLabel("Redo the change")
    }

    private var resetButton: some View {
        Button {
            withAnimation(.snappy) { store.reset() }
        } label: {
            Image(systemName: "arrow.counterclockwise")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Theme.accent)
                .frame(width: 32, height: 32)
                .background(Theme.accent.opacity(0.10), in: .circle)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Reset the stack")
    }

    private var drawButton: some View {
        Button {
            showingDrawPad = true
        } label: {
            Image(systemName: "pencil.tip")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Theme.accent)
                .frame(width: 32, height: 32)
                .background(Theme.accent.opacity(0.10), in: .circle)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Draw a shape")
    }

    // MARK: - Your stack

    private var stackSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Your stack")
                    .font(.title3.weight(.bold))

                Spacer()

                PlaygroundKindPicker(store: store, stackID: store.document.root.id)
            }

            PlaygroundStackList(
                store: store,
                stackID: store.document.root.id,
                selectedID: selectedPartID,
                onEdit: { part in
                    withAnimation(.snappy) { selectedPartID = part.id }
                }
            )
        }
    }

    // MARK: - Sliders

    private var slidersCard: some View {
        Group {
            if store.document.root.kind != .zStack {
                PlaygroundSliderRow(
                    title: "Spacing",
                    value: store.spacingBinding(for: store.document.root.id),
                    range: 0...40
                )
                .padding(16)
                .hudSurface(radius: 20, tint: Theme.accent)
            }
        }
    }

    // MARK: - Code

    private var codePanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("SwiftUI Code")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.7))

                Spacer()

                Button {
                    copyCode()
                } label: {
                    HStack(spacing: 5) {
                        Image(systemName: copied ? "checkmark" : "doc.on.doc")
                        Text(copied ? "Copied" : "Copy")
                    }
                    .font(.subheadline)
                    .foregroundStyle(Theme.accent)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Copy the code")
            }

            ScrollView(.horizontal, showsIndicators: false) {
                Text(CodeHighlighter.highlight(store.document.code, scheme: .dark))
                    .font(.system(size: 13, design: .monospaced))
                    .lineSpacing(3)
                    .textSelection(.enabled)
                    .padding(.bottom, 2)
            }
        }
        .padding(16)
        .background(Color(red: 0.10, green: 0.11, blue: 0.15), in: .rect(cornerRadius: 20))
    }

    private func copyCode() {
        UIPasteboard.general.string = store.document.code
        withAnimation(.snappy) { copied = true }
    }
}

#Preview {
    PlaygroundView()
}