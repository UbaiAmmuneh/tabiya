#!/bin/bash
# Runs integration tests on the "tabiya_api36" emulator, then shuts it down to free memory.
#   android-test.sh integration_test/engines_test.dart
cd "$(dirname "$0")/../app" || exit 1
SDK="${ANDROID_HOME:-$HOME/Library/Android/sdk}"; PORT=5580; DEV="emulator-$PORT"
if ! "$SDK/platform-tools/adb" devices | grep -q "^$DEV"; then
  "$SDK/emulator/emulator" -avd tabiya_api36 -port $PORT -no-window -no-audio -no-boot-anim \
    -no-snapshot -memory 2048 -cores 4 >/dev/null 2>&1 &
fi
"$SDK/platform-tools/adb" -s "$DEV" wait-for-device
for _ in $(seq 1 90); do
  [ "$("$SDK/platform-tools/adb" -s "$DEV" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = 1 ] && break
  sleep 2
done
../../flutter-3.50.4/bin/flutter test "$@" -d "$DEV" 2>&1 | ../tools/shots.sh android "$DEV" build/shots; RC=${PIPESTATUS[0]}
[ -n "$KEEP_SIM" ] || "$SDK/platform-tools/adb" -s "$DEV" emu kill >/dev/null 2>&1
exit $RC
