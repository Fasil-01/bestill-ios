//
//  Color+Brand.swift
//  bestill
//
//  The brand palette, lifted from the prototype's CSS custom properties.
//  Plum-deep backgrounds, warm-glow accents, cream text. Coral is reserved
//  for onboarding (and the mood-aware nudges in the reader); the rest of
//  the app uses Warm Glow.
//

import SwiftUI

extension Color {

    // MARK: - Core brand palette

    /// `#1A1218` — the deepest plum, used for the homescreen background.
    static let brandPlumDeep   = Color(red: 0x1A/255, green: 0x12/255, blue: 0x18/255)

    /// `#2A1F1A` — the secondary plum, used as ink for editorial copy
    /// and as the upper stop of the homescreen gradient.
    static let brandInk        = Color(red: 0x2A/255, green: 0x1F/255, blue: 0x1A/255)

    /// `#C89470` — the brand's signature warm metallic. Primary accent
    /// for non-onboarding surfaces (Pray button, streak badges, hairlines).
    static let brandWarmGlow   = Color(red: 0xC8/255, green: 0x94/255, blue: 0x70/255)

    /// `#FDF2DA` — the cream used for body text and editorial copy.
    static let brandCreamSoft  = Color(red: 0xFD/255, green: 0xF2/255, blue: 0xDA/255)

    /// `#F6EADD` — the standard cream, slightly warmer than CreamSoft.
    /// Used for the Pléiade-style display type in the reader.
    static let brandCream      = Color(red: 0xF6/255, green: 0xEA/255, blue: 0xDD/255)

    /// `#E89A72` — the coral accent. ONBOARDING ONLY. Do not use in the
    /// main app surfaces; the brand uses Warm Glow there to keep the two
    /// contexts visually distinct.
    static let brandCoral      = Color(red: 0xE8/255, green: 0x9A/255, blue: 0x72/255)

    // MARK: - Gradients (reusable)

    /// The plum gradient used as the homescreen and reader backdrop.
    /// Three stops, biased toward the bottom for visual weight.
    static var brandPlumGradient: LinearGradient {
        LinearGradient(
            stops: [
                .init(color: brandInk,        location: 0.00),
                .init(color: Color(red: 0x22/255, green: 0x18/255, blue: 0x12/255), location: 0.55),
                .init(color: Color(red: 0x1A/255, green: 0x14/255, blue: 0x10/255), location: 1.00),
            ],
            startPoint: UnitPoint(x: 0.5, y: 0.0),
            endPoint:   UnitPoint(x: 0.5, y: 1.0)
        )
    }

    /// A subtle warm-glow radial that hangs near the top of dark screens,
    /// suggesting sunrise without ever showing a sun. Brand signature.
    static var brandSunriseGlow: RadialGradient {
        RadialGradient(
            colors: [brandWarmGlow.opacity(0.065), .clear],
            center: UnitPoint(x: 0.5, y: 0.32),
            startRadius: 20,
            endRadius: 280
        )
    }
}
