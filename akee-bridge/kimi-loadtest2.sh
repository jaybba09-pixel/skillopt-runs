#!/bin/bash
LOG=akee-bridge/kimi-loadtest2-2026-12-07.log
echo "$(date '+%F %T %Z') LOADTEST2 START: 10 min, added ~6 calls/3min (1 per 30s) on top of running cycle => total new baseline 10-12/3min" >> "$LOG"
END=$(( $(date +%s) + 600 ))
N=0; OK=0; ERR=0
while [ "$(date +%s)" -lt "$END" ]; do
  N=$((N+1))
  T0=$(date +%s)
  OUT=$(python3 ~/workspace/custom-connectors/custom.nvidia/bin/nvidia.py chat moonshotai/kimi-k3.1-pro "What is $N+$N? Answer with just the number." 2>&1)
  RC=$?
  T1=$(date +%s)
  if [ $RC -eq 0 ]; then
    OK=$((OK+1))
    echo "$(date '+%T') call $N OK latency=$((T1-T0))s" >> "$LOG"
  else
    ERR=$((ERR+1))
    echo "$(date '+%T') call $N ERROR rc=$RC latency=$((T1-T0))s detail=$(echo "$OUT" | tail -c 200 | tr '\n' ' ')" >> "$LOG"
  fi
  ELAPSED=$(( $(date +%s) - T0 ))
  WAIT=$(( 30 - ELAPSED ))
  [ "$WAIT" -gt 0 ] && sleep "$WAIT"
done
echo "$(date '+%F %T %Z') LOADTEST2 DONE: total=$N ok=$OK errors=$ERR" >> "$LOG"
