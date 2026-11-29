# 0003: Public repository, source-available license

**Date:** 2026-10

**Status:** Accepted

## Context

Flint is installed by several consumers: AccessSpark, the AccessSpark marketing
site, the Inner Spark Media site, CI, and Xcode for the Swift package. They pull
it as a git dependency (`github:InnerSpark/flint#semver:^1.0.0`).

While the repository was private, every one of those consumers needed
credentials to install it. That meant deploy keys in CI, SSH rewrites in the
Dockerfile, and an access problem each time a new environment appeared. The
tokens are also useful to build from without granting access to everything that
can reach them.

At the same time, the design system is a real asset. It carries measured
accessibility work, a three-tier token model and generated output for several
platforms. Making it reusable by anyone was never the goal.

## Options

1. **Keep it private.** No licensing question at all. Cost: credentials in every
   consumer and CI environment, and the SSH-to-HTTPS rewrite stays in the
   Dockerfile. Each new environment is another access task.
2. **Public with an open-source license (MIT).** Simplest install, no
   credentials. Cost: anyone may fork the system, ship it, and build a competing
   product on the accessibility work. For a company whose product *is*
   accessibility auditing, handing over the measured token ladder is giving away
   the differentiator.
3. **Public with a source-available proprietary license.** Install needs no
   credentials, because the repo is readable. Use is forbidden without written
   permission. Cost: "public repo" reads as "open source" to most people, so it
   needs saying clearly and repeatedly.

## Decision

Option 3. The repository is public. The license is proprietary and
source-available: reading is allowed, use is not.

Supporting changes:

- `LICENSE` spells out what may and may not be done, including a clause against
  using the Materials to train, fine-tune or evaluate machine learning models.
- `NOTICE` lists third-party parts that keep their own licenses, so the Flint
  license is not read as covering shadcn/ui, Open Sans or npm packages.
- `README.md` opens with a banner saying source-available, not open source,
  because the repo being public is the thing that misleads.
- `package.json` sets `"license": "SEE LICENSE IN LICENSE"` and
  `"private": true`, so the package cannot be published to npm by accident.

## Why

- The access problem was real and recurring, and it was the actual reason to go
  public. Nothing about going public required granting use rights.
- Tokens are the part worth publishing. They make it easier to build against
  Flint without every tool needing credentials, and there is nothing secret in a
  colour ramp.
- An open-source license would let a competitor ship the measured accessibility
  work as their own. That work is the product's credibility.
- GitHub's `licensee` detection will not classify a custom license, so the
  sidebar will not show a recognised license name. That is the honest outcome:
  it is not a recognised open-source license.

## Risks and follow-ups

- **"Public" will keep being read as "open source."** The README banner helps.
  Expect to repeat it.
- **No license enforcement exists.** A source-available license is a legal
  position, not a technical control. Anyone can copy a public token file. The
  license makes the position clear if it ever matters.
- Consumer lockfiles still pin `git+ssh://`. They work, but now that the repo is
  public they could switch to HTTPS and the Dockerfile's SSH-to-HTTPS rewrite
  could go. Not urgent, and not done as of 2026-10.
- Repository description and topics on GitHub were still unset as of 2026-10.
