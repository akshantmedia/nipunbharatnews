# Nipun Bharat News (Flutter)

A complete Flutter News App built with a **Clean Architecture inspired structure** and modern UI patterns.

## Features Implemented

- Splash screen (3s) + 4 onboarding screens
- Home screen with:
  - Breaking News ticker
  - YouTube live player section (autoplay)
  - Horizontal categories
  - Trending news section
  - API feed from WordPress REST API
  - Infinite pagination + pull-to-refresh
  - Banner ads placeholders
- News details screen with:
  - Header image
  - Full HTML content renderer
  - Share action
  - Bookmark toggle
  - Interstitial ad placeholder
- Bottom navigation:
  - Home
  - Videos
  - Shorts
  - Account
- Account screen:
  - Email login/signup
  - Google Sign-In
  - User profile and logout
  - Terms & Privacy links
- Bookmarks screen (offline reading mode via local bookmarks)
- Search screen
- Admin dashboard UI scaffold
- Firebase Messaging bootstrap for push notifications
- Light and Dark theme

## Project Structure

```txt
lib/
  core/
    constants/
    theme/
    utils/
  data/
    models/
    services/
    local/
    repositories/
  domain/
  presentation/
    controllers/
    screens/
    widgets/
```

## API Source

WordPress endpoint used:

- `https://nipunbharatnews.com/wp-json/wp/v2/posts`

## Step-by-step Setup Instructions

### 1) Install Flutter & toolchain

1. Install Flutter SDK (stable channel).
2. Run `flutter doctor` and fix all issues.
3. Ensure Android Studio/Xcode is configured.

### 2) Get dependencies

```bash
flutter pub get
```

### 3) Firebase setup (Android + iOS)

1. Create a Firebase project.
2. Add Android app (`applicationId`) and iOS app (`bundleId`).
3. Download and place:
   - `google-services.json` in `android/app/`
   - `GoogleService-Info.plist` in `ios/Runner/`
4. Enable Authentication providers:
   - Email/Password
   - Phone
   - Google
5. Enable Firestore database.
6. Enable Cloud Messaging.

### 4) Configure Firebase in Flutter

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

This generates `lib/firebase_options.dart`. Then update `main.dart` to use generated options if desired.

### 5) AdMob setup

1. Create AdMob app IDs and unit IDs.
2. Replace test IDs in `lib/core/constants/app_constants.dart`.
3. Add Android/iOS app IDs to platform manifests.

### 6) YouTube setup

1. Replace live/video IDs in:
   - `lib/core/constants/app_constants.dart`
   - `lib/presentation/screens/videos/videos_screen.dart`
   - `lib/presentation/screens/shorts/shorts_screen.dart`
2. (Optional) Add YouTube Data API integration for dynamic channel feeds.

### 7) WordPress categories mapping

Update category IDs in:

- `lib/presentation/controllers/news_controller.dart`

Use real WordPress category IDs from your backend.

### 8) Run the app

```bash
flutter run
```

### 9) Build release

```bash
flutter build apk --release
flutter build ios --release
```

## Notes

- Offline mode currently serves bookmarked content when network is unavailable.
- Admin panel is a UI scaffold; connect Firestore write APIs and role checks before production use.
- For production security, apply Firebase rules and remote config.
