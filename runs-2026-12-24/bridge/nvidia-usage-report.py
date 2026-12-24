#!/usr/bin/env python3
"""NVIDIA usage report — own tracker summary (Akee, 2026-12-08).

Reads nvidia-usage.jsonl (written by route-proxy.py on every attempt)
and prints OpenRouter-style usage: per key, per day, success/error
counts, tokens, average latency, peak requests per 3 minutes.
Usage: python3 nvidia-usage-report.py [days]
"""
import json
import os
import sys
from collections import defaultdict
from datetime import datetime, timedelta

LOG = os.path.join(os.path.dirname(os.path.abspath(__file__)), "nvidia-usage.jsonl")
days = int(sys.argv[1]) if len(sys.argv) > 1 else 7
cutoff = datetime.now() - timedelta(days=days)

rows = []
if os.path.exists(LOG):
    for line in open(LOG, encoding="utf-8"):
        try:
            r = json.loads(line)
            ts = datetime.fromisoformat(r["ts_ist"]).replace(tzinfo=None)
        except Exception:
            continue
        if ts >= cutoff:
            r["_ts"] = ts
            rows.append(r)

if not rows:
    print(f"Last {days} din me koi usage record nahi hai.")
    sys.exit(0)

nv = [r for r in rows if r["route"] == "nvidia-optimizer"]
print(f"=== NVIDIA usage, last {days} din ({len(nv)} attempts) ===")
by_key = defaultdict(list)
for r in nv:
    by_key[r["key_index"]].append(r)
for k in sorted(by_key, key=lambda x: (x is None, x)):
    rs = by_key[k]
    ok = sum(1 for r in rs if r["status"] == 200)
    e503 = sum(1 for r in rs if r["status"] == 503)
    e429 = sum(1 for r in rs if r["status"] == 429)
    toks = sum(r["total_tokens"] or 0 for r in rs)
    lat = [r["latency_ms"] for r in rs if r["status"] == 200]
    avg = round(sum(lat) / len(lat) / 1000, 1) if lat else 0
    print(f"Key {k+1}: {len(rs)} attempts | safal {ok} ({ok*100//max(len(rs),1)}%) | "
          f"503={e503} 429={e429} | tokens {toks:,} | avg latency {avg}s")

by_day = defaultdict(list)
for r in nv:
    by_day[r["ts_ist"][:10]].append(r)
print("\nDin ke hisaab se:")
for d in sorted(by_day):
    rs = by_day[d]
    ok = sum(1 for r in rs if r["status"] == 200)
    toks = sum(r["total_tokens"] or 0 for r in rs)
    print(f"{d}: {len(rs)} attempts, safal {ok}, tokens {toks:,}")

# Peak requests per rolling 3 minutes (all keys together).
times = sorted(r["_ts"] for r in nv)
peak = 0
for i, t in enumerate(times):
    n = sum(1 for u in times[i:] if (u - t).total_seconds() <= 180)
    peak = max(peak, n)
print(f"\nPeak rate: {peak} req/3min (teenon keys mila kar)")

st = [r for r in rows if r["route"] == "freellmapi-student"]
if st:
    ok = sum(1 for r in st if r["status"] == 200)
    print(f"Student (FreeLLMAPI): {len(st)} attempts, safal {ok}")
