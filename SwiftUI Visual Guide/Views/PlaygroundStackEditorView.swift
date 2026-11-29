//
//  PlaygroundStackEditorView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// The inside of one nested stack: its preview, its children, and the parts you
/// can add to it — including further stacks.
struct PlaygroundStackEditorView: View {
    @ObservedObject var store: PlaygroundStore
    let stackID: UUID

    @State private var selectedPartID: UUID?

    private var stack: PlaygroundPart? {
        store.part(id: stackID)
    }

    private var cardBackground: Color {
        Color(uiColor: .secondarySystemGroupedBackground)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                if let stack {
                    previewCard(stack)
                    PlaygroundAddBar(store: store, stackID: stackID) { id in
                        withAnimation(.snappy) { selectedPartID = id }
                    }
                    contentsSection(stack)

                    if let selectedPartID {
                        PlaygroundPartInspector(store: store, partID: selectedPartID) {
                            withAnimation(.snappy) { self.selectedPartID = nil }
                        }
                        .transition(.opacity.combined(with: .move(edge: .bottom)))
                    }

                    if stack.kind != .zStack {
                        PlaygroundSliderRow(
                            title: "Spacing",
                            value: store.spacingBinding(for: stackID),
                            range: 0...40
                        )
                        .padding(16)
                        .background(cardBackground, in: .rect(cornerRadius: 20))
                    }
                } else {
                    ContentUnavailableView(
                        "Stack removed",
                        systemImage: "square.dashed",
                        description: Text("Go back and add another stack.")
                    )
                    .padding(.top, 40)
                }
            }
            .padding(20)
            .padding(.bottom, 24)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle(stack?.kind.title ?? "Stack")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func previewCard(_ stack: PlaygroundPart) -> some View {
        ZStack {
            CanvasBackground()

            PlaygroundPreview(
                document: PlaygroundDocument(root: stack, cornerRadius: store.document.cornerRadius)
            )
            .padding(18)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 168)
        .clipShape(.rect(cornerRadius: 22))
        .overlay {
            RoundedRectangle(cornerRadius: 22)
                .strokeBorder(Color.primary.opacity(0.07), lineWidth: 1)
        }
        .animation(.snappy, value: store.document)
    }

    private func contentsSection(_ stack: PlaygroundPart) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Inside this stack")
                    .font(.title3.weight(.bold))

                Spacer()

                PlaygroundKindPicker(store: store, stackID: stack.id)
            }

            PlaygroundStackList(
                store: store,
                stackID: stack.id,
                selectedID: selectedPartID,
                onEdit: { part in
                    withAnimation(.snappy) { selectedPartID = part.id }
                }
            )
        }
    }
}

#Preview {
    NavigationStack {
        PlaygroundStackEditorView(store: PlaygroundStore(), stackID: UUID())
            .previewStores()
    }
}
