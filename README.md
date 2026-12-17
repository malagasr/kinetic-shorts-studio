# Warm Cream Kinetic Shorts

Build fast, readable vertical news/explainer Shorts (1080x1920) with Antigravity + HyperFrames, Fish Audio voice, and Whisper word-synced karaoke captions.

Style: Warm Cream `#FFF6E5` background, black text, orange `#FF7A00` accent, kinetic letter-by-letter headlines, fast image cuts with zoom/pan/punch, orange whip-wipe + flash transitions, animated stat counters, progress bar, source footnote, and a CTA end card: **Comment REEL and I'll share the process + repo.**

## Process
1. Verify the story: 3+ independent news companies, 2+ US-based; every number/name/date in 2+ sources or drop/hedge it. Keep a `sources.md` paper trail.
2. Write a 35-45s script. Speak the sources and caveat on camera; burn a source footnote into every frame; put full URLs in the caption/description.
3. Generate 3 distinct, content-based vertical stills (no reused/generic charts, no real faces in generated images).
4. Voiceover with Fish Audio (your own account/key in `.env`, never committed). Skip Edge TTS if you want the Fish voice.
5. Transcribe with Whisper (`faster-whisper`, word timestamps) and build karaoke captions from the timestamps; hand-correct names.
6. Compose in HyperFrames (`template/index.html`): kinetic headlines, ~19 fast cuts per 44s, stat counters, whip transitions, CTA end card.
7. Lint, render, verify with ffprobe (1080x1920, duration, audio track), extract frames and eyeball them before publishing.
8. Publish only on explicit approval per channel/post.

## Setup (macOS, user-space, no sudo)
```bash
./scripts/setup.sh
cp .env.example .env   # add your own Fish Audio key locally; .env is gitignored
```

Tools: Node 22, HyperFrames 0.10.46, FFmpeg/FFprobe 7, Python venv with `faster-whisper` and `static-ffmpeg`.

## Render
```bash
cd template
# add your own still-1.jpg still-2.jpg still-3.jpg voice.mp3 bed.mp3
npx --yes hyperframes@0.10.46 lint
npx --yes hyperframes@0.10.46 render
```

## Safety / rights
- No API keys, tokens, passwords, or personal info in this repo. `.env` is gitignored; see `.env.example` for variable names only.
- No copyrighted media/music is included. Supply your own licensed/generated stills and music bed, and check each provider's terms before commercial use.
- News claims: attribute, caveat, and link sources. This template is not legal advice.

## License
MIT for the code/template in this repo. Third-party tools (HyperFrames, GSAP, FFmpeg, Whisper, Fish Audio) remain under their own licenses/terms.
