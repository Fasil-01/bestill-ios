//
//  Verse.swift
//  bestill
//
//  A single Bible verse with its supporting editorial assets:
//    • the verse itself
//    • a one-sentence affirmation (the user's voice in italic)
//    • a typewritten prayer
//    • a reflection question
//
//  This is the most important model in the app — every reader card
//  starts with a Verse, and the daily streak is tied to verse completion.
//

import Foundation

/// One verse + the editorial bundle that surrounds it.
/// Decoded from `verses.json` at app launch.
struct Verse: Codable, Identifiable, Hashable {
    let id: String
    let reference: String          // e.g. "Psalm 46:10"
    let translation: String        // e.g. "NIV"
    let verse: String              // the scripture text itself
    let affirmation: String        // the user's first-person response
    let prayer: String              // the prayer typewritten on Pray
    let reflection: String          // a single contemplative question
    let category: ContentCategory

    /// Bonus context — moods this verse is well-suited to. Used by the
    /// mood-aware selection so a "terrible" check-in routes to consoling
    /// verses, an "amazing" check-in routes to gratitude.
    let moods: [Mood.RawValue]

    /// `true` when the verse is one of the small set shipped to free
    /// users. Plus subscribers see the entire library.
    let isStarter: Bool

    /// `true` for the small set shown during onboarding (so the user
    /// experiences a real reader card before they finish setup).
    let isOnboardingVerse: Bool

    /// Whether this verse is gated behind Plus.
    let requiresSubscription: Bool

    enum CodingKeys: String, CodingKey {
        case id, reference, translation, verse, affirmation, prayer, reflection
        case category = "cat"
        case moods, isStarter, isOnboardingVerse, requiresSubscription
    }
}

extension Verse {
    /// The placeholder used in previews and in the empty-library fallback.
    static let placeholder = Verse(
        id: "placeholder",
        reference: "Psalm 46:10",
        translation: "NIV",
        verse: "Be still, and know that I am God.",
        affirmation: "Right now, I stop trying to fix everything. I let God be God — and that is enough.",
        prayer: "Lord, quiet the storm inside me today. Speak peace over my anxious thoughts and let Your calm fill every corner of my heart. Amen.",
        reflection: "What worry do you need to release to God today?",
        category: .peace,
        moods: ["overwhelmed", "anxious"],
        isStarter: true,
        isOnboardingVerse: true,
        requiresSubscription: false
    )
}
