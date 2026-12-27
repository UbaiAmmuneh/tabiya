#!/bin/bash
# Builds the Stockfish that ships in the app as a program for this Mac: same source, same network,
# same flags. Bots must be measured on this one. The Stockfish from Homebrew carries a network a
# hundred times larger and plays differently.
cd "$(dirname "$0")/.." || exit 1
SRC=$PWD/packages/multistockfish_light/ios/multistockfish_light/Sources/multistockfish_light
OUT=$PWD/build/light-engine; mkdir -p "$OUT/obj"; rm -f "$OUT"/obj/*.o
export FLAGS="-std=c++17 -O3 -DNDEBUG -fno-exceptions -funroll-loops -DUSE_PTHREADS -DIS_64BIT -DUSE_POPCNT -DUSE_NEON=8 -I$SRC -I$SRC/nnue -I$SRC/StockfishLight/src" OUT
{ find "$SRC/StockfishLight/src" -name '*.cpp' ! -path '*/universal/*'; echo "$SRC/sfio.cpp"; } |
  xargs -P 4 -n 1 sh -c 'clang++ $FLAGS -c "$0" -o "$OUT/obj/$(basename "$(dirname "$0")")_$(basename "$0").o"' || exit 1
clang++ -O3 "$OUT"/obj/*.o -o "$OUT/stockfish-light" && echo "built $OUT/stockfish-light"
