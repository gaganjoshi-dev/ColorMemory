# Colour Memory

A native iOS memory card-matching game — a 4×4 board of eight colour pairs, scored play, and a persistent high-scores table.

Originally an **Objective-C / UIKit** work sample (2017), rebuilt as a **SwiftUI + SwiftData reference** using a clean MVVM + observable-domain architecture (the same structure as the companion TicTacToe project).

---

## Screenshots

| Start screen | Gameplay | Gameplay |
|:---:|:---:|:---:|
| ![Start screen](docs/screenshots/start.png) | ![Gameplay](docs/screenshots/gameplay-1.png) | ![Gameplay](docs/screenshots/gameplay-2.png) |

---

## The game

- 4×4 grid built from **8 colour pairs** (16 cards), all face down.
- Each round you flip **two** cards:
  - **Match → +2** and the pair is removed from play.
  - **Miss → −1** and both cards flip back down.
- A mandatory **1-second pause** lets you see the second card before scoring.
- When every pair is found, you're prompted for your **name** (validated, no empty strings), the score is **saved**, and the **high-score rankings** are shown.

## The approach

**MVVM with an observable domain model** — the pure game rules live in `Game`, all timing/animation/sound orchestration lives in the view model, and the views stay declarative.

```
StartTheGame → ColorMemoryView → ColorMemoryViewModel → Game → Card / CardColor
                     │                                     │
                     │                                     └─ score, status, flip/resolve rules
                     ├─ BoardView → CardView               (mandatory 1s pause handled in the VM)
                     └─ HighScoreView ← HighScoreService → SwiftData (ScoreEntry)
```

| Layer | Responsibility |
|-------|----------------|
| `Game` (`@Observable`) | Deck build/shuffle, flip → resolve, scoring, win detection. No UI. |
| `ColorMemoryViewModel` (`@Observable`) | Forwards taps, owns the 1s pause, animations, sounds, name prompt. |
| `ColorMemoryView` / `BoardView` / `CardView` | Declarative UI; each `Card` is observable so cards re-render independently. |
| `HighScoreService` + `ScoreEntry` | SwiftData persistence (one record per player, keeps their best score). |

**Patterns:** MVVM, `@Observable` state, value/reference domain split, SwiftUI composition.

### A fully asset-free look

The original raster PNGs (colour cards, card back, logo) were replaced with **programmatic SwiftUI rendering** — gradient card faces with a distinct SF Symbol per colour, a drawn card back, and a vector wordmark. This removed ~360 KB of image assets, stays crisp at any resolution, and gives each colour a unique icon (so pairs are distinguishable without relying on colour alone). Only the app icon and accent colour remain in the asset catalog.

---

## Project layout

```
ColorMemory/
├── App/
│   ├── ColorMemoryApp.swift       Entry point + SwiftData container
│   └── StartTheGame.swift         Landing screen (Start / High Scores)
├── Models/
│   ├── Game.swift                 Core rules: flip, resolve, score, status
│   ├── Card.swift                 Single card (@Observable)
│   ├── CardColor.swift            8 colours → gradient + SF Symbol
│   └── GameStatus.swift           Status + flip/match result enums
├── GameView/
│   ├── ColorMemoryView.swift      Game screen (logo / score / high scores)
│   ├── BoardView.swift            4-column card grid
│   ├── CardView.swift             Flippable card, drawn in SwiftUI
│   ├── ColourMemoryLogo.swift     Vector wordmark + nav-bar mark
│   └── ColorMemoryViewModel.swift View ↔ game bridge, timing & sound
├── HighScores/
│   └── HighScoreView.swift        Rank / Name / Score table
├── Persistence/
│   ├── ScoreEntry.swift           SwiftData @Model
│   └── HighScoreService.swift     Upsert (keep best per player)
├── Utilities/
│   └── SoundPlayer.swift          System sound effects
├── Extensions/
│   └── View+Extensions.swift
└── Assets.xcassets/               AppIcon + AccentColor only
```

---

## High scores

- Stored with **SwiftData** (Core Data-backed, on-device) — persists across launches until the app is uninstalled or its data cleared.
- One record per player name; an existing record is only updated when the new score is **higher** (mirrors the original Objective-C behaviour).
- The table is unbounded, so there is always space for a new entry, and scores may be **negative**.
- Shown as a proper three-column table: **Rank · Name · Score**, sorted by score descending.

---

## Run

1. Open `ColorMemory.xcodeproj`
2. Select an iPhone simulator → **Run** (⌘R)
3. **Start Game** → flip pairs → enter your name when finished → view the rankings

**Requires:** Xcode 16+, iOS 17.0+ (SwiftUI + SwiftData + `@Observable`).

---

## Requirements compliance

Mapped against the original 2017 work-sample brief. Some brief items are obsolete for a modern SwiftUI build; those are called out.

### Gameplay

| Requirement | Status |
|---|:---:|
| 4×4 grid, 8 colour pairs | ✅ |
| All cards start face down | ✅ |
| Flip two cards per round | ✅ |
| Match → +2, cards removed | ✅ |
| Miss → −1, cards flip back down | ✅ |
| Continue until all pairs found | ✅ |
| Prompt for name when finished | ✅ (popup alert) |
| Store name + score in a database | ✅ (SwiftData) |
| Notify player of score **and current rankings** | ✅ (Congrats alert → High Scores shown after save) |
| 1-second pause before scoring | ✅ (handled in the view model) |
| Name validation — no empty strings | ✅ |

### High scores

| Requirement | Status |
|---|:---:|
| High Scores button opens the table | ✅ |
| Table shows Rank / Name / Score | ✅ |
| Negative scores allowed | ✅ |
| High score if higher **or** space in table | ✅ (unbounded table; keeps best per player) |
| Persist across launches | ✅ (persistent on-device store) |
| Use the device's internal database | ✅ (SwiftData / Core Data) |
| Table may be portrait or landscape | ✅ (portrait — allowed by the brief) |

### Design / layout

| Requirement | Status |
|---|:---:|
| Full game fits the window | ✅ |
| Logo top-left | ✅ (also acts as Back, like the original) |
| High Scores button top-right | ✅ |
| Score centered at the top | ✅ |
| Board below the header | ✅ |
| Name input as popup or separate screen | ✅ (popup) |
| **Portrait orientation only** for the board | ✅ (app locked to portrait) |
| Graphics supplied for cards/logo/icon | ⚠️ Replaced with vector SwiftUI + a new app icon (see note above) |

### Obsolete / not applicable in 2026

| Brief item | Notes |
|---|---|
| Support **iOS 8.0 and above** | ❌ Obsolete. SwiftUI/SwiftData/`@Observable` require **iOS 17+**; deployment target is iOS 17.0. |
| Android/Java or hybrid/web variants | ➖ N/A — native iOS (Swift) target chosen, as the brief permits. |
| Deliver a packaged **.ipa** in the archive | ➖ Not committed to source. Produce via **Product → Archive → Distribute App** (requires a signing identity). |
| Server + install guide for network high scores | ➖ N/A — network scores were an optional "extra"; this app uses a local database. |
| iPad / tablet support | ➖ Optional "extra". Runs on iPad (portrait); not specifically optimised. |

---

## Related problems / concepts

| Topic | Where it shows up |
|---|---|
| Fisher–Yates shuffle (LeetCode 384 — Shuffle an Array) | `Game.buildDeck` deck shuffling |
| Two-pass matching / state machine | `Game.flip` → `Game.resolveRound` round resolution |
| Upsert / dedupe by key | `HighScoreService.addScore` (one best score per name) |

---

## License

**Proprietary — all rights reserved.** See [LICENSE](LICENSE).

You may view and run for personal, non-commercial evaluation only with permission. Copying, modifying, distributing, or commercial use is not permitted without written consent from Gagan Joshi.

---

**Gagan Joshi** — an Objective-C work sample rebuilt as a SwiftUI + SwiftData architecture exercise.
