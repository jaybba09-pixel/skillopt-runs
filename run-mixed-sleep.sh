#!/usr/bin/env bash
# SkillOpt-Sleep runner — MIXED backend (Akee, 2026-12-07):
#   optimizer = NVIDIA Kimi K3.1 Pro, student/target = FreeLLMAPI auto:smartest
# Sleep takes one endpoint+key for both roles, so a local model-routing
# proxy (akee-bridge/route-proxy.py, 127.0.0.1:18910) splits by model name.
# Keys fetched at runtime, env-only, never printed/written.
# Usage:
#   ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace \
#     --backend azure_openai --tasks-file akee-bridge/tasks-....json --max-tasks 16 --progress
# Config must set: azure_endpoint http://127.0.0.1:18910/v1,
# optimizer_model moonshotai/kimi-k3.1-pro, target_model auto:smartest.
# FreeLLMAPI must be running (~/workspace/services/on-demand.sh start freellmapi).
set -euo pipefail
cd "$(dirname "$0")"

export ROUTE_PROXY_NVIDIA_KEYS="$(.venv/bin/python -c "
import sys; sys.path.insert(0, '/opt/muse/skills/custom-connector-setup/bin')
from dynamic_credentials import dynamic_credential_entry
keys = []
for name in ('custom.nvidia', 'custom.nvidia2', 'custom.nvidia3'):
    try:
        keys.append(dynamic_credential_entry(name)['surrogate'])
    except Exception:
        pass
print(','.join(keys))
")"
export ROUTE_PROXY_OPENROUTER_KEYS="$(.venv/bin/python -c "
import sys; sys.path.insert(0, '/opt/muse/skills/custom-connector-setup/bin')
from dynamic_credentials import dynamic_credential_entry
keys = []
for name in ('custom.openrouter', 'custom.openrouter2', 'custom.openrouter3', 'custom.openrouter4'):
    try:
        keys.append(dynamic_credential_entry(name)['surrogate'])
    except Exception:
        pass
print(','.join(keys))
")"
export ROUTE_PROXY_OPENCODE_KEY="$(.venv/bin/python -c "
import sys; sys.path.insert(0, '/opt/muse/skills/custom-connector-setup/bin')
from dynamic_credentials import dynamic_credential_entry
try:
    print(dynamic_credential_entry('custom.opencode')['surrogate'])
except Exception:
    print('')
")"
export ROUTE_PROXY_FREELLM_KEY="$(.venv/bin/python -c "
import sqlite3
con = sqlite3.connect('/home/hatch/workspace/freellmapi/server/data/freeapi.db')
print(con.execute(\"SELECT value FROM settings WHERE key='unified_api_key'\").fetchone()[0])
")"

# Restart the proxy on every runner invocation so it always holds the
# current NVIDIA key set (custom.nvidia / nvidia2 / nvidia3 round-robin).
# A long-lived proxy would keep stale keys after a key is added/rotated.
# Safe here: the runner only starts at the beginning of a cycle/probe.
pkill -f "akee-bridge/route-proxy[.]py" 2>/dev/null || true
for i in 1 2 3 4 5; do
  curl -s -m 1 http://127.0.0.1:18910/v1/models >/dev/null 2>&1 || break
  sleep 1
done
ROUTE_PROXY_CACHE=1 setsid nohup .venv/bin/python akee-bridge/route-proxy.py >> akee-bridge/route-proxy.log 2>&1 &
for i in 1 2 3 4 5; do
  curl -s -m 2 http://127.0.0.1:18910/v1/models >/dev/null 2>&1 && break
  sleep 1
done
curl -s -m 2 http://127.0.0.1:18910/v1/models >/dev/null || { echo "route-proxy failed to start" >&2; exit 1; }

export AZURE_OPENAI_AUTH_MODE="openai_compatible"
export AZURE_OPENAI_ENDPOINT="http://127.0.0.1:18910/v1"
export AZURE_OPENAI_API_KEY="route-proxy-local"
unset ROUTE_PROXY_NVIDIA_KEYS ROUTE_PROXY_FREELLM_KEY ROUTE_PROXY_OPENROUTER_KEYS ROUTE_PROXY_OPENCODE_KEY
# Answer-cache = resume after silent death/VM restart within THIS run only.
# Clear it on success so the next run gets fresh student/teacher samples
# (a frozen baseline would bias the gate; single-sample luck lesson).
# If this shell is killed mid-run, the clear never runs and resume survives.
status=0
.venv/bin/"$@" || status=$?
if [ "$status" -eq 0 ]; then
  rm -f akee-bridge/answer-cache.jsonl
fi
exit "$status"
