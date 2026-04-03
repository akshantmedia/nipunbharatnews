# Nipun Bharat News (Flutter)

A complete Flutter news app with clean architecture style layers (models, services, repositories, controllers, screens, widgets), WordPress API integration, Firebase auth/messaging/firestore hooks, YouTube sections, ads, caching, offline fallback, search, bookmarks, onboarding, splash, and admin dashboard UI.

## Features Included

- WordPress posts API integration (`/posts`) with `_embed`
- Category-wise filtering (`/categories`)
- Infinite scrolling pagination
- Breaking news ticker
- Trending news section
- YouTube live player on top of Home
- Videos and Shorts tabs
- News detail with HTML rendering, share, bookmark
- Offline reading mode (cached first page fallback)
- Pull-to-refresh and search
- Light + dark theme
- Firebase auth screen shell (email, Google, OTP methods in service)
- Firebase messaging topic subscription (`news_updates`)
- Admin panel dashboard UI with Firestore post form + list
- AdMob banner and interstitial integration (test unit IDs)

---

## Project Structure

```text
lib/
  core/
    constants/
    theme/
    utils/
  models/
  services/
  repositories/
  controllers/
  screens/
  widgets/
```

---

## Step-by-step setup instructions

### 1) Install Flutter SDK
- Install Flutter stable channel.
- Verify:
  ```bash
  flutter --version
  flutter doctor
  ```

### 2) Get dependencies
```bash
flutter pub get
```

### 3) Configure Firebase (Required for Auth/FCM/Firestore)
1. Create a Firebase project.
2. Add Android and iOS apps in Firebase Console.
3. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```
4. Generate firebase config:
   ```bash
   flutterfire configure
   ```
5. Replace placeholder values in `lib/services/firebase_options.dart` if needed.
6. For Android, place `google-services.json` in `android/app/`.
7. For iOS, place `GoogleService-Info.plist` in `ios/Runner/`.

### 4) Configure Google Sign-In
- Android SHA keys + package name in Firebase.
- iOS reversed client ID in `Info.plist`.

### 5) Configure Phone OTP
- Enable Phone provider in Firebase Auth.
- Add test phone numbers in Firebase during development.

### 6) Configure Firestore rules
- Create `users` and `admin_posts` collections.
- Add secure rules for admin-write access in production.

### 7) Configure FCM
- Enable Cloud Messaging in Firebase.
- For iOS, enable Push Notifications capability.
- App subscribes to topic: `news_updates`.

### 8) Configure YouTube IDs
- Update video IDs in:
  - `lib/core/constants/app_constants.dart`
  - `lib/screens/videos/videos_screen.dart`
  - `lib/screens/videos/shorts_screen.dart`

### 9) Configure AdMob
- Replace test ad unit IDs with your real production IDs in:
  - `lib/widgets/ad_banner_widget.dart`
  - `lib/services/ads_service.dart`

### 10) Run app
```bash
flutter run
```

### 11) Build release
```bash
flutter build apk --release
flutter build ios --release
```

---

## Notes

- Offline mode currently falls back to cached API data (stored in SharedPreferences).
- Bookmarks are local-device saved.
- Terms/Privacy navigation placeholders are provided for quick wiring.
- Admin panel is UI + Firestore write/list; role-based enforcement should be done in backend rules.
