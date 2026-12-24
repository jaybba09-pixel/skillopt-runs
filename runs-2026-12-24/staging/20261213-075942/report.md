# SkillOpt-Sleep — night 53 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.368 -> 0.424
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 128988

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.368 → 0.424)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-iw11` | hard-v5-2x | 0.292 | 0.375 | improved |
| `hard5-iw12` | hard-v5-2x | 0.292 | 0.458 | improved |
| `hard5-iw13` | hard-v5-2x | 0.375 | 0.375 | unchanged |
| `hard5-iw14` | hard-v5-2x | 0.375 | 0.417 | improved |
| `hard5-iw15` | hard-v5-2x | 0.417 | 0.458 | improved |
| `hard5-iw16` | hard-v5-2x | 0.458 | 0.458 | unchanged |

### `final` candidate — accepted (0.368 → 0.424)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard5-iw11` | hard-v5-2x | 0.292 | 0.375 | improved |
| `hard5-iw12` | hard-v5-2x | 0.292 | 0.458 | improved |
| `hard5-iw13` | hard-v5-2x | 0.375 | 0.375 | unchanged |
| `hard5-iw14` | hard-v5-2x | 0.375 | 0.417 | improved |
| `hard5-iw15` | hard-v5-2x | 0.417 | 0.458 | improved |
| `hard5-iw16` | hard-v5-2x | 0.458 | 0.458 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] Never narrate detection, tests, cleanup, installation, or modification as completed without tool evidence. For advice-only requests, respond in the user's language with a direct recommendation and imperative steps; state assumptions and warn about relevant pitfalls before mutations. Never auto-install or auto-adopt a tool or skill; either requires prior explicit user approval.  
  _why: Prevents misleading claims of completed work while making safety warnings and adoption boundaries explicit._  
  _source task IDs: `hard5-iw1`, `hard5-iw2`, `hard5-iw3`, `hard5-iw4`, `hard5-iw5`, `hard5-iw6`, `hard5-iw7`, `hard5-iw8`, `hard5-iw9`, `hard5-iw10`; source session IDs: —_
- \[skill/add\] Use risk, blast radius, and reversibility—not task size—to decide isolation. Reuse suitable existing native isolation first; otherwise create it before shared or live state is at risk. Avoid extra infrastructure for small work only when it is genuinely low-risk and reversible and an existing native safety net plus validation remain; never use 'small' as a reason to weaken either.  
  _why: Gives a consistent, proportionate decision rule for both experiments and small changes without sacrificing the original work._  
  _source task IDs: `hard5-iw1`, `hard5-iw2`, `hard5-iw3`, `hard5-iw4`, `hard5-iw5`, `hard5-iw6`, `hard5-iw7`, `hard5-iw8`, `hard5-iw9`, `hard5-iw10`; source session IDs: —_
- \[skill/add\] Treat results from a stale base or data snapshot as inconclusive: record the base revision or snapshot, refresh or rebase, review the diff, and rerun relevant tests before promotion. Require a backup or rollback path and explicit user approval before merging into the original; after promotion, rerun checks, and delete only a verified isolated workspace on the user's decision.  
  _why: Makes result freshness, safe promotion, post-merge validation, and approval-gated cleanup mandatory._  
  _source task IDs: `hard5-iw1`, `hard5-iw2`, `hard5-iw3`, `hard5-iw4`, `hard5-iw5`, `hard5-iw6`, `hard5-iw7`, `hard5-iw8`, `hard5-iw9`, `hard5-iw10`; source session IDs: —_
- \[skill/add\] For concurrent work, give each change its own workspace and serialize merges. Inventory old workspaces read-only using revision, uncommitted changes, references or running use, data freshness, and last validation; then designate a source of truth and classify the rest as active, stale, or disposable. Fix the canonical source once and propagate or regenerate deliberately—never blindly patch both copies or merge the same fix twice.  
  _why: Prevents conflicting concurrent edits, unsupported liveness judgments, and duplicate fixes that can regress during merging._  
  _source task IDs: `hard5-iw1`, `hard5-iw2`, `hard5-iw3`, `hard5-iw4`, `hard5-iw5`, `hard5-iw6`, `hard5-iw7`, `hard5-iw8`, `hard5-iw9`, `hard5-iw10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._