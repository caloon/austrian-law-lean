// Tabellen mit Klasse `sortierbar` (aus site/seite.js; Tabelle.astro, GesetzeTabelle.astro und Markdown-Tabellen aus Python):
// Klick auf den Spaltenkopf ordnet, der Trichter filtert. Nur auf Seiten mit einer solchen Tabelle geladen (grund.ts).
// Angaben am Kopf: `data-art="zahl"` (nach `data-wert` der Zellen, zuerst absteigend), `data-filter` = text | wahl | zahl,
// `data-einheit` (für die Zahlenfelder). `aria-sort` aus dem Bau sagt, wonach die Tabelle schon geordnet ist. An einer Zelle
// ersetzt `data-wahl` den Text für Auswahlfilter und Ordnung. Zwischenzeilen `tr.gruppe` (Gliederung, `data-tiefe`) bleiben
// nur in der Reihenfolge aus dem Bau stehen; der dritte Klick auf einen Kopf stellt sie wieder her. Zusatzzeilen `tr.zusatz`
// (eine Zelle über die ganze Breite, z. B. ein langer Text zur Zeile darüber) gehören zur Zeile davor: sie wandern beim Ordnen mit
// und verschwinden mit ihr beim Filtern.
import { esc, flach } from './text';

type Richtung = 'ascending' | 'descending';
type Kopf = HTMLTableCellElement & { leeren?: () => void };

const trichter = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3.5 5h17l-6.6 7.6v5.6l-3.8 1.9v-7.5z"/></svg>';
let filterZaehler = 0;

export function einrichten(tabellen: Iterable<HTMLTableElement>): void {
  for (const t of tabellen) einrichtenEine(t);
}

function einrichtenEine(t: HTMLTableElement): void {
  const koepfe = [...t.tHead!.rows[0]!.cells] as Kopf[], body = t.tBodies[0]!, alle = [...body.rows];
  const zeilen = alle.filter((z) => !z.classList.contains('gruppe') && !z.classList.contains('zusatz'));
  const zusatz = new Map<HTMLTableRowElement, HTMLTableRowElement[]>();  // Zeile → ihre Zusatzzeilen
  let eigner: HTMLTableRowElement | undefined;
  for (const z of alle) {
    if (!z.classList.contains('zusatz')) eigner = z.classList.contains('gruppe') ? undefined : z;
    else if (eigner) zusatz.set(eigner, [...(zusatz.get(eigner) ?? []), z]);
  }
  zeilen.forEach((z, i) => { z.dataset.nr = String(i); });  // ursprüngliche Reihenfolge, bei Gleichstand entscheidet sie
  const nr = (z: HTMLTableRowElement) => +z.dataset.nr!;
  const start = koepfe.findIndex((k) => k.hasAttribute('aria-sort'));
  let gebaut = true;  // Reihenfolge aus dem Bau
  const ordnung = new Intl.Collator('de', { numeric: true, sensitivity: 'base' }).compare;
  const zahlig = (i: number) => koepfe[i]!.dataset.art === 'zahl';
  const text = (z: HTMLTableRowElement, i: number) => z.cells[i]!.textContent!.trim();
  const schluessel = (z: HTMLTableRowElement, i: number) => z.cells[i]!.dataset.wahl ?? text(z, i);
  const zahlwert = (z: HTMLTableRowElement, i: number) =>
    parseFloat(z.cells[i]!.dataset.wert ?? text(z, i).replace(/\s/g, '').replace(',', '.'));
  const filter = new Map<number, (z: HTMLTableRowElement) => boolean>();  // Spalte → Prüfung je Zeile

  const stand = document.createElement('p');
  stand.className = 'tabellenstand'; stand.hidden = true; stand.setAttribute('aria-live', 'polite');
  t.closest('.table-wrap')!.before(stand);
  const anwenden = () => {
    let sichtbar = 0;
    for (const z of zeilen) {
      const ja = [...filter.values()].every((f) => f(z)); z.hidden = !ja; sichtbar += +ja;
      zusatz.get(z)?.forEach((x) => { x.hidden = !ja; });
    }
    // eine Gliederungszeile steht nur, wenn bis zur nächsten gleich hohen Einheit eine Zeile sichtbar ist
    const tiefe = (z: HTMLTableRowElement) => +(z.dataset.tiefe || 0);
    alle.forEach((g, gi) => {
      if (!g.classList.contains('gruppe')) return;
      let da = false;
      for (let j = gi + 1; j < alle.length && !da; j++) {
        const z = alle[j]!;
        if (z.classList.contains('gruppe')) { if (tiefe(z) <= tiefe(g)) break; } else if (!z.classList.contains('zusatz')) da = !z.hidden;
      }
      g.hidden = !gebaut || !da;
    });
    koepfe.forEach((k, i) => k.querySelector('.trichter')?.classList.toggle('aktiv', filter.has(i)));
    stand.hidden = !filter.size;
    if (filter.size) {
      stand.innerHTML = `Gezeigt: <b>${sichtbar}</b> von ${zeilen.length} <button type="button">Filter zurücksetzen</button>`;
      stand.querySelector('button')!.onclick = () => { filter.clear(); koepfe.forEach((k) => k.leeren?.()); anwenden(); };
    }
  };

  const ordnen = (i: number, richtung: Richtung | null) => {
    gebaut = !richtung;
    if (gebaut) {
      zeilen.sort((a, b) => nr(a) - nr(b)); body.append(...alle);
      i = start; richtung = start >= 0 ? (koepfe[start]!.dataset.startSort as Richtung) : null;
    } else {
      const r = richtung === 'ascending' ? 1 : -1;
      const wert = zahlig(i)
        ? (a: HTMLTableRowElement, b: HTMLTableRowElement) => (zahlwert(a, i) || 0) - (zahlwert(b, i) || 0)
        : (a: HTMLTableRowElement, b: HTMLTableRowElement) => ordnung(schluessel(a, i), schluessel(b, i));
      zeilen.sort((a, b) => r * wert(a, b) || nr(a) - nr(b));
      body.append(...zeilen.flatMap((z) => [z, ...(zusatz.get(z) ?? [])]));
    }
    koepfe.forEach((k, j) => { if (j === i && richtung) k.setAttribute('aria-sort', richtung); else k.removeAttribute('aria-sort'); });
    anwenden();
  };
  if (start >= 0) koepfe[start]!.dataset.startSort = koepfe[start]!.getAttribute('aria-sort')!;

  koepfe.forEach((k, i) => {
    const name = k.textContent!.trim();
    const knopf = document.createElement('button');
    knopf.type = 'button'; knopf.className = 'ordnen'; knopf.textContent = name; knopf.title = `Nach „${name}“ ordnen`;
    // erster Klick: A–Z bzw. größte Zahl zuerst, zweiter: umgekehrt, dritter: wieder wie gebaut
    knopf.addEventListener('click', () => {
      const jetzt = k.getAttribute('aria-sort'), erste: Richtung = zahlig(i) ? 'descending' : 'ascending';
      ordnen(i, !jetzt ? erste : jetzt === erste ? (erste === 'ascending' ? 'descending' : 'ascending') : null);
    });
    k.replaceChildren(knopf);
    const art = k.dataset.filter, n = esc(name);
    if (!art) return;

    // Filter: ein Popover (oberste Ebene, so schneidet die scrollende Tabelle es nicht ab; Escape und Klick daneben schließen)
    const auf = document.createElement('button'), feld = document.createElement('div');
    auf.type = 'button'; auf.className = 'trichter'; auf.innerHTML = trichter;
    auf.title = `„${name}“ filtern`; auf.setAttribute('aria-label', auf.title);
    feld.id = 'filter-' + ++filterZaehler; feld.className = 'filterfeld'; feld.popover = 'auto';
    auf.setAttribute('popovertarget', feld.id);
    feld.addEventListener('beforetoggle', (e) => {
      if ((e as ToggleEvent).newState !== 'open') return;
      const r = auf.getBoundingClientRect();
      feld.style.top = r.bottom + scrollY + 6 + 'px';
      feld.style.left = Math.max(8, Math.min(r.left + scrollX, scrollX + innerWidth - 300)) + 'px';
    });
    feld.addEventListener('toggle', (e) => { if ((e as ToggleEvent).newState === 'open') feld.querySelector('input')?.focus(); });

    if (art === 'text') {
      feld.innerHTML = `<label>${n} enthält<input type="search" autocomplete="off"></label>`;
      const ein = feld.querySelector('input')!;
      ein.addEventListener('input', () => {
        const w = flach(ein.value.trim());
        if (w) filter.set(i, (z) => flach(text(z, i)).includes(w)); else filter.delete(i);
        anwenden();
      });
      ein.addEventListener('keydown', (e) => { if (e.key === 'Enter') feld.hidePopover(); });
      k.leeren = () => { ein.value = ''; };
    } else if (art === 'wahl') {
      const anzahl = new Map<string, number>();
      zeilen.forEach((z) => anzahl.set(schluessel(z, i), (anzahl.get(schluessel(z, i)) || 0) + 1));
      const werte = [...anzahl.keys()].sort(ordnung);
      feld.innerHTML = `<fieldset><legend>${n}</legend>` + werte.map((w) =>
        `<label><input type="checkbox" checked value="${esc(w)}"> ${esc(w)} <small>${anzahl.get(w)}</small></label>`).join('')
        + '</fieldset><p><button type="button" value="alle">Alle</button> <button type="button" value="keine">Keine</button></p>';
      const kaestchen = [...feld.querySelectorAll('input')];
      const lesen = () => {
        const an = new Set(kaestchen.filter((c) => c.checked).map((c) => c.value));
        if (an.size === kaestchen.length) filter.delete(i); else filter.set(i, (z) => an.has(schluessel(z, i)));
        anwenden();
      };
      feld.addEventListener('change', lesen);
      feld.querySelectorAll('p button').forEach((b) => b.addEventListener('click', () => {
        kaestchen.forEach((c) => { c.checked = (b as HTMLButtonElement).value === 'alle'; }); lesen();
      }));
      k.leeren = () => kaestchen.forEach((c) => { c.checked = true; });
    } else if (art === 'zahl') {
      const einheit = k.dataset.einheit ? ` <small>${esc(k.dataset.einheit)}</small>` : '';
      feld.innerHTML = `<fieldset><legend>${n}</legend>`
        + `<label>mindestens<input type="number" inputmode="decimal" step="any" data-grenze="von">${einheit}</label>`
        + `<label>höchstens<input type="number" inputmode="decimal" step="any" data-grenze="bis">${einheit}</label></fieldset>`;
      const [von, bis] = feld.querySelectorAll('input') as unknown as [HTMLInputElement, HTMLInputElement];
      const lesen = () => {
        const a = von.value === '' ? -Infinity : +von.value, b = bis.value === '' ? Infinity : +bis.value;
        if (a === -Infinity && b === Infinity) filter.delete(i);
        else filter.set(i, (z) => { const x = zahlwert(z, i); return x >= a && x <= b; });
        anwenden();
      };
      feld.addEventListener('input', lesen);
      feld.addEventListener('keydown', (e) => { if (e.key === 'Enter') feld.hidePopover(); });
      k.leeren = () => { von.value = bis.value = ''; };
    }
    k.append(auf);
    document.body.append(feld);
  });
}
