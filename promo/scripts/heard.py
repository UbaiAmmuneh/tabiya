"""is each hit where the picture has it, and does it stand out of what is around it?"""
import sys,os,subprocess,numpy as np
SR=48000; EV=dict(knight=.40,queen_hit=3.985,slow1=4.98,f7=6.5,ke7=7.55,mate=8.5,king=10.065,r1=12.5,r4=13.27,bxf3=14.95,qxf3=15.93,p2=22.5,p5=23.5,warn=25.0,rook1=28.5,rook2=29.5,rook3=30.5,put_back=32.0,name=35.0)
for n in[n for n in('band','kit') if os.path.exists(f'build/{n}.wav')]:
    x=np.frombuffer(subprocess.run(['ffmpeg','-v','error','-i',f'build/{n}.wav','-ac','1','-f','f32le','-'],capture_output=True).stdout,np.float32); H=48; e=np.sqrt(np.convolve(x**2,np.ones(240)/240,'same'))[::H]; o=[]
    for k,t in EV.items():
        i=int(t*1000); a=e[max(0,i-150):i-15]; b=e[i-10:i+45]; o.append('%s %+.0f dB @%+d ms'%(k,20*np.log10(b.max()/(np.sqrt((a**2).mean())+1e-6)),int(np.argmax(np.diff(e[i-20:i+45])))-20+1))
    print(n,'|',' | '.join(o)); s=lambda a,b:20*np.log10(np.sqrt((x[int(a*SR):int(b*SR)]**2).mean())+1e-9); print('   levels: opening %.0f, music in %.0f, app %.0f, silence %.0f, last second %.0f dB'%(s(1,3.9),s(8.8,10),s(12,31),s(31.2,31.95),s(37,38)))
