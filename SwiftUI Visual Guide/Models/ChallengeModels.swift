//
//  ChallengeModels.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct ChallengeAnswer: Identifiable {
    let id = UUID()
    let code: String
    let isCorrect: Bool
    let note: String
}

struct ChallengeQuestion: Identifiable {
    let id = UUID()
    let prompt: String
    let preview: () -> AnyView
    let answers: [ChallengeAnswer]

    var correctIndex: Int {
        answers.firstIndex { $0.isCorrect } ?? 0
    }
}
