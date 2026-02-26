#!/bin/bash

echo "🚀 LinguaOff - GitHub Setup & Cloud Build"
echo "=========================================="
echo ""

# Check if git is initialized
if [ ! -d .git ]; then
    echo "📦 Initializing Git repository..."
    git init
    git branch -M main
else
    echo "✅ Git already initialized"
fi

# Create .gitignore if not exists
if [ ! -f .gitignore ]; then
    echo "📝 Creating .gitignore..."
    cat > .gitignore << 'EOF'
# Flutter/Dart
.dart_tool/
.flutter-plugins
.flutter-plugins-dependencies
.packages
.pub-cache/
.pub/
build/
*.lock

# Android
android/.gradle/
android/local.properties
android/app/debug/
android/app/profile/
android/app/release/
android/gradle/
android/.idea/
*.jks
key.properties

# IDE
.idea/
.vscode/
*.swp
*.swo
*~

# Misc
*.log
.DS_Store
EOF
fi

# Add all files
echo "📁 Adding files to git..."
git add .

# Check if there are changes to commit
if git diff-index --quiet HEAD --; then
    echo "⚠️  No changes to commit"
else
    echo "💾 Committing changes..."
    git commit -m "LinguaOff - Offline AI Language Translator

Features:
- Offline translation (50+ languages)
- Language auto-detection
- Translation history with SQLite
- AdMob integration
- Material Design 3 UI
- Share & copy functionality
"
fi

echo ""
echo "=========================================="
echo "📋 Next Steps:"
echo "=========================================="
echo ""
echo "1. Create a new repository on GitHub:"
echo "   https://github.com/new"
echo ""
echo "2. Run these commands (replace YOUR_USERNAME):"
echo ""
echo "   git remote add origin https://github.com/YOUR_USERNAME/linguaoff.git"
echo "   git push -u origin main"
echo ""
echo "3. GitHub Actions will automatically build your APK!"
echo ""
echo "4. Download APK from:"
echo "   https://github.com/YOUR_USERNAME/linguaoff/actions"
echo ""
echo "=========================================="
echo "✅ Setup complete!"
echo "=========================================="
