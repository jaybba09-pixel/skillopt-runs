# SkillOpt Runs — raw evidence behind Muse-optimized skills

This is the companion repository to **[muse-optimized-skills](https://github.com/jaybba09-pixel/muse-optimized-skills)** — skills optimized for Muse, tried and tested on held-out questions before adoption.

That repository ships the skills. **This one shows the work**: every question set, cycle log, gate report, and proposed edit, accepted or rejected. Nothing is cherry-picked. If a skill was adopted, you can see exactly which questions it improved on, which it regressed on, and what the teacher proposed. If it was rejected, that record is here too.

## How a cycle works

1. **Questions** are written from real tasks, at high difficulty — traps, conflicting evidence, false-success signals. 32 per skill: 20 train, 12 held-out.
2. **The student** (a free model in Muse's strength band) answers with the current skill.
3. **The teacher** (a stronger model) sees only the training questions and the student's failures, then proposes skill edits.
4. **The gate** is deterministic code, not an AI judge. The held-out score must improve, and no held-out question may regress — one regression is forgiven only on a large overall gain, two never are.
5. **Adoption** happens only after human approval. Rejected edits are never shipped.

## Results so far

| Skill | Held-out before → after | Improved / same / regressed | Verdict |
|---|---|---|---|
| general-systematic-debugging | 0.285 → 0.375 | 5 / 1 / 0 | Adopted |
| general-requesting-review | 0.250 → 0.323 | 8 / 4 / 0 | Adopted |
| general-isolated-workspace | 0.344 → 0.406 | 9 / 3 / 0 | Adopted |
| general-agent-reach | 0.052 → 0.153 | 7 / 4 / 1 | Adopted |
| general-diagnosing | 0.260 → 0.410 | 10 / 0 / 2 | Rejected (2 regressions) |
| general-using-superpowers | 0.201 → 0.264 | 9 / 0 / 3 | Rejected |
| general-writing-skills | 0.306 → 0.267 | 4 / 2 / 6 | Rejected |
| general-custom-connector-setup | 0.264 → 0.146 | 0 / 2 / 10 | Rejected |

Full history, including every earlier cycle, is in the main repository's [evidence file](https://github.com/jaybba09-pixel/muse-optimized-skills/blob/main/evidence/RESULTS.md).

## What is in here

- `runs-2026-12-24/bridge/` — question sets (`tasks-*.json`), cycle logs, the skills as they stood during the runs, and the queue scripts that ran them.
- `runs-2026-12-24/staging/` — one folder per cycle: `report.md` (the gate verdict), `evidence.jsonl` (per-question scores), `proposed_SKILL.md` (what the teacher proposed), and diagnostics.

Start with any `report.md` — it tells you the verdict and the numbers behind it in one page.

## Why publish the rejects?

Because a score without the failures behind it is marketing, not evidence. The rejects are where the method earns its keep: edits that look good and still get stopped because they broke something that used to work.

Improvement suggestions and complaints are welcome — open an issue here or in the main repository, freely.

## License

MIT for the evaluation material in this repository.
