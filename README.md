# Nipun Bharat News (Flutter)

A complete Flutter news application using clean architecture-inspired layering, modern UI, and WordPress API integration.

## Features Implemented

- Splash screen (2 seconds)
- 4 onboarding screens
- Home tab:
  - Breaking news ticker
  - YouTube live player (auto-play)
  - Horizontal categories
  - Trending section
  - API news feed with infinite scrolling
  - Pull to refresh
  - AdMob banner placement in feed
- News details:
  - Full HTML rendering
  - Share
  - Bookmark
  - Interstitial ad on open
- Search news
- Bookmark screen
- Bottom nav: Home, Videos, Shorts, Account
- Videos + Shorts YouTube sections
- Account:
  - Email login/signup
  - Google sign-in
  - Mobile OTP placeholder hook
  - Theme mode toggle
  - Terms/Privacy placeholders
- Admin dashboard UI:
  - Post news into Firestore
  - Stream list of admin posts
- FCM permission + token bootstrap
- Offline reading mode using local cached post snapshots

---

## Project Structure

```text
lib/
  core/
    constants/
    theme/
    utils/
  data/
    local/
    models/
    repositories/
    services/
  domain/
    repositories/
    usecases/
  presentation/
    controllers/
    screens/
    widgets/
  routes/
```

---

## Step-by-Step Setup Instructions

### 1) Prerequisites
1. Install Flutter SDK (stable channel, Flutter 3.22+ recommended).
2. Install Android Studio/Xcode and set up device simulators.
3. Verify:
   ```bash
   flutter doctor
   ```

### 2) Get dependencies
```bash
flutter pub get
```

### 3) Firebase setup
1. Create a Firebase project.
2. Add Android app (`android/app/build.gradle` package name) and iOS app (`ios/Runner.xcodeproj` bundle id).
3. Download and place:
   - `google-services.json` in `android/app/`
   - `GoogleService-Info.plist` in `ios/Runner/`
4. Enable Authentication methods:
   - Email/Password
   - Phone
   - Google
5. Enable Cloud Firestore.
6. Enable Cloud Messaging.

### 4) Platform config for Firebase
- Android: ensure Google Services plugin and Firebase BOM are configured.
- iOS: run:
  ```bash
  cd ios && pod install && cd ..
  ```

### 5) AdMob setup
1. Create AdMob app IDs and ad unit IDs.
2. Replace test IDs in:
   - `lib/core/constants/app_constants.dart`
3. Add Android/iOS app ID metadata in native manifests per `google_mobile_ads` docs.

### 6) YouTube configuration
1. Replace placeholder YouTube IDs in:
   - `lib/core/constants/app_constants.dart`
2. For dynamic YouTube API data, extend `VideoController` with your API key and endpoint calls.

### 7) WordPress API source
This app already uses:
- `https://nipunbharatnews.com/wp-json/wp/v2/posts`

If your category IDs are needed for exact filtering, map labels-to-ID and pass `categories=<id>` in API query.

### 8) Run app
```bash
flutter run
```

### 9) Build release
Android:
```bash
flutter build apk --release
```

iOS:
```bash
flutter build ios --release
```

---

## Notes

- Offline mode currently caches latest loaded posts in SharedPreferences.
- Mobile OTP is scaffolded as a placeholder method; complete verification workflow in `AuthController`.
- Admin posting is wired to Firestore collection `admin_posts`.
- For production, add robust error handling, analytics, CI checks, and stricter role-based admin access.
