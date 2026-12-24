#!/usr/bin/env bash
cd ~/workspace/skillopt
for s in general-executing-plans general-systematic-debugging general-verification general-dispatching-parallel; do
  echo "=== $s $(date +%H:%M:%S) ===" >> akee-bridge/queue-2026-12-09.log
  SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-$s.json --max-tasks 16 --progress >> akee-bridge/queue-2026-12-09.log 2>&1
  echo "=== $s done $(date +%H:%M:%S) ===" >> akee-bridge/queue-2026-12-09.log
done
echo "QUEUE COMPLETE" >> akee-bridge/queue-2026-12-09.log
