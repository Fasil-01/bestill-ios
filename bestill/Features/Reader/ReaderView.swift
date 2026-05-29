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

                // Top chrome — profile · page indicator · crown
                topChrome
                    .frame(maxWidth: .infinity, alignment: .top)
                    .padding(.top, geo.safeAreaInsets.top + BrandSpacing.sm)

                // Bottom chrome — share · Pray · save
                bottomChrome
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
                    .padding(.bottom, geo.safeAreaInsets.bottom + BrandSpacing.md)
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

    /// One row: profile (left) · page indicator (center) · crown (right).
    /// Consolidating the row keeps the verse-card vertical real-estate
    /// generous, and the dots read as a *navigational status* rather than
    /// a separate UI block.
    private var topChrome: some View {
        HStack(spacing: 0) {
            GlassCircleButton(systemName: "person.fill") {
                showProfile = true
            }

            Spacer(minLength: BrandSpacing.md)

            pageIndicator
                .accessibilityLabel(Text("Page \(pageIndex + 1) of 3"))

            Spacer(minLength: BrandSpacing.md)

            GlassCircleButton(systemName: "crown.fill",
                              tint: .brandWarmGlow) {
                showPaywall = true
            }
        }
        .padding(.horizontal, BrandGutter.chrome)
    }

    /// The expanding-pill indicator. The active stop fills with cream
    /// while inactive stops sit in a low-contrast tint, mirroring the
    /// brand's "warm dot in a quiet field" motif.
    private var pageIndicator: some View {
        HStack(spacing: BrandSpacing.xs) {
            ForEach(0..<3, id: \.self) { i in
                Capsule()
                    .fill(i == pageIndex ? Color.brandCream : Color.brandCream.opacity(0.22))
                    .frame(width: i == pageIndex ? 22 : 6, height: 4)
            }
        }
        .animation(.easeInOut(duration: 0.25), value: pageIndex)
    }

    // MARK: - Bottom chrome

    /// Share + Pray + Save in a single row. Pray dominates the centre as
    /// the primary action; the auxiliary glass buttons flank it so they
    /// can be reached with a thumb without crowding the CTA.
    private var bottomChrome: some View {
        HStack(spacing: BrandSpacing.lg) {
            GlassCircleButton(systemName: "square.and.arrow.up") {}

            Button("Pray") { showPrayer = true }
                .buttonStyle(GlassPillButtonStyle())
                .layoutPriority(1)

            GlassCircleButton(
                systemName: isSaved ? "heart.fill" : "heart",
                tint: isSaved ? .brandWarmGlow : .brandCream
            ) {
                toggleSave()
            }
        }
        .padding(.horizontal, BrandGutter.chrome)
        .animation(.easeOut(duration: 0.18), value: isSaved)
    }

    // MARK: - Helpers

    private var isSaved: Bool {
        state.savedVerseIDs.contains(content.currentVerse(for: state).id)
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
