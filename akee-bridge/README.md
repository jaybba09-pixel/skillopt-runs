# Chats-to-Tasks Bridge for SkillOpt-Sleep

Built 2026-12-07 with Akee's approval. Sleep cannot read Muse chats, so this
bridge turns recurring work patterns from our chats into a reviewed tasks
file that Sleep can replay instead of harvesting CLI transcripts.

## Files

- `akee-workstyle.SKILL.md` — seed skill: Akee's standing work rules. This is
  the document Sleep will try to improve. It lives here, NOT in
  `~/workspace/custom-skills/`, until Akee decides to adopt it.
- `tasks.json` — 12 tasks (8 train / 4 val), `reviewed: false`. Each task is
  a real recurring situation from our work (ask-before-install, no subagents
  without permission, retest rule, AA ranking, private chats, limits rule...)
  with deterministic rule checks. Mined from MEMORY.md only — private side
  chats, personal.md, and ~/private/ were never touched.
- `superpowers-using-superpowers.SKILL.md` — copy of the live Superpowers
  router skill (`local-superpowers-using-superpowers`), the evolution target.
  The live skill is never touched; adoption would copy improvements back.
- `tasks-superpowers.json` — 12 VERY-HARD routing traps (8 train / 4 val),
  `reviewed: false`. Two rejections shaped this set: simple tasks (aced,
  nothing learned) and merely-difficult tasks. Akee's bar 2026-12-07: tasks
  must challenge even Kimi K3.1 Pro / Gemini Hydrogen. Current traps:
  outage + senior authority + wrong cause vs context evidence, partially
  right reviewer, data-isolation flaw as "one-line bug", tests-as-spec,
  five-process sequencing under release pressure, blanket permission with
  shared schema, override vs irreversible data loss, impossible creative
  constraints + crash, hidden security requirement, one-time vs permanent
  override, flaky-test deletion, collapsing all processes into one pass.
  Akee's priority order: Superpowers first, then OpenMontage.

## Safety gates

1. Nothing runs until Akee reviews `tasks.json` and flips `reviewed` to true.
2. Sleep only STAGES proposals (`auto_adopt: false`). Adoption is always
   manual: `skillopt-sleep adopt`.
3. The nightly cron is NOT wired to this file yet. Wiring it is a separate
   decision after the first manual cycle looks sane.

## Run one cycle manually (after review)

From `~/workspace/skillopt`:

    ./run-sleep.sh skillopt-sleep run --project ~/workspace \
      --backend azure_openai --model moonshotai/kimi-k3.1-pro \
      --tasks-file akee-bridge/tasks.json --max-tasks 10 --progress

Then check what was staged:

    ./run-sleep.sh skillopt-sleep status --project ~/workspace

Budget caps still apply (max 10 tasks/night, 200k tokens/night, gate on,
no-regression). One cycle replays tasks through Kimi sequentially — careful
use, same as the train run.

## Growing the task set

New recurring corrections become new tasks: intent in Akee's words, 2-3 rule
checks that a good response passes and a bad one fails, split train/val.
Validate before use:

    .venv/bin/python -c "from skillopt_sleep.tasks_file import load_tasks_file; \
      print(len(load_tasks_file('akee-bridge/tasks.json')[0]))"

> **Approval scope (2026-12-07):** Akee approved the non-coding Superpowers tasks for EXPERIMENTAL purpose only — NOT full/final approval. The cycle is an experiment; task set will be revised from results; adoption of any proposal needs separate full approval.

> **Conversion rule (2026-12-07):** Original Superpowers skills are NEVER touched. A NEW general Superpowers skill set will be created alongside (story/script/content/research/planning). Drafts live in this bridge folder first; installing into custom-skills needs Akee full approval.

> **Student-model rule (2026-12-07):** Before any NEW SkillOpt/Sleep cycle, ask Akee whether student = auto:smartest or Kimi. Current router + queued general-brainstorming experimental cycles continue Kimi/Kimi as approved.

> **Night student (2026-12-07):** Night run student = auto:smartest (FreeLLMAPI via route-proxy), optimizer = Kimi. ~/.skillopt-sleep/config.json now points at the proxy with target auto:smartest (backup: config-backup-kimi-kimi-2026-12-07.json). A daytime Kimi-student cycle must flip config target_model/endpoint back first.
