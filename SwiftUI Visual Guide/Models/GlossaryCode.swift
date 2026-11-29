//
//  GlossaryCode.swift
//  SwiftUI Visual Guide
//

import Foundation

/// The code behind each live cheat sheet example. Every snippet is generated from
/// the same values the preview renders, so tapping a tile shows the code for it.
enum GlossaryCode {
    typealias Snippet = (DemoValues) -> String

    static func snippet(for entry: String) -> Snippet? {
        switch entry {
        // MARK: - Views
        case "Text":
            return { v in
                """
                Text("\(v.text)")
                    .font(.system(size: \(n(v.fontSize)), weight: .semibold, design: .rounded))
                    .multilineTextAlignment(.center)
                    .padding(20)
                """
            }

        case "Label":
            return { v in
                """
                Label("Favourite", systemImage: "heart.fill")
                    .font(.system(size: \(n(v.fontSize)), weight: .semibold))
                    .foregroundStyle(.indigo)
                """
            }

        case "Image":
            return { v in
                """
                Image(systemName: "\(v.text)")
                    .font(.system(size: \(n(v.fontSize))))
                    .foregroundStyle(.indigo)
                    .symbolRenderingMode(.hierarchical)
                """
            }

        case "ProgressView":
            return { v in
                """
                VStack(spacing: 14) {
                    ProgressView(value: \(n(v.opacity)))
                        .progressViewStyle(.linear)
                        .frame(width: 210)
                    ProgressView()
                }
                """
            }

        case "Divider":
            return { v in
                """
                VStack(spacing: \(n(v.padding))) {
                    Text("Above the rule").font(.subheadline)
                    Divider()
                    Text("Below the rule").font(.subheadline)
                }
                .padding(.horizontal, 40)
                """
            }

        case "Toggle":
            return { _ in
                """
                HStack(spacing: 14) {
                    Image(systemName: on ? "sun.max.fill" : "moon.fill")
                        .font(.title2)
                        .foregroundStyle(on ? .orange : .indigo)

                    Toggle("Lights", isOn: $on)
                        .labelsHidden()
                        .tint(.orange)
                }
                """
            }

        case "Slider":
            return { _ in
                """
                RoundedRectangle(cornerRadius: 6)
                    .fill(.indigo)
                    .frame(width: 210 * level, height: 12)
                    .frame(width: 210, alignment: .leading)

                Slider(value: $level)
                    .tint(.indigo)

                Text(level.formatted(.percent.precision(.fractionLength(0))))
                    .font(.caption.monospacedDigit())
                    .foregroundStyle(.secondary)
                """
            }

        case "Stepper":
            return { _ in
                """
                Stepper("Guests: \\(count)", value: $count, in: 0...10)
                    .font(.subheadline)
                    .fixedSize()
                """
            }

        case "TextField":
            return { _ in
                """
                TextField("Your name", text: $name)
                    .textFieldStyle(.roundedBorder)
                    .autocorrectionDisabled()
                    .frame(width: 240)

                Text(name.isEmpty ? "Start typing…" : "Hello, \\(name)!")
                    .font(.title3.weight(.semibold))
                """
            }

        case "SecureField":
            return { _ in
                """
                SecureField("Password", text: $secret)
                    .textFieldStyle(.roundedBorder)
                    .frame(width: 230)
                """
            }

        case "Menu":
            return { _ in
                """
                Menu("Options") {
                    Button("Rename") { }
                    Button("Duplicate") { }
                    Button("Delete", role: .destructive) { }
                }
                .buttonStyle(.bordered)
                .tint(.indigo)
                """
            }

        case "Link":
            return { _ in
                """
                Link("Open the Apple developer site",
                     destination: URL(string: "https://developer.apple.com")!)
                    .font(.subheadline.weight(.semibold))
                    .padding(10)
                    .background(.indigo.opacity(0.1), in: .rect(cornerRadius: 12))
                """
            }

        // MARK: - Text & typography
        case ".font":
            return { v in
                """
                Text("SwiftUI")
                    .font(.\(pick(["title", "body", "caption"], v.choice)))
                """
            }

        case ".fontWeight":
            return { v in
                """
                Text("SwiftUI")
                    .font(.system(size: 24))
                    .fontWeight(.\(pick(["light", "regular", "semibold", "heavy"], v.choice)))
                """
            }

        case ".fontDesign":
            return { v in
                """
                Text("SwiftUI")
                    .font(.system(size: 24, design: .\(pick(["default", "serif", "rounded", "monospaced"], v.choice))))
                """
            }

        case ".bold":
            return { v in
                let base = """
                Text("SwiftUI")
                    .font(.system(size: 24))
                """
                return v.isOn ? base + "\n    .bold()" : base
            }

        case ".italic":
            return { v in
                let base = """
                Text("SwiftUI")
                    .font(.system(size: 24))
                """
                return v.isOn ? base + "\n    .italic()" : base
            }

        case ".underline":
            return { v in
                """
                Text("SwiftUI")
                    .font(.system(size: 24))
                    .underline(\(v.isOn), color: .blue)
                """
            }

        case ".strikethrough":
            return { v in
                """
                Text("Ship it")
                    .font(.system(size: 24))
                    .strikethrough(\(v.isOn))
                """
            }

        case ".foregroundStyle":
            return { v in
                """
                Text("SwiftUI")
                    .font(.system(size: 24))
                    .foregroundStyle(.\(pick(["primary", "secondary", "gray"], v.choice)))
                """
            }

        case ".kerning":
            return { v in
                """
                Text("SWIFTUI")
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .kerning(\(n(v.kerning)))
                """
            }

        case ".tracking":
            return { v in
                """
                Text("SWIFTUI")
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .tracking(\(n(v.tracking)))
                """
            }

        case ".lineSpacing":
            return { v in
                """
                Text(paragraph)
                    .font(.system(size: 14))
                    .lineSpacing(\(n(v.lineGap)))
                    .frame(width: 150)
                """
            }

        case ".multilineTextAlignment":
            return { v in
                """
                Text(paragraph)
                    .font(.system(size: 14))
                    .multilineTextAlignment(.\(pick(["leading", "center", "trailing"], v.choice)))
                    .frame(width: 150)
                """
            }

        case ".lineLimit":
            return { v in
                """
                Text(paragraph)
                    .font(.system(size: 14))
                    .lineLimit(\(v.count))
                    .frame(width: 150)
                """
            }

        case ".truncationMode":
            return { v in
                """
                Text("SwiftUIVisualGuide.swift")
                    .font(.system(size: 14, design: .monospaced))
                    .lineLimit(1)
                    .truncationMode(.\(pick(["tail", "middle", "head"], v.choice)))
                    .frame(width: 130)
                """
            }

        case ".minimumScaleFactor":
            return { v in
                """
                Text("Responsive headline")
                    .font(.system(size: 24, weight: .semibold, design: .rounded))
                    .lineLimit(1)
                    .minimumScaleFactor(\(n(v.scale)))
                    .frame(width: 130)
                """
            }

        case ".textCase":
            return { v in
                let mode: String
                switch v.choice {
                case 1: mode = ".uppercase"
                case 2: mode = ".lowercase"
                default: mode = "nil"
                }

                return """
                Text("SwiftUI guide")
                    .font(.system(size: 18))
                    .textCase(\(mode))
                """
            }

        // MARK: - Layout
        case "VStack":
            return { v in
                """
                VStack(spacing: \(n(v.spacing))) {
                    RoundedRectangle(cornerRadius: 14).fill(.indigo).frame(width: 56, height: 56)
                    RoundedRectangle(cornerRadius: 14).fill(.pink).frame(width: 56, height: 56)
                }
                """
            }

        case "HStack":
            return { v in
                """
                HStack(spacing: \(n(v.spacing))) {
                    RoundedRectangle(cornerRadius: 14).fill(.indigo).frame(width: 56, height: 56)
                    RoundedRectangle(cornerRadius: 14).fill(.pink).frame(width: 56, height: 56)
                }
                """
            }

        case "ZStack":
            return { v in
                """
                ZStack {
                    Circle().fill(.indigo.opacity(0.85)).frame(width: 90, height: 90)
                    Circle()
                        .fill(.pink.opacity(0.9))
                        .frame(width: 90, height: 90)
                        .offset(x: \(n(v.offsetX)))
                }
                """
            }

        case "LazyVStack":
            return { v in
                """
                ScrollView {
                    LazyVStack(spacing: 8) {
                        ForEach(0..<\(v.count), id: \\.self) { index in
                            Text("Row \\(index + 1)")
                                .font(.subheadline)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.vertical, 6)
                                .padding(.horizontal, 12)
                                .background(Color.primary.opacity(0.04), in: .rect(cornerRadius: 8))
                        }
                    }
                    .padding(.horizontal, 20)
                }
                """
            }

        case "LazyHStack":
            return { v in
                """
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack(spacing: 10) {
                        ForEach(0..<\(v.count), id: \\.self) { index in
                            RoundedRectangle(cornerRadius: 12)
                                .fill(.indigo.opacity(0.8))
                                .frame(width: 70, height: 90)
                        }
                    }
                    .padding(.horizontal, 16)
                }
                """
            }

        case "LazyVGrid":
            return { v in
                """
                LazyVGrid(
                    columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: \(v.count)),
                    spacing: 8
                ) {
                    ForEach(0..<8, id: \\.self) { _ in
                        RoundedRectangle(cornerRadius: 8)
                            .fill(.teal.opacity(0.8))
                            .frame(height: 40)
                    }
                }
                .frame(width: 240)
                """
            }

        case "LazyHGrid":
            return { v in
                """
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHGrid(
                        rows: Array(repeating: GridItem(.flexible(), spacing: 8), count: \(v.count)),
                        spacing: 8
                    ) {
                        ForEach(0..<12, id: \\.self) { _ in
                            RoundedRectangle(cornerRadius: 8)
                                .fill(.teal.opacity(0.8))
                                .frame(width: 56, height: 40)
                        }
                    }
                    .padding(.horizontal, 16)
                }
                """
            }

        case "Grid":
            return { v in
                """
                Grid(horizontalSpacing: \(n(v.spacing)), verticalSpacing: 8) {
                    GridRow {
                        Text("Name").font(.caption.weight(.semibold))
                        Text("Ready").font(.caption)
                    }
                    Divider()
                    GridRow {
                        Text("Build").font(.caption.weight(.semibold))
                        Text("12s").font(.caption)
                    }
                }
                """
            }

        case "ViewThatFits":
            return { v in
                """
                ViewThatFits {
                    Text("Everything fits on one line").font(.subheadline).lineLimit(1)
                    Text("Everything fits in two").font(.subheadline)
                    Text("Fits").font(.subheadline)
                }
                .frame(width: \(n(v.padding)))
                """
            }

        case "Spacer":
            return { v in
                """
                HStack {
                    Circle().fill(.indigo).frame(width: 40, height: 40)
                    Spacer()
                    Circle().fill(.pink).frame(width: 40, height: 40)
                    Spacer()
                    Circle().fill(.teal).frame(width: 40, height: 40)
                }
                .frame(width: \(n(v.padding)))
                """
            }

        case ".padding":
            return { v in
                """
                Text("SwiftUI")
                    .font(.headline)
                    .padding(\(n(v.padding)))
                    .background(.indigo.opacity(0.14), in: .rect(cornerRadius: 12))
                """
            }

        case ".frame":
            return { v in
                """
                Text("SwiftUI")
                    .font(.headline)
                    .frame(width: \(n(v.padding)), height: 100)
                    .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 14))
                """
            }

        case ".fixedSize":
            return { v in
                """
                Text("No room at all")
                    .font(.system(size: 15, weight: .semibold))
                    .frame(width: \(n(v.padding)))
                    .background(.indigo.opacity(0.15), in: .rect(cornerRadius: 10))
                    .fixedSize()
                """
            }

        case ".layoutPriority":
            return { v in
                """
                HStack(spacing: 6) {
                    Text("SwiftUI")
                        .font(.subheadline.weight(.semibold))
                        .lineLimit(1)
                        .layoutPriority(\(n(v.priority)))
                    Text("a long caption that squeezes")
                        .font(.subheadline)
                        .lineLimit(1)
                }
                .frame(width: 170)
                """
            }

        case ".offset":
            return { v in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.pink)
                    .frame(width: 56, height: 56)
                    .offset(x: \(n(v.offsetX)), y: \(n(v.offsetY)))
                """
            }

        case ".position":
            return { v in
                """
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.indigo.opacity(0.12))
                        .frame(width: 180, height: 110)
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.indigo)
                        .frame(width: 40, height: 40)
                        .position(x: \(n(90 + v.offsetX)), y: \(n(55 + v.offsetY)))
                }
                """
            }

        case ".scaleEffect":
            return { v in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.pink)
                    .frame(width: 56, height: 56)
                    .scaleEffect(\(n(v.scale)))
                """
            }

        case ".rotationEffect":
            return { v in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.orange)
                    .frame(width: 56, height: 56)
                    .rotationEffect(.degrees(\(n(v.rotation))))
                """
            }

        case ".rotation3DEffect":
            return { v in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.indigo)
                    .frame(width: 56, height: 56)
                    .rotation3DEffect(.degrees(\(n(v.rotation))), axis: (x: 0, y: 1, z: 0), perspective: 0.7)
                """
            }

        case ".clipped":
            return { v in
                """
                HStack(spacing: 6) {
                    Circle().fill(.indigo).frame(width: 40, height: 40)
                    Circle().fill(.pink).frame(width: 40, height: 40)
                    Circle().fill(.teal).frame(width: 40, height: 40)
                }
                .frame(width: \(n(v.padding)), height: 60)
                .background(.indigo.opacity(0.12), in: .rect(cornerRadius: 8))
                .clipped()
                """
            }

        case ".hidden":
            return { v in
                """
                HStack(spacing: 8) {
                    Circle().fill(.indigo).frame(width: 44, height: 44)
                    Circle().fill(.pink).frame(width: 44, height: 44)\(v.isOn ? ".hidden()" : "")
                    Circle().fill(.teal).frame(width: 44, height: 44)
                }
                """
            }

        case ".aspectRatio":
            return { v in
                """
                RoundedRectangle(cornerRadius: 12)
                    .fill(.indigo)
                    .frame(width: 140, height: 56)
                    .aspectRatio(\(v.isOn ? "1" : "nil"), contentMode: .fit)
                """
            }

        case ".zIndex":
            return { v in
                """
                ZStack {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(.pink)
                        .frame(width: 64, height: 64)
                        .offset(x: -18)
                        .zIndex(\(v.isOn ? 1 : 0))
                    RoundedRectangle(cornerRadius: 14)
                        .fill(.indigo)
                        .frame(width: 64, height: 64)
                        .offset(x: 18)
                        .zIndex(\(v.isOn ? 0 : 1))
                }
                """
            }

        // MARK: - Shapes & effects
        case "Circle":
            return { v in
                """
                Circle()
                    .fill(.indigo)
                    .frame(width: \(n(v.radius)), height: \(n(v.radius)))
                """
            }

        case "RoundedRectangle":
            return { v in
                """
                RoundedRectangle(cornerRadius: \(n(v.radius)))
                    .fill(.pink)
                    .frame(width: 130, height: 90)
                """
            }

        case "Capsule":
            return { v in
                """
                Capsule()
                    .fill(.teal)
                    .frame(width: 130, height: \(n(v.fontSize)))
                """
            }

        case ".clipShape":
            return { v in
                """
                Rectangle()
                    .fill(.indigo)
                    .frame(width: 140, height: 100)
                    .clipShape(.rect(cornerRadius: \(n(v.radius))))
                """
            }

        case ".mask":
            return { v in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.pink)
                    .frame(width: 80, height: 80)
                    .mask {
                        Image(systemName: "\(pick(["heart.fill", "star.fill", "circle.fill"], v.choice))")
                            .font(.system(size: 82))
                    }
                """
            }

        case ".overlay":
            return { v in
                """
                Circle()
                    .fill(.indigo)
                    .frame(width: 120, height: 120)
                    .overlay(alignment: .bottomTrailing) {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: \(n(v.fontSize))))
                            .foregroundStyle(.white, .green)
                    }
                """
            }

        case ".background":
            return { v in
                """
                Text("SwiftUI")
                    .font(.headline)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(.indigo.opacity(0.16), in: .rect(cornerRadius: \(n(v.radius))))
                """
            }

        case ".border":
            return { v in
                """
                RoundedRectangle(cornerRadius: 12)
                    .fill(.indigo.opacity(0.15))
                    .frame(width: 110, height: 76)
                    .border(.indigo, width: \(n(v.lineWidth)))
                """
            }

        case ".shadow":
            return { v in
                """
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(uiColor: .systemBackground))
                    .frame(width: 160, height: 96)
                    .shadow(color: .black.opacity(0.2), radius: \(n(v.shadow)), y: 10)
                """
            }

        case ".blur":
            return { v in
                """
                Text("SwiftUI")
                    .font(.system(size: 26, weight: .semibold, design: .rounded))
                    .blur(radius: \(n(v.blur)))
                """
            }

        case ".compositingGroup":
            return { v in
                let group = v.isOn ? "\n    .compositingGroup()" : ""
                return """
                ZStack {
                    RoundedRectangle(cornerRadius: 14).fill(.indigo).frame(width: 68, height: 68).opacity(0.6)
                    RoundedRectangle(cornerRadius: 14).fill(.pink).frame(width: 68, height: 68).opacity(0.6).offset(x: 28)
                }\(group)
                """
            }

        case ".redacted":
            return { v in
                """
                VStack(alignment: .leading, spacing: 6) {
                    Text("SwiftUI Visual Guide").font(.headline)
                    Text("Placeholders hold the space while content loads.").font(.caption)
                }
                .redacted(reason: \(v.isOn ? ".placeholder" : "[]"))
                """
            }

        case ".symbolRenderingMode":
            return { v in
                """
                Image(systemName: "cloud.sun.rain.fill")
                    .font(.system(size: 52))
                    .foregroundStyle(.teal)
                    .symbolRenderingMode(.\(pick(["monochrome", "hierarchical", "palette", "multicolor"], v.choice)))
                """
            }

        // MARK: - Animation
        case ".transition":
            return { _ in
                """
                ZStack {
                    if shown {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.purple)
                            .frame(width: 66, height: 44)
                            .transition(.scale.combined(with: .opacity))
                    }
                }
                .frame(height: 46)
                .contentShape(Rectangle())
                .onTapGesture {
                    withAnimation(.snappy) { shown.toggle() }
                }
                """
            }

        case ".contentTransition":
            return { _ in
                """
                VStack(spacing: 10) {
                    Text("\\(value)")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .contentTransition(.numericText())

                    Text("Tap to add one")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    withAnimation(.snappy) { value += 1 }
                }
                """
            }

        case ".symbolEffect":
            return { _ in
                """
                VStack(spacing: 10) {
                    Image(systemName: "bell.fill")
                        .font(.system(size: 38))
                        .foregroundStyle(.indigo)
                        .symbolEffect(.bounce, value: taps)

                    Text("Tap the bell")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .contentShape(Rectangle())
                .onTapGesture { taps += 1 }
                """
            }

        case ".animation":
            return { v in
                """
                RoundedRectangle(cornerRadius: 10)
                    .fill(.indigo)
                    .frame(width: wide ? 96 : 44, height: 40)
                    .animation(\(MotionChapter.animationCode(v.choice)), value: wide)
                """
            }

        // MARK: - Colour & appearance
        case "Color":
            return { v in
                """
                RoundedRectangle(cornerRadius: 16)
                    .fill(.\(colour(v.choice)))
                    .frame(width: 110, height: 80)
                """
            }

        case ".opacity":
            return { v in
                """
                HStack(spacing: -30) {
                    Circle().fill(.pink).frame(width: 100, height: 100)
                    Circle()
                        .fill(.indigo)
                        .frame(width: 100, height: 100)
                        .opacity(\(n(v.opacity)))
                }
                """
            }

        case ".brightness":
            return { v in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.pink)
                    .frame(width: 68, height: 68)
                    .brightness(\(n(v.brightness)))
                """
            }

        case ".saturation":
            return { v in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.teal)
                    .frame(width: 68, height: 68)
                    .saturation(\(n(v.saturation)))
                """
            }

        case ".contrast":
            return { v in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.purple)
                    .frame(width: 68, height: 68)
                    .contrast(\(n(v.contrast)))
                """
            }

        case ".grayscale":
            return { v in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.pink)
                    .frame(width: 68, height: 68)
                    .grayscale(\(n(v.opacity)))
                """
            }

        case ".hueRotation":
            return { v in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.teal)
                    .frame(width: 68, height: 68)
                    .hueRotation(.degrees(\(n(v.rotation))))
                """
            }

        case ".colorMultiply":
            return { v in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.teal)
                    .frame(width: 68, height: 68)
                    .colorMultiply(.\(pick(["pink", "indigo", "teal", "orange"], v.choice)))
                """
            }

        case ".colorInvert":
            return { v in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.orange)
                    .frame(width: 68, height: 68)\(v.isOn ? "\n    .colorInvert()" : "")
                """
            }

        case ".blendMode":
            return { v in
                """
                ZStack {
                    Circle().fill(.pink).frame(width: 84, height: 84)
                    Circle()
                        .fill(.indigo)
                        .frame(width: 84, height: 84)
                        .offset(x: 28)
                        .blendMode(.\(pick(["normal", "multiply", "screen", "overlay"], v.choice)))
                }
                """
            }

        case ".tint":
            return { v in
                """
                Button("Continue") { }
                    .buttonStyle(.bordered)
                    .tint(.\(pick(["blue", "orange", "green", "pink"], v.choice)))
                """
            }

        case ".colorScheme":
            return { v in
                """
                ZStack {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Color(uiColor: .systemBackground))
                        .frame(width: 120, height: 70)
                    Text("SwiftUI")
                        .font(.headline)
                        .foregroundStyle(.primary)
                }
                .colorScheme(.\(pick(["light", "dark"], v.choice)))
                """
            }

        // MARK: - Lists & navigation
        case ".toolbar":
            return { _ in
                """
                NavigationStack {
                    Text("Toolbar button tapped \\(taps) times")
                        .font(.subheadline)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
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
                """
            }

        case ".alert":
            return { _ in
                """
                VStack(spacing: 10) {
                    Button("Show alert") {
                        showing = true
                    }
                    .buttonStyle(.bordered)

                    Text("An alert asks first")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .alert("Delete it?", isPresented: $showing) {
                    Button("Cancel", role: .cancel) { }
                    Button("Delete", role: .destructive) { }
                } message: {
                    Text("An alert stops everything until someone chooses.")
                }
                """
            }

        case "Form":
            return { _ in
                """
                Form {
                    TextField("Name", text: $name)
                    Toggle("Notifications", isOn: $notifications)
                }
                .scrollContentBackground(.hidden)
                """
            }

        case "Section":
            return { _ in
                """
                List {
                    Section("First") {
                        ForEach(0..<3, id: \\.self) { index in
                            Text("Row \\(index + 1)")
                        }
                    }
                    Section("Second") {
                        Text("A single row")
                    }
                }
                .listStyle(.insetGrouped)
                """
            }

        case "List":
            return { _ in
                """
                List(items, id: \\.self) { item in
                    Button {
                        selection = item
                    } label: {
                        HStack {
                            Text(item)
                            Spacer()
                            if selection == item {
                                Image(systemName: "checkmark")
                                    .foregroundStyle(.indigo)
                            }
                        }
                    }
                    .buttonStyle(.plain)
                }
                .listStyle(.plain)
                """
            }

        case "NavigationStack":
            return { _ in
                """
                NavigationStack {
                    List {
                        NavigationLink("Open lesson") {
                            VStack(spacing: 10) {
                                Image(systemName: "book.pages")
                                    .font(.title)
                                    .foregroundStyle(.indigo)
                                Text("Pushed screen")
                                    .font(.headline)
                            }
                            .navigationTitle("Lesson")
                            .navigationBarTitleDisplayMode(.inline)
                        }
                    }
                }
                """
            }

        case "NavigationLink":
            return { _ in
                """
                NavigationLink("Open lesson") {
                    VStack(spacing: 10) {
                        Image(systemName: "book.pages")
                            .font(.title)
                            .foregroundStyle(.indigo)
                        Text("Pushed screen")
                            .font(.headline)
                    }
                    .navigationTitle("Lesson")
                    .navigationBarTitleDisplayMode(.inline)
                }
                """
            }

        case "TabView":
            return { _ in
                """
                TabView(selection: $page) {
                    Text("First").tag(0)
                    Text("Second").tag(1)
                    Text("Third").tag(2)
                }
                .tabViewStyle(.page(indexDisplayMode: .always))
                .indexViewStyle(.page(backgroundDisplayMode: .always))
                """
            }

        case ".sheet":
            return { _ in
                """
                Button("Show sheet") {
                    showing = true
                }
                .buttonStyle(.bordered)
                .sheet(isPresented: $showing) {
                    Text("Sheets are modifiers")
                        .font(.headline)
                }
                """
            }

        case "ScrollView":
            return { v in
                """
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(0..<\(v.count), id: \\.self) { index in
                            RoundedRectangle(cornerRadius: 16)
                                .fill(.indigo.opacity(0.2))
                                .frame(width: 96, height: 120)
                        }
                    }
                    .padding(.horizontal, 16)
                }
                """
            }

        case ".listRowInsets":
            return { v in
                """
                List {
                    ForEach(0..<3, id: \\.self) { index in
                        Text("Row \\(index + 1)")
                            .listRowInsets(
                                EdgeInsets(top: 4, leading: \(n(v.padding)), bottom: 4, trailing: \(n(v.padding)))
                            )
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                """
            }

        case ".listRowBackground":
            return { v in
                """
                List {
                    ForEach(0..<3, id: \\.self) { index in
                        Text("Row \\(index + 1)")
                            .listRowBackground(Color.\(colour(v.choice)).opacity(0.22))
                    }
                }
                .listStyle(.insetGrouped)
                .scrollContentBackground(.hidden)
                """
            }

        // MARK: - Interaction
        case ".onTapGesture":
            return { _ in
                """
                VStack(spacing: 8) {
                    Image(systemName: "hand.tap")
                        .font(.title2)
                        .foregroundStyle(.indigo)

                    Text(taps == 0 ? "Tap me" : "Tapped \\(taps)×")
                        .font(.subheadline.weight(.semibold))
                        .contentTransition(.numericText())
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(.indigo.opacity(0.1), in: .rect(cornerRadius: 12))
                .onTapGesture {
                    withAnimation(.snappy) { taps += 1 }
                }
                """
            }

        case ".onLongPressGesture":
            return { _ in
                """
                ZStack {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(pressed ? Color.indigo : Color.indigo.opacity(0.12))

                    Text(pressed ? "Held" : "Hold me")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(pressed ? Color.white : Color.indigo)
                }
                .frame(width: 96, height: 66)
                .onLongPressGesture(
                    minimumDuration: 0.35,
                    perform: { withAnimation(.snappy) { pressed = true } },
                    onPressingChanged: { isPressing in
                        withAnimation(.snappy) { pressed = isPressing }
                    }
                )
                """
            }

        case ".contentShape":
            return { _ in
                """
                HStack {
                    Image(systemName: "hand.tap")
                    Text("Tap anywhere on this row")
                }
                .font(.subheadline)
                .padding()
                .contentShape(Rectangle())
                .onTapGesture { taps += 1 }
                .background(.indigo.opacity(0.1), in: .rect(cornerRadius: 12))
                """
            }

        case ".onAppear":
            return { _ in
                """
                VStack(spacing: 6) {
                    Text("Appeared \\(appearances) times")
                        .font(.subheadline.weight(.semibold))

                    Text("Leave this entry and come back to watch it count again")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .frame(width: 200)
                }
                .onAppear { appearances += 1 }
                """
            }

        case ".disabled":
            return { v in
                """
                Button("Continue") { }
                    .buttonStyle(.borderedProminent)
                    .tint(.indigo)
                    .disabled(\(v.isOn))
                """
            }

        case ".buttonStyle":
            return { v in
                let style = pick(["automatic", "bordered", "borderedProminent", "plain"], v.choice)
                let tint = v.choice == 3 ? "\n    .foregroundStyle(.indigo)" : "\n    .tint(.indigo)"

                return """
                Button("Continue") { }
                    .buttonStyle(.\(style))\(tint)
                """
            }

        case ".labelStyle":
            return { v in
                let style = pick(["titleAndIcon", "titleOnly", "iconOnly"], v.choice)

                return """
                Label("Favourite", systemImage: "heart.fill")
                    .font(.headline)
                    .foregroundStyle(.indigo)
                    .labelStyle(.\(style))
                """
            }

        // MARK: - Accessibility & system
        case ".dynamicTypeSize":
            return { v in
                """
                Text("SwiftUI")
                    .font(.body)
                    .dynamicTypeSize(.\(pick(["xSmall", "large", "accessibility1"], v.choice)))
                """
            }

        case ".controlSize":
            return { v in
                """
                Button("Continue") { }
                    .buttonStyle(.bordered)
                    .tint(.indigo)
                    .controlSize(.\(pick(["small", "regular", "large", "extraLarge"], v.choice)))\(v.choice == 3 ? "\n    .scaleEffect(1.12)" : "")
                """
            }

        // MARK: - Advanced SwiftUI
        case "Gauge":
            return { v in
                """
                Gauge(value: \(n(v.opacity)), in: 0...1) {
                    Text("Level")
                        .font(.caption)
                }
                .gaugeStyle(.accessoryCircularCapacity)
                .tint(.indigo)
                .frame(width: 180)
                """
            }

        case ".sensoryFeedback":
            return { v in
                """
                Button("Tap me") { }
                    .buttonStyle(.borderedProminent)
                    .tint(.indigo)
                    .sensoryFeedback(.impact, trigger: \(v.count))
                """
            }

        default:
            return nil
        }
    }

    // MARK: - Pieces

    private static func n(_ value: Double) -> String {
        Fmt.num(value)
    }

    private static func pick(_ options: [String], _ index: Int) -> String {
        options[min(max(index, 0), options.count - 1)]
    }

    private static func colour(_ index: Int) -> String {
        pick(["indigo", "pink", "teal", "orange", "purple"], index)
    }

    private static let paragraph = "SwiftUI describes the view you want, then lays it out for you."
}
