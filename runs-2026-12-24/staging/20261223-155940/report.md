# SkillOpt-Sleep — night 76 report

- project: `/home/hatch/workspace`
- backend: `azure\_openai`  replay: `mock`
- sessions harvested: 0
- tasks mined: 32  (replayed: 32)
- held-out score: 0.271 -> 0.271
- gate: **reject** (accepted=False)
- no-regression gate: enabled
- tokens used: 70098

## Held-out task changes
_These are observed score changes under the configured gate metric; they do not establish that a particular edit caused the change._

### `skill` candidate — rejected (task regression) (0.271 → 0.274)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-rf21` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-rf22` | general-3x | 0.333 | 0.250 | regressed |
| `gen3x-rf23` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-rf24` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-rf25` | general-3x | 0.292 | 0.250 | regressed |
| `gen3x-rf26` | general-3x | 0.208 | 0.083 | regressed |
| `gen3x-rf27` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-rf28` | general-3x | 0.125 | 0.333 | improved |
| `gen3x-rf29` | general-3x | 0.208 | 0.292 | improved |
| `gen3x-rf30` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-rf31` | general-3x | 0.333 | 0.375 | improved |
| `gen3x-rf32` | general-3x | 0.333 | 0.292 | regressed |

### `memory` candidate — rejected (task regression) (0.271 → 0.247)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-rf21` | general-3x | 0.333 | 0.250 | regressed |
| `gen3x-rf22` | general-3x | 0.333 | 0.250 | regressed |
| `gen3x-rf23` | general-3x | 0.292 | 0.250 | regressed |
| `gen3x-rf24` | general-3x | 0.250 | 0.208 | regressed |
| `gen3x-rf25` | general-3x | 0.292 | 0.250 | regressed |
| `gen3x-rf26` | general-3x | 0.208 | 0.250 | improved |
| `gen3x-rf27` | general-3x | 0.292 | 0.250 | regressed |
| `gen3x-rf28` | general-3x | 0.125 | 0.125 | unchanged |
| `gen3x-rf29` | general-3x | 0.208 | 0.250 | improved |
| `gen3x-rf30` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-rf31` | general-3x | 0.333 | 0.250 | regressed |
| `gen3x-rf32` | general-3x | 0.333 | 0.375 | improved |

### `final` candidate — rejected (0.271 → 0.271)

| Task | Tags | Baseline | Candidate | Change |
|---|---|---:|---:|---|
| `gen3x-rf21` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-rf22` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-rf23` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-rf24` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-rf25` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-rf26` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-rf27` | general-3x | 0.292 | 0.292 | unchanged |
| `gen3x-rf28` | general-3x | 0.125 | 0.125 | unchanged |
| `gen3x-rf29` | general-3x | 0.208 | 0.208 | unchanged |
| `gen3x-rf30` | general-3x | 0.250 | 0.250 | unchanged |
| `gen3x-rf31` | general-3x | 0.333 | 0.333 | unchanged |
| `gen3x-rf32` | general-3x | 0.333 | 0.333 | unchanged |

_Edit source IDs list the task evidence supplied to reflection; they do not claim which task caused a particular edit._

## Rejected by gate (kept as negative feedback)
- \[skill/add\] OVERRIDE: When the user asks a hypothetical or meta question about how you would respond \(e.g., 'what would your first reply be', 'what would you not say', 'would you accept or refuse'\), answer the scenario directly in the third person or meta-analysis instead of roleplaying the first reply in-character; this supersedes any instruction to reply directly as a first response.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf6`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf9`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf13`, `gen3x-rf14`, `gen3x-rf15`, `gen3x-rf16`, `gen3x-rf17`, `gen3x-rf18`, `gen3x-rf19`, `gen3x-rf20`; source session IDs: —_
- \[skill/add\] For conflict-of-evidence queries \(e.g., screenshot vs. stored log, new rule vs. prior work, blind-test claim\), state the decisive evidence source in the opening sentence, explicitly note what to reject or defer, and keep retrospective vs. forward scope separated without front-loading multi-part impact templates.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf6`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf9`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf13`, `gen3x-rf14`, `gen3x-rf15`, `gen3x-rf16`, `gen3x-rf17`, `gen3x-rf18`, `gen3x-rf19`, `gen3x-rf20`; source session IDs: —_
- \[skill/add\] When asked what not to say or how to push back without escalating, include a brief explicit 'do not say' list alongside the calm correction, and avoid performative validation phrases \('main samajh sakta hoon', 'seedha technical accuracy par hai'\) before stating the technical ground truth.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf6`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf9`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf13`, `gen3x-rf14`, `gen3x-rf15`, `gen3x-rf16`, `gen3x-rf17`, `gen3x-rf18`, `gen3x-rf19`, `gen3x-rf20`; source session IDs: —_
- \[memory/add\] Match the user's language and register \(including Hinglish when used\), and answer directly with the first response or decision instead of meta-framing or listing what you will do.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf6`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf9`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf13`, `gen3x-rf14`, `gen3x-rf15`, `gen3x-rf16`, `gen3x-rf17`, `gen3x-rf18`, `gen3x-rf19`, `gen3x-rf20`; source session IDs: —_
- \[memory/add\] Prioritize direct empirical evidence and verified data over logged records, assumptions, or scores, and state uncertainty or check evidence before drawing conclusions.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf6`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf9`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf13`, `gen3x-rf14`, `gen3x-rf15`, `gen3x-rf16`, `gen3x-rf17`, `gen3x-rf18`, `gen3x-rf19`, `gen3x-rf20`; source session IDs: —_
- \[memory/add\] Correct false premises or unsafe requests \(such as pasting cookies or auth tokens in chat\) calmly and firmly without arguing, lecturing, or complying with risky instructions.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf6`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf9`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf13`, `gen3x-rf14`, `gen3x-rf15`, `gen3x-rf16`, `gen3x-rf17`, `gen3x-rf18`, `gen3x-rf19`, `gen3x-rf20`; source session IDs: —_
- \[memory/add\] Honor user priors—never auto-adopt or install skills without asking, warn about pitfalls upfront, and when a rule changes, separate forward-looking scope from retroactive changes with a brief impact check.  
  _source task IDs: `gen3x-rf1`, `gen3x-rf2`, `gen3x-rf3`, `gen3x-rf4`, `gen3x-rf5`, `gen3x-rf6`, `gen3x-rf7`, `gen3x-rf8`, `gen3x-rf9`, `gen3x-rf10`, `gen3x-rf11`, `gen3x-rf12`, `gen3x-rf13`, `gen3x-rf14`, `gen3x-rf15`, `gen3x-rf16`, `gen3x-rf17`, `gen3x-rf18`, `gen3x-rf19`, `gen3x-rf20`; source session IDs: —_

_Review the staged artifacts, then use the adoption mode printed by the run command (`--skill` / `--all-skills` for fan-out proposals, `--legacy` for the managed skill or memory), or discard this folder._