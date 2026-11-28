/**
 * Cross-platform parity (ASDS-41). Adapters only translate names; they never pick values.
 * This proves it: every semantic and component token must reach CSS, MUI, shadcn and Swift
 * with the value tokens.json gives it, in light and dark. One line per mismatch, exit 1 on any.
 * Runs after the build, so it checks the files that actually ship in dist/.
 */
import { readFileSync } from 'node:fs';
import { fileURLToPath, pathToFileURL } from 'node:url';
import { dirname, join } from 'node:path';
import { resolveTokens, refOf, MODES, baseMode } from './resolve.mjs';
import { loadSource } from './layers.mjs';
import { cssVarForPath, componentVar, camel } from './names.mjs';
import { SHADCN_MAP } from './shadcn-map.mjs';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const read = (f) => readFileSync(join(root, f), 'utf8');
// loadSource() fills the sparse Increase Contrast sets in from light and dark.
const source = loadSource();
const tokens = resolveTokens(source);

const fails = [];
let checks = 0;
const norm = (v) => String(v).trim().toLowerCase();
const expect = (platform, token, mode, actual, wanted) => {
  checks++;
  if (actual === undefined || norm(actual) !== norm(wanted)) fails.push(`${platform.padEnd(6)} ${mode.padEnd(5)} ${token}: expected ${wanted}, got ${actual ?? 'missing'}`);
};
const leaves = (node, path = []) => Object.entries(node).flatMap(([k, v]) => (v && typeof v === 'object' ? leaves(v, [...path, k]) : [[[...path, k], v]]));
const at = (obj, path) => path.reduce((o, k) => (o == null ? undefined : o[k]), obj);
const asCss = (v) => (typeof v === 'number' ? `${v}px` : v);
// Most numeric component tokens are lengths, but a few are plain numbers. Appending px to
// these would compare against a value CSS never emits (ASDS-45).
const UNITLESS = new Set(['fontWeight', 'lineHeight', 'opacity', 'zIndex']);
const asCssLeaf = (path, v) => (typeof v === 'number' && UNITLESS.has(path[path.length - 1]) ? String(v) : asCss(v));

// ---------- CSS: parse the blocks, resolve var() chains the way a browser would per mode ----------
const blocks = (css) => {
  const out = [];
  const re = /([^{}]+)\{([^{}]*)\}/g;
  let m;
  while ((m = re.exec(css))) {
    const vars = {};
    for (const d of m[2].matchAll(/(--[\w-]+)\s*:\s*([^;]+);/g)) vars[d[1]] = d[2].trim();
    // a statement at-rule (@custom-variant ...;) can sit before a selector; keep only the selector
    out.push({ selector: m[1].replace(/\/\*[\s\S]*?\*\//g, '').split(';').pop().trim(), vars });
  }
  return out;
};
// Which blocks a browser applies for each mode, in source order. Increase Contrast modes add the
// data-contrast blocks on top of their base mode; the @media (prefers-contrast) copies are checked
// against those below.
const CONTRAST_BLOCK = {
  lightContrast: '[data-contrast="more"]',
  darkContrast: '[data-contrast="more"][data-theme="dark"], [data-contrast="more"] [data-theme="dark"], [data-theme="dark"] [data-contrast="more"]',
};
const cssScope = (files, mode) => {
  const scope = {};
  const base = baseMode(mode);
  for (const f of files) {
    // @media blocks are checked separately below; a browser only applies them with the setting on.
    for (const b of blocks(read(f).replace(/@media[^{]*\{(?:[^{}]*\{[^{}]*\})*[^{}]*\}/g, ''))) {
      const s = b.selector;
      const applies = s === ':root' || s === ':root, [data-theme], [data-contrast]' || s === ':root, [data-theme], [data-platform], [data-contrast]' || s === `[data-theme="${base}"]` || (CONTRAST_BLOCK[mode] && s === CONTRAST_BLOCK[mode]);
      if (applies) Object.assign(scope, b.vars);
    }
  }
  const resolve = (v, seen = []) => {
    const m = String(v).match(/^var\((--[\w-]+)\)$/);
    if (!m) return v;
    if (seen.includes(m[1]) || scope[m[1]] === undefined) return undefined;
    return resolve(scope[m[1]], [...seen, m[1]]);
  };
  return { get: (name) => (scope[name] === undefined ? undefined : resolve(scope[name])), raw: (name) => scope[name] };
};

for (const mode of MODES) {
  const css = cssScope(['dist/tokens.css', 'dist/shadcn.css'], mode);
  for (const [path, value] of leaves(tokens.semantic[mode])) {
    expect('css', `semantic.${path.join('.')}`, mode, css.get(cssVarForPath(['semantic', mode, ...path].join('.'))), value);
  }
  for (const [path, value] of leaves(tokens.component[mode])) {
    expect('css', `component.${path.join('.')}`, mode, css.get(componentVar(path)), asCssLeaf(path, value));
  }
  // shadcn: each variable must be a var() to the mapped Flint variable, and land on its value
  for (const [name, path] of Object.entries(SHADCN_MAP)) {
    const raw = css.raw(name);
    checks++;
    if (raw !== `var(${cssVarForPath(path)})`) fails.push(`shadcn ${mode.padEnd(5)} ${name}: must be var(${cssVarForPath(path)}), got ${raw ?? 'missing'}`);
    const wanted = path.startsWith('semantic.') ? at(tokens.semantic[mode], path.split('.').slice(1)) : asCss(at(tokens, path.split('.')));
    expect('shadcn', name, mode, css.get(name), typeof wanted === 'number' ? `${wanted}px` : wanted);
  }
}

// The @media (prefers-contrast: more) copies must say exactly what the data-contrast blocks say.
for (const f of ['dist/tokens.css', 'dist/tokens.media.css']) {
  const css = read(f);
  const media = [...css.matchAll(/@media \(prefers-(?:color-scheme: dark\) and \(prefers-)?contrast: more\) \{([\s\S]*?)\n\}/g)].map((m) => m[0]);
  checks++;
  if (!media.length) { fails.push(`css    any   ${f}: no @media (prefers-contrast: more) block`); continue; }
  // Every contrast block must name the same variables, or one mode's value leaks into the other.
  const names = (block) => [...block.matchAll(/(--[\w-]+)\s*:/g)].map((m) => m[1]).sort().join(' ');
  const inner = [...css.replace(/@media[^{]*\{/g, '').matchAll(/([^{}]+)\{([^{}]*)\}/g)]
    .filter((m) => /data-contrast|prefers-contrast/.test(css) && m[2].includes('--color-') && (m[1].includes('data-contrast="more"') || media.some((x) => x.includes(m[2]))))
    .map((m) => names(m[2]));
  checks++;
  if (new Set(inner).size > 1) fails.push(`css    any   ${f}: the Increase Contrast blocks don't all set the same variables`);
  for (const mode of ['lightContrast', 'darkContrast']) {
    const want = leaves(tokens.semantic[mode]).filter(([p, v]) => at(tokens.semantic[baseMode(mode)], p) !== v);
    for (const [p, v] of want) {
      const name = cssVarForPath(['semantic', mode, ...p].join('.'));
      checks++;
      if (!media.some((m) => m.includes(`${name}: ${v};`))) fails.push(`css    ${mode} ${f}: @media (prefers-contrast: more) is missing ${name}: ${v}`);
    }
  }
}

// type styles as CSS variables
{
  const css = cssScope(['dist/tokens.css'], 'light');
  for (const [name, t] of Object.entries(tokens.typography || {})) {
    const k = name.replace(/([a-z0-9])([A-Z])/g, '$1-$2').toLowerCase();
    expect('css', `typography.${name}.fontSize`, 'any', css.get(`--type-${k}-size`), `${t.fontSize}px`);
    expect('css', `typography.${name}.fontWeight`, 'any', css.get(`--type-${k}-weight`), String(t.fontWeight));
    expect('css', `typography.${name}.lineHeight`, 'any', css.get(`--type-${k}-line-height`), String(t.lineHeight));
  }
}

// ---------- MUI: the theme options the factory actually builds ----------
const { flintThemeOptions } = await import(pathToFileURL(join(root, 'mui', 'options.mjs')).href);
for (const mode of MODES) {
  const o = flintThemeOptions(mode);
  const c = tokens.semantic[mode], k = tokens.component[mode], p = o.palette, comp = o.components;
  expect('mui', 'palette.primary.main = action.primary', mode, p.primary.main, c.action.primary);
  expect('mui', 'palette.primary.dark = action.primaryHover', mode, p.primary.dark, c.action.primaryHover);
  expect('mui', 'palette.primary.contrastText = action.onPrimary', mode, p.primary.contrastText, c.action.onPrimary);
  expect('mui', 'palette.error.main = feedback.error.solid', mode, p.error.main, c.feedback.error.solid);
  expect('mui', 'palette.background.default = surface.page', mode, p.background.default, c.surface.page);
  expect('mui', 'palette.background.paper = surface.default', mode, p.background.paper, c.surface.default);
  expect('mui', 'palette.text.primary = text.heading', mode, p.text.primary, c.text.heading);
  expect('mui', 'palette.divider = border.default', mode, p.divider, c.border.default);
  expect('mui', 'MuiButton radius = button.radius', mode, comp.MuiButton.styleOverrides.root.borderRadius, k.button.radius);
  expect('mui', 'MuiOutlinedInput radius = input.radius', mode, comp.MuiOutlinedInput.styleOverrides.root.borderRadius, k.input.radius);
  expect('mui', 'MuiOutlinedInput height = input.height', mode, comp.MuiOutlinedInput.styleOverrides.input.height, `${k.input.height}px`);
  const baseline = comp.MuiCssBaseline.styleOverrides;
  const ring = `outline: ${k.focus.ring.width}px solid ${k.focus.ring.color}; outline-offset: ${k.focus.ring.offset}px;`;
  checks++;
  if (!baseline.includes(`*:focus-visible { ${ring} }`)) fails.push(`mui    ${mode.padEnd(5)} focus ring: CssBaseline does not carry "${ring}"`);
}
// Adapters translate, so the factory may not carry its own colors.
const literal = read('mui/options.mjs').split('\n').map((l, i) => [i + 1, l]).filter(([, l]) => /#[0-9a-f]{3,8}\b/i.test(l.replace(/\/\/.*$/, '')));
checks++;
for (const [n, l] of literal) fails.push(`mui    any   mui/options.mjs:${n} hardcodes a color; use a token: ${l.trim().slice(0, 90)}`);

// ---------- Swift: the generated file the Swift package ships ----------
// Swift is built from the ios platform layer (ASDS-86): 44pt targets and controls.
const apple = resolveTokens(loadSource({ platform: 'ios' }));
const swift = read('dist/swift/Flint.swift');
const swiftEnum = (name) => {
  const m = swift.match(new RegExp(`public enum ${name} \\{([\\s\\S]*?)\\n  \\}`));
  return m ? m[1] : '';
};
const hex = (v) => `0x${String(v).replace('#', '').toLowerCase()}`;
const colorLine = (body, name, fn) => {
  const line = (body.match(new RegExp(`static let ${name} = ${fn}\\(([^\\n]*)\\)\\n`)) || [])[1];
  if (!line) return {};
  const arg = (k) => (line.match(new RegExp(`(?:^|, )${k}: (0x[0-9a-f]{6})`)) || [])[1];
  const light = arg('light'), dark = arg('dark');
  // Increase Contrast args appear only when they differ; a missing one falls back to light or dark.
  return { light, dark, lightContrast: arg('lightContrast') ?? light, darkContrast: arg('darkContrast') ?? dark };
};
const numLine = (body, name) => (body.match(new RegExp(`static let ${name}: CGFloat = ([\\d.]+)`)) || [])[1];
const colorsBody = swiftEnum('Colors'), uiBody = swiftEnum('UIColors'), compBody = swiftEnum('Component');
for (const [path, light] of leaves(apple.semantic.light)) {
  if (!String(light).startsWith('#')) continue; // rgba scrims are checked by value elsewhere
  const name = camel(...path);
  for (const [platform, body, fn] of [['swift', colorsBody, 'dynamic'], ['uikit', uiBody, 'dynamicPlatform']]) {
    const got = colorLine(body, name, fn);
    for (const mode of MODES) expect(platform, `Colors.${name}`, mode, got[mode], hex(at(apple.semantic[mode], path)));
  }
}
for (const [path, light] of leaves(apple.component.light)) {
  const name = camel(...path);
  if (typeof light === 'number') { expect('swift', `Component.${name}`, 'any', numLine(compBody, name), String(light)); continue; }
  const got = colorLine(compBody, name, 'dynamic');
  for (const mode of MODES) expect('swift', `Component.${name}`, mode, got[mode], hex(at(apple.component[mode], path)));
}
const radiusBody = swiftEnum('Radius'), spaceBody = swiftEnum('Space');
for (const [k, v] of Object.entries(apple.radius)) expect('swift', `Radius.${camel(k)}`, 'any', numLine(radiusBody, camel(k)), String(v));
for (const [k, v] of Object.entries(apple.space)) expect('swift', `Space.s${k}`, 'any', numLine(spaceBody, `s${k}`), String(v));

console.log(`\n== parity ==`);
if (fails.length) for (const f of fails) console.log(`FAIL ${f}`);
else console.log(`PASS   ${checks} checks: CSS, shadcn, MUI and Swift match tokens.json in light, dark and both Increase Contrast modes`);
console.log(`\n${fails.length} parity failure(s).`);
process.exit(fails.length ? 1 : 0);
