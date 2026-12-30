# Changes from upstream

This is `chessground` 11.1.2 from https://github.com/lichess-org/flutter-chessground (GPL-3.0,
see `LICENSE`), copied and changed on 2026-12-27.

- Removed 38 piece sets and every board image. Several are licensed for non-commercial use only,
  and Flutter bundles all of a package's assets into the app.
- Removed the matching `PieceSet` values and `ChessboardColorScheme` constants.

Piece sets kept, with the licences recorded in Lichess's `COPYING.md`:

- cburnett: Colin M.L. Burnett, GPL-2.0-or-later
- merida: Armando Hernandez Marroquin, GPL-2.0-or-later
- rhosgfx: RhosGFX, CC0 1.0
- chessnut: Alexis Luengas, Apache-2.0
- fantasy: Maurizio Monge, MIT

- Board coordinates use the app font (Barlow) instead of Roboto, which iOS does not have.
- The pieces a pawn can become have a spoken name (`Chessboard.promotionLabel`).
- A screen reader gets the 64 squares of a board (`spoken_squares.dart`, `Chessboard.squareLabel`).
- A board that gets another controller shows its position at once and forgets what was chosen or held.
  Upstream kept the old picture until the new controller changed.
- Pieces of a set that is chosen while another is still being read are no longer left out.
- `promotion.dart`: the choices take raw touches instead of waiting for a gesture, because the app claims every
  touch on the board so that a finger at the edge of the phone does not go back to the last screen.
