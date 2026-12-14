#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== RC4R requesting-review hard4 budget1000k START $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST') watchdog ===" >> akee-bridge/queue-rc4r.log
SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-requesting-review-hard4.json --max-tasks 16 --progress >> akee-bridge/queue-rc4r.log 2>&1
echo "RC4R_EXIT $? $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST')" >> akee-bridge/queue-rc4r.log
echo "RC4R DONE" >> akee-bridge/queue-rc4r.log
