//
//  ExampleScreenViews.swift
//  SwiftUI Visual Guide
//

import SwiftUI

// MARK: - Profile

struct ExampleProfileScreen: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(Theme.accent.opacity(0.18))
                    Image(systemName: "person.fill")
                        .font(.system(size: 28))
                        .foregroundStyle(Theme.accent)
                }
                .frame(width: 64, height: 64)

                VStack(alignment: .leading, spacing: 2) {
                    Text("Taylor Kim")
                        .font(.title3.weight(.bold))
                    Text("San Francisco, CA")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }

            Text("Designing calm, useful things.")
                .font(.subheadline)

            HStack(spacing: 0) {
                stat("124", "Posts")
                statDivider
                stat("2.8K", "Followers")
                statDivider
                stat("391", "Following")
            }

            Button { } label: {
                Text("Follow")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(Theme.accent, in: .capsule)
            }
            .buttonStyle(.plain)
        }
        .padding(16)
        .frame(width: 330, height: 244, alignment: .top)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 20))
    }

    private func stat(_ value: String, _ label: String) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.headline)
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }

    private var statDivider: some View {
        Rectangle()
            .fill(Color.primary.opacity(0.08))
            .frame(width: 1, height: 30)
    }
}

// MARK: - Settings

struct ExampleSettingsScreen: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Settings")
                .font(.title3.weight(.bold))

            VStack(spacing: 0) {
                row("bell.fill", "Notifications") {
                    switchControl(isOn: true)
                }
                rule
                row("moon.fill", "Dark Mode") {
                    switchControl(isOn: false)
                }
                rule
                row("wifi", "Wi-Fi Only") {
                    switchControl(isOn: true)
                }
                rule
                row("gearshape.fill", "Appearance") {
                    HStack(spacing: 4) {
                        Text("System")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Image(systemName: "chevron.right")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.tertiary)
                    }
                }
            }
            .background(Color(uiColor: .systemBackground), in: .rect(cornerRadius: 14))
        }
        .padding(16)
        .frame(width: 330, height: 250, alignment: .top)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 20))
    }

    private func row<Trailing: View>(
        _ symbol: String,
        _ title: String,
        @ViewBuilder trailing: () -> Trailing
    ) -> some View {
        HStack(spacing: 10) {
            Image(systemName: symbol)
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(Theme.accent)
                .frame(width: 28, height: 28)
                .background(Theme.accent.opacity(0.12), in: .rect(cornerRadius: 8))

            Text(title)
                .font(.subheadline)

            Spacer(minLength: 8)

            trailing()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 9)
    }

    private var rule: some View {
        Rectangle()
            .fill(Color.primary.opacity(0.06))
            .frame(height: 1)
            .padding(.leading, 50)
    }

    private func switchControl(isOn: Bool) -> some View {
        Toggle("", isOn: .constant(isOn))
            .labelsHidden()
            .tint(Theme.accent)
            .allowsHitTesting(false)
    }
}

// MARK: - Feed card

struct ExampleFeedScreen: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ExampleMountainScene()
                .frame(height: 116)
                .clipShape(.rect(cornerRadius: 14))

            Text("A quieter morning")
                .font(.headline)

            Text("Some places just feel different. Grateful for moments like this.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            Divider()

            HStack(spacing: 6) {
                Image(systemName: "heart.fill")
                    .foregroundStyle(.pink)
                Text("248")
                    .font(.subheadline)
                Spacer(minLength: 0)
                Text("2 days ago")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(14)
        .frame(width: 330, height: 288, alignment: .top)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 20))
    }
}

/// A drawn stand-in for a photograph: flat sky, mountains and water.
struct ExampleMountainScene: View {
    var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .bottom) {
                Color(red: 0.82, green: 0.80, blue: 0.94)

                ExampleMountainShape()
                    .fill(Color(red: 0.58, green: 0.57, blue: 0.77))
                    .frame(height: proxy.size.height * 0.70)

                Rectangle()
                    .fill(Color(red: 0.70, green: 0.69, blue: 0.87))
                    .frame(height: proxy.size.height * 0.24)
            }
        }
    }
}

struct ExampleMountainShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.width * 0.30, y: rect.minY + rect.height * 0.24))
        path.addLine(to: CGPoint(x: rect.width * 0.48, y: rect.height * 0.62))
        path.addLine(to: CGPoint(x: rect.width * 0.66, y: rect.height * 0.34))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}


#Preview("Example screens") {
    ScrollView {
        VStack(spacing: 24) {
            ExampleProfileScreen()
            ExampleSettingsScreen()
            ExampleFeedScreen()
            ExampleMountainScene()
        }
        .padding(20)
    }
    .previewStores()
}
