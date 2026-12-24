#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== EP5 executing-plans hard5 budget1000k START $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST') watchdog ===" >> akee-bridge/queue-ep5.log
SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-executing-plans-hard5.json --max-tasks 16 --progress >> akee-bridge/queue-ep5.log 2>&1
echo "EP5_EXIT $? $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST')" >> akee-bridge/queue-ep5.log
echo "EP5 DONE" >> akee-bridge/queue-ep5.log
