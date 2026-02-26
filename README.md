# LinguaOff - Offline AI Language Translator

Offline multilingual translation and dictionary Android app using Google ML Kit.

## Features
- Offline text translation (50+ languages)
- Language auto-detection
- Translation history (SQLite)
- Copy & share translations
- AdMob monetization
- Clean Architecture with Riverpod

## Setup

### Prerequisites
- Flutter SDK 3.0+
- Android Studio
- Android SDK (API 23-34)

### Installation
```bash
flutter pub get
flutter run
```

### Build APK
```bash
flutter build apk --release
```

### Build App Bundle (for Play Store)
```bash
flutter build appbundle --release
```

## Project Structure
```
lib/
├── core/              # App initialization
├── features/
│   └── translation/
│       ├── data/      # ML Kit, SQLite
│       ├── domain/    # Entities
│       └── presentation/  # UI, State
```

## AdMob Setup
Replace test ad IDs in:
- `lib/features/translation/presentation/widgets/banner_ad_widget.dart`
- `android/app/src/main/AndroidManifest.xml`

## ML Kit Models
Language models download on-demand (30-50MB each). First translation requires internet for model download.

## Tech Stack
- Flutter/Dart
- Google ML Kit (Translation, Language ID)
- SQLite (sqflite)
- Riverpod (State Management)
- Google AdMob
