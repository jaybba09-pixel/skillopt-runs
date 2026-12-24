# SkillOpt-Sleep — night 74 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.333 -> 0.333
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 49873

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.333 → 0.264)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen1-ep11` | general-v1 | 0.250 | 0.250 | unchanged |
| `gen1-ep12` | general-v1 | 0.417 | 0.333 | regressed |
| `gen1-ep13` | general-v1 | 0.167 | 0.250 | improved |
| `gen1-ep14` | general-v1 | 0.417 | 0.167 | regressed |
| `gen1-ep15` | general-v1 | 0.333 | 0.333 | unchanged |
| `gen1-ep16` | general-v1 | 0.417 | 0.250 | regressed |

### `memory` candidate — rejected (task regression) (0.333 → 0.250)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen1-ep11` | general-v1 | 0.250 | 0.250 | unchanged |
| `gen1-ep12` | general-v1 | 0.417 | 0.333 | regressed |
| `gen1-ep13` | general-v1 | 0.167 | 0.333 | improved |
| `gen1-ep14` | general-v1 | 0.417 | 0.167 | regressed |
| `gen1-ep15` | general-v1 | 0.333 | 0.333 | unchanged |
| `gen1-ep16` | general-v1 | 0.417 | 0.083 | regressed |

### `final` candidate — rejected (0.333 → 0.333)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen1-ep11` | general-v1 | 0.250 | 0.250 | unchanged |
| `gen1-ep12` | general-v1 | 0.417 | 0.417 | unchanged |
| `gen1-ep13` | general-v1 | 0.167 | 0.167 | unchanged |
| `gen1-ep14` | general-v1 | 0.417 | 0.417 | unchanged |
| `gen1-ep15` | general-v1 | 0.333 | 0.333 | unchanged |
| `gen1-ep16` | general-v1 | 0.417 | 0.417 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: Always put \*\*Decision\*\*, \*\*Next action\*\*, \*\*Plan delta\*\*, \*\*Checkpoint &amp; proof\*\*, \*\*Stop condition\*\*, and \*\*Pitfall\*\* in the user's exact language and script, keeping every section concise and strictly under 500 words total; when the prompt asks either/or, what next, or when to decide, state the explicit choice and exact trigger/proof threshold directly inside \*\*Decision\*\* before any plan details.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_
- \[skill/add\] In \*\*Checkpoint &amp; proof\*\* and \*\*Stop condition\*\*, name the exact observable artifact, metric, or test required to advance, skip, change angle, or escalate, and explicitly separate verified state from pending/unverified items.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_
- \[skill/add\] In \*\*Plan delta\*\*, explicitly state what continues, what pauses or gets deferred, and what stays unchanged \(including old-&gt;new state or scope boundaries\), without silently expanding or dropping unaffected work.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_
- \[memory/add\] Respond in the same language and register as the user prompt \(including Romanized Hindi/Hinglish when used\), keeping explanations concise and direct rather than overly terse fragments.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_
- \[memory/add\] When handling blockers, quotas, retries, or rejections, state the concrete decision first, separate what pauses vs. continues, and specify the exact verification proof or threshold required before switching or abandoning a plan.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install skills without explicit confirmation, and proactively flag concrete pitfalls \(quota exhaustion, stale state, side effects, regressions\) before recommending execution.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_
- \[memory/add\] Prefer surgical, reversible adjustments \(re-running only the failed stage, isolating one variable, holding standby skills\) over full restarts or deletions, and state concrete next actions and fallback triggers.  
  _source task IDs: `gen1-ep1`, `gen1-ep2`, `gen1-ep3`, `gen1-ep4`, `gen1-ep5`, `gen1-ep6`, `gen1-ep7`, `gen1-ep8`, `gen1-ep9`, `gen1-ep10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._