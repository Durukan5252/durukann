# durukann

A Claude Code plugin marketplace with one plugin, `durukann-video`. Its `/make-video` skill makes YouTube Shorts and short explainer videos as MP4 files. The rendering is done by [HyperFrames](https://github.com/heygen-com/hyperframes), which this marketplace also lists.

- Short: 1080x1920, 15-60 s, captions on, hook in the first frame.
- Explainer: 1920x1080, 60-180 s, one worked example.

## Install

```
claude plugin marketplace add durukan5252/durukann
claude plugin install durukann-video@durukann
claude plugin install hyperframes@durukann
```

If you already have HyperFrames installed from HeyGen's own marketplace, skip the `claude plugin install hyperframes@durukann` line.

Then restart Claude Code (or reload plugins) so both skills are available. `/make-video` needs HyperFrames. If it is missing, the skill stops and prints the install commands instead of trying another way to render.

## Use

```
/make-video
> Short about why cats knead
```

Give a topic or a finished script. If you do not say which format you want, the skill asks "Short or explainer?". That is the only question this skill adds. HyperFrames may ask a one-time consent question of its own. If your script is too long for the format, it tells you and proposes a cut. It does not trim anything on its own.

## Output

Videos go to `videos/<slug>/` in the project you are working in, where `<slug>` comes from the topic. If that folder already exists, the skill uses `<slug>-2`, `<slug>-3` and so on. It never overwrites an earlier video.

When it finishes, it reports the MP4 path, format and duration.

## House style

Fonts, colours, captions and pacing live in one file:

`plugins/durukann-video/skills/make-video/references/house-style.md`

Edit it and every later video follows. If a value is invalid, HyperFrames' `check` reports it and the skill tells you which value caused it.

## Tests

```
bash tests/validate.sh
```

This runs `claude plugin validate` on the marketplace and the plugin, then checks the manifests, the skill and this README. It needs `claude` and `jq`.

## Credits and license

Rendering is by HyperFrames from HeyGen, licensed Apache-2.0: https://github.com/heygen-com/hyperframes

This repository is licensed under MIT.
