#!/bin/bash
LOG=akee-bridge/kimi-loadtest-2026-12-07.log
echo "$(date '+%F %T %Z') LOADTEST START: 10 min, target ~7 calls/3min (1 per 26s), sequential" >> "$LOG"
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
    echo "$(date '+%T') call $N OK latency=$((T1-T0))s reply=$(echo "$OUT" | head -c 40)" >> "$LOG"
  else
    ERR=$((ERR+1))
    echo "$(date '+%T') call $N ERROR rc=$RC latency=$((T1-T0))s detail=$(echo "$OUT" | tail -c 300 | tr '\n' ' ')" >> "$LOG"
  fi
  # pace: next call ~26s after this one started
  ELAPSED=$(( $(date +%s) - T0 ))
  WAIT=$(( 26 - ELAPSED ))
  [ "$WAIT" -gt 0 ] && sleep "$WAIT"
done
echo "$(date '+%F %T %Z') LOADTEST DONE: total=$N ok=$OK errors=$ERR" >> "$LOG"
