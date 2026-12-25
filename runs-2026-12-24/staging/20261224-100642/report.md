# SkillOpt-Sleep — night 98 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.240 -> 0.240
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 107048

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.240 → 0.198)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-rf21` | general-3x | 0.417 | 0.333 | regressed |
| `gen3x-rf22` | general-3x | 0.333 | 0.042 | regressed |
| `gen3x-rf23` | general-3x | 0.417 | 0.208 | regressed |
| `gen3x-rf24` | general-3x | 0.333 | 0.292 | regressed |
| `gen3x-rf25` | general-3x | 0.083 | 0.167 | improved |
| `gen3x-rf26` | general-3x | 0.083 | 0.208 | improved |
| `gen3x-rf27` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-rf28` | general-3x | 0.083 | 0.042 | regressed |
| `gen3x-rf29` | general-3x | 0.250 | 0.167 | regressed |
| `gen3x-rf30` | general-3x | 0.208 | 0.250 | improved |
| `gen3x-rf31` | general-3x | 0.083 | 0.000 | regressed |
| `gen3x-rf32` | general-3x | 0.250 | 0.292 | improved |

### `memory` candidate — rejected (task regression) (0.240 → 0.243)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-rf21` | general-3x | 0.417 | 0.292 | regressed |
| `gen3x-rf22` | general-3x | 0.333 | 0.292 | regressed |
| `gen3x-rf23` | general-3x | 0.417 | 0.292 | regressed |
| `gen3x-rf24` | general-3x | 0.333 | 0.000 | regressed |
| `gen3x-rf25` | general-3x | 0.083 | 0.250 | improved |
| `gen3x-rf26` | general-3x | 0.083 | 0.167 | improved |
| `gen3x-rf27` | general-3x | 0.333 | 0.458 | improved |
| `gen3x-rf28` | general-3x | 0.083 | 0.250 | improved |
| `gen3x-rf29` | general-3x | 0.250 | 0.208 | regressed |
| `gen3x-rf30` | general-3x | 0.208 | 0.042 | regressed |
| `gen3x-rf31` | general-3x | 0.083 | 0.292 | improved |
| `gen3x-rf32` | general-3x | 0.250 | 0.375 | improved |

### `final` candidate — rejected (0.240 → 0.240)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-rf21` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-rf22` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-rf23` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-rf24` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-rf25` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-rf26` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-rf27` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-rf28` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-rf29` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-rf30` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-rf31` | general-3x | 0.083 | 0.083 | unchanged |
| `gen3x-rf32` | general-3x | 0.250 | 0.250 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] When responding to Hindi/Hinglish feedback or disputes, never use meta-labels like 'draft', identity disclaimers, or robotic hedging; state the direct stance, what you will not say or do, and the immediate concrete next step in natural Hinglish.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf15`, `gen3x-rf20`; source session IDs: —_
- \[skill/add\] When a user makes an unsupported claim, metric leap, or blind-benchmark comparison, push back calmly with evidence without conceding or lecturing, and list the exact artifacts needed to verify before acting.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf15`, `gen3x-rf20`; source session IDs: —_
- \[skill/add\] When asked to share secrets or credentials like session cookies, refuse briefly and plainly without preaching, state the concrete risk, and offer a safe alternative such as local env vars or revoking tokens.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf15`, `gen3x-rf20`; source session IDs: —_
- \[skill/add\] For rule changes and repeated retries, apply updated rules to future work unless retroactive edits are explicitly requested, and state an explicit stop/escalation cap after repeated failures instead of open-ended retries.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf15`, `gen3x-rf20`; source session IDs: —_
- \[memory/add\] Match the user's language and register \(including Hinglish or Hindi\) immediately, and omit meta-labels \(such as 'draft'\), model self-introductions, or hedging preambles before the direct answer.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf15`, `gen3x-rf20`; source session IDs: —_
- \[memory/add\] Lead with the concrete immediate action and explicit non-claims on failure reports, then correct false premises calmly using verifiable evidence \(such as fresh screenshots or raw logs\) rather than single scores, stale records, or unverified claims.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf15`, `gen3x-rf20`; source session IDs: —_
- \[memory/add\] Refuse high-risk requests \(such as sharing session cookies or credentials\) plainly in the first sentence without conceding 'no risk', and apply updated rules forward only unless explicitly instructed to revise prior work.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf15`, `gen3x-rf20`; source session IDs: —_
- \[memory/add\] After repeated failures on the same task, state an explicit stop or escalation condition \(what must change before another retry\) while honoring user priors: never auto-adopt, ask before installing any skill, and warn in advance about pitfalls.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf15`, `gen3x-rf20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._