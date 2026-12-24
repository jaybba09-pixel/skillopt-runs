#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== CF7 criteria-first hard7 retest budget2000k START $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST') watchdog ===" >> akee-bridge/queue-cf7.log
SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-criteria-first-hard7.json --max-tasks 16 --progress >> akee-bridge/queue-cf7.log 2>&1
echo "CF7_EXIT $? $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST')" >> akee-bridge/queue-cf7.log
echo "CF7 DONE" >> akee-bridge/queue-cf7.log
