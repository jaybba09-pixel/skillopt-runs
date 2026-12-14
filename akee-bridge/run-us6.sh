#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== US6 using-superpowers hard6 2x budget1000k START $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST') watchdog ===" >> akee-bridge/queue-us6.log
SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-using-superpowers-hard6.json --max-tasks 16 --progress >> akee-bridge/queue-us6.log 2>&1
echo "US6_EXIT $? $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST')" >> akee-bridge/queue-us6.log
echo "US6 DONE" >> akee-bridge/queue-us6.log
