#!/bin/bash
# snap.sh <out.png> <columns> <times,comma>: exact moments of the edit on one sheet
cd "$(dirname "$0")/.." || exit 1; mkdir -p build; D=build/snap_$$; scripts/hf.sh snapshot --at "$3" --no-end -o $PWD/$D > build/snap.txt 2>&1 || tail -5 build/snap.txt
n=$(ls $D/frame-*.png | wc -l); r=$(( (n+$2-1)/$2 )); ffmpeg -v error -y -pattern_type glob -i "$D/frame-*.png" -vf "scale=${W:-300}:-1,tile=$2x$r:padding=6:color=0x888888" -frames:v 1 build/$1; /bin/rm -rf $D
