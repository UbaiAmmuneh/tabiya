"""midi.py: reads a drum performance. midi.read(path) -> list of (seconds, note, velocity)"""
import struct,sys
def read(p):
    b=open(p,'rb').read(); div=struct.unpack('>H',b[12:14])[0]; i=14; ev=[]; tempo=[(0,500000)]
    while i<len(b):
        n=struct.unpack('>I',b[i+4:i+8])[0]; j=i+8; e=j+n; t=0; st=0
        while j<e:
            d=0
            while True:
                c=b[j]; j+=1; d=d<<7|c&127
                if c<128: break
            t+=d; c=b[j]
            if c&128: st=c; j+=1
            if st==0xFF:
                k=b[j]; j+=1; l=0
                while True:
                    c=b[j]; j+=1; l=l<<7|c&127
                    if c<128: break
                if k==0x51: tempo.append((t,int.from_bytes(b[j:j+3],'big')))
                j+=l; st=0
            elif st in(0xF0,0xF7):
                l=b[j]; j+=1+l
            else:
                h=st>>4; a=b[j]; j+=1; v=0
                if h not in(12,13): v=b[j]; j+=1
                if h==9 and v: ev.append((t,a,v))
        i=e
    us=tempo[-1][1]; return [(t/div*us/1e6,n,v) for t,n,v in sorted(ev)]
N={36:'K',38:'S',40:'r',37:'x',48:'T',50:'T',45:'t',47:'t',43:'f',58:'f',46:'O',26:'O',42:'h',22:'h',44:'p',49:'C',55:'C',57:'C',52:'C',51:'R',59:'R',53:'B'}
if __name__=='__main__':
    for p in sys.argv[1:]:
        e=read(p); n=int(e[-1][0]//2)+1; print(p.split('groove/')[-1],'notes',len(e),'bars',n)
        off=[(t%.5)/.5 for t,k,v in e]; print('  where in the beat:',' '.join('%d'%sum(1 for o in off if a/12<=(o+1/24)%1<(a+1)/12) for a in range(12)))
        for b in range(min(n,40)):
            row=['']*16
            for t,k,v in e:
                if 2*b-.06<=t<2*b+1.94: row[min(15,max(0,round((t-2*b)/.125)))]+=N.get(k,'?') if v>60 else N.get(k,'?').lower() if N.get(k,'?').isupper() else N.get(k,'?')+"'"
            print('  %2d %s'%(b,'|'.join('%-4s'%x[:4] for x in row)))
