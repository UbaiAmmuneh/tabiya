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
| `do` | makes a move that follows a rule, such as castling or taking en passant | the `claim` holds for every accepted move and for no other legal move |
| `find` | finds the best move, or a line of them | it is the engine's move and beats every move not named in `also` by a stated margin, every `wrong` really is worse, `claim`s hold |
| `tap` | taps squares | the squares are worked out from the rule named in the file, such as `moves e5` or `attacked white` |
| `choose` | picks one of two to four answers | the right answer carries a claim that is true, each wrong one a claim that is false, and answers are about as long as each other |
| `collect` | walks one piece to the marked squares, with no opponent | the given number of moves is the shortest |
| `play` | plays a position out | tables or the engine agree that it is won, or drawn, for the learner |
| `puzzles` | solves a few bundled puzzles of one theme and rating | enough of them exist |

A wrong move is never just "wrong". The file can name it and say why; otherwise the engine shows the
answer to it, as in the opening lessons. In a `find` step a move the engine finds as good is accepted and
said to be "also good". Not in mate lessons: there only the file decides, or a slower win would pass.

Where no claim can prove an answer, the step becomes a `tap` or `do` step, whose answer is worked out.
Strategy needs new claims: isolated, backward, outpost, open file. Positions for tactics and mates come
from the bundled puzzles, not from my head. A lesson id never changes once released.

## Endgames
A `play` step runs a game against the engine. With four pieces or fewer the tables are exact: after
each move the app knows whether the win is still there, and says so at the move that loses it. With more
pieces, as in Lucena and Philidor, the small engine is not proof: the app speaks only about a large swing,
as the coach does. The Learn tab also lists all these endings on their own, to be practised at any
time.

## Puzzles
- Modes: mixed at the learner's rating, one theme, one opening, storm (three minutes, getting
  harder), streak (until the first miss), and again (failed ones, on the review schedule).
- The first wrong move fails a puzzle for the rating. The learner still finishes it. Another move that
  mates also solves a mate, as on Lichess.
- Rating: an Elo with steps that shrink, between 400 and 2800, kept apart from the rating against bots.
  Only mixed and theme puzzles count. A puzzle is never shown again within 60 days, except in "again".

## First run and placement
- Five short pages, each of which can be skipped: how much chess you know, what you want, how many
  minutes a day, three openings suggested to match, and the optional test. Settings offers it all again.
- The test: 12 puzzles, beginning at a guess from the first page, with steps that shrink. It sets the
  puzzle rating, the first bot level, and which lessons are offered first. Lessons are never locked.
- Taken again from Settings, the test leaves the bot's level alone, because by then the learner has chosen
  one. It is offered to everybody. Someone who said they are new to chess and scores like a player who
  knows the rules counts as one from then on.
- A finished test counts however its page is closed. One left early changes nothing. Its puzzles never come
  back as missed ones, since they were chosen to be missed about half the time.
- Someone new to chess gets no puzzles before the rules. They are asked only for their experience and minutes.

## Today
The session follows the goal and the minutes: reviews first, then the next lesson or opening line, then
a few puzzles. A learner new to chess gets lessons only, until the rules are done.

## Learn tab
The transit map again: each group of lessons is a line with its own colour, each lesson a station.
Above the lines: "Go on" with the next lesson. Below: puzzles and endgames.

## Data (database versions 4 and 5)
`LessonResults` (lesson, when, mistakes), `PuzzleAttempts` (puzzle, when, right, mode, time, rating after),
`PuzzleCards` (failed puzzles and their schedule), `EndgameResults`, and `Replays`, the days on which a
lesson or an ending was done again. A puzzle that is due counts from the morning of its day. The first three answers of the first
run are settings. Puzzles are saved by their Lichess code, because row numbers in `content.db` change when
it is rebuilt. The upgrade test starts from the exact version 3 tables. Anyone who already has progress
does not see the first run. Puzzles by opening need the opening tag in `content.db`, so its layout
version goes up.

## Order of work
1. Core: lesson format, its checks, puzzle rating and session, endgame judge, placement.
2. The 12 rules lessons, complete: checked, played in the app, and read by an independent reviewer.
3. Only then the other 108, group by group, while the app grows puzzles, endgames, first run and Today.
   Progress is kept in `content/lessons/PROGRESS.md`. One engine check runs at a time, because all of
   them share one cache file.
4. Tests, both platforms, an independent review of the code and one of the lesson texts.
