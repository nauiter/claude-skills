# Claude Skills by Nauiter Master

Six practical skills for Claude, written in Brazilian Portuguese and distilled from daily work.

**PT-BR:** Seis skills práticas para o Claude, escritas em português a partir do uso diário.

## Overview

- **Problem:** AI agents start from scratch, skip checks and repeat the same mistakes.
- **Solution:** short instructions that load only when the task calls for them.
- **Role of AI:** Claude reads the description of each skill and decides when to use it.

## Skills

| Skill | What it does |
|---|---|
| [reuso-antes-de-criar](skills/reuso-antes-de-criar/SKILL.md) | Searches your repositories before building anything new |
| [avaliar-skill-terceiros](skills/avaliar-skill-terceiros/SKILL.md) | Audits third-party skills, plugins and MCP servers before you install them |
| [legendas](skills/legendas/SKILL.md) | Creates song subtitles (SRT) from the audio and the lyrics |
| [storytelling](skills/storytelling/SKILL.md) | Narrative checklist for scripts, lyrics, titles and thumbnails |
| [windows-local-ops](skills/windows-local-ops/SKILL.md) | Safe routine to change settings and scripts on Windows |
| [observador-de-skills](skills/observador-de-skills/SKILL.md) | Logs what went wrong and proposes skill updates with your approval |

These are generic editions of the skills I use. This edition has not been benchmarked.

## Getting Started

**Claude Code**, for all your projects:

```bash
git clone https://github.com/nauiter/claude-skills.git
mkdir -p ~/.claude/skills
cp -r claude-skills/skills/* ~/.claude/skills/
```

**Claude app:** compress one skill folder as a ZIP file and upload it where the app manages skills.

Then fill in the "Personalize" section of `reuso-antes-de-criar` with your own repositories. The `legendas` skill also needs Python, ffmpeg and faster-whisper.

## Project Structure

```
skills/
  <skill-name>/
    SKILL.md    Name, description and instructions
```

## License

[MIT](LICENSE), except `observador-de-skills`, which is adapted from [task-observer](https://github.com/rebelytics/one-skill-to-rule-them-all) by Eoghan Henn and licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

© Nauiter Master

*Sic Mundus Creatus Est*
