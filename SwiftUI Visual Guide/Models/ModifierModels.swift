//
//  ModifierModels.swift
//  SwiftUI Visual Guide
//

import SwiftUI

/// One modifier in the library, with the plain view and the same view modified
/// so the effect can be seen side by side.
struct ModifierEntry: Identifiable {
    let id: String
    let name: String
    let signature: String
    let category: String
    let summary: String
    let code: String
    let params: [ParamSpec]
    let initial: DemoValues
    /// The snippet rewritten for the values a control is set to, when the
    /// entry has more in it than the one line its signature shows.
    var codeFor: ((DemoValues) -> String)? = nil
    let before: (DemoValues) -> AnyView
    let after: (DemoValues) -> AnyView

    var isAdjustable: Bool {
        !params.isEmpty
    }
}
