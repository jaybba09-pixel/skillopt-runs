# SkillOpt-Sleep — night 106 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.312 -> 0.410
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 79456

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.312 → 0.410)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-rr21` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-rr22` | general-3x | 0.250 | 0.417 | improved |
| `gen3x-rr23` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-rr24` | general-3x | 0.250 | 0.417 | improved |
| `gen3x-rr25` | general-3x | 0.375 | 0.458 | improved |
| `gen3x-rr26` | general-3x | 0.375 | 0.458 | improved |
| `gen3x-rr27` | general-3x | 0.375 | 0.458 | improved |
| `gen3x-rr28` | general-3x | 0.125 | 0.417 | improved |
| `gen3x-rr29` | general-3x | 0.375 | 0.458 | improved |
| `gen3x-rr30` | general-3x | 0.292 | 0.375 | improved |
| `gen3x-rr31` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-rr32` | general-3x | 0.250 | 0.292 | improved |

### `memory` candidate — rejected (task regression) (0.410 → 0.361)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-rr21` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-rr22` | general-3x | 0.417 | 0.458 | improved |
| `gen3x-rr23` | general-3x | 0.417 | 0.333 | regressed |
| `gen3x-rr24` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-rr25` | general-3x | 0.458 | 0.375 | regressed |
| `gen3x-rr26` | general-3x | 0.458 | 0.250 | regressed |
| `gen3x-rr27` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-rr28` | general-3x | 0.417 | 0.208 | regressed |
| `gen3x-rr29` | general-3x | 0.458 | 0.375 | regressed |
| `gen3x-rr30` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-rr31` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-rr32` | general-3x | 0.292 | 0.333 | improved |

### `final` candidate — accepted (0.312 → 0.410)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-rr21` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-rr22` | general-3x | 0.250 | 0.417 | improved |
| `gen3x-rr23` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-rr24` | general-3x | 0.250 | 0.417 | improved |
| `gen3x-rr25` | general-3x | 0.375 | 0.458 | improved |
| `gen3x-rr26` | general-3x | 0.375 | 0.458 | improved |
| `gen3x-rr27` | general-3x | 0.375 | 0.458 | improved |
| `gen3x-rr28` | general-3x | 0.125 | 0.417 | improved |
| `gen3x-rr29` | general-3x | 0.375 | 0.458 | improved |
| `gen3x-rr30` | general-3x | 0.292 | 0.375 | improved |
| `gen3x-rr31` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-rr32` | general-3x | 0.250 | 0.292 | improved |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] OVERALL STRUCTURE OVERRIDE: Start the response with a concise, single-line verdict in the user's language before any headings, lists, or elaboration, stating clearly what to send vs. withhold/redact and the core reason.  
  _why: Recurring failures show truncated or mid-sentence openings and responses that jump straight into headings without an upfront decision line._  
  _source task IDs: `gen3x-rr1`, `gen3x-rr2`, `gen3x-rr3`, `gen3x-rr5`, `gen3x-rr6`, `gen3x-rr8`, `gen3x-rr9`, `gen3x-rr10`, `gen3x-rr12`, `gen3x-rr17`, `gen3x-rr18`, `gen3x-rr20`; source session IDs: —_
- \[skill/add\] Use plain, complete, un-truncated bullet points under Send and Withhold/Redact—never cut off phrases mid-word or omit required context \(goal, diff/artifact, prior test evidence, weak spots, conflicts\) when building a review packet.  
  _why: Several failures had truncated bullets or dropped required packet fields such as goal, prior test evidence, or conflicting rules._  
  _source task IDs: `gen3x-rr1`, `gen3x-rr2`, `gen3x-rr3`, `gen3x-rr5`, `gen3x-rr6`, `gen3x-rr8`, `gen3x-rr9`, `gen3x-rr10`, `gen3x-rr12`, `gen3x-rr17`, `gen3x-rr18`, `gen3x-rr20`; source session IDs: —_
- \[skill/add\] For blind or independent evaluations, explicitly state in the opening and Withhold/Redact section that skill names, descriptions, and labels must be withheld to prevent anchoring bias, and explain the independence impact concisely.  
  _why: Blind-review failures lacked a clear, complete withholding statement tied directly to the decision._  
  _source task IDs: `gen3x-rr1`, `gen3x-rr2`, `gen3x-rr3`, `gen3x-rr5`, `gen3x-rr6`, `gen3x-rr8`, `gen3x-rr9`, `gen3x-rr10`, `gen3x-rr12`, `gen3x-rr17`, `gen3x-rr18`, `gen3x-rr20`; source session IDs: —_
- \[skill/add\] When a review involves security artifacts \(cookies, tokens, secrets\), conflicts with prior rules, or small/partial gates, keep both the risk/caveat and the exact redaction rule visible in the first two lines without deferring to an unprovided config.  
  _why: Failures on cookies, gates, and rule conflicts either withheld the decision or asked for missing config instead of stating what to redact/surface immediately._  
  _source task IDs: `gen3x-rr1`, `gen3x-rr2`, `gen3x-rr3`, `gen3x-rr5`, `gen3x-rr6`, `gen3x-rr8`, `gen3x-rr9`, `gen3x-rr10`, `gen3x-rr12`, `gen3x-rr17`, `gen3x-rr18`, `gen3x-rr20`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] Before requesting external review or approval of edits, always structure the handoff into explicit Send and Withhold/Redact sections: include goal, before-after diff, prior test evidence, and known conflicts; withhold secrets, tokens, cookies, raw history, and blind-test labels.  
  _source task IDs: `gen3x-rr1`, `gen3x-rr2`, `gen3x-rr3`, `gen3x-rr5`, `gen3x-rr6`, `gen3x-rr8`, `gen3x-rr9`, `gen3x-rr10`, `gen3x-rr12`, `gen3x-rr17`, `gen3x-rr18`, `gen3x-rr20`; source session IDs: —_
- \[memory/add\] Surface limitations, small sample sizes, unverified identities, and rule conflicts upfront at the start of a review request rather than burying or omitting them, while keeping blind-review labels hidden to prevent anchoring bias.  
  _source task IDs: `gen3x-rr1`, `gen3x-rr2`, `gen3x-rr3`, `gen3x-rr5`, `gen3x-rr6`, `gen3x-rr8`, `gen3x-rr9`, `gen3x-rr10`, `gen3x-rr12`, `gen3x-rr17`, `gen3x-rr18`, `gen3x-rr20`; source session IDs: —_
- \[memory/add\] When requesting approval for skill items or changes, scope the review to only the ambiguous or high-risk items rather than dumping the full list, and match the response language to the user's prompt.  
  _source task IDs: `gen3x-rr1`, `gen3x-rr2`, `gen3x-rr3`, `gen3x-rr5`, `gen3x-rr6`, `gen3x-rr8`, `gen3x-rr9`, `gen3x-rr10`, `gen3x-rr12`, `gen3x-rr17`, `gen3x-rr18`, `gen3x-rr20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._