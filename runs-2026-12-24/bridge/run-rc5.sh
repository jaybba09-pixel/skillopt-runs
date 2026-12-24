#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== RC5 requesting-review hard6 retest 2x budget1000k START $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST') watchdog ===" >> akee-bridge/queue-rc5.log
SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-requesting-review-hard6.json --max-tasks 16 --progress >> akee-bridge/queue-rc5.log 2>&1
echo "RC5_EXIT $? $(TZ=Asia/Kolkata date '+%F %H:%M:%S IST')" >> akee-bridge/queue-rc5.log
echo "RC5 DONE" >> akee-bridge/queue-rc5.log
