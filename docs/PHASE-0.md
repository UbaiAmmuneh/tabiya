# Phase 0 results

Goal: prove the risky parts before building the rest. Measured on 2026-12-27.

| Question | Result |
|---|---|
| Do both engines run inside the app? | Yes, on the iPhone simulator and the Android emulator. All 20 levels play legal moves, and engines survive being closed and restarted. |
| Is Stockfish's light build strong and quick enough? | It finds each of the four test tactics in under 0.3 seconds, against a limit of 1.5. The slowest bot move took 0.25 seconds. These are simulator timings at Mac speed. |
| Do the bot levels form clear steps? | See "Bot strength" below. |
| Do endgame tables load? | Yes, 3 and 4 pieces, 70 files, 4.3 MB. |
| Is the bundled data small enough? | 18.2 MB against a limit of 40 MB: 3,865 named openings, 9,642 positions with statistics from 2,266,278 games, 99,586 puzzles. |
| Is the app small enough? | Android 41.3 MB. iPhone 27.3 MB, measured by zipping the unsigned build, so the App Store figure will differ a little. Limit: 150 MB. |
| Is it really offline? | The Android release has no internet permission. The app contains no networking or analytics package. A run in airplane mode is still to do. |
| 16 KB memory pages on Android? | Every library passes. |
| Does one opening line work from idea to review? | Yes, on both platforms: learn five moves, get corrected, review three days later. Screenshots are in `docs/phase-0`. |

## Bot strength
BOT_RESULT

Ratings shown are tied to maia1, maia5 and maia9, public Lichess bots with rapid ratings earned
against people (1468, 1582, 1750). Levels 8 to 10 are close to those bots. Further away, the numbers
come only from bots playing each other and are rougher.

## What simulators cannot show
- Speed, heat and battery use on a phone. The engines may be several times slower there.
- How the board feels under a finger.

## Problems found and fixed
- Stockfish was compiled without optimisation in test builds: 13.6 seconds a move at level 19.
- The board accepted taps while the opponent was about to move, then ignored them.
- While asking for a move, the app showed the reason for the previous one, which read like a hint.
- A hidden hint button was still announced to screen readers.
- One taught move was a real mistake (6. Bxf7+ in the ...Bg4 line). The course checker caught it.
