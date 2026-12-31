"""chess_set.py <folder>: the marble chess set from Poly Haven (CC0), checked against the sums that the site gives."""
import json,os,sys,urllib.request,hashlib
from concurrent.futures import ThreadPoolExecutor
UA={'User-Agent':'Mozilla/5.0'}
def j(u): return json.load(urllib.request.urlopen(urllib.request.Request(u,headers=UA),timeout=30))
def get(a):
    u,p,m=a; os.makedirs(os.path.dirname(p),exist_ok=True)
    if not (os.path.exists(p) and hashlib.md5(open(p,'rb').read()).hexdigest()==m):
        b=urllib.request.urlopen(urllib.request.Request(u,headers=UA),timeout=90).read(); assert hashlib.md5(b).hexdigest()==m,p; open(p,'wb').write(b)
    return p,os.path.getsize(p)
os.chdir(sys.argv[1]); jobs=[]
f=j('https://api.polyhaven.com/files/chess_set')['blend']['4k']['blend']
jobs.append((f['url'],'chess_set/chess_set_4k.blend',f['md5']))
for k,v in f['include'].items(): jobs.append((v['url'],'chess_set/'+k,v['md5']))
with ThreadPoolExecutor(6) as ex:
    for p,s in ex.map(get,jobs): print(p,s)
