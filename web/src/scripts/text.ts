// Gemeinsame Helfer der Skripte (aus site/seite.js).

/** Für Vergleiche: klein, ohne Akzente, ß als ss. */
export const flach = (s: string): string => s.toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/ß/g, 'ss');

/** Text für HTML maskieren. */
export const esc = (s: string): string =>
  s.replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c]!);
