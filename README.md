# bestill — iOS

> *A quiet place each day.*

A SwiftUI starter project porting the [bestill prototype](https://bestill.app) to native iOS. Targets **iOS 16+**, uses `ObservableObject` + `NavigationStack`, and is built so the architecture scales as you add features.

---

## Quick start

```bash
# Clone, then open
open bestill.xcodeproj

# Or, hit ⌘R in Xcode 15+
```

The simulator should boot to onboarding slide 1 (the wordmark reveal). Skip onboarding by tapping **Begin → Continue → Continue**, then tapping **Skip onboarding** on slide 4. From there you land in the reader; swipe vertically through **verse → quote → word**, tap **Pray** to see the typewriter prayer + Amen, and tap the profile icon to see the streak.

---

## File map

```
bestill/
├─ App/
│  ├─ bestillApp.swift              ← @main entry
│  └─ AppState.swift                 ← the single observable object
├─ DesignSystem/
│  ├─ Color+Brand.swift              ← plum, warm-glow, cream, coral
│  ├─ Font+Brand.swift               ← Cormorant + Plex Mono + Frank Ruhl
│  ├─ ViewModifiers.swift            ← BrandBackdrop, GlassPillButtonStyle
│  └─ BrandMark.swift                ← the SwiftUI Shape logo
├─ Models/
│  ├─ Verse.swift / Quote.swift / Word.swift / Hymn.swift
│  ├─ Mood.swift                     ← Moment, Mood, ContentCategory
│  ├─ OnboardingState.swift
│  ├─ StreakState.swift
│  └─ Subscription.swift
├─ Persistence/
│  └─ Persistence.swift              ← JSON-on-disk; swap for SwiftData on iOS 17+
├─ Services/
│  ├─ ContentService.swift           ← bundle JSON loader + selection
│  └─ MoodService.swift              ← mood → category routing
├─ Features/
│  ├─ Onboarding/
│  │  ├─ OnboardingFlow.swift        ← 36-step controller
│  │  └─ Slides/
│  │     ├─ OnboardingWelcomeView.swift   (slide 1)
│  │     ├─ OnboardingProblemView.swift   (slide 2)
│  │     └─ OnboardingSolutionView.swift  (slide 3)
│  ├─ Reader/
│  │  ├─ ReaderView.swift            ← 3-card paged stack
│  │  ├─ VerseCardView.swift         ← responsive size based on word count
│  │  ├─ QuoteCardView.swift         ← oversized quotation mark
│  │  └─ WordCardView.swift          ← Hebrew/Aramaic/Greek
│  ├─ Prayer/
│  │  └─ PrayerOverlayView.swift     ← typewriter + Amen → streak
│  └─ Profile/
│     └─ ProfileSheetView.swift      ← streak + saved + settings
└─ Resources/
   ├─ verses.json   (5 starter verses — replace with full set)
   ├─ quotes.json   (5 quotes)
   ├─ words.json    (5 words)
   ├─ hymns.json    (3 hymns; full set has 100)
   ├─ Info.plist
   └─ Assets.xcassets/
```

---

## How the architecture works

### One observable, many views

`AppState` is a single `ObservableObject` injected through `.environmentObject(...)`. Every screen reads from it, every screen writes to it, and every mutation triggers a 250 ms-coalesced disk write via `Persistence.save()`. This keeps the data flow extremely flat and easy to reason about — there are no view models, no Redux, no sub-stores. Just *one* source of truth.

```swift
struct ReaderView: View {
    @EnvironmentObject private var state: AppState

    var body: some View {
        Text(content.currentVerse(for: state).verse)
    }
}
```

### Persistence is one file

`Persistence.swift` writes the entire `AppState.Snapshot` to a single JSON file in Application Support. It's atomic, debuggable (you can `cat` the file from the simulator), and trivial to migrate. **When you bump the deployment target to iOS 17+, the swap to SwiftData is mechanical** : annotate `AppState` with `@Observable`, convert the Codable structs to `@Model` classes, and replace this file with a `ModelContainer` setup. The data shape doesn't change.

### Content selection is deterministic

`ContentService.currentVerse(for: state)` is pure — it takes a state, returns a verse. Same state, same verse, every time. This makes the app testable without mocking time or randomness.

### The design system is its own folder

Every visual decision lives under `DesignSystem/` :

- `Color.brandPlumGradient` — the dark backdrop
- `Color.brandWarmGlow` — the metallic accent (everywhere except onboarding)
- `Color.brandCoral` — the onboarding-only accent
- `Font.brandDisplay(size:)` — Cormorant Garamond italic
- `Font.brandKicker(size:)` — Plex Mono caps
- `Font.brandHebrew(size:)` — Frank Ruhl Libre
- `BrandEyebrow(text:)` — the dashed mono-caps label
- `GlassPillButtonStyle` — the Pray-button look

Adding a new screen ? You almost never need new colors or fonts — just compose these.

---

## What's working out of the box

✅ App launches to onboarding (3 real slides + 33 placeholders)
✅ Skip onboarding ⇒ land on the reader
✅ Reader paginates between verse / quote / word
✅ Verse card auto-sizes its font based on word count
✅ Quote card has the giant ghost-quotation-mark
✅ Word card supports Hebrew (RTL) and Greek (LTR)
✅ Pray button → typewriter prayer → Amen → streak +1
✅ Profile sheet shows current streak + best + saved verses + settings rows
✅ All state persists to JSON across launches
✅ Mood-aware service is wired (call `MoodService.apply(...)` from a slider)

---

## What still needs building

### 33 onboarding slides (slides 4-36)

Each is a small view of ~40 lines. Follow the pattern in `OnboardingWelcomeView.swift` :

1. Compose with `BrandEyebrow`, italic Cormorant title, `GlassPillButtonStyle` CTA.
2. Write user input back to `state.onboarding.<field>`.
3. Call the `onNext` closure to advance.

The current `OnboardingFlow` shows a stub for any step ≥ 4 with a "Skip onboarding" button so you can still reach the reader.

### Custom fonts

The brand uses three font families (Cormorant Garamond, IBM Plex Mono, Frank Ruhl Libre). They're not yet bundled. To add them :

1. Drop the `.ttf` files into `bestill/Resources/Fonts/`.
2. Add them to the target's "Copy Bundle Resources" build phase.
3. Uncomment the `<string>` entries under `UIAppFonts` in `Info.plist`.

`Font+Brand.swift` already falls back to system fonts when the custom faces aren't found, so the app keeps building until you do this.

### Hymn audio

`HymnPlayer` is not in this starter. When you add it, use **AVFoundation** with a `.mp3` per hymn. The 100-hymn dataset (with mood tags, lyrics, historical stories) is in the prototype — `hymns.json` here ships only 3 entries; copy in the rest.

### Subscription

`SubscriptionState` is modeled but no StoreKit calls happen. When you wire it up :

1. Use **StoreKit 2** (`Product.products(for:)` + `Transaction.currentEntitlements`).
2. Reconcile entitlements at app launch in `AppState.boot()`.
3. The `Subscription.swift` model is already shaped to receive real receipts.

### Notifications

`NotifyMoment` is captured in onboarding but the scheduling code is missing. Use **UserNotifications** in `AppState.boot()` to schedule a `UNCalendarNotificationTrigger` for the chosen moment.

### Widgets

Add a Widget Extension target. Use the same `ContentService.currentVerse(for:)` selection logic so the widget and app stay in sync.

---

## Why these choices

**Why ObservableObject instead of @Observable?** iOS 16 compatibility. The user-facing API is almost identical, so a future bump to 17+ is mostly a deletion ( `@Published` becomes implicit, `ObservableObject` becomes `@Observable` ).

**Why JSON files instead of Core Data / SwiftData?** Three reasons :
1. **Debuggable** — you can `cat` the saved state from the simulator's container.
2. **Portable** — the same JSON can power a future Android app, the web prototype, or a server backup.
3. **Faster to iterate** — no schema migrations during the design-heavy phase.

When the schema stabilises and the app needs queries (e.g. "all verses I saved this month"), migrating to SwiftData becomes worth the cost.

**Why the design system is so dense?** The brand has very specific values for every spacing, every gradient, every animation curve. Centralising them here makes it physically difficult to drift from the brand. Reach for `BrandHairline`, `BrandEyebrow`, `GlassPillButtonStyle` before you write `Rectangle().fill(...)`.

**Why `BrandMark` is a `Path` shape and not an SVG asset?** Resolution independence + per-screen theming + the breathing animation. The mark is the most important visual element in the app — it deserves to be code, not a PNG.

---

## License

Private. The brand, content, and design are © bestill. Do not redistribute.
