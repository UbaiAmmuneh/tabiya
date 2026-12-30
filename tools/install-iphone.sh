#!/bin/bash
# Builds the release app, signs it and installs it on the connected iPhone. Keeps the data in it.
#   install-iphone.sh          Both. "build" or "install" does only that part.
# Run it through guard.sh heavy. The phone has to be connected, unlocked and in developer mode.
# Never run the device tests on that phone: they empty the app's database.
cd "$(dirname "$0")/../app" || exit 1
# A phone that is asleep, or only on the same network, is "available" until somebody talks to it.
D=$(xcrun devicectl list devices 2>/dev/null | awk '/iPhone/ && /physical/ && !/unavailable/ && /connected|available/' | grep -oE '[0-9A-F]{8}-[0-9A-F]{16}' | head -1)
[ -n "$D" ] && xcrun devicectl device info details --device "$D" --timeout 30 >/dev/null 2>&1
[ -n "$D" ] || { echo "no iPhone is connected"; exit 1; }
if [ "$1" != install ]; then ../../flutter-3.50.4/bin/flutter build ios --release --no-codesign || exit 1
  ../tools/sign-iphone.sh build/ios/iphoneos/Runner.app "$D" || exit 1
fi
[ "$1" = build ] && exit 0
# The measuring app of phone-probe.sh is built in the same place.
[ "$(plutil -extract CFBundleIdentifier raw build/ios/iphoneos/Runner.app/Info.plist)" = com.ubai.tabiya ] || { echo "not the real app"; exit 1; }
xcrun devicectl device install app --device "$D" build/ios/iphoneos/Runner.app 2>&1 | grep -E "bundleID|installed|ERROR|error|rror:" || exit 1
xcrun devicectl device info apps --device "$D" --bundle-id com.ubai.tabiya 2>/dev/null | grep -q com.ubai.tabiya || { echo "NOT INSTALLED"; exit 1; }
echo "INSTALLED on the iPhone"
