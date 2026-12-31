#!/bin/bash
# fetch.sh gsap|music|chess|drums …: downloads what is not stored here, into fetched/. See README.md for why each is not.
#   gsap    the animation library, needed by final.sh (which calls this by itself)
#   chess   the 3D chess set, 510 MB, needed to render the 3D shots again
#   music, drums   the song and the 384 drum recordings, 158 MB, needed to mix the sound again
cd "$(dirname "$0")/.." || exit 1; mkdir -p fetched
get(){ curl -sSfL -m 120 -o "$2" "$1" && [ "$(shasum -a 256 "$2" | cut -d' ' -f1)" = "$3" ] || { echo "$2: not the expected file"; /bin/rm -f "$2"; exit 1; }; }
for w in "$@"; do case $w in
gsap) get https://cdn.jsdelivr.net/npm/gsap@3.15.0/dist/gsap.min.js film/assets/gsap.min.js 92bb9a96476f983d212a2bc4f54c889039c1696dd4461d40a736860938570fbb;;
music) get https://assets.mixkit.co/music/860/860.mp3 fetched/mk_860.mp3 2dc383991ca87f64bebd8d27478aaf7cde193f84570e0179aa118a4745b37a01;;
drums) awk '{print "url = \"https://raw.githubusercontent.com/sfzinstruments/virtuosity_drums/9f04cf9a734527edfbb0a4eee1f674e45bbf71bc/"$0"\"\noutput = \"fetched/drums/"$0"\""}' scripts/drum-samples.txt > fetched/drums.cfg
  curl -sSf --create-dirs --parallel --parallel-max 16 --retry 2 -K fetched/drums.cfg || exit 1;;
chess) python3 -I scripts/chess_set.py fetched || exit 1; mkdir -p fetched/tex
  # smaller copies of the pictures, enough for a film of 1080x1920
  for f in fetched/chess_set/textures/*.png; do b=$(basename $f _4k.png); case $b in *nor_gl) o="-vf scale=2048:2048:flags=lanczos -pix_fmt rgb48be";; *board_diff|*rough) o="-vf scale=2048:2048:flags=lanczos -pix_fmt rgb24";; *) o="-pix_fmt rgb24";; esac
    ffmpeg -v error -y -i $f $o fetched/tex/$b.png || exit 1; done;;
*) echo "unknown: $w"; exit 1;; esac; echo "have $w"; done
