#!/bin/bash
# Passes a test's output through and takes a picture whenever a line says "SHOT name".
#   some-test | shots.sh ios UDID FOLDER      some-test | shots.sh android SERIAL FOLDER
mkdir -p "$3"
while IFS= read -r line; do
  printf '%s\n' "$line"
  case "$line" in *"SHOT "*)
    file="$3/$1-${line##*SHOT }.png"
    if [ "$1" != android ]; then xcrun simctl io "$2" screenshot "$file" >/dev/null 2>&1
    else "${ANDROID_HOME:-$HOME/Library/Android/sdk}/platform-tools/adb" -s "$2" exec-out screencap -p > "$file"; fi ;;
  esac
done
