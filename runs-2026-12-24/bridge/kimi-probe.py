import json, sys, time, urllib.request, urllib.error
payload = {
    "model": "moonshotai/kimi-k3.1-pro",
    "messages": [{"role": "user", "content": "Reply with exactly: KIMI_ALIVE"}],
    "max_tokens": 16,
    "temperature": 0,
}
req = urllib.request.Request(
    "http://127.0.0.1:18910/v1/chat/completions",
    data=json.dumps(payload).encode(),
    headers={"Content-Type": "application/json", "Authorization": "Bearer local-proxy"},
)
t0 = time.time()
try:
    with urllib.request.urlopen(req, timeout=90) as r:
        body = r.read().decode(errors="replace")
        print(f"PROBE_HTTP {r.status} elapsed={time.time()-t0:.1f}s body={body[:1000]}")
except urllib.error.HTTPError as e:
    print(f"PROBE_HTTP {e.code} elapsed={time.time()-t0:.1f}s body={e.read().decode(errors='replace')[:1000]}")
except Exception as e:
    print(f"PROBE_ERROR {type(e).__name__}: {e} elapsed={time.time()-t0:.1f}s")
# Exit non-zero on purpose so run-mixed-sleep.sh does not clear answer-cache.jsonl
sys.exit(3)
