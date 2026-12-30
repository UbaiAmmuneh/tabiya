#!/bin/bash
# Runs integration tests on the "Tabiya iPhone" simulator, then shuts it down to free memory.
#   ios-test.sh integration_test/engines_test.dart
#   SIM='Tabiya iPad' ios-test.sh integration_test/all_test.dart
cd "$(dirname "$0")/../app" || exit 1
trap : TERM INT  # When the guard stops the test, still shut the device down below.
SIM=${SIM:-Tabiya iPhone}
U=$(xcrun simctl list devices | grep "$SIM (" | grep -oE '[0-9A-F-]{36}' | head -1)
# Without a device id flutter would pick one itself, perhaps a real phone, and empty the app on it.
[ -n "$U" ] || { echo "there is no simulator called $SIM"; exit 1; }
xcrun simctl boot "$U" 2>/dev/null; xcrun simctl bootstatus "$U" >/dev/null
../../flutter-3.50.4/bin/flutter test "$@" -d "$U" 2>&1 | ../tools/shots.sh "$([ "$SIM" = 'Tabiya iPad' ] && echo ipad || echo ios)" "$U" build/shots; RC=${PIPESTATUS[0]}
[ -n "$KEEP_SIM" ] || xcrun simctl shutdown "$U"
exit $RC
