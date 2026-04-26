//
//  ContentService.swift
//  bestill
//
//  The single place that knows how to load and pick content. Three jobs:
//
//    1. Read the bundled JSON files (verses, quotes, words, hymns).
//    2. Filter content by the user's current category.
//    3. Pick today's verse/quote/word/hymn given the moment + position
//       cursors in `AppState`.
//
//  Selection is deterministic: same state → same output. This makes
//  the app testable without mocking time.
//

import Foundation
import os

@MainActor
final class ContentService: ObservableObject {

    private static let logger = Logger(
        subsystem: Bundle.main.bundleIdentifier ?? "com.bestill",
        category: "ContentService"
    )

    static let shared = ContentService()

    // MARK: - Loaded content

    @Published private(set) var verses: [Verse] = []
    @Published private(set) var quotes: [Quote] = []
    @Published private(set) var words:  [Word]  = []
    @Published private(set) var hymns:  [Hymn]  = []

    private init() { load() }

    // MARK: - Loading

    /// Reads the four JSON resources at startup. Failure is logged but
    /// non-fatal — the placeholders in each model take over so the UI
    /// never shows a blank screen.
    private func load() {
        verses = Self.decode("verses", as: [Verse].self) ?? [Verse.placeholder]
        quotes = Self.decode("quotes", as: [Quote].self) ?? [Quote.placeholder]
        words  = Self.decode("words",  as: [Word].self)  ?? [Word.placeholder]
        hymns  = Self.decode("hymns",  as: [Hymn].self)  ?? [Hymn.placeholder]
    }

    private static func decode<T: Decodable>(_ name: String, as type: T.Type) -> T? {
        guard let url = Bundle.main.url(forResource: name, withExtension: "json") else {
            logger.error("missing bundle resource \(name, privacy: .public).json")
            return nil
        }
        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode(type, from: data)
        } catch {
            logger.error("decode \(name, privacy: .public).json failed: \(error.localizedDescription, privacy: .public)")
            return nil
        }
    }

    // MARK: - Selection (deterministic)

    /// The verse the reader should show right now. Combines the daily
    /// position cursor with the moment offset so each moment of the day
    /// gets a distinct verse without duplicating the dataset.
    func currentVerse(for state: AppState) -> Verse {
        let pool = filtered(verses, category: state.category)
        guard !pool.isEmpty else { return .placeholder }
        let idx = (state.versePos + state.currentMoment().offset) % pool.count
        return pool[idx]
    }

    func currentQuote(for state: AppState) -> Quote {
        let pool = filtered(quotes, category: state.category)
        guard !pool.isEmpty else { return .placeholder }
        let idx = (state.quotePos + state.currentMoment().offset) % pool.count
        return pool[idx]
    }

    func currentWord(for state: AppState) -> Word {
        let pool = filtered(words, category: state.category)
        guard !pool.isEmpty else { return .placeholder }
        let idx = (state.wordPos + state.currentMoment().offset) % pool.count
        return pool[idx]
    }

    /// The hymn that matches the active mood. Falls back to neutral when
    /// the user hasn't checked in today.
    func currentHymn(for state: AppState) -> Hymn {
        let mood = state.activeMood?.mood.influence ?? .neutral
        let preferred: HymnMood = {
            switch mood {
            case .consolation: return .consolation
            case .neutral:     return .neutral
            case .gratitude:   return .gratitude
            }
        }()

        let pool = hymns.filter { $0.mood == preferred }
        guard !pool.isEmpty else { return hymns.first ?? .placeholder }
        let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 0
        return pool[dayOfYear % pool.count]
    }

    // MARK: - Filtering

    /// Filters by category if one is set. Always-keep order is preserved
    /// so the position cursor lands on the same item across launches.
    private func filtered<T>(_ items: [T], category: ContentCategory?) -> [T]
    where T: HasCategory {
        guard let category else { return items }
        let matches = items.filter { $0.category == category }
        return matches.isEmpty ? items : matches
    }
}

// MARK: - Category protocol

/// Lightweight protocol so the generic filter can work across our three
/// content types without copying the same code three times.
protocol HasCategory {
    var category: ContentCategory { get }
}

extension Verse: HasCategory {}
extension Quote: HasCategory {}
extension Word:  HasCategory {}
