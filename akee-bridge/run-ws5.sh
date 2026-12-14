#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== WS5 writing-skills hard5 round2 budget1000k START $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST') watchdog ===" >> akee-bridge/queue-ws5.log
SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-writing-skills-hard5.json --max-tasks 16 --progress >> akee-bridge/queue-ws5.log 2>&1
echo "WS5_EXIT $? $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST')" >> akee-bridge/queue-ws5.log
echo "WS5 DONE" >> akee-bridge/queue-ws5.log
