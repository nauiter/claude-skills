---
name: audit-ai-design-slop
description: "Review a website, app, screenshot or mockup for generic AI-looking design and real UI defects, with evidence and a short fix list. Use when the user wants design feedback or an anti-slop review without edits."
---

# Audit AI design slop

A review, not a redesign. Find the few removals or corrections that help most, and leave the art direction alone. To apply the fixes, use [no-ai-design-slop](../no-ai-design-slop/SKILL.md).

## Limits
- Do not edit files.
- Do not guess whether AI made it, and do not give a slop score.
- Do not condemn a technique by itself. A gradient or a card can be right.
- Anything you did not see is unknown, not wrong.

## Steps
1. **Set the scope.** List the pages, states and screen sizes you can inspect. With only a screenshot, say that behavior was not checked.
2. **Name the goal.** Who is this page for, and what should they do on it? Findings are ranked against this.
3. **Look before reading code.** Note what draws the eye first, second and third. If the main action is not among them, that is a finding.
4. **Walk the main flow** with the mouse, then with the keyboard, then at 390 px.
5. **Check the details** against the matching sections of the [pattern library](../no-ai-design-slop/pattern-library.md).
6. **Group by cause.** Ten equal cards are one finding, not ten.
7. **Keep five to eight findings.** Leave the rest out, or in one line at the end.

## Two classes
- **Defect:** people cannot read, reach, understand or complete something.
- **Slop:** a decoration or template with no job.

A defect always ranks above slop at the same level of impact.

## Priority
| Level | Meaning |
|---|---|
| P0 | Blocks the main task, excludes people or shows false proof |
| P1 | Hurts understanding, trust or navigation |
| P2 | Repeated pattern that weakens hierarchy or identity |
| P3 | Small polish |

## Each finding needs
- **Where:** page, component and screen size.
- **Evidence:** what is visible, or the exact text.
- **Harm:** what it costs the visitor.
- **Fix:** remove first, correct second, replace only if removing loses something.

If you cannot write the harm in one sentence, drop the finding.

## Output

```md
## Verdict
Two sentences: the main problem and what to remove first.

## Checked
Pages, states and sizes seen. What was not seen.

## Findings
| # | Level | Class | Where | Evidence | Harm | Fix |
|---|---|---|---|---|---|---|
| 1 | P1 | Slop | Features, 1440 px | Nine equal cards with icon, title and one sentence | The feature that sells is lost | Lead with that feature, list the others |

## Keep
Up to three choices that work and should survive the cleanup.

## Start here
The one change with the largest effect.
```

The "Keep" section matters: it stops the next person from flattening what made the design good.

---
Adapted from [audit-ai-design-slop](https://github.com/MengTo/Skills/tree/e822e1e038c94172ed35ecf986c81249795bb7a8/agent-skills/ui/audit-ai-design-slop) by Meng To, [MIT](LICENSE). Changes: step-by-step review, goal and scope first, keyboard and phone pass, "Keep" section and simpler report.
