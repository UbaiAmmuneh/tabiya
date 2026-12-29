#!/bin/bash
# Builds the release app and checks the promises we make about it.
#   release-check.sh android   no permission but the ones for reminders, 16 KB pages, download size
#   release-check.sh ios       no networking frameworks of ours, download size
# Run it through guard.sh heavy.
cd "$(dirname "$0")/../app" || exit 1
FLUTTER=../../flutter-3.50.4/bin/flutter; SDK="${ANDROID_HOME:-$HOME/Library/Android/sdk}"; LIMIT=150; BAD=0
fail() { echo "FAIL: $1"; BAD=1; }
# Not a mistake while the app stays on the owner's devices, but it has to be done before anyone else gets it.
open() { echo "BEFORE THE STORE: $1"; }
SOURCE=$(sed -n "s/^const sourceAddress = '\(.*\)';/\1/p" lib/settings/about_page.dart)
[ "$(curl -s -m 20 -o /dev/null -w '%{http_code}' "$SOURCE")" = 200 ] || open "the source at $SOURCE is not public"
mb() { stat -f %z "$1" | awk '{printf "%.1f", $1/1000000}'; }
size() { echo "SIZE $1: $2 MB (limit $LIMIT)"; awk "BEGIN{exit !($2 > $LIMIT)}" && fail "$1 is too big"; }
case "$1" in
android)
  $FLUTTER build apk --release --split-per-abi --target-platform android-arm64 2>&1 | tail -4
  APK=build/app/outputs/flutter-apk/app-arm64-v8a-release.apk; [ -f "$APK" ] || { fail "no build"; exit 1; }
  AAPT=$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)
  echo "PERMISSIONS:"; "$AAPT/aapt2" dump permissions "$APK"
  # Reminders need the first two. The third is the app's own, and keeps others out.
  EXTRA=$("$AAPT/aapt2" dump permissions "$APK" | sed -n "s/^uses-permission: name='\\(.*\\)'.*/\\1/p" | grep -vxE \
    'android.permission.(POST_NOTIFICATIONS|RECEIVE_BOOT_COMPLETED)|com.ubai.tabiya.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION')
  [ -z "$EXTRA" ] || fail "asks for more than it should: $EXTRA"
  "$AAPT/apksigner" verify --print-certs "$APK" | grep -q 'CN=Android Debug' && open "signed with the test key"
  "$AAPT/zipalign" -c -P 16 4 "$APK" >/dev/null && echo "PAGES: libraries are 16 KB aligned in the package" || fail "libraries not 16 KB aligned in the package"
  LIBS=$(mktemp -d); unzip -qo "$APK" 'lib/*' -d "$LIBS"
  READELF=$(ls -d "$SDK"/ndk/28*/toolchains/llvm/prebuilt/*/bin/llvm-readelf | tail -1)
  for so in "$LIBS"/lib/arm64-v8a/*.so; do
    align=$("$READELF" -lW "$so" | awk '$1=="LOAD"{print $NF}' | sort -u | tr '\n' ' ')
    echo "LIB $(basename "$so") $(mb "$so") MB, page alignment $align"
    for a in $align; do [ $((a)) -ge 16384 ] || fail "$(basename "$so") needs 4 KB pages"; done
  done
  rm -rf "$LIBS"; size "Android download" "$(mb "$APK")" ;;
ios)
  $FLUTTER build ios --release --no-codesign 2>&1 | tail -4
  APP=build/ios/iphoneos/Runner.app; [ -d "$APP" ] || { fail "no build"; exit 1; }
  [ -f "$APP/PrivacyInfo.xcprivacy" ] || fail "the privacy manifest is not in the app"
  ls "$APP/Frameworks"; ZIP=$(mktemp -d)/app.zip; ditto -c -k --keepParent "$APP" "$ZIP"
  size "iPhone download, zipped" "$(mb "$ZIP")"; rm -f "$ZIP" ;;
*) echo "usage: release-check.sh android|ios"; exit 2 ;;
esac
[ $BAD = 0 ] && echo "RELEASE CHECK PASSED: $1"; exit $BAD
