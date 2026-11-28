# Accessibility audit

What to re-test after each change. Newest first.

## v1.20.0: Increase Contrast (2026-11-28)

- **iOS:** Turn on Settings, Accessibility, Display and Text Size, Increase Contrast, in light and dark. Check that card edges, dividers and alert edges are clearly visible. A selected row should be a solid fill with a readable label, and switch tracks and the thumb should read in both positions. Check `FlintChoiceMenu`'s card edge with Increase Contrast off too.
- **macOS:** Turn on System Settings, Accessibility, Display, Increase contrast, and run the same checks.
- **Web:** Emulate `prefers-contrast: more` (Chrome DevTools, Rendering) on `tokens.css` and `tokens.media.css`, in light and dark. Check:
  - A dark section inside a light page, and the reverse.
  - `data-contrast="more"` on a preview frame.
  - Cards built with `a.flint-card` or `button.flint-card`: edge, hover and focus ring.
- **Not yet checked on a device:** the Swift trait and appearance code was generated and checked as text here, not compiled. The macOS CI job compiles it.
- **Platform-owned UI:** Liquid Glass bars and sheets get their Increase Contrast edge from the system. Report anything wrong there as a platform issue.
