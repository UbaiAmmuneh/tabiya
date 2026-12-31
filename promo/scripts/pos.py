import chess,json,os
b=chess.Board(); out={}; n=0
mv='e4 e5 Nf3 Nc6 Bc4 d6 Nc3 Bg4 h3 Bh5 Nxe5 Bxd1 Bxf7+ Ke7 Nd5#'.split()
out['start']=b.fen()
for m in mv: b.push_san(m); n+=1; out[m]=b.fen()
assert b.is_checkmate(); out['_san']=mv
c=chess.Board(out['Bh5']); print([c.san(x) for x in c.legal_moves if x.uci()=='f3e5'])
json.dump(out,open(os.path.dirname(os.path.abspath(__file__))+'/pos.json','w'),indent=1); print(b)
