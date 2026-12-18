# durukann-video: a YouTube video plugin for Claude Code (short design)

## Intent
A personal Claude Code plugin that turns a topic or script into a finished YouTube
video (a vertical Short or a 16:9 faceless explainer) using HyperFrames, so the
channel's videos come out in one consistent style with one command.

## Goals
- `durukann` repo becomes a Claude Code plugin marketplace.
- One plugin, `durukann-video`, with a `/make-video` command (shipped as a skill so it
  also triggers on "make a Short about X").
- `/make-video` asks only what it can't infer (format: Short 9:16 or explainer 16:9;
  topic or script), then drives HyperFrames to build, check and render an MP4.
- A fixed house style (fonts, colours, caption style, pacing) kept in one reference
  file so every video matches and the user can edit it in one place.
- README with install commands.

## Non-goals
- Copying or forking HyperFrames skills. The official plugin stays the engine and
  is updated by HeyGen.
- Uploading to YouTube, titles/descriptions/thumbnails (the user's yt-* skills cover those).
- Paid HyperFrames Pro features (style templates) as a requirement.

## Anti-goals
- A plugin that breaks when HyperFrames updates because it duplicates its rules.
- Imitating any real creator's channel, face, voice or branding.

## Approaches
1. **Thin wrapper skill + marketplace listing both plugins (picked).** Our skill holds the
   workflow and house style and hands rendering rules to `/hyperframes:hyperframes`.
   Small, stays current with HeyGen's releases.
2. Vendored copy of HyperFrames skills inside our plugin. Works offline from their repo,
   but goes stale and duplicates ~9 skills. Rejected.
3. Plain project CLAUDE.md instead of a plugin. Simplest, but not installable
   elsewhere and not what was asked. Rejected.

## Decided
- Marketplace at `.claude-plugin/marketplace.json` listing `durukann-video` (local
  `./plugins/durukann-video`) and `hyperframes` (GitHub source heygen-com/hyperframes).
  (Claude's call: no confirmed plugin-dependency field, so the marketplace + a
  presence check in the skill replaces it.)
- Formats: Short = 1080x1920, 15-60 s, captions on, hook in frame 0, Shorts safe zone;
  Explainer = 1920x1080, 60-180 s, one worked example, narration optional.
- Output in the user's current project folder under `videos/<slug>/`.

## Left to the builder
- Exact house-style values (sensible defaults, clearly marked editable).
- Skill wording and trigger description.
