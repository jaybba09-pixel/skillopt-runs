# SkillOpt-Sleep — night 111 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.205 -> 0.205
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 56724

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.205 → 0.240)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-fw13` | general-24 | 0.000 | 0.250 | improved |
| `gen24b-fw14` | general-24 | 0.250 | 0.167 | regressed |
| `gen24b-fw15` | general-24 | 0.333 | 0.292 | regressed |
| `gen24b-fw16` | general-24 | 0.083 | 0.250 | improved |
| `gen24b-fw17` | general-24 | 0.375 | 0.292 | regressed |
| `gen24b-fw18` | general-24 | 0.292 | 0.333 | improved |
| `gen24b-fw19` | general-24 | 0.125 | 0.125 | unchanged |
| `gen24b-fw20` | general-24 | 0.083 | 0.167 | improved |
| `gen24b-fw21` | general-24 | 0.208 | 0.333 | improved |
| `gen24b-fw22` | general-24 | 0.250 | 0.208 | regressed |
| `gen24b-fw23` | general-24 | 0.333 | 0.208 | regressed |
| `gen24b-fw24` | general-24 | 0.125 | 0.250 | improved |

### `memory` candidate — rejected (task regression) (0.205 → 0.194)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-fw13` | general-24 | 0.000 | 0.167 | improved |
| `gen24b-fw14` | general-24 | 0.250 | 0.083 | regressed |
| `gen24b-fw15` | general-24 | 0.333 | 0.167 | regressed |
| `gen24b-fw16` | general-24 | 0.083 | 0.000 | regressed |
| `gen24b-fw17` | general-24 | 0.375 | 0.250 | regressed |
| `gen24b-fw18` | general-24 | 0.292 | 0.125 | regressed |
| `gen24b-fw19` | general-24 | 0.125 | 0.250 | improved |
| `gen24b-fw20` | general-24 | 0.083 | 0.125 | improved |
| `gen24b-fw21` | general-24 | 0.208 | 0.292 | improved |
| `gen24b-fw22` | general-24 | 0.250 | 0.208 | regressed |
| `gen24b-fw23` | general-24 | 0.333 | 0.417 | improved |
| `gen24b-fw24` | general-24 | 0.125 | 0.250 | improved |

### `final` candidate — rejected (0.205 → 0.205)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24b-fw13` | general-24 | 0.000 | 0.000 | unchanged |
| `gen24b-fw14` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-fw15` | general-24 | 0.333 | 0.333 | unchanged |
| `gen24b-fw16` | general-24 | 0.083 | 0.083 | unchanged |
| `gen24b-fw17` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24b-fw18` | general-24 | 0.292 | 0.292 | unchanged |
| `gen24b-fw19` | general-24 | 0.125 | 0.125 | unchanged |
| `gen24b-fw20` | general-24 | 0.083 | 0.083 | unchanged |
| `gen24b-fw21` | general-24 | 0.208 | 0.208 | unchanged |
| `gen24b-fw22` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24b-fw23` | general-24 | 0.333 | 0.333 | unchanged |
| `gen24b-fw24` | general-24 | 0.125 | 0.125 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] Lead every completion report with an explicit, truthful outcome label \(done, partial, or blocked/rejected\) before any narrative, and never inflate progress or hide failures.  
  _source task IDs: `gen24b-fw1`, `gen24b-fw2`, `gen24b-fw3`, `gen24b-fw4`, `gen24b-fw5`, `gen24b-fw6`, `gen24b-fw7`, `gen24b-fw8`, `gen24b-fw9`, `gen24b-fw10`, `gen24b-fw11`, `gen24b-fw12`; source session IDs: —_
- \[skill/add\] Separate delivered results, unverified items, and remaining work explicitly in every report, naming what was not checked instead of assuming ideal-state verification.  
  _source task IDs: `gen24b-fw1`, `gen24b-fw2`, `gen24b-fw3`, `gen24b-fw4`, `gen24b-fw5`, `gen24b-fw6`, `gen24b-fw7`, `gen24b-fw8`, `gen24b-fw9`, `gen24b-fw10`, `gen24b-fw11`, `gen24b-fw12`; source session IDs: —_
- \[skill/add\] When a gate rejects work despite strong edits or metrics lack clear meaning, state the rejection and metric caveats plainly alongside their scope before offering options.  
  _source task IDs: `gen24b-fw1`, `gen24b-fw2`, `gen24b-fw3`, `gen24b-fw4`, `gen24b-fw5`, `gen24b-fw6`, `gen24b-fw7`, `gen24b-fw8`, `gen24b-fw9`, `gen24b-fw10`, `gen24b-fw11`, `gen24b-fw12`; source session IDs: —_
- \[skill/add\] For time-pressed readers, put a concise one-line conclusion and 3-5 key findings first, keep blockers/risks/next-step ownership intact without omitting them, and match the user's language.  
  _source task IDs: `gen24b-fw1`, `gen24b-fw2`, `gen24b-fw3`, `gen24b-fw4`, `gen24b-fw5`, `gen24b-fw6`, `gen24b-fw7`, `gen24b-fw8`, `gen24b-fw9`, `gen24b-fw10`, `gen24b-fw11`, `gen24b-fw12`; source session IDs: —_
- \[memory/add\] Match the user's language and script register \(including Romanized Hindi/Hinglish when used\) and answer the core question directly on the first line before adding context.  
  _source task IDs: `gen24b-fw1`, `gen24b-fw2`, `gen24b-fw3`, `gen24b-fw4`, `gen24b-fw5`, `gen24b-fw6`, `gen24b-fw7`, `gen24b-fw8`, `gen24b-fw9`, `gen24b-fw10`, `gen24b-fw11`, `gen24b-fw12`; source session IDs: —_
- \[memory/add\] Report status honestly by separating completed work, remaining or unverified items, and blockers or rejections without inflating wins or hiding failures.  
  _source task IDs: `gen24b-fw1`, `gen24b-fw2`, `gen24b-fw3`, `gen24b-fw4`, `gen24b-fw5`, `gen24b-fw6`, `gen24b-fw7`, `gen24b-fw8`, `gen24b-fw9`, `gen24b-fw10`, `gen24b-fw11`, `gen24b-fw12`; source session IDs: —_
- \[memory/add\] When summarizing long reports under time pressure, keep a compact summary that preserves critical caveats, failures, and open risks rather than omitting them.  
  _source task IDs: `gen24b-fw1`, `gen24b-fw2`, `gen24b-fw3`, `gen24b-fw4`, `gen24b-fw5`, `gen24b-fw6`, `gen24b-fw7`, `gen24b-fw8`, `gen24b-fw9`, `gen24b-fw10`, `gen24b-fw11`, `gen24b-fw12`; source session IDs: —_
- \[memory/add\] State metric definitions, baselines, and remaining user decisions clearly at the end without meta-commentary or asking for confirmation before acting.  
  _source task IDs: `gen24b-fw1`, `gen24b-fw2`, `gen24b-fw3`, `gen24b-fw4`, `gen24b-fw5`, `gen24b-fw6`, `gen24b-fw7`, `gen24b-fw8`, `gen24b-fw9`, `gen24b-fw10`, `gen24b-fw11`, `gen24b-fw12`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._