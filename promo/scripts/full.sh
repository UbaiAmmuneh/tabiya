#!/bin/bash
# full.sh <shot:frames…>: renders shots at full size and replaces shots/<shot>.mp4. In parts of 30 pictures, so that each part has a
# short time limit and the lock is free in between. All of them, about 75 minutes:
#   s1:30 s2:60 s3:45 s4:60 s5:30 s6:30 s7:45 s8:75 s9:90 s10:75
cd "$(dirname "$0")/.." || exit 1
for x in "$@"; do s=${x%:*}; n=${x#*:}
  for ((a=1;a<=n;a+=30)); do b=$((a+29)); [ $b -gt $n ] && b=$n
    for try in 1 2; do NOISE=.01 MAX=430 scripts/r3d.sh $s 100 96 $a-$b; [ "$(ls build/shots/${s}_100 2>/dev/null | wc -l)" -ge $b ] && break; done
  done
  c=$(ls build/shots/${s}_100 | wc -l | tr -d ' '); echo "DONE $s $c of $n $(date +%H:%M)"
  [ "$c" = "$n" ] && ffmpeg -v error -y -framerate 30 -i build/shots/${s}_100/%04d.png -vf "scale=out_color_matrix=bt709:out_range=tv,format=yuv420p" -c:v libx264 -preset slow -crf 8 -colorspace bt709 -color_primaries bt709 -color_trc bt709 -movflags +faststart shots/$s.mp4
done
