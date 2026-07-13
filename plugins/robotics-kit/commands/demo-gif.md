---
description: Convert a run video into an optimized, README-ready GIF.
argument-hint: <video.mp4> [output.gif]
allowed-tools: Read, Bash
---

Turn $ARGUMENTS into a demo GIF:

1. Verify the input video exists; if not, say so and stop.
2. `ffmpeg -i <input> -vf "fps=6,scale=800:-1:flags=lanczos" -loop 0 <output or demo.gif>`
3. If the GIF is larger than 5 MB, re-encode at `fps=3` and `scale=640`.
4. Print the file path, the final size, and the exact markdown line to paste:
   `![demo](./demo.gif)`
