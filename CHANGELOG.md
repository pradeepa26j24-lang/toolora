# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [0c0a6a5] - 2026-12-26 11:48:13 IST

- **Progression**: `148f05e` --> `6bf4dd5` --> `0c0a6a5`
- **Old Commit Hash**: `148f05e`
- **New Commit Hash**: `0c0a6a5`
- **Timestamp (IST)**: `2026-12-26 11:48:13 IST`
- **Commit Message**: `docs(readme): add README with end users, application features, tech flow, and app name`

### Progression Summary
Replaced the placeholder README.md with complete project documentation for Toolora.
Added sections covering End Users, Application Features, Tech Flow (architecture, state, offline persistence, and navigation flow), and Application Name.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested a README file with end users, application features, tech flow, and application name.
The committed README.md documents all four sections accurately for the implemented Toolora app.

---

## [148f05e] - 2026-12-24 22:11:08 IST

- **Progression**: `d020429` --> `3f66c01` --> `148f05e`
- **Old Commit Hash**: `d020429`
- **New Commit Hash**: `148f05e`
- **Timestamp (IST)**: `2026-12-24 22:11:08 IST`
- **Commit Message**: `chore(branding): register icon asset in pubspec and add splash entry hint`

### Progression Summary
Registered assets/icon/toolora_icon.svg in Source-Code/pubspec.yaml so the heritage launcher icon asset is bundled.
Added a subtle "Tap anywhere to enter archive" prompt on SplashScreen for immediate user control.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt reiterated designing a polished app icon, splash screen, navigation bar, and consistent visual theme.
The committed changes complete asset registration and splash entry polish on top of the existing branding and theme implementation.

---

## [d020429] - 2026-12-24 20:15:13 IST

- **Progression**: `bc04f8d` --> `f2435e4` --> `d020429`
- **Old Commit Hash**: `bc04f8d`
- **New Commit Hash**: `d020429`
- **Timestamp (IST)**: `2026-12-24 20:15:13 IST`
- **Commit Message**: `feat(branding): add heritage app icon, splash screen, polished navigation bar, Regions tab, and unified theme`

### Progression Summary
Created TooloraAppIcon custom-painted heritage emblem and assets/icon/toolora_icon.svg launcher icon inspired by traditional joinery and terracotta/ochre craft.
Built SplashScreen with fade transition and wired showSplash: true into main.dart and TooloraApp.
Replaced the Regions placeholder with RegionsScreen and polished HomeShell with TooloraAppIcon in the AppBar and a bordered NavigationBar.
Unified AppTheme with consistent ChipThemeData, BottomSheetThemeData, DialogThemeData, SnackBarThemeData, and DividerThemeData, and added test/branding_theme_test.dart.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested a polished app icon, splash screen, navigation bar, and consistent visual theme.
The committed changes deliver the heritage icon, splash screen, full 4-tab navigation, and unified Material 3 styling.

---

## [bc04f8d] - 2026-12-24 19:59:16 IST

- **Progression**: `729c1f6` --> `91a1c3c` --> `bc04f8d`
- **Old Commit Hash**: `729c1f6`
- **New Commit Hash**: `bc04f8d`
- **Timestamp (IST)**: `2026-12-24 19:59:16 IST`
- **Commit Message**: `feat(story): add CulturalStoriesScreen with category filtering for all tools`

### Progression Summary
Created CulturalStoriesScreen displaying the heritage story and community traditions for all 12 traditional tools with craft category filter chips.
Added a View All button to the Cultural Stories & Community Traditions section in ExploreScreen to open CulturalStoriesScreen.
Updated test/cultural_story_test.dart to cover navigating to CulturalStoriesScreen alongside ExploreScreen and ToolDetailScreen.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt reiterated creating a cultural story section explaining the heritage and community traditions connected to each tool.
The committed changes add a dedicated CulturalStoriesScreen so learners can browse every tool's cultural story and community traditions in one view.

---

## [729c1f6] - 2026-12-24 19:46:55 IST

- **Progression**: `ce1984e` --> `4ff5357` --> `729c1f6`
- **Old Commit Hash**: `ce1984e`
- **New Commit Hash**: `729c1f6`
- **Timestamp (IST)**: `2026-12-24 19:46:55 IST`
- **Commit Message**: `feat(offline): add local JSON persistence and offline access status for saved tools and collections`

### Progression Summary
Created OfflineStorageService to persist saved tools, personal folders, viewed history, quiz scores, and interests locally as JSON (with an in-memory web fallback).
Added toJson(), loadFromJson(), and loadOfflineState() to SavedCollectionsController and wired automatic persistence on every state update from TooloraApp startup.
Added an Offline Access Ready banner card in SavedScreen showing the number of locally cached tools and folders.
Added unit and widget tests in test/offline_access_test.dart verifying JSON round-trip serialization and SavedScreen offline status.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested offline access for saved tools and collections without internet access.
The committed changes implement local JSON persistence and offline readiness status in SavedScreen.

---

## [ce1984e] - 2026-12-24 19:43:36 IST

- **Progression**: `e26088f` --> `64e06c4` --> `ce1984e`
- **Old Commit Hash**: `e26088f`
- **New Commit Hash**: `ce1984e`
- **Timestamp (IST)**: `2026-12-24 19:43:36 IST`
- **Commit Message**: `feat(story): add Cultural Story and Community Traditions section for each tool`

### Progression Summary
Added heritageStory and communityTradition fields to ToolItem and populated authentic cultural narratives and community customs for all 12 tools in kSeedTools.
Added a Cultural Story & Community Traditions section card to ToolDetailScreen displaying both the heritage story and highlighted Community Traditions box.
Added a horizontal Cultural Stories & Community Traditions carousel to ExploreScreen linking directly to each tool's detail page.
Added widget tests in test/cultural_story_test.dart covering both ExploreScreen and ToolDetailScreen cultural story sections.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested a cultural story section explaining the heritage and community traditions connected to each tool.
The committed changes add heritage narratives and community traditions across every tool and surface them on Explore and Detail screens.

---

## [e26088f] - 2026-12-24 19:40:08 IST

- **Progression**: `1025768` --> `3b6c534` --> `e26088f`
- **Old Commit Hash**: `1025768`
- **New Commit Hash**: `e26088f`
- **Timestamp (IST)**: `2026-12-24 19:40:08 IST`
- **Commit Message**: `feat(profile): add learner profile with saved tools, progress, quiz scores, and favourite categories`

### Progression Summary
Extended SavedCollectionsController to track explored tools, completed educational articles, overall learningProgressRatio, quizzesTaken, and lastQuizScore alongside bestQuizScore.
Updated LearningMaterialDetailScreen to record article reads automatically into learning progress.
Built ProfileScreen displaying the learner rank, Learning Progress bar (Tools Explored & Articles Read), Quiz Scores summary, Saved Tools chips, and interactive Favourite Categories chips.
Wired the Learner profile icon button into HomeShell's AppBar and added widget tests in test/profile_screen_test.dart.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested a simple learner profile showing saved tools, learning progress, quiz scores, and favourite categories.
The committed changes implement ProfileScreen and progress tracking across tools, articles, and quizzes.

---

## [1025768] - 2026-12-24 19:36:17 IST

- **Progression**: `8d4977b` --> `52559b2` --> `1025768`
- **Old Commit Hash**: `8d4977b`
- **New Commit Hash**: `1025768`
- **Timestamp (IST)**: `2026-12-24 19:36:17 IST`
- **Commit Message**: `feat(onboarding): add 3-step Toolora onboarding and craft interest selection`

### Progression Summary
Created OnboardingScreen with a 3-slide PageView introducing Toolora, highlighting learning/comparison features, and letting users select their craft interests across all six categories.
Added selectedInterests state and helpers to SavedCollectionsController and tailored ExploreScreen's Recommended for You section to the user's selected interests.
Enabled showOnboarding: true in main.dart while keeping showOnboarding: false default on TooloraApp for existing widget tests.
Added widget tests in test/onboarding_screen_test.dart covering the 3-step onboarding flow and interest-based recommendations.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested an onboarding experience introducing Toolora and allowing interest selection.
The committed changes implement OnboardingScreen and interest personalization on ExploreScreen.

---

## [8d4977b] - 2026-12-24 19:32:07 IST

- **Progression**: `eb846e5` --> `28456be` --> `8d4977b`
- **Old Commit Hash**: `eb846e5`
- **New Commit Hash**: `8d4977b`
- **Timestamp (IST)**: `2026-12-24 19:32:07 IST`
- **Commit Message**: `feat(a11y): enhance dark mode, readable typography, accessible buttons, and responsive layout`

### Progression Summary
Updated AppTheme with a high-contrast readable TextTheme, MaterialTapTargetSize.padded, and 48x48dp minimum touch targets across FilledButton, OutlinedButton, TextButton, and IconButton.
Added a Large Readable Text toggle in TooloraApp and HomeShell alongside the Light/Dark mode toggle.
Created ResponsiveLayout and ResponsiveContentFrame in responsive_layout.dart, adapting HomeShell between bottom NavigationBar (phones) and side NavigationRail (tablets/desktops), scaling category grid columns, and constraining reading line width on ToolDetailScreen.
Added widget tests in test/accessibility_responsive_test.dart covering dark mode, text scaling, accessible button dimensions, and responsive breakpoints.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested dark mode, readable typography, accessible buttons, and multiple screen size support.
The committed changes implement theme-level accessibility, text scaling, and adaptive phone/tablet/desktop layouts.

---

## [eb846e5] - 2026-12-24 15:55:20 IST

- **Progression**: `90f89e1` --> `d43aa8a` --> `eb846e5`
- **Old Commit Hash**: `90f89e1`
- **New Commit Hash**: `eb846e5`
- **Timestamp (IST)**: `2026-12-24 15:55:20 IST`
- **Commit Message**: `feat(share): add collection sharing for saved traditional tool lists`

### Progression Summary
Created CollectionShareFormatter supporting Plain Text and Markdown export formats with tool name, local name, category, origin, era, and purpose.
Built showShareCollectionSheet with live format toggle (Plain Text / Markdown), selectable preview, and Copy to Clipboard with confirmation Snackbar.
Wired the Share collection button into SavedScreen for both All Bookmarked Tools and individual personal folders.
Added widget tests in test/share_collection_test.dart covering format switching and clipboard copying.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested a collection sharing feature for saved traditional tool lists.
The committed changes implement formatted collection export and clipboard sharing in SavedScreen.

---

## [90f89e1] - 2026-12-24 15:44:39 IST

- **Progression**: `c1269e4` --> `57962d7` --> `90f89e1`
- **Old Commit Hash**: `c1269e4`
- **New Commit Hash**: `90f89e1`
- **Timestamp (IST)**: `2026-12-24 15:44:39 IST`
- **Commit Message**: `feat(daily): add Tool of the Day feature with recommended related content`

### Progression Summary
Created ToolOfTheDayCard and toolOfTheDayForDate() to highlight one traditional tool per day with its illustration, era, origin, summary, and Read Craft Story CTA.
Added Recommended Related Content chips inside ToolOfTheDayCard linking directly to the matching educational article, Safe Use Guide, Historical Timeline, and related craft tool.
Integrated ToolOfTheDayCard at the top of ExploreScreen and removed the superseded static spotlight banner and duplicate helper methods.
Added widget tests in test/tool_of_the_day_test.dart covering Tool of the Day rendering and related content navigation.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested a Tool of the Day feature with a highlighted tool and recommended related content.
The committed changes implement ToolOfTheDayCard and wire related articles, guides, timelines, and sibling tools.

---

## [c1269e4] - 2026-12-24 15:40:04 IST

- **Progression**: `131a368` --> `c8b22bc` --> `c1269e4`
- **Old Commit Hash**: `131a368`
- **New Commit Hash**: `c1269e4`
- **Timestamp (IST)**: `2026-12-24 15:40:04 IST`
- **Commit Message**: `feat(compare): add side-by-side comparison for two or more traditional tools`

### Progression Summary
Added compareTools state, toggleCompare(), ensureCompareDefaults(), and clearCompare() to SavedCollectionsController (supporting 2 to 4 tools).
Built CompareScreen with Add Tool modal sheet, removable tool chips, and horizontally scrollable side-by-side comparison columns covering illustration, origin, era, purpose, materials, traditional uses, cultural significance, and pronunciation.
Wired Compare Traditional Tools into ExploreScreen and added a Compare toggle button with Snackbar action to ToolDetailScreen.
Added widget tests in test/compare_screen_test.dart covering side-by-side comparison and adding a third tool.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested a comparison feature for two or more traditional tools.
The committed changes implement CompareScreen and comparison selection across tool detail and home screens.

---

## [131a368] - 2026-12-24 15:32:11 IST

- **Progression**: `5f1db41` --> `8151517` --> `131a368`
- **Old Commit Hash**: `5f1db41`
- **New Commit Hash**: `131a368`
- **Timestamp (IST)**: `2026-12-24 15:32:11 IST`
- **Commit Message**: `feat(daily): add Daily Learning Card with traditional tool, fact, and short description`

### Progression Summary
Added DailyLearningCard model and 6 curated daily cards in kSeedDailyCards with deterministic dailyCardIndexForDate() rotation.
Built DailyLearningCardWidget displaying one traditional tool, its short description, a highlighted Interesting Fact callout, previous/next card browsing, and an Explore Tool button.
Integrated DailyLearningCardWidget into ExploreScreen.
Added widget tests in test/daily_learning_card_test.dart covering daily card rendering and cycling.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested daily learning cards with one traditional tool, an interesting fact, and a short description.
The committed changes implement DailyLearningCardWidget and daily rotation data on the Home screen.

---

## [5f1db41] - 2026-12-24 12:48:28 IST

- **Progression**: `879a936` --> `ccf4168` --> `5f1db41`
- **Old Commit Hash**: `879a936`
- **New Commit Hash**: `5f1db41`
- **Timestamp (IST)**: `2026-12-24 12:48:28 IST`
- **Commit Message**: `feat(quiz): add Traditional Tools Heritage Quiz with cultural insights`

### Progression Summary
Added QuizQuestion model and 6 curated cultural heritage questions in kSeedQuizQuestions covering traditional tools, materials, origins, and craft techniques.
Built QuizScreen with progress indicator, multiple-choice cards, immediate Cultural Insight explanations, Explore This Tool links, and final score/rank summary.
Added bestQuizScore and recordQuizScore() to SavedCollectionsController and wired the Heritage Quiz entry card into ExploreScreen.
Added widget tests in test/quiz_screen_test.dart covering full quiz completion.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested a quiz feature testing knowledge of traditional tools and cultural heritage.
The committed changes implement QuizScreen, cultural heritage questions, and best-score tracking.

---

## [879a936] - 2026-12-24 12:39:59 IST

- **Progression**: `0d0454f` --> `e4fb8e8` --> `879a936`
- **Old Commit Hash**: `0d0454f`
- **New Commit Hash**: `879a936`
- **Timestamp (IST)**: `2026-12-24 12:39:59 IST`
- **Commit Message**: `feat(filter): add Tool Type, Origin, Era, Material, and Usage filters to Catalog`

### Progression Summary
Added a multi-attribute Filter modal sheet in CatalogScreen with dropdown options for Tool Type, Origin, Era, Material, and Usage, plus Reset All and Apply Filters actions.
Added active filter count badge on the Filters button and dismissible InputChip summaries for Origin, Era, Material, and Usage.
Included era matching in ToolItem.matchesQuery().
Added widget tests in test/catalog_filters_test.dart covering all five filter options and material filtering.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested a category filter with options for tool type, origin, era, material, and usage.
The committed changes implement all five filter dimensions in CatalogScreen.

---

## [0d0454f] - 2026-12-24 12:37:46 IST

- **Progression**: `5491ec6` --> `1fd4292` --> `0d0454f`
- **Old Commit Hash**: `5491ec6`
- **New Commit Hash**: `0d0454f`
- **Timestamp (IST)**: `2026-12-24 12:37:46 IST`
- **Commit Message**: `feat(audio): add pronunciation support for traditional tool names and regional terms`

### Progression Summary
Added phoneticGuide and languageOrigin fields to ToolItem and populated all 12 tools in kSeedTools, plus a curated regional terminology glossary in kSeedRegionalTerms.
Created PronunciationService and interactive PronunciationButton with phonetic guides, language tags, and animated Listen playback cues.
Built GlossaryScreen (Pronunciation & Regional Terms) with live filtering and wired PronunciationButton into ToolDetailScreen and ExploreScreen.
Added widget tests in test/pronunciation_test.dart covering ToolDetailScreen playback and GlossaryScreen filtering.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested audio pronunciation support for traditional tool names and regional terminology.
The committed changes implement phonetic guides, offline pronunciation feedback, and a regional terminology glossary.

---

## [5491ec6] - 2026-12-24 12:33:08 IST

- **Progression**: `885a4a8` --> `fc729c4` --> `5491ec6`
- **Old Commit Hash**: `885a4a8`
- **New Commit Hash**: `5491ec6`
- **Timestamp (IST)**: `2026-12-24 12:33:08 IST`
- **Commit Message**: `feat(guide): add step-by-step safe and correct use guides for traditional tools`

### Progression Summary
Added ToolUsageGuide and UsageGuideStep models with step-by-step safety checklists, correct technique instructions, safety tips, common mistakes, and aftercare notes in kSeedUsageGuides.
Built UsageGuideScreen with tool-selector chips, interactive Pre-Use Safety Checklist, step progress bar, Previous/Next Step controls, and clickable step overview.
Wired Safe & Correct Use Guides entry points into ExploreScreen and ToolDetailScreen.
Added widget tests in test/usage_guide_screen_test.dart covering safety checklist interaction, step progression, and tool switching.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested a step-by-step guide for using selected traditional tools safely and correctly.
The committed changes implement UsageGuideScreen and structured safety/technique guides for four traditional tools.

---

## [885a4a8] - 2026-12-24 12:29:31 IST

- **Progression**: `3aa234e` --> `70432c4` --> `885a4a8`
- **Old Commit Hash**: `3aa234e`
- **New Commit Hash**: `885a4a8`
- **Timestamp (IST)**: `2026-12-24 12:29:31 IST`
- **Commit Message**: `feat(learn): link How It Is Made & Used articles from ToolDetailScreen`

### Progression Summary
Added a "How It Is Made & Used" section to ToolDetailScreen that surfaces related educational articles from kSeedLearningMaterials.
Tapping any linked article opens LearningMaterialDetailScreen directly from the tool page.
Updated test/tool_detail_screen_test.dart to assert the "How It Is Made & Used" section renders on ToolDetailScreen.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt reiterated adding short educational articles explaining how traditional tools are made and used.
The committed changes link those articles directly into ToolDetailScreen for seamless discovery.

---

## [3aa234e] - 2026-12-24 12:27:19 IST

- **Progression**: `7916741` --> `28135fa` --> `3aa234e`
- **Old Commit Hash**: `7916741`
- **New Commit Hash**: `3aa234e`
- **Timestamp (IST)**: `2026-12-24 12:27:19 IST`
- **Commit Message**: `feat(learn): add educational articles on how traditional tools are made and used`

### Progression Summary
Extended LearningMaterial with howItIsMade, howItIsUsed, and craftsmanNote fields.
Populated all six craft categories (Woodworking, Cooking, Weaving, Metalwork, Farming, Crafting) in kSeedLearningMaterials with concise educational articles explaining tool construction and traditional technique.
Updated LearningMaterialDetailScreen to render How It Is Made, How It Is Used, and craftsman quote cards alongside Key Takeaways and related tools.
Updated test/discover_section_test.dart to assert the new article sections.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested short educational articles explaining how traditional tools are made and used.
The committed changes enrich the offline learning guides with structured fabrication and usage explanations across all six crafts.

---

## [7916741] - 2026-12-24 12:24:34 IST

- **Progression**: `03bbc4e` --> `038c576` --> `7916741`
- **Old Commit Hash**: `03bbc4e`
- **New Commit Hash**: `7916741`
- **Timestamp (IST)**: `2026-12-24 12:24:34 IST`
- **Commit Message**: `feat(timeline): add interactive historical development timeline for traditional tools`

### Progression Summary
Added ToolEvolutionTimeline and ToolTimelineMilestone models with 4-stage historical development data in kSeedTimelines (Japanese Kanna Plane, Backstrap Loom, Volcanic Stone Molcajete, Double-Chamber Forge Bellows).
Built TimelineScreen featuring tool-selector chips, an interactive Era Spotlight card with Previous/Next era controls, clickable chronological milestone nodes, and direct links to ToolDetailScreen.
Wired Interactive Historical Timeline entry points into ExploreScreen and ToolDetailScreen.
Added widget tests in test/timeline_screen_test.dart covering tool switching and era stepping.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested an interactive timeline showing the historical development of selected traditional tools.
The committed changes implement TimelineScreen and chronological milestone data wired into the app.

---

## [03bbc4e] - 2026-12-24 12:21:16 IST

- **Progression**: `d0faeba` --> `33f6a46` --> `03bbc4e`
- **Old Commit Hash**: `d0faeba`
- **New Commit Hash**: `03bbc4e`
- **Timestamp (IST)**: `2026-12-24 12:21:16 IST`
- **Commit Message**: `feat(history): add Recently Viewed section for revisiting explored tools`

### Progression Summary
Added recentlyViewedTools tracking, recordViewed(), and clearRecentlyViewed() to SavedCollectionsController (capped at 10 most recent items).
Updated ToolDetailScreen to automatically record tool visits into the recently viewed history.
Created a reusable RecentlyViewedSection horizontal carousel widget and integrated it into both ExploreScreen and SavedScreen (with a Clear action on SavedScreen).
Added widget tests in test/recently_viewed_test.dart covering view recording, display, and clearing.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested a recently viewed section for quickly revisiting previously explored tools.
The committed changes implement automatic view history tracking and the Recently Viewed UI across Explore and Saved screens.

---

## [d0faeba] - 2026-12-24 12:19:08 IST

- **Progression**: `ced6b65` --> `984b329` --> `d0faeba`
- **Old Commit Hash**: `ced6b65`
- **New Commit Hash**: `d0faeba`
- **Timestamp (IST)**: `2026-12-24 12:19:08 IST`
- **Commit Message**: `feat(saved): add bookmarked tools and personal folders collection`

### Progression Summary
Added SavedCollectionsController and SavedCollectionsScope to manage bookmarked tools and personal folders (Favorites, Craft Research, and user-created folders).
Built SavedScreen with horizontal Personal Folders cards, New Folder creation, custom folder deletion, and folder-filtered tool listings.
Added folder_picker_sheet.dart and wired bookmark and folder-organization actions into ToolCard, ToolDetailScreen, HomeShell, and TooloraApp.
Added widget tests in test/saved_collection_test.dart covering bookmarking and personal folder creation.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested a saved collection feature with bookmarks and personal folders.
The committed changes implement full bookmarking, custom folder creation, and folder-based organization.

---

## [ced6b65] - 2026-12-24 12:15:47 IST

- **Progression**: `6f67fb2` --> `d687dc0` --> `ced6b65`
- **Old Commit Hash**: `6f67fb2`
- **New Commit Hash**: `ced6b65`
- **Timestamp (IST)**: `2026-12-24 12:15:47 IST`
- **Commit Message**: `feat(discover): add Discover section with featured tools and learning materials`

### Progression Summary
Added LearningMaterial model and LearningMaterialType enum (Field Guide, Workshop Note, Heritage Essay, Care & Preservation) with offline seed data in kSeedLearningMaterials.
Built LearningMaterialDetailScreen displaying reading metadata, summary, numbered key takeaways, and clickable links to related traditional tools.
Added the Discover section header and Recommended Learning Materials carousel alongside Featured Traditional Tools in ExploreScreen.
Added widget tests in test/discover_section_test.dart covering Discover rendering and learning guide navigation.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the prompt requested a Discover section with featured traditional tools and recommended learning materials.
The committed changes implement the Discover section, offline learning guides, and reader screen.

---

## [6f67fb2] - 2026-12-24 12:11:00 IST

- **Progression**: `010bdc8` --> `0ddb3a0` --> `6f67fb2`
- **Old Commit Hash**: `010bdc8`
- **New Commit Hash**: `6f67fb2`
- **Timestamp (IST)**: `2026-12-24 12:11:00 IST`
- **Commit Message**: `feat(ui): add illustrative featured and recommended traditional tools sections`

### Progression Summary
Created ToolIllustration using a custom CustomPainter with craft-specific geometric motifs (terrace contours, hearth ripples, radial wheel, loom grid, woodgrain rings, forged facets) for light and dark themes.
Added isRecommended to ToolItem and marked featured and recommended tools in kSeedTools across diverse regions and crafts.
Added horizontal Featured Traditional Tools and Recommended for You illustrative carousels to ExploreScreen, and integrated ToolIllustration into ToolDetailScreen.
Added widget tests in test/illustrative_sections_test.dart covering both illustrative sections.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md entry, while the user requested an illustrative example section with featured traditional tools and recommended items.
The committed changes deliver custom vector illustrations and curated Featured and Recommended carousels on the Home screen.

---

## [010bdc8] - 2026-12-24 12:08:01 IST

- **Progression**: `3c18128` --> `caba9e7` --> `010bdc8`
- **Old Commit Hash**: `3c18128`
- **New Commit Hash**: `010bdc8`
- **Timestamp (IST)**: `2026-12-24 12:08:01 IST`
- **Commit Message**: `feat(detail): add detailed tool page with history, materials, uses, significance, and origin`

### Progression Summary
Added history and uses fields to ToolItem and populated authentic historical background and traditional uses for all 12 tools in kSeedTools.
Created ToolDetailScreen displaying hero metadata, Region of Origin, Historical Era, History & Lineage, Materials & Craftsmanship, Traditional Uses, Cultural Significance, and related tools in the same craft.
Wired ExploreScreen and CatalogScreen tool cards and spotlight CTA to navigate directly to ToolDetailScreen.
Added widget tests in test/tool_detail_screen_test.dart covering all detail page sections.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest log file in setup/keylogger/Windows/logs/.
No new keystrokes were appended in this session after the initial PROMPT.md entry, while the user requested detailed tool pages with history, materials, uses, cultural significance, and region of origin.
The committed changes implement ToolDetailScreen and enrich the offline dataset to match the request.

---

## [3c18128] - 2026-12-24 12:04:23 IST

- **Progression**: `5bce629` --> `ca2d3b4` --> `3c18128`
- **Old Commit Hash**: `5bce629`
- **New Commit Hash**: `3c18128`
- **Timestamp (IST)**: `2026-12-24 12:04:23 IST`
- **Commit Message**: `feat(catalog): add purpose display, quick queries, and home search shortcut`

### Progression Summary
Added a direct search-bar shortcut on ExploreScreen that opens the Catalog directory tab from the Home screen.
Updated ToolCard to display each tool's primary purpose directly in directory and browse listings.
Added one-tap quick-query suggestion chips (Kanna, Weaving, Japan, Grinding) in CatalogScreen for name, category, origin, and purpose discovery.
Wired the Home-to-Catalog navigation callback in HomeShell.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the latest keylogger session file in setup/keylogger/Windows/logs/.
No new keystrokes were appended since the initial PROMPT.md session, while the prompt requested the searchable directory by name, category, origin, or purpose.
The committed changes refine directory discoverability and surface tool purpose directly in the UI.

---

## [5bce629] - 2026-12-24 11:42:08 IST

- **Progression**: `006d286` --> `0b6ab73` --> `5bce629`
- **Old Commit Hash**: `006d286`
- **New Commit Hash**: `5bce629`
- **Timestamp (IST)**: `2026-12-24 11:42:08 IST`
- **Commit Message**: `feat(ui): add Toolora home screen and searchable catalog`

### Progression Summary
Scaffolded the Toolora Flutter project in Source-Code/ with Material 3 light and dark cultural heritage themes and a 4-tab HomeShell.
Built ExploreScreen featuring a Heritage Spotlight banner, six interactive craft categories (Farming, Cooking, Crafting, Weaving, Woodworking, Metalwork), and 12 curated traditional tools.
Added CatalogScreen with live search by name, category, origin, or purpose, plus category chips, origin dropdown, sorting, and shared tool preview sheets.
Added widget tests in test/home_screen_test.dart and test/catalog_screen_test.dart (not yet executed because flutter is not on PATH).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log remains the newest log file in this session.
It records opening PROMPT.md in Visual Studio Code and entering the initial Toolora cultural heritage app request.
No new keylogger entries were appended during the subsequent UI and catalog prompts, while the commit adds the requested Source-Code/ implementation.

---

## [006d286] - 2026-12-24 11:01:20 IST

- **Progression**: `0bc95d4` --> `006d286`
- **Old Commit Hash**: `0bc95d4`
- **New Commit Hash**: `006d286`
- **Timestamp (IST)**: `2026-12-24 11:01:20 IST`
- **Commit Message**: `docs(plan): add Toolora implementation plan`

### Progression Summary
Added IMPLEMENTATION_PLAN.md at the repository root defining the architecture for Toolora, an offline-first traditional tools explorer.
Documented the four-tab bottom navigation (Explore, Catalog, Regions, Saved), secondary detail/quiz/settings screens, and data models.
Specified the Material 3 cultural and heritage-inspired light and dark themes, lib/ folder structure, and six incremental milestones (M1–M6).
Noted the Step 1 tooling gap (flutter and adb missing from PATH) under risks before proceeding to Step 3.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__10-45-05.log covers this session in Visual Studio Code on MOBILE APP.
It records opening PROMPT.md, copying/pasting, and typing the prompt to create the Toolora app with a cultural and heritage-inspired design.
No source code files were edited yet; the session activity aligns directly with authoring IMPLEMENTATION_PLAN.md as the first step.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
