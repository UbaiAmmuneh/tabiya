"""flicker.py <folder> [first last]: how much the picture changes from frame to frame where nothing moves (the red wall), at small and at large scale."""
import sys,glob,subprocess,numpy as np
d=sys.argv[1]; a,z=int(sys.argv[2]),int(sys.argv[3]); fs=sorted(glob.glob(d+'/*.png'))[a-1:z]
def load(f):
    r=subprocess.run(['ffmpeg','-v','error','-i',f,'-vf','scale=1080:1920:flags=area','-f','rawvideo','-pix_fmt','rgb24','-'],capture_output=True).stdout
    return np.frombuffer(r,np.uint8).reshape(1920,1080,3).astype(np.float32)
def film(p,a,z):   # frames out of a finished film
    r=subprocess.run(['ffmpeg','-v','error','-ss','%.4f'%((a-1)/30+.001),'-i',p,'-frames:v',str(z-a+1),'-f','rawvideo','-pix_fmt','rgb24','-'],capture_output=True).stdout
    return list(np.frombuffer(r,np.uint8).reshape(-1,1920,1080,3).astype(np.float32))
A=film(d,a,z) if d.endswith('.mp4') else [load(f) for f in fs]
# blocks of 60 px that are plain red in every frame
def blocks(a,n=60): return a[:1920//n*n,:1080//n*n].reshape(1920//n,n,1080//n,n,3)
M=np.stack([blocks(a).mean((1,3)) for a in A]); S=np.stack([blocks(a).std((1,3)).max(-1) for a in A])
red=((M[...,0]>150)&(M[...,1]<75)&(S<4)).all(0); print(d,'frames',len(A),'plain red blocks',int(red.sum()))
m=M[:,red]                      # frames, blocks, rgb
print(' whole wall, colour per frame: spread (max-min of the mean) R %.2f G %.2f B %.2f'%tuple(np.ptp(m.mean(1),0)))
dd=m[2:]-2*m[1:-1]+m[:-2]       # second difference: slow camera moves cancel, flicker stays
print(' patches: flicker %.3f of 255 (typical), %.3f (worst 1 %%)'%(np.abs(dd).mean()/2,np.percentile(np.abs(dd),99)/2))
B=np.stack([blocks(a,12).mean((1,3)) for a in A]); rb=np.kron(red,np.ones((5,5),bool)); b=B[:,rb]; d2=b[2:]-2*b[1:-1]+b[:-2]
print(' small patches: %.3f typical, %.3f worst 1 %%'%(np.abs(d2).mean()/2,np.percentile(np.abs(d2),99)/2))
w=((B[...,1]>105)&(B[...,0]-B[...,1]<70)&(B[...,0]<250)).all(0); b=B[:,w]; print(' pale marble patches:',int(w.sum()))
if w.sum()>20: d2=b[2:]-2*b[1:-1]+b[:-2]; print(' pale marble: %.3f typical, %.3f worst 1 %%'%(np.abs(d2).mean()/2,np.percentile(np.abs(d2),99)/2))
