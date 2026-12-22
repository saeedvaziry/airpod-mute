#!/bin/sh
# Builds "build/AirPod Mute.app".
# Signs with an Apple Development certificate if there is one, so macOS keeps the
# microphone permission between builds. Set SIGN_IDENTITY to choose another.
set -e
cd "$(dirname "$0")"
swift build -c release
APP="build/AirPod Mute.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS"
cp .build/release/AirPodMute "$APP/Contents/MacOS/AirPodMute"
cp Info.plist "$APP/Contents/Info.plist"
FOUND=$(security find-identity -v -p codesigning | awk '/Apple Development/ {print $2; exit}')
codesign --force --sign "${SIGN_IDENTITY:-${FOUND:--}}" "$APP"
echo "Built $APP"
