# 🚀 Quick Start - Build Your APK in 5 Minutes

## Choose Your Method:

### ⭐ Method 1: GitHub Actions (Easiest - Recommended)

```bash
# Step 1: Setup Git
./setup_github.sh

# Step 2: Create GitHub repo at https://github.com/new
# Name it: linguaoff

# Step 3: Push to GitHub
git remote add origin https://github.com/YOUR_USERNAME/linguaoff.git
git push -u origin main

# Step 4: Wait 5-10 minutes, then download APK from:
# https://github.com/YOUR_USERNAME/linguaoff/actions
# Click latest workflow → Artifacts → Download APK
```

**Done!** Your APK is ready to install and test.

---

### 🐳 Method 2: Docker (Local Build)

```bash
# Step 1: Install Docker (if needed)
sudo apt install docker.io
sudo usermod -aG docker $USER
# Log out and back in

# Step 2: Build APK
./build_with_docker.sh

# Step 3: Get your APK
# Location: build/app/outputs/flutter-apk/app-release.apk
```

**Done!** Transfer APK to your phone and install.

---

### 🌐 Method 3: Codemagic (Cloud)

```bash
# Step 1: Push to GitHub (if not done)
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/YOUR_USERNAME/linguaoff.git
git push -u origin main

# Step 2: Go to https://codemagic.io
# Step 3: Sign in with GitHub
# Step 4: Add your repository
# Step 5: Click "Start new build"
# Step 6: Download APK when done
```

**Done!** Download and test your APK.

---

## 📱 Install APK on Phone

1. Transfer APK to your Android phone
2. Open file manager, tap the APK
3. Enable "Install from Unknown Sources" if prompted
4. Install and enjoy!

---

## 🎯 What's Next?

After testing:
1. Replace AdMob test IDs (see DEPLOYMENT.md)
2. Generate signed APK for Play Store
3. Create Play Store listing
4. Submit for review

---

## 📚 Need More Help?

- **Full Guide:** FINAL_DEPLOYMENT.md
- **Cloud Options:** CLOUD_BUILD.md
- **Production:** DEPLOYMENT.md

---

## ⚡ TL;DR

**Fastest way:**
```bash
./setup_github.sh
# Follow instructions, push to GitHub
# Download APK from Actions tab in 10 minutes
```

**That's it!** 🎉
