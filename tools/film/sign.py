#!/usr/bin/env -S python3 -I
"""Signs the script for the phone, with a key from the login keychain only: sign.py <Film-Runner.app> <device>
Xcode would also take the locked key of another project, and fail. See tools/sign-iphone.sh."""
import glob, hashlib, os, plistlib, re, subprocess, sys, tempfile
app, device = os.path.abspath(sys.argv[1]), sys.argv[2]
run = lambda *words: subprocess.run(words, capture_output=True, text=True)
name = plistlib.load(open(f'{app}/Info.plist', 'rb'))['CFBundleIdentifier']
team = re.search(r'DEVELOPMENT_TEAM = (\w+);', open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '../../app/ios/Runner.xcodeproj/project.pbxproj')).read()).group(1)
login = os.path.expanduser('~/Library/Keychains/login.keychain-db')
mine = set(re.findall(r'\) ([0-9A-F]{40}) "Apple Development', run('security', 'find-identity', '-v', '-p', 'codesigning', login).stdout))
for path in glob.glob(os.path.expanduser('~/Library/Developer/Xcode/UserData/Provisioning Profiles/*.mobileprovision')):
    try: profile = plistlib.loads(subprocess.run(['security', 'cms', '-D', '-i', path], capture_output=True).stdout)
    except Exception: continue
    rights = profile['Entitlements']
    keys = {hashlib.sha1(c).hexdigest().upper() for c in profile['DeveloperCertificates']} & mine
    if keys and device in profile.get('ProvisionedDevices', []) and rights['application-identifier'] == f'{team}.*': break
else: sys.exit('FAIL: no profile fits this script, a key in the login keychain, and this phone')
key = sorted(keys)[0]
rights = {**rights, 'application-identifier': f'{team}.{name}', 'keychain-access-groups': [f'{team}.{name}']}
with open(path, 'rb') as source, open(f'{app}/embedded.mobileprovision', 'wb') as copy: copy.write(source.read())
with tempfile.NamedTemporaryFile(suffix='.plist') as file:
    plistlib.dump(rights, file); file.flush()
    parts = sorted(glob.glob(f'{app}/Frameworks/*')) + sorted(glob.glob(f'{app}/PlugIns/*.xctest/Frameworks/*')) + glob.glob(f'{app}/PlugIns/*.xctest')
    for part, more in [*((p, []) for p in parts), (app, ['--entitlements', file.name, '--generate-entitlement-der'])]:
        done = run('codesign', '--force', '--sign', key, '--keychain', login, '--timestamp=none', *more, part)
        if done.returncode: sys.exit(f'FAIL: {done.stderr.strip()[-200:]}')
check = run('codesign', '--verify', '--deep', '--strict', app)
print(f'SIGNED {name}' if check.returncode == 0 else f'FAIL: {check.stderr.strip()[-200:]}')
sys.exit(check.returncode)
