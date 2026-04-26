//
//  ReaderView.swift
//  bestill
//
//  The homescreen — three vertically-paged cards (verse, quote, word),
//  the Pray button at the bottom, save/share/profile/crown around the edges.
//
//  This is the most-seen screen in the app. Every detail of the layout
//  was tuned in the prototype; we keep those numbers verbatim here so
//  the iOS version feels identical.
//

import SwiftUI

struct ReaderView: View {

    @EnvironmentObject private var state: AppState
    @StateObject private var content = ContentService.shared

    @State private var pageIndex: Int = 0
    @State private var showProfile = false
    @State private var showPaywall = false
    @State private var showPrayer = false

    var body: some View {
        GeometryReader { geo in
            ZStack {
                // Backdrop
                ZStack {
                    Color.brandPlumGradient
                    Color.brandSunriseGlow
                }
                .ignoresSafeArea()

                // Paged card stack
                TabView(selection: $pageIndex) {
                    VerseCardView(verse: content.currentVerse(for: state))
                        .tag(0)
                    QuoteCardView(quote: content.currentQuote(for: state))
                        .tag(1)
                    WordCardView(word: content.currentWord(for: state))
                        .tag(2)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .ignoresSafeArea()

                // Top chrome — page dots + profile + crown
                topChrome
                    .frame(maxWidth: .infinity, alignment: .top)
                    .padding(.top, geo.safeAreaInsets.top + 8)

                // Bottom chrome — share + heart + Pray pill
                bottomChrome
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
                    .padding(.bottom, geo.safeAreaInsets.bottom + 24)
            }
        }
        .sheet(isPresented: $showProfile) {
            ProfileSheetView()
                .environmentObject(state)
        }
        .fullScreenCover(isPresented: $showPrayer) {
            PrayerOverlayView(prayer: content.currentVerse(for: state).prayer)
                .environmentObject(state)
        }
    }

    // MARK: - Top chrome

    private var topChrome: some View {
        VStack(spacing: 14) {
            // Three-dot page indicator
            HStack(spacing: 8) {
                ForEach(0..<3, id: \.self) { i in
                    Capsule()
                        .fill(i == pageIndex ? Color.brandCream : Color.brandCream.opacity(0.25))
                        .frame(width: i == pageIndex ? 18 : 6, height: 4)
                }
            }
            .animation(.easeInOut(duration: 0.25), value: pageIndex)

            // Profile + crown buttons (left/right)
            HStack {
                circularGlassButton(systemName: "person.fill", label: "Profile") {
                    showProfile = true
                }
                Spacer()
                circularGlassButton(systemName: "crown.fill", label: "Subscription") {
                    showPaywall = true
                }
            }
            .padding(.horizontal, 24)
        }
    }

    // MARK: - Bottom chrome

    private var bottomChrome: some View {
        VStack(spacing: 18) {
            // Share + heart row
            HStack(spacing: 22) {
                circularGlassButton(systemName: "square.and.arrow.up", label: "Share") {}
                let isSaved = state.savedVerseIDs.contains(content.currentVerse(for: state).id)
                circularGlassButton(
                    systemName: isSaved ? "heart.fill" : "heart",
                    label: isSaved ? "Unsave verse" : "Save verse"
                ) {
                    toggleSave()
                }
            }

            // Pray pill — primary CTA
            Button("Pray") { showPrayer = true }
                .buttonStyle(GlassPillButtonStyle())
        }
    }

    // MARK: - Helpers

    private func circularGlassButton(
        systemName: String,
        label: String,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 18, weight: .regular))
                .foregroundStyle(Color.brandCream)
                .frame(width: 44, height: 44)
                .background(
                    Circle().fill(Color.white.opacity(0.06))
                )
                .overlay(
                    Circle().strokeBorder(Color.white.opacity(0.14), lineWidth: 1)
                )
        }
        .accessibilityLabel(label)
    }

    private func toggleSave() {
        let id = content.currentVerse(for: state).id
        if state.savedVerseIDs.contains(id) {
            state.savedVerseIDs.remove(id)
        } else {
            state.savedVerseIDs.insert(id)
        }
    }
}

#Preview {
    ReaderView()
        .environmentObject(AppState())
}
