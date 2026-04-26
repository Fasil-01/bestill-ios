//
//  bestillApp.swift
//  bestill
//
//  Created by the bestill team.
//  A quiet place each day.
//

import SwiftUI

@main
struct bestillApp: App {

    /// The single source of truth for the running app.
    /// Persisted to disk via `Persistence.swift`.
    @StateObject private var state = AppState.load()

    /// Forces dark mode app-wide. The brand is built around plum gradients
    /// and warm-glow glass; light mode would break the editorial feel.
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(state)
                .preferredColorScheme(.dark)
                .tint(.brandWarmGlow)
                .onAppear { state.boot() }
        }
    }
}

/// The root chooses between onboarding and the reader based on saved state.
struct RootView: View {
    @EnvironmentObject private var state: AppState

    var body: some View {
        ZStack {
            if state.onboarding.completed {
                ReaderView()
            } else {
                OnboardingFlow()
            }
        }
        .animation(.easeInOut(duration: 0.4), value: state.onboarding.completed)
    }
}
