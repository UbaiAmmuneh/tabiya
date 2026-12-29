#!/bin/bash
# Measures the connected iPhone with a separate app, "Tabiya test", and prints what it found.
#   phone-probe.sh build              Builds and installs it. Run this one through guard.sh heavy.
#   phone-probe.sh run <plan> <max s> For example: run speed 120, run load:2:600 660, or run app:60 120
#   phone-probe.sh remove             Takes it off the phone again.
# The real app on the phone is never touched.
cd "$(dirname "$0")/../app" || exit 1
APP=com.ubai.tabiya.test
D=$(xcrun devicectl list devices 2>/dev/null | awk '/iPhone/ && /physical/ && /connected/' | grep -oE '[0-9A-F]{8}-[0-9A-F]{16}' | head -1)
[ -n "$D" ] || { echo "no iPhone is connected"; exit 1; }
OUT=build/probe; mkdir -p $OUT
fetch() { xcrun devicectl device copy from --device "$D" --domain-type appDataContainer --domain-identifier $APP \
  --source Documents/probe.jsonl --destination $OUT/probe.jsonl >/dev/null 2>&1; }
case "$1" in
build)
  FLUTTER_XCODE_PRODUCT_BUNDLE_IDENTIFIER=$APP FLUTTER_XCODE_TABIYA_NAME="Tabiya test" \
    ../../flutter-3.50.4/bin/flutter build ios --release --no-codesign -t tool/phone_probe.dart || exit 1
  ../tools/sign-iphone.sh build/ios/iphoneos/Runner.app "$D" || exit 1
  ID=$(plutil -extract CFBundleIdentifier raw build/ios/iphoneos/Runner.app/Info.plist)
  [ "$ID" = $APP ] || { echo "wrong app id $ID, not installed"; exit 1; }
  xcrun devicectl device install app --device "$D" build/ios/iphoneos/Runner.app 2>&1 | grep -E "bundleID|rror" ;;
run)
  rm -f $OUT/probe.jsonl
  echo "$2" > $OUT/plan.txt; : > $OUT/probe.jsonl
  for f in plan.txt probe.jsonl; do
    xcrun devicectl device copy to --device "$D" --domain-type appDataContainer --domain-identifier $APP \
      --source $OUT/$f --destination Documents/$f >/dev/null 2>&1 || { echo "cannot copy $f"; exit 1; }
  done
  xcrun devicectl device process launch --device "$D" --terminate-existing $APP 2>&1 | grep -E "Launched|rror|locked" || exit 1
  END=$((SECONDS + ${3:-120})); sleep 5
  while [ $SECONDS -lt $END ]; do fetch; grep -q '"done"\|"error"' $OUT/probe.jsonl 2>/dev/null && break; sleep 5; done
  grep -q '"done"' $OUT/probe.jsonl || echo "NOT FINISHED in time"
  cat $OUT/probe.jsonl ;;
remove) xcrun devicectl device uninstall app --device "$D" $APP 2>&1 | grep -E "ninstalled|rror" ;;
*) echo "usage: phone-probe.sh build|run <plan> <max seconds>|remove"; exit 2 ;;
esac
