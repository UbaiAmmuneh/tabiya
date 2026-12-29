# Phase 5 results

Goal: an app a stranger can install, use with any hand, eye or device, and trust with their progress. Finished on
2026-12-29. The design is in `docs/PHASE-5-DESIGN.md`. What is left to do for a release is in `docs/RELEASE.md`.

| Question | Result |
|---|---|
| Can it be used without seeing the board? | Yes: a screen reader gets all 64 squares, hears the other side's moves, and moves can be typed. Tested by programs, not yet by somebody who relies on it. |
| Does it work with large text, on small screens and on tablets? | Yes: every screen is tested on the smallest phone with text at 200%, on a phone on its side, on a tablet, and read from right to left. 164 pictures are compared pixel by pixel, in light and dark and on tablets both ways up. |
| Does a reminder really appear? | Yes, on the Android emulator and on the iPhone simulator: with the app closed, the notification came within the planned minute on the iPhone, and 52 and 73 seconds after the planned time on Android. Android may let it wait a little to save the battery. Touching it there opens the app. |
| Can progress be saved and brought back? | Yes. A copy goes where the learner says. It is checked before it replaces anything, and copies of older versions are upgraded. |
| Does it keep its promise to work offline? | Yes: the Android app does not even have the permission to use the network, and the release check fails if that changes. |
| How large is it? | 46.3 MB to download for Android and 30.1 MB for iPhone. The plan allowed 150 MB. |
| Does the memory stay level? | Yes. In 75 seconds of playing without a pause it stayed at 340 to 368 MB on Android and 804 to 809 MB on the iPhone simulator, measured each time the engines had just closed. These are test builds, which need more than the release app. The level on the simulator depends on the Mac: one and the same version showed 625 MB on one day and 809 MB on the next. |
| Automated tests | 214 core tests and 335 app tests, together with those of the other phases. |
| On devices | Everything passed on the Android emulator and the iPhone simulator, on commit `d8b4b8c`: 12 journeys on each, both release apps, a clean install, and a game against the release app without a connection. After that only plans and sentences in four courses changed. |

## On a real phone
Measured on an iPhone 14 on 2026-12-29 with all 54 courses, with `tools/phone-probe.sh run app:60 150`.

| Situation | Memory the phone counts against the app |
|---|---|
| The app is open | 130 MB |
| Bots of every level play each other without a pause, and the coach looks on | About 300 MB, at most 406 MB |
| The engines have just been closed, five times in a minute and once at the end | 301 to 305 MB, once 397 MB: no growth |

Reading all courses takes 0.2 seconds there. The app was installed over the version of Phase 2, and everything the
learner had was still there.

## What a learner can do now
- See their progress: how well each opening is remembered, ratings over time, themes to work on, reviews to come.
- Choose board colours, pieces, speed, sounds, and light or dark.
- Be reminded of reviews at a time they choose. It is off until they ask for it.
- Keep a copy of everything, and bring it back on another device.

## Ready for the stores
Icon, launch screen, texts, pictures, privacy page, licences, and the answers to the stores' questions.
Android signs with the test key until the owner makes their own.

## Left out on purpose
- "Time spent" on the progress page: it says nothing about what was learned.
- A text size of the app's own: the device has one, and the app follows it.

## For the owner alone
Making the source public, the Android key, the store accounts, uploading, inviting testers. Each is one step in
`docs/RELEASE.md`.

## Problems found and fixed
- **Four faults for people who read from right to left:** moves on the analysis board ran the wrong way, a badge
  touched the name of its move, a date stood under the wrong end of a line, and move numbers changed place in the
  search. Only two screens had been tried that way before. Now all are.
- **The largest text had been tried at 160%.** At 200% everything fits too.
- **The mark on Android's launch screen lost the round ends of its line.** Android cuts it to a circle.

## Known limits
- Android was tried on the emulator only. Real Android phones of several makers are the best use of the first testers.
- An iPhone includes the learner's data in its own backup, unless the owner decides otherwise. The texts in the
  app say so.
- The app is in English only. Every text can be translated, and the screens already work from right to left.
