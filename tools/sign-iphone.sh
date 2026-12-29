#!/bin/bash
# Signs the app that `flutter build ios --release --no-codesign` made, for the connected iPhone.
#   sign-iphone.sh <Runner.app> <device>
# Xcode takes any key of the team it finds, also one in a locked keychain of another project, and then fails with
# `errSecInternalComponent`. This takes only a key from the login keychain, and a profile that knows key and phone.
exec python3 -I - "$1" "$2" <<'PY'
import glob, hashlib, os, plistlib, re, subprocess, sys, tempfile
app, device = os.path.abspath(sys.argv[1]), sys.argv[2]
run = lambda *words: subprocess.run(words, capture_output=True, text=True)
info = plistlib.load(open(f'{app}/Info.plist', 'rb'))
name = info['CFBundleIdentifier']
project = open(os.path.join(app, '../../../../ios/Runner.xcodeproj/project.pbxproj')).read()
team = re.search(r'DEVELOPMENT_TEAM = (\w+);', project).group(1)
login = os.path.expanduser('~/Library/Keychains/login.keychain-db')
mine = set(re.findall(r'\) ([0-9A-F]{40}) "Apple Development', run('security', 'find-identity', '-v', '-p', 'codesigning', login).stdout))
for path in glob.glob(os.path.expanduser('~/Library/Developer/Xcode/UserData/Provisioning Profiles/*.mobileprovision')):
    try: profile = plistlib.loads(subprocess.run(['security', 'cms', '-D', '-i', path], capture_output=True).stdout)
    except Exception: continue
    rights = profile['Entitlements']
    keys = {hashlib.sha1(c).hexdigest().upper() for c in profile['DeveloperCertificates']} & mine
    if keys and device in profile.get('ProvisionedDevices', []) and rights['application-identifier'] in (f'{team}.*', f'{team}.{name}'): break
else: sys.exit('FAIL: no profile fits this app, a key in the login keychain, and this phone')
key = sorted(keys)[0]
rights = {**rights, 'application-identifier': f'{team}.{name}', 'keychain-access-groups': [f'{team}.{name}']}
with open(path, 'rb') as source, open(f'{app}/embedded.mobileprovision', 'wb') as copy: copy.write(source.read())
with tempfile.NamedTemporaryFile(suffix='.plist') as file:
    plistlib.dump(rights, file); file.flush()
    parts = sorted(glob.glob(f'{app}/Frameworks/*'))
    for part, more in [*((p, []) for p in parts), (app, ['--entitlements', file.name, '--generate-entitlement-der'])]:
        done = run('codesign', '--force', '--sign', key, '--keychain', login, '--timestamp=none', *more, part)
        if done.returncode: sys.exit(f'FAIL: {done.stderr.strip()[-200:]}')
check = run('codesign', '--verify', '--deep', '--strict', app)
print(f'SIGNED {name}' if check.returncode == 0 else f'FAIL: {check.stderr.strip()[-200:]}')
sys.exit(check.returncode)
PY
