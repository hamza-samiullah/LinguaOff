#!/bin/bash
cd /home/hsking/Documents/LinguaOff
$HOME/flutter/bin/flutter build apk --release
echo "Build complete! APK location:"
ls -lh build/app/outputs/flutter-apk/app-release.apk
