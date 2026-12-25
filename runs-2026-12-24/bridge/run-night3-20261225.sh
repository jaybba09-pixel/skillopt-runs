#!/usr/bin/env bash
# Night 2026-12-25 03:00 IST: 3 SkillOpt runs baari-baari (user-approved 2026-12-24 22:46 IST)
# systematic-debugging-24, brainstorming-24, diagnosing-24
# Neon teacher (probe ticket-match), Qwen 3.8 Max student dusri Xkiro key se,
# budget 10 lakh (config max_tokens_per_night=1000000), auto_adopt false.
# Ek fail ho to baaki chalao. Kuch adopt/install nahi.
cd ~/workspace/skillopt || exit 1
QLOG=akee-bridge/queue-night3-20261225.log
echo "=== night3 start $(date '+%F %T %Z') ===" >> "$QLOG"

probe() {
  ~/workspace/gemini-web2api/start.sh >/dev/null 2>&1
  python3 - <<'PYEOF'
import os, json, importlib.util, sys
base=os.path.expanduser("~/workspace/gemini-web2api")
spec=importlib.util.spec_from_file_location("gw", os.path.join(base,"gemini_web2api.py"))
g=importlib.util.module_from_spec(spec); spec.loader.exec_module(g)
g.CONFIG.update(json.load(open(os.path.join(base,"config.json"))))
try:
    raw=g.gemini_stream_generate("Reply with exactly: OK",3,0)
except Exception as e:
    print(f"probe error {type(e).__name__}: {str(e)[:200]}")
    sys.exit(3)
ne,he=raw.count("e6fa609c"),raw.count("56fdd199")
print(f"probe neon_echo={ne} helium_echo={he}")
# CAPTCHA/verify sanket
low=raw.lower()
if "captcha" in low or "verify" in low:
    print("probe CAPTCHA/verify sanket — ruko")
    sys.exit(3)
sys.exit(0 if ne>=1 and he==0 else 3)
PYEOF
}

run_one() {
  local name="$1" tasks="$2" log="$3"
  echo "=== $name start $(date '+%F %T %Z') ===" >> "$QLOG"
  if [ "$(wc -l < akee-bridge/answer-cache.jsonl 2>/dev/null || echo 0)" -le 32 ]; then
    cp akee-bridge/answer-cache-kimi-compare-backup.jsonl akee-bridge/answer-cache.jsonl
  else
    echo "resume cache kept" >> "$QLOG"
  fi
  echo "kimi cache lines: $(wc -l < akee-bridge/answer-cache.jsonl)" >> "$QLOG"
  ~/workspace/services/on-demand.sh start freellmapi >> "$QLOG" 2>&1
  if ! probe >> "$QLOG" 2>&1; then echo "$name PROBE FAIL" >> "$QLOG"; return 3; fi
  echo "proxy log lines before $name: $(wc -l < akee-bridge/route-proxy.log)" >> "$QLOG"
  local t0; t0=$(date +%s)
  ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai \
    --tasks-file "$tasks" --max-tasks 24 --progress \
    --preferences "Never auto-adopt. Ask before installing any skill. Warn in advance about pitfalls." \
    > "$log" 2>&1
  local rc=$?; local t1; t1=$(date +%s)
  echo "$name rc=$rc duration_s=$((t1-t0)) end $(date '+%F %T %Z')" >> "$QLOG"
  echo "proxy log lines after $name: $(wc -l < akee-bridge/route-proxy.log)" >> "$QLOG"
  return $rc
}

run_skill() {
  local name="$1" tasks="$2" log="$3"
  run_one "$name" "$tasks" "$log"; local rc=$?
  if [ $rc -eq 3 ]; then
    echo "$name STOPPED probe fail — agli skill par badho" >> "$QLOG"
    cp akee-bridge/answer-cache-kimi-compare-backup.jsonl akee-bridge/answer-cache.jsonl
    return 3
  fi
  if [ $rc -ne 0 ]; then
    echo "$name rc=$rc, one resume attempt (answer-cache kept)" >> "$QLOG"
    run_one "$name" "$tasks" "$log"; rc=$?
    if [ $rc -ne 0 ]; then
      echo "$name FAILED twice rc=$rc — agli skill par badho" >> "$QLOG"
      cp akee-bridge/answer-cache-kimi-compare-backup.jsonl akee-bridge/answer-cache.jsonl
      echo "kimi cache restored lines: $(wc -l < akee-bridge/answer-cache.jsonl)" >> "$QLOG"
      return $rc
    fi
  fi
  cp akee-bridge/answer-cache-kimi-compare-backup.jsonl akee-bridge/answer-cache.jsonl
  echo "kimi cache restored lines: $(wc -l < akee-bridge/answer-cache.jsonl)" >> "$QLOG"
  echo "$name DONE $(date '+%F %T %Z')" >> "$QLOG"
  return 0
}

run_skill "systematic-debugging-24" "akee-bridge/tasks-general-systematic-debugging-24.json" "akee-bridge/neon-sysdbg24-20261225.log"
echo "--- sysdbg24 khatm, brainstorming shuru ---" >> "$QLOG"
run_skill "brainstorming-24" "akee-bridge/tasks-general-brainstorming-24.json" "akee-bridge/neon-bs24-20261225.log"
echo "--- bs24 khatm, diagnosing shuru ---" >> "$QLOG"
run_skill "diagnosing-24" "akee-bridge/tasks-general-diagnosing-24.json" "akee-bridge/neon-dg24-20261225.log"
echo "ALL DONE $(date '+%F %T %Z')" >> "$QLOG"
