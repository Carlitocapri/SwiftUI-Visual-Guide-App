//
//  ContentView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var progress: ProgressStore

    @AppStorage("tour.seen") private var tourSeen = false
    @AppStorage("tour.enabled") private var tourEnabled = true
    @AppStorage("appearance.mode") private var appearanceRaw = AppearanceMode.system.rawValue

    @StateObject private var router = AppRouter.shared
    @StateObject private var playground = PlaygroundStore()

    private var preferredScheme: ColorScheme? {
        switch AppearanceMode(rawValue: appearanceRaw) {
        case .light: return .light
        case .dark: return .dark
        default: return nil
        }
    }

    var body: some View {
        ZStack {
            TabView(selection: $router.tab) {
                HomeView()
                    .tabItem {
                        Label("Learn", systemImage: "book.pages")
                    }
                    .tag(AppRouter.learnTab)

                ModifiersView()
                    .tabItem {
                        Label("Modifiers", systemImage: "wand.and.rays")
                    }
                    .tag(AppRouter.modifiersTab)

                PlaygroundView()
                    .tabItem {
                        Label("Playground", systemImage: "square.stack.3d.up")
                    }
                    .tag(AppRouter.playgroundTab)

                GlossaryView()
                    .tabItem {
                        Label("Cheat sheet", systemImage: "text.book.closed")
                    }
                    .tag(AppRouter.cheatSheetTab)
            }
            .tint(Theme.accent)
            .environmentObject(playground)

            if !tourSeen && tourEnabled {
                WelcomeTour {
                    withAnimation(.snappy) { tourSeen = true }
                }
                .transition(.opacity)
                .zIndex(1)
            }
        }
        .overlay(alignment: .top) {
            badgeToast
        }
        .onChange(of: router.pendingPlayground) { _, document in
            guard let document else { return }

            withAnimation(.snappy) {
                playground.replace(with: document)
            }
            router.pendingPlayground = nil
        }
        .animation(.snappy, value: tourSeen)
        .preferredColorScheme(preferredScheme)
    }

    @ViewBuilder
    private var badgeToast: some View {
        if let badge = progress.recentAchievement {
            HStack(spacing: 10) {
                Image(systemName: badge.symbol)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(width: 32, height: 32)
                    .background(badge.tint, in: .circle)

                VStack(alignment: .leading, spacing: 1) {
                    Text("Badge earned")
                        .font(.caption2.weight(.bold))
                        .tracking(0.8)
                        .foregroundStyle(.secondary)

                    Text(badge.title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 9)
            .background(.regularMaterial, in: .capsule)
            .overlay { Capsule().strokeBorder(Color.primary.opacity(0.08), lineWidth: 1) }
            .shadow(color: .black.opacity(0.12), radius: 12, y: 6)
            .padding(.top, 8)
            .transition(.move(edge: .top).combined(with: .opacity))
            .task {
                try? await Task.sleep(for: .seconds(2.6))
                withAnimation(.snappy) { progress.clearRecentAchievement() }
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("Badge earned: \(badge.title)")
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(ProgressStore())
}
