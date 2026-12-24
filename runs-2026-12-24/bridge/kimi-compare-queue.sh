#!/bin/bash
cd ~/workspace/skillopt
./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-systematic-debugging-general1.json --max-tasks 16 --progress > akee-bridge/kimi-sd-general1-20261223.log 2>&1
echo "SD_DONE exit=$?" >> akee-bridge/kimi-compare-20261223.log
./run-mixed-sleep.sh skillopt-sleep run --project ~/workspace --backend azure_openai --tasks-file akee-bridge/tasks-general-brainstorming-general1.json --max-tasks 16 --progress > akee-bridge/kimi-bs-general1-20261223.log 2>&1
echo "BS_DONE exit=$?" >> akee-bridge/kimi-compare-20261223.log
cp ~/.skillopt-sleep/config-neon.json ~/.skillopt-sleep/config.json
echo "NEON_CONFIG_RESTORED" >> akee-bridge/kimi-compare-20261223.log
