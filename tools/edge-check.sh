#!/bin/bash
# A finger that slides inwards from the edge of the board must move a piece, not go back to the last screen.
# Slides over every row of the a-file and the h-file of the release app on the Android emulator, with the
# phone's back gesture switched on, and then beside the board, where it still has to go back.
#   edge-check.sh      Run release-check.sh android first, and this through guard.sh heavy.
cd "$(dirname "$0")/../app" || exit 1
trap : TERM INT
. ../tools/emulator.sh
APK=${1:-build/app/outputs/flutter-apk/app-arm64-v8a-release.apk}; APP=com.ubai.tabiya
[ -f "$APK" ] || { echo "no release build"; exit 1; }
start_emulator || exit 1
"$ADB" -s "$DEV" install -r "$APK" >/dev/null || { echo "install failed"; stop_emulator; exit 1; }
"$ADB" -s "$DEV" shell pm clear $APP >/dev/null
"$ADB" -s "$DEV" shell cmd overlay enable-exclusive --category com.android.internal.systemui.navbar.gestural
sleep 3
mkdir -p build/shots
python3 -I -B - "$ADB" "$DEV" "$APP" <<'PY'
import re, sys, time
sys.path.insert(0, '../tools')
from android_screen import Phone
adb, dev, app = sys.argv[1:4]
phone = Phone(adb, dev)
def slide(x, y, to):
    phone.run('shell', 'input', 'swipe', str(int(x)), str(int(y)), str(int(to)), str(int(y)), '180'); time.sleep(1.2)
def on_board(): return any(re.search('^Chess board', t) for t, _ in phone.screen())

phone.run('shell', 'am', 'start', '-W', '-n', f'{app}/.MainActivity')
phone.skip_first_run(); phone.tap('^Play'); phone.tap('^White')
phone.tap('^Start the game'); phone.wait_for('Your move')
_, (left, top, right, bottom) = phone.wait_for('^Chess board')
print(f'BOARD {left},{top} to {right},{bottom}', flush=True)
size, failed = (bottom - top) / 8, []
def slide_row(row, name, x, to):
    slide(x, top + (8 - row + 0.5) * size, to)
    if on_board(): print(f'{name}: stays', flush=True); return
    print(f'{name}: WENT BACK', flush=True); failed.append(name)
    phone.picture(f'build/shots/edge-{name}.png')
    # A game with moves in it can be taken up again.
    phone.wait_for('^Start the game')
    phone.tap('Move [0-9]+$' if any(re.search('^Carry on', t) for t, _ in phone.screen()) else '^Start the game')
    phone.wait_for('^Chess board')
for row in range(8, 0, -1):
    slide_row(row, f'a{row}', left + 4, left + 3.5 * size)
    slide_row(row, f'h{row}', right - 5, right - 3.5 * size)
# A drag that is a move: the pawn from a2 to a4, along the very edge and slanting inwards first.
def drag(*points):
    down, *rest = points
    phone.run('shell', 'input', 'motionevent', 'DOWN', *map(str, map(int, down)))
    for point in rest: phone.run('shell', 'input', 'motionevent', 'MOVE', *map(str, map(int, point)))
    phone.run('shell', 'input', 'motionevent', 'UP', *map(str, map(int, rest[-1]))); time.sleep(1.5)
at = lambda column, row: (left + (column + 0.5) * size, top + (8 - row + 0.5) * size)
drag((left + 4, at(0, 2)[1]), (left + size, at(0, 2)[1]), (left + 1.5 * size, at(0, 3)[1]), at(0, 4))
if not any(re.search('^a4, white pawn', t, re.I) for t, _ in phone.screen()): failed.append('the pawn did not go to a4')
else: print('a2 to a4: played', flush=True)
slide(left + 4, bottom + 1.2 * size, left + 3.5 * size)
beside = not on_board(); print('beside the board:', 'goes back' if beside else 'STAYS', flush=True)
phone.picture('build/shots/edge-end.png')
if failed or not beside: sys.exit('FAIL: ' + (', '.join(failed) or 'the back gesture is off'))
PY
RC=$?; stop_emulator; [ $RC = 0 ] && echo "EDGE CHECK PASSED"; exit $RC
