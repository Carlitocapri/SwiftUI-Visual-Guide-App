//
//  InteractiveDemos.swift
//  SwiftUI Visual Guide
//

import SwiftUI

// MARK: - Foundations

struct StackDemo: View {
    let horizontal: Bool
    let spacing: Double

    private let tints: [Color] = [.indigo, .pink, .teal]

    var body: some View {
        Group {
            if horizontal {
                HStack(spacing: CGFloat(spacing)) { squares }
            } else {
                VStack(spacing: CGFloat(spacing)) { squares }
            }
        }
    }

    private var squares: some View {
        ForEach(0..<3, id: \.self) { index in
            RoundedRectangle(cornerRadius: 12)
                .fill(tints[index])
                .frame(width: 52, height: 52)
        }
    }
}

// MARK: - Layout

struct GridDemo: View {
    let columns: Int
    let spacing: Double

    var body: some View {
        LazyVGrid(
            columns: Array(repeating: GridItem(.flexible(), spacing: CGFloat(spacing)), count: columns),
            spacing: CGFloat(spacing)
        ) {
            ForEach(0..<9, id: \.self) { index in
                RoundedRectangle(cornerRadius: 10)
                    .fill(.teal.opacity(0.85))
                    .frame(height: 52)
                    .overlay {
                        Text("\(index + 1)")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(.white)
                    }
            }
        }
        .frame(maxWidth: 300)
    }
}

struct TintCard: View {
    let index: Int

    private let tints: [Color] = [.teal, .indigo, .pink, .orange, .purple, .blue]

    var body: some View {
        RoundedRectangle(cornerRadius: 18)
            .fill(tints[index % tints.count].opacity(0.85))
            .frame(width: 110, height: 140)
            .overlay {
                Text("\(index + 1)")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
            }
    }
}

// MARK: - Controls

struct ButtonDemo: View {
    let cornerRadius: Double
    @State private var taps = 0

    var body: some View {
        VStack(spacing: 18) {
            Button {
                withAnimation(.snappy) { taps += 1 }
            } label: {
                Label("Tapped \(taps)×", systemImage: "hand.tap")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 14)
                    .background(.indigo, in: .rect(cornerRadius: CGFloat(cornerRadius)))
            }
            .buttonStyle(.plain)

            Button("Reset") {
                withAnimation(.snappy) { taps = 0 }
            }
            .buttonStyle(.bordered)
            .tint(.gray)
        }
    }
}

struct ToggleSliderDemo: View {
    @State private var lightsOn = true
    @State private var level = 0.6

    var body: some View {
        VStack(spacing: 22) {
            HStack(spacing: 14) {
                Image(systemName: lightsOn ? "sun.max.fill" : "moon.fill")
                    .font(.title2)
                    .foregroundStyle(lightsOn ? Color.orange : Color.indigo)
                    .frame(width: 30)

                Toggle("Lights", isOn: $lightsOn)
                    .labelsHidden()
                    .tint(.orange)
            }

            Slider(value: $level)
                .tint(.orange)
                .frame(width: 230)

            RoundedRectangle(cornerRadius: 6)
                .fill(.orange)
                .frame(width: CGFloat(220 * level), height: 10)
                .frame(width: 220, alignment: .leading)
        }
    }
}

struct TextFieldDemo: View {
    @State private var name = ""

    var body: some View {
        VStack(spacing: 18) {
            TextField("Your name", text: $name)
                .textFieldStyle(.roundedBorder)
                .autocorrectionDisabled()
                .frame(width: 240)

            Text(name.isEmpty ? "Start typing…" : "Hello, \(name)!")
                .font(.title3.weight(.semibold))
                .foregroundStyle(name.isEmpty ? Color.secondary : Color.primary)
                .animation(.snappy, value: name)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .padding(.horizontal, 20)
        }
    }
}

enum DemoShape: String, CaseIterable, Identifiable {
    case circle, square, capsule

    var id: String { rawValue }
}

struct PickerDemo: View {
    @State private var shape: DemoShape = .circle

    var body: some View {
        VStack(spacing: 22) {
            Picker("Shape", selection: $shape) {
                ForEach(DemoShape.allCases) { option in
                    Text(option.rawValue.capitalized).tag(option)
                }
            }
            .pickerStyle(.segmented)
            .frame(width: 260)

            shapeView
                .fill(.orange)
                .frame(width: 120, height: 120)
        }
    }

    private var shapeView: AnyShape {
        switch shape {
        case .circle: return AnyShape(Circle())
        case .square: return AnyShape(RoundedRectangle(cornerRadius: 6))
        case .capsule: return AnyShape(Capsule())
        }
    }
}

// MARK: - Motion

struct AnimateDemo: View {
    @State private var wide = false

    var body: some View {
        VStack(spacing: 24) {
            RoundedRectangle(cornerRadius: 24)
                .fill(.purple)
                .frame(width: wide ? 250 : 110, height: 118)
                .animation(.easeInOut(duration: 0.45), value: wide)

            Button("Animate") {
                wide.toggle()
            }
            .buttonStyle(.borderedProminent)
            .tint(.purple)
        }
    }
}

struct SpringDemo: View {
    @State private var moved = false

    var body: some View {
        VStack(spacing: 26) {
            Circle()
                .fill(.pink)
                .frame(width: 68, height: 68)
                .offset(x: moved ? 86 : -86)
                .animation(.spring(response: 0.42, dampingFraction: 0.5), value: moved)

            Button("Bounce") {
                moved.toggle()
            }
            .buttonStyle(.bordered)
            .tint(.pink)
        }
    }
}

struct TransitionDemo: View {
    @State private var shown = true

    var body: some View {
        VStack(spacing: 22) {
            ZStack {
                if shown {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(.purple)
                        .frame(width: 210, height: 110)
                        .overlay {
                            Text("Hello")
                                .font(.headline)
                                .foregroundStyle(.white)
                        }
                        .transition(.scale.combined(with: .opacity))
                }
            }
            .frame(height: 120)

            Button(shown ? "Remove" : "Insert") {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                    shown.toggle()
                }
            }
            .buttonStyle(.borderedProminent)
            .tint(.purple)
        }
    }
}

// MARK: - Data

struct StateDemo: View {
    @State private var count = 0

    var body: some View {
        VStack(spacing: 16) {
            Text("\(count)")
                .font(.system(size: 54, weight: .bold, design: .rounded))
                .contentTransition(.numericText())

            HStack(spacing: 14) {
                Button {
                    withAnimation(.snappy) { count -= 1 }
                } label: {
                    Image(systemName: "minus")
                        .font(.title3.bold())
                        .frame(width: 48, height: 42)
                }
                .buttonStyle(.bordered)
                .tint(.blue)

                Button {
                    withAnimation(.snappy) { count += 1 }
                } label: {
                    Image(systemName: "plus")
                        .font(.title3.bold())
                        .frame(width: 48, height: 42)
                }
                .buttonStyle(.borderedProminent)
                .tint(.blue)
            }
        }
    }
}

struct RatingStars: View {
    @Binding var rating: Int

    var body: some View {
        HStack(spacing: 10) {
            ForEach(1...5, id: \.self) { index in
                Image(systemName: index <= rating ? "star.fill" : "star")
                    .font(.title2)
                    .foregroundStyle(.yellow)
                    .onTapGesture { rating = index }
            }
        }
    }
}

struct BindingDemo: View {
    @State private var rating = 3

    var body: some View {
        VStack(spacing: 16) {
            Text(rating >= 4 ? "Loving it" : (rating >= 2 ? "It's okay" : "Not for me"))
                .font(.headline)

            RatingStars(rating: $rating)
                .animation(.snappy, value: rating)
        }
    }
}

struct ForEachDemo: View {
    @State private var favourites: Set<String> = ["Grids"]

    private let items = ["Layers", "Grids", "Motion", "Data"]

    var body: some View {
        VStack(spacing: 10) {
            ForEach(items, id: \.self) { item in
                HStack {
                    Text(item)
                        .font(.subheadline.weight(.medium))
                    Spacer()
                    Button {
                        withAnimation(.snappy) { toggle(item) }
                    } label: {
                        Image(systemName: favourites.contains(item) ? "heart.fill" : "heart")
                            .foregroundStyle(.pink)
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color(uiColor: .secondarySystemBackground), in: .rect(cornerRadius: 14))
            }
        }
        .frame(width: 280)
    }

    private func toggle(_ item: String) {
        if favourites.contains(item) {
            favourites.remove(item)
        } else {
            favourites.insert(item)
        }
    }
}
