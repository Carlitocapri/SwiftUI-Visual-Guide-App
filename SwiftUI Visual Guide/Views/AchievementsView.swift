//
//  AchievementsView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// The badges the reader has earned, and the ones still to cross.
struct AchievementsView: View {
    @EnvironmentObject private var progress: ProgressStore

    private var earned: Int { progress.earnedAchievementCount }
    private var total: Int { Achievement.all.count }

    private var fraction: Double {
        total == 0 ? 0 : Double(earned) / Double(total)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Badges")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .tracking(-0.4)

                    Text("\(earned) of \(total) earned")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                heroCard

                LazyVGrid(
                    columns: [
                        GridItem(.flexible(), spacing: 10),
                        GridItem(.flexible(), spacing: 10)
                    ],
                    spacing: 10
                ) {
                    ForEach(Achievement.all) { achievement in
                        tile(achievement)
                    }
                }
            }
            .padding(20)
            .padding(.bottom, 40)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("Achievements")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Hero

    private var heroCard: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Theme.accent.opacity(0.14))
                    .frame(width: 76, height: 76)

                Image(systemName: "rosette")
                    .font(.system(size: 32, weight: .semibold))
                    .foregroundStyle(Theme.accent)
            }

            VStack(alignment: .leading, spacing: 6) {
                HStack(alignment: .firstTextBaseline, spacing: 5) {
                    Text("\(earned)")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .foregroundStyle(.primary)
                        .contentTransition(.numericText())

                    Text("badges earned")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                ProgressBar(value: fraction)
            }

            Spacer(minLength: 0)
        }
        .padding(16)
        .hudSurface(radius: 24, tint: Theme.accent)
        .animation(.snappy, value: fraction)
    }

    // MARK: - Tiles

    private func tile(_ achievement: Achievement) -> some View {
        let date = progress.earnedDate(for: achievement)
        let isEarned = date != nil

        return VStack(alignment: .leading, spacing: 10) {
            ZStack {
                Circle()
                    .strokeBorder(
                        isEarned ? Color.clear : Color.primary.opacity(0.10),
                        lineWidth: 2
                    )
                    .background(
                        Circle().fill(isEarned ? achievement.tint : Color.primary.opacity(0.04))
                    )
                    .frame(width: 54, height: 54)
                    .overlay(alignment: .bottomTrailing) {
                        if isEarned {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: 16))
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(.white, achievement.tint)
                                .offset(x: 2, y: 2)
                        }
                    }

                Image(systemName: achievement.symbol)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(isEarned ? Color.white : Color.secondary.opacity(0.6))
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(achievement.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(isEarned ? Color.primary : Color.secondary)
                    .lineLimit(1)

                Text(achievement.detail)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                if let date {
                    Text(date.formatted(.dateTime.day().month(.abbreviated)))
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(achievement.tint)
                        .padding(.top, 2)
                }
            }

            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, minHeight: 148, alignment: .topLeading)
        .padding(14)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .strokeBorder(
                    isEarned ? achievement.tint.opacity(0.35) : Color.primary.opacity(0.06),
                    lineWidth: 1
                )
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel(
            "\(achievement.title), \(isEarned ? "earned" : "not yet earned"), \(achievement.detail)"
        )
    }
}

#Preview {
    NavigationStack {
        AchievementsView()
            .environmentObject(ProgressStore())
    }
}
