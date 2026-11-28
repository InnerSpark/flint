# 0002: Generate Figma color variables from code

**Date:** 2026-11-28

**Status:** Accepted

## Context
- The Figma library was synced by hand. It had drifted: TubHop and Squadhop (added in v1.18) were missing.
- Its Brand collection held only 7 variables, so a brand could change only 7 colors. In code, TubHop changes 43 semantic tokens and brings its own ramps; Squadhop changes 20.
- Increase Contrast (0001) adds two more modes, which doubles the hand work.

## Options
1. **Generate from code:** a script builds the Figma variables from the built tokens, applied through the Figma MCP, verified by a read-back.
2. **Hand-expand the library:** add the missing brand variables by hand once. Drifts again.
3. **Separate brand libraries:** one Figma library per product brand.
4. **Increase Contrast modes only:** leave TubHop and Squadhop out of Figma.

## Decision
Option 1 (Mike, 2026-11-28).

## How it works
- **Primitives (1 mode):** every color ramp from every brand. A primitive must have one value in every brand, or the build fails.
- **Brand (6 modes):** only the semantic values that differ by brand, one variable per token per Semantic mode (for example `brand/text/muted/light-contrast`). Existing brand variables keep their names through `figma-names.json`.
- **Semantic (4 modes):** each mode aliases a primitive when every brand agrees, or a Brand variable when they differ. Fits the Pro plan's 10-mode limit.
- **Upsert by name, never delete:** existing IDs and bindings survive; Figma-only variables (the illustration set) are left alone.

## Risks and follow-ups
- Apply runs through the Figma MCP, so a person or Claude has to run it; there's no CI job that writes to Figma.
- Component tokens and sizing variables are still hand-synced. Extend the generator when they drift.
- Figma names don't follow one convention (`text/selected` vs `selected.text`). The map keeps them stable; renaming is a separate, breaking decision.
