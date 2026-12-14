#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== DP5 dispatching-parallel hard5 round2 budget1000k START $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST') watchdog ===" >> akee-bridge/queue-dp5.log
SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-dispatching-parallel-hard5.json --max-tasks 16 --progress >> akee-bridge/queue-dp5.log 2>&1
echo "DP5_EXIT $? $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST')" >> akee-bridge/queue-dp5.log
echo "DP5 DONE" >> akee-bridge/queue-dp5.log
