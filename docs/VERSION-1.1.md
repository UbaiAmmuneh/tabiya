# Version 1.1

What the owner asked for on 2026-12-30, how it is built, and what is left.

## The board and the swipe back

A finger that starts on the board plays chess and nothing else. On iOS the board claims every touch, on Android it
tells the system which strip at the edge is its own (`packages/chessground`, `app/lib/ui/board.dart`,
`app/test/edge_test.dart`).

## Languages

English, Arabic, French, German, Hebrew, Hindi, Italian, Portuguese (Brazil), Russian, Spanish and Turkish, for screens,
lessons and all explanations. The app follows the phone unless another language is chosen in Settings, Language.

- Texts of the screens: `app/lib/l10n/app_<language>.arb`, checked by `tools/check-arb.py`. In Arabic and Hebrew
  `tools/isolate-arb.py` keeps moves in one piece.
- Sentences of courses and lessons: `content/words/<language>`, built into `app/assets/{courses,lessons}/<language>` by
  `dart run tabiya_content:words build`. Rules for translators: `docs/TRANSLATION.md`.
- Lines keep their numbers when sentences are added, so a translation is never lost.
- `app/test/languages_test.dart` opens the main screens in every language on two sizes of phone.
- Names of openings from the database stay English.

## Other replies

Beside every move of the opponent in every line, the app knows what else is played there, and the answer.

- `dart run tabiya_core:find_replies content/courses/*.pgn` looks at 2,379 positions. It takes the moves that at least 8 of
  100 players choose, the engine's first choice, mistakes that at least 3 of 100 make, and one trap; at most six for
  each position. For each it finds the answer (the move the course teaches, the usual move of the line where it is as
  good, or the engine's), what that wins, what the opponent threatens, and which natural answers lose. The result is
  `content/generated/replies.txt`. Run it again whenever courses change; what was looked at before is remembered.
- In the app a reply becomes a short line of its own (`app/lib/openings/reply_line.dart`). All its words come from facts
  that are proven on the board or by the engine's line, so they exist in every language at once.
- Learned replies are asked again in reviews and quizzes, count in the preparation figure, and are suggested on Today and
  after games in which the opponent played one. They do not count as lines of an opening.

## Gambits

Twelve new courses, planned in `docs/COURSE-PLAN.md`. Gambits that lose against the best answers say so before the first
move (`Risky: unsound`).
