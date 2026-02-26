#!/bin/bash

echo "🐳 Building LinguaOff APK using Docker"
echo "======================================"
echo ""

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed!"
    echo "Install Docker: https://docs.docker.com/get-docker/"
    exit 1
fi

echo "📥 Pulling Flutter Docker image..."
docker pull cirrusci/flutter:stable

echo ""
echo "🔨 Building APK in Docker container..."
echo "This may take 5-10 minutes..."
echo ""

docker run --rm \
    -v "$(pwd):/app" \
    -w /app \
    cirrusci/flutter:stable \
    sh -c "flutter pub get && flutter build apk --release"

if [ $? -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "✅ Build successful!"
    echo "=========================================="
    echo ""
    echo "📦 APK Location:"
    echo "   build/app/outputs/flutter-apk/app-release.apk"
    echo ""
    echo "📊 APK Size:"
    ls -lh build/app/outputs/flutter-apk/app-release.apk | awk '{print "   " $5}'
    echo ""
    echo "🎯 Next Steps:"
    echo "   1. Test APK on Android device"
    echo "   2. Share with testers"
    echo "   3. Deploy to Play Store"
    echo ""
else
    echo ""
    echo "❌ Build failed! Check the error messages above."
    exit 1
fi
