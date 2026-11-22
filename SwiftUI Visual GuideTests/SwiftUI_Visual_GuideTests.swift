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

    @Test func readsAGradientFill() throws {
        let source = "Rectangle().fill(.linearGradient(colors: [.pink, .orange], startPoint: .top, endPoint: .bottom))"
        let result = CodeLabParser.parse(source)
        #expect(result.error == nil)

        let part = try #require(result.document?.root.children.first)
        #expect(part.kind == .gradient)
        #expect(part.tint == .pink)
        #expect(part.gradientEnd == .orange)
    }

    @Test func readsShadowAndBlur() throws {
        let result = CodeLabParser.parse("Circle().shadow(radius: 8).blur(radius: 3)")
        #expect(result.error == nil)

        let part = try #require(result.document?.root.children.first)
        #expect(part.shadowRadius == 8)
        #expect(part.blurRadius == 3)
    }

    @Test func readsThroughAContainer() throws {
        let result = CodeLabParser.parse("ScrollView { Text(\"A\") Text(\"B\") }")
        #expect(result.error == nil)

        let root = try #require(result.document?.root)
        #expect(root.children.count == 2)
    }

    @Test func readsASystemFontSize() throws {
        let result = CodeLabParser.parse("Text(\"Hi\").font(.system(size: 24))")
        #expect(result.error == nil)

        let part = try #require(result.document?.root.children.first)
        #expect(part.fontSize == 24)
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


struct SolutionsTests {

    @Test func aPlainLanguageRequestFindsItsAnswer() {
        let matches = Solutions.match("put text in the background")

        #expect(matches.first?.id == "text-on-background")
    }

    @Test func theFirstMatchIsTheStrongest() {
        let matches = Solutions.match("make a card")

        #expect(matches.first?.id == "card")
    }

    @Test func anEmptyOrUnrelatedQueryFindsNothing() {
        #expect(Solutions.match("   ").isEmpty)
        #expect(Solutions.match("quantum flux capacitor").isEmpty)
    }

    @Test func aVagueRequestGetsNoAnswer() {
        #expect(Solutions.match("how do I change something").isEmpty)
    }

    @Test func theRequestIsMatchedNotJustOneOfItsWords() {
        let matches = Solutions.match("how do I put text over an image")

        #expect(matches.first?.id == "text-over-image")
    }

    @Test func aReaderSpellingIsFoldedIn() {
        let matches = Solutions.match("change the colour of my text")

        #expect(matches.first?.id == "colour")
    }

    @Test func theSuggestedRequestsAllFindAnAnswer() {
        let chips = [
            "put text in the background",
            "make a card",
            "round the corners",
            "animate a shape",
            "show an icon"
        ]

        for chip in chips {
            #expect(!Solutions.match(chip).isEmpty, "\(chip) should find an answer")
        }
    }
}


struct SearchTermsTests {

    @Test func fillerAroundAWordStillFindsIt() {
        #expect(SearchTerms.matches("how do I add a shadow", in: [".shadow"]))
    }

    @Test func aWordThatIsNotThereStopsTheMatch() {
        #expect(!SearchTerms.matches("shadow border", in: [".shadow"]))
    }

    @Test func aQueryOfNothingButFillerFallsBackToThePhrase() {
        #expect(SearchTerms.matches("", in: [".shadow"]))
        #expect(!SearchTerms.matches("add a view", in: [".shadow"]))
    }
}


struct SpeedRoundTests {

    @Test func theSpeedPoolAsksEachQuestionOnce() {
        let pool = MixedRun.speedPool()

        #expect(!pool.isEmpty)

        let ids = pool.map(\.id)
        #expect(Set(ids).count == ids.count)
    }

    @Test func theRecapOnlyCountsRecentRuns() {
        let store = ProgressStore()
        store.reset()

        store.recordSpeedRun(score: 4, outOf: 6)

        #expect(store.runs.count == 1)
        #expect(store.bestSpeedScore == 4)
        #expect(store.runs(since: Date().addingTimeInterval(-60)).count == 1)
    }
}


struct CurriculumTests {

    @Test func everyChapterHasLessonsAndPracticeQuestions() {
        #expect(Curriculum.chapters.count == 8)

        for chapter in Curriculum.chapters {
            #expect(!chapter.lessons.isEmpty, "\(chapter.title) has lessons")
            #expect(!Challenges.questions(for: chapter.id).isEmpty, "\(chapter.title) has questions")
        }
    }
}

struct AchievementTests {

    @Test func learningTheFirstLessonEarnsItsBadge() {
        let store = ProgressStore()
        store.reset()

        guard let lesson = Curriculum.allLessons.first else {
            Issue.record("The curriculum has no lessons")
            return
        }

        store.toggle(lesson.id)

        #expect(store.earnedAchievementCount >= 1)
        #expect(store.earnedDate(for: Achievement.all[0]) != nil)
    }
}


struct DailyTipsTests {

    @Test func everyDayGetsATip() {
        #expect(DailyTips.all.count >= 20)

        let today = DailyTips.tip(for: Date())
        #expect(!today.title.isEmpty)
        #expect(!today.body.isEmpty)
        #expect(!today.code.isEmpty)
    }

    @Test func theTipRotatesWithTheDay() {
        let calendar = Calendar.current
        let start = calendar.startOfDay(for: Date())
        let first = DailyTips.tip(for: start)
        let tomorrow = calendar.date(byAdding: .day, value: 1, to: start) ?? start
        let second = DailyTips.tip(for: tomorrow)

        #expect(first.title != second.title)
    }

    @Test func theDayKeyChangesAtMidnight() {
        let calendar = Calendar.current
        let start = calendar.startOfDay(for: Date())
        let end = calendar.date(byAdding: .hour, value: 23, to: start) ?? start

        #expect(DailyTips.dayKey(for: start) == DailyTips.dayKey(for: end))
    }
}

struct SnippetStoreTests {

    @Test func savingUnderTheSameNameReplacesTheSnippet() {
        let store = SnippetStore()
        let name = "Test snippet \(UUID().uuidString)"

        store.save(name: name, source: "Text(\"One\")")
        store.save(name: name, source: "Text(\"Two\")")

        let matches = store.snippets.filter { $0.name == name }
        #expect(matches.count == 1)
        #expect(matches.first?.source == "Text(\"Two\")")

        if let snippet = matches.first {
            store.remove(snippet.id)
        }
    }

    @Test func theFirstLineIgnoresBlankLinesAndIndentation() {
        let snippet = CodeSnippet(
            name: "Card",
            source: "\n\n    VStack {\n        Text(\"Hi\")\n    }",
            savedAt: Date()
        )

        #expect(snippet.firstLine == "VStack {")
    }
}

struct ReplayRunTests {

    @Test func aReplayIsRecordedAsItsOwnKind() {
        let store = ProgressStore()
        store.reset()

        store.recordReplayRun(score: 2, outOf: 3)

        #expect(store.runs.count == 1)
        #expect(store.runs.first?.kind == "replay")
        #expect(store.runs.first?.title == "Retry")
        #expect(store.bestMixedTotal == 0)
    }
}
