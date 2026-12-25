#!/usr/bin/env bash
cd ~/workspace/skillopt || exit 1
QLOG=akee-bridge/queue-us-general-20261225.log
echo "=== us-general queue start $(date '+%F %T %Z') ===" >> "$QLOG"
PREF="Improvements aam Muse user ke liye hon — kisi khaas user ki bhasha, niyam ya bandobast wale edits mat do. Never auto-adopt. Ask before installing any skill. Warn in advance about pitfalls."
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
  echo "=== general-using-superpowers-general start $(date '+%F %T %Z') ===" >> "$QLOG"
  if [ "$(wc -l < akee-bridge/answer-cache.jsonl 2>/dev/null || echo 0)" -le 32 ]; then cp akee-bridge/answer-cache-kimi-compare-backup.jsonl akee-bridge/answer-cache.jsonl; else echo "resume cache kept" >> "$QLOG"; fi
  echo "kimi cache lines: $(wc -l < akee-bridge/answer-cache.jsonl)" >> "$QLOG"
  ~/workspace/services/on-demand.sh start freellmapi >> "$QLOG" 2>&1
  if ! probe >> "$QLOG" 2>&1; then echo "PROBE FAIL — stopping" >> "$QLOG"; return 3; fi
  echo "proxy log lines before: $(wc -l < akee-bridge/route-proxy.log)" >> "$QLOG"
  local t0; t0=$(date +%s)
  ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai \
    --tasks-file "akee-bridge/tasks-general-using-superpowers-general.json" --max-tasks 24 --progress --preferences "$PREF" \
    > "akee-bridge/neon-us-general-20261225.log" 2>&1
  local rc=$?; local t1; t1=$(date +%s)
  echo "general-using-superpowers-general rc=$rc duration_s=$((t1-t0)) end $(date '+%F %T %Z')" >> "$QLOG"
  if [ $rc -eq 0 ]; then
    cp akee-bridge/answer-cache-kimi-compare-backup.jsonl akee-bridge/answer-cache.jsonl
    echo "kimi cache restored lines: $(wc -l < akee-bridge/answer-cache.jsonl)" >> "$QLOG"
  else
    echo "rc!=0 — answer-cache resume ke liye rakha, lines: $(wc -l < akee-bridge/answer-cache.jsonl 2>/dev/null || echo 0)" >> "$QLOG"
  fi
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
