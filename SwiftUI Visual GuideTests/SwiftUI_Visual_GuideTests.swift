//
//  SwiftUI_Visual_GuideTests.swift
//  SwiftUI Visual GuideTests
//

import Testing
import Foundation
@testable import SwiftUI_Visual_Guide

struct PlaygroundStoreTests {

    private func emptyStore() -> PlaygroundStore {
        PlaygroundStore(
            document: PlaygroundDocument(root: PlaygroundPart(kind: .vStack), cornerRadius: 18)
        )
    }

    @Test func undoRestoresThePreviousDocument() {
        let store = emptyStore()
        let original = store.document

        store.addPart(.circle, to: store.document.root.id)
        #expect(store.document.root.children.count == 1)
        #expect(store.canUndo)

        store.undo()
        #expect(store.document == original)
        #expect(store.canRedo)

        store.redo()
        #expect(store.document.root.children.count == 1)
    }

    @Test func removingANestedPartLeavesTheParentAlone() {
        let store = emptyStore()
        let rootID = store.document.root.id

        #expect(store.addPart(.hStack, to: rootID) != nil)
        let stackID = store.document.root.children[0].id

        #expect(store.addPart(.circle, to: stackID) != nil)
        #expect(store.document.root.children[0].children.count == 1)

        let circleID = store.document.root.children[0].children[0].id
        store.remove(circleID)

        #expect(store.document.root.children[0].children.isEmpty)
        #expect(store.document.root.children.count == 1)
    }

    @Test func resetClearsTheHistory() {
        let store = emptyStore()

        store.addPart(.circle, to: store.document.root.id)
        #expect(store.canUndo)

        store.reset()
        #expect(!store.canUndo)
        #expect(!store.canRedo)
    }
}

struct CodeLabParserTests {

    @Test func readsAStackWithModifiers() throws {
        let source = """
        VStack(spacing: 8) {
            Text("Hi") .font(.headline)
            Circle().fill(.pink)
        }
        """

        let result = CodeLabParser.parse(source)
        #expect(result.error == nil)

        let root = try #require(result.document?.root)
        #expect(root.children.count == 2)
        #expect(root.children.first?.text == "Hi")
        #expect(root.children.last?.kind == .circle)
        #expect(root.children.last?.tint == .pink)
    }

    @Test func forEachRepeatsItsContents() throws {
        let result = CodeLabParser.parse("ForEach(0..<3) { Circle() }")
        #expect(result.error == nil)

        let root = try #require(result.document?.root)
        #expect(root.children.count == 3)

        let ids = Set(root.children.map(\.id))
        #expect(ids.count == 3)
    }

    @Test func reportsAnUnknownView() {
        let result = CodeLabParser.parse("Spaceship()")

        #expect(result.document == nil)
        #expect(result.error != nil)
    }
}

struct PracticeRunTests {

    @Test func aDrillOnlyUsesTheGivenChapter() {
        let chapter = Curriculum.chapters[0]
        let questions = MixedRun.drill(chapterIDs: [chapter.id], count: 5)

        #expect(!questions.isEmpty)
        #expect(questions.count <= 5)
        #expect(questions.allSatisfy { $0.chapter.id == chapter.id })
    }
}

struct ProgressStoreTests {

    @Test func theGoalCountsOnlyOnceEnoughLessonsAreDone() {
        let store = ProgressStore()
        store.reset()
        store.setDailyGoal(3)

        let lessons = Curriculum.allLessons.prefix(2)
        for lesson in lessons {
            store.toggle(lesson.id)
        }
        #expect(store.todayCount == 2)
        #expect(!store.metGoal(on: Date()))

        if let third = Curriculum.allLessons.dropFirst(2).first {
            store.toggle(third.id)
        }
        #expect(store.todayCount == 3)
        #expect(store.metGoal(on: Date()))
    }
}
