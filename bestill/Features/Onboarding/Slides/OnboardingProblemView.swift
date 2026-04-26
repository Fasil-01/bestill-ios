//
//  OnboardingProblemView.swift
//  bestill
//
//  Slide 2 of 36 — the diagnosis. We name the pain the user already feels.
//  No solution yet — just an honest mirror.
//

import SwiftUI

struct OnboardingProblemView: View {
    let onNext: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            BrandEyebrow(text: "A question")
                .padding(.bottom, BrandSpacing.xl)

            // Title — italic Cormorant with one emphasised word
            (
                Text("Have you felt ")
                + Text("stillness")
                    .foregroundStyle(Color.brandCoral)
                + Text("\nslipping from your days?")
            )
            .font(.brandDisplay(size: 32))
            .foregroundStyle(Color.brandCream)
            .multilineTextAlignment(.center)
            .lineSpacing(6)
            .padding(.horizontal, BrandGutter.card)

            Spacer().frame(height: BrandSpacing.lg)

            BrandHairline(width: 32, opacity: 0.32, color: .brandCoral)
                .padding(.bottom, BrandSpacing.md)

            // Sub
            Text("The phone never sleeps. The mind never settles.\nIt grows harder to hear yourself think.")
                .font(.brandBody(size: 16))
                .foregroundStyle(Color.brandCream.opacity(0.74))
                .multilineTextAlignment(.center)
                .lineSpacing(4)
                .padding(.horizontal, BrandGutter.card + BrandSpacing.xxs)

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
    OnboardingProblemView(onNext: {})
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.brandPlumGradient)
}
