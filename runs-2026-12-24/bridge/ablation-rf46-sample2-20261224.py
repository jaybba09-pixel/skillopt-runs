#!/usr/bin/env python3
"""Ablation: receiving-feedback skill + only edits 4 and 6, held-out 12, Qwen student."""
import json, re, sys, time, urllib.request, urllib.error
sys.path.insert(0, "/home/hatch/workspace/skillopt")
from skillopt_sleep.judges import score_rule_judge
from skillopt_sleep import prompts as pr

EDIT4 = ("For rule changes and repeated retries, apply updated rules to future work unless "
         "retroactive edits are explicitly requested, and state an explicit stop/escalation "
         "cap after repeated failures instead of open-ended retries.")
EDIT6 = ("Lead with the concrete immediate action and explicit non-claims on failure reports, "
         "then correct false premises calmly using verifiable evidence (such as fresh screenshots "
         "or raw logs) rather than single scores, stale records, or unverified claims.")

skill = open("/home/hatch/workspace/skillopt/akee-bridge/general-receiving-feedback/SKILL.md").read()
cand = skill.replace("<!-- SKILLOPT-SLEEP:LEARNED END -->",
                     f"- {EDIT4}\n- {EDIT6}\n<!-- SKILLOPT-SLEEP:LEARNED END -->")
assert EDIT4 in cand and EDIT6 in cand
open("/home/hatch/workspace/skillopt/akee-bridge/ablation-rf46-candidate-SKILL.md", "w").write(cand)

tasks = json.load(open("/home/hatch/workspace/skillopt/akee-bridge/tasks-general-receiving-feedback-24.json"))["tasks"]
val = [t for t in tasks if t.get("split") == "val"]
assert len(val) == 12, len(val)
baseline = {"gen3x-rf21":0.417,"gen3x-rf22":0.333,"gen3x-rf23":0.417,"gen3x-rf24":0.333,
            "gen3x-rf25":0.083,"gen3x-rf26":0.083,"gen3x-rf27":0.333,"gen3x-rf28":0.083,
            "gen3x-rf29":0.250,"gen3x-rf30":0.208,"gen3x-rf31":0.083,"gen3x-rf32":0.250}

def call(prompt):
    body = json.dumps({"model": "free/qwen-3.8-max",
                       "messages": [{"role": "user", "content": prompt}],
                       "max_tokens": 513}).encode()
    for attempt in range(8):
        req = urllib.request.Request("http://127.0.0.1:18910/v1/chat/completions",
                                     data=body, headers={"Content-Type": "application/json",
                                                         "Authorization": "Bearer local"})
        try:
            with urllib.request.urlopen(req, timeout=240) as r:
                d = json.load(r)
            return d["choices"][0]["message"]["content"], d.get("usage", {})
        except urllib.error.HTTPError as e:
            print(f"  HTTP {e.code} attempt {attempt+1}", flush=True)
            if e.code == 429:
                time.sleep(65)
            else:
                time.sleep(20)
    raise RuntimeError("call failed after retries")

results, tot_tokens = [], 0
for t in val:
    prompt = pr.render("attempt", {"__SKILL__": cand, "__MEMORY__": "(none)",
                                   "__INTENT__": t["intent"], "__CONTEXT__": t.get("context_excerpt", "")})
    resp, usage = call(prompt)
    tot_tokens += usage.get("total_tokens", 0)
    hard, soft, why = score_rule_judge(t["judge"], resp)
    b = baseline[t["id"]]
    results.append({"id": t["id"], "intent": t["intent"], "baseline": b, "candidate": round(soft, 3),
                    "response": resp})
    print(f"{t['id']} baseline={b:.3f} candidate={soft:.3f}", flush=True)
    time.sleep(13)  # student-provider 5 req/min seema

cand_avg = sum(r["candidate"] for r in results) / 12
base_avg = sum(baseline.values()) / 12
imp = sum(1 for r in results if r["candidate"] > r["baseline"] + 0.001)
reg = sum(1 for r in results if r["candidate"] < r["baseline"] - 0.001)
same = 12 - imp - reg
gain = cand_avg - base_avg
gate = "ACCEPT" if (gain > 0 and (reg == 0 or (reg == 1 and gain >= 0.10))) else "REJECT"
out = {"baseline_avg": round(base_avg, 3), "candidate_avg": round(cand_avg, 3), "gain": round(gain, 3),
       "improved": imp, "same": same, "regressed": reg, "gate": gate,
       "tokens": tot_tokens, "results": results}
json.dump(out, open("/home/hatch/workspace/skillopt/akee-bridge/ablation-rf46-sample2-20261224.json", "w"),
          ensure_ascii=False, indent=2)
print(json.dumps({k: out[k] for k in out if k != "results"}, indent=2))
