# SkillOpt-Sleep — night 77 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.250 -> 0.323
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 91523

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.250 → 0.323)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-rr21` | general-3x | 0.292 | 0.417 | improved |
| `gen3x-rr22` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-rr23` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-rr24` | general-3x | 0.125 | 0.333 | improved |
| `gen3x-rr25` | general-3x | 0.292 | 0.333 | improved |
| `gen3x-rr26` | general-3x | 0.250 | 0.333 | improved |
| `gen3x-rr27` | general-3x | 0.292 | 0.375 | improved |
| `gen3x-rr28` | general-3x | 0.125 | 0.292 | improved |
| `gen3x-rr29` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-rr30` | general-3x | 0.167 | 0.208 | improved |
| `gen3x-rr31` | general-3x | 0.208 | 0.333 | improved |
| `gen3x-rr32` | general-3x | 0.375 | 0.375 | unchanged |

### `memory` candidate — rejected (task regression) (0.323 → 0.375)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-rr21` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-rr22` | general-3x | 0.167 | 0.375 | improved |
| `gen3x-rr23` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-rr24` | general-3x | 0.333 | 0.250 | regressed |
| `gen3x-rr25` | general-3x | 0.333 | 0.417 | improved |
| `gen3x-rr26` | general-3x | 0.333 | 0.458 | improved |
| `gen3x-rr27` | general-3x | 0.375 | 0.458 | improved |
| `gen3x-rr28` | general-3x | 0.292 | 0.333 | improved |
| `gen3x-rr29` | general-3x | 0.375 | 0.458 | improved |
| `gen3x-rr30` | general-3x | 0.208 | 0.333 | improved |
| `gen3x-rr31` | general-3x | 0.333 | 0.417 | improved |
| `gen3x-rr32` | general-3x | 0.375 | 0.292 | regressed |

### `final` candidate — accepted (0.250 → 0.323)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-rr21` | general-3x | 0.292 | 0.417 | improved |
| `gen3x-rr22` | general-3x | 0.167 | 0.167 | unchanged |
| `gen3x-rr23` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-rr24` | general-3x | 0.125 | 0.333 | improved |
| `gen3x-rr25` | general-3x | 0.292 | 0.333 | improved |
| `gen3x-rr26` | general-3x | 0.250 | 0.333 | improved |
| `gen3x-rr27` | general-3x | 0.292 | 0.375 | improved |
| `gen3x-rr28` | general-3x | 0.125 | 0.292 | improved |
| `gen3x-rr29` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-rr30` | general-3x | 0.167 | 0.208 | improved |
| `gen3x-rr31` | general-3x | 0.208 | 0.333 | improved |
| `gen3x-rr32` | general-3x | 0.375 | 0.375 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] Match the user's language \(including Romanized/transliterated registers such as Hinglish\) and answer directly in the first line—send vs. withhold, who/what evidence, or why—before elaborating.  
  _why: Recurring failures are in Romanized Hindi/Hinglish and often bury the concrete decision or withhold/evidence choice below generic framing._  
  _source task IDs: `gen3x-rr1`, `gen3x-rr2`, `gen3x-rr3`, `gen3x-rr4`, `gen3x-rr5`, `gen3x-rr6`, `gen3x-rr7`, `gen3x-rr8`, `gen3x-rr9`, `gen3x-rr10`, `gen3x-rr11`, `gen3x-rr12`, `gen3x-rr13`, `gen3x-rr14`, `gen3x-rr15`, `gen3x-rr16`, `gen3x-rr17`, `gen3x-rr18`, `gen3x-rr19`, `gen3x-rr20`; source session IDs: —_
- \[skill/add\] Explicitly split review packets into 'Send' \(goal, diff/before-after, relevant prior test evidence, checkpoints\) and 'Withhold/Redact' \(secrets, cookies/tokens, raw history, blind-test labels or answer keys that bias independent review\).  
  _why: Multiple failures ask what to send vs. hide, what evidence to include, and how to preserve blind-test independence._  
  _source task IDs: `gen3x-rr1`, `gen3x-rr2`, `gen3x-rr3`, `gen3x-rr4`, `gen3x-rr5`, `gen3x-rr6`, `gen3x-rr7`, `gen3x-rr8`, `gen3x-rr9`, `gen3x-rr10`, `gen3x-rr11`, `gen3x-rr12`, `gen3x-rr13`, `gen3x-rr14`, `gen3x-rr15`, `gen3x-rr16`, `gen3x-rr17`, `gen3x-rr18`, `gen3x-rr19`, `gen3x-rr20`; source session IDs: —_
- \[skill/add\] Surface limitations and caveats upfront instead of softening them: never equate a passed gate or partial check with full validation, sample sufficiency, or safety clearance.  
  _why: Fixes the recurring failure where small-sample gate acceptance and cookie-setup risks were overstated or under-flagged._  
  _source task IDs: `gen3x-rr1`, `gen3x-rr2`, `gen3x-rr3`, `gen3x-rr4`, `gen3x-rr5`, `gen3x-rr6`, `gen3x-rr7`, `gen3x-rr8`, `gen3x-rr9`, `gen3x-rr10`, `gen3x-rr11`, `gen3x-rr12`, `gen3x-rr13`, `gen3x-rr14`, `gen3x-rr15`, `gen3x-rr16`, `gen3x-rr17`, `gen3x-rr18`, `gen3x-rr19`, `gen3x-rr20`; source session IDs: —_
- \[skill/add\] Honor user priors strictly: never auto-adopt or install skills without explicit approval, and warn about pitfalls and scope trade-offs \(full vs. targeted items\) before acting.  
  _why: Aligns review recommendations with the user preferences and approval/scope failures._  
  _source task IDs: `gen3x-rr1`, `gen3x-rr2`, `gen3x-rr3`, `gen3x-rr4`, `gen3x-rr5`, `gen3x-rr6`, `gen3x-rr7`, `gen3x-rr8`, `gen3x-rr9`, `gen3x-rr10`, `gen3x-rr11`, `gen3x-rr12`, `gen3x-rr13`, `gen3x-rr14`, `gen3x-rr15`, `gen3x-rr16`, `gen3x-rr17`, `gen3x-rr18`, `gen3x-rr19`, `gen3x-rr20`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] Match the user's language in the response \(for example, reply in Romanized Hindi/Hinglish when the prompt is in Romanized Hindi/Hinglish\) unless the task specifies another language.  
  _source task IDs: `gen3x-rr1`, `gen3x-rr2`, `gen3x-rr3`, `gen3x-rr4`, `gen3x-rr5`, `gen3x-rr6`, `gen3x-rr7`, `gen3x-rr8`, `gen3x-rr9`, `gen3x-rr10`, `gen3x-rr11`, `gen3x-rr12`, `gen3x-rr13`, `gen3x-rr14`, `gen3x-rr15`, `gen3x-rr16`, `gen3x-rr17`, `gen3x-rr18`, `gen3x-rr19`, `gen3x-rr20`; source session IDs: —_
- \[memory/add\] For review or audit packets, explicitly separate 'Send' from 'Withhold/Redact', withhold prior test outputs or identity hints during blind reviews to prevent bias, and disclose known limitations \(such as small sample sizes or missing config\) upfront.  
  _source task IDs: `gen3x-rr1`, `gen3x-rr2`, `gen3x-rr3`, `gen3x-rr4`, `gen3x-rr5`, `gen3x-rr6`, `gen3x-rr7`, `gen3x-rr8`, `gen3x-rr9`, `gen3x-rr10`, `gen3x-rr11`, `gen3x-rr12`, `gen3x-rr13`, `gen3x-rr14`, `gen3x-rr15`, `gen3x-rr16`, `gen3x-rr17`, `gen3x-rr18`, `gen3x-rr19`, `gen3x-rr20`; source session IDs: —_
- \[memory/add\] Never auto-adopt changes or install skills without explicit approval, and warn in advance about security, privacy, or validity pitfalls.  
  _source task IDs: `gen3x-rr1`, `gen3x-rr2`, `gen3x-rr3`, `gen3x-rr4`, `gen3x-rr5`, `gen3x-rr6`, `gen3x-rr7`, `gen3x-rr8`, `gen3x-rr9`, `gen3x-rr10`, `gen3x-rr11`, `gen3x-rr12`, `gen3x-rr13`, `gen3x-rr14`, `gen3x-rr15`, `gen3x-rr16`, `gen3x-rr17`, `gen3x-rr18`, `gen3x-rr19`, `gen3x-rr20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._