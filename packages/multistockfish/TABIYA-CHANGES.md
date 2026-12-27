# Changes from upstream

This is `multistockfish` 0.7.1 from https://github.com/lichess-org/dart-multistockfish (GPL-3.0,
see `LICENSE`), copied and changed on 2026-12-27.

- Dropped the dependencies on `multistockfish_chess` and `multistockfish_variant`, so the app
  builds and ships one engine instead of three. Only `StockfishFlavor.light` works.
- The Dart code is unchanged.
