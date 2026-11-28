/**
 * MUI theme factory for Flint. Returns a ready MUI theme wired to the Flint tokens,
 * in light or dark. Optional `overrides` are deep-merged on top (MUI semantics).
 *
 *   import { createFlintTheme } from '@innerspark/flint/mui';
 *   const theme = createFlintTheme('light');
 *
 * @mui/material is a peer dependency (optional); only needed if you import this entry.
 */
import { createTheme } from '@mui/material/styles';
import { flintThemeOptions } from './options.mjs';

/**
 * createFlintTheme('light')
 * createFlintTheme('light', overrides)
 * createFlintTheme({ mode: 'light', density: 'compact', overrides })
 * createFlintTheme({ mode: 'dark', contrast: 'more' })   // Increase Contrast
 *
 * MUI can't follow prefers-contrast by itself. Read it with
 * matchMedia('(prefers-contrast: more)') and rebuild the theme when it changes.
 *
 * The positional forms are kept for backward compatibility; the object form is the way
 * to pass a density.
 */
export function createFlintTheme(modeOrOptions = 'light', overrides) {
  const opts = typeof modeOrOptions === 'string' ? { mode: modeOrOptions, overrides } : (modeOrOptions || {});
  const base = flintThemeOptions(opts.mode || 'light', opts.density || 'comfortable', opts.contrast || 'standard');
  return opts.overrides ? createTheme(base, opts.overrides) : createTheme(base);
}

export { flintThemeOptions };
export default createFlintTheme;
