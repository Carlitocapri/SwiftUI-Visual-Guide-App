//
//  Haptics.swift
//  SwiftUI Visual Guide
//
//  The app's taps and thuds, in one place, so Settings can turn them off.
//

import UIKit

enum Haptics {
    /// Off only when the reader turned haptic feedback off in Settings.
    private static var isEnabled: Bool {
        UserDefaults.standard.object(forKey: "settings.haptics") as? Bool ?? true
    }

    /// The success or error thud used when an answer is checked.
    static func notify(success: Bool) {
        guard isEnabled else { return }
        UINotificationFeedbackGenerator().notificationOccurred(success ? .success : .error)
    }

    /// The lighter tap used for a bookmarked lesson or a built recipe.
    static func success() {
        guard isEnabled else { return }
        UINotificationFeedbackGenerator().notificationOccurred(.success)
    }
}
