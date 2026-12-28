# Phase 2 design: play

The owner approved starting Phase 2 on 2026-12-28. This design is ours, not yet read by the owner. The
promises it fills in are in `docs/PLAN.md`, sections 4.7, 4.8 and 7.

## What the learner gets
1. **Play tab.** The 20 levels are drawn as a line with 20 stations, and a station fills in when that
   level is beaten. Under it: choose colour, clock, help and opening, then Start. Below that, unfinished
   games to carry on, and all finished games with a search.
2. **Coach games.** Before a move that loses a lot, the app says what it loses and offers to take it
   back. Hints in three steps: area, piece, move. Take back at any time.
3. **Serious games.** No help. The result changes the in-app rating.
4. **Rehearse an opening.** The bot follows a course, picking replies as often as people play them, then
   plays on for real. The coach names the line's move when the learner leaves it. "Play it" at the end
   of a lesson starts exactly that line.
5. **Two players** on one device, with a board that turns, and clocks.
6. **Review.** Accuracy, graph, key moments, a label for every move, a plain reason for the common
   mistakes, and where the learner left their opening, with a button to practise that line.
7. **Your mistakes.** Mistakes from reviewed games come back as positions to solve, on the same memory
   schedule as opening moves.

## Pieces
Pure Dart, in `packages/tabiya_core`, all unit tested:
- `game.dart`: a game as start position and moves; every way it can end, including repetition, fifty
  moves, and running out of time against a side that cannot mate.
- `game_clock.dart`: initial time and increment, with the time passed in, never read.
- `win_chances.dart`: winning chances from centipawns and accuracy per move, with Lichess's published
  formulas. Labels by lost winning chances: 5, 10 and 15 points for inaccuracy, mistake and blunder.
- `explain.dart`: why a move is bad, from the engine's reply. It only says what the board proves:
  mate, a piece that can be taken for nothing, a bad exchange, a fork, a pin, a missed mate. Otherwise it
  only names the reply. The same rule as in courses: a wrong explanation is worse than none.
- `game_review.dart`: turns one evaluation per position into labels, accuracy, key moments.
- `rehearsal.dart`: what a bot plays while a course still has an answer.
- `player_rating.dart`: Elo with a larger step for the first games.
- `bots.dart`: levels evened out by measurement.

App:
- Database version 3: `games`, `game_reviews`, `mistakes`. A game is saved after every move, so it
  survives the app being closed. Upgrade test from version 2.
- `play/game_controller.dart` drives a game; `play/reviewer.dart` runs a review in the background and
  can be interrupted by a game, because Stockfish exists once.
- Screens: `play_screen`, `game_screen`, `review_screen`, `mistakes_screen`.

## Decisions
- Bots think for a short, human time (0.4 to 1.5 seconds, less when the clock is short). Otherwise they
  answer in 6 milliseconds, which feels like a machine.
- Stockfish bots choose their first moves from what strong players play, in proportion. Without that,
  levels 17 to 20 would play the same game every time.
- The coach never runs in a serious game, not even silently.
- A hint or a take-back is allowed only with the coach, so a serious result means something.
- Custom positions: start from any named opening, or paste a FEN. A board editor comes with the analysis
  board in Phase 4.
- "Private test build": an Android package that can be installed directly, and a simulator build. Sending
  it to iPhones needs an Apple developer account, which is the owner's to open.

## Order
1. Quiz answers that give themselves away by length (open defect from Phase 1).
2. Core pieces with tests. Bot measurements run on the side.
3. Database, game controller, game screen, Play tab.
4. Coach, rehearsal, "Play it".
5. Review, mistakes.
6. Device journeys on both platforms, soak test with many games, release checks, `docs/PHASE-2.md`.
