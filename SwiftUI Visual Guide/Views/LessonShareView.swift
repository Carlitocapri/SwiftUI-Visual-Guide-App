//
//  LessonShareView.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import UIKit

/// Turns one lesson into a shareable image card.
struct LessonShareView: View {
    let lesson: Lesson
    let values: DemoValues

    @Environment(\.dismiss) private var dismiss

    @State private var appearance = 0
    @State private var density = 0
    @State private var sharePayload: SharePayload?
    @State private var copied = false

    private var cardScheme: ColorScheme {
        appearance == 0 ? .light : .dark
    }

    private var isDetailed: Bool {
        density == 1
    }

    private var codeLines: Int {
        isDetailed ? 8 : 3
    }

    private var codeText: String {
        let lines = lesson.code(values).components(separatedBy: "\n")
        return lines.prefix(codeLines).joined(separator: "\n")
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Share this lesson")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundStyle(.primary)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    card
                        .frame(maxWidth: .infinity)

                    HStack(spacing: 10) {
                        ShareChoicePicker(options: ["Light", "Dark"], selection: $appearance)
                        ShareChoicePicker(options: ["Compact", "Detailed"], selection: $density)
                    }

                    Button {
                        shareImage()
                    } label: {
                        HStack(spacing: 8) {
                            Text("Share image")
                                .font(.headline)

                            Image(systemName: "chevron.right")
                                .font(.headline.weight(.semibold))
                        }
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 17)
                        .background(Theme.accent, in: .capsule)
                    }
                    .buttonStyle(.plain)

                    Button {
                        copyCode()
                    } label: {
                        Text(copied ? "Copied" : "Copy code")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(Theme.accent)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 8)
                    }
                    .buttonStyle(.plain)
                }
                .padding(20)
                .padding(.bottom, 24)
            }
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") { dismiss() }
                }
            }
            .sheet(item: $sharePayload) { payload in
                ActivityView(items: [payload.image])
            }
            .task(id: copied) {
                guard copied else { return }
                try? await Task.sleep(for: .seconds(1.5))
                copied = false
            }
        }
    }

    // MARK: - Card

    private var card: some View {
        ZStack {
            CanvasBackground()

            VStack(alignment: .leading, spacing: 16) {
                Text(lesson.title)
                    .font(.system(size: 26, weight: .bold))
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)

                if isDetailed {
                    Text(lesson.subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }

                demoArea

                Text(CodeHighlighter.highlight(codeText, scheme: cardScheme))
                    .font(.system(size: 12.5, design: .monospaced))
                    .lineSpacing(3)
                    .fixedSize(horizontal: false, vertical: true)

                Text("SwiftUI Visual Guide")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
            }
            .padding(22)
        }
        .frame(width: 330)
        .clipShape(.rect(cornerRadius: 24))
        .overlay {
            RoundedRectangle(cornerRadius: 24)
                .strokeBorder(Color.primary.opacity(0.06), lineWidth: 1)
        }
        .shadow(color: .black.opacity(0.08), radius: 14, y: 8)
        .colorScheme(cardScheme)
    }

    private var demoArea: some View {
        GeometryReader { proxy in
            let scale = min(proxy.size.width / 300, proxy.size.height / 200)

            ZStack {
                lesson.demo(values)
                    .frame(width: 300, height: 200)
                    .scaleEffect(scale)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
        }
        .frame(height: 150)
        .frame(maxWidth: .infinity)
    }

    // MARK: - Actions

    @MainActor
    private func shareImage() {
        let renderer = ImageRenderer(content: card)
        renderer.scale = 3

        guard let image = renderer.uiImage else { return }
        sharePayload = SharePayload(image: image)
    }

    private func copyCode() {
        UIPasteboard.general.string = lesson.code(values)
        withAnimation(.snappy) { copied = true }
    }
}

/// A two-option pill control, matching the share card's choices.
struct ShareChoicePicker: View {
    let options: [String]
    @Binding var selection: Int

    var body: some View {
        HStack(spacing: 4) {
            ForEach(options.indices, id: \.self) { index in
                Button {
                    withAnimation(.snappy) { selection = index }
                } label: {
                    Text(options[index])
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(selection == index ? Theme.accent : Color.secondary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 9)
                        .background(
                            selection == index ? Theme.accent.opacity(0.14) : Color.clear,
                            in: .capsule
                        )
                }
                .buttonStyle(.plain)
            }
        }
        .padding(4)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .capsule)
    }
}

struct SharePayload: Identifiable {
    let id = UUID()
    let image: UIImage
}

/// Hands items to the system share sheet.
struct ActivityView: UIViewControllerRepresentable {
    let items: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) { }
}

#Preview {
    LessonShareView(lesson: FoundationsChapter.textLesson, values: FoundationsChapter.textLesson.initial)
        .previewStores()
}
