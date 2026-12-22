# Claude Skills by Nauiter Master

These are the skills I open sourced from my daily work with Claude: websites, music videos, automation and Windows. Give a linked `SKILL.md` to Claude with the task you want done.

**PT-BR:** Skills que abri do meu trabalho diário com o Claude. As instruções estão em português; esta página está em inglês.

I build AI workflows and web products at [nauitermaster.com](https://nauitermaster.com).

![Claude Skills by Nauiter Master, with the names of the six skills in the library](assets/cover.png)

## Start here

| When this happens | What the skill does | Skill |
|---|---|---|
| Claude is about to build a page you already have in another repository | Searches your repositories, shows up to three candidates and asks before starting from zero | [Reuse before creating](skills/reuso-antes-de-criar/SKILL.md) |
| You found a skill, plugin or MCP server and want to install it | Reads the source without running it, then answers install, adapt or discard | [Evaluate third-party skills](skills/avaliar-skill-terceiros/SKILL.md) |
| You have a song and its lyrics but no subtitles | Times each line from the audio, keeps your spelling and lists what to check by ear | [Song subtitles](skills/legendas/SKILL.md) |

## Browse by category

### Workflow (2)

- [reuso-antes-de-criar](skills/reuso-antes-de-criar/SKILL.md): searches your repositories before building anything new.
- [observador-de-skills](skills/observador-de-skills/SKILL.md): logs corrections and failures, then proposes skill updates for your approval.

### Review and safety (1)

- [avaliar-skill-terceiros](skills/avaliar-skill-terceiros/SKILL.md): checks source, license, cost and risk before you install third-party tools.

### Video and writing (2)

- [legendas](skills/legendas/SKILL.md): creates song subtitles (SRT) from the audio and the lyrics.
- [storytelling](skills/storytelling/SKILL.md): narrative checklist for scripts, lyrics, titles and thumbnails.

### Windows (1)

- [windows-local-ops](skills/windows-local-ops/SKILL.md): changes settings and scripts with a backup first and a real test after.

## Try it

After installing, ask in plain language. Claude picks the skill from its description.

| Ask Claude | Skill |
|---|---|
| "Quero uma página de vendas nova para o meu curso." | reuso-antes-de-criar |
| "Vale a pena instalar este repositório de skills?" | avaliar-skill-terceiros |
| "Faz o SRT desta música. O mp3 e a letra estão anexados." | legendas |
| "Revisa o gancho deste roteiro." | storytelling |
| "Cria um atalho no AutoHotkey que só funcione no Chrome." | windows-local-ops |
| "O que você aprendeu nesta tarefa que deveria virar regra?" | observador-de-skills |

## Recently added

- **Dec 22, 2026 · First six skills.** Generic editions of the skills I use, without brand rules, accounts or local paths. They have not been benchmarked.

## Getting Started

**Claude Code**, for all your projects:

```bash
git clone https://github.com/nauiter/claude-skills.git
mkdir -p ~/.claude/skills
cp -r claude-skills/skills/* ~/.claude/skills/
```

To install a single skill, copy only its folder.

**Claude app:** compress one skill folder as a ZIP file and upload it where the app manages skills.

**Before the first use:**

- `reuso-antes-de-criar`: fill in the "Personalize" section with your own repositories.
- `legendas`: needs Python, ffmpeg and faster-whisper.
- `windows-local-ops`: the PowerShell template has not been tested. Read it before running.

<details>
<summary>How the library is organized and how a new skill gets in</summary>

### Project Structure

```
assets/         Cover image
skills/
  <skill-name>/
    SKILL.md    Name, description and instructions
```

### Adding a skill

1. Create `skills/<skill-name>/SKILL.md`, with `name` and `description` at the top. The description says when to use the skill.
2. Write the steps, the limits and what to do when something fails.
3. Remove anything private: keys, accounts, client data, brand rules and local paths.
4. If it is adapted from someone else, check the license, credit the author and say what changed.
5. On this page, add it to its category, update the count, add a line to "Recently added" and refresh the cover image.

</details>

## License

[MIT](LICENSE), except `observador-de-skills`, which is adapted from [task-observer](https://github.com/rebelytics/one-skill-to-rule-them-all) by Eoghan Henn and licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

The layout of this page is inspired by [MengTo/Skills](https://github.com/MengTo/Skills).

© 2026 **Developer - Nauiter Master** | MIT License

*Sic Mundus Creatus Est*
