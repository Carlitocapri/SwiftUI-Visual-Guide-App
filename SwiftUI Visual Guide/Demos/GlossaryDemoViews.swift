//
//  GlossaryDemoViews.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import Observation

// MARK: - Views

struct GlossaryToggleView: View {
    @State private var on = true

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: on ? "sun.max.fill" : "moon.fill")
                .font(.title2)
                .foregroundStyle(on ? Color.orange : Color.indigo)

            Toggle("Lights", isOn: $on)
                .labelsHidden()
                .tint(.orange)
        }
    }
}

struct GlossarySliderView: View {
    @State private var level = 0.4

    var body: some View {
        VStack(spacing: 14) {
            RoundedRectangle(cornerRadius: 6)
                .fill(.indigo)
                .frame(width: CGFloat(210 * level), height: 12)
                .frame(width: 210, alignment: .leading)

            Slider(value: $level)
                .tint(Theme.accent)
                .frame(width: 220)

            Text(level.formatted(.percent.precision(.fractionLength(0))))
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)
        }
    }
}

struct GlossaryListView: View {
    private let items: [(String, String)] = [
        ("Text", "textformat"),
        ("Image", "photo"),
        ("Button", "hand.tap")
    ]

    var body: some View {
        List {
            Section("Views") {
                ForEach(items, id: \.0) { item in
                    Label(item.0, systemImage: item.1)
                }
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
    }
}

struct GlossaryNavigationDemo: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 8) {
                Image(systemName: "rectangle.stack")
                    .font(.title)
                    .foregroundStyle(Theme.accent)

                Text("A stack of screens")
                    .font(.subheadline.weight(.semibold))

                Text("This bar and the push animation come from NavigationStack.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(uiColor: .systemBackground))
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct GlossaryTabDemo: View {
    @State private var page = 0

    var body: some View {
        TabView(selection: $page) {
            pageView(title: "First", tint: .indigo).tag(0)
            pageView(title: "Second", tint: .pink).tag(1)
            pageView(title: "Third", tint: .teal).tag(2)
        }
        .tabViewStyle(.page(indexDisplayMode: .always))
        .indexViewStyle(.page(backgroundDisplayMode: .always))
    }

    private func pageView(title: String, tint: Color) -> some View {
        VStack(spacing: 6) {
            Text(title)
                .font(.headline)
            Text("Swipe or tap the dots")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(tint.opacity(0.14))
    }
}

// MARK: - Modifiers

struct GlossaryTaskView: View {
    @State private var status: String?
    @State private var attempt = 0

    var body: some View {
        VStack(spacing: 10) {
            if let status {
                Label(status, systemImage: "checkmark.circle.fill")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.green)
            } else {
                ProgressView()
                Text("Loading when the view appears…")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Button("Reload") {
                status = nil
                attempt += 1
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
        .task(id: attempt) {
            try? await Task.sleep(for: .seconds(1))
            status = "Loaded after a moment"
        }
    }
}

// MARK: - State & data

struct GlossaryEnvironmentView: View {
    @Environment(\.colorScheme) private var scheme
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        VStack(spacing: 6) {
            Text("colorScheme")
                .font(.caption2.weight(.semibold))
                .foregroundStyle(.secondary)

            Text(scheme == .dark ? "dark" : "light")
                .font(.title3.weight(.semibold))

            Text("type size: \(String(describing: typeSize))")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .lineLimit(1)
        }
    }
}

final class GlossaryCounter: ObservableObject {
    @Published var count = 0
}

struct GlossaryStateObjectView: View {
    @StateObject private var counter = GlossaryCounter()

    var body: some View {
        VStack(spacing: 12) {
            Text("\(counter.count)")
                .font(.system(size: 44, weight: .bold, design: .rounded))
                .contentTransition(.numericText())

            Button("Add one") {
                withAnimation(.snappy) { counter.count += 1 }
            }
            .buttonStyle(.borderedProminent)
            .tint(Theme.accent)
        }
    }
}

struct GlossaryIdentityCounter: View {
    @State private var count = 0

    var body: some View {
        Button {
            count += 1
        } label: {
            Text("Tapped \(count)×")
                .font(.subheadline.weight(.semibold))
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(Theme.accent.opacity(0.12), in: .rect(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }
}

struct GlossaryIDView: View {
    @State private var seed = 0

    var body: some View {
        VStack(spacing: 12) {
            GlossaryIdentityCounter()
                .id(seed)

            Button("New identity") {
                withAnimation(.snappy) { seed += 1 }
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
    }
}


// MARK: - More views

struct GlossaryStepperView: View {
    @State private var count = 3

    var body: some View {
        Stepper("Guests: \(count)", value: $count, in: 0...10)
            .font(.subheadline)
            .fixedSize()
    }
}

struct GlossarySecureFieldView: View {
    @State private var secret = ""

    var body: some View {
        SecureField("Password", text: $secret)
            .textFieldStyle(.roundedBorder)
            .frame(width: 230)
    }
}

struct GlossaryTextEditorView: View {
    @State private var notes = "SwiftUI gets out of the way."

    var body: some View {
        TextEditor(text: $notes)
            .font(.body)
            .scrollContentBackground(.hidden)
            .padding(6)
            .frame(width: 240, height: 130)
            .background(Color(uiColor: .secondarySystemBackground), in: .rect(cornerRadius: 10))
    }
}

struct GlossaryDatePickerView: View {
    @State private var date = Date()

    var body: some View {
        DatePicker("Day", selection: $date, displayedComponents: .date)
            .datePickerStyle(.compact)
            .fixedSize()
    }
}

// MARK: - Interaction

struct GlossaryDragView: View {
    @State private var offset: CGSize = .zero

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 14)
                .fill(Theme.accent)
                .frame(width: 68, height: 68)
                .offset(offset)
                .gesture(
                    DragGesture()
                        .onChanged { offset = $0.translation }
                        .onEnded { _ in
                            withAnimation(.spring(response: 0.35, dampingFraction: 0.6)) {
                                offset = .zero
                            }
                        }
                )
        }
        .frame(width: 230, height: 150)
    }
}

struct GlossaryHitTestingView: View {
    @State private var taps = 0

    var body: some View {
        ZStack {
            Button("Tap the card") {
                taps += 1
            }
            .buttonStyle(.borderedProminent)
            .tint(Theme.accent)

            RoundedRectangle(cornerRadius: 14)
                .fill(Theme.accent.opacity(0.18))
                .frame(width: 220, height: 84)
                .allowsHitTesting(false)

            Text("\(taps) taps")
                .font(.caption.weight(.semibold))
                .offset(y: -52)
        }
        .frame(height: 130)
    }
}

// MARK: - Data

struct GlossaryObservedView: View {
    @ObservedObject var model: GlossaryCounter

    var body: some View {
        VStack(spacing: 10) {
            Text("\(model.count)")
                .font(.system(size: 40, weight: .bold, design: .rounded))
                .contentTransition(.numericText())

            Button("Add one") {
                withAnimation(.snappy) { model.count += 1 }
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
    }
}

struct GlossaryObservedHost: View {
    @StateObject private var model = GlossaryCounter()

    var body: some View {
        GlossaryObservedView(model: model)
    }
}

struct GlossaryEnvironmentObjectView: View {
    @EnvironmentObject var counter: GlossaryCounter

    var body: some View {
        VStack(spacing: 10) {
            Text("\(counter.count)")
                .font(.system(size: 40, weight: .bold, design: .rounded))
                .contentTransition(.numericText())

            Button("Add one") {
                withAnimation(.snappy) { counter.count += 1 }
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
    }
}

struct GlossaryEnvironmentObjectHost: View {
    @StateObject private var counter = GlossaryCounter()

    var body: some View {
        GlossaryEnvironmentObjectView()
            .environmentObject(counter)
    }
}

@Observable final class GlossaryObservableModel {
    var count = 0
}

struct GlossaryObservableView: View {
    @State private var model = GlossaryObservableModel()

    var body: some View {
        VStack(spacing: 10) {
            Text("\(model.count)")
                .font(.system(size: 40, weight: .bold, design: .rounded))
                .contentTransition(.numericText())

            Button("Add one") {
                withAnimation(.snappy) { model.count += 1 }
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
    }
}

struct GlossaryOnAppearView: View {
    @State private var appearances = 0

    var body: some View {
        VStack(spacing: 6) {
            Text("Appeared \(appearances) times")
                .font(.subheadline.weight(.semibold))

            Text("Leave this entry and come back to watch it count again")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .frame(width: 200)
        }
        .onAppear { appearances += 1 }
    }
}

struct GlossaryOnChangeView: View {
    @State private var value = 0
    @State private var history: [String] = []

    var body: some View {
        VStack(spacing: 10) {
            Button("Change (\(value))") {
                value += 1
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)

            Text(history.isEmpty ? "No change yet" : history.joined(separator: ", "))
                .font(.caption.monospaced())
                .foregroundStyle(.secondary)
                .lineLimit(2)
                .multilineTextAlignment(.center)
                .frame(width: 200)
        }
        .onChange(of: value) { oldValue, newValue in
            if history.count >= 4 {
                history.removeFirst()
            }
            history.append("\(oldValue)→\(newValue)")
        }
    }
}

struct GlossaryFocusView: View {
    @State private var name = ""
    @FocusState private var focused: Bool

    var body: some View {
        VStack(spacing: 12) {
            TextField("Your name", text: $name)
                .textFieldStyle(.roundedBorder)
                .focused($focused)
                .frame(width: 220)

            Button(focused ? "Dismiss keyboard" : "Focus the field") {
                focused.toggle()
            }
            .buttonStyle(.bordered)
            .tint(Theme.accent)
        }
    }
}

struct GlossaryPickerStyleView: View {
    @State private var shape = DemoShape.circle
    @State private var style = 0

    private let styles = ["Segmented", "Menu"]

    var body: some View {
        VStack(spacing: 12) {
            Picker("Style", selection: $style) {
                ForEach(styles.indices, id: \.self) { index in
                    Text(styles[index]).tag(index)
                }
            }
            .pickerStyle(.segmented)
            .frame(width: 220)

            Group {
                if style == 1 {
                    Picker("Shape", selection: $shape) {
                        ForEach(DemoShape.allCases, id: \.self) { option in
                            Text(option.title).tag(option)
                        }
                    }
                    .pickerStyle(.menu)
                } else {
                    Picker("Shape", selection: $shape) {
                        ForEach(DemoShape.allCases, id: \.self) { option in
                            Text(option.title).tag(option)
                        }
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 240)
                }
            }
            .tint(Theme.accent)

            shape.shape
                .fill(Theme.accent)
                .frame(width: shape.size.width * 0.6, height: shape.size.height * 0.6)
                .animation(.snappy, value: shape)
        }
    }
}


struct GlossaryButtonBorderShapeView: View {
    @State private var shape = DemoBorderShape.rounded

    var body: some View {
        VStack(spacing: 14) {
            Picker("Shape", selection: $shape) {
                ForEach(DemoBorderShape.allCases, id: \.self) { option in
                    Text(option.title).tag(option)
                }
            }
            .pickerStyle(.segmented)
            .frame(width: 240)

            Button("Tap me") { }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(shape.borderShape(radius: 12))
                .controlSize(.large)
                .tint(Theme.accent)
                .animation(.snappy, value: shape)
        }
    }
}


#Preview("Cheat sheet demos") {
    ScrollView {
        VStack(spacing: 24) {
            GlossaryToggleView()
            GlossarySliderView()
            GlossaryListView()
            GlossaryNavigationDemo()
            GlossaryTabDemo()
            GlossaryTaskView()
            GlossaryEnvironmentView()
            GlossaryStateObjectView()
            GlossaryIdentityCounter()
            GlossaryIDView()
            GlossaryStepperView()
            GlossarySecureFieldView()
            GlossaryTextEditorView()
            GlossaryDatePickerView()
            GlossaryDragView()
            GlossaryHitTestingView()
            GlossaryObservedHost()
            GlossaryEnvironmentObjectHost()
            GlossaryObservableView()
            GlossaryOnAppearView()
            GlossaryOnChangeView()
            GlossaryFocusView()
            GlossaryPickerStyleView()
            GlossaryButtonBorderShapeView()
        }
        .padding(20)
    }
    .previewStores()
}
