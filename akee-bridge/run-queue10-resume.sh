#!/usr/bin/env bash
cd ~/workspace/skillopt
echo "=== queue-resume $(date +%H:%M:%S) watchdog: resumed from general-finishing-work, 8 cycles remain ===" >> akee-bridge/queue-2026-12-09.log
for s in general-finishing-work general-receiving-feedback general-requesting-review general-subagent-driven general-criteria-first general-isolated-workspace general-writing-skills general-executing-plans; do
  echo "=== $s $(date +%H:%M:%S) queue-resume ===" >> akee-bridge/queue-2026-12-09.log
  SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-$s.json --max-tasks 16 --progress >> akee-bridge/queue-2026-12-09.log 2>&1
  echo "=== $s done $(date +%H:%M:%S) ===" >> akee-bridge/queue-2026-12-09.log
done
echo "QUEUE8 COMPLETE" >> akee-bridge/queue-2026-12-09.log
