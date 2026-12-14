#!/usr/bin/env bash
cd ~/workspace/skillopt
for s in general-systematic-debugging general-verification general-dispatching-parallel; do
  echo "=== $s-hard2 $(date +%H:%M:%S) ember ===" >> akee-bridge/queue-3.log
  SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-$s-hard2.json --max-tasks 16 --progress >> akee-bridge/queue-3.log 2>&1
  echo "=== $s-hard2 done $(date +%H:%M:%S) ===" >> akee-bridge/queue-3.log
done
echo "QUEUE3 COMPLETE" >> akee-bridge/queue-3.log
