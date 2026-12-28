#!/bin/bash
# Shows that a planned reminder really appears on Android while the app is closed.
#   reminder-check.sh      Run release-check.sh android first, and this through guard.sh heavy.
# Switches reminders on like a person, closes the app, puts a reminder two minutes ahead into its plan,
# tells the receiver that the phone has restarted, and waits for the notification.
cd "$(dirname "$0")/../app" || exit 1
trap : TERM INT
. ../tools/emulator.sh
APK=${1:-build/app/outputs/flutter-apk/app-arm64-v8a-release.apk}; APP=com.ubai.tabiya
[ -f "$APK" ] || { echo "no release build"; exit 1; }
start_emulator || exit 1
"$ADB" -s "$DEV" root >/dev/null; sleep 3; "$ADB" -s "$DEV" wait-for-device
"$ADB" -s "$DEV" install -r "$APK" >/dev/null || { echo "install failed"; stop_emulator; exit 1; }
"$ADB" -s "$DEV" shell pm clear $APP >/dev/null
mkdir -p build/shots
python3 -I -B - "$ADB" "$DEV" "$APP" <<'PY'
import datetime, re, sys, time
sys.path.insert(0, '../tools')
from android_screen import Phone
adb, dev, app = sys.argv[1:4]
phone = Phone(adb, dev)
def shell(*words): return phone.run('shell', *words).decode(errors='replace').strip()
def shown(): return re.findall(r'android\.title=String \((.*?)\)', shell('dumpsys', 'notification', '--noredact'))

phone.run('shell', 'am', 'start', '-W', '-n', f'{app}/.MainActivity')
phone.skip_first_run(); phone.tap('^Settings$'); phone.tap('^Reminders'); phone.tap('^Remind me'); phone.tap('^Allow$')
time.sleep(1); phone.picture('build/shots/reminders-on.png')
shell('input', 'keyevent', 'HOME'); time.sleep(2); shell('am', 'kill', app); time.sleep(1)
if shell('pidof', app): sys.exit('FAIL: the app is still running')
print('APP closed', flush=True)

now = datetime.datetime.strptime(shell('date', '+%Y-%m-%dT%H:%M'), '%Y-%m-%dT%H:%M')
at = now + datetime.timedelta(minutes=2)
plan = '[{"at":[%d,%d,%d,%d,%d],"title":"Check of the reminder","text":"It came."}]' % (
    at.year, at.month, at.day, at.hour, at.minute)
folder = f'/data/data/{app}/shared_prefs'
xml = "<?xml version='1.0' encoding='utf-8' standalone='yes' ?><map><string name=\"plan\">%s</string></map>" % (
    plan.replace('"', '&quot;'))
owner = shell('stat', '-c', '%u:%g', f'/data/data/{app}')
open('build/reminders.xml', 'w').write(xml)
shell('mkdir', '-p', folder)
phone.run('push', 'build/reminders.xml', f'{folder}/reminders.xml')
shell('chown', '-R', owner, folder); shell('restorecon', '-R', folder)
print(shell('am', 'broadcast', '-a', 'android.intent.action.BOOT_COMPLETED', '-n', f'{app}/.ReminderReceiver').splitlines()[-1], flush=True)
time.sleep(1); shell('am', 'kill', app)
print(f'PLANNED for {at:%H:%M}', flush=True)
end = time.monotonic() + 330
while 'Check of the reminder' not in shown():
    if time.monotonic() > end: sys.exit(f'FAIL: no reminder. Shown: {shown()}')
    time.sleep(5)
print('REMINDER shown at', shell('date', '+%H:%M:%S'), flush=True)
shell('cmd', 'statusbar', 'expand-notifications'); time.sleep(2); phone.picture('build/shots/reminder.png')
phone.tap('Check of the reminder'); phone.wait_for('Today')
print('REMINDER opens the app', flush=True)
PY
RC=$?; stop_emulator; [ $RC = 0 ] && echo "REMINDER CHECK PASSED"; exit $RC
