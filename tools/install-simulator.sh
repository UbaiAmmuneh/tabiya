#!/bin/bash
# Builds the app and installs it on the "Tabiya iPhone" simulator, to try it by hand. Starts it once
# and takes a picture, to see that it runs by itself.
#   Run it through guard.sh heavy. Set KEEP_SIM=1 to leave the simulator open.
cd "$(dirname "$0")/../app" || exit 1
trap : TERM INT  # When the guard stops the build, still shut the device down below.
U=$(xcrun simctl list devices | grep 'Tabiya iPhone' | grep -oE '[0-9A-F-]{36}' | head -1)
xcrun simctl boot "$U" 2>/dev/null; xcrun simctl bootstatus "$U" >/dev/null
# The engines have no code for Intel, which a simulator build would otherwise include.
FLUTTER_XCODE_ARCHS=arm64 FLUTTER_XCODE_EXCLUDED_ARCHS=x86_64 \
  ../../flutter-3.50.4/bin/flutter build ios --simulator --debug; RC=$?
if [ $RC = 0 ]; then
  xcrun simctl install "$U" build/ios/iphonesimulator/Runner.app &&
    xcrun simctl launch "$U" com.ubai.tabiya >/dev/null; RC=$?
  sleep 12; mkdir -p build/shots; xcrun simctl io "$U" screenshot build/shots/ios-installed.png >/dev/null 2>&1
  [ $RC = 0 ] && echo "INSTALLED on Tabiya iPhone"
fi
[ -n "$KEEP_SIM" ] || xcrun simctl shutdown "$U"
exit $RC
