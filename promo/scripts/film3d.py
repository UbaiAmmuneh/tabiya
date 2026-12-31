"""All 3D shots. blender -b -P film3d.py -- <shot> <percent> <samples> [frames a-b]"""
import sys,os,json,math; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from kit import *
POS=json.load(open(ROOT+'/scripts/pos.json')); FPS=30; K=20.0
cl=lambda x,a=0,b=1:max(a,min(b,x)); mix=lambda a,b,u:a+(b-a)*u
def smooth(u): u=cl(u); return u*u*(3-2*u)
def io(u,p=3): u=cl(u); return .5*(2*u)**p if u<.5 else 1-.5*(2-2*u)**p
def out(u,p=3): return 1-(1-cl(u))**p
def V(*a): return Vector(a)
def zr(a): return Euler((0,0,a)).to_quaternion()
def noise(t,s): return sum(math.sin(t*f+s*g) for f,g in((2.1,1.7),(3.7,2.9),(6.1,4.3)))/3
Z=V(0,0,1)
def sim(mesh,act,strikers,dur,box=None,rate=240,extra=(),grip=.45,name=None):
    """Real rigid-body physics, scaled up so small marble pieces behave. Returns path functions."""
    sc=bpy.context.scene; sc.render.fps=rate; sc.gravity=(0,0,-9.81*K); sc.frame_start=1; sc.frame_end=int(dur*rate)+2
    bpy.ops.rigidbody.world_add(); w=sc.rigidbody_world; w.substeps_per_frame=6; w.solver_iterations=30; w.point_cache.frame_end=sc.frame_end
    col=bpy.data.collections.new('rb'); sc.collection.children.link(col); w.collection=col; made=[]
    def add(me,loc,q,kind,shape='CONVEX_HULL',scale=K,mass=1,fr=.45,re=.25):
        c=V(0,0,0)
        if kind=='ACTIVE':
            me=me.copy(); c=V(0,0,max(v.co.z for v in me.vertices)*.42)
            for v in me.vertices: v.co-=c
        loc=loc+q@c; o=bpy.data.objects.new('s',me); o['c']=c.z; sc.collection.objects.link(o); o.scale=(scale,)*3 if not hasattr(scale,'__len__') else scale
        o.location=loc*K; o.rotation_mode='QUATERNION'; o.rotation_quaternion=q; col.objects.link(o); made.append(o)
        r=o.rigid_body; r.type=kind; r.collision_shape=shape; r.mass=mass; r.friction=grip; r.restitution=re; r.use_margin=True; r.collision_margin=.01; r.linear_damping=.02; r.angular_damping=.12; return o
    def cube(c,s):
        me=bpy.data.meshes.new('c'); a,b,d=[x/2 for x in s]; me.from_pydata([(x,y,z) for x in(-a,a) for y in(-b,b) for z in(-d,d)],[],[(0,1,3,2),(4,6,7,5),(0,4,5,1),(2,3,7,6),(0,2,6,4),(1,5,7,3)]); return add(me,V(*c),Quaternion(),'PASSIVE','BOX')
    cube((0,0,-.05),(6,6,.1)); cube((0,0,TOP/2),(.5532,.5532,TOP))
    A={n:add(mesh[k],l,q,'ACTIVE') for n,(k,l,q) in act.items()}
    for k,l,q in extra: add(mesh[k],l,q,'PASSIVE')
    bpy.context.preferences.edit.keyframe_new_interpolation_type='LINEAR'
    for k,fn in strikers:
        o=add(mesh[k] if k in mesh else k,fn(0)[0],fn(0)[1],'PASSIVE'); o.rigid_body.kinematic=True
        for f in range(1,sc.frame_end+1,2):
            l,q=fn((f-1)/rate); o.location=l*K; o.rotation_quaternion=q; o.keyframe_insert('location',frame=f); o.keyframe_insert('rotation_quaternion',frame=f)
    D={n:[] for n in A}
    for f in range(1,sc.frame_end+1):
        sc.frame_set(f); dg=bpy.context.evaluated_depsgraph_get()
        for n,o in A.items(): m=o.evaluated_get(dg).matrix_world; qq=m.to_quaternion(); D[n].append((m.translation/K-qq@V(0,0,o['c']),qq))
    if name:   # when does something hit: sudden changes of speed, for the sound
        ev={}
        for n,d in D.items():
            v=[(d[i+1][0]+d[i+1][1]@V(0,0,.04)-d[i][0]-d[i][1]@V(0,0,.04))*rate for i in range(len(d)-1)]; w=[2*math.acos(min(1,abs(d[i+1][1].dot(d[i][1]))))*rate for i in range(len(d)-1)]
            j=[(v[i+1]-v[i]).length+abs(w[i+1]-w[i])*.02 for i in range(len(v)-1)]; pk=[]
            for i in range(1,len(j)-1):
                if j[i]>.05 and j[i]==max(j[max(0,i-7):i+8]): pk.append((round((i+1)/rate,3),round(j[i],2),round(math.degrees((d[i][1]@Z).angle(Z)))))
            ev[n]=pk[:14]
        print('EVENTS',name,json.dumps(ev),flush=True); json.dump(ev,open(f'{ROOT}/build/ev_{name}.json','w'))
    for o in made: bpy.data.objects.remove(o)
    bpy.ops.rigidbody.world_remove(); bpy.data.collections.remove(col); sc.render.fps=FPS
    def path(n):
        d=D[n]
        def f(t):
            x=cl(t*rate,0,len(d)-1.001); i=int(x); a,b=d[i],d[i+1]; return a[0].lerp(b[0],x-i),a[1].slerp(b[1],x-i)
        return f
    return {n:path(n) for n in A}
def hop(a,b,t0,t1,h,q,lean=.25):
    """A hand's move: lift, carry, and a fast drop that ends exactly at t1."""
    d=(b-a); ax=Vector((-d.y,d.x,0)).normalized() if d.length>1e-6 else V(1,0,0)
    def f(t):
        if t<=t0: return a.copy(),q
        if t>=t1:
            s=t-t1; w=.05*math.exp(-s*16)*math.sin(s*60); return b.copy()+Z*(.0018*math.exp(-s*18)*abs(math.sin(s*42))),Quaternion(ax,w)@q
        u=(t-t0)/(t1-t0); xy=a.lerp(b,smooth(u/.86)); z=h*(out(u/.55,2.4) if u<.55 else 1-((u-.55)/.45)**2.6)
        return V(xy.x,xy.y,mix(a.z,b.z,u)+z),Quaternion(ax,lean*math.sin(math.pi*cl(u*1.05)))@q
    return f
def slide(a,b,t0,t1,q,p=2.6):
    return lambda t:(a.lerp(b,cl((t-t0)/(t1-t0))**p),q)
class Shot:
    def __init__(s,dur,fen_key,skip=(),light=None):
        s.dur=dur; s.sc,s.mesh=load(); s.mv={}; s.key=fen_key; s.skip=skip; s.fx=[]; s.az,s.el=light or (205,36)
    def q(s,ch,at): return piece_q(ch,at)
    def dress(s):
        s.P=fen(s.mesh,POS[s.key]) if s.key else {}
        for a in s.skip: bpy.data.objects.remove(s.P.pop(a))
        cyc(REDW); world((1,.94,.92),.42); sun(s.az,s.el,4.3); a=math.radians(s.az+165); area((.75*math.cos(a),.75*math.sin(a),.62),(0,0,.04),.5,5.5,(1,.96,.94),.9)
    def add(s,ch,at,fn): s.mv[f'mv{len(s.mv)}']=(piece(s.mesh,ch,at,'mv%d'%len(s.mv)),fn)
    def shake(s,t,amp): s.fx.append((t,amp))
    def cam(s,fn,lens=50,fstop=5): s.cf=fn; s.lens=lens; s.fs=fstop
def piece_q(ch,at):
    o=random.Random(at+ch); a=o.uniform(-.12,.12)
    if ch.lower() in 'rqp': a=o.uniform(-3,3)
    return zr((0 if ch.islower() else math.pi)+a)
REDW=(RED[0]*.93,RED[1]*2.0+.004,RED[2]*2.0+.004)
SH={}
def shot(f): SH[f.__name__]=f; return f
D1,H5,E5,F3,C4,F7,E7,E8,C3,D5=[sq(x) for x in('d1','h5','e5','f3','c4','f7','e7','e8','c3','d5')]
def view(loc,tg,focus=None,lens=None,roll=0,up=None): return dict(loc=loc,tg=tg,focus=focus or tg,lens=lens,roll=roll,up=up or Z)
def look(o,loc,tg,roll,up):
    f=(tg-loc).normalized(); rt=f.cross(up).normalized(); u=rt.cross(f); o.location=loc; o.rotation_quaternion=Matrix((rt,u,-f)).transposed().to_quaternion()@Quaternion((0,0,1),math.radians(roll))

@shot
def s1():   # 1.0 s: the knight lands on e5 at 0.40 and knocks the pawn towards us
    s=Shot(1.0,'Bh5',('f3','e5'),(235,36)); qn=piece_q('N','f3'); kn=hop(F3,E5,-.55,.40,.115,qn,.35)
    strike=lambda t:kn(t+.0)
    ph=sim(s.mesh,{'p':(('pawn','black'),E5+V(.004,.010,0),piece_q('p','e5'))},[(('knight','white'),lambda t:(kn(t)[0]+V(0,0,0),kn(t)[1]))],1.0,name='s1')
    s.dress(); s.add('N','f3',kn); s.add('p','e5',ph['p']); s.shake(.40,1.0)
    s.cam(lambda t:view(V(-.205+.012*t,.022+.006*t,.040+.006*t),V(.029,.029,.066+.022*(1-smooth(t/.42))),E5+Z*.04,42+3*t,-3),42,5); return s
@shot
def s2():   # 2.0 s: over the bishop on h5, focus goes to the queen on d1
    s=Shot(2.0,'Nxe5',(),(78,34)); s.dress(); d=(H5-D1).normalized(); n=V(-d.y,d.x,0)
    def c(t):
        u=smooth((t-.15)/.7); push=.05*out(t/2,1.6); loc=H5+d*(.150-push)+n*(.018-.004*t)+Z*(.092-.006*t)
        return view(loc,D1+Z*.062+d*.02,(H5+Z*.06).lerp(D1+Z*.05,u),mix(70,84,smooth(t/2)))
    s.cam(c,72,2.6); return s
@shot
def s3():   # 1.5 s: the bishop races down the diagonal and hits the queen at 1.0
    s=Shot(1.5,'Nxe5',('h5','d1'),(95,36)); d=(D1-H5).normalized(); n=V(-d.y,d.x,0); qb=piece_q('b','h5'); stop=D1-d*.002
    b=lambda t:(H5.lerp(stop,cl((t-.12)/.90)**2.7),qb)
    ph=sim(s.mesh,{'q':(('queen','white'),D1.copy(),piece_q('Q','d1'))},[(('bishop','black'),b)],1.6,name='s3')
    s.dress(); s.add('b','h5',b); s.add('Q','d1',ph['q']); s.shake(.985,1.3)
    def c(t):
        p=b(t)[0]; lag=.02*smooth(t/1.0); base=p-d*(.150+lag)+n*(.030)+Z*(.088)
        return view(base,p+d*(.075)+Z*.040,p+Z*.05+d*.03*smooth((t-.6)/.4),mix(38,32,cl(t)**2),4*cl(t)**2)
    s.cam(c,34,4.5); return s
@shot
def s4():   # 2.0 s, slow motion: the queen goes over the edge and lands on the red
    s=Shot(2.0,'Nxe5',('h5','d1')); d=(D1-H5).normalized(); start=D1+V(.004,-.030,0)
    push=lambda t:(D1.lerp(D1+V(-.006,-.052,0),cl(t/.10))+Z*0,piece_q('b','h5'))
    ph=sim(s.mesh,{'q':(('queen','white'),start,piece_q('Q','d1'))},[(('bishop','black'),lambda t:(D1+V(.006,.012,0)+V(-.006,-.030,0)*cl(t/.12)**1.4,piece_q('b','h5')))],1.4,name='s4')
    tm=lambda t:.04+t*.27
    s.dress(); s.add('b','d1',lambda t:(D1+V(-.002,-.026,0),piece_q('b','h5'))); s.add('Q','d1',lambda t:ph['q'](tm(t)))
    def c(t):
        p=ph['q'](tm(t))[0]; u=smooth(t/2); return view(V(.130-.02*u,-.640+.02*u,.062),V(mix(-.02,p.x,.85),mix(-.24,p.y,.85),.050-.016*u),p+Z*.02+V(0,-.012,0),56)
    s.cam(c,50,4); return s
@shot
def s5():   # 1.0 s: bishop takes f7 at 0.50
    s=Shot(1.0,'Bxd1',('c4','f7'),(70,40)); d=(F7-C4).normalized(); qb=piece_q('B','c4')
    b=lambda t:(C4.lerp(F7,cl((t+.25)/.75)**1.45),qb)
    ph=sim(s.mesh,{'p':(('pawn','black'),F7.copy(),piece_q('p','f7'))},[(('bishop','white'),b)],1.0,extra=[(('king','black'),E8,piece_q('k','e8')),(('pawn','black'),sq('g7'),zr(0)),(('knight','black'),sq('g8'),zr(0)),(('bishop','black'),sq('f8'),zr(0))],name='s5')
    s.dress(); s.add('B','c4',b); s.add('p','f7',ph['p']); s.shake(.5,1.2)
    s.cam(lambda t:view(V(.010+.006*t,.335-.016*t,.165),V(.072,.118,.052),F7+Z*.04,52,3),50,5); return s
@shot
def s6():   # 1.0 s: the king steps out to e7, lands at 0.55
    s=Shot(1.0,'Bxf7+',('e8',)); s.dress(); s.add('k','e8',hop(E8,E7,.02,.55,.020,piece_q('k','e8'),-.12))
    s.cam(lambda t:view(V(.096-.004*t,-.070+.018*t,.070),V(.036,.150,.060),V(.029,mix(.2027,.145,smooth(t/.55)),.075),62),62,3.2); return s
@shot
def s7():   # 1.5 s: knight to d5, mate, lands at 0.50
    s=Shot(1.5,'Ke7',('c3',)); s.dress(); s.add('N','c3',hop(C3,D5,-.35,.50,.15,piece_q('N','c3'),.35)); s.shake(.5,2.6)
    def c(t):
        k=smooth((t-.5)/1.0); return view(V(-.205+.022*k,-.120+.016*k,.046+.010*k),V(-.012,.050,.064+.03*(1-smooth(t/.5))),D5+Z*.045,36+4*k,-5+2*k)
    s.cam(c,34,5.6); return s
@shot
def s8():   # 2.5 s: the king is down at 0.565, the camera rises to look straight down
    s=Shot(2.5,'Nd5#',('e7',)); q0=piece_q('k','e8'); me=bpy.data.meshes.new('f'); r=.004
    me.from_pydata([(x,y,z) for x in(-r,r) for y in(-r,r) for z in(-r,r)],[],[(0,1,3,2),(4,6,7,5),(0,4,5,1),(2,3,7,6),(0,2,6,4),(1,5,7,3)])
    fd=V(.45,-.89,0); fng=lambda t:(E7-fd*.026+fd*(.064*smooth(t/.42)-.09*smooth((t-.44)/.2))+Z*.080,Quaternion())
    ph=sim(s.mesh,{'k':(('king','black'),E7.copy(),q0)},[(me,fng)],2.0,grip=1.0,name='s8')
    tm=lambda t:.10+t*.62
    s.dress(); s.add('k','e7',lambda t:ph['k'](tm(t)) if t>0 else ph['k'](.1)); s.shake(.565,.9)
    def c(t):
        u=io((t-1.5)/.98,3.2); k=ph['k'](tm(t))[0]
        a=V(.150-.006*t,-.075+.02*t,.088); b=V(0,-.0722,1.0); loc=a.lerp(b,u); loc.y-=.20*math.sin(math.pi*u)*(1-u*.4)
        tg=V(.040,.140,.056).lerp(V(0,-.0722,0),smooth((t-1.5)/.8)); return view(loc,tg,(k+Z*.03).lerp(tg,smooth((t-1.5)/.4)),mix(50,42.97,u),0,Z.lerp(V(0,1,0),smooth((t-1.5)/.75)))
    s.cam(c,50,5); return s
@shot
def s9():   # 3.0 s: a rook takes three pawns at 0.5, 1.5 and 2.5
    s=Shot(3.0,None); y=-.01; q=piece_q('R','a1'); X=[-.09,.055,.20]; hit=[.5,1.5,2.5]
    def x(t):
        if t<hit[0]: return mix(-.30,X[0]-.033,cl(t/hit[0])**1.7)
        for i in(0,1):
            if t<hit[i+1]: u=(t-hit[i])/(hit[i+1]-hit[i]); return mix(X[i]-.033,X[i+1]-.033,.34*out(u/.45,2.2)+.66*cl((u-.40)/.60)**2.6)
        return X[2]-.033+.030*out((t-hit[2])/.4)
    b=lambda t:(V(x(t),y,TOP),q); P=[V(X[i],y,TOP) for i in range(3)]; CM=Z*.020
    # the pawns fly off spinning, in slow motion: thrown by hand, not simulated, so that each one leaves the picture its own way
    VEL=[V(.23,-.10,.44),V(-.08,-.34,.36),V(.27,-.12,.40)]; AX=[V(.2,1,.15),V(1,.25,.2),V(.3,1,-.2)]; SP=[11,-9,10]
    def fly(i):
        def f(t):
            u=t-hit[i]+.01
            if u<=0: return P[i],zr(i)
            r=Quaternion(AX[i].normalized(),SP[i]*u)@zr(i); return P[i]+CM+VEL[i]*u+V(0,0,-.55*u*u)-r@CM,r
        return f
    ph={f'p{i}':fly(i) for i in range(3)}
    s.dress(); s.add('R','a1',b)
    for i in range(3): s.add('p','a2',ph[f'p{i}'])
    for h in hit: s.shake(h,.8)
    def c(t):
        cx=sum(x(cl(t+j*.05,0,3)) for j in range(-7,8))/15+.030; cx=max(cx,-.115); return view(V(cx+.03,-.40,.082),V(cx+.012,y,.060),V(cx,y,.03),60)
    s.cam(c,60,4); return s
@shot
def s10():  # 2.5 s: the queen is put back on d1 at 1.0
    s=Shot(2.5,'start',('d1',)); s.dress(); s.add('Q','d1',hop(D1+V(-.10,-.16,.02),D1,-.35,1.0,.12,piece_q('Q','d1'),.10)); s.shake(1.0,.45)
    s.cam(lambda t:view(V(-.050+.012*t,-.585+.022*t,.150),V(-.012,-.17,.066),D1+Z*.055,66),66,3.4); return s

def run(name,pct,samples,rng=None):
    import os,time; s=SH[name](); sc=s.sc; n=round(s.dur*FPS); cycles(sc,samples,pct=pct)
    hopers=[] if not s.key else [o for a,o in s.P.items()]
    bpy.context.preferences.edit.keyframe_new_interpolation_type='LINEAR'
    base={o:o.location.copy() for o in hopers}; v=s.cf(0); cam=camera(v['loc'],v['tg'],s.lens,s.fs,v['focus'])
    big=[(t,a) for t,a in s.fx if a>=1]
    LAST={}
    for i in range(-2,2*n+3):
        t=i/(2*FPS); f=1+i/2
        for o,fn in s.mv.values():
            l,q=fn(t); q=q.copy(); lq=LAST.get(o)
            if lq is not None and lq.dot(q)<0: q.negate()   # the short way round, or the motion blur shows a ghost
            LAST[o]=q; o.location=l; o.rotation_quaternion=q; o.keyframe_insert('location',frame=f); o.keyframe_insert('rotation_quaternion',frame=f)
        for j,o in enumerate(base):
            z=sum(a*.0011*math.exp(-(t-T)*15)*abs(math.sin((t-T)*(38+j%7))) for T,a in big if t>T)
            if big: o.location=base[o]+Z*z; o.keyframe_insert('location',frame=f)
        v=s.cf(t); k=sum(a*math.exp(-(t-T)*9) for T,a in s.fx if t>=T); sw=1 if name!='s8' else 1-smooth((t-1.7)/.6); sh=sw*(V(noise(t*9,1),noise(t*9,5),noise(t*9,9))*.0016*k+V(noise(t,2),noise(t,6),noise(t,3))*.0007)
        look(cam,v['loc']+sh,v['tg']+sh*.4+V(0,0,.0025*k*sw*math.sin(t*70)),v['roll'],v['up']); cam.keyframe_insert('location',frame=f); cam.keyframe_insert('rotation_quaternion',frame=f)
        if name=='s8' and i==2*n-2:   # where the board is at the end, for the cut to the app
            h=.2316; k=(v['lens']/36)/(v['loc'].z-TOP); print('BOARD left %.2f right %.2f top %.2f bottom %.2f (percent of width, height)'%(50+100*(-h-v['loc'].x)*k*16/9,50+100*(h-v['loc'].x)*k*16/9,50-100*(h-v['loc'].y)*k,50+100*(h+v['loc'].y)*k),flush=True)
        cam.data.lens=v['lens'] or s.lens; cam.data.keyframe_insert('lens',frame=f); cam.data.dof.focus_distance=(v['focus']-v['loc']).length; cam.data.dof.keyframe_insert('focus_distance',frame=f)
    sc.render.use_motion_blur=True; sc.render.motion_blur_shutter=.5
    d=f'{ROOT}/build/shots/{name}_{pct}'+os.environ.get('TAG',''); os.makedirs(d,exist_ok=True); a,b=rng or (1,n); T=time.time(); did=0
    for f in range(a,b+1):
        p=f'{d}/{f:04d}.png'
        if os.path.exists(p) and os.path.getsize(p)>0: continue
        fz=os.environ.get('FREEZE'); sc.frame_set(int(fz) if fz else f); sc.render.filepath=p
        if fz: sc.cycles.seed=f   # the same moment with other noise, to measure flicker
        bpy.ops.render.render(write_still=True); did+=1
    print('SHOT',name,'frames',did,'of',n,'time',round(time.time()-T,1),flush=True)
if __name__=='__main__':
    a=sys.argv[sys.argv.index('--')+1:]
    for nm in a[0].split(','):
        r=tuple(map(int,a[3].split('-'))) if len(a)>3 else None; run(nm,int(a[1]),int(a[2]),r)
