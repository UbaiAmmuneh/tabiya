import glob,hashlib,os,plistlib,re,subprocess,sys,tempfile,zipfile
ipa,archive,team=sys.argv[1:4]; bad=0
def say(ok,what):
    global bad; bad+=not ok; print('ok  ' if ok else 'FAIL',what)
run=lambda *a:subprocess.run(a,capture_output=True)
t=tempfile.mkdtemp(dir=os.path.dirname(ipa)); run('/usr/bin/ditto','-x','-k',ipa,t)
app=f'{t}/Payload/Runner.app'; old=f'{archive}/Products/Applications/Runner.app'
i=plistlib.load(open(f'{app}/Info.plist','rb'))
pubspec=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'../app/pubspec.yaml')).read()
wanted=re.search(r'^version: *([\d.]+)\+(\d+)',pubspec,re.M).groups()
say((i['CFBundleIdentifier'],i['CFBundleShortVersionString'],i['CFBundleVersion'])==('com.ubai.tabiya',*wanted),f"{i['CFBundleIdentifier']} {i['CFBundleShortVersionString']} ({i['CFBundleVersion']})")
v=run('codesign','--verify','--deep','--strict',app); say(v.returncode==0,'signature valid '+v.stderr.decode()[-150:].strip())
for p in [app]+sorted(glob.glob(f'{app}/Frameworks/*')):
    d=run('codesign','-dvv',p).stderr.decode()
    say(f'Authority=Apple Distribution: ' in d and f'TeamIdentifier={team}' in d,f'{os.path.basename(p)}: Apple Distribution, right team')
e=plistlib.loads(run('codesign','-d','--entitlements','-','--xml',app).stdout); print('     rights:',e)
say(e.get('get-task-allow') is False and e.get('application-identifier')==f'{team}.com.ubai.tabiya' and e.get('beta-reports-active') is True,'rights fit store and TestFlight')
m=plistlib.loads(run('security','cms','-D','-i',f'{app}/embedded.mobileprovision').stdout)
say('ProvisionedDevices' not in m and not m['Entitlements'].get('get-task-allow'),f"store profile, valid until {m['ExpirationDate']:%Y-%m-%d}")
with tempfile.TemporaryDirectory() as c:
    run('codesign','-d',f'--extract-certificates={c}/c',app); fp=hashlib.sha1(open(f'{c}/c0','rb').read()).hexdigest()
    say(fp in {hashlib.sha1(x).hexdigest() for x in m['DeveloperCertificates']},f'profile knows the certificate ({fp[:4].upper()})')
def files(r): return {os.path.relpath(os.path.join(d,f),r) for d,_,fs in os.walk(r) for f in fs}
skip=lambda f:'_CodeSignature' in f or f=='embedded.mobileprovision'
a,b={f for f in files(old) if not skip(f)},{f for f in files(app) if not skip(f)}
h=lambda p:hashlib.sha256(open(p,'rb').read()).digest()
diff=sorted(f for f in a&b if h(f'{old}/{f}')!=h(f'{app}/{f}'))
say(a==b,f'same {len(a)} files as the archive; missing {sorted(a-b)[:4]} added {sorted(b-a)[:4]}'); print('     changed by signing:',diff)
print(f'     size {os.path.getsize(ipa)/1e6:.1f} MB, contents: {sorted(os.listdir(t))}')
run('/bin/rm','-rf',t); print('RESULT','FAIL' if bad else 'PASS'); sys.exit(bool(bad))
