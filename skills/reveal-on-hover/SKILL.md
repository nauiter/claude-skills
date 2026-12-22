---
name: reveal-on-hover
description: "Reveal a second version of an image under the pointer through a soft brush, such as ink under color, before and after, or wireframe under render. Includes touch, keyboard and reduced-motion support."
---

# Reveal on hover

## Use it when
- Two aligned versions of the same picture tell a story: sketch and final, before and after, wireframe and render.

Skip it when the second image holds information everyone needs. Show both side by side instead.

## Prepare the images
1. Export both at the same size, with the same crop and the same transparent margin.
2. Overlay them at 50% opacity and check two distant points. If one is off, fix the export, not the CSS.
3. With transparent cutouts, make the top image opaque inside the shape, or the bottom one will show through.
4. Confirm that you have the right to use both images.

## Code

```html
<figure class="reveal">
  <img src="final.webp" alt="Steel hand, painted version" width="1200" height="900">
  <img class="reveal__top" src="sketch.webp" alt="" width="1200" height="900">
  <button type="button" aria-pressed="false">Show drawing</button>
</figure>
```

```css
.reveal { position: relative; margin: 0; --x: 50%; --y: 50%; --r: 0px; }
.reveal img { display: block; width: 100%; height: auto; }
.reveal .reveal__top {
  position: absolute;
  inset: 0;
  pointer-events: none;
  -webkit-mask-image: radial-gradient(circle var(--r) at var(--x) var(--y), #000 55%, transparent 100%);
  mask-image: radial-gradient(circle var(--r) at var(--x) var(--y), #000 55%, transparent 100%);
}
.reveal.is-open .reveal__top { -webkit-mask-image: none; mask-image: none; }
.reveal button { position: absolute; left: 12px; bottom: 12px; }
```

```js
export function initReveal(figure, { size = 0.16, ease = 0.18 } = {}) {
  const image = figure.querySelector("img"), button = figure.querySelector("button");
  const still = matchMedia("(prefers-reduced-motion: reduce)");
  const now = { x: 0, y: 0, r: 0 }, goal = { x: 0, y: 0, r: 0 };
  let raf = 0;

  function step() {
    raf = 0;
    const k = still.matches ? 1 : ease;
    let moving = false;
    for (const key of ["x", "y", "r"]) {
      now[key] += (goal[key] - now[key]) * k;
      if (Math.abs(goal[key] - now[key]) > 0.3) moving = true; else now[key] = goal[key];
      figure.style.setProperty(`--${key}`, `${now[key].toFixed(1)}px`);
    }
    if (moving) raf = requestAnimationFrame(step);
  }
  const queue = () => { raf ||= requestAnimationFrame(step); };

  function point(event) {
    const box = image.getBoundingClientRect();
    goal.x = event.clientX - box.left;
    goal.y = event.clientY - box.top;
    if (now.r < 1) { now.x = goal.x; now.y = goal.y; }
    goal.r = box.width * size;
    queue();
  }
  const leave = () => { goal.r = 0; queue(); };
  const toggle = () => button.setAttribute("aria-pressed", String(figure.classList.toggle("is-open")));

  figure.addEventListener("pointermove", point);
  figure.addEventListener("pointerdown", point);
  figure.addEventListener("pointerleave", leave);
  figure.addEventListener("pointercancel", leave);
  button.addEventListener("click", toggle);

  return () => {
    cancelAnimationFrame(raf);
    figure.removeEventListener("pointermove", point);
    figure.removeEventListener("pointerdown", point);
    figure.removeEventListener("pointerleave", leave);
    figure.removeEventListener("pointercancel", leave);
    button.removeEventListener("click", toggle);
  };
}
```

The button is the alternative for keyboard and screen reader users, so keep it visible. For an ink look, replace the gradient with a grayscale brush image that has transparent edges.

## If something looks wrong
- **The brush is away from the pointer:** a parent is scaled or rotated. Convert the coordinates or remove the transform.
- **A rectangle appears around the shape:** the top image lost its transparency.
- **The page does not scroll on touch:** something set `touch-action: none`. Remove it.

## Done when
- The edges of both images match at the corners and at the center.
- A tap, a mouse and the button all reveal the second image.
- Scrolling with a finger over the image still works.
- The `alt` text describes the picture, and the button says what it shows.

---
Adapted from [reveal-ink-on-hover](https://github.com/MengTo/Skills/tree/e822e1e038c94172ed35ecf986c81249795bb7a8/agent-skills/web-design/reveal-ink-on-hover) by Meng To, [MIT](LICENSE). Changes: works for any image pair, new code, image preparation checks, button for keyboard use and troubleshooting. The original artwork is not included.
