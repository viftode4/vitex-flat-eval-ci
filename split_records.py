import json, sys
# usage: split_records.py SHARD NSHARDS > shard_records.json
shard, n = int(sys.argv[1]), int(sys.argv[2])
recs = json.load(open("parsed_records.json"))
size = -(-len(recs) // n)
json.dump(recs[shard * size:(shard + 1) * size], sys.stdout)
