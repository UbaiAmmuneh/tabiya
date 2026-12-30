# How Tabiya is translated

The app teaches chess to players of all levels. Every text is written in English first. The other languages are
Arabic (`ar`), German (`de`), Spanish (`es`), French (`fr`), Hebrew (`he`), Hindi (`hi`), Italian (`it`),
Portuguese (`pt`), Russian (`ru`) and Turkish (`tr`).

## Files
- `content/words/en/<name>.txt` holds the sentences of one course or group of lessons, one numbered line each:
  number, tab, sentence. `common.txt` holds those that several files share. A program writes these files.
- `content/words/<language>/<name>.txt` holds the translation: the same numbers, a tab, the translated sentence.
- `content/words/<language>/GLOSSARY.md` holds the words that language uses, so that all files agree. Read it
  before you translate anything, and follow it.
- `app/lib/l10n/app_<language>.arb` holds the words of the screens. No `@` entries, they stand in the English file.

## What a sentence needs
1. **The same meaning, in natural words.** Write what a friendly coach would say to a beginner in that language.
   Short, plain sentences. Never word for word if it sounds translated. No extra explanations, nothing left out.
2. **Moves, squares and move numbers stay exactly as they are**, also in languages with other letters or that are
   read from right to left: `Nf3`, `...Bg4`, `4...Qg5!`, `O-O`, `e4`, `7.`. The app shows moves in the
   international letters (K Q R B N) in every language. Never add a move or square that is not in the English line,
   and never drop one. Write 0-9 for numbers. No invisible direction marks: a program adds them.
3. **Pieces, pawns and files are translated**: "the knight on c6", "the e-pawn", "the c-file" become what players of
   that language say. The letter of the file stays Latin: es "el peón de e", de "der e-Bauer".
4. **"You" is the learner**, "White" and "Black" are the players. Address the learner as the table says, and
   avoid forms that only fit one gender where the language offers a natural way.
5. **Quiz answers must not give themselves away.** Lines that begin with "It ..." are often answers to "Why this
   move?", and several stand under each other. Translate them all in the same style, about equally short, with no
   answer longer or more careful than the others.
6. **Titles** (short lines without a full stop) stay short titles without a full stop. Use the name of an opening
   that players of that language really use. If there is none, keep the usual international name.
7. **Not allowed** in a line: straight double quotes `"`, `{ } [ ] |` and tabs. Use the quotation marks of the
   language if you need some.
8. Length: about as long as the English. The text stands under a board on a phone.

| Language | Address | Notes |
|---|---|---|
| ar | Modern Standard Arabic, the general singular imperative | Digits 0-9. Prefer verbal nouns where they sound natural |
| de | du | Chess terms as in German clubs: Springer, Läufer, Turm, Dame, Rochade |
| es | tú | Neutral Spanish for Spain and Latin America |
| fr | tu | |
| he | No gender: plural imperative (פתחו) or infinitive (לפתח) | Digits 0-9 |
| hi | आप | Words players in India really use. English chess terms in Devanagari are fine: चेकमेट, कैसलिंग |
| it | tu | |
| pt | você | Brazilian Portuguese |
| ru | вы, small letter | |
| tr | sen | |

## Checks
In `packages/tabiya_content`:

- `dart run tabiya_content:words check es caro-kann` compares moves, squares, numbering and forbidden signs. Fix
  every line it names, then run it again until it says OK.
- `dart run tabiya_content:words build` writes the translated courses and lessons for the app, and proves that
  nothing but the sentences changed.

In the project folder: `python3 -I tools/check-arb.py es` does the same for the words of the screens.

The program cannot see whether a sentence is good or true. After the last fix, read your file once more next to the
English and look for: a changed meaning, White and Black mixed up, the wrong piece, "you" and the opponent
mixed up, a word that is not in the glossary.
