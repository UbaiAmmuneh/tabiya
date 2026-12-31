"""sound.py: the two soundtracks. Every sound is a recording; nothing is synthesized except the room echo."""
import sys,os,subprocess,re; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np,midi,drums
SR=48000; LEN=38.0; N=int(LEN*SR); P=os.path.dirname(os.path.dirname(os.path.abspath(__file__))); S=P+'/sounds/'; X=P+'/fetched/'; B=P+'/build/'; os.makedirs(B,exist_ok=True); rng=np.random.default_rng(7)
def rd(p,ch=1,rate=1.0,af=None):
    f=(af+',' if af else '')+(f'asetrate={int(SR*rate)},aresample={SR}' if rate!=1 else 'anull')
    return np.frombuffer(subprocess.run(['ffmpeg','-v','error','-i',p,'-ac',str(ch),'-ar',str(SR),'-af',f'aresample={SR},'+f,'-f','f32le','-'],capture_output=True,check=True).stdout,np.float32).reshape(-1,ch).copy()
C={}
def piece(src,t,ln,rate=1.0):
    """one knock out of a recording: starts at its first sound, faded out, peak 1"""
    k=(src,t,ln,rate)
    if k not in C:
        if (src,rate) not in C: C[src,rate]=rd(S+f'fs_{src}.mp3',1,rate)[:,0]
        x=C[src,rate]; a=int((t/rate-.02)*SR); s=x[max(0,a):a+int((ln+.03)/rate*SR)].copy(); pk=np.abs(s).max(); i=int(np.argmax(np.abs(s)>pk*.2)); s=s[max(0,i-40):]
        n=int(ln/rate*SR); s=s[:n]; f=min(len(s)//2,int(.03*SR)); s[-f:]*=np.linspace(1,0,f)**2; s[:30]*=np.linspace(0,1,30); C[k]=s/np.abs(s).max()
    return C[k]
dry=np.zeros((N+SR*2,2)); wet=np.zeros(N+SR*2); far=np.zeros(N+SR*2); DUCK=[]
def put(t,s,db,pan=0,room=.35,hall=0):
    g=10**(db/20); i=int(round(t*SR)); l,r=np.cos((pan+1)*np.pi/4)*1.414,np.sin((pan+1)*np.pi/4)*1.414
    dry[i:i+len(s),0]+=s*g*l; dry[i:i+len(s),1]+=s*g*r; wet[i:i+len(s)]+=s*g*room; far[i:i+len(s)]+=s*g*hall
# the materials
STONE=lambda r=1.0:piece(733927,38.44,.16,r); STONE2=lambda r=1.0:piece(733927,30.13,.14,r); STONE3=lambda r=1.0:piece(733927,24.41,.14,r)
WEIGHT=lambda r=1.0:piece(733927,4.64,.30,r); WEIGHT2=lambda r=1.0:piece(733927,4.38,.20,r)   # low, unclipped knocks of the same set
CLACK=lambda r=1.0:piece(755250,10.10,.06,r); CLACK2=lambda r=1.0:piece(755250,8.53,.13,r); CLACK3=lambda r=1.0:piece(755250,14.59,.07,r); EDGE=lambda r=1.0:piece(849792,15.47,.15,r)
def deep(t,db,rate=.62):   # weight under the big ones: a floor tom in a room, played slower
    k=('deep',rate)
    if k not in C: x=rd(X+'drums/Samples/room/ltom/room_ltom_center_vl9.flac',1,rate)[:,0]; i=int(np.argmax(np.abs(x)>np.abs(x).max()*.15)); x=x[max(0,i-60):][:int(.75*SR)]; x=x*np.linspace(1,0,len(x))**1.3; C[k]=x/np.abs(x).max()
    put(t,C[k],db,0,.1,.12)
def slam(t,db,pan=0,hall=0,r=1.0):
    put(t,STONE(r),db,pan,hall=hall); put(t,WEIGHT(.9*r),db-1,pan*.4,.2,hall*.6); put(t,CLACK(r),db-8,pan,hall=hall); put(t+.004,EDGE(.8*r),db-9,pan,hall=hall); DUCK.append((t,min(1,10**((db+4)/20))))
def set_down(t,db,pan=0,r=1.0,hall=0):
    put(t,STONE2(r),db,pan,hall=hall); put(t,WEIGHT2(1.1*r),db-6,pan*.4,.2,hall*.6); put(t,CLACK3(r),db-11,pan,hall=hall); DUCK.append((t,min(1,10**((db+2)/20))))
tap=lambda t,db,pan=0,r=1.0:(put(t,CLACK3(r),db,pan,.2),put(t,STONE3(1.25*r),db-3,pan,.2))
# the film
slam(.40,-6,.1,.55); deep(.40,-10); put(.455,CLACK2(1.1),-13,.35); put(.60,STONE3(1.35),-20,.5)
slam(3.985,-6,0,.7); deep(3.985,-9,.55); put(3.985,CLACK2(.95),-12,.1,.35,.3)
put(4.98,STONE(.42),-8,-.1,.5,.5); put(4.98,CLACK2(.45),-13,-.1,.4,.4); put(5.33,STONE2(.40),-12,.15,.5,.5); put(5.75,STONE3(.42),-20,.2,.5,.5)
slam(6.5,-7,-.1); deep(6.5,-12); put(6.43,CLACK2(1.15),-12,-.1); put(6.54,STONE3(1.3),-13,-.3); put(6.60,CLACK3(1.2),-15,-.4)
set_down(7.55,-8,0,.95)
slam(8.5,-6,0,.6,.94); deep(8.5,-9,.58)
deep(10.065,-12,.7); put(10.065,STONE(.82),-6,-.15,.4,.4); put(10.065,WEIGHT(.8),-6,0,.2,.2); put(10.065,CLACK2(.85),-12,-.15); put(10.19,STONE3(.95),-10,-.05); put(10.27,STONE2(1.1),-16,.05); put(10.50,CLACK3(.9),-24,.1); DUCK.append((10.065,.8))
for i,t in enumerate((12.5,12.77,13.0,13.27,13.5,13.77)): tap(t,-13+.5*i,(-.25,.2)[i%2],1.0+.03*i)
set_down(14.95,-10,.15); set_down(15.93,-11,.05,1.04)
for i,t in enumerate((22.0,22.5,23.0,23.267,23.5,23.767,24.0,24.267)): tap(t,-15,(-.3,.3,-.15,.15)[i%4],1+.02*(i%3))
set_down(25.0,-9,0,.86)
for i,t in enumerate((28.5,29.5,30.5)): slam(t,-8,(-.25,0,.2)[i]); put(t+.03,CLACK2(1.1+.06*i),-12,.3)
deep(32.0,-14); set_down(32.0,-5,-.05,.9,.7); put(32.0,WEIGHT(.85),-9,0,.2,.3)
slam(35.0,-11,0,.2,.9)
# the chess clock: 0 to the fall of the queen, and again in the silence before the queen is put back
clk=rd(S+'fs_475437.mp3',2,1.0,'atrim=0:12,atempo=0.988,highpass=f=450,afftdn=nr=12:nf=-55')
e=np.abs(clk).max(1); e=e/np.sort(e)[-20]; first=int(np.argmax(e>.45))
def clock(a,b,db,fi=.02,fo=.02):
    n=int((b-a)*SR); s=clk[first-200:first-200+n].copy(); s/=np.sort(np.abs(s).ravel())[-40]; s=np.clip(s,-1.2,1.2)
    s[:int(fi*SR)]*=np.linspace(0,1,int(fi*SR))[:,None]; s[-int(fo*SR):]*=np.linspace(1,0,int(fo*SR))[:,None]; i=int(a*SR); dry[i:i+n]+=s*10**(db/20); wet[i:i+n]+=s.mean(1)*10**(db/20)*.3
clock(0,3.98,-15,.01); clock(31.02,33.48,-17,.25,.05)
def conv(x,h): n=len(x)+len(h); m=1<<int(np.ceil(np.log2(n))); return np.fft.irfft(np.fft.rfft(x,m)*np.fft.rfft(h,m),m)[:len(x)]
def echo(t60,pre,lo,hi):
    n=int(t60*1.3*SR); t=np.arange(n)/SR; o=[]
    for c in range(2):
        q=rng.normal(size=n)*10**(-3*t/t60); F=np.fft.rfft(q); f=np.fft.rfftfreq(n,1/SR); F*=1/(1+(f/hi)**2)*(f**2/(f**2+lo**2)); q=np.fft.irfft(F,n); o.append(np.concatenate([np.zeros(int(pre*SR)),q/np.sqrt((q**2).sum())]))
    return o
R=echo(.38,.006,180,5200); H=echo(1.7,.022,160,3600)
sfx=dry+np.stack([conv(wet,R[c])*.55+conv(far,H[c])*.8 for c in(0,1)],1); sfx=sfx[:N]
duck=np.ones(N)
for t,k in DUCK:
    i=int(t*SR); n=int(.28*SR); a=int(.006*SR); c=1-(1-10**(-3.5/20))*k*np.concatenate([np.linspace(0,1,a),(1-np.linspace(0,1,n-a))**1.6]); j=max(0,i-a); m=min(n,N-j); duck[j:j+m]=np.minimum(duck[j:j+m],c[:m])
def fade(x,a,b,up): i,j=int(a*SR),int(b*SR); r=np.linspace(0,1,j-i); r=np.sin(r*np.pi/2); x[i:j]*=(r if up else r[::-1])[:,None]; (x[:i] if up else x[j:])[...]=0; return x
def band():
    x=rd(X+'mk_860.mp3',2); D=.032; o=np.zeros((N,2)); g=lambda t:int((D+t)*SR)
    a=int(4.0*SR); b=int(31.06*SR); s=x[g(0):g(0)+b-a].copy(); o[a:b]+=s
    o=fade(o,4.0,4.03,True); o=fade(o,31.0,31.06,False)          # stops dead for the queen
    a=int(33.5*SR); s=x[g(2*52-.5):g(2*52-.5)+N-a].copy(); r=int(.02*SR); s[:r]*=np.linspace(0,1,r)[:,None]; o[a:a+len(s)]+=s   # the real ending: last hit on 35.0
    f=int(.5*SR); o[-f:]*=np.linspace(1,0,f)[:,None]; return o
def kit():
    G=S+'groove/'; o=np.zeros((N+SR*3,2),np.float32)
    jz=midi.read(G+'22_jazz_120_beat_4-4.mid'); rk=midi.read(G+'19_rock_120_beat_4-4.mid')
    def play(ev,a,b,to,gain=1.0,skip=()):
        for t,n,v in ev:
            if a-.03<=t<b-.03 and n not in skip and to+t-a>=0: drums.hit(o,to+t-a,n,v,gain)
    play(jz,16,24,4.0,.55)                    # toms, the fill leads into 12.0
    play(rk,8,27,12.0,1.0)                    # floor tom groove; its own crash comes at 28.0
    for t,n,v in((12.0,49,112),(12.0,36,120),(18.0,57,96),(24.5,49,92)): drums.hit(o,t,n,v,.8)
    p=o[:N].copy(); p=fade(p,31.0,31.10,False); o[:]=0
    play(jz,22.5,24,33.5,1.0)
    for t,n,v in((35.0,49,118),(35.0,57,100),(35.0,36,127),(35.0,43,127)): drums.hit(o,t,n,v,.62)
    q=o[:N]; f=int(.8*SR); q[-f:]*=np.linspace(1,0,f)[:,None]; return p+q
def lufs(p):
    s=subprocess.run(['ffmpeg','-hide_banner','-nostats','-i',p,'-af','ebur128=peak=true','-f','null','-'],capture_output=True,text=True).stderr.split('Summary:')[-1]
    return [float(re.search(k+r':\s+(-?[\d.]+)',s)[1]) for k in('I','LRA','Peak')]
def master(name,music,bal,depth=1.0):
    x=music*duck[:,None]**depth*10**(bal/20)+sfx; p=B+name+'_raw.wav'; q=B+name+'.wav'; k=.5/np.abs(x).max(); drums.save(p,x*k); g=-14-lufs(p)[0]
    for _ in range(4):
        subprocess.run(['ffmpeg','-v','error','-y','-i',p,'-af',f'volume={g:.2f}dB,aresample=192000,alimiter=limit=0.86:attack=4:release=90:level=false,aresample={SR}','-c:a','pcm_s24le',q],check=True); i,l,pk=lufs(q)
        if abs(i+14)<.15: break
        g+=-14-i
    f=lambda q:np.frombuffer(subprocess.run(['ffmpeg','-v','error','-i',q,'-f','f32le','-'],capture_output=True).stdout,np.float32).reshape(-1,2); u,v=f(p)*10**(g/20),f(q)
    red=[(t,20*np.log10(np.abs(u[int(t*SR)-50:int(t*SR)+2400]).max()/np.abs(v[int(t*SR)-50:int(t*SR)+2400]).max())) for t in(.4,3.985,6.5,8.5,10.065,12.0,28.5,32.0,35.0)]; print('   limiter takes off:',' '.join('%.1f s %.1f dB'%q for q in red))
    print(f'{name}: {i} LUFS, range {l}, true peak {pk} dB, gain into the limiter {g+20*np.log10(k):.1f} dB')
if __name__=='__main__':
    flac=lambda n,o:subprocess.run(['ffmpeg','-v','error','-y','-i',B+n+'.wav','-c:a','flac','-compression_level','12',S+o+'.flac'],check=True)
    drums.save(B+'sfx.wav',sfx*.7/max(.7,np.abs(sfx).max())); flac('sfx','effects'); print('effects alone: peak %.2f'%np.abs(sfx).max())
    k=kit(); mix=[('kit',k,1.9)]
    if os.path.exists(X+'mk_860.mp3'): mix.insert(0,('band',band(),1.0))
    else: print('no fetched/mk_860.mp3: only the version with drums')
    for n,m,_ in mix: r=np.sqrt((m[int(12*SR):int(31*SR)]**2).mean()); print(n,'rms 12-31 s %.1f dB'%(20*np.log10(r)))
    rms=lambda m:20*np.log10(np.sqrt((m[int(12*SR):int(31*SR)]**2).mean()))
    for n,m,d in mix: master(n,m,-19-rms(m),d)
    flac('kit','mix-drums')
