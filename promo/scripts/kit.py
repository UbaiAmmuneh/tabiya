"""Chess film kit: real marble set, positions from moves, brand-red world."""
import bpy, math, random, sys, os
from mathutils import Vector, Euler, Quaternion, Matrix
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))   # promo/
SQ=0.0579; TOP=0.0174
RED=(0.565,0.024,0.036); NAVY=(0.0086,0.0232,0.0467)   # C62C36 and 16293D, linear
def lin(h): 
    h=h.lstrip('#'); c=[int(h[i:i+2],16)/255 for i in (0,2,4)]
    return tuple(x/12.92 if x<=.04045 else ((x+.055)/1.055)**2.4 for x in c)
RED=lin('C62C36'); NAVY=lin('16293D')
def sq(name): return Vector(((ord(name[0])-97-3.5)*SQ,(int(name[1])-1-3.5)*SQ,TOP))
KIND={'p':'pawn','n':'knight','b':'bishop','r':'rook','q':'queen','k':'king'}
def load():
    bpy.ops.wm.open_mainfile(filepath=ROOT+'/fetched/chess_set/chess_set_4k.blend')
    sc=bpy.context.scene; mesh={}
    for o in list(bpy.data.objects):
        if o.name.startswith('piece_'):
            _,k,c=o.name.split('_')[:3]; mesh[(k,c)]=o.data; bpy.data.objects.remove(o)
        elif o.type!='MESH': bpy.data.objects.remove(o)
    for im in bpy.data.images:
        n=os.path.basename(im.filepath)[:-4].replace('_4k','')
        if os.path.exists(f'{ROOT}/fetched/tex/{n}.png'): im.filepath=f'{ROOT}/fetched/tex/{n}.png'
    return sc,mesh
def piece(mesh,ch,at,name=None):
    k=KIND[ch.lower()]; c='white' if ch.isupper() else 'black'
    o=bpy.data.objects.new(name or f'{c}_{k}_{at}',mesh[(k,c)]); bpy.context.scene.collection.objects.link(o)
    o.location=sq(at); o.rotation_mode='QUATERNION'
    rnd=random.Random(name or at+ch); a=rnd.uniform(-.12,.12)
    if k!='knight' and k!='bishop' and k!='king': a=rnd.uniform(-3,3)
    base=0 if c=='black' else math.pi     # meshes face -Y for black in the file? checked by eye
    o.rotation_quaternion=Euler((0,0,base+a)).to_quaternion()
    d=(rnd.uniform(-.0022,.0022),rnd.uniform(-.0022,.0022)); o.location.x+=d[0]; o.location.y+=d[1]
    return o
def fen(mesh,f):
    out={}
    for r,row in enumerate(f.split()[0].split('/')):
        x=0
        for ch in row:
            if ch.isdigit(): x+=int(ch)
            else: s='abcdefgh'[x]+str(8-r); out[s]=piece(mesh,ch,s); x+=1
    return out
def mat(name,color,rough=.6,spec=.3,emit=0):
    m=bpy.data.materials.new(name); b=m.node_tree.nodes['Principled BSDF']
    b.inputs['Base Color'].default_value=(*color,1); b.inputs['Roughness'].default_value=rough; b.inputs['Specular IOR Level'].default_value=spec
    if emit: b.inputs['Emission Color'].default_value=(*color,1); b.inputs['Emission Strength'].default_value=emit
    return m
def ground(color=RED,rough=.55,z=0.0,size=12):
    me=bpy.data.meshes.new('ground'); s=size; me.from_pydata([(-s,-s,z),(s,-s,z),(s,s,z),(-s,s,z)],[],[(0,1,2,3)])
    o=bpy.data.objects.new('ground',me); me.materials.append(mat('ground',color,rough)); bpy.context.scene.collection.objects.link(o); return o
def cyc(color=RED,rough=.6,flat=1.6,rad=2.2):
    # a bowl: flat floor that curves up into the backdrop, so no horizon shows from any side
    prof=[(0,0),(flat*.5,0),(flat,0)]+[(flat+rad*math.sin(a),rad-rad*math.cos(a)) for a in [math.pi/2*i/24 for i in range(1,25)]]+[(flat+rad,rad+4)]
    N=96; V=[];F=[]
    for r,z in prof:
        for i in range(N): V.append((r*math.cos(2*math.pi*i/N),r*math.sin(2*math.pi*i/N),z))
    for j in range(len(prof)-1):
        for i in range(N): F.append((j*N+i,j*N+(i+1)%N,(j+1)*N+(i+1)%N,(j+1)*N+i))
    me=bpy.data.meshes.new('cyc'); me.from_pydata(V,[],F); me.shade_smooth()
    o=bpy.data.objects.new('cyc',me); m=mat('cyc',color,1,0); nt=m.node_tree; b=nt.nodes['Principled BSDF']; lp=nt.nodes.new('ShaderNodeLightPath'); mx=nt.nodes.new('ShaderNodeMix'); mx.data_type='RGBA'
    g=sum(color)/3; soft=tuple(c*.45+g*.75 for c in color); mx.inputs[6].default_value=(*soft,1); mx.inputs[7].default_value=(*color,1); nt.links.new(lp.outputs['Is Camera Ray'],mx.inputs[0]); nt.links.new(mx.outputs[2],b.inputs['Base Color']); me.materials.append(m); bpy.context.scene.collection.objects.link(o)
    o.visible_shadow=False; return o
def world(color=RED,strength=.9):
    w=bpy.data.worlds.new('w'); bpy.context.scene.world=w; bg=w.node_tree.nodes['Background']
    bg.inputs[0].default_value=(*color,1); bg.inputs[1].default_value=strength; return w
def sun(az,el,power=5,angle=.6,color=(1,.95,.88)):
    l=bpy.data.lights.new('sun','SUN'); l.energy=power; l.angle=math.radians(angle); l.color=color
    o=bpy.data.objects.new('sun',l); bpy.context.scene.collection.objects.link(o)
    a,e=math.radians(az),math.radians(el); d=Vector((math.cos(a)*math.cos(e),math.sin(a)*math.cos(e),math.sin(e)))
    o.rotation_euler=d.to_track_quat('Z','Y').to_euler(); return o
def area(loc,target,size,power,color=(1,1,1),sy=None):
    l=bpy.data.lights.new('area','AREA'); l.energy=power; l.size=size; l.color=color
    if sy: l.shape='RECTANGLE'; l.size_y=sy
    o=bpy.data.objects.new('area',l); o.location=loc; o.rotation_euler=(Vector(loc)-Vector(target)).to_track_quat('Z','Y').to_euler()
    bpy.context.scene.collection.objects.link(o); o.visible_camera=False; o.visible_glossy=True; return o
def camera(loc,target,lens=50,fstop=None,focus=None,roll=0):
    c=bpy.data.cameras.new('cam'); c.lens=lens; c.sensor_fit='VERTICAL'; c.sensor_height=36; c.clip_start=.002
    o=bpy.data.objects.new('cam',c); bpy.context.scene.collection.objects.link(o); bpy.context.scene.camera=o
    o.rotation_mode='QUATERNION'; aim(o,loc,target,roll)
    if fstop: c.dof.use_dof=True; c.dof.aperture_fstop=fstop; c.dof.focus_distance=(Vector(focus or target)-Vector(loc)).length
    return o
def aim(o,loc,target,roll=0):
    o.location=Vector(loc); q=(Vector(target)-Vector(loc)).to_track_quat('-Z','Y'); o.rotation_quaternion=q@Quaternion((0,0,1),math.radians(roll))
def cycles(sc,samples=64,w=1080,h=1920,pct=100):
    p=bpy.context.preferences.addons['cycles'].preferences; p.compute_device_type='METAL'; p.get_devices()
    for d in p.devices: d.use=d.type!='CPU'
    sc.render.engine='CYCLES'; c=sc.cycles; c.device='GPU'; c.samples=samples; c.use_adaptive_sampling=True; c.adaptive_threshold=float(__import__('os').environ.get('NOISE','.02'))
    c.use_denoising=True; c.denoiser='OPENIMAGEDENOISE'; c.denoising_use_gpu=False
    c.max_bounces=6; c.diffuse_bounces=3; c.glossy_bounces=4; c.transmission_bounces=2; c.caustics_reflective=False; c.caustics_refractive=False
    sc.render.use_persistent_data=__import__('os').environ.get('PERSIST','1')=='1'; c.use_auto_tile=True; c.tile_size=640; sc.render.use_simplify=True; c.texture_limit_render='2048'
    r=sc.render; r.resolution_x=w; r.resolution_y=h; r.resolution_percentage=pct; r.fps=30
    sc.view_settings.view_transform='Khronos PBR Neutral'; sc.view_settings.look='None'
    r.image_settings.file_format='PNG'
def still(path):
    import time; t=time.time(); bpy.context.scene.render.filepath=path; bpy.ops.render.render(write_still=True); print('STILL',path,round(time.time()-t,1),'s',flush=True)
