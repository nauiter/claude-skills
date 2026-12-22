---
name: no-ai-design-slop
description: "Prevent and remove generic AI-looking design while building or changing websites, apps and UI code. Use during any interface work or for an explicit cleanup. Keeps the chosen art direction instead of forcing a neutral redesign."
---

# No AI design slop

Slop is not a color, a font or a card. It is a choice made by reflex instead of for the product. Judge the visible result, never who or what made it.

For a review without edits, use [audit-ai-design-slop](../audit-ai-design-slop/SKILL.md).

## Before designing
1. Read the project's tokens, components, screenshots and design notes.
2. Write one line for each: product, audience, main task, main action.
3. Write the visual idea in one sentence. If it would fit any other product, rewrite it.
4. Keep earlier decisions unless the user asked for a redesign.

Without a design system, define a small one first: type roles, spacing steps, palette, radius, borders, motion.

## The swap test
Change the logo and the product name in your head. If the section still works for an unrelated company, it is generic. Fix it with something only this product has: a real screen, a real number with a source, a real object, the way its customers talk.

## Signs worth checking
One sign alone proves nothing. Three in the same section usually share one cause.

| Sign | Usual fix |
|---|---|
| Small spaced uppercase label above every heading | Delete it. The heading already does the job |
| Purple to blue gradient, or cyan glow on black | Use the product's color, with one role |
| Icon, title and sentence repeated in equal cards | Show the most important item larger, turn the rest into a list |
| Cards inside cards | Use spacing and dividers |
| Hero, logos, metrics, features, testimonials, FAQ, in that order | Choose sections from what the buyer needs to decide |
| Every block fades in on scroll | Animate one moment |
| Pulsing dot on a status that never changes | Static text |
| Invented customers, ratings, dashboards | Remove them, or mark them clearly as placeholders |

The full list is in [pattern-library.md](pattern-library.md). Read only the sections that match the work.

## Removal test
For each suspect element:
1. Say what job it does.
2. Imagine the page without it. If nothing is lost, delete it.
3. If something is lost, make the smallest fix with the existing system.
4. Do not add a new effect to make up for the one removed.

## Gates before finishing
- **Hierarchy:** one focal point per screen and one clear main action.
- **States:** hover, focus, loading, empty, error, disabled and selected exist where the flow needs them.
- **Real content:** a long name, a missing image and a translated label do not break the layout.
- **Sizes:** checked at 390, 768 and 1440 px, with no clipping or sideways scroll.
- **Access:** contrast, visible focus and reduced motion work.
- **Truth:** no invented proof.

Look at the rendered page. Source code alone does not count as checked.

## Limits
- Small edit: fix the requested part, do not audit the whole site.
- Do not replace a bold choice with a fashionable neutral one.
- Do not change fonts, palette or layout beyond what was asked.
- Keep useful density, humor and asymmetry.

## Report
List what was removed or corrected and why, plus what you could not check. No scores and no guesses about AI authorship.

---
Adapted from [no-ai-design-slop](https://github.com/MengTo/Skills/tree/e822e1e038c94172ed35ecf986c81249795bb7a8/agent-skills/ui/no-ai-design-slop) by Meng To, [MIT](LICENSE). Changes: shorter workflow, swap test, table of signs and fixes, content and viewport gates.
