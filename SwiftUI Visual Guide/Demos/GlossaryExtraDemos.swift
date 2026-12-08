//
//  GlossaryExtraDemos.swift
//  SwiftUI Visual Guide
//
//  The modifiers the sheet was still missing, each with something to touch.
//

import SwiftUI

// MARK: - Shapes and rows

/// The old corner-rounding call beside the shape-based one it was replaced by.
struct GlossaryCornerRadiusDemo: View {
    @State private var legacy = true

    var body: some View {
        VStack(spacing: 10) {
            RoundedRectangle(cornerRadius: 0)
                .fill(Theme.accent)
                .frame(width: 150, height: 90)
                .modifier(LegacyCorner(active: legacy, radius: 22))

            Toggle("Use .cornerRadius", isOn: $legacy)
                .fixedSize()
        }
    }
}

private struct LegacyCorner: ViewModifier {
    let active: Bool
    let radius: CGFloat

    func body(content: Content) -> some View {
        if active {
            content.cornerRadius(radius)
        } else {
            content.clipShape(.rect(cornerRadius: radius))
        }
    }
}

struct GlossaryScrollContentBackgroundDemo: View {
    @State private var hidden = true

    var body: some View {
        VStack(spacing: 10) {
            List {
                ForEach(1...3, id: \.self) { index in
                    Text("Row \(index)")
                }
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(hidden ? .hidden : .visible)
            .frame(height: 150)
            .clipShape(.rect(cornerRadius: 14))

            Toggle("Hide the list's own background", isOn: $hidden)
                .fixedSize()
        }
    }
}

struct GlossaryScrollDismissDemo: View {
    @State private var query = ""
    @FocusState private var typing: Bool

    var body: some View {
        VStack(spacing: 10) {
            TextField("Search, then scroll", text: $query)
                .textFieldStyle(.roundedBorder)
                .focused($typing)

            ScrollView {
                VStack(spacing: 6) {
                    ForEach(1...12, id: \.self) { index in
                        Text("Row \(index)")
                            .font(.subheadline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(6)
                            .background(Color.primary.opacity(0.05), in: .rect(cornerRadius: 8))
                    }
                }
            }
            .scrollDismissesKeyboard(.immediately)
            .frame(height: 140)

            Text("Scrolling puts the keyboard away")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}

struct GlossaryListSectionSpacingDemo: View {
    @State private var spacing = 16.0

    var body: some View {
        VStack(spacing: 10) {
            List {
                Section("First") {
                    Text("Row one")
                    Text("Row two")
                }
                Section("Second") {
                    Text("Row three")
                }
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .listSectionSpacing(spacing)
            .frame(height: 180)

            Slider(value: $spacing, in: 0...40)
                .tint(Theme.accent)
                .frame(width: 200)
        }
    }
}

struct GlossaryRowSeparatorTintDemo: View {
    @State private var tinted = true

    var body: some View {
        VStack(spacing: 10) {
            List {
                ForEach(1...4, id: \.self) { index in
                    Text("Row \(index)")
                        .listRowSeparatorTint(tinted ? Theme.accent : Color.gray)
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .frame(height: 160)

            Toggle("Tint the separators", isOn: $tinted)
                .fixedSize()
        }
    }
}

struct GlossaryFormStyleDemo: View {
    private enum Style: String, CaseIterable {
        case grouped = "Grouped"
        case columns = "Columns"
    }

    @State private var style: Style = .grouped

    var body: some View {
        VStack(spacing: 10) {
            Group {
                if style == .grouped {
                    form.formStyle(.grouped)
                } else {
                    form.formStyle(.columns)
                }
            }
            .scrollContentBackground(.hidden)
            .frame(height: 190)
            .clipShape(.rect(cornerRadius: 14))

            Picker("Style", selection: $style) {
                ForEach(Style.allCases, id: \.self) { option in
                    Text(option.rawValue).tag(option)
                }
            }
            .pickerStyle(.segmented)
            .frame(width: 220)
        }
    }

    private var form: some View {
        Form {
            Section("Profile") {
                TextField("Name", text: .constant("Ada"))
                Toggle("Notifications", isOn: .constant(true))
            }
        }
        .scrollContentBackground(.hidden)
        .frame(height: 190)
        .clipShape(.rect(cornerRadius: 14))
    }
}

struct GlossaryGroupBoxDemo: View {
    @State private var outlined = true

    var body: some View {
        VStack(spacing: 10) {
            GroupBox("Account") {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Ada Lovelace")
                        .font(.subheadline.weight(.semibold))
                    Text("Signed in on this iPhone")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .groupBoxStyle(outlined ? .automatic : DefaultGroupBoxStyle())
            .frame(width: 240)

            Toggle("Draw the box", isOn: $outlined)
                .fixedSize()
        }
    }
}

struct GlossaryLabeledContentStyleDemo: View {
    var body: some View {
        VStack(spacing: 0) {
            LabeledContent("Version", value: "26.0")
            Divider()
            LabeledContent("Lessons", value: "42")
            Divider()
            LabeledContent("Streak", value: "7 days")
        }
        .font(.subheadline)
        .padding(12)
        .background(Color.primary.opacity(0.05), in: .rect(cornerRadius: 12))
        .frame(width: 240)
    }
}

struct GlossarySectionIndexDemo: View {
    var shown = true

    var body: some View {
        List {
            ForEach(["Ada", "Alan", "Grace", "Linus"], id: \.self) { name in
                Text(name)
            }
        }
        .listStyle(.plain)
        .listSectionIndexVisibility(shown ? .visible : .hidden)
        .frame(height: 150)
        .clipShape(.rect(cornerRadius: 14))
    }
}

struct GlossarySplitColumnDemo: View {
    @State private var width = 200.0

    var body: some View {
        VStack(spacing: 10) {
            NavigationSplitView {
                List(["Chapters", "Cheat sheet"], id: \.self) { item in
                    Text(item)
                }
                .navigationSplitViewColumnWidth(min: 120, ideal: width, max: 260)
            } detail: {
                Text("Detail")
            }
            .frame(height: 180)
            .clipShape(.rect(cornerRadius: 14))

            Slider(value: $width, in: 140...260)
                .tint(Theme.accent)
                .frame(width: 200)
        }
    }
}

struct GlossarySpringDemo: View {
    @State private var moved = false

    var body: some View {
        VStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 12)
                .fill(Theme.accent)
                .frame(width: 56, height: 40)
                .offset(x: moved ? 80 : -80)
                .frame(width: 220, height: 60)
                .animation(.spring(response: 0.45, dampingFraction: 0.55), value: moved)

            Button("Move it") {
                moved.toggle()
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
    }
}

struct GlossaryTransformEnvironmentDemo: View {
    @State private var flipped = false

    var body: some View {
        VStack(spacing: 10) {
            Text("Mirrored text")
                .font(.title3.weight(.semibold))
                .foregroundStyle(Theme.accent)
                .transformEnvironment(\.layoutDirection) { direction in
                    if flipped {
                        direction = direction == .leftToRight ? .rightToLeft : .leftToRight
                    }
                }

            Toggle("Flip the layout direction", isOn: $flipped)
                .fixedSize()
        }
    }
}

struct GlossaryFocusEffectDemo: View {
    @FocusState private var focused: Bool

    var body: some View {
        VStack(spacing: 10) {
            Button("Focusable button") { }
                .buttonStyle(.borderedProminent)
                .focused($focused)
                .focusEffectDisabled()

            Button(focused ? "Drop focus" : "Take focus") {
                focused.toggle()
            }
            .buttonStyle(.bordered)

            Text("With the effect off, focus adds no glow")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .frame(width: 220)
        }
        .tint(Theme.accent)
    }
}

// MARK: - Rows, bars and keyboard focus

struct GlossaryHeaderProminenceDemo: View {
    @State private var increased = true

    var body: some View {
        VStack(spacing: 10) {
            List {
                Section("Account") { Text("Ada") }
                Section("Notifications") { Text("On") }
            }
            .listStyle(.insetGrouped)
            .headerProminence(increased ? .increased : .standard)
            .frame(height: 160)
            .clipShape(.rect(cornerRadius: 14))

            Toggle("Louder section headers", isOn: $increased)
                .fixedSize()
        }
    }
}

struct GlossaryDragIndicatorDemo: View {
    @State private var showing = false

    var body: some View {
        Button("Show a sheet with a grabber") { showing = true }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
            .sheet(isPresented: $showing) {
                Text("The handle above says: pull me")
                    .font(.subheadline)
                    .presentationDetents([.height(170)])
                    .presentationDragIndicator(.visible)
            }
    }
}

struct GlossaryCompactAdaptationDemo: View {
    @State private var showing = false

    var body: some View {
        Button("Show a popover") { showing = true }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
            .popover(isPresented: $showing) {
                Text("A popover where there is room, a sheet where there is not")
                    .font(.subheadline)
                    .padding()
                    .presentationCompactAdaptation(.popover)
            }
    }
}

struct GlossaryToolbarColorSchemeDemo: View {
    @State private var dark = true

    var body: some View {
        VStack(spacing: 10) {
            NavigationStack {
                Text("Content")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .navigationTitle("Toolbar")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbarBackground(Theme.accent, for: .navigationBar)
                    .toolbarBackground(.visible, for: .navigationBar)
                    .toolbarColorScheme(dark ? .dark : .light, for: .navigationBar)
            }
            .frame(height: 150)
            .clipShape(.rect(cornerRadius: 14))

            Toggle("Light text on the bar", isOn: $dark)
                .fixedSize()
        }
    }
}

struct GlossaryFocusedDemo: View {
    @State private var name = ""
    @FocusState private var nameFocused: Bool

    var body: some View {
        VStack(spacing: 10) {
            TextField("Your name", text: $name)
                .textFieldStyle(.roundedBorder)
                .focused($nameFocused)
                .frame(width: 220)

            HStack(spacing: 10) {
                Button("Focus") { nameFocused = true }
                Button("Dismiss") { nameFocused = false }
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)

            Text(nameFocused ? "Focused" : "Not focused")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .contentTransition(.opacity)
        }
    }
}

struct GlossaryControlGroupDemo: View {
    var body: some View {
        ControlGroup {
            Button { } label: { Label("Bold", systemImage: "bold") }
            Button { } label: { Label("Italic", systemImage: "italic") }
            Button { } label: { Label("Underline", systemImage: "underline") }
        }
        .tint(Theme.accent)
    }
}

struct GlossaryUnredactedDemo: View {
    @State private var placeholder = true

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Note title").font(.headline)
                Text("The body arrives in a moment.").font(.caption)
            }
            .redacted(reason: placeholder ? .placeholder : [])

            VStack(alignment: .leading, spacing: 6) {
                Text("Pinned").font(.headline)
                Text("Always readable").font(.caption)
            }
            .unredacted()

            Toggle("Redact the first card", isOn: $placeholder)
                .fixedSize()
        }
    }
}

struct GlossaryTextScaleDemo: View {
    @State private var secondary = true

    var body: some View {
        VStack(spacing: 10) {
            Text("Primary line").font(.headline)
            Text("Secondary line")
                .font(.headline)
                .textScale(secondary ? .secondary : .default)

            Toggle("Second line at the smaller scale", isOn: $secondary)
                .fixedSize()
        }
    }
}

struct GlossarySymbolEffectsRemovedDemo: View {
    @State private var animated = true

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: "bell.fill")
                .font(.system(size: 38))
                .foregroundStyle(Theme.accent)
                .symbolEffect(.bounce, value: animated)
                .symbolEffectsRemoved(!animated)

            Toggle("Let it bounce", isOn: $animated)
                .fixedSize()
        }
    }
}

struct GlossaryEquatableDemo: View {
    @State private var count = 0
    @State private var other = 0

    var body: some View {
        VStack(spacing: 10) {
            GlossaryCountBadge(count: count)
                .equatable()

            HStack(spacing: 10) {
                Button("Count +1") { count += 1 }
                Button("Other +1") { other += 1 }
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)

            Text("Other: \(other)")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}

/// Redraws only when `count` changes, because that is all its `==` looks at.
struct GlossaryCountBadge: View, Equatable {
    let count: Int

    var body: some View {
        Text("Count \(count)")
            .font(.subheadline.weight(.semibold))
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(Theme.accent.opacity(0.14), in: .capsule)
    }
}

struct GlossaryOnDragDemo: View {
    @State private var dropped = "Drop it here"

    var body: some View {
        VStack(spacing: 12) {
            Text("Drag me")
                .font(.subheadline.weight(.semibold))
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(Theme.accent.opacity(0.15), in: .capsule)
                .onDrag { NSItemProvider(object: "SwiftUI" as NSString) }

            RoundedRectangle(cornerRadius: 14)
                .fill(Color.primary.opacity(0.05))
                .frame(width: 180, height: 80)
                .overlay {
                    Text(dropped)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .onDrop(of: [.text], isTargeted: nil) { _ in
                    dropped = "Dropped in"
                    return true
                }
        }
    }
}

struct GlossaryScrollGeometryDemo: View {
    @State private var offset = 0.0

    var body: some View {
        VStack(spacing: 8) {
            ScrollView {
                VStack(spacing: 6) {
                    ForEach(1...16, id: \.self) { index in
                        Text("Row \(index)")
                            .font(.subheadline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(6)
                            .background(Color.primary.opacity(0.05), in: .rect(cornerRadius: 8))
                    }
                }
            }
            .onScrollGeometryChange(for: CGFloat.self) { geometry in
                geometry.contentOffset.y
            } action: { _, new in
                offset = new
            }
            .frame(height: 150)

            Text("Offset \(Int(offset)) pt")
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)
        }
    }
}
