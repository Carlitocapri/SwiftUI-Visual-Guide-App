//
//  GlossaryMoreDemos.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import Combine

/// Reports its own size with `onGeometryChange`, without a GeometryReader.
struct GeometryReport: View {
    @State private var size: CGSize = .zero

    var body: some View {
        VStack(spacing: 6) {
            RoundedRectangle(cornerRadius: 16)
                .fill(Theme.accent.opacity(0.16))
                .frame(width: 170, height: 96)
                .overlay {
                    Text("I measure myself")
                        .font(.subheadline.weight(.medium))
                }
                .onGeometryChange(for: CGSize.self) { proxy in
                    proxy.size
                } action: { newSize in
                    size = newSize
                }

            Text("\(Int(size.width)) × \(Int(size.height))")
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)
                .contentTransition(.numericText())
        }
    }
}

/// A counter kept in AppStorage, so it survives a relaunch.
struct StoredCounterDemo: View {
    @AppStorage("demo.storedCounter") private var count = 0

    var body: some View {
        VStack(spacing: 10) {
            Text("\(count)")
                .font(.system(size: 40, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.accent)
                .contentTransition(.numericText())

            Button("Add one") { count += 1 }
                .buttonStyle(.borderedProminent)
                .tint(Theme.accent)
        }
    }
}

/// A clock ticked by a publisher and read with onReceive.
struct TimerDemo: View {
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    @State private var seconds = 0

    var body: some View {
        VStack(spacing: 6) {
            Text("\(seconds)s")
                .font(.system(size: 38, weight: .semibold, design: .rounded))
                .monospacedDigit()
                .contentTransition(.numericText())

            Text("onReceive fires every second")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .onReceive(timer) { _ in
            seconds += 1
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Timer, \(seconds) seconds")
    }
}

/// A card that drops in from the top and fades away.
struct AsymmetricTransitionDemo: View {
    @State private var shown = true

    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                if shown {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(.indigo)
                        .frame(width: 170, height: 84)
                        .transition(
                            .asymmetric(
                                insertion: .move(edge: .top),
                                removal: .opacity
                            )
                        )
                }
            }
            .frame(height: 100)

            Button(shown ? "Send it away" : "Bring it back") {
                withAnimation(.spring(response: 0.45, dampingFraction: 0.8)) {
                    shown.toggle()
                }
            }
            .font(.caption.weight(.semibold))
            .foregroundStyle(Theme.accent)
        }
    }
}

/// A circle moved by a spring built from stiffness and damping.
struct StiffSpringDemo: View {
    var bounce = 0.45

    @State private var moved = false

    var body: some View {
        Circle()
            .fill(.pink)
            .frame(width: 62, height: 62)
            .offset(x: moved ? 58 : -58)
            .animation(.spring(duration: 0.6, bounce: bounce), value: moved)
            .frame(width: 190)
            .repeatingAction(every: 1.1) { moved.toggle() }
    }
}

/// A symbol drawn on as it appears.
struct DrawOnSymbolDemo: View {
    @State private var shown = false

    var body: some View {
        Image(systemName: "scribble.variable")
            .font(.system(size: 62))
            .foregroundStyle(Theme.accent)
            .symbolEffect(.drawOn, isActive: shown)
            .repeatingAction(every: 1.4) { shown.toggle() }
            .accessibilityLabel("A symbol drawing itself on")
    }
}


#Preview("More demos") {
    ScrollView {
        VStack(spacing: 24) {
            GeometryReport()
            StoredCounterDemo()
            TimerDemo()
            AsymmetricTransitionDemo()
            StiffSpringDemo()
            DrawOnSymbolDemo()
        }
        .padding(20)
    }
    .previewStores()
}



// MARK: - Entries that used to show only a signature

/// Forty-eight copies of one circle, drawn either in a single layer or one by
/// one, so the difference `.drawingGroup()` makes can be felt while scrolling.
struct GlossaryDrawingGroupDemo: View {
    var flattened = true

    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                ForEach(0..<48, id: \.self) { index in
                    Circle()
                        .fill(Theme.accent.opacity(0.35))
                        .frame(width: 26, height: 26)
                        .offset(
                            x: CGFloat(index % 8) * 22 - 77,
                            y: CGFloat(index / 8) * 22 - 55
                        )
                }
            }
            .frame(height: 150)
            .drawingGroup(opaque: false, colorMode: flattened ? .nonLinear : .linear)

            Text(flattened ? "48 circles, drawn in one layer" : "48 circles, drawn one by one")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}

/// The blur depends on the space the view was given, so widening it shows.
struct GlossaryVisualEffectDemo: View {
    @State private var wide = false

    var body: some View {
        VStack(spacing: 12) {
            Text("SwiftUI")
                .font(.system(size: 30, weight: .bold, design: .rounded))
                .frame(width: wide ? 220 : 120, height: 60)
                .background(Theme.accent.opacity(0.12), in: .rect(cornerRadius: 14))
                .visualEffect { content, proxy in
                    content.blur(radius: proxy.size.width > 160 ? 4 : 0)
                }
                .animation(.snappy, value: wide)

            Button(wide ? "Narrow it" : "Widen it") {
                wide.toggle()
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
    }
}

/// The same arrow in a right-to-left subtree, once mirrored and once fixed.
struct GlossaryLayoutDirectionDemo: View {
    var body: some View {
        VStack(spacing: 12) {
            row("Mirrors", behavior: .mirrors)
            row("Fixed", behavior: .fixed)
        }
    }

    private func row(_ title: String, behavior: LayoutDirectionBehavior) -> some View {
        HStack(spacing: 8) {
            Text(title).font(.caption.weight(.semibold))
            Spacer()
            Image(systemName: "arrow.right")
        }
        .foregroundStyle(Theme.accent)
        .padding(10)
        .background(Theme.accent.opacity(0.10), in: .rect(cornerRadius: 10))
        .layoutDirectionBehavior(behavior)
        .environment(\.layoutDirection, .rightToLeft)
        .frame(width: 230)
    }
}

/// A view that is removed on purpose, so its `.onDisappear` can be watched.
struct GlossaryOnDisappearDemo: View {
    @State private var shown = true
    @State private var disappearances = 0

    var body: some View {
        VStack(spacing: 10) {
            if shown {
                Text("Remove me")
                    .font(.subheadline.weight(.semibold))
                    .padding(12)
                    .background(Theme.accent.opacity(0.12), in: .rect(cornerRadius: 12))
                    .onDisappear { disappearances += 1 }
            }

            Button(shown ? "Remove" : "Show again") {
                withAnimation(.snappy) { shown.toggle() }
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)

            Text("Gone \(disappearances) times")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}

/// A task that runs again every time its id changes, which a button does.
struct GlossaryTaskIDDemo: View {
    @State private var attempt = 0
    @State private var status = "Loading…"

    var body: some View {
        VStack(spacing: 10) {
            Text(status)
                .font(.subheadline.weight(.semibold))
                .contentTransition(.opacity)

            Button("Load again") {
                attempt += 1
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
        .task(id: attempt) {
            status = "Loading…"
            try? await Task.sleep(for: .seconds(1))
            status = "Loaded on attempt \(attempt + 1)"
        }
    }
}

/// A menu that hangs off the navigation title itself.
struct GlossaryToolbarTitleMenuDemo: View {
    @State private var last = "No menu choice yet"

    var body: some View {
        VStack(spacing: 8) {
            NavigationStack {
                Text("Dashboard")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(uiColor: .systemGroupedBackground))
                    .navigationTitle("Dashboard")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbarTitleMenu {
                        Button("New project") { last = "New project" }
                        Button("Settings") { last = "Settings" }
                    }
            }
            .frame(height: 130)

            Text(last)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}

// MARK: - Round three: entries that only had a signature card

/// The custom environment value the `@Entry` demo hands down.
extension EnvironmentValues {
    @Entry var badgeTint: Color = .indigo
}

/// A progress arc whose shape animates because `@Animatable` writes its data.
@Animatable
struct GlossaryArc: Shape {
    var progress: Double

    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.addArc(
            center: CGPoint(x: rect.midX, y: rect.midY),
            radius: min(rect.width, rect.height) / 2,
            startAngle: .degrees(-90),
            endAngle: .degrees(-90 + 360 * progress),
            clockwise: false
        )
        return path
    }
}

struct GlossaryAnimatableDemo: View {
    @State private var progress = 0.65

    var body: some View {
        VStack(spacing: 12) {
            GlossaryArc(progress: progress)
                .stroke(Theme.accent, style: StrokeStyle(lineWidth: 12, lineCap: .round))
                .frame(width: 110, height: 110)
                .animation(.smooth(duration: 0.6), value: progress)

            Slider(value: $progress, in: 0...1)
                .tint(Theme.accent)
                .frame(width: 200)
        }
    }
}

struct GlossaryEntryDemo: View {
    @State private var tinted = true

    var body: some View {
        VStack(spacing: 10) {
            Text("Badge")
                .font(.headline)
                .foregroundStyle(.white)
                .padding(.horizontal, 18)
                .padding(.vertical, 10)
                .background(tinted ? Color.indigo : Color.gray, in: .capsule)

            Toggle("Tint from the environment", isOn: $tinted)
                .fixedSize()
        }
    }
}

/// Reads `badgeTint` from the environment, so the value it shows is the one set above.
struct GlossaryBadgeReader: View {
    @Environment(\.badgeTint) private var tint

    var body: some View {
        Text("Read the environment value")
            .font(.subheadline.weight(.medium))
            .foregroundStyle(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(tint, in: .capsule)
    }
}

struct GlossaryNumericTransitionDemo: View {
    @State private var count = 7

    var body: some View {
        VStack(spacing: 12) {
            Text("\(count)")
                .font(.system(size: 52, weight: .bold, design: .rounded))
                .contentTransition(.numericText())

            Button("Add one") {
                withAnimation(.snappy) { count += 1 }
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
    }
}

struct GlossaryKeyframeDemo: View {
    @State private var taps = 0

    var body: some View {
        VStack(spacing: 12) {
            KeyframeAnimator(initialValue: 1.0, trigger: taps) { scale in
                Circle()
                    .fill(Theme.accent)
                    .frame(width: 64 * scale, height: 64 * scale)
            } keyframes: { _ in
                KeyframeTrack(\.self) {
                    SpringKeyframe(1.5, duration: 0.25)
                    SpringKeyframe(1.0, duration: 0.35)
                }
            }
            .frame(height: 110)

            Button("Play the key frames") { taps += 1 }
                .buttonStyle(.bordered)
                .tint(Theme.accent)
        }
    }
}

struct GlossaryKeyframeModifierDemo: View {
    @State private var taps = 0

    var body: some View {
        VStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 14)
                .fill(.teal)
                .frame(width: 70, height: 70)
                .keyframeAnimator(initialValue: 0.0, trigger: taps) { view, turn in
                    view.rotationEffect(.degrees(turn))
                } keyframes: { _ in
                    KeyframeTrack(\.self) {
                        LinearKeyframe(90, duration: 0.2)
                        LinearKeyframe(180, duration: 0.2)
                        LinearKeyframe(360, duration: 0.25)
                    }
                }
                .frame(height: 110)

            Button("Spin it") { taps += 1 }
                .buttonStyle(.bordered)
                .tint(Theme.accent)
        }
    }
}

/// A layout of its own: every child is stacked in the middle, whatever the
/// parent offers.
struct GlossaryCenteredLayout: Layout {
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        proposal.replacingUnspecifiedDimensions()
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        for (index, subview) in subviews.enumerated() {
            let offset = CGFloat(index) * 18
            subview.place(
                at: CGPoint(x: bounds.midX + offset, y: bounds.midY + offset),
                anchor: .center,
                proposal: .unspecified
            )
        }
    }
}

struct GlossaryLayoutDemo: View {
    var body: some View {
        GlossaryCenteredLayout {
            ForEach(0..<3, id: \.self) { index in
                RoundedRectangle(cornerRadius: 12)
                    .fill([Color.indigo, .pink, .teal][index].opacity(0.85))
                    .frame(width: 90, height: 54)
            }
        }
        .frame(width: 220, height: 150)
        .background(Theme.accent.opacity(0.06), in: .rect(cornerRadius: 16))
    }
}

/// Reports its width up the view tree with a preference, no GeometryReader needed.
struct GlossaryWidthKey: PreferenceKey {
    static var defaultValue: CGFloat = 0

    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = max(value, nextValue())
    }
}

struct GlossaryPreferenceDemo: View {
    @State private var width: CGFloat = 0

    var body: some View {
        VStack(spacing: 12) {
            Text("This label reports its own width")
                .font(.subheadline.weight(.medium))
                .padding(10)
                .background(Theme.accent.opacity(0.12), in: .rect(cornerRadius: 10))
                .background {
                    GeometryReader { proxy in
                        Color.clear.preference(key: GlossaryWidthKey.self, value: proxy.size.width)
                    }
                }

            Text("Width: \(Int(width)) pt")
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)
        }
        .onPreferenceChange(GlossaryWidthKey.self) { width = $0 }
    }
}

struct GlossaryAlignmentGuideDemo: View {
    @State private var shifted = true

    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: 0) {
                Text("Leading edge")
                    .font(.subheadline)
                    .padding(8)
                    .background(Theme.accent.opacity(0.12))
                    .alignmentGuide(.leading) { dimensions in
                        shifted ? dimensions.width / 2 : 0
                    }

                Text("pushed right by its guide")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Toggle("Shift by the guide", isOn: $shifted)
                .fixedSize()
        }
    }
}

struct GlossaryTableRow: Identifiable {
    let id = UUID()
    let name: String
    let lessons: Int
}

struct GlossaryTableDemo: View {
    private let rows = [
        GlossaryTableRow(name: "Foundations", lessons: 6),
        GlossaryTableRow(name: "Layout", lessons: 5),
        GlossaryTableRow(name: "Motion", lessons: 3)
    ]

    var body: some View {
        Table(rows) {
            TableColumn("Chapter", value: \.name)
            TableColumn("Lessons") { row in
                Text("\(row.lessons)")
            }
        }
        .frame(height: 160)
    }
}

struct GlossaryScrollReaderDemo: View {
    var body: some View {
        ScrollViewReader { proxy in
            VStack(spacing: 8) {
                ScrollView {
                    VStack(spacing: 6) {
                        ForEach(0..<24, id: \.self) { index in
                            Text("Row \(index)")
                                .font(.subheadline)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(6)
                                .background(Color.primary.opacity(0.05), in: .rect(cornerRadius: 8))
                                .id(index)
                        }
                    }
                }
                .frame(height: 150)

                Button("Jump to row 18") {
                    withAnimation { proxy.scrollTo(18, anchor: .center) }
                }
                .buttonStyle(.bordered)
                .tint(Theme.accent)
            }
        }
    }
}

struct GlossaryGeometryGroupDemo: View {
    @State private var wide = false

    var body: some View {
        VStack(spacing: 10) {
            VStack(spacing: 6) {
                RoundedRectangle(cornerRadius: 10).fill(Theme.accent).frame(height: 26)
                RoundedRectangle(cornerRadius: 10).fill(Theme.accent.opacity(0.4)).frame(height: 26)
            }
            .geometryGroup()
            .frame(width: wide ? 200 : 120)
            .animation(.smooth, value: wide)

            Button(wide ? "Narrow" : "Widen") { wide.toggle() }
                .buttonStyle(.bordered)
                .tint(Theme.accent)
        }
    }
}

struct GlossaryProjectionDemo: View {
    @State private var angle = 12.0

    var body: some View {
        VStack(spacing: 10) {
            Text("SwiftUI")
                .font(.system(size: 30, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.accent)
                .projectionEffect(
                    ProjectionTransform(CGAffineTransform(rotationAngle: angle * .pi / 180))
                )

            Slider(value: $angle, in: 0...45)
                .tint(Theme.accent)
                .frame(width: 190)
        }
    }
}

struct GlossaryTransformDemo: View {
    @State private var scale = 1.2

    var body: some View {
        VStack(spacing: 10) {
            Text("SwiftUI")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(.teal)
                .transformEffect(CGAffineTransform(scaleX: scale, y: scale))

            Slider(value: $scale, in: 0.6...1.8)
                .tint(Theme.accent)
                .frame(width: 190)
        }
    }
}

struct GlossaryBackgroundStyleDemo: View {
    @State private var tinted = true

    var body: some View {
        VStack(spacing: 10) {
            List {
                Text("Row one")
                Text("Row two")
                Text("Row three")
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .backgroundStyle(tinted ? Color.indigo.opacity(0.14) : Color.clear)
            .frame(height: 150)

            Toggle("Tint the rows", isOn: $tinted)
                .fixedSize()
        }
    }
}

struct GlossarySelectionDisabledDemo: View {
    @State private var selection: Int? = 1

    var body: some View {
        List(selection: $selection) {
            Text("Selectable").tag(1)
            Text("Locked")
                .tag(2)
                .selectionDisabled()
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .frame(height: 130)
    }
}

struct GlossaryGlassTransitionDemo: View {
    @State private var shown = true

    var body: some View {
        ZStack {
            LinearGradient(colors: [.teal, .indigo], startPoint: .top, endPoint: .bottom)
                .clipShape(.rect(cornerRadius: 18))

            if shown {
                Text("Materialises")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 18)
                    .padding(.vertical, 10)
                    .glassEffect(.regular, in: .capsule)
                    .glassEffectTransition(.materialize)
            }
        }
        .frame(width: 230, height: 130)
        .contentShape(Rectangle())
        .onTapGesture {
            withAnimation(.smooth) { shown.toggle() }
        }
    }
}

struct GlossaryScenePaddingDemo: View {
    var body: some View {
        VStack(spacing: 0) {
            Text("Padded the way the scene asks")
                .font(.subheadline)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, 10)
                .scenePadding()
                .background(Theme.accent.opacity(0.12))
        }
        .clipShape(.rect(cornerRadius: 14))
        .overlay {
            RoundedRectangle(cornerRadius: 14).strokeBorder(Theme.accent.opacity(0.3))
        }
        .frame(width: 260)
    }
}

struct GlossaryContainerBackgroundDemo: View {
    @State private var page = 0

    var body: some View {
        TabView(selection: $page) {
            Text("Page one").tag(0)
            Text("Page two").tag(1)
        }
        .tabViewStyle(.page(indexDisplayMode: .always))
        .containerBackground(Theme.accent.opacity(0.16), for: .navigation)
        .frame(height: 150)
        .clipShape(.rect(cornerRadius: 16))
    }
}

struct GlossaryCoordinateSpaceDemo: View {
    @State private var offset: CGFloat = 0

    var body: some View {
        VStack(spacing: 8) {
            ScrollView {
                VStack(spacing: 8) {
                    GeometryReader { proxy in
                        let frame = proxy.frame(in: .named("scroll"))
                        Color.clear
                            .onAppear { offset = -frame.minY }
                            .onChange(of: frame.minY) { _, new in offset = -new }
                    }
                    .frame(height: 0)

                    ForEach(0..<14, id: \.self) { index in
                        Text("Row \(index)")
                            .font(.subheadline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(6)
                            .background(Color.primary.opacity(0.05), in: .rect(cornerRadius: 8))
                    }
                }
            }
            .coordinateSpace(.named("scroll"))
            .frame(height: 140)

            Text("Scrolled \(Int(max(offset, 0))) pt")
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)
        }
    }
}

/// A text renderer that draws each line a little lower and in the accent colour.
struct GlossaryOffsetRenderer: TextRenderer {
    func draw(layout: Text.Layout, in context: inout GraphicsContext) {
        for (index, line) in layout.enumerated() {
            var lineContext = context
            lineContext.translateBy(x: 0, y: CGFloat(index) * 6)
            for run in line {
                lineContext.draw(run)
            }
        }
    }
}

struct GlossaryTextRendererDemo: View {
    var body: some View {
        Text("SwiftUI\nText Renderer")
            .font(.system(size: 24, weight: .bold, design: .rounded))
            .foregroundStyle(Theme.accent)
            .textRenderer(GlossaryOffsetRenderer())
            .frame(height: 90)
    }
}

struct GlossaryInterpolationDemo: View {
    @State private var smooth = true

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: "star.fill")
                .resizable()
                .interpolation(smooth ? .high : .none)
                .frame(width: 96, height: 96)
                .foregroundStyle(Theme.accent)

            Toggle("Smooth interpolation", isOn: $smooth)
                .fixedSize()
        }
    }
}

struct GlossaryAntialiasedDemo: View {
    @State private var smooth = true

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: "circle.fill")
                .resizable()
                .antialiased(smooth)
                .frame(width: 96, height: 96)
                .foregroundStyle(Theme.accent)

            Toggle("Antialiased", isOn: $smooth)
                .fixedSize()
        }
    }
}

struct GlossarySplitViewDemo: View {
    @State private var selected: String? = "Foundations"
    private let items = ["Foundations", "Layout", "Motion"]

    var body: some View {
        NavigationSplitView {
            List(items, id: \.self, selection: $selected) { item in
                Text(item)
            }
            .navigationTitle("Chapters")
        } detail: {
            Text(selected ?? "Choose a chapter")
                .font(.headline)
                .navigationTitle(selected ?? "Detail")
        }
        .frame(height: 210)
        .clipShape(.rect(cornerRadius: 16))
    }
}

struct GlossaryAsyncImageDemo: View {
    var body: some View {
        AsyncImage(url: URL(string: "https://picsum.photos/240")) { phase in
            switch phase {
            case let .success(image):
                image.resizable().scaledToFit()
            case .failure:
                Label("No image yet", systemImage: "photo")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            default:
                ProgressView()
            }
        }
        .frame(width: 200, height: 130)
        .background(Color.primary.opacity(0.05), in: .rect(cornerRadius: 14))
    }
}

struct GlossaryInspectorDemo: View {
    @State private var showing = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                Text("Content")
                    .font(.headline)
                Button("Toggle the inspector") { showing.toggle() }
                    .buttonStyle(.bordered)
                    .tint(Theme.accent)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle("Inspector")
            .navigationBarTitleDisplayMode(.inline)
            .inspector(isPresented: $showing) {
                Text("Inspector panel")
                    .font(.subheadline)
                    .padding()
            }
        }
        .frame(height: 230)
        .clipShape(.rect(cornerRadius: 16))
    }
}

struct GlossaryBackgroundInteractionDemo: View {
    @State private var showing = false
    @State private var taps = 0

    var body: some View {
        VStack(spacing: 10) {
            Button("Show the sheet") { showing = true }
                .buttonStyle(.borderedProminent)
                .tint(Theme.accent)

            Text("Tapped the content \(taps) times")
                .font(.caption)
                .foregroundStyle(.secondary)
                .contentTransition(.numericText())
        }
        .frame(maxWidth: .infinity)
        .contentShape(Rectangle())
        .onTapGesture { taps += 1 }
        .sheet(isPresented: $showing) {
            Text("The screen behind stays tappable")
                .font(.subheadline)
                .padding()
                .presentationDetents([.height(160)])
                .presentationBackgroundInteraction(.enabled)
        }
    }
}

struct GlossaryDismissDisabledDemo: View {
    @State private var showing = false

    var body: some View {
        Button("Show a sheet you cannot swipe away") { showing = true }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
            .sheet(isPresented: $showing) {
                VStack(spacing: 12) {
                    Text("Swipe down: it stays")
                        .font(.subheadline)
                    Button("Close it") { showing = false }
                        .buttonStyle(.borderedProminent)
                }
                .padding()
                .interactiveDismissDisabled()
            }
    }
}

// MARK: - Round four: gestures, state and the bars

/// A tap and a long press that never both fire, because they are exclusive.
struct GlossaryExclusiveGestureDemo: View {
    @State private var taps = 0
    @State private var holds = 0

    var body: some View {
        VStack(spacing: 10) {
            RoundedRectangle(cornerRadius: 14)
                .fill(Theme.accent.opacity(0.15))
                .frame(width: 190, height: 90)
                .overlay {
                    Text("Tap or hold")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(Theme.accent)
                }
                .gesture(
                    TapGesture()
                        .onEnded { taps += 1 }
                        .exclusively(
                            before: LongPressGesture(minimumDuration: 0.4)
                                .onEnded { _ in holds += 1 }
                        )
                )

            Text("\(taps) taps · \(holds) holds")
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)
                .contentTransition(.numericText())
        }
    }
}

/// Press, then drag: the drag only begins once the press has been recognised.
struct GlossarySequencedGestureDemo: View {
    @State private var offset: CGSize = .zero
    @State private var armed = false

    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Theme.accent.opacity(0.12))
                    .frame(width: 200, height: 120)

                RoundedRectangle(cornerRadius: 12)
                    .fill(armed ? Color.pink : Theme.accent)
                    .frame(width: 54, height: 54)
                    .offset(offset)
            }
            .gesture(
                LongPressGesture(minimumDuration: 0.2)
                    .sequenced(before: DragGesture())
                    .onChanged { value in
                        switch value {
                        case .first(true):
                            armed = true
                        case let .second(true, drag):
                            armed = true
                            if let drag { offset = drag.translation }
                        default:
                            break
                        }
                    }
                    .onEnded { _ in
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.6)) {
                            offset = .zero
                            armed = false
                        }
                    }
            )

            Text("Hold, then drag")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}

/// The long press wins over the tap inside, because it has the higher priority.
struct GlossaryHighPriorityGestureDemo: View {
    @State private var taps = 0
    @State private var holds = 0

    var body: some View {
        VStack(spacing: 10) {
            RoundedRectangle(cornerRadius: 14)
                .fill(Theme.accent.opacity(0.15))
                .frame(width: 190, height: 90)
                .overlay {
                    Text("Both gestures live here")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(Theme.accent)
                }
                .onTapGesture { taps += 1 }
                .highPriorityGesture(
                    LongPressGesture(minimumDuration: 0.35)
                        .onEnded { _ in holds += 1 }
                )

            Text("\(taps) taps · \(holds) long presses")
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)
                .contentTransition(.numericText())
        }
    }
}

struct GlossaryEnvironmentObjectHostDemo: View {
    @StateObject private var counter = GlossaryCounter()

    var body: some View {
        VStack(spacing: 8) {
            GlossaryEnvironmentObjectReader()
                .environmentObject(counter)

            Text("The counter lives in the environment, not in the child")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .frame(width: 210)
        }
    }
}

struct GlossaryEnvironmentObjectReader: View {
    @EnvironmentObject private var counter: GlossaryCounter

    var body: some View {
        VStack(spacing: 8) {
            Text("\(counter.count)")
                .font(.system(size: 38, weight: .bold, design: .rounded))
                .contentTransition(.numericText())

            Button("Add one") {
                withAnimation(.snappy) { counter.count += 1 }
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
    }
}

@Observable
final class GlossaryBindableModel {
    var count = 0
}

struct GlossaryBindableDemo: View {
    @State private var model = GlossaryBindableModel()

    var body: some View {
        GlossaryBindableEditor(model: model)
    }
}

struct GlossaryBindableEditor: View {
    @Bindable var model: GlossaryBindableModel

    var body: some View {
        VStack(spacing: 8) {
            Stepper("Count: \(model.count)", value: $model.count, in: 0...10)
                .fixedSize()

            Text("A binding straight from the observable object")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .frame(width: 210)
        }
    }
}

struct GlossarySceneStorageDemo: View {
    @SceneStorage("demo.scenePage") private var page = 0

    var body: some View {
        VStack(spacing: 10) {
            Picker("Page", selection: $page) {
                Text("One").tag(0)
                Text("Two").tag(1)
                Text("Three").tag(2)
            }
            .pickerStyle(.segmented)
            .frame(width: 230)

            Text("Page \(page + 1) is remembered per scene")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}

struct GlossarySearchToolbarDemo: View {
    @State private var query = ""

    var body: some View {
        NavigationStack {
            List {
                ForEach(["Text", "Image", "Button", "Toggle"], id: \.self) { item in
                    Text(item)
                }
            }
            .navigationTitle("Search")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $query, prompt: "Filter")
            .searchToolbarBehavior(.minimize)
        }
        .frame(height: 220)
        .clipShape(.rect(cornerRadius: 16))
    }
}

struct GlossaryToolbarVisibilityDemo: View {
    @State private var hidden = false

    var body: some View {
        VStack(spacing: 10) {
            NavigationStack {
                Text("The bar above")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(uiColor: .systemGroupedBackground))
                    .navigationTitle("Bars")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbarVisibility(hidden ? .hidden : .automatic, for: .navigationBar)
            }
            .frame(height: 140)
            .clipShape(.rect(cornerRadius: 14))

            Toggle("Hide the navigation bar", isOn: $hidden)
                .fixedSize()
        }
    }
}

struct GlossaryTabBarMinimizeDemo: View {
    var body: some View {
        TabView {
            ScrollView {
                VStack(spacing: 10) {
                    ForEach(0..<18, id: \.self) { index in
                        Text("Row \(index)")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(8)
                            .background(Color.primary.opacity(0.05), in: .rect(cornerRadius: 8))
                    }
                }
                .padding(.horizontal, 10)
            }
            .tabItem { Label("Scroll", systemImage: "arrow.down") }

            Text("Second tab")
                .tabItem { Label("Second", systemImage: "square") }
        }
        .tabBarMinimizeBehavior(.onScrollDown)
        .frame(height: 240)
        .clipShape(.rect(cornerRadius: 16))
    }
}

struct GlossaryZoomTransitionDemo: View {
    @Namespace private var ns

    var body: some View {
        NavigationStack {
            NavigationLink {
                VStack(spacing: 10) {
                    Image(systemName: "sparkles")
                        .font(.system(size: 44))
                        .foregroundStyle(Theme.accent)
                    Text("Grown from the card you tapped")
                        .font(.subheadline)
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(uiColor: .systemGroupedBackground))
                .navigationTitle("Detail")
                .navigationBarTitleDisplayMode(.inline)
                .navigationTransition(.zoom(sourceID: "card", in: ns))
            } label: {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Theme.accent.opacity(0.16))
                    .frame(height: 90)
                    .overlay {
                        Label("Open with a zoom", systemImage: "arrow.up.right")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(Theme.accent)
                    }
                    .matchedTransitionSource(id: "card", in: ns)
                    .padding(16)
            }
            .navigationTitle("Zoom")
            .navigationBarTitleDisplayMode(.inline)
        }
        .frame(height: 230)
        .clipShape(.rect(cornerRadius: 16))
    }
}

struct GlossaryBackgroundExtensionDemo: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    LinearGradient(colors: [.indigo, .pink], startPoint: .top, endPoint: .bottom)
                        .frame(height: 120)
                        .clipShape(.rect(cornerRadius: 16))
                        .backgroundExtensionEffect()

                    ForEach(0..<8, id: \.self) { index in
                        Text("Row \(index)")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(8)
                            .background(Color.primary.opacity(0.05), in: .rect(cornerRadius: 8))
                    }
                }
                .padding(.horizontal, 12)
            }
            .navigationTitle("Extension")
            .navigationBarTitleDisplayMode(.inline)
        }
        .frame(height: 230)
        .clipShape(.rect(cornerRadius: 16))
    }
}

struct GlossaryScrollEdgeDemo: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 8) {
                    ForEach(0..<16, id: \.self) { index in
                        Text("Row \(index)")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(8)
                            .background(Color.primary.opacity(0.05), in: .rect(cornerRadius: 8))
                    }
                }
                .padding(.horizontal, 12)
            }
            .scrollEdgeEffectStyle(.soft, for: .top)
            .navigationTitle("Edge effect")
            .navigationBarTitleDisplayMode(.inline)
        }
        .frame(height: 230)
        .clipShape(.rect(cornerRadius: 16))
    }
}

// MARK: - Images: resizable, fit and fill

/// One symbol in a fixed frame, scaled the way the entry teaches. The frame
/// itself is a slider, so the difference between the three modes shows.
struct GlossaryImageScalingDemo: View {
    enum Mode {
        case resizable, fit, fill
    }

    let mode: Mode

    @State private var side = 110.0
    @State private var clipped = true

    private var image: Image {
        Image(systemName: "photo.artframe")
    }

    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.primary.opacity(0.05))

                content
            }
            .frame(width: side, height: side)
            .clipShape(.rect(cornerRadius: 14))
            .overlay {
                RoundedRectangle(cornerRadius: 14)
                    .strokeBorder(Theme.accent.opacity(0.35), style: StrokeStyle(lineWidth: 1.5, dash: [5, 4]))
            }

            Slider(value: $side, in: 60...170)
                .tint(Theme.accent)
                .frame(width: 210)
        }
    }

    @ViewBuilder
    private var content: some View {
        switch mode {
        case .resizable:
            image
                .resizable()
                .foregroundStyle(Theme.accent)

        case .fit:
            image
                .resizable()
                .scaledToFit()
                .foregroundStyle(Theme.accent)

        case .fill:
            image
                .resizable()
                .scaledToFill()
                .foregroundStyle(Theme.accent)
        }
    }
}

private enum GlossaryFlavour: String, CaseIterable {
    case plain = "Plain"
    case serif = "Serif"
    case rounded = "Rounded"

    var design: Font.Design {
        switch self {
        case .plain: return .default
        case .serif: return .serif
        case .rounded: return .rounded
        }
    }
}

struct GlossaryTagDemo: View {
    @State private var flavour: GlossaryFlavour = .serif

    var body: some View {
        VStack(spacing: 10) {
            Picker("Design", selection: $flavour) {
                ForEach(GlossaryFlavour.allCases, id: \.self) { option in
                    Text(option.rawValue).tag(option)
                }
            }
            .pickerStyle(.segmented)
            .frame(width: 240)

            Text("SwiftUI")
                .font(.system(size: 30, weight: .semibold, design: flavour.design))
                .contentTransition(.interpolate)
                .animation(.snappy, value: flavour)
        }
    }
}

struct GlossaryLabelsHiddenDemo: View {
    @State private var hidden = false

    var body: some View {
        VStack(spacing: 12) {
            Toggle("Notifications", isOn: .constant(true))
                .labelsHidden()
                .tint(Theme.accent)

            Text("The label is \(hidden ? "gone from the drawing, still spoken by VoiceOver" : "drawn above the switch")")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .frame(width: 230)
        }
        .onAppear { hidden = true }
    }
}

struct GlossaryAccentColorDemo: View {
    @State private var warm = true

    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: 10) {
                Button("Save") { }
                    .buttonStyle(.borderedProminent)
                Button("Share") { }
                    .buttonStyle(.bordered)
                Toggle("On", isOn: .constant(true))
                    .labelsHidden()
            }
            .accentColor(warm ? .orange : .indigo)

            Toggle("Warm accent", isOn: $warm)
                .fixedSize()
        }
    }
}
