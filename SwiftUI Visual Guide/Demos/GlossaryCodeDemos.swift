//
//  GlossaryCodeDemos.swift
//  SwiftUI Visual Guide
//
//  Live pictures for cheat sheet entries that used to be code-only: each one
//  renders the effect the entry describes, so the entry has something to go by.
//

import SwiftUI
import Charts

/// `drawingGroup()` flattens a stack into one layer before drawing it.
struct DrawingGroupDemo: View {
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(.pink.opacity(0.85))
                    .frame(width: 84, height: 84)
                    .offset(x: -22)

                Circle()
                    .fill(.indigo.opacity(0.85))
                    .frame(width: 84, height: 84)
                    .offset(x: 22)
            }
            .compositingGroup()
            .drawingGroup()

            Text("One flattened layer, drawn by the GPU")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}

/// `layoutDirectionBehavior(.mirrors)` flips a view in a right-to-left layout.
struct LayoutDirectionDemo: View {
    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 6) {
                Image(systemName: "arrow.right")
                Text("Next")
            }
            .font(.headline)
            .foregroundStyle(Theme.accent)
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(Theme.accent.opacity(0.12), in: .capsule)
            .layoutDirectionBehavior(.mirrors)

            Text("Mirrored in a right-to-left layout")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .environment(\.layoutDirection, .rightToLeft)
    }
}

/// `visualEffect` reads the size a view was given and offsets it accordingly.
struct VisualEffectDemo: View {
    var body: some View {
        VStack(spacing: 8) {
            Text("SwiftUI")
                .font(.system(size: 26, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.accent)
                .padding(14)
                .background(Theme.accent.opacity(0.10), in: .rect(cornerRadius: 14))
                .visualEffect { content, proxy in
                    content.offset(x: proxy.size.width * 0.08)
                }

            Text("Nudged by the width it was given")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }
}

/// `containerRelativeFrame` splits the space into equal parts without a GeometryReader.
struct ContainerRelativeDemo: View {
    private let colours: [Color] = [.indigo, .pink, .teal]

    var body: some View {
        HStack(spacing: 8) {
            ForEach(colours.indices, id: \.self) { index in
                RoundedRectangle(cornerRadius: 10)
                    .fill(colours[index].opacity(0.85))
                    .containerRelativeFrame(.horizontal, count: 3, span: 1, spacing: 8)
                    .frame(height: 56)
            }
        }
        .padding(.horizontal, 12)
    }
}

/// `defaultScrollAnchor(.bottom)` opens a scroll view at its last item.
struct ScrollAnchorDemo: View {
    private let messages = ["Morning", "Lunch", "Afternoon", "Evening", "Night", "Midnight"]

    var body: some View {
        ScrollView {
            VStack(spacing: 6) {
                ForEach(messages, id: \.self) { message in
                    Text(message)
                        .font(.subheadline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Theme.accent.opacity(0.08), in: .rect(cornerRadius: 8))
                }
            }
            .padding(.vertical, 6)
        }
        .defaultScrollAnchor(.bottom)
        .frame(height: 130)
        .clipShape(.rect(cornerRadius: 12))
    }
}

/// `scrollTransition` shrinks a card towards the edges of a scroll view.
struct ScrollTransitionDemo: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(0..<6, id: \.self) { index in
                    RoundedRectangle(cornerRadius: 16)
                        .fill(index.isMultiple(of: 2) ? Color.indigo : .pink)
                        .frame(width: 90, height: 90)
                        .overlay {
                            Text("\(index + 1)")
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                        .scrollTransition { content, phase in
                            content
                                .scaleEffect(phase.isIdentity ? 1 : 0.75)
                                .opacity(phase.isIdentity ? 1 : 0.5)
                        }
                }
            }
            .padding(.horizontal, 12)
        }
        .frame(height: 120)
    }
}

/// `onScrollPhaseChange` reports what the scroll view is doing.
struct ScrollPhaseDemo: View {
    @State private var phase = "idle"

    var body: some View {
        VStack(spacing: 8) {
            ScrollView {
                VStack(spacing: 6) {
                    ForEach(0..<12, id: \.self) { index in
                        Text("Row \(index + 1)")
                            .font(.caption)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Theme.accent.opacity(0.08), in: .rect(cornerRadius: 8))
                    }
                }
                .padding(.vertical, 6)
            }
            .frame(height: 110)
            .onScrollPhaseChange { _, newPhase in
                switch newPhase {
                case .idle: phase = "idle"
                case .tracking: phase = "tracking"
                case .interacting: phase = "interacting"
                case .decelerating: phase = "decelerating"
                case .animating: phase = "animating"
                @unknown default: phase = "unknown"
                }
            }

            Text("Phase: \(phase)")
                .font(.caption2.monospaced())
                .foregroundStyle(.secondary)
        }
    }
}

/// `toolbarBackground` paints the navigation bar behind its title.
struct ToolbarBackgroundDemo: View {
    var body: some View {
        NavigationStack {
            List {
                Text("Pears")
                Text("Plums")
            }
            .navigationTitle("Fruit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.indigo, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
        .frame(height: 150)
        .clipShape(.rect(cornerRadius: 12))
    }
}

/// `popover` anchors a floating panel to the view that opens it.
struct PopoverDemo: View {
    @State private var showing = false

    var body: some View {
        Button("Show popover") {
            showing = true
        }
        .buttonStyle(.bordered)
        .tint(Theme.accent)
        .popover(isPresented: $showing, arrowEdge: .top) {
            VStack(spacing: 6) {
                Text("Popover")
                    .font(.headline)
                Text("Anchored to the view it belongs to.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding(16)
            .presentationCompactAdaptation(.popover)
        }
    }
}

/// `@Namespace` gives two views a shared space for `matchedGeometryEffect`.
struct MatchedGeometryDemo: View {
    @Namespace private var namespace
    @State private var expanded = false

    var body: some View {
        VStack(spacing: 8) {
            if expanded {
                RoundedRectangle(cornerRadius: 18)
                    .fill(.indigo)
                    .frame(width: 180, height: 84)
                    .matchedGeometryEffect(id: "card", in: namespace)
            } else {
                RoundedRectangle(cornerRadius: 10)
                    .fill(.indigo)
                    .frame(width: 70, height: 40)
                    .matchedGeometryEffect(id: "card", in: namespace)
            }

            Text("One card, two sizes")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(height: 120)
        .repeatingAction(every: 1.6) { expanded.toggle() }
        .animation(.snappy, value: expanded)
    }
}

private struct ChartDay: Identifiable {
    let id = UUID()
    let day: String
    let lessons: Int
}/// Charts draws data as a chart, entirely in SwiftUI.
struct ChartsDemo: View {
    private let days: [ChartDay] = [
        ChartDay(day: "Mon", lessons: 3),
        ChartDay(day: "Tue", lessons: 5),
        ChartDay(day: "Wed", lessons: 2),
        ChartDay(day: "Thu", lessons: 6),
        ChartDay(day: "Fri", lessons: 4)
    ]

    var body: some View {
        Chart(days) { day in
            BarMark(
                x: .value("Day", day.day),
                y: .value("Lessons", day.lessons)
            )
            .foregroundStyle(Theme.accent.gradient)
            .cornerRadius(4)
        }
        .frame(height: 150)
        .padding(.horizontal, 12)
    }
}


/// `frame(maxWidth:)` stretches a view across the width it is offered.
struct FrameMaxDemo: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("A fixed row")
                .font(.caption2)
                .foregroundStyle(.secondary)

            HStack(spacing: 6) {
                Image(systemName: "arrow.right")
                Text("Hugs its text")
                    .font(.subheadline.weight(.medium))
            }
            .padding(10)
            .background(Theme.accent.opacity(0.12), in: .rect(cornerRadius: 10))

            Text("With .frame(maxWidth: .infinity)")
                .font(.caption2)
                .foregroundStyle(.secondary)

            HStack(spacing: 6) {
                Image(systemName: "arrow.right")
                Text("Fills the width")
                    .font(.subheadline.weight(.medium))
            }
            .padding(10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.accent.opacity(0.12), in: .rect(cornerRadius: 10))
        }
        .padding(.horizontal, 16)
    }
}

/// `textFieldStyle` decides how a text field draws its own border.
struct TextFieldStyleDemo: View {
    var body: some View {
        VStack(spacing: 10) {
            TextField("Rounded border", text: .constant(""))
                .textFieldStyle(.roundedBorder)

            TextField("Plain", text: .constant(""))
                .textFieldStyle(.plain)

            Text("Two of the system's own styles")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal, 26)
    }
}

/// The card a cheat sheet entry shows when no single picture can demonstrate it.
struct GlossarySignatureCard: View {
    let entry: GlossaryEntry

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 6) {
                Image(systemName: "text.badge.checkmark")
                    .font(.caption2.weight(.semibold))

                Text("SIGNATURE")
                    .font(.caption2.weight(.bold))
                    .tracking(1.2)
            }
            .foregroundStyle(.secondary)

            Text(CodeHighlighter.highlight(entry.signature, scheme: colorScheme))
                .font(.system(size: 12, design: .monospaced))
                .fixedSize(horizontal: false, vertical: true)

            Text("An API- or type-level piece of SwiftUI: it does its work inside a host view, so one thumbnail would not show it. The note and the code below show how it is used.")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.codeBackground(colorScheme), in: .rect(cornerRadius: 14))
        .overlay(alignment: .topTrailing) {
            Image(systemName: "curlybraces")
                .font(.caption.weight(.medium))
                .foregroundStyle(.secondary.opacity(0.5))
                .padding(10)
        }
    }
}


#Preview("Rendering demos") {
    ScrollView {
        VStack(spacing: 24) {
            DrawingGroupDemo()
            LayoutDirectionDemo()
            VisualEffectDemo()
            ContainerRelativeDemo()
            ScrollAnchorDemo()
            ScrollTransitionDemo()
            ScrollPhaseDemo()
            ToolbarBackgroundDemo()
            PopoverDemo()
            MatchedGeometryDemo()
            ChartsDemo()
            FrameMaxDemo()
            TextFieldStyleDemo()
            GlossarySignatureCard(entry: Glossary.entries[0])
        }
        .padding(20)
    }
    .previewStores()
}
