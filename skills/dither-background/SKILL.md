---
name: dither-background
description: "Create a dark monochrome background with large square pixels and visible ordered (Bayer) dithering. Use when a page needs a near-black dither field with slow, cloud-like masses behind a hero, framed UI or data."
---

# Dither background

## Use it when
- A dark interface needs atmosphere without colorful gradients.
- The pixels should be clearly visible, not read as film grain.

Skip it when the page already has video, 3D or another animated background.

## Target
- Near-black base, charcoal midtones, rare light highlights.
- One main bright mass, off-center, with edges fading to black.
- Slow drift. Never random noise that changes every frame.

## Steps
1. Add the canvas behind the content. It is decorative, so hide it from screen readers.
2. Paste the script. It paints **one canvas pixel per cell** and lets CSS enlarge it, so the browser fills thousands of values instead of drawing tens of thousands of rectangles.
3. Tune in this order: `cell`, `palette`, mass position, speed.
4. Check the text contrast over the brightest area, not over the average.

```html
<canvas class="dither" aria-hidden="true"></canvas>
```

```css
.dither {
  position: fixed;
  inset: 0;
  z-index: -1;
  width: 100%;
  height: 100%;
  background: #030303;
  image-rendering: pixelated;
  pointer-events: none;
}
```

The `z-index: -1` needs a parent without its own opaque background. If the page paints one, use `z-index: 0` here and `position: relative; z-index: 1` on the content.

```js
export function initDither(canvas, { cell = 7, fps = 20, speed = 1, palette } = {}) {
  const ctx = canvas?.getContext("2d");
  if (!ctx) return () => {};
  const colors = palette ?? [[3,3,3],[16,16,17],[34,35,37],[74,75,78],[168,169,171],[236,236,232]];
  const bayer = [0,8,2,10,12,4,14,6,3,11,1,9,15,7,13,5].map((v) => (v + 0.5) / 16);
  const still = matchMedia("(prefers-reduced-motion: reduce)");
  let cols = 0, rows = 0, image, raf = 0, last = -Infinity, visible = true;

  const clamp = (v) => Math.min(1, Math.max(0, v));
  const smooth = (a, b, v) => { const t = clamp((v - a) / (b - a)); return t * t * (3 - 2 * t); };
  const hash = (x, y) => { const v = Math.sin(x * 127.1 + y * 311.7) * 43758.5453; return v - Math.floor(v); };
  const noise = (x, y) => {
    const ix = Math.floor(x), iy = Math.floor(y), fx = x - ix, fy = y - iy;
    const ux = fx * fx * (3 - 2 * fx), uy = fy * fy * (3 - 2 * fy);
    return (hash(ix, iy) * (1 - ux) + hash(ix + 1, iy) * ux) * (1 - uy)
         + (hash(ix, iy + 1) * (1 - ux) + hash(ix + 1, iy + 1) * ux) * uy;
  };
  const cloud = (x, y) => noise(x, y) * 0.53 + noise(x * 2, y * 2) * 0.27 + noise(x * 4, y * 4) * 0.13 + noise(x * 8, y * 8) * 0.07;

  function draw(seconds) {
    const drift = seconds * 0.05 * speed, data = image.data;
    for (let y = 0, i = 0; y < rows; y++) {
      for (let x = 0; x < cols; x++, i += 4) {
        const nx = (x / cols - 0.5) * 2, ny = (y / rows - 0.5) * 2;
        const vignette = 1 - smooth(0.18, 1.15, Math.sqrt(nx * nx * 0.84 + ny * ny * 1.28));
        const wave = Math.sin(nx * 2.8 + ny * 1.2 + drift) * 0.18 + Math.sin(ny * 3.8 - nx * 1.4 - drift * 0.8) * 0.14;
        const ridge = smooth(0.38, 0.86, cloud(nx * 1.35 + drift * 0.3 + 5, ny * 1.35 - drift * 0.15 + 5) + wave);
        const mass = 1 - smooth(0.18, 0.98, Math.hypot(nx + 0.22, ny - 0.08));
        const level = clamp(ridge * vignette * 0.92 + mass * 0.18) * (colors.length - 1);
        const step = Math.min(colors.length - 1, Math.floor(level + bayer[(y % 4) * 4 + (x % 4)]));
        const [r, g, b] = colors[step];
        data[i] = r; data[i + 1] = g; data[i + 2] = b; data[i + 3] = 255;
      }
    }
    ctx.putImageData(image, 0, 0);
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
    cols = Math.max(1, Math.ceil(canvas.clientWidth / cell));
    rows = Math.max(1, Math.ceil(canvas.clientHeight / cell));
    canvas.width = cols;
    canvas.height = rows;
    image = ctx.createImageData(cols, rows);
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

In React, call it inside `useEffect` with a ref and return the cleanup: `useEffect(() => initDither(ref.current), [])`.

## If something looks wrong
- **Blurry pixels:** `image-rendering: pixelated` is missing.
- **Looks like TV static:** the cells are too small. Try `cell: 9`.
- **Everything is gray:** remove the lightest color from the palette.
- **Nothing shows:** the canvas has no size, or an opaque parent covers it.

## Done when
- The square pattern is visible at normal viewing distance.
- Text over the brightest area meets the contrast target.
- With reduced motion on, the background is a still image.
- Leaving the page stops the animation.

---
Adapted from [dither-background](https://github.com/MengTo/Skills/tree/e822e1e038c94172ed35ecf986c81249795bb7a8/agent-skills/web-design/dither-background) by Meng To, [MIT](LICENSE). Changes: rendering rewritten to one pixel per cell, frame limit, pause when hidden, live reduced-motion support, cleanup and troubleshooting.
