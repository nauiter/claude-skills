---
name: video-to-superprompt
description: "Turn a screen recording or reference video of a page, app or animation into a detailed prompt that a coding agent can build from. Use when the user shares a video and wants to recreate or adapt its layout, motion or interaction."
---

# Video to superprompt

## Before you start
- Ask whether the goal is **recreation** (their own work, or with permission) or **inspiration**. For inspiration, take the mechanism and leave the brand, text and artwork.
- If the video is not accessible, ask for the file. Do not describe what you did not see.
- Needs `ffmpeg` and `ffprobe`.

## Steps

### 1. Measure
```bash
ffprobe -v error -select_streams v:0 -show_entries stream=width,height,r_frame_rate:format=duration -of default=nw=1 "$VIDEO"
```

### 2. See the whole video
One sheet with 20 frames spread across the full duration:
```bash
mkdir -p frames
D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$VIDEO")
ffmpeg -v error -y -i "$VIDEO" -vf "fps=20/$D,scale=480:-2,tile=5x4:padding=6" -frames:v 1 frames/overview.png
```

### 3. Look closely at each movement
For every transition, take a burst of frames from its start time:
```bash
ffmpeg -v error -y -ss 4.2 -t 1.2 -i "$VIDEO" -vf "fps=10,scale=480:-2,tile=4x3:padding=6" -frames:v 1 frames/move-01.png
```
Count the frames to estimate duration, order and easing. Write estimates as estimates.

### 4. Take notes by layer
| Layer | Write down |
|---|---|
| Structure | Sections, order, what stays fixed |
| Layout | Grid, margins, sizes relative to the screen |
| Look | Type, colors, surfaces, image treatment |
| Motion | Trigger, element, property, from, to, duration, easing |
| Input | Scroll, hover, tap, drag, keyboard |
| Not visible | Phone layout, loading, errors, sound |

Motion is the part that gets lost. One row per movement, never "smooth animation".

### 5. Write the prompt
Use [references/template.md](references/template.md). Order: what to build, limits, assets, global system, sections, motion table, phone, reduced motion, what to avoid.

### 6. Test it
Read the prompt as if you had never seen the video. Each question you would ask is a missing line. When possible, build one section from it and compare with the frames.

## If something fails
- **Long video:** ask which part matters, or split it into chapters.
- **Compressed or blurry:** get colors and fonts from the live page. Otherwise mark them as approximate.
- **Fast motion looks unclear:** raise `fps` to the recording's own rate over a shorter interval.

## Done when
- Every section has layout, look, motion and phone behavior.
- Observed, estimated and invented details are marked apart.
- Every asset is a real path or a named placeholder.
- The prompt works without the video.

---
Adapted from [video-to-superprompt](https://github.com/MengTo/Skills/tree/e822e1e038c94172ed35ecf986c81249795bb7a8/agent-skills/codex/video-to-superprompt) by Meng To, [MIT](LICENSE). Changes: overview sheet for any length, frame bursts for timing, motion table, observed and estimated split, usage rights check and a shorter template.
