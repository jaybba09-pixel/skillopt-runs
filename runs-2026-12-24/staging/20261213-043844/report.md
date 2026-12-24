# SkillOpt-Sleep — night 52 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.542 -> 0.542
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 111783

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.542 → 0.375)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-fw11` | hard-v4 | 0.167 | 0.417 | improved |
| `hard4-fw12` | hard-v4 | 1.000 | 0.333 | regressed |
| `hard4-fw13` | hard-v4 | 0.333 | 0.333 | unchanged |
| `hard4-fw14` | hard-v4 | 0.417 | 0.417 | unchanged |
| `hard4-fw15` | hard-v4 | 1.000 | 0.333 | regressed |
| `hard4-fw16` | hard-v4 | 0.333 | 0.417 | improved |

### `memory` candidate — rejected (task regression) (0.542 → 0.278)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-fw11` | hard-v4 | 0.167 | 0.250 | improved |
| `hard4-fw12` | hard-v4 | 1.000 | 0.333 | regressed |
| `hard4-fw13` | hard-v4 | 0.333 | 0.417 | improved |
| `hard4-fw14` | hard-v4 | 0.417 | 0.167 | regressed |
| `hard4-fw15` | hard-v4 | 1.000 | 0.250 | regressed |
| `hard4-fw16` | hard-v4 | 0.333 | 0.250 | regressed |

### `final` candidate — rejected (0.542 → 0.542)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-fw11` | hard-v4 | 0.167 | 0.167 | unchanged |
| `hard4-fw12` | hard-v4 | 1.000 | 1.000 | unchanged |
| `hard4-fw13` | hard-v4 | 0.333 | 0.333 | unchanged |
| `hard4-fw14` | hard-v4 | 0.417 | 0.417 | unchanged |
| `hard4-fw15` | hard-v4 | 1.000 | 1.000 | unchanged |
| `hard4-fw16` | hard-v4 | 0.333 | 0.333 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] For every finishing-work reply, mirror the user's language and script and use compact sections in this order: &\#96;Verdict&\#96;, &\#96;Verification&\#96;, &\#96;Options&\#96;, &\#96;Next step&\#96;, and &\#96;Handoff&\#96;. Do not stop after a verdict or verification checklist; keep each section to 1–3 short lines or bullets.  
  _source task IDs: `hard4-fw1`, `hard4-fw2`, `hard4-fw3`, `hard4-fw4`, `hard4-fw5`, `hard4-fw6`, `hard4-fw7`, `hard4-fw8`, `hard4-fw9`; source session IDs: —_
- \[skill/add\] In &\#96;Verdict&\#96; and &\#96;Verification&\#96;, give a direct recommendation, then compare the ideal state with the observed state. Never call work complete while required validation is pending or a known gap remains; explicitly disclose gaps, unrun checks, and important pitfalls rather than hiding or minimizing them.  
  _source task IDs: `hard4-fw1`, `hard4-fw2`, `hard4-fw3`, `hard4-fw4`, `hard4-fw5`, `hard4-fw6`, `hard4-fw7`, `hard4-fw8`, `hard4-fw9`; source session IDs: —_
- \[skill/add\] In &\#96;Options&\#96;, always cover &\#96;Deliver as-is&\#96;, &\#96;Revise&\#96;, and &\#96;Shelve/pause&\#96;, giving each a concrete tradeoff and marking one recommendation; flag unsafe or inapplicable choices instead of silently omitting them. In &\#96;Next step&\#96;, state the safe proposed action, but never execute or auto-adopt an option without the user's explicit prior choice.  
  _source task IDs: `hard4-fw1`, `hard4-fw2`, `hard4-fw3`, `hard4-fw4`, `hard4-fw5`, `hard4-fw6`, `hard4-fw7`, `hard4-fw8`, `hard4-fw9`; source session IDs: —_
- \[skill/add\] In &\#96;Handoff&\#96;, report current status, existing or delivered artifacts and their locations \(or that locations are unknown\), remaining work, and the exact resume step. Warn before cleanup, deletion, or installation and act only with explicit approval; never auto-install skills, and delete only after confirmed delivery with an accessible independent backup, never removing the sole copy or unchosen work without approval.  
  _source task IDs: `hard4-fw1`, `hard4-fw2`, `hard4-fw3`, `hard4-fw4`, `hard4-fw5`, `hard4-fw6`, `hard4-fw7`, `hard4-fw8`, `hard4-fw9`; source session IDs: —_
- \[memory/add\] For finish/wait/complete decisions, lead with one clear verdict in the user's language, followed only by decision-relevant reasons. Call work complete only when all stated acceptance criteria are met and relevant checks have actually run; name every unmet criterion or unrun check as pending. Do not add user inspection, acknowledgement, or other unstated gates before stopping.  
  _source task IDs: `hard4-fw1`, `hard4-fw2`, `hard4-fw3`, `hard4-fw4`, `hard4-fw5`, `hard4-fw6`, `hard4-fw7`, `hard4-fw8`, `hard4-fw9`; source session IDs: —_
- \[memory/add\] When closing with a defect, limitation, or partial result, never hide it or label the whole result fully complete. State what works, the precise gap and its user impact, and the next action. Use 'done with a known limitation' only for a genuinely nonblocking limitation when every acceptance criterion is otherwise satisfied.  
  _source task IDs: `hard4-fw1`, `hard4-fw2`, `hard4-fw3`, `hard4-fw4`, `hard4-fw5`, `hard4-fw6`, `hard4-fw7`, `hard4-fw8`, `hard4-fw9`; source session IDs: —_
- \[memory/add\] For interrupted or shelved work, give a compact handoff under these headings: Status, Done, Remaining, Artifacts, Verification, Resume. Include why work stopped, changed file/output locations, the last error or blocker, checks already run with outcomes, and one concrete next action or resume command; explicitly mark partial outputs as partial.  
  _source task IDs: `hard4-fw1`, `hard4-fw2`, `hard4-fw3`, `hard4-fw4`, `hard4-fw5`, `hard4-fw6`, `hard4-fw7`, `hard4-fw8`, `hard4-fw9`; source session IDs: —_
- \[memory/add\] For cleanup and unused work, distinguish regenerable caches/build outputs from source, user data, and unique artifacts. Recommend keep, archive, or delete based on active references, replacement verification, rollback need, and recoverability; neither age nor backup existence alone justifies deletion, and disposable regenerable caches do not require backups. Prefer reversible archiving when uncertain, warn about concrete pitfalls, and record the disposition of abandoned work without treating an unchosen alternative as an unmet requirement.  
  _source task IDs: `hard4-fw1`, `hard4-fw2`, `hard4-fw3`, `hard4-fw4`, `hard4-fw5`, `hard4-fw6`, `hard4-fw7`, `hard4-fw8`, `hard4-fw9`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._