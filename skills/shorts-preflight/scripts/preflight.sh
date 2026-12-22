#!/usr/bin/env bash
# Checks a vertical video before upload. Reads the video, writes only new files.
# Usage: preflight.sh video.mp4 [--export]
set -euo pipefail

video=${1:?Usage: preflight.sh video.mp4 [--export]}
export_file=${2:-}
[ -f "$video" ] || { echo "File not found: $video" >&2; exit 1; }
for tool in ffmpeg ffprobe; do
  command -v "$tool" >/dev/null || { echo "Install $tool first" >&2; exit 1; }
done

name=$(basename "${video%.*}")
out="$(dirname "$video")/${name}_preflight_$(date +%Y%m%d-%H%M%S)"
mkdir "$out"

value() { ffprobe -v error "$@" -of default=nw=1:nk=1 "$video" | head -n 1; }
width=$(value -select_streams v:0 -show_entries stream=width)
height=$(value -select_streams v:0 -show_entries stream=height)
# Phones often store vertical video as landscape plus a rotation flag. Players and ffmpeg apply it.
rotation=$(value -select_streams v:0 -show_entries stream_side_data=rotation)
case "${rotation#-}" in
  90|270) read -r width height <<<"$height $width" ;;
esac
fps=$(value -select_streams v:0 -show_entries stream=avg_frame_rate)
length=$(value -show_entries format=duration)
audio=$(value -select_streams a:0 -show_entries stream=codec_name || true)

echo "Size: ${width}x${height} | fps: $fps | length: ${length}s | audio: ${audio:-none}"
awk -v w="$width" -v h="$height" 'BEGIN { if (w * 16 != h * 9) print "WARN  Not 9:16. Export would crop the sides or the top." }'

echo "Opening, first 3 seconds:"
scan=$(ffmpeg -hide_banner -nostats -t 3 -i "$video" -map 0:v:0 -vf "blackdetect=d=0.1:pix_th=0.10" -f null - 2>&1)
grep -oE 'black_start:.*' <<<"$scan" | sed 's/^/WARN  /' || echo "OK    No black frames"
if [ -n "$audio" ]; then
  scan=$(ffmpeg -hide_banner -nostats -t 3 -i "$video" -map 0:a:0 -af "silencedetect=noise=-35dB:d=0.25" -f null - 2>&1)
  grep -oE 'silence_(start|end).*' <<<"$scan" | sed 's/^/WARN  /' || echo "OK    No silence"
else
  echo "WARN  No audio track"
fi

ffmpeg -v error -n -t 3 -i "$video" -map 0:v:0 -vf "fps=2,scale=270:-2,tile=6x1:padding=8" -frames:v 1 "$out/first-3s.png"
echo "Look at: $out/first-3s.png"

[ "$export_file" = "--export" ] || exit 0

sound=(-an)
if [ -n "$audio" ]; then
  goal="I=-14:TP=-1.5:LRA=11"
  stats=$(ffmpeg -hide_banner -nostats -i "$video" -map 0:a:0 -af "loudnorm=$goal:print_format=json" -f null - 2>&1)
  read_stat() { sed -nE "s/.*\"$1\" : \"([^\"]+)\".*/\1/p" <<<"$stats"; }
  if [[ "$(read_stat input_i)" == *inf* ]]; then
    echo "WARN  The audio track is silent. Copied without loudness correction."
    sound=(-map 0:a:0 -c:a aac -b:a 192k -ar 48000)
  else
    filter="loudnorm=$goal:measured_I=$(read_stat input_i):measured_TP=$(read_stat input_tp):measured_LRA=$(read_stat input_lra):measured_thresh=$(read_stat input_thresh):offset=$(read_stat target_offset):linear=true"
    sound=(-map 0:a:0 -af "$filter" -c:a aac -b:a 192k -ar 48000)
  fi
fi

ffmpeg -v error -n -i "$video" -map 0:v:0 "${sound[@]}" -map_metadata -1 -map_chapters -1 \
  -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1" \
  -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -movflags +faststart "$out/${name}_1080x1920.mp4"
echo "Exported: $out/${name}_1080x1920.mp4"
ffprobe -v error -show_entries stream=codec_name,width,height,pix_fmt -of csv=p=0 "$out/${name}_1080x1920.mp4"
