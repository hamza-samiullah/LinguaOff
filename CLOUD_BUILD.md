# Cloud Build & Deployment Guide

## ✅ Recommended: GitHub Actions (FREE)

### Setup Steps:

1. **Create GitHub Repository**
   ```bash
   cd /home/hsking/Documents/LinguaOff
   git init
   git add .
   git commit -m "Initial commit - LinguaOff app"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/linguaoff.git
   git push -u origin main
   ```

2. **Automatic Build**
   - GitHub Actions will automatically build APK on every push
   - Workflow file: `.github/workflows/build-apk.yml`
   - Download APK from Actions tab → Latest workflow run → Artifacts

3. **Manual Trigger**
   - Go to: `https://github.com/YOUR_USERNAME/linguaoff/actions`
   - Select "Build APK" workflow
   - Click "Run workflow" button

---

## Option 2: Codemagic (FREE for 500 build minutes/month)

### Setup:
1. Go to https://codemagic.io
2. Sign in with GitHub
3. Add your repository
4. Use this `codemagic.yaml`:

```yaml
workflows:
  android-workflow:
    name: Android Workflow
    max_build_duration: 60
    environment:
      flutter: stable
      xcode: latest
      cocoapods: default
    scripts:
      - name: Get Flutter packages
        script: flutter pub get
      - name: Build APK
        script: flutter build apk --release
    artifacts:
      - build/app/outputs/flutter-apk/*.apk
```

---

## Option 3: Firebase App Distribution (FREE)

### Setup:
1. **Install Firebase CLI**
   ```bash
   npm install -g firebase-tools
   firebase login
   ```

2. **Initialize Firebase in project**
   ```bash
   cd /home/hsking/Documents/LinguaOff
   firebase init hosting
   ```

3. **Add Firebase App Distribution**
   - Go to Firebase Console: https://console.firebase.google.com
   - Select your project (or create new)
   - Go to App Distribution
   - Register Android app

4. **Build & Deploy**
   ```bash
   flutter build apk --release
   firebase appdistribution:distribute build/app/outputs/flutter-apk/app-release.apk \
     --app YOUR_FIREBASE_APP_ID \
     --groups testers
   ```

---

## Option 4: Bitrise (FREE tier available)

### Setup:
1. Go to https://bitrise.io
2. Connect GitHub repository
3. Select Flutter project
4. Auto-configuration will detect Flutter
5. Build triggers automatically

---

## Option 5: AppCenter (Microsoft - FREE)

### Setup:
1. Go to https://appcenter.ms
2. Create new app (Android)
3. Connect repository
4. Configure build:
   - Build variant: release
   - Build command: `flutter build apk --release`
5. Distribute to testers

---

## 🚀 Quick Start: GitHub Actions (Recommended)

Since you already have the workflow file, just:

```bash
# Initialize git if not already done
cd /home/hsking/Documents/LinguaOff
git init

# Add all files
git add .

# Commit
git commit -m "LinguaOff - Offline AI Translator"

# Create GitHub repo and push
# (Create repo at github.com first)
git remote add origin https://github.com/YOUR_USERNAME/linguaoff.git
git branch -M main
git push -u origin main
```

**Result**: APK will be built automatically in ~5-10 minutes!

---

## 📦 Download Built APK

### From GitHub Actions:
1. Go to: `https://github.com/YOUR_USERNAME/linguaoff/actions`
2. Click on latest successful workflow run
3. Scroll to "Artifacts" section
4. Download `linguaoff-release-apk.zip`
5. Extract to get `app-release.apk`

---

## 🔧 Local Build Alternative (If cloud fails)

If you want to build locally but avoid Gradle issues:

### Use Docker:
```bash
# Pull Flutter Docker image
docker pull cirrusci/flutter:stable

# Build APK in container
docker run --rm -v $(pwd):/app -w /app cirrusci/flutter:stable \
  sh -c "flutter pub get && flutter build apk --release"

# APK will be in: build/app/outputs/flutter-apk/app-release.apk
```

---

## 📱 Testing the APK

### On Physical Device:
1. Enable "Install from Unknown Sources"
2. Transfer APK via USB or cloud
3. Install and test

### On Emulator:
```bash
# Start emulator
flutter emulators --launch <emulator_id>

# Install APK
adb install build/app/outputs/flutter-apk/app-release.apk
```

---

## 🎯 Production Deployment Checklist

Before deploying to production:

- [ ] Replace AdMob test IDs with real IDs
- [ ] Update app version in `pubspec.yaml`
- [ ] Create app icon (512x512)
- [ ] Generate signed APK with keystore
- [ ] Test on multiple devices
- [ ] Create privacy policy
- [ ] Prepare Play Store assets
- [ ] Test offline functionality
- [ ] Verify all translations work

---

## 🔐 Signed APK for Play Store

### Generate Keystore:
```bash
keytool -genkey -v -keystore ~/linguaoff-key.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias linguaoff
```

### Create key.properties:
```properties
storePassword=YOUR_PASSWORD
keyPassword=YOUR_PASSWORD
keyAlias=linguaoff
storeFile=/home/hsking/linguaoff-key.jks
```

### Update build.gradle:
Add signing config (already documented in DEPLOYMENT.md)

### Build Signed APK:
```bash
flutter build apk --release
# or for Play Store:
flutter build appbundle --release
```

---

## 📊 Build Status

| Platform | Status | Output |
|----------|--------|--------|
| GitHub Actions | ✅ Configured | APK artifact |
| Local Build | ⚠️ Gradle issues | Needs fix |
| Docker Build | ✅ Alternative | Works |
| Cloud Build | ✅ Recommended | Fastest |

---

## 🆘 Troubleshooting

### GitHub Actions fails:
- Check workflow logs in Actions tab
- Verify pubspec.yaml syntax
- Ensure all dependencies are compatible

### Build takes too long:
- Use `flutter build apk --split-per-abi` for smaller APKs
- Enable caching in CI/CD

### APK too large:
- Use `--split-per-abi` flag
- Remove unused dependencies
- Enable ProGuard/R8 shrinking

---

## 📞 Support

For build issues:
1. Check GitHub Actions logs
2. Review Flutter doctor output
3. Verify all dependencies are compatible
4. Test with `flutter build apk --debug` first

---

## 🎉 Next Steps

After successful build:
1. Test APK thoroughly
2. Gather feedback from beta testers
3. Prepare Play Store listing
4. Submit for review
5. Monitor crash reports
6. Plan feature updates
