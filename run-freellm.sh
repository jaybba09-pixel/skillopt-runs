#!/usr/bin/env bash
# SkillOpt runner for Akee — FreeLLMAPI backend (localhost:3001), no key on disk.
# Fetches the FreeLLMAPI unified key from the local server DB at runtime and
# exports it only in the child process environment. Never prints, logs, or writes it.
# Usage:
#   ./run-freellm.sh skillopt-train --config configs/akee/default.yaml --out_root outputs/akee_proof3
set -euo pipefail
cd "$(dirname "$0")"

export SKILLOPT_FREELLM_KEY="$(.venv/bin/python -c "
import sqlite3
con = sqlite3.connect('/home/hatch/workspace/freellmapi/server/data/freeapi.db')
print(con.execute(\"SELECT value FROM settings WHERE key='unified_api_key'\").fetchone()[0])
")"

# Research engine — generic OpenAI-compatible backend (both roles, FreeLLMAPI).
# Model is passed per-run via --optimizer_model/--target_model; defaults below are the fallback.
export OPENAI_COMPATIBLE_BASE_URL="http://127.0.0.1:3001/v1"
export OPENAI_COMPATIBLE_API_KEY="$SKILLOPT_FREELLM_KEY"
export OPENAI_COMPATIBLE_MODEL="deepseek-v4.1-flashfree"
export OPTIMIZER_OPENAI_COMPATIBLE_BASE_URL="http://127.0.0.1:3001/v1"
export OPTIMIZER_OPENAI_COMPATIBLE_API_KEY="$SKILLOPT_FREELLM_KEY"
export OPTIMIZER_OPENAI_COMPATIBLE_MODEL="deepseek-v4.1-flashfree"
export TARGET_OPENAI_COMPATIBLE_BASE_URL="http://127.0.0.1:3001/v1"
export TARGET_OPENAI_COMPATIBLE_API_KEY="$SKILLOPT_FREELLM_KEY"
export TARGET_OPENAI_COMPATIBLE_MODEL="deepseek-v4.1-flashfree"

unset SKILLOPT_FREELLM_KEY
exec .venv/bin/"$@"
