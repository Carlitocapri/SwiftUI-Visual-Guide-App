//
//  OpenInPlaygroundButton.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// Takes a snippet of SwiftUI to the playground. Snippets the code lab can read
/// replace the playground; anything richer opens the code lab with the snippet
/// filled in and whatever the parser could not read named in its status line.
struct OpenInPlaygroundButton: View {
    let code: String

    @AppStorage("codeLab.source") private var labSource = CodeLabParser.example

    @State private var showingLab = false

    var body: some View {
        Button {
            open()
        } label: {
            HStack(spacing: 5) {
                Image(systemName: "square.on.circle")
                Text("Open in playground")
            }
            .font(.caption.weight(.semibold))
            .foregroundStyle(Theme.accent)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(Theme.accent.opacity(0.12), in: .capsule)
        }
        .buttonStyle(.plain)
        .accessibilityHint("Build this snippet in the playground")
        .sheet(isPresented: $showingLab) {
            NavigationStack {
                CodeLabView()
                    .toolbar {
                        ToolbarItem(placement: .topBarLeading) {
                            Button("Done") { showingLab = false }
                        }
                    }
            }
        }
    }

    private func open() {
        let result = CodeLabParser.parse(code)

        if let document = result.document, result.canAdd {
            AppRouter.shared.openInPlayground(document)
        } else {
            labSource = code
            showingLab = true
        }
    }
}


#Preview {
    OpenInPlaygroundButton(code: "Text(\"Hello, SwiftUI\")")
        .padding()
        .previewStores()
}
