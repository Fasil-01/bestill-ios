//
//  AppState.swift
//  bestill
//
//  The single source of truth. Owns every piece of mutable state in the app
//  (onboarding progress, streak, mood, current category, saved verses, etc.).
//
//  This mirrors the `state` object in the web prototype (~50 properties).
//  Persistence is handled by `Persistence.swift` — every mutation writes
//  to disk automatically via the `didSet` hook below.
//
//  When iOS 17+ becomes the minimum, this whole file can be replaced with
//  a `@Observable` class backed by SwiftData. The shape of the data won't
//  change — only the framework underneath.
//

import Foundation
import Combine

@MainActor
final class AppState: ObservableObject {

    // ── Onboarding ──────────────────────────────────────────────────
    @Published var onboarding: OnboardingState = .empty {
        didSet { schedulePersist() }
    }

    // ── Daily practice ──────────────────────────────────────────────
    @Published var streak: StreakState = .empty {
        didSet { schedulePersist() }
    }

    /// Current theme/category the user is reading. `nil` means a curated
    /// "for you" mix is used.
    @Published var category: ContentCategory? = .peace {
        didSet { schedulePersist() }
    }

    /// Position cursors into each content list, advanced once per day.
    /// `momentOffset()` adds 0/1/2 so morning/midday/evening get distinct
    /// triptychs without duplicating data.
    @Published var versePos: Int = 0 { didSet { schedulePersist() } }
    @Published var quotePos: Int = 0 { didSet { schedulePersist() } }
    @Published var wordPos:  Int = 0 { didSet { schedulePersist() } }

    // ── Mood ────────────────────────────────────────────────────────
    /// Today's most-recent mood check-in. Influences which category and
    /// hymn the user sees. Resets at midnight.
    @Published var activeMood: ActiveMood? {
        didSet { schedulePersist() }
    }

    /// All mood check-ins, keyed by ISO date (YYYY-MM-DD).
    @Published var moodCheckins: [String: [Moment.RawValue: ActiveMood]] = [:] {
        didSet { schedulePersist() }
    }

    // ── User library ────────────────────────────────────────────────
    @Published var savedVerseIDs: Set<String> = [] {
        didSet { schedulePersist() }
    }

    // ── Subscription ────────────────────────────────────────────────
    @Published var subscription: SubscriptionState = .free {
        didSet { schedulePersist() }
    }

    // ── UI flags (not persisted) ────────────────────────────────────
    /// Force a particular moment for testing. `nil` = use system clock.
    @Published var forcedMoment: Moment? = nil

    // ── Persistence machinery ───────────────────────────────────────
    private var persistTask: Task<Void, Never>?

    /// Coalesces rapid mutations into one disk write. Without this, scrolling
    /// the reader would write to disk on every paged swipe.
    private func schedulePersist() {
        persistTask?.cancel()
        persistTask = Task { [weak self] in
            try? await Task.sleep(nanoseconds: 250_000_000) // 250 ms
            guard !Task.isCancelled, let self else { return }
            Persistence.save(self.snapshot())
        }
    }

    // MARK: - Lifecycle

    /// Called once at app launch. Reconciles streak with today's date,
    /// expires yesterday's mood, and resets daily counters if needed.
    func boot() {
        rolloverIfNewDay()
    }

    /// Returns the current moment of the day from the system clock.
    /// Override-able via `forcedMoment` for previews and testing.
    func currentMoment() -> Moment {
        if let f = forcedMoment { return f }
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 0..<12:  return .morning
        case 12..<18: return .midday
        default:      return .evening
        }
    }

    /// If the calendar day has rolled over since last launch, clear today-only
    /// state. The streak itself is *not* reset here (that's done at completion
    /// time, with grace-period logic).
    func rolloverIfNewDay() {
        let today = Self.todayKey()
        if streak.lastBootDate != today {
            // It's a new day. Today's mood resets; streak counters stay.
            activeMood = nil
            streak.lastBootDate = today
            streak.momentsCompletedToday = []
        }
    }

    static func todayKey(date: Date = Date()) -> String {
        isoDayFormatter.string(from: date)
    }

    /// Cached formatter — DateFormatter is expensive to construct, and
    /// `todayKey()` is called on every state mutation via `schedulePersist`.
    private static let isoDayFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        f.timeZone = .current
        return f
    }()
}

// MARK: - Snapshot (for persistence)

extension AppState {

    /// A pure-data Codable mirror of the state, used for persistence.
    /// Keeping the snapshot separate from `AppState` itself means we can
    /// evolve the app object freely without breaking saved files.
    struct Snapshot: Codable {
        var onboarding: OnboardingState
        var streak: StreakState
        var category: ContentCategory?
        var versePos: Int
        var quotePos: Int
        var wordPos: Int
        var activeMood: ActiveMood?
        var moodCheckins: [String: [String: ActiveMood]]
        var savedVerseIDs: [String]
        var subscription: SubscriptionState
    }

    func snapshot() -> Snapshot {
        Snapshot(
            onboarding: onboarding,
            streak: streak,
            category: category,
            versePos: versePos,
            quotePos: quotePos,
            wordPos: wordPos,
            activeMood: activeMood,
            moodCheckins: moodCheckins,
            savedVerseIDs: Array(savedVerseIDs),
            subscription: subscription
        )
    }

    func apply(_ s: Snapshot) {
        onboarding = s.onboarding
        streak = s.streak
        category = s.category
        versePos = s.versePos
        quotePos = s.quotePos
        wordPos  = s.wordPos
        activeMood = s.activeMood
        moodCheckins = s.moodCheckins
        savedVerseIDs = Set(s.savedVerseIDs)
        subscription = s.subscription
    }

    /// Build a fresh `AppState` with persisted data (or empty defaults).
    /// Must be called from the main actor (which the SwiftUI App init is).
    static func load() -> AppState {
        let state = AppState()
        if let snap = Persistence.load() {
            // We're on main here (SwiftUI App init is MainActor-isolated),
            // so applying immediately is safe.
            state.apply(snap)
        }
        return state
    }
}
