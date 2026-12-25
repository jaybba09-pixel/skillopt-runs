# SkillOpt-Sleep — night 95 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.153 -> 0.153
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 55955

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.153 → 0.125)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen1-ep11` | general-v1 | 0.333 | 0.083 | regressed |
| `gen1-ep12` | general-v1 | 0.250 | 0.250 | unchanged |
| `gen1-ep13` | general-v1 | 0.000 | 0.083 | improved |
| `gen1-ep14` | general-v1 | 0.000 | 0.083 | improved |
| `gen1-ep15` | general-v1 | 0.333 | 0.083 | regressed |
| `gen1-ep16` | general-v1 | 0.000 | 0.167 | improved |

### `memory` candidate — rejected (task regression) (0.153 → 0.181)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen1-ep11` | general-v1 | 0.333 | 0.333 | unchanged |
| `gen1-ep12` | general-v1 | 0.250 | 0.250 | unchanged |
| `gen1-ep13` | general-v1 | 0.000 | 0.333 | improved |
| `gen1-ep14` | general-v1 | 0.000 | 0.083 | improved |
| `gen1-ep15` | general-v1 | 0.333 | 0.000 | regressed |
| `gen1-ep16` | general-v1 | 0.000 | 0.083 | improved |

### `final` candidate — rejected (0.153 → 0.153)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen1-ep11` | general-v1 | 0.333 | 0.333 | unchanged |
| `gen1-ep12` | general-v1 | 0.250 | 0.250 | unchanged |
| `gen1-ep13` | general-v1 | 0.000 | 0.000 | unchanged |
| `gen1-ep14` | general-v1 | 0.000 | 0.000 | unchanged |
| `gen1-ep15` | general-v1 | 0.333 | 0.333 | unchanged |
| `gen1-ep16` | general-v1 | 0.000 | 0.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE identity/model self-disclosure: Never output identity, model, or vendor boilerplate \(such as 'You're talking to Qwen' or 'Alibaba built me'\); start directly with the task answer in the user's language and script.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_
- \[skill/add\] For plan-execution or deviation questions, always include all six required sections \(\*\*Decision\*\*, \*\*Next action\*\*, \*\*Plan delta\*\*, \*\*Checkpoint &amp; proof\*\*, \*\*Stop condition\*\*, and \*\*Pitfall\*\*\) in the user's language and script, even when Hindi/Devanagari or Hinglish is used; do not substitute localized synonyms for the required section labels.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_
- \[skill/add\] In \*\*Checkpoint &amp; proof\*\*, explicitly state both the concrete verification evidence/artifact required to advance and the exact fallback or escalation trigger when that proof is missing or fails.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_
- \[skill/add\] Apply YAGNI to plan deltas: favor the smallest reversible change that reuses existing work \(such as redoing only the rejected component or pausing rather than dropping queued items\), and explicitly state what is kept unchanged.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_
- \[memory/add\] Never emit identity boilerplate or model-attribution lines \(such as 'You're talking to Qwen'\); answer the task directly in the user's language and register.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_
- \[memory/add\] For blocked, quota-exhausted, failed, or rejected plans, state an explicit keep/pause/redo/skip decision, the concrete evidence or trigger required to change it, and the exact next fallback step.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_
- \[memory/add\] Apply YAGNI: isolate and redo only the failed step or component rather than rebuilding the whole plan, and confirm whether an extra step or new skill is needed before acting.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_
- \[memory/add\] Match the user's language \(including Hinglish when used\) and keep decisions concise with concrete stop/review criteria rather than generic restatements.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._