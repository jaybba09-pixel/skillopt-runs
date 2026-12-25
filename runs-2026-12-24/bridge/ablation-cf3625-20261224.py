#!/usr/bin/env python3
"""Ablation: criteria-first + edit3 + edit6 + seedha jawab (2/5 saar), held-out 12, Qwen via xkiro2 route."""
import json, sys, time, urllib.request, urllib.error
sys.path.insert(0, "/home/hatch/workspace/skillopt")
from skillopt_sleep.judges import score_rule_judge
from skillopt_sleep import prompts as pr

EDITS = [
 "Give the direct, complete answer to the user's actual question in the opening lines, in one go. Do not stall for an external checklist, ask clarifying questions, or defer the work; state your working assumptions briefly and proceed, then add structure or detail after the direct answer.",
 "Name concrete pass/fail criteria and failure modes tied to the actual task at hand — too strict versus too loose, drift, and the verification steps. Do not give invented numbers, placeholders, or half-finished drafts.",
 "Enumerate concrete comparisons, failure modes, and checks grounded in the actual situation in the question. Do not repeat generic slogans or a fixed set of rules.",
]
skill = open("/home/hatch/workspace/skillopt/akee-bridge/general-criteria-first/SKILL.md").read()
cand = skill.rstrip() + "\n\n## Learned rules\n" + "\n".join(f"- {e}" for e in EDITS) + "\n"
for e in EDITS: assert e in cand
open("/home/hatch/workspace/skillopt/akee-bridge/ablation-cf3625-candidate-SKILL.md", "w").write(cand)

tasks = json.load(open("/home/hatch/workspace/skillopt/akee-bridge/tasks-general-criteria-first-24.json"))["tasks"]
val = [t for t in tasks if t.get("split") == "val"]
assert len(val) == 12, len(val)
rep = json.load(open("/home/hatch/workspace/.skillopt-sleep/staging/20261224-122904/report.json"))
deltas = rep["gate_trials"][0]["task_deltas"]
baseline = {}
for d in deltas:
    tid = d.get("task_id") or d.get("id")
    baseline[tid] = d["baseline_score"]
print("baseline ids:", baseline, flush=True)
assert all(t["id"] in baseline for t in val), [t["id"] for t in val]

def call(prompt):
    body = json.dumps({"model": "free/qwen-3.8-max",
                       "messages": [{"role": "user", "content": prompt}],
                       "max_tokens": 512}).encode()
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
            time.sleep(65 if e.code == 429 else 20)
    raise RuntimeError("call failed after retries")

results, tot = [], 0
for t in val:
    prompt = pr.render("attempt", {"__SKILL__": cand, "__MEMORY__": "(none)",
                                   "__INTENT__": t["intent"], "__CONTEXT__": t.get("context_excerpt", "")})
    resp, usage = call(prompt)
    tot += usage.get("total_tokens", 0)
    hard, soft, why = score_rule_judge(t["judge"], resp)
    b = baseline[t["id"]]
    results.append({"id": t["id"], "intent": t["intent"], "baseline": round(b,3),
                    "candidate": round(soft,3), "response": resp})
    print(f"{t['id']} baseline={b:.3f} candidate={soft:.3f}", flush=True)

cand_avg = sum(r["candidate"] for r in results)/12
base_avg = sum(baseline[t["id"]] for t in val)/12
imp = sum(1 for r in results if r["candidate"] > r["baseline"]+0.001)
reg = sum(1 for r in results if r["candidate"] < r["baseline"]-0.001)
same = 12-imp-reg; gain = cand_avg-base_avg
gate = "ACCEPT" if (gain > 0 and (reg == 0 or (reg == 1 and gain >= 0.10))) else "REJECT"
out = {"baseline_avg": round(base_avg,3), "candidate_avg": round(cand_avg,3), "gain": round(gain,3),
       "improved": imp, "same": same, "regressed": reg, "gate": gate, "tokens": tot, "results": results}
json.dump(out, open("/home/hatch/workspace/skillopt/akee-bridge/ablation-cf3625-20261224.json","w"),
          ensure_ascii=False, indent=2)
print(json.dumps({k: out[k] for k in out if k != "results"}, indent=2))
