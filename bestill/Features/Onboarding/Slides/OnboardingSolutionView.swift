//
//  OnboardingSolutionView.swift
//  bestill
//
//  Slide 3 of 36 — the offer. Names what the app actually does in
//  editorial terms. The promise: a small daily doorway, three times.
//

import SwiftUI

struct OnboardingSolutionView: View {
    let onNext: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            BrandEyebrow(text: "An invitation")
                .padding(.bottom, BrandSpacing.xl)

            // Title — italic Cormorant with one emphasised word
            (
                Text("A small doorway into ")
                + Text("stillness")
                    .foregroundStyle(Color.brandCoral)
                + Text(",\nthree times a day.")
            )
            .font(.brandDisplay(size: 30))
            .foregroundStyle(Color.brandCream)
            .multilineTextAlignment(.center)
            .lineSpacing(4)
            .padding(.horizontal, BrandGutter.card + BrandSpacing.xxs)

            Spacer().frame(height: BrandSpacing.xl)

            // What you get — three lines of body type, set in a tight
            // stanza, with the closing promise lifted to coral.
            VStack(spacing: BrandSpacing.xs) {
                Text("A verse from Scripture. A voice from the tradition.")
                Text("A word of Hebrew or Greek. Then a prayer.")
                BrandHairline(width: 24, opacity: 0.32, color: .brandCoral)
                    .padding(.vertical, BrandSpacing.xs)
                Text("Five minutes per moment. One Amen.")
                    .font(.brandDisplaySemibold(size: 16))
                    .foregroundStyle(Color.brandCoral.opacity(0.95))
            }
            .font(.brandBody(size: 16))
            .foregroundStyle(Color.brandCream.opacity(0.78))
            .multilineTextAlignment(.center)
            .lineSpacing(3)
            .padding(.horizontal, BrandGutter.card)

            Spacer()

            Text("tap when you are ready")
                .font(.brandBody(size: 13))
                .italic()
                .foregroundStyle(Color.brandCream.opacity(0.36))
                .padding(.bottom, BrandSpacing.md)

            Button("Continue →", action: onNext)
                .buttonStyle(GlassPillButtonStyle())
                .padding(.bottom, BrandSpacing.xl)
        }
    }
}

#Preview {
    OnboardingSolutionView(onNext: {})
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.brandPlumGradient)
}
