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
