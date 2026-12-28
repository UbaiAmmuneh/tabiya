# Phase 2 results

Goal: play against the computer at every level, learn from it, and review the games. Measured on
2026-12-28. The design is in `docs/PHASE-2-DESIGN.md`.

| Question | Result |
|---|---|
| Are there 20 levels, each a clear step above the last? | Yes. Each scores 64 to 79% against the one below, measured in 40 to 340 games a pair, about 2,200 in all. That is good to 4 to 8 points. The target was 60 to 75%, so five steps are slightly larger than planned. |
| Does a whole game work, from the first move to the solved mistake? | Yes, on the iPhone simulator and the Android emulator, with the real engines and database: a blunder, the coach's warning, three hints, leaving the app while the bot thinks, giving up, the review, solving the mistake, and a game with a clock that is closed and carried on. |
| Does it work with no network? | Yes, on Android the journey above ran in airplane mode. |
| Do the engines last? | Yes. In 75 seconds of playing without a pause, 58 games on Android and 35 on the iPhone, with the coach looking on and the engines closed now and then: no failure and no illegal move. Measured each time the engines had just closed, memory stayed level: 368 to 401 MB on Android, 632 to 633 MB on the iPhone, there after all other device tests in the same run. |
| How fast is it? | A bot answers in 0.5 to 1.4 seconds, on purpose. The longest think took 0.2 seconds on Android and 0.9 seconds on the iPhone, while the Mac was busy with other work. Reviewing a game of 16 moves takes about 1 second on the simulators. |
| Release app | Android 44.1 MB, iPhone 28.7 MB zipped; the limit is 150 MB. Android asks for no internet permission. It starts in 1.7 seconds on the emulator, middle value of five; the limit is 2. The first start after installing took 2.3 seconds. The Android package itself was also played by tapping on the screen, in airplane mode: both kinds of bot answered and the coach stopped a lost bishop. |
| Automated tests | 108 core tests and 100 app tests pass. The app tests cover light, dark, large text, a phone on its side and a tablet. |

## The levels

Ratings are approximate. They are tied to people through level 9, which plays like a public bot with
a rating of 1750 on Lichess. The further from it, the rougher they are.

| Level | Rating | Plays like |
|---|---|---|
| 1 to 3 | 400 to 650 | a beginner, many mistakes |
| 4 to 7 | 800 to 1400 | a casual player |
| 8 and 9 | 1600 and 1750 | a club player |
| 10 to 15 | 1900 to 2450 | a strong engine held back |
| 16 to 20 | 2550 to 3000 | a full engine that thinks briefly |

## What a learner can do now
- Play any level, as White or Black, with or without a clock, from the first move, from an opening, or
  from a pasted position.
- Play with the coach: a warning before a bad mistake, with the reason, and the choice to take it back.
  Hints in three steps: where, which piece, which move.
- Play seriously, with no help, for a rating of their own.
- Rehearse an opening: the computer follows it as people do, and the coach names the line's move when
  the learner leaves it. Every learned line has "Play it against the computer".
- Share the device with someone, with a board that turns.
- Carry on any game that was left. Search all finished ones.
- Review a game: accuracy, a graph, the moments that decided it, and a reason where one can be proven.
- Solve their own mistakes again. They come back on the same schedule as the opening moves.

## How far to trust the explanations
The app says why a move is bad only when the board proves it, and stays silent otherwise. Tried on the
33,195 bundled puzzles, it named every mate correctly and stayed silent about half of all the puzzles.
Every disagreement with the puzzles' own labels that was read by hand was still true on the board.

## On a real phone
Measured on an iPhone 14 on 2026-12-28, after the rest of this report, with `tools/phone-probe.sh`.

| Situation | What the engine does | Measured |
|---|---|---|
| All is well | Two threads, no pauses | 10 review positions a second, so a whole game takes about 8 seconds |
| Other work fills the cores | One thread, and a pause after each step | Noticed within about a second. Full speed again after 30 seconds of calm |
| The phone is warm | The same | At work less than half the time, on one thread |
| Hot, or battery at 10% or less | One thread, and longer pauses. The review says why it is slow | Tested with a pretend phone only |
| Too hot | Reviews wait and go on by themselves. The coach and the bots still answer | Tested with a pretend phone only |

It took a full minute of work on all six cores, far more than the app ever does, before the phone called
itself warm. Slower never means weaker: every search looks at as many positions as before, and the bots
keep their level.

## Problems found and fixed at the end
- An independent review of the code found 15 defects that all tests had passed. The worst: a change of
  the rating could be lost, a game with one move could be deleted, the learner was blamed for moves the
  opening had given, and the coach let a won game end in stalemate without a word. All are fixed, and
  all but one have a test of their own.
- A second review of those fixes found eight more. The worst: an even trade was explained as a lost
  piece, and a good move that repeated the position became an exercise that called it wrong. Six are
  fixed, each with a test. The other two are a known limit, below, and a matter of old test data only.
- The tool that measures the bots could show a stronger bot below a weaker one. It is fixed, and the
  ratings above come from the corrected version.

## Trying it
- Android: `build/tabiya-phase-2.apk`, a package to install directly. It is signed with a test key.
- iPhone: the app is installed on the simulator called "Tabiya iPhone". A real iPhone needs an Apple
  developer account.

## Known limits
- The coach and the review judge with the small engine in the app. It sees tactics well and may miss a
  deep plan. The lessons are checked with the full engine.
- Android's own heat signal is read but was only tried on the emulator, which never gets warm.
- When the app is closed within about a second after "Play it anyway", the coach gives the same warning
  once more.
- Positions of one's own are pasted as text. The board editor comes with the analysis board in Phase 4.

Screenshots from both platforms are in `docs/phase-2`.
