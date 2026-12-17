#!/usr/bin/env bash
set -euo pipefail
# User-space setup: Python venv + Whisper + FFmpeg. Install Node 22 from nodejs.org if `node -v` fails.
python3 -m venv .venv
. .venv/bin/activate
pip install --upgrade pip faster-whisper static-ffmpeg
node -v
npx --yes hyperframes@0.10.46 --version || true
ffmpeg -version | head -1 || .venv/bin/ffmpeg -version | head -1
