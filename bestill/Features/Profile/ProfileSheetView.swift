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
                VStack(spacing: 32) {

                    streakHero
                        .padding(.top, 12)

                    Divider().background(Color.brandWarmGlow.opacity(0.18))

                    savedVerses

                    Divider().background(Color.brandWarmGlow.opacity(0.18))

                    settings

                    Spacer().frame(height: 40)
                }
                .padding(.horizontal, 24)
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

    // MARK: - Hero

    private var streakHero: some View {
        VStack(spacing: 8) {
            Text("Days with God".uppercased())
                .font(.brandKicker(size: 10))
                .tracking(BrandTracking.eyebrow)
                .foregroundStyle(Color.brandCream.opacity(0.55))
                .padding(.trailing, 4)

            Text("\(state.streak.current)")
                .font(.brandDisplay(size: 88, italic: true))
                .foregroundStyle(Color.brandCream)
                .shadow(color: .brandWarmGlow.opacity(0.25), radius: 16)

            if state.streak.best > 0 {
                Text("Best: \(state.streak.best)")
                    .font(.brandBody(size: 14))
                    .foregroundStyle(Color.brandCream.opacity(0.55))
            }
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Saved verses

    private var savedVerses: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Saved")
                .font(.brandDisplay(size: 22))
                .foregroundStyle(Color.brandCream)

            if state.savedVerseIDs.isEmpty {
                Text("Tap the heart on any verse to keep it here.")
                    .font(.brandBody(size: 14))
                    .foregroundStyle(Color.brandCream.opacity(0.5))
            } else {
                ForEach(Array(state.savedVerseIDs), id: \.self) { id in
                    Text(id)
                        .font(.brandBody(size: 15))
                        .foregroundStyle(Color.brandCream.opacity(0.85))
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: - Settings

    private var settings: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Settings")
                .font(.brandDisplay(size: 22))
                .foregroundStyle(Color.brandCream)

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

    private func settingsRow(label: String, value: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                Text(label)
                    .font(.brandBody(size: 16))
                    .foregroundStyle(Color.brandCream)
                Spacer()
                if !value.isEmpty {
                    Text(value)
                        .font(.brandKicker(size: 11))
                        .tracking(BrandTracking.label)
                        .foregroundStyle(Color.brandCream.opacity(0.55))
                }
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .light))
                    .foregroundStyle(Color.brandCream.opacity(0.4))
            }
            .padding(.vertical, 10)
            .contentShape(Rectangle())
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
