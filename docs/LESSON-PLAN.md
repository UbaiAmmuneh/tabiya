# The lessons still to write

The id is the group id, a dash and the word given here: `tactics-fork-knight`. The order is the order in the
app. Each lesson teaches one idea in four to eight steps: show it, let the learner see it, let the learner do
it, then a few puzzles where the database has the theme.

## tactics | Tactics (25, puzzles from 600 rising to 1500)
fork-knight, fork-pawn, fork-queen, fork-others (rook, bishop, king), pin (to the king), pin-queen (to a more
valuable piece, and why such a piece can still move), pin-use (attack what cannot move), skewer, discovered
(attack), discovered-check, double-check, capture-defender, deflection, attraction, overload, interference,
clearance, x-ray, in-between (a stronger move before taking back), trapped (piece), back-rank (as a weakness
to use), pawn-tactics (promotion and underpromotion), desperado, f7, mixed (checks, captures, threats: find
it without being told what it is)

## mates | Checkmate patterns (15, puzzles from 500 rising to 1500)
back-rank, helper (queen next to the king, guarded), opera, smothered, anastasia, arabian, hook, boden,
epaulette, dovetail (and swallowtail), pillsbury (and Morphy), two-bishops, blind-swine (two rooks on the
seventh), greek-gift (bishop takes h7), mate-in-two (every move a check, or a quiet one that leaves no answer)

## strategy | Strategy (25, few puzzles, more `choose`, `tap`, `do` and `play`)
activity, centre, development (a lead in it, and opening the position), king-safety (the pawns in front),
open-file, seventh (rank), half-open (file), outpost, bishop (good and bad), bishop-pair, knight-or-bishop,
isolated, backward, doubled, passed, majority, chain (attack its base), queen-pawn (the isolated d-pawn, for and
against), weak-squares, blockade, minority (attack), space, trades (which ones help you), prophylaxis (ask what
the other side wants), plan (from the pawn structure to a plan)

## endgames | Endgames (20, almost every lesson ends with a `play` step)
rook-mate, bishops-mate, square (of the pawn), opposition, key-squares, pawn-draw (hold king and pawn against
king), rook-pawn, outside (passed pawn), breakthrough, triangulation, queen-pawn (queen against a pawn on the
seventh), lucena, philidor, rook-behind (the passed pawn), rook-cut (cut off the king), vancura,
opposite-bishops, wrong-bishop, knight-pawn (a knight stops a pawn), simplify (trade into a won pawn ending)

## calculation | Calculation (8, puzzles from 1000 to 1800)
candidates, forcing (checks, captures, threats first), see-ahead (follow moves that are only written down),
reply (look for the best answer, not the one you hope for), defend (the only move), counter (answer a threat
with a bigger one), compare (two lines, which is better), check-list (a last look before every move)

## vision | Board vision (5, no puzzles needed, `tap` and `collect`)
names (find squares quickly), colours (of squares), diagonals, knight-routes, without-board (answer about pieces
that are only described; the board is empty or shows the kings)

# What two rounds of review taught

1. **Never write a position from memory and believe it.** Take it from a bundled puzzle (`scout_puzzles`), from a
   well known theoretical position, or build it and let the engine confirm it. An independent reader found
   hanging pieces that were defended, a "resign" position that was already stalemate, and a "wrong" move that
   was fine.
2. **Look at the whole board, also at the pieces the text does not mention.** If a second piece hangs, a stronger
   move exists or the enemy threatens something bigger, the learner will see it and the lesson is wrong. Keep
   boards small and quiet: every piece has a reason to be there.
3. **The text must be true for this board and in general.** Not "moving away always works" but "moving away works
   if the new square is safe".
4. **State every fact the text relies on as a `fact`,** so that a program proves it. A conclusion ("this loses a piece")
   needs `loses:` and the engine.
5. **For "this move loses" use a position that is roughly equal before the move.** In a lost position the loss does
   not show.
6. **Explain a term where it is first used.** Known from the first two groups: square, rank, file, diagonal, check,
   checkmate, stalemate, castling, en passant, promotion, hanging, attacked, defended, trade, winning the
   exchange, value in pawns, develop, centre. Everything else needs half a sentence.
7. **Do not give the next answer away,** and do not ask what the learner cannot know yet.
8. **Each named wrong move is one a learner would really play,** and its reason says what happens, with the move that
   punishes it.
9. **The right answer does not stand out** by length or by being the only careful one.
10. **Voice:** plain British English, short sentences, "you", calm. Pieces are "it". Sentence case. No jokes, no
    exclamation marks, no em dashes, no praise. Numbers and history only if certain. Move names only if legal
    in the position shown.
11. **Vary the steps.** Four puzzles in a row with a sentence on top is not a lesson. Boards change sides: about a third
    of the lessons have Black to move.
12. **Copy no wording** from books or sites. Positions and moves are free to use, sentences are not.
