// Karte einer Gesetzesgruppe (web/src/components/GruppenKarte.astro): Hover, Fokus oder Antippen eines Bundeslands oder Punkts zeigt
// dessen Einträge im Kasten unter der Karte, als Links ins RIS aus der Tabelle der Seite. Ohne JavaScript bleiben die Titel der
// Flächen und Punkte (Tooltip) und die Tabelle.
export function einrichten(karte: HTMLElement): void {
  const info = karte.querySelector<HTMLElement>('.karte-info');
  if (!info) return;
  let aktiv: Element | null = null;
  const zeigen = (el: Element) => {
    if (el === aktiv) return;
    karte.querySelectorAll('.gewaehlt').forEach((x) => x.classList.remove('gewaehlt'));
    el.classList.add('gewaehlt');
    aktiv = el;
    const zeilen = ((el as SVGElement).dataset.zeilen ?? '').split(',').filter(Boolean);
    const kopf = document.createElement('b');
    kopf.textContent = el.querySelector('title')?.textContent ?? '';
    const liste = document.createElement('ul');
    for (const i of zeilen) {
      const a = document.querySelector<HTMLAnchorElement>(`#z${i} td a`);
      if (!a) continue;
      const li = document.createElement('li');
      li.append(a.cloneNode(true));
      liste.append(li);
    }
    info.replaceChildren(kopf, ...(zeilen.length ? [liste] : []));
  };
  const ziel = (e: Event) => (e.target as Element).closest('[data-zeilen]');
  karte.addEventListener('pointerover', (e) => { const z = ziel(e); if (z) zeigen(z); });
  karte.addEventListener('focusin', (e) => { const z = ziel(e); if (z) zeigen(z); });
  karte.addEventListener('click', (e) => { const z = ziel(e); if (z) zeigen(z); });
}
