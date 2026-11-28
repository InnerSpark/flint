# 0001: Increase Contrast modes

- **Status:** Accepted (Mike, 2026-11-28). Ships in v1.20.0.
- **Where this lives:** `docs/` is the Astro site, but Astro only builds `docs/src/`. Decision records sit in `docs/decisions/`, outside the site, so they never become pages.

## Problem

- Two TubHop reviews: turning on Increase Contrast on iOS changed nothing. Flint had only light and dark values per token.
- In light mode, card edges were 1.18:1 on the page and 1.23:1 on the card, in all six brands. The build allowed it because card edges were marked decorative.
- The TubHop light selected surface was 1.06:1 on a card. Its dark card edge was 1.96:1.

## Decision

- Add two semantic modes, `lightContrast` and `darkContrast`, in `tokens.json`. Each lists only the tokens that change. Everything else comes from light or dark.
- Follow the system: iOS `accessibilityContrast == .high`, the macOS high-contrast appearances, and the web's `prefers-contrast: more`. On the web, `data-contrast="more"` is for previews.
- The bar with Increase Contrast on:
  - Text stays at 7:1.
  - Card edges, dividers, alert edges and selected surfaces are required at 3:1.
  - Control edges and focus rings are required at 4.5:1.
  - Muted text moves toward default text, and never passes it.
  - No pair can be weaker than without Increase Contrast.
  - CI fails the build on any miss.
- Light and dark stay as they are. The one exception: a card that is itself a button or link (`card.borderInteractive`) gets a control edge, 3:1 in every mode.
- All six brands ship it, with no opt-out. Base values live in `tokens.json`. A brand overrides only colors it owns. If a brand sets a token that Increase Contrast also changes, it has to give the contrast value too, or the build fails.
- Selected rows become a solid fill (primary color with its on-color). This is the only way to get a selected surface to 3:1 on white and still keep its label at 7:1. A new `selected.mark` token carries the selected color on a plain surface (tab labels, list icons), so those stay readable.
- The switch thumb gets a token (`action.onControl`). A white thumb can't clear 4.5:1 on a dark track that itself clears 4.5:1, so in dark it turns dark.

## Options considered

- **Raise the light and dark values instead.** Fixes every user, but changes every product's look, and card edges are WCAG-exempt in default mode. Mike chose Increase Contrast only.
- **A full value set per contrast mode.** Easier to read in the file, but brands would have to copy every token. Sparse sets plus the brand guard keep it to the tokens that move.
- **Keep the selected surface tinted and only add an edge.** That would mean a second selected cue in every component. The solid fill comes from the tokens alone, so it reaches every component.

## Consequences

- Additive, so a minor release: new modes and new tokens, and no light or dark value changes. One visible change: `FlintChoiceMenu`'s card edge goes from gray.200 to gray.500 in light.
- The Swift colors gain `lightContrast:` and `darkContrast:` arguments. Apps get them by updating Flint.
- MUI can't read `prefers-contrast`. Apps pass `contrast: 'more'` themselves.
- Figma: the Semantic collection goes from 2 modes to 4, and the Brand collection from 4 to 6. The Pro plan allows 10 modes per collection.
- Out of scope: disabled tokens (WCAG-exempt), Liquid Glass (the system draws it), Reduce Transparency, and Differentiate Without Color.
