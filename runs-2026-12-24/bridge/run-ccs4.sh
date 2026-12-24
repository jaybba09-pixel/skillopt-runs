#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== CCS4 custom-connector-setup hard4 budget1000k START $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST') watchdog ===" >> akee-bridge/queue-ccs4.log
SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-custom-connector-setup-hard4.json --max-tasks 16 --progress >> akee-bridge/queue-ccs4.log 2>&1
echo "CCS4_EXIT $? $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST')" >> akee-bridge/queue-ccs4.log
echo "CCS4 DONE" >> akee-bridge/queue-ccs4.log
