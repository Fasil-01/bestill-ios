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
        ZStack {
            // Decorative oversized quotation mark
            Text("\u{201C}") // left double quote
                .font(.brandDisplay(size: 280, italic: false))
                .foregroundStyle(Color.brandWarmGlow.opacity(0.045))
                .offset(x: -70, y: -120)

            VStack(spacing: 0) {
                Spacer().frame(height: 120)

                Text(quote.text)
                    .font(.brandDisplay(size: responsiveFontSize))
                    .foregroundStyle(Color.brandCream)
                    .multilineTextAlignment(.center)
                    .lineSpacing(quote.text.count > 120 ? 4 : 8)
                    .padding(.horizontal, 36)
                    .shadow(color: .black.opacity(0.4), radius: 16)

                Spacer().frame(height: 24)

                // Byline: " — Author · Year "
                Text(byline.uppercased())
                    .font(.brandKicker(size: 10))
                    .tracking(BrandTracking.reference)
                    .foregroundStyle(Color.brandCream.opacity(0.62))

                Spacer()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var byline: String {
        var parts = [quote.author]
        if let year = quote.year, !year.isEmpty { parts.append(year) }
        return "— " + parts.joined(separator: " · ")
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
