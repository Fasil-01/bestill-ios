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

            Spacer().frame(height: 96)

            // Native script — large, the focal element
            Text(word.nativeText)
                .font(.brandHebrew(size: word.script == .greek ? 76 : 84))
                .foregroundStyle(Color.brandCream)
                .multilineTextAlignment(.center)
                .lineSpacing(2)
                .environment(\.layoutDirection, word.script.isRTL ? .rightToLeft : .leftToRight)
                .shadow(color: .black.opacity(0.5), radius: 24)

            Spacer().frame(height: 28)

            // Transliteration — italic Cormorant
            Text(word.transliteration)
                .font(.brandDisplay(size: 30))
                .foregroundStyle(Color.brandCream.opacity(0.92))

            // Warm Glow dot separator — brand signature
            Circle()
                .fill(Color.brandWarmGlow)
                .frame(width: 4, height: 4)
                .padding(.vertical, 12)
                .shadow(color: .brandWarmGlow.opacity(0.5), radius: 4)

            // Meaning — mono caps
            Text(word.meaning.uppercased())
                .font(.brandKicker(size: 11))
                .tracking(BrandTracking.reference)
                .foregroundStyle(Color.brandCream.opacity(0.7))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)

            // Story paragraph
            Text(word.story)
                .font(.brandBody(size: 15))
                .foregroundStyle(Color.brandCream.opacity(0.78))
                .multilineTextAlignment(.center)
                .lineSpacing(5)
                .padding(.horizontal, 36)
                .padding(.top, 24)

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    WordCardView(word: .placeholder)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.brandPlumGradient)
}
