"""dark.py <shot…>: every frame in which something pale before and after is dark now. Lists all, with the place. Movement gives hits too, so look at them."""
import sys,glob,subprocess,numpy as np
from concurrent.futures import ThreadPoolExecutor
W,H=270,480
def load(f): return np.frombuffer(subprocess.run(['ffmpeg','-v','error','-i',f,'-vf',f'scale={W}:{H}:flags=area','-f','rawvideo','-pix_fmt','rgb24','-'],capture_output=True).stdout,np.uint8).reshape(H,W,3).astype(np.int16)
def mn(a,r):
    v=np.lib.stride_tricks.sliding_window_view(np.pad(a,r,mode='edge'),2*r+1,axis=0).min(-1); return np.lib.stride_tricks.sliding_window_view(v,2*r+1,axis=1).min(-1)
for s in sys.argv[1:]:
    fs=sorted(glob.glob(f'build/shots/{s}_100/*.png'))
    with ThreadPoolExecutor(4) as ex: A=list(ex.map(load,fs))
    G=[a[...,1] for a in A]; L=[mn(g,2) for g in G]; out=[]   # green: marble is pale (above 95), the red wall and black are low
    for i in range(1,len(A)-1):
        m=(L[i-1]>95)&(L[i+1]>95)&(G[i]<np.minimum(L[i-1],L[i+1])-22); n=int(m.sum())
        if n>25: y,x=np.nonzero(m); out.append((n,i+1,int(np.median(x)*4),int(np.median(y)*4)))
    print(s,len(A),'frames, hits (points, frame, x, y):',sorted(out,reverse=True)); open(f'build/dark_{s}.txt','w').write('\n'.join('%d %d %d %d'%o for o in sorted(out,reverse=True)))
