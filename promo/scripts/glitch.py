"""glitch.py <folder…>: single frames with something in them that neither neighbour has (torn or black patches). Movement is allowed for: each point is
compared with everything near it in the picture before and the one after."""
import sys,glob,subprocess,numpy as np
from concurrent.futures import ThreadPoolExecutor
W,H=270,480
def load(f): return np.frombuffer(subprocess.run(['ffmpeg','-v','error','-i',f,'-vf',f'scale={W}:{H}:flags=area','-f','rawvideo','-pix_fmt','gray','-'],capture_output=True).stdout,np.uint8).reshape(H,W).astype(np.int16)
def ext(a,r,fn):
    p=np.pad(a,r,mode='edge'); b=p
    v=fn(np.lib.stride_tricks.sliding_window_view(b,2*r+1,axis=0),axis=-1); return fn(np.lib.stride_tricks.sliding_window_view(v,2*r+1,axis=1),axis=-1)
for d in sys.argv[1:]:
    fs=sorted(glob.glob(d+'/*.png'))
    with ThreadPoolExecutor(4) as ex: A=list(ex.map(load,fs))
    lo=[ext(a,3,np.min) for a in A]; hi=[ext(a,3,np.max) for a in A]; out=[]
    for i in range(1,len(A)-1):
        calm=ext(np.abs(A[i+1]-A[i-1]),4,np.max)<20          # nothing moves around here from the frame before to the frame after
        l=np.minimum(lo[i-1],lo[i+1]); h=np.maximum(hi[i-1],hi[i+1]); dev=np.maximum(l-A[i],A[i]-h); m=calm&(dev>14); y,x=np.nonzero(m); out.append((int(m.sum()),i+1,(int(x.mean()*4),int(y.mean()*4)) if len(x) else None))
    out.sort(reverse=True); print(d,len(A),'frames; strongest (points, frame, where):',out[:6])
