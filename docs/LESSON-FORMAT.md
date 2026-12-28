# How a lesson is written

One text file per group in `content/lessons`, in reading order. A group starts with its own header, then
come its lessons, and each lesson has four to eight steps.

```
group: rules | The rules | How the pieces move and how a game ends.

# rules-rook | The rook
goal: Move a rook, and know which squares it controls.

## say
fen: 8/8/8/3R4/8/8/8/K6k w - - 0 1
text: A rook moves in straight lines, as far as it likes.
fact: attacks:d5-d8
draw: Gd5d8 Gd5h5

## tap
fen: 8/8/3p4/8/8/3R4/8/K6k w - - 0 1
ask: Tap every square this rook can move to.
squares: moves d3
done: It can take the pawn, but it cannot jump over it.
```

A lesson id (`rules-rook`) never changes once released, because progress is saved under it. Lines that
start with `//` are notes for the writer.

## Steps

| Step | Lines | What a program proves |
|---|---|---|
| `say` | `text`, `fact`, `draw` | The facts are true, moves in the text are legal |
| `tap` | `ask`, `squares`, `expect`, `done` | The squares follow from the rule, and there is at least one |
| `do` | `ask`, `claim`, `wrong`, `done` | The claim holds for at least one legal move. Every legal move it holds for is accepted |
| `find` | `ask`, `line`, `also`, `wrong`, `claim`, `done`, `from`, `margin` | The first move and each later move of the learner is the engine's, and beats every move not in `also` by the margin (150 unless given). Each `wrong` loses at least the margin. When the line mates, even one move slower counts as wrong, and every other mate in one is in `also` |
| `choose` | `ask`, `right`, `wrong`, `done` | The fact of the right answer is true, those of the wrong ones are false. The right one does not stand out by its length |
| `collect` | `ask`, `piece`, `stars`, `moves`, `done` | The number of moves is the smallest possible |
| `play` | `ask`, `goal`, `done` | Won or drawn for the learner, by the tables up to four pieces and by the engine above |
| `puzzles` | `theme`, `rating`, `count` | The database has at least ten times as many |

- `wrong: Nxe5 | Black takes back with the pawn.` names a move or an answer and says what is wrong with it.
- `right: The d6 pawn | backward:d6` and `wrong: The a7 pawn | backward:a7 | The b-pawn can defend it.`
  hold the answer, its fact, and for a wrong one the reason.
- `from: TIWs0` says that a position comes from the bundled puzzle with that code. The position and the
  moves must match it.
- `done` is shown after the right answer. It says why, in one or two sentences.

## Limits
`goal` 90 characters, `ask` 110, `text` 260, `done` 220, a reason for a wrong move 160. Plain words, and
every chess term is explained in the lesson that first uses it.

## Squares for `tap`
`moves d3`, `attacks d3`, `attacked white`, `pieces black`, `loose black` (attacked and not defended),
`attackers e5 white`, `file e`, `rank 4`, `square e4 b7`. A board without both kings is allowed here, in
`say` and in `collect`. `expect: d5 h4` names the squares the text relies on. It is needed for `loose`,
where a defender is easily overlooked.

## Facts
Facts are about a position. Claims, listed in `claims.dart`, are about a move. Both live in
`packages/tabiya_core` and a false one stops the build. One that makes no sense, such as a pawn that is
not there, is an error and never counts as proof that a wrong answer is false.

True facts do not make a conclusion true. An answer that says what a move leads to uses `loses:Nxe5` or
`not loses:Nxe5`, and the engine has to agree. A reason that says "stalemate" is checked on the board.

## Commands
In `packages/tabiya_core`, always through `../../tools/guard.sh light`:

- `dart run tabiya_core:check_lessons --engine ../../content/lessons/*.txt` checks everything above.
- `dart run tabiya_core:scout_puzzles fork 600 900 10 --pieces=10` prints bundled puzzles as `find` steps,
  the emptiest boards first.
