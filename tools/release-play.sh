#!/bin/bash
# Plays the release app on the Android emulator like a person: taps on the screen, no test code in it.
#   release-play.sh      Run release-check.sh android first, and this through guard.sh heavy.
# The other device tests run a debug build. Only this one shows that the engines, their networks and
# the content survive the release build.
cd "$(dirname "$0")/../app" || exit 1
trap : TERM INT
. ../tools/emulator.sh
APK=${1:-build/app/outputs/flutter-apk/app-arm64-v8a-release.apk}; APP=com.ubai.tabiya
[ -f "$APK" ] || { echo "no release build"; exit 1; }
start_emulator || exit 1
"$ADB" -s "$DEV" install -r "$APK" >/dev/null || { echo "install failed"; stop_emulator; exit 1; }
"$ADB" -s "$DEV" shell pm clear $APP >/dev/null
mkdir -p build/shots
python3 -I -B - "$ADB" "$DEV" "$APP" <<'PY'
import re, sys, time
sys.path.insert(0, '../tools')
from android_screen import Phone
adb, dev, app = sys.argv[1:4]
phone = Phone(adb, dev)
run, screen, wait_for, tap, touch = phone.run, phone.screen, phone.wait_for, phone.tap, phone.touch
def move(uci):
    _, (a, b, c, d) = wait_for('^Chess board')
    size = (c - a) / 8
    for square in (uci[:2], uci[2:4]):
        touch(a + (ord(square[0]) - 97 + 0.5) * size, b + (8 - int(square[1]) + 0.5) * size); time.sleep(0.4)
def picture(name): phone.picture(f'build/shots/release-{name}.png')
def answer(level):
    text, _ = wait_for(r'(Black|White) played'); print(f'ANSWER {level}: {text!r}', flush=True)
    return text

run('shell', 'am', 'start', '-W', '-n', f'{app}/.MainActivity')
phone.skip_first_run(); tap('^Play')
tap('^White'); tap('^Start the game')
wait_for('Your move'); move('e2e4')
# The bishop is lost for nothing on a6, unless Black has put a knight there.
for _ in range(6):
    if 'Na6' not in answer('level 3, Maia'): break
    tap('^Take back'); time.sleep(1); move('e2e4')
else: sys.exit('FAIL: Black always plays Na6')
move('f1a6'); time.sleep(4)
text, _ = wait_for('is a mistake here|Black played'); print(f'COACH: {text!r}', flush=True); picture('coach')
if 'mistake' not in text: sys.exit('FAIL: the coach said nothing about a lost bishop')
tap('^Take it back'); tap('^Hint'); wait_for('Look at'); print('HINT given', flush=True)
tap('^Close')
# A level that Stockfish plays. The line of levels scrolls sideways.
_, (a, b, c, d) = wait_for('^Level 5$')
for _ in range(6):
    if any(re.search('^Level 12$', t) for t, _ in screen()): break
    run('shell', 'input', 'swipe', '900', str((b + d) // 2), '300', str((b + d) // 2), '400'); time.sleep(1)
tap('^Level 12$'); wait_for(r'^Level 12\n'); tap('^Start the game')
wait_for('Your move'); move('d2d4'); answer('level 12, Stockfish'); picture('level-12')
PY
RC=$?; stop_emulator; [ $RC = 0 ] && echo "RELEASE PLAY PASSED"; exit $RC
