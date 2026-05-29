//
//  VerseCardView.swift
//  bestill
//
//  The first card in the daily triptych: a Scripture verse with its
//  reference, hairline divider, "today" label, and an italic affirmation.
//
//  The verse text auto-sizes based on word count. Short verses get the
//  monumental 38pt treatment; long ones drop to 32pt or 28pt so the
//  whole text stays on screen without scrolling.
//

import SwiftUI

struct VerseCardView: View {
    let verse: Verse

    var body: some View {
        VStack(spacing: 0) {

            // Top breath = top-chrome height + safe-area buffer. Keeps
            // the verse from colliding with the profile/page-indicator row.
            Spacer(minLength: BrandSpacing.xxl + BrandSpacing.lg)

            // Verse text — center, italic Cormorant, responsive size
            Text(verse.verse)
                .font(.brandDisplay(size: responsiveFontSize))
                .foregroundStyle(Color.brandCream)
                .multilineTextAlignment(.center)
                .lineSpacing(verse.verse.count > 120 ? 4 : 8)
                .padding(.horizontal, BrandGutter.card)
                .shadow(color: .black.opacity(0.4), radius: 16)
                .accessibilityAddTraits(.isHeader)

            Spacer().frame(height: BrandSpacing.md)

            // Reference — flanked mono caps (e.g. "PSALM 46:10 · NIV")
            BrandReferenceLabel(text: "\(verse.reference) · \(verse.translation)")

            // "Today" affirmation — separated by a hairline that signals
            // a shift from the canonical text to the personal voice.
            VStack(spacing: BrandSpacing.sm) {
                Spacer().frame(height: BrandSpacing.lg)
                BrandHairline(width: 40, opacity: 0.4)
                Text("today")
                    .font(.brandBody(size: 12))
                    .foregroundStyle(Color.brandCream.opacity(0.55))
                    .padding(.top, BrandSpacing.xxs)
                Text(verse.affirmation)
                    .font(.brandBody(size: 16))
                    .foregroundStyle(Color.brandCream.opacity(0.86))
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .padding(.horizontal, BrandGutter.card)
            }

            Spacer(minLength: BrandSpacing.xl)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    /// Words ≤ 21 → 38pt. 22-29 → 32pt. 30+ → 28pt.
    /// Mirrors the prototype's `.verse-big.long` / `.very-long` classes.
    private var responsiveFontSize: CGFloat {
        let count = verse.verse.split(separator: " ").count
        switch count {
        case 0...21:  return 38
        case 22...29: return 32
        default:      return 28
        }
    }
}

#Preview {
    VerseCardView(verse: .placeholder)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.brandPlumGradient)
}
