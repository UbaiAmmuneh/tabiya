#!/bin/bash
# Signs the archive for the App Store, and uploads it when asked to.
#   guard.sh light tools/store-iphone.sh export   signs, checks, and leaves the .ipa in app/build/ios/store
#   guard.sh light tools/store-iphone.sh upload   signs and uploads to App Store Connect
# First: `flutter build ipa --release --no-codesign` in app. Xcode has to be signed in to the Apple account.
# It signs with the certificate that Apple keeps on its own servers, so no key is needed on this Mac. Xcode does that
# only when it finds no App Store key here. So the locked keychain of the project Daytide leaves the search list while
# Xcode signs. It is not opened or changed, and is back after 90 seconds at the latest. Ask the owner before each run.
case "$1" in export|upload) ;; *) echo "usage: store-iphone.sh export|upload"; exit 2 ;; esac
ROOT=$(cd "$(dirname "$0")/.." && pwd); ARCHIVE=$ROOT/app/build/ios/archive/Runner.xcarchive; OUT=$ROOT/app/build/ios/store
LOCK=${LOCK:-/tmp/daytide-heavy.lock}; LOGIN=$HOME/Library/Keychains/login.keychain-db; W=$(mktemp -d); HIDDEN=$W/hidden; MINE=$W/lock
TEAM=$(sed -nE 's/.*DEVELOPMENT_TEAM = ([A-Z0-9]+);.*/\1/p' "$ROOT/app/ios/Runner.xcodeproj/project.pbxproj" | sort -u)
[ -d "$ARCHIVE" ] || { echo "FAIL: no archive"; exit 1; }
if pgrep -x xcodebuild >/dev/null || pgrep -x codesign >/dev/null; then echo "FAIL: another build is running"; exit 3; fi
security list-keychains -d user | sed -E 's/^ *"(.*)"$/\1/' > "$W/before"
grep -qxF "$LOGIN" "$W/before" || { echo "FAIL: the search list is not as expected"; exit 1; }
back() { [ -e "$HIDDEN" ] || return 0; local a=(); while IFS= read -r l; do a+=("$l"); done < "$W/before"
  security list-keychains -d user -s "${a[@]}"; rm -f "$HIDDEN"; }
free() { [ -e "$MINE" ] && { rm -f "$MINE"; rmdir "$LOCK" 2>/dev/null; }; }
mkdir "$LOCK" 2>/dev/null || { echo "FAIL: a big job holds $LOCK"; exit 3; }
touch "$MINE"; trap 'back; free' EXIT; trap 'exit 1' INT TERM HUP
cat > "$W/options.plist" <<END
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict><key>method</key><string>app-store-connect</string><key>destination</key><string>$1</string>
<key>teamID</key><string>$TEAM</string><key>signingStyle</key><string>automatic</string><key>uploadSymbols</key><true/>
<key>manageAppVersionAndBuildNumber</key><false/></dict></plist>
END
touch "$HIDDEN"
( trap '' HUP; sleep "${HIDE_SEC:-90}"; back; free ) >/dev/null 2>&1 &
HELPER=$!
security list-keychains -d user -s "$LOGIN"
rm -rf "$OUT"; mkdir -p "$OUT"
xcodebuild -exportArchive -archivePath "$ARCHIVE" -exportPath "$OUT" -exportOptionsPlist "$W/options.plist" \
  -allowProvisioningUpdates > "$OUT.log" 2>&1 < /dev/null
RC=$?; back; free; pkill -P $HELPER 2>/dev/null; kill $HELPER 2>/dev/null
[ $RC = 0 ] || { echo "FAIL: see $OUT.log"; grep -E '^error|errSec' "$OUT.log" | sort -u | cut -c1-200 | head -5; exit $RC; }
[ "$1" = upload ] && { echo "UPLOADED"; exit 0; }
python3 -I "$ROOT/tools/check-ipa.py" "$OUT"/*.ipa "$ARCHIVE" "$TEAM"
