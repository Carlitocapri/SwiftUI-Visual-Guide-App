//
//  PreviewSupport.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// Hands a screen every store the app injects at launch, so any screen can be
/// previewed on its own instead of crashing on a missing environment object.
struct PreviewStores: ViewModifier {
    private let progress = ProgressStore()
    private let settings = SessionSettings()
    private let notes = NotesStore()
    private let playground = PlaygroundStore()

    func body(content: Content) -> some View {
        content
            .environmentObject(progress)
            .environmentObject(settings)
            .environmentObject(notes)
            .environmentObject(playground)
    }
}

extension View {
    /// Gives a preview the same environment the app hands its screens.
    func previewStores() -> some View {
        modifier(PreviewStores())
    }
}
