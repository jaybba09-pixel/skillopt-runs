#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== SA7 subagent-driven hard7 round2 budget1000k START $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST') watchdog ===" >> akee-bridge/queue-sa7.log
SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-subagent-driven-hard7.json --max-tasks 16 --progress >> akee-bridge/queue-sa7.log 2>&1
echo "SA7_EXIT $? $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST')" >> akee-bridge/queue-sa7.log
echo "SA7 DONE" >> akee-bridge/queue-sa7.log
