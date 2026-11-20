//
//  SessionSettings.swift
//  SwiftUI Visual Guide
//

import Foundation
import Combine

/// Settings that live for this run of the app only — they are deliberately not
/// written to disk, so they last for the session and reset on the next launch.
final class SessionSettings: ObservableObject {
    /// When on, lesson previews show the example in light and dark at once.
    @Published var comparesAppearance = false
}
