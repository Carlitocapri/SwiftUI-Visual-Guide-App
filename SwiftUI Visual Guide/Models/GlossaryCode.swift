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

        case "TextEditor":
            return { _ in
                """
                TextEditor(text: $notes)
                    .font(.body)
                    .scrollContentBackground(.hidden)
                    .padding(6)
                    .frame(width: 240, height: 130)
                    .background(Color(uiColor: .secondarySystemBackground), in: .rect(cornerRadius: 10))
                """
            }

        case "DatePicker":
            return { _ in
                """
                DatePicker("Day", selection: $date, displayedComponents: .date)
                    .datePickerStyle(.compact)
                    .fixedSize()
                """
            }

        case "GeometryReader":
            return { v in
                """
                GeometryReader { proxy in
                    VStack(spacing: 4) {
                        Text("\\(Int(proxy.size.width)) × \\(Int(proxy.size.height))")
                            .font(.title3.weight(.semibold))
                        Text("the space I was given")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.indigo.opacity(0.08), in: .rect(cornerRadius: 12))
                }
                .padding(\(n(v.padding)))
                """
            }

        case "Rectangle":
            return { v in
                """
                Rectangle()
                    .fill(.indigo)
                    .frame(width: \(n(v.padding)), height: 100)
                """
            }

        case "Ellipse":
            return { v in
                """
                Ellipse()
                    .fill(.teal)
                    .frame(width: \(n(v.padding)), height: 110)
                """
            }

        case "UnevenRoundedRectangle":
            return { v in
                """
                UnevenRoundedRectangle(topLeadingRadius: \(n(v.radius)), bottomTrailingRadius: \(n(v.radius / 4)))
                    .fill(.indigo)
                    .frame(width: 170, height: 100)
                """
            }

        case "Group":
            return { _ in
                """
                Group {
                    Text("One").font(.headline)
                    Text("Two").font(.headline)
                    Text("Three").font(.headline)
                }
                .foregroundStyle(.indigo)
                """
            }

        case "ShareLink":
            return { _ in
                """
                ShareLink(item: "SwiftUI Visual Guide") {
                    Label("Share", systemImage: "square.and.arrow.up")
                        .font(.headline)
                }
                .buttonStyle(.borderedProminent)
                .tint(.indigo)
                """
            }

        case "ColorPicker":
            return { _ in
                """
                HStack(spacing: 12) {
                    Text("Accent")
                        .font(.subheadline)

                    ColorPicker("Accent", selection: .constant(Color.indigo))
                        .labelsHidden()
                }
                """
            }

        case "PasteButton":
            return { _ in
                """
                PasteButton(payloadType: String.self) { _ in }
                    .buttonBorderShape(.capsule)
                    .tint(.indigo)
                """
            }

        case "ContentUnavailableView":
            return { _ in
                """
                ContentUnavailableView(
                    "No results",
                    systemImage: "magnifyingglass",
                    description: Text("Try another search.")
                )
                """
            }

        case "TimelineView":
            return { _ in
                """
                TimelineView(.animation) { context in
                    Text(context.date.formatted(.dateTime.second()))
                        .font(.system(size: 46, weight: .bold, design: .rounded))
                        .monospacedDigit()
                }
                """
            }

        case "MeshGradient":
            return { _ in
                """
                MeshGradient(
                    width: 3,
                    height: 3,
                    points: [
                        SIMD2<Float>(0, 0), SIMD2<Float>(0.5, 0), SIMD2<Float>(1, 0),
                        SIMD2<Float>(0, 0.5), SIMD2<Float>(0.5, 0.5), SIMD2<Float>(1, 0.5),
                        SIMD2<Float>(0, 1), SIMD2<Float>(0.5, 1), SIMD2<Float>(1, 1)
                    ],
                    colors: [
                        .indigo, .purple, .pink,
                        .blue, .teal, .orange,
                        .yellow, .green, .mint
                    ]
                )
                .frame(width: 240, height: 160)
                .clipShape(.rect(cornerRadius: 18))
                """
            }

        case ".glassEffect":
            return { _ in
                """
                HStack(spacing: 10) {
                    Image(systemName: "sparkles")
                    Text("Liquid Glass")
                }
                .font(.headline)
                .foregroundStyle(.white)
                .padding(.horizontal, 22)
                .padding(.vertical, 12)
                .glassEffect(.regular, in: .capsule)
                """
            }

        case "GlassEffectContainer":
            return { _ in
                """
                ZStack {
                    LinearGradient(colors: [.teal, .indigo, .purple],
                                   startPoint: .top,
                                   endPoint: .bottom)
                        .frame(width: 250, height: 140)
                        .clipShape(.rect(cornerRadius: 20))

                    GlassEffectContainer(spacing: 16) {
                        HStack(spacing: 16) {
                            Image(systemName: "square.and.pencil")
                                .font(.title2)
                                .foregroundStyle(.white)
                                .padding(16)
                                .glassEffect(.regular, in: .circle)

                            Image(systemName: "heart.fill")
                                .font(.title2)
                                .foregroundStyle(.pink)
                                .padding(16)
                                .glassEffect(.regular, in: .circle)
                        }
                    }
                }
                """
            }

        case ".buttonStyle(.glass)":
            return { _ in
                """
                ZStack {
                    LinearGradient(colors: [.pink, .indigo, .teal],
                                   startPoint: .topLeading,
                                   endPoint: .bottomTrailing)
                        .frame(width: 250, height: 120)
                        .clipShape(.rect(cornerRadius: 20))

                    Button("Glass button") { }
                        .font(.headline)
                        .padding(.horizontal, 22)
                        .padding(.vertical, 12)
                        .buttonStyle(.glass)
                }
                """
            }

        case ".buttonStyle(.glassProminent)":
            return { _ in
                """
                ZStack {
                    LinearGradient(colors: [.orange, .pink, .purple],
                                   startPoint: .topLeading,
                                   endPoint: .bottomTrailing)
                        .frame(width: 250, height: 120)
                        .clipShape(.rect(cornerRadius: 20))

                    Button("Continue") { }
                        .font(.headline)
                        .padding(.horizontal, 22)
                        .padding(.vertical, 12)
                        .buttonStyle(.glassProminent)
                        .tint(.indigo)
                }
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

                case ".monospacedDigit":
                return { _ in
                """
                VStack(spacing: 10) {
                    Text("\\(count).\\(count % 10)\\(count % 7)")
                        .font(.system(size: 40, weight: .bold, design: .rounded))
                        .monospacedDigit()
                        .contentTransition(.numericText())

                    Button("Add 11") {
                        withAnimation(.snappy) { count += 11 }
                    }
                    .buttonStyle(.bordered)
                    .tint(.indigo)
                }
                """
                }

                case ".autocorrectionDisabled":
                return { _ in
                """
                VStack(spacing: 8) {
                    TextField("SwiftUI", text: .constant("SwiftUI"))
                        .textFieldStyle(.roundedBorder)
                        .autocorrectionDisabled()

                    Text("Auto-correct is off here.")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .frame(width: 220)
                """
                }

                case ".textInputAutocapitalization":
                return { _ in
                """
                VStack(spacing: 8) {
                    TextField("Username", text: .constant("ada.lovelace"))
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.never)

                    Text("Every letter stays lower case.")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .frame(width: 220)
                """
                }

                case ".keyboardType":
                return { _ in
                """
                VStack(spacing: 8) {
                    TextField("you@example.com", text: .constant(""))
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.emailAddress)

                    Text("Tap it: the keyboard shows @ and .")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .frame(width: 220)
                """
                }

                case ".submitLabel":
                return { _ in
                """
                VStack(spacing: 8) {
                    TextField("Search", text: .constant(""))
                        .textFieldStyle(.roundedBorder)
                        .submitLabel(.search)

                    Text("The return key reads Search.")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .frame(width: 220)
                """
                }

                case ".textContentType":
                return { _ in
                """
                VStack(spacing: 8) {
                    TextField("Email", text: .constant(""))
                        .textFieldStyle(.roundedBorder)
                        .textContentType(.emailAddress)

                    Text("iOS can offer autofill for this field.")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .frame(width: 220)
                """
                }

                case ".textSelection":
                return { _ in
                """
                Text("Press and hold to copy this line.")
                    .font(.subheadline)
                    .textSelection(selectable ? .enabled : .disabled)
                """
                }

                case ".onSubmit":
                return { _ in
                """
                VStack(spacing: 8) {
                    TextField("Type and press return", text: .constant(""))
                        .textFieldStyle(.roundedBorder)
                        .onSubmit { }

                    Text("Return runs the closure, with no button.")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .frame(width: 220)
                """
                }

                case ".fontWidth":
                return { v in
                """
                Text("SwiftUI")
                    .font(.system(size: 26, weight: .semibold))
                    .fontWidth(.\\(pick(["condensed", "standard", "expanded"], v.choice)))
                """
                }

                case ".baselineOffset":
                return { v in
                """
                Text("H₂O").font(.system(size: 30))
                    + Text("  baseline ").font(.system(size: 26))
                    + Text("shifted")
                        .font(.system(size: 26))
                        .baselineOffset(\(n(v.padding)))
                """
                }

                case ".allowsTightening":
                return { _ in
                """
                Text("A long line that has to fit")
                    .font(.system(size: 17, weight: .semibold))
                    .lineLimit(1)
                    .allowsTightening(tightens)
                    .frame(width: width)
                """
                }

                case ".monospaced":
                return { _ in
                """
                Text("1,204.56")
                    .font(.system(size: 26))
                    .monospaced()
                """
                }

                case ".flipsForRightToLeftLayoutDirection":
                return { _ in
                """
                HStack(spacing: 8) {
                    Text("Next").font(.headline)
                    Image(systemName: "chevron.right")
                }
                .foregroundStyle(.indigo)
                .flipsForRightToLeftLayoutDirection(flips)
                """
                }

                case ".lineLimit(reservesSpace:)":
                return { _ in
                """
                Text("Two lines reserved")
                    .font(.subheadline)
                    .lineLimit(lines, reservesSpace: true)
                    .frame(width: 180, alignment: .leading)
                """
                }

                case ".frame(minIdealMax)":
                return { _ in
                """
                Text("Fills the width")
                    .font(.subheadline)
                    .padding(.vertical, 10)
                    .frame(minWidth: 100, idealWidth: ideal, maxWidth: .infinity)
                    .background(.indigo.opacity(0.12), in: .rect(cornerRadius: 10))
                """
                }

                case ".padding(edges)":
                return { _ in
                """
                Text("Horizontal only")
                    .font(.subheadline)
                    .padding(.horizontal, padding)
                    .background(.indigo.opacity(0.14), in: .rect(cornerRadius: 10))
                """
                }

                // MARK: - Layout
                case ".contentMargins":
                return { _ in
                """
                ScrollView {
                    VStack(spacing: 8) {
                        ForEach(0..<6, id: \\.self) { index in
                            Text("Row \\(index + 1)")
                        }
                    }
                }
                .contentMargins(.horizontal, margins, for: .scrollContent)
                """
                }

                case ".safeAreaPadding":
                return { _ in
                """
                VStack {
                    Text("Padded from the safe area")
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .safeAreaPadding(.horizontal, padding)
                .frame(height: 110)
                .background(.indigo.opacity(0.10))
                """
                }

                case ".scrollIndicators":
                return { _ in
                """
                ScrollView {
                    VStack(spacing: 8) {
                        ForEach(0..<10, id: \\.self) { index in
                            Text("Row \\(index + 1)").font(.subheadline)
                        }
                    }
                }
                .scrollIndicators(.hidden)
                .frame(height: 170)
                """
                }

                case ".scrollClipDisabled":
                return { _ in
                """
                ScrollView {
                    HStack(spacing: 10) {
                        ForEach(0..<5, id: \\.self) { _ in
                            RoundedRectangle(cornerRadius: 14)
                                .fill(.indigo)
                                .frame(width: 70, height: 70)
                                .shadow(color: .black.opacity(0.35), radius: 10, y: 6)
                        }
                    }
                    .padding(.vertical, 14)
                }
                .scrollClipDisabled(!clips)
                """
                }

                case ".scrollTargetLayout":
                return { _ in
                """
                ScrollView(.horizontal) {
                    LazyHStack(spacing: 12) {
                        ForEach(0..<6, id: \\.self) { index in
                            RoundedRectangle(cornerRadius: 16)
                                .fill(.indigo)
                                .frame(width: 130, height: 110)
                        }
                    }
                    .scrollTargetLayout()
                    .padding(.horizontal, 20)
                }
                .scrollTargetBehavior(.viewAligned)
                .frame(height: 130)
                """
                }

                case ".containerShape":
                return { _ in
                """
                HStack(spacing: 10) {
                    Image(systemName: "heart.fill")
                    Text("Clipped to the container")
                }
                .foregroundStyle(.white)
                .padding(14)
                .frame(maxWidth: .infinity)
                .background(.pink)
                .containerShape(.rect(cornerRadius: radius))
                """
                }

                case ".fill":
                return { v in
                """
                Circle()
                    .fill(.\\(pick(["indigo", "pink", "teal", "orange", "purple"], v.choice)))
                    .frame(width: 110, height: 110)
                """
                }

                case ".stroke":
                return { v in
                """
                Circle()
                    .stroke(.indigo, lineWidth: \(n(v.lineWidth)))
                    .frame(width: 110, height: 110)
                """
                }

                case ".strokeBorder":
                return { v in
                """
                Circle()
                    .strokeBorder(.teal, lineWidth: \(n(v.lineWidth)))
                    .frame(width: 110, height: 110)
                """
                }

                case ".trim":
                return { v in
                """
                Circle()
                    .trim(from: 0, to: \(n(v.opacity)))
                    .stroke(.indigo, style: StrokeStyle(lineWidth: 12, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .frame(width: 110, height: 110)
                """
                }

                case ".inset":
                return { v in
                """
                ZStack {
                    Circle().fill(.indigo).frame(width: 120, height: 120)
                    Circle().inset(by: \(n(v.padding))).fill(.pink)
                }
                """
                }

                case ".shadow(color:radius:x:y:)":
                return { v in
                """
                RoundedRectangle(cornerRadius: 18)
                    .fill(Color(uiColor: .systemBackground))
                    .frame(width: 160, height: 96)
                    .shadow(color: .black.opacity(0.28), radius: \(n(v.shadow)), x: 6, y: 10)
                """
                }

                case ".mask(alignment:)":
                return { _ in
                """
                LinearGradient(colors: [.indigo, .pink], startPoint: .top, endPoint: .bottom)
                    .frame(width: 160, height: 120)
                    .mask(alignment: .bottom) {
                        RoundedRectangle(cornerRadius: 20).frame(height: 70)
                    }
                """
                }

                case ".blur(radius:opaque:)":
                return { v in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.teal)
                    .frame(width: 90, height: 90)
                    .blur(radius: \(n(v.blur)), opaque: true)
                """
                }

                case ".symbolVariant":
                return { _ in
                """
                HStack(spacing: 18) {
                    Image(systemName: "heart").font(.system(size: 34))
                    Image(systemName: "heart")
                        .font(.system(size: 34))
                        .symbolVariant(.fill)
                }
                .foregroundStyle(.pink)
                """
                }

                case ".imageScale":
                return { _ in
                """
                Label("An icon and its title", systemImage: "star.fill")
                    .font(.headline)
                    .imageScale(.large)
                    .foregroundStyle(.indigo)
                """
                }

                case ".luminanceToAlpha":
                return { _ in
                """
                ZStack {
                    LinearGradient(colors: [.white, .black], startPoint: .top, endPoint: .bottom)
                        .frame(width: 150, height: 130)
                    Image(systemName: "swift")
                        .font(.system(size: 74))
                        .foregroundStyle(.indigo)
                        .luminanceToAlpha()
                }
                """
                }

                case "LinearGradient":
                return { _ in
                """
                RoundedRectangle(cornerRadius: 18)
                    .fill(LinearGradient(colors: [.indigo, .pink],
                                         startPoint: .topLeading,
                                         endPoint: .bottomTrailing))
                    .frame(width: 200, height: 120)
                """
                }

                case "RadialGradient":
                return { v in
                """
                Circle()
                    .fill(RadialGradient(colors: [.white, .indigo],
                                         center: .center,
                                         startRadius: 0,
                                         endRadius: \(n(v.padding))))
                    .frame(width: 150, height: 150)
                """
                }

                case "AngularGradient":
                return { _ in
                """
                Circle()
                    .fill(AngularGradient(colors: [.pink, .teal, .orange, .pink],
                                          center: .center))
                    .frame(width: 140, height: 140)
                """
                }

                case ".frame(maxWidth:)":
                return { _ in
                """
                VStack(spacing: 8) {
                    Text("Hugs its text")
                        .padding(10)
                        .background(.indigo.opacity(0.12), in: .rect(cornerRadius: 10))

                    Text("Fills the width")
                        .padding(10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.indigo.opacity(0.12), in: .rect(cornerRadius: 10))
                }
                .frame(width: offered)
                """
            }

                case ".ignoresSafeArea":
                return { _ in
                """
                ZStack {
                    // The screen the content sits on.
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.primary.opacity(0.06))

                    // A strip behind the word, or the whole screen.
                    RoundedRectangle(cornerRadius: ignore ? 16 : 12)
                        .fill(Color.orange)
                        .frame(
                            width: ignore ? proxy.size.width : 160,
                            height: ignore ? proxy.size.height : 46
                        )

                    Text("Content")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(ignore ? .white : .primary)
                }
                .clipShape(.rect(cornerRadius: 16))

                Toggle("ignoresSafeArea", isOn: $ignore)
                    .font(.caption.weight(.semibold))
                    .fixedSize()
                """
            }

                case ".safeAreaInset":
                return { _ in
                """
                Text("Content")
                    .font(.subheadline)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .safeAreaInset(edge: .bottom, spacing: 0) {
                        Text("Pinned bar")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(.indigo)
                    }
                """
                }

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

        // MARK: - Styles
        case ".progressViewStyle":
            return { _ in
                """
                ProgressView(value: progress)
                    .progressViewStyle(.circular)
                    .tint(.indigo)

                ProgressView(value: progress)
                    .progressViewStyle(.linear)
                    .frame(width: 210)
                """
            }

        case ".toggleStyle":
            return { _ in
                """
                VStack(spacing: 12) {
                    Toggle("Switch", isOn: .constant(true)).toggleStyle(.switch)
                    Toggle("Button", isOn: .constant(true)).toggleStyle(.button)
                }
                .padding(12)
                """
            }

        case ".datePickerStyle":
            return { _ in
                """
                DatePicker("Day", selection: .constant(Date()), displayedComponents: .date)
                    .datePickerStyle(.compact)
                    .frame(width: 260)
                """
            }

        case ".gaugeStyle":
            return { v in
                """
                Gauge(value: \(n(v.opacity)), in: 0...1) {
                    Text("Level").font(.caption)
                }
                .gaugeStyle(.accessoryCircularCapacity)
                .tint(.indigo)
                """
            }

        case ".listStyle":
            return { _ in
                """
                List {
                    ForEach(0..<3, id: \\.self) { index in
                        Text("Row \\(index + 1)")
                    }
                }
                .listStyle(.insetGrouped)
                .frame(height: 170)
                """
            }

        case ".tabViewStyle":
            return { _ in
                """
                TabView {
                    ForEach(0..<3, id: \\.self) { index in
                        RoundedRectangle(cornerRadius: 18)
                            .fill(.indigo)
                            .padding(14)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .always))
                """
            }

        case ".tabItem":
            return { _ in
                """
                TabView {
                    Text("Home")
                        .tabItem { Label("Home", systemImage: "house.fill") }
                    Text("Saved")
                        .tabItem { Label("Saved", systemImage: "bookmark.fill") }
                }
                .frame(height: 190)
                """
            }

        case ".listRowSeparator":
            return { _ in
                """
                List {
                    Text("The first row")
                        .listRowSeparator(.hidden)
                    Text("The second row")
                }
                .listStyle(.plain)
                """
            }

        case ".listRowSpacing":
            return { v in
                """
                List {
                    ForEach(0..<3, id: \\.self) { index in
                        Text("Row \\(index + 1)")
                    }
                }
                .listStyle(.insetGrouped)
                .listRowSpacing(\(n(v.spacing)))
                .scrollContentBackground(.hidden)
                .frame(height: 190)
                """
            }

        case ".badge":
            return { _ in
                """
                List {
                    Label("Inbox", systemImage: "tray.fill")
                        .badge(3)
                    Label("Drafts", systemImage: "doc.fill")
                        .badge("New")
                }
                .listStyle(.insetGrouped)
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

        case ".gesture":
            return { _ in
                """
                ZStack {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(.indigo)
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
                """
            }

        case ".id":
            return { _ in
                """
                VStack(spacing: 12) {
                    Button {
                        count += 1
                    } label: {
                        Text("Tapped \\(count)×")
                            .font(.subheadline.weight(.semibold))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(.indigo.opacity(0.12), in: .rect(cornerRadius: 12))
                    }
                    .buttonStyle(.plain)
                    .id(seed)

                    Button("New identity") {
                        withAnimation(.snappy) { seed += 1 }
                    }
                    .buttonStyle(.bordered)
                    .tint(.indigo)
                }
                """
            }

        case ".environment":
            return { _ in
                """
                VStack(spacing: 10) {
                    Text("colorScheme = \\(scheme == .dark ? \"dark\" : \"light\")")
                        .font(.subheadline.weight(.medium))
                        .padding(10)
                        .background(Color(uiColor: .secondarySystemBackground), in: .rect(cornerRadius: 12))
                        .environment(\\.colorScheme, dark ? .dark : .light)

                    Toggle("Dark subtree", isOn: $dark)
                        .fixedSize()
                }
                """
            }

        case ".task":
            return { _ in
                """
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
                }
                .task(id: attempt) {
                    try? await Task.sleep(for: .seconds(1))
                    status = "Loaded after a moment"
                }
                """
            }

        case ".onChange":
            return { _ in
                """
                VStack(spacing: 10) {
                    Button("Change (\\(value))") {
                        value += 1
                    }
                    .buttonStyle(.bordered)

                    Text(history.isEmpty ? "No change yet" : history.joined(separator: ", "))
                        .font(.caption.monospaced())
                        .foregroundStyle(.secondary)
                }
                .onChange(of: value) { oldValue, newValue in
                    if history.count >= 4 {
                        history.removeFirst()
                    }
                    history.append("\\(oldValue)→\\(newValue)")
                }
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

        // MARK: - Without a live example
        case "WebView":
            return { _ in
                """
                WebView(url: URL(string: "https://developer.apple.com")!)
                """
            }

        case "@Animatable":
            return { _ in
                """
                @Animatable
                struct Arc: Shape {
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

                Arc(progress: progress)
                .stroke(.indigo, style: StrokeStyle(lineWidth: 12, lineCap: .round))
                .frame(width: 110, height: 110)
                .animation(.smooth(duration: 0.6), value: progress)
                """
            }

        case "@Entry":
            return { _ in
                """
                extension EnvironmentValues {
                @Entry var badgeTint: Color = .indigo
                }

                struct Badge: View {
                @Environment(\\.badgeTint) private var tint

                var body: some View {
                Text("Read the environment value")
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(tint, in: .capsule)
                }
                }

                Badge()
                .environment(\\.badgeTint, tinted ? .indigo : .gray)
                """
            }

        case ".contentTransition(.numericText())":
            return { _ in
                """
                Text("\\(count)")
                .font(.system(size: 52, weight: .bold, design: .rounded))
                .contentTransition(.numericText())

                Button("Add one") {
                withAnimation(.snappy) { count += 1 }
                }
                """
            }

        case "KeyframeAnimator":
            return { _ in
                """
                KeyframeAnimator(initialValue: 1.0, trigger: taps) { scale in
                Circle()
                .fill(.indigo)
                .frame(width: 64 * scale, height: 64 * scale)
                } keyframes: { _ in
                KeyframeTrack(\\.self) {
                SpringKeyframe(1.5, duration: 0.25)
                SpringKeyframe(1.0, duration: 0.35)
                }
                }
                """
            }

        case ".keyframeAnimator":
            return { _ in
                """
                RoundedRectangle(cornerRadius: 14)
                .fill(.teal)
                .frame(width: 70, height: 70)
                .keyframeAnimator(initialValue: 0.0, trigger: taps) { view, turn in
                view.rotationEffect(.degrees(turn))
                } keyframes: { _ in
                KeyframeTrack(\\.self) {
                LinearKeyframe(90, duration: 0.2)
                LinearKeyframe(180, duration: 0.2)
                LinearKeyframe(360, duration: 0.25)
                }
                }
                """
            }

        case ".scrollEdgeEffectStyle":
            return { _ in
                """
                ScrollView {
                    ForEach(0..<16, id: \\.self) { index in
                        Text("Row \\(index)")
                    }
                }
                .scrollEdgeEffectStyle(.soft, for: .top)
                """
            }

        case ".navigationTransition":
            return { _ in
                """
                NavigationLink {
                    Text("Grown from the card you tapped")
                        .navigationTitle("Detail")
                        .navigationTransition(.zoom(sourceID: "card", in: ns))
                } label: {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.indigo.opacity(0.16))
                        .frame(height: 90)
                        .matchedTransitionSource(id: "card", in: ns)
                }
                """
            }

        case ".matchedTransitionSource":
            return { _ in
                """
                RoundedRectangle(cornerRadius: 16)
                    .fill(.indigo.opacity(0.16))
                    .frame(height: 90)
                    .matchedTransitionSource(id: "card", in: ns)
                """
            }

        case "Layout":
            return { _ in
                """
                struct CenteredLayout: Layout {
                func sizeThatFits(proposal: ProposedViewSize,
                      subviews: Subviews,
                      cache: inout ()) -> CGSize {
                proposal.replacingUnspecifiedDimensions()
                }

                func placeSubviews(in bounds: CGRect,
                       proposal: ProposedViewSize,
                       subviews: Subviews,
                       cache: inout ()) {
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

                CenteredLayout {
                ForEach(0..<3, id: \\.self) { index in
                RoundedRectangle(cornerRadius: 12)
                .fill([Color.indigo, .pink, .teal][index].opacity(0.85))
                .frame(width: 90, height: 54)
                }
                }
                .frame(width: 220, height: 150)
                """
            }

        case "sizeThatFits":
            return { _ in
                """
                func sizeThatFits(proposal: ProposedViewSize,
                  subviews: Subviews,
                  cache: inout ()) -> CGSize {
                proposal.replacingUnspecifiedDimensions()
                }
                """
            }

        case "placeSubviews":
            return { _ in
                """
                func placeSubviews(in bounds: CGRect,
                   proposal: ProposedViewSize,
                   subviews: Subviews,
                   cache: inout ()) {
                for (index, subview) in subviews.enumerated() {
                let offset = CGFloat(index) * 18
                subview.place(
                at: CGPoint(x: bounds.midX + offset, y: bounds.midY + offset),
                anchor: .center,
                proposal: .unspecified
                )
                }
                }
                """
            }

        case "PreferenceKey":
            return { _ in
                """
                struct WidthKey: PreferenceKey {
                static var defaultValue: CGFloat = 0

                static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
                value = max(value, nextValue())
                }
                }
                """
            }

        case ".onPreferenceChange":
            return { _ in
                """
                Text("This label reports its own width")
                .padding(10)
                .background(.indigo.opacity(0.12), in: .rect(cornerRadius: 10))
                .background {
                GeometryReader { proxy in
                Color.clear.preference(key: WidthKey.self, value: proxy.size.width)
                }
                }
                .onPreferenceChange(WidthKey.self) { width in
                measured = width
                }
                """
            }

        case "AlignmentGuide":
            return { _ in
                """
                HStack(spacing: 0) {
                Text("Leading edge")
                .padding(8)
                .background(.indigo.opacity(0.12))
                .alignmentGuide(.leading) { dimensions in
                shifted ? dimensions.width / 2 : 0
                }

                Text("pushed right by its guide")
                .foregroundStyle(.secondary)
                }
                """
            }

        case "Table":
            return { _ in
                """
                Table(rows) {
                TableColumn("Chapter", value: \\.name)
                TableColumn("Lessons") { row in
                Text("\\(row.lessons)")
                }
                }
                .frame(height: 160)
                """
            }

        case ".tableStyle":
            return { _ in
                """
                Table(rows) {
                TableColumn("Chapter", value: \\.name)
                }
                .tableStyle(.inset)
                """
            }

        case "SwiftData":
            return { _ in
                """
                @Model
                final class Note {
                    var text: String
                    var created: Date
                }

                @Query private var notes: [Note]

                List(notes) { note in
                    Text(note.text)
                }
                """
            }

        case "RealityView":
            return { _ in
                """
                RealityView { content in
                    let box = ModelEntity(mesh: .generateBox(size: 0.2))
                    content.add(box)
                }
                """
            }

        case "AsyncImage":
            return { _ in
                """
                AsyncImage(url: URL(string: "https://picsum.photos/240")) { phase in
                switch phase {
                case let .success(image):
                image.resizable().scaledToFit()
                case .failure:
                Label("No image yet", systemImage: "photo")
                default:
                ProgressView()
                }
                }
                .frame(width: 200, height: 130)
                """
            }

        case "ScrollViewReader":
            return { _ in
                """
                ScrollViewReader { proxy in
                VStack(spacing: 8) {
                ScrollView {
                VStack(spacing: 6) {
                ForEach(0..<24, id: \\.self) { index in
                    Text("Row \\(index)").id(index)
                }
                }
                }
                .frame(height: 150)

                Button("Jump to row 18") {
                withAnimation { proxy.scrollTo(18, anchor: .center) }
                }
                }
                }
                """
            }

        case ".textRenderer":
            return { _ in
                """
                struct OffsetRenderer: TextRenderer {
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

                Text("SwiftUI\nText Renderer")
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .textRenderer(OffsetRenderer())
                """
            }

        case ".privacySensitive":
            return { _ in
                """
                VStack(alignment: .leading) {
                    Text("Card number")
                    Text("4242 4242 4242 4242")
                        .privacySensitive()
                }
                """
            }

        case ".tabBarMinimizeBehavior":
            return { _ in
                """
                TabView {
                    ScrollView {
                        ForEach(0..<18, id: \\.self) { index in
                            Text("Row \\(index)")
                        }
                    }
                    .tabItem { Label("Scroll", systemImage: "arrow.down") }
                }
                .tabBarMinimizeBehavior(.onScrollDown)
                """
            }

        case ".scenePadding":
            return { _ in
                """
                Text("Padded the way the scene asks")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, 10)
                .scenePadding()
                .background(.indigo.opacity(0.12))
                """
            }

        case ".containerBackground":
            return { _ in
                """
                TabView(selection: $page) {
                Text("Page one").tag(0)
                Text("Page two").tag(1)
                }
                .tabViewStyle(.page(indexDisplayMode: .always))
                .containerBackground(.indigo.opacity(0.16), for: .navigation)
                """
            }

        case ".coordinateSpace":
            return { _ in
                """
                ScrollView {
                GeometryReader { proxy in
                let frame = proxy.frame(in: .named("scroll"))
                Color.clear
                .onChange(of: frame.minY) { _, new in
                offset = -new
                }
                }
                .frame(height: 0)

                ForEach(0..<14, id: \\.self) { index in
                Text("Row \\(index)")
                }
                }
                .coordinateSpace(.named("scroll"))
                """
            }

        case ".geometryGroup":
            return { _ in
                """
                VStack(spacing: 6) {
                RoundedRectangle(cornerRadius: 10).fill(.indigo).frame(height: 26)
                RoundedRectangle(cornerRadius: 10).fill(.indigo.opacity(0.4)).frame(height: 26)
                }
                .geometryGroup()
                .frame(width: wide ? 200 : 120)
                .animation(.smooth, value: wide)
                """
            }

        case ".layerEffect":
            return { _ in
                """
                Text("SwiftUI")
                    .font(.largeTitle)
                    .layerEffect(ShaderLibrary.wave(), maxSampleOffset: .zero)
                """
            }

        case ".distortionEffect":
            return { _ in
                """
                Text("SwiftUI")
                    .font(.largeTitle)
                    .distortionEffect(ShaderLibrary.wave(), maxSampleOffset: .zero)
                """
            }

        case ".colorEffect":
            return { _ in
                """
                Text("SwiftUI")
                    .font(.largeTitle)
                    .colorEffect(ShaderLibrary.sepia())
                """
            }

        case ".projectionEffect":
            return { _ in
                """
                Text("SwiftUI")
                .font(.system(size: 30, weight: .bold, design: .rounded))
                .projectionEffect(
                ProjectionTransform(CGAffineTransform(rotationAngle: angle * .pi / 180))
                )

                Slider(value: $angle, in: 0...45)
                """
            }

        case ".transformEffect":
            return { _ in
                """
                Text("SwiftUI")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .transformEffect(CGAffineTransform(scaleX: scale, y: scale))

                Slider(value: $scale, in: 0.6...1.8)
                """
            }

        case ".interpolation":
            return { _ in
                """
                Image(systemName: "star.fill")
                .resizable()
                .interpolation(smooth ? .high : .none)
                .frame(width: 96, height: 96)
                .foregroundStyle(.indigo)
                """
            }

        case ".antialiased":
            return { _ in
                """
                Image(systemName: "circle.fill")
                .resizable()
                .antialiased(smooth)
                .frame(width: 96, height: 96)
                .foregroundStyle(.indigo)
                """
            }

        case ".backgroundStyle":
            return { _ in
                """
                List {
                Text("Row one")
                Text("Row two")
                Text("Row three")
                }
                .listStyle(.plain)
                .backgroundStyle(tinted ? Color.indigo.opacity(0.14) : Color.clear)
                """
            }

        case "NavigationSplitView":
            return { _ in
                """
                NavigationSplitView {
                List(items, id: \\.self, selection: $selected) { item in
                Text(item)
                }
                .navigationTitle("Chapters")
                } detail: {
                Text(selected ?? "Choose a chapter")
                .navigationTitle(selected ?? "Detail")
                }
                """
            }

        case ".toolbarTitleMenu":
            return { _ in
                """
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
                """
            }

        case ".presentationBackgroundInteraction":
            return { _ in
                """
                Button("Show the sheet") { showing = true }
                .sheet(isPresented: $showing) {
                Text("The screen behind stays tappable")
                .presentationDetents([.height(160)])
                .presentationBackgroundInteraction(.enabled)
                }
                """
            }

        case ".interactiveDismissDisabled":
            return { _ in
                """
                Button("Show a sheet you cannot swipe away") { showing = true }
                .sheet(isPresented: $showing) {
                VStack(spacing: 12) {
                Text("Swipe down: it stays")
                Button("Close it") { showing = false }
                }
                .interactiveDismissDisabled()
                }
                """
            }

        case ".inspector":
            return { _ in
                """
                NavigationStack {
                Text("Content")
                .navigationTitle("Inspector")
                .inspector(isPresented: $showing) {
                Text("Inspector panel")
                }
                }
                """
            }

        case ".selectionDisabled":
            return { _ in
                """
                List(selection: $selection) {
                Text("Selectable").tag(1)
                Text("Locked")
                .tag(2)
                .selectionDisabled()
                }
                """
            }

        case ".keyboardShortcut":
            return { _ in
                """
                Button("Save") { }
                    .keyboardShortcut("s", modifiers: .command)
                """
            }

        case ".onHover":
            return { _ in
                """
                Text("Hover me")
                    .onHover { hovering in
                        isHovering = hovering
                    }
                """
            }

        case ".hoverEffect":
            return { _ in
                """
                Image(systemName: "hand.tap")
                    .font(.largeTitle)
                    .hoverEffect(.lift)
                """
            }

        case ".focusable":
            return { _ in
                """
                Text("Focusable card")
                    .padding()
                    .focusable(true)
                """
            }

        case ".defaultFocus":
            return { _ in
                """
                VStack {
                    TextField("Name", text: $name)
                    Button("Continue") { }
                }
                .defaultFocus($name, true)
                """
            }

        case ".highPriorityGesture":
            return { _ in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.indigo.opacity(0.15))
                    .frame(width: 190, height: 90)
                    .onTapGesture { taps += 1 }
                    .highPriorityGesture(
                        LongPressGesture(minimumDuration: 0.35)
                            .onEnded { _ in holds += 1 }
                    )
                """
            }

        case ".exclusively(before:)":
            return { _ in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.indigo.opacity(0.15))
                    .frame(width: 190, height: 90)
                    .gesture(
                        TapGesture()
                            .onEnded { taps += 1 }
                            .exclusively(
                                before: LongPressGesture(minimumDuration: 0.4)
                                    .onEnded { _ in holds += 1 }
                            )
                    )
                """
            }

        case ".sequenced(before:)":
            return { _ in
                """
                RoundedRectangle(cornerRadius: 12)
                    .fill(armed ? Color.pink : Color.indigo)
                    .frame(width: 54, height: 54)
                    .offset(offset)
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
                """
            }

        case ".help":
            return { _ in
                """
                Button("Delete") { }
                    .help("Removes the note for good")
                """
            }

        case "@SceneStorage":
            return { _ in
                """
                @SceneStorage("demo.scenePage") private var page = 0

                Picker("Page", selection: $page) {
                    Text("One").tag(0)
                    Text("Two").tag(1)
                    Text("Three").tag(2)
                }
                .pickerStyle(.segmented)
                """
            }

        case "@Bindable":
            return { _ in
                """
                @Observable
                final class Model {
                    var count = 0
                }

                struct Editor: View {
                    @Bindable var model: Model

                    var body: some View {
                        Stepper("Count: \\(model.count)", value: $model.count, in: 0...10)
                    }
                }

                Editor(model: model)
                """
            }

        case ".onDisappear":
            return { _ in
                """
                VStack(spacing: 10) {
                    if shown {
                        Text("Remove me")
                            .font(.subheadline.weight(.semibold))
                            .padding(12)
                            .background(.indigo.opacity(0.12), in: .rect(cornerRadius: 12))
                            .onDisappear { disappearances += 1 }
                    }

                    Button(shown ? "Remove" : "Show again") {
                        withAnimation(.snappy) { shown.toggle() }
                    }
                    .buttonStyle(.bordered)
                }
                """
            }

        case ".task(id:)":
            return { _ in
                """
                Text(status)
                    .font(.subheadline.weight(.semibold))
                    .contentTransition(.opacity)

                Button("Load again") {
                    attempt += 1
                }
                .buttonStyle(.bordered)
                .task(id: attempt) {
                    status = "Loading…"
                    try? await Task.sleep(for: .seconds(1))
                    status = "Loaded on attempt \\(attempt + 1)"
                }
                """
            }

        case ".environmentObject":
            return { _ in
                """
                struct Host: View {
                    @StateObject private var counter = Counter()

                    var body: some View {
                        Reader()
                            .environmentObject(counter)
                    }
                }

                struct Reader: View {
                    @EnvironmentObject private var counter: Counter

                    var body: some View {
                        Text("\\(counter.count)")
                        Button("Add one") { counter.count += 1 }
                    }
                }
                """
            }

        case ".speechAdjustedPitch":
            return { _ in
                """
                Text("Quietly spoken")
                    .speechAdjustedPitch(-0.1)
                """
            }

        case ".speechAlwaysIncludesPunctuation":
            return { _ in
                """
                Text("Hello, SwiftUI.")
                    .speechAlwaysIncludesPunctuation()
                """
            }

        case ".speechSpellsOutCharacters":
            return { _ in
                """
                Text("ABC")
                    .speechSpellsOutCharacters()
                """
            }

        case ".glassEffectTransition":
            return { _ in
                """
                ZStack {
                LinearGradient(colors: [.teal, .indigo], startPoint: .top, endPoint: .bottom)

                if shown {
                Text("Materialises")
                .font(.headline)
                .padding(.horizontal, 18)
                .padding(.vertical, 10)
                .glassEffect(.regular, in: .capsule)
                .glassEffectTransition(.materialize)
                }
                }
                .onTapGesture { withAnimation(.smooth) { shown.toggle() } }
                """
            }

        case ".searchToolbarBehavior":
            return { _ in
                """
                NavigationStack {
                    List(items, id: \\.self) { Text($0) }
                        .navigationTitle("Search")
                        .navigationBarTitleDisplayMode(.inline)
                        .searchable(text: $query, prompt: "Filter")
                        .searchToolbarBehavior(.minimize)
                }
                """
            }

        case ".toolbarVisibility":
            return { _ in
                """
                NavigationStack {
                    Text("The bar above")
                        .navigationTitle("Bars")
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbarVisibility(hidden ? .hidden : .automatic, for: .navigationBar)
                }
                """
            }

        case ".writingToolsBehavior":
            return { _ in
                """
                TextEditor(text: $notes)
                    .writingToolsBehavior(.disabled)
                """
            }

        case ".backgroundExtensionEffect":
            return { _ in
                """
                LinearGradient(colors: [.indigo, .pink], startPoint: .top, endPoint: .bottom)
                    .frame(height: 120)
                    .clipShape(.rect(cornerRadius: 16))
                    .backgroundExtensionEffect()
                """
            }

        case ".tabViewBottomAccessory":
            return { _ in
                """
                TabView {
                    Text("Home")
                        .tabItem { Label("Home", systemImage: "house.fill") }
                }
                .tabViewBottomAccessory {
                    Text("Now playing")
                }
                """
            }

        // MARK: - From the demos
        case "Button":
            return { _ in
                """
                VStack(spacing: 14) {
                    Button("Continue") { taps += 1 }
                        .buttonStyle(.borderedProminent)
                        .buttonBorderShape(.roundedRectangle(radius: 14))
                        .tint(.indigo)

                    Text("Tapped \\(taps) times")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .contentTransition(.numericText())
                }
                """
            }

        case "Picker":
            return { _ in
                """
                VStack(spacing: 12) {
                    Picker("Shape", selection: $shape) {
                        ForEach(Shape.allCases) { option in
                            Text(option.title).tag(option)
                        }
                    }
                    .pickerStyle(.segmented)

                    shape.symbol
                        .fill(.orange)
                        .frame(width: shape.width, height: shape.height)
                        .animation(.snappy(duration: 0.3), value: shape)
                }
                """
            }

        case ".navigationTitle":
            return { _ in
                """
                NavigationStack {
                    Text("Screen content")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color(uiColor: .systemGroupedBackground))
                        .navigationTitle("Profile")
                        .navigationBarTitleDisplayMode(.inline)
                }
                .frame(height: 120)
                """
            }

        case ".navigationDestination":
            return { _ in
                """
                NavigationStack(path: $path) {
                    List(1...3, id: \\.self) { number in
                        NavigationLink("Row \\(number)", value: number)
                    }
                    .navigationDestination(for: Int.self) { number in
                        Text("Detail for \\(number)")
                            .font(.headline)
                            .navigationTitle("Row \\(number)")
                            .navigationBarTitleDisplayMode(.inline)
                    }
                }
                """
            }

        case ".fullScreenCover":
            return { _ in
                """
                Button("Show full screen") { showing = true }
                    .buttonStyle(.borderedProminent)
                    .fullScreenCover(isPresented: $showing) {
                        VStack(spacing: 16) {
                            Image(systemName: "rectangle.inset.filled")
                                .font(.largeTitle)
                            Text("This covers everything")
                                .font(.headline)
                            Button("Close") { showing = false }
                                .buttonStyle(.bordered)
                        }
                    }
                """
            }

        case ".confirmationDialog":
            return { _ in
                """
                Button("Show options") { showing = true }
                    .buttonStyle(.bordered)
                    .confirmationDialog("Options", isPresented: $showing) {
                        Button("Duplicate") { message = "Duplicated" }
                        Button("Delete", role: .destructive) { message = "Deleted" }
                        Button("Cancel", role: .cancel) { }
                    }
                """
            }

        case ".searchable":
            return { _ in
                """
                NavigationStack {
                    List {
                        ForEach(items.filter { query.isEmpty || $0.localizedCaseInsensitiveContains(query) },
                                id: \\.self) { item in
                            Text(item)
                        }
                    }
                    .navigationTitle("Search")
                    .navigationBarTitleDisplayMode(.inline)
                    .searchable(text: $query, prompt: "Filter")
                }
                """
            }

        case ".swipeActions":
            return { _ in
                """
                List {
                    ForEach(items, id: \\.self) { item in
                        Text(item)
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    items.removeAll { $0 == item }
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                    }
                }
                """
            }

        case ".onDelete":
            return { _ in
                """
                List {
                    ForEach(items, id: \\.self) { item in
                        Text(item)
                    }
                    .onDelete { offsets in
                        items.remove(atOffsets: offsets)
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                """
            }

        case ".onMove":
            return { _ in
                """
                List {
                    ForEach(items, id: \\.self) { item in
                        Text(item)
                    }
                    .onMove { from, to in
                        items.move(fromOffsets: from, toOffset: to)
                    }
                }
                .listStyle(.plain)
                .environment(\\.editMode, $editMode)
                """
            }

        case ".refreshable":
            return { _ in
                """
                List {
                    Text(stamp)
                        .font(.subheadline)
                }
                .listStyle(.plain)
                .refreshable {
                    try? await Task.sleep(for: .seconds(0.8))
                    stamp = "Refreshed at \\(Date().formatted(date: .omitted, time: .standard))"
                }
                """
            }

        case ".simultaneousGesture":
            return { _ in
                """
                RoundedRectangle(cornerRadius: 14)
                    .fill(.indigo)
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
                """
            }

        case ".allowsHitTesting":
            return { _ in
                """
                ZStack {
                    Button("Tap the card") { taps += 1 }
                        .buttonStyle(.borderedProminent)

                    RoundedRectangle(cornerRadius: 14)
                        .fill(.indigo.opacity(0.18))
                        .frame(width: 220, height: 84)
                        .allowsHitTesting(false)
                }
                """
            }

        case ".buttonBorderShape":
            return { _ in
                """
                Button("Tap me") { }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.roundedRectangle(radius: 12))
                    .controlSize(.large)
                """
            }

        case ".contextMenu":
            return { _ in
                """
                RoundedRectangle(cornerRadius: 16)
                    .fill(.indigo.opacity(0.15))
                    .frame(width: 200, height: 110)
                    .overlay {
                        Image(systemName: "hand.tap")
                            .font(.title2)
                            .foregroundStyle(.indigo)
                    }
                    .contextMenu {
                        Button { } label: {
                            Label("Copy", systemImage: "doc.on.doc")
                        }
                        Button { } label: {
                            Label("Share", systemImage: "square.and.arrow.up")
                        }
                    }
                """
            }

        case "@State":
            return { _ in
                """
                VStack(spacing: 16) {
                    Text("\\(count)")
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

                        Button {
                            withAnimation(.snappy) { count += 1 }
                        } label: {
                            Image(systemName: "plus")
                                .font(.title3.bold())
                                .frame(width: 48, height: 42)
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }

                @State private var count = 0
                """
            }

        case "@Binding":
            return { _ in
                """
                struct Parent: View {
                    @State private var rating = 3

                    var body: some View {
                        VStack(spacing: 16) {
                            Text(rating >= 4 ? "Loving it" : "It's okay")
                                .font(.headline)

                            RatingStars(rating: $rating)
                        }
                    }
                }

                struct RatingStars: View {
                    @Binding var rating: Int

                    var body: some View {
                        HStack(spacing: 6) {
                            ForEach(1...5, id: \\.self) { star in
                                Image(systemName: star <= rating ? "star.fill" : "star")
                                    .onTapGesture { rating = star }
                            }
                        }
                    }
                }
                """
            }

        case "@StateObject":
            return { _ in
                """
                @StateObject private var counter = Counter()

                VStack(spacing: 12) {
                    Text("\\(counter.count)")
                        .font(.system(size: 44, weight: .bold, design: .rounded))
                        .contentTransition(.numericText())

                    Button("Add one") {
                        withAnimation(.snappy) { counter.count += 1 }
                    }
                    .buttonStyle(.borderedProminent)
                }
                """
            }

        case "@ObservedObject":
            return { _ in
                """
                struct Host: View {
                    @StateObject private var counter = Counter()

                    var body: some View {
                        Child(counter: counter)
                    }
                }

                struct Child: View {
                    @ObservedObject var counter: Counter

                    var body: some View {
                        Text("\\(counter.count)")
                        Button("Add one") { counter.count += 1 }
                    }
                }
                """
            }

        case "@EnvironmentObject":
            return { _ in
                """
                struct Host: View {
                    @StateObject private var counter = Counter()

                    var body: some View {
                        Reader()
                            .environmentObject(counter)
                    }
                }

                struct Reader: View {
                    @EnvironmentObject var counter: Counter

                    var body: some View {
                        Text("\\(counter.count)")
                        Button("Add one") { counter.count += 1 }
                    }
                }
                """
            }

        case "@Environment":
            return { _ in
                """
                struct Reader: View {
                    @Environment(\\.colorScheme) private var scheme

                    var body: some View {
                        Text("colorScheme = \\(scheme == .dark ? \"dark\" : \"light\")")
                            .font(.subheadline.weight(.medium))
                    }
                }

                Reader()
                    .environment(\\.colorScheme, .dark)
                """
            }

        case "@Observable":
            return { _ in
                """
                @Observable final class Model {
                    var count = 0
                }

                struct Counter: View {
                    @State private var model = Model()

                    var body: some View {
                        Text("\\(model.count)")
                            .font(.system(size: 40, weight: .bold, design: .rounded))
                        Button("Add one") { model.count += 1 }
                    }
                }
                """
            }

        case "@FocusState":
            return { _ in
                """
                @FocusState private var focused: Bool
                @State private var name = ""

                VStack(spacing: 12) {
                    TextField("Your name", text: $name)
                        .textFieldStyle(.roundedBorder)
                        .focused($focused)
                        .frame(width: 220)

                    Button(focused ? "Dismiss keyboard" : "Focus the field") {
                        focused.toggle()
                    }
                    .buttonStyle(.bordered)
                }
                """
            }

        case "ForEach":
            return { _ in
                """
                ForEach(items, id: \\.self) { item in
                    Button {
                        if favourites.contains(item) {
                            favourites.remove(item)
                        } else {
                            favourites.insert(item)
                        }
                    } label: {
                        HStack {
                            Text(item)
                            Spacer()
                            Image(systemName: favourites.contains(item) ? "star.fill" : "star")
                        }
                    }
                    .buttonStyle(.plain)
                }
                """
            }

        case "withAnimation":
            return { _ in
                """
                RoundedRectangle(cornerRadius: 12)
                    .fill(.indigo)
                    .frame(width: 60, height: 60)
                    .offset(x: moved ? 80 : -80)
                    .frame(width: 220, height: 70)

                Button("Move it") {
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                        moved.toggle()
                    }
                }
                .buttonStyle(.bordered)
                """
            }

        case ".matchedGeometryEffect":
            return { _ in
                """
                ZStack {
                    if expanded {
                        RoundedRectangle(cornerRadius: 18)
                            .fill(.indigo)
                            .matchedGeometryEffect(id: "card", in: ns)
                            .frame(width: 200, height: 100)
                    } else {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(.indigo)
                            .matchedGeometryEffect(id: "card", in: ns)
                            .frame(width: 80, height: 46)
                    }
                }
                .frame(height: 110)

                Button(expanded ? "Shrink" : "Grow") {
                    withAnimation(.smooth) { expanded.toggle() }
                }
                .buttonStyle(.bordered)
                """
            }

        case ".phaseAnimator":
            return { _ in
                """
                PhaseAnimator([false, true]) { phase in
                    Circle()
                        .fill(phase ? .indigo : .indigo.opacity(0.35))
                        .frame(width: phase ? 90 : 60, height: phase ? 90 : 60)
                } animation: { _ in
                    .snappy
                }
                .frame(height: 120)
                """
            }

        case ".transaction":
            return { _ in
                """
                RoundedRectangle(cornerRadius: 12)
                    .fill(.indigo)
                    .frame(width: 56, height: 56)
                    .offset(x: moved ? 80 : -80)
                    .frame(width: 220, height: 64)
                    .transaction { transaction in
                        if instant {
                            transaction.animation = nil
                        }
                    }

                Toggle("Instant move", isOn: $instant)
                """
            }

        case "@Namespace":
            return { _ in
                """
                @Namespace private var ns

                RoundedRectangle(cornerRadius: 18)
                    .fill(.indigo)
                    .matchedGeometryEffect(id: "card", in: ns)
                    .frame(width: 120, height: 70)
                """
            }

        case ".preferredColorScheme":
            return { _ in
                """
                Text("This subtree is dark")
                    .padding()
                    .preferredColorScheme(.dark)
                """
            }

        case ".statusBarHidden":
            return { _ in
                """
                Text("The status bar is gone while this is on screen")
                    .statusBarHidden(true)
                """
            }

        case ".presentationDetents":
            return { _ in
                """
                .sheet(isPresented: $showing) {
                    Text("Opens half way, can be pulled up")
                        .presentationDetents([.medium, .large])
                }
                """
            }

        // MARK: - Accessibility, scrolling and the rest
        case ".accessibilityLabel":
            return { _ in
                """
                Image(systemName: "heart.fill")
                    .foregroundStyle(.pink)
                    .accessibilityLabel("Favourite")
                """
            }

        case ".accessibilityHint":
            return { _ in
                """
                Button("Delete") { }
                    .accessibilityHint("Removes the note for good")
                """
            }

        case ".accessibilityValue":
            return { _ in
                """
                Slider(value: $level)
                    .accessibilityValue("\\(Int(level * 100)) percent")
                """
            }

        case ".accessibilityHidden":
            return { _ in
                """
                Image(systemName: "sparkles")
                    .accessibilityHidden(true)
                """
            }

        case ".accessibilityElement":
            return { _ in
                """
                HStack {
                    Image(systemName: "star.fill")
                    Text("Favourite")
                }
                .accessibilityElement(children: .combine)
                """
            }

        case ".accessibilityAddTraits":
            return { _ in
                """
                Text("Pinned")
                    .accessibilityAddTraits(.isHeader)
                """
            }

        case ".accessibilityIdentifier":
            return { _ in
                """
                Button("Save") { }
                    .accessibilityIdentifier("saveButton")
                """
            }

        case ".accessibilityAction":
            return { _ in
                """
                Text("3 notes")
                    .accessibilityAction(named: "Delete") {
                        notes.removeAll()
                    }
                """
            }

        case ".accessibilityHeading":
            return { _ in
                """
                Text("Section title")
                    .accessibilityHeading(.h2)
                """
            }

        case ".accessibilitySortPriority":
            return { _ in
                """
                Text("Title")
                    .accessibilitySortPriority(2)
                """
            }

        case ".accessibilityRepresentation":
            return { _ in
                """
                Slider(value: $level)
                    .accessibilityRepresentation {
                        Text("Level")
                        Text("\\(Int(level * 100)) percent")
                    }
                """
            }

        case ".accessibilityChildren":
            return { _ in
                """
                Canvas { context, size in
                    context.fill(Circle().path(in: CGRect(origin: .zero, size: size)),
                                 with: .color(.indigo))
                }
                .frame(width: 120, height: 120)
                .accessibilityChildren {
                    Text("A filled circle")
                }
                """
            }

        case ".scrollTargetBehavior":
            return { _ in
                """
                ScrollView(.horizontal) {
                    LazyHStack(spacing: 12) {
                        ForEach(0..<6, id: \\.self) { index in
                            RoundedRectangle(cornerRadius: 16)
                                .fill(.indigo)
                                .frame(width: 130, height: 110)
                        }
                    }
                    .scrollTargetLayout()
                }
                .scrollTargetBehavior(.paging)
                """
            }

        case ".scrollPosition":
            return { _ in
                """
                ScrollView {
                    LazyVStack {
                        ForEach(0..<30, id: \\.self) { index in
                            Text("Row \\(index)").id(index)
                        }
                    }
                    .scrollTargetLayout()
                }
                .scrollPosition(id: $visible)
                """
            }

        case ".containerRelativeFrame":
            return { _ in
                """
                ScrollView(.horizontal) {
                    HStack(spacing: 10) {
                        ForEach(0..<5, id: \\.self) { index in
                            RoundedRectangle(cornerRadius: 18)
                                .fill(.indigo)
                                .containerRelativeFrame(.horizontal, count: 3, spacing: 10)
                        }
                    }
                }
                """
            }

        case ".onChange(of:initial:)":
            return { _ in
                """
                Text("\\(count)")
                    .onChange(of: count, initial: true) { oldValue, newValue in
                        history.append("\\(oldValue)→\\(newValue)")
                    }
                """
            }

        case ".scrollTransition":
            return { _ in
                """
                ScrollView {
                    ForEach(0..<10, id: \\.self) { index in
                        Text("Row \\(index)")
                            .scrollTransition { content, phase in
                                content
                                    .opacity(phase.isIdentity ? 1 : 0.3)
                                    .scaleEffect(phase.isIdentity ? 1 : 0.9)
                            }
                    }
                }
                """
            }

        case ".scrollBounceBehavior":
            return { _ in
                """
                ScrollView {
                    Text("Short content")
                }
                .scrollBounceBehavior(.basedOnSize)
                """
            }

        case ".defaultScrollAnchor":
            return { _ in
                """
                ScrollView {
                    LazyVStack {
                        ForEach(0..<30, id: \\.self) { index in
                            Text("Row \\(index)")
                        }
                    }
                }
                .defaultScrollAnchor(.bottom)
                """
            }

        case ".onScrollPhaseChange":
            return { _ in
                """
                ScrollView {
                    LazyVStack {
                        ForEach(0..<30, id: \\.self) { index in
                            Text("Row \\(index)")
                        }
                    }
                }
                .onScrollPhaseChange { oldPhase, newPhase in
                    scrolling = newPhase.isScrolling
                }
                """
            }

        case ".layoutDirectionBehavior":
            return { _ in
                """
                HStack(spacing: 8) {
                    Text("Mirrors").font(.caption.weight(.semibold))
                    Spacer()
                    Image(systemName: "arrow.right")
                }
                .foregroundStyle(.indigo)
                .padding(10)
                .background(.indigo.opacity(0.10), in: .rect(cornerRadius: 10))
                .layoutDirectionBehavior(.mirrors)
                .environment(\\.layoutDirection, .rightToLeft)
                .frame(width: 230)
                """
            }

        case "Canvas":
            return { _ in
                """
                Canvas { context, size in
                    for ring in 0..<5 {
                        let inset = CGFloat(ring) * 12
                        let rect = CGRect(origin: .zero, size: size)
                            .insetBy(dx: inset, dy: inset)
                        context.stroke(
                            Circle().path(in: rect),
                            with: .color(.indigo.opacity(0.6)),
                            lineWidth: 2
                        )
                    }
                }
                .frame(width: 220, height: 160)
                """
            }

        case ".drawingGroup":
            return { _ in
                """
                ZStack {
                    ForEach(0..<48, id: \\.self) { index in
                        Circle()
                            .fill(.indigo.opacity(0.35))
                            .frame(width: 26, height: 26)
                            .offset(x: CGFloat(index % 8) * 22 - 77,
                                    y: CGFloat(index / 8) * 22 - 55)
                    }
                }
                .frame(height: 150)
                .drawingGroup()
                """
            }

        case ".visualEffect":
            return { _ in
                """
                Text("SwiftUI")
                    .font(.system(size: 30, weight: .bold, design: .rounded))
                    .frame(width: wide ? 220 : 120, height: 60)
                    .background(.indigo.opacity(0.12), in: .rect(cornerRadius: 14))
                    .visualEffect { content, proxy in
                        content.blur(radius: proxy.size.width > 160 ? 4 : 0)
                    }

                Button(wide ? "Narrow it" : "Widen it") {
                    wide.toggle()
                }
                .buttonStyle(.bordered)
                """
            }

        case ".glassEffectID":
            return { _ in
                """
                Button("Continue") { }
                    .glassEffect(.regular, in: .capsule)
                    .glassEffectID("continue", in: ns)
                """
            }

        case ".symbolEffect(.drawOn)":
            return { _ in
                """
                Image(systemName: "signature")
                    .font(.system(size: 52))
                    .symbolEffect(.drawOn, value: taps)
                """
            }

        case "OutlineGroup":
            return { _ in
                """
                OutlineGroup(items, children: \\.children) { item in
                    Label(item.name, systemImage: "folder")
                        .font(.subheadline)
                }
                """
            }

        case "DisclosureGroup":
            return { _ in
                """
                DisclosureGroup("Advanced") {
                    Toggle("Haptics", isOn: $haptics)
                    Toggle("Tips", isOn: $tips)
                }
                """
            }

        case "Charts":
            return { _ in
                """
                Chart(data) { item in
                    BarMark(
                        x: .value("Day", item.day),
                        y: .value("Lessons", item.lessons)
                    )
                    .foregroundStyle(.indigo)
                }
                .frame(height: 180)
                """
            }

        case ".popover":
            return { _ in
                """
                Button("Details") { showing = true }
                    .popover(isPresented: $showing) {
                        Text("A popover on iPad, a sheet on iPhone")
                            .padding()
                    }
                """
            }

        case ".presentationBackground":
            return { _ in
                """
                .sheet(isPresented: $showing) {
                    Text("Its own background")
                        .presentationBackground(.indigo.opacity(0.15))
                }
                """
            }

        case ".presentationCornerRadius":
            return { _ in
                """
                .sheet(isPresented: $showing) {
                    Text("Rounder corners")
                        .presentationCornerRadius(32)
                }
                """
            }

        case ".toolbarBackground":
            return { _ in
                """
                Text("Map")
                    .toolbarBackground(.visible, for: .navigationBar)
                """
            }

        case ".navigationBarBackButtonHidden":
            return { _ in
                """
                NavigationLink("Go deeper") {
                    Text("Deeper screen")
                        .navigationBarBackButtonHidden(true)
                        .navigationTitle("Deeper")
                }
                """
            }

        case ".navigationBarTitleDisplayMode":
            return { _ in
                """
                NavigationStack {
                    Text("Screen content")
                        .navigationTitle("Title")
                        .navigationBarTitleDisplayMode(.large)
                }
                """
            }

        case ".listSectionSeparator":
            return { _ in
                """
                List {
                    Section("First") {
                        Text("Row")
                    }
                    .listSectionSeparator(.hidden)
                }
                """
            }

        case ".searchSuggestions":
            return { _ in
                """
                .searchable(text: $query)
                .searchSuggestions {
                    Text("Text").searchCompletion("Text")
                    Text("Image").searchCompletion("Image")
                }
                """
            }

        case ".searchScopes":
            return { _ in
                """
                .searchable(text: $query)
                .searchScopes($scope) {
                    Text("Lessons").tag(Scope.lessons)
                    Text("Cheat sheet").tag(Scope.cheatSheet)
                }
                """
            }

        case ".pickerStyle":
            return { _ in
                """
                Picker("Shape", selection: $shape) {
                    Text("Circle").tag(0)
                    Text("Square").tag(1)
                    Text("Capsule").tag(2)
                }
                .pickerStyle(.segmented)
                """
            }

        case ".textFieldStyle":
            return { _ in
                """
                TextField("Rounded border", text: .constant(""))
                    .textFieldStyle(.roundedBorder)

                TextField("Plain", text: .constant(""))
                    .textFieldStyle(.plain)
                """
            }

        case ".menuStyle":
            return { _ in
                """
                Menu("Options") {
                    Button("Rename") { }
                    Button("Delete", role: .destructive) { }
                }
                .menuStyle(.button)
                """
            }

        case "@AppStorage":
            return { _ in
                """
                @AppStorage("lessonsDone") private var lessonsDone = 0

                Text("\\(lessonsDone) lessons done")
                Button("Add one") { lessonsDone += 1 }
                """
            }

        case ".onReceive":
            return { _ in
                """
                Text("\\(seconds) seconds")
                    .onReceive(
                        Timer.publish(every: 1, on: .main, in: .common).autoconnect()
                    ) { _ in
                        seconds += 1
                    }
                """
            }

        case ".transition(.asymmetric)":
            return { _ in
                """
                if shown {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.indigo)
                        .frame(width: 80, height: 56)
                        .transition(.asymmetric(
                            insertion: .scale,
                            removal: .slide
                        ))
                }
                """
            }

        case ".spring(duration:bounce:)":
            return { _ in
                """
                Circle()
                    .fill(.pink)
                    .frame(width: 62, height: 62)
                    .offset(x: moved ? 58 : -58)
                    .animation(.spring(duration: 0.6, bounce: bounce), value: moved)
                """
            }

        case ".onGeometryChange":
            return { _ in
                """
                Text("Measured")
                    .onGeometryChange(for: CGFloat.self) { proxy in
                        proxy.size.width
                    } action: { width in
                        measured = width
                    }
                """
            }

        case ".draggable":
            return { _ in
                """
                Text("SwiftUI")
                    .padding(10)
                    .background(.indigo.opacity(0.15), in: .capsule)
                    .draggable("SwiftUI")
                """
            }

        case ".dropDestination":
            return { _ in
                """
                RoundedRectangle(cornerRadius: 16)
                    .fill(.indigo.opacity(0.12))
                    .frame(width: 200, height: 120)
                    .dropDestination(for: String.self) { items, _ in
                        dropped = items.first ?? ""
                        return true
                    }
                """
            }

        case ".resizable":
            return { _ in
                """
                Image(systemName: "photo.artframe")
                    .resizable()
                    .foregroundStyle(.indigo)
                    .frame(width: 110, height: 110)
                """
            }

        case ".scaledToFit":
            return { _ in
                """
                Image(systemName: "photo.artframe")
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(.indigo)
                    .frame(width: 110, height: 110)
                """
            }

        case ".scaledToFill":
            return { _ in
                """
                Image(systemName: "photo.artframe")
                    .resizable()
                    .scaledToFill()
                    .foregroundStyle(.indigo)
                    .frame(width: 110, height: 110)
                    .clipShape(.rect(cornerRadius: 14))
                """
            }

        case ".tag":
            return { _ in
                """
                Picker("Design", selection: $flavour) {
                    ForEach(Flavour.allCases, id: \\.self) { option in
                        Text(option.rawValue).tag(option)
                    }
                }
                .pickerStyle(.segmented)
                """
            }

        case ".labelsHidden":
            return { _ in
                """
                Toggle("Notifications", isOn: $on)
                    .labelsHidden()
                    .tint(.indigo)
                """
            }

        case ".accentColor":
            return { _ in
                """
                HStack(spacing: 10) {
                    Button("Save") { }.buttonStyle(.borderedProminent)
                    Button("Share") { }.buttonStyle(.bordered)
                    Toggle("On", isOn: .constant(true)).labelsHidden()
                }
                .accentColor(warm ? .orange : .indigo)
                """
            }

        case ".cornerRadius":
            return { _ in
                """
                RoundedRectangle(cornerRadius: 20)
                    .fill(.indigo)
                    .frame(width: 150, height: 90)
                    .cornerRadius(22)
                """
            }

        case ".unredacted":
            return { _ in
                """
                VStack(alignment: .leading, spacing: 6) {
                    Text("Loading a note")
                        .font(.headline)
                    Text("This text is a placeholder until the note arrives.")
                        .font(.caption)
                }
                .redacted(reason: .placeholder)

                Text("A real value")
                    .unredacted()
                """
            }

        case ".controlGroup":
            return { _ in
                """
                ControlGroup {
                    Button { } label: { Label("Bold", systemImage: "bold") }
                    Button { } label: { Label("Italic", systemImage: "italic") }
                    Button { } label: { Label("Underline", systemImage: "underline") }
                }
                .tint(.indigo)
                """
            }

        case ".equatable":
            return { _ in
                """
                struct StableRow: View, Equatable {
                    let count: Int

                    var body: some View {
                        Text("Count \\(count)")
                            .font(.subheadline.weight(.semibold))
                            .padding(10)
                            .background(.indigo.opacity(0.12), in: .rect(cornerRadius: 10))
                    }
                }

                StableRow(count: count)
                    .equatable()
                """
            }

        case ".symbolEffectsRemoved":
            return { _ in
                """
                Image(systemName: "bell.fill")
                    .font(.system(size: 40))
                    .foregroundStyle(.indigo)
                    .symbolEffect(.bounce, value: animated)
                    .symbolEffectsRemoved(!animated)
                """
            }

        case ".textScale":
            return { _ in
                """
                Text("Scaled with the text")
                    .font(.headline)
                    .textScale(large ? .default : .secondary)
                """
            }

        case ".preference":
            return { _ in
                """
                Text("Set a preference from here")
                    .padding(10)
                    .background(.indigo.opacity(0.12), in: .rect(cornerRadius: 10))
                    .preference(key: TintHeightKey.self, value: 24)

                Text("Read above: \\(Int(reported)) pt")
                    .onPreferenceChange(TintHeightKey.self) { reported = $0 }
                """
            }

        case ".focused":
            return { _ in
                """
                @FocusState private var nameFocused: Bool

                TextField("Your name", text: $name)
                    .textFieldStyle(.roundedBorder)
                    .focused($nameFocused)

                Button("Focus") { nameFocused = true }
                Button("Dismiss") { nameFocused = false }
                """
            }

        case ".scrollDismissesKeyboard":
            return { _ in
                """
                TextField("Search, then scroll", text: $query)
                    .textFieldStyle(.roundedBorder)

                ScrollView {
                    ForEach(1...12, id: \\.self) { index in
                        Text("Row \\(index)")
                    }
                }
                .scrollDismissesKeyboard(.immediately)
                """
            }

        case ".scrollContentBackground":
            return { _ in
                """
                List {
                    ForEach(1...3, id: \\.self) { index in
                        Text("Row \\(index)")
                    }
                }
                .listStyle(.insetGrouped)
                .scrollContentBackground(hidden ? .hidden : .visible)
                """
            }

        case ".listRowSeparatorTint":
            return { _ in
                """
                List {
                    ForEach(1...4, id: \\.self) { index in
                        Text("Row \\(index)")
                            .listRowSeparatorTint(tinted ? .indigo : .gray)
                    }
                }
                .listStyle(.plain)
                """
            }

        case ".listSectionSpacing":
            return { _ in
                """
                List {
                    Section("First") {
                        Text("Row one")
                        Text("Row two")
                    }
                    Section("Second") {
                        Text("Row three")
                    }
                }
                .listSectionSpacing(spacing)
                """
            }

        case ".presentationCompactAdaptation":
            return { _ in
                """
                Button("Show a popover") { showing = true }
                    .popover(isPresented: $showing) {
                        Text("A sheet on iPhone, a popover where there is room")
                            .presentationCompactAdaptation(.popover)
                    }
                """
            }

        case ".toolbarColorScheme":
            return { _ in
                """
                NavigationStack {
                    Text("A dark bar over light content")
                        .navigationTitle("Toolbar")
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbarBackground(.indigo, for: .navigationBar)
                        .toolbarBackground(.visible, for: .navigationBar)
                        .toolbarColorScheme(.dark, for: .navigationBar)
                }
                """
            }

        case ".presentationDragIndicator":
            return { _ in
                """
                Button("Show a sheet with a grabber") { showing = true }
                    .sheet(isPresented: $showing) {
                        Text("The little handle above")
                            .presentationDetents([.height(180)])
                            .presentationDragIndicator(.visible)
                    }
                """
            }

        case ".onDrag":
            return { _ in
                """
                Text("Drag me")
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(.indigo.opacity(0.15), in: .capsule)
                    .onDrag { NSItemProvider(object: "SwiftUI" as NSString) }
                """
            }

        case ".onDrop":
            return { _ in
                """
                Text(dropped)
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .background(Color.primary.opacity(0.05), in: .rect(cornerRadius: 12))
                    .onDrop(of: [.text], isTargeted: nil) { providers in
                        dropped = "Dropped something"
                        return true
                    }
                """
            }

        case ".onScrollGeometryChange":
            return { _ in
                """
                ScrollView {
                    ForEach(0..<16, id: \\.self) { index in
                        Text("Row \\(index)")
                    }
                }
                .onScrollGeometryChange(for: CGFloat.self) { geometry in
                    geometry.contentOffset.y
                } action: { _, new in
                    offset = new
                }
                """
            }

        case ".groupBoxStyle":
            return { _ in
                """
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
                .groupBoxStyle(outlined ? .automatic : .plain)
                """
            }

        case ".labeledContentStyle":
            return { _ in
                """
                VStack(spacing: 0) {
                    LabeledContent("Version", value: "26.0")
                    Divider()
                    LabeledContent("Lessons", value: "42")
                }
                .font(.subheadline)
                .labeledContentStyle(.automatic)
                """
            }

        case ".listSectionIndexVisibility":
            return { _ in
                """
                List {
                    ForEach(["Ada", "Alan", "Grace", "Linus"], id: \\.self) { name in
                        Text(name)
                    }
                }
                .listSectionIndexVisibility(.visible)
                """
            }

        case ".navigationSplitViewColumnWidth":
            return { _ in
                """
                NavigationSplitView {
                    List(["Chapters", "Cheat sheet"], id: \\.self) { item in
                        Text(item)
                    }
                    .navigationSplitViewColumnWidth(min: 120, ideal: width, max: 260)
                } detail: {
                    Text("Detail")
                }
                """
            }

        case ".formStyle":
            return { _ in
                """
                Form {
                    Section("Profile") {
                        TextField("Name", text: .constant("Ada"))
                        Toggle("Notifications", isOn: .constant(true))
                    }
                }
                .formStyle(style == .grouped ? .grouped : .columns)
                """
            }

        case ".headerProminence":
            return { _ in
                """
                List {
                    Section("Account") { Text("Ada") }
                    Section("Notifications") { Text("On") }
                }
                .headerProminence(increased ? .increased : .standard)
                """
            }

        case ".spring":
            return { _ in
                """
                RoundedRectangle(cornerRadius: 12)
                    .fill(.indigo)
                    .frame(width: 56, height: 40)
                    .offset(x: moved ? 80 : -80)
                    .frame(width: 220, height: 60)
                    .animation(.spring(response: 0.45, dampingFraction: 0.55), value: moved)
                """
            }

        case ".transformEnvironment":
            return { _ in
                """
                Text("Mirrored text")
                    .font(.title3.weight(.semibold))
                    .transformEnvironment(\\.layoutDirection) { direction in
                        if flipped {
                            direction = direction == .leftToRight ? .rightToLeft : .leftToRight
                        }
                    }
                """
            }

        case ".focusEffectDisabled":
            return { _ in
                """
                @FocusState private var focused: Bool

                Button("Focusable button") { }
                    .buttonStyle(.borderedProminent)
                    .focused($focused)
                    .focusEffectDisabled()
                """
            }

        case ".gridCellColumns":
            return { _ in
                """
                GridRow {
                    Text("spans two columns")
                        .gridCellColumns(2)
                    Text("D")
                        .gridCellAnchor(.bottomTrailing)
                }
                """
            }

        case ".gridCellAnchor":
            return { _ in
                """
                GridRow {
                    Text("A")
                    Text("D")
                        .gridCellAnchor(.bottomTrailing)
                }
                """
            }

        case ".gridCellUnsizedAxes":
            return { _ in
                """
                GridRow {
                    Text("E")
                        .gridCellUnsizedAxes(.horizontal)
                    Text("F")
                    Text("G")
                }
                """
            }

        case ".gridColumnAlignment":
            return { _ in
                """
                Grid(alignment: .leading, horizontalSpacing: 8, verticalSpacing: 8) {
                    GridRow {
                        Text("A")
                        Text("B")
                    }
                }
                .gridColumnAlignment(.leading)
                """
            }

        case ".menuOrder":
            return { _ in
                """
                Menu("Sort by") {
                    Button("Name") { }
                    Button("Date") { }
                    Button("Size") { }
                }
                .menuOrder(fixed ? .fixed : .priority)
                """
            }

        case ".menuIndicator":
            return { _ in
                """
                Menu("Options") {
                    Button("Rename") { }
                    Button("Delete", role: .destructive) { }
                }
                .menuIndicator(shown ? .visible : .hidden)
                """
            }

        case ".listItemTint":
            return { _ in
                """
                List {
                    ForEach(1...3, id: \\.self) { index in
                        Label("Row \\(index)", systemImage: "circle.fill")
                            .listItemTint(tinted ? .indigo : .gray)
                    }
                }
                """
            }

        case ".navigationSplitViewStyle":
            return { _ in
                """
                NavigationSplitView {
                    Text("Sidebar")
                } detail: {
                    Text("Detail")
                }
                .navigationSplitViewStyle(.balanced)
                """
            }

        case ".toolbarRole":
            return { _ in
                """
                NavigationStack {
                    Text("A browser-style bar")
                        .navigationTitle("Role")
                        .toolbarRole(.browser)
                        .toolbar {
                            ToolbarItem(placement: .topBarTrailing) {
                                Button { } label: { Image(systemName: "ellipsis.circle") }
                            }
                        }
                }
                """
            }

            return { _ in
                """
                Picker("Size", selection: $size) {
                    Text("Small").tag(0)
                    Text("Medium").tag(1)
                    Text("Large").tag(2)
                }
                .pickerStyle(.wheel)
                .defaultWheelPickerItemHeight(height)
                """
            }

        case ".buttonRepeatBehavior":
            return { _ in
                """
                Button {
                    count += 1
                } label: {
                    Label("Hold to repeat", systemImage: "plus.circle.fill")
                }
                .buttonStyle(.borderedProminent)
                .buttonRepeatBehavior(.enabled)
                """
            }

        case ".persistentSystemOverlays":
            return { _ in
                """
                ZStack {
                    LinearGradient(colors: [.indigo, .teal], startPoint: .top, endPoint: .bottom)
                    Text("Look at the bottom edge")
                }
                .persistentSystemOverlays(hidden ? .hidden : .automatic)
                """
            }

            return { _ in
                """
                NavigationStack {
                    List(items, id: \\.self) { Text($0) }
                        .navigationTitle("Search")
                        .searchable(text: $query, prompt: "Filter")
                        .searchPresentationDetents(tall ? [.large] : [.medium])
                }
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
