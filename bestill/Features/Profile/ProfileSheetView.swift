//
//  ProfileSheetView.swift
//  bestill
//
//  The user's profile + practice page. Three sections:
//    1. The streak hero — current count, best, days-with-God label.
//    2. Saved verses — a list of what the user heart-tapped.
//    3. Settings — manage subscription, about, etc.
//
//  Sliding up as a sheet keeps the reader visible as the underlying
//  context, which is the brand's "shallow drawer" navigation principle.
//

import SwiftUI

struct ProfileSheetView: View {

    @EnvironmentObject private var state: AppState
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: BrandSpacing.xl) {

                    streakHero
                        .padding(.top, BrandSpacing.sm)

                    sectionDivider

                    savedVerses

                    sectionDivider

                    settings

                    Spacer().frame(height: BrandSpacing.xl)
                }
                .padding(.horizontal, BrandGutter.chrome)
            }
            .background(
                Color.brandPlumGradient.ignoresSafeArea()
            )
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close") { dismiss() }
                        .font(.brandBody(size: 16))
                        .foregroundStyle(Color.brandCream.opacity(0.8))
                }
            }
            .toolbarBackground(.hidden, for: .navigationBar)
        }
    }

    /// Section divider — full-width hairline at the same Warm Glow tint
    /// the rest of the design system uses, so the sheet reads as part of
    /// the same world as the reader.
    private var sectionDivider: some View {
        Rectangle()
            .fill(Color.brandWarmGlow.opacity(0.18))
            .frame(height: 1)
    }

    // MARK: - Hero

    /// The streak hero. Hairlines flank the count so it reads as a
    /// monogrammed badge rather than a raw number; the eyebrow above
    /// names the practice in the brand's voice.
    private var streakHero: some View {
        VStack(spacing: BrandSpacing.xs) {
            BrandEyebrow(text: "Days with God")
                .padding(.bottom, BrandSpacing.xs)

            HStack(alignment: .center, spacing: BrandSpacing.md) {
                BrandHairline(width: 28, opacity: 0.45)
                Text("\(state.streak.current)")
                    .font(.brandDisplay(size: 88, italic: true))
                    .foregroundStyle(Color.brandCream)
                    .shadow(color: .brandWarmGlow.opacity(0.25), radius: 16)
                    .accessibilityLabel(Text("Streak: \(state.streak.current) days"))
                BrandHairline(width: 28, opacity: 0.45)
            }

            if state.streak.best > 0 {
                Text("Best · \(state.streak.best)".uppercased())
                    .font(.brandKicker(size: 10))
                    .tracking(BrandTracking.label)
                    .foregroundStyle(Color.brandCream.opacity(0.55))
                    .padding(.top, BrandSpacing.xxs)
            }
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Saved verses

    private var savedVerses: some View {
        VStack(alignment: .leading, spacing: BrandSpacing.sm) {
            sectionHeader("Saved",
                          count: state.savedVerseIDs.count)

            if state.savedVerseIDs.isEmpty {
                Text("Tap the heart on any verse to keep it here.")
                    .font(.brandBody(size: 14))
                    .foregroundStyle(Color.brandCream.opacity(0.5))
                    .padding(.top, BrandSpacing.xs)
            } else {
                VStack(spacing: 0) {
                    ForEach(Array(state.savedVerseIDs), id: \.self) { id in
                        savedRow(id: id)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// One saved-verse row. Italic body text for the reference, with a
    /// hairline below to separate it from the next entry. This matches
    /// the editorial-list pattern from the prototype.
    private func savedRow(id: String) -> some View {
        VStack(alignment: .leading, spacing: BrandSpacing.xs) {
            Text(id)
                .font(.brandBody(size: 15))
                .foregroundStyle(Color.brandCream.opacity(0.85))
            Rectangle()
                .fill(Color.brandWarmGlow.opacity(0.10))
                .frame(height: 1)
        }
        .padding(.vertical, BrandSpacing.xs)
    }

    /// "Saved · 7" — the section title with an optional count chip in
    /// the same mono-caps voice the verse references already use.
    private func sectionHeader(_ title: String, count: Int? = nil) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: BrandSpacing.sm) {
            Text(title)
                .font(.brandDisplay(size: 22))
                .foregroundStyle(Color.brandCream)
            if let count, count > 0 {
                Text("\(count)")
                    .font(.brandKicker(size: 11))
                    .tracking(BrandTracking.label)
                    .foregroundStyle(Color.brandWarmGlow.opacity(0.8))
            }
            Spacer()
        }
    }

    // MARK: - Settings

    private var settings: some View {
        VStack(alignment: .leading, spacing: 0) {
            sectionHeader("Settings")
                .padding(.bottom, BrandSpacing.xs)

            settingsRow(label: "Manage subscription", value: subscriptionLabel) {}
            settingsRow(label: "Notifications",       value: "Morning")          {}
            settingsRow(label: "Bible translation",   value: "NIV")              {}
            settingsRow(label: "About bestill",       value: "")                 {}
        }
    }

    private var subscriptionLabel: String {
        switch state.subscription.tier {
        case .free:      return "Free"
        case .selahPlus:
            switch state.subscription.status {
            case .trial:    return "Trial"
            case .active:   return state.subscription.planId == .yearly ? "Yearly" : "Monthly"
            case .canceled: return "Canceled"
            default:        return "Plus"
            }
        }
    }

    /// Settings row — italic label, mono-caps value chip, chevron.
    /// A hairline below keeps the list reading as editorial copy
    /// rather than a stack of plain buttons.
    private func settingsRow(label: String, value: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: 0) {
                HStack(spacing: BrandSpacing.sm) {
                    Text(label)
                        .font(.brandBody(size: 16))
                        .foregroundStyle(Color.brandCream)
                    Spacer()
                    if !value.isEmpty {
                        Text(value.uppercased())
                            .font(.brandKicker(size: 11))
                            .tracking(BrandTracking.label)
                            .foregroundStyle(Color.brandWarmGlow.opacity(0.78))
                    }
                    Image(systemName: "chevron.right")
                        .font(.system(size: 12, weight: .light))
                        .foregroundStyle(Color.brandCream.opacity(0.35))
                }
                .padding(.vertical, BrandSpacing.sm)
                .contentShape(Rectangle())

                Rectangle()
                    .fill(Color.brandWarmGlow.opacity(0.10))
                    .frame(height: 1)
            }
        }
    }
}

#Preview {
    ProfileSheetView()
        .environmentObject({
            let s = AppState()
            s.streak.current = 7
            s.streak.best = 14
            return s
        }())
}
