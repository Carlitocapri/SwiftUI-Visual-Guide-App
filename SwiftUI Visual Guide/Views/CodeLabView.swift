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
    @StateObject private var snippets = SnippetStore()
    @State private var showingNamePrompt = false
    @State private var nameText = ""
    @State private var renamingID: UUID?

    private var result: CodeLabResult {
        CodeLabParser.parse(source)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                subtitle
                shelf
                previewSection
                descriptionSection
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
        .alert(
            renamingID == nil ? "Save snippet" : "Rename snippet",
            isPresented: $showingNamePrompt
        ) {
            TextField("Name", text: $nameText)

            Button("Save") { commitName() }

            Button("Cancel", role: .cancel) { renamingID = nil }
        } message: {
            if renamingID == nil {
                Text("Saving under a name you already used replaces that snippet.")
            }
        }
    }

    // MARK: - Saved snippets

    private var shelf: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Saved snippets")
                    .font(.subheadline.weight(.semibold))

                Spacer(minLength: 0)

                Button {
                    beginSave()
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "square.and.arrow.down")
                        Text("Save")
                    }
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Theme.accent)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Theme.accent.opacity(0.12), in: .capsule)
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Save this snippet")
            }

            if snippets.snippets.isEmpty {
                Text("Save the code you want to come back to. It stays here between launches.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(snippets.snippets) { snippet in
                            snippetChip(snippet)
                        }
                    }
                    .padding(.vertical, 2)
                }
            }
        }
        .padding(14)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 18))
    }

    private func snippetChip(_ snippet: CodeSnippet) -> some View {
        Button {
            source = snippet.source
        } label: {
            VStack(alignment: .leading, spacing: 2) {
                Text(snippet.name)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Theme.accent)
                    .lineLimit(1)

                Text(snippet.firstLine)
                    .font(.system(size: 10.5, design: .monospaced))
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background(Theme.accent.opacity(0.08), in: .rect(cornerRadius: 10))
        }
        .buttonStyle(.plain)
        .contextMenu {
            Button {
                beginRename(snippet)
            } label: {
                Label("Rename", systemImage: "pencil")
            }

            Button(role: .destructive) {
                snippets.remove(snippet.id)
            } label: {
                Label("Delete", systemImage: "trash")
            }
        }
        .accessibilityLabel("Open snippet \(snippet.name)")
    }

    private func beginSave() {
        renamingID = nil
        nameText = suggestedName
        showingNamePrompt = true
    }

    private func beginRename(_ snippet: CodeSnippet) {
        renamingID = snippet.id
        nameText = snippet.name
        showingNamePrompt = true
    }

    private func commitName() {
        if let renamingID {
            snippets.rename(renamingID, to: nameText)
        } else {
            snippets.save(name: nameText, source: source)
        }

        renamingID = nil
    }

    /// A first guess at a name, taken from the code's first view.
    private var suggestedName: String {
        for line in source.split(separator: "\n") {
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            guard let first = trimmed.first, first.isLetter else { continue }

            let word = trimmed.prefix { $0.isLetter || $0.isNumber }
            if !word.isEmpty {
                return String(word)
            }
        }

        return "Snippet"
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

    // MARK: - Description

    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Label("What this makes", systemImage: "magnifyingglass")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)

            if let document = result.document {
                Text(CodeLabDescription.summary(for: document, warnings: result.warnings))
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)
            } else if let error = result.error {
                Text(error)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 18))
        .animation(.snappy, value: source)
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
                referenceRow("Stacks", "VStack(spacing: 12) { }   HStack { }   ZStack { }   LazyVStack { }   LazyHStack { }")
                referenceRow("Containers", "Group { }   ScrollView { }   Section { }   List { }   Form { }   NavigationStack { }   LazyVGrid(columns: []) { }")
                referenceRow("Views", "Text(\"Hi\")   Image(systemName: \"star.fill\")   Label(\"Home\", systemImage: \"house\")   Button(\"Tap me\") { }   Toggle(\"Sound\", isOn: .constant(true))   Color.pink")
                referenceRow("Shapes", "Circle()   Rectangle()   RoundedRectangle(cornerRadius: 12)   Capsule()   Ellipse()   Spacer()   .strokeBorder(.teal, lineWidth: 3)")
                referenceRow("Gradients", "LinearGradient(colors: [.pink, .orange], startPoint: .top, endPoint: .bottom)   Circle().fill(.linearGradient(colors: [.teal, .blue], startPoint: .top, endPoint: .bottom))")
                referenceRow("Repeats", "ForEach(0..<3) { Circle() }   ForEach(0..<4) { index in Text(\"Hi\") }")
                referenceRow("Modifiers", ".font(.title3)   .font(.system(size: 24))   .fontWeight(.semibold)   .fontDesign(.serif)   .bold()   .italic()   .fill(.pink)   .frame(width: 70, height: 70)   .padding(12)   .opacity(0.6)   .background(.teal)   .offset(x: 10, y: -4)   .scaleEffect(1.2)   .rotationEffect(.degrees(20))   .cornerRadius(16)   .clipShape(.rect(cornerRadius: 16))   .shadow(radius: 8)   .blur(radius: 3)   .glassEffect(.regular)   .animation(.pulse)")
                referenceRow("Note", "Unknown modifiers are skipped with a note, so the rest of the code still renders.")
                referenceRow("Colours", ".indigo   .pink   .teal   .orange   .purple   .blue   .red   .green   .yellow   .mint")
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
