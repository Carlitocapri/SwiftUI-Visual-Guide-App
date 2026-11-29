//
//  ExampleScreenViewer.swift
//  SwiftUI Visual Guide
//

import SwiftUI

struct ExampleScreenViewer: View {
    let screen: ExampleScreen

    @State private var selected: ExampleHotspot?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("Tap a numbered hotspot to see which views and modifiers built that part.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                ZStack(alignment: .topLeading) {
                    screen.content()

                    ForEach(screen.hotspots) { hotspot in
                        hotspotButton(hotspot)
                            .position(x: hotspot.position.x, y: hotspot.position.y)
                    }
                }
                .frame(width: screen.designSize.width, height: screen.designSize.height, alignment: .topLeading)
                .frame(maxWidth: .infinity)

                Text(screen.summary)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(20)
            .padding(.bottom, 120)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle(screen.name)
        .navigationBarTitleDisplayMode(.inline)
        .overlay(alignment: .bottom) {
            if let selected {
                infoCard(selected)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 12)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
    }

    private func hotspotButton(_ hotspot: ExampleHotspot) -> some View {
        let isSelected = selected?.id == hotspot.id

        return Button {
            withAnimation(.snappy) { selected = hotspot }
        } label: {
            Text("\(hotspot.number)")
                .font(.system(size: 11, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 22, height: 22)
                .background(isSelected ? Color.indigo : Theme.accent, in: .circle)
                .overlay {
                    Circle().strokeBorder(.white, lineWidth: 2)
                }
                .shadow(color: .black.opacity(0.2), radius: 3, y: 1)
                .frame(width: 40, height: 40)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Hotspot \(hotspot.number): \(hotspot.title)")
    }

    private func infoCard(_ hotspot: ExampleHotspot) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline) {
                Text("\(hotspot.number). \(hotspot.title)")
                    .font(.headline)

                Spacer(minLength: 8)

                Button {
                    withAnimation(.snappy) { selected = nil }
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.tertiary)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Close")
            }

            Text(LocalizedStringKey(hotspot.detail))
                .font(.subheadline)
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)

            HStack(spacing: 8) {
                if let lesson = hotspot.lesson {
                    NavigationLink {
                        LessonView(lesson: lesson)
                    } label: {
                        tag("Lesson · \(lesson.title)", icon: "book")
                    }
                    .buttonStyle(.plain)
                }

                if let entry = hotspot.glossaryEntry {
                    NavigationLink {
                        GlossaryDetailView(entry: entry)
                    } label: {
                        tag(entry.name, icon: "text.book.closed")
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 18))
        .shadow(color: .black.opacity(0.14), radius: 16, y: 6)
    }

    private func tag(_ text: String, icon: String) -> some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
            Text(text)
                .lineLimit(1)
        }
        .font(.caption.weight(.semibold))
        .foregroundStyle(Theme.accent)
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(Theme.accent.opacity(0.12), in: .capsule)
    }
}

#Preview {
    NavigationStack {
        ExampleScreenViewer(screen: ExampleScreens.all[0])
            .previewStores()
    }
}
