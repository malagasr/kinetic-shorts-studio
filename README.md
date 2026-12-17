# Kinetic Shorts Studio

**Turn a story and your media into an animated vertical explainer.**

Kinetic Shorts Studio is an open-source production kit for creators who make news recaps and explainers for YouTube Shorts, Reels, and TikTok. Start with your script, three visuals, and a voice track. The template brings them together in a 1080 × 1920 video with animated headlines, word-synced captions, stat callouts, and on-screen source credits.

[See the workflow](docs/process.md) · [View the example script](examples/script-and-sources.example.md) · [Open the video template](template/index.html)

## Make your first Short

1. **Write the story.** Start with a hook, a few verified facts, and a clear takeaway. Save your source links.
2. **Add your media.** Bring three vertical stills, a voiceover, and a music bed you have rights to use.
3. **Sync and style.** Generate word timestamps with Whisper, correct names and numbers, and update the captions, headlines, and stat callouts in the template.
4. **Render and review.** Check readability, timing, audio, and source credits before publishing.

The included **Warm Cream** preset uses an ivory background, black type, orange accents, and fast cuts. This is a local template and workflow, not a hosted editor or an automatic publishing tool. Sample media is not bundled.

## Local setup

On macOS, install Node.js 22 and Python 3, then run from the repo root:

```bash
bash scripts/setup.sh
```

For the Fish Audio voiceover workflow, copy `.env.example` to `.env` and add your own key and voice ID locally. Fish Audio is optional if you already have a voice track.

Put `still-1.jpg`, `still-2.jpg`, `still-3.jpg`, `voice.mp3`, and `bed.mp3` in `template/`. Edit the template’s copy and caption timing for your story before rendering.

```bash
cd template
npx --yes hyperframes@0.10.46 lint
npx --yes hyperframes@0.10.46 render
```

Use FFprobe to check the rendered dimensions, duration, and audio track. Watch the export before posting. See the [production checklist](docs/process.md) for sourcing and review.

## Credentials and media rights

Keep your `.env` local and never commit provider keys, private footage, or unreleased source material. Use media you own or are licensed to publish. The template is MIT-licensed; third-party tools and services retain their own terms.

If the template helps you make a Short, star the repo so you can find it again.
