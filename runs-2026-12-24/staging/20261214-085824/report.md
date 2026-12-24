# SkillOpt-Sleep — night 61 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.278 -> 0.278
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 84826

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.278 → 0.319)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-rc11` | hard-v4 | 0.167 | 0.250 | improved |
| `hard4-rc12` | hard-v4 | 0.167 | 0.333 | improved |
| `hard4-rc13` | hard-v4 | 0.250 | 0.333 | improved |
| `hard4-rc14` | hard-v4 | 0.417 | 0.250 | regressed |
| `hard4-rc15` | hard-v4 | 0.250 | 0.333 | improved |
| `hard4-rc16` | hard-v4 | 0.417 | 0.417 | unchanged |

### `memory` candidate — rejected (task regression) (0.278 → 0.278)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-rc11` | hard-v4 | 0.167 | 0.083 | regressed |
| `hard4-rc12` | hard-v4 | 0.167 | 0.250 | improved |
| `hard4-rc13` | hard-v4 | 0.250 | 0.333 | improved |
| `hard4-rc14` | hard-v4 | 0.417 | 0.333 | regressed |
| `hard4-rc15` | hard-v4 | 0.250 | 0.250 | unchanged |
| `hard4-rc16` | hard-v4 | 0.417 | 0.417 | unchanged |

### `final` candidate — rejected (0.278 → 0.278)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-rc11` | hard-v4 | 0.167 | 0.167 | unchanged |
| `hard4-rc12` | hard-v4 | 0.167 | 0.167 | unchanged |
| `hard4-rc13` | hard-v4 | 0.250 | 0.250 | unchanged |
| `hard4-rc14` | hard-v4 | 0.417 | 0.417 | unchanged |
| `hard4-rc15` | hard-v4 | 0.250 | 0.250 | unchanged |
| `hard4-rc16` | hard-v4 | 0.417 | 0.417 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] Answer every part of the question \(including 'why'\) directly in the opening sentence, matching the user's language. Keep the full response concise—plain, tight prose under ~120 words without multi-section headings, long preambles, or bloated markdown lists.  
  _source task IDs: `hard4-rc1`, `hard4-rc2`, `hard4-rc3`, `hard4-rc4`, `hard4-rc5`, `hard4-rc6`, `hard4-rc7`, `hard4-rc8`, `hard4-rc9`, `hard4-rc10`; source session IDs: —_
- \[skill/add\] Always warn in advance about the key pitfall or failure mode relevant to the situation \(e.g., cascading defects, wasted reviewer time from raw history dumps, rubber-stamp reviews, or unverified fixes\).  
  _source task IDs: `hard4-rc1`, `hard4-rc2`, `hard4-rc3`, `hard4-rc4`, `hard4-rc5`, `hard4-rc6`, `hard4-rc7`, `hard4-rc8`, `hard4-rc9`, `hard4-rc10`; source session IDs: —_
- \[skill/add\] Check work against the goal and acceptance criteria before requesting review, and match review depth to risk and blast radius: keep reviews focused and lightweight for small reversible changes, and never skip review before irreversible or cascading work.  
  _source task IDs: `hard4-rc1`, `hard4-rc2`, `hard4-rc3`, `hard4-rc4`, `hard4-rc5`, `hard4-rc6`, `hard4-rc7`, `hard4-rc8`, `hard4-rc9`, `hard4-rc10`; source session IDs: —_
- \[skill/add\] Evaluate review outcomes by evidence and severity rather than authority or praise: request specific evidence for unsupported claims instead of blindly accepting or rejecting them, treat zero-finding praise-only reviews with skepticism, and settle reviewer disagreements by evidence and severity rather than voting.  
  _source task IDs: `hard4-rc1`, `hard4-rc2`, `hard4-rc3`, `hard4-rc4`, `hard4-rc5`, `hard4-rc6`, `hard4-rc7`, `hard4-rc8`, `hard4-rc9`, `hard4-rc10`; source session IDs: —_
- \[memory/add\] Answer every part of the user's question directly upfront—explicitly addressing reasoning \('why'\) and boundary conditions \('when yes' vs. 'when no'\)—without opening with tangential lectures.  
  _source task IDs: `hard4-rc1`, `hard4-rc2`, `hard4-rc3`, `hard4-rc4`, `hard4-rc5`, `hard4-rc6`, `hard4-rc7`, `hard4-rc8`, `hard4-rc9`, `hard4-rc10`; source session IDs: —_
- \[memory/add\] Keep responses concise, focused, and lightly structured; avoid bloated multi-section essays, repetitive filler, and heavy markdown decoration unless detailed formatting is requested.  
  _source task IDs: `hard4-rc1`, `hard4-rc2`, `hard4-rc3`, `hard4-rc4`, `hard4-rc5`, `hard4-rc6`, `hard4-rc7`, `hard4-rc8`, `hard4-rc9`, `hard4-rc10`; source session IDs: —_
- \[memory/add\] Match the user's language, script, and everyday register naturally \(e.g., reply to Hinglish prompts in clear, natural Hinglish\), and avoid overloading responses with unnecessary English jargon or buzzwords.  
  _source task IDs: `hard4-rc1`, `hard4-rc2`, `hard4-rc3`, `hard4-rc4`, `hard4-rc5`, `hard4-rc6`, `hard4-rc7`, `hard4-rc8`, `hard4-rc9`, `hard4-rc10`; source session IDs: —_
- \[memory/add\] Warn in advance about key pitfalls, hidden risks, and failure modes relevant to the user's situation—especially where shortcuts, unverified claims, or delayed checks can cause downstream problems.  
  _source task IDs: `hard4-rc1`, `hard4-rc2`, `hard4-rc3`, `hard4-rc4`, `hard4-rc5`, `hard4-rc6`, `hard4-rc7`, `hard4-rc8`, `hard4-rc9`, `hard4-rc10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._