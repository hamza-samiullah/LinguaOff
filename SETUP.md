# LinguaOff - Setup Instructions

## ✅ Completed
- Flutter SDK installed at `~/flutter`
- All dependencies resolved (`flutter pub get` successful)
- Project structure complete

## 🔧 Next Steps to Run the App

### 1. Add Flutter to PATH (Permanent)
```bash
echo 'export PATH="$HOME/flutter/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

### 2. Install Android SDK (Required for Android Development)

**Option A: Install Android Studio (Recommended)**
```bash
# Download from: https://developer.android.com/studio
# Or use snap:
sudo snap install android-studio --classic
```

After installation:
1. Open Android Studio
2. Go to Settings → Appearance & Behavior → System Settings → Android SDK
3. Install Android SDK Platform 34 and SDK Build Tools
4. Accept licenses: `flutter doctor --android-licenses`

**Option B: Command Line Tools Only**
```bash
# Download command line tools from:
# https://developer.android.com/studio#command-tools

# Extract and set ANDROID_HOME
mkdir -p ~/Android/Sdk
# Extract cmdline-tools to ~/Android/Sdk/cmdline-tools/latest
export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools

# Install required packages
sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"
flutter doctor --android-licenses
```

### 3. Verify Setup
```bash
flutter doctor
```

Should show:
- ✓ Flutter
- ✓ Android toolchain
- ✓ VS Code

### 4. Run the App

**On Physical Device:**
1. Enable USB debugging on your Android phone
2. Connect via USB
3. Run: `flutter run`

**On Emulator:**
1. Create AVD in Android Studio (Tools → Device Manager)
2. Start emulator
3. Run: `flutter run`

**Build APK:**
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

## 📱 Testing Without Android SDK

You can test the code structure and logic, but you need Android SDK to:
- Run the app on device/emulator
- Build APK/AAB files
- Test ML Kit translation features

## 🚀 Quick Commands

```bash
# Check what's needed
flutter doctor

# Get dependencies
flutter pub get

# Run app
flutter run

# Build release APK
flutter build apk --release

# Build app bundle for Play Store
flutter build appbundle --release

# Clean build
flutter clean
```

## 📝 Current Status

**Working:**
- ✅ Project structure
- ✅ All Dart code
- ✅ Dependencies resolved
- ✅ Flutter SDK installed

**Needs Setup:**
- ⏳ Android SDK (for building/running)
- ⏳ Physical device or emulator (for testing)

## 🔍 Troubleshooting

**"flutter: command not found"**
```bash
export PATH="$HOME/flutter/bin:$PATH"
```

**"Unable to locate Android SDK"**
Install Android Studio or command line tools (see step 2 above)

**"No devices found"**
- Connect physical device with USB debugging enabled
- Or start an Android emulator from Android Studio
