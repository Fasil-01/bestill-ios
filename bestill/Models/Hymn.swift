//
//  Hymn.swift
//  bestill
//
//  A hymn from the Christian tradition with its full historical context.
//  Loaded from `hymns.json` (100 entries) at app launch.
//
//  Each hymn carries a `mood` tag that drives the mood-aware playback
//  selection. A user with a "terrible" mood gets `consolation` hymns;
//  an "amazing" mood gets `praise`.
//

import Foundation

struct Hymn: Codable, Identifiable, Hashable {
    let id: Int
    let title: String
    let subtitle: String?
    let era: String?

    let author: String
    let year: String?
    let country: String?

    let tune: String?
    let composer: String?
    let scripture: String?
    let occasion: String?

    /// The historical paragraph — who wrote it, when, why.
    let story: String

    /// The lyrics, one stanza per array element. Newlines inside a stanza
    /// preserve the original line breaks.
    let stanzas: [String]

    /// Tag used by the mood-aware selection.
    let mood: HymnMood
}

enum HymnMood: String, Codable, Hashable {
    case consolation   // for users in pain
    case hope          // for users in uncertainty
    case neutral       // for default Okay state
    case gratitude     // for users feeling well
    case praise        // for users feeling great
}

extension Hymn {
    static let placeholder = Hymn(
        id: 0,
        title: "Be Still, My Soul",
        subtitle: "Katharina von Schlegel · 1752",
        era: "Baroque",
        author: "Katharina von Schlegel",
        year: "1752",
        country: "Germany",
        tune: "Finlandia",
        composer: "Jean Sibelius",
        scripture: "Psalm 46:10",
        occasion: "Comfort, funeral",
        story: "Schlegel's text was translated from German by Jane Borthwick in 1855. The pairing with Sibelius's Finlandia (1899) came in the 20th century, after the Finnish anthem became a worldwide melody of consolation.",
        stanzas: [
            "Be still, my soul: the Lord is on thy side;\nbear patiently the cross of grief or pain;\nleave to thy God to order and provide;\nin every change, He faithful will remain."
        ],
        mood: .consolation
    )
}
