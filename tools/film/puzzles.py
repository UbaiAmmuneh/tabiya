"""Writes puzzles.txt for Film.swift: the board a learner sees, and the moves that solve it."""
import sqlite3, sys
def board(fen):
    b = {}
    for r, row in enumerate(fen.split()[0].split('/')):
        f = 0
        for c in row:
            if c.isdigit(): f += int(c)
            else: b[(f, 7 - r)] = c; f += 1
    return b
sq = lambda s: (ord(s[0]) - 97, int(s[1]) - 1)
def play(b, m):
    a, z = sq(m[:2]), sq(m[2:4]); p = b.pop(a)
    if p in 'Pp' and a[0] != z[0] and z not in b: b.pop((z[0], a[1]), None)
    if p in 'Kk' and abs(a[0] - z[0]) == 2:
        old, new = ((7, 5) if z[0] == 6 else (0, 3)); b[(new, a[1])] = b.pop((old, a[1]))
    b[z] = (m[4].upper() if p == 'P' else m[4]) if len(m) > 4 else p
key = lambda b: ''.join(b.get((f, r), '.') for r in range(8) for f in range(8))
out = []
for fen, moves in sqlite3.connect('file:' + sys.argv[1] + '?mode=ro', uri=True).execute('select fen, moves from puzzles'):
    moves = moves.split(); b = board(fen); play(b, moves[0]); out.append(key(b) + ' ' + ' '.join(moves[1:]))
open(sys.argv[2], 'w').write('\n'.join(sorted(out)))
print(len(out), 'puzzles')
