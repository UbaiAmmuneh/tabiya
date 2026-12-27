# Stack research, offline chess teaching app (checked 2026-12-27)
Legend: raw/ = https://raw.githubusercontent.com/ ; gh/ = https://api.github.com/repos/ ; pd/ = https://pub.dev/api/packages/ (licence and platform tags at pd/X/score)
SF = raw/official-stockfish/Stockfish/sf_19 ; MSF = raw/lichess-org/dart-multistockfish/main

## A. Stockfish
1. Latest: Stockfish 19 (sf_19), 2026-09-05. gh/official-stockfish/Stockfish/releases/latest
2. GPL v3 or later. SF/src/search.h
3. No big/small pair any more: SF19 uses a single net. https://stockfishchess.org/blog/2026/stockfish-19/ ; MSF/README.md
4. Default net nn-1a298aa575a0.nnue = 98,511,183 bytes (93.9 MiB). SF/src/evaluate.h ; gh/official-stockfish/networks/contents/nn-1a298aa575a0.nnue
5. Lite option: multistockfish "light" = SF19 with a simpler feature set (p_hm), net cut from ~94 MB to ~1.1 MB and compiled in; needs no download to evaluate. MSF/pkgs/multistockfish_light/README.md
   Net file nn-61e7af4bb97d.nnue. MSF/pkgs/multistockfish_light/android/CMakeLists.txt . UNVERIFIED: its playing strength (no source found).
6. Networks repository licence CC0-1.0. gh/official-stockfish/networks
7. Options: Skill Level 0-20 (default 20); UCI_LimitStrength default false; UCI_Elo 1320-3190 (default 1320); Hash default 16 MB; Threads default 1. SF/src/engine.cpp ; SF/src/search.h
8. With UCI_LimitStrength on, UCI_Elo is converted to a level 0-19 that replaces Skill Level. Level <20 enables weakening: the move is picked at depth 1+int(level) by a statistical rule over root moves. SF/src/search.cpp ; SF/src/search.h
9. Source comment: "Skill 0 .. 19 now covers CCRL Blitz Elo from 1320 to 3190, approximately" (anchored to the Stash engine). SF/src/search.h
10. Makefile: armv8-dotprod target (-march=armv8.2-a+dotprod -DUSE_NEON_DOTPROD), apple-silicon target, "use NDK version r27c or later" for Android. No iOS or page-size text found. SF/src/Makefile
11. Lichess plugin Android arm64: -DUSE_NEON=8 -DUSE_POPCNT, no dotprod flag, -Wl,-z,max-page-size=16384. MSF/pkgs/multistockfish_chess/android/CMakeLists.txt ; MSF/pkgs/multistockfish_light/android/CMakeLists.txt
    iOS light podspec: iOS 12.0 minimum, -O3 -DUSE_NEON=8 (no dotprod), LTO excluded because it breaks .incbin net embedding. MSF/pkgs/multistockfish_light/ios/multistockfish_light.podspec
12. Google Play 16 KB: apps targeting API 35+ must support 16 KB pages on 64-bit; the page as fetched says updates are blocked from 2027-02-01. NDK r28+ aligns by default, r27 and lower need linker flags; AGP 8.5.1+. https://developer.android.com/guide/practices/page-sizes

## B. Flutter packages (version, date: pd/NAME ; licence, platforms: pd/NAME/score)
- multistockfish 0.7.1, 2026-11-26, GPL-3.0, Android+iOS. lichess-org; bundles SF19 and Fairy-Stockfish.
- stockfish 1.8.1, 2026-02-03, GPL-3.0, Android+iOS. Third party (ArjanAswal). UNVERIFIED: bundled engine version (README is silent). iOS target >=12.0: raw/ArjanAswal/stockfish/master/README.md
- dartchess 0.15.1, 2026-12-21, GPL-3.0, mobile, desktop, web. lichess-org, active.
- chessground 11.1.2, 2026-12-14, GPL-3.0, mobile and desktop. lichess-org, active.
- flutter_chess_board 1.0.1, 2021-11-23, BSD-2-Clause, all. Last push 2023-02-13, 18 open issues: gh/deven98/flutter_chess_board
- chess 0.8.1, 2023-10-11, BSD-2-Clause and MIT tags, all. Last push 2024-07-16: gh/davecom/chess.dart
- lc0 0.1.0, 2026-09-29, GPL-3.0, Android+iOS. lichess-org; Lc0 v0.32.1 in-process via FFI, CPU-only: https://pub.dev/packages/lc0
- multistockfish depends on multistockfish_light, _chess and _variant. MSF/pkgs/multistockfish/pubspec.yaml
- Flavors: light (~1 MB embedded), latestNoNNUE (net must be downloaded before evaluating), variants (Fairy-Stockfish). MSF/README.md
- Lichess mobile: yes, built with these. pubspec has multistockfish ^0.7.0, chessground ^11.1.2, dartchess ^0.15.1, lc0 ^0.1.0, flutter_onnxruntime ^1.9.0, sqflite ^2.4.5, flutter_riverpod ^3.5.0, Flutter 3.50.4; no drift. raw/lichess-org/mobile/main/pubspec.yaml . Licence GPL-3.0: gh/lichess-org/mobile
- Engine builds shipped: by dependency, the light, chess and variant builds, plus Lc0. UNVERIFIED: how it obtains the full net at runtime.

## C. React Native and KMP
- @udaychauhan/react-native-stockfish 0.5.2, 2026-04-21, npm licence MIT. https://registry.npmjs.org/@udaychauhan/react-native-stockfish . UNVERIFIED (search summary): built from Stockfish 17 sources.
- @loloof64/react-native-stockfish 0.3.3, 2025-10-09, MIT. https://registry.npmjs.org/@loloof64/react-native-stockfish . Topics include stockfish-17, turbomodules, ios-untested: gh/loloof64/ReactNativeStockfish
- react-native-chessboard 0.2.0, 2026-06-06, MIT. https://registry.npmjs.org/react-native-chessboard . UNVERIFIED: New Architecture compatibility.
- chess.js 1.4.0, 2025-06-14, BSD-2-Clause. https://registry.npmjs.org/chess.js
- chessops 0.15.2, GPL-3.0-or-later. https://registry.npmjs.org/chessops/latest . UNVERIFIED: publish date.
- KMP: Axl-Lvy/Stockfish-Multiplatform, GPL-3.0, pushed 2026-12-07: gh/Axl-Lvy/Stockfish-Multiplatform . UNVERIFIED (search summary): bundles Stockfish 18, has a lite artifact. Compose board libraries not researched.

## D. Licensing (what sources say; not legal conclusions)
1. GNU FAQ: "Linking a GPL covered work statically or dynamically with other modules is making a combined work"; the GPL terms "cover the whole combination". https://www.gnu.org/licenses/gpl-faq.html
2. GPL v3 5(c): "You must license the entire work, as a whole, under this License to anyone who comes into possession of a copy." Section 6 allows object code "provided that you also convey" the Corresponding Source under its terms. SF/../Copying.txt = raw/official-stockfish/Stockfish/sf_19/Copying.txt
3. Same FAQ: programs communicating by pipes, sockets or command line are normally separate works, depending on the semantics exchanged (FAQ URL above). Fact alongside it: lc0 runs in-process via FFI (https://pub.dev/packages/lc0); multistockfish runs native threads (MSF/README.md).
4. dartchess and chessground are GPL-3.0 independently of the engine (B).
5. GPL v3 s.10 bars "further restrictions"; s.6 has Installation Information terms for User Products. raw/lichess-org/mobile/main/LICENSE
6. FSF position (about GPLv2, GNU Go, the App Store terms of that time): Apple's usage rules are further restrictions the GPL forbids. https://www.fsf.org/blogs/licensing/more-about-the-app-store-gpl-enforcement
7. Lichess ships on the App Store (developer LICHESS.ORG, 117.3 MB, free/libre open source). https://apps.apple.com/us/app/lichess/id1662361230
   Its LICENSE and COPYING.md (GPL v3 or later) contain no App Store exception. raw/lichess-org/mobile/main/COPYING.md . UNVERIFIED: the basis on which this is acceptable (no primary source found).
8. Another iOS example: stockfishchess.org recommends the SmallFish iOS app. https://stockfishchess.org/download/ . Its licensing approach was not researched.
9. Enforcement: Stockfish v. ChessBase, agreement announced 2022-11-18: ChessBase stops selling products containing Stockfish code, licence reinstated after one year, compliance officer. https://stockfishchess.org/blog/2022/chessbase-stockfish-agreement/
10. App Store guideline 2.5.2 bars downloading or executing code that changes features; 5.2 requires content you own or have licensed. https://developer.apple.com/app-store/review/guidelines/
11. Permissive engine: Caissa, MIT, pushed 2026-12-19 (gh/Witek902/Caissa). CCRL 40/15 3628 (4 CPUs, v1.26), Blitz 3745 (8 CPUs, v1.22); has a NEON aarch64 build (raw/Witek902/Caissa/master/README.md). UNVERIFIED: any mobile binding (none found); licence of its net training data.
    UNVERIFIED (search summary): cb2026, MIT OR Apache-2.0, ~3379 Blitz; default binaries include a GPL-3.0 tablebase crate (https://github.com/cjus/chessengine). Hobbes reported as MIT and similar strength to Caissa.

## E. Human-like play
1. Maia-1: GPL-3.0 repo; nine nets 1100-1900, 1.24-1.33 MB each, Lc0 .pb.gz, release v1.0 (2021-01-14). gh/CSSLab/maia-chess ; gh/CSSLab/maia-chess/releases
2. Maia-2: repo MIT, pushed 2026-12-02. gh/CSSLab/maia2 . UNVERIFIED: weights licence, weight sizes, official ONNX/TFLite/CoreML export (none found).
3. Maia-3: repo AGPL-3.0 (gh/CSSLab/maia3); 5M, 23M, 79M parameters plus 3M ablation (raw/CSSLab/maia3/main/README.md). 5M .pt = 20,968,049 bytes; no licence field in API metadata: https://huggingface.co/api/models/UofTCSSLab/Maia3-5M?blobs=true
   UNVERIFIED (search summary): weights licence unsettled (https://github.com/CSSLab/maia3/issues/28); community ONNX ~21 MB (5M), ~11 MB (5M fp16), ~313 MB (79M).
4. On-device: shipped. Lichess iOS 0.28.4 (Sep 17) added a Maia opponent for offline computer games (App Store page, D7). The repo's assets/maia holds maia-1500.pb.gz (1,259,887 bytes) and two books: gh/lichess-org/mobile/contents/assets/maia . UNVERIFIED (inference): it runs on the lc0 plugin.
5. Mobile Maia (F-Droid), AGPL-3.0-only, bundles Maia-3 79M, 442 MiB, v2.8.0 (2026-12-16). https://f-droid.org/packages/com.dash1971.maia_chess/
6. UNVERIFIED: TFLite or CoreML route. A community LiteRT upload exists, contents unchecked: https://huggingface.co/ber4444/maia3-5m-litert

## F. Flutter, storage, state, spaced repetition
1. Flutter stable 3.50.4, Dart 3.14.4, 2026-12-21. https://storage.googleapis.com/flutter_infra_release/releases/releases_macos.json
2. drift 2.36.0, 2026-12-09. pd/drift
3. sqflite 2.4.8, 2026-12-18. pd/sqflite
4. isar 3.1.0+1 (2023-04-25), prerelease 4.0.0-dev.14 (2023-08-21): no release since. pd/isar . Fork isar_community 3.4.1, 2026-10-13: pd/isar_community
5. flutter_riverpod 3.5.0, 2026-11-06 (pd/flutter_riverpod); used by Lichess mobile. Popularity against other state libraries not researched.
6. fsrs (Dart) 2.0.1, 2025-06-20, MIT: pd/fsrs ; no push since (gh/open-spaced-repetition/dart-fsrs). FSRS-6 since package 2.0.0: raw/open-spaced-repetition/dart-fsrs/main/CHANGELOG.md . 21 parameters: .../dart-fsrs/main/README.md under the same raw/ prefix.

## Risks and gotchas
1. Engine, rules library and board library are each GPL-3.0 in the Lichess-style stack; the GNU FAQ applies GPL to the whole linked combination (D1-D4).
2. App Store and GPL: the FSF has objected, Lichess ships anyway, and no primary source found reconciles the two.
3. Offline: latestNoNNUE needs a net download; light does not. UNVERIFIED: whether the plugin accepts a bundled full net (UCI EvalFile exists).
4. Build time is not offline: the light CMake and podspec download the net from tests.stockfishchess.org if absent.
5. multistockfish pulls in three native builds including Fairy-Stockfish. UNVERIFIED: size impact, and whether depending on one sub-package avoids it.
6. UCI_Elo floor is 1320 on the CCRL Blitz engine scale, not a human rating. Skill Level 0 maps to about the same floor. The lowest Maia-1 net is labelled 1100.
7. SF19 terminates the process on invalid FEN or UCI input (release notes). UNVERIFIED: that this takes down an app running it in-process.
8. Lichess mobile engine builds set no dotprod flag.
9. 16 KB pages applies to every native library, including transitive ones.
10. Maia-3 is AGPL-3.0 code with unconfirmed weights licence; Maia-1 is GPL-3.0.
11. fsrs (Dart) and @loloof64 binding have had no recent pushes; flutter_chess_board and chess are stale.
12. @udaychauhan binding declares MIT while reportedly built from GPL Stockfish sources (the second half UNVERIFIED).
13. Lichess piece and image assets carry their own licences (GPLv2+, CC BY 3.0). raw/lichess-org/mobile/main/COPYING.md
