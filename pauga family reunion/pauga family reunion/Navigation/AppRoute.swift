//
//  AppRoute.swift
//  pauga family reunion
//
//  Created by Justin Pauga on 11/26/26.
//

import Foundation
import Reunion_Core

/// App-level composition of every feature's routes.
///
/// The App target is the composition root, so it is the only place that knows about
/// every feature. Each case wraps one feature's own `Route` type; features never
/// reference `AppRoute` or each other's routes (except Home → Events/UserDetails,
/// per the module map).
enum AppRoute: Route {
    case auth(AuthRoute)
    case events(EventsRoute)
    case userDetails(UserDetailsRoute)
}

// MARK: - Feature routes
// Interim home in the App target. Each enum moves into its feature package
// during Epic 3 (Nav Arch 3.1–3.3).

/// Destinations in the logged-out flow. Moves to `AuthFeature` in 3.1.
enum AuthRoute: Route {
    case signIn
    case signUp
}

/// Event destinations. Moves to `EventsFeature` in 3.3.
///
/// Routes carry an event ID rather than an `EventModel` so they stay `Codable`
/// for state restoration and deep links.
enum EventsRoute: Route {
    case detail(eventID: UUID)
    case create
    case edit(eventID: UUID)
}

/// User detail destinations. Moves to `UserDetailsFeature` in 3.2.
enum UserDetailsRoute: Route {
    /// The logged-in user's profile.
    case profile
}
