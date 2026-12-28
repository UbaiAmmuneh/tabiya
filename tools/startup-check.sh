#!/bin/bash
# Times a cold start of the release app on the Android emulator, until the screen stops changing.
#   startup-check.sh      Run release-check.sh android first, and this through guard.sh heavy.
# The app shows its first frame before the courses are read, so that frame alone is not the answer.
cd "$(dirname "$0")/../app" || exit 1
trap : TERM INT
. ../tools/emulator.sh
APK=build/app/outputs/flutter-apk/app-arm64-v8a-release.apk; APP=com.ubai.tabiya; LIMIT=2000
[ -f "$APK" ] || { echo "no release build"; exit 1; }
start_emulator || exit 1
"$ADB" -s "$DEV" install -r "$APK" >/dev/null || { echo "install failed"; stop_emulator; exit 1; }
"$ADB" -s "$DEV" shell pm clear $APP >/dev/null
mkdir -p build/shots
python3 -I - "$ADB" "$DEV" "$APP" "$LIMIT" <<'PY'
import hashlib, re, statistics, subprocess, sys, time
adb, dev, app, limit = sys.argv[1:4] + [int(sys.argv[4])]
def run(*a): return subprocess.run([adb, '-s', dev, *a], capture_output=True, timeout=60).stdout
def screen():
    raw = run('exec-out', 'screencap')
    # Skip the header and the status bar, whose clock changes.
    return hashlib.md5(raw[len(raw) // 12:]).hexdigest()
ready, first = [], []
for i in range(6):
    run('shell', 'am', 'force-stop', app); time.sleep(3)
    start = time.monotonic()
    out = run('shell', 'am', 'start', '-W', '-n', f'{app}/.MainActivity').decode()
    seen, changed, last = None, 0, 0
    while time.monotonic() - start < 7:
        now = screen(); last = (time.monotonic() - start) * 1000
        if now != seen: seen, changed = now, last
    system = int(re.search(r'TotalTime: (\d+)', out)[1])
    print(f'start {i + 1}: first frame {system} ms, screen complete by {changed:.0f} ms', flush=True)
    if i: first.append(system); ready.append(changed)  # The first start after installing is not typical.
open('build/shots/android-release-start.png', 'wb').write(run('exec-out', 'screencap', '-p'))
middle = statistics.median(ready)
print(f'START median of 5: first frame {statistics.median(first):.0f} ms, complete by {middle:.0f} ms (limit {limit})')
sys.exit(middle > limit)
PY
RC=$?; stop_emulator; exit $RC
