#!/bin/bash
# Fetch only the original and mask clips of this shard from the public ViTeX-Dataset eval split.
set -e
python3 - > ids.txt <<'PY'
import json; r = json.load(open("shard_records.json"))
print("\n".join(x["id"] for x in r))
PY
mkdir -p eval-data/original_videos eval-data/masks
while read -r id; do
  for d in original_videos masks; do
    [ -s eval-data/$d/$id.mp4 ] || curl -fLsS --retry 3 "https://huggingface.co/datasets/ViTeX-Bench/ViTeX-Dataset/resolve/main/eval/$d/$id.mp4" -o eval-data/$d/$id.mp4
  done
done < ids.txt
cp shard_records.json eval-data/shard_records.json
