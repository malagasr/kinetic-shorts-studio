# Kinetic Shorts Studio

**Describe the Short you want. Give Claude Code a production kit to build it with.**

Kinetic Shorts Studio is an open-source production kit for creators who make news recaps and explainers for YouTube Shorts, Reels, and TikTok. Start with your script, three visuals, and a voice track. The template brings them together in a 1080 × 1920 video with animated headlines, word-synced captions, stat callouts, and on-screen source credits.

[See the workflow](docs/process.md) · [View the example script](examples/script-and-sources.example.md) · [Open the video template](template/index.html)

## Why creators use it

- **Start with a brief, not a blank timeline.** Give Claude Code the repo and explain your audience, pacing, and style in plain English. The template gives it a concrete starting point for editing scenes, headlines, captions, and callouts.
- **Get more than a script or a caption file.** The kit brings voiceover, word-synced captions, visuals, motion graphics, stat callouts, and on-screen sources into one editable video project.
- **Build a repeatable format for your channel.** Keep the composition and swap in a new story, voice track, and visuals for the next episode. The editable files stay yours; review the draft before you publish.

## Try it with Claude Code

Open this repo in a workspace Claude Code can read and edit. Paste the brief below, or just describe your idea in your own words. If you are using a chat that cannot edit local files or run commands, ask it for a script and shot list first. Rendering needs a workspace with the required tools.

> Read the Kinetic Shorts Studio README and template. Help me make a 35-second vertical explainer for **[audience]** about **[topic]**. I want viewers to understand **[one takeaway]**. Use my script and media, or ask me for anything missing. Plan a clear hook, three visual beats, readable captions, and source credits. Show me the plan before editing files. Once I approve, customize the template and, if you can run the local tools, render a preview for me to review. Do not invent sources or publish anything.

**You bring:** the idea, sources for factual claims, and media you can use. **The kit brings:** the editable composition and render workflow. A local setup is still required, but you can ask your coding assistant to guide you through it.

## Make your first Short

1. **Write the story.** Start with a hook, a few verified facts, and a clear takeaway. Save your source links.
2. **Add your media.** Bring three vertical stills, a voiceover, and a music bed you have rights to use.
3. **Sync and style.** Generate word timestamps with Whisper, correct names and numbers, and update the captions, headlines, and stat callouts in the template.
4. **Render and review.** Check readability, timing, audio, and source credits before publishing.

The included **Warm Cream** preset uses an ivory background, black type, orange accents, and fast cuts. This runs in a local workspace rather than a hosted editor, and it does not publish automatically. Sample media is not bundled.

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
