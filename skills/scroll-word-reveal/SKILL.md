---
name: scroll-word-reveal
description: "Reveal a headline, quote or manifesto word by word as the reader scrolls, keeping links, emphasis, line wrapping and screen reader text intact. Use when scrolling should set the reading pace."
---

# Scroll word reveal

## Use it when
- One short passage (10 to 60 words) deserves the reader's full attention.

Skip it for body text, instructions, prices or anything people need to find fast. Use it once per page.

## Steps
1. Write the sentence as normal HTML, with real links and emphasis.
2. Add `data-word-reveal` and the script. It wraps the words without touching the tags around them.
3. Set the reading distance with the `start` and `end` options.
4. Run the checks below with a link and an `<em>` inside the text.

```html
<p data-word-reveal>Motion should <em>explain</em> the next state, not <a href="/work">decorate</a> it.</p>
```

```css
[data-word-reveal] .word { opacity: calc(.2 + .8 * var(--p, 1)); }
@media (prefers-reduced-motion: reduce) { [data-word-reveal] .word { opacity: 1; } }
```

```js
// start and end: where the top of the text sits in the viewport (1 = bottom edge, 0 = top edge).
export function initWordReveal(el, { start = 0.85, end = 0.3, overlap = 4 } = {}) {
  const walker = document.createTreeWalker(el, NodeFilter.SHOW_TEXT);
  const nodes = [], words = [], originals = [];
  while (walker.nextNode()) nodes.push(walker.currentNode);

  for (const node of nodes) {
    if (!node.data.trim() || node.parentElement.closest("script,style,[data-no-split]")) continue;
    const group = document.createElement("span");
    for (const part of node.data.split(/(\s+)/)) {
      if (!part) continue;
      if (/^\s+$/.test(part)) { group.append(part); continue; }
      const span = document.createElement("span");
      span.className = "word";
      span.textContent = part;
      group.append(span);
      words.push(span);
    }
    node.replaceWith(group);
    originals.push([group, node]);
  }

  let raf = 0;
  const clamp = (v) => Math.min(1, Math.max(0, v));
  function paint() {
    raf = 0;
    const top = el.getBoundingClientRect().top / innerHeight;
    const progress = clamp((start - top) / (start - end)) * (words.length + overlap);
    words.forEach((word, i) => word.style.setProperty("--p", clamp((progress - i) / overlap).toFixed(3)));
  }
  const queue = () => { raf ||= requestAnimationFrame(paint); };
  addEventListener("scroll", queue, { passive: true });
  addEventListener("resize", queue);
  paint();

  return () => {
    cancelAnimationFrame(raf);
    removeEventListener("scroll", queue);
    removeEventListener("resize", queue);
    originals.forEach(([group, node]) => group.replaceWith(node));
  };
}
```

The words are inline and the spaces stay as text, so lines wrap as before. Do not set `display: inline-block` with overflow masks unless you test long words and zoom.

In React, render the text once and keep it static: the script changes the DOM inside that element. Run it in `useEffect` and return the cleanup.

## Tune
- `overlap`: how many words fade at the same time. 1 is mechanical, 4 to 8 reads naturally.
- Longer text needs more distance: lower `end`, or place the text in a taller sticky section.
- The passage must finish before it leaves the screen, including on a phone.

## Avoid
- Typing cursors and random delays.
- Splitting by line: it breaks on resize and zoom.
- Starting so faint that a reader who stops halfway cannot read the sentence.

## Done when
- Links work and emphasis keeps its style.
- The text reads correctly with JavaScript off and with reduced motion on.
- At 390 px wide and at 200% zoom, wrapping matches the plain version.
- Scrolling back up works, and cleanup restores the original HTML.

---
Adapted from [scroll-scrubbed-word-reveal](https://github.com/MengTo/Skills/tree/e822e1e038c94172ed35ecf986c81249795bb7a8/agent-skills/web-design/scroll-scrubbed-word-reveal) by Meng To, [MIT](LICENSE). Changes: complete script with no library, word overlap, cleanup that restores the HTML, React notes and shorter rules.
