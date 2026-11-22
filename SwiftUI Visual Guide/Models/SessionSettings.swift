//
//  SessionSettings.swift
//  SwiftUI Visual Guide
//

import Foundation
import Combine

/// The reader's choices for the app while they use it. They are written to disk,
/// so the app opens the way it was left.
final class SessionSettings: ObservableObject {
    private let compareKey = "lesson.compareAppearance"

    /// When on, lesson previews show the example in light and dark at once.
    @Published var comparesAppearance: Bool {
        didSet {
            UserDefaults.standard.set(comparesAppearance, forKey: compareKey)
        }
    }

    init() {
        comparesAppearance = UserDefaults.standard.bool(forKey: compareKey)
    }
}
