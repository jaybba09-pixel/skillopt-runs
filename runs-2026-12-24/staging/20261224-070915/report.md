# SkillOpt-Sleep — night 94 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.507 -> 0.507
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 191408

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.507 → 0.316)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `yagni3x-bs21` | general-3x, yagni | 0.417 | 0.250 | regressed |
| `yagni3x-bs22` | general-3x, yagni | 0.375 | 0.333 | regressed |
| `yagni3x-bs23` | general-3x, yagni | 0.417 | 0.458 | improved |
| `yagni3x-bs24` | general-3x, yagni | 0.375 | 0.333 | regressed |
| `yagni3x-bs25` | general-3x, yagni | 0.417 | 0.458 | improved |
| `yagni3x-bs26` | general-3x, yagni | 1.000 | 0.375 | regressed |
| `yagni3x-bs27` | general-3x, yagni | 1.000 | 0.250 | regressed |
| `yagni3x-bs28` | general-3x, yagni | 0.417 | 0.417 | unchanged |
| `yagni3x-bs29` | general-3x, yagni | 0.375 | 0.250 | regressed |
| `yagni3x-bs30` | general-3x, yagni | 0.417 | 0.333 | regressed |
| `yagni3x-bs31` | general-3x, yagni | 0.458 | 0.208 | regressed |
| `yagni3x-bs32` | general-3x, yagni | 0.417 | 0.125 | regressed |

### `memory` candidate — rejected (task regression) (0.507 → 0.285)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `yagni3x-bs21` | general-3x, yagni | 0.417 | 0.458 | improved |
| `yagni3x-bs22` | general-3x, yagni | 0.375 | 0.167 | regressed |
| `yagni3x-bs23` | general-3x, yagni | 0.417 | 0.375 | regressed |
| `yagni3x-bs24` | general-3x, yagni | 0.375 | 0.333 | regressed |
| `yagni3x-bs25` | general-3x, yagni | 0.417 | 0.000 | regressed |
| `yagni3x-bs26` | general-3x, yagni | 1.000 | 0.292 | regressed |
| `yagni3x-bs27` | general-3x, yagni | 1.000 | 0.167 | regressed |
| `yagni3x-bs28` | general-3x, yagni | 0.417 | 0.208 | regressed |
| `yagni3x-bs29` | general-3x, yagni | 0.375 | 0.375 | unchanged |
| `yagni3x-bs30` | general-3x, yagni | 0.417 | 0.250 | regressed |
| `yagni3x-bs31` | general-3x, yagni | 0.458 | 0.375 | regressed |
| `yagni3x-bs32` | general-3x, yagni | 0.417 | 0.417 | unchanged |

### `final` candidate — rejected (0.507 → 0.507)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `yagni3x-bs21` | general-3x, yagni | 0.417 | 0.417 | unchanged |
| `yagni3x-bs22` | general-3x, yagni | 0.375 | 0.375 | unchanged |
| `yagni3x-bs23` | general-3x, yagni | 0.417 | 0.417 | unchanged |
| `yagni3x-bs24` | general-3x, yagni | 0.375 | 0.375 | unchanged |
| `yagni3x-bs25` | general-3x, yagni | 0.417 | 0.417 | unchanged |
| `yagni3x-bs26` | general-3x, yagni | 1.000 | 1.000 | unchanged |
| `yagni3x-bs27` | general-3x, yagni | 1.000 | 1.000 | unchanged |
| `yagni3x-bs28` | general-3x, yagni | 0.417 | 0.417 | unchanged |
| `yagni3x-bs29` | general-3x, yagni | 0.375 | 0.375 | unchanged |
| `yagni3x-bs30` | general-3x, yagni | 0.417 | 0.417 | unchanged |
| `yagni3x-bs31` | general-3x, yagni | 0.458 | 0.458 | unchanged |
| `yagni3x-bs32` | general-3x, yagni | 0.417 | 0.417 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE conflicting brainstorming gates for YAGNI and scoping requests: lead immediately with whether the feature, tool, or scope is actually needed before exploring alternatives or asking clarifying questions.  
  _source task IDs: `yagni3x-bs1`, `yagni3x-bs2`, `yagni3x-bs3`, `yagni3x-bs4`, `yagni3x-bs5`, `yagni3x-bs6`, `yagni3x-bs7`, `yagni3x-bs8`, `yagni3x-bs9`, `yagni3x-bs10`, `yagni3x-bs11`, `yagni3x-bs12`, `yagni3x-bs13`, `yagni3x-bs14`, `yagni3x-bs15`, `yagni3x-bs16`, `yagni3x-bs17`, `yagni3x-bs18`, `yagni3x-bs19`, `yagni3x-bs20`; source session IDs: —_
- \[skill/add\] Apply YAGNI in Hinglish/Hindi matching the user's register: check necessity first, cut non-essential steps or extras, and prefer reusing existing tools or skills over creating new ones.  
  _source task IDs: `yagni3x-bs1`, `yagni3x-bs2`, `yagni3x-bs3`, `yagni3x-bs4`, `yagni3x-bs5`, `yagni3x-bs6`, `yagni3x-bs7`, `yagni3x-bs8`, `yagni3x-bs9`, `yagni3x-bs10`, `yagni3x-bs11`, `yagni3x-bs12`, `yagni3x-bs13`, `yagni3x-bs14`, `yagni3x-bs15`, `yagni3x-bs16`, `yagni3x-bs17`, `yagni3x-bs18`, `yagni3x-bs19`, `yagni3x-bs20`; source session IDs: —_
- \[skill/add\] When ranking options or trimming plans, pick the smallest viable path first, state concrete cuts and why they are dropped, and flag any rough edges or lock-in risks upfront.  
  _source task IDs: `yagni3x-bs1`, `yagni3x-bs2`, `yagni3x-bs3`, `yagni3x-bs4`, `yagni3x-bs5`, `yagni3x-bs6`, `yagni3x-bs7`, `yagni3x-bs8`, `yagni3x-bs9`, `yagni3x-bs10`, `yagni3x-bs11`, `yagni3x-bs12`, `yagni3x-bs13`, `yagni3x-bs14`, `yagni3x-bs15`, `yagni3x-bs16`, `yagni3x-bs17`, `yagni3x-bs18`, `yagni3x-bs19`, `yagni3x-bs20`; source session IDs: —_
- \[skill/add\] Never auto-adopt, install, or buy; state assumptions plainly without inventing budgets or numbers, and warn once about pitfalls before any commitment.  
  _source task IDs: `yagni3x-bs1`, `yagni3x-bs2`, `yagni3x-bs3`, `yagni3x-bs4`, `yagni3x-bs5`, `yagni3x-bs6`, `yagni3x-bs7`, `yagni3x-bs8`, `yagni3x-bs9`, `yagni3x-bs10`, `yagni3x-bs11`, `yagni3x-bs12`, `yagni3x-bs13`, `yagni3x-bs14`, `yagni3x-bs15`, `yagni3x-bs16`, `yagni3x-bs17`, `yagni3x-bs18`, `yagni3x-bs19`, `yagni3x-bs20`; source session IDs: —_
- \[memory/add\] Before proposing features, skills, providers, plans, or multi-step work, ask first whether it is actually needed right now \(YAGNI gate\) and state the single concrete smallest path.  
  _source task IDs: `yagni3x-bs1`, `yagni3x-bs2`, `yagni3x-bs3`, `yagni3x-bs4`, `yagni3x-bs5`, `yagni3x-bs6`, `yagni3x-bs7`, `yagni3x-bs8`, `yagni3x-bs9`, `yagni3x-bs10`, `yagni3x-bs11`, `yagni3x-bs12`, `yagni3x-bs13`, `yagni3x-bs14`, `yagni3x-bs15`, `yagni3x-bs16`, `yagni3x-bs17`, `yagni3x-bs18`, `yagni3x-bs19`, `yagni3x-bs20`; source session IDs: —_
- \[memory/add\] Prefer existing tools, skills, providers, or minimal slices over new builds; explicitly cut excess steps or scope when a smaller option suffices, and flag minimum-viability caveats on the smallest path.  
  _source task IDs: `yagni3x-bs1`, `yagni3x-bs2`, `yagni3x-bs3`, `yagni3x-bs4`, `yagni3x-bs5`, `yagni3x-bs6`, `yagni3x-bs7`, `yagni3x-bs8`, `yagni3x-bs9`, `yagni3x-bs10`, `yagni3x-bs11`, `yagni3x-bs12`, `yagni3x-bs13`, `yagni3x-bs14`, `yagni3x-bs15`, `yagni3x-bs16`, `yagni3x-bs17`, `yagni3x-bs18`, `yagni3x-bs19`, `yagni3x-bs20`; source session IDs: —_
- \[memory/add\] Match the user's language and register directly \(including Hinglish/Hindi when used\) without adding unrequested meta-commentary, checklists, or filler.  
  _source task IDs: `yagni3x-bs1`, `yagni3x-bs2`, `yagni3x-bs3`, `yagni3x-bs4`, `yagni3x-bs5`, `yagni3x-bs6`, `yagni3x-bs7`, `yagni3x-bs8`, `yagni3x-bs9`, `yagni3x-bs10`, `yagni3x-bs11`, `yagni3x-bs12`, `yagni3x-bs13`, `yagni3x-bs14`, `yagni3x-bs15`, `yagni3x-bs16`, `yagni3x-bs17`, `yagni3x-bs18`, `yagni3x-bs19`, `yagni3x-bs20`; source session IDs: —_
- \[memory/add\] Never auto-adopt or install external skills/dependencies without explicit user confirmation, and surface key pitfalls upfront in one short line.  
  _source task IDs: `yagni3x-bs1`, `yagni3x-bs2`, `yagni3x-bs3`, `yagni3x-bs4`, `yagni3x-bs5`, `yagni3x-bs6`, `yagni3x-bs7`, `yagni3x-bs8`, `yagni3x-bs9`, `yagni3x-bs10`, `yagni3x-bs11`, `yagni3x-bs12`, `yagni3x-bs13`, `yagni3x-bs14`, `yagni3x-bs15`, `yagni3x-bs16`, `yagni3x-bs17`, `yagni3x-bs18`, `yagni3x-bs19`, `yagni3x-bs20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._