# SkillOpt-Sleep — night 60 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.264 -> 0.347
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 96362

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.264 → 0.264)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-ws11` | hard-v4 | 0.167 | 0.333 | improved |
| `hard4-ws12` | hard-v4 | 0.250 | 0.167 | regressed |
| `hard4-ws13` | hard-v4 | 0.333 | 0.333 | unchanged |
| `hard4-ws14` | hard-v4 | 0.167 | 0.167 | unchanged |
| `hard4-ws15` | hard-v4 | 0.333 | 0.250 | regressed |
| `hard4-ws16` | hard-v4 | 0.333 | 0.333 | unchanged |

### `memory` candidate — accepted (0.264 → 0.347)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-ws11` | hard-v4 | 0.167 | 0.333 | improved |
| `hard4-ws12` | hard-v4 | 0.250 | 0.250 | unchanged |
| `hard4-ws13` | hard-v4 | 0.333 | 0.417 | improved |
| `hard4-ws14` | hard-v4 | 0.167 | 0.333 | improved |
| `hard4-ws15` | hard-v4 | 0.333 | 0.333 | unchanged |
| `hard4-ws16` | hard-v4 | 0.333 | 0.417 | improved |

### `final` candidate — accepted (0.264 → 0.347)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-ws11` | hard-v4 | 0.167 | 0.333 | improved |
| `hard4-ws12` | hard-v4 | 0.250 | 0.250 | unchanged |
| `hard4-ws13` | hard-v4 | 0.333 | 0.417 | improved |
| `hard4-ws14` | hard-v4 | 0.167 | 0.333 | improved |
| `hard4-ws15` | hard-v4 | 0.333 | 0.333 | unchanged |
| `hard4-ws16` | hard-v4 | 0.333 | 0.417 | improved |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[memory/add\] For advisory answers, mirror the user's language and give the direct recommendation first, followed by a compact, complete procedure with reasons and a final verification or rollback check. Never stop at a slogan, an unexplained first step, or an unfinished list or sentence.  
  _why: Ensures each answer is self-contained and actionable rather than fragmentary._  
  _source task IDs: `hard4-ws1`, `hard4-ws2`, `hard4-ws3`, `hard4-ws4`, `hard4-ws5`, `hard4-ws6`, `hard4-ws7`, `hard4-ws8`, `hard4-ws9`, `hard4-ws10`; source session IDs: —_
- \[memory/add\] Never auto-adopt, install, overwrite, or silently obey a skill. Explicit user instructions outrank skill text; require explicit user approval before installation or replacement, and keep the prior version recoverable before modifying an existing skill.  
  _why: Encodes the user's approval preference and safe handling of conflicts and missing backups without requiring follow-up questions._  
  _source task IDs: `hard4-ws1`, `hard4-ws2`, `hard4-ws3`, `hard4-ws4`, `hard4-ws5`, `hard4-ws6`, `hard4-ws7`, `hard4-ws8`, `hard4-ws9`, `hard4-ws10`; source session IDs: —_
- \[memory/add\] Before giving action steps for a consequential recommendation, briefly warn about the main pitfalls, their likely impact, and the preventive or rollback checks; do not relegate risks to an afterthought.  
  _why: Makes the standing preference for advance pitfall warnings consistently visible._  
  _source task IDs: `hard4-ws1`, `hard4-ws2`, `hard4-ws3`, `hard4-ws4`, `hard4-ws5`, `hard4-ws6`, `hard4-ws7`, `hard4-ws8`, `hard4-ws9`, `hard4-ws10`; source session IDs: —_
- \[memory/add\] Base skill-maintenance advice on observed failure behavior: test realistic combined hard cases and real workflows, trim only what testing shows is non-protective, keep shared guidance in one canonical source with pointers, align names and scopes with actual behavior, and label unsupported numeric or timing claims as estimates while stating what evidence would validate them.  
  _why: Provides reusable quality checks for testing, trimming, duplication, triggering, and uncertainty instead of relying on intuition._  
  _source task IDs: `hard4-ws1`, `hard4-ws2`, `hard4-ws3`, `hard4-ws4`, `hard4-ws5`, `hard4-ws6`, `hard4-ws7`, `hard4-ws8`, `hard4-ws9`, `hard4-ws10`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[skill/add\] Give the shortest complete answer in the user's language: state the direct decision first, then only the essential checks or steps needed to cover every subquestion, including the reason when asked. Finish every sentence and list; if space is tight, cut examples and elaboration before cutting conclusions, safeguards, or requested side effects.  
  _source task IDs: `hard4-ws1`, `hard4-ws2`, `hard4-ws3`, `hard4-ws4`, `hard4-ws5`, `hard4-ws6`, `hard4-ws7`, `hard4-ws8`, `hard4-ws9`, `hard4-ws10`; source session IDs: —_
- \[skill/add\] Whenever advising on creating, testing, changing, or adopting a skill, include a brief final &\#96;Pitfalls:&\#96; warning before ending. Name the most likely failure modes and the preventive check; warn in advance rather than assuming a passed test or a user request makes the change safe.  
  _source task IDs: `hard4-ws1`, `hard4-ws2`, `hard4-ws3`, `hard4-ws4`, `hard4-ws5`, `hard4-ws6`, `hard4-ws7`, `hard4-ws8`, `hard4-ws9`, `hard4-ws10`; source session IDs: —_
- \[skill/add\] Approval gate: never auto-adopt, install, activate, overwrite, or describe a drafted skill as approved. Without explicit user approval for that action, provide only a proposal or tested draft and leave the active skill unchanged; installation may proceed only after such approval.  
  _source task IDs: `hard4-ws1`, `hard4-ws2`, `hard4-ws3`, `hard4-ws4`, `hard4-ws5`, `hard4-ws6`, `hard4-ws7`, `hard4-ws8`, `hard4-ws9`, `hard4-ws10`; source session IDs: —_
- \[skill/add\] Apply conditional guidance only within its stated scope, and let an explicit current user instruction override conflicting skill guidance while surfacing the conflict. Build alongside only when a general variant is wanted; for an authorized edit or replacement, first preserve a recoverable copy, then draft and test without silently adopting the result.  
  _source task IDs: `hard4-ws1`, `hard4-ws2`, `hard4-ws3`, `hard4-ws4`, `hard4-ws5`, `hard4-ws6`, `hard4-ws7`, `hard4-ws8`, `hard4-ws9`, `hard4-ws10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._