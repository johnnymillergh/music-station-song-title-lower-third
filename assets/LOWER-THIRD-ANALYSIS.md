# Music Station Lower Third — Reference Analysis & Enhancement Plan

**Date:** 2026-12-07
**Status:** Analysis only. The composition was not changed.
**Current composition:** `compositions/lower-third.html`, mounted by `index.html`
**References:** 11 frames from two Music Station broadcasts (2015-10-23 and 2019-09-13)

---

## 1. Summary

The reference is a **translucent faceted crystal slab** with a three-line white type stack. It is stable across four years of broadcasts: the same silhouette family, palette, edge treatment and typography appear in both 2015 and 2019.

The two most important structural facts are:

1. **The crystal width follows the text.** Short songs get a compact gem (~800 px); long titles or credits get a wide one (~1,100 px). Height stays roughly constant.
2. **The crystal is asymmetric and bottom-anchored.** It reads as a broken shard, not a centered badge. One dominant apex sits left of the text center, the right side stretches farther, and the bottom runs off-frame.

The current lower third already has the right concept — faceted crystal, blue/cyan palette, centered three-line text, bottom crop, node glints, subtle drift. The main gaps are **italic type, a navy instead of near-black text shadow, a fixed-width symmetric mesh, too many small facets and seams, a uniformly lavender fill, and an over-busy entrance/hold**.

---

## 2. What the references show

### 2.1 Source frames

2015-10-23 broadcast:

- `MUSIC STATION - 2015.10.23_..._3'29.654''.jpg` — 乃木坂46, long title, wide crystal
- `MUSIC STATION - 2015.10.23_..._27'30.391''.jpg` — ゲスの極み乙女。, compact crystal
- `MUSIC STATION - 2015.10.23_..._30'1.529''.jpg` — サカナクション, compact crystal over a blue-lit stage

2019-09-13 broadcast:

- `MUSIC STATION - 2019.09.13_..._3'27.409''.jpg` — ECHO / Little Glee Monster, compact crystal
- `MUSIC STATION - 2019.09.13_..._19'1.251''.jpg` — Vampire / IZ*ONE, compact crystal
- `MUSIC STATION - 2019.09.13_..._21'56.431''.jpg` — HIKAKIN & SEIKIN, compact crystal
- `MUSIC STATION - 2019.09.13_..._43'14.780''.jpg` and `..._43'15.300''.jpg` — 未来予想図II / ジェジュン, same hold half a second apart
- `MUSIC STATION - 2019.09.13_..._45'54.228''.jpg` — CAN YOU CELEBRATE? / Little Glee Monster
- `MUSIC STATION - 2019.09.13_..._78'21.344''.jpg` — 空の青さを知る人よ / あいみょん
- `MUSIC STATION - 2019.09.13_..._95'55.352''.jpg` — ナナナナナイロ / Perfume

Two of these frames (43'14.780 and 43'15.300) are effectively the same hold. Comparing them shows the graphic is almost static frame to frame — the hold is calm, with only very subtle shimmer. The karaoke caption in the 45'54 frame is a separate lower-third element and should not be copied into the song-title graphic. The top-left song/artist text and top-right programme text in the broadcasts are also separate overlays.

### 2.2 Measured crystal widths

| Song               | Visible crystal width | Notes                           |
| ------------------ | --------------------- | ------------------------------- |
| ECHO               | ≈ 800 px             | short title and credit          |
| オトナチック       | ≈ 800 px             | compact                         |
| 未来予想図II       | ≈ 780–850 px        | compact                         |
| 乃木坂46           | ≈ 1,130 px           | long title and long credit line |
| CAN YOU CELEBRATE? | ≈ 1,000–1,100 px    | long Latin title                |

The visible height is roughly 270–300 px in all cases, with the bottom cropped by the frame.

---

## 3. Shape and construction

### 3.1 Silhouette

- **6–7 visible outline points**, not a symmetric 12-gon.
- **One dominant apex** at roughly 35–40% of the crystal width.
- A **long top slope** runs from the apex down to a right shoulder.
- A **sharp left point** sits lower than the apex, giving the shard its diagonal left edge.
- The **right edge drops steeply** to the bottom.
- The **bottom is cut off by the frame**, so the gem appears anchored rather than floating.
- The **text stays centered in the frame** while the crystal is asymmetric around it. In the reference the apex is left of the title center and the right side reaches farther out.

### 3.2 Facets, seams and nodes

- **8–12 large facets**, typically triangles or quads, with **3–4 interior nodes**.
- Interior seams are **thin (~1 px) and fairly faint** (roughly 45–65% white).
- The **outer edge is the bright line**: about 2–3 px white, with a soft cyan bloom.
- Edge brightness is **not uniform**: the top-left edge and apex are brightest; the bottom-right edges are dimmer and dissolve.
- **3–6 key nodes** carry small white cores with cyan halos. Tiny 4-point star glints and dots appear along seams and near nodes.
- Large flat faces are what make it read as crystal; dense triangulation reads as a wireframe HUD instead.

### 3.3 Depth and brand

- The crystal reads as **two overlapping planes**: a front translucent panel and a subtly offset rear shard. This creates depth, especially on the right side in the ECHO frame.
- A **small M badge** appears inside the gem at mid-left in some frames (clearest in CAN YOU CELEBRATE?). It is not present in every frame, so it is optional. If used, it is a natural branding anchor and a natural origin for the entrance glint.
- The regular Music Station M bug remains at the bottom-right of the frame and is separate.

### 3.4 Text placement

- Three lines: **title**, **credit line**, **artist**.
- The title sits high in the gem and often grazes the top ridge; the crystal's top edge can run behind the title.
- There is more empty gem below the artist than above the title.
- The credit line is much smaller than the title and artist.
- The whole text block is horizontally centered.

---

## 4. Color scheme

The fills are translucent, so sampled pixels are composites of the crystal tint and whatever footage is behind it. Treat measured values as ranges, not flat brand colors.

### 4.1 Measured composite samples

| Role             | Samples from the references                        |
| ---------------- | -------------------------------------------------- |
| Ice / top facets | `#E1E5ED`, `#BABEC3`, `#A2AABE`, `#C7B7C4` |
| Upper faces      | `#9DA4BD`, `#9DA3AA`, `#7389CF`              |
| Mid azure        | `#6784BB`, `#6D6EAD`, `#466BAD`, `#4E5474` |
| Royal / lower    | `#265897`, `#374986`, `#13338D`, `#1C3B8B` |
| Deep indigo      | `#062975`, `#152D6E`, `#1E1A4B`              |
| Violet accent    | `#897EC5`, `#6D7CD3`, `#5B569B`              |
| Text             | white, with a near-black offset shadow             |
| Seams / glows    | white cores, cyan-white halos                      |

Some samples are warmed by skin tones or stage lighting behind the crystal (for example `#C7B7C4`, `#E1D6E2`, `#CABCCA`). Those are evidence of translucency, not a warm color in the graphic itself.

### 4.2 Suggested intrinsic palette

| Role                 | Suggested tint | Approx. opacity            |
| -------------------- | -------------- | -------------------------- |
| Ice / top highlight  | `#E8F3FF`    | 55–70%                    |
| Upper face           | `#AFC8EA`    | 40–55%                    |
| Mid azure            | `#6E97D6`    | 35–50%                    |
| Royal / lower        | `#2A55B8`    | 35–55%                    |
| Deep indigo / bottom | `#0B1E5E`    | 40–60%                    |
| Violet accent        | `#7A6FD0`    | 20–30% on 1–2 faces only |
| Outer seam           | `#FFFFFF`    | 80–100%                   |
| Inner seam           | `#FFFFFF`    | 45–65%                    |
| Glow / node halo     | `#86E6FF`    | 25–45%                    |
| Text fill            | `#FFFFFF`    | 100%                       |
| Text shadow          | `#04070F`    | 80–90%                    |

### 4.3 Key corrections against the current build

1. **The text shadow is navy, not black.** The current CSS uses `#1a1f5a` at `compositions/lower-third.html:9`. The reference uses a dense near-black shadow. Navy on a blue crystal reduces separation; black works over any background.
2. **The fill is too uniform.** The current faces sit mostly in the same blue/periwinkle range. The reference spans icy white at the top, royal blue in the middle and deep indigo at the bottom, with violet only as an accent.
3. **The crystal is more transparent than it looks.** The footage should stay clearly readable through the gem. Avoid stacking faces into one flat opaque wash.
4. **The cyan is a highlight, not the body color.** Cyan-white belongs on seams, nodes and one bright face; the body is blue.

---

## 5. Typography

| Property     | Reference                                                               | Current                                     |
| ------------ | ----------------------------------------------------------------------- | ------------------------------------------- |
| Style        | Upright, heavy, slightly tight                                          | Italic, 800 weight                          |
| Title size   | ≈ 72–80 px                                                            | 82 px                                       |
| Credit size  | ≈ 32–36 px                                                            | 42 px                                       |
| Artist size  | ≈ 64–72 px                                                            | 67 px                                       |
| Shadow       | Hard near-black offset, roughly 4–6 px, plus a thin dark keyline       | `3px 3px 0 #1a1f5a` plus a soft navy glow |
| Credit label | `作詞 作曲` set smaller, with a thin white keyline in the 2015 frames | Plain inline label                          |

Notes:

- **Remove the italic.** `#lt-title` at `compositions/lower-third.html:10` is `font-style:italic`; the show is upright. This is the single most obvious mismatch.
- Use a heavier weight (900/Black) and a slightly tighter line height.
- The credit line is the one clearly oversized element. Reducing it to 34–36 px brings it in line with the reference.
- The title/artist size ratio in the current build is already close to the reference; the bigger issue is style and shadow.
- The `作詞 作曲` label is distinguished by a thin white keyline in the 2015 frames. A subtle keyline or outlined pill immediately reads as "Music Station".
- Long Western credit lines should stay on one line by widening the gem or reducing only the credit size. Do not shrink the title to fit the credit.

---

## 6. Motion character

The reference entrance is a fast crystal build; the hold is calm.

- **Entrance:** the crystal assembles quickly (roughly under a second), there is a bright flash at full size, and the text appears. Edges draw, facets fill, a few nodes pop.
- **Hold:** very subtle. A few sparkles travel along seams, node glows breathe faintly, and the interior facets drift only slightly. The two frames half a second apart look almost identical.
- **Exit:** quick fade or shard collapse, roughly 0.3–0.4 s.

The current build is more "sci-fi HUD" than the show:

- expanding rings
- 16 rays
- 30 particles
- 24 neon halo/mid/streak strokes
- 8 dash-animated streak paths
- 10 drifting worm dots
- 16 vertex glows and 16 cores

That is over 100 ornament elements. The reference hold has maybe a dozen sparkles. The show's effect comes from the crystal geometry and the edge light, not from particle volume.

---

## 7. Current vs reference at a glance

| Property       | Reference                                 | Current                                 |
| -------------- | ----------------------------------------- | --------------------------------------- |
| Width          | 780–1,130 px, content-driven             | Fixed 1,240 px box; ≈ 1,086 px visible |
| Height         | ≈ 270–300 px                            | 280 px                                  |
| Position       | Bottom-anchored, bottom cropped           | Bottom-anchored, bottom cropped         |
| Outline points | 6–7                                      | 12 outline + 6 interior nodes           |
| Facets         | 8–12                                     | 26 (13 settle + 13 flash)               |
| Seams          | 12 bright outer, ≈ 6 faint inner         | 12 outer at 2.4 px + 26 inner at 1.6 px |
| Fill           | Icy top → royal → indigo, violet accent | Mostly uniform blue/periwinkle          |
| Depth          | Front panel + rear shard                  | Single flat plane                       |
| Text style     | Upright, heavy                            | Italic, 800                             |
| Text shadow    | Near-black offset                         | Navy offset + glow                      |
| Credit label   | Keyline in some frames                    | Plain                                   |
| Hold motion    | Calm, subtle shimmer                      | Dense particles/streaks/rings           |

### What already matches and should be kept

- The faceted crystal concept.
- The blue/cyan color family.
- The bottom crop.
- The centered three-line text stack.
- The node glints and small sparkles.
- The subtle facet drift.
- The quick text reveal.

---

## 8. Enhancement plan

### Tier 1 — biggest visual payoff

1. **Typography**

   - Remove italic; use upright 900/Black.
   - Title 78–82 px, credit 34–36 px, artist 68–72 px.
   - Credit label 26–28 px with a thin white keyline or subtle outlined pill.
   - Replace the navy glow with a near-black shadow: hard offset roughly 4–5 px, plus a 1 px dark keyline and a soft black blur at low opacity.
2. **Palette**

   - Rebuild the face colors around the measured gradient: icy white top, pale periwinkle upper faces, mid azure, royal blue lower, deep indigo bottom.
   - Use violet only on one or two accent faces.
   - Keep face opacity roughly 35–55%; make one face a brighter white-cyan highlight at 60–70%.
   - Keep the footage readable through the gem.
3. **Shape simplification**

   - Replace the 12-point outline with 6–7 points: left point, upper-left ridge, one apex, right shoulder, right edge, bottom-right off-frame, bottom-left off-frame.
   - Keep 8–12 facets and 3–4 interior nodes.
   - Outer edge 2.5–3 px white with cyan bloom; inner seams 0.8–1.2 px at 45–65%.
   - Remove the duplicate bright-face layer; animate per-face opacity instead.

### Tier 2 — structure and layout

4. **Adaptive width**

   - Measure the widest text line after layout, add roughly 160–220 px of padding, and build the crystal at that width.
   - Clamp to roughly 760–1,220 px; keep height at 280–300 px.
   - Keep the text centered in the frame and let the crystal be asymmetric around it.
   - Recompute the point grid at build time rather than animating width, so the render stays deterministic.
5. **Depth and brand**

   - Add one rear shard offset roughly 20–40 px, at 30–50% opacity.
   - Optionally add a small M badge at mid-left inside the gem, roughly 40–48 px, at 25–40% opacity. If used, the entrance glint can originate from it.
6. **Text placement**

   - Let the title sit high, grazing the top ridge.
   - Leave more empty gem below the artist than above the title.
   - Increase the gap between the credit line and the artist slightly.

### Tier 3 — motion and edge polish

7. **Entrance**

   - Facet build + one flash + text rise in roughly 0.6–0.9 s.
   - Text rises about 8 px while the blur clears.
   - Drop the expanding rings, rays, 30 particles, 24 neon strokes and streak runs.
8. **Hold**

   - 2–3 sparkle passes along seams.
   - A very subtle node pulse.
   - Keep the existing facet drift but reduce its amplitude.
9. **Exit**

   - 0.3–0.4 s fade with a slight upward drift, or a shard collapse toward the left point.
10. **Edge and sparkle detail**

    - Vary edge brightness: top-left and apex bright, bottom-right dimmer.
    - Replace some round dots with 4-point star glints.
    - Keep the ornament count in the range of roughly 20–30, not 100+.

---

## 9. Safe-zone note

The current artist line bottoms out around y ≈ 1036. The 80% title-safe line is y ≈ 972 (10% inset on a 1080 px frame). The reference also sits low, so this is a judgment call:

- Raise the whole text stack by roughly 60 px if strict title-safe compliance matters, or
- Treat the graphic as a deliberately edge-anchored lower third and keep the reference's low placement.

---

## 10. Implementation notes for a later build

- The text is HTML and the crystal is SVG. Compute the crystal width from the rendered text block, then set the SVG `viewBox` and polygon/line point grid to that width.
- Normalize the silhouette points against the computed width so the proportions stay stable as the gem grows or shrinks.
- Keep palette, opacity and shadow values in CSS variables so the look is easy to tune in Studio.
- Implement the edge-brightness falloff with per-edge stroke opacity, not a single uniform stroke.
- Keep the timing deterministic: no `Date.now()`, no unseeded randomness, no network calls. The current point-drift pattern already uses deterministic offsets and is suitable.
- After a build, run `npm run check` and snapshot the entrance, peak and hold frames before rendering.

---

## 11. Recommendation

Implement Tier 1 and Tier 2 first — they produce the largest visual improvement with the least motion risk. Tier 3 can follow as a polish pass once the new palette and geometry are approved.

No composition files were changed in producing this analysis.
