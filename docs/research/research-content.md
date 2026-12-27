# Offline chess teaching app: reusable content and teaching evidence (checked 2026-12-27)
"UNVERIFIED:" = no source confirms it. "Est." = my arithmetic. Pages were read through a summarising fetch tool; re-read licence files before shipping. Not legal advice.

## A. lichess-org/chess-openings
1. Licence CC0-1.0. TSV files a.tsv to e.tsv: `eco`, `name`, `pgn`; built `dist/` adds `uci`, `epd`. https://github.com/lichess-org/chess-openings
2. 3,704 rows (named lines, not unique names) in Lichess's Parquet mirror, CC0. Its 226 MB includes an `img` column. https://huggingface.co/datasets/Lichess/chess-openings
3. A third party quotes 3,900 lines (version difference not checked). https://datahub.io/commons/chess-openings
4. UNVERIFIED: (est.) text fields only, under 1 MB.

## B. Puzzle database
1. CC0; commercial use and redistribution allowed. 6,217,718 puzzles. https://database.lichess.org/
2. Fields: PuzzleId, FEN, Moves (UCI), Rating, RatingDeviation, Popularity, NbPlays, Themes, GameUrl, OpeningTags, DailyDate. https://database.lichess.org/
3. OpeningTags is set only for puzzles starting before move 20. https://huggingface.co/datasets/Lichess/chess-puzzles
4. The presented position is FEN after the first move; the solution starts at the second. https://lichess.org/forum/general-chess-discussion/how-to-use-the-puzzle-database
5. Compressed 311,006,374 bytes (.csv.zst, 2026-12-01 third-party mirror). https://github.com/hyruuk/boardgames-gym/releases/tag/lichess-puzzles-2026-12-01
6. UNVERIFIED: uncompressed about 1.1 GB (third-party README estimate). Parquet mirror: 885 MB, 6,157,341 rows (older snapshot). https://huggingface.co/datasets/Lichess/chess-puzzles
7. Est. bytes per puzzle: compressed 311,006,374 / 6,217,718 = 50. CSV: about 176 without OpeningTags, 224 with (counted on one sample row from https://huggingface.co/datasets/Lichess/chess-puzzles). Stripped row (FEN, moves, rating, theme bits) about 95.
8. Est. subsets (zstd / full CSV): 10k = 0.5 / 1.8 MB; 50k = 2.5 / 9 MB; 200k = 10 / 35 MB. An indexed SQLite file will be nearer the CSV figure or above.
9. Themes (https://raw.githubusercontent.com/lichess-org/lila/master/translation/source/puzzleTheme.xml):
   advancedPawn advantage anastasiaMate arabianMate attackingF2F7 attraction backRankMate balestraMate blindSwineMate bishopEndgame bodenMate castling capturingDefender collinearMove cornerMate crushing discoveredCheck doubleBishopMate dovetailMate equality kingsideAttack clearance defensiveMove deflection discoveredAttack doubleCheck endgame enPassant epauletteMate exposedKing fork hangingPiece hookMate interference intermezzo killBoxMate pillsburysMate morphysMate swallowstailMate triangleMate vukovicMate knightEndgame long master masterVsMaster mate mateIn1 mateIn2 mateIn3 mateIn4 mateIn5 middlegame oneMove opening operaMate pawnEndgame pin promotion promotePawnToQueenRookOrMinor queenEndgame queenRookEndgame queensideAttack quietMove rookEndgame sacrifice short skewer smotheredMate superGM trappedPiece underPromotion veryLong xRayAttack zugzwang

## C. Game databases
1. Monthly dumps are CC0; 8,410,854,903 standard games, 167 files, 2.67 TB. https://database.lichess.org/
2. 2026-11: 30.9 GB, 95,146,393 games. 2015-01: 286 MB. 2013-01: 17.8 MB, 121,332 games. https://database.lichess.org/
3. PGN headers include Result, WhiteElo, BlackElo (Glicko2), ECO, Opening, TimeControl, Termination; bots carry WhiteTitle/BlackTitle "BOT". https://database.lichess.org/
4. Derivation (method, build machine only): stream-decompress; drop bots and unwanted time controls; band by rating; replay first N plies; key each position by EPD (merges transpositions); count White win/draw/loss per move; prune rare positions. Ship only the aggregate. UNVERIFIED: aggregate 2-15 MB, depends on pruning.
5. UNVERIFIED: a fraction of one recent month is a practical and sufficient build input; old months are small but reflect old opening fashion.
6. Elite database: 2400+ vs 2200+ through 2021-11, 2500+ vs 2300+ from 2021-12, no bullet; 2023 months 62-77 MB. No licence stated. It cannot give statistics for lower bands. https://database.nikonoel.fr/
   UNVERIFIED: that it is CC0 by derivation.
7. Masters explorer database: NOT confirmed redistributable. No data licence or source list found; the repo licence (AGPLv3) covers code. https://github.com/lichess-org/lila-openingexplorer
8. The explorer API returned HTTP 401 to an anonymous request today. https://explorer.lichess.ovh/lichess
9. Lichess broadcast games (OTB events) are CC BY-SA 4.0: usable with attribution and share-alike. https://database.lichess.org/
10. No cleared public-domain master game collection was found. Lumbra's Gigabase is CC BY-NC 4.0, commercial use needs permission. https://lumbrasgigabase.com/en/
    UNVERIFIED: TWIC and PGN Mentor are personal/non-commercial (secondhand, https://github.com/GuessTheMoveLive/guessthemove.live/issues/11). UNVERIFIED: Caissabase is CC0.
11. Public-domain books: Capablanca (1888-1942), Chess Fundamentals, PD in USA https://www.gutenberg.org/ebooks/33870 (est.: life+70 also expired). Edward Lasker (1885-1981), Chess Strategy, PD in USA https://www.gutenberg.org/ebooks/5614 ; est.: in life+70 countries (EU) protected until end of 2051, so avoid. Staunton-based Blue Book of Chess, PD in USA https://www.gutenberg.org/ebooks/16377
    UNVERIFIED: status of the Blue Book's later editor. Emanuel Lasker's manuals: not found on Gutenberg.
12. Selling Gutenberg text: remove all Project Gutenberg branding and licence text, otherwise a 20% gross-profit royalty applies. https://www.gutenberg.org/policy/license.html

## D. Syzygy tablebases
1. 3-5 pieces: 378 MB WDL + 561 MB DTZ, about 939 MB. https://github.com/syzygy1/tb
2. Generated table files "may be freely redistributed"; generator code GPL-2.0 (Stockfish-GPL interface files). https://github.com/syzygy1/tb
3. 3-4 pieces (35 WDL + 35 DTZ files), summed from listings: WDL 1,262,704 B; DTZ 3,083,376 B; total 4,346,080 B (about 4.3 MB). Small enough for mobile. https://tablebase.lichess.ovh/tables/standard/3-4-5-wdl/ and https://tablebase.lichess.ovh/tables/standard/3-4-5-dtz/
4. UNVERIFIED: licence of the probing code you would pick (not checked).

## E. Pieces, boards, sounds (lila licences: https://raw.githubusercontent.com/lichess-org/lila/master/COPYING.md)
1. CC0: rhosgfx. CC BY 4.0: kiwen-suwi, Firi. MIT: fantasy, spatial, celtic. Apache 2.0: chessnut.
2. CC BY 4.0 but listed under Lichess's "non-free" heading (check upstream): totoy, papercut.
3. cburnett: GPLv2+ in lila. The Wikimedia Commons original checked (white king) also offers BSD 3-clause, CC BY-SA 3.0, GFDL: source from Commons under BSD. https://commons.wikimedia.org/wiki/File:Chess_klt45.svg
   UNVERIFIED: the other 11 Commons files carry the same choice.
4. Copyleft (risk in a closed paid app): merida GPLv2+, mono GPLv2+, mpchess GPLv3+, letter/pirouetti/pixel AGPLv3+.
5. Non-commercial, exclude: california, staunty, maestro, caliente, cardinal, gioco, tatiana, fresca, icpieces, dubrovny, disguised, horsey, cooke, monarchy, anarcandy (CC BY-NC-SA 4.0); xkcd (CC BY-NC-SA 2.5).
6. Restricted freeware, exclude: alpha (personal non-commercial), leipzig, companion, chess7 ("freeware"), shahi-ivory-brown (no modification).
7. Boards: public/images/board AGPLv3+. Draw your own.
8. Sounds: public/sounds futuristic/nes/piano/sfx are AGPLv3+, lisp CC BY-NC-SA 4.0. "The other sounds in public/sound" (includes the standard folder) are under "non-free": do not reuse.
9. CC0 replacement: Kenney Interface Sounds, about 100 files. https://kenney.nl/assets/interface-sounds
   UNVERIFIED: any of them works as a move/capture sound (not auditioned).

## F. Store size limits
1. Apple: 4 GB uncompressed app; 500 MB total __TEXT. https://developer.apple.com/help/app-store-connect/reference/app-uploads/maximum-build-file-sizes/
2. iOS cellular prompt above 200 MB, user-configurable (2019 reporting). https://www.macrumors.com/how-to/download-large-apps-over-cellular-iphone-ipad/
   UNVERIFIED: that it is unchanged today (no current Apple page found).
3. Google Play (compressed download): base 500 MB; each asset pack 1.5 GB; modules + install-time packs 4 GB; on-demand/fast-follow 30 GB; warning on mobile data above 200 MB. https://support.google.com/googleplay/android-developer/answer/9859372
4. UNVERIFIED: (inference) for offline use, only install-time asset packs are suitable, since later delivery needs a network.

## G. Pedagogy
Evidence (general, not chess):
1. Practice testing and distributed practice were the two high-utility techniques of ten. https://pubmed.ncbi.nlm.nih.gov/26173288/
2. Best review gap grows with the retention interval (about 20-40% of 1 week, 5-10% of 1 year). https://pubmed.ncbi.nlm.nih.gov/19076480/
Chess:
3. Serious solo study was the strongest predictor of skill; activities explained about 40% of rating variance (correlational). https://onlinelibrary.wiley.com/doi/abs/10.1002/acp.1106
4. Opening knowledge rises with skill (about 1.25 ply per class); masters estimated to know about 100,000 opening moves (correlational). https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0026692
5. UNVERIFIED: no controlled trial of spaced repetition or "ideas vs lines" for openings exists. My searches found none.
Scheduler:
6. FSRS library ts-fsrs is MIT https://github.com/open-spaced-repetition/ts-fsrs ; benchmark log loss on 9,999 Anki collections: FSRS-6 0.3460, FSRS v4 0.3726, average baseline 0.3945 (recall prediction, not chess learning; its results table has no SM-2). https://github.com/open-spaced-repetition/srs-benchmark
Practice advice (vendor opinion, not evidence):
7. Group lines by pawn structure and learn plans so early deviations can be handled. https://shop.worldchess.com/blogs/news/how-to-study-chess-openings
8. UNVERIFIED: extend lines where your own games break down (search summary, page not pinned).
9. UNVERIFIED: no source found on drilling transpositions or on handling the learner's mistakes. Inference: treat a card as a position (EPD), not a move sequence.
Repertoire size (vendor opinion):
10. Three openings at all levels (White, vs 1.e4, vs 1.d4). Depth: under 1000 principles only; 1000-1400 4-5 moves; 1400-1800 8-10; 1800+ 12+. https://grandmastergains.com/guides/how-many-chess-openings-to-learn.html
11. Club level 6-8 moves with a written plan per line. https://checkmatex.app/blog/chess-opening-repertoire-how-many-lines-2026
12. UNVERIFIED: line counts (my guess, no source): beginner 10-20, intermediate 40-100, advanced 200+.
Popularity (third-party analyses of Lichess data):
13. Replies to 1.e4, 2022-2025 blitz/rapid/classical, at 600-799 / 1200-1399 / 1600-1799 / 2000-2199: e5 65.0/56.3/42.2/24.8%; c5 3.4/10.1/18.3/29.1; e6 5.3/7.4/10.0/12.5; c6 2.7/6.1/8.0/11.0; d5 10.3/9.6/9.5/8.1. https://www.chessreps.com/openings/what-players-play-by-rating
Items 14-16: ratings 400 -> 2500, underlying database not stated. https://chessiverse.com/resources/openings/move-trends
14. White: 1.e4 65.8 -> 44.6%; 1.d4 20.2 -> 34.5%; 1.Nf3 2.7 -> 10.4%.
15. Vs 1.d4: d5 55.5 -> 26.9%; Nf6 6.9 -> 53.0% (crosses about 2000).
16. After 1.e4 e5 2.Nf3 Nc6: Italian (3.Bc4) 36.3 -> 29.2%; Ruy Lopez (3.Bb5) 13.6 -> 46.0%; 3.Nc3 24.2 -> 10.7%.

## Recommended bundle (sizes are estimates unless cited above)
| Item | Licence | Size |
|---|---|---|
| chess-openings names/lines (A) | CC0 | <1 MB |
| 50k puzzles, spread over rating/theme/OpeningTags (B) | CC0 | 3-12 MB (200k: 10-45 MB) |
| Own per-band opening statistics built from a recent dump (C) | CC0 source | 2-15 MB |
| Syzygy 3-4 WDL+DTZ (D) | freely redistributable | 4.3 MB |
| Pieces: rhosgfx (CC0), plus cburnett from Commons (BSD) | CC0 / BSD | UNVERIFIED: <1 MB |
| Own board colours; Kenney sounds | own / CC0 | UNVERIFIED: <1 MB |
| Capablanca text, de-branded, optional | PD | UNVERIFIED: <5 MB with diagrams |
| FSRS library | MIT | UNVERIFIED: <1 MB |
| Total data, excluding app code and engine | | about 10-40 MB |

Exclude: lila boards and sounds, NC piece sets, masters explorer data, NC game collections, 5-piece tables. UNVERIFIED: a chess engine was out of scope; Stockfish is GPL, which would matter for a paid closed app.
