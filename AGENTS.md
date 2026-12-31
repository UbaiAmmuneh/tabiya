# Working on Tabiya

Offline chess teaching app, Flutter, iOS and Android. Plan and decisions: `docs/PLAN.md`,
`docs/DECISIONS.md`. Phase results: `docs/PHASE-0.md` onwards. How courses and lessons are written:
`docs/COURSE-FORMAT.md`, `docs/LESSON-FORMAT.md`. How a release is made: `docs/RELEASE.md`.

## Rules
- The app must work with no network, always. No networking or analytics packages, no INTERNET
  permission in the Android release, and no downloads during a build of engine data.
- Test on simulators and emulators. The owner's iPhone may be used for this app only, and never with
  `integration_test`, which empties the app's database.
- The owner's Mac must never run out of memory. Run anything bigger than a unit test through
  `tools/guard.sh light` or `tools/guard.sh heavy`. Heavy jobs take turns with Daytide's.
- Nothing may run without end. Set `GUARD_MAX_SEC` to a few times what the job should take (40 minutes
  if not set), give long tests a `timeout`, and send output to a file you can read meanwhile. A test
  that hung once held the shared lock for 14 hours.
- Every taught move needs a true reason. Facts in lesson text are repeated as `[%claim ...]`.
  Nothing checks the sentences around them, so read those against the board yourself.
- Only use assets whose licence fits a GPL-3.0 app. Add them to `docs/LICENCES.md`.

## Commands
Flutter is pinned: `~/development/flutter-3.50.4/bin/flutter`.
- Core tests: `dart test` in `packages/tabiya_core`
- App tests: `flutter test` in `app`. Add `--update-goldens` only after looking at the new pictures.
- Course check: `dart run tabiya_core:check_course --engine ../../content/courses/*.pgn`
- Plans against every sensible reply: `dart run tabiya_core:try_plans ../../content/courses/*.pgn`. Run it on a
  new or changed course. The course check tries only the known and the best replies, and a plan can lose the
  queen to the second best one.
- Choosing lines: `dart run bin/scout.dart white "e4 e5 ..."` and `dart run bin/coverage.dart <courses>`
  in `packages/tabiya_core`. Engine checks take turns by themselves and share what they found.
- Lesson check: `dart run tabiya_core:check_lessons --engine ../../content/lessons/*.txt`
- Bot strength: `tools/build-light-engine.sh` once, then `dart run tabiya_core:calibrate --levels=6,7,8`
  in `packages/tabiya_core`. Never measure bots with Homebrew's Stockfish: its network is a hundred
  times larger than the app's. With 30 games a pair the result is only good to about 9 points.
- Bundled data: `dart run tabiya_content:build_database ../../content ../../app/assets/content.db`
  in `packages/tabiya_content`
- Everything on a simulator, with pictures in `app/build/shots`:
  `tools/guard.sh heavy tools/ios-test.sh integration_test/all_test.dart` (or `android-test.sh`). It
  holds the engines, the learner's journey, a game with its review, and many games in a row. One app
  is built for all of them; name a single file to run only that.
- To try the app by hand: `KEEP_SIM=1 tools/guard.sh heavy tools/install-simulator.sh`. A plain
  `flutter build ios --simulator` fails, because the engines have no code for Intel.
- Release build promises: `tools/guard.sh heavy tools/release-check.sh android` (or `ios`)
- Play the release app itself: `tools/guard.sh heavy tools/release-play.sh`. Every other device test
  runs a debug build.
- A finger at the edge of the board against Android's back gesture: `tools/guard.sh heavy tools/edge-check.sh`
- The owner's iPhone: `tools/guard.sh heavy tools/install-iphone.sh` updates the app on it and keeps its
  data. Never run `integration_test` there. To measure on it: `tools/phone-probe.sh`.
- A film of the app in use, as Apple's review asks for: `tools/film.sh build sim`, then `run sim`. It taps through the
  release or debug app from the outside (`tools/film/Film.swift`) and starts from the first run, so the app has to be
  empty. It writes into the app's data. On the owner's iPhone, copy `Documents/tabiya.sqlite` to the Mac first, put an
  empty one in its place, and afterwards put the copy back and compare it. Then `tools/film.sh remove`.
- The promo film: `promo/README.md`. `promo/scripts/final.sh` makes it again from what is stored there. Never commit the song by
  itself (`mk_860.mp3`, `band.wav`) or GSAP: their licences do not allow it, and `.gitignore` keeps them out.
- That a reminder really appears on Android: `tools/guard.sh heavy tools/reminder-check.sh`
- Icon and store pictures: `swift tools/make-icons.swift`, `swift tools/make-store-pictures.swift` (from the
  pictures in `app/test/screens`)
- Start-up time of the release app: `tools/guard.sh heavy tools/startup-check.sh`
- After editing a course or lessons: `tools/sync-content.sh`. Files named in `content/DRAFTS` stay out of
  the app. A name comes off that list once the file passed its check and somebody else has read it.
- After editing database tables: `dart run build_runner build` in `app`

The remote is `origin`, since 2026-12-30 a public repository in the owner's personal GitHub account: every commit is
published at once, so nothing private may go into one. The owner wants it up to date
at all times: `tools/hooks/post-commit` pushes after every commit. In a new clone, switch it on with
`git config core.hooksPath tools/hooks`. If it says `NOT PUSHED`, push by hand.

On this Mac `rm` and `cp` may ask for confirmation. Use `rm -f` and `/bin/cp -f` in scripts.
