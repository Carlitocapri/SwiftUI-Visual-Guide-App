//
//  SwiftUI_Visual_GuideApp.swift
//  SwiftUI Visual Guide
//

import SwiftUI

@main
struct SwiftUI_Visual_GuideApp: App {
    @StateObject private var progress = ProgressStore()
    @StateObject private var settings = SessionSettings()
    @StateObject private var notes = NotesStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(progress)
                .environmentObject(settings)
                .environmentObject(notes)
                .tint(Theme.accent)
        }
    }
}
