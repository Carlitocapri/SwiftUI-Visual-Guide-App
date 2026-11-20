//
//  ContentView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct ContentView: View {
    @AppStorage("tour.seen") private var tourSeen = false

    var body: some View {
        ZStack {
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

            if !tourSeen {
                WelcomeTour {
                    withAnimation(.snappy) { tourSeen = true }
                }
                .transition(.opacity)
                .zIndex(1)
            }
        }
        .animation(.snappy, value: tourSeen)
    }
}

#Preview {
    ContentView()
        .environmentObject(ProgressStore())
}
