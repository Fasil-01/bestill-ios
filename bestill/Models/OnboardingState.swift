//
//  OnboardingState.swift
//  bestill
//
//  Captures the user's answers from the 36-screen onboarding flow.
//  Separated from `AppState` so it can be passed cleanly to the streak
//  screen, the snapshot summary, and the mood-aware selection logic.
//

import Foundation

struct OnboardingState: Codable, Hashable {

    /// The user's first name, asked on slide 4. Optional — if they skip
    /// it, we use "friend" as a fallback throughout the app.
    var name: String? = nil

    /// Slide 9 — what does stillness feel like to you?
    var q1: Q1Answer? = nil

    /// Slide 11 — how often do you pray?
    var q2: Q2Answer? = nil

    /// Slide 13 — what is the hardest part right now?
    var q3: Q3Answer? = nil

    /// Slide 5 — age range, used to tailor copy ("speak to you, not past you").
    var ageRange: AgeRange? = nil

    /// Slide 6 — self-reported phone hours per day, used in the
    /// reflection screen ("you are looking for stillness in a phone-saturated life").
    var phoneHours: Int? = nil

    /// Slide 16 — denomination, used to tailor copy in slide 17 (Bible
    /// translation defaults).
    var denomination: Denomination? = nil

    /// Slide 18 — chips picked from "what's weighing on your heart".
    var heart: Set<Heart> = []

    /// Slide 29 — how committed do you feel today?
    var commitment: Commitment? = nil

    /// Slide 32 — when shall we call on you?
    var notifyMoment: NotifyMoment? = nil

    /// Slide 34 — the first theme the user picked.
    var firstCategory: ContentCategory? = nil

    /// True once the user finishes the flow (or skips to the paywall).
    var completed: Bool = false

    /// The slide number the user last saw, in case they bail mid-flow
    /// and the next launch resumes them.
    var lastSeenStep: Int = 1
}

extension OnboardingState {
    static let empty = OnboardingState()

    /// The display name with safe fallback for header copy.
    var displayName: String {
        if let n = name?.trimmingCharacters(in: .whitespaces), !n.isEmpty { return n }
        return "friend"
    }
}

// MARK: - Enums

enum Q1Answer: String, Codable, CaseIterable {
    case possible, rare, elusive, unknown
}

enum Q2Answer: String, Codable, CaseIterable {
    case daily, weekly, rarely, never
}

enum Q3Answer: String, Codable, CaseIterable {
    case distance, time, scripture, doubt
}

enum AgeRange: String, Codable, CaseIterable {
    case teen     = "13-19"
    case twenties = "20-29"
    case thirties = "30-39"
    case forties  = "40-49"
    case fifty    = "50+"
}

enum Denomination: String, Codable, CaseIterable {
    case catholic, protestant, orthodox, other
}

enum Heart: String, Codable, CaseIterable, Hashable {
    case anxiety, doubt, loneliness, depression, grief, guilt, purpose, none
}

enum Commitment: String, Codable, CaseIterable {
    case extreme   // "Extremely committed"
    case strong    // "Strongly committed"
    case moderate  // "Moderately — I'll try"
    case trying    // "Just trying it"
}

enum NotifyMoment: String, Codable, CaseIterable {
    case morning, midday, evening, off
}
