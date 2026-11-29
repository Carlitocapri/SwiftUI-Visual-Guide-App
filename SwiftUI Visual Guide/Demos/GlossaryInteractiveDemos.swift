//
//  GlossaryInteractiveDemos.swift
//  SwiftUI Visual Guide
//

import SwiftUI

// MARK: - Text

struct GlossaryMonospacedDigitView: View {
    @State private var count = 9

    var body: some View {
        VStack(spacing: 10) {
            Text("\(count).\(count % 10)\(count % 7)")
                .font(.system(size: 40, weight: .bold, design: .rounded))
                .monospacedDigit()
                .contentTransition(.numericText())

            Button("Add 11") {
                withAnimation(.snappy) { count += 11 }
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
    }
}

// MARK: - Lists

struct GlossaryFormDemo: View {
    @State private var name = "Ada"
    @State private var notifications = true

    var body: some View {
        Form {
            TextField("Name", text: $name)
            Toggle("Notifications", isOn: $notifications)
        }
        .scrollContentBackground(.hidden)
    }
}

struct GlossarySectionDemo: View {
    @State private var extra = 1

    var body: some View {
        VStack(spacing: 8) {
            List {
                Section("First") {
                    ForEach(0..<extra, id: \.self) { index in
                        Text("Row \(index + 1)")
                    }
                }
                Section("Second") {
                    Text("A single row")
                }
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)

            Stepper("Rows: \(extra)", value: $extra, in: 1...4)
                .fixedSize()
        }
    }
}

struct GlossaryListSelectDemo: View {
    @State private var selection: String? = "Text"

    private let items = ["Text", "Image", "Button"]

    var body: some View {
        List(items, id: \.self) { item in
            Button {
                selection = item
            } label: {
                HStack {
                    Text(item)
                    Spacer()
                    if selection == item {
                        Image(systemName: "checkmark")
                            .foregroundStyle(Theme.accent)
                    }
                }
            }
            .buttonStyle(.plain)
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
    }
}

struct GlossarySwipeActionsDemo: View {
    @State private var items = ["Text", "Image", "Button"]
    @State private var message = "Swipe a row"

    var body: some View {
        VStack(spacing: 8) {
            List {
                ForEach(items, id: \.self) { item in
                    Text(item)
                        .swipeActions(edge: .trailing) {
                            Button(role: .destructive) {
                                items.removeAll { $0 == item }
                                message = "Removed \(item)"
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }

                            Button {
                                message = "Favourited \(item)"
                            } label: {
                                Label("Favourite", systemImage: "star")
                            }
                            .tint(.orange)
                        }
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)

            Text(message)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

struct GlossaryOnDeleteDemo: View {
    @State private var items = ["One", "Two", "Three"]

    var body: some View {
        VStack(spacing: 8) {
            List {
                ForEach(items, id: \.self) { item in
                    Text(item)
                }
                .onDelete { offsets in
                    items.remove(atOffsets: offsets)
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)

            Button("Reset") {
                items = ["One", "Two", "Three"]
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
    }
}

struct GlossaryOnMoveDemo: View {
    @State private var items = ["Layers", "Grids", "Motion"]
    @State private var editMode: EditMode = .active

    var body: some View {
        List {
            ForEach(items, id: \.self) { item in
                Text(item)
            }
            .onMove { from, to in
                items.move(fromOffsets: from, toOffset: to)
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .environment(\.editMode, $editMode)
    }
}

struct GlossaryRefreshableDemo: View {
    @State private var stamp = "Pull down to refresh"

    var body: some View {
        List {
            Text(stamp)
                .font(.subheadline)
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .refreshable {
            try? await Task.sleep(for: .seconds(0.8))
            stamp = "Refreshed at \(Date().formatted(date: .omitted, time: .standard))"
        }
    }
}

// MARK: - Navigation

struct GlossaryNavigationPushDemo: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Open lesson") {
                    VStack(spacing: 10) {
                        Image(systemName: "book.pages")
                            .font(.title)
                            .foregroundStyle(Theme.accent)
                        Text("Pushed screen")
                            .font(.headline)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(uiColor: .systemGroupedBackground))
                    .navigationTitle("Lesson")
                    .navigationBarTitleDisplayMode(.inline)
                }
            }
        }
    }
}

struct GlossaryNavTitleDemo: View {
    @State private var title = "Profile"

    var body: some View {
        VStack(spacing: 10) {
            NavigationStack {
                Text("Screen content")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(uiColor: .systemGroupedBackground))
                    .navigationTitle(title)
                    .navigationBarTitleDisplayMode(.inline)
            }
            .frame(height: 120)

            TextField("Title", text: $title)
                .textFieldStyle(.roundedBorder)
                .frame(width: 200)
        }
    }
}

struct GlossaryNavigationDestinationDemo: View {
    @State private var path: [Int] = []

    var body: some View {
        NavigationStack(path: $path) {
            List(1...3, id: \.self) { number in
                NavigationLink("Row \(number)", value: number)
            }
            .navigationDestination(for: Int.self) { number in
                Text("Detail for \(number)")
                    .font(.headline)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(uiColor: .systemGroupedBackground))
                    .navigationTitle("Row \(number)")
                    .navigationBarTitleDisplayMode(.inline)
            }
        }
    }
}

struct GlossaryToolbarDemo: View {
    @State private var taps = 0

    var body: some View {
        NavigationStack {
            Text("Toolbar button tapped \(taps) times")
                .font(.subheadline)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(uiColor: .systemGroupedBackground))
                .navigationTitle("Toolbar")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            taps += 1
                        } label: {
                            Image(systemName: "plus")
                        }
                    }
                }
        }
    }
}

struct GlossarySearchableDemo: View {
    @State private var query = ""

    private let items = ["Text", "Image", "Button", "Toggle", "Slider"]

    var body: some View {
        NavigationStack {
            List {
                ForEach(
                    items.filter { query.isEmpty || $0.localizedCaseInsensitiveContains(query) },
                    id: \.self
                ) { item in
                    Text(item)
                }
            }
            .navigationTitle("Search")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $query, prompt: "Filter")
        }
    }
}

struct GlossaryFullScreenCoverDemo: View {
    @State private var showing = false

    var body: some View {
        Button("Show full screen") {
            showing = true
        }
        .buttonStyle(.borderedProminent)
        .tint(Theme.accent)
        .fullScreenCover(isPresented: $showing) {
            VStack(spacing: 16) {
                Image(systemName: "rectangle.inset.filled")
                    .font(.largeTitle)
                    .foregroundStyle(Theme.accent)
                Text("This covers everything")
                    .font(.headline)
                Button("Close") {
                    showing = false
                }
                .buttonStyle(.bordered)
                .tint(Theme.accent)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(uiColor: .systemBackground))
        }
    }
}

struct GlossaryConfirmationDialogDemo: View {
    @State private var showing = false
    @State private var message = "No choice yet"

    var body: some View {
        VStack(spacing: 10) {
            Button("Show options") {
                showing = true
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)

            Text(message)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .confirmationDialog("Options", isPresented: $showing) {
            Button("Duplicate") { message = "Duplicated" }
            Button("Delete", role: .destructive) { message = "Deleted" }
            Button("Cancel", role: .cancel) { }
        }
    }
}

// MARK: - Interaction

struct GlossarySimultaneousGestureDemo: View {
    @State private var taps = 0
    @State private var dragOffset: CGSize = .zero

    var body: some View {
        VStack(spacing: 8) {
            RoundedRectangle(cornerRadius: 14)
                .fill(Theme.accent)
                .frame(width: 68, height: 68)
                .offset(dragOffset)
                .gesture(
                    TapGesture().onEnded { taps += 1 }
                )
                .simultaneousGesture(
                    DragGesture()
                        .onChanged { dragOffset = $0.translation }
                        .onEnded { _ in
                            withAnimation(.spring(response: 0.35, dampingFraction: 0.6)) {
                                dragOffset = .zero
                            }
                        }
                )
                .frame(width: 220, height: 140)

            Text("\(taps) taps · drag me")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

struct GlossaryContentShapeDemo: View {
    @State private var taps = 0

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "hand.tap")
                Text("Tap anywhere on this row")
            }
            .font(.subheadline)
            .padding()
            .contentShape(Rectangle())
            .onTapGesture { taps += 1 }
            .background(Theme.accent.opacity(0.10), in: .rect(cornerRadius: 12))

            Text("\(taps) taps")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

struct GlossaryContextMenuDemo: View {
    @State private var lastAction = "Long-press the card"

    var body: some View {
        VStack(spacing: 8) {
            RoundedRectangle(cornerRadius: 16)
                .fill(Theme.accent.opacity(0.15))
                .frame(width: 200, height: 110)
                .overlay {
                    Image(systemName: "hand.tap")
                        .font(.title2)
                        .foregroundStyle(Theme.accent)
                }
                .contextMenu {
                    Button {
                        lastAction = "Copied"
                    } label: {
                        Label("Copy", systemImage: "doc.on.doc")
                    }
                    Button {
                        lastAction = "Shared"
                    } label: {
                        Label("Share", systemImage: "square.and.arrow.up")
                    }
                    Button(role: .destructive) {
                        lastAction = "Deleted"
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                }

            Text(lastAction)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

// MARK: - Animation

struct GlossaryWithAnimationDemo: View {
    @State private var moved = false

    var body: some View {
        VStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 12)
                .fill(Theme.accent)
                .frame(width: 60, height: 60)
                .offset(x: moved ? 80 : -80)
                .frame(width: 220, height: 70)

            Button("Move it") {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                    moved.toggle()
                }
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
    }
}

struct GlossaryMatchedGeometryDemo: View {
    @Namespace private var ns
    @State private var expanded = false

    var body: some View {
        VStack(spacing: 14) {
            ZStack {
                if expanded {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Theme.accent)
                        .matchedGeometryEffect(id: "card", in: ns)
                        .frame(width: 200, height: 100)
                } else {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Theme.accent)
                        .matchedGeometryEffect(id: "card", in: ns)
                        .frame(width: 80, height: 46)
                }
            }
            .frame(height: 110)

            Button(expanded ? "Shrink" : "Grow") {
                withAnimation(.smooth) { expanded.toggle() }
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
    }
}

struct GlossaryPhaseAnimatorDemo: View {
    var body: some View {
        PhaseAnimator([false, true]) { phase in
            Circle()
                .fill(phase ? Theme.accent : Theme.accent.opacity(0.35))
                .frame(width: phase ? 90 : 60, height: phase ? 90 : 60)
        } animation: { _ in
            .snappy
        }
        .frame(height: 120)
    }
}

struct GlossaryTransactionDemo: View {
    @State private var moved = false
    @State private var instant = false

    var body: some View {
        VStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 12)
                .fill(Theme.accent)
                .frame(width: 56, height: 56)
                .offset(x: moved ? 80 : -80)
                .frame(width: 220, height: 64)
                .transaction { transaction in
                    if instant {
                        transaction.animation = nil
                    }
                }

            Toggle("Instant move", isOn: $instant)
                .fixedSize()

            Button("Move") {
                withAnimation(.spring()) { moved.toggle() }
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
    }
}

/// One of the animations from the list, played along a track so its speed and
/// its bounce can be compared with the rest. Tap the tile to play it again.
struct GlossaryAnimationDemo: View {
    let curve: Animation
    let name: String

    @State private var moved = false

    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Capsule()
                    .fill(Color.primary.opacity(0.07))
                    .frame(width: 214, height: 46)

                RoundedRectangle(cornerRadius: 10)
                    .fill(Theme.accent)
                    .frame(width: 46, height: 34)
                    .offset(x: moved ? 84 : -84)
                    .animation(curve, value: moved)
            }
            .frame(height: 46)

            Text(name)
                .font(.caption2.weight(.semibold))
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .contentShape(Rectangle())
        .onTapGesture { moved.toggle() }
    }
}

// MARK: - Accessibility & system

struct GlossaryAccessibilityDemo: View {
    enum Mode {
        case label, hint, value, hidden
    }

    let mode: Mode

    @State private var level = 0.4
    @State private var hideDecorative = true

    var body: some View {
        VStack(spacing: 12) {
            switch mode {
            case .label:
                Button { } label: {
                    Image(systemName: "heart.fill")
                        .font(.title2)
                }
                .accessibilityLabel("Add to favourites")
                .buttonStyle(.bordered)
                .tint(Theme.accent)

                readout("Label: “Add to favourites”")

            case .hint:
                Button("Settings") { }
                    .accessibilityHint("Opens the settings screen")
                    .buttonStyle(.bordered)
                    .tint(Theme.accent)

                readout("Hint: “Opens the settings screen”")

            case .value:
                Slider(value: $level)
                    .tint(Theme.accent)
                    .frame(width: 200)
                    .accessibilityValue("\(Int(level * 100))%")

                readout("Value: “\(Int(level * 100))%”")

            case .hidden:
                HStack(spacing: 14) {
                    Image(systemName: "sparkles")
                        .font(.title3)
                        .foregroundStyle(Theme.accent)
                        .accessibilityHidden(hideDecorative)

                    Text("Meaningful text")
                        .font(.subheadline)
                }

                Toggle("Hide the sparkle from VoiceOver", isOn: $hideDecorative)
                    .fixedSize()

                readout(hideDecorative ? "Reads: “Meaningful text”" : "Reads: “sparkles, Meaningful text”")
            }
        }
    }

    private func readout(_ text: String) -> some View {
        Text(text)
            .font(.caption)
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
            .frame(width: 230)
    }
}

struct GlossarySystemPresentationDemo: View {
    enum Mode {
        case scheme, statusBar
    }

    let mode: Mode

    @State private var showing = false

    var body: some View {
        VStack(spacing: 10) {
            Button(mode == .scheme ? "Show a dark screen" : "Hide the status bar") {
                showing = true
            }
            .buttonStyle(.borderedProminent)
            .tint(Theme.accent)

            Text(
                mode == .scheme
                    ? "The presented screen asks for dark with .preferredColorScheme(.dark)"
                    : "The presented screen calls .statusBarHidden(true)"
            )
            .font(.caption2)
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)
            .frame(width: 230)
        }
        .fullScreenCover(isPresented: $showing) {
            VStack(spacing: 16) {
                Text("Presented screen")
                    .font(.title2.bold())
                Button("Close") { showing = false }
                    .buttonStyle(.borderedProminent)
                    .tint(Theme.accent)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(uiColor: .systemBackground))
            .preferredColorScheme(mode == .scheme ? .dark : nil)
            .statusBarHidden(mode == .statusBar)
        }
    }
}

struct GlossaryIgnoresSafeAreaDemo: View {
    @State private var ignore = false

    var body: some View {
        VStack(spacing: 10) {
            ZStack(alignment: .bottom) {
                if ignore {
                    Color.indigo.opacity(0.28).ignoresSafeArea()
                } else {
                    Color.indigo.opacity(0.28)
                }

                Text("Content")
                    .font(.subheadline.weight(.semibold))
                    .padding(.bottom, 30)
            }
            .frame(height: 170)
            .safeAreaInset(edge: .bottom, spacing: 0) {
                Text("Bar")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(.indigo)
            }

            Toggle("ignoresSafeArea", isOn: $ignore)
                .fixedSize()
        }
    }
}

struct GlossaryEnvironmentDemo: View {
    enum Mode {
        case colorSchemeModifier, environmentKey
    }

    let mode: Mode

    @State private var dark = false

    var body: some View {
        VStack(spacing: 10) {
            Group {
                if mode == .colorSchemeModifier {
                    GlossarySchemeReader()
                        .colorScheme(dark ? .dark : .light)
                } else {
                    GlossarySchemeReader()
                        .environment(\.colorScheme, dark ? .dark : .light)
                }
            }
            .padding(10)
            .background(Color(uiColor: .secondarySystemBackground), in: .rect(cornerRadius: 12))

            Toggle("Dark subtree", isOn: $dark)
                .fixedSize()
        }
    }
}

struct GlossarySchemeReader: View {
    @Environment(\.colorScheme) private var scheme

    var body: some View {
        Text("colorScheme = \(scheme == .dark ? "dark" : "light")")
            .font(.subheadline.weight(.medium))
    }
}


#Preview("Interactive demos") {
    ScrollView {
        VStack(spacing: 24) {
            GlossaryMonospacedDigitView()
            GlossaryFormDemo()
            GlossarySectionDemo()
            GlossaryListSelectDemo()
            GlossarySwipeActionsDemo()
            GlossaryOnDeleteDemo()
            GlossaryOnMoveDemo()
            GlossaryRefreshableDemo()
            GlossaryNavigationPushDemo()
            GlossaryNavTitleDemo()
            GlossaryNavigationDestinationDemo()
            GlossaryToolbarDemo()
            GlossarySearchableDemo()
            GlossaryFullScreenCoverDemo()
            GlossaryConfirmationDialogDemo()
            GlossarySimultaneousGestureDemo()
            GlossaryContentShapeDemo()
            GlossaryContextMenuDemo()
            GlossaryWithAnimationDemo()
            GlossaryAnimationDemo(curve: .snappy, name: "Snappy")
            GlossaryMatchedGeometryDemo()
            GlossaryPhaseAnimatorDemo()
            GlossaryTransactionDemo()
            GlossaryAccessibilityDemo(mode: .label)
            GlossaryAccessibilityDemo(mode: .hint)
            GlossarySystemPresentationDemo(mode: .scheme)
            GlossaryIgnoresSafeAreaDemo()
            GlossaryEnvironmentDemo(mode: .colorSchemeModifier)
            GlossarySchemeReader()
        }
        .padding(20)
    }
    .previewStores()
}
