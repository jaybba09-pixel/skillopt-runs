#!/bin/bash
cd ~/workspace/skillopt || exit 1
BR=akee-bridge
QLOG=$BR/sd2-cf-queue-20261223.log
echo "queue start $(date -Is)" >> "$QLOG"

probe() {
python3 - <<'PYEOF'
import os, json, importlib.util, sys
base=os.path.expanduser("~/workspace/gemini-web2api")
spec=importlib.util.spec_from_file_location("gw", os.path.join(base,"gemini_web2api.py"))
g=importlib.util.module_from_spec(spec); spec.loader.exec_module(g)
g.CONFIG.update(json.load(open(os.path.join(base,"config.json"))))
raw=g.gemini_stream_generate("Reply with exactly: OK",3,0)
ne,he=raw.count("e6fa609c"),raw.count("56fdd199")
print(f"probe neon_echo:{ne} helium_echo:{he}")
sys.exit(0 if (ne>=1 and he==0) else 3)
PYEOF
}

run_cycle() {
  local name="$1" tasks="$2" log="$3"
  echo "=== $name start $(date -Is) ===" >> "$QLOG"
  cp $BR/answer-cache.jsonl $BR/answer-cache-kimi-compare-backup.jsonl 2>/dev/null
  ~/workspace/gemini-web2api/start.sh >> "$QLOG" 2>&1
  ~/workspace/services/on-demand.sh start freellmapi >> "$QLOG" 2>&1
  if ! probe >> "$QLOG" 2>&1; then
    echo "$name PROBE FAIL - stopping queue" >> "$QLOG"; return 3
  fi
  local attempt=1
  while [ $attempt -le 2 ]; do
    echo "$name attempt $attempt $(date -Is)" >> "$QLOG"
    ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai \
      --tasks-file "$tasks" --max-tasks 32 --progress > "$log" 2>&1
    local rc=$?
    echo "$name attempt $attempt exit $rc $(date -Is)" >> "$QLOG"
    if [ $rc -eq 0 ]; then break; fi
    attempt=$((attempt+1))
    sleep 20
    ~/workspace/gemini-web2api/start.sh >> "$QLOG" 2>&1
    ~/workspace/services/on-demand.sh start freellmapi >> "$QLOG" 2>&1
  done
  cp $BR/answer-cache-kimi-compare-backup.jsonl $BR/answer-cache.jsonl
  echo "$name cache restored lines: $(wc -l < $BR/answer-cache.jsonl)" >> "$QLOG"
  if [ $attempt -gt 2 ]; then
    echo "$name FAILED twice - stopping queue, inform user" >> "$QLOG"; return 2
  fi
  echo "=== $name done $(date -Is) ===" >> "$QLOG"
  return 0
}

python3 $BR/build-sd2-cf-tasks.py >> "$QLOG" 2>&1

run_cycle "subagent-driven" "$BR/tasks-general-subagent-driven-general3x.json" "$BR/neon-sd2-general3x-20261223.log"
rc1=$?
if [ $rc1 -ne 0 ]; then echo "queue stopped after subagent-driven rc=$rc1" >> "$QLOG"; exit $rc1; fi

run_cycle "criteria-first" "$BR/tasks-general-criteria-first-general3x.json" "$BR/neon-cf-general3x-20261223.log"
rc2=$?
echo "queue end rc=$rc2 $(date -Is)" >> "$QLOG"
exit $rc2
