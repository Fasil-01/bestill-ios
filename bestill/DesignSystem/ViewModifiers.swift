//
//  ViewModifiers.swift
//  bestill
//
//  Reusable styling. The brand has a few signature looks that recur:
//  the dark plum backdrop, the editorial eyebrow, the cream-glass pill
//  used for action buttons. Defining them once here keeps the screens
//  short and the look consistent.
//

import SwiftUI

// MARK: - Brand backdrop

/// The full-bleed plum backdrop with a subtle sunrise glow at the top.
/// Used by the reader, the prayer overlay, and the streak screen.
struct BrandBackdrop: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                ZStack {
                    Color.brandPlumGradient
                    Color.brandSunriseGlow
                }
                .ignoresSafeArea()
            )
    }
}

extension View {
    /// Apply the dark plum backdrop with sunrise glow.
    func brandBackdrop() -> some View {
        modifier(BrandBackdrop())
    }
}

// MARK: - Eyebrow

/// The mono-caps editorial label. Hairline em-dashes flank the text; the
/// whole thing breathes gently to draw the eye without distraction.
struct BrandEyebrow: View {
    let text: String
    var color: Color = .brandWarmGlow.opacity(0.78)

    var body: some View {
        HStack(spacing: 14) {
            line
            Text(text.uppercased())
                .font(.brandKicker(size: 10))
                .tracking(BrandTracking.eyebrow)
                .padding(.trailing, 4) // optical balance for the trailing tracking
                .foregroundStyle(color)
            line
        }
        .frame(maxWidth: .infinity)
    }

    private var line: some View {
        Rectangle()
            .fill(color.opacity(0.42))
            .frame(width: 18, height: 1)
    }
}

// MARK: - Glass pill button

/// The dark-glass pill used for the Pray button and most CTAs.
/// Italic Cormorant text, a single Warm Glow dot prefix.
struct GlassPillButtonStyle: ButtonStyle {
    var labelColor: Color = .brandCream
    var fontSize: CGFloat = 18
    var dotColor: Color = .brandWarmGlow

    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: 10) {
            Circle()
                .fill(dotColor)
                .frame(width: 5, height: 5)
                .shadow(color: dotColor.opacity(0.6), radius: 4)
            configuration.label
                .font(.brandDisplay(size: fontSize))
                .foregroundStyle(labelColor)
        }
        .padding(.horizontal, 40)
        .padding(.vertical, 14)
        .background(
            Capsule()
                .fill(Color(red: 0x18/255, green: 0x16/255, blue: 0x1A/255).opacity(0.45))
        )
        .overlay(
            Capsule()
                .strokeBorder(Color.white.opacity(0.16), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.30), radius: 16, x: 0, y: 4)
        .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
        .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }
}

// MARK: - Hairline divider

/// A 1pt hairline in Warm Glow at low opacity. Used between editorial
/// blocks (verse → affirmation, quote → byline).
struct BrandHairline: View {
    var width: CGFloat = 64
    var opacity: Double = 0.5

    var body: some View {
        Rectangle()
            .fill(Color.brandWarmGlow.opacity(opacity))
            .frame(width: width, height: 1)
    }
}
