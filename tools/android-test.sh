#!/bin/bash
# Runs integration tests on the "tabiya_api36" emulator, then shuts it down to free memory.
#   android-test.sh integration_test/engines_test.dart
cd "$(dirname "$0")/../app" || exit 1
SDK="${ANDROID_HOME:-$HOME/Library/Android/sdk}"; PORT=5580; DEV="emulator-$PORT"
ADB="$SDK/platform-tools/adb"
listed() { "$ADB" devices | grep -q "^$DEV"; }
booted() { [ "$("$ADB" -s "$DEV" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = 1 ]; }
# Every wait has an end: this script may hold the machine-wide lock.
wait_until_gone() { for _ in $(seq 1 60); do listed || return 0; sleep 1; done; return 1; }
if ! booted; then
  # An emulator that is listed but not booted is one still shutting down.
  wait_until_gone || { echo "android-test: an old emulator on port $PORT does not go away"; exit 1; }
  "$SDK/emulator/emulator" -avd tabiya_api36 -port $PORT -no-window -no-audio -no-boot-anim \
    -no-snapshot -memory 2048 -cores 4 >/dev/null 2>&1 &
  for _ in $(seq 1 90); do booted && break; sleep 2; done
  booted || { echo "android-test: the emulator did not start in 3 minutes"; "$ADB" -s "$DEV" emu kill >/dev/null 2>&1; exit 1; }
fi
../../flutter-3.50.4/bin/flutter test "$@" -d "$DEV" 2>&1 | ../tools/shots.sh android "$DEV" build/shots; RC=${PIPESTATUS[0]}
[ -n "$KEEP_SIM" ] || { "$ADB" -s "$DEV" emu kill >/dev/null 2>&1; wait_until_gone; sleep 3; }
exit $RC
