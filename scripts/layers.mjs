/**
 * Brand and platform layers (ASDS-86). tokens.json is the base: the flint brand on the web.
 * A brand file (brands/<name>.json) and a platform file (platforms/<name>.json) are deep-merged
 * on top, in that order, before references resolve. So a brand that repoints
 * semantic.light.action.focusRing, or a platform that sets control.md, flows through every
 * component token that references them.
 *
 * Rules, checked here so a bad layer fails the build:
 *   - Every overridden path must already exist in the base. Typos fail instead of adding a
 *     dead token. Brands may add whole new color ramps and type styles; platforms may add type styles.
 *   - Platforms change sizes, targets and type only. No color, semantic, shadow or component
 *     values, so contrast stays a per-brand check.
 *   - Keys starting with "$" ($description, $source) are notes and are dropped.
 *
 * Increase Contrast. semantic.lightContrast and semantic.darkContrast are sparse: they
 * list only the tokens that change when the system asks for more contrast (iOS and macOS Increase
 * Contrast, prefers-contrast: more on the web). Every other token falls back to light or dark.
 * The order is: base light, brand light, base contrast changes, brand contrast changes. Rules:
 *   - A contrast path must exist in semantic.light (or dark). It is a new value, never a new name.
 *   - If a brand changes a light (or dark) token that Increase Contrast also changes, the brand
 *     must give its own contrast value too. Otherwise the base contrast value would quietly
 *     replace the brand's color.
 */
import { readFileSync, existsSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { dirname, join } from 'node:path';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');

export const BRANDS = ['flint', 'accessspark', 'innersparkmedia', 'studio', 'tubhop', 'squadhop', 'hamhop'];
export const PLATFORMS = ['web', 'ios'];
export const DEFAULT_BRAND = 'flint';

// Where a layer may add keys the base doesn't have.
const MAY_ADD = { brand: ['color', 'typography'], platform: ['typography'] };
const PLATFORM_BLOCKED = ['color', 'semantic', 'shadow', 'shadowDark', 'component'];

const isGroup = (v) => v && typeof v === 'object' && !Array.isArray(v);
const strip = (node) => (isGroup(node)
  ? Object.fromEntries(Object.entries(node).filter(([k]) => !k.startsWith('$')).map(([k, v]) => [k, strip(v)]))
  : node);

function merge(base, layer, kind, name, path = []) {
  const out = { ...base };
  for (const [k, v] of Object.entries(layer)) {
    const p = [...path, k];
    const where = `${kind} "${name}": ${p.join('.')}`;
    if (kind === 'platform' && path.length === 0 && PLATFORM_BLOCKED.includes(k)) {
      throw new Error(`${where}: platforms change sizes, targets and type, not ${k}`);
    }
    if (!(k in base)) {
      if (path.length === 1 && MAY_ADD[kind].includes(path[0])) { out[k] = v; continue; }
      throw new Error(`${where} is not in tokens.json. Fix the path, or add the token to the base first`);
    }
    if (isGroup(base[k]) !== isGroup(v)) throw new Error(`${where}: a group can only replace a group, and a value a value`);
    out[k] = isGroup(v) ? merge(base[k], v, kind, name, p) : v;
  }
  return out;
}

// Increase Contrast modes and the mode each one falls back to.
export const CONTRAST_MODES = { lightContrast: 'light', darkContrast: 'dark' };

const leafPaths = (node, path = []) => Object.entries(node || {}).flatMap(([k, v]) => (isGroup(v) ? leafPaths(v, [...path, k]) : [[...path, k]]));
const has = (obj, path) => path.reduce((o, k) => (o && typeof o === 'object' && k in o ? o[k] : undefined), obj) !== undefined;

/** Pull the sparse contrast sets out of a layer, so the plain merge never sees them. */
function takeContrast(layer, where) {
  const out = {};
  for (const mode of Object.keys(CONTRAST_MODES)) {
    out[mode] = strip((layer.semantic && layer.semantic[mode]) || {});
    if (layer.semantic) delete layer.semantic[mode];
  }
  return out;
}

function checkContrastPaths(set, base, where) {
  for (const [mode, from] of Object.entries(CONTRAST_MODES)) {
    for (const p of leafPaths(set[mode])) {
      if (!has(base.semantic[from], p)) throw new Error(`${where}: semantic.${mode}.${p.join('.')} has no semantic.${from}.${p.join('.')}. Increase Contrast gives existing tokens new values; it can't add names`);
    }
  }
}

const readLayer = (dir, name) => {
  const file = join(root, dir, `${name}.json`);
  if (!existsSync(file)) throw new Error(`No ${dir}/${name}.json`);
  return strip(JSON.parse(readFileSync(file, 'utf8')));
};

/** tokens.json with the brand, then the platform, merged on top. References are still unresolved. */
export function loadSource({ brand = DEFAULT_BRAND, platform = 'web' } = {}) {
  if (!BRANDS.includes(brand)) throw new Error(`Unknown brand "${brand}". Brands: ${BRANDS.join(', ')}`);
  if (!PLATFORMS.includes(platform)) throw new Error(`Unknown platform "${platform}". Platforms: ${PLATFORMS.join(', ')}`);
  let source = JSON.parse(readFileSync(join(root, 'tokens.json'), 'utf8'));
  const baseContrast = takeContrast(source);
  checkContrastPaths(baseContrast, source, 'tokens.json');
  const brandLayer = readLayer('brands', brand);
  const brandContrast = takeContrast(brandLayer);
  checkContrastPaths(brandContrast, source, `brand "${brand}"`);
  // A brand that owns a token Increase Contrast changes must say what it becomes.
  for (const [mode, from] of Object.entries(CONTRAST_MODES)) {
    for (const p of leafPaths(baseContrast[mode])) {
      if (has(brandLayer.semantic && brandLayer.semantic[from], p) && !has(brandContrast[mode], p)) {
        throw new Error(`brand "${brand}" sets semantic.${from}.${p.join('.')}, which Increase Contrast also changes. Add semantic.${mode}.${p.join('.')} to brands/${brand}.json`);
      }
    }
  }
  source = merge(source, brandLayer, 'brand', brand);
  source = merge(source, readLayer('platforms', platform), 'platform', platform);
  const deep = (a, b) => { const o = { ...a }; for (const [k, v] of Object.entries(b)) o[k] = isGroup(v) && isGroup(a[k]) ? deep(a[k], v) : v; return o; };
  for (const [mode, from] of Object.entries(CONTRAST_MODES)) {
    source.semantic[mode] = deep(deep(source.semantic[from], baseContrast[mode]), brandContrast[mode]);
  }
  return source;
}

/** The brand this process builds or checks: FLINT_BRAND, or flint. */
export const currentBrand = () => process.env.FLINT_BRAND || DEFAULT_BRAND;

/** dist/ for flint; dist/brands/<brand>/ for the others. */
export const distFor = (brand) => (brand === DEFAULT_BRAND ? join(root, 'dist') : join(root, 'dist', 'brands', brand));
