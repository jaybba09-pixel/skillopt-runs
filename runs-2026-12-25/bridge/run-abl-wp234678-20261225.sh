#!/usr/bin/env bash
cd ~/workspace/skillopt || exit 1
QLOG=akee-bridge/queue-abl-wp234678-20261225.log
echo "=== abl-wp234678 queue start $(date '+%F %T %Z') ===" >> "$QLOG"
probe() {
  ~/workspace/gemini-web2api/start.sh >/dev/null 2>&1
  python3 - <<'PYEOF'
import os, json, importlib.util, sys
base=os.path.expanduser("~/workspace/gemini-web2api")
spec=importlib.util.spec_from_file_location("gw", os.path.join(base,"gemini_web2api.py"))
g=importlib.util.module_from_spec(spec); spec.loader.exec_module(g)
g.CONFIG.update(json.load(open(os.path.join(base,"config.json"))))
raw=g.gemini_stream_generate("Reply with exactly: OK",3,0)
ne,he=raw.count("e6fa609c"),raw.count("56fdd199")
print(f"probe neon_echo={ne} helium_echo={he}")
sys.exit(0 if ne>=1 and he==0 else 3)
PYEOF
}
run_one() {
  local tag=$1
  echo "=== ablation $tag start $(date '+%F %T %Z') ===" >> "$QLOG"
  ~/workspace/services/on-demand.sh start freellmapi >> "$QLOG" 2>&1
  if ! probe >> "$QLOG" 2>&1; then echo "PROBE FAIL $tag — stopping" >> "$QLOG"; return 3; fi
  echo "proxy log lines before $tag: $(wc -l < akee-bridge/route-proxy.log)" >> "$QLOG"
  local t0; t0=$(date +%s)
  ./run-mixed-sleep.sh python akee-bridge/ablation-wp234678-20261225.py "$tag" \
    > "akee-bridge/ablation-$tag-20261225.log" 2>&1
  local rc=$?; local t1; t1=$(date +%s)
  echo "ablation $tag rc=$rc duration_s=$((t1-t0)) end $(date '+%F %T %Z') " >> "$QLOG"
  cp akee-bridge/answer-cache-kimi-compare-backup.jsonl akee-bridge/answer-cache.jsonl
  echo "kimi cache restored lines: $(wc -l < akee-bridge/answer-cache.jsonl)" >> "$QLOG"
  echo "proxy log lines after $tag: $(wc -l < akee-bridge/route-proxy.log)" >> "$QLOG"
  return $rc
}
for tag in wp234678; do
  run_one "$tag"; rc=$?
  if [ $rc -eq 3 ]; then echo "STOPPED probe fail at $tag" >> "$QLOG"; exit 3; fi
  if [ $rc -ne 0 ]; then
    echo "$tag rc=$rc, one resume attempt" >> "$QLOG"
    run_one "$tag"; rc=$?
    if [ $rc -ne 0 ]; then echo "STOPPED $tag failed twice rc=$rc" >> "$QLOG"; exit $rc; fi
  fi
done
echo "DONE $(date '+%F %T %Z')" >> "$QLOG"
