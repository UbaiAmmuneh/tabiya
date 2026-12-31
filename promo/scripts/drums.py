"""drums.py <performance.mid> <out.wav>: a drummer's recorded performance (Groove MIDI) played by recordings of a real kit
(Virtuosity Drums, CC0), hit by hit with its own strength, through the overhead, close and room microphones."""
import sys,os,glob,re,subprocess,wave; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np,midi
R=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))+'/fetched/drums/Samples/'; SR=48000
MAP={36:('kick','kick_snoff'),38:('snare','snare_center'),40:('snare','snare_rimshot'),37:('snare','snare_crossstick'),48:('htom','htom_center'),50:('htom','htom_offcenter'),45:('ltom','ltom_center'),47:('ltom','ltom_offcenter'),43:('ltom','ltom_center'),58:('ltom','ltom_offcenter'),
     46:('hh','hh_open'),26:('hh','hh_half'),42:('hh','hh_closed'),22:('hh','hh_closed'),44:('hh','hh_pedal'),49:('crash','crash_crash'),55:('crash','crash_crash'),57:('crash','crash_sizzle'),52:('crash','crash_sizzle'),51:('ride','ride_ride'),59:('ride','ride_ride'),53:('ride','ride_bell')}
MIC={'oh':1.0,'room':.55,'kickmic':.9,'snaremic':.7}
cache={}
def load(p):
    if p not in cache: cache[p]=np.frombuffer(subprocess.run(['ffmpeg','-v','error','-i',p,'-ac','2','-ar',str(SR),'-f','f32le','-'],capture_output=True).stdout,np.float32).reshape(-1,2)
    return cache[p]
rr={}
def layers(mic,d,name):
    fs=glob.glob(f'{R}{mic}/{d}/{mic}_{name}_vl*.flac'); g={}
    for f in fs:
        v=int(re.search(r'_vl(\d+)',f)[1]); g.setdefault(v,[]).append(f)
    return {v:sorted(a) for v,a in g.items()}
L={}
def hit(buf,t,note,vel,gain=1.0,mics=MIC):
    if note not in MAP: return
    d,name=MAP[note]; k=rr[name]=rr.get(name,-1)+1
    for mic,mg in mics.items():
        key=(mic,name)
        if key not in L: L[key]=layers(mic,d,name)
        if not L[key]: continue
        n=max(L[key]); v=min(n,max(1,int(np.ceil(vel/127*n)))); v=min(L[key],key=lambda q:abs(q-v)); a=L[key][v]; s=load(a[k%len(a)])
        i=int(t*SR); 
        if i<0 or i>=len(buf): continue
        m=min(len(s),len(buf)-i); buf[i:i+m]+=s[:m]*mg*gain*(.55+.45*vel/127)
def save(p,b):
    w=wave.open(p,'wb'); w.setnchannels(2); w.setsampwidth(3); w.setframerate(SR); q=(np.clip(b,-1,1)*8388607).astype('<i4'); w.writeframes(q.reshape(-1,1).view(np.uint8).reshape(-1,4)[:,:3].tobytes()); w.close()
if __name__=='__main__':
    e=midi.read(sys.argv[1]); b=np.zeros((int((e[-1][0]+4)*SR),2),np.float32)
    for t,n,v in e: hit(b,t,n,v)
    print('peak',np.abs(b).max(),'hits',len(e)); save(sys.argv[2],b*(.7/np.abs(b).max()))
