# Toolora — Implementation Plan

## 1. Goal

- **App Name:** Toolora (`com.example.toolora`)
- **Statement:** A modern, offline-first Flutter mobile application for exploring traditional and heritage tools across world cultures, crafts, and regions — built for learners, artisans, and cultural enthusiasts.
- **Outcome:** Opening Toolora reveals a clean, cultural and heritage-inspired Material 3 interface where users can browse curated traditional tools by craft and region, search and filter the catalog, inspect rich historical and craftsmanship details, save favorites with personal field notes, and test their knowledge — all working seamlessly offline.

---

## 2. Screens & Bottom Navigation

### Bottom Navigation Items (4 Tabs)
1. **Explore** (`ExploreScreen`) — Curated cultural spotlight, craft category chips, and featured traditional tools.
2. **Catalog** (`CatalogScreen`) — Full searchable and filterable directory of traditional tools by craft discipline, region, and era.
3. **Regions** (`RegionsScreen`) — Geographic and cultural collections showcasing regional craft traditions.
4. **Saved** (`SavedScreen`) — Offline-persisted bookmarked tools, personal field notes, and recently viewed items.

### Secondary & Detail Screens
- **Tool Detail** (`ToolDetailScreen`) — Hero header, origin & era badges, materials breakdown, craft technique, cultural significance, bookmark toggle, and personal field-note editor.
- **Region Detail** (`RegionDetailScreen`) — Regional heritage overview paired with the filtered list of tools from that tradition.
- **Heritage Quiz** (`QuizScreen`) — Interactive cultural tool identification & trivia challenge with locally persisted best score.
- **Settings** (`SettingsScreen`) — Light / Dark / System theme switcher, reading comfort options, and offline dataset summary.

---

## 3. Data Model & Offline-First Persistence

### Models
- **`ToolItem`**: `id`, `name`, `localName`, `regionId`, `regionName`, `country`, `era`, `category`, `materials` (`List<String>`), `summary`, `technique`, `culturalSignificance`, `preservationNote`, `iconKey`, `accentColorHex`.
- **`RegionCollection`**: `id`, `name`, `subtitle`, `description`, `primaryCrafts` (`List<String>`), `accentColorHex`.

### Offline-First Storage
- **Bundled Seed Dataset:** Curated Dart/JSON dataset (`lib/data/seed_tools.dart`, `lib/data/seed_regions.dart`) with 20+ authentic traditional tools across woodworking, agriculture, metallurgy, textile/weaving, culinary, and stonecraft—requiring zero network connectivity.
- **Local Persistence (`shared_preferences`):** Persists bookmarked tool IDs, user field notes keyed by `toolId`, recently viewed tool IDs, selected `ThemeMode`, and Heritage Quiz high score across app restarts on both Android and Web.

---

## 4. Theme & `lib/` Folder Structure

### Material 3 Cultural & Heritage Theme (Light + Dark)
- **Light Mode:** Warm Parchment surface (`#FAF6F0`), Terracotta Clay primary (`#9E472A`), Deep Indigo Slate secondary (`#2C4251`), Antique Ochre tertiary (`#C28B37`), Espresso Ink text (`#231B15`), subtle hairline card borders (`#E4DDD3`).
- **Dark Mode:** Deep Obsidian Charcoal surface (`#161310`), Warm Terracotta primary (`#E08A6B`), Muted Indigo secondary (`#8FAFC4`), Warm Ochre tertiary (`#E2B463`), Linen text (`#F2ECE4`), subtle umber card borders (`#2E2721`).
- **Typography & Layout:** Clean editorial hierarchy with generous whitespace, rounded `16dp` cards, and tactile cultural badges.

### `Source-Code/lib/` Structure
```text
lib/
├── main.dart
├── app.dart
├── theme/
│   ├── heritage_colors.dart
│   └── app_theme.dart
├── models/
│   ├── tool_item.dart
│   └── region_collection.dart
├── data/
│   ├── seed_regions.dart
│   ├── seed_tools.dart
│   └── tools_repository.dart
├── state/
│   ├── preferences_service.dart
│   └── app_state.dart
├── screens/
│   ├── home_shell.dart
│   ├── explore_screen.dart
│   ├── catalog_screen.dart
│   ├── regions_screen.dart
│   ├── region_detail_screen.dart
│   ├── saved_screen.dart
│   ├── tool_detail_screen.dart
│   ├── quiz_screen.dart
│   └── settings_screen.dart
└── widgets/
    ├── heritage_badge.dart
    ├── category_chip_bar.dart
    ├── tool_card.dart
    ├── region_card.dart
    └── empty_state_view.dart
```

---

## 5. Milestones & Screenshots

| Milestone | Scope & Deliverables | Screenshot |
| :--- | :--- | :--- |
| **M1** | Heritage Material 3 light/dark theme, 4-tab `HomeShell`, `SettingsScreen` theme toggle | `assets/screenshots/01-explore-shell.png` |
| **M2** | `ToolItem` & `RegionCollection` models, offline seed dataset, `ExploreScreen` spotlight & category chips | `assets/screenshots/02-explore-feed.png` |
| **M3** | `CatalogScreen` with live search, category/region filters, and sorting | `assets/screenshots/03-catalog-search.png` |
| **M4** | `ToolDetailScreen` with origin/era badges, materials, technique, and cultural significance | `assets/screenshots/04-tool-detail.png` |
| **M5** | `RegionsScreen`, `RegionDetailScreen`, `SavedScreen`, and `PreferencesService` (bookmarks, notes, history) | `assets/screenshots/05-regions-saved.png` |
| **M6** | `QuizScreen` cultural challenge, dark mode polish, and full widget/unit test coverage | `assets/screenshots/06-quiz-dark-mode.png` |

---

## 6. Verification Plan

At every milestone (M1–M6):
1. Run `flutter analyze` inside `Source-Code/` and confirm **0 errors**.
2. Run `flutter test` inside `Source-Code/` and confirm **all tests pass**.
3. Run the app in Chrome (`flutter run -d chrome --web-port=8080`) and capture the milestone screenshot into `assets/screenshots/`.
4. Commit the milestone changes and record the progression entry in `CHANGELOG.md` via `commit-progression-changelog-builder`.

---

## 7. Risks & Open Questions

- **Flutter / Android CLI availability:** During Step 1 audit, `flutter` and `adb` were not found on `PATH` (and `python.exe` failed to execute, though `py.exe` is available). Flutter SDK must be installed or added to `PATH` before Step 3 (`flutter create`) and Step 4 (`flutter analyze`, `flutter test`, `flutter run`).
- **Offline visual assets:** All tool illustrations/emblems will use custom Flutter vector icons and color-coded heritage badges so the app works 100% offline with no external image dependencies.
