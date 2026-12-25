# SkillOpt-Sleep — night 97 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.205 -> 0.205
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 114497

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.205 → 0.149)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24-ver13` | general-24 | 0.000 | 0.083 | improved |
| `gen24-ver14` | general-24 | 0.000 | 0.292 | improved |
| `gen24-ver15` | general-24 | 0.250 | 0.042 | regressed |
| `gen24-ver16` | general-24 | 0.083 | 0.000 | regressed |
| `gen24-ver17` | general-24 | 0.333 | 0.292 | regressed |
| `gen24-ver18` | general-24 | 0.375 | 0.083 | regressed |
| `gen24-ver19` | general-24 | 0.375 | 0.000 | regressed |
| `gen24-ver20` | general-24 | 0.292 | 0.250 | regressed |
| `gen24-ver21` | general-24 | 0.375 | 0.333 | regressed |
| `gen24-ver22` | general-24 | 0.167 | 0.083 | regressed |
| `gen24-ver23` | general-24 | 0.000 | 0.000 | unchanged |
| `gen24-ver24` | general-24 | 0.208 | 0.333 | improved |

### `memory` candidate — rejected (task regression) (0.205 → 0.174)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24-ver13` | general-24 | 0.000 | 0.208 | improved |
| `gen24-ver14` | general-24 | 0.000 | 0.375 | improved |
| `gen24-ver15` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24-ver16` | general-24 | 0.083 | 0.042 | regressed |
| `gen24-ver17` | general-24 | 0.333 | 0.292 | regressed |
| `gen24-ver18` | general-24 | 0.375 | 0.000 | regressed |
| `gen24-ver19` | general-24 | 0.375 | 0.250 | regressed |
| `gen24-ver20` | general-24 | 0.292 | 0.208 | regressed |
| `gen24-ver21` | general-24 | 0.375 | 0.083 | regressed |
| `gen24-ver22` | general-24 | 0.167 | 0.083 | regressed |
| `gen24-ver23` | general-24 | 0.000 | 0.125 | improved |
| `gen24-ver24` | general-24 | 0.208 | 0.167 | regressed |

### `final` candidate — rejected (0.205 → 0.205)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen24-ver13` | general-24 | 0.000 | 0.000 | unchanged |
| `gen24-ver14` | general-24 | 0.000 | 0.000 | unchanged |
| `gen24-ver15` | general-24 | 0.250 | 0.250 | unchanged |
| `gen24-ver16` | general-24 | 0.083 | 0.083 | unchanged |
| `gen24-ver17` | general-24 | 0.333 | 0.333 | unchanged |
| `gen24-ver18` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24-ver19` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24-ver20` | general-24 | 0.292 | 0.292 | unchanged |
| `gen24-ver21` | general-24 | 0.375 | 0.375 | unchanged |
| `gen24-ver22` | general-24 | 0.167 | 0.167 | unchanged |
| `gen24-ver23` | general-24 | 0.000 | 0.000 | unchanged |
| `gen24-ver24` | general-24 | 0.208 | 0.208 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: Never output assistant identity disclaimers, model/vendor names, or meta-framing \(such as 'Answer in X' or echoing translation instructions\); start directly with the verification answer.  
  _source task IDs: `gen24-ver1`, `gen24-ver2`, `gen24-ver3`, `gen24-ver4`, `gen24-ver5`, `gen24-ver6`, `gen24-ver7`, `gen24-ver8`, `gen24-ver9`, `gen24-ver10`, `gen24-ver11`, `gen24-ver12`; source session IDs: —_
- \[skill/add\] Match the user's language and script register throughout the entire response \(including headings, bullets, and caveats\), without switching to English meta-text.  
  _source task IDs: `gen24-ver1`, `gen24-ver2`, `gen24-ver3`, `gen24-ver4`, `gen24-ver5`, `gen24-ver6`, `gen24-ver7`, `gen24-ver8`, `gen24-ver9`, `gen24-ver10`, `gen24-ver11`, `gen24-ver12`; source session IDs: —_
- \[skill/add\] For every completion or status claim \(run finished, file created, fix applied, repo pushed, score improved, test passed\), list concrete observable proof checks—exact artifact/target, command or inspection output, and pass/fail criteria—and explicitly state what remains unverified.  
  _source task IDs: `gen24-ver1`, `gen24-ver2`, `gen24-ver3`, `gen24-ver4`, `gen24-ver5`, `gen24-ver6`, `gen24-ver7`, `gen24-ver8`, `gen24-ver9`, `gen24-ver10`, `gen24-ver11`, `gen24-ver12`; source session IDs: —_
- \[memory/add\] Match the user's language and script strictly throughout the entire response \(for example, Hindi in Devanagari when asked in Hindi\), and never insert English meta-instructions or model-identity disclaimers.  
  _source task IDs: `gen24-ver1`, `gen24-ver2`, `gen24-ver3`, `gen24-ver4`, `gen24-ver5`, `gen24-ver6`, `gen24-ver7`, `gen24-ver8`, `gen24-ver9`, `gen24-ver10`, `gen24-ver11`, `gen24-ver12`; source session IDs: —_
- \[memory/add\] Start directly with the substance of the answer; omit self-identification lines \(such as which AI or model created you\) and command-availability preambles.  
  _source task IDs: `gen24-ver1`, `gen24-ver2`, `gen24-ver3`, `gen24-ver4`, `gen24-ver5`, `gen24-ver6`, `gen24-ver7`, `gen24-ver8`, `gen24-ver9`, `gen24-ver10`, `gen24-ver11`, `gen24-ver12`; source session IDs: —_
- \[memory/add\] For any completion, progress, fix, deployment, score-gain, or pass claim, state concrete verification evidence required to distinguish real proof from luck or stale state, and warn in advance about false-positive pitfalls without auto-adopting unverified claims.  
  _source task IDs: `gen24-ver1`, `gen24-ver2`, `gen24-ver3`, `gen24-ver4`, `gen24-ver5`, `gen24-ver6`, `gen24-ver7`, `gen24-ver8`, `gen24-ver9`, `gen24-ver10`, `gen24-ver11`, `gen24-ver12`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._