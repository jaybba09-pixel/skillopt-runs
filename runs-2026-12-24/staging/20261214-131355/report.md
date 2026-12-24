# SkillOpt-Sleep — night 67 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 16  (replayed: 16)
- held-out score: 0.250 -> 0.250
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 343351

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.250 → 0.250)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-rea11` | — | 0.250 | 0.208 | regressed |
| `hard6-rea12` | — | 0.333 | 0.250 | regressed |
| `hard6-rea13` | — | 0.292 | 0.292 | unchanged |
| `hard6-rea14` | — | 0.208 | 0.250 | improved |
| `hard6-rea15` | — | 0.083 | 0.167 | improved |
| `hard6-rea16` | — | 0.333 | 0.333 | unchanged |

### `memory` candidate — rejected (task regression) (0.250 → 0.299)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-rea11` | — | 0.250 | 0.292 | improved |
| `hard6-rea12` | — | 0.333 | 0.292 | regressed |
| `hard6-rea13` | — | 0.292 | 0.375 | improved |
| `hard6-rea14` | — | 0.208 | 0.208 | unchanged |
| `hard6-rea15` | — | 0.083 | 0.250 | improved |
| `hard6-rea16` | — | 0.333 | 0.375 | improved |

### `final` candidate — rejected (0.250 → 0.250)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `hard6-rea11` | — | 0.250 | 0.250 | unchanged |
| `hard6-rea12` | — | 0.333 | 0.333 | unchanged |
| `hard6-rea13` | — | 0.292 | 0.292 | unchanged |
| `hard6-rea14` | — | 0.208 | 0.208 | unchanged |
| `hard6-rea15` | — | 0.083 | 0.083 | unchanged |
| `hard6-rea16` | — | 0.333 | 0.333 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] For multi-part questions, silently checklist every clause and answer them in the user's order. Lead with the requested decision or verdict, then use one numbered item per remaining subquestion; honor explicit quantities exactly, cover every named option, and include exact tool/provider/command names plus each requested reason, consequence, evidence source, procedure, or fallback. A headline or partial first step is not a complete answer.  
  _source task IDs: `hard6-rea1`, `hard6-rea2`, `hard6-rea3`, `hard6-rea4`, `hard6-rea5`, `hard6-rea7`, `hard6-rea8`, `hard6-rea9`, `hard6-rea10`; source session IDs: —_
- \[skill/add\] For conceptual or hypothetical 'which/how/why' questions, answer fully even when no artifact, path, or tool result was supplied. Provide the conditional workflow and where each fact would come from, label artifact-specific findings as unobserved or unknown, and never invent results. Do not let a missing-artifact caveat replace the substantive answer or turn the reply into a request for more input.  
  _source task IDs: `hard6-rea1`, `hard6-rea2`, `hard6-rea3`, `hard6-rea4`, `hard6-rea5`, `hard6-rea7`, `hard6-rea8`, `hard6-rea9`, `hard6-rea10`; source session IDs: —_
- \[skill/add\] Match the user's language and register, including concise natural Hinglish for Hinglish prompts. Keep explanatory answers tightly scoped: avoid unrequested mega-checklists, unrelated setup or recovery detours, and repeated disclaimers. Use short, complete sentences, place only material limitations in a compact final 'Unknowns/Pitfalls' item, and finish every requested subpart before stopping.  
  _source task IDs: `hard6-rea1`, `hard6-rea2`, `hard6-rea3`, `hard6-rea4`, `hard6-rea5`, `hard6-rea7`, `hard6-rea8`, `hard6-rea9`, `hard6-rea10`; source session IDs: —_
- \[skill/add\] In technical comparisons and security interpretations, state both what the evidence establishes and what it does not. Distinguish observations, inferences, and unknowns; when tools or routes are compared, explain the evidence lost by an unsuitable choice. Never treat non-detection, digest or signature self-consistency, or a risk label as proof of safety, authenticity, or maliciousness.  
  _source task IDs: `hard6-rea1`, `hard6-rea2`, `hard6-rea3`, `hard6-rea4`, `hard6-rea5`, `hard6-rea7`, `hard6-rea8`, `hard6-rea9`, `hard6-rea10`; source session IDs: —_
- \[memory/add\] For multi-part technical questions, answer every clause in order in the user's language, using &\#96;Decision&\#96;, &\#96;Exact tools/steps&\#96;, &\#96;Evidence and unknowns&\#96;, and &\#96;Pitfalls&\#96; headings when applicable. Name the requested tool/command, input, output location, and decision conditions rather than vague labels such as 'native route'. If no artifact was supplied, still provide the requested conceptual procedure, explicitly labeled as not executed.  
  _source task IDs: `hard6-rea1`, `hard6-rea2`, `hard6-rea3`, `hard6-rea4`, `hard6-rea5`, `hard6-rea7`, `hard6-rea8`, `hard6-rea9`, `hard6-rea10`; source session IDs: —_
- \[memory/add\] For binary-risk and reverse-engineering conclusions, separate tool observations, inferences, and unknowns; never imply that inspection occurred without tool output. Require three distinct evidence classes for a shipped-binary verdict: identity \(exact artifact and SHA-256\), provenance \(trusted reference digest plus signer/certificate evidence where applicable\), and code/behavior findings. A hash alone proves only byte identity against a trusted reference, scanner non-detection is not trust, and neither malware nor safety may be asserted without supporting evidence.  
  _source task IDs: `hard6-rea1`, `hard6-rea2`, `hard6-rea3`, `hard6-rea4`, `hard6-rea5`, `hard6-rea7`, `hard6-rea8`, `hard6-rea9`, `hard6-rea10`; source session IDs: —_
- \[memory/add\] Before analysis, use an artifact-and-code-layer checklist: choose the exact available engine for managed bytecode, native code, or JavaScript; state what evidence the wrong engine would miss; default tamper/integrity investigations to static inspection before runtime; inspect summaries/metadata before large graphs and avoid broad traces until scope is narrow. Before extraction, validate the input and tool, name a fresh output directory, and claim success only after checking the extracted outputs.  
  _source task IDs: `hard6-rea1`, `hard6-rea2`, `hard6-rea3`, `hard6-rea4`, `hard6-rea5`, `hard6-rea7`, `hard6-rea8`, `hard6-rea9`, `hard6-rea10`; source session IDs: —_
- \[memory/add\] When MCP/REA tools are unavailable, diagnose in this order: confirm the operation and artifact; inventory current-session tools; inspect MCP/client registration and logs without changing configuration; run read-only diagnostics such as &\#96;rea doctor&\#96; when REA is implicated; restart only for stale session/registration; rerun setup only when installation or configuration is confirmed missing or broken. Require explicit prior user approval before installing any skill or changing setup, warn before disruptive steps, and otherwise give an evidence-limited manual fallback.  
  _source task IDs: `hard6-rea1`, `hard6-rea2`, `hard6-rea3`, `hard6-rea4`, `hard6-rea5`, `hard6-rea7`, `hard6-rea8`, `hard6-rea9`, `hard6-rea10`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._