# Releasing Tabiya

What only the owner can do is marked **Owner**. Everything else is a command.

## Once
1. **Owner: make the source public.** The GPL gives everyone who gets the app a right to its source, so this
   comes before the first tester. Done on 2026-12-30: `github.com/UbaiAmmuneh/tabiya`.
2. The About page names that address (`sourceAddress` in `app/lib/settings/about_page.dart`). The release check
   reminds you as long as nobody else can open it.
3. **Owner: a place for the privacy page.** `store/privacy.md` in the public repository is enough. Both stores
   ask for its address.
4. **Owner: the Android key.** Make it, keep it out of the project, and keep a copy somewhere safe. Whoever
   loses it needs Google's help to publish an update.

       mkdir -p ~/.tabiya
       keytool -genkeypair -v -keystore ~/.tabiya/tabiya.jks -alias tabiya -keyalg RSA -keysize 4096 -validity 10000

   Then write `~/.tabiya/android-key.properties` with four lines: `storeFile=` (the whole path of the `.jks`),
   `storePassword=`, `keyAlias=tabiya` and `keyPassword=`. Without that file the build uses the test key and
   says so.
5. **Owner: how learners reach you.** The App Store asks for the address of a page with help, and wants a way to
   contact you on it: `store/support.md` in the public repository. The app links to it and to the privacy page, so
   neither may move. Play asks for an email address, and shows it to everybody.
6. **Owner: the accounts.** An app with the id `com.ubai.tabiya` in App Store Connect, and one in the Play
   Console. A new personal Play account has to run a closed test before it may publish: the Console says with
   how many testers and for how long.

## Every release
1. Raise `version` in `app/pubspec.yaml` (`1.0.0+2`: the number after the plus goes up with every upload) and
   `appVersion` in `app/lib/settings/about_page.dart`. A test keeps the two together.
2. Write `store/apple/whats-new.txt` and `store/play/whats-new.txt`.
3. Run everything, one after the other:

       tools/guard.sh light  bash -c 'cd packages/tabiya_core && ../../../flutter-3.50.4/bin/dart test'
       tools/guard.sh light  bash -c 'cd app && ../../flutter-3.50.4/bin/flutter test'
       tools/guard.sh heavy  tools/android-test.sh integration_test/all_test.dart
       tools/guard.sh heavy  tools/ios-test.sh integration_test/all_test.dart
       SIM='Tabiya iPad' tools/guard.sh heavy tools/ios-test.sh integration_test/all_test.dart
       tools/guard.sh heavy  tools/release-check.sh android
       tools/guard.sh heavy  tools/release-play.sh
       tools/guard.sh heavy  tools/edge-check.sh
       tools/guard.sh heavy  tools/startup-check.sh
       tools/guard.sh heavy  tools/release-check.sh ios

   No line may start with `FAIL`, and none with `BEFORE THE STORE`.
4. Commit, tag and push, so that the source of this very build is public: `git tag v1.0.0 && git push --tags`.
   Another build of the same version gets its number too: `v1.0.0-build2`.
5. Build what the stores take, in `app`:

       ../../flutter-3.50.4/bin/flutter build appbundle --release
       ../../flutter-3.50.4/bin/flutter build ipa --release --no-codesign

6. Make the pictures: `swift tools/make-store-pictures.swift`.
7. **Owner: upload.** The `.aab` from `app/build/app/outputs/bundle/release` in the Play Console. For the App Store,
   sign and check first, then upload:

       tools/guard.sh light tools/store-iphone.sh export
       tools/guard.sh light tools/store-iphone.sh upload

   Both hide the locked keychain of the project Daytide from Xcode for at most 90 seconds, so the owner says yes
   before each run. The texts and pictures are in `store/apple` and `store/play`, the answers to the questions in
   `store/answers.md`. Version 1.0.0 (1) went to App Store Connect on 2026-12-29
   and 1.0.0 (2) and (3) on 2026-12-30. (3) was submitted for review that day: in (1) the board can keep the pieces of the last puzzle, and (2) has
   the old icon.
   Apple sent it back the same day with guideline 2.1, "Information Needed": no fault in the app, but questions that it
   asks about new apps. It wants a recording from a real device with the newest system, which starts with opening the
   app, and written answers. They stand in `store/apple/review-notes.txt`, and go into the notes and into the reply.
   1.1.0 (4) took its place on 2026-12-31, with the reply (`store/apple/review-reply.txt`) and a recording made by
   `tools/film.sh`. After a reply, press Update Review on the page of the version first, then Resubmit.
8. The Android download, for people without Play: the APK that `release-check.sh android` built and `release-play.sh`
   played, copied to `tabiya.apk`.

       gh release create v1.1.0 tabiya.apk --verify-tag --latest --title "Tabiya 1.1.0" --notes-file notes.md

   The README links to `releases/latest/download/tabiya.apk`, so the file keeps its name and the release is marked as
   the latest. Always take this split build: its version code is 2000 higher than the number in `pubspec.yaml`, and
   Android refuses to install a lower one over it. Then download it through the link and compare the checksum.
9. **Owner: test, then publish.** Try the uploaded build itself first, through TestFlight and through Play's
   internal test.

## Known risk
The Free Software Foundation has said that Apple's terms do not fit the GPL. Chess apps under the GPL, among
them the one of Lichess, are in the App Store all the same. This is a decision of the owner and not legal
advice.
