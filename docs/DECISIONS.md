# Decisions

2026-12-27, owner: go with every recommendation in the plan (open source GPL-3.0, Flutter, English
first with Arabic later, a strong player samples the courses, private test build after Phase 2,
free with no ads). Use simulators, not a real phone. Watch the Mac's resources so it never crashes.

2026-12-27, from Phase 0 measurements:
- Beginner bots use Maia 1100 with its variety turned up, not a weakened Stockfish. Weakened engine
  play below about 1000 was close to random and did not separate into levels.
- One bot per Maia network was dropped. The nine networks span only about 125 points when they play
  each other. Three of the nine are used and shipped.
- Bot ratings are anchored to maia1, maia5 and maia9 on Lichess (rapid 1468, 1582 and 1750 on
  2026-12-27, each from more than 230,000 games against people).
- Bots are measured on the app's own Stockfish, built for the Mac by `tools/build-light-engine.sh`.
- Engines are compiled with full optimisation in debug builds too. Without it
  level 19 took 13.6 seconds a move on the simulator. With it, 0.1 seconds.
- Only the light Stockfish build is bundled. Fairy-Stockfish and the full network are not needed.
- The board package is a trimmed copy, because the original bundles piece sets whose licences do
  not allow this use.

2026-12-27, owner: Phase 0 checked ("looks good, continue"). Phase 1 started.

2026-12-27, made while building Phase 1:
- A card to remember is `side|position|move`, not a place in a line. A move learned in one course
  counts in every other course that reaches the same position.
- Every quiz answer has a claim the checker can prove: wrong answers a false one, right reasons a
  true one. Right answers may not stand out by their length.
- Lessons are checked with the full desktop Stockfish on purpose: the teaching should be right, not
  only as right as the engine in the app. Bots are still measured only on the app's own engine.
- Lines were chosen by how often people play the replies, counted from the Lichess games
  (`bin/scout.dart`, `bin/coverage.dart`). A course has at most 20 lines, so rare replies wait.
- No claim covers the prose around a move (ideas, plans, notes on wrong plans). A person has to read
  it. Reading all eight courses once found about 40 sentences the checks had let through.

Moved to a later phase:
- "Play it", the last step of a lesson, needs the bots: Phase 2.
- Puzzles in the daily session: Phase 3, with the puzzle trainer.
- Choosing a level on first start: Phase 3, with the placement test. Until then the app starts with
  the Italian Game, 1...e5 and the Queen's Gambit Declined, which can be changed in the settings.
- The full opening explorer and the coverage figure inside the app: Phase 4. Phase 1 already shows
  what people play in every named opening.

2026-12-28, owner: Phase 1 checked ("yes continue"). Phase 2 started. Design in `docs/PHASE-2-DESIGN.md`.

Narrower than the plan, told to the owner on 2026-12-28:
- Custom positions in Phase 2 start from a named opening or a pasted FEN. The board editor comes with the
  analysis board in Phase 4.
- The private test build is an Android package to install directly, and a simulator build. iPhones need an
  Apple developer account.

2026-12-28, made while building Phase 2:
- Games with the coach have no clock. Nobody can learn from a warning while the time runs.
- The coach stays quiet about a move that a course teaches, even if the engine dislikes it.
- When the coach knows the learner missed something better, it says so but not what it was.
- An explanation names the opponent's move with its colour ("Black's Nxe5"), because both sides often
  play moves with the same name.
- Another move than the engine's favourite also solves a mistake, if the engine calls it good.
- Only games against a bot from the first move are rated. A named opening or a pasted position may be
  won already.
- When the learner's own move would end a better game in a draw, the coach asks first, as it does for
  any other mistake.
- `tools/guard.sh` changed in two ways, both only about when a job may start. Small jobs (`light`) may
  start at a load of up to 48, before 14, while 40% of the memory is free. And while macOS has made no
  swap, as after a restart, any job may start at 45% free memory, before 55%. The limits that stop a
  running job are the original ones.
- On a warm, busy or tired phone the engine gets slower and never weaker. Limits count positions and
  not seconds, so threads and pauses can change without changing a verdict or a bot's level.
- Whether the phone is busy is read from the engine's own speed, only with 20 or more pieces on the
  board, because endings run up to four times faster.
- The screen stays on during games with a clock.
- The owner's iPhone may be used for tests of this app (2026-12-28). `integration_test` empties the
  database, so it never runs there. Measurements use a separate app, "Tabiya test".
- Database version 3 is the one in the Phase 2 test build. Any later change needs version 4, with a
  step in the upgrade and a test for it.

2026-12-28, made while building Phase 4:
- No model games. The plan had them in section 4.3, but nothing depends on them and no collection was
  found that may certainly be passed on.
- Survival against rare openings is three courses: a course has one side, and White's first move is either
  1. e4 or 1. d4. The Taimanov and the Kan are two as well, and so are the Budapest and the Albin. A course
  teaches one move in a position, because what the learner remembers is kept by position. That makes 54
  courses.
- Lines of the learner's own are ordinary courses made while the app runs, one for each colour. They
  share the memory of a move with every bundled course that teaches it.
- The coach may call a move of such a line a mistake. Nobody has checked it.
- What the learner has an answer to is counted up to their fifth move. Later, too few games are known.

2026-12-28, made while building Phase 5:
- The squares of a board may be smaller than the 44 and 48 points that everything else to tap has.
  Eight of them have to fit side by side, which leaves 40 on the smallest phone. Moves can be typed
  instead. The tests skip the squares, and nothing else.
- A board with hidden pieces tells a screen reader the names of the squares only.
- Dropped from section 4.12 of the plan: a text size inside the app, because the phone has one and the
  app follows it, and "time spent", because time is no sign of learning.
- The backup an iPhone or iPad makes of itself holds the learner's data, like that of any app. Leaving it out
  would cost people their progress with a lost phone. The app says so, and says of itself only that it sends
  nothing. On Android the data stays out of cloud backups.
- Every move on a board that was not made there by hand is read out by a screen reader, also those a lesson plays
  for the learner.
- On a tablet the app gets a rail, wider pages and the board beside the words. Two panes for lists are
  left out: they would double the ways through the app and teach nothing.

Open, for the owner before any build is handed out:
- A release signing key for Android. The release build still uses the debug key. The key is the owner's
  secret and never goes into this repository.
- Decided on 2026-12-28: the application id stays `com.ubai.tabiya`, and Android keeps the test key for
  now.
