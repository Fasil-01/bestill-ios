//
//  BrandMark.swift
//  bestill
//
//  The bestill brand mark: a calligraphic teardrop curl that pairs a
//  pause symbol with quotation marks. Recreated here as a SwiftUI Shape
//  so it scales perfectly at any size, from the 32pt prayer-overlay icon
//  to the 104pt onboarding hero.
//
//  The breathing animation (subtle scale + opacity) is driven from the
//  caller via `breath` parameter, so the mark stays static when used
//  decoratively and animates when it's the focal element.
//

import SwiftUI

struct BrandMark: View {
    var size: CGFloat = 32
    var color: Color = .brandCream
    var breathing: Bool = false

    @State private var phase: CGFloat = 0

    var body: some View {
        ZStack {
            // Two stacked calligraphic strokes form the mark's curl.
            // Drawn with `Path` rather than imported as SVG so it scales
            // crisply and we can theme it per-screen.
            BrandMarkShape()
                .stroke(
                    color.opacity(0.92),
                    style: StrokeStyle(lineWidth: size * 0.06, lineCap: .round, lineJoin: .round)
                )
                .frame(width: size, height: size)
        }
        .scaleEffect(breathing ? (1.0 + phase * 0.055) : 1.0)
        .opacity(breathing ? (0.78 + phase * 0.22) : 0.92)
        .onAppear {
            guard breathing else { return }
            withAnimation(.easeInOut(duration: 3.0).repeatForever(autoreverses: true)) {
                phase = 1
            }
        }
    }
}

/// The actual geometry of the mark. Two open curls that suggest a comma
/// inside a quotation — a "pause" inside a "speech".
private struct BrandMarkShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()

        let w = rect.width, h = rect.height
        let cx = rect.midX, cy = rect.midY

        // Upper curl — left-leaning teardrop
        p.move(to: CGPoint(x: cx - w * 0.18, y: cy - h * 0.30))
        p.addCurve(
            to:      CGPoint(x: cx - w * 0.30, y: cy + h * 0.05),
            control1: CGPoint(x: cx - w * 0.40, y: cy - h * 0.18),
            control2: CGPoint(x: cx - w * 0.42, y: cy - h * 0.08)
        )
        p.addCurve(
            to:      CGPoint(x: cx - w * 0.05, y: cy + h * 0.10),
            control1: CGPoint(x: cx - w * 0.20, y: cy + h * 0.18),
            control2: CGPoint(x: cx - w * 0.10, y: cy + h * 0.16)
        )

        // Lower curl — mirror, slightly offset
        p.move(to: CGPoint(x: cx + w * 0.22, y: cy - h * 0.10))
        p.addCurve(
            to:      CGPoint(x: cx + w * 0.10, y: cy + h * 0.25),
            control1: CGPoint(x: cx, y: cy + h * 0.02),
            control2: CGPoint(x: cx - w * 0.02, y: cy + h * 0.12)
        )
        p.addCurve(
            to:      CGPoint(x: cx + w * 0.35, y: cy + h * 0.30),
            control1: CGPoint(x: cx + w * 0.20, y: cy + h * 0.38),
            control2: CGPoint(x: cx + w * 0.30, y: cy + h * 0.36)
        )

        return p
    }
}

#Preview {
    VStack(spacing: 32) {
        BrandMark(size: 104, breathing: true)
        BrandMark(size: 48)
        BrandMark(size: 24, color: .brandWarmGlow)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(Color.brandPlumDeep)
}
