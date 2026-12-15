// Die Regeln der drei Rechner der Startseite, abgeschrieben aus den Lean-Dateien (ohne DOM, damit ein Test sie mit Lean
// vergleichen kann). Geld in Cent, Einkommen in Euro wie in den Rechnern.

/** Nationalrat: 183 Sitze, Art 44 Abs 1 B-VG (`BVG/Verfassungsgesetz.lean`, `beschlossen anwesend ja nein`). */
export const SITZE = 183;
export function verfassungsgesetzBeschlossen(anwesend: number, ja: number, nein: number): boolean {
  return 2 * anwesend >= SITZE && 0 < ja && 3 * ja >= 2 * (ja + nein) && ja + nein <= anwesend;
}

/** Wohnhaus: § 24 Abs 4 WEG (`WEG/Beschluss.lean`, `mehrheitAller`, `zweiDrittel`, `beschlossen`, `ergebnis`). */
export interface Umlauf { haelfte: boolean; zweidrittel: boolean; drittel: boolean; weg2: boolean; gericht: boolean;
  art: 'beschlossen' | 'gericht' | 'abgelehnt' }
export function umlaufbeschluss(alle: number, ja: number, nein: number): Umlauf {
  const da = ja + nein;
  const haelfte = alle < 2 * ja, zweidrittel = 2 * da <= 3 * ja, drittel = alle <= 3 * ja, weg2 = zweidrittel && drittel;
  const gericht = !haelfte && !weg2 && ja === nein && ja > 0;
  return { haelfte, zweidrittel, drittel, weg2, gericht, art: haelfte || weg2 ? 'beschlossen' : gericht ? 'gericht' : 'abgelehnt' };
}

/** Einkommensteuer 2026: `EStG/Tarif.lean` (`tarif2026`, `steuerGenau`) und `EStG/Absetzbetraege.lean`. */
export const GRENZEN = [13539, 21992, 36458, 70365, 104859, 120000];
export const SAETZE = [20, 30, 40, 48, 50];
export const ENDE = 120000;
const teil = (x: number, a: number, b: number) => Math.max(Math.min(x, b) - a, 0);
/** Teil des Einkommens `x` (Euro) in Stufe `i`. */
export const stufenteil = (x: number, i: number): number => teil(x, GRENZEN[i]!, GRENZEN[i + 1]!);
/** Steuer nach dem Tarif in Cent (Prozent mal Euro); `steuerGenau tarif2026 (100 x)` ist das Hundertfache. */
export const tarif = (x: number): number => SAETZE.reduce((s, p, i) => s + p * stufenteil(x, i), 0);
/** Familienbonus Plus je Kind in Cent (`fbpJahrCent false`). */
export const FAMILIENBONUS = 200016;
/** Alleinverdiener- oder Alleinerzieherabsetzbetrag mit 1, 2, 3 Kindern in Cent (`100 * avabEuro betraege2026 k`). */
export const AVAB = [61200, 82800, 110100];
/** Zuschlag zum Verkehrsabsetzbetrag in Cent, sinkt zwischen 19 761 und 30 259 Euro (`verkehrsabsetzbetragCent`). */
export const zuschlag = (x: number): number =>
  x <= 19761 ? 80400 : x >= 30259 ? 0 : 80400 - Math.floor(80400 * (x - 19761) / (30259 - 19761));
export const VERKEHRSABSETZBETRAG = 49600;

export interface Steuer { T: number; bonus: number; wirkt: number; ae: number; va: number; zuschlag: number; S: number }
/** Steuer in Cent nach Tarif und Absetzbeträgen (`steuerNachAbsetzbetraegen`). */
export function steuer(x: number, kinder: number, allein: boolean, arbeit: boolean): Steuer {
  const T = tarif(x);
  const bonus = kinder * FAMILIENBONUS, wirkt = Math.min(T, bonus);  // der Familienbonus Plus endet bei null (Abs 2 Z 1)
  const ae = allein && kinder ? AVAB[kinder - 1]! : 0;
  const z = zuschlag(x), va = arbeit ? VERKEHRSABSETZBETRAG + z : 0;
  return { T, bonus, wirkt, ae, va, zuschlag: z, S: T - wirkt - ae - va };
}
