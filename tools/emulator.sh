# Sourced by scripts that need the "tabiya_api36" emulator. Every wait has an end: these scripts may
# hold the machine-wide lock.
SDK="${ANDROID_HOME:-$HOME/Library/Android/sdk}"; PORT=5580; DEV="emulator-$PORT"
ADB="$SDK/platform-tools/adb"
listed() { "$ADB" devices | grep -q "^$DEV"; }
booted() { [ "$("$ADB" -s "$DEV" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = 1 ]; }
wait_until_gone() { for _ in $(seq 1 60); do listed || return 0; sleep 1; done; return 1; }
# Everything is tested in airplane mode, because the app must never need a network.
go_offline() {
  "$ADB" -s "$DEV" shell cmd connectivity airplane-mode enable; sleep 2
  if "$ADB" -s "$DEV" shell ping -c 1 -W 2 8.8.8.8 >/dev/null 2>&1; then echo "NETWORK: still on"; return 1; fi
  echo "NETWORK: off (airplane mode $("$ADB" -s "$DEV" shell settings get global airplane_mode_on | tr -d '\r'))"
}
start_emulator() {
  booted && { go_offline; return; }
  # An emulator that is listed but not booted is one still shutting down.
  wait_until_gone || { echo "an old emulator on port $PORT does not go away"; return 1; }
  "$SDK/emulator/emulator" -avd tabiya_api36 -port $PORT -no-window -no-audio -no-boot-anim \
    -no-snapshot -memory 2048 -cores 4 >/dev/null 2>&1 &
  for _ in $(seq 1 90); do booted && { go_offline; return; }; sleep 2; done
  echo "the emulator did not start in 3 minutes"; "$ADB" -s "$DEV" emu kill >/dev/null 2>&1; return 1
}
# Shuts it down to free memory, unless KEEP_SIM is set.
stop_emulator() {
  [ -n "$KEEP_SIM" ] || { "$ADB" -s "$DEV" emu kill >/dev/null 2>&1; wait_until_gone; sleep 3; }
}
