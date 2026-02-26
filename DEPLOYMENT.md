# LinguaOff - Deployment Guide

## ✅ Implementation Complete

### Features Implemented:
1. **Core Translation** - ML Kit offline translation (12 languages)
2. **Language Auto-Detection** - Automatic source language identification
3. **Translation History** - SQLite database with favorites
4. **Model Manager** - Download/delete language packs
5. **AdMob Integration** - Banner + Interstitial ads
6. **Share Functionality** - Share translations via Android share sheet
7. **Copy to Clipboard** - One-tap copy
8. **Clean UI** - Material Design 3

## 📦 Build Commands

### Debug APK (for testing)
```bash
flutter build apk --debug
```
Output: `build/app/outputs/flutter-apk/app-debug.apk`

### Release APK (for distribution)
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### App Bundle (for Play Store)
```bash
flutter build appbundle --release
```
Output: `build/app/outputs/bundle/release/app-release.aab`

## 🚀 Deployment Options

### Option 1: Direct APK Installation
1. Build release APK: `flutter build apk --release`
2. Transfer APK to Android device
3. Enable "Install from Unknown Sources"
4. Install APK

### Option 2: Google Play Console (Production)

#### Step 1: Create Signed Release
```bash
# Generate keystore (one-time)
keytool -genkey -v -keystore ~/linguaoff-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias linguaoff

# Create key.properties
cat > android/key.properties << EOF
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=linguaoff
storeFile=/home/hsking/linguaoff-key.jks
EOF
```

#### Step 2: Update build.gradle
Add before `android {` block in `android/app/build.gradle`:
```gradle
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}
```

Update `buildTypes` section:
```gradle
signingConfigs {
    release {
        keyAlias keystoreProperties['keyAlias']
        keyPassword keystoreProperties['keyPassword']
        storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
        storePassword keystoreProperties['storePassword']
    }
}
buildTypes {
    release {
        signingConfig signingConfigs.release
    }
}
```

#### Step 3: Build Signed Bundle
```bash
flutter build appbundle --release
```

#### Step 4: Upload to Play Console
1. Go to https://play.google.com/console
2. Create new app
3. Upload `build/app/outputs/bundle/release/app-release.aab`
4. Fill in store listing details
5. Submit for review

## 🔧 Pre-Production Checklist

### 1. Replace AdMob Test IDs

**Banner Ad** (`lib/features/translation/presentation/widgets/banner_ad_widget.dart`):
```dart
adUnitId: 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX', // Your real banner ID
```

**Interstitial Ad** (`lib/features/translation/presentation/widgets/interstitial_ad_manager.dart`):
```dart
adUnitId: 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX', // Your real interstitial ID
```

**AndroidManifest.xml** (`android/app/src/main/AndroidManifest.xml`):
```xml
<meta-data
    android:name="com.google.android.gms.ads.APPLICATION_ID"
    android:value="ca-app-pub-XXXXXXXXXXXXXXXX~XXXXXXXXXX"/>
```

### 2. Update App Details

**pubspec.yaml**:
```yaml
name: linguaoff
description: Offline AI Language Translator & Dictionary
version: 1.0.0+1
```

**AndroidManifest.xml**:
```xml
android:label="LinguaOff"
```

### 3. Create App Icon
- Use Android Studio → Image Asset Studio
- Or place icon at `android/app/src/main/res/mipmap-*/ic_launcher.png`

### 4. Privacy Policy (Required for Play Store)
Create and host privacy policy at a public URL. Example content:

```
LinguaOff Privacy Policy

Data Collection:
- All translations are stored locally on your device
- No translation data is sent to external servers
- AdMob collects advertising ID for ad personalization

Third-Party Services:
- Google AdMob (advertising)
- Google ML Kit (on-device translation)

Contact: your-email@example.com
```

### 5. Play Store Assets (Required)

Create these assets:
- **App Icon**: 512x512 PNG
- **Feature Graphic**: 1024x500 PNG
- **Screenshots**: Minimum 2 (phone screenshots)
- **Short Description**: Max 80 characters
- **Full Description**: Max 4000 characters

## 📱 Testing Checklist

Before release, test:
- [ ] Translation works offline (airplane mode)
- [ ] Language model download
- [ ] Translation history saves
- [ ] Favorites toggle
- [ ] Copy to clipboard
- [ ] Share functionality
- [ ] Banner ads display
- [ ] Interstitial ads show after 5 translations
- [ ] Language swap works
- [ ] Auto-detect language works

## 🔍 Current Build Status

**Package**: com.linguaoff.app
**Version**: 1.0.0+1
**Min SDK**: 23 (Android 6.0)
**Target SDK**: 34 (Android 14)
**Initial Size**: ~30MB (before language models)

## 📊 Post-Launch Monitoring

### Firebase Analytics (Already integrated)
Monitor:
- Daily Active Users (DAU)
- Translation count
- Language pairs used
- Ad impressions

### AdMob Dashboard
Track:
- Revenue per day
- eCPM rates
- Ad fill rates
- Click-through rates

### Play Console
Monitor:
- Crash reports
- ANR (App Not Responding) rate
- User reviews
- Install/uninstall rates

## 🐛 Troubleshooting

**Build fails with Gradle error:**
```bash
flutter clean
rm -rf android/.gradle
flutter pub get
flutter build apk --release
```

**AdMob ads not showing:**
- Verify test IDs during development
- Check internet connection for first ad load
- Wait 1-2 hours after creating new ad units

**Translation fails:**
- Ensure language models are downloaded
- Check internet connection for first model download
- Verify ML Kit dependencies in pubspec.yaml

## 📞 Support

For issues:
1. Check `flutter doctor` output
2. Review build logs
3. Test on physical device (not just emulator)
4. Verify all dependencies are compatible

## 🎯 Next Steps

After successful deployment:
1. Monitor crash reports
2. Gather user feedback
3. Implement Phase 2 features:
   - Flashcard system
   - Speech-to-text
   - Dictionary lookup
   - Phrasebook
4. Optimize based on analytics
