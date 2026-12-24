#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== FW4 finishing-work hard4 budget1000k START $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST') watchdog ===" >> akee-bridge/queue-fw4.log
SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-finishing-work-hard4.json --max-tasks 16 --progress >> akee-bridge/queue-fw4.log 2>&1
echo "FW4_EXIT $? $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST')" >> akee-bridge/queue-fw4.log
echo "FW4 DONE" >> akee-bridge/queue-fw4.log
