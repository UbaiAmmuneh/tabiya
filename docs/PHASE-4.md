# Phase 4 results

Goal: every opening a player is likely to meet, and the tools to go beyond what the app teaches. Finished on
2026-12-29. The design is in `docs/PHASE-4-DESIGN.md`.

| Question | Result |
|---|---|
| Are all popular openings in it? | Yes: 54 courses with 675 lines and 3,334 positions to remember. The design said 52. A course teaches one move in a position, so two more openings had to be split in two. |
| Is every move in them sound? | Every move, claim, wrong answer and plan is checked with the full Stockfish. A second command then plays every sensible reply against every plan. It still lists 82, see the limits. |
| Did somebody else read them? | Yes. Every course was read against the board by two reviewers, one after the other, who had not written it. These readers were programs too. A strong human player has not read them yet. |
| Can a learner go beyond them? | Yes: an analysis board, what people play at each rating, and lines of their own that are trained like taught ones. |
| Does the app still start quickly with 54 courses? | Yes: 1.5 to 1.7 seconds until Today is complete, on the Android emulator, middle value of five starts, measured twice. The limit is 2. With 8 courses it was 1.7. Reading all files at once made up for the 46 more. |
| Automated tests | 214 core tests and 335 app tests, together with those of the other phases. |
| On devices | Everything passed on the Android emulator and the iPhone simulator, on commit `d8b4b8c`: 12 journeys on each, both release apps, a clean install, and a game against the release app without a connection. After that only plans and sentences in four courses changed. |

## What a learner can do now
- Choose among 54 openings, folded under their first moves, with a search that knows the names of more.
- See how much of the opening they have an answer to: "You have an answer to 13% of what people play in the
  first five moves." The largest gaps come first, and each leads to the course that fills it.
- Analyse any game or position with the engine beside the board, and keep it.
- See what people of their strength play in a position, and how it went.
- Add lines of their own, from the board or from a file.
- Go from an opening straight to the puzzles that come from it.

## Problems found and fixed
- **Plans that failed.** Each line ends with a plan. The first check tried it only against the replies people are
  known to play and the best one. The readers found plans that lost a piece to the second best reply, and three
  that allowed mate in one. The new command `try_plans` plays every sensible reply. In the courses that
  were in the app already, more than 150 plans were changed because of what it and the readers found.
- **Reasons that were true but beside the point, or named a reply that does not work.** A program cannot see
  these. The readers corrected several hundred
  sentences in all.
- **A position with nine pawns ended the engine, and the app with it.** Whatever is pasted or set up now passes
  the engine's own rules first.
- **A test that waited for a warning that was rightly missing.** On Android the weak bot once fell so far behind
  that none of the learner's moves was a mistake any more. The journey now makes sure there is a queen to lose.

## Known limits
- The second reading of the last 14 courses still found about 40 wrong points, and some of those plans lost a piece
  or the queen. All are corrected, but a few more are probably left in the 54 courses. That is why a strong player
  should sample them before the app is public.
- No model games. No collection was found that may certainly be passed on.
- A plan names two or three exceptions at most, so that it can be remembered. `try_plans` still lists 82 replies.
  56 of them attack a piece, and the app asks the learner to look first at what the last move attacks. Of the other
  26, the plan answers some in words the command does not recognise, and in most of the rest the piece it wants to
  trade has moved away, which the learner sees. A few rare ones would cost the learner something.
- Nobody checks the learner's own lines, except the coach, who warns about clear mistakes.
