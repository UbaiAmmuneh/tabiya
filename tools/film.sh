#!/bin/bash
# Films the app on a simulator or a phone: tools/film/Film.swift taps its way through, and the picture is recorded.
#   film.sh build sim|phone      Builds the script, and signs it for the phone. Run it through guard.sh heavy.
#   film.sh run sim|phone        Runs it, or only the part named in TAKE, for example testLearn. The recording lands in app/build/film/<sim|phone>.
#   film.sh remove               Takes the script off the phone again.
# It changes what the app has saved. On a phone that somebody uses, save that first and put it back afterwards.
cd "$(dirname "$0")/film" || exit 1
APP=com.ubai.tabiya.film.xctrunner; OUT=$PWD/../../app/build/film
if [ "$2" = sim ]; then D=$(xcrun simctl list devices | grep "${SIM:-Tabiya iPhone} (" | grep -oE '[0-9A-F-]{36}' | head -1); KIND=iphonesimulator
else D=$(xcrun devicectl list devices 2>/dev/null | awk '/iPhone/ && /physical/ && !/unavailable/' | grep -oE '[0-9A-F]{8}-[0-9A-F]{16}' | head -1); KIND=iphoneos; fi
[ -n "$D" ] || { echo "no device"; exit 1; }
case "$1" in
build)
  mkdir -p "$OUT"; python3 -I puzzles.py ../../app/assets/content.db puzzles.txt || exit 1
  if [ "$2" = sim ]; then TO="platform=iOS Simulator,id=$D"; else TO="generic/platform=iOS"; fi
  xcodebuild build-for-testing -project Film.xcodeproj -scheme Film -destination "$TO" -derivedDataPath "$OUT/data" \
    $([ "$2" = sim ] || echo CODE_SIGNING_ALLOWED=NO) > "$OUT/build-$2.log" 2>&1 < /dev/null || { grep -E 'error|FAILED' "$OUT/build-$2.log" | sort -u | head; exit 1; }
  RUN=$(ls -t "$OUT"/data/Build/Products/*"$KIND"*.xctestrun | head -1)
  # A film of the whole run, which is kept although the test passes.
  python3 -I - "$RUN" <<'PY' || exit 1
import plistlib, sys
run = plistlib.load(open(sys.argv[1], 'rb'))
tests = [t for c in run['TestConfigurations'] for t in c['TestTargets']] if 'TestConfigurations' in run else [v for k, v in run.items() if not k.startswith('__')]
for t in tests: t.update(PreferredScreenCaptureFormat='screenRecording', SystemAttachmentLifetime='keepAlways', UserAttachmentLifetime='keepAlways')
plistlib.dump(run, open(sys.argv[1], 'wb')); print('READY', len(tests))
PY
  [ "$2" = sim ] || ./sign.py "$OUT/data/Build/Products/Debug-iphoneos/Film-Runner.app" "$D" ;;
run)
  rm -rf "$OUT/$2" "$OUT/$2.xcresult"; mkdir -p "$OUT/$2"
  xcodebuild test-without-building -xctestrun "$(ls -t "$OUT"/data/Build/Products/*"$KIND"*.xctestrun | head -1)" \
    -destination "id=$D" -only-testing:"Film/Film/${TAKE:-testFilm}" -resultBundlePath "$OUT/$2.xcresult" > "$OUT/run-$2.log" 2>&1 < /dev/null; RC=$?
  grep -E "^LOOK|error:|Test Case .*(passed|failed)|Testing failed|passcode|nlock" "$OUT/run-$2.log" | cut -c1-1500
  xcrun xcresulttool export attachments --path "$OUT/$2.xcresult" --output-path "$OUT/$2" >/dev/null 2>&1; ls "$OUT/$2"/*.mp4; exit $RC ;;
remove) xcrun devicectl device uninstall app --device "$D" $APP 2>&1 | grep -E "ninstalled|rror" ;;
*) echo "usage: film.sh build|run sim|phone, or film.sh remove"; exit 2 ;;
esac
