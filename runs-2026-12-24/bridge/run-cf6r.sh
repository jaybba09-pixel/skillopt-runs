#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== CF6R criteria-first hard6 2x budget1000k START $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST') watchdog ===" >> akee-bridge/queue-cf6r.log
SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-criteria-first-hard6.json --max-tasks 16 --progress >> akee-bridge/queue-cf6r.log 2>&1
echo "CF6R_EXIT $? $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST')" >> akee-bridge/queue-cf6r.log
echo "CF6R DONE" >> akee-bridge/queue-cf6r.log
