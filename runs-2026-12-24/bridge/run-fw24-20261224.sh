#!/usr/bin/env bash
# general-verification 24 cycle 2026-12-24: Neon teacher + Qwen 3.8 Max student via student-provider (Xkiro quota khatm).
cd ~/workspace/skillopt || exit 1
QLOG=akee-bridge/queue-fw24-20261224.log
echo "=== fw24 queue wait start $(date '+%F %T %Z') ===" >> "$QLOG"
for i in $(seq 1 360); do
  ver=$(grep -c "^DONE" akee-bridge/queue-ver24-20261224.log 2>/dev/null); ver=${ver:-0}
  rf=$(grep -c "^DONE" akee-bridge/queue-rf24-20261224.log 2>/dev/null); rf=${rf:-0}
  verstop=$(grep -c "^STOPPED" akee-bridge/queue-ver24-20261224.log 2>/dev/null); verstop=${verstop:-0}
  rfstop=$(grep -c "^STOPPED" akee-bridge/queue-rf24-20261224.log 2>/dev/null); rfstop=${rfstop:-0}
  if [ "$verstop" -gt 0 ] || [ "$rfstop" -gt 0 ]; then echo "STOPPED prior queue failed verstop=$verstop rfstop=$rfstop" >> "$QLOG"; exit 4; fi
  if [ "$ver" -gt 0 ] && [ "$rf" -gt 0 ] && ! pgrep -f "skillopt-slee[p] run" >/dev/null; then break; fi
  sleep 20
done
if [ "$ver" -eq 0 ] || [ "$rf" -eq 0 ]; then echo "STOPPED wait timeout ver=$ver rf=$rf" >> "$QLOG"; exit 5; fi
echo "prior queues DONE, starting fw24 $(date '+%F %T %Z')" >> "$QLOG"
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
  echo "=== finishing-work-24 start $(date '+%F %T %Z') ===" >> "$QLOG"
  if [ "$(wc -l < akee-bridge/answer-cache.jsonl 2>/dev/null || echo 0)" -le 32 ]; then cp akee-bridge/answer-cache-kimi-compare-backup.jsonl akee-bridge/answer-cache.jsonl; else echo "resume cache kept" >> "$QLOG"; fi
  echo "kimi cache lines: $(wc -l < akee-bridge/answer-cache.jsonl)" >> "$QLOG"
  ~/workspace/services/on-demand.sh start freellmapi >> "$QLOG" 2>&1
  if ! probe >> "$QLOG" 2>&1; then echo "PROBE FAIL — stopping" >> "$QLOG"; return 3; fi
  echo "proxy log lines before: $(wc -l < akee-bridge/route-proxy.log)" >> "$QLOG"
  python3 -c "
import sqlite3
con=sqlite3.connect('/home/hatch/workspace/freellmapi/server/data/freeapi.db')
print('freellm requests max id before:', con.execute('SELECT MAX(id) FROM requests').fetchone()[0])
" >> "$QLOG" 2>&1
  local t0; t0=$(date +%s)
  ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai \
    --tasks-file "akee-bridge/tasks-general-finishing-work-24.json" --max-tasks 24 --progress --preferences "Never auto-adopt. Ask before installing any skill. Warn in advance about pitfalls." \
    > "akee-bridge/neon-fw24-20261224.log" 2>&1
  local rc=$?; local t1; t1=$(date +%s)
  echo "finishing-work-24 rc=$rc duration_s=$((t1-t0)) end $(date '+%F %T %Z')" >> "$QLOG"
  cp akee-bridge/answer-cache-kimi-compare-backup.jsonl akee-bridge/answer-cache.jsonl
  echo "kimi cache restored lines: $(wc -l < akee-bridge/answer-cache.jsonl)" >> "$QLOG"
  return $rc
}
run_one; rc=$?
if [ $rc -eq 3 ]; then echo "STOPPED probe fail" >> "$QLOG"; exit 3; fi
if [ $rc -ne 0 ]; then
  echo "rc=$rc, one resume attempt" >> "$QLOG"
  run_one; rc=$?
  if [ $rc -ne 0 ]; then echo "STOPPED failed twice rc=$rc" >> "$QLOG"; exit $rc; fi
fi
echo "DONE $(date '+%F %T %Z')" >> "$QLOG"
