//
//  CodeLabView.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// Write a small piece of SwiftUI, watch it render, then add it to the playground.
struct CodeLabView: View {
    @EnvironmentObject private var store: PlaygroundStore
    @Environment(\.dismiss) private var dismiss

    @AppStorage("codeLab.source") private var source = CodeLabParser.example

    @State private var showingReference = false

    private var result: CodeLabResult {
        CodeLabParser.parse(source)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                subtitle
                previewSection
                status
                editorCard
                referenceCard
                addButton
            }
            .padding(20)
            .padding(.bottom, 30)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("Code lab")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.visible, for: .navigationBar)
    }

    private var subtitle: some View {
        Text("Write SwiftUI, see it run, then add it to your playground.")
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .fixedSize(horizontal: false, vertical: true)
    }

    // MARK: - Editor

    private var editorCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Your code")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.7))

                Spacer(minLength: 0)

                Button {
                    source = CodeLabParser.example
                } label: {
                    Text("Example")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Theme.accent)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Load the example code")
            }

            TextEditor(text: $source)
                .font(.system(size: 13, design: .monospaced))
                .scrollContentBackground(.hidden)
                .foregroundStyle(.white)
                .tint(Theme.accent)
                .frame(height: 220)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .accessibilityLabel("Your SwiftUI code")
        }
        .padding(14)
        .background(Color(red: 0.10, green: 0.11, blue: 0.15), in: .rect(cornerRadius: 18))
    }

    // MARK: - Status

    @ViewBuilder
    private var status: some View {
        if let error = result.error {
            HStack(alignment: .top, spacing: 6) {
                Image(systemName: "exclamationmark.circle.fill")
                Text(error)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .font(.caption)
            .foregroundStyle(.red)
        } else if !result.warnings.isEmpty {
            VStack(alignment: .leading, spacing: 2) {
                ForEach(Array(result.warnings.enumerated()), id: \.offset) { _, warning in
                    Text(warning)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .font(.caption)
            .foregroundStyle(.orange)
        } else if result.canAdd {
            HStack(spacing: 6) {
                Image(systemName: "checkmark.circle.fill")
                Text("Ready to add.")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
    }

    // MARK: - Preview

    private var previewSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Preview")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.secondary)

            if let document = result.document {
                RecipeCanvas(document: document, height: 200)
            } else {
                ZStack {
                    CanvasBackground()

                    Text("Fix the code above to see it.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(height: 200)
                .clipShape(.rect(cornerRadius: 18))
            }
        }
    }

    // MARK: - Reference

    private var referenceCard: some View {
        DisclosureGroup(isExpanded: $showingReference) {
            VStack(alignment: .leading, spacing: 10) {
                referenceRow("Stacks", "VStack(spacing: 12) { }   HStack { }   ZStack { }   Group { }")
                referenceRow("Views", "Text(\"Hi\")   Image(systemName: \"star.fill\")   Color.pink")
                referenceRow("Shapes", "Circle()   Rectangle()   RoundedRectangle(cornerRadius: 12)   Capsule()   Ellipse()   Spacer()   .strokeBorder(.teal, lineWidth: 3)")
                referenceRow("Repeats", "ForEach(0..<3) { Circle() }   ForEach(0..<4) { index in Text(\"Hi\") }")
                referenceRow("Modifiers", ".font(.title3)   .fontWeight(.semibold)   .fontDesign(.serif)   .bold()   .italic()   .fill(.pink)   .frame(width: 70, height: 70)   .padding(12)   .opacity(0.6)   .background(.teal)   .offset(x: 10, y: -4)   .scaleEffect(1.2)   .rotationEffect(.degrees(20))   .glassEffect(.regular)   .animation(.pulse)")
                referenceRow("Note", "Rounding comes from the playground's corner radius slider, so a cornerRadius in the code is accepted but ignored.")
                referenceRow("Colours", ".indigo   .pink   .teal   .orange   .purple   .blue")
            }
            .padding(.top, 10)
        } label: {
            Text("What you can write")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.primary)
        }
        .padding(14)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 18))
    }

    private func referenceRow(_ title: String, _ body: String) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.primary)

            Text(body)
                .font(.system(size: 11.5, design: .monospaced))
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    // MARK: - Adding

    private var addButton: some View {
        Button {
            addToPlayground()
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "plus.circle.fill")
                Text("Add to playground")
            }
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                result.canAdd ? Theme.accent : Theme.accent.opacity(0.4),
                in: .capsule
            )
        }
        .buttonStyle(.plain)
        .disabled(!result.canAdd)
        .accessibilityHint("Adds the preview as a part of your playground")
    }

    private func addToPlayground() {
        guard let document = result.document else { return }
        store.addCreation(document.root, to: store.document.root.id)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        CodeLabView()
            .environmentObject(PlaygroundStore())
    }
}
