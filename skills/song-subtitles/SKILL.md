---
name: song-subtitles
description: "Use when the user asks for an SRT or subtitles for a song from the audio and the lyrics, or asks to fix an .srt file."
---

# Song subtitles: SRT from the audio and the lyrics

## Before you start
Use it with lyrics you own or are authorized to use. If the subtitles cannot carry the full text (for example, protected third-party lyrics), say so in the first reply and stop. Never deliver an SRT with placeholders where the lyrics should be.

## Input
Audio (mp3 or wav) and lyrics. If one is missing, say which and stop.

## Core rule
The audio decides structure and timing. The lyrics decide spelling, punctuation and characters: copy each line as it appears in the document, without normalizing it to the Whisper text. Repeats, extra blocks, unsung lines and scat follow what is heard. When the transcription disagrees with the lyrics on a word, keep the lyrics and list it for a listening check.

## Steps
1. Convert to 16 kHz mono wav with ffmpeg and pass the numpy array to faster-whisper (install it with pip if missing). This avoids file-reading failures in the av package.
2. First pass: medium model, int8, word_timestamps=True, condition_on_previous_text=False, over the whole track.
3. Mark suspicious passages: a word repeated many times, "Thanks for watching", long gaps, low probability, vocalizations and scat.
4. Second pass on the suspicious parts only: 5 to 25 s clips, large-v3 model.
5. Where text does not settle it, separate voice from instruments with the ffmpeg spectrogram (showspectrumpic). Voice tends to show wavy vibrato; instruments show stepped notes. Instrumentals, laughter and foley get no subtitle.
6. Build the cues: one lyric line per cue, two lines at most, no overlap, ending 0.2 s after the last word.
7. Line starts: Whisper often stretches the first word backward over the pause. If that word lasts more than 0.7 s and follows a pause, move the start close to the second word. In slow songs with long, continuous words, keep the measured start.
8. A line that repeats in the song's pattern but is only half detected goes to the listening-check table.
9. Bilingual version, if asked: original language on line 1, short translation on line 2.
10. Format HH:MM:SS,mmm, sequential numbering, UTF-8 without BOM. Name: `<Title>_<Language>_vN.srt`.
11. Verify with a script: each cue's text equals its lyric line (section markers and instructions in parentheses excluded), times increase, no overlap, the end falls within the audio duration, and ffprobe can read the file.

## Delivery
The file and a short reply with: number of cues, first and last time, differences between lyrics and audio, words to check by ear and low-confidence passages. Say that the sync was not tested over the video.
