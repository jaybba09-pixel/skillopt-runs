#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== HF6 hyperframes hard6 2x budget1000k START $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST') watchdog ===" >> akee-bridge/queue-hf6.log
SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-hyperframes-hard6.json --max-tasks 16 --progress >> akee-bridge/queue-hf6.log 2>&1
echo "HF6_EXIT $? $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST')" >> akee-bridge/queue-hf6.log
echo "HF6 DONE" >> akee-bridge/queue-hf6.log
