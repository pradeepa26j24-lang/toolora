# Toolora — Discover Traditional Tools

## Metadata

| Field | Value |
|---|---|
| **App Name** | Toolora |
| **Package Name** | `toolora` |
| **Version** | `1.0.0+1` |
| **Platform** | Android & Web (Flutter) |
| **Framework / SDK** | Flutter (`material_ui: ^1.14.0`), Dart SDK (`^3.14.3`) |
| **Local Persistence** | `shared_preferences: ^2.5.3` |
| **Repository** | `https://github.com/pradeepa26j24-lang/toolora.git` |
| **Release APK** | `apk/toolora-1.0.0.apk` |
| **Status** | Release Ready (`flutter analyze`: 0 issues, `flutter test`: 20/20 passed) |

---

## Overview

**Toolora** is an offline-first Flutter mobile application dedicated to documenting, preserving, and celebrating traditional Indian tools. Built with a warm Material 3 visual language inspired by natural materials—cream, beige, warm brown, and forest/sage green—Toolora brings together 22+ traditional tools across six heritage categories: **Agriculture**, **Cooking**, **Carpentry**, **Blacksmith**, **Pottery**, and **Household Tools**. Each tool entry includes royalty-free photography with loading and offline placeholder handling, descriptions, historical heritage notes, materials, primary users, traditional uses, and interesting facts.

---

## Objectives

- Preserve and present traditional Indian rural and artisan tool knowledge in an accessible, modern mobile format.
- Provide fast, offline-friendly discovery through live search by tool name or category.
- Showcase authentic tool photography with fullscreen viewing and pinch/button zoom (`InteractiveViewer`).
- Enable users to bookmark favourite tools, manage their profile and theme preferences, and retain state locally using `SharedPreferences`.
- Deliver a responsive, zero-overflow UI across compact Android phones (`320dp`), standard phones, and tablets (`600dp+`).

---

## End Users & Capabilities

| End User | Capabilities in Toolora |
|---|---|
| **Students & Educators** | Browse 6 heritage categories, read tool histories, materials, primary users, and interesting facts. |
| **Makers & Craft Enthusiasts** | Inspect tool designs in the fullscreen zoom gallery (`1.0x`–`4.0x`) and save favourites for reference. |
| **Cultural Researchers** | Search across 22+ traditional Indian tools by name or category and review regional heritage context. |
| **Everyday Users** | Sign in or register locally, toggle Light/Dark mode, edit profile details, and revisit saved tools offline. |

---

## Implemented Features

1. **Clean Modular Flutter Architecture:** Organized into `core/`, `models/`, `screens/`, `services/`, `theme/`, `utils/`, and `widgets/`.
2. **Warm Material 3 Theme:** Custom `AppColors` and `AppTheme` for Light (Cream, Beige, Brown, Forest Green) and Dark (Espresso, Warm Charcoal, Sage Green) modes with `TooloraCard` (`24px` rounded cards).
3. **Splash Screen:** Animated Toolora emblem, custom-painted traditional tool illustration, and `"Discover Traditional Tools"` tagline, routing automatically based on persisted login status.
4. **Authentication Screens:** Login screen (email, password, show/hide password toggle, validation) and Registration screen (name, email, password, confirm password with match validation).
5. **Home Dashboard:** Welcome greeting, live search bar across the full catalog, featured heritage banner, gallery shortcut, and Popular Traditional Tools grid.
6. **4-Tab Bottom Navigation (`MainShell`):** Seamless switching between **Home**, **Explore**, **Saved**, and **Profile**.
7. **6 Heritage Categories & 22+ Indian Tools:** Agriculture, Cooking, Carpentry, Blacksmith, Pottery, and Household Tools, each with authentic Indian tools, materials, users, history, and interesting facts.
8. **Royalty-Free Photography & Resilience:** `ToolIllustration` displays Wikimedia Commons photography with `CircularProgressIndicator` loading states, empty-URL guards, and vector fallback placeholders (never emojis).
9. **Tool Detail & Fullscreen Zoom Gallery:** Dedicated detail pages and a swipeable `PageView` gallery with `InteractiveViewer` pinch/button zoom (`1.0x`–`4.0x`).
10. **Favourites & Local Persistence:** Heart button (`FavoriteHeartButton`) synced across all screens via `FavoritesService`, plus `UserProfileService` persisting login details, login status, theme mode, and notifications in `SharedPreferences`.
11. **Profile & About Toolora:** User profile card with initials avatar, Edit Profile dialog, Dark Mode & Notification toggles, Logout, and an **About Toolora** heritage page.
12. **Responsive Layout:** `ResponsiveLayout` adapts grid columns (`2`/`3`/`4`), card aspect ratios, padding, and max content width (`720dp`) for compact phones through tablets.

---

## Technical Stack

- **Frontend Framework:** Flutter (`material_ui: ^1.14.0`, Dart `^3.14.3`)
- **State Management:** `ChangeNotifier` + `ListenableBuilder` (`FavoritesService`, `UserProfileService`)
- **Local Storage:** `shared_preferences: ^2.5.3`
- **Graphics & Media:** `Image.network` with `loadingBuilder` / `errorBuilder`, `CustomPainter` vector fallbacks, `InteractiveViewer`
- **Testing & Static Analysis:** `flutter_test` (20 unit & widget tests), `flutter analyze` (`flutter_lints: ^6.0.0`)
- **Version Control:** Git & GitHub with two-commit progression changelog workflow

---

## Architecture & Workflow Diagram

```mermaid
flowchart TD
    Main["main.dart: Load SharedPreferences"] --> App["TooloraApp (Material 3 Light/Dark)"]
    App --> Splash["SplashScreen"]
    Splash -->|isLoggedIn == false| Login["LoginScreen / RegisterScreen"]
    Splash -->|isLoggedIn == true| Shell["MainShell (4-Tab NavigationBar)"]
    Login --> Shell
    Shell --> Home["HomeScreen (Search, Banner, Popular Tools)"]
    Shell --> Explore["ExploreScreen (6 Categories & Filter)"]
    Shell --> Saved["SavedScreen (Favourites Collection)"]
    Shell --> Profile["ProfileScreen (Settings & Edit Profile)"]
    Home --> Detail["ToolDetailScreen (History, Uses, Facts)"]
    Explore --> Category["CategoryToolsScreen"] --> Detail
    Saved --> Detail
    Detail --> Gallery["ToolGalleryScreen (Fullscreen & Zoom)"]
    Profile --> About["AboutTooloraScreen"]
    Profile -->|Logout| Login
```

---

## Database & Storage Schemas

Toolora uses `SharedPreferences` as its offline-first key-value store alongside strongly typed Dart models (`TraditionalTool`, `ToolCategory`).

### `SharedPreferences` Keys (`UserProfileService` & `FavoritesService`)

| Key | Type | Default | Purpose |
|---|---|---|---|
| `toolora_is_logged_in` | `bool` | `false` | Tracks active login session for splash routing |
| `toolora_user_name` | `String` | `'Toolora Explorer'` | User's display name |
| `toolora_user_email` | `String` | `'explorer@toolora.app'` | User's email address |
| `toolora_user_bio` | `String` | `'Heritage Craft Enthusiast'` | User's short bio |
| `toolora_dark_mode` | `bool` | `System` | Persists Light/Dark theme selection |
| `toolora_notifications` | `bool` | `true` | Persists tool update notification preference |
| `toolora_favorite_tool_ids` | `List<String>` | `[]` | List of bookmarked `TraditionalTool.id` values |

---

## Collections & Rules Summary

- **Catalog Collections (`TraditionalToolsData`):**
  - `categories`: 6 `ToolCategory` entries (`Agriculture`, `Cooking`, `Carpentry`, `Blacksmith`, `Pottery`, `Household Tools`).
  - `tools`: 22 `TraditionalTool` entries with `id`, `name`, `category`, `region`, `description`, `primaryUse`, `materials`, `users`, `imageUrl`, `history`, `icon`, `isPopular`.
  - `interestingFacts`: 22 tool-specific heritage facts mapped by `tool.id`.
- **Application Rules:**
  - Never replace tool pictures with emojis; always render photographs or vector placeholders.
  - Validate all authentication inputs before saving session state.
  - Keep all screens responsive and overflow-free from `320dp` compact phones up to tablets.

---

## Installation & Steps

### Prerequisites
- Flutter SDK (`3.50.3` or compatible stable release)
- Dart SDK (`^3.14.3`)
- Android Studio / Android SDK (for Android APK builds) or Chrome (for Web)
- Git

### Local Setup
```bash
# 1. Clone the repository
git clone https://github.com/pradeepa26j24-lang/toolora.git
cd toolora/Source-Code

# 2. Install dependencies
flutter pub get

# 3. Run static analysis and tests
flutter analyze
flutter test

# 4. Run the app
flutter run
```

---

## Building & Installing APK

```bash
# Build the release APK from Source-Code/
cd Source-Code
flutter build apk --release
```

The release APK is generated at:
`Source-Code/build/app/outputs/flutter-apk/app-release.apk` (copied to `apk/toolora-1.0.0.apk`).

To install on a connected Android device via ADB:
```bash
adb install apk/toolora-1.0.0.apk
```

---

## Security Practices Implemented

- **Client-Side Input Validation:** Email format, minimum password length (`>= 6` characters), name length, and confirm-password matching enforced before session creation.
- **Password Masking:** Password fields default to `obscureText: true` with explicit user-controlled visibility toggles.
- **No Hardcoded Secrets or Credentials:** Zero API keys, tokens, or `android/local.properties` committed to version control.
- **Safe Local Storage:** Only non-sensitive session flags, profile metadata, preferences, and tool IDs are stored in `SharedPreferences` (passwords are never persisted in plain text).
- **Graceful Network & Offline Handling:** Image loading uses safe `https://` URLs with `errorBuilder` fallbacks to prevent crashes on untrusted or offline responses.

---

## Future Enhancements

- Cloud sync and multi-device backup for saved tools and user profiles.
- Audio pronunciations and regional language support (Tamil, Hindi, Malayalam, Bengali, etc.).
- Interactive artisan craft map showing regional tool origins across India.
- Offline image asset bundling for zero-network environments.

---

## Contributions

Contributions are welcome! To contribute:
1. Fork the repository and create a feature branch (`git checkout -b feat/your-feature`).
2. Follow the project's modular structure under `Source-Code/lib/`.
3. Ensure `flutter analyze` reports **0 issues** and `flutter test` passes all tests.
4. Submit a clear pull request describing your changes.
