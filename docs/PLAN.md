# Offline chess teaching app: full plan (iOS and Android)

Working title: **Tabiya** (a chess word for a standard opening position). Name not yet checked for conflicts.
Researched 2026-12-27. Nothing is built or installed yet.

## 1. Decisions for you

The rest of the plan assumes the recommended answers.

- **D1. Open source or closed?** Recommended: open source under GPL-3.0.
  - Stockfish and the best Flutter chess libraries are GPL, so an app that includes them must publish its source.
  - Closed source means the Caissa engine (MIT, very strong, no mobile binding found), plus our own board and rules code, and no Maia-1 bots.
  - Open risk: the FSF has said Apple's store terms conflict with the GPL. Lichess ships there anyway. I found nothing that settles it, and this is not legal advice.
- **D2. Flutter or Expo?** Recommended: Flutter, although your other apps use Expo.
  - Lichess maintains the engine, board and rules packages for Flutter and uses them in its own app.
  - On React Native I found only small Stockfish bindings (one tagged "ios-untested"), so we would write the native engine module and most of the board.
  - Cost of Flutter: you can't reuse your Expo components or release scripts.
- **D3. Languages?** Recommended: English at launch, with every string translatable and right-to-left layout working from day one. Arabic follows as a full translation of the interface and courses.
- **D4. Who checks the chess teaching?** Recommended: I write it, automated checks verify it (section 6), and a strong player reads a sample before public release.
- **D5. First release?** Recommended: a private test build after Phase 2, and the stores after Phase 5.
- **D6. Price?** Recommended: free, no ads. The GPL does allow charging, but anyone could then build the app from its source.

## 2. What the other apps taught us

- **Lotus Chess**: 150+ openings, with opening and endgame lessons that work offline. Reviewers complain about memorising without "why", quizzes that start mid-line, no list of learned moves, and no mixing across openings.
- **Lichess**: free and excellent, with 12 Stockfish levels and Maia human-like bots offline. No opening memory trainer is listed, and reviewers find it hard to learn.
- **Chessable**: strong spaced repetition. Reviewers report crashes, lost progress and failing offline downloads.
- **Chessbook**: ranks lines by how often you will meet them and schedules each move separately. Reviewers say it is not for beginners and its explanations are thin.
- **Chess.com**: the broadest app, with lessons, 100+ bots and move-by-move review. Bots and analysis work offline. Free use is capped daily, and I couldn't confirm that lessons or puzzles work offline.
- **Chess Prep Pro**: the closest offline repertoire trainer, with spaced repetition and a blind-spot finder. You mostly build or import your own lines, which is hard for beginners.
- **Chessreps**: good stages (learn, practise, drill, punish mistakes, play).
- **Duolingo Chess and Dr. Wolf**: friendly for beginners. Duolingo's course description has no openings, and Dr. Wolf's hints are criticised for not saying why.
- **Our opening**: no app I read about documents all of these together: fully offline, all levels, explained openings, spaced repetition, quizzes and levelled bots.

## 3. Product principles

- Everything works in airplane mode, from first launch, forever.
- Every move we teach has a reason in plain words.
- Never drop the user into a position without showing how it arose.
- Teach first what the user will actually meet at their level.
- Ten minutes a day is enough to progress.
- No account, ads, tracking or energy limits.

## 4. Features

### 4.1 First run
- Choose: new to chess, know the rules, club player, or advanced.
- Optional placement test: about 12 adaptive puzzles and questions.
- Pick a goal (learn the rules, learn openings, stop blundering, prepare for tournaments) and daily minutes.
- Get a suggested starter repertoire: one opening as White, one against 1.e4, one against 1.d4.

### 4.2 Today
- One button starts a daily session: reviews due, one new line, a few puzzles.
- Shows the session length and progress, and can be paused at any point.
- Streak with rest days that don't break it.

### 4.3 Openings
- **Library**: all named openings in the Lichess list (about 3,700 entries), searchable by name, code or moves.
- **Courses**: 50 taught openings (section 5), each split into Starter, Club and Advanced depth.
- **Opening Map**: each opening drawn like a transit map. Moves are stations, variations are branches, transpositions are interchanges.
- Stations are coloured by how well you remember them, so the map is also your list of learned moves.
- **Explorer**: what people play in common opening positions and how it scores, by rating band. Rare positions and deep moves fall back to the engine.
- **My repertoire**: build from courses, the explorer, your games or a PGN file.
- **Coverage**: "you are ready for 82% of what you'll face", with the biggest gaps listed first.
- **Model games**: short annotated examples, only from sources we may redistribute.

### 4.4 How a line is taught
- 1. **Idea**: the goal, key squares, pawn structure and typical plan, in under a minute.
- 2. **Walk through**: play each move with an arrow and a one-sentence "why". Tap for more depth.
- 3. **Fading help**: replay with the piece hinted, then with nothing.
- 4. **Branches**: the opponent's other replies, most common at your level first.
- 5. **Punish it**: common mistakes and how to exploit them.
- 6. **Quiz**: a short mixed check.
- 7. **Play it**: a bot plays the line, then the game continues for real.
- 8. **Remember it**: the moves enter the review schedule.

### 4.5 Memory system
- Each card is a position plus the move to find, not a whole line, so transpositions are learned once.
- FSRS-6 schedules reviews. Default target is 90% recall, adjustable.
- Grades come from correctness, hints used and time taken. No self-grading buttons.
- Every review replays the lead-in moves first, which fixes the mid-line complaint about Lotus.
- A good move that isn't your repertoire move is a soft pass: "good, but your line is Bc4".
- A wrong move shows what it allows, then the reason for the right one, then a retry.
- Moves missed four or more times are re-taught with a new explanation.
- Reviews can cover one line, one opening, one colour or everything mixed.
- Evidence note: testing and spacing are well supported in general. I found no trial on chess openings, so the card design is our judgement.

### 4.6 Quizzes
- Find the move.
- Complete the line.
- Why this move? (choose the reason)
- Name this opening.
- What is the plan here?
- Punish the mistake.
- What is the opponent threatening?
- Match the pawn structure to the opening.
- Where does this piece belong?
- Good or bad move?
- Which move order avoids the trap?
- Blindfold: follow the moves without seeing the pieces.
- Speed drill: a timed run that ends on the first miss.
- Weekly exam across everything learned, with a report of weak spots.

### 4.7 Play
- 20 bot levels (target), from complete beginner to full engine strength (section 7).
- Choose colour, clock, starting opening or custom position.
- Clocks: none, bullet to classical, increment, custom.
- **Coach mode**: warns before a blunder, explains it, offers takebacks and three-step hints (area, piece, move).
- **Serious mode**: no help, and the result counts towards your in-app rating.
- Bots can be told to play a given opening, so you can rehearse against it.
- Two players on one device, with a flipping board.
- Unfinished games resume. All games are saved and searchable.

### 4.8 Game review
- Accuracy, evaluation graph and key moments.
- Moves labelled book, best, good, inaccuracy, mistake or blunder, based on lost winning chances.
- Plain reasons for common errors: hung piece, missed fork, missed mate, allowed pin.
- "You left your repertoire at move 6", with one tap to add or repair that line.
- Your mistakes become personal puzzles that return on a schedule.
- Limit: explanations come from rules and written content. There is no chat-style AI coach offline.

### 4.9 Lessons, beginner to advanced
- About 120 short interactive lessons. The number after each topic is a target.
- **Rules (12)**: pieces, check, mate, stalemate, castling, en passant, promotion, draws, notation.
- **First skills (10)**: piece values, safe captures, simple mates, opening principles.
- **Tactics (25)**: forks, pins, skewers, discovered attacks, deflection, sacrifices and more.
- **Mating patterns (15)**: back rank, smothered, Anastasia, Arabian, opera and others.
- **Strategy (25)**: weak squares, open files, good and bad pieces, pawn structures, planning.
- **Endgames (20)**: basic mates, king and pawn, rook endings (Lucena, Philidor).
  - With four pieces or fewer, the defence is perfect. Larger endings, including Lucena and Philidor, are practised against the engine.
- **Calculation (8)**: candidate moves, visualisation, defending.
- **Board vision (5)**: coordinates, square colours, knight routes.

### 4.10 Puzzles
- 100,000 bundled Lichess puzzles, spread across ratings and themes.
- Modes: adaptive mix, by theme, by opening, timed storm, streak, my mistakes.
- Own puzzle rating, with a review schedule for failed puzzles.

### 4.11 Analysis board
- Engine lines, evaluation bar, arrows, threats and adjustable depth.
- Variations, comments, position editor, and FEN and PGN import and export.
- Exact results for positions with four pieces or fewer.

### 4.12 Progress and settings
- Memory per opening, rating trends, weak themes, time spent, upcoming reviews.
- Achievements for real milestones, not taps.
- Backup and restore to a file you choose. No cloud.
- Optional review reminders, sent by the phone itself.
- Boards, pieces, sounds, haptics, animation speed, light and dark themes, text size.

### 4.13 Not in version 1
- Online play, accounts, sync, leaderboards, importing games by username, chess variants, video lessons, watch apps.

## 5. The 50 opening courses

- **White, 1.e4 (7)**: Italian, Evans Gambit, Ruy Lopez, Scotch, Vienna, King's Gambit, Four Knights.
- **White, 1.d4 (6)**: Queen's Gambit, London, Jobava London, Catalan, Colle-Zukertort, Trompowsky.
- **White, flank (3)**: English, Réti, King's Indian Attack.
- **White against the Sicilian (5)**: Open, Alapin, Smith-Morra, Closed and Grand Prix, Rossolimo and Moscow.
- **White against other replies (1)**: French, Caro-Kann, Scandinavian, Pirc and Alekhine in one course.
- **Black against 1.e4 (13)**: 1...e5 complete, Petrov, Philidor, Najdorf, Dragon, Accelerated Dragon, Sveshnikov, Taimanov and Kan, French, Caro-Kann, Scandinavian, Pirc and Modern, Alekhine.
- **Black against 1.d4 (12)**: Queen's Gambit Declined, Queen's Gambit Accepted, Slav, Semi-Slav, Nimzo-Indian, Queen's Indian, King's Indian, Grünfeld, Benoni, Benko, Dutch, Budapest and Albin.
- **Black against systems (2)**: London and similar, English and Réti.
- **Survival (1)**: traps and gambits, including Scholar's Mate, Fried Liver, Légal, Stafford and Englund.
- Target: about 600 taught lines, 6 to 20 per course. Starter goes 4 to 5 moves deep, Club 8 to 10, Advanced 12 or more.

## 6. How the teaching content is made and checked

This is the largest piece of work. The free opening data has names and moves but no explanations.

- **Choosing lines**: count real games by rating band from a recent Lichess monthly file (CC0), read as a stream on this Mac. Only the totals ship.
- **Writing**: I write original text for every taught move, plus an idea card and a plan card per line. Nothing is copied from other apps or books.
- **Format**: one annotated PGN per course plus a small settings file, so a reviewer can open it in any chess program.
- **Quiz material written with each line**: the plan, pawn structure, ideal piece squares, trap move orders, and believable wrong answers with the reason each is wrong.
- **Lessons**: the 120 lessons in 4.9 are written and checked the same way.
- **Automated checks that block a build**:
  - Every move is legal and every line reaches its stated position.
  - Full Stockfish on the Mac confirms each recommended move is sound. Gambits get a wider limit and a "risky" label.
  - Factual claims ("attacks f7", "pins the knight") are stored as tags and tested against the position.
  - Every taught move has a reason, within the length limit.
  - Every quiz has exactly one right answer, unless it is marked as having several.
  - One course never recommends two different moves in the same position by accident.
- **Human check**: a strong player samples each course (D4).

## 7. Engines and bot levels

- **Stockfish 19, light build**: a network of about 1 MB inside the app. Used for strong bots, hints, review and analysis.
- **Maia-1**: small networks (about 1.3 MB each) trained on human games. They make human-like mistakes. We ship three of the nine (1100, 1500 and 1900).
- **Levels 1 to 9**: Maia networks. Below level 8 the 1100 network strays from its favourite move more and more often, which gives beginners human-looking mistakes.
- **Levels 10 to 15**: Stockfish with its strength limit. **Levels 16 to 20**: Stockfish at full strength with a longer and longer think.
- **Changed after measuring (Phase 0)**: the plan had a weakened Stockfish for levels 1 to 5 and one Maia network per level for 6 to 14. Weakened engine play was close to random below about 1000, and the nine networks span only about 125 points when they play each other.
- **Calibration**: automated matches on this Mac. Each level should score 60 to 75% against the one below. Ratings are tied to the public Maia bots on Lichess, which have played hundreds of thousands of games against people, and are shown as approximate.
- **One engine manager**: the plugin allows one running copy of each engine type, so requests queue in order: bot move, hint, evaluation, review.
- Positions are validated before they reach the engine, because Stockfish 19 exits on invalid input.
- The engine stops in the background. It slows down when the phone is warm, low on battery, saving power
  or busy, and never plays or judges worse for it.

## 8. Architecture and technology

- **App**: Flutter 3.50.4, pinned for this project. Your existing 3.47.1 install stays untouched.
- **Board**: `chessground`. **Rules, FEN, PGN**: `dartchess`. **Engines**: `multistockfish` and `lc0`. All maintained by Lichess, all GPL-3.0.
- **State**: Riverpod. **Database**: SQLite through drift. **Scheduling**: `fsrs` (MIT, FSRS-6).
- **Two databases**:
  - Content: read-only, built on the Mac, replaced with each app update.
  - User: cards, reviews, games, repertoire, settings. Migrated, never overwritten.
- **Content records**: opening, course, line, position, taught move (reason, arrows, claims), quiz item, lesson, puzzle, move totals per rating band.
- **User records**: card (position, colour, move, schedule), review history, repertoire move, game, game review, puzzle attempt, lesson progress, daily activity, settings.
- User records point to positions and permanent content IDs, so a content update never loses progress.
- Positions are keyed by board, side to move, castling and en passant, so transpositions merge automatically.
- **Layers**: screens, then feature logic, then pure Dart chess and learning code, then storage and engines. The pure layer has no Flutter code, so it tests quickly.
- **Folders**: `app/` (the app), `content/` (course sources), `tools/` (content builder, checks, calibration), `docs/`.
- **Offline is enforced**: the Android release has no internet permission, no networking or analytics package is allowed, and engine networks are stored in the repo rather than fetched during a build.
- **Size**: about 20 to 50 MB of data including the Maia networks, plus app and engines. Budget: under 150 MB to download.
- **Minimum versions**: iOS 15 and Android 7 (Flutter's own minimum).

## 9. Design

- **Idea**: a transit map for chess openings. Each opening has its own line colour and code, and your knowledge lights up station by station.
- The map is the one bold element. Everything around it stays quiet.
- **Colour**: cool near-white and deep ink backgrounds, a blue-grey board, strong flat line colours. Right and wrong always use an icon and haptic as well as colour.
- **Type**: Barlow, a signage-style typeface, with aligned figures for moves and clocks (licence to be confirmed when bundled).
- **Tabs**: Today, Openings, Learn, Play, Analyse. Profile and settings sit at the top right.
- **Board first**: full width, placed within thumb reach, with explanations in a fixed area so the board never jumps.
- Tap-tap and drag both work. Legal moves, last move and check are always visible.
- Tablets and landscape show the board beside the map or notes.
- **Accessibility**: VoiceOver and TalkBack can read and play the board, moves can be typed, text scales, reduced motion is respected, line colours are safe for colour blindness.
- **Tone**: short, calm and specific. "This leaves your knight undefended", never "Oops!".

## 10. Assets and licences

- **Use**: Lichess openings, puzzles and game totals (CC0); rhosgfx pieces (CC0); cburnett pieces from Wikimedia (BSD option, each file to be checked); Kenney sounds (CC0); 3 and 4 piece Syzygy tables (4.3 MB, freely redistributable).
- **Make ourselves**: board colours, icons, lesson text, map artwork.
- **Do not use**: Lichess board images and sounds, non-commercial piece sets (staunty, california, maestro), masters game data, Maia-2 and Maia-3 networks (licences unclear).
- An in-app licences screen lists everything, with a link to the source code.

## 11. Build phases

Each phase ends with a working app on both platforms and a check from you.

- **Phase 0: prove the risky parts.** Each item has a pass mark and a fallback.
  - Light Stockfish beats every lower level and finds standard tactics in under 1.5 seconds. Fallback: bundle the full 94 MB network, which may take that space twice on Android because the engine needs it as a separate file.
  - Maia runs through the new `lc0` package (version 0.1.0) on both platforms. Fallback: our error model covers levels 6 to 14.
  - A round-robin between the Maia networks and fixed Stockfish levels shows clear steps in strength. Fallback: fewer Maia levels, and fewer than 20 in total.
  - Endgame tables load through the engine. Fallback: engine play only.
  - App size stays in budget although the engine plugin includes three builds. Fallback: a trimmed copy with one.
  - Data for 100,000 puzzles and opening totals stays under 40 MB. Fallback: fewer puzzles.
  - The board works on an iPhone simulator and an Android emulator (your decision: no real phone). How it feels under a finger and how fast it is on a phone stay open.
  - One Italian Game line works from idea to review.
- **Phase 1: opening trainer.** Teaching flow, memory system, quizzes, Opening Map, Today, and the first 8 courses: Italian, Ruy Lopez, Queen's Gambit, London, 1...e5, Sicilian Najdorf, Caro-Kann, Queen's Gambit Declined.
- **Phase 2: play.** 20 levels, calibration, clocks, coach mode, two-player, game review. Private test build.
- **Phase 3: learn.** Rules to advanced lessons, puzzles, endgames, placement test.
- **Phase 4: depth.** The other 42 courses, explorer, repertoire builder, coverage, analysis board.
- **Phase 5: release.** Accessibility pass, tablets, reminders, backup, store pages, licences, public source.

## 12. Testing

- Unit tests for scheduling, grading, transpositions, bot selection and review labels.
- Content checks (section 6) run on every change to a course.
- Screen tests in light, dark, large text and right-to-left.
- Full journeys on iOS simulators and Android emulators.
- **Airplane-mode test**: fresh install with no network, then every feature used once.
- Engine soak test: hundreds of games with no crash, leak or stuck move.
- Upgrade test: progress survives every database change.
- Targets: opens in under 2 seconds, smooth board animation, bot replies within 1.5 seconds on a mid-range phone.
- Android libraries meet Google Play's 16 KB memory page rule.

## 13. Main risks

- **Teaching quality**: a wrong explanation is worse than none. Handled by tagged claims, engine checks and a human reader.
- **GPL and the App Store**: unresolved (D1). Android is not affected by Apple's terms.
- **Beginner bots that feel fake**: handled by calibration and your own play testing.
- **New `lc0` package**: proved or replaced in Phase 0.
- **Scope**: this is large. Phases 1 and 2 alone make a useful app if you want to stop there.

## 14. What I need from you

- Answers to D1 to D6, or "go with the recommendations".
- Your phone for board feel and bot testing. An Android phone too, if you have one.
- A strong player willing to read sample courses, or your OK to go without one (D4).
- Later: Apple and Google developer accounts, the final name, and a public source repository.
- Go-ahead to create the project in `~/development` and add a separate Flutter 3.50.4.

## 15. Your request, mapped to the plan

- iOS and Android: sections 8 and 11.
- Players of all levels: 4.1, 4.9 and 7.
- Everything offline: sections 3, 8 and 12.
- All popular openings: 4.3 and 5.
- An engine like Stockfish, at various levels: 4.7 and 7.
- Interactive opening teaching that sticks: 4.4 and 4.5.
- Studying different lines: 4.3 and 4.4.
- Quizzes: 4.6.
- Comparison with Lotus, Lichess and others: section 2.
