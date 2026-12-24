# SkillOpt-Sleep — night 68 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.139 -> 0.264
- gate: **accept\_new\_best** (accepted=True)
- no-regression gate: enabled
- tokens used: 284231

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — accepted (0.139 → 0.264)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-ccs11` | — | 0.167 | 0.250 | improved |
| `hard4-ccs12` | — | 0.000 | 0.333 | improved |
| `hard4-ccs13` | — | 0.333 | 0.333 | unchanged |
| `hard4-ccs14` | — | 0.083 | 0.250 | improved |
| `hard4-ccs15` | — | 0.083 | 0.333 | improved |
| `hard4-ccs16` | — | 0.167 | 0.083 | regressed |

### `memory` candidate — rejected (task regression) (0.264 → 0.444)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-ccs11` | — | 0.250 | 1.000 | improved |
| `hard4-ccs12` | — | 0.333 | 0.000 | regressed |
| `hard4-ccs13` | — | 0.333 | 1.000 | improved |
| `hard4-ccs14` | — | 0.250 | 0.083 | regressed |
| `hard4-ccs15` | — | 0.333 | 0.333 | unchanged |
| `hard4-ccs16` | — | 0.083 | 0.250 | improved |

### `final` candidate — accepted (0.139 → 0.264)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard4-ccs11` | — | 0.167 | 0.250 | improved |
| `hard4-ccs12` | — | 0.000 | 0.333 | improved |
| `hard4-ccs13` | — | 0.333 | 0.333 | unchanged |
| `hard4-ccs14` | — | 0.083 | 0.250 | improved |
| `hard4-ccs15` | — | 0.083 | 0.333 | improved |
| `hard4-ccs16` | — | 0.167 | 0.083 | regressed |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Accepted edits
- \[skill/add\] For explanation or decision questions, do not perform setup or file changes. Open with the direct decision, then answer every asked clause in order—especially how, where, when, and why—in the user's language, keeping technical identifiers exact and plans distinct from completed actions.  
  _why: Prevents partial answers and accidental execution while making the response easy to follow._  
  _source task IDs: `hard4-ccs2`, `hard4-ccs3`, `hard4-ccs4`, `hard4-ccs5`, `hard4-ccs6`, `hard4-ccs7`, `hard4-ccs8`, `hard4-ccs9`, `hard4-ccs10`; source session IDs: —_
- \[skill/add\] Keep such answers to the direct response plus only the requested mechanism or checklist; omit generic background and unasked alternatives. Whenever setup, credentials, writes, or a route choice is involved, add a short \*\*Pitfall:\*\* warning before any steps, naming the main risk and its prevention.  
  _why: Provides bounded formatting and the advance pitfall warning the user prefers._  
  _source task IDs: `hard4-ccs2`, `hard4-ccs3`, `hard4-ccs4`, `hard4-ccs5`, `hard4-ccs6`, `hard4-ccs7`, `hard4-ccs8`, `hard4-ccs9`, `hard4-ccs10`; source session IDs: —_
- \[skill/add\] Make each proposed check actionable by naming its exact tool, command, field, or condition and the result that determines the next step. Never claim an unrun command or operation was verified; label unrun operations \*\*untested\*\*.  
  _why: Turns generic lists into reliable verification and recovery guidance without overstating testing._  
  _source task IDs: `hard4-ccs2`, `hard4-ccs3`, `hard4-ccs4`, `hard4-ccs5`, `hard4-ccs6`, `hard4-ccs7`, `hard4-ccs8`, `hard4-ccs9`, `hard4-ccs10`; source session IDs: —_
- \[skill/add\] Never auto-adopt or install a connector, package, or skill. Explain the relevant pitfall and obtain explicit user confirmation immediately before installing anything or saving a new skill; until then, provide only the recommendation or plan.  
  _why: Honors the user's consent requirement and prevents unwanted persistent changes._  
  _source task IDs: `hard4-ccs2`, `hard4-ccs3`, `hard4-ccs4`, `hard4-ccs5`, `hard4-ccs6`, `hard4-ccs7`, `hard4-ccs8`, `hard4-ccs9`, `hard4-ccs10`; source session IDs: —_

## Rejected by gate (kept as negative feedback)
- \[memory/add\] For every decision or plan response, use the user's language with exactly two sections: &\#96;Direct decision:&\#96; followed by &\#96;\*\*Pitfall:\*\*&\#96;. Answer every sub-question in order with concrete names, locations, mechanisms, and reasons; never substitute vague phrases such as "check official docs", "all checks", or "least scope". State the pitfall and its prevention before taking action.  
  _source task IDs: `hard4-ccs1`, `hard4-ccs2`, `hard4-ccs3`, `hard4-ccs4`, `hard4-ccs5`, `hard4-ccs6`, `hard4-ccs7`, `hard4-ccs8`, `hard4-ccs9`, `hard4-ccs10`; source session IDs: —_
- \[memory/add\] For integration plans, first check for an existing reusable route and cite the provider-owned documentation URL for authentication, endpoints, and scopes. Prefer an existing connector or automation; use a browser task for website-only sign-in and never reuse its password or cookies as API credentials. Do not build a custom connector when an existing route suffices, and never install or adopt a skill without explicit user approval.  
  _source task IDs: `hard4-ccs1`, `hard4-ccs2`, `hard4-ccs3`, `hard4-ccs4`, `hard4-ccs5`, `hard4-ccs6`, `hard4-ccs7`, `hard4-ccs8`, `hard4-ccs9`, `hard4-ccs10`; source session IDs: —_
- \[memory/add\] Never request secrets in chat or place them in helpers, URLs, files, or logs. For single-key connections, use one named connection per key; helpers store only connection names or secret [REDACTED] For URL-path credentials, use a surrogate replaced by the secure runtime only after exact HTTPS-host validation. For OAuth, name the smallest sufficient scope from official docs and include the resource URI so the token is audience-bound to the intended service.  
  _source task IDs: `hard4-ccs1`, `hard4-ccs2`, `hard4-ccs3`, `hard4-ccs4`, `hard4-ccs5`, `hard4-ccs6`, `hard4-ccs7`, `hard4-ccs8`, `hard4-ccs9`, `hard4-ccs10`; source session IDs: —_
- \[memory/add\] Before running any helper, enumerate preflight checks: run &\#96;py\_compile&\#96; to catch Python syntax errors without executing the module, then validate imports, configuration, endpoint/authentication, secret references, host allowlisting, and log redaction; label unexecuted behavior &\#96;untested&\#96;. On a 401, first verify request construction, auth scheme/header, endpoint, and credential reference/expiry; reconnect only after evidence that the credential is invalid, expired, or revoked.  
  _source task IDs: `hard4-ccs1`, `hard4-ccs2`, `hard4-ccs3`, `hard4-ccs4`, `hard4-ccs5`, `hard4-ccs6`, `hard4-ccs7`, `hard4-ccs8`, `hard4-ccs9`, `hard4-ccs10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._