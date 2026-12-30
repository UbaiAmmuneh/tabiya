# Phase 5 design: ready for the stores

Goal: an app a stranger can install, use with any hand, eye or device, and trust with their progress. The
plan is `docs/PLAN.md`, sections 4.12, 9 and 11.

## Settings
Too long already, and fifty openings would make it endless. The page becomes a list of topics, each with its
current choice in one line:
- **Learning**: goal, minutes a day, how well to remember, find your level, openings (leads to the library).
- **Board and sound**: board colours (4), pieces (4 bundled sets whose licences fit), coordinates, how fast
  pieces move, sounds, vibration, typing moves.
- **Look**: like the phone, light, dark. Text follows the phone's own setting, so the app has none.
- **Reminders**, **Backup**, **About** (version, licences, where the source is, privacy in one sentence).

## Progress
A page behind the week track on Today. Everything on it is worked out from what is stored already.
- Openings: for each one, how many moves are new, fading, familiar and solid.
- Ratings over time: games against the computer and puzzles, as lines.
- Weak themes: puzzle themes with the lowest share solved, of those tried at least ten times. A tap
  starts puzzles on that theme.
- Reviews to come: how many moves fall due on each of the next seven days, counted as Today counts them.
- Milestones, drawn as stations on one line: real ones only, such as the first line, a whole opening, each
  level beaten, a rule group finished, 100 puzzles. They are derived, never pushed, and have no points.

## Sounds
Four short ones, made for this app with `tools/make-sounds.py`: move, capture, check, and done. Native
players (`AVAudioPlayer` in the ambient category, `SoundPool`), so they mix with music and obey the mute
switch. No package.

## Reminders
Off until asked for. The learner picks a time. Whenever the app is left, it plans one notification for each
of the next 14 days on which something falls due. The number in it is the one Today will show, worked out by
the same code, not a count of cards. Nobody who stops opening the app
hears from it for longer than that. No exact alarms, and no permission is asked before the switch is turned
on. On Android that needs `POST_NOTIFICATIONS` (asked for at run time from Android 13), a channel, a receiver, and
planning again after a restart of the phone and after an update of the app (`RECEIVE_BOOT_COMPLETED`). The
list of permissions in `tools/release-check.sh` is widened by exactly these, on purpose.

## Backup
One file, a copy of the database made with `VACUUM INTO`, saved where the learner says through the phone's
own file dialog. Restoring checks the file first: a SQLite file, ours (`application_id`), sound
(`integrity_check`), not from a newer version of the app. An older file is upgraded like an older app. Setting
`application_id` is version 7 of the database, with a test of the upgrade. All of that happens to the chosen
copy, on its own. Only then its contents take the place of the learner's, table by table in one transaction, so
that there is never half of it and no file has to be swapped under a running app.
Android's own cloud backup is switched off (`allowBackup="false"`), because the app promises
that nothing leaves the phone.

## Accessibility
- The board is 64 squares to a screen reader, each with its name, its piece and what a tap does ("e4, empty.
  Double tap to move here"). After a move of the opponent it is read out.
- Moves can be typed, on every board that takes moves: `Nf3`, `e2e4` or `knight f3`.
- Every screen: 200% text, contrast of 4.5, targets of 48, no meaning by colour alone, reduced motion.

## Tablets and landscape
A rail in place of the bottom bar from 840 points. Text columns stop at 640 points. The board stands beside the
words wherever there is room. `Info.plist` allows every orientation on an iPad, as the store requires.

## Store
- Icon and launch screen: one line of the map that draws a knight, with a station as its eye (since
  2026-12-30; before that a station on a line, on a board square). Light, dark and tinted for iOS, adaptive
  and themed for Android.
- Texts in English in `store/`: name, subtitle, description, keywords, what is new. Pictures made from
  the app by a script, for each size the stores ask for.
- Privacy: nothing is collected. Privacy manifest, data safety answers, export answer, a privacy page.
- Licences: every asset and package, in the app and in `docs/LICENCES.md`. Flutter's own page lists packages
  only, so the engines, networks, tables, puzzles, piece sets and the font are added to it.
- The source has to be public, with a tag for the build, before a build leaves the owner's devices (GPL).
- The name under the icon is "Tabiya" on both platforms. The app's own licence, and where
  the source is.
- Android release signing reads a key file outside the repository. Without one it uses the test key and
  says so.

## For the owner alone
Accounts, the signing key, making the repository public, uploading a build, inviting testers, sending it
to review. Everything else is prepared so that each is one step, written down in `docs/RELEASE.md`.

## Order of work
1. Board for screen readers and typed moves: it touches every screen.
2. Settings, sounds, looks. Then progress.
3. Reminders, backup.
4. Tablets, icon, store pages, licences, signing.
5. Everything on both platforms, review, `docs/RELEASE.md`.
