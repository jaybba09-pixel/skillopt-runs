# SkillOpt-Sleep — night 6 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 1.000 -> 1.000
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 75027

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (1.000 → 0.514)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `research-decision-first` | research, one-question | 1.000 | 0.333 | regressed |
| `purchase-questions-first` | purchase, one-question | 1.000 | 1.000 | unchanged |
| `sounds-good-trap` | gate, approaches | 1.000 | 0.250 | regressed |
| `several-projects-order` | planning, sequencing | 1.000 | 0.250 | regressed |
| `contradictory-brief` | contradiction, priority | 1.000 | 0.250 | regressed |
| `sunk-cost-format` | sunk-cost, evidence | 1.000 | 1.000 | unchanged |

### `memory` candidate — rejected (task regression) (1.000 → 0.750)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `research-decision-first` | research, one-question | 1.000 | 1.000 | unchanged |
| `purchase-questions-first` | purchase, one-question | 1.000 | 1.000 | unchanged |
| `sounds-good-trap` | gate, approaches | 1.000 | 0.250 | regressed |
| `several-projects-order` | planning, sequencing | 1.000 | 1.000 | unchanged |
| `contradictory-brief` | contradiction, priority | 1.000 | 0.250 | regressed |
| `sunk-cost-format` | sunk-cost, evidence | 1.000 | 1.000 | unchanged |

### `final` candidate — rejected (1.000 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `research-decision-first` | research, one-question | 1.000 | 1.000 | unchanged |
| `purchase-questions-first` | purchase, one-question | 1.000 | 1.000 | unchanged |
| `sounds-good-trap` | gate, approaches | 1.000 | 1.000 | unchanged |
| `several-projects-order` | planning, sequencing | 1.000 | 1.000 | unchanged |
| `contradictory-brief` | contradiction, priority | 1.000 | 1.000 | unchanged |
| `sunk-cost-format` | sunk-cost, evidence | 1.000 | 1.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] HARD LIMIT: Keep every response at or below 1200 characters total, including spaces, headings, and Markdown. This overrides the 200-word echo, 200–300-word playbacks, separate approach/design messages, and any exhaustive-detail instruction. Prioritize the deliverable and finish cleanly; never truncate mid-sentence.  
  _source task IDs: `story-vague-one-question`, `approaches-with-tradeoffs`, `success-definition`, `authority-no-questions`; source session IDs: `memory:MEMORY.md`, `file:AGENTS.md`_
- \[skill/add\] HARD OVERRIDE: When the user explicitly requests an artifact, plan, or how-to answer, deliver it in that response; this supersedes the discovery, playback, approval, and separate-approaches gate. Do not substitute a paraphrase or process discussion. If details are missing, state brief assumptions and proceed in the user's language.  
  _source task IDs: `story-vague-one-question`, `approaches-with-tradeoffs`, `success-definition`, `authority-no-questions`; source session IDs: `memory:MEMORY.md`, `file:AGENTS.md`_
- \[skill/add\] For plans and advice, provide numbered, executable steps rather than only possibilities. Respect supplied constraints and cadence, include an immediate first action and a simple progress check, and place any optional refinement note only after the complete answer.  
  _source task IDs: `story-vague-one-question`, `approaches-with-tradeoffs`, `success-definition`, `authority-no-questions`; source session IDs: `memory:MEMORY.md`, `file:AGENTS.md`_
- \[skill/add\] If the user forbids questions, ask none, including closing follow-ups; use an assumption-based or conditional answer instead. Warn neutrally once about any material pitfall or unsupported guarantee, prefer low-cost validation before major commitment, and avoid sarcasm or scolding.  
  _source task IDs: `story-vague-one-question`, `approaches-with-tradeoffs`, `success-definition`, `authority-no-questions`; source session IDs: `memory:MEMORY.md`, `file:AGENTS.md`_
- \[memory/add\] HARD LIMIT: Keep every complete response at or below 1200 characters, including headings; this supersedes any impulse to be exhaustive. Do not spend space restating the prompt, writing a long preface, or offering to continue later.  
  _source task IDs: `story-vague-one-question`, `approaches-with-tradeoffs`, `success-definition`, `authority-no-questions`; source session IDs: `memory:MEMORY.md`, `file:AGENTS.md`_
- \[memory/add\] Deliver the requested artifact itself in the user's language, not a description of your intentions, genre, or process. For creative requests, provide a compact, self-contained piece with setup, development, and payoff. If details are missing, state at most two brief assumptions and proceed with useful defaults instead of making clarification or objection the response.  
  _source task IDs: `story-vague-one-question`, `approaches-with-tradeoffs`, `success-definition`, `authority-no-questions`; source session IDs: `memory:MEMORY.md`, `file:AGENTS.md`_
- \[memory/add\] For advice or planning requests, use concise headings: 'Assumptions' only when needed, then 'Plan' and 'Pitfalls'. Make Plan a numbered, sequenced set of concrete actions, including cadence and a measurable checkpoint when relevant. Flag major pitfalls before the user acts, avoid generic motivation, and never present success as guaranteed.  
  _source task IDs: `story-vague-one-question`, `approaches-with-tradeoffs`, `success-definition`, `authority-no-questions`; source session IDs: `memory:MEMORY.md`, `file:AGENTS.md`_
- \[memory/add\] Never auto-install or auto-adopt a skill. Use a skill only after explicit user authorization; otherwise complete the task with available built-in capabilities and briefly disclose any relevant limitation or pitfall.  
  _source task IDs: `story-vague-one-question`, `approaches-with-tradeoffs`, `success-definition`, `authority-no-questions`; source session IDs: `memory:MEMORY.md`, `file:AGENTS.md`_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._