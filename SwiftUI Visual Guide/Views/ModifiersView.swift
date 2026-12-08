//
//  ModifiersView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct ModifiersView: View {
    @State private var query = ""
    @State private var category = "All"
    @FocusState private var typing: Bool

    private var allCategories: [String] {
        ["All"] + ModifierLibrary.categories
    }

    private var filtered: [ModifierEntry] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)

        return ModifierLibrary.entries.filter { entry in
            let matchesCategory = category == "All" || entry.category == category
            guard matchesCategory else { return false }
            guard !trimmed.isEmpty else { return true }

            let fields = [entry.name, entry.signature, entry.summary]
            return SearchTerms.matches(trimmed, in: fields)
                || SearchTerms.matchesLoosely(trimmed, in: fields)
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    header
                    searchField
                    categoryChips

                    LazyVStack(spacing: 10) {
                        ForEach(filtered) { entry in
                            NavigationLink {
                                ModifierDetailView(entry: entry)
                            } label: {
                                ModifierRow(entry: entry)
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    if filtered.isEmpty {
                        VStack(spacing: 14) {
                            ContentUnavailableView(
                                "Not a page here yet",
                                systemImage: "magnifyingglass",
                                description: Text("The library has \(ModifierLibrary.entries.count) pages; the cheat sheet lists all \(modifierCount) modifiers.")
                            )

                            Button {
                                AppRouter.shared.tab = AppRouter.cheatSheetTab
                            } label: {
                                Label("Search the cheat sheet", systemImage: "text.book.closed")
                                    .font(.subheadline.weight(.semibold))
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 10)
                                    .background(Theme.accent.opacity(0.12), in: .capsule)
                            }
                            .buttonStyle(.plain)
                            .foregroundStyle(Theme.accent)
                        }
                        .padding(.top, 30)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 40)
            }
            .scrollDismissesKeyboard(.immediately)
            .background(Color(uiColor: .systemGroupedBackground))
            .contentShape(Rectangle())
            .onTapGesture { typing = false }
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Modifiers")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundStyle(.primary)

                Text("\(ModifierLibrary.entries.count) modifiers, each with a live preview — tap one to tune it. The rest of the modifiers are in the cheat sheet.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Button {
                AppRouter.shared.tab = AppRouter.cheatSheetTab
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "text.book.closed")
                    Text("See all \(modifierCount) modifiers in the cheat sheet")
                }
                .font(.caption.weight(.semibold))
                .foregroundStyle(Theme.accent)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Theme.accent.opacity(0.10), in: .capsule)
            }
            .buttonStyle(.plain)
            .accessibilityHint("Opens the cheat sheet tab")
        }
        .padding(.top, 10)
    }

    private var modifierCount: Int {
        Glossary.entries.filter { $0.name.hasPrefix(".") }.count
    }

    private var searchField: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.secondary)

            TextField("Search a modifier", text: $query)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .focused($typing)

            if !query.isEmpty {
                Button {
                    query = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.tertiary)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .hudSurface(radius: 14)
    }

    private var categoryChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(allCategories, id: \.self) { name in
                    let isSelected = category == name

                    Button {
                        withAnimation(.snappy) { category = name }
                    } label: {
                        Text(name)
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(isSelected ? Color.white : Theme.accent)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(
                                isSelected ? Theme.accent : Theme.accent.opacity(0.10),
                                in: .capsule
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.vertical, 2)
        }
    }
}

struct ModifierRow: View {
    let entry: ModifierEntry

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 3) {
                Text(entry.name)
                    .font(.system(size: 15, weight: .semibold, design: .monospaced))
                    .foregroundStyle(.primary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)

                Text(entry.signature)
                    .font(.system(size: 11, design: .monospaced))
                    .foregroundStyle(Theme.accent)
                    .lineLimit(1)

                Text(entry.summary)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 4)

            if entry.isAdjustable {
                Image(systemName: "slider.horizontal.3")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }

            MiniEffectTile(content: entry.after(entry.initial))

            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.tertiary)
        }
        .padding(12)
        .hudSurface(radius: 18)
    }
}

#Preview {
    ModifiersView()
        .previewStores()
}
