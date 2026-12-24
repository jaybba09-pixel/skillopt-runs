#!/usr/bin/env bash
cd ~/workspace/skillopt
for s in general-brainstorming general-criteria-first general-diagnosing general-dispatching-parallel general-finishing-work general-isolated-workspace general-subagent-driven general-systematic-debugging general-verification general-writing-plans general-writing-skills; do
  echo "=== $s-hard2 $(date +%H:%M:%S) ember ===" >> akee-bridge/queue-hard2-rest.log
  SKILLOPT_SLEEP_WORKERS=1 SKILLOPT_GATE_REGRESSION_GAIN=0.10 ./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-$s-hard2.json --max-tasks 16 --progress >> akee-bridge/queue-hard2-rest.log 2>&1
  echo "=== $s-hard2 done $(date +%H:%M:%S) ===" >> akee-bridge/queue-hard2-rest.log
done
echo "HARD2 REST COMPLETE" >> akee-bridge/queue-hard2-rest.log
