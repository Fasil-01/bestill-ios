//
//  PrayerOverlayView.swift
//  bestill
//
//  Full-screen takeover. The "PRAYER" eyebrow sits up high; below it,
//  the prayer types itself out one character at a time at ~32 ms per
//  character. The user can tap the text to skip the typewriter and see
//  the whole prayer immediately, then tap Amen to finish.
//
//  Hitting Amen calls `completeMoment()` on `AppState`, which advances
//  the streak and dismisses this view.
//

import SwiftUI

struct PrayerOverlayView: View {

    let prayer: String

    @EnvironmentObject private var state: AppState
    @Environment(\.dismiss) private var dismiss

    @State private var typed: String = ""
    @State private var typewriter: Task<Void, Never>?

    var body: some View {
        ZStack {
            // Backdrop — same plum gradient as the reader, but darker
            Color.brandPlumDeep.ignoresSafeArea()
            Color.brandSunriseGlow.ignoresSafeArea()
                .opacity(0.7)

            VStack(spacing: 0) {
                Spacer()

                // Brand mark + "Prayer" eyebrow — small here so the
                // typed prose dominates the field of vision.
                BrandMark(size: 32, breathing: true)
                    .padding(.bottom, BrandSpacing.sm)

                Text("Prayer".uppercased())
                    .font(.brandKicker(size: 11))
                    .tracking(BrandTracking.reference)
                    .foregroundStyle(Color.brandCream.opacity(0.6))
                    .padding(.bottom, BrandSpacing.xl)

                // Typewritten prayer — tap to skip
                Text(typed)
                    .font(.brandDisplay(size: 22))
                    .foregroundStyle(Color.brandCream)
                    .multilineTextAlignment(.center)
                    .lineSpacing(8)
                    .padding(.horizontal, BrandGutter.prayer)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .onTapGesture { skip() }
                    .accessibilityHint("Double tap to reveal the rest of the prayer")

                Spacer()

                // Hairline above the Amen button — separates the
                // contemplative reading field from the closing action.
                BrandHairline(width: 32, opacity: 0.35)
                    .padding(.bottom, BrandSpacing.md)

                // Amen button
                Button("Amen") { onAmen() }
                    .buttonStyle(GlassPillButtonStyle(fontSize: 18))
                    .padding(.bottom, BrandSpacing.xl)
            }
        }
        .preferredColorScheme(.dark)
        .onAppear { startTypewriter() }
        .onDisappear { typewriter?.cancel() }
    }

    // MARK: - Typewriter

    /// Reveals the prayer one character at a time. Cancellable so tapping
    /// the text or hitting Amen can short-circuit the animation.
    private func startTypewriter() {
        typewriter?.cancel()
        typewriter = Task { @MainActor in
            typed = ""
            for ch in prayer {
                if Task.isCancelled { return }
                typed.append(ch)
                let delay: UInt64 = ch.isPunctuation ? 90_000_000 : 32_000_000
                try? await Task.sleep(nanoseconds: delay)
            }
        }
    }

    private func skip() {
        typewriter?.cancel()
        typed = prayer
    }

    // MARK: - Amen → completion

    private func onAmen() {
        // Mark today's current moment as completed and bump the streak.
        let today = AppState.todayKey()
        let moment = state.currentMoment()

        if !state.streak.momentsCompletedToday.contains(moment) {
            state.streak.momentsCompletedToday.insert(moment)

            // First completion of the day? Advance the streak.
            if state.streak.lastCompletedDate != today {
                if state.streak.isAlive(today: today) {
                    state.streak.current += 1
                } else {
                    state.streak.current = 1
                    state.streak.streakStartDate = today
                }
                state.streak.lastCompletedDate = today
                state.streak.best = max(state.streak.best, state.streak.current)
            }
        }

        // Advance position cursors so tomorrow's content is different.
        state.versePos += 1
        state.quotePos += 1
        state.wordPos  += 1

        dismiss()
    }
}

#Preview {
    PrayerOverlayView(prayer: Verse.placeholder.prayer)
        .environmentObject(AppState())
}
