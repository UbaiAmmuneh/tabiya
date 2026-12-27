# Phase 0 results

Goal: prove the risky parts before building the rest. Measured on 2026-12-27.

| Question | Result |
|---|---|
| Do both engines run inside the app? | Yes, on the iPhone simulator and the Android emulator. All 20 levels play legal moves, and engines survive being closed and restarted. |
| Is Stockfish's light build strong and quick enough? | It finds each of the four test tactics in under 0.3 seconds, against a limit of 1.5. The slowest bot move took 0.5 seconds, the very first one, which includes starting the engine. These are simulator timings at Mac speed. |
| Do the bot levels form clear steps? | See "Bot strength" below. |
| Do endgame tables load? | Yes, 3 and 4 pieces, 70 files, 4.3 MB. |
| Is the bundled data small enough? | 18.2 MB against a limit of 40 MB: 3,865 named openings, 9,642 positions with statistics from 2,266,278 games, 99,586 puzzles. |
| Is the app small enough? | Android 41.3 MB. iPhone 27.3 MB, measured by zipping the unsigned build, so the App Store figure will differ a little. Limit: 150 MB. |
| Is it really offline? | The Android release has no internet permission. The app contains no networking or analytics package. A run in airplane mode is still to do. |
| 16 KB memory pages on Android? | Every library passes. |
| Does one opening line work from idea to review? | Yes, on both platforms: learn five moves, get corrected, review three days later. Screenshots are in `docs/phase-0`. |

## Bot strength
Every level beats the one below it. Levels 1 to 10 were measured with 40 games a pair,
levels 10 to 20 with about 60 a pair (594 games), on the engines and networks the app ships.

| Level | Score against the level below | | Level | Score against the level below |
|---|---|---|---|---|
| 2 | 70% | | 11 | 67% |
| 3 | 80% | | 12 | 76% |
| 4 | 73% | | 13 | 80% |
| 5 | 65% | | 14 | 58% |
| 6 | 71% | | 15 | 87% |
| 7 | 69% | | 16 | 57% |
| 8 | 65% | | 17 | 61% |
| 9 | 76% | | 18 | 77% |
| 10 | 66% | | 19 | 86% |
| | | | 20 | 90% |

Each figure is good to about 6 to 8 points. The goal is 60 to 75%, so the steps are clear but not yet
even. Phase 2 does the fine spacing. Starting point, read off this measurement and not yet played:
limit 2045, 2335, 2615, 2730 and 2850 for levels 11 to 15, then full strength at 12,000, 22,000,
42,000, 126,000 and 400,000 positions for levels 16 to 20.

An earlier round used the desktop Stockfish by mistake, whose network is a hundred times larger than
the app's. Those numbers were thrown away.

Ratings shown are tied to maia1, maia5 and maia9, public Lichess bots with rapid ratings earned
against people (1468, 1582, 1750). Levels 8 to 10 are close to those bots. Further away, the numbers
come only from bots playing each other and are rougher. Above level 10 they are placeholders until
Phase 2. The app does not show any of them yet.

## What simulators cannot show
- Speed, heat and battery use on a phone. The engines may be several times slower there.
- How the board feels under a finger.

## Problems found and fixed
- Stockfish was compiled without optimisation in test builds: 13.6 seconds a move at level 19.
- The board accepted taps while the opponent was about to move, then ignored them.
- While asking for a move, the app showed the reason for the previous one, which read like a hint.
- A hidden hint button was still announced to screen readers.
- One taught move was a real mistake (6. Bxf7+ in the ...Bg4 line). The course checker caught it.
