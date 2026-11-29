# Accessibility audit

**Standard:** WCAG 2.2. Text is held to AAA (7:1) in every mode. Non-text is held
to 3:1 in light and dark, and to 4.5:1 with Increase Contrast.

**Published target:** WCAG 2.2 AA. The internal bar is higher than the published
claim on purpose. See "Conformance summary".

**Last reviewed:** 2026-11-29, against v1.21.0.

## What to re-test after each change

Newest first. Automated guards cover the token layer; this section is the manual
work they cannot do.

### Unreleased: code/sm text style (ASDS-113)

- **Web:** at 200% zoom and 400% reflow, a long path in `code/sm` wraps without overlapping. Check it reads as one item where it breaks at a hyphen.
- **iOS:** `.flintText(Flint.Typography.codeSm)` scales to AX5 and the line spacing holds.
- **Screen readers:** paths and selectors are read as written. Nothing in the style changes this; spot-check one in VoiceOver.
- **Font:** with IBM Plex Mono loaded, check `__` shows as two underscores and I, l, 1, O and 0 are distinct at 14px, on screen and in a printed PDF. On iOS, check the app bundles `IBMPlexMono-Regular.ttf` (without it, code falls back to the proportional system font).
- **Docs site:** every mono text (hex values, token names, code blocks) now uses Plex. Spot-check the Color page and the token explorer at 200% zoom.

### v1.20.0: Increase Contrast (2026-11-28)

- **iOS:** Turn on Settings, Accessibility, Display and Text Size, Increase Contrast, in light and dark. Check that card edges, dividers and alert edges are clearly visible. A selected row should be a solid fill with a readable label, and switch tracks and the thumb should read in both positions. Check `FlintChoiceMenu`'s card edge with Increase Contrast off too.
- **macOS:** Turn on System Settings, Accessibility, Display, Increase contrast, and run the same checks.
- **Web:** Emulate `prefers-contrast: more` (Chrome DevTools, Rendering) on `tokens.css` and `tokens.media.css`, in light and dark. Check:
  - A dark section inside a light page, and the reverse.
  - `data-contrast="more"` on a preview frame.
  - Cards built with `a.flint-card` or `button.flint-card`: edge, hover and focus ring.
- **Not yet checked on a device:** the Swift trait and appearance code was generated and checked as text here, not compiled. The macOS CI job compiles it.
- **Platform-owned UI:** Liquid Glass bars and sheets get their Increase Contrast edge from the system. Report anything wrong there as a platform issue.

### v1.21.0: Hamhop and watchOS (2026-11-28)

- **watchOS:** not yet compiled. Build `FlintHamhop` for a Watch target before
  release. On watchOS every colour is its dark value, `Flint.UIColors` is left
  out, and the iPhone-only components are behind `#if !os(watchOS)`.
- **Hamhop accent:** the orange is `action.secondary` and never text. Check it
  is not used for a label anywhere, in all four modes.

## Standing setup

Where the measurements come from.

- **Contrast**: `scripts/check-contrast.mjs`, every build via `build-all.mjs`.
  Runs every pair in all four modes, and fails if a pair is weaker with Increase
  Contrast than without it, or if muted text does not move toward default text.
- **Colour vision**: `scripts/check-cvd.mjs`. Protanopia, deuteranopia and
  tritanopia (Machado, Oliveira and Fernandes 2009, full severity), measured in
  OKLab, across all four modes. Grayscale is reported, not enforced.
- **Cross-platform parity**: `scripts/check-parity.mjs`. CSS, shadcn, MUI and
  Swift must all resolve to the value `tokens.json` gives, in all four modes,
  and every Increase Contrast CSS block must set the same variables.
- **Component rules**: `scripts/check-components.mjs`, including the motion
  guard that refuses `--ease-emphasis` on dialogs, drawers, sheets, overlays and
  layout selectors.
- **Density invariant**: in `check-contrast.mjs`. Density may vary only `inset`
  and `gap`, so a compact layout cannot shrink a touch target below 2.5.8. See
  [0006-density-is-spacing-only.md](decisions/0006-density-is-spacing-only.md).
- **Figma**: `scripts/figma-sync.mjs` generates the Figma colour variables from
  the built tokens. `npm run check` fails if the generated plan is stale, and
  `--verify` reads the library back and compares it to code. See
  [0002-figma-generated-from-code.md](decisions/0002-figma-generated-from-code.md).
- **Docs site and workbench**: `docs/scripts/verify.mjs`, Playwright plus
  axe-core. Runs `wcag2a`, `wcag2aa`, `wcag21a`, `wcag21aa`, `wcag22aa` in light
  and dark, checks for sideways scroll at 375px and 320px, checks for CSP
  violations, then opens the collapsed component sections, waits for the
  side-by-side benches to hydrate, and runs axe again.
- **Screen readers**: VoiceOver (macOS, iOS, watchOS) and NVDA (Windows). Every
  component docs page states the expected announcement.

### Modes and brands

Four colour modes, all measured: **light, dark, lightContrast, darkContrast**.
The contrast modes follow the system setting (Increase Contrast on iOS and
macOS, `prefers-contrast: more` on the web). See
[0001-increase-contrast.md](decisions/0001-increase-contrast.md).

Seven brands are checked: the `flint` base plus `accessspark`, `hamhop`,
`innersparkmedia`, `squadhop`, `studio`, `tubhop`. A brand overrides only the
colours it owns. If a brand sets a light or dark token that Increase Contrast
also changes, the build fails unless the brand supplies the contrast value too,
so no brand can quietly skip the higher bar.

## Results

From `dist/contrast.json` at v1.21.0. 612 pairs, 153 in each of the four modes.

| Date | Scope | Criterion | Result | Notes |
|---|---|---|---|---|
| 2026-11-29 | All pairs, all four modes | 1.4.3, 1.4.6, 1.4.11 | Pass | 566 required pairs, **0 failing** |
| 2026-11-29 | Text pairings | 1.4.6 (AAA, 7:1) | Pass | 308 pairs. Floor 7.09:1 in light and lightContrast, 7.52:1 in dark and darkContrast |
| 2026-11-29 | Control edges, focus rings, UI, selected surfaces | 1.4.11 | Pass | 132 control, 28 focus, 68 ui, 8 selected |
| 2026-11-29 | Chart palette, 5 series | 1.4.1 | Pass | Distinguishable under all three CVD simulations in all four modes |
| 2026-11-29 | CSS, shadcn, MUI, Swift | Value parity | Pass | All four modes, all 7 brands |
| 2026-11-29 | Figma colour variables | Drift | Pass | Generated plan matches tokens; 1,608 semantic values matched on the last apply |
| 2026-11-29 | Docs site, all pages | WCAG 2.2 A and AA via axe | Pass | Light and dark, benches expanded |
| 2026-11-29 | Docs site, 320px and 375px | 1.4.10 reflow | Pass | No sideways scroll |

46 pairs are advisory rather than required, and 33 of those do not meet their
nominal threshold. Every one is a disabled control (exempt under 1.4.3) or a
decorative edge that is never the sole boundary of a control. See Exceptions.

### Fixed and verified

| Version | Scope | Criterion | Notes |
|---|---|---|---|
| v1.20.0 | Card edge on the page, light | 1.4.11 | Was **1.18:1**. Increase Contrast moves `border.default` from gray.200 to gray.500, giving 4.55:1. Found by two TubHop reviews where turning on Increase Contrast changed nothing at all |
| v1.20.0 | Cards that are buttons or links | 1.4.11 | `card.borderInteractive` points at `border.control`, so a pressable card has a real edge in every mode (3:1 light and dark, 4.5:1 with Increase Contrast) |
| v1.20.0 | Switch thumb, Increase Contrast | 1.4.11 | A white thumb cannot clear 4.5:1 on a 4.5:1 track. `switch.thumb` now reads the new `action.onControl` |
| v1.19.0 | Dark warning surface | n/a, legibility | `feedback.warning.surface` moved to amber.950; warning text sits at about 13:1 on it |
| v1.17.0 and earlier | Input and control boundaries, light | 1.4.11 | Was 1.23:1. Added `border/control` at 4.76:1 (ASDS-20) |
| v1.17.0 and earlier | Hover border, checkbox, radio, switch track | 1.4.11 | Was 1.48:1. Added `border/controlHover` at 7.58:1 |
| v1.17.0 and earlier | Switch checked thumb, dark | 1.4.11 | Was 1.80:1 from a mode-flipping surface token. Now `action.onPrimary` at 10.49:1 (ASDS-45) |
| v1.17.0 and earlier | Outlined chip edges | 1.4.11 | Was 1.2 to 2.4:1. Now `feedback.*.solid`, 3.77 to 10.36:1 |
| v1.17.0 and earlier | MUI checkbox focus | 2.4.7 | No visible ring; the outline landed on the hidden input (ASDS-44) |
| v1.17.0 and earlier | Chart series 2 and 4 | 1.4.1 | Amber and green collapsed to a similar olive under protanopia (ASDS-77) |

## Exceptions

| Criterion | Why it cannot meet the higher bar | Record |
|---|---|---|
| 1.4.11 non-text, light and dark | WCAG defines no AAA level for non-text contrast. 3:1 is the highest bar that exists; Increase Contrast raises control edges and focus rings to 4.5:1 beyond it | [0001](decisions/0001-increase-contrast.md) |
| 1.4.3 / 1.4.6, disabled controls | Exempt under 1.4.3. `action.disabled` measures 4.34:1 light and 4.40:1 dark, reported as advisory. Raised from 2.34:1 for readability even though it was not required. Increase Contrast deliberately leaves disabled tokens alone | [0004](decisions/0004-aaa-color-ladder.md) |
| 1.4.11, decorative edges | Dividers and non-interactive card edges are advisory in light and dark, and must never be the sole boundary of a control. A usage guard fails the build if the MUI factory binds `border.strong`. Increase Contrast raises them to 3:1 anyway | [0004](decisions/0004-aaa-color-ladder.md) |
| 1.4.6, neutral text separation | AAA compresses the usable neutral range, so `text.muted` and `text.placeholder` converge in light. Increase Contrast adds `gray.750` and `ink.150` to move muted text toward default text, which eases this without re-spacing the ramp | [0004](decisions/0004-aaa-color-ladder.md) |
| Grayscale chart distinction | Five colours that each hold 3:1 against the surface cannot also all differ in lightness. Charts label series directly instead | Measured in `check-cvd.mjs` |
| Liquid Glass bars and sheets | Left as Apple's. The system already adds a strong edge with Increase Contrast, so overriding it would fight the platform | [0001](decisions/0001-increase-contrast.md) |

## Known gaps in coverage

Honest limits, not passes:

- **No manual screen-reader pass is recorded per release.** Component pages
  state the expected VoiceOver and NVDA announcement, and axe covers the
  machine-checkable part, but axe cannot confirm what a screen reader says.
- **watchOS is not yet compiled.** See the v1.21.0 re-test item above. Until it
  is built for a Watch target, watchOS support is declared rather than verified.
- **Figma is only partly guarded.** Colour variables are generated and verified
  by read-back. Component tokens and sizing variables are still hand-synced, so
  they can still drift (ASDS-107). Applying the generated plan needs a person or
  Claude to run the Figma MCP; there is no CI job that writes to Figma.
- **The Figma Switch still carries a contrast bug the code fixed** (ASDS-106),
  and the library publish carrying the Switch rename and the component
  descriptions has not happened yet (ASDS-104, ASDS-108, both In Review).
- **A measured AAA pass is only claimed where a check measured the whole
  criterion.** Nothing is marked passing because no finding was produced.

## Conformance summary

Flint measures every text pairing at 7:1 or better (floor 7.09:1 across 308
pairs) and every required control, focus, UI and selected pairing at its bar,
across light, dark and both Increase Contrast modes, in seven brands, enforced
on every build. 566 required pairs, zero failing. The chart palette stays
distinguishable under protanopia, deuteranopia and tritanopia. The docs site
passes axe for WCAG 2.2 A and AA in both themes and reflows to 320px without
sideways scroll.

The **published target stays WCAG 2.2 AA**. Holding text to the AAA threshold is
a quality bar for the system, not a conformance claim about any product built on
it. A product's conformance depends on how it uses the system, so it has to be
measured on the product. Do not restate these numbers as a VPAT. AccessSpark's
VPAT is generated from a real audit result, never hardcoded (AS-81, AS-170).
