#!/usr/bin/env bash
# SkillOpt runner for Akee — Apinex backend, no key on disk.
# Fetches the Apinex credential surrogate at runtime and exports it only
# in the child process environment. Never prints, logs, or writes it.
# Usage:
#   ./run-akee.sh skillopt-train --config configs/akee/default.yaml --out_root outputs/akee_searchqa
#   ./run-akee.sh skillopt-eval --config configs/akee/default.yaml --skill <best_skill.md> --split valid_unseen
#   ./run-akee.sh skillopt-sleep run --backend azure_openai --model free/qwen-3.8-max --project ~/workspace
#   ./run-akee.sh python -m skillopt_webui.app --port 7860
set -euo pipefail
cd "$(dirname "$0")"

# Resolve the Apinex surrogate via the connector helper (same pattern as junie-apinex-run.py).
export SKILLOPT_APINEX_KEY="$(.venv/bin/python -c "
import sys; sys.path.insert(0, '/opt/muse/skills/custom-connector-setup/bin')
from dynamic_credentials import dynamic_credential_entry
print(dynamic_credential_entry('custom.apinex')['surrogate'])
")"

# Research engine — generic OpenAI-compatible backend (both roles, Apinex).
export OPENAI_COMPATIBLE_BASE_URL="https://api.apinex.bond/v1"
export OPENAI_COMPATIBLE_API_KEY="$SKILLOPT_APINEX_KEY"
export OPENAI_COMPATIBLE_MODEL="free/gemini-4-hydrogen"
export OPTIMIZER_OPENAI_COMPATIBLE_BASE_URL="https://api.apinex.bond/v1"
export OPTIMIZER_OPENAI_COMPATIBLE_API_KEY="$SKILLOPT_APINEX_KEY"
export OPTIMIZER_OPENAI_COMPATIBLE_MODEL="free/qwen-3.8-max"
export TARGET_OPENAI_COMPATIBLE_BASE_URL="https://api.apinex.bond/v1"
export TARGET_OPENAI_COMPATIBLE_API_KEY="$SKILLOPT_APINEX_KEY"
export TARGET_OPENAI_COMPATIBLE_MODEL="free/gemini-4-hydrogen"

# SkillOpt-Sleep — uses the Azure-family compat path, not OPENAI_COMPATIBLE_*.
# Optimizer model for Sleep is Qwen Max; target/rollout model is Hydrogen.
# (Sleep takes --model for its single model; pass --model explicitly per run.)
export AZURE_OPENAI_AUTH_MODE="openai_compatible"
export AZURE_OPENAI_ENDPOINT="https://api.apinex.bond/v1"
export AZURE_OPENAI_API_KEY="$SKILLOPT_APINEX_KEY"

unset SKILLOPT_APINEX_KEY
exec .venv/bin/"$@"
