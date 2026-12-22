---
name: ui-prompt-spec
description: "Turn a vague idea into a precise UI prompt for an image model or a coding agent, covering goal, layout, type, color, states, exact copy and limits. Use when generated interfaces come out generic or inconsistent."
---

# UI prompt spec

Prompt like a design system, not like a wish. "Modern and clean" gives the model nothing to decide with. "One accent, 6 columns, headline at 64 px" does.

## Steps
1. Ask only what blocks the spec: audience, main action, brand constraints and output (image or code). Assume the rest and list the assumptions.
2. Fill in the spec below. Delete the lines that do not apply.
3. Generate once and judge layout, hierarchy and copy before style.
4. Change **one variable per round**, and say which one.
5. When a version is approved, save the spec next to it. It is now the reference for the next screen.

## Spec

```text
GOAL
Screen and purpose:
Audience:
The one action:
How we know it works:

OUTPUT
Image or code:
Size, or breakpoints:
Stack, if code:

LAYOUT
Grid and margins:
Position of each block:
Reading order: 1, 2, 3

TYPE
Families and weights:
Sizes for title, body and label:

COLOR AND SURFACE
Background, text, one accent (hex):
Border, shadow, texture:

STATES (code only)
Loading, empty, error, disabled, focus:
Phone behavior:
Reduced motion:

COPY (use exactly this text)
Title:
Support:
Button:

KEEP FIXED
CHANGE THIS ROUND

AVOID
Extra text, invented logos or numbers, ...
```

## Weak and strong lines
| Weak | Strong |
|---|---|
| Modern hero | Headline left on 7 columns, product screenshot right, cropped at the bottom edge |
| Nice colors | Background #0E1116, text #F2F2EE, accent #FF6A3D only on the button |
| Make it pop | The price is the largest element after the headline |
| Responsive | Under 640 px the image goes below the button |

## Text in generated images
Models misspell. For anything with more than a few words, generate the image with an empty area and add the text later in the design tool or in HTML.

## References
- Say what to take from each one: spacing, contrast, material or crop.
- Do not ask for a copy of another brand's layout, logo or artwork.

## If the result is still generic
1. Check whether the spec has real copy. Placeholder text produces placeholder design.
2. Check whether two instructions conflict, such as "minimal" with eight sections.
3. Replace adjectives with numbers or positions.
4. Remove half of the effects.

## Done when
- Someone else could rebuild the screen from the spec alone.
- There is one main action and one accent.
- The copy is final, or marked as a draft.

---
Adapted from [design-first-ui-prompting](https://github.com/MengTo/Skills/tree/e822e1e038c94172ed35ecf986c81249795bb7a8/agent-skills/ui/design-first-ui-prompting) by Meng To, [MIT](LICENSE). Changes: new spec with states, breakpoints and fixed or changing parts, weak and strong examples and recovery steps.
