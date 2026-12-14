#!/usr/bin/env bash
# SkillOpt-Sleep runner for Akee — NVIDIA NIM backend (Kimi K3.1 Pro), no key on disk.
# Sleep's azure_openai backend in openai_compatible auth mode is a plain
# openai.OpenAI client against AZURE_OPENAI_ENDPOINT with AZURE_OPENAI_API_KEY,
# so it can talk to NVIDIA NIM exactly like it talked to Apinex.
# Switched 2026-12-07 by user decision (Apinex free is 402-gated).
# Fetches the NVIDIA credential surrogate at runtime and exports it only
# in the child process environment. Never prints, logs, or writes it.
# Usage:
#   ./run-sleep.sh skillopt-sleep run --project ~/workspace --source auto --backend azure_openai --model moonshotai/kimi-k3.1-pro --max-tasks 10 --progress
#   ./run-sleep.sh skillopt-sleep status --project ~/workspace
set -euo pipefail
cd "$(dirname "$0")"

export SKILLOPT_NVIDIA_KEY="$(.venv/bin/python -c "
import sys; sys.path.insert(0, '/opt/muse/skills/custom-connector-setup/bin')
from dynamic_credentials import dynamic_credential_entry
print(dynamic_credential_entry('custom.nvidia')['surrogate'])
")"

export AZURE_OPENAI_AUTH_MODE="openai_compatible"
export AZURE_OPENAI_ENDPOINT="https://integrate.api.nvidia.com/v1"
export AZURE_OPENAI_API_KEY="$SKILLOPT_NVIDIA_KEY"

unset SKILLOPT_NVIDIA_KEY
exec .venv/bin/"$@"
