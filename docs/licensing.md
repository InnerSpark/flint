# Flint Design System Licensing

**Project license:** Proprietary, source-available. See [LICENSE](../LICENSE).

**Why:** [0003-source-available-license.md](decisions/0003-source-available-license.md)

Flint is public so our own apps, CI and Xcode can install it without managing
access. Public does not mean open source. The license grants reading, not use.

`package.json` carries `"license": "SEE LICENSE IN LICENSE"` and
`"private": true`. The `private` flag blocks an accidental `npm publish`.

**Last reviewed:** 2026-11-29, against v1.21.0.

## What Flint itself ships

The published package has **no runtime dependencies and no dev dependencies**.
Everything in `dist/` (CSS, JS, JSON, DTCG, Swift, per-brand bundles) is
generated from `tokens.json` by our own scripts. Consumers supply React, MUI and
Radix through peer dependencies, so none of those ship inside Flint.

## Dependencies and assets

Peer dependencies (declared, not bundled; the consumer installs them):

| Name | Type | License | Copyleft? | Notes |
|---|---|---|---|---|
| @mui/material (>=5) | package | MIT | No | Only for the `./mui` theme factory |
| react, react-dom (^19.2) | package | MIT | No | Only for `./react` |
| @radix-ui/react-dialog, -dropdown-menu, -tabs, -toast, -tooltip | package | MIT | No | Behaviour primitives under `./react` |

Docs site and workbench (build and test only, never shipped to consumers):

| Name | Type | License | Copyleft? | Notes |
|---|---|---|---|---|
| astro, @astrojs/react | package | MIT | No | Static docs site |
| @mui/material | package | MIT | No | One column of the comparison benches |
| @emotion/react, @emotion/styled | package | MIT | No | MUI's style engine |
| tailwindcss, @tailwindcss/vite | package | MIT | No | shadcn column only |
| clsx, tailwind-merge | package | MIT | No | shadcn `cn` helper |
| class-variance-authority | package | Apache-2.0 | No | Permissive, needs attribution |
| @radix-ui/* (checkbox, slot, dialog, dropdown-menu, radio-group, switch, tabs, toast, tooltip) | package | MIT | No | Radix UI is MIT across its packages |
| @fontsource/open-sans | font | OFL-1.1 | No | Embedding allowed. Reserved Font Name applies: do not ship a modified Open Sans under the same name |
| @fontsource/ibm-plex-mono | font | OFL-1.1 | No | (c) 2017 IBM Corp., Reserved Font Name "Plex". Embedding allowed. Used unmodified for `--font-mono` and `code/sm` (ASDS-113) |
| **axe-core** | package | **MPL-2.0** | **Weak, file-level** | Dev dependency of the docs site only. Used to test, never redistributed, so the MPL's source obligation is not triggered. Do not move it into a shipped path without re-checking this |
| playwright-core | package | Apache-2.0 | No | Dev dependency, runs `verify.mjs` |
| turndown, turndown-plugin-gfm | package | MIT | No | Dev dependencies. Turn the built pages into Markdown for `llms.txt` (ASDS-116). Never shipped |

Adapted source:

| Name | Type | License | Copyleft? | Notes |
|---|---|---|---|---|
| shadcn/ui | source | MIT, (c) 2023 shadcn | No | Button, Input, Checkbox, Radio and others in `docs/src/workbench/ui`, restyled to Flint tokens. Attribution is in [NOTICE](../NOTICE). Flint's own changes to those files are ours |

Fonts in the token layer:

- `fontFamily.sans` and `fontFamily.prose` resolve to `'Open Sans', sans-serif`.
- `fontFamily.mono` resolves to `'IBM Plex Mono', ui-monospace, SFMono-Regular, Menlo, monospace`. IBM Plex Mono is OFL-1.1 with Reserved Font Name "Plex": embedding in PDFs and apps is allowed, and we must not ship a modified copy as Plex. Flint names it but does not ship the files; consumers load or bundle it. The rest of the stack is device fonts, so no license applies to them.
- Flint embeds no icon font. AccessSpark self-hosts Material Icons in its own repo, under its own licensing.
- Inter and Roboto appear only as transitive `node_modules` packages pulled in by other dependencies. Flint declares neither and ships neither.

## Brand assets

Seven brands ship tokens: the `flint` base plus `accessspark`, `hamhop`,
`innersparkmedia`, `squadhop`, `studio`, `tubhop`. Each product brand's palette
is derived from that product's logo, and
the brand JSON records the source colour in `$source` where the usable token had
to move to a passing step.

What ships is colour values, not artwork. No logo files, wordmarks or icons are
in the Flint package.

**Open question:** the Hamhop brand is described as covering "AllStar Radio, the
iPhone and Apple Watch app and hamhop.app". If AllStar Radio is a third party's
name or mark rather than ours, that belongs in the trademarks section below with
whatever permission covers it. Worth confirming rather than assuming.

## Rules

- Flag GPL, AGPL, or any restrictive license before adding it. Nothing in Flint
  is strong-copyleft today, and the one weak-copyleft package (axe-core,
  MPL-2.0) is confined to dev dependencies.
- Fonts and icon sets need a license that allows embedding. Open Sans and IBM
  Plex Mono under OFL-1.1 qualify.
- A new brand needs its colour sources recorded, and any third-party name or
  mark it carries noted here.
- No trademarks or logos from other companies without permission.
- Update this file in the same change that adds a dependency, font, asset or
  brand.

## Third-party trademarks and APIs

- **Figma**: the Flint library lives in a Figma file, and `scripts/figma-sync.mjs`
  drives it through the Figma MCP. Figma is a trademark of Figma, Inc. We use the
  product, we do not redistribute any part of it.
- **Apple**: the Swift output targets iOS, macOS and watchOS, and references SF
  Symbols by name in the iOS components. SF Symbols are not redistributed, and
  Apple's license restricts them to Apple platforms. Liquid Glass styling calls
  Apple's own APIs rather than reimplementing the material.
- **shadcn/ui**, **Radix UI**, **MUI**, **Tailwind CSS**: referenced by name to
  say what Flint integrates with. Each name belongs to its owner.
- **WCAG** is a W3C specification. We cite criteria by number and make no claim
  of W3C endorsement.

## Our own license, applied outward

The Flint license forbids using the Materials to train, fine-tune or evaluate
machine learning models (LICENSE section 3(d)). Worth knowing before anyone
points a scraper or an agent at the public repo or the docs site on our behalf.
