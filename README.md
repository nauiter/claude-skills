# Claude Skills by Nauiter Master

A library of 22 skills for Claude that I write, adapt and maintain for websites, SEO, Supabase, video and everyday workflow. Give a linked `SKILL.md` to Claude with the task you want done.

I build AI workflows and web products at [nauitermaster.com](https://nauitermaster.com).

![Claude Skills by Nauiter Master: design, SEO, Supabase, video, workflow and Windows](assets/cover.png)

## Start here

| When this happens | What the skill does | Skill |
|---|---|---|
| Your page works but looks like every other AI-made page | Finds the generic signs and fixes them without flattening your style | [No AI design slop](skills/no-ai-design-slop/SKILL.md) |
| You are about to launch an app that uses Supabase | Lists who can call each Edge Function and closes the open ones | [Edge function access audit](skills/edge-function-access-audit/SKILL.md) |
| Claude is about to build a page you already have in another repository | Searches your repositories, shows up to three candidates and asks before starting from zero | [Reuse before building](skills/reuse-before-building/SKILL.md) |

## Browse by category

### Design and motion (9)

- [no-ai-design-slop](skills/no-ai-design-slop/SKILL.md): removes the signs of generic AI design while you build, and keeps your art direction.
- [audit-ai-design-slop](skills/audit-ai-design-slop/SKILL.md): reviews a page or screenshot and returns findings with evidence, without editing.
- [ui-prompt-spec](skills/ui-prompt-spec/SKILL.md): turns a vague idea into a precise UI prompt with states, copy and limits.
- [pricing-page](skills/pricing-page/SKILL.md): plans and writes a pricing page with honest offers.
- [dither-background](skills/dither-background/SKILL.md): dark background with large pixels and moving Bayer dithering.
- [atmosphere-background](skills/atmosphere-background/SKILL.md): dark background with slow folds of light.
- [animate-on-scroll](skills/animate-on-scroll/SKILL.md): reveals elements as they enter the screen, with no library.
- [scroll-word-reveal](skills/scroll-word-reveal/SKILL.md): lights up a sentence word by word as the reader scrolls.
- [reveal-on-hover](skills/reveal-on-hover/SKILL.md): shows a second image under the pointer through a soft brush.

### SEO (2)

- [indexing-issue-audit](skills/indexing-issue-audit/SKILL.md): finds why pages are missing from Google and what to fix first.
- [programmatic-seo-planner](skills/programmatic-seo-planner/SKILL.md): decides whether template pages are worth creating, and plans them without thin content.

### Supabase and Postgres (2)

- [edge-function-access-audit](skills/edge-function-access-audit/SKILL.md): finds who can call each Edge Function and closes the open ones.
- [postgres-review](skills/postgres-review/SKILL.md): reviews tables, migrations, RLS policies and slow queries.

### Video and writing (4)

- [shorts-preflight](skills/shorts-preflight/SKILL.md): checks a vertical video before upload and can export it at 1080x1920.
- [video-to-superprompt](skills/video-to-superprompt/SKILL.md): turns a screen recording into a prompt a coding agent can build from.
- [song-subtitles](skills/song-subtitles/SKILL.md): creates song subtitles (SRT) from the audio and the lyrics.
- [storytelling](skills/storytelling/SKILL.md): narrative checklist for scripts, lyrics, titles and thumbnails.

### Workflow and review (4)

- [reuse-before-building](skills/reuse-before-building/SKILL.md): searches your repositories before building anything new.
- [evaluate-third-party-skills](skills/evaluate-third-party-skills/SKILL.md): checks source, license, cost and risk before you install third-party tools.
- [score-to-target](skills/score-to-target/SKILL.md): scores work with a written rubric and improves it in rounds until it reaches a target.
- [skill-observer](skills/skill-observer/SKILL.md): logs corrections and failures, then proposes skill updates for your approval.

### Windows (1)

- [windows-local-ops](skills/windows-local-ops/SKILL.md): changes settings and scripts with a backup first and a real test after.

## Try it

After installing, ask in plain language. Claude picks the skill from its description.

| Ask Claude | Skill |
|---|---|
| "Clean up this landing page. It looks AI generated." | no-ai-design-slop |
| "Review this screenshot and tell me what looks generic. Do not edit anything." | audit-ai-design-slop |
| "Which of my Edge Functions can anyone call?" | edge-function-access-audit |
| "Google is not indexing half of my pages. Here is the Search Console export." | indexing-issue-audit |
| "Is this vertical video ready to upload?" | shorts-preflight |
| "Make the SRT for this song. The mp3 and the lyrics are attached." | song-subtitles |
| "Is this skills repository worth installing?" | evaluate-third-party-skills |
| "Rate this headline and take it to a 9." | score-to-target |

## Recently added

- **Dec 22, 2026 · 16 new skills and a full English edition.** Design, SEO, Supabase and video skills join the library. The first six skills were translated and renamed.
- **Dec 22, 2026 · First six skills.** Generic editions of skills I use, without brand rules, accounts or local paths.

The skills have not been benchmarked against Claude without them.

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

- `reuse-before-building`: fill in the "Personalize" section with your own repositories.
- `song-subtitles`: needs Python, ffmpeg and faster-whisper.
- `shorts-preflight` and `video-to-superprompt`: need ffmpeg.
- `windows-local-ops`: the PowerShell template has not been tested. Read it before running.

<details>
<summary>How the library is organized and how a new skill gets in</summary>

### Project Structure

```
assets/           Cover image
CREDITS.md        Sources and authors of the adapted skills
skills/
  <skill-name>/
    SKILL.md      Name, description and instructions
    LICENSE       License of the original, in most adapted skills
    references/   Extra files, only when the skill needs them
```

### Adding a skill

1. Create `skills/<skill-name>/SKILL.md`, with `name` and `description` at the top. The description says when to use the skill.
2. Write the steps, the limits and what to do when something fails.
3. Remove anything private: keys, accounts, client data, brand rules and local paths.
4. If it is adapted from someone else, check the license, keep it in the folder, and add the author and the changes to `CREDITS.md`.
5. On this page, add it to its category, update the counts and add a line to "Recently added".

</details>

## License

[MIT](LICENSE). Adapted skills also keep the license of their original, stated in each folder. Sources and authors are in [CREDITS.md](CREDITS.md).

© 2026 **Developer - Nauiter Master** | MIT License

*Sic Mundus Creatus Est*
