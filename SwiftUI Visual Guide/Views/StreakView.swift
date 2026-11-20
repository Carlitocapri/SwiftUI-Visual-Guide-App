//
//  StreakView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct StreakView: View {
    @EnvironmentObject private var progress: ProgressStore

    @State private var month = Date()

    private let calendar = Calendar.current

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 6), count: 7)

    private var monthTitle: String {
        month.formatted(.dateTime.month(.wide).year())
    }

    private var canGoForward: Bool {
        guard let next = calendar.date(byAdding: .month, value: 1, to: month) else { return false }
        return next <= Date()
    }

    private var weekdaySymbols: [String] {
        let symbols = calendar.veryShortWeekdaySymbols
        let shift = calendar.firstWeekday - 1

        guard shift > 0, shift < symbols.count else { return symbols }
        return Array(symbols[shift...] + symbols[..<shift])
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("Streak")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundStyle(.primary)

                Text("The days you followed through.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                summaryCard
                calendarCard
                legend

                Text("Every filled circle is a day you kept your promise.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 4)
            }
            .padding(20)
            .padding(.bottom, 40)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Summary

    private var summaryCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .center, spacing: 14) {
                Image(systemName: "flame.fill")
                    .font(.system(size: 28, weight: .semibold))
                    .foregroundStyle(.orange)
                    .frame(width: 56, height: 56)
                    .background(Color.orange.opacity(0.14), in: .rect(cornerRadius: 16))

                VStack(alignment: .leading, spacing: 2) {
                    HStack(alignment: .firstTextBaseline, spacing: 6) {
                        Text("\(progress.currentStreak)")
                            .font(.system(size: 44, weight: .bold, design: .rounded))
                            .foregroundStyle(.primary)
                            .contentTransition(.numericText())

                        Text("day\(progress.currentStreak == 1 ? "" : "s") in a row")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    Text("Best: \(progress.bestStreak) day\(progress.bestStreak == 1 ? "" : "s")")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer(minLength: 0)
            }

            Text("Goal: \(progress.dailyGoal) lesson\(progress.dailyGoal == 1 ? "" : "s") a day")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .hudSurface(radius: 24, tint: .orange)
    }

    // MARK: - Calendar

    private var calendarCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(monthTitle)
                    .font(.headline)

                Spacer()

                Button {
                    shiftMonth(-1)
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(Theme.accent)
                        .frame(width: 34, height: 34)
                        .background(Theme.accent.opacity(0.12), in: .circle)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Previous month")

                Button {
                    shiftMonth(1)
                } label: {
                    Image(systemName: "chevron.right")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(canGoForward ? Theme.accent : Color.secondary.opacity(0.4))
                        .frame(width: 34, height: 34)
                        .background(
                            Theme.accent.opacity(canGoForward ? 0.12 : 0.05),
                            in: .circle
                        )
                }
                .buttonStyle(.plain)
                .disabled(!canGoForward)
                .accessibilityLabel("Next month")
            }

            LazyVGrid(columns: columns, spacing: 6) {
                ForEach(weekdaySymbols, id: \.self) { symbol in
                    Text(symbol)
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity)
                }

                ForEach(Array(cells.enumerated()), id: \.offset) { _, date in
                    dayCell(date)
                }
            }
        }
        .padding(16)
        .hudSurface(radius: 24)
    }

    @ViewBuilder
    private func dayCell(_ date: Date?) -> some View {
        VStack {
            if let date {
                let met = progress.metGoal(on: date)
                let today = calendar.isDateInToday(date)

                ZStack {
                    Circle()
                        .fill(met ? Theme.accent : Color.clear)
                        .frame(width: 30, height: 30)

                    if today {
                        Circle()
                            .strokeBorder(Theme.accent, lineWidth: 2)
                            .frame(width: 30, height: 30)
                    }

                    Text("\(calendar.component(.day, from: date))")
                        .font(.caption.weight(met ? .bold : .regular))
                        .foregroundStyle(met ? .white : .secondary)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 34)
        .accessibilityElement()
        .accessibilityLabel(accessibilityText(date))
    }

    private func accessibilityText(_ date: Date?) -> String {
        guard let date else { return "" }

        let base = date.formatted(.dateTime.month(.wide).day())
        return progress.metGoal(on: date) ? "\(base), goal met" : base
    }

    private var legend: some View {
        HStack(spacing: 16) {
            HStack(spacing: 6) {
                Circle()
                    .fill(Theme.accent)
                    .frame(width: 10, height: 10)

                Text("Goal met")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            HStack(spacing: 6) {
                Circle()
                    .strokeBorder(Color.secondary.opacity(0.4), lineWidth: 1)
                    .frame(width: 10, height: 10)

                Text("No lessons")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer(minLength: 0)
        }
    }

    // MARK: - Calendar maths

    private var cells: [Date?] {
        guard let interval = calendar.dateInterval(of: .month, for: month) else { return [] }

        let first = interval.start
        let weekday = calendar.component(.weekday, from: first)
        let leading = (weekday - calendar.firstWeekday + 7) % 7
        let range = calendar.range(of: .day, in: .month, for: first) ?? 1..<1

        var result: [Date?] = Array(repeating: nil, count: leading)

        for day in range {
            if let date = calendar.date(byAdding: .day, value: day - 1, to: first) {
                result.append(date)
            }
        }

        while result.count % 7 != 0 {
            result.append(nil)
        }

        return result
    }

    private func shiftMonth(_ value: Int) {
        guard let newMonth = calendar.date(byAdding: .month, value: value, to: month) else { return }
        withAnimation(.snappy) { month = newMonth }
    }
}

#Preview {
    NavigationStack {
        StreakView()
            .environmentObject(ProgressStore())
    }
}
