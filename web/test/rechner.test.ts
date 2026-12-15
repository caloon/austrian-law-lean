// Die Regeln der Rechner der Startseite (src/scripts/rechner/regeln.ts) gegen die Lean-Definitionen: Die Werte rechnet
// verify/RechnerWerte.lean (Pfad in RECHNER_WERTE, siehe verify/check_astro.sh). Läuft mit `node --test` (Node 24 liest
// TypeScript ohne Übersetzer); keine weitere Abhängigkeit.
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { test } from 'node:test';
import {
  AVAB, ENDE, FAMILIENBONUS, SITZE, VERKEHRSABSETZBETRAG, steuer, tarif, umlaufbeschluss, verfassungsgesetzBeschlossen, zuschlag,
} from '../src/scripts/rechner/regeln.ts';

interface Werte {
  nationalrat: string[]; wohnhaus: string[]; tarif: number[]; verkehr: number[]; avab: number[]; fbp: number;
  steuer: [number, number, boolean, boolean, number][];
}
const pfad = process.env.RECHNER_WERTE;
if (!pfad) throw new Error('RECHNER_WERTE fehlt: Pfad zur Ausgabe von `lake env lean --run verify/RechnerWerte.lean`');
const lean = JSON.parse(readFileSync(pfad, 'utf-8')) as Werte;

test('Nationalrat: jede Abstimmung mit höchstens 183 Stimmen wie BVG.Verfassungsgesetz.beschlossen', () => {
  assert.equal(lean.nationalrat.length, SITZE + 1);
  lean.nationalrat.forEach((zeile, ja) => [...zeile].forEach((z, nein) =>
    assert.equal(verfassungsgesetzBeschlossen(ja + nein, ja, nein), z === '1', `ja ${ja}, nein ${nein}`)));
});

test('Wohnhaus: 1680 Anteile, jede Verteilung in Schritten von 5 wie WEG.Beschluss.ergebnis', () => {
  const art = { b: 'beschlossen', g: 'gericht', a: 'abgelehnt' } as const;
  lean.wohnhaus.forEach((zeile, k) => [...zeile].forEach((z, m) =>
    assert.equal(umlaufbeschluss(1680, 5 * k, 5 * m).art, art[z as keyof typeof art], `ja ${5 * k}, nein ${5 * m}`)));
});

test('Einkommensteuer: Tarif für jedes Einkommen bis 120 000 Euro wie steuerGenau tarif2026 (Hundertstel Cent)', () => {
  assert.equal(lean.tarif.length, ENDE + 1);
  lean.tarif.forEach((t, x) => assert.equal(100 * tarif(x), t, `x ${x}`));
});

test('Absetzbeträge: Verkehrsabsetzbetrag samt Zuschlag, AVAB und Familienbonus Plus wie in Lean', () => {
  lean.verkehr.forEach((v, x) => assert.equal(VERKEHRSABSETZBETRAG + zuschlag(x), v, `x ${x}`));
  assert.deepEqual([0, ...AVAB], lean.avab);
  assert.equal(FAMILIENBONUS, lean.fbp);
});

test('Steuer nach Absetzbeträgen wie steuerNachAbsetzbetraegen, alle Fälle des Rechners', () => {
  assert.ok(lean.steuer.length > 1000);
  for (const [x, kinder, allein, arbeit, s] of lean.steuer) {
    assert.equal(steuer(x, kinder, allein, arbeit).S, s, `x ${x}, kinder ${kinder}, allein ${allein}, arbeit ${arbeit}`);
  }
});
