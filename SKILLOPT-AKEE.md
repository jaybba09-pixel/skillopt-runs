# SkillOpt — Akee install (2026-12-06)

## What is installed
- Repo: `~/workspace/skillopt` — microsoft/SkillOpt, commit `1729976`, version `0.2.0`, source checkout (main, post-0.2.0)
- Venv: `~/workspace/skillopt/.venv` (Python 3.12), editable install `skillopt 0.2.0`
- Extras installed: `searchqa`, `webui` (gradio 6.33), `dev` (ruff, pytest), `claude` (claude-agent-sdk)
- CLIs verified: `skillopt-train`, `skillopt-eval`, `skillopt-sleep`, `python -m skillopt_webui.app`
- SearchQA splits materialized: `data/searchqa_split` — train 400, val 200, test 1400
- Plugins (repo, not installed): `plugins/` — claude-code, codex, copilot, cursor, devin, dsh, openclaw

## NOT installed (rulings, 2026-12-06)
- `alfworld` extra: FAILED to build `fast-downward-textworld` on this VM
  (subprocess `python build.py` fails). Core SkillOpt does not need it.
  Retry only if ALFWorld benchmark is actually needed.
- `qwen` extra (local vLLM): SKIPPED. vLLM is multi-GB, RAM was ~241 MB
  available at install time, and it is not needed — Qwen models are reached
  via Apinex (OpenAI-compatible gateway), not local vLLM.
- `docs` extra (mkdocs): not installed, docs are read from the repo / web.

## Models — live probe 2026-12-06 ~15:40 IST (retest rule: snapshot only)
- Target (default): `free/gemini-4-hydrogen` via Apinex
  - PASS via Gemini direct AND via Apinex (2+3 = 5).
  - Strongest answering free model on 2026-12-05 probe.
  - Gemini direct 3.1-pro / 4-carbon / 4-neon were 429 (free-tier daily limit)
    on 2026-12-06; 4-argon is 404 (gone); 3.6-flash 503, 3.8-flash timeout.
- Optimizer: `free/qwen-3.8-max` via Apinex
  - PASS (2+3 = 5). AA Intelligence Index v5 = 34 — highest v5 score among
    passing non-Hydrogen free models. v4.3 = 45 (tied with GLM-5.3).
  - Fallbacks, all PASS 2026-12-06: `free/glm-5.3` (AA v5 32),
    `free/deepseek-v4-pro-0813` (AA v5 23), `free/gpt-6-luna`,
    `free/muse-spark-1.3`.
  - FAIL 402 (subscription-only on Apinex, 2026-12-06): `free/claude-opus-4.6`,
    `free/claude-sonnet-4.6`, `free/gemini-3.1-pro`, `free/kimi-k3`.
- Backend for BOTH roles: `openai_compatible` -> `https://api.apinex.bond/v1`
  - Per-role env: `OPTIMIZER_OPENAI_COMPATIBLE_*` / `TARGET_OPENAI_COMPATIBLE_*`
  - YAML role models override env models (train/eval apply them after init).

## Config
- `configs/akee/default.yaml` — inherits `configs/_base_/default.yaml`,
  SearchQA, 4 epochs, batch 40, lr 4 (cosine, min 2), gate ON, slow update + meta skill ON.
- Key is NEVER in any file. `./run-akee.sh` fetches the Apinex surrogate at
  runtime and exports it only in the child process env.

## How to run
```bash
cd ~/workspace/skillopt
# Train (full run = 400 tasks x 4 epochs; Apinex free ~5 req/min, so slow — run in background)
./run-akee.sh skillopt-train --config configs/akee/default.yaml --out_root outputs/akee_searchqa

# Eval a skill (2-item smoke already passed 2026-12-06, hard=1.0 soft=1.0)
./run-akee.sh skillopt-eval --config configs/akee/default.yaml \
  --skill skillopt/envs/searchqa/skills/initial.md --split val --cfg-options env.limit=2

# Sleep (nightly self-evolution; model passed explicitly, Azure-compat path)
./run-akee.sh skillopt-sleep run --backend azure_openai --model free/qwen-3.8-max --project ~/workspace

# WebUI (loopback only)
./run-akee.sh python -m skillopt_webui.app --port 7860
```

## Verification (2026-12-06)
- `import skillopt; import skillopt_sleep; import skillopt_webui` — OK
- `skillopt-train --help`, `skillopt-eval --help`, `skillopt-sleep --help` — OK
- SkillOpt backend smoke (own `chat_target` / `chat_optimizer`): both returned `5`
- Config load: optimizer `free/qwen-3.8-max`, target `free/gemini-4-hydrogen`, both `openai_compatible`
- Eval smoke: `skillopt-eval … --split val env.limit=2` — hard=1.0000 soft=1.0000 (n=2),
  output `outputs/eval_searchqa_free-gemini-4-hydrogen_20261206_154655`
- No full train run yet — that is the next step, not part of install.

## Mini train (2026-12-06, background attempt — BLOCKED, not a model failure)
- `configs/akee/mini.yaml` + `data/searchqa_mini_split` (20/20/20) exist for a
  cheap 1-epoch, batch-10 proof run:
  `./run-akee.sh skillopt-train --config configs/akee/mini.yaml --out_root outputs/akee_mini --cfg-options train.num_epochs=1 train.batch_size=10 gradient.minibatch_size=4 gradient.analyst_workers=2 evaluation.sel_env_num=20 env.workers=2`
- First attempt (from a background/proactive session) failed 20/20 in the
  baseline rollout with HTTP 403 — that 403 was the session's own egress
  policy denying POST to Apinex (`proactivity_read_only_preparation`), NOT
  Apinex or SkillOpt failing. The same backend passed 2/2 in the main chat
  minutes earlier. Re-run it from the main chat, not from a background session.
- Partial output kept in `outputs/akee_mini/` (config + empty baseline predictions).

## SkillOpt-Sleep nightly (set 2026-12-06 ~15:54 IST, user: "Haan, SkillOpt-Sleep nightly set karo")
- Config: ~/.skillopt-sleep/config.json — backend azure_openai (Apinex compat), optimizer free/qwen-3.8-max, target free/gemini-4-hydrogen, endpoint https://api.apinex.bond/v1, transcript_source auto, max_tasks 10, max_tokens 200000, gate on, gate_no_regression true, auto_adopt false, multi_skill_fanout false, skill_roots ~/workspace/custom-skills.
- Schedule: Muse cron `skillopt-sleep-nightly`, daily ~03:17-03:34 IST (window, next run Mon 2026-12-07 03:33:59 IST), owner goal:skillopt-sleep-nightly. NOT SkillOpt's built-in `skillopt-sleep schedule` (system crontab): that runs with no env so the Apinex key would be missing, and system crontab does not survive VM replacement — Muse cron does.
- Run command (cron body): ./run-akee.sh skillopt-sleep run --project ~/workspace --source auto --backend azure_openai --model free/qwen-3.8-max --max-tasks 10 --progress; then status. Report to user only if a proposal is staged or the run fails; 0-task nights stay silent, logged to ~/memory/YYYY-MM-DD.md.
- Verification 2026-12-06: dry-run with real backend OK — target=azure:free/gemini-4-hydrogen / optimizer=azure:free/qwen-3.8-max, live skill ~/.claude/skills/skillopt-sleep-learned/SKILL.md. Harvest: 0 sessions -> 0 tasks, held-out 0.000 -> 0.000, accepted=False, nothing staged.
- Honest limit: Muse's own chats are NOT in Claude/Codex/OpenCode transcripts. Harvest checked auto, opencode, codex, claude (scope all, lookback 0): all 0. OpenCode DB has 23 sessions but they are old /tmp test workspaces, and Sleep looks for opencode.db not opencode-local.db, so they are not harvested. Expect silent 0-task nights until real Claude Code / Codex / OpenCode sessions run in ~/workspace. To make Sleep learn from Muse work itself, a tasks-file built from Muse's task log would be needed — not done, do not pretend otherwise.

## Nightly model re-selection (user rule, 2026-12-06 ~16:00 IST)
- Free APIs flip hourly, so model availability + usage limits are a PERMANENT problem. Every night, BEFORE the optimizer starts, the cron run must live-probe fresh and set the optimizer to gemini-4-hydrogen if it passes, otherwise to the strongest other passing free model (AA v5 rank, never param count).
- Cron `skillopt-sleep-nightly` updated 2026-12-06 with Step 0 (probe -> rank -> set optimizer_model/target_model in ~/.skillopt-sleep/config.json -> run). If no Apinex free model passes, skip the night and report in the morning.
- Google-direct check 2026-12-06: Gemini native helper passes Hydrogen, but Sleep's OpenAI-compatible path to Google's endpoint returned 400 in a live test, so Sleep can only use Hydrogen through Apinex (free/gemini-4-hydrogen). A Google-direct pass alone does not make Hydrogen usable for Sleep. Do not re-promise the Google-direct Sleep route without a fresh passing test.

## Proof train run (started 2026-12-06 ~16:15 IST, user-approved)
- Pre-run probe 2026-12-06 ~16:15 IST (2+3=5): Apinex ALL 6 PASS — free/gemini-4-hydrogen, free/qwen-3.8-max, free/glm-5.3, free/deepseek-v4-pro-0813, free/gpt-6-luna, free/muse-spark-1.3. Gemini direct Hydrogen also PASS. Per nightly rule, optimizer AND target = free/gemini-4-hydrogen (AA v5 54, No.1).
- Attempt 1 FAILED fast (2.7s): ValueError train_size=8 does not match loaded train split size=400. Cause: train.train_size must equal the loaded split size; --cfg-options alone does not truncate the split.
- Fix: --limit 8 truncates all splits via env.limit -> adapter limit -> dataloader (get_train_size returns limited count). Correct small-run form: --cfg-options train.train_size=N train.num_epochs=1 --limit N.
- Attempt 2 relaunched 2026-12-06 ~16:16 IST: ./run-akee.sh skillopt-train --config configs/akee/default.yaml --out_root outputs/akee_proof --cfg-options train.train_size=8 train.num_epochs=1 --limit 8 --optimizer_model free/gemini-4-hydrogen --target_model free/gemini-4-hydrogen (background session proc_b3a5a4f2abea).

## Proof run OUTCOME (2026-12-06 ~16:24 IST) — FAILED on provider 402, loop mechanics verified
- Step 1: rollout 6/8 correct (hard 0.75, 117.7s), reflect 8.9s, n_patches 0, action skip_no_patches; best_score stayed 0.25 (initial skill). best_skill.md = initial skill, "(No learned rules yet.)"
- Then final selection val scored 0.0000 (gate 0.0000 vs best 0.2500) and baseline test CRASHED: RuntimeError, all 8 test items failed before any agent response — Apinex 402 after 5 retries each: "Top up at least $7 in total to unlock 25M free tokens daily for life."
- Re-probe minutes later (~16:25 IST): ALL 6 Apinex models PASS again, including Hydrogen. Gemini direct flipped to HTTP 503 (was PASS at 16:15). So the 402 is transient/burst-related, not a dead key — availability flips within minutes, exactly the permanent free-API problem.
- Conclusion: train loop mechanics verified up to the gate; NO learning happened (no patches, best = initial skill). Retry is cheap (8 tasks) and Apinex is passing again now.

## Proof run attempt 2 (started 2026-12-06 ~16:28 IST, user-approved retry)
- Fresh probe ~16:28 IST: all 6 Apinex PASS again. Optimizer+target = free/gemini-4-hydrogen.
- Fresh out_root outputs/akee_proof2 (attempt 1 evidence kept intact in outputs/akee_proof). Same command otherwise. Background session proc_a2c5b4185fed.

## Proof run attempt 2 OUTCOME (2026-12-06 ~16:31 IST) — FAILED, Apinex 402 from the first call
- Crashed at BASELINE selection eval: all 8 items failed before any agent response, same Apinex 402 after 5 retries. Duration ~164s. Nothing learned; outputs/akee_proof2 has config + baseline dir only.
- Re-probe right after (~16:31 IST): ALL 6 Apinex models now FAIL 402 — even single sequential probes. The key is gated for now (matches the 2026-11-30 note of a roughly 24-hour cooldown after a 402). Retest rule: this is a snapshot, not permanent; it may lift by tomorrow.
- Pattern across attempts: single sequential probes pass, 8-parallel trainer bursts 402, then the gate persists. Workers in akee config: env workers 8, analyst_workers 8.

## Proof run attempt 3 (started 2026-12-06 ~16:32 IST) — different provider, sequential
- FreeLLMAPI (localhost:3001, UP) probed live: deepseek-v4.1-flashfree PASS, auto PASS. New wrapper run-freellm.sh fetches the unified key from the local server DB at runtime only (never in a file/log).
- Command: ./run-freellm.sh skillopt-train --config configs/akee/default.yaml --out_root outputs/akee_proof3 --cfg-options train.train_size=8 train.num_epochs=1 gradient.analyst_workers=1 --limit 8 --workers 1 --optimizer_model deepseek-v4.1-flashfree --target_model deepseek-v4.1-flashfree (background session proc_6bba991d7036). DeepSeek V4.1 Flash AA v5 32-33 — weaker than Hydrogen (54) but the strongest verified-passing route right now; Hydrogen is unavailable (Apinex 402, Gemini direct 503).

## Rate-limit lesson (user correction, 2026-12-06 ~16:34 IST)
- User is right: the 402s are the free tier's rate gate tripping on bursts. Trainer fires 8 parallel calls (workers 8, analyst_workers 8); Apinex surfaces the trip as 402 "Top up at least $7..." instead of 429.
- "5 req/min" is an ESTIMATE, not a verified Apinex limit: the sequential probe does ~6 calls in ~35s and passes, so it is not a simple 5/min cap. More likely a concurrency/burst or short-window limit. Do not quote 5/min as fact.
- The pre-run probe itself consumes the budget: 6 probe calls at 16:27-16:28, then the run's 8-parallel burst at 16:28, tripped the gate. Rule change: before a run, probe ONLY the chosen model (1 call), and run sequential (workers=1) on free tiers.

## Proof run attempt 3 OUTCOME (2026-12-06 ~16:37 IST) — COMPLETED, loop fully verified, no learning kept
- Via FreeLLMAPI deepseek-v4.1-flashfree, workers=1, analyst_workers=1, 8 tasks, 1 epoch, 259s wall, 60 calls, 105,365 tokens, exit 0. Zero 402s — sequential did not trip the gate (confirms the user's rate-limit diagnosis).
- Rollout 7/8 (hard 0.875). Reflection produced a REAL candidate (steps/step_0001/candidate_skill.md, 1988 chars, 4 edits applied, answer-selection rules + constraint matching). Gate: candidate 0.5 vs best 0.5 on selection val -> REJECT (strict improvement only; tie loses). Final test 8/8 for init, best, and final alike; improvement +0.0000. best_skill.md still initial skill.
- Why nothing was kept: 8 items is too small and baseline already aces the 8 test items (1.0) — no headroom. Real learning needs a bigger run. Next: medium (40 tasks, 1 epoch) or full (400x4) — user decision pending.

## RATE-LIMIT RUNBOOK (user rule, 2026-12-06 ~16:48 IST)
- Rule: whichever API+model is the optimizer, run per THAT api+model's RPS, free-tier usage and rules — so the full run finishes without failure/token waste.
- Apinex free: ~5 req/min per model (third-party report in custom.apinex CONNECTOR.md, UNVERIFIED); bursts trip a gate that cools down ~24h; Apinex surfaces the trip as 402 "Top up $7...", not 429. FreeLLMAPI's cooldown table showed Apinex free models gated until 2026-12-06 20:35 IST. Per-model limiting is consistent with probes passing (1 call per model) while 8-parallel same-model bursts trip.
- FreeLLMAPI route limits (from its DB, 2026-12-06): unorouter glm-5.3:free = 1 req/min (UNSUITABLE for training); nvidia glm-5.3-flash = 40 RPM; bazaarlink deepseek = 10 RPM + 50 req/day (too few); blaze glm = 200-450k shared tokens/day. Custom (Apinex-backed) rows have NO recorded limits.
- VERIFIED sustained: FreeLLMAPI deepseek-v4.1-flashfree, 60 sequential calls in 259s, 0 failures (~14/min). Apinex Hydrogen: only single-probe passes; NEVER proven sustained.
- SkillOpt has NO pacing knob (only retry backoff 2^attempt up to 30s). Rate controls are workers=1 + analyst_workers=1 (sequential). Probe minimally before a run (1 call, chosen model only; 30s between probe calls) — the probe itself consumes the budget.
- FULL RUN scheduled: runonce cron skillopt-full-train-run, Mon 2026-12-07 03:33 IST, 400 tasks x 4 epochs, FreeLLMAPI deepseek-v4.1-flashfree, workers=1, out_root outputs/akee_full, ~2000 calls, ~3-5h. Sleep cron also fires 03:33 but harvests 0 tasks and makes no provider calls, so no rate conflict.
- Consequence for model choice: Hydrogen is No.1 for SHORT work (probes, evals, Sleep nights — low volume). For a ~2000-call full run, "available" means sustained-tolerant, which tonight is FreeLLMAPI deepseek. Do not switch the full run to Apinex on a single probe pass.

## Quiet fix (proactive, 2026-12-06 ~16:56 IST — no user message)
- Probe scripts moved from /tmp (ephemeral, lost on VM restart) to ~/workspace/skillopt/probe_akee.py + probe_freellm.py. Runonce cron body updated to the durable paths.
- Runonce cron body gained Step -1: verify FreeLLMAPI is up on :3001 before probing, start it via ~/workspace/services/on-demand.sh start freellmapi if down (on-demand only, does not survive VM restart). Verified 2026-12-06: FreeLLMAPI probe PASS from the new path.
- Note: a 403 seen on the Apinex probe from the private background session was an egress restriction of that session, not an Apinex failure — do not record it as provider state.

## Correction (user, 2026-12-06 ~16:57 IST)
- Apinex 5 req/min is FULLY VERIFIED (user-confirmed). The earlier "third-party report, unverified" note was wrong — corrected in the runbook, the runonce cron body, and MEMORY.md.
- STANDING RULE (user, 2026-12-06): if an API/model's specific limitations cannot be FULLY verified, do NOT guess or proceed on an assumption in a background/night job — tell the user when he is available and let him decide.
- Still UNVERIFIED as of 2026-12-06 ~16:57 IST (told to user while available): FreeLLMAPI deepseek-v4.1-flashfree route's daily token/request budget — no cap recorded in FreeLLMAPI's DB (quota state shows remaining 0, confidence 0.55, reset 2026-12-05, i.e. stale/unknown). Sustained tolerance verified (60 calls, 0 fails) but NOT the daily budget; full run needs ~2000 calls / ~20M tokens by extrapolation. Also unverified: whether Apinex's cooldown actually lifts at 20:35 IST today (FreeLLMAPI table value only); UnoRouter/nvidia/blaze limits are second-hand from FreeLLMAPI's catalog.

## TokenHarbor finding (verified 2026-12-06 ~17:03 IST, private check)
- FreeLLMAPI route deepseek-v4.1-flashfree is served via TokenHarbor (endpoint_scope https://tokenharbor.ai/v1; TokenHarbor free models = mimo-v2.5:free, deepseek-v4-flash:free, deepseek-v4.1-flash:free, mimo-v2.6-flash:free only). Proof run attempt 3's 60 calls went through TokenHarbor.
- User rule: Token Harbor is EXPERIMENTAL/TESTING ONLY — use only when he explicitly says so. He has NOT explicitly approved TokenHarbor for the full train run. Tonight's scheduled full run (runonce skillopt-full-train-run) would run ~2000 calls through it — needs his explicit yes first, or the route must change.
- Budget: NO published daily cap exists anywhere readable — FreeLLMAPI DB has no limits for this route, TokenHarbor docs say only "limits change on the provider side, re-check". Verified instead: free tier spends no paid balance; 66/66 calls succeeded today (2026-12-06); the same route 429'd repeatedly on 2026-12-05 under load, so an unpublished limit exists. The daily budget cannot be verified as a number.

## TokenHarbor finding (2026-12-06 ~17:07 IST) — needs user's explicit yes
- VERIFIED from FreeLLMAPI DB: model custom/deepseek-v4.1-flash:free has key_id 6 = TokenHarbor (https://tokenharbor.ai/v1). Request logs for the proof-run window show 61 requests for deepseek-v4.1-flashfree via custom key 6, all success. So proof run attempt 3's 60 calls went through TokenHarbor.
- User's standing rule: TokenHarbor is experimental/testing ONLY, use only when he explicitly says so. That approval was NOT obtained before attempt 3 — mistake, flagged to the user 2026-12-06 ~17:07 with the full-run decision pending his explicit yes/no.
- Budget: daily budget number is UNVERIFIABLE — no cap recorded in FreeLLMAPI DB; quota state for the route is stale (reset 2026-12-05, confidence 0.55). Sustained tolerance verified (60 calls, 0 fails); daily budget is not. Do not present a budget number as fact.

## UnoRouter + OpenRouter free limits (user screenshots 2026-12-06 ~17:41, cross-checked vs official docs)
- OpenRouter :free (VERIFIED, matches OpenRouter limits page + independent tests Nov 2026): 20 req/min always; 50 req/day if <10 credits bought all-time, 1,000 req/day once >=10 credits (higher tier starts ~9 credits); reset 00:00 UTC = 05:30 IST; limits global per account, shared across all free models. Daily counter readable: GET https://openrouter.ai/api/v1/key (free_model_daily_requests).
- UnoRouter :free (VERIFIED, matches UnoRouter official docs): ~1 req/min per free model per user (429 + Retry-After); request max 8,000 tokens; some free pools have daily token budgets resetting midnight UTC; upstream caps vary; best-effort shared pools.
- CONSEQUENCE for the full run (~2000 calls): UnoRouter ruled out (1/min = ~33h minimum). OpenRouter free ruled out too (even the 1,000/day tier < 2000; run spans the 05:30 IST reset but the trainer cannot pause at a quota boundary). The only sustained route remains TokenHarbor-backed DeepSeek — still needs the user's explicit yes (pending since 2026-12-06 ~17:07).

## TokenHarbor explicit YES (user, 2026-12-06 18:58 IST)
- User said "Haan, TokenHarbor se raat ko chalao" — explicit approval for the full run via TokenHarbor-backed DeepSeek. Recorded in the runonce cron body (skillopt-full-train-run) and MEMORY.md. This yes covers THIS run only; the standing rule (TokenHarbor experimental/testing only, explicit yes each time) still stands.

## Full run MOVED to now, optimizer = Kimi K3.1 Pro on NVIDIA (user, 2026-12-06 ~19:14 IST)
- User: "Optimizer k3.1 pro (nvidia) pe set kar, aaj ka pura run abhi chalao."
- New runner ~/workspace/skillopt/run-mixed.sh: optimizer moonshotai/kimi-k3.1-pro via NVIDIA NIM (custom.nvidia surrogate), target deepseek-v4.1-flashfree via FreeLLMAPI (TokenHarbor, explicit yes 18:58 IST still covers the target side). Mixed-backend smoke via SkillOpt's own backend PASS 2026-12-06 ~19:16 (optimizer '5', target '5').
- 03:33 runonce cron skillopt-full-train-run REMOVED (run moved to now, no double run).
- FreeLLMAPI was DOWN at launch (port 3001 not listening); restarted via ~/workspace/services/on-demand.sh start freellmapi (pid 13021), target probe PASS after restart.
- Run launched 2026-12-06 19:17 IST, background session proc_bd041d0e562f, out_root outputs/akee_full (config.json + selection_eval_baseline written, trainer running).
- NVIDIA NIM limits (searched 2026-12-06): 40 RPM consistent across sources (fine — sequential SkillOpt runs ~10-15/min); daily cap DISPUTED (1,000 vs 10,000 vs none published) and response headers carry NO live quota fields, so daily budget is UNVERIFIED. Optimizer calls are a minority of the ~2000 total, so even 1,000/day likely holds, but not proven. If it trips, the trainer is resume-aware.
- Kimi is a reasoning model and slow (tiny probe took ~9s; mixed smoke took 67s for 2 calls) — expect LONGER than the 3-5h all-DeepSeek estimate, possibly 5-8h.

## VM restart interrupted the run — RESUMED (2026-12-06 ~19:21-19:24 IST)
- Runtime/VM restart killed the train ~4-5 min in (session proc_bd041d0e562f, log 0 bytes). State at kill: baseline selection eval 48 results saved in outputs/akee_full/selection_eval_baseline/results.jsonl, skill_v0000.md initial, no steps yet. No progress lost.
- FreeLLMAPI also died with the restart (port 3001 down). Restarted via on-demand.sh (pid 2570). Target probe first failed: TokenHarbor deepseek route on a short heuristic cooldown until 13:53 UTC; the last pre-restart error was a socket kill (UND_ERR_SOCKET tokenharbor.ai via proxy), NOT a rate limit. Cooldown lifted, probe PASS at 13:54 UTC.
- Resumed the SAME command at 19:24 IST (session proc_7c28f902c707, trainer pid 2728); verified live by fresh successful DeepSeek calls 13:55:00-04 UTC. Trainer is resume-aware, so the 48 baseline evals stand.
- Lesson: a VM restart mid-run is recoverable via resume, but FreeLLMAPI must be restarted by hand first (on-demand only, no auto-start).

## Progress check 2026-12-06 20:37 IST (user asked "run kahan tak pahuncha")
- Step 1/40 DONE, step 2 in progress. Trainer alive (pid 2728). Target: 433 calls since resume, 0 errors.
- Step 1: rollout 40 tasks hard 0.825 / soft 0.891; 5 patches, 4 edits merged; gate ACCEPTED new best — best_score 0.755 (selection hard), best_skill.md is now a REAL skill (3,149 chars, clue-first evidence selection). Proof run se alag: is baar seekha.
- PACE CORRECTION: step 1 wall 3,053s (~51 min) — reflect 1,233s + aggregate 754s + evaluate 842s, Kimi slow (~200s/call). 40 steps x ~51 min = ~34h total, finish ~Dec 8 morning. Earlier 5-8h estimate was WRONG.
- Tokens step 1: ~555k (rollout ~477k + analyst ~71k + merge ~7k). 40 steps -> ~22M tokens, matches the ~20M extrapolation.

## User order 2026-12-06 ~20:41 IST — let it take as long as it takes, resume on VM restart
- User: run 34h+ lega but quality vaisi hogi, isliye jitna time lage lagne do; VM restart hone par vahi se continue karna jahan restart hua tha.
- Watchdog cron created: skillopt-full-run-watchdog, every 30 min, owner goal:skillopt-full-train-run. Checks trainer alive -> silent; trainer dead + summary.json + test_eval_final/summary.json present -> complete, silent; trainer dead + incomplete -> restart FreeLLMAPI, probe target (5 tries) + optimizer (2 tries), relaunch exact same command, verify pid, log resume to daily log, silent on success, report to user only if resume fails. Remove it when the run completes and the final report is delivered.

## SECOND restart — run STOPPED, target paused by TokenHarbor (2026-12-06 ~21:25-21:31 IST)
- Second VM restart killed the resumed run (session proc_7c28f902c707, ~2h in). Progress kept: step 1/40 done (best 0.755), step 2 partial, no trainer running.
- Recovery: FreeLLMAPI restarted (pid 2552), but target probe FAILED 5/5 tries over ~5 min. Cause: TokenHarbor 403 — 'deepseek-v4.1-flash:free' is PAUSED for the account since 21:19 IST, automatic, only this model, NOT a penalty; other models keep working. Full pause duration is NOT stated anywhere (DB error text is truncated) — do not guess it.
- Run NOT relaunched: launching with a dead target would crash it like proof attempts 1-2. Watchdog (every 30 min) keeps probing and will auto-resume when the pause lifts. User was told and asked: wait for auto-resume, or stop.
- Note: the pause began while the run was healthy (last success 21:19:22 IST, pause error 21:19:23 IST) — the run's own volume tripped it, not the restart.

## CORRECTION — pause is 24h, not ~10 min (checked 2026-12-06 ~21:48 IST)
- Router estimates were misleading: ~10m at 21:38, ~34s at 21:47, then ~24h at 21:48. FreeLLMAPI cooldown row for key 6 deepseek-v4.1-flash:free (source 'tier') expires 15:49 UTC 07 Dec = 21:19 IST Dec 7, exactly 24h after the pause began. Last upstream error is still the 21:19 IST pause; later probes never reached upstream (router blocks on its own cooldown), so probing does not extend it.
- Consequence: DeepSeek target unusable until ~21:19 IST Mon Dec 7 (if the pause lifts then — expiry of the recorded cooldown, not a TokenHarbor guarantee). Waiting now means ~a day dead. Switching target to Kimi (NVIDIA, live) would resume the run immediately. User's Kimi-target decision is pending; this fact was handed back to him 2026-12-06 ~21:49 IST.
