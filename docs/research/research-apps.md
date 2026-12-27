# Chess learning / opening apps: comparison (researched 2026-12-27)
Sources were read through a summarising fetch tool: re-check exact wording and prices before quoting. "UNVERIFIED" = seen only in a search summary, a competitor/third-party page not opened, or not documented. Reddit searches returned no threads; complaints come from store reviews.
Short URL keys: L-US=https://apps.apple.com/us/app/lotus-chess-opening-trainer/id6738741464 ; L-REV=https://apps.apple.com/us/app/lotus-chess-trainer/id6738741464?see-all=reviews ; LI=https://raw.githubusercontent.com/lichess-org/mobile/main/lib/src/model ; LI-AS=https://apps.apple.com/us/app/lichess/id1662361230

## 1. Lotus Chess (developer Lotus Chess UG (haftungsbeschraenkt), two brothers who earlier built Math42) - L-US
- Identity: taken to be the product meant (only opening-learning app found under the name). "Chess Offline - Lotus Chess AI" is a different app by Hai Nam Trinh (Stockfish, 3 levels) - https://apps.apple.com/us/app/id6754170743
- Content: 150+ openings for both colours from 100M+ games, 150+ beginner "Foundations" lessons, 60+ endgame lessons, 100k+ puzzles, game analysis; beginner to ~2300 - L-US
- Loop (reconstructed from listing/reviews; no official doc): assigned or added courses, lines trained in sections (tabs Course / Crushing / Variations), "Make the move you learned", flashcard positions - L-US, L-REV
- Openings: connect Chess.com/Lichess for a course from your own games; book icon explains a line move by move - https://apps.apple.com/ph/app/lotus-chess-opening-trainer/id6738741464
- Memory: flashcards, streaks, daily plan. No spaced-repetition algorithm documented in anything read - L-US, L-REV
- Quizzes: three-answer lesson quizzes; puzzles. Bots: "human-like engine" for endgame positions; online play added 4.0.7; no level list found - L-US
- Offline: opening and endgame lessons work offline; rest not stated - L-US
- Price: free tier (part of Foundations/Endgames, 2 sections per opening, 10 puzzles + 1 analysis/day); IAP $7.99-9.99/month, $49.99-69.99/year. Rating 4.8 (~1.2K iOS) - L-US
- Praise: more intuitive than Chessable, targets weak spots, beginner-friendly, little upselling - L-REV
- Complaints: rote memorising without "why"; flashcards drop you mid-line; no list of learned moves; rigid (cannot mix variations across openings); starter courses unremovable; no phone/iPad sync - L-REV

## 2. Lichess mobile (Flutter, free, open source, no ads) - LI-AS
- Contents: play, puzzles, Puzzle Storm, lessons, practice, Stockfish analysis, opening explorer, offline and online bots, studies, broadcasts - LI-AS
- Offline: Practice content is a bundled asset ("fully offline") - LI/practice/practice_repository.dart
- Offline: puzzle batches stored locally per theme or opening - LI/puzzle/puzzle_batch_storage.dart
- Learn (basics): progress stored in local SQLite - LI/learn/learn_progress.dart . UNVERIFIED: that lessons run fully offline (likely, stage definitions are in app code)
- Studies: repository is all network calls, no local cache in that file - LI/study/study_repository.dart
- Coordinate trainer exists - https://api.github.com/repos/lichess-org/mobile/contents/lib/src/view . UNVERIFIED: works offline
- Bots: Stockfish 12 levels (default 4; weakening by skill, MultiPV, search time) and Maia in 10 rating bands 1100-1900 and 2200; only maia-1500 (~1.3 MB) is bundled, others downloaded on demand - LI/engine/opponent_level.dart (main branch; may be ahead of the released build)
- Offline computer game: casual and practice modes; practice judges every move by drop in winning chances, suggests best/alternative move, takeback, cycling hints (origin square) - LI/offline_computer/offline_computer_game_controller.dart
- Maia offline opponent released in 0.29.1 with Stockfish 19 - LI-AS
- Openings teaching: explorer, opening puzzles, studies; no spaced-repetition opening drill listed - LI-AS. Price: free - LI-AS
- Praise: free, feature-rich, study tools. Complaints: steep learning curve, weak help, per-move lag on iOS, confusing navigation - LI-AS
- UNVERIFIED (old forum threads): cannot create studies/chapters in app - https://lichess.org/forum/lichess-feedback/missing-feature-in-the-new-lichess-app

## 3. Chess.com app - https://apps.apple.com/us/app/chess-play-learn/id329218549
- All-in-one: lessons, 1M+ puzzles, 100+ bots, game review; offline play vs computer and offline analysis - same URL
- UNVERIFIED: offline lessons/puzzles/review (no official page found; third party says they need network) - https://chessdir.app/guides/does-chess-com-work-offline
- Openings: opening library/explorer and lessons - https://support.chess.com/en/articles/8562418-what-does-each-level-of-premium-membership-get-me
- Chess.com also has MoveTrainer "Courses" with the same 8-step ladder as Chessable (article 2025-05) - https://support.chess.com/en/articles/10319322-how-does-the-spaced-repetition-scheduling-work ; as of 2025-01 courses were web-only (phone: use browser), not in the app - https://support.chess.com/en/articles/10319328-can-i-learn-my-courses-on-the-chess-com-mobile-app (UNVERIFIED: still true)
- Free: 1 extra lesson/day, 3 puzzles/day, 1 game review/day, 1 Coach game/month, 20+ bots; Gold: unlimited lessons/puzzles, 100+ bots; Platinum: unlimited review; Diamond: coach explanation on every move - support 8562418 URL above
- Price: IAPs ~$4.99-119.99 across tiers. Rating 4.8 (~1M) - app URL
- Praise: puzzles, move-by-move review, clean layout. Complaints: reasonable moves flagged as mistakes, hard PGN export, login issues; a reviewer asks for a book-move opening trainer - app URL

## 4. Chessable (MoveTrainer)
- UNVERIFIED (competitor pages): MoveTrainer free, courses bought separately - https://chessdrive.io/blog/chessable-review-and-alternatives
- Loop: learn mode (moves + explanations), then quiz; a wrong quiz move returns you to it, full text shown after the first pass; learn can be skipped - https://support.chessable.com/en/articles/9043265-what-is-the-quiz-course-option
- Spaced repetition: 4h, 1d, 3d, 1w, 2w, 1mo, 3mo, 6mo; a miss returns that move to level 1; per-move timers - https://support.chessable.com/en/articles/9043598-how-does-the-spaced-repetition-scheduling-work
- UNVERIFIED (search summaries): overstudy (early review, no XP, miss still resets) - https://support.chessable.com/en/articles/9043591-what-is-overstudy ; whole-variation vs randomized review - https://support.chessable.com/en/articles/9047490-review-whole-variation-vs-randomized ; soft fail on a good alternative move
- Bots: UNVERIFIED (none documented). Offline: courses and videos downloadable (post updated 2024-08) - https://www.chess.com/blog/Chessable/get-ahead-with-the-chessable-app . UNVERIFIED: requires PRO
- Price UNVERIFIED: PRO $11.99/month or $74.99/year - chessdrive URL above
- Praise: content quality, spaced repetition, free material. Complaints (mostly 2021-2024): crashes, lost progress, logouts, downloads not opening offline, app lacks web features - https://apps.apple.com/us/app/chessable-study-chess-smarter/id1523279049?see-all=reviews&platform=iphone

## 5. Chessbook - https://apps.apple.com/us/app/chessbook-master-openings/id6466343415 , https://chessbook.com/
- Repertoire builder + trainer: coverage per opening, gaps ranked by frequency at your rating, transpositions, review of your Lichess/Chess.com games, master-game stats, engine eval, middlegame plans - both URLs
- Loop: build repertoire, spaced-repetition drill, play vs "Oxi" bot imitating players at your rating - https://chessbook.com/
- Memory: per move, not whole line; move order shuffled across transpositions - https://saychess.substack.com/p/an-interview-with-marcus-buffett
- Quizzes: line drills, guess-the-move on model games. Bot levels: rating-matched, no list - https://chessbook.com/ . Offline: UNVERIFIED (not stated by store or site)
- Price: free up to 400 moves (store; site says 200), Pro $7.99/month or $79.99/year. Rating 4.9 (~2.3K) - store URL
- Praise: builder, spaced repetition, practical. Complaints: sparse or inaccurate explanations, unclear getting started, not for beginners - store URL

## 6. Other opening trainers
- Chessreps: Learn (moves + author notes), Practice (no hints, FSRS), Drill (random, streak ends on first miss), Time Trials, punish-the-blunder Puzzles, Arena (play vs real-game moves, rating from 950); $34.99/year web, 7-day trial; offline not stated - https://www.chessreps.com/about . UNVERIFIED app price $7.99/month, $49.99/year - https://apps.apple.com/app/id6744000612
- Listudy: free web trainer; play against PGN/study repertoire, weak moves recur, comments explain - https://listudy.org/en/blog/memorizing-chess-openings . UNVERIFIED: open source, no mobile app - https://chessdir.app/apps/listudy
- Chess Prep Pro (iOS/Android): build/import repertoire, Blind Spot Finder, modes (whole, single line, Smart Train SRS, often-failed, new), most features offline, core free, repertoire difficulty levels, Stockfish - https://chesspreppro.com/ ; iOS $24.99/year or $59.99 lifetime, 4.5 (23); complaints: purchase not restoring, launch failure - https://apps.apple.com/us/app/-/id1606629475
- Chess Openings Trainer (Piero Toffanin): 3,000+ openings, 500 descriptions, explore on board, play vs AI, $6.99 lifetime, 3.9 (17); complaints: confusing navigation, outdated lines; offline not stated - https://apps.apple.com/us/app/chess-openings-trainer/id1602995561
- UNVERIFIED competitor claims of offline opening apps: ChessAtlas (iOS/Android, FSRS), Caissio (Android, no account, FSRS-6), PGN Trainer (iOS, on-device) - https://chessatlas.net/ , https://caissio.app/en/blog/chess-opening-trainer-apps/ , https://apps.apple.com/gb/app/pgn-trainer-chess-openings/id6757391707

## 7. Duolingo Chess
- Beginner course to ~1500: ~75% puzzles (guided to open-ended), mini and full matches vs coach Oscar, spaced repetition brings tactics back; play friends or similar-Elo players - https://blog.duolingo.com/chess-course/
- Openings: none mentioned in that description. Level selection: blog says no placement test (at launch); UNVERIFIED later "Start from scratch / Find my level" - https://www.duolingo.com/learn
- Feedback: correct move highlighted with confirmation (blog). Game Review (iOS/Android): good moves, missed opportunities (replayable exercises), mistakes with the concept explained; earns XP - https://blog.duolingo.com/chess-game-review/
- UNVERIFIED: any lesson counts to the streak; offline behaviour; current pricing/limits
- UNVERIFIED complaints (aggregator): Oscar chatter, Elo swings, lag, mostly tactics - https://unstar.app/blog/duolingo-chess-oscar-elo-unfair-lag-pieces-not-moving-reviews-2026

## 8. Learn Chess with Dr. Wolf (Chess.com) - https://apps.apple.com/us/app/learn-chess-with-dr-wolf/id1353041020
- Coached game: comments each move, flags oversights, speaks (4 personalities), revisits mistakes; lessons incl. openings (count stated as 30+, 40+, 50+) - same URL, https://learnchesswithdrwolf.com/
- Memory: mistakes return via spaced repetition - https://learnchesswithdrwolf.com/ . Levels adjustable ("Advanced"/"Expert" in reviews). Onboarding choice not documented. Offline: UNVERIFIED (release note implies play could stall without connection)
- Price: 3 coached games free; ~$5.99-6.99/month, $39.99-49.99/year. Rating 4.8 (~27K) - store URL
- Praise: patient tone, voice, beginner-friendly. Complaints: hints give the move not why, erratic strength, big Advanced-to-Expert gap - store URL

## 9. Magnus Trainer / Play Magnus
- Magnus Trainer is still listed on the US App Store (seller Chess.com), free + monthly/yearly/lifetime, 250+ premium lessons, "lives", 4.8 (~13K), last version 2021-04-30 - https://apps.apple.com/us/app/id1097863089 . A third-party site says it was removed in 2024; the live listing contradicts that. Offline and opening mechanics: UNVERIFIED
- UNVERIFIED: Play Magnus app listed, maintenance only - https://chessiverse.com/compare/chessiverse-vs-play-magnus

## 10. Offline engine apps
- UNVERIFIED (search summaries) DroidFish (Android, free, open source): Stockfish/CuckooChess, adjustable strength, opening books, tablebases, PGN, blindfold; no drill trainer - https://fossdroid.com/a/droidfish.html , https://thechessworld.com/articles/cool-chess-things/droidfish-review/
- SmallFish (iOS): Stockfish 19 analysis, game review, books, tablebases, Chess.com/Lichess import, $4.99, no IAP/ads; levels and offline not stated - https://apps.apple.com/app/id675049147
- UNVERIFIED Chessis (Android): Stockfish analysis, opening list, Lichess import, offline unknown - https://www.bluestacks.com/campaign/com.chessimprovement.chessis/en

## Patterns worth copying (observation -> source)
- Per-move timers on a fixed ladder, or FSRS per line - Chessable 9043598; https://www.chessreps.com/about
- Staged modes: Learn (with notes) -> Practice (no hints) -> random Drill with streak -> play the opening for real - https://www.chessreps.com/about
- After the book ends, keep playing vs a rating-banded human-like opponent - https://chessbook.com/ ; LI/engine/opponent_level.dart
- "Punish the deviation" puzzles for moves that leave the line - https://www.chessreps.com/about
- Prioritise lines by frequency at the user's rating and show coverage - https://chessbook.com/
- Shuffle move order across transpositions so users learn positions - Buffett interview
- Verdict on every move with better move, takeback, stepwise hints - LI controller
- Turn missed chances in finished games into replayable exercises - https://blog.duolingo.com/chess-game-review/
- "Why" text on demand (Lotus has a book icon; complaints about missing why persist) - L-US, L-REV
- Ship lesson content as a bundled asset - LI/practice/practice_repository.dart

## Gaps (limited to what was read)
- Nearest competitor: Lotus already documents offline opening and endgame lessons, explanations, quizzes, beginner to ~2300 - L-US. NOT DOCUMENTED (not proven absent): offline levelled bot play and spaced repetition in Lotus
- No app read documents all of: offline + curated openings for beginner-to-advanced + explanations + spaced repetition + quizzes + levelled bot play. Lichess has the offline engine side but no listed opening drill - LI-AS
- Offline trainers with fuller documentation lean on build/import-your-own repertoire (Chess Prep Pro, Listudy), which assumes knowledge beginners lack - section 6
- "Why" explanations are a recurring complaint (Lotus, Chessbook, Dr. Wolf hints) - sections 1, 5, 8
- Context before a quizzed position and a browsable list of learned moves - L-REV
- Continuity across levels: Duolingo targets up to ~1500 with no openings described; a Chessbook reviewer calls it unfit for beginners - sections 5, 7
- Smooth difficulty steps: Dr. Wolf complaints of jumps and erratic strength - section 8
- Offline reliability: Chessable download failures and progress loss - section 4

## UX details
- Board interaction (tap vs drag, premove, animation): UNVERIFIED for all apps; needs hands-on testing
- Accessibility: VoiceOver board support claimed by Lotus Chess (L-US) and Lotus Chess AI (https://apps.apple.com/us/app/id6754170743)
- Wrong move: Chessable returns you to it and shows text (support 9043265); Lichess gives verdict + suggestion + takeback (LI controller); Chess Prep Pro has feedback sounds/icons and can hide the indicator (https://apps.apple.com/us/app/-/id1606629475); Listudy repeats the position (UNVERIFIED) - https://github.com/niklasf/listudy
- Hints: Lichess highlights only the origin square (LI controller); Dr. Wolf hints criticised for no reason given (store URL)
- Streaks: Lotus counts finished games (L-US); Chessreps drill streak + leaderboard (https://www.chessreps.com/about); Magnus Trainer uses "lives" rather than documented streaks (its store URL)
- Level selection: Lotus personalises from linked games (L-US); Chessbook uses your rating (https://chessbook.com/); Lichess offline lets you pick engine level or Maia rating (LI/engine/opponent_level.dart); Duolingo see section 7; Dr. Wolf none documented
- Friction to avoid: long sessions with no progress counter (Lotus review, PH listing) - https://apps.apple.com/ph/app/lotus-chess-opening-trainer/id6738741464 ; no pause after a line (Chessbook review, store URL)
