#!/bin/bash
# clips.sh: cuts the 3D shots and the app recordings to length, into film/assets
cd "$(dirname "$0")/.." || exit 1; A=film/assets; T=build/clips; /bin/rm -rf $T; mkdir -p $T
ENC="-an -r 30 -c:v libx264 -preset fast -crf 10 -g 1 -pix_fmt yuv420p -colorspace bt709 -color_primaries bt709 -color_trc bt709"
CM="scale=out_color_matrix=bt709:out_range=tv,format=yuv420p"
join(){ o=$1; shift; : > $T/$o.txt; for f in "$@"; do echo "file '$PWD/$f'" >> $T/$o.txt; done; ffmpeg -v error -y -f concat -safe 0 -i $T/$o.txt -c copy -movflags +faststart $A/$o.mp4; echo "$o $(ffprobe -v error -count_packets -show_entries stream=nb_read_packets -of csv=p=0 $A/$o.mp4)"; }
for x in s1:30 s2:60 s3:30 s4:60 s5:30 s6:30 s7:45 s8:75 s9:90 s10:75; do s=${x%:*}; ffmpeg -v error -y -i shots/$s.mp4 -frames:v ${x#*:} $ENC $T/$s.mp4 || exit 1; done
join open $T/s{1,2,3,4,5,6,7,8}.mp4; join close $T/s9.mp4 $T/s10.mp4
cut(){ ffmpeg -v error -y -i app/$2.mp4 -vf "select='between(n,$3,$(($3+$4-1)))',setpts=N/30/TB" $ENC $T/$1.mp4; }
cut t trap 0 195; join trap $T/t.mp4; cut m map 14 30 & cut r replies 12 30 & cut w warn 0 60 & wait; join lines $T/m.mp4 $T/r.mp4; join warn $T/w.mp4
i=0; P=""; for x in 112:15 152:15 228:8 268:7 344:8 420:7 496:8 572:7; do e=${x%:*}; n=${x#*:}; [ $n = 15 ] && b=$((e-37)) || b=$((e-35)); cut p$i puzzles $b $n; P="$P $T/p$i.mp4"; i=$((i+1)); done; join puzzles $P
i=0; ffmpeg -v error -y -i app/english.mp4 -frames:v 1 -vf 'scale=780:1688:in_color_matrix=bt709:in_range=tv,format=rgb24' $T/en.png; for l in en es fr de it pt tr ru he ar hi; do for k in 1 2 3 4; do printf -v f '%04d' $i; [ $l = en ] && S=$PWD/$T/en.png || S=$PWD/app/languages/${l}_line.png; ln -s $S $T/l$f.png; i=$((i+1)); done; done; ln -s $PWD/app/languages/hi_line.png $T/l0044.png
ffmpeg -v error -y -framerate 30 -i $T/l%04d.png -vf "scale=1170:2532:flags=lanczos,$CM" $ENC $T/lang.mp4; join lang $T/lang.mp4
/bin/rm -rf $T
