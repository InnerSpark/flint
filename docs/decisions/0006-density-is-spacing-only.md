# 0006: Density changes spacing only, never control or target size

**Date:** 2026-10

**Status:** Accepted

## Context

Flint supports two densities, comfortable and compact, selected with
`data-density` or through `createFlintTheme({ density })`. Compact exists so
data-heavy screens (audit results, conformance tables, crawl listings) fit more
rows without shrinking the type.

The obvious way to build a compact mode is to scale everything down: padding,
control heights, icon sizes, hit targets. That is also how a compact mode
quietly breaks WCAG 2.2.

SC 2.5.8 Target Size (Minimum) requires 24 by 24 CSS pixels for pointer targets.
Flint's `targetMin` is 24 and its control sizes sit at 32 and 40. A compact mode
that scaled control heights would push targets under the minimum, and it would
do it silently, on exactly the screens with the most controls.

## Options

1. **Scale everything.** Most visually compact. Breaks 2.5.8 on the densest
   screens, which is the worst possible place for it to break.
2. **Scale spacing and control sizes, but floor controls at 24px.** Keeps some
   size reduction. The floor is an invariant someone has to remember, and
   "remember the floor" is not a guarantee.
3. **Density varies spacing only.** `inset` and `gap` move one step down the
   ramp. Control, icon and target sizes are identical in both densities.

## Decision

Option 3. Density groups may only contain `inset` and `gap`. Control, icon and
target sizes do not vary with density.

This is enforced, not just documented. `check-contrast.mjs` carries a density
invariant that fails the build if a density group contains any key other than
`inset` or `gap`.

## Why

- A compact mode cannot be allowed to break target size. Making the sizes
  constant removes the failure mode instead of guarding against it.
- Spacing is what actually produces the perceived density. Rows feel tighter
  because the padding between them shrank, not because the controls did.
- Because control sizes are constant, the contrast and parity guards do not need
  to run per density for sizing. The factory was verified byte-identical across
  all mode and density combinations.
- An invariant in the build is worth more than a rule in a document. The rule
  cannot be violated by someone who has not read this file.

## Risks and follow-ups

- Compact is less compact than a naive implementation. That is the intended
  trade, and the reason is in this record so nobody "optimises" it later.
- If a future density genuinely needs smaller controls, that is a new decision
  and a new record, and it has to state how it keeps 2.5.8. Do not loosen the
  invariant to make it fit.
- The invariant lives in the contrast guard, which is a slightly odd home for a
  sizing rule. It runs on every build, so it works, but it is worth moving to
  `check-components.mjs` if that file becomes the home for structural rules.
