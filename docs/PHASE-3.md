# Phase 3 results

Goal: someone who has never played can start here, and a club player still finds work to do. Finished on
2026-12-28. The design is in `docs/PHASE-3-DESIGN.md`.

| Question | Result |
|---|---|
| Are there lessons from the rules to advanced play? | Yes: 121 lessons with 744 steps, in eight groups. The plan said 120. |
| Is every answer in them right? | Every position, move and claim is checked by a program, and by the full Stockfish where a best move is asked for. Each group was then read by an independent reviewer, and what they found was corrected. A strong human player has not read them yet. |
| Do the puzzles work offline? | Yes: 99,586 puzzles, in six modes, by theme and by opening. |
| Does the placement test find the right level? | In 12 puzzles it comes close enough to choose the first lessons, puzzles and opponent. On the emulator, a run with some mistakes ended at 858 points. |
| Does the first run lead somewhere? | Yes, on the Android emulator and the iPhone simulator: first questions, placement test, the puzzles of the day and an ending won against a perfect defence, in one journey. |
| Automated tests | 214 core tests and 335 app tests, together with those of Phases 4 and 5. |

## What a learner can do now
- Learn the rules by moving pieces, not by reading about them. Wrong moves are answered with the reason.
- Follow eight lines of lessons: the rules (13), first skills (10), tactics (25), checkmate patterns (15),
  strategy (25), endgames (20), calculation (8) and board vision (5).
- Solve puzzles at their own strength, by theme, by opening, against the clock, until the first miss, or the
  ones they missed before.
- Play 28 endings against the best defence. With four pieces or fewer the app knows for certain whether the win
  is still there, and says so at the move that loses it.
- Start with five short questions and a test of 12 puzzles, or skip both.
- Get a day's work that fits what they want and how much time they have.

## Problems found and fixed
- The reviews of the code and the lessons found errors that every automatic check had passed. Typical ones: a
  reason that names a reply which does not work, a reason that is true but does not explain the move, and a
  right answer that could be guessed by its length. The checks now cover what a program can see of these.
- One background test hung for 14 hours and held up everything behind it. Every long job now has a time limit.

## Known limits
- In endings with more than four pieces, such as Lucena and Philidor, the app speaks only about a large swing. The
  tables that would know for certain take 939 MB.
- The placement test measures tactics, because puzzles do. A player who knows openings well and sees little
  starts lower than they might expect. Lessons are never locked.
