"""Writes film/index.html: the texts, the app scenes, the wall of openings and the end card."""
import json,math,os
V=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))+'/'
O=json.load(open(V+'scripts/openings.json')); K=json.load(open(V+'scripts/knight.json'))
RED,NAVY,PAPER='#C62A35','#16293D','#FFFFFF'
# --- the wall: one line runs through all 67 openings, row by row
COLS,GX,GY,X0,Y0=7,138,138,126,610
def at(i):
    r,c=divmod(i,COLS); c=c if r%2==0 else COLS-1-c; return X0+c*GX,Y0+r*GY
badges=''; seg=''
for i,(name,code,col,on) in enumerate(O):
    x,y=at(i)
    if i:
        a,b=at(i-1); 
        if b==y: d=f'M{a},{b}L{x},{y}'; ln=GX
        else: k=62 if x>540 else -62; d=f'M{a},{b}L{a+k-(20 if k>0 else -20)},{b}Q{a+k},{b} {a+k},{b+20}L{a+k},{y-20}Q{a+k},{y} {a+k-(20 if k>0 else -20)},{y}L{x},{y}'; ln=2*62+GY-10
        seg+=f'<path id="seg{i}" d="{d}" stroke="{O[i-1][2]}" stroke-dasharray="{ln+6} 999" stroke-dashoffset="{ln+6}" opacity="0"/>'
    badges+=f'<g id="bd{i}" transform="translate({x},{y})"><g class="bdi" id="bdi{i}"><circle r="48" fill="{col}"/><text y="15" text-anchor="middle" fill="{on}">{code}</text></g></g>'
# --- words: id, start, end, text, colour, top
W=[('t1',1.5,3.0,'Free queen?',PAPER,288),('t2',4.5,6.0,'Don’t mind<br>if I do.',PAPER,288),('t3',8.5,9.5,'Checkmate.',PAPER,288),('t4',10.0,11.5,'It was a trap.',PAPER,288),
   ('t5',12.5,14.0,'Rewind.',PAPER,300),('t7',14.0,16.5,'Take the knight.',PAPER,300),('t8',16.5,18.0,'<img src="assets/icon.png" alt=""><span>Tabiya</span>',PAPER,262),
   ('t9',18.0,20.0,'<span id="num">67</span> openings',NAVY,300),('t10',20.0,22.0,'And the replies<br>people really play',PAPER,270),
   ('t11',22.0,24.5,'99,586 puzzles',PAPER,300),('t12',24.5,26.5,'A coach who<br>stops you in time',PAPER,270),('t13',26.5,28.0,'11 languages',PAPER,300),
   ('t14',28.5,31.45,'No account.',PAPER,288),('t15',29.5,31.45,'No ads.',PAPER,396),('t16',30.5,31.45,'No internet.',PAPER,504),('t17',32.0,33.5,'Keep your<br>queen.',PAPER,288)]
words=''.join(f'<div id="{i}" class="clip w" data-start="{a}" data-duration="{round(b-a,4)}" data-track-index="3" style="top:{top}px;color:{c}"><div class="in" id="{i}i">{t}</div></div>\n' for i,a,b,t,c,top in W)
wj=json.dumps([[i,a,b] for i,a,b,*_ in W])
# --- end card: the board's white edge becomes the line of the icon
U=15; cx=54; ky=640   # px per unit, and where the middle of the knight stands
svgw=f'viewBox="{cx-540/U} {54-ky/U} {1080/U} {1920/U}"'
html=f'''<!doctype html>
<html lang="en" data-composition-variables='[{{"id":"offer","type":"string","label":"Under the name","default":"Free chess lessons, all offline"}},{{"id":"where","type":"string","label":"Where to get it","default":"github.com/UbaiAmmuneh/tabiya"}}]'>
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=1080, height=1920" />
<title>Tabiya</title>
<script src="assets/gsap.min.js"></script>
<style>
@font-face{{font-family:"Barlow";font-weight:700;src:url("assets/fonts/Barlow-Bold.ttf")}}
@font-face{{font-family:"Barlow";font-weight:600;src:url("assets/fonts/Barlow-SemiBold.ttf")}}
@font-face{{font-family:"Barlow";font-weight:500;src:url("assets/fonts/Barlow-Medium.ttf")}}
*{{margin:0;padding:0;box-sizing:border-box}}
html,body{{width:1080px;height:1920px;overflow:hidden;background:{RED}}}
#root{{position:absolute;inset:0;overflow:hidden;font-family:"Barlow";background:{RED}}}
.fill{{position:absolute;inset:0}}
video.full{{position:absolute;left:0;top:0;width:1080px;height:1920px}}
.w{{position:absolute;left:120px;width:800px;z-index:20;font-weight:700;font-size:106px;line-height:1.02;white-space:nowrap;letter-spacing:-0.02em}}
.phone{{visibility:hidden;z-index:5;position:absolute;left:0;top:0;width:1080px;height:2337px;overflow:hidden;transform-origin:0 0;background:#fff}}
.phone video{{transform-origin:0 0;position:absolute;left:0;top:0;width:1080px;height:2337px}}
#t8{{left:136px}}#t8i{{display:flex;align-items:center;gap:36px;font-size:168px;letter-spacing:-0.03em}}#t8i img{{width:190px;height:190px;border-radius:43px}}
#onames{{position:absolute;left:120px;top:424px;z-index:21;font-weight:600;font-size:56px;line-height:1.1;color:{RED}}}#onames span{{position:absolute;left:0;top:0;white-space:nowrap;opacity:0}}
#wall text{{font-weight:700;font-size:42px;font-family:"Barlow"}}
#num{{display:inline-block;min-width:108px;text-align:right;font-variant-numeric:tabular-nums}}
#name{{position:absolute;left:0;width:1080px;text-align:center;top:896px;font-weight:700;font-size:196px;letter-spacing:-0.03em;line-height:1;color:#fff}}
#offer{{position:absolute;left:0;width:1080px;text-align:center;top:1132px;font-weight:600;font-size:58px;color:#fff}}
#where{{position:absolute;left:0;width:1080px;text-align:center;top:1222px;font-weight:500;font-size:48px;color:#fff}}
</style>
</head>
<body>
<div id="root" data-composition-id="main" data-start="0" data-duration="38" data-width="1080" data-height="1920">
<video id="open" class="clip full" data-start="0" data-duration="12" data-track-index="0" src="assets/open.mp4" muted playsinline></video>

<div id="trap" class="clip fill" data-start="12" data-duration="6" data-track-index="0" style="background:{RED}"></div><div class="phone" id="trapp"><video id="trapv" class="clip" data-start="12" data-duration="6" data-track-index="1" src="assets/trap.mp4" muted playsinline></video></div>

<div id="brandbg" class="clip fill" data-start="16.5" data-duration="1.5" data-track-index="2" style="background:{NAVY}"></div>

<div id="onames" class="clip" data-start="18" data-duration="2" data-track-index="4"><span id="on0">Italian Game</span><span id="on1">Sicilian Najdorf</span><span id="on2">French Defence</span><span id="on3">Queen’s Gambit</span><span id="on4">Caro-Kann Defence</span><span id="on5">King’s Gambit</span><span id="on6">London System</span><span id="on7">Ruy Lopez</span></div>
<div id="wall" class="clip fill" data-start="18" data-duration="2" data-track-index="0"><div class="fill" style="background:{PAPER}"></div><svg id="wallsvg" width="1080" height="1920" viewBox="0 0 1080 1920" style="position:absolute;left:0;top:0"><g fill="none" stroke-width="16">{seg}</g>{badges}</svg></div>

<div id="lines" class="clip fill" data-start="20" data-duration="2" data-track-index="0" style="background:{RED}"></div><div class="phone" id="linesp"><video id="linesv" class="clip" data-start="20" data-duration="2" data-track-index="1" src="assets/lines.mp4" muted playsinline></video></div>

<div id="puz" class="clip fill" data-start="22" data-duration="2.5" data-track-index="0" style="background:{NAVY}"></div><div class="phone" id="puzp"><video id="puzv" class="clip" data-start="22" data-duration="2.5" data-track-index="1" src="assets/puzzles.mp4" muted playsinline></video></div>

<div id="warn" class="clip fill" data-start="24.5" data-duration="2" data-track-index="0" style="background:{RED}"></div><div class="phone" id="warnp"><video id="warnv" class="clip" data-start="24.5" data-duration="2" data-track-index="1" src="assets/warn.mp4" muted playsinline></video></div>

<div id="lang" class="clip fill" data-start="26.5" data-duration="1.5" data-track-index="0" style="background:{NAVY}"></div><div class="phone" id="langp"><video id="langv" class="clip" data-start="26.5" data-duration="1.5" data-track-index="1" src="assets/lang.mp4" muted playsinline></video></div>

<video id="close" class="clip full" data-start="28" data-duration="5.5" data-track-index="0" src="assets/close.mp4" muted playsinline></video>

<div id="end" class="clip fill" data-start="33.5" data-duration="4.5" data-track-index="0"><div class="fill" style="background:{NAVY}"></div>
<div id="tile" class="fill" style="background:{RED}"><svg width="1080" height="1920" {svgw} style="position:absolute;left:0;top:0" fill="none" stroke-width="7.3" stroke-linejoin="round">
<path id="mane" d="{K['mane']}" stroke="{NAVY}"/>
<path id="edgeR" d="M74.9,{K['base']}L125,{K['base']}" stroke="#fff"/><path id="edgeL" d="M-10,{K['base']}L75,{K['base']}" stroke="#fff"/>
<path id="knight" d="{K['knight']}" stroke="#fff"/>
<circle id="eye" cx="{K['eye'][0]:.2f}" cy="{K['eye'][1]:.2f}" r="3.6" stroke="#fff" stroke-width="2.8"/>
</svg></div>
<div id="name">Tabiya</div><div id="offer" data-var-text="offer">Free chess lessons, all offline</div><div id="where" data-var-text="where">github.com/UbaiAmmuneh/tabiya</div></div>

{words}</div>
<script>
const tl=gsap.timeline({{paused:true}}),F=1/30;
// words: they arrive on the beat, out of a slight blur, and leave with the picture
for(const [id,a,b] of {wj}){{tl.fromTo('#'+id+'i',{{opacity:0,y:18,filter:'blur(8px)'}},{{opacity:1,y:0,filter:'blur(0px)',duration:.2,ease:'power3.out'}},a)}}
tl.to('#t4i',{{opacity:0,duration:.12,ease:'none'}},11.24);
for(const [id,a,b] of [['#trapp',12,18],['#linesp',20,22],['#puzp',22,24.5],['#warnp',24.5,26.5],['#langp',26.5,28]]){{tl.set(id,{{visibility:'visible'}},a);tl.set(id,{{visibility:'hidden'}},b)}}
// the phone: from the whole picture, where it takes over the marble board, back to its place under the words
const P={{x:136,y:500,scale:.748,borderRadius:64}};
tl.fromTo('#trapp',{{x:0,y:0,scale:1,borderRadius:0}},{{...P,duration:.55,ease:'expo.inOut'}},12.08);
// closer: the whole phone grows, nothing of the board is cut off
const BIG={{x:48,scale:.911}};
tl.to('#trapp',{{...BIG,duration:.5,ease:'power3.inOut'}},14.0);tl.to('#trapp',{{x:P.x,scale:P.scale,duration:.4,ease:'power3.inOut'}},16.3);
const enter=(id,t,from,y=P.y)=>tl.fromTo(id,{{...P,y:y+from}},{{...P,y,duration:.42,ease:'expo.out'}},t);
tl.fromTo('#linesp',{{...P,...BIG,y:790}},{{...P,...BIG,y:560,duration:.42,ease:'expo.out'}},20);enter('#puzp',22,230);enter('#warnp',24.5,230,560);enter('#langp',26.5,230);
tl.to('#warnp',{{x:70,scale:.870,duration:.16,ease:'power4.out'}},25.0);tl.to('#warnp',{{...BIG,duration:1.3,ease:'none'}},25.18);
// the wall of openings, and the names of eight of them, on the eighth notes
for(let i=0;i<8;i++){{const t=18+i*.25;tl.set('#on'+i,{{opacity:1}},t);if(i<7)tl.set('#on'+i,{{opacity:0}},t+.25)}}
const n=67;
for(let i=0;i<n;i++){{const t=17.86+1.3*Math.pow(i/(n-1),.8);
 tl.fromTo('#bdi'+i,{{scale:0}},{{scale:1,duration:.16,ease:'back.out(1.6)'}},t);
 if(i){{tl.set('#seg'+i,{{opacity:1}},t-.05);tl.to('#seg'+i,{{strokeDashoffset:0,duration:.07,ease:'none'}},t-.05)}}}}
tl.fromTo('#num',{{textContent:0}},{{textContent:67,snap:{{textContent:1}},duration:1.3,ease:'power1.out'}},17.86);
tl.fromTo('#wallsvg',{{y:46}},{{y:-20,duration:2,ease:'none'}},18);
// the end: the white edge of the board lifts and becomes the line of the icon
const len=(q)=>document.querySelector(q).getTotalLength(),L=len('#knight'),M=len('#mane'),G=85;
const y0=(EDGE_Y-{ky})/{U}+54-{K['base']};
gsap.set('#knight',{{strokeDasharray:L+' '+L}});gsap.set('#mane',{{strokeDasharray:M+' '+M}});
tl.fromTo(['#edgeL','#edgeR'],{{y:y0,strokeWidth:1.7}},{{y:0,strokeWidth:7.3,duration:.5,ease:'power3.inOut'}},33.5);
tl.fromTo('#knight',{{strokeDashoffset:L}},{{strokeDashoffset:0,duration:.95,ease:'power2.inOut'}},33.85);
tl.fromTo('#edgeL',{{strokeDasharray:'0 0 '+G+' 0'}},{{strokeDasharray:'0 '+G+' 0 0',duration:.95,ease:'power2.inOut'}},33.85);
tl.fromTo('#mane',{{strokeDashoffset:M}},{{strokeDashoffset:0,duration:.7,ease:'power2.inOut'}},34.1);
tl.fromTo('#eye',{{scale:0,transformOrigin:'50% 50%'}},{{scale:1,duration:.2,ease:'power3.out'}},34.5);
// the whole picture becomes the icon
tl.fromTo('#tile',{{clipPath:'inset(0px 0px 0px 0px round 0px)',scale:1,transformOrigin:'540px 640px'}},{{clipPath:'inset(100px 0px 740px 0px round 242px)',scale:.37,duration:.42,ease:'expo.inOut'}},34.76);
tl.fromTo('#name',{{opacity:0,y:26,filter:'blur(8px)'}},{{opacity:1,y:0,filter:'blur(0px)',duration:.25,ease:'power3.out'}},35.0);
tl.fromTo('#offer',{{opacity:0,y:18}},{{opacity:1,y:0,duration:.25,ease:'power3.out'}},35.5);
tl.fromTo('#where',{{opacity:0,y:18}},{{opacity:1,y:0,duration:.25,ease:'power3.out'}},35.75);
window.__timelines=window.__timelines||{{}};window.__timelines['main']=tl;tl.seek(0);
</script>
</body>
</html>
'''.replace('EDGE_Y','1654')
open(V+'film/index.html','w').write(html); print(len(html))
