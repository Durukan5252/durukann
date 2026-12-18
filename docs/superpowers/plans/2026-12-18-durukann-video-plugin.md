# durukann-video Plugin Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Turn the `durukann` repo into a Claude Code marketplace holding a `durukann-video` plugin whose `/make-video` skill makes YouTube Shorts and explainers through HyperFrames.

**Architecture:** Marketplace manifest at repo root lists our local plugin plus the official `hyperframes` plugin from GitHub. Our plugin is one skill (`make-video`) with a house-style reference file; all rendering rules stay in HyperFrames' own skills.

**Tech Stack:** Claude Code plugin manifests (JSON), Agent Skills (Markdown + YAML frontmatter), bash test script, `claude plugin validate`.

**Spec:** `docs/superpowers/specs/2026-12-18-durukann-video-plugin-design.md`

## Global Constraints
- Marketplace name `durukann`; plugin name `durukann-video`; skill name `make-video`.
- Short = 1080x1920, 15-60 s, captions on, hook in frame 0, Shorts safe zone. Explainer = 1920x1080, 60-180 s, one worked example.
- Output under `videos/<slug>/` in the user's current project.
- Never copy HyperFrames skill text; defer to `/hyperframes:hyperframes`.
- No real creator's name, face, voice or branding in style or examples.
- License: MIT (Claude's call; user can change).

## Review Focus
- HyperFrames plugin not installed → skill must stop and print the two install commands, not improvise rendering.
- User gives only a topic, no format → skill asks one question (Short or explainer), nothing else.
- User gives a script longer than the format allows → skill says so and proposes a cut, not a silent truncation.
- Slug collision (`videos/<slug>/` exists) → skill picks `<slug>-2`, never overwrites.
- House style edited by user to invalid values → skill uses HyperFrames `check` output, not guesses.
(All are skill-behaviour rules; Task 2's test greps that each rule is present in SKILL.md.)

---

### Task 1: Marketplace and plugin manifests

**Files:**
- Create: `.claude-plugin/marketplace.json`, `plugins/durukann-video/.claude-plugin/plugin.json`, `tests/validate.sh`

- [ ] **Step 1: Write `tests/validate.sh`** (bash, `set -euo pipefail`): runs `claude plugin validate .` and `claude plugin validate plugins/durukann-video`; asserts with `jq` that marketplace `.name=="durukann"`, plugin names are exactly `durukann-video` and `hyperframes`, hyperframes source is `{"source":"github","repo":"heygen-com/hyperframes"}`; prints `ALL PASS`.
- [ ] **Step 2: Run `bash tests/validate.sh`** — expect FAIL (files missing).
- [ ] **Step 3: Write both manifests.** plugin.json: name, description, version `0.1.0`, author `durukan5252`, license MIT, keywords youtube/shorts/video/hyperframes.
- [ ] **Step 4: Run `bash tests/validate.sh`** — expect `ALL PASS`.
- [ ] **Step 5: Commit.**

### Task 2: make-video skill and house style

**Files:**
- Create: `plugins/durukann-video/skills/make-video/SKILL.md`, `plugins/durukann-video/skills/make-video/references/house-style.md`
- Modify: `tests/validate.sh`

- [ ] **Step 1: Extend test**: assert SKILL.md frontmatter `name: make-video`, description mentions Short and explainer; grep SKILL.md for `1080x1920`, `1920x1080`, `/hyperframes:hyperframes`, `claude plugin install hyperframes@durukann`, `videos/<slug>`, `-2`, `house-style.md`, `check`; house-style.md exists and contains `Fonts`, `Colours`, `Captions`, `Pacing`.
- [ ] **Step 2: Run** — expect FAIL.
- [ ] **Step 3: Write SKILL.md** with steps: (1) confirm HyperFrames plugin present else stop with install commands; (2) get format + topic/script, one question at a time; (3) length check vs format; (4) pick slug folder; (5) read house-style.md and the HyperFrames router skill, build via HyperFrames, run its `check`, render; (6) report MP4 path and suggest yt-* skills for title/description. House style: editable defaults (fonts from HyperFrames bundle, a 3-colour palette, bold bottom-band captions, Short beat every 2-4 s).
- [ ] **Step 4: Run** — expect `ALL PASS`.
- [ ] **Step 5: Commit.**

### Task 3: README

**Files:** Modify `README.md`; Modify `tests/validate.sh`

- [ ] **Step 1: Extend test**: README contains `claude plugin marketplace add durukan5252/durukann`, `claude plugin install durukann-video@durukann`, `claude plugin install hyperframes@durukann`, `/make-video`.
- [ ] **Step 2: Run** — FAIL. **Step 3:** write README (what it is, install, usage example, editing house style, credits HyperFrames Apache-2.0). **Step 4:** Run — `ALL PASS`. **Step 5:** Commit and push branch.
