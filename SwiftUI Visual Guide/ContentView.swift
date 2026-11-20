//
//  ContentView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Learn", systemImage: "book.pages")
                }

            ModifiersView()
                .tabItem {
                    Label("Modifiers", systemImage: "wand.and.rays")
                }

            PlaygroundView()
                .tabItem {
                    Label("Playground", systemImage: "square.stack.3d.up")
                }

            GlossaryView()
                .tabItem {
                    Label("Cheat sheet", systemImage: "text.book.closed")
                }
        }
        .tint(Theme.accent)
    }
}

#Preview {
    ContentView()
        .environmentObject(ProgressStore())
}
