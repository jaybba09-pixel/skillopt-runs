---
name: open-montage
description: Agentic video-production system — turn a plain-English brief into a finished video (research, script, scene plan, assets, narration, music, edit, render) using OpenMontage's 12 pipelines and 100+ tools. Use when the user asks for a video built with Open Montage, a documentary montage from real archive footage, batch short-form clips, or any pipeline in the OpenMontage library. Not a one-click app and has no GUI — it is a playbook of YAML pipelines + Markdown skills driven by a coding assistant.
---

# Open Montage

The library lives at `~/workspace/open-montage` (github.com/calesthio/OpenMontage, AGPL-3.0, HEAD `fecb9a1` as of 2026-11-10).

1. **Read the onboarding guide first:** `~/workspace/open-montage/AGENT_GUIDE.md`, plus `AGENTS.md` and `PROJECT_CONTEXT.md` in the repo root.
2. **Pipelines** (12) live in `~/workspace/open-montage/skills/pipelines/` — documentary-montage, cinematic, explainer, clip-factory, talking-head, animation, avatar-spokesperson, character-animation, hybrid, localization-dub, podcast-repurpose, screen-demo. Pipeline definitions are in `~/workspace/open-montage/pipeline_defs/`.
3. **Conventions:** `~/workspace/open-montage/skills/INDEX.md` (3-layer knowledge architecture), core skill notes in `skills/core/` (ffmpeg, remotion, hyperframes, whisperx, subtitle-sync, color-grading).
4. **Setup:** run `make setup` in the repo root first if it has not been run (Python deps, Remotion composer, Piper offline TTS, HyperFrames cache-warm). Check `~/workspace/open-montage/config.yaml` for the active provider/budget config.
5. **Costs:** the free path is Piper offline TTS + free stock/archival footage + Remotion/FFmpeg rendering. Cinematic results via Veo/Kling/FLUX need paid provider keys — never enter keys without the user explicitly providing them through the secure flow, and respect the default $10 budget cap in the config.

Deliver the finished video in the project folder the user names, and tell them where it is.

## Akee ke faisle (2026-12-10)
- Notebook: guide padho, budget niyam, aur pipeline chunne ka poora naksha (12 pipelines kab kaunsi).
- Free path default: Piper TTS + free footage + Remotion. Paid sirf Gemini Omni 1.2 Flash, sirf Akee ke kehne par; quality ke liye hamesha khud sujhav do, kharch bina haan ke kabhi nahi.
- Budget: har video se pehle Akee se poochho, cap khud tay mat karo.
- Sabse kaam ki pipeline: cinematic first & third person story film.
- Video standard adaptive hai, video ke hisaab se; koi fixed standard notebook me mat bandho.
- OpenMontage + Google Flow tab use ho jab first ya third person cinematic story film banani ho.
