//
//  Quote.swift
//  bestill
//
//  A line from the Christian tradition — Bernard, Augustine, Bonhoeffer,
//  Lewis, Bach in his marginalia, etc. Quotes are the second card in the
//  daily triptych, sitting between the Scripture verse and the Hebrew
//  or Greek word.
//

import Foundation

struct Quote: Codable, Identifiable, Hashable {
    let id: String
    let text: String       // the quotation itself
    let author: String     // e.g. "Augustine"
    let source: String?    // e.g. "Confessions, Book X"
    let year: String?      // e.g. "c. 400"
    let category: ContentCategory

    enum CodingKeys: String, CodingKey {
        case id, text, author, source, year
        case category = "cat"
    }
}

extension Quote {
    static let placeholder = Quote(
        id: "placeholder",
        text: "You have made us for yourself, O Lord, and our hearts are restless until they rest in you.",
        author: "Augustine",
        source: "Confessions",
        year: "c. 400",
        category: .peace
    )
}
