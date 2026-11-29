# 0004: Hold every text pairing to AAA (7:1), including the brand solids

**Date:** 2026-09

**Status:** Accepted. Extended by [0001-increase-contrast.md](0001-increase-contrast.md) (v1.20.0).

**Jira:** ASDS-23

## Context

An audit of the token set at v1.8.0 measured every semantic pairing in both
modes, 37 text pairs each:

- Light: 17 of 37 AAA, 19 AA-only, 1 below AA
- Dark: 18 of 37 AAA, 17 AA-only, 2 below AA

Two of those were real bugs rather than missed ambition:

1. `text.inverse` on `surface.code` in dark mode measured **1.09:1**. In light
   mode the pair is white on a near-black code surface and fine. In dark mode
   both tokens flip, so it became dark text on a near-black surface.
2. `text.placeholder` on `surface.subtle` measured 4.34:1 light and 4.40:1 dark,
   under the 4.5:1 AA floor. Placeholder text is not exempt from 1.4.3; only
   genuinely disabled controls are.

The wider question was whether a system built by an accessibility-auditing
company should ship at AA, the level it tells customers is the floor.

## Options

1. **Fix the two bugs, stay at AA.** Least churn. Leaves the system at the bar
   we describe to customers as a minimum.
2. **AAA for neutral text, leave the brand solids at AA.** Keeps the brand blue
   exactly where it is. Means white-on-primary buttons stay at AA while body
   text is AAA, which is an odd place to draw the line, since a button label is
   text people must read.
3. **Full AAA, including the brand solids.** Every text pairing reaches 7:1,
   which means the brand blue darkens one step on the ladder.

## Decision

Option 3. Every text pairing reaches 7:1 in both modes, brand solids included.

Approach was to repoint semantics onto existing ladder steps rather than invent
new hexes, since the primitive ramps already contained AAA landing zones.
Headline moves: `action.primary` blue.600 to blue.700, `action.danger` red.700 to
red.800, all four `feedback.*.solid` down one step, `text.link` blue.500 to
blue.700.

Also added `text.onCode`, white in both modes, so the code surface stops
borrowing `text.inverse` and stops flipping with the theme.

## Why

- We sell accessibility auditing. Shipping the design system at the level we
  describe to customers as a floor is hard to defend.
- The worst-case surfaces are known and fixed (`surface.subtle` in each mode), so
  "7:1 everywhere" is checkable rather than aspirational, and the contrast guard
  now enforces it on every build.
- Both bugs came from the same mistake: a token that flips between modes used
  where a mode-stable value was needed. Raising the bar did not fix that class of
  bug, but measuring every pair in both modes is what surfaced it.

## Risks and follow-ups

- **AAA compresses the neutral range.** Only gray.700 and darker clear 7:1 on
  `surface.subtle` (gray.600 lands at 6.92, missing by 0.08), so `text.muted` and
  `text.placeholder` converge on the same value. *Partly eased in v1.20.0:*
  Increase Contrast adds `gray.750` and `ink.150` and moves muted text toward
  default text, so the two separate under that setting. In plain light and dark
  they still converge, and a re-spaced gray ramp is still the real fix.
- **Non-text contrast has no AAA tier.** It stayed at 3:1 here.
  `border.default` (1.23:1) and `border.strong` (1.48:1) remained decorative and
  must never be the sole boundary of a control, enforced by a usage guard that
  fails the build if the MUI factory binds `border.strong`. *Superseded in part
  by v1.20.0:* Increase Contrast raises those edges to 3:1 and control edges and
  focus rings to 4.5:1, so the decorative-only rule now applies to light and dark
  rather than to every mode.
- **Do not let an AAA token pass become an AAA conformance claim.** AccessSpark's
  published target stays WCAG 2.2 AA (AS-81, AS-170). A token ladder passing 7:1
  says nothing about how a product uses it.
- Disabled controls are exempt under 1.4.3. `action.disabled` was raised from
  2.34:1 to 4.34:1 for readability anyway, and is reported as advisory. Increase
  Contrast deliberately leaves the disabled tokens alone.
