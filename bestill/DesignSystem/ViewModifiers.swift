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

// MARK: - Spacing scale

/// One vertical rhythm for the whole app. Cards, sheets, and onboarding
/// all share these stops so the editorial feel reads consistently.
enum BrandSpacing {
    /// 4pt — between paired tokens (eyebrow line + glyph).
    static let xxs: CGFloat = 4
    /// 8pt — internal padding inside small components.
    static let xs:  CGFloat = 8
    /// 14pt — between tightly-coupled lines (transliteration → meaning).
    static let sm:  CGFloat = 14
    /// 20pt — verse → reference, prayer → Amen breathing room.
    static let md:  CGFloat = 20
    /// 28pt — between stanzas (reference → affirmation block).
    static let lg:  CGFloat = 28
    /// 40pt — between hero and supporting text on onboarding slides.
    static let xl:  CGFloat = 40
    /// 64pt — large vertical breath above hero elements on phones.
    static let xxl: CGFloat = 64
}

/// Horizontal gutter for full-bleed editorial copy. The brand's content
/// hangs in a 32pt-gutter column on iPhone — wider for sheets / settings.
enum BrandGutter {
    static let card:    CGFloat = 32
    static let chrome:  CGFloat = 24
    static let prayer:  CGFloat = 38
}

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
    var color: Color = .brandWarmGlow

    var body: some View {
        Rectangle()
            .fill(color.opacity(opacity))
            .frame(width: width, height: 1)
    }
}

// MARK: - Reference label

/// The flanked mono-caps label used under verses, after quotes, and
/// for the meaning of a Word. Two short hairlines bracket the text;
/// this consolidates a pattern that was duplicated across three cards.
struct BrandReferenceLabel: View {
    let text: String
    var color: Color = .brandCream.opacity(0.62)
    var lineColor: Color = .brandCream.opacity(0.32)
    var size: CGFloat = 11
    var flankWidth: CGFloat = 22

    var body: some View {
        HStack(spacing: BrandSpacing.sm) {
            Capsule().fill(lineColor).frame(width: flankWidth, height: 1)
            Text(text.uppercased())
                .font(.brandKicker(size: size))
                .tracking(BrandTracking.reference)
                .foregroundStyle(color)
                .padding(.trailing, 2) // optical balance vs. tracking
            Capsule().fill(lineColor).frame(width: flankWidth, height: 1)
        }
    }
}

// MARK: - Glass circular icon button

/// The ghost-glass round button used by the reader's top + bottom
/// chrome. Centralised so every chrome icon is sized and shaded
/// identically across the app.
struct GlassCircleButton: View {
    let systemName: String
    var diameter: CGFloat = 44
    var iconSize: CGFloat = 17
    var tint: Color = .brandCream
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: iconSize, weight: .regular))
                .foregroundStyle(tint)
                .frame(width: diameter, height: diameter)
                .background(Circle().fill(Color.white.opacity(0.06)))
                .overlay(
                    Circle().strokeBorder(Color.white.opacity(0.14), lineWidth: 1)
                )
        }
        .accessibilityLabel(Text(systemName))
    }
}
