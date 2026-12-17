---
name: flint
description: Build UI with the Flint Design System (Inner Spark Media, AccessSpark and sister brands) on web, React, MUI, shadcn or SwiftUI, or design with the Flint Figma library. Use whenever a task says "in Flint", touches an app that depends on @innerspark/flint, or adds a screen, component or color to one.
---

# Building with Flint

Flint is one token source for web and iOS with accessibility built into the primitives. Your job is to assemble screens from what Flint already has, using its tokens and components, and to leave nothing that breaks in dark mode, Increase Contrast or a screen reader.

The docs are written for agents too. When you need detail, read these instead of guessing:

- Index: https://flint.innersparkmedia.com/llms.txt
- Every page in one file: https://flint.innersparkmedia.com/llms-full.txt
- Any docs page as Markdown: add `index.md` to its URL, for example https://flint.innersparkmedia.com/components/button/index.md
- Resolved tokens: https://flint.innersparkmedia.com/agents/tokens.json (base brand) and https://flint.innersparkmedia.com/agents/brands/<brand>.json
- Component classes: https://flint.innersparkmedia.com/agents/components.css

Inside a project that installs Flint, the package has the same files: `node_modules/@innerspark/flint/dist/tokens.json`, `dist/brands/<brand>/tokens.json`, `dist/components.css` and this skill at `skills/flint/SKILL.md`.

## Before you start

1. Check which brand the app uses: `flint`, `accessspark`, `innersparkmedia`, `studio`, `tubhop`, `squadhop` or `hamhop`. Import that brand's files, not the base, if the app has one.
2. Check the installed version against the latest tag. Install or update with `npm install "github:InnerSpark/flint#semver:^1.0.0"` (git tag, never npm). In Xcode, add `https://github.com/InnerSpark/flint` pinned to a tag and pick the brand product.
3. Read the component page before using a component. It has the markup, the states, the tokens and the accessibility notes.

## The rules

**Tokens, never raw values.**
- Colors use semantic tokens named for intent: `--color-text-heading`, `--color-surface-default`, `--color-action-primary`. Never a primitive like `--color-blue-700`, never a hex code.
- Spacing uses `--space-*` (or `--inset-*` and `--gap-*` so density works). Radius uses `--radius-*`. Type uses the typography styles, not pixel sizes.
- Component decisions have their own tokens (`--button-primary-bg`, `--input-border`). If you restyle something, point it at those.
- A token is named four ways: Figma `text/link`, CSS `--color-text-link`, JS `semantic.light.text.link`, Swift `Flint.Colors.textLink`.

**Components before new UI.**
- Web: `flint-<component>` classes with `--<variant>` modifiers (`flint-btn flint-btn--primary`). States come from native attributes (`:disabled`, `:checked`, `aria-invalid="true"`, `aria-busy`), never extra classes.
- React: `@innerspark/flint/react` (Button, Field, Input, Dialog and the rest). Same classes, Radix underneath.
- No React: load `@innerspark/flint/behaviors.js` and call `initAll()` for dialog, tabs, menu, tooltip and toast keyboard behavior.
- SwiftUI: `.buttonStyle(.flint(.primary))`, `.flintCard()`, `FlintRow`, `.flintSheet()` and friends. Call `FlintChrome.apply()` once at launch.
- MUI: `createFlintTheme('light')`. shadcn: import `shadcn.css` after `tokens.css`.
- If Flint doesn't have what you need, say so and build it from component tokens. Don't fork an existing component.

**Color means something.**
- Blue is for actions: buttons, links, selection, focus. Nothing decorative is blue.
- Red is for danger and errors only.
- `*.solid` tokens are fills. Put `*.onSolid` text on them. Never use a `*.solid` as text color.
- Colored text uses the readable tokens (`feedback.*.text`, `text.link`).

**Accessibility is the floor, not a feature.**
- WCAG 2.2 AA minimum. Flint aims for 7:1 text contrast, and its tokens already meet it. Raw colors are how you break it.
- Every field has a visible label (`Field` or `flint-field`). Errors set `aria-invalid="true"`, sit in `role="alert"`, and focus moves to the field.
- Every control is reachable and usable by keyboard with a visible focus ring. Targets are at least 24px on web and 44pt on iOS.
- Icons inside a labeled control are `aria-hidden="true"`. Icon-only buttons get an `aria-label`.
- Gate non-essential motion on `prefers-reduced-motion` (`Flint.Motion.animation(... reduceMotion:)` on iOS).
- Same-page links move focus to the target heading, not just scroll.

**Modes.**
- Dark: `data-theme="dark"` on a parent, or import `tokens.media.css` to follow the system.
- Increase Contrast follows `prefers-contrast: more` with no code. Preview it with `data-contrast="more"`.
- Check every screen in light, dark and Increase Contrast before calling it done.

**iOS and Liquid Glass.**
- Use Apple's navigation bar, tab bar, toolbar and sheets as shipped. `FlintChrome.apply()` only sets fonts and the selected tab tint.
- Never paint solid bars on iOS 26 or later, and never draw your own glass. Both bypass Reduce Transparency and the Clear and Tinted setting.
- Use `.flintGlassButton(prominent:)` for floating controls.

**Figma.**
- Follow `FIGMA_LIBRARY_GUIDELINES.md`. Bind every fill, stroke, padding, gap and radius to a Flint variable and apply text styles.
- The variables are generated from code. If the library and the repo disagree, the repo wins.

**Voice.** Short, plain words. Buttons name the action ("Save trip", not "Submit"). Errors say what happened and how to fix it.

## Done means

- No hex codes, pixel font sizes or one-off spacing in what you wrote.
- Only Flint components or component tokens for anything interactive.
- Light, dark and Increase Contrast checked, by screenshot where you can.
- Keyboard-only pass: every control reachable, focus visible, Esc closes overlays and returns focus.
- An axe or AccessSpark check with no AA violations.

Flint is source-available, not open source. It's licensed for Inner Spark Media projects. Don't copy it into anything else without permission.
