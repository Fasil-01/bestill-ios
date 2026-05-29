//
//  QuoteCardView.swift
//  bestill
//
//  The second card in the daily triptych: a quotation from the
//  tradition. Anchored by an oversized 280pt quotation-mark glyph at
//  4-5% opacity sitting behind the text — the brand's signature for
//  this card type, so we keep the same look here.
//

import SwiftUI

struct QuoteCardView: View {
    let quote: Quote

    var body: some View {
        GeometryReader { geo in
            ZStack {
                // Decorative oversized quotation marks — opening top-left,
                // closing bottom-right. Anchored as a fraction of the card
                // so the composition holds across device sizes.
                Text("\u{201C}")
                    .font(.brandDisplay(size: 280, italic: false))
                    .foregroundStyle(Color.brandWarmGlow.opacity(0.05))
                    .position(x: geo.size.width * 0.18, y: geo.size.height * 0.22)
                    .accessibilityHidden(true)

                Text("\u{201D}")
                    .font(.brandDisplay(size: 220, italic: false))
                    .foregroundStyle(Color.brandWarmGlow.opacity(0.035))
                    .position(x: geo.size.width * 0.84, y: geo.size.height * 0.74)
                    .accessibilityHidden(true)

                VStack(spacing: 0) {
                    Spacer(minLength: BrandSpacing.xxl + BrandSpacing.lg)

                    Text(quote.text)
                        .font(.brandDisplay(size: responsiveFontSize))
                        .foregroundStyle(Color.brandCream)
                        .multilineTextAlignment(.center)
                        .lineSpacing(quote.text.count > 120 ? 4 : 8)
                        .padding(.horizontal, BrandGutter.card + BrandSpacing.xxs)
                        .shadow(color: .black.opacity(0.4), radius: 16)

                    Spacer().frame(height: BrandSpacing.lg)

                    // Byline — Cormorant em-dash + small mono caps for
                    // author and year. The em-dash is its own glyph so
                    // it inherits the brand's italic voice.
                    HStack(spacing: BrandSpacing.sm) {
                        Text("\u{2014}")
                            .font(.brandDisplay(size: 14))
                            .foregroundStyle(Color.brandWarmGlow.opacity(0.7))
                        Text(byline.uppercased())
                            .font(.brandKicker(size: 10))
                            .tracking(BrandTracking.reference)
                            .foregroundStyle(Color.brandCream.opacity(0.62))
                    }

                    Spacer(minLength: BrandSpacing.xl)
                }
            }
        }
    }

    /// "Author · Year" — without the em-dash, since we render it
    /// separately so it can take the italic display face.
    private var byline: String {
        var parts = [quote.author]
        if let year = quote.year, !year.isEmpty { parts.append(year) }
        return parts.joined(separator: " · ")
    }

    private var responsiveFontSize: CGFloat {
        let count = quote.text.split(separator: " ").count
        switch count {
        case 0...18:  return 36
        case 19...28: return 30
        default:      return 26
        }
    }
}

#Preview {
    QuoteCardView(quote: .placeholder)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.brandPlumGradient)
}
