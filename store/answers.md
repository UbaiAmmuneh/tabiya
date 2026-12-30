# Answers to the questions of the stores

## App Store
- **Privacy**: data not collected. The app's own `PrivacyInfo.xcprivacy` says the same.
- **Encryption**: none. `ITSAppUsesNonExemptEncryption` is `false`, so no question is asked for a build.
- **Age**: no to every question. That gives the lowest rating.
- **Category**: Education. Second category: Games, Board.
- **Content of others**: yes, with the right to use it. The list is in the app under Settings, About Tabiya,
  Licences.
- **Sign-in for the review**: not needed.
- **Privacy policy**: `store/privacy.md` in the public repository. The app links to it under Settings, About Tabiya.
- **Support**: `store/support.md` in the public repository, linked from the same place.
- **Notes for the review**: the text in `store/apple/review-notes.txt`.

## Google Play
- **Data safety**: collects no data, shares no data. Nothing to encrypt in transit, nothing to delete on
  request, because the app sends nothing.
- **Advertising**: none.
- **Access**: all parts are open to everyone.
- **Audience**: 13 and older. An audience of children asks for further steps and brings nothing here.
- **Content rating**: reference, news or educational app. No to every question.
- **Category**: Education. Tags: chess, board game, puzzle.
- **Permissions**: `POST_NOTIFICATIONS` for the daily reminder, asked for when the learner switches it on, and
  `RECEIVE_BOOT_COMPLETED`, so that a planned reminder survives a restart. No exact alarms.
- **Pictures**: `play/icon.png` (512 x 512), `play/banner.png` (1024 x 500), and the pictures of the app.
