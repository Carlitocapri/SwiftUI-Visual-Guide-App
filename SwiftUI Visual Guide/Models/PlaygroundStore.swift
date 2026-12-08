//
//  PlaygroundStore.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// A named playground document the reader kept.
struct PlaygroundSetup: Identifiable, Codable, Equatable {
    var id = UUID()
    var name: String
    var document: PlaygroundDocument
    var savedAt: Date

    var partCount: Int { document.root.children.count }
}

/// Owns the playground document and edits it anywhere in the tree.
final class PlaygroundStore: ObservableObject {
    @Published var document: PlaygroundDocument {
        didSet { PlaygroundDocument.save(document) }
    }

    /// The setups the reader has kept, newest first.
    @Published private(set) var setups: [PlaygroundSetup] = []

    private let setupsKey = "playground.setups"

    init(document: PlaygroundDocument = PlaygroundDocument.load()) {
        self.document = document

        if let data = UserDefaults.standard.data(forKey: setupsKey),
           let saved = try? JSONDecoder().decode([PlaygroundSetup].self, from: data) {
            setups = saved
        }
    }

    // MARK: - Reading

    func part(id: UUID) -> PlaygroundPart? {
        PlaygroundStore.find(id, in: document.root)
    }

    private static func find(_ id: UUID, in part: PlaygroundPart) -> PlaygroundPart? {
        if part.id == id { return part }
        for child in part.children {
            if let found = find(id, in: child) { return found }
        }
        return nil
    }

    /// Where this part sits among its siblings, for the move controls.
    func position(of id: UUID) -> (index: Int, count: Int)? {
        PlaygroundStore.position(of: id, in: document.root)
    }

    private static func position(of id: UUID, in part: PlaygroundPart) -> (index: Int, count: Int)? {
        if let index = part.children.firstIndex(where: { $0.id == id }) {
            return (index, part.children.count)
        }
        for child in part.children {
            if let found = position(of: id, in: child) { return found }
        }
        return nil
    }

    // MARK: - Editing

    func update(id: UUID, _ transform: (inout PlaygroundPart) -> Void) {
        var root = document.root
        guard PlaygroundStore.mutate(id: id, in: &root, transform) else { return }
        record()
        document.root = root
    }

    @discardableResult
    private static func mutate(
        id: UUID,
        in part: inout PlaygroundPart,
        _ transform: (inout PlaygroundPart) -> Void
    ) -> Bool {
        if part.id == id {
            transform(&part)
            return true
        }
        for index in part.children.indices {
            if mutate(id: id, in: &part.children[index], transform) { return true }
        }
        return false
    }

    @discardableResult
    func addPart(_ kind: PlaygroundPartKind, to stackID: UUID) -> UUID? {
        var newID: UUID?

        update(id: stackID) { stack in
            guard stack.isStack else { return }

            var part = PlaygroundPart(kind: kind, tint: PlaygroundTint.tint(after: stack.children.count))
            if kind.isStack {
                part.spacing = 10
            }
            if kind.isShape {
                part.size = 60
            }
            if kind == .gradient {
                part.size = 90
            }
            if kind == .photo {
                part.size = 90
                part.symbol = "photo"
                part.cornerRadius = 16
            }

            stack.children.append(part)
            newID = part.id
        }

        return newID
    }

    /// Adds a coded creation as one part of the stack.
    func addCreation(_ part: PlaygroundPart, to stackID: UUID) {
        update(id: stackID) { stack in
            guard stack.isStack else { return }
            stack.children.append(part)
        }
    }

    /// Copies a part — and everything inside it — and puts the copy right
    /// after it, with fresh identities so both can be edited apart.
    func duplicate(_ id: UUID) {
        guard id != document.root.id else { return }

        var root = document.root
        guard PlaygroundStore.duplicate(id, in: &root) else { return }

        record()
        document.root = root
    }

    private static func duplicate(_ id: UUID, in part: inout PlaygroundPart) -> Bool {
        if let index = part.children.firstIndex(where: { $0.id == id }) {
            var copy = part.children[index].freshCopy()
            copy.offsetX += 12
            copy.offsetY += 12
            part.children.insert(copy, at: index + 1)
            return true
        }

        for index in part.children.indices {
            if duplicate(id, in: &part.children[index]) { return true }
        }

        return false
    }

    func remove(_ id: UUID) {
        guard id != document.root.id else { return }
        var root = document.root
        guard PlaygroundStore.remove(id, in: &root) else { return }
        record()
        document.root = root
    }

    @discardableResult
    private static func remove(_ id: UUID, in part: inout PlaygroundPart) -> Bool {
        if let index = part.children.firstIndex(where: { $0.id == id }) {
            part.children.remove(at: index)
            return true
        }
        for index in part.children.indices {
            if remove(id, in: &part.children[index]) { return true }
        }
        return false
    }

    func move(_ id: UUID, by offset: Int) {
        var root = document.root
        guard PlaygroundStore.move(id, by: offset, in: &root) else { return }
        record()
        document.root = root
    }

    @discardableResult
    private static func move(_ id: UUID, by offset: Int, in part: inout PlaygroundPart) -> Bool {
        if let index = part.children.firstIndex(where: { $0.id == id }) {
            let target = index + offset
            guard part.children.indices.contains(target) else { return false }
            let moved = part.children.remove(at: index)
            part.children.insert(moved, at: target)
            return true
        }
        for index in part.children.indices {
            if move(id, by: offset, in: &part.children[index]) { return true }
        }
        return false
    }

    /// Reorders siblings by dropping one row onto another.
    func move(_ draggedID: UUID, before targetID: UUID) {
        var root = document.root
        guard PlaygroundStore.moveBefore(draggedID, targetID, in: &root) else { return }
        record()
        document.root = root
    }

    @discardableResult
    private static func moveBefore(_ draggedID: UUID, _ targetID: UUID, in part: inout PlaygroundPart) -> Bool {
        if let from = part.children.firstIndex(where: { $0.id == draggedID }),
           let to = part.children.firstIndex(where: { $0.id == targetID }),
           from != to {
            let moved = part.children.remove(at: from)
            let destination = from < to ? to - 1 : to
            part.children.insert(moved, at: destination)
            return true
        }
        for index in part.children.indices {
            if moveBefore(draggedID, targetID, in: &part.children[index]) { return true }
        }
        return false
    }

    func reset() {
        undoStack.removeAll()
        redoStack.removeAll()
        lastRecordDate = nil
        document = .starter
    }

    /// Replaces the whole document, used by the build-along recipes.
    func replace(with document: PlaygroundDocument) {
        guard document != self.document else { return }
        record()
        self.document = document
    }

    // MARK: - History

    @Published private(set) var undoStack: [PlaygroundDocument] = []
    @Published private(set) var redoStack: [PlaygroundDocument] = []

    var canUndo: Bool { !undoStack.isEmpty }
    var canRedo: Bool { !redoStack.isEmpty }

    private let historyLimit = 20
    private let coalesceWindow: TimeInterval = 0.4
    private var lastRecordDate: Date?

    /// Keeps the document from before an edit. A burst of changes — a slider
    /// being dragged, say — collapses into one step so it can be undone at once.
    private func record() {
        let now = Date()

        if let last = lastRecordDate,
           now.timeIntervalSince(last) < coalesceWindow,
           !undoStack.isEmpty {
            redoStack.removeAll()
            lastRecordDate = now
            return
        }

        undoStack.append(document)
        if undoStack.count > historyLimit {
            undoStack.removeFirst()
        }
        redoStack.removeAll()
        lastRecordDate = now
    }

    func undo() {
        guard let previous = undoStack.popLast() else { return }
        redoStack.append(document)
        if redoStack.count > historyLimit {
            redoStack.removeFirst()
        }
        lastRecordDate = nil
        document = previous
    }

    func redo() {
        guard let next = redoStack.popLast() else { return }
        undoStack.append(document)
        if undoStack.count > historyLimit {
            undoStack.removeFirst()
        }
        lastRecordDate = nil
        document = next
    }

    // MARK: - Setups

    func saveCurrentSetup(named name: String) {
        let setup = PlaygroundSetup(name: name, document: document, savedAt: Date())
        setups.insert(setup, at: 0)
        persistSetups()
    }

    func removeSetup(_ id: UUID) {
        setups.removeAll { $0.id == id }
        persistSetups()
    }

    /// Loads a saved setup into the playground.
    func openSetup(_ id: UUID) {
        guard let setup = setups.first(where: { $0.id == id }) else { return }
        replace(with: setup.document)
    }

    private func persistSetups() {
        guard let data = try? JSONEncoder().encode(setups) else { return }
        UserDefaults.standard.set(data, forKey: setupsKey)
    }

    // MARK: - Bindings

    func spacingBinding(for id: UUID) -> Binding<Double> {
        Binding(
            get: { self.part(id: id)?.spacing ?? 10 },
            set: { newValue in self.update(id: id) { $0.spacing = newValue } }
        )
    }

    func kindBinding(for id: UUID) -> Binding<PlaygroundPartKind> {
        Binding(
            get: { self.part(id: id)?.kind ?? .hStack },
            set: { newValue in
                guard newValue.isStack else { return }
                self.update(id: id) { $0.kind = newValue }
            }
        )
    }

    var cornerRadiusBinding: Binding<Double> {
        Binding(
            get: { self.document.cornerRadius },
            set: { newValue in
                guard self.document.cornerRadius != newValue else { return }
                self.record()
                self.document.cornerRadius = newValue
            }
        )
    }
}
