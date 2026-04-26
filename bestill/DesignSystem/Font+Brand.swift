//
//  Font+Brand.swift
//  bestill
//
//  The bestill type system uses three families:
//
//    • Cormorant Garamond — display serif, italic-first; the editorial voice
//    • IBM Plex Mono     — monospaced caps for kickers, bylines, timers
//    • Frank Ruhl Libre  — Hebrew display, used on the Word card
//
//  All three ship as `.ttf` in `Resources/`. They must also be declared
//  in `Info.plist` under `UIAppFonts` for SwiftUI to find them.
//
//  Until the .ttf files are added to the Xcode target, this file falls
//  back gracefully to system fonts so the project still builds.
//

import SwiftUI

extension Font {

    // MARK: - Display (Cormorant Garamond)

    /// The editorial voice — italic serif, generous size, used everywhere
    /// the brand wants to "speak" rather than "label".
    static func brandDisplay(size: CGFloat, italic: Bool = true) -> Font {
        let name = italic ? "CormorantGaramond-MediumItalic" : "CormorantGaramond-Medium"
        if UIFont(name: name, size: size) != nil {
            return .custom(name, size: size)
        }
        // Fallback: system serif italic. Visually similar enough to keep
        // the layout from collapsing while the .ttf is being added.
        return italic
            ? .system(size: size, weight: .medium, design: .serif).italic()
            : .system(size: size, weight: .medium, design: .serif)
    }

    /// A bold variant used sparingly for in-line emphasis (`<em>`).
    static func brandDisplaySemibold(size: CGFloat) -> Font {
        let name = "CormorantGaramond-SemiBoldItalic"
        if UIFont(name: name, size: size) != nil {
            return .custom(name, size: size)
        }
        return .system(size: size, weight: .semibold, design: .serif).italic()
    }

    // MARK: - Body (Cormorant body weight)

    /// Body italic, lighter weight than display. Used for affirmations,
    /// captions, and reflective sub-text.
    static func brandBody(size: CGFloat) -> Font {
        let name = "CormorantGaramond-Italic"
        if UIFont(name: name, size: size) != nil {
            return .custom(name, size: size)
        }
        return .system(size: size, weight: .regular, design: .serif).italic()
    }

    // MARK: - Kicker (IBM Plex Mono caps)

    /// The mono caps used for "— A QUIET PLACE EACH DAY —" eyebrows,
    /// timer readouts, and verse references. Always upper-cased and
    /// letter-spaced (apply via `.tracking()` at the call site).
    static func brandKicker(size: CGFloat) -> Font {
        let name = "IBMPlexMono-Regular"
        if UIFont(name: name, size: size) != nil {
            return .custom(name, size: size)
        }
        return .system(size: size, weight: .regular, design: .monospaced)
    }

    // MARK: - Hebrew (Frank Ruhl Libre)

    /// The Hebrew display font used on the Word card. Right-to-left
    /// rendering is handled automatically by the system once the
    /// string is recognised as Hebrew.
    static func brandHebrew(size: CGFloat) -> Font {
        let name = "FrankRuhlLibre-Medium"
        if UIFont(name: name, size: size) != nil {
            return .custom(name, size: size)
        }
        return .system(size: size, weight: .medium, design: .serif)
    }
}

// MARK: - Tracking constants

/// Letter-spacing values used by kicker text. Apply with `.tracking()`.
/// These mirror the CSS `letter-spacing` values from the prototype.
enum BrandTracking {
    /// 0.42em equivalent at 10pt — used for full-width eyebrows.
    static let eyebrow: CGFloat = 4.2
    /// 0.32em equivalent — used for verse references.
    static let reference: CGFloat = 3.2
    /// 0.20em equivalent — used inside small mono labels.
    static let label: CGFloat = 2.0
}
