#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== IW5 isolated-workspace hard5(+100% difficulty) budget1000k START $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST') watchdog ===" >> akee-bridge/queue-iw5.log
SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-isolated-workspace-hard5.json --max-tasks 16 --progress >> akee-bridge/queue-iw5.log 2>&1
echo "IW5_EXIT $? $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST')" >> akee-bridge/queue-iw5.log
echo "IW5 DONE" >> akee-bridge/queue-iw5.log
