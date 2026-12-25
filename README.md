# SkillOpt Runs — raw evidence behind Muse-optimized skills

This is the companion repository to **[muse-optimized-skills](https://github.com/jaybba09-pixel/muse-optimized-skills)** — skills optimized for Muse, tried and tested on held-out questions before adoption.

That repository ships the skills. **This one shows the work**: every question set, cycle log, gate report, and proposed edit, accepted or rejected. Nothing is cherry-picked. If a skill was adopted, you can see exactly which questions it improved on, which it regressed on, and what the teacher proposed. If it was rejected, that record is here too.

## How a cycle works

1. **Questions** are written from real tasks, at high difficulty — traps, conflicting evidence, false-success signals. 24 per skill in current sets: 12 train, 12 held-out (earlier sets were 32: 20 train, 12 held-out).
2. **The student** (a free model in Muse's strength band) answers with the current skill.
3. **The teacher** (a stronger model) sees only the training questions and the student's failures, then proposes skill edits.
4. **The gate** is deterministic code, not an AI judge. The held-out score must improve, and no held-out question may regress — one regression is forgiven only on a large overall gain, two never are.
5. **Adoption** happens only after human approval. Rejected edits are never shipped.

## Results so far

| Skill | Held-out before → after | Improved / same / regressed | Verdict |
|---|---|---|---|
| general-systematic-debugging | 0.285 → 0.375 | 5 / 1 / 0 | Adopted |
| general-systematic-debugging (later run) | 0.472 → 0.302 candidate | 0 / 0 / 12 | Rejected — compact-answer edit removed the checks |
| general-requesting-review | 0.250 → 0.323, then 0.312 → 0.410 | 8 / 4 / 0, then 11 / 1 / 0 | Adopted, then updated |
| general-isolated-workspace | 0.344 → 0.406 | 9 / 3 / 0 | Adopted |
| general-agent-reach | 0.052 → 0.153, then 0.212 → 0.347 selected edits on new general questions | 7 / 4 / 1, then 9 / 0 / 3 | Adopted, then updated by maintainer decision after gate reject (regressions were empty student answers) |
| general-receiving-feedback | 0.240 → 0.410, then 0.240 → 0.472 | 8 / 2 / 2, then 9 / 2 / 1 | Adopted (two fresh samples, average gain +0.201) |
| general-dispatching-parallel | 0.215 → 0.274 selected edits, then 0.344 → 0.590 selected edits on new general questions | 7 / 0 / 5, then 10 / 0 / 2 | Adopted by maintainer decision after gate reject, then updated the same way (regressions were empty student answers) |
| general-subagent-driven | 0.354 → 0.295 selected edits, then 0.326 → 0.490 bundle on new general questions | 3 / 2 / 7, then 10 / 2 / 0 | Adopted by maintainer decision after gate reject, then updated (bundle gate accept, 3 of 6 edits adopted) |
| general-criteria-first | 0.128 → 0.569 selected edits | 12 / 0 / 0 | Adopted, gate accept |
| general-executing-plans | 0.326 → 0.646 selected edits | 12 / 0 / 0 | Adopted, gate accept |
| general-diagnosing | 0.233 → 0.580 | 12 / 0 / 0 | Adopted, gate accept |
| general-brainstorming | 0.385 → 0.469 | 7 / 5 / 0 | Adopted, gate accept |
| general-verification | 0.233 → 0.375 selected edits (full bundle 0.233 → 0.229) | 10 / 2 / 0 | Adopted 2026-12-25, gate accept |
| general-finishing-work | 0.205 → 0.479 selected edits (full bundle 0.205 → 0.240) | 11 / 1 / 0 | Adopted 2026-12-25, gate accept |
| general-using-superpowers | 0.170 → 0.375 selected edits on new general questions (full bundle 0.170 → 0.205) | 10 / 1 / 1 | Adopted 2026-12-25, gate accept (the one regression was an empty student answer) |
| general-writing-skills | 0.316 → 0.597 selected edits on new general questions (full bundle 0.316 → 0.337) | 10 / 0 / 2 | Adopted 2026-12-25 by maintainer decision after gate reject (both regressions empty student answers; ~+0.063 of the gain from one empty baseline answer) |
| general-writing-plans | 0.778 → 0.674 selected edits on new general questions (full bundle 0.778 → 0.490) | 4 / 0 / 8 | Adopted 2026-12-25 by maintainer decision after gate reject (high baseline; edits did not raise the measured score; one regression and one baseline answer were empty) |
| general-custom-connector-setup | 0.264 → 0.146 candidate | 0 / 2 / 10 | Rejected |

Sixteen skills are adopted in the main repository. Selected-edit rows are ablation tests: only the named edits from a rejected full bundle were applied and measured on the same held-out questions. Full-bundle rejects, ablation results, and every cycle log are in `runs-2026-12-24/` — including the 2026-12-24 afternoon/evening cycles and the three night runs of 2026-12-25 (systematic-debugging reject, brainstorming accept, diagnosing accept).

Full history, including every earlier cycle, is in the main repository's [evidence file](https://github.com/jaybba09-pixel/muse-optimized-skills/blob/main/evidence/RESULTS.md).

## What is in here

- `runs-2026-12-24/bridge/` — question sets (`tasks-*.json`), cycle logs, the skills as they stood during the runs, and the queue scripts that ran them.
- `runs-2026-12-24/staging/` — one folder per cycle: `report.md` (the gate verdict), `evidence.jsonl` (per-question scores), `proposed_SKILL.md` (what the teacher proposed), and diagnostics.
- `runs-2026-12-25/` — same layout for 2026-12-25: five morning cycles on maintainer-task questions, three selected-edit tests (verification and finishing-work gate accept, adopted 2026-12-25; writing-skills reject on empty answers), then three cycles on new general questions written for any Muse user (dispatching-parallel, subagent-driven gate accept, agent-reach) and their selected-edit tests, and two afternoon cycles on the same general-question style (using-superpowers and writing-skills, both full bundles gate-rejected) with their selected-edit tests — using-superpowers gate accept, writing-skills gate reject on empty answers, both adopted 2026-12-25, and a writing-plans cycle on the same general-question style (high baseline 0.778, full bundle and six selected edits both gate-rejected, six edits adopted 2026-12-25 by maintainer decision).

Start with any `report.md` — it tells you the verdict and the numbers behind it in one page.

## Why publish the rejects?

Because a score without the failures behind it is marketing, not evidence. The rejects are where the method earns its keep: edits that look good and still get stopped because they broke something that used to work.

Improvement suggestions and complaints are welcome — open an issue here or in the main repository, freely.

## License

MIT for the evaluation material in this repository.
