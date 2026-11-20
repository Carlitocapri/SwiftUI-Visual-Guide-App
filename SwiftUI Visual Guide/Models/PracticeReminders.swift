//
//  PracticeReminders.swift
//  SwiftUI Visual Guide
//

import Foundation
import UserNotifications

/// When the daily nudge should arrive.
enum ReminderChoice: String, CaseIterable, Identifiable {
    case off
    case morning
    case evening

    var id: String { rawValue }

    var title: String {
        switch self {
        case .off: return "No reminder"
        case .morning: return "8:00 am"
        case .evening: return "7:00 pm"
        }
    }

    var hour: Int? {
        switch self {
        case .off: return nil
        case .morning: return 8
        case .evening: return 19
        }
    }
}

/// Schedules or clears the one repeating local reminder that names the daily goal.
enum PracticeReminders {
    static let identifier = "daily.practice.reminder"

    /// Returns whether a reminder is now scheduled.
    @discardableResult
    static func apply(_ choice: ReminderChoice, goal: Int) async -> Bool {
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: [identifier])

        guard let hour = choice.hour else { return false }

        let granted = (try? await center.requestAuthorization(options: [.alert, .sound])) ?? false
        guard granted else { return false }

        let content = UNMutableNotificationContent()
        content.title = "Time to practise"
        content.body = choice == .morning
            ? "Your goal is \(goal) lesson\(goal == 1 ? "" : "s") today — start with one."
            : "\(goal) lesson\(goal == 1 ? "" : "s") to go — a few minutes now keeps the streak alive."
        content.sound = .default

        var components = DateComponents()
        components.hour = hour
        components.minute = 0

        let request = UNNotificationRequest(
            identifier: identifier,
            content: content,
            trigger: UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
        )

        try? await center.add(request)
        return true
    }

    static func clear() {
        UNUserNotificationCenter.current()
            .removePendingNotificationRequests(withIdentifiers: [identifier])
    }
}
