//
//  SetupsView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// The shelf of playground setups the reader has kept.
struct SetupsView: View {
    @EnvironmentObject private var store: PlaygroundStore
    @Environment(\.dismiss) private var dismiss

    @State private var showingNamePrompt = false
    @State private var draftName = ""

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                header
                saveButton

                if store.setups.isEmpty {
                    emptyState
                } else {
                    VStack(spacing: 12) {
                        ForEach(store.setups) { setup in
                            SwipeToRemove(onRemove: {
                                withAnimation(.snappy) { store.removeSetup(setup.id) }
                            }) {
                                setupCard(setup)
                            }
                        }
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 40)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.visible, for: .navigationBar)
        .alert("Name this setup", isPresented: $showingNamePrompt) {
            TextField("Setup name", text: $draftName)
            Button("Save") { saveCurrent() }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("So you can find it here later.")
        }
    }

    // MARK: - Header

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Setups")
                .font(.system(size: 34, weight: .bold))
                .foregroundStyle(.primary)

            Text("Playgrounds you kept.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(.top, 4)
    }

    private var saveButton: some View {
        Button {
            draftName = "Setup \(store.setups.count + 1)"
            showingNamePrompt = true
        } label: {
            Text("Save current")
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 17)
                .background(Theme.accent, in: .capsule)
                .shadow(color: Theme.accent.opacity(0.28), radius: 14, y: 8)
        }
        .buttonStyle(.plain)
        .accessibilityHint("Names the playground you are building and keeps a copy")
    }

    // MARK: - Shelf

    private func setupCard(_ setup: PlaygroundSetup) -> some View {
        Button {
            store.openSetup(setup.id)
            dismiss()
        } label: {
            HStack(spacing: 14) {
                RecipeCanvas(document: setup.document, height: 96)
                    .frame(width: 130)

                VStack(alignment: .leading, spacing: 3) {
                    Text(setup.name)
                        .font(.system(size: 19, weight: .bold))
                        .foregroundStyle(.primary)
                        .lineLimit(1)

                    Text(detail(for: setup))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }

                Spacer(minLength: 0)

                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Theme.accent)
            }
            .padding(12)
            .hudSurface(radius: 24)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Open \(setup.name), \(detail(for: setup))")
    }

    private func detail(for setup: PlaygroundSetup) -> String {
        let parts = setup.partCount
        return "\(parts) part\(parts == 1 ? "" : "s") · \(savedText(setup.savedAt))"
    }

    private func savedText(_ date: Date) -> String {
        let calendar = Calendar.current

        if calendar.isDateInToday(date) { return "saved today" }
        if calendar.isDateInYesterday(date) { return "saved yesterday" }

        let days = calendar.dateComponents(
            [.day],
            from: calendar.startOfDay(for: date),
            to: calendar.startOfDay(for: Date())
        ).day ?? 0

        if days < 7 {
            return "saved \(days) days ago"
        }
        if days < 14 {
            return "saved last week"
        }
        return "saved \(days / 7) weeks ago"
    }

    // MARK: - Empty

    private var emptyState: some View {
        VStack(spacing: 8) {
            Image(systemName: "tray")
                .font(.system(size: 46, weight: .regular))
                .foregroundStyle(Theme.accent.opacity(0.45))
                .padding(.bottom, 4)

            Text("Nothing kept yet")
                .font(.headline)
                .foregroundStyle(.primary)

            Text("Save the playground you're building and it will wait here.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 44)
        .padding(.horizontal, 20)
    }

    // MARK: - Saving

    private func saveCurrent() {
        let trimmed = draftName.trimmingCharacters(in: .whitespacesAndNewlines)
        let name = trimmed.isEmpty ? "Setup \(store.setups.count + 1)" : trimmed

        withAnimation(.snappy) {
            store.saveCurrentSetup(named: name)
        }
    }
}

#Preview {
    NavigationStack {
        SetupsView()
            .environmentObject(PlaygroundStore())
    }
}
