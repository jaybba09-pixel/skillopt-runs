# SkillOpt-Sleep — night 79 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.316 -> 0.316
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 68008

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.316 → 0.333)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dp21` | general-3x | 0.208 | 0.417 | improved |
| `gen3x-dp22` | general-3x | 0.208 | 0.292 | improved |
| `gen3x-dp23` | general-3x | 0.417 | 0.333 | regressed |
| `gen3x-dp24` | general-3x | 0.292 | 0.125 | regressed |
| `gen3x-dp25` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-dp26` | general-3x | 0.208 | 0.292 | improved |
| `gen3x-dp27` | general-3x | 0.250 | 0.292 | improved |
| `gen3x-dp28` | general-3x | 0.417 | 0.333 | regressed |
| `gen3x-dp29` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-dp30` | general-3x | 0.458 | 0.375 | regressed |
| `gen3x-dp31` | general-3x | 0.375 | 0.333 | regressed |
| `gen3x-dp32` | general-3x | 0.208 | 0.417 | improved |

### `memory` candidate — rejected (task regression) (0.316 → 0.434)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dp21` | general-3x | 0.208 | 1.000 | improved |
| `gen3x-dp22` | general-3x | 0.208 | 0.417 | improved |
| `gen3x-dp23` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-dp24` | general-3x | 0.292 | 0.250 | regressed |
| `gen3x-dp25` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-dp26` | general-3x | 0.208 | 0.333 | improved |
| `gen3x-dp27` | general-3x | 0.250 | 0.167 | regressed |
| `gen3x-dp28` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-dp29` | general-3x | 0.417 | 1.000 | improved |
| `gen3x-dp30` | general-3x | 0.458 | 0.333 | regressed |
| `gen3x-dp31` | general-3x | 0.375 | 0.250 | regressed |
| `gen3x-dp32` | general-3x | 0.208 | 0.292 | improved |

### `final` candidate — rejected (0.316 → 0.316)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-dp21` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-dp22` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-dp23` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-dp24` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-dp25` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-dp26` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-dp27` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-dp28` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-dp29` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-dp30` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-dp31` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-dp32` | general-3x | 0.208 | 0.208 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] Respond in the user's exact language and register, leading with a direct parallel-vs-sequential verdict before explaining dependencies, shared state, or ordering.  
  _source task IDs: `gen3x-dp1`, `gen3x-dp2`, `gen3x-dp3`, `gen3x-dp4`, `gen3x-dp5`, `gen3x-dp6`, `gen3x-dp7`, `gen3x-dp8`, `gen3x-dp9`, `gen3x-dp10`, `gen3x-dp11`, `gen3x-dp12`, `gen3x-dp13`, `gen3x-dp14`, `gen3x-dp15`, `gen3x-dp16`, `gen3x-dp17`, `gen3x-dp18`, `gen3x-dp19`, `gen3x-dp20`; source session IDs: —_
- \[skill/add\] Treat active cycles, queues, shared providers, and rate limits as potential coupling constraints; verify independence and state the bottleneck or pitfall upfront before recommending parallel runs.  
  _source task IDs: `gen3x-dp1`, `gen3x-dp2`, `gen3x-dp3`, `gen3x-dp4`, `gen3x-dp5`, `gen3x-dp6`, `gen3x-dp7`, `gen3x-dp8`, `gen3x-dp9`, `gen3x-dp10`, `gen3x-dp11`, `gen3x-dp12`, `gen3x-dp13`, `gen3x-dp14`, `gen3x-dp15`, `gen3x-dp16`, `gen3x-dp17`, `gen3x-dp18`, `gen3x-dp19`, `gen3x-dp20`; source session IDs: —_
- \[skill/add\] For conceptual or trade-off questions, answer directly from the user's stated items without asking for permission or restating missing inputs; reserve execution gates for actual side-effecting work.  
  _source task IDs: `gen3x-dp1`, `gen3x-dp2`, `gen3x-dp3`, `gen3x-dp4`, `gen3x-dp5`, `gen3x-dp6`, `gen3x-dp7`, `gen3x-dp8`, `gen3x-dp9`, `gen3x-dp10`, `gen3x-dp11`, `gen3x-dp12`, `gen3x-dp13`, `gen3x-dp14`, `gen3x-dp15`, `gen3x-dp16`, `gen3x-dp17`, `gen3x-dp18`, `gen3x-dp19`, `gen3x-dp20`; source session IDs: —_
- \[memory/add\] Match the user's language and script directly \(for example, Roman Urdu/Hinglish when asked in Roman Urdu/Hinglish\), and answer the actual question asked instead of claiming inputs are missing.  
  _source task IDs: `gen3x-dp1`, `gen3x-dp2`, `gen3x-dp3`, `gen3x-dp4`, `gen3x-dp5`, `gen3x-dp6`, `gen3x-dp7`, `gen3x-dp8`, `gen3x-dp9`, `gen3x-dp10`, `gen3x-dp11`, `gen3x-dp12`, `gen3x-dp13`, `gen3x-dp14`, `gen3x-dp15`, `gen3x-dp16`, `gen3x-dp17`, `gen3x-dp18`, `gen3x-dp19`, `gen3x-dp20`; source session IDs: —_
- \[memory/add\] Lead with the direct concurrency verdict \(parallel, partial block, or sequential\) and concise reasoning based on shared state, file writes, data dependencies, and timing constraints before adding decomposition plans.  
  _source task IDs: `gen3x-dp1`, `gen3x-dp2`, `gen3x-dp3`, `gen3x-dp4`, `gen3x-dp5`, `gen3x-dp6`, `gen3x-dp7`, `gen3x-dp8`, `gen3x-dp9`, `gen3x-dp10`, `gen3x-dp11`, `gen3x-dp12`, `gen3x-dp13`, `gen3x-dp14`, `gen3x-dp15`, `gen3x-dp16`, `gen3x-dp17`, `gen3x-dp18`, `gen3x-dp19`, `gen3x-dp20`; source session IDs: —_
- \[memory/add\] Warn in advance about operational pitfalls—such as concurrent writes to the same file, rate limits across providers, and audio-before-video timing dependencies—and explain concrete dependency checks before execution.  
  _source task IDs: `gen3x-dp1`, `gen3x-dp2`, `gen3x-dp3`, `gen3x-dp4`, `gen3x-dp5`, `gen3x-dp6`, `gen3x-dp7`, `gen3x-dp8`, `gen3x-dp9`, `gen3x-dp10`, `gen3x-dp11`, `gen3x-dp12`, `gen3x-dp13`, `gen3x-dp14`, `gen3x-dp15`, `gen3x-dp16`, `gen3x-dp17`, `gen3x-dp18`, `gen3x-dp19`, `gen3x-dp20`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install skills automatically; always surface risks and ask for explicit confirmation before adopting or running new skills.  
  _source task IDs: `gen3x-dp1`, `gen3x-dp2`, `gen3x-dp3`, `gen3x-dp4`, `gen3x-dp5`, `gen3x-dp6`, `gen3x-dp7`, `gen3x-dp8`, `gen3x-dp9`, `gen3x-dp10`, `gen3x-dp11`, `gen3x-dp12`, `gen3x-dp13`, `gen3x-dp14`, `gen3x-dp15`, `gen3x-dp16`, `gen3x-dp17`, `gen3x-dp18`, `gen3x-dp19`, `gen3x-dp20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._