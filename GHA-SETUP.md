# SkillOpt on GitHub Actions — setup, dispatch, recovery, key rotation

Private repo, free tier: **2,000 Linux minutes/month**, no card needed.
One skill per dispatch. Workflow: `.github/workflows/skillopt.yml`
("SkillOpt run"). Daytime runs go here; night scheduled runs stay on the
Muse VM. Never run the same skill in both places at once.

Optimizer (teacher) is fixed in the workflow config:
`moonshotai/kimi-k3.1-pro`. Student (target) defaults to
`thinkingmachines/inkling-2-small` via the `target_model` input.
Nothing is auto-adopted (`auto_adopt: false`): staged edits land in the
run artifact and are applied only on the user's approval.

## Dispatch how-to

UI: Actions tab -> "SkillOpt run" -> Run workflow -> pick branch `main`,
fill inputs, Run.

CLI (from a machine with `gh` authed as the repo owner):

```bash
gh workflow run skillopt.yml --ref main \
  -f tasks_file=akee-bridge/tasks-general-executing-plans-hard5.json \
  -f run_name=ep5 \
  -f max_tokens=1000000
```

Probe only (no SkillOpt run; starts the proxy and tests Kimi + student
with tiny calls, ~1 minute):

```bash
gh workflow run skillopt.yml --ref main -f probe_only=true \
  -f tasks_file=akee-bridge/tasks-general-executing-plans-hard5.json \
  -f run_name=probe1
```

Then read the log lines `KIMI_HTTP=` and `STUDENT_HTTP=` in the
"Probe keys" step. Both must be `200`. On current `main` a non-200 does
not fail the job by itself — always check the printed codes.

## Workflow inputs

| Input | Required | Default | Meaning |
|---|---|---|---|
| `tasks_file` | yes | `akee-bridge/tasks-general-executing-plans-hard5.json` | Tasks JSON path in repo |
| `run_name` | yes | `run1` | Short name for logs/artifact (`staging-<run_name>`) |
| `max_tokens` | no | `1000000` | Token budget for the run (10 lakh default) |
| `probe_only` | no | `false` | Probe keys/routes only, no SkillOpt run |
| `cold_cache` | no | `false` | `true` = skip answer-cache restore, measure every task live |
| `target_model` | no | `thinkingmachines/inkling-2-small` | Student model id |

Model routing in `akee-bridge/route-proxy.py`: `meta/*` -> OpenRouter,
`auto:*` -> FreeLLMAPI, everything else -> NVIDIA. Kimi and Inkling both
take the NVIDIA path (the proxy log labels Inkling calls
`nvidia-optimizer` — cosmetic; the `model=` field in each log line is
the true model, use it when counting which student actually ran).

Each run: checkout -> Python 3.11 -> restore answer-cache -> install ->
write `~/.skillopt-sleep/config.json` (gate on, no-regression gate with
`SKILLOPT_GATE_REGRESSION_GAIN=0.10`, workers=1) -> start route-proxy on
`127.0.0.1:18910` -> `skillopt_sleep run` (timeout 350 min) -> collect
staging report -> write run summary on the Actions run page ->
upload artifact `staging-<run_name>` (report.json, report.md,
proposed_SKILL.md, manifest, evidence, queue log, proxy log).

## Secrets (Settings -> Secrets -> Actions)

Values are never printed; the proxy reads them env-only.

- `NVIDIA_KEYS` — comma-separated real NVIDIA keys, **one line**.
- `OPENROUTER_KEYS` — comma-separated real OpenRouter keys, one line.
- `OPENCODE_KEY` — single key (only used if an OpenCode route revives).

Status at 2026-12-16: `NVIDIA_KEYS` holds 2 real keys (verified live),
`OPENROUTER_KEYS` holds 1 real key, `OPENCODE_KEY` still holds a vault
surrogate from 2026-12-14 (unused while the student is Inkling via
NVIDIA; replace it only if the OpenCode route is ever revived).

**Real keys only from the provider's own dashboard.** Never paste the
secure vault's masked/bullet display: surrogates (`hsurr:*`) resolve
only on the Muse VM and return 401 from GitHub's runners.

### Exact key-rotation steps (for the user)

1. Open the provider dashboard (NVIDIA / OpenRouter / OpenCode) and copy
   the **full real key value** — not a masked display.
2. GitHub repo -> Settings -> Secrets and variables -> Actions ->
   `NVIDIA_KEYS` -> Edit (or "Add secret" if missing).
3. New value: all keys comma-separated on **ONE single line**, no
   spaces, no newlines. Example shape: `key1,key2,key3`.
   **A newline inside the secret breaks the Authorization header and
   Kimi returns 502 "Invalid header value".** One line is the whole fix.
4. Save, then dispatch a `probe_only=true` run on `main` and confirm
   `KIMI_HTTP=200` and `STUDENT_HTTP=200` in the log.
5. `OPENCODE_KEY`: same idea, single value, only when reviving OpenCode.
   `OPENROUTER_KEYS`: comma-separated one line, same rule as NVIDIA.

## Failover behavior

The proxy round-robins across the keys in each secret and fails over to
the next key when a call errors. Keys give failover, not extra
capacity: the NVIDIA 503 queue is shared across keys (observed
2026-12-16: main probe got Kimi 503 on key 0 then 200 on key 1; two
minutes later both keys returned 503 while Inkling stayed 200 — Kimi
congestion flips minute to minute, it is not a key problem).

Pending on branch `block1-harden` (not merged until a branch
`probe_only` dispatch shows `KIMI_HTTP=200` + `STUDENT_HTTP=200`):
same-model-only failover on 429/502/503 for the OpenRouter path,
removal of the old cross-model Ember substitution (which measured a
different student than requested and poisoned the answer cache),
probe step exits 1 with `PROBE_FAIL` on any non-200, and action majors
upgraded to Node-24-native versions (checkout@v7, setup-python@v7,
cache@v6, upload-artifact@v7).

Change rule: workflow/proxy changes are branch-tested with a
`probe_only` dispatch on that branch first; merge to `main` only after
probe PASS. A merge affects only the NEXT dispatch, never a run
already in progress.

## User rules encoded in runs

- Never auto-adopt edits. Staged edits apply only on approval
  (bridge-only), originals untouched.
- Never switch the student silently. Ask before any new cycle with a
  different student; never below the GLM 5.3 Flash floor (AA 28).
- Budget fixed at dispatch (default 10 lakh tokens). Never raise
  mid-run: stop, edit, resume from cache. Near exhaustion at most
  +10% unasked, disclosed in the final report, never more.
- One place only per run (daytime GitHub Actions, night VM), and
  sequential within a queue.
- All full results together at the very end; exception: a skill that
  fails twice gets skipped with an immediate detailed update, and the
  queue continues with the next skill.
- Kimi 502/503 in the queue script: wait 10 minutes, retry once.
  Probes: retry once after 60s before calling a route down. A past
  402/429/503 is a dated snapshot, never a permanent verdict.

## Recovery

- **Queue resume:** `queue-gha-11.sh` + state file
  `queue-gha-11-state.json` on the VM. Relaunching after a VM restart
  re-attaches to the in-flight GitHub run instead of dispatching a
  duplicate, and skips skills already recorded in state.
  **Never edit the queue script while it is running** (bash reads it
  incrementally). Watchdog cron `skillopt-gha-queue11-watchdog`
  (every 10 min) checks liveness and owns rule-2 skip updates.
  Before the final report, cross-check the state file against
  `gh run view <id>` conclusions — a relaunched script can mislabel a
  skill while its GitHub run is still in progress.
- **Answer cache:** `actions/cache` holds `akee-bridge/answer-cache.jsonl`
  keyed by tasks file + student slug + run id, with prefix restore-keys.
  The student slug in the key means a cache written by one student is
  never replayed as another student's result. `cold_cache=true` skips
  restore for a fully live measurement. On the VM runner the cache is
  cleared only on exit 0, so a killed run resumes instead of restarting.
- **6-hour cap:** workflow `timeout-minutes: 350`. Re-dispatch the same
  tasks file + student to resume from cache.
- **Lost-looking runs:** check the artifact first
  (`staging-<run_name>`), then the run-page summary, then the
  `queue-<run_name>.log` / `route-proxy.log` inside the artifact.
  "Never trust a SkillOpt score until the proxy log shows real 200s."
- **Minutes budget:** private-repo free tier is 2,000 Linux
  minutes/month and every workflow counts (SkillOpt, CI, dependabot).
  Estimate from run durations:
  `gh api repos/<owner>/<repo>/actions/runs` -> sum
  `updated_at - created_at` per run (in-progress runs: elapsed so far).
  Snapshot 2026-12-16 ~15:00 IST: ~476 min used in December
  (358 completed + AR6 in progress), remaining-queue projection
  ~1290-1920 min total — under cap if retries stay rare; probes cost
  ~1 min each. Recompute before launching large queues.
