---
name: shorts-preflight
description: "Check a vertical video before uploading it to YouTube Shorts, Reels or TikTok: black or silent opening, first 3 seconds, size, loudness and metadata, with an optional 1080x1920 export. Runs locally with ffmpeg."
---

# Shorts preflight

People decide in the first seconds, and exports often start with a black frame or half a second of silence. This finds those problems before the upload.

## Needs
`ffmpeg`, `ffprobe` and Bash (on Windows, Git Bash or WSL). The video must be yours or authorized. Nothing leaves the computer.

## Steps

### 1. Check
```bash
bash scripts/preflight.sh video.mp4
```
It prints size, length and opening problems, and saves `first-3s.png` with six frames in a new folder next to the video. The original is never changed.

### 2. Look at the six frames
1. Does the first frame already show the subject?
2. Can you tell what the video is about without sound?
3. Is the text readable at phone size?
4. Is the text away from the right edge and the bottom, where the app places its buttons and caption?
5. Is there another app's watermark?

### 3. Listen to the opening
The first word or sound should come almost at once. A deliberate silence is fine: ask before cutting it.

### 4. Propose corrections
| Warning | Proposal |
|---|---|
| Black at the start | Cut to the first frame with the subject |
| Silence at the start | Cut to just before the first sound |
| Weak first frame | Move the strongest moment to the start |
| Not 9:16 | Reframe in the editor. The export crops from the center |
| No audio | Confirm that it is intentional |

Cuts change the edit, so wait for a yes. Prefer making them in the original project.

### 5. Export, if asked
```bash
bash scripts/preflight.sh video.mp4 --export
```
Creates a 1080x1920 H.264 file with loudness measured in one pass and corrected in another, aiming at -14 LUFS, and without the metadata from the original file.

If the editor already delivered 1080x1920 with good sound, upload that file. Another export only loses quality.

## Report
- Ready, or fix first.
- Problems with their time in seconds.
- What was only measured and what was seen.
- Not checked: rights to the music, platform rules and performance.

## Limits
- Detects black and silence. It does not know whether the hook is good.
- A dark scene can look like black, and a whisper can look like silence.
- Removing metadata does not give rights over someone else's footage.

---
Adapted from [youtube-shorts-originality-firstframe-audit](https://github.com/rhinorescuejason-cpu/ai-video-agent-skills/tree/14619c7dd95345dc8d88f8372c11cc6f90607635/skills/youtube-shorts-originality-firstframe-audit) by ShortsCutAI, [MIT](LICENSE), through [Agentic Awesome Skills](https://github.com/sickn33/agentic-awesome-skills/tree/c0e36876e87bf399b51a19adbfd9fb903f864b9d/skills/youtube-shorts-originality-firstframe-audit). Changes: single script that never overwrites, support for silent videos, two-pass loudness, visual checklist and correction table.
