#!/usr/bin/env bash
# SkillOpt runner for Akee — KIMI-ONLY (NVIDIA NIM), no key on disk.
# Optimizer AND target: NVIDIA NIM Kimi K3.1 Pro (custom.nvidia surrogate).
# User decision 2026-12-06 22:32 IST: target also Kimi, run only on NVIDIA
# (DeepSeek/TokenHarbor paused 24h till 21:19 IST Dec 7; Apinex 402-gated).
# Credential is fetched at runtime and exported only in the child process
# environment. Never prints, logs, or writes the key.
# Usage:
#   ./run-kimi.sh skillopt-train --config configs/akee/default.yaml --out_root outputs/akee_full
set -euo pipefail
cd "$(dirname "$0")"

export SKILLOPT_NVIDIA_KEY="$(.venv/bin/python -c "
import sys; sys.path.insert(0, '/opt/muse/skills/custom-connector-setup/bin')
from dynamic_credentials import dynamic_credential_entry
print(dynamic_credential_entry('custom.nvidia')['surrogate'])
")"

# Both roles — NVIDIA NIM.
export OPTIMIZER_OPENAI_COMPATIBLE_BASE_URL="https://integrate.api.nvidia.com/v1"
export OPTIMIZER_OPENAI_COMPATIBLE_API_KEY="$SKILLOPT_NVIDIA_KEY"
export OPTIMIZER_OPENAI_COMPATIBLE_MODEL="moonshotai/kimi-k3.1-pro"

export TARGET_OPENAI_COMPATIBLE_BASE_URL="https://integrate.api.nvidia.com/v1"
export TARGET_OPENAI_COMPATIBLE_API_KEY="$SKILLOPT_NVIDIA_KEY"
export TARGET_OPENAI_COMPATIBLE_MODEL="moonshotai/kimi-k3.1-pro"

# Generic fallback — same NVIDIA values.
export OPENAI_COMPATIBLE_BASE_URL="https://integrate.api.nvidia.com/v1"
export OPENAI_COMPATIBLE_API_KEY="$SKILLOPT_NVIDIA_KEY"
export OPENAI_COMPATIBLE_MODEL="moonshotai/kimi-k3.1-pro"

unset SKILLOPT_NVIDIA_KEY
exec .venv/bin/"$@"
