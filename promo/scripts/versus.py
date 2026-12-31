"""versus.py <shot…>: the full-size pictures against small ones of the same shot made with PERSIST=0 TAG=_ref, field by field: a colour fault in either shows as a jump of the difference."""
import sys,glob,subprocess,numpy as np
from concurrent.futures import ThreadPoolExecutor
def load(f): return np.frombuffer(subprocess.run(['ffmpeg','-v','error','-i',f,'-vf','scale=108:192:flags=area','-f','rawvideo','-pix_fmt','rgb24','-'],capture_output=True).stdout,np.uint8).reshape(192,108,3).astype(np.float32)
for s in sys.argv[1:]:
    a=sorted(glob.glob(f'build/shots/{s}_100/*.png')); b=[f'build/shots/{s}_25_ref/'+x.split('/')[-1] for x in a]
    with ThreadPoolExecutor(4) as ex: A=np.stack(list(ex.map(load,a))); B=np.stack(list(ex.map(load,b)))
    D=(A-B)[:,:190,:].reshape(len(A),19,10,12,9,3).mean((2,4,5)).reshape(len(A),-1); D-=np.median(D,0); m=np.abs(D).max(1); o=np.argsort(-m)[:5]
    print(s,len(A),'frames; largest difference of a field (of 255): '+' '.join('%d:%.1f'%(k+1,m[k]) for k in o),'| median %.1f'%np.median(m),'| mean colour shift per frame: max %.2f'%np.abs(D.mean(1)).max())
