#!/bin/bash
# final.sh: cuts and renders the film from what is stored here, and puts both soundtracks under it. About two minutes.
cd "$(dirname "$0")/.." || exit 1; set -o pipefail; mkdir -p build
[ -s film/assets/gsap.min.js ] || scripts/fetch.sh gsap || exit 1
scripts/clips.sh && python3 -I scripts/build.py && scripts/hf.sh lint 2>&1 | grep "error(s)" || exit 1
GUARD_MAX_SEC=900 ../tools/guard.sh light scripts/hf.sh render --quality delivery --crf 14 --video-frame-format png --workers 2 --no-best-effort --quiet -o "$PWD/build/film.mp4" || exit 1
mux(){ ffmpeg -v error -y -i build/film.mp4 -i "$1" -map 0:v -map 1:a "${@:3}" -movflags +faststart -metadata title="Tabiya" build/$2.mp4 && /bin/mv -f build/$2.mp4 $2.mp4; }
mux sounds/mix-drums.flac tabiya-promo-drums -c:v copy -c:a aac -b:a 320k || exit 1
# The mix with the Mixkit song may not be stored here by itself. Without a new one, the sound of the finished film is used again.
if [ -s build/band.wav ]; then mux build/band.wav tabiya-promo-music -c:v copy -c:a aac -b:a 320k; else mux tabiya-promo-music.mp4 tabiya-promo-music -c copy; fi || exit 1
ls -l tabiya-promo-*.mp4; echo FINISHED
