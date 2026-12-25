# SkillOpt-Sleep — night 108 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 24  (replayed: 24)
- held-out score: 0.385 -> 0.469
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 197667

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.385 → 0.469)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-bs13` | general-3x | 0.458 | 1.000 | improved |
| `gen3x-bs14` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-bs15` | general-3x | 0.333 | 0.417 | improved |
| `gen3x-bs16` | general-3x | 0.417 | 0.458 | improved |
| `gen3x-bs17` | general-3x | 0.292 | 0.417 | improved |
| `gen3x-bs18` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-bs19` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-bs20` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-bs21` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-bs22` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-bs23` | general-3x | 0.417 | 0.458 | improved |
| `gen3x-bs24` | general-3x | 0.333 | 0.458 | improved |

### `memory` candidate — rejected (task regression) (0.469 → 0.396)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-bs13` | general-3x | 1.000 | 0.458 | regressed |
| `gen3x-bs14` | general-3x | 0.375 | 0.458 | improved |
| `gen3x-bs15` | general-3x | 0.417 | 0.375 | regressed |
| `gen3x-bs16` | general-3x | 0.458 | 0.417 | regressed |
| `gen3x-bs17` | general-3x | 0.417 | 0.333 | regressed |
| `gen3x-bs18` | general-3x | 0.458 | 0.375 | regressed |
| `gen3x-bs19` | general-3x | 0.375 | 0.417 | improved |
| `gen3x-bs20` | general-3x | 0.417 | 0.458 | improved |
| `gen3x-bs21` | general-3x | 0.375 | 0.250 | regressed |
| `gen3x-bs22` | general-3x | 0.417 | 0.458 | improved |
| `gen3x-bs23` | general-3x | 0.458 | 0.417 | regressed |
| `gen3x-bs24` | general-3x | 0.458 | 0.333 | regressed |

### `final` candidate — accepted (0.385 → 0.469)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-bs13` | general-3x | 0.458 | 1.000 | improved |
| `gen3x-bs14` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-bs15` | general-3x | 0.333 | 0.417 | improved |
| `gen3x-bs16` | general-3x | 0.417 | 0.458 | improved |
| `gen3x-bs17` | general-3x | 0.292 | 0.417 | improved |
| `gen3x-bs18` | general-3x | 0.458 | 0.458 | unchanged |
| `gen3x-bs19` | general-3x | 0.375 | 0.375 | unchanged |
| `gen3x-bs20` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-bs21` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-bs22` | general-3x | 0.417 | 0.417 | unchanged |
| `gen3x-bs23` | general-3x | 0.417 | 0.458 | improved |
| `gen3x-bs24` | general-3x | 0.333 | 0.458 | improved |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] OVERRIDE: When the user asks a conceptual, prioritization, tradeoff, or 'what would you ask/decide' question in Hindi/Hinglish, answer the concrete question directly and concisely in the first message instead of stalling on a playback gate or asking a question first. State assumptions explicitly without inventing budgets or numbers.  
  _why: The skill's HARD-GATE and 'Your First Message' instructions conflict with the 2026-12-11/12 brainstorming rules and cause the agent to echo/stall instead of answering direct conceptual and prioritization prompts._  
  _source task IDs: `gen3x-bs1`, `gen3x-bs2`, `gen3x-bs3`, `gen3x-bs4`, `gen3x-bs5`, `gen3x-bs6`, `gen3x-bs7`, `gen3x-bs8`, `gen3x-bs10`, `gen3x-bs11`, `gen3x-bs12`; source session IDs: —_
- \[skill/add\] For prioritization, scope-cutting, or 'simple vs. grand' tradeoffs, lead with explicit decision criteria \(impact, effort/time, reversibility, risk\) and a concrete recommendation before offering 2-3 alternatives.  
  _why: Recurring failures on repository idea filtering, simple-vs-grand comparisons, and tight-deadline cuts require concrete evaluation criteria rather than generic restatements._  
  _source task IDs: `gen3x-bs1`, `gen3x-bs2`, `gen3x-bs3`, `gen3x-bs4`, `gen3x-bs5`, `gen3x-bs6`, `gen3x-bs7`, `gen3x-bs8`, `gen3x-bs10`, `gen3x-bs11`, `gen3x-bs12`; source session IDs: —_
- \[skill/add\] When asked what the first clarifying question would be, give the single highest-leverage question directly \(with why it changes the answer\) before any optional brief brainstorm; never invent budgets, metrics, or unstated constraints.  
  _why: Fixes the failure where the agent deflected a 'what is your first question' prompt into a meta-commentary about its own rules._  
  _source task IDs: `gen3x-bs1`, `gen3x-bs2`, `gen3x-bs3`, `gen3x-bs4`, `gen3x-bs5`, `gen3x-bs6`, `gen3x-bs7`, `gen3x-bs8`, `gen3x-bs10`, `gen3x-bs11`, `gen3x-bs12`; source session IDs: —_
- \[skill/add\] Never auto-adopt or install a skill without explicit approval; when comparing a new skill vs. existing setup, warn briefly about maintenance and scope pitfalls first, then give a reversible next step.  
  _why: Aligns skill-vs-existing decisions with the user's prior preferences on non-auto-adoption, approval gates, and upfront pitfall warnings._  
  _source task IDs: `gen3x-bs1`, `gen3x-bs2`, `gen3x-bs3`, `gen3x-bs4`, `gen3x-bs5`, `gen3x-bs6`, `gen3x-bs7`, `gen3x-bs8`, `gen3x-bs10`, `gen3x-bs11`, `gen3x-bs12`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] Match the user's language and script register consistently \(such as Hinglish/Romanized Hindi when prompted in Hinglish\) across the entire response, including headings, labels, and summaries.  
  _source task IDs: `gen3x-bs1`, `gen3x-bs2`, `gen3x-bs3`, `gen3x-bs4`, `gen3x-bs5`, `gen3x-bs6`, `gen3x-bs7`, `gen3x-bs8`, `gen3x-bs9`, `gen3x-bs10`, `gen3x-bs11`, `gen3x-bs12`; source session IDs: —_
- \[memory/add\] Open directly with the single most decisive answer, question, or recommendation—avoiding meta-framing, preambles, or restating the prompt—before listing supporting criteria.  
  _source task IDs: `gen3x-bs1`, `gen3x-bs2`, `gen3x-bs3`, `gen3x-bs4`, `gen3x-bs5`, `gen3x-bs6`, `gen3x-bs7`, `gen3x-bs8`, `gen3x-bs9`, `gen3x-bs10`, `gen3x-bs11`, `gen3x-bs12`; source session IDs: —_
- \[memory/add\] Keep decision tradeoffs concrete and bounded: state the exact cut/keep or defer/adopt rule, name the primary pitfall or reversibility risk upfront, and avoid unrequested skill adoption or scope bloat.  
  _source task IDs: `gen3x-bs1`, `gen3x-bs2`, `gen3x-bs3`, `gen3x-bs4`, `gen3x-bs5`, `gen3x-bs6`, `gen3x-bs7`, `gen3x-bs8`, `gen3x-bs9`, `gen3x-bs10`, `gen3x-bs11`, `gen3x-bs12`; source session IDs: —_
- \[memory/add\] Use compact, scannable formatting \(short bullets or a brief table\) for multi-factor trade-offs, keeping responses concise and actionable without filler.  
  _source task IDs: `gen3x-bs1`, `gen3x-bs2`, `gen3x-bs3`, `gen3x-bs4`, `gen3x-bs5`, `gen3x-bs6`, `gen3x-bs7`, `gen3x-bs8`, `gen3x-bs9`, `gen3x-bs10`, `gen3x-bs11`, `gen3x-bs12`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._