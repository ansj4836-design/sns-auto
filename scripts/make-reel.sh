#!/usr/bin/env bash
# 사용법: scripts/make-reel.sh <카드 폴더> <출력 mp4>
# 카드 이름은 card-1.jpg ~ card-N.jpg (1080x1350). 장당 2.5초, 1080x1920 세로 영상으로 만든다.
set -euo pipefail
DIR="$1"; OUT="$2"
N=$(ls "$DIR"/card-*.jpg | wc -l)
DUR=$(awk "BEGIN{print 2.5*$N}")
ffmpeg -y -loglevel error -framerate 1/2.5 -i "$DIR/card-%d.jpg" -f lavfi -i anullsrc=r=44100:cl=stereo \
  -filter_complex "[0:v]scale=1080:1350,pad=1080:1920:0:285:color=0x1F2A44,fps=30,format=yuv420p[v]" \
  -map "[v]" -map 1:a -c:v libx264 -crf 20 -c:a aac -t "$DUR" -movflags +faststart "$OUT"
