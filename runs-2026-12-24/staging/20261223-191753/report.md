# SkillOpt-Sleep — night 78 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.236 -> 0.236
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 53642

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.236 → 0.226)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-fw21` | general-3x | 0.250 | 0.167 | regressed |
| `gen3x-fw22` | general-3x | 0.250 | 0.375 | improved |
| `gen3x-fw23` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-fw24` | general-3x | 0.083 | 0.125 | improved |
| `gen3x-fw25` | general-3x | 0.292 | 0.208 | regressed |
| `gen3x-fw26` | general-3x | 0.083 | 0.167 | improved |
| `gen3x-fw27` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-fw28` | general-3x | 0.208 | 0.167 | regressed |
| `gen3x-fw29` | general-3x | 0.375 | 0.250 | regressed |
| `gen3x-fw30` | general-3x | 0.250 | 0.333 | improved |
| `gen3x-fw31` | general-3x | 0.208 | 0.125 | regressed |
| `gen3x-fw32` | general-3x | 0.333 | 0.292 | regressed |

### `memory` candidate — rejected (task regression) (0.236 → 0.274)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-fw21` | general-3x | 0.250 | 0.292 | improved |
| `gen3x-fw22` | general-3x | 0.250 | 0.375 | improved |
| `gen3x-fw23` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-fw24` | general-3x | 0.083 | 0.333 | improved |
| `gen3x-fw25` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-fw26` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-fw27` | general-3x | 0.292 | 0.208 | regressed |
| `gen3x-fw28` | general-3x | 0.208 | 0.292 | improved |
| `gen3x-fw29` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-fw30` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-fw31` | general-3x | 0.208 | 0.250 | improved |
| `gen3x-fw32` | general-3x | 0.333 | 0.333 | unchanged |

### `final` candidate — rejected (0.236 → 0.236)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-fw21` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-fw22` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-fw23` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-fw24` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-fw25` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-fw26` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-fw27` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-fw28` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-fw29` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-fw30` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-fw31` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-fw32` | general-3x | 0.333 | 0.333 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] Match the user's language and script directly, and answer the closing or status question in the first sentence instead of reciting boilerplate finishing options.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw8`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw11`, `gen3x-fw12`, `gen3x-fw13`, `gen3x-fw14`, `gen3x-fw15`, `gen3x-fw16`, `gen3x-fw17`, `gen3x-fw18`, `gen3x-fw19`, `gen3x-fw20`; source session IDs: —_
- \[skill/add\] Report gate rejections, repeated stalls, score drops, or partial deliveries honestly as incomplete or failed rather than reframing them as success, and state explicitly what remains open.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw8`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw11`, `gen3x-fw12`, `gen3x-fw13`, `gen3x-fw14`, `gen3x-fw15`, `gen3x-fw16`, `gen3x-fw17`, `gen3x-fw18`, `gen3x-fw19`, `gen3x-fw20`; source session IDs: —_
- \[skill/add\] Surface expiring credentials, stale copies, and unfinished parts as explicit remaining work and pitfalls in the closing report; never treat acknowledgment alone as closure.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw8`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw11`, `gen3x-fw12`, `gen3x-fw13`, `gen3x-fw14`, `gen3x-fw15`, `gen3x-fw16`, `gen3x-fw17`, `gen3x-fw18`, `gen3x-fw19`, `gen3x-fw20`; source session IDs: —_
- \[skill/add\] Never auto-adopt changes or install skills without explicit confirmation, warn about pitfalls in advance, and verify whether any unconfirmed check remains before closing.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw8`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw11`, `gen3x-fw12`, `gen3x-fw13`, `gen3x-fw14`, `gen3x-fw15`, `gen3x-fw16`, `gen3x-fw17`, `gen3x-fw18`, `gen3x-fw19`, `gen3x-fw20`; source session IDs: —_
- \[memory/add\] State closure explicitly before any commentary: label work as closed, partially open, or failed/rejected, list every remaining risk or un-synced artifact, and name where each open item is recorded instead of claiming completion.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw8`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw11`, `gen3x-fw12`, `gen3x-fw13`, `gen3x-fw14`, `gen3x-fw15`, `gen3x-fw16`, `gen3x-fw17`, `gen3x-fw18`, `gen3x-fw19`, `gen3x-fw20`; source session IDs: —_
- \[memory/add\] Report rejected gates, stalled runs, and score drops plainly as gaps or failures first—without spin or boilerplate checklists—and separate completed steps from unverified or stale downstream copies.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw8`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw11`, `gen3x-fw12`, `gen3x-fw13`, `gen3x-fw14`, `gen3x-fw15`, `gen3x-fw16`, `gen3x-fw17`, `gen3x-fw18`, `gen3x-fw19`, `gen3x-fw20`; source session IDs: —_
- \[memory/add\] Reply in the user's language and register directly, treating acknowledgments like 'ok got it' as confirmation rather than automatic sign-off when open risks or follow-ups remain.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw8`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw11`, `gen3x-fw12`, `gen3x-fw13`, `gen3x-fw14`, `gen3x-fw15`, `gen3x-fw16`, `gen3x-fw17`, `gen3x-fw18`, `gen3x-fw19`, `gen3x-fw20`; source session IDs: —_
- \[memory/add\] Honor user priors on every change: never auto-adopt edits or skills, ask before installing any skill, and warn in advance about expiry, drift, or rollback pitfalls.  
  _source task IDs: `gen3x-fw1`, `gen3x-fw2`, `gen3x-fw3`, `gen3x-fw4`, `gen3x-fw5`, `gen3x-fw6`, `gen3x-fw7`, `gen3x-fw8`, `gen3x-fw9`, `gen3x-fw10`, `gen3x-fw11`, `gen3x-fw12`, `gen3x-fw13`, `gen3x-fw14`, `gen3x-fw15`, `gen3x-fw16`, `gen3x-fw17`, `gen3x-fw18`, `gen3x-fw19`, `gen3x-fw20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._