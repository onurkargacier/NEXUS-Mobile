#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
npx --yes create-expo-app@latest native-build --template blank-typescript --no-install
cd native-build
npm install
cp "$ROOT/mobile/App.tsx" App.tsx
cp "$ROOT/mobile/app.json" app.json
cp -R "$ROOT/mobile/src" .
mkdir -p assets
cp "$ROOT/mobile/assets/icon.png" assets/icon.png
npx expo install react-native-webview @react-native-async-storage/async-storage expo-speech
npx tsc --noEmit
