# Phase 1 results

Goal: a complete opening trainer with the first eight courses. Measured on 2026-12-28.

| Question | Result |
|---|---|
| Are the eight courses finished? | Yes: 152 lines and 566 different moves to remember. See the table below. |
| Is every taught fact checked? | Every move, plan and threat passes the engine check with the full desktop Stockfish, and every claim about the board is proven by the rules checker. The sentences around them were read by hand; about 40 were corrected. |
| Does the learner's whole journey work? | Yes, on the iPhone simulator and the Android emulator, with the real engine and database: learn a line, get corrected, answer three questions, come back three days later to review, start a Black line, open the map, look up the Najdorf. |
| Does it work with no network? | Yes. The Android release has no internet permission, and on Android the whole journey above ran in airplane mode. The release app, with its data cleared, also starts and reaches Today that way. The speed run, the weekly exam and the settings were not part of the run. The iPhone app was not run offline; it contains no networking package. |
| Does it start in under 2 seconds? | Yes, 1.7 seconds for the release app on the Android emulator, middle value of five cold starts, until the Today screen is complete. The first frame comes after 0.4 seconds. The very first start after installing takes 3.2 seconds. A release build cannot run on the iPhone simulator; the slower test build shows Today there in 0.9 seconds, not counting the start of the app itself. |
| Is the app small enough? | iPhone 28.4 MB, measured by zipping the unsigned build. Android 43.5 MB. Limit: 150 MB. |
| Automated tests | 51 core tests and 35 app tests pass. The app tests cover light, dark, large text and right-to-left. |

## Courses

"Finished" is the share of real games that stay in the taught lines to the end. "Largest gap" is the
most common reply with no answer yet. Both are counted from the Lichess games in the app's data.

| Course | You play | Lines | Moves | Finished |
|---|---|---|---|---|
| Italian Game | White | 20 | 82 | 13% |
| Ruy Lopez | White | 17 | 54 | 18% |
| Queen's Gambit | White | 19 | 67 | 22% |
| London System | White | 18 | 65 | 13% |
| 1...e5: Open Games | Black | 20 | 69 | 25% |
| Sicilian Najdorf | Black | 20 | 81 | 15% |
| Caro-Kann Defence | Black | 20 | 83 | 19% |
| Queen's Gambit Declined | Black | 18 | 68 | not comparable, 1. e4 games count against it |

The moves add up to 569 because three belong to two courses. Learned once, they count in both.

Largest gaps: 1...c6 against the London (3.9%) and 5...c6 in the Queen's Gambit Declined Exchange
(3.5%). Most others are under 3%.

## What a learner can do now
- Learn a line in steps: the idea, watch, play with help, play from memory, and the plan afterwards.
- Get every move back for review just before it would be forgotten, on a schedule that adapts.
- Follow a daily session on Today, with a streak that allows two rest days a week.
- Take quizzes with 12 kinds of question, a speed run and a weekly exam.
- See each opening as a map of lines, with the learned moves filled in.
- Look up all 3,865 named openings and see what people play in each.

## Known limits
- One taught move gives up more than the usual limit: 8. h4 against the Damiano Defence, about 0.6 of a
  pawn. It is marked as risky in the course. No line leaves the learner worse than about half a pawn.
- No strong player has read the courses yet. That is planned before the public release.
- **Open defect, to fix at the start of Phase 2.** Our own rule says a right answer may not stand out by
  its length. In "why" and "plan" questions it is the longest one 53% and 55% of the time, where chance
  is 33%. It is longer by ten letters or more in 11% and 20% of them. Fixing it means rewriting wrong
  answers in the courses. Until then a test keeps it from getting worse.
- Start-up is inside the limit by a small margin, on an emulator that runs at the speed of a Mac. A real
  phone may miss it. The courses are read again at every start, so it has to be measured again when
  more are added.
- Simulators do not show speed, heat, battery use or how the board feels under a finger.
- Moved to later phases, with reasons in `docs/DECISIONS.md`: "Play it" after a lesson, puzzles in the
  daily session, choosing a level on first start, the full explorer.

## Problems found and fixed at the end
- "Which opening is this?" gave itself away: the right answer was the only one that named a variation.
  All answers now use full names, from different openings that begin alike where possible.
- The device test hung after its last step and kept the machine-wide lock for 14 hours. Every heavy job
  now has a time limit, and so does the test.

Screenshots from both platforms are in `docs/phase-1`.
