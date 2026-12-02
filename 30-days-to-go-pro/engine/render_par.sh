#!/bin/bash
# Parallel render: bash engine/render_par.sh <episode.json> <audio> <out.mp4> [workers]
set -e
EP=$1; AU=$2; OUT=$3; N=${4:-3}; D=$(dirname "$OUT")/.parts-$(basename "$OUT" .mp4)
mkdir -p "$D"; : > "$D/list.txt"
for k in $(seq 0 $((N-1))); do
  [ -s "$D/p$k.mp4" ] || PART=$k/$N node "$(dirname "$0")/render.js" "$EP" "$AU" "$D/p$k.mp4" > "$D/log$k.txt" 2>&1 &
  echo "file 'p$k.mp4'" >> "$D/list.txt"
done
wait
ffmpeg -v error -y -f concat -safe 0 -i "$D/list.txt" -i "$AU" -map 0:v -map 1:a -c:v libx264 -crf 22 -preset medium -c:a aac -b:a 160k -shortest -movflags +faststart "$OUT"
rm -rf "$D"; echo DONE
