#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== watchdog resume $(date +%H:%M:%S) process dead again, no done markers, resuming all 3 ===" >> akee-bridge/queue-night-2026-12-10.log
for s in superpowers-using-superpowers general-executing-plans general-writing-skills; do
  echo "=== $s-hard $(date +%H:%M:%S) night-ember ===" >> akee-bridge/queue-night-2026-12-10.log
  SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-$s-hard.json --max-tasks 16 --progress >> akee-bridge/queue-night-2026-12-10.log 2>&1
  echo "=== $s-hard done $(date +%H:%M:%S) ===" >> akee-bridge/queue-night-2026-12-10.log
done
echo "NIGHT QUEUE COMPLETE" >> akee-bridge/queue-night-2026-12-10.log
