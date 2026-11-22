//
//  SettingsView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// One place for the choices that were spread across the app: appearance,
/// the daily goal, reminders, and starting over.
struct SettingsView: View {
    @EnvironmentObject private var progress: ProgressStore

    @AppStorage("appearance.mode") private var appearanceRaw = AppearanceMode.system.rawValue
    @AppStorage("reminder.choice") private var reminderRaw = ReminderChoice.off.rawValue
    @AppStorage("tour.seen") private var tourSeen = false
    @AppStorage("tour.enabled") private var tourEnabled = true
    @AppStorage("settings.haptics") private var hapticsOn = true
    @AppStorage("home.showTip") private var showTip = true
    @AppStorage("home.showDailyChallenge") private var showDailyChallenge = true

    @State private var showingReset = false

    private var appearance: AppearanceMode {
        AppearanceMode(rawValue: appearanceRaw) ?? .system
    }

    private var reminder: ReminderChoice {
        ReminderChoice(rawValue: reminderRaw) ?? .off
    }

    private var version: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }

    var body: some View {
        Form {
            Section {
                Picker("Appearance", selection: $appearanceRaw) {
                    ForEach(AppearanceMode.allCases, id: \.self) { mode in
                        Text(mode.title).tag(mode.rawValue)
                    }
                }
                .pickerStyle(.segmented)
            } header: {
                Text("Appearance")
            } footer: {
                Text("System follows the device. Light or dark pins the app to one.")
            }

            Section {
                Toggle("Show the welcome tour on launch", isOn: $tourEnabled)

                Button {
                    tourSeen = false
                    tourEnabled = true
                } label: {
                    Label("Replay the welcome tour", systemImage: "arrow.counterclockwise")
                }

                Toggle("Haptic feedback", isOn: $hapticsOn)
            } header: {
                Text("Experience")
            } footer: {
                Text("The tour introduces the four tabs. Haptic feedback is the small tap when an answer is checked or something is saved.")
            }

            Section {
                Toggle("Tip of the day", isOn: $showTip)
                Toggle("Daily challenge", isOn: $showDailyChallenge)
            } header: {
                Text("Home")
            } footer: {
                Text("Both cards sit under Today on the Learn screen. Turn one off to keep the screen shorter.")
            }

            Section {
                Picker("Lessons a day", selection: Binding(
                    get: { progress.dailyGoal },
                    set: { progress.setDailyGoal($0) }
                )) {
                    ForEach(ProgressStore.goalChoices, id: \.self) { choice in
                        Text("\(choice)").tag(choice)
                    }
                }
                .pickerStyle(.segmented)

                Picker("Reminder", selection: $reminderRaw) {
                    ForEach(ReminderChoice.allCases) { choice in
                        Text(choice.title).tag(choice.rawValue)
                    }
                }
            } header: {
                Text("Daily goal")
            } footer: {
                Text("A day counts towards the streak once you finish \(progress.dailyGoal) \(progress.dailyGoal == 1 ? "lesson" : "lessons").")
            }

            Section {
                NavigationLink {
                    ProgressStatsView()
                } label: {
                    Label("Progress statistics", systemImage: "chart.bar.xaxis")
                }

                NavigationLink {
                    AchievementsView()
                } label: {
                    Label("Achievements", systemImage: "rosette")
                }

                NavigationLink {
                    NotebookView()
                } label: {
                    Label("Notebook", systemImage: "book.closed")
                }
            } header: {
                Text("Your learning")
            }

            Section {
                Button(role: .destructive) {
                    showingReset = true
                } label: {
                    Label("Reset all progress", systemImage: "trash")
                }
            } footer: {
                Text("Clears learned lessons, scores, badges, notes’ progress marks and saved runs. Your notes stay.")
            }

            Section {
                HStack {
                    Label("Version", systemImage: "info.circle")
                    Spacer(minLength: 8)
                    Text(version)
                        .foregroundStyle(.secondary)
                }
            } header: {
                Text("About")
            } footer: {
                Text("SwiftUI Visual Guide — every example in the app is real SwiftUI running live.")
            }
        }
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Reset everything?", isPresented: $showingReset) {
            Button("Reset", role: .destructive) { progress.reset() }
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Learned lessons, challenge scores, badges and practice runs are cleared. This cannot be undone.")
        }
    }
}

#Preview {
    NavigationStack {
        SettingsView()
            .environmentObject(ProgressStore())
    }
}
