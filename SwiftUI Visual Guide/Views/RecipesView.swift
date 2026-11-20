//
//  RecipesView.swift
//  SwiftUI Visual Guide
//

import SwiftUI
import UIKit

struct RecipesView: View {
    @EnvironmentObject private var progress: ProgressStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                header

                ForEach(Recipes.all) { recipe in
                    recipeCard(recipe)
                }

                Text("Each step adds one part and explains why.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 8)
            }
            .padding(20)
            .padding(.bottom, 40)
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.visible, for: .navigationBar)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Recipes")
                .font(.system(size: 34, weight: .bold))
                .foregroundStyle(.primary)

            Text("\(progress.builtRecipeCount) of \(Recipes.all.count) built")
                .font(.caption.weight(.medium))
                .foregroundStyle(.secondary)
                .contentTransition(.numericText())

            Text("Build something, one step at a time.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private func recipeCard(_ recipe: Recipe) -> some View {
        ZStack(alignment: .topTrailing) {
            NavigationLink {
                RecipeDetailView(recipe: recipe)
            } label: {
                cardBody(recipe)
            }
            .buttonStyle(.plain)

            tickButton(recipe)
                .padding(.top, 10)
                .padding(.trailing, 10)
        }
    }

    private func cardBody(_ recipe: Recipe) -> some View {
        HStack(spacing: 14) {
            RecipeCanvas(document: recipe.finalDocument, height: 170)
                .frame(width: 160)

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 5) {
                    Text(recipe.name)
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(.primary)
                        .lineLimit(1)

                    if progress.isRecipeBuilt(recipe.id) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(Theme.accent)
                            .accessibilityHidden(true)
                    }
                }

                Text("\(recipe.steps.count) steps · \(recipe.partCount) parts")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Spacer(minLength: 0)

            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(Theme.accent)
        }
        .padding(14)
        .hudSurface(radius: 24)
        .contentShape(.rect)
    }

    private func tickButton(_ recipe: Recipe) -> some View {
        let done = progress.isRecipeBuilt(recipe.id)

        return Button {
            withAnimation(.snappy) { progress.toggleRecipe(recipe.id) }
            UINotificationFeedbackGenerator().notificationOccurred(.success)
        } label: {
            Image(systemName: done ? "checkmark.circle.fill" : "circle")
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(done ? Theme.accent : Color.primary.opacity(0.18))
                .frame(width: 34, height: 34)
                .contentShape(.circle)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(done ? "Mark \(recipe.name) as not built" : "Mark \(recipe.name) as built")
    }
}

struct RecipeDetailView: View {
    let recipe: Recipe

    @EnvironmentObject private var store: PlaygroundStore

    @State private var document: PlaygroundDocument
    @State private var appliedCount = 0
    @State private var isBuilding = false
    @State private var showsAnswer = false

    init(recipe: Recipe) {
        self.recipe = recipe
        _document = State(initialValue: recipe.document(upTo: 0))
    }

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                if isBuilding {
                    buildingContent
                } else {
                    walkthroughContent
                }
            }
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle(recipe.name)
            .navigationBarTitleDisplayMode(.inline)
            .onChange(of: appliedCount) { _, _ in
                withAnimation(.snappy) {
                    proxy.scrollTo("preview", anchor: .top)
                }
            }
        }
    }

    private var walkthroughContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Follow the steps — the preview and code fill in as you go.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            RecipeCanvas(document: document, height: 200)
                .id("preview")

            codePanel(code: document.code)

            VStack(spacing: 10) {
                ForEach(recipe.steps) { step in
                    stepRow(step)
                }
            }

            if finishedSteps {
                buildYourselfButton
            }
        }
        .padding(20)
        .padding(.bottom, 30)
    }

    private var finishedSteps: Bool {
        appliedCount >= (recipe.steps.last?.id ?? 0)
    }

    private var buildYourselfButton: some View {
        Button {
            startBuilding()
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "square.and.pencil")
                Text("Build it yourself")
            }
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 15)
            .background(Theme.accent, in: .capsule)
        }
        .buttonStyle(.plain)
        .accessibilityHint("Clears the playground and hides the code")
    }

    // MARK: - Building from memory

    private var buildingContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Your turn. Open the Playground tab and build this on your own — your work shows up here as you go.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            RecipeCanvas(document: store.document, height: 200)

            checklist

            Button {
                withAnimation(.snappy) { showsAnswer.toggle() }
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: showsAnswer ? "eye.slash" : "eye")
                    Text(showsAnswer ? "Hide the answer" : "Show the answer")
                }
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Theme.accent)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(Theme.accent.opacity(0.12), in: .capsule)
            }
            .buttonStyle(.plain)

            if showsAnswer {
                VStack(alignment: .leading, spacing: 8) {
                    Text("The answer")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)

                    codePanel(code: recipe.finalDocument.code)
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }

            Button {
                withAnimation(.snappy) {
                    isBuilding = false
                    showsAnswer = false
                }
            } label: {
                Text("Back to the steps")
                    .font(.footnote.weight(.medium))
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
            }
            .buttonStyle(.plain)
        }
        .padding(20)
        .padding(.bottom, 30)
    }

    private var checklist: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Checklist")
                .font(.title3.weight(.bold))
                .foregroundStyle(.primary)

            ForEach(recipe.steps) { step in
                HStack(alignment: .top, spacing: 10) {
                    Text("\(step.id)")
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundStyle(Theme.accent)
                        .frame(width: 22, height: 22)
                        .background(Theme.accent.opacity(0.12), in: .circle)

                    Text(step.title)
                        .font(.subheadline)
                        .foregroundStyle(.primary)
                        .fixedSize(horizontal: false, vertical: true)

                    Spacer(minLength: 0)
                }
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 18))
    }

    private func startBuilding() {
        let blank = PlaygroundDocument(
            root: PlaygroundPart(kind: recipe.base.root.kind, spacing: recipe.base.root.spacing),
            cornerRadius: recipe.base.cornerRadius
        )

        withAnimation(.snappy) {
            isBuilding = true
            showsAnswer = false
        }

        store.replace(with: blank)
    }

    private func codePanel(code: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("SwiftUI Code")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.7))

            ScrollView([.horizontal, .vertical]) {
                Text(CodeHighlighter.highlight(code, scheme: .dark))
                    .font(.system(size: 12.5, design: .monospaced))
                    .lineSpacing(2)
                    .padding(.bottom, 2)
            }
            .frame(maxHeight: 200)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(red: 0.10, green: 0.11, blue: 0.15), in: .rect(cornerRadius: 18))
    }

    private func stepRow(_ step: RecipeStep) -> some View {
        let applied = appliedCount >= step.id

        return HStack(alignment: .top, spacing: 12) {
            ZStack {
                Circle()
                    .fill(applied ? Theme.accent : Theme.accent.opacity(0.12))
                    .frame(width: 30, height: 30)

                if applied {
                    Image(systemName: "checkmark")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundStyle(.white)
                } else {
                    Text("\(step.id)")
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .foregroundStyle(Theme.accent)
                }
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(step.title)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(step.explanation)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 6)

            Button {
                apply(step)
            } label: {
                Text("Show me")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Theme.accent)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Theme.accent.opacity(0.12), in: .capsule)
            }
            .buttonStyle(.plain)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemGroupedBackground), in: .rect(cornerRadius: 18))
    }

    private func apply(_ step: RecipeStep) {
        let built = recipe.document(upTo: step.id)

        withAnimation(.snappy) {
            document = built
            appliedCount = max(appliedCount, step.id)
        }

        store.replace(with: built)
    }
}

/// A small, scaled render of a playground document.
struct RecipeCanvas: View {
    let document: PlaygroundDocument
    var height: CGFloat = 170

    var body: some View {
        GeometryReader { proxy in
            let scale = min(proxy.size.width / 300, proxy.size.height / 220)

            ZStack {
                CanvasBackground()

                PlaygroundPreview(document: document)
                    .frame(width: 300, height: 220)
                    .scaleEffect(scale)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
            .clipShape(.rect(cornerRadius: 18))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .strokeBorder(Color.primary.opacity(0.06), lineWidth: 1)
            }
            .allowsHitTesting(false)
        }
        .frame(height: height)
    }
}

#Preview {
    NavigationStack {
        RecipesView()
            .environmentObject(PlaygroundStore())
            .environmentObject(ProgressStore())
    }
}
