// Agent files (ASDS-116). Runs after postbuild and writes, from the built pages:
//   - index.md next to every index.html: the page's <main> as Markdown, with live examples as code
//   - llms.txt: an index of every page plus the raw sources an agent should read
//   - llms-full.txt: every page in one file
//   - agents/: copies of tokens.json, components.css, the Figma library guidelines and the Flint skill
// Everything comes from the build, so the agent files can't drift from the site.
import { readdirSync, statSync, readFileSync, writeFileSync, mkdirSync, copyFileSync } from 'node:fs';
import { join, relative } from 'node:path';
import { fileURLToPath } from 'node:url';
import TurndownService from 'turndown';
import { gfm } from 'turndown-plugin-gfm';
import domino from '@mixmark-io/domino';

const dist = fileURLToPath(new URL('../dist', import.meta.url));
const root = fileURLToPath(new URL('../..', import.meta.url));
const site = 'https://flint.innersparkmedia.com';
const version = JSON.parse(readFileSync(join(root, 'package.json'), 'utf8')).version;

const pages = [];
(function walk(dir) {
  for (const name of readdirSync(dir)) {
    const full = join(dir, name);
    if (statSync(full).isDirectory()) { if (name !== '_astro' && name !== 'agents') walk(full); }
    else if (name === 'index.html') pages.push('/' + relative(dist, dir).split('\\').join('/'));
  }
})(dist);

const td = new TurndownService({ headingStyle: 'atx', codeBlockStyle: 'fenced', bulletListMarker: '-' });
td.use(gfm);
const cls = (node, c) => (' ' + (node.getAttribute?.('class') || '') + ' ').includes(` ${c} `);
// Decoration and live mock-ups carry nothing an agent can use.
td.remove(['script', 'style', 'svg', 'nav', 'button']);
td.addRule('drop', {
  filter: (n) => n.getAttribute?.('aria-hidden') === 'true' || ['platform-switch', 'pane-label', 'code-head', 'ios-stage', 'state-stage', 'cr-mode', 'skip-link'].some((c) => cls(n, c)),
  replacement: () => '',
});
// A code block keeps its language from the block's header (HTML, JSX, CSS, Swift).
td.addRule('code', {
  filter: (n) => cls(n, 'code'),
  replacement: (_, n) => {
    const label = (n.querySelector('.code-head span')?.textContent || '').toLowerCase();
    const lang = [['swift', /swift/], ['json', /json/], ['bash', /bash|shell|terminal|npm/], ['html', /html/], ['jsx', /jsx|tsx|react|mui|shadcn/], ['css', /css/], ['ts', /typescript|\.ts\b/], ['js', /\bjs\b|javascript/]].find(([, re]) => re.test(label))?.[0] || '';
    return `\n\n\`\`\`${lang}\n${n.querySelector('pre')?.textContent.replace(/\n+$/, '') || ''}\n\`\`\`\n\n`;
  },
});
// Do and Don't cards become one line each.
td.addRule('guidance', {
  filter: (n) => n.nodeName === 'FIGURE' && (cls(n, 'do') || cls(n, 'dont')),
  replacement: (_, n) => `- **${cls(n, 'do') ? 'Do' : "Don't"}:** ${n.querySelector('p')?.textContent.trim() || ''}\n`,
});
// Web and iOS sections sit side by side on the page behind a switch. Label them so neither reads as the rule for both.
td.addRule('platform', {
  filter: (n) => n.getAttribute?.('data-show'),
  replacement: (content, n) => (content.trim() ? `\n\n**${n.getAttribute('data-show') === 'ios' ? 'iOS' : 'Web'}:**\n\n${content}\n\n` : ''),
});
// Site links point at the Markdown copy, so an agent can follow them.
td.addRule('link', {
  filter: (n) => n.nodeName === 'A' && (n.getAttribute('href') || '').startsWith('/'),
  replacement: (content, n) => {
    const [path, hash] = n.getAttribute('href').split('#');
    const md = path.endsWith('/') ? `${path}index.md` : path;
    return content.trim() ? `[${content.trim()}](${site}${md}${hash ? `#${hash}` : ''})` : '';
  },
});
// Inside tables, a cell holding live components becomes its text.
td.addRule('cell', { filter: (n) => cls(n, 'tb-cell'), replacement: (content) => content.replace(/\n+/g, ' ').trim() + ' ' });

const read = (p) => readFileSync(join(dist, p, 'index.html'), 'utf8');
const meta = (html, re) => (html.match(re)?.[1] || '').replace(/&amp;/g, '&').replace(/&#39;/g, "'").replace(/&quot;/g, '"').trim();

const docs = pages.map((p) => {
  const html = read(p);
  const url = `${site}${p === '/' ? '/' : `${p}/`}`;
  const title = meta(html, /<h1[^>]*>([\s\S]*?)<\/h1>/).replace(/<[^>]+>/g, '') || 'Flint';
  const description = meta(html, /<meta name="description" content="([^"]*)"/).replace(/^.*?: a Flint Design System principle\. /, '');
  const doc = domino.createDocument(html);
  const main = doc.querySelector('main');
  Array.from(main.querySelectorAll('.crumb')).forEach((n) => n.remove());
  // A <code> wrapped around block content (a parser slip in the built HTML) would turn a whole section into
  // inline code. Unwrap it so the section stays readable.
  Array.from(main.querySelectorAll('code')).filter((c) => c.querySelector('p, div, details, table, pre, ul, ol, h2, h3, h4')).forEach((c) => c.replaceWith(...Array.from(c.childNodes)));
  // A live example becomes its markup, once (the light pane), with the source's own line breaks.
  Array.from(main.querySelectorAll('.example')).forEach((ex) => {
    const pane = ex.querySelector('.example-pane') || ex;
    pane.querySelector('.pane-label')?.remove();
    const pre = doc.createElement('pre');
    const code = doc.createElement('code');
    code.className = 'language-html';
    code.textContent = pane.innerHTML.replace(/<svg[\s\S]*?<\/svg>/g, '<svg aria-hidden="true">…</svg>').trim();
    pre.appendChild(code);
    ex.replaceWith(pre);
  });
  const body = td.turndown(main).replace(/\[\*\*([^*\n]+)\*\*(?=[A-Z])/g, '[**$1**: ').replace(/\n\| [^\n]+ \|\n\|(?: --- \|)+\n(?!\|)/g, '\n').replace(/\n{3,}/g, '\n\n').trim();
  // Headings left with nothing under them (the token explorer's JavaScript-only panel) go.
  const tidy = body.replace(/^#{2,4} [^\n]+\n\n(?=#{2,4} |$)/gm, '').replace(/^\[[^\]]+\]\(#[^)]*\)\n\n/gm, '');
  const note = p === '/foundations/tokens' ? `\n\nAgents: every token, resolved for each mode and brand, is in ${site}/agents/tokens.json.` : '';
  const md = `${tidy.startsWith('# ') ? '' : `# ${title}\n\n`}${tidy}${note}\n\nSource: ${url}\n`;
  writeFileSync(join(dist, p, 'index.md'), md);
  return { p, url, md: `${url}index.md`, title, description, text: md };
});

// Raw sources, served next to the docs so they match the deployed version.
mkdirSync(join(dist, 'agents'), { recursive: true });
const sources = [
  ['tokens.json', join(root, 'dist/tokens.json'), 'Every token for the base Flint brand, resolved: primitives, semantic colors per mode, and component tokens.'],
  ['components.css', join(root, 'dist/components.css'), 'The plain-CSS component classes (flint-btn, flint-field and the rest).'],
  ['tokens.css', join(root, 'dist/tokens.css'), 'CSS variables for every token, light and dark.'],
  ['figma-library-guidelines.md', join(root, 'FIGMA_LIBRARY_GUIDELINES.md'), 'Rules for designing with the Flint library in Figma.'],
  ['flint-skill.md', join(root, 'skills/flint/SKILL.md'), 'The Flint skill for Claude: how to build with Flint, step by step.'],
];
for (const [name, from] of sources) copyFileSync(from, join(dist, 'agents', name));
// Each brand's resolved tokens, for apps that use a brand other than the base.
const brands = readdirSync(join(root, 'dist/brands')).filter((b) => statSync(join(root, 'dist/brands', b)).isDirectory()).sort();
mkdirSync(join(dist, 'agents/brands'), { recursive: true });
for (const b of brands) copyFileSync(join(root, 'dist/brands', b, 'tokens.json'), join(dist, 'agents/brands', `${b}.json`));

const group = (p) => p.split('/')[1] || 'home';
const GROUPS = [['get-started', 'Get started'], ['principles', 'Principles'], ['foundations', 'Foundations'], ['guides', 'Guides'], ['components', 'Components']];
const line = (d) => `- [${d.title}](${d.md})${d.description ? `: ${d.description}` : ''}`;

const llms = `# Flint Design System

> Flint is the design system behind AccessSpark, Inner Spark Media and sister brands: one token source for web (CSS, React, MUI) and iOS (SwiftUI), with accessibility built into the primitives. Text contrast targets 7:1 (WCAG AAA) with 4.5:1 as the floor. Version ${version}.

Rules for agents building with Flint:

- Use tokens, never raw values. No hex codes, pixel font sizes or one-off spacing.
- Use the Flint component classes or React components before writing new UI. Don't restyle them.
- Blue means an action, red means danger or error. Nothing else gets either color.
- Every screen meets WCAG 2.2 AA at minimum: keyboard reachable, visible focus, labels on every field, errors announced and focused.
- Check light, dark and Increase Contrast modes.
- On iOS, use Apple's system bars and Liquid Glass as shipped. Never rebuild them.
- Flint is source-available, not open source. Read the license before using it outside Inner Spark Media projects.

## Start here

- [Flint skill for Claude](${site}/agents/flint-skill.md): how to build with Flint, step by step
- [Usage rules](${site}/guides/usage-rules/index.md): the do and don't list
- [Full docs in one file](${site}/llms-full.txt)

## Sources

${sources.map(([name, , what]) => `- [${name}](${site}/agents/${name}): ${what}`).join('\n')}
${brands.map((b) => `- [brands/${b}.json](${site}/agents/brands/${b}.json): resolved tokens for the ${b} brand`).join('\n')}
- [Decision records](https://github.com/InnerSpark/flint/tree/main/docs/decisions): why the rules are what they are

${GROUPS.map(([g, label]) => `## ${label}\n\n${docs.filter((d) => group(d.p) === g).map(line).join('\n')}`).join('\n\n')}

## Optional

${docs.filter((d) => !GROUPS.some(([g]) => g === group(d.p)) && d.p !== '/').map(line).join('\n')}
`;
writeFileSync(join(dist, 'llms.txt'), llms);

const order = (d) => { const i = GROUPS.findIndex(([g]) => g === group(d.p)); return i < 0 ? 99 : i; };
const full = `# Flint Design System, full docs (v${version})\n\nEvery page of ${site}, as Markdown. The index is at ${site}/llms.txt.\n\n${[...docs].sort((a, b) => order(a) - order(b) || a.p.localeCompare(b.p)).map((d) => d.text.replace(/^# /, '## ').replace(/\n(#{1,5}) /g, '\n#$1 ')).join('\n---\n\n')}`;
writeFileSync(join(dist, 'llms-full.txt'), full);
console.log(`Wrote ${docs.length} Markdown pages, llms.txt and llms-full.txt (${Math.round(full.length / 1024)} KB).`);
