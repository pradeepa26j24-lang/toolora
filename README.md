# Toolora

**Application Name:** **Toolora** (`com.example.toolora` · v1.0.0)  
**Tagline:** *A modern, offline-first mobile application for exploring traditional tools and cultural heritage.*

---

## 1. End Users

Toolora is designed for:
- **Learners & Students:** Exploring traditional craftsmanship, historical tool evolution, and regional terminology through bite-sized daily cards, articles, and quizzes.
- **Artisans & Makers:** Studying traditional joinery, weaving, pottery, forging, farming, and hearth tools alongside step-by-step safe usage and care guides.
- **Cultural Researchers & Educators:** Comparing tools across origins, eras, and materials, and sharing curated tool collections with classes or study groups.
- **Heritage Enthusiasts:** Discovering community traditions, cultural stories, and regional craft heritage—fully accessible offline.

---

## 2. Application Features

- **Onboarding & Interest Personalization:** 3-step introduction allowing users to choose their preferred craft categories (`Farming`, `Cooking`, `Crafting`, `Weaving`, `Woodworking`, `Metalwork`).
- **Home & Discover Experience:**
  - **Tool of the Day** with recommended related articles, timelines, guides, and sibling tools.
  - **Daily Learning Cards** with one traditional tool, an interesting fact, and a short description.
  - **Featured Traditional Tools** & **Recommended for You** illustrative carousels powered by custom vector `ToolIllustration` artwork.
  - **Recently Viewed** quick-revisit strip.
- **Searchable Directory (`Catalog`) & 5-Facet Filtering:** Search by name, category, origin, era, or purpose, and filter by **Tool Type**, **Origin**, **Era**, **Material**, and **Usage**, with sorting.
- **Detailed Tool Pages & Cultural Stories:** History & lineage, materials, traditional uses, cultural significance, community traditions, and a dedicated **Cultural Stories** directory.
- **Interactive Historical Timeline:** Chronological milestone stepper tracing how iconic traditional tools evolved across eras.
- **Educational Articles & Safe Use Guides:** Short articles explaining how tools are made and used, plus interactive **Step-by-Step Safe & Correct Use Guides** with pre-use safety checklists and aftercare notes.
- **Audio Pronunciation & Regional Terms:** Phonetic guides, language origins, and playback cues for traditional tool names and regional craft terminology.
- **Side-by-Side Tool Comparison:** Compare 2–4 traditional tools across origin, era, purpose, materials, uses, and cultural significance.
- **Heritage Quiz & Learner Profile:** Multiple-choice cultural quiz with explanations, plus a **Learner Profile** tracking explored tools, articles read, quiz scores, saved tools, and favourite categories.
- **Saved Collections, Personal Folders & Sharing:** Bookmark tools, organize them into custom folders, export/copy collections as Plain Text or Markdown, and persist everything offline without internet access.
- **Accessibility & Responsive Design:** Polished app icon, splash screen, adaptive `NavigationBar` / `NavigationRail`, Material 3 **Dark Mode**, **Large Readable Text** toggle, and `48x48dp` accessible touch targets across phone, tablet, and desktop screen sizes.

---

## 3. Tech Flow

### Architecture & Stack
- **Framework:** Flutter `3.50.3` · Dart `3.14.3` (Material 3)
- **State Management:** `SavedCollectionsController` (`ChangeNotifier`) exposed via `SavedCollectionsScope` (`InheritedNotifier`)
- **Offline Persistence:** `OfflineStorageService` serializing bookmarks, personal folders, viewed history, quiz scores, learning progress, and craft interests to local JSON (`toolora_offline_collections.json`, with web memory fallback)
- **Offline Data Layer:** Curated Dart seed datasets (`kSeedTools`, `kSeedLearningMaterials`, `kSeedTimelines`, `kSeedUsageGuides`, `kSeedQuizQuestions`, `kSeedDailyCards`, `kSeedRegionalTerms`)
- **Custom Graphics:** Pure-Flutter `CustomPainter` for `TooloraAppIcon` and `ToolIllustration`

### End-to-End Flow
```text
App Launch (main.dart)
  └─► SplashScreen (TooloraAppIcon + fade reveal)
        └─► OnboardingScreen (3 slides + craft interest selection)
              └─► HomeShell (Adaptive NavigationBar / NavigationRail + Theme & Text Scale toggles)
                    ├── ExploreScreen ──► ToolOfTheDayCard / DailyLearningCard / RecentlyViewed
                    │                 ──► TimelineScreen / UsageGuideScreen / GlossaryScreen / QuizScreen / CompareScreen / CulturalStoriesScreen
                    ├── CatalogScreen ──► Live Search + 5-Facet Filter Sheet (Type, Origin, Era, Material, Usage)
                    ├── RegionsScreen ──► Filter by Cultural Region
                    ├── SavedScreen   ──► OfflineStorageService JSON Sync + Personal Folders + Share Sheet (Plain Text / Markdown)
                    └── ProfileScreen ──► Learning Progress + Quiz Scores + Saved Tools + Favourite Categories
```

---

## 4. Application Name

**Toolora** — *Living archive of traditional craft & cultural heritage.*
