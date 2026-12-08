//
//  AppearanceMode.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// The app's appearance, set from the sun and moon button on the Learn screen.
enum AppearanceMode: String, CaseIterable, RawRepresentable {
    case system
    case light
    case dark

    /// The scheme to force, or nil to follow the system.
    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }

    var title: String {
        switch self {
        case .system: return "System"
        case .light: return "Light"
        case .dark: return "Dark"
        }
    }
}
