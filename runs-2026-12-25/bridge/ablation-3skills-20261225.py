#!/usr/bin/env python3
"""Ablations 2026-12-25 (user order 09:16 IST): verification 2+5, finishing-work 1+2+4+7,
writing-skills 2+5+6. Held-out 12 each, Qwen 3.8 Max via xkiro2 route, baseline from
the original cycle's gate_trials. Edits pulled by index from staging rejected_edits
(numbering = skill edits first, then memory edits, as reported to user)."""
import json, sys, time, urllib.request, urllib.error
sys.path.insert(0, "/home/hatch/workspace/skillopt")
from skillopt_sleep.judges import score_rule_judge
from skillopt_sleep import prompts as pr

BR = "/home/hatch/workspace/skillopt/akee-bridge"
JOBS = {
    "ver25": dict(skill="general-verification", stage="20261225-023434",
                  tasks="tasks-general-verification-24b.json", picks=[2, 5]),
    "fw1247": dict(skill="general-finishing-work", stage="20261225-024516",
                   tasks="tasks-general-finishing-work-24b.json", picks=[1, 2, 4, 7]),
    "ws256": dict(skill="general-writing-skills", stage="20261225-030109",
                  tasks="tasks-general-writing-skills-24b.json", picks=[2, 5, 6]),
}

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
        except Exception as e:
            print(f"  ERR {type(e).__name__} attempt {attempt+1}", flush=True)
            time.sleep(20)
    raise RuntimeError("call failed after retries")

def run(tag):
    cfg = JOBS[tag]
    rep = json.load(open(f"/home/hatch/workspace/.skillopt-sleep/staging/{cfg['stage']}/report.json"))
    all_edits = rep["rejected_edits"]
    edits = [all_edits[i - 1]["content"] for i in cfg["picks"]]
    print(f"=== {tag} {cfg['skill']} picks={cfg['picks']} ===", flush=True)
    for i, e in zip(cfg["picks"], edits):
        print(f"edit {i} [{all_edits[i-1]['target']}]: {e}", flush=True)
    skill = open(f"{BR}/{cfg['skill']}/SKILL.md").read()
    cand = skill.rstrip() + "\n\n## Learned rules\n" + "\n".join(f"- {e}" for e in edits) + "\n"
    for e in edits:
        assert e in cand
    open(f"{BR}/ablation-{tag}-candidate-SKILL.md", "w").write(cand)

    tasks = json.load(open(f"{BR}/{cfg['tasks']}"))["tasks"]
    val = [t for t in tasks if t.get("split") == "val"]
    assert len(val) == 12, len(val)
    baseline = {}
    for d in rep["gate_trials"][0]["task_deltas"]:
        baseline[d.get("task_id") or d.get("id")] = d["baseline_score"]
    assert all(t["id"] in baseline for t in val), [t["id"] for t in val]

    results, tot = [], 0
    for t in val:
        prompt = pr.render("attempt", {"__SKILL__": cand, "__MEMORY__": "(none)",
                                       "__INTENT__": t["intent"],
                                       "__CONTEXT__": t.get("context_excerpt", "")})
        resp, usage = call(prompt)
        tot += usage.get("total_tokens", 0)
        hard, soft, why = score_rule_judge(t["judge"], resp)
        b = baseline[t["id"]]
        results.append({"id": t["id"], "intent": t["intent"], "baseline": round(b, 3),
                        "candidate": round(soft, 3), "response": resp})
        print(f"{t['id']} baseline={b:.3f} candidate={soft:.3f}", flush=True)

    cand_avg = sum(r["candidate"] for r in results) / 12
    base_avg = sum(baseline[t["id"]] for t in val) / 12
    imp = sum(1 for r in results if r["candidate"] > r["baseline"] + 0.001)
    reg = sum(1 for r in results if r["candidate"] < r["baseline"] - 0.001)
    same = 12 - imp - reg
    gain = cand_avg - base_avg
    gate = "ACCEPT" if (gain > 0 and (reg == 0 or (reg == 1 and gain >= 0.10))) else "REJECT"
    out = {"tag": tag, "skill": cfg["skill"], "picks": cfg["picks"], "edits": edits,
           "baseline_avg": round(base_avg, 3), "candidate_avg": round(cand_avg, 3),
           "gain": round(gain, 3), "improved": imp, "same": same, "regressed": reg,
           "gate": gate, "tokens": tot, "results": results}
    json.dump(out, open(f"{BR}/ablation-{tag}-20261225.json", "w"), ensure_ascii=False, indent=2)
    print(json.dumps({k: out[k] for k in out if k not in ("results", "edits")}, indent=2), flush=True)

if __name__ == "__main__":
    run(sys.argv[1])
