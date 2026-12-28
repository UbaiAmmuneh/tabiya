# Phase 4 design: depth

Goal: every opening a player is likely to meet, and the tools to go beyond what the app teaches. The
plan is `docs/PLAN.md`, sections 4.3, 4.11 and 5: 43 more courses, an explorer, a repertoire of your
own, coverage, and an analysis board.

## Courses
- `docs/COURSE-PLAN.md` lists them with their scope and number of lines. Rules are those of
  `docs/COURSE-FORMAT.md`. Survival becomes two courses, one for each colour, because a course has one
  side, and the Taimanov and the Kan are two. That makes 52.
- Every file passes `check_course --engine`, is compared with `coverage`, and is then read by someone
  who did not write it.
- The library has a part for each colour. The openings being learned stand first in it. The others are
  folded under their first moves, which are read from the course itself (`OpeningFamily`).
- Inside the app the claims are not proven again. They were proven when the files were built.
- A course links to its puzzles, where the database has enough of them.

## The analysis board
A fifth tab, "Analyse". Every board in the app that shows a finished thing leads there with its moves: a
reviewed game, a named opening, a solved puzzle, a course.

- `MoveTree` in the core package: a start position and moves that branch, each with a comment and a sign
  such as `!` or `?`. It can add, delete and promote a line, and it reads and writes PGN.
- Under the board, one of three panels: **Moves** (the tree), **Engine** (its best lines), **Openings** (the
  explorer). An evaluation bar stands beside the board while the engine is on.
- The engine thinks in steps and shows each better answer. It stops by itself at a set number of
  positions, so a phone left on the table does not go hot. More lines, deeper, and "show the threat" are
  one tap away.
- With four pieces or fewer the result is exact and is shown as a fact, not as a number.
- Position editor: put pieces, choose who moves and who may castle. Paste a FEN or a PGN, copy either.
- Saved analyses are kept as PGN in the database, so they stay readable for ever.

## Explorer
The Openings panel: what people play here, for the learner's rating band or all of them, and how it went
for White and Black. A tap plays the move. Moves of your repertoire are marked. Where people's games run
out, the engine's best moves take their place, and the panel says so.

## My repertoire
- The openings you are learning, and lines of your own. Lines come from the analysis board, the explorer,
  a reviewed game ("you left your repertoire at move 6") or a PGN file, where every branch is a line.
- Own lines are trained like taught ones, through the same cards. Two places that reach the same position
  share its card. A line of your own has no written reasons, so it shows your comment, or none, and no
  quiz question that needs a reason is made from it.

## Coverage
"You have an answer to 82% of what people play in the first five moves." Counted by walking through the
statistics of the learner's rating band: at each reply of the opponent, how many games go on where the
repertoire has an answer. Someone who knows two moves in a position is counted with the better prepared
one, so learning more never lowers the figure. Two figures, for the lines learned and for all lines chosen. Below them the
largest gaps, each of which opens the explorer at that position.

## Data
Version 6 of the database: `Analyses` (title, PGN, when) and
`OwnLines` (side, title, moves, comments, when).

## Order of work
1. A lock around the engine's cache for courses, then the writers start: they need the most time.
2. Move tree, analysis board, editor.
3. Explorer, own lines, coverage.
4. Library for 52 courses, start-up time, device tests, review.

## Not in Phase 4
Model games. Nothing here depends on them, and a source that may be passed on is not settled.
