//
//  AppRouter.swift
//  pauga family reunion
//
//  Created by Justin Pauga on 11/26/26.
//

import Observation
import SwiftUI
import Reunion_Core

/// Owns the navigation path for the app's single root `NavigationStack`.
///
/// `push` accepts any `Route`, so each feature can push its own route type and
/// handle it with its own `.navigationDestination(for:)` on the shared stack.
@MainActor
@Observable
final class AppRouter {
    var path = NavigationPath()

    init(path: NavigationPath = NavigationPath()) {
        self.path = path
    }

    func push<R: Route>(_ route: R) {
        path.append(route)
    }

    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        guard !path.isEmpty else { return }
        path.removeLast(path.count)
    }
}
