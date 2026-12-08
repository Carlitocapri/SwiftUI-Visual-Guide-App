//
//  PlaygroundStackList.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// One entry in the add-a-part row.
struct PlaygroundChip: Identifiable {
    let id: String
    let title: String
    let kind: PlaygroundPartKind

    static let all: [PlaygroundChip] = [
        PlaygroundChip(id: "text", title: "Text", kind: .text),
        PlaygroundChip(id: "image", title: "Image", kind: .image),
        PlaygroundChip(id: "shape", title: "Shape", kind: .roundedRectangle),
        PlaygroundChip(id: "circle", title: "Circle", kind: .circle),
        PlaygroundChip(id: "ellipse", title: "Ellipse", kind: .ellipse),
        PlaygroundChip(id: "rectangle", title: "Rect", kind: .rectangle),
        PlaygroundChip(id: "capsule", title: "Capsule", kind: .capsule),
        PlaygroundChip(id: "gradient", title: "Gradient", kind: .gradient),
        PlaygroundChip(id: "photo", title: "Photo", kind: .photo),
        PlaygroundChip(id: "hstack", title: "HStack", kind: .hStack),
        PlaygroundChip(id: "vstack", title: "VStack", kind: .vStack),
        PlaygroundChip(id: "zstack", title: "ZStack", kind: .zStack),
        PlaygroundChip(id: "spacer", title: "Spacer", kind: .spacer)
    ]
}

/// The scrolling chips that add a part — or a nested stack — to one stack.
struct PlaygroundAddBar: View {
    @ObservedObject var store: PlaygroundStore
    let stackID: UUID
    var onAdded: ((UUID) -> Void)? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Add a part")
                .font(.title3.weight(.bold))

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(PlaygroundChip.all) { chip in
                        Button {
                            withAnimation(.snappy) {
                                if let id = store.addPart(chip.kind, to: stackID) {
                                    onAdded?(id)
                                }
                            }
                        } label: {
                            HStack(spacing: 5) {
                                Image(systemName: "plus")
                                    .font(.footnote.weight(.bold))

                                Text(chip.title)
                                    .font(.subheadline.weight(.medium))
                            }
                            .foregroundStyle(Theme.accent)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 9)
                            .background(Theme.accent.opacity(0.10), in: .capsule)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("Add \(chip.title)")
                    }
                }
                .padding(.vertical, 2)
            }
        }
    }
}

/// The rows inside one stack, or a hint when it is still empty.
struct PlaygroundStackList: View {
    @ObservedObject var store: PlaygroundStore
    let stackID: UUID
    var selectedID: UUID? = nil
    var onEdit: ((PlaygroundPart) -> Void)? = nil

    private var children: [PlaygroundPart] {
        store.part(id: stackID)?.children ?? []
    }

    var body: some View {
        Group {
            if children.isEmpty {
                emptyCard
            } else {
                VStack(spacing: 0) {
                    ForEach(children) { child in
                        PlaygroundPartRow(
                            store: store,
                            part: child,
                            isSelected: child.id == selectedID,
                            onEdit: onEdit
                        )
                    }
                }
                .background(
                    Color(uiColor: .secondarySystemGroupedBackground),
                    in: .rect(cornerRadius: 20)
                )
            }
        }
    }

    private var emptyCard: some View {
        HStack(spacing: 12) {
            Image(systemName: "square.dashed")
                .font(.system(size: 20))
                .foregroundStyle(.secondary)
                .frame(width: 34, height: 34)
                .background(Color.primary.opacity(0.05), in: .rect(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 2) {
                Text("Nothing in this stack yet")
                    .font(.subheadline.weight(.semibold))
                Text("Add a part above and it appears in the preview.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding(14)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 20))
    }
}

/// One row: drag to reorder, tap a stack to go inside it, chevron for the rest.
struct PlaygroundPartRow: View {
    @ObservedObject var store: PlaygroundStore
    let part: PlaygroundPart
    var isSelected: Bool = false
    var onEdit: ((PlaygroundPart) -> Void)? = nil

    var body: some View {
        HStack(spacing: 12) {
            if part.isStack {
                NavigationLink {
                    PlaygroundStackEditorView(store: store, stackID: part.id)
                } label: {
                    content
                }
                .buttonStyle(.plain)
            } else if let onEdit {
                Button {
                    onEdit(part)
                } label: {
                    content
                }
                .buttonStyle(.plain)
            } else {
                content
            }

            menu
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(isSelected ? Theme.accent.opacity(0.07) : Color.clear)
        .contentShape(Rectangle())
        .draggable(part.id.uuidString)
        .dropDestination(for: String.self) { items, _ in
            guard let raw = items.first,
                  let draggedID = UUID(uuidString: raw),
                  draggedID != part.id else { return false }
            store.move(draggedID, before: part.id)
            return true
        }
    }

    private var content: some View {
        HStack(spacing: 12) {
            gripHandle
            PlaygroundSwatch(part: part)

            VStack(alignment: .leading, spacing: 1) {
                Text(part.name)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .lineLimit(1)

                if part.isStack {
                    Text(stackSubtitle)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }

            Spacer(minLength: 8)

            if part.isStack {
                Image(systemName: "arrow.turn.down.right")
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(.tertiary)
            }
        }
        .contentShape(Rectangle())
    }

    private var stackSubtitle: String {
        let count = part.children.count
        if count == 0 {
            return "Empty — tap to fill"
        }
        return "\(count) \(count == 1 ? "part" : "parts")"
    }

    private var gripHandle: some View {
        VStack(spacing: 3) {
            ForEach(0..<3, id: \.self) { _ in
                HStack(spacing: 3) {
                    Circle().fill(Color.primary.opacity(0.18)).frame(width: 3.5, height: 3.5)
                    Circle().fill(Color.primary.opacity(0.18)).frame(width: 3.5, height: 3.5)
                }
            }
        }
        .frame(width: 12)
    }

    private var menu: some View {
        Menu {
            if let onEdit {
                Button {
                    onEdit(part)
                } label: {
                    Label("Edit", systemImage: "slider.horizontal.3")
                }

                Divider()
            }

            Button {
                store.move(part.id, by: -1)
            } label: {
                Label("Move up", systemImage: "arrow.up")
            }
            .disabled(isFirst)

            Button {
                store.move(part.id, by: 1)
            } label: {
                Label("Move down", systemImage: "arrow.down")
            }
            .disabled(isLast)

            Button {
                store.duplicate(part.id)
            } label: {
                Label("Duplicate", systemImage: "plus.square.on.square")
            }

            Divider()

            Button(role: .destructive) {
                store.remove(part.id)
            } label: {
                Label("Remove", systemImage: "trash")
            }
        } label: {
            Image(systemName: "chevron.right")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.tertiary)
                .frame(width: 28, height: 36)
                .contentShape(Rectangle())
        }
    }

    private var isFirst: Bool {
        store.position(of: part.id)?.index == 0
    }

    private var isLast: Bool {
        guard let position = store.position(of: part.id) else { return false }
        return position.index == position.count - 1
    }
}

/// The little picture of a part beside its name.
struct PlaygroundSwatch: View {
    let part: PlaygroundPart

    var body: some View {
        switch part.kind {
        case .roundedRectangle:
            RoundedRectangle(cornerRadius: 6)
                .fill(part.tint.color)
                .frame(width: 24, height: 24)

        case .circle:
            Circle()
                .fill(part.tint.color)
                .frame(width: 24, height: 24)

        case .ellipse:
            Ellipse()
                .fill(part.tint.color)
                .frame(width: 26, height: 16)

        case .rectangle:
            Rectangle()
                .fill(part.tint.color)
                .frame(width: 24, height: 24)

        case .capsule:
            Capsule()
                .fill(part.tint.color)
                .frame(width: 26, height: 14)

        case .gradient:
            RoundedRectangle(cornerRadius: 6)
                .fill(
                    LinearGradient(
                        colors: [part.tint.color, part.gradientEnd.color],
                        startPoint: part.gradientStart,
                        endPoint: part.gradientEndPoint
                    )
                )
                .frame(width: 24, height: 24)

        case .photo:
            Image(systemName: part.symbol)
                .font(.system(size: 13))
                .foregroundStyle(part.tint.color)
                .frame(width: 26, height: 24)
                .background(part.tint.color.opacity(0.15), in: .rect(cornerRadius: 6))

        case .text:
            Text("Aa")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.primary)
                .frame(width: 24)

        case .image:
            Image(systemName: part.symbol)
                .font(.system(size: 17))
                .foregroundStyle(part.tint.color)
                .frame(width: 24)

        case .spacer:
            Image(systemName: "arrow.left.and.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(.secondary)
                .frame(width: 24)

        case .hStack, .vStack, .zStack:
            Image(systemName: stackSymbol)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(Theme.accent)
                .frame(width: 24, height: 24)
                .background(Theme.accent.opacity(0.12), in: .rect(cornerRadius: 6))

        case .drawing:
            Image(systemName: "scribble")
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(part.tint.color)
                .frame(width: 24)
        }
    }

    private var stackSymbol: String {
        switch part.kind {
        case .hStack: return "rectangle.split.3x1"
        case .vStack: return "rectangle.split.1x2"
        default: return "square.stack.3d.up"
        }
    }
}

/// The label + value + slider row used on the playground screens.
struct PlaygroundSliderRow: View {
    let title: String
    @Binding var value: Double
    let range: ClosedRange<Double>

    var body: some View {
        VStack(spacing: 6) {
            HStack {
                Text(title)
                    .font(.body)

                Spacer()

                Text(Fmt.num(value))
                    .font(.body.monospacedDigit())
                    .foregroundStyle(.secondary)
                    .contentTransition(.numericText())
            }

            Slider(value: $value, in: range, step: 1)
                .tint(Theme.accent)
        }
    }
}

/// Switches one stack between laying its children out horizontally, vertically or on top of each other.
struct PlaygroundKindPicker: View {
    @ObservedObject var store: PlaygroundStore
    let stackID: UUID

    var body: some View {
        Picker("Container", selection: store.kindBinding(for: stackID)) {
            Image(systemName: "rectangle.split.3x1").tag(PlaygroundPartKind.hStack)
            Image(systemName: "rectangle.split.1x2").tag(PlaygroundPartKind.vStack)
            Image(systemName: "square.stack.3d.up").tag(PlaygroundPartKind.zStack)
        }
        .pickerStyle(.segmented)
        .labelsHidden()
        .frame(width: 150)
        .accessibilityLabel("Container type")
    }
}


#Preview("Playground pieces") {
    PlaygroundPiecesPreview()
        .previewStores()
}

private struct PlaygroundPiecesPreview: View {
    @StateObject private var store = PlaygroundStore()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                PlaygroundAddBar(store: store, stackID: store.document.root.id) { _ in }

                PlaygroundStackList(store: store, stackID: store.document.root.id)

                PlaygroundSliderRow(title: "Spacing", value: .constant(12), range: 0...40)

                PlaygroundKindPicker(store: store, stackID: store.document.root.id)

                HStack(spacing: 14) {
                    ForEach(store.document.root.children.prefix(3)) { part in
                        PlaygroundSwatch(part: part)
                    }
                }

                if let part = store.document.root.children.first {
                    PlaygroundPartRow(store: store, part: part)
                }
            }
            .padding(20)
        }
    }
}
