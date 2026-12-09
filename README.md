# <img src="assets/Music%20Station%20Logo.png" alt="Music Station logo" height="56"> Music Station Song Title Lower Third

A HyperFrames project: a "Music Station" lower-third graphic layered over an 8-second clip. The lower-third itself lives in `compositions/lower-third.html` and is mounted by `index.html`.

## Requirements

- Node.js 22.19 or newer, with `npx` available.
- FFmpeg and FFprobe on `PATH`.
- Chrome/Chromium — preview, check and render drive it; the CLI downloads a headless build on first use if needed.
- PowerShell 5+ for `render-lower-third.ps1` (Windows).
- Network access on the first run: `npx` downloads the pinned HyperFrames CLI and headless Chrome, and the composition loads GSAP from a CDN.

There is no `npm install` step — the project has no local dependencies, and the scripts fetch the pinned CLI themselves.

Verify the toolchain:

```powershell
npx --yes hyperframes@0.10.12 doctor
```

## Quick start

1. Preview the full 8-second composition (foreground; `Ctrl+C` to stop):
   ```powershell
   npm run dev
   ```
2. Edit `index.html` to swap the source clip or change the text/timing variables; edit `compositions/lower-third.html` for the graphic itself.
3. Validate every change before rendering:
   ```powershell
   npm run check
   ```
4. Render the full composition:
   ```powershell
   npm run render
   ```

For a standalone transparent lower third to drop over other footage, use the script below.

## Lower-third render script

`render-lower-third.ps1` renders just the lower-third graphic on its own as a transparent ProRes 4444 MOV (60 fps), so it can be dropped over any footage. Text and timing are adjustable per song.

### Run it

From the project root, in PowerShell:

```powershell
.\render-lower-third.ps1
```

This writes `renders\lower-third.mov` (transparent background).

### Options

| Parameter | Default | What it does |
| --- | --- | --- |
| `-Title` | `Viva la Vida` | Song title (first line) |
| `-CreditLabel` | `作詞 作曲` | Small credit label |
| `-CreditNames` | `Berryman, Buckland, Champion, Martin` | Credit names |
| `-Artist` | `COLDPLAY` | Artist name |
| `-Delay` | `1.2` | Seconds before the entrance begins; also scales its speed (larger = slower, longer entrance) |
| `-Hold` | `4.5` | Seconds it stays after the reveal; the idle animation repeats in cycles across this time |
| `-Output` | `renders\lower-third.mov` | Where the MOV is saved |
| `-Resolution` | `1080p` | Output size preset (see below) |

### Timing

- `-Delay` sets both when the entrance begins and how fast it plays. The entrance pace scales with `-Delay` (relative to the 1.2 s default, clamped 0.6–3×), so a larger delay gives a slower, longer crystal build and text reveal.
- `-Hold` sets how long the graphic stays after the reveal. The idle motion — the interior-facet drift, node glow, and sparkle passes — repeats in cycles, so a longer hold plays more cycles rather than one stretched-out animation.

For a slower BPM song, raise `-Hold` to keep it on screen longer; raise `-Delay` to bring it in later (and slower). The rendered MOV starts at the entrance.

The full composition in `index.html` is fixed to the 8.01-second source clip and mounts the graphic for the same 8.01 s, so a `-Hold` that would run past the clip end is cut there. Use this script for longer holds.

### Resolution

`-Resolution` sets the output size. The lower third is 16:9, so use a 16:9 preset:

| Value | Size |
| --- | --- |
| `1080p` (default) | 1920 × 1080 |
| `1440p` | 2560 × 1440 |
| `4k` | 3840 × 2160 |

For 4K:

```powershell
.\render-lower-third.ps1 -Resolution 4k
```

### Example

```powershell
powershell -ExecutionPolicy Bypass -File .\render-lower-third.ps1 `
  -Title "Viva la Vida" `
  -CreditNames "Berryman, Buckland, Champion, Martin" `
  -Artist "COLDPLAY / Johnny Miller" `
  -Delay 3 -Hold 6 `
  -Resolution 4k `
  -Output "renders\lower-third-$(Get-Date -Format yyyyMMdd-HHmmss).mov"
```
