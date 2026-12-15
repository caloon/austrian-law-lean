// Suche über die Titel aller Seiten (aus site/seite.js). Geladen von grund.ts beim ersten Fokus auf das Suchfeld oder beim ersten
// Tippen; das Verzeichnis `suche.json` kommt im selben Zug.
import { flach } from './text';

interface Eintrag { titel: string; pfad: string; bereich: string; flach: string; kopf: string }

export function einrichten(feld: HTMLElement, basis: string): void {
  const ein = feld.firstChild as HTMLInputElement, liste = feld.lastChild as HTMLUListElement;
  let seiten: Promise<Eintrag[] | null> | undefined, wahl = -1;
  const laden = () => seiten ??= fetch(basis + 'suche.json').then((r) => r.json() as Promise<[string, string, string][]>)
    .then((l) => l.map(([titel, pfad, bereich]) => ({ titel, pfad, bereich, flach: flach(titel + ' ' + bereich), kopf: flach(titel) })))
    .catch(() => { seiten = undefined; return null; });  // beim nächsten Tippen neu versuchen
  const hinweis = (text: string) => Object.assign(document.createElement('li'), { className: 'leer', textContent: text });
  async function suchen() {
    const eingabe = ein.value, worte = flach(eingabe).split(/\s+/).filter(Boolean);
    wahl = -1;
    if (!worte.length) { liste.hidden = true; return; }
    const verzeichnis = await laden();
    if (ein.value !== eingabe) return;  // inzwischen weitergetippt oder geleert
    if (!verzeichnis) {
      liste.replaceChildren(hinweis('Das Verzeichnis der Seiten ließ sich nicht laden. Bitte noch einmal tippen.')); liste.hidden = false; return;
    }
    const alle = verzeichnis.filter((s) => worte.every((w) => s.flach.includes(w)));
    const rang = (s: Eintrag) => (s.kopf.startsWith(worte[0]!) ? 0 : s.kopf.includes(worte[0]!) ? 1 : 2) + (s.pfad.includes('/') ? .5 : 0);
    alle.sort((a, b) => rang(a) - rang(b));
    liste.replaceChildren(...(alle.length ? alle.slice(0, 12).map((s) => {
      const li = document.createElement('li'), a = document.createElement('a'), k = document.createElement('small');
      a.href = basis + s.pfad; a.textContent = s.titel; k.textContent = s.bereich; a.append(k); li.append(a); return li;
    }) : [hinweis('Keine Seite mit diesem Titel. Versuchen Sie ein Gesetz (ABGB) oder ein Thema (Miete).')]));
    if (alle.length > 12) liste.append(hinweis(`${alle.length - 12} weitere, bitte genauer suchen`));
    liste.hidden = false;
  }
  ein.addEventListener('input', suchen);
  ein.addEventListener('focus', () => { laden(); if (ein.value) suchen(); });
  ein.addEventListener('keydown', (e) => {
    const a = liste.hidden ? [] : [...liste.querySelectorAll('a')];
    if (e.key === 'Escape') { liste.hidden = true; return; }
    if (e.key === 'Enter' && a.length) { location.href = a[Math.max(wahl, 0)]!.href; return; }
    if (e.key !== 'ArrowDown' && e.key !== 'ArrowUp' || !a.length) return;
    e.preventDefault();
    wahl = (wahl + (e.key === 'ArrowDown' ? 1 : -1) + a.length) % a.length;
    a.forEach((x, i) => x.classList.toggle('wahl', i === wahl));
  });
  document.addEventListener('click', (e) => { if (!feld.contains(e.target as Node)) liste.hidden = true; });
  // geladen beim ersten Fokus oder Tippen: das Verzeichnis gleich holen, was schon dasteht gleich suchen
  laden();
  if (ein.value) suchen();
}
