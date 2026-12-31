"""steady.py <folder…>: brightness of 12x20 fields over time. A frame that jumps away from both neighbours shows up, however weak the change."""
import sys,glob,subprocess,numpy as np
from concurrent.futures import ThreadPoolExecutor
def load(f): return np.frombuffer(subprocess.run(['ffmpeg','-v','error','-i',f,'-vf','scale=108:192:flags=area','-f','rawvideo','-pix_fmt','rgb24','-'],capture_output=True).stdout,np.uint8).reshape(192,108,3).astype(np.float32)
for d in sys.argv[1:]:
    fs=sorted(glob.glob(d+'/*.png'))
    with ThreadPoolExecutor(4) as ex: A=np.stack(list(ex.map(load,fs)))
    g=A.mean((1,2,3)); G=A[:,:180].reshape(len(A),10,18,9,12,3).mean((2,4,5)).reshape(len(A),-1)
    j=lambda v:np.minimum(np.abs(v[1:-1]-v[:-2]),np.abs(v[1:-1]-v[2:]))*(np.sign(v[1:-1]-v[:-2])==np.sign(v[1:-1]-v[2:]))
    a=j(g); b=j(G).max(1); o=np.argsort(-a)[:5]; q=np.argsort(-b)[:6]
    print(d,len(A),'| whole picture jumps: '+' '.join('%d:%.2f'%(k+2,a[k]) for k in o),'(median %.3f)'%np.median(a),'| strongest field: '+' '.join('%d:%.1f'%(k+2,b[k]) for k in q),'(median %.2f)'%np.median(b))
