//
//  AppRouter.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// Moves between the tabs from anywhere in the app. The playground is a tab of
/// its own, so opening a snippet there means replacing its document and taking
/// the reader to it.
final class AppRouter: ObservableObject {
    static let shared = AppRouter()

    static let learnTab = 0
    static let modifiersTab = 1
    static let playgroundTab = 2
    static let cheatSheetTab = 3

    @Published var tab: Int = AppRouter.learnTab

    /// A document waiting to replace the playground's own.
    @Published var pendingPlayground: PlaygroundDocument?

    func openInPlayground(_ document: PlaygroundDocument) {
        pendingPlayground = document
        tab = AppRouter.playgroundTab
    }
}
