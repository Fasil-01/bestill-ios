//
//  OnboardingFlow.swift
//  bestill
//
//  The 36-screen onboarding flow. Each step is a small `View` defined
//  in `Slides/`; this file is just the controller that paginates
//  through them and writes answers back to `AppState.onboarding`.
//
//  In this starter project we ship 3 representative slides:
//    1. Welcome      — the brand reveal
//    2. Problem      — "Have you felt stillness slipping?"
//    3. Solution     — "A small doorway, three times a day"
//
//  The remaining 33 slides are scaffolded as TODO stubs. Each should
//  be a small view (~40 lines) following the same pattern, calling
//  `flow.next()` to advance.
//

import SwiftUI

struct OnboardingFlow: View {

    @EnvironmentObject private var state: AppState
    @State private var step: Int = 1

    private let totalSteps = 36

    var body: some View {
        ZStack {
            // Backdrop
            ZStack {
                Color.brandPlumGradient
                Color.brandSunriseGlow
            }
            .ignoresSafeArea()

            // Top progress bar — sits *below* the notch so it's never
            // clipped, and breathes 12pt off the safe-area edge.
            VStack(spacing: 0) {
                progressBar
                    .padding(.horizontal, BrandGutter.chrome)
                    .padding(.top, BrandSpacing.sm)
                Spacer()
            }

            // Step content
            currentStepView
                .id(step) // forces a fresh transition between steps
                .transition(
                    .asymmetric(
                        insertion: .opacity.combined(with: .move(edge: .trailing)),
                        removal:   .opacity.combined(with: .move(edge: .leading))
                    )
                )
        }
        .preferredColorScheme(.dark)
    }

    // MARK: - Progress bar

    private var progressBar: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color.brandCream.opacity(0.12))
                Capsule()
                    .fill(Color.brandCream.opacity(0.65))
                    .frame(width: geo.size.width * progressFraction)
            }
            .frame(height: 2)
        }
        .frame(height: 2)
        .animation(.easeOut(duration: 0.4), value: step)
    }

    private var progressFraction: CGFloat {
        CGFloat(step) / CGFloat(totalSteps)
    }

    // MARK: - Routing

    @ViewBuilder
    private var currentStepView: some View {
        switch step {
        case 1: OnboardingWelcomeView(onNext: next)
        case 2: OnboardingProblemView(onNext: next)
        case 3: OnboardingSolutionView(onNext: next)
        default:
            // Stub — for slides 4-36, ship a placeholder so the project
            // compiles. Replace each one with a real slide as you go.
            placeholderSlide
        }
    }

    private var placeholderSlide: some View {
        VStack(spacing: 28) {
            Spacer()
            BrandEyebrow(text: "Coming next")
            Text("Slide \(step)")
                .font(.brandDisplay(size: 36))
                .foregroundStyle(Color.brandCream)
            Text("This slide is scaffolded — fill it in following the pattern in `OnboardingWelcomeView`.")
                .font(.brandBody(size: 15))
                .foregroundStyle(Color.brandCream.opacity(0.6))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)

            Spacer()

            HStack {
                Button("Skip onboarding") {
                    state.onboarding.completed = true
                }
                .font(.brandBody(size: 14))
                .foregroundStyle(Color.brandCream.opacity(0.5))

                Spacer()

                Button("Continue", action: next)
                    .buttonStyle(GlassPillButtonStyle())
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 36)
        }
    }

    // MARK: - Navigation

    private func next() {
        if step >= totalSteps {
            // Final slide is the paywall; finishing it completes onboarding.
            state.onboarding.completed = true
        } else {
            withAnimation(.easeInOut(duration: 0.45)) {
                step += 1
                state.onboarding.lastSeenStep = step
            }
        }
    }
}

#Preview {
    OnboardingFlow()
        .environmentObject(AppState())
}
