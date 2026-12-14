#!/usr/bin/env bash
# SkillOpt runner for Akee — MIXED backends, no key on disk.
# Optimizer: NVIDIA NIM Kimi K3.1 Pro (custom.nvidia surrogate, Bearer).
# Target:    FreeLLMAPI deepseek-v4.1-flashfree (unified key from local DB).
# Both credentials are fetched at runtime and exported only in the child
# process environment. Never prints, logs, or writes either key.
# Usage:
#   ./run-mixed.sh skillopt-train --config configs/akee/default.yaml --out_root outputs/akee_full
set -euo pipefail
cd "$(dirname "$0")"

export SKILLOPT_NVIDIA_KEY="$(.venv/bin/python -c "
import sys; sys.path.insert(0, '/opt/muse/skills/custom-connector-setup/bin')
from dynamic_credentials import dynamic_credential_entry
print(dynamic_credential_entry('custom.nvidia')['surrogate'])
")"

export SKILLOPT_FREELLM_KEY="$(.venv/bin/python -c "
import sqlite3
con = sqlite3.connect('/home/hatch/workspace/freellmapi/server/data/freeapi.db')
print(con.execute(\"SELECT value FROM settings WHERE key='unified_api_key'\").fetchone()[0])
")"

# Optimizer role — NVIDIA NIM.
export OPTIMIZER_OPENAI_COMPATIBLE_BASE_URL="https://integrate.api.nvidia.com/v1"
export OPTIMIZER_OPENAI_COMPATIBLE_API_KEY="$SKILLOPT_NVIDIA_KEY"
export OPTIMIZER_OPENAI_COMPATIBLE_MODEL="moonshotai/kimi-k3.1-pro"

# Target role — FreeLLMAPI (TokenHarbor-backed DeepSeek).
export TARGET_OPENAI_COMPATIBLE_BASE_URL="http://127.0.0.1:3001/v1"
export TARGET_OPENAI_COMPATIBLE_API_KEY="$SKILLOPT_FREELLM_KEY"
export TARGET_OPENAI_COMPATIBLE_MODEL="deepseek-v4.1-flashfree"

# Generic fallback — target values; per-role vars above take precedence.
export OPENAI_COMPATIBLE_BASE_URL="http://127.0.0.1:3001/v1"
export OPENAI_COMPATIBLE_API_KEY="$SKILLOPT_FREELLM_KEY"
export OPENAI_COMPATIBLE_MODEL="deepseek-v4.1-flashfree"

unset SKILLOPT_NVIDIA_KEY SKILLOPT_FREELLM_KEY
exec .venv/bin/"$@"
