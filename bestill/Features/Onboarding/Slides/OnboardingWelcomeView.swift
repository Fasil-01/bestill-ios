//
//  OnboardingWelcomeView.swift
//  bestill
//
//  Slide 1 of 36 — the brand reveal. The mark breathes softly above the
//  wordmark; below, the tagline "Three words, three times a day."
//
//  This is the only slide where the brand mark is the focal element.
//  Every other slide subordinates it to typography.
//

import SwiftUI

struct OnboardingWelcomeView: View {
    let onNext: () -> Void

    var body: some View {
        VStack(spacing: 0) {

            Spacer()

            // Hero — breathing brand mark
            BrandMark(size: 96, breathing: true)
                .padding(.bottom, BrandSpacing.lg)

            // Eyebrow
            BrandEyebrow(text: "A quiet place each day")
                .padding(.bottom, BrandSpacing.md)

            // Wordmark — coral here is the only context-specific accent;
            // every other surface stays in Warm Glow.
            Text("bestill")
                .font(.brandDisplay(size: 72))
                .foregroundStyle(Color.brandCoral)
                .padding(.bottom, BrandSpacing.md)

            // Tagline — display first line, body second, hairline tucked
            // between to mark the shift in voice.
            VStack(spacing: BrandSpacing.sm) {
                Text("Three words, three times a day.")
                    .font(.brandDisplay(size: 18))
                BrandHairline(width: 32, opacity: 0.35,
                              color: .brandCoral)
                Text("One verse. One voice.\nOne word of Hebrew or Greek.")
                    .font(.brandBody(size: 16))
                    .lineSpacing(3)
            }
            .foregroundStyle(Color.brandCream.opacity(0.85))
            .multilineTextAlignment(.center)
            .padding(.horizontal, BrandGutter.card)

            Spacer()

            // Hint above CTA
            Text("tap to begin · take your time")
                .font(.brandBody(size: 13))
                .italic()
                .foregroundStyle(Color.brandCream.opacity(0.36))
                .padding(.bottom, BrandSpacing.md)

            // CTA
            Button("Begin →", action: onNext)
                .buttonStyle(GlassPillButtonStyle())
                .padding(.bottom, BrandSpacing.xl)
        }
    }
}

#Preview {
    OnboardingWelcomeView(onNext: {})
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.brandPlumGradient)
}
