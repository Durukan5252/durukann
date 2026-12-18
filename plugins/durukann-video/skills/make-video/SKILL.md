---
name: make-video
description: Make a YouTube Short (vertical, 15-60 s) or a short explainer (horizontal, 60-180 s) as an MP4, from a topic or a script, using HyperFrames. Use when the user types /make-video or says "make a Short about X", "make an explainer video", "turn this script into a video".
---

# make-video

A thin workflow around HyperFrames (HTML rendered to MP4). HyperFrames does the building, checking and rendering; this skill only decides format, length, folder and style. Do not restate HyperFrames rules here or from memory: load `/hyperframes:hyperframes` and follow it for every build, check and render rule.

## Formats

| | Short | Explainer |
|---|---|---|
| Canvas | 1080x1920 | 1920x1080 |
| Length | 15-60 s | 60-180 s |
| Must have | captions on, hook in frame 0, Shorts safe zone | one worked example |

For the vertical and explainer specifics, read the matching type references inside the HyperFrames skill.

## Steps

### 1. Confirm HyperFrames is installed

Check that a `hyperframes:hyperframes` skill is available in this session. If it is not, **stop**. Show the user exactly these two commands, ask them to run both and reload Claude Code, and do nothing else:

```
claude plugin marketplace add durukan5252/durukann
claude plugin install hyperframes@durukann
```

Never try to render any other way (no ffmpeg scripts, no screen recording, no hand-rolled HTML pipeline).

### 2. Get format and content

Ask one question at a time, and only for what is missing.

- Topic only, no format: ask exactly one question: "Short or explainer?" Nothing else.
- Format known, no topic or script: ask for the topic or script.
- A script supplied: use it as written. Do not rewrite it.
- Script but no format: ask exactly one question: "Short or explainer?" Nothing else.
- Topic only and the format is known: write a tight script for that format, then continue.

### 3. Length check

Estimate spoken length (about 2.5 words per second for English; slower languages such as Turkish need more time per word, so allow for that) against the format's range. If the script is too long for the format, say so, give the numbers, and propose a cut (what to drop or tighten, or switch format). Wait for the user's choice. Never truncate silently. If it is too short, say so and offer to extend.

### 4. Pick the output folder

Make a lowercase, hyphenated slug from the topic. Output goes to `videos/<slug>/` in the user's current project. If `videos/<slug>/` already exists, use `<slug>-2`, then `<slug>-3` and so on. Never overwrite or reuse an existing folder.

### 5. Build, check, render

1. Read `references/house-style.md` (next to this file). Those are the user's editable defaults for fonts, colours, captions and pacing.
2. Load `/hyperframes:hyperframes` and build the video inside the chosen folder through it, applying the format table above and the house style, including the Voice setting.
3. Run HyperFrames' `check` and fix everything it reports before rendering. If a house-style value is invalid (a font that does not resolve, a bad colour, an impossible duration), rely on the `check` output and its fix hints, not guesses. Tell the user which style value was the problem.
4. Render to MP4 through HyperFrames.

Invoking `/make-video` is a request for the finished file. When the user supplied a script, tell HyperFrames to use it as written and to skip its storyline proposal. For a topic-only request, letting HyperFrames propose storylines is fine. Render without waiting for preview approval unless the user asked to review first. HyperFrames' own one-time consent questions (the usage note, plan usage) still apply; relay them to the user and carry on once answered.

### 6. Report

Give the MP4 path, the format, and the duration. Then, if the user has them, suggest next steps with their yt-* skills: `yt-package` for title and thumbnail, `yt-seo` for the description, `yt-chapters` for an explainer. Do not run them unasked.

## Rules

- Never copy a real creator's name, face, voice or branding into a video.
- Output stays under `videos/`. Do not touch other project files.
- Anything about how to build or render lives in HyperFrames, not here.
