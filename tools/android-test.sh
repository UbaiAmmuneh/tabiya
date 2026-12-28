#!/bin/bash
# Runs integration tests on the "tabiya_api36" emulator, then shuts it down to free memory.
#   android-test.sh integration_test/engines_test.dart
cd "$(dirname "$0")/../app" || exit 1
trap : TERM INT  # When the guard stops the test, still shut the device down below.
. ../tools/emulator.sh
start_emulator || exit 1
../../flutter-3.50.4/bin/flutter test "$@" -d "$DEV" 2>&1 | ../tools/shots.sh android "$DEV" build/shots; RC=${PIPESTATUS[0]}
stop_emulator
exit $RC
