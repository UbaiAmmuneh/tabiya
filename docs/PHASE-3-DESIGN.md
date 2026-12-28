# Phase 3 design: learn

Goal: someone who has never played can start here, and a club player still finds work to do. 120
lessons, puzzles in six modes, endgames against a perfect defence, a placement test, and a first run
that sets all of it up. The plan is `docs/PLAN.md`, sections 4.1, 4.2, 4.9, 4.10 and 6.

## Lessons as text files
One file per group in `content/lessons`, in reading order: rules, first-skills, tactics, mates,
strategy, endgames, calculation, vision. A lesson has a goal and four to eight steps. Steps:

| Step | The learner | Checked by a program |
|---|---|---|
| `say` | reads one idea, with arrows and circles | the position is legal, moves in the text are legal |
| `move` | finds a move, or a line of them | the first move is the engine's, no other move is as good unless named in `also`, every `wrong` really is worse, `claim`s hold |
| `tap` | taps squares | the squares are worked out from the rule named in the file, such as `moves e5` or `attacked white` |
| `choose` | picks one of two to four answers | exactly one is right, answers are about as long as each other |
| `collect` | walks one piece to the marked squares, with no opponent | the given number of moves is the shortest |
| `play` | plays a position out | tables or the engine agree that it is won, or drawn, for the learner |
| `puzzles` | solves a few bundled puzzles of one theme and rating | enough of them exist |

A wrong move is never just "wrong". The file can name it and say why; otherwise the engine shows the
answer to it, as in the opening lessons. A move the engine finds as good is accepted and said to be
"also good".

## Endgames
A `play` step runs a game against the engine. With four pieces or fewer the tables are exact: after
each move the app knows whether the win is still there, and says so at the move that loses it. With more
pieces the engine judges. The Learn tab also lists all these endings on their own, to be practised at any
time.

## Puzzles
- Modes: mixed at the learner's rating, one theme, one opening, storm (three minutes, getting
  harder), streak (until the first miss), and again (failed ones, on the review schedule).
- The first wrong move fails a puzzle for the rating. The learner still finishes it. Another move that
  mates also solves a mate, as on Lichess.
- Rating: an Elo with steps that shrink, between 400 and 2800, kept apart from the rating against bots.
  Only mixed and theme puzzles count. A puzzle is never shown again within 60 days, except in "again".

## First run and placement
- Four short pages, each of which can be skipped: how much chess you know, what you want, how many
  minutes a day, and three openings suggested to match. Then the optional test.
- The test: 12 puzzles, beginning at a guess from the first page, with steps that shrink. It sets the
  puzzle rating, the first bot level, and which lessons are offered first. Lessons are never locked.
- Someone new to chess gets no puzzles before the rules. For them the test is not offered.

## Today
The session follows the goal and the minutes: reviews first, then the next lesson or opening line, then
a few puzzles. A learner new to chess gets lessons only, until the rules are done.

## Learn tab
The transit map again: each group of lessons is a line with its own colour, each lesson a station.
Above the lines: "Go on" with the next lesson. Below: puzzles and endgames.

## Data (database version 4)
`LessonResults` (lesson, when, mistakes), `PuzzleAttempts` (puzzle, when, right, mode, time, rating after),
`PuzzleCards` (failed puzzles and their schedule), `EndgameResults`. The first three answers of the first
run are settings.

## Order of work
1. Core: lesson format, its checks, puzzle rating and session, endgame judge, placement.
2. Two example lessons of every kind of step, and the player for them in the app.
3. The other lessons, group by group, while the app grows puzzles, endgames, first run and Today.
4. Tests, both platforms, an independent review of the code and one of the lesson texts.
