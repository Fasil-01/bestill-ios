//
//  WordCardView.swift
//  bestill
//
//  The third card in the daily triptych: a Hebrew, Aramaic, or Greek
//  word. The native script is the focal element; below it sit the
//  transliteration, the meaning (mono caps), and a one-paragraph story.
//
//  The brand signature for this card is a tiny Warm Glow dot separator
//  between the transliteration and the meaning — keep it.
//

import SwiftUI

struct WordCardView: View {
    let word: Word

    var body: some View {
        VStack(spacing: 0) {

            // Top breath that clears the page-indicator chrome row.
            Spacer(minLength: BrandSpacing.xxl + BrandSpacing.md)

            // Native script — large, the focal element. RTL-aware so
            // Hebrew renders right-to-left without leaking into siblings.
            Text(word.nativeText)
                .font(.brandHebrew(size: word.script == .greek ? 76 : 84))
                .foregroundStyle(Color.brandCream)
                .multilineTextAlignment(.center)
                .lineSpacing(2)
                .environment(\.layoutDirection, word.script.isRTL ? .rightToLeft : .leftToRight)
                .shadow(color: .black.opacity(0.5), radius: 24)

            Spacer().frame(height: BrandSpacing.lg)

            // Transliteration · meaning, joined by the Warm Glow dot.
            // Vertical stack but tightly grouped so they read as one
            // utterance: how it's said, what it means.
            VStack(spacing: BrandSpacing.sm) {
                Text(word.transliteration)
                    .font(.brandDisplay(size: 30))
                    .foregroundStyle(Color.brandCream.opacity(0.92))

                Circle()
                    .fill(Color.brandWarmGlow)
                    .frame(width: 4, height: 4)
                    .shadow(color: .brandWarmGlow.opacity(0.5), radius: 4)

                Text(word.meaning.uppercased())
                    .font(.brandKicker(size: 11))
                    .tracking(BrandTracking.reference)
                    .foregroundStyle(Color.brandCream.opacity(0.72))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, BrandGutter.card)
            }

            // Story — separated by hairline + "etymology" eyebrow so
            // the prose reads as a footnote, not an extension of the
            // gloss.
            VStack(spacing: BrandSpacing.sm) {
                Spacer().frame(height: BrandSpacing.lg)
                BrandHairline(width: 40, opacity: 0.4)
                Text("etymology")
                    .font(.brandBody(size: 12))
                    .foregroundStyle(Color.brandCream.opacity(0.55))
                    .padding(.top, BrandSpacing.xxs)
                Text(word.story)
                    .font(.brandBody(size: 15))
                    .foregroundStyle(Color.brandCream.opacity(0.78))
                    .multilineTextAlignment(.center)
                    .lineSpacing(5)
                    .padding(.horizontal, BrandGutter.card + BrandSpacing.xxs)
            }

            Spacer(minLength: BrandSpacing.xl)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    WordCardView(word: .placeholder)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.brandPlumGradient)
}
