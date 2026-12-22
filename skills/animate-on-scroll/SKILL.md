---
name: animate-on-scroll
description: "Reveal elements when they enter the screen, using IntersectionObserver and CSS with no library. Use for scroll reveals, staggered cards or section entrances in plain HTML, React or Tailwind."
---

# Animate on scroll

## Choose first
| Need | Use |
|---|---|
| An element appears once | This skill |
| Progress tied to the scroll position | [scroll-word-reveal](../scroll-word-reveal/SKILL.md) or a scroll timeline |
| Explain a state change | A transition on the state, not on scroll |

Animate the few elements that set the reading order. When every block fades in, nothing stands out.

## Rules
- Content is visible by default. The hidden state exists only after the script runs, so a script failure never hides the page.
- Never animate the main headline of the first screen: it delays the largest paint.
- Animate only `opacity` and `transform`. Large blurs are expensive on phones.
- Reduced motion shows the final state at once.

## Code

```css
.reveal-ready [data-reveal] {
  opacity: 0;
  transform: translateY(24px);
  transition: opacity .6s ease-out, transform .6s ease-out;
  transition-delay: calc(var(--i, 0) * 80ms);
}
.reveal-ready [data-reveal].is-in { opacity: 1; transform: none; }

@media (prefers-reduced-motion: reduce) {
  .reveal-ready [data-reveal] { opacity: 1; transform: none; transition: none; }
}
```

```js
export function initReveal(root = document.documentElement, { once = true } = {}) {
  if (!("IntersectionObserver" in window)) return () => {};
  const items = [...root.querySelectorAll("[data-reveal]")];
  const io = new IntersectionObserver((entries) => {
    for (const { target, isIntersecting } of entries) {
      if (isIntersecting) {
        target.classList.add("is-in");
        if (once) io.unobserve(target);
      } else if (!once) {
        target.classList.remove("is-in");
      }
    }
  }, { rootMargin: "0px 0px -10% 0px" });

  root.classList.add("reveal-ready");
  items.forEach((el) => io.observe(el));
  return () => { io.disconnect(); root.classList.remove("reveal-ready"); };
}
```

```html
<section>
  <article data-reveal style="--i:0">...</article>
  <article data-reveal style="--i:1">...</article>
</section>
```

React: put a ref on the section and use `useEffect(() => initReveal(ref.current), [])`. If a list loads later, run it again when the data arrives.

## Tune
- Distance: 12 to 32 px. Duration: 0.4 to 0.7 s.
- Stagger: up to 6 items. Beyond that, reveal the group together.
- `once: false` replays on every entry. Keep it for demonstrations.

## If something fails
- **Never appears:** an ancestor has `overflow: hidden` with no height, or the element was added after the script ran.
- **Flashes before hiding:** the script loads too late. Leave out the elements of the first screen.
- **Sideways scroll appears:** use a vertical offset, or `overflow-x: clip` on the section.

## Done when
- With JavaScript off, everything is readable.
- With reduced motion on, nothing moves.
- Keyboard focus never lands on an invisible element.
- A fast jump to the end of the page leaves no blank block.

---
Adapted from [animation-on-scroll](https://github.com/MengTo/Skills/tree/e822e1e038c94172ed35ecf986c81249795bb7a8/agent-skills/web-design/animation-on-scroll) by Meng To, [MIT](LICENSE). Changes: new code with working repeat mode, visible content without JavaScript, reduced motion, stagger, React usage and cleanup.
