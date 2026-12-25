#!/usr/bin/env python3
"""Ablation: subagent-driven edits 1,3,7 (edit 2 tay format NAHI).
Direct candidate eval, held-out 12, Qwen student, mixed gate score."""
import json, sys, time, urllib.request, urllib.error, hashlib
sys.path.insert(0, "/home/hatch/workspace/skillopt")
from skillopt_sleep.judges import score_rule_judge
from skillopt_sleep import prompts as pr

BR = "/home/hatch/workspace/skillopt/akee-bridge"
STAGING = "20261224-104725"
IDXS = [1, 3, 7]

def call(prompt):
    body = json.dumps({"model": "free/qwen-3.8-max",
                       "messages": [{"role": "user", "content": prompt}],
                       "max_tokens": 512}).encode()
    for attempt in range(10):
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
        except Exception as e:
            print(f"  ERR {e} attempt {attempt+1}", flush=True)
            time.sleep(20)
    raise RuntimeError("call failed after retries")

skill_path = f"{BR}/general-subagent-driven/SKILL.md"
skill = open(skill_path).read()
md5_before = hashlib.md5(skill.encode()).hexdigest()
rep = json.load(open(f"/home/hatch/workspace/.skillopt-sleep/staging/{STAGING}/report.json"))
edits = [rep["rejected_edits"][i-1]["content"] for i in IDXS]
assert not any("Faisla" in e and "self-contained" in e for e in edits), "edit 2 ghus gaya"
block = "\n".join(f"- {e}" for e in edits)
cand = skill.replace("<!-- SKILLOPT-SLEEP:LEARNED END -->",
                     block + "\n<!-- SKILLOPT-SLEEP:LEARNED END -->")
for e in edits:
    assert e in cand
open(f"{BR}/ablation-sd137-candidate-SKILL.md", "w").write(cand)

tasks = json.load(open(f"{BR}/tasks-general-subagent-driven-24.json"))["tasks"]
val = [t for t in tasks if t.get("split") == "val"]
assert len(val) == 12
ev = [json.loads(l) for l in open(f"/home/hatch/workspace/.skillopt-sleep/staging/{STAGING}/evidence.jsonl")]
trial = [e for e in ev if e.get("stage") == "gate" and e.get("event") == "trial"][0]
baseline = {d["task_id"]: d["baseline_score"] for d in trial["task_deltas"]}

results, tot = [], 0
for t in val:
    prompt = pr.render("attempt", {"__SKILL__": cand, "__MEMORY__": "(none)",
                                   "__INTENT__": t["intent"],
                                   "__CONTEXT__": t.get("context_excerpt", "")})
    resp, usage = call(prompt)
    tot += usage.get("total_tokens", 0)
    hard, soft, why = score_rule_judge(t["judge"], resp)
    mixed = 0.5 * hard + 0.5 * soft
    b = baseline[t["id"]]
    results.append({"id": t["id"], "intent": t["intent"], "baseline": round(b, 3),
                    "candidate": round(mixed, 3), "hard": hard, "soft": round(soft, 3),
                    "response": resp})
    print(f"sd137 {t['id']} baseline={b:.3f} candidate={mixed:.3f} (soft={soft:.3f})", flush=True)
    time.sleep(13)

cand_avg = sum(r["candidate"] for r in results) / 12
base_avg = sum(baseline.values()) / 12
imp = sum(1 for r in results if r["candidate"] > r["baseline"] + 0.001)
reg = sum(1 for r in results if r["candidate"] < r["baseline"] - 0.001)
same = 12 - imp - reg
gain = cand_avg - base_avg
gate = "ACCEPT" if (gain > 0 and (reg == 0 or (reg == 1 and gain >= 0.10))) else "REJECT"
md5_after = hashlib.md5(open(skill_path, "rb").read()).hexdigest()
out = {"skill": "general-subagent-driven", "edit_idxs": IDXS, "edits": edits,
       "baseline_avg": round(base_avg, 3), "candidate_avg": round(cand_avg, 3),
       "gain": round(gain, 3), "improved": imp, "same": same, "regressed": reg,
       "gate": gate, "tokens": tot, "skill_md5_unchanged": md5_before == md5_after,
       "results": results}
json.dump(out, open(f"{BR}/ablation-sd137-20261224.json", "w"), ensure_ascii=False, indent=2)
print(json.dumps({k: out[k] for k in out if k not in ("results", "edits")}, indent=2), flush=True)
print("ALL DONE")
