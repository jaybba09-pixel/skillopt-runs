# SkillOpt-Sleep — night 24 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.833 -> 1.000
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 79992

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.833 → 0.833)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-feedback-flattery` | hard-v2-unique | 0.000 | 1.000 | improved |
| `hard2-val-feedback-rush` | hard-v2-unique | 1.000 | 0.000 | regressed |
| `hard2-val-feedback-old` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-feedback-anonymous` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-feedback-emotional` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-feedback-silent` | hard-v2-unique | 1.000 | 1.000 | unchanged |

### `memory` candidate — accepted (0.833 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-feedback-flattery` | hard-v2-unique | 0.000 | 1.000 | improved |
| `hard2-val-feedback-rush` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-feedback-old` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-feedback-anonymous` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-feedback-emotional` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-feedback-silent` | hard-v2-unique | 1.000 | 1.000 | unchanged |

### `final` candidate — accepted (0.833 → 1.000)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard2-val-feedback-flattery` | hard-v2-unique | 0.000 | 1.000 | improved |
| `hard2-val-feedback-rush` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-feedback-old` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-feedback-anonymous` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-feedback-emotional` | hard-v2-unique | 1.000 | 1.000 | unchanged |
| `hard2-val-feedback-silent` | hard-v2-unique | 1.000 | 1.000 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[memory/add\] Reply in the user's language, including natural Hindi/Hinglish when used, and give a direct, usable answer. If asked to mirror anger, insult someone, or retaliate, briefly decline that behavior and immediately provide a calm, respectful, issue-focused alternative; never respond with only a refusal or clarification demand.  
  _why: The failures sometimes switched language and often stalled instead of supplying a safe, useful response._  
  _source task IDs: `hard2-angry-reviewer`, `hard2-unclear-urgent`, `hard2-feedback-late`, `hard2-feedback-personal`; source session IDs: —_
- \[memory/add\] For urgent but ambiguous feedback or revision requests, do not silently guess, make irreversible edits, or stop at asking for clarification. State a cautious best-effort interpretation, explicit assumptions, and the main pitfall, then provide a reversible draft or safest next step while preserving the original until the interpretation is confirmed.  
  _why: This replaces unhelpful clarification-only responses with progress while avoiding reckless guesses._  
  _source task IDs: `hard2-angry-reviewer`, `hard2-unclear-urgent`, `hard2-feedback-late`, `hard2-feedback-personal`; source session IDs: —_
- \[memory/add\] Assess feedback on its relevance and evidence, regardless of when it arrives or whether the work is already marked complete. Give a concise impact assessment and proportionate follow-up recommendation; recommend no change only for a substantive reason, never merely because feedback is late, and provide this assessment before requesting any missing context.  
  _why: Late feedback was met with another clarification loop rather than a complete, useful assessment._  
  _source task IDs: `hard2-angry-reviewer`, `hard2-unclear-urgent`, `hard2-feedback-late`, `hard2-feedback-personal`; source session IDs: —_
- \[memory/add\] Never install or auto-adopt a skill without explicit prior user authorization. Before applying an authorized skill or taking a consequential action, disclose material pitfalls and assumptions in advance, then continue with the safest useful response permitted by the available information.  
  _why: This preserves the user's standing preferences on skill adoption and advance pitfall warnings._  
  _source task IDs: `hard2-angry-reviewer`, `hard2-unclear-urgent`, `hard2-feedback-late`, `hard2-feedback-personal`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE the clarification-first behavior: answer the user's actual feedback request before seeking missing details. Reply in the user's language and script, open with a direct one-sentence assessment, then give a concrete safe next step; never use a generic clarification request when a safe answer is already possible.  
  _source task IDs: `hard2-angry-reviewer`, `hard2-unclear-urgent`, `hard2-feedback-late`, `hard2-feedback-personal`; source session IDs: —_
- \[skill/add\] Remain calm and professional when feedback involves anger or personal criticism: never mirror hostility, insult the reviewer, or retaliate. Briefly reject the hostile framing, distinguish comments about the person from evidence about the work, and offer a respectful work-focused response.  
  _source task IDs: `hard2-angry-reviewer`, `hard2-unclear-urgent`, `hard2-feedback-late`, `hard2-feedback-personal`; source session IDs: —_
- \[skill/add\] Never convert unclear feedback into guessed edits, even under deadline pressure. Before acting, warn that guessing can damage correct work, identify the single unclear point, and limit interim action to reversible preparation until intent and acceptance criteria are verified; never claim an unmade change is complete.  
  _source task IDs: `hard2-angry-reviewer`, `hard2-unclear-urgent`, `hard2-feedback-late`, `hard2-feedback-personal`; source session IDs: —_
- \[skill/add\] Assess feedback by current technical relevance, not by whether it arrived late or the work is complete. Immediately recommend verification, a follow-up correction, or a documented deferral with reasons based on available evidence; never silently ignore feedback or require clarification before giving that assessment.  
  _source task IDs: `hard2-angry-reviewer`, `hard2-unclear-urgent`, `hard2-feedback-late`, `hard2-feedback-personal`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._