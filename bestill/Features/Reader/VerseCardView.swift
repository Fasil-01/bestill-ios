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

            Spacer().frame(height: 100)

            // Verse text — center, italic Cormorant, responsive size
            Text(verse.verse)
                .font(.brandDisplay(size: responsiveFontSize))
                .foregroundStyle(Color.brandCream)
                .multilineTextAlignment(.center)
                .lineSpacing(verse.verse.count > 120 ? 4 : 8)
                .padding(.horizontal, 32)
                .shadow(color: .black.opacity(0.4), radius: 16)

            Spacer().frame(height: 20)

            // Reference with em-dash flanks
            HStack(spacing: 14) {
                Capsule().fill(Color.brandCream.opacity(0.32))
                    .frame(width: 22, height: 1)
                Text("\(verse.reference) · \(verse.translation)".uppercased())
                    .font(.brandKicker(size: 11))
                    .tracking(BrandTracking.reference)
                    .foregroundStyle(Color.brandCream.opacity(0.62))
                Capsule().fill(Color.brandCream.opacity(0.32))
                    .frame(width: 22, height: 1)
            }

            // Hairline + "today" label + affirmation
            VStack(spacing: 16) {
                Spacer().frame(height: 20)
                BrandHairline(width: 40, opacity: 0.4)
                Text("today")
                    .font(.brandBody(size: 12))
                    .foregroundStyle(Color.brandCream.opacity(0.55))
                    .padding(.top, 4)
                Text(verse.affirmation)
                    .font(.brandBody(size: 16))
                    .foregroundStyle(Color.brandCream.opacity(0.86))
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .padding(.horizontal, 32)
            }

            Spacer()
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
