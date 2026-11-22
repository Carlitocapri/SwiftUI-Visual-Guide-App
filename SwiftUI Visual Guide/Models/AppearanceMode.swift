//
//  AppearanceMode.swift
//  SwiftUI Visual Guide
//

import Foundation

/// The app's appearance, set from the sun and moon button on the Learn screen.
enum AppearanceMode: String, CaseIterable, RawRepresentable {
    case system
    case light
    case dark

    var title: String {
        switch self {
        case .system: return "System"
        case .light: return "Light"
        case .dark: return "Dark"
        }
    }
}
