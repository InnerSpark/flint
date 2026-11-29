# 0007: A code text style in IBM Plex Mono

**Date:** 2026-11-29

**Status:** Accepted

**Ticket:** ASDS-113 (from AccessSpark AS-289)

## Context

The AccessSpark audit report shows CSS selectors and page paths
(`img.product-card__image`, `/products/trail-runner-2`). Set in body/sm they
read like body copy. Flint had no text style for code.

`--font-mono` was a list of device fonts, not one font:

- Apple: SF Mono. Apple's license does not allow embedding it in PDFs or shipping it off Apple platforms.
- Windows: nothing in the list matches, so it falls to `monospace`, usually Courier New.
- A server rendering a PDF: whatever that machine has installed.
- Figma: a text style needs one named font, so there is nothing to point it at.

GitHub's Primer uses the same kind of device list and ships no web font. That
works for a website but not for Figma or PDFs.

## Options

Tried first: `code/sm` in Open Sans SemiBold, no new font. Two independent
reviews (design critic, accessibility auditor) said fix first: inline code read
as bold emphasis, and in Open Sans capital I and lowercase l look the same, so
`li.Il1-item` reads as `li.ll1-item`.

Then eight open-license monos were rendered at 14px next to Open Sans in the
Figma library (a working page, removed once the choice was made; the chosen
style is on the Typography page). All eight are OFL-1.1. All of them
tell I, l and 1 and O and 0 apart. They split on double underscores, which BEM
selectors in audit reports use (`card__image`):

| Font | `__` | Notes |
|---|---|---|
| Atkinson Hyperlegible Mono | Joined into one line | Built for low-vision readers. 0.5px tracking barely helps |
| JetBrains Mono | Joined | `--` also joins once tracking is added |
| IBM Plex Mono | Two | IBM Carbon's code font. Full weight range |
| Fira Mono | Two | Regular, Medium, Bold only |
| Source Code Pro | Two | Looks thin next to Open Sans |
| Roboto Mono, Geist Mono | Not checked at zoom | |

A Flint-owned font (a patched Atkinson, renamed) was considered and declined:
we would maintain a font file, and designers would have to install it.

## Decision

IBM Plex Mono, unmodified.

- `fontFamily.mono` becomes `'IBM Plex Mono', ui-monospace, SFMono-Regular, Menlo, monospace`. Where Plex isn't loaded, the old device list takes over.
- `code/sm` (code: `codeSm`) is IBM Plex Mono Regular, 14px, line height 1.5, letter spacing 0. Same size and line height as body/sm, so it sits in running text without changing line rhythm.
- Colors use existing pairs, no new tokens: `text/default` on light surfaces, and `text/on-code` on `surface/code`. `check-contrast.mjs` now checks `text.onCode` on `surface.code` at 7:1 in all four modes and every brand. Lowest result across both pairs: 9.45:1.
- Flint does not ship the font files, as with Open Sans. The docs site loads `@fontsource/ibm-plex-mono` (400 and 600). Apps bundle `IBMPlexMono-Regular.ttf`.

## Risks

- **A second font family.** Every consumer that wants the real face has to load it.
- **iOS without the TTF** falls back to the system font, which is proportional, so code loses its look. The iOS guide says to bundle it.
- **Reserved Font Name "Plex".** We may not ship a modified Plex under that name. We don't modify it.
- **The docs site's existing mono text** (hex values, token names, code blocks) changes from the device mono to Plex. That is intended.
- **Paths can still wrap mid-path.** That is a layout rule (no break inside a path), owed separately by each surface, including the AccessSpark PDF template.
