// Wohnhaus: die Regel aus WEG/Beschluss.lean (`mehrheitAller`, `zweiDrittel`, `ergebnis`), gezählt nach Anteilen. Aus
// site/seite.js; geladen, wenn der Rechner sichtbar wird (beispiele.ts).
import { umlaufbeschluss } from './regeln';

type Stimme = 'j' | 'n' | '';
interface Wohnung { anteil: number; stimme: Stimme; top: number; knopf: HTMLButtonElement }

export function einrichten(um: HTMLElement): void {
  // je Stockwerk drei Wohnungen mit zusammen 240 Anteilen: So ist die Breite (und die Fläche) jeder Wohnung ihr Anteil
  const haus: [number, Stimme, number, Stimme, number, Stimme][] = [[130, 'j', 70, '', 40, 'j'], [85, '', 95, 'j', 60, 'n'],
    [120, 'n', 45, '', 75, ''], [65, '', 105, 'j', 70, ''], [90, 'j', 30, '', 120, ''], [55, '', 100, 'j', 85, ''], [110, '', 80, 'j', 50, 'n']];
  const wohnungen: Wohnung[] = [], G = 1680;
  const worte = { j: 'Ja', n: 'Nein', '': 'Enthaltung' }, weiter: Record<Stimme, Stimme> = { j: 'n', n: '', '': 'j' };
  const klasse = { j: 'ja', n: 'nein', '': '' };
  haus.forEach((stock, i) => {
    const reihe = document.createElement('div');
    for (let k = 0; k < 6; k += 2) {
      const b = document.createElement('button');
      const w: Wohnung = { anteil: stock[k] as number, stimme: stock[k + 1] as Stimme, top: (6 - i) * 3 + k / 2 + 1, knopf: b };
      b.type = 'button'; b.style.flexGrow = String(w.anteil);
      b.addEventListener('click', () => { w.stimme = weiter[w.stimme]; rechnen(); });
      wohnungen.push(w); reihe.append(b);
    }
    um.querySelector('.haus')!.append(reihe);
  });
  const P = (teil: number, r: number) =>
    [100 - r * Math.cos(Math.PI * teil), 100 - r * Math.sin(Math.PI * teil)].map((x) => x.toFixed(2)).join(' ');
  const strich = (teil: number, r1: number, r2: number, art: string) => `<path class="${art}" d="M${P(teil, r1)}L${P(teil, r2)}"/>`;
  const text = (teil: number, r: number, s: string) => {
    const [x, y] = P(teil, r).split(' ');
    return `<text x="${x}" y="${y}" text-anchor="${teil < .42 ? 'end' : teil > .58 ? 'start' : 'middle'}">${s}</text>`;
  };
  const zeilen = um.querySelectorAll('.probe li'), code = um.querySelector('.beispiel pre')!;
  function rechnen() {
    const summe = (s: Stimme) => wohnungen.filter((w) => w.stimme === s).reduce((a, w) => a + w.anteil, 0);
    const j = summe('j'), n = summe('n'), da = j + n;
    wohnungen.forEach((w) => {
      w.knopf.className = klasse[w.stimme]; w.knopf.textContent = String(w.anteil);
      w.knopf.setAttribute('aria-label', `Top ${w.top}, ${w.anteil} Anteile: ${worte[w.stimme]}`); w.knopf.title = `Top ${w.top}: ${worte[w.stimme]}`;
    });
    // der Halbkreis ist das ganze Haus: links die Ja-Anteile, rechts die Nein-Anteile, je Wohnung eine Stufe
    let von = 0;
    const stufen = (['j', '', 'n'] as Stimme[]).flatMap((s) => wohnungen.filter((w) => w.stimme === s)).map((w) => {
      const bis = von + w.anteil / G, a = von + .0012, b = bis - .0012; von = bis;
      return `<path class="${klasse[w.stimme]}" d="M${P(a, 88)}A88 88 0 0 1 ${P(b, 88)}L${P(b, 58)}A58 58 0 0 0 ${P(a, 58)}Z"/>`;
    });
    um.querySelector('.bogen')!.innerHTML = '<svg viewBox="-12 -6 224 110">' + stufen.join('') + strich(1 / 3, 56, 92, 'marke') + text(1 / 3, 95, '⅓ aller')
      + strich(1 / 2, 56, 92, 'marke') + text(1 / 2, 95, '½ aller') + (da ? strich(2 / 3 * da / G, 50, 66, 'marke zwei') : '')
      + `<text class="zahl" x="100" y="84" text-anchor="middle">${j}</text><text x="100" y="97" text-anchor="middle">Ja von ${G} Anteilen</text></svg>`;
    const { haelfte, zweidrittel, drittel, weg2, gericht, art } = umlaufbeschluss(G, j, n);
    um.dataset.ergebnis = { beschlossen: 'ja', gericht: 'offen', abgelehnt: 'nein' }[art];
    const grund = haelfte && weg2 ? `Beide Wege führen zum Ja: ${j} Anteile sind mehr als die Hälfte aller ${G} und mindestens zwei Drittel der ${da} abgegebenen.`
      : haelfte ? `Weg 1: ${j} Anteile sind mehr als die Hälfte aller ${G}.`
      : weg2 ? `Weg 2: ${j} der ${da} abgegebenen Anteile sind mindestens zwei Drittel und auch mindestens ein Drittel aller ${G}.`
      : gericht ? `${j} Anteile dafür, ebenso viele dagegen. Jeder Wohnungseigentümer kann das Gericht entscheiden lassen.`
      : !da ? 'Niemand hat abgestimmt.'
      : !drittel ? `${j} Anteile sind weniger als ein Drittel aller ${G}. Das reicht auf keinem Weg.`
      : `${j} Anteile sind nicht mehr als die Hälfte aller ${G} und weniger als zwei Drittel der ${da} abgegebenen.`;
    um.querySelector('.ergebnis')!.innerHTML =
      `<b>${{ beschlossen: 'Beschlossen.', gericht: 'Stimmengleichheit.', abgelehnt: 'Nicht beschlossen.' }[art]}</b> ${grund}`;
    ([[haelfte], [haelfte, `${G} < 2 * ${j}`], [weg2], [zweidrittel, `2 * (${j} + ${n}) ≤ 3 * ${j}`], [drittel, `${G} ≤ 3 * ${j}`]] as [boolean, string?][])
      .forEach(([gilt, formel], i) => {
        zeilen[i]!.classList.toggle('nein', !gilt); if (formel) zeilen[i]!.firstChild!.textContent = formel;
      });
    code.innerHTML = `<b class="k">example</b> : ${gericht ? 'ergebnis' : 'beschlossen'} ${G} <b class="j">${j}</b> <b class="n">${n}</b> = `
      + `${gericht ? '.gericht' : art === 'beschlossen'} := <b class="k">by</b> decide`;
    um.querySelector('.womit')!.textContent = gericht
      ? 'Im Modell ist das Gericht bei Stimmengleichheit ein eigener Ausgang, neben beschlossen und abgelehnt.' : 'Lean rechnet diesen einen Fall aus.';
  }
  rechnen();
}
