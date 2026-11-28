#!/usr/bin/env node
/**
 * Figma sync plan: turns the built tokens for every brand into the variables the Flint Figma
 * library should have, so Figma is generated from code instead of synced by hand.
 *
 * Reads:  dist/tokens.json (flint) and dist/brands/<brand>/tokens.json, scripts/figma-names.json
 * Writes: dist/figma/variables.json
 *
 * Model (fits the Pro plan's 10 modes per collection):
 *   Primitives  1 mode    every color ramp from every brand (brand ramps like TubHop's teal included)
 *   Brand       6 modes   one mode per brand; holds only the semantic values that differ by brand
 *   Semantic    4 modes   Light, Dark, Light Increase Contrast, Dark Increase Contrast
 * For each semantic token and mode: if all brands resolve to the same color, the Semantic variable
 * aliases the primitive directly. If brands differ, it aliases a Brand variable whose six modes hold
 * each brand's value. Colors that match no primitive are written as raw values.
 *
 * Run: node scripts/figma-sync.mjs   (after npm run build). Apply with the Figma MCP (see docs/figma-sync.md).
 */
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { BRANDS as LAYER_BRANDS, DEFAULT_BRAND } from './layers.mjs';

const root = path.join(path.dirname(fileURLToPath(import.meta.url)), '..');
const read = (p) => JSON.parse(fs.readFileSync(path.join(root, p), 'utf8'));

const NAMES_FILE = 'scripts/figma-names.json';

/** Brands come from layers.mjs, so a new brand can't be left out of Figma: it needs a Figma name in figma-names.json. */
export function brandList(names = read(NAMES_FILE)) {
  return LAYER_BRANDS.map((id) => {
    const figma = names.brands?.[id];
    if (!figma) throw new Error(`Brand "${id}" has no Figma mode name. Add it to "brands" in ${NAMES_FILE}.`);
    return { id, figma, file: id === DEFAULT_BRAND ? 'dist/tokens.json' : `dist/brands/${id}/tokens.json` };
  });
}


export const MODES = [
  { id: 'light', figma: 'Light', key: 'light' },
  { id: 'dark', figma: 'Dark', key: 'dark' },
  { id: 'lightContrast', figma: 'Light, Increase Contrast', key: 'light-contrast' },
  { id: 'darkContrast', figma: 'Dark, Increase Contrast', key: 'dark-contrast' },
];

const flat = (o, p = '') => Object.entries(o).reduce((acc, [k, v]) => (
  v && typeof v === 'object' && !Array.isArray(v) ? { ...acc, ...flat(v, `${p}${k}.`) } : { ...acc, [`${p}${k}`]: v }
), {});

/** '#rrggbb' or 'rgba(r, g, b, a)' -> { hex, a } with hex lowercased. */
export function parseColor(v) {
  const s = String(v).trim().toLowerCase();
  if (/^#[0-9a-f]{6}$/.test(s)) return { hex: s, a: 1 };
  if (/^#[0-9a-f]{3}$/.test(s)) return { hex: '#' + [...s.slice(1)].map((c) => c + c).join(''), a: 1 };
  const m = s.match(/^rgba?\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*(?:,\s*([\d.]+))?\s*\)$/);
  if (m) {
    const hex = '#' + [m[1], m[2], m[3]].map((n) => Number(n).toString(16).padStart(2, '0')).join('');
    return { hex, a: m[4] === undefined ? 1 : Number(m[4]) };
  }
  throw new Error(`Unsupported color value: ${v}`);
}

export function buildPlan({ names = read(NAMES_FILE), brands = brandList(names), load = read } = {}) {
  const data = Object.fromEntries(brands.map((b) => [b.id, load(b.file)]));

  // Primitives: union of every brand's color table. A shared name must have one value everywhere.
  const primName = (codePath) => names.primitive[codePath] || codePath.replace(/\./g, '/');
  const primitives = new Map(); // figma name -> hex
  const brandOwned = new Map(); // brand id -> Set of figma names that brand adds
  for (const b of brands) {
    const owned = new Set();
    for (const [p, v] of Object.entries(flat(data[b.id].color, 'color.'))) {
      const name = primName(p);
      const { hex } = parseColor(v);
      if (primitives.has(name) && primitives.get(name) !== hex) {
        throw new Error(`Primitive ${name} is ${primitives.get(name)} in one brand and ${hex} in ${b.id}. Primitives must not differ by brand.`);
      }
      if (!primitives.has(name) && b.id !== 'flint') owned.add(name);
      primitives.set(name, hex);
    }
    brandOwned.set(b.id, owned);
  }

  // Reverse lookup hex -> primitive name, per brand: base ramps first, then the brand's own ramps.
  const lookup = (brandId, hex) => {
    const base = [...primitives].filter(([n, h]) => h === hex && ![...brandOwned.values()].some((s) => s.has(n)));
    if (base.length) return base[0][0];
    const own = [...primitives].filter(([n, h]) => h === hex && brandOwned.get(brandId).has(n));
    return own.length ? own[0][0] : null;
  };
  const valueFor = (brandId, raw) => {
    const { hex, a } = parseColor(raw);
    const alias = a === 1 ? lookup(brandId, hex) : null;
    return alias ? { alias } : { hex, a };
  };
  const same = (x, y) => JSON.stringify(x) === JSON.stringify(y);

  const semName = (p) => names.semantic[p] || p.replace(/\./g, '/');
  const tokenPaths = Object.keys(flat(data.flint.semantic.light));
  const semantic = [];
  const brandVars = new Map(); // figma name -> { values: { brandFigma: value } }

  for (const p of tokenPaths) {
    const entry = { code: `semantic.${p}`, name: semName(p), values: {} };
    for (const m of MODES) {
      const perBrand = Object.fromEntries(brands.map((b) => {
        const raw = flat(data[b.id].semantic[m.id])[p];
        if (raw === undefined) throw new Error(`${b.id} has no semantic.${m.id}.${p}`);
        return [b.figma, valueFor(b.id, raw)];
      }));
      const first = Object.values(perBrand)[0];
      if (Object.values(perBrand).every((v) => same(v, first))) {
        entry.values[m.figma] = first;
        continue;
      }
      const brandName = `${names.brand[p] || 'brand/' + semName(p)}/${m.key}`;
      const prev = brandVars.get(brandName);
      if (prev && !same(prev.values, perBrand)) {
        throw new Error(`Brand variable ${brandName} is shared by two tokens whose brand values differ. Give one its own name in figma-names.json.`);
      }
      brandVars.set(brandName, { values: perBrand });
      entry.values[m.figma] = { brand: brandName };
    }
    semantic.push(entry);
  }

  return {
    $generated: 'node scripts/figma-sync.mjs',
    collections: {
      primitives: { name: 'Primitives', modes: ['Value'] },
      brand: { name: 'Brand', modes: brands.map((b) => b.figma) },
      semantic: { name: 'Semantic', modes: MODES.map((m) => m.figma) },
    },
    primitives: [...primitives].map(([name, hex]) => ({ name, hex })),
    brand: [...brandVars].map(([name, v]) => ({ name, values: v.values })),
    semantic,
    figmaOnly: names.figmaOnly,
  };
}

// ---- Apply and verify helpers (run through the Figma MCP's use_figma tool) ----

const HELPERS = `const toRGB=(s)=>{const [h,a]=s.split('@');const n=i=>parseInt(h.slice(i,i+2),16)/255;return {r:n(1),g:n(3),b:n(5),a:a===undefined?1:Number(a)};};
const cols=await figma.variables.getLocalVariableCollectionsAsync();
const col=(n)=>{const c=cols.find(c=>c.name===n);if(!c)throw new Error('no collection '+n);return c;};
const all=await figma.variables.getLocalVariablesAsync();
const byName=(c,n)=>all.find(v=>v.variableCollectionId===c.id&&v.name===n);
const P=col('Primitives'),B=col('Brand'),S=col('Semantic');
const resolveRef=(s)=>{if(s.startsWith('p:')){const v=byName(P,s.slice(2));if(!v)throw new Error('missing primitive '+s);return figma.variables.createVariableAlias(v);}if(s.startsWith('b:')){const v=byName(B,s.slice(2));if(!v)throw new Error('missing brand var '+s);return figma.variables.createVariableAlias(v);}return toRGB(s);};
const modeId=(c,n)=>{const m=c.modes.find(m=>m.name===n);if(!m)throw new Error('no mode '+n+' in '+c.name);return m.modeId;};
`;
const enc = (v) => (v.alias ? `p:${v.alias}` : v.brand ? `b:${v.brand}` : v.hex + (v.a !== 1 ? `@${v.a}` : ''));
const scopeFor = (n) => n.startsWith('text/') ? ['TEXT_FILL'] : /^(surface|overlay)\//.test(n) ? ['FRAME_FILL', 'SHAPE_FILL'] : n.startsWith('border/') ? ['STROKE_COLOR'] : ['ALL_FILLS', 'STROKE_COLOR'];

/** Three use_figma scripts, run in order: primitives and modes, Brand, Semantic. Upserts by name, so IDs and bindings survive. Never deletes. */
export function applyScripts(plan) {
  const bm = plan.collections.brand.modes, sm = plan.collections.semantic.modes;
  const upsert = (coll, scopes) => `const created=[],updated=[];
for(const [name,vals,sc] of DATA){let v=byName(${coll},name);if(!v){v=figma.variables.createVariable(name,${coll},'COLOR');v.scopes=${scopes};created.push(v.id);all.push(v);}else updated.push(v.id);MODES.forEach((m,i)=>v.setValueForMode(modeId(${coll},m),resolveRef(vals[i])));}
return {created:created.length,updated:updated.length,createdIds:created};`;
  return [
    HELPERS + `const DATA=${JSON.stringify(plan.primitives.map((p) => [p.name, p.hex]))};
const created=[],updated=[];
for(const [name,hex] of DATA){let v=byName(P,name);if(!v){v=figma.variables.createVariable(name,P,'COLOR');v.scopes=[];created.push(v.id);all.push(v);}else updated.push(v.id);v.setValueForMode(P.modes[0].modeId,toRGB(hex));}
const addedModes=[];
for(const n of ${JSON.stringify(bm)}){if(!B.modes.find(m=>m.name===n))addedModes.push(n+':'+B.addMode(n));}
for(const n of ${JSON.stringify(sm)}){if(!S.modes.find(m=>m.name===n))addedModes.push(n+':'+S.addMode(n));}
return {created:created.length,updated:updated.length,createdIds:created,addedModes};`,
    HELPERS + `const MODES=${JSON.stringify(bm)};const DATA=${JSON.stringify(plan.brand.map((b) => [b.name, bm.map((m) => enc(b.values[m]))]))};\n` + upsert('B', '[]'),
    HELPERS + `const MODES=${JSON.stringify(sm)};const DATA=${JSON.stringify(plan.semantic.map((s) => [s.name, sm.map((m) => enc(s.values[m])), scopeFor(s.name)]))};\n` + upsert('S', 'sc'),
  ];
}

/** Read-only use_figma script: every Semantic color resolved per Brand mode, for verify(). */
export const READBACK = `const cols=await figma.variables.getLocalVariableCollectionsAsync();
const B=cols.find(c=>c.name==='Brand'),S=cols.find(c=>c.name==='Semantic');
const all=await figma.variables.getLocalVariablesAsync();const byId=Object.fromEntries(all.map(v=>[v.id,v]));
const h=x=>Math.round(x*255).toString(16).padStart(2,'0');
const res=(val,bm)=>{let v=val,g=0;while(v&&v.type==='VARIABLE_ALIAS'&&g++<8){const t=byId[v.id];const m=t.variableCollectionId===B.id?bm:Object.keys(t.valuesByMode)[0];v=t.valuesByMode[m];}if(!v||!('r' in v))return '?';return '#'+h(v.r)+h(v.g)+h(v.b)+(v.a!==undefined&&v.a<1?'@'+(+v.a.toFixed(2)):'');};
const out={brands:B.modes.map(m=>m.name),modes:S.modes.map(m=>m.name),rows:{}};
for(const id of S.variableIds){const v=byId[id];if(v.resolvedType!=='COLOR')continue;out.rows[v.name]=B.modes.map(bm=>S.modes.map(sm=>res(v.valuesByMode[sm.modeId],bm.modeId)).join(','));}
return out;`;

/** Compares a READBACK result with the built tokens. Returns a list of mismatches (empty means Figma matches code). */
export function verify(readback, { names = read(NAMES_FILE), brands = brandList(names), load = read } = {}) {
  const bad = [];
  let checked = 0;
  for (const b of brands) {
    const bi = readback.brands.indexOf(b.figma);
    if (bi < 0) { bad.push(`Figma has no Brand mode "${b.figma}"`); continue; }
    const d = load(b.file);
    for (const m of MODES) {
      const mi = readback.modes.indexOf(m.figma);
      if (mi < 0) { bad.push(`Figma has no Semantic mode "${m.figma}"`); continue; }
      for (const [p, raw] of Object.entries(flat(d.semantic[m.id]))) {
        const name = names.semantic[p] || p.replace(/\./g, '/');
        const row = readback.rows[name];
        if (!row) { bad.push(`Figma has no Semantic variable "${name}"`); continue; }
        const c = parseColor(raw);
        const want = c.hex + (c.a < 1 ? `@${c.a}` : '');
        const got = row[bi].split(',')[mi];
        checked++;
        if (got !== want) bad.push(`${b.id} ${m.figma} ${name}: Figma ${got}, code ${want}`);
      }
    }
  }
  return { checked, bad: [...new Set(bad)] };
}

if (import.meta.url === `file://${process.argv[1]}`) {
  const args = process.argv.slice(2);
  const outDir = path.join(root, 'dist/figma');
  if (args[0] === '--verify') {
    const rb = JSON.parse(fs.readFileSync(args[1], 'utf8'));
    const { checked, bad } = verify(rb);
    console.log(`Figma verify: ${checked} values checked, ${bad.length} mismatch(es).`);
    bad.slice(0, 50).forEach((b) => console.log(`  FAIL ${b}`));
    process.exit(bad.length ? 1 : 0);
  }
  const plan = buildPlan();
  const json = JSON.stringify(plan, null, 2) + '\n';
  if (args[0] === '--check') {
    const current = fs.existsSync(path.join(outDir, 'variables.json')) ? fs.readFileSync(path.join(outDir, 'variables.json'), 'utf8') : '';
    if (current !== json) { console.error('dist/figma/variables.json is out of date with the tokens. Run npm run build.'); process.exit(1); }
    console.log('Figma plan matches the tokens.');
    process.exit(0);
  }
  fs.mkdirSync(outDir, { recursive: true });
  fs.writeFileSync(path.join(outDir, 'variables.json'), json);
  applyScripts(plan).forEach((code, i) => fs.writeFileSync(path.join(outDir, `apply-${i + 1}.js`), code + '\n'));
  fs.writeFileSync(path.join(outDir, 'readback.js'), READBACK + '\n');
  const aliased = plan.semantic.flatMap((s) => Object.values(s.values)).filter((v) => v.brand).length;
  console.log(`Figma plan: ${plan.primitives.length} primitives, ${plan.brand.length} brand variables x ${plan.collections.brand.modes.length} brands, ${plan.semantic.length} semantic x ${plan.collections.semantic.modes.length} modes (${aliased} mode values from Brand). Wrote dist/figma/.`);
}
