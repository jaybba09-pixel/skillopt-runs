# SkillOpt runs on GitHub Actions (private)

Free tier: 2,000 Linux minutes/month, no card needed. One skill per dispatch.
Run: Actions tab -> "SkillOpt run" -> Run workflow -> tasks_file + run_name.

Secrets (repo Settings -> Secrets -> Actions), values never printed:
- NVIDIA_KEYS (comma-separated, 3 keys)
- OPENROUTER_KEYS (comma-separated, 4 keys)
- OPENCODE_KEY

Current queue runs on the Muse VM; this repo is for the next cycle (post-2026-12-15).
