import json, os
# writes one records file per clip so each evaluate.py process scores exactly one clip
os.makedirs("per_clip", exist_ok=True)
for i, r in enumerate(json.load(open("shard_records.json"))):
    json.dump([r], open(f"per_clip/{i:03d}_{r['id']}.json", "w"))
