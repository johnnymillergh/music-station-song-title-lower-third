# Color Mismatch: Project Render vs Music Station Broadcast

**Date:** 2026-12-12  
**Status:** Analysis only. No composition files were changed.  
**Compared images:**

- `6712.png` — actual Music Station broadcast capture (1373 × 768)
- `EBEBC400FACCA27EE97E12D8234FD963.png` — current project render (1376 × 768)

The images are effectively the same scale, so the lower-third regions can be compared side by side.

---

## 1. What looks off

The render's crystal is **too dark, too blue-violet, and too flat** compared with the broadcast.

- The broadcast crystal reads as **lit cyan glass**: bright cyan/azure highlights sit over a deep blue body, with a soft bloom around the edges.
- The render reads as a **royal-blue/indigo panel with a sharp white wireframe**: the body is mid-to-dark blue, the seams are crisp and prominent, and there is no bright ice/cyan face during the hold.

The important part is that **the dark ends match reasonably well**. The mismatch is at the **bright end**:

| Face | Broadcast `6712.png` | Project render | Difference |
|---|---|---|---|
| Bright highlight | `#65A6F2` — hue 212°, sat 84%, light 67% | `#8AA3D2` — hue 219°, sat 44%, light 68% | ~7° more blue/violet, ~40 pts less saturated |
| Light face | `#98BEE5` — hue 210°, sat 60%, light 75% | `#799DD1` — hue 219°, sat 46%, light 68% | less cyan, less luminous |
| Mid body | `#4967A6` — hue 221°, sat 39%, light 47% | `#5670C4` — hue 226°, sat 48%, light 55% | more violet, lighter |
| Deep face | `#3C508E` — hue 225°, sat 41%, light 40% | `#415797` — hue 225°, sat 40%, light 42% | close |

At almost the same lightness (67–68%), the broadcast highlight is a vivid saturated cyan-blue, while the render's highlight is a muted periwinkle. The render's saturation range is compressed: its faces cluster around 40–48% saturation, while the broadcast spans roughly 39–84%. The broadcast also reaches 75% lightness; the render tops out around 68%.

**A single average color hides this.** Both crystals average to a similar mid-blue; the problem is the distribution and range of colors, not the mean.

---

## 2. Why it happens

### 2.1 The bright facets disappear during the hold

The near-white/cyan facet layer is present during the entrance flash and then faded to zero:

```js
entryTl.to("#lt-faces-bright",{opacity:0,duration:0.55,ease:"power2.inOut"},0.95)
```

`compositions/lower-third.html:331`

That layer (`compositions/lower-third.html:34–48`) contains the near-white/cyan faces:

- `rgba(230,248,255,.7)`
- `rgba(240,250,255,.8)`
- `rgba(235,240,255,.85)`
- `rgba(200,230,255,.65)`
- `rgba(170,225,250,.6)`

Once it reaches zero, the hold is left with only the mid-blue settle faces. The broadcast keeps one or two bright ice/cyan faces lit for the entire hold — that is what makes it read as glass rather than a solid blue panel.

**This is the largest single cause.**

### 2.2 The settle fill is too opaque and too blue

The base fill and settle faces:

```html
<polygon ... fill="rgba(50,100,230,.44)" />
```

`compositions/lower-third.html:19`

The settle faces at `compositions/lower-third.html:20–32` use fills such as:

- `rgba(130,170,245,.5)`
- `rgba(80,120,235,.44)`
- `rgba(90,130,235,.44)`
- `rgba(120,160,240,.52)`
- `rgba(170,200,250,.56)`
- `rgba(180,210,252,.56)`

These are all in the royal-blue/periwinkle range, roughly hue 220–226°. They produce a body that is more violet and less cyan than the broadcast. The alphas are also high enough that the crystal becomes fairly opaque, which pushes it toward a solid blue object instead of lit glass.

Commit `b3e8c61` raised these alphas from roughly `.3–.42` to `.44–.56`. That made the crystal more opaque and darker — the opposite of what the broadcast comparison calls for.

### 2.3 The background is doing half the work in the broadcast

The broadcast crystal is translucent over a **bright warm white/gold stage**. That bright base lifts the blue toward cyan-white and adds the glow around the edges.

The project render sits over a **dark gray keyboard**. The same translucent blue composites much darker and colder, and there is no bright background to shine through.

This means matching hex values alone will not reproduce the broadcast look on a dark plate. On dark footage, the crystal has to carry more of its own light: brighter cyan faces, retained ice facets, and a soft internal/outer bloom.

### 2.4 Secondary contributors

**Seams are too strong.**  
Outer seams are 2.4 px at `stroke-opacity: .8`; inner seams are 1.6 px at `.8` (`compositions/lower-third.html:49`). The neon halo/mid remain at `.35` / `.45` during the hold (`compositions/lower-third.html:352–355`). The sharp white/cyan wireframe raises local contrast and makes the blue body look darker and duller. The broadcast's interior seams are thinner, softer, and bloom into the fill.

**Text shadow is navy, not black.**  
```css
text-shadow: 3px 3px 0 #1a1f5a, 0 0 3px #1a1f5a;
```
`compositions/lower-third.html:9`

The navy shadow adds a blue cast and softens the white text. The broadcast uses a hard near-black offset, which keeps the type crisp against the crystal. This is secondary to the fill but contributes to the "pasted-on" feel.

**Proportions are wider and flatter.**  
At the compared scale, the render crystal is roughly 840 px wide by 180 px visible tall; the broadcast crystal is roughly 730 px wide by 225 px visible tall. The render is about 15% wider and about 20% flatter, so the dark blue mass dominates the frame and there is less room for bright facets. (An earlier rough estimate of 1.5× wider was too high; the corrected measurement is ~15%.)

**Sharpness.**  
The render is razor-sharp vector over a compressed video; the broadcast has capture softness and visible bloom. Some of the "look" gap is edge treatment, not only hue.

---

## 3. What would move it toward the broadcast

Priority order:

1. **Keep bright facets in the hold.** Do not fade `#lt-faces-bright` all the way to zero. Keep the group at roughly `.3–.45`, with one near-white face at `.5–.65` and one or two cyan faces at `.25–.4`. This alone restores the missing highlight range.
2. **Shift the highlights from periwinkle to cyan.** Target bright faces in the range `#7FC4FF`–`#B8E6FF` (hue roughly 205–212°, high saturation), not `#8AA3D2` (hue 219°, 44% saturation). Keep the deep indigo bottom as-is; the dark end already matches.
3. **Lighten and cool the mid/light faces.** Target hold mid faces around `#8FB8DF`–`#A8C8E8`, with a hue near 210–215° rather than 225°.
4. **Reduce effective opacity by roughly 15–20%.** Lower the base from `.44` toward `.32–.36` and the settle faces from `.44–.56` toward `.32–.44`, so more of the plate reads through and the fill does not go dark.
5. **Thin and fade the seams.** Outer 2–2.5 px; inner 0.8–1.2 px at `.45–.6`; let the neon halo/mid fall back to roughly `.1–.2` after the entrance. Add a soft cyan-white outer bloom so the crystal melts into the background like the broadcast.
6. **Use a near-black text shadow.** `#04070F`, hard offset ~4–5 px, with a thin dark keyline. Remove the navy glow.
7. **Tighten the proportions.** Reduce the crystal width toward roughly 760–900 px for this content, and/or raise the top edge so it is slightly taller and more compact. The broadcast gem is not a wide flat panel.
8. **Add internal light if the plate stays dark.** A subtle top-to-bottom white/cyan luminance gradient, or one or two screen/lighten faces, keeps the crystal luminous without depending on the background.
9. **Optionally grade the plate.** If the final background remains the dark keyboard, a slight lift and warm bias in the footage will give the blue crystal more contrast. Do not rely on this alone; the graphic should still carry its own highlight.

---

## 4. Verification plan after a fix

1. Snapshot the hold at the same moment used for this comparison (for example `npx hyperframes snapshot --at 5.5`).
2. Crop the same lower-third region and sample the same facet positions.
3. Check for at least one face in the **hue 205–215°, saturation 60–85%, lightness 65–75%** range.
4. Check that the mid body is no longer dominated by hue 225–226° at 55–60% lightness.
5. Confirm that one near-white/cyan face is visible during the hold, not just during the entrance flash.
6. Run `npm run check`.
7. Look at the frame before replying — a passing check does not show color.

---

## 5. Files and lines referenced

| File | Line | What it controls |
|---|---|---|
| `compositions/lower-third.html` | 9 | Text shadow (`#1a1f5a`) |
| `compositions/lower-third.html` | 19 | Base crystal fill `rgba(50,100,230,.44)` |
| `compositions/lower-third.html` | 20–32 | Settle face fills and alphas `.44–.56` |
| `compositions/lower-third.html` | 34–48 | Bright facet layer (near-white/cyan) |
| `compositions/lower-third.html` | 49 | Seam stroke opacity `.8` |
| `compositions/lower-third.html` | 331 | Bright facet layer fade-to-zero |
| `compositions/lower-third.html` | 352–355 | Neon halo/mid hold opacity |

No composition files were changed in producing this analysis.
