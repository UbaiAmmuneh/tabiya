# How a course is written

One PGN file per course in `content/courses`. Any chess program can open it. Each game in the file is
one chapter: a line of the opening, from the first move to a position with a clear plan.

Everything marked **checked** is proven by a program. The rest needs a person who plays chess well.

## Headers

The first chapter also describes the course: `CourseId`, `Course`, `Side` (white or black), `Order`
(place in the library) and `Summary`.

| Header | Meaning | Checked |
|---|---|---|
| `ChapterId`, `Chapter` | Its id, never changed once released, and its title | Unique |
| `Tier` | `starter`, `club` or `advanced` | |
| `Kind` | `punish` for a line that exploits a common mistake | Ends clearly better for the learner |
| `Risky` | `yes` for gambits. `unsound` for those that lose against the right answers, such as the Halloween Gambit. The app says so before the first move, and the `Idea` must not promise more | `yes` allows a loss of 110cp a move. `unsound` allows two moves of a chapter, counted where they are new, to lose up to 330cp |
| `Idea` | What the line is about, read before the first move | Moves in it are legal |
| `Plan` | What to do when the taught moves run out. The first sentence is the quiz answer, so it is one short idea | Moves in it are legal, and that sentence does not stand out by its length. When the opponent's best or a usual reply (at least one in twelve) makes the first plan move lose more than 120cp, a later sentence names that reply and the answer: "If White plays h3, step back to h5 first." The same when a common reply (a quarter of the games) makes that move impossible. What is plain needs no word: a check, a piece to take back, a piece that ran away. `try_plans` lists what every other sensible reply does. At most two such sentences in a plan: a more solid first move is better than a list of exceptions |
| `PlanMoves` | The plan's first moves, as if the opponent waited | Legal, and the first one is sound |
| `NotPlan1`, `NotPlan2` | `move \| a wrong plan \| why it is wrong` | The engine agrees the move is poor |
| `Structure` | The pawn structure in a few words | |

## Comments on moves

```
3. Bc4 { The reason, one sentence. [%claim attacks:f7] || More detail, shown on request. }
```

- Every move by the learner needs a reason of at most 150 characters. Details may have 420.
- Numbered moves in any text, such as `4...Qg5! 5. Nxf7 Qxg2`, are played out and must be legal.
  Write checks as `+` and mates as `#`. A move without a number, such as `...Bg4` or `Nxe5`, must be
  playable before or after the move the text belongs to. Black's moves start with three dots.
- `[%claim ...]` repeats each fact in the text in a form a program can test. A false claim stops the
  build. The list is in `packages/tabiya_core/lib/src/claims.dart`.
- `[%right claim | the reason as a short quiz answer]` and `[%wrong claim | a believable wrong reason |
  why it is wrong]` feed the quizzes. The right claim must be **true** and the wrong ones **false**.
  Every chapter needs one new move with a right reason and at least two wrong ones. All of them are
  written in the same style and length, or the right answer could be picked without knowing chess.
- `[%threat Nxe4 | what it does]` on the opponent's move says what they would play next.
- `[%cal Gc4f7]` and `[%csl Rf7]` draw arrows and circles.

A side move is a good alternative, or a mistake when marked `$2` (or `$4`). A mistake that the line
plays later becomes the quiz "which move comes first?".

## Commands

In `packages/tabiya_core`:

- `dart run tabiya_core:scout white "e4 e5 Nf3"` shows how common each reply is, what it threatens,
  and which moves and plans the engine calls good or bad.
- `dart run tabiya_core:coverage ../../content/courses/*.pgn` lists the replies people often play that a
  course does not teach an answer to.
- `dart run tabiya_core:check_course --engine ../../content/courses/*.pgn` checks everything above.
