// Ziel eines Links aus den Daten: Pfade ab der Wurzel der Seite bekommen `base` (Entscheidung 8.3), fremde Adressen bleiben.
export function ziel(pfad: string): string {
  return /^[a-z]+:/.test(pfad) ? pfad : import.meta.env.BASE_URL + pfad;
}
