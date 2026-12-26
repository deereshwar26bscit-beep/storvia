# Storiva — Implementation Plan

## 1. Goal
**Storiva** is an offline-first Culture & Heritage mobile application built with Flutter (Android & Web) that helps users discover iconic monuments, living traditions, festivals, and oral histories across regions and eras, while building a personal Heritage Passport of saved sites, visited stamps, and cultural notes.

**Done looks like:** Opening Storiva presents a cultural heritage splash screen with the Storiva emblem and animated reveal, transitioning into a curated Material 3 Explore hub with region/era filters, rich site & story detail views, an interactive Heritage Timeline, a Cultural Trivia quiz, and a persistent offline Heritage Passport.

---

## 2. Screens & Bottom Navigation

### Screens (1 line each)
1. **Splash Screen (`SplashScreen`)** — Full-bleed cultural heritage backdrop, centered Storiva logo emblem, tagline ("Stories Etched in Time"), and smooth fade/scale transition.
2. **Explore Screen (`ExploreScreen`)** — Curated hero spotlight, region & era filter chips, search bar, and heritage site/tradition cards.
3. **Site & Story Detail (`HeritageDetailScreen`)** — Full header artwork, historical era/location metadata, architectural/cultural story, audio-style narrative transcript, bookmark & "Mark Visited" actions.
4. **Timeline Screen (`TimelineScreen`)** — Chronological era-by-era cultural timeline (Ancient, Classical, Medieval, Living Heritage) with expandable milestone cards.
5. **Trivia Screen (`TriviaScreen`)** — Offline cultural heritage quiz with score tracking, streak counter, and educational explanations.
6. **Passport Screen (`PassportScreen`)** — Personal Heritage Passport showing visited site stamps, bookmarked stories, personal field notes, and light/dark theme toggle.

### Bottom Navigation Items (4 tabs)
| Tab | Icon | Label | Destination |
| :--- | :--- | :--- | :--- |
| 1 | `Icons.explore_outlined` / `Icons.explore` | Explore | `ExploreScreen` |
| 2 | `Icons.timeline_outlined` / `Icons.timeline` | Timeline | `TimelineScreen` |
| 3 | `Icons.quiz_outlined` / `Icons.quiz` | Trivia | `TriviaScreen` |
| 4 | `Icons.badge_outlined` / `Icons.badge` | Passport | `PassportScreen` |

---

## 3. Data Model & Offline-First Persistence

### Core Models (`lib/models/`)
- `HeritageItem`: `id`, `title`, `subtitle`, `region`, `era`, `category` (`monument`, `tradition`, `festival`, `craft`), `yearLabel`, `summary`, `storyParagraphs`, `highlights`, `imageAsset`, `coordinatesLabel`.
- `TimelineEra`: `id`, `name`, `periodLabel`, `description`, `accentColorHex`, `itemIds`.
- `TriviaQuestion`: `id`, `question`, `options`, `correctIndex`, `explanation`, `relatedItemId`.
- `PassportState`: `bookmarkedIds` (`Set<String>`), `visitedIds` (`Set<String>`), `notesById` (`Map<String, String>`), `bestQuizScore` (`int`), `darkMode` (`bool`).

### Local Persistence
- **Seed Data:** Bundled offline in `lib/data/heritage_seed.dart` (zero network dependency).
- **User State:** Stored locally using `shared_preferences` (JSON-serialized `PassportState` for bookmarks, visited stamps, personal notes, quiz high score, and theme preference) with an in-memory `ChangeNotifier` (`AppState`) for reactive UI updates.

---

## 4. Theme (Material 3, Light + Dark) & `lib/` Structure

### Theme (`lib/theme/storiva_theme.dart`)
- **Material 3 (`useMaterial3: true`)** with warm heritage palette:
  - Primary: Terracotta / Deep Sienna (`#9E3B24`)
  - Secondary: Antique Gold (`#C8963E`)
  - Tertiary: Heritage Indigo (`#2B4570`)
  - Light Surface: Warm Parchment (`#FBF7F0`)
  - Dark Surface: Deep Obsidian Espresso (`#181210`)
- Typography: Expressive serif-inspired display headings paired with clean readable body text.

### Folder Structure (`Source-Code/lib/`)
```text
lib/
├── main.dart
├── app.dart
├── theme/
│   └── storiva_theme.dart
├── models/
│   ├── heritage_item.dart
│   ├── timeline_era.dart
│   ├── trivia_question.dart
│   └── passport_state.dart
├── data/
│   └── heritage_seed.dart
├── state/
│   └── app_state.dart
├── screens/
│   ├── splash_screen.dart
│   ├── home_shell.dart
│   ├── explore_screen.dart
│   ├── heritage_detail_screen.dart
│   ├── timeline_screen.dart
│   ├── trivia_screen.dart
│   └── passport_screen.dart
└── widgets/
    ├── heritage_card.dart
    ├── era_filter_bar.dart
    ├── passport_stamp_badge.dart
    └── cultural_motif_painter.dart
```

---

## 5. Milestones (M1 – M6)

| Milestone | Deliverable | Screenshot | Verification |
| :--- | :--- | :--- | :--- |
| **M1** | App shell, Material 3 light/dark theme, custom Splash Screen with Storiva logo & cultural background | `assets/screenshots/01-splash.png` | `flutter analyze` (0 errors), `flutter test` |
| **M2** | Offline seed dataset, `AppState` persistence (`shared_preferences`), Explore screen with search & region/category filters | `assets/screenshots/02-explore.png` | `flutter analyze`, `flutter test` |
| **M3** | Heritage Detail screen with full cultural narrative, highlights, bookmark & visited stamp toggles | `assets/screenshots/03-detail.png` | `flutter analyze`, `flutter test` |
| **M4** | Cultural Timeline screen with era progression & linked heritage items | `assets/screenshots/04-timeline.png` | `flutter analyze`, `flutter test` |
| **M5** | Cultural Trivia quiz screen with instant explanations & high-score persistence | `assets/screenshots/05-trivia.png` | `flutter analyze`, `flutter test` |
| **M6** | Heritage Passport screen (visited stamps, saved items, personal notes, theme switcher) + widget tests | `assets/screenshots/06-passport.png` | `flutter analyze`, `flutter test` |

---

## 6. Risks & Open Questions
- **Tooling Prerequisite:** `flutter` and `adb` are not currently installed on `PATH` on this machine. Code and assets can be authored, but running `flutter create`, `flutter analyze`, `flutter test`, Chrome screenshots, and `.apk`/`.aab` release builds require installing the Flutter SDK and Android SDK.
- **Git Remote:** `origin` currently points to `https://github.com/SOCS-Elite-WR-2027/Common-Template.git`. Confirm whether to push to a dedicated Storiva repository instead.
