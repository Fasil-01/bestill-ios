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
                .padding(.bottom, 32)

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
            .padding(.horizontal, 36)

            Spacer().frame(height: 32)

            // What you get, in one sentence
            VStack(spacing: 6) {
                Text("A verse from Scripture. A voice from the tradition.")
                Text("A word of Hebrew or Greek. Then a prayer.")
                Text("Five minutes per moment. One Amen.")
                    .font(.brandDisplaySemibold(size: 16))
                    .foregroundStyle(Color.brandCoral.opacity(0.95))
                    .padding(.top, 8)
            }
            .font(.brandBody(size: 16))
            .foregroundStyle(Color.brandCream.opacity(0.78))
            .multilineTextAlignment(.center)
            .lineSpacing(3)
            .padding(.horizontal, 30)

            Spacer()

            Button("Continue →", action: onNext)
                .buttonStyle(GlassPillButtonStyle())
                .padding(.bottom, 36)
        }
    }
}

#Preview {
    OnboardingSolutionView(onNext: {})
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.brandPlumGradient)
}
