// Nationalrat: 183 Sitze, die Regel aus BVG/Verfassungsgesetz.lean (`beschlossen`). Aus site/seite.js; geladen, wenn der
// Rechner sichtbar wird (beispiele.ts).
import { SITZE as N, verfassungsgesetzBeschlossen } from './regeln';

export function einrichten(ab: HTMLElement): void {
  const [ja, nein] = ab.querySelectorAll('input') as unknown as [HTMLInputElement, HTMLInputElement];
  const [aja, anein] = ab.querySelectorAll('output') as unknown as [HTMLOutputElement, HTMLOutputElement];
  const reihen = 7, r0 = 46, dr = 13, laengen = Array.from({ length: reihen }, (_, i) => r0 + i * dr);
  const summe = laengen.reduce((a, b) => a + b);
  const anz = laengen.map((r) => Math.round(N * r / summe)); anz[reihen - 1]! += N - anz.reduce((a, b) => a + b);
  const punkte: [number, number, number][] = [];
  anz.forEach((n, i) => {
    for (let k = 0; k < n; k++) {
      const w = Math.PI * (1 - k / (n - 1)); punkte.push([w, 130 + laengen[i]! * Math.cos(w), 130 - laengen[i]! * Math.sin(w)]);
    }
  });
  punkte.sort((a, b) => b[0] - a[0]);
  ab.querySelector('.sitze')!.innerHTML = '<svg viewBox="0 0 260 136">'
    + punkte.map((p) => `<circle cx="${p[1].toFixed(1)}" cy="${p[2].toFixed(1)}" r="4.4"/>`).join('') + '</svg>';
  const kreise = [...ab.querySelectorAll('circle')], aus = ab.querySelector('.ergebnis')!;
  const probe = ab.querySelectorAll('.probe li'), beispiel = ab.querySelector('.beispiel pre')!, womit = ab.querySelector('.womit')!;
  function zeigen(e?: Event) {
    let j = +ja.value, n = +nein.value;
    if (j + n > N) { if (e && e.target === ja) { n = N - j; nein.value = String(n); } else { j = N - n; ja.value = String(j); } }
    aja.value = String(j); anein.value = String(n);
    kreise.forEach((c, i) => c.setAttribute('class', i < j ? 'ja' : i >= N - n ? 'nein' : ''));
    const da = j + n, gut = verfassungsgesetzBeschlossen(da, j, n);
    ab.dataset.ergebnis = gut ? 'ja' : 'nein';
    const grund = 2 * da < N ? `Nur ${da} von 183 stimmen ab, nötig ist die Anwesenheit von mindestens 92.`
      : gut ? `${j} von ${da} abgegebenen Stimmen sind ${3 * j === 2 * da ? 'genau' : 'mehr als'} zwei Drittel.`
      : `${j} von ${da} abgegebenen Stimmen sind weniger als zwei Drittel.`;
    aus.innerHTML = `<b>${gut ? 'Beschlossen.' : 'Nicht beschlossen.'}</b> ${grund}`;
    // rechts: dieselben Zahlen in der Lean-Definition, dazu der Satz, den Lean für genau diese Abstimmung prüft
    const J = `<b class="j">${j}</b>`, Z = `<b class="n">${n}</b>`;
    ([[`2 * ${da} ≥ 183`, 2 * da >= N], [`0 < ${j}`, j > 0], [`3 * ${j} ≥ 2 * (${j} + ${n})`, 3 * j >= 2 * da], [`${j} + ${n} ≤ ${da}`, true]] as const)
      .forEach(([text, gilt], i) => { probe[i]!.className = gilt ? '' : 'nein'; probe[i]!.firstChild!.textContent = text; });
    const satz = 3 * n > da;
    beispiel.innerHTML = gut ? `<b class="k">example</b> : beschlossen ${da} ${J} ${Z} := <b class="k">by</b> decide`
      : `<b class="k">example</b> : ¬ beschlossen ${da} ${J} ${Z} :=\n  `
        + (satz ? `sperrminoritaet ${da} ${J} ${Z} (<b class="k">by</b> decide)` : '<b class="k">by</b> decide');
    womit.textContent = !gut && satz ? 'Mehr als ein Drittel Nein: Hier genügt der allgemeine Satz von unten.' : 'Lean rechnet diesen einen Fall aus.';
  }
  ja.addEventListener('input', zeigen); nein.addEventListener('input', zeigen); zeigen();
}
