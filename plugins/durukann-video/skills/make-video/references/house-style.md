# House style (editable defaults)

> **Edit this file to change how every video looks.** Values are defaults for the make-video skill. If you enter something invalid, HyperFrames' `check` will say so and the skill will report it rather than guess.

Fonts below come from the set HyperFrames bundles, so you do not need to supply font files. They resolve by name; some weights may be fetched on the first render.

## Fonts

- Headline: Montserrat, 800 weight
- Body and captions: Inter, 700 weight
- Numbers and code: JetBrains Mono

## Colours

| Role | Value |
|---|---|
| Background | `#0F172A` (deep navy) |
| Text | `#F8FAFC` (near white) |
| Accent | `#FACC15` (warm yellow) |

Use the accent for the one word or number to emphasise. Keep text contrast high.

## Captions

- On for every Short; optional for explainers.
- Bold, in a band across the lower third, inside the Shorts safe zone.
- Two lines at most, about 5 words per line for Shorts, current word in the accent colour.
- Text over a 70% opaque dark band, never on bare footage.

## Voice

- Both formats get a voiceover by default.
- Make it with HyperFrames' local text-to-speech (`npx hyperframes tts`, through the `/media-use` skill), so no HeyGen sign-in is needed.
- If the user says "no voiceover", skip it. If they ask for a HeyGen voice, use that instead.
- Captions follow the voiceover.

## Pacing

- Short: a visual change (cut, new element or movement) every 2-4 seconds; the hook lands in frame 0.
- Explainer: a change every 4-8 seconds; one worked example, shown step by step.
- No dead air: end within a second of the last spoken word.
