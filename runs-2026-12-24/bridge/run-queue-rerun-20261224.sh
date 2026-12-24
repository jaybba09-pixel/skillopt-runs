#!/usr/bin/env bash
# Queue rerun 2026-12-24: iw, ws, ar, ccs — Neon teacher + auto:smartest student, user order 09:59 IST.
cd ~/workspace/skillopt || exit 1
QLOG=akee-bridge/queue-rerun-20261224.log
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
  local skill="$1" short="$2"
  echo "=== $skill start $(date '+%F %T %Z') ===" >> "$QLOG"
  if [ "$(wc -l < akee-bridge/answer-cache.jsonl 2>/dev/null || echo 0)" -le 32 ]; then cp akee-bridge/answer-cache-kimi-compare-backup.jsonl akee-bridge/answer-cache.jsonl; else echo "resume cache kept" >> "$QLOG"; fi
  echo "kimi cache lines: $(wc -l < akee-bridge/answer-cache.jsonl)" >> "$QLOG"
  ~/workspace/services/on-demand.sh start freellmapi >> "$QLOG" 2>&1
  if ! probe >> "$QLOG" 2>&1; then
    echo "PROBE FAIL $skill — stopping queue" >> "$QLOG"; return 3
  fi
  echo "proxy log lines before: $(wc -l < akee-bridge/route-proxy.log)" >> "$QLOG"
  python3 -c "
import sqlite3
con=sqlite3.connect('/home/hatch/workspace/freellmapi/server/data/freeapi.db')
print('freellm requests max id before:', con.execute('SELECT MAX(id) FROM requests').fetchone()[0])
" >> "$QLOG" 2>&1
  local t0; t0=$(date +%s)
  ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai \
    --tasks-file "akee-bridge/tasks-general-${skill}-general3x.json" --max-tasks 32 --progress \
    > "akee-bridge/neon-${short}-freellm-rerun-20261224.log" 2>&1
  local rc=$?
  local t1; t1=$(date +%s)
  echo "$skill rc=$rc duration_s=$((t1-t0)) end $(date '+%F %T %Z')" >> "$QLOG"
  cp akee-bridge/answer-cache-kimi-compare-backup.jsonl akee-bridge/answer-cache.jsonl
  echo "kimi cache restored lines: $(wc -l < akee-bridge/answer-cache.jsonl)" >> "$QLOG"
  return $rc
}
for pair in "isolated-workspace iw" "writing-skills ws" "agent-reach ar" "custom-connector-setup ccs"; do
  set -- $pair
  if grep -q "staged:" "akee-bridge/neon-$2-freellm-rerun-20261224.log" 2>/dev/null; then
    echo "skip $1 already staged" >> "$QLOG"; continue
  fi
  run_one "$1" "$2"
  rc=$?
  if [ $rc -eq 3 ]; then echo "QUEUE STOPPED probe fail" >> "$QLOG"; exit 3; fi
  if [ $rc -ne 0 ]; then
    echo "cycle $1 rc=$rc, one resume attempt" >> "$QLOG"
    run_one "$1" "$2"; rc=$?
    if [ $rc -ne 0 ]; then echo "QUEUE STOPPED $1 failed twice rc=$rc" >> "$QLOG"; exit $rc; fi
  fi
done
echo "QUEUE DONE $(date '+%F %T %Z')" >> "$QLOG"
