<img src="store/play/icon.png" alt="A white line on red that draws a chess knight" width="96">

# Tabiya

Learn chess on your phone or tablet with no internet connection. For iOS and Android.

- **Openings**: 67 courses, with the reason behind every move, the other replies you can meet, and spaced review that
  brings a move back just before you would forget it
- **Play**: 20 levels, from a first game to full engine strength, with a coach that warns you before a bad mistake
- **Lessons and puzzles**: 121 lessons, 99,586 puzzles and 28 endings against perfect defence
- **Analysis**: Stockfish on the device, and statistics from 2.2 million games
- **Eleven languages**: English, Arabic, French, German, Hebrew, Hindi, Italian, Portuguese, Russian, Spanish and Turkish
- No account, no advertising, no data collected

<p>
  <img src="app/test/screens/lesson_light.png" alt="Learning the Italian Game move by move" width="200">
  <img src="app/test/screens/map_light.png" alt="An opening course as a transit map" width="200">
  <img src="app/test/screens/game_warning_light.png" alt="The coach warns before a mistake" width="200">
  <img src="app/test/screens/analysis_engine_light.png" alt="Analysing a position with Stockfish" width="200">
</p>

## Get it

**iPhone and iPad** (iOS 15 or newer): [Tabiya: Learn Chess in the App Store](https://apps.apple.com/app/id6853684803)

**Android** (version 7 or newer, 64-bit): [download tabiya.apk](https://github.com/UbaiAmmuneh/tabiya/releases/latest/download/tabiya.apk)

1. Open the link above on your phone and download the file.
2. Open the downloaded file. The first time, Android asks whether your browser may install apps: tap **Settings**, turn on
   **Allow from this source**, and go back.
3. Tap **Install**. If Play Protect offers to scan the app, let it.

To update, download the newest file and install it over the old one. Your progress stays. The app itself never goes online, so
it cannot tell you about new versions: press **Watch**, **Custom**, **Releases** at the top of this page to hear about them.

In Brazil, Indonesia, Singapore and Thailand, Android only installs apps of developers who are registered with Google. Tabiya
is not registered yet, so there you need the
[extra steps that Android offers](https://developer.android.com/developer-verification/guides).

The Android version has been tested on emulators and on real devices. Please
[tell us](https://github.com/UbaiAmmuneh/tabiya/issues) if something is wrong on yours.

## Building it
The app is made with Flutter 3.50.4. In `app`, run `flutter run` with a device or simulator connected. The commands for
tests and content are in `AGENTS.md`, how a release is made in `docs/RELEASE.md`, and the plan in `docs/PLAN.md`.

## Licence
Tabiya is free software under the GNU General Public License, version 3 or later (`LICENSE`).
Third-party parts and their licences are listed in `docs/LICENCES.md`. It is built with Stockfish, Leela Chess Zero, the
Maia networks and open data from Lichess, and is not affiliated with any of them.
