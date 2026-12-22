---
name: atmosphere-background
description: "Create a dark background with soft vertical folds of light that drift slowly and glow toward one corner or the lower edge. Use for a cinematic hero, music, product or portfolio page that needs mood without illustration."
---

# Atmosphere background

## Use it when
- The page needs depth and mood behind little text.
- The brand has one accent color that can tint the light.

Skip it behind long reading, dense tables or another moving background.

## Target
- Near-black base with tall, blurred folds, like light on a curtain.
- One bright area only: a corner or the lower edge.
- Movement you notice after a few seconds, not at first glance.

## Steps
1. Take the accent from the design tokens. Without one, ask, or use a cool blue and say so.
2. Choose the focus: the opposite side from the headline.
3. Add the canvas and the script below.
4. Tune in this order: `focus`, `folds`, `strength`, `speed`.
5. Check the text contrast with the glow at its strongest.

```html
<canvas class="atmosphere" aria-hidden="true"></canvas>
```

```css
.atmosphere {
  position: absolute;
  inset: 0;
  z-index: 0;
  width: 100%;
  height: 100%;
  pointer-events: none;
}
```

Give the parent `position: relative` and the content `position: relative; z-index: 1`.

```js
export function initAtmosphere(canvas, {
  color = [70, 130, 190], base = "#05070b", folds = 9, focus = 0.8, strength = 0.5, speed = 1, fps = 30,
} = {}) {
  const ctx = canvas?.getContext("2d");
  if (!ctx) return () => {};
  const still = matchMedia("(prefers-reduced-motion: reduce)");
  const rgba = (a) => `rgba(${color.join(",")},${a})`;
  let w = 1, h = 1, raf = 0, last = -Infinity, visible = true;

  function draw(t) {
    ctx.globalCompositeOperation = "source-over";
    ctx.fillStyle = base;
    ctx.fillRect(0, 0, w, h);
    ctx.globalCompositeOperation = "screen";
    for (let i = 0; i < folds; i++) {
      const home = (i + 0.5) / folds;
      const x = (home + Math.sin(t * 0.11 * speed + i * 1.9) * 0.05) * w;
      const width = (0.13 + 0.05 * Math.sin(i * 2.3)) * w;
      const near = Math.exp(-(((home - focus) / 0.38) ** 2));
      const pulse = 0.85 + 0.15 * Math.sin(t * 0.17 * speed + i);
      const alpha = strength * (0.12 + 0.88 * near) * pulse;
      const across = ctx.createLinearGradient(x - width, 0, x + width, 0);
      for (let s = 0; s <= 8; s++) across.addColorStop(s / 8, rgba(alpha * Math.sin((s / 8) * Math.PI) ** 2));
      ctx.fillStyle = across;
      ctx.fillRect(x - width, 0, width * 2, h);
    }
    const glow = ctx.createRadialGradient(focus * w, h, 0, focus * w, h, Math.max(w, h) * 0.6);
    glow.addColorStop(0, rgba(strength * 0.7));
    glow.addColorStop(1, rgba(0));
    ctx.fillStyle = glow;
    ctx.fillRect(0, 0, w, h);

    ctx.globalCompositeOperation = "multiply";
    const fade = ctx.createLinearGradient(0, 0, 0, h);
    fade.addColorStop(0, "#1a1a1a");
    fade.addColorStop(1, "#fff");
    ctx.fillStyle = fade;
    ctx.fillRect(0, 0, w, h);
  }

  function frame(now) {
    raf = requestAnimationFrame(frame);
    if (now - last < 1000 / fps) return;
    last = now;
    draw(now / 1000);
  }

  function update() {
    cancelAnimationFrame(raf);
    draw(performance.now() / 1000);
    if (visible && !document.hidden && !still.matches) raf = requestAnimationFrame(frame);
  }

  function resize() {
    // The image is soft, so half resolution looks the same and costs less.
    w = canvas.width = Math.max(1, Math.round(canvas.clientWidth / 2));
    h = canvas.height = Math.max(1, Math.round(canvas.clientHeight / 2));
    update();
  }

  const sizes = new ResizeObserver(resize);
  const views = new IntersectionObserver(([entry]) => { visible = entry.isIntersecting; update(); });
  resize();
  sizes.observe(canvas);
  views.observe(canvas);
  document.addEventListener("visibilitychange", update);
  still.addEventListener("change", update);

  return () => {
    cancelAnimationFrame(raf);
    sizes.disconnect();
    views.disconnect();
    document.removeEventListener("visibilitychange", update);
    still.removeEventListener("change", update);
  };
}
```

## If something looks wrong
- **Hard columns:** fewer folds, or a wider `width`.
- **Washed out:** lower `strength` before touching the text color.
- **Looks flat:** move `focus` closer to an edge (0.1 or 0.9).
- **Visible color bands:** add a very light static grain above the canvas.

## Avoid
- Several accent colors at once.
- Fast pulsing or flicker.
- The same glow in every section of the page.

## Done when
- One area is clearly brighter than the rest.
- The headline reads well during the whole movement.
- With reduced motion on, a still frame remains.
- The animation stops off screen and on unmount.

---
Adapted from [atmosphere-background](https://github.com/MengTo/Skills/tree/e822e1e038c94172ed35ecf986c81249795bb7a8/agent-skills/web-design/atmosphere-background) by Meng To, [MIT](LICENSE). Changes: new working canvas code, options, performance limits, reduced motion, troubleshooting and acceptance checks.
