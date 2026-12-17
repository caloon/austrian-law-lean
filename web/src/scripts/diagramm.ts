// Eingebettete Diagramme (`.dot-bild`, site/build.py `svg_inline`): Lupenknopf in der Ecke, Klick zeigt das Diagramm in einem Vollbild-Dialog.
// Der Dialog nimmt eine Kopie des SVG (die `id`s der Kopie bekommen ein Präfix, damit keine doppelt vorkommt); die Links der Knoten bleiben klickbar.
// Schließen: Esc, Knopf oder Klick auf den Hintergrund. Zoom im Dialog: − / Anpassen / + (auch Tasten − + 0). Nur auf Seiten mit Diagrammen geladen.
const LUPE = '<svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><circle cx="10.5" cy="10.5" r="6.3"/><path d="M15.3 15.3 21 21M10.5 7.8v5.4M7.8 10.5h5.4"/></svg>';
const SCHRITT = 1.25;

export function einrichten(bilder: HTMLElement[]): void {
  const dialog = document.createElement('dialog');
  dialog.className = 'dia-gross';
  dialog.innerHTML = '<div class="dia-leiste"><span class="dia-zoom">'
    + '<button type="button" data-z="-" aria-label="Verkleinern" title="Verkleinern (−)">−</button>'
    + '<button type="button" data-z="0" aria-label="An Fenster anpassen" title="Anpassen (0)">Anpassen</button>'
    + '<button type="button" data-z="+" aria-label="Vergrößern" title="Vergrößern (+)">+</button></span>'
    + '<button type="button" class="dia-zu" aria-label="Schließen" title="Schließen (Esc)">✕</button></div>'
    + '<div class="dot-bild dia-flaeche" tabindex="0" role="region" aria-label="Diagramm, scrollbar"></div>';
  document.body.append(dialog);
  const flaeche = dialog.querySelector<HTMLElement>('.dia-flaeche')!;
  let svg: SVGSVGElement | null = null;
  let natuerlich = 1, faktor = 1;
  let ausloeser: HTMLElement | null = null;

  const setzen = (f: number) => { faktor = Math.min(4, Math.max(.2, f)); if (svg) svg.style.width = Math.round(natuerlich * faktor) + 'px'; };
  // Voreinstellung: so groß, dass es ganz ins Fenster passt, aber nie kleiner als in voller Größe (dann scrollt es)
  // „Anpassen“ (Knopf, Taste 0) zeigt das ganze Bild im Fenster, auch verkleinert.
  const anpassen = (mindestens = 0) => {
    if (!svg) return;
    const h = natuerlich * svg.viewBox.baseVal.height / svg.viewBox.baseVal.width;
    const passt = Math.min((flaeche.clientWidth - 24) / natuerlich, (flaeche.clientHeight - 24) / h);
    setzen(Math.max(passt, mindestens));
  };
  dialog.addEventListener('click', (e) => {
    const t = e.target as Element;
    if (t === dialog) return dialog.close();                      // Hintergrund
    if (t.closest('.dia-zu')) return dialog.close();
    const z = t.closest<HTMLElement>('[data-z]')?.dataset.z;
    if (z) { z === '0' ? anpassen() : setzen(faktor * (z === '+' ? SCHRITT : 1 / SCHRITT)); return; }
    const a = t.closest('a');                                      // Sprung innerhalb der Seite: Dialog zu
    if (a && a.getAttribute('href')?.startsWith('#')) dialog.close();
  });
  dialog.addEventListener('keydown', (e) => {
    if (e.target instanceof Element && e.target.closest('a')) return;
    if (e.key === '+' || e.key === '=') setzen(faktor * SCHRITT);
    else if (e.key === '-') setzen(faktor / SCHRITT);
    else if (e.key === '0') anpassen();
  });
  dialog.addEventListener('close', () => {
    flaeche.replaceChildren(); svg = null;
    if (ausloeser?.isConnected) ausloeser.focus();
    ausloeser = null;
  });

  const oeffnen = (quelle: HTMLElement, knopf: HTMLElement) => {
    const orig = quelle.querySelector('svg');
    if (!orig) return;
    const kopie = orig.cloneNode(true) as SVGSVGElement;
    kopie.querySelectorAll('[id]').forEach((n) => { n.id = 'gross-' + n.id; });
    kopie.classList.remove('breit');
    flaeche.replaceChildren(kopie);
    svg = kopie; ausloeser = knopf;
    natuerlich = parseFloat(orig.style.width) || orig.getBoundingClientRect().width || 600;
    dialog.setAttribute('aria-label', 'Diagramm vergrößert: ' + (orig.getAttribute('aria-label') ?? ''));
    dialog.showModal();
    anpassen(1);
    flaeche.scrollTo((flaeche.scrollWidth - flaeche.clientWidth) / 2, 0);   // ein breites Bild beginnt in der Mitte (dort steht meist der Anfang)
    (dialog.querySelector('.dia-zu') as HTMLElement).focus();
  };

  bilder.forEach((b) => {
    const rahmen = document.createElement('div');
    rahmen.className = 'dia-rahmen';
    b.replaceWith(rahmen);
    const knopf = document.createElement('button');
    knopf.type = 'button'; knopf.className = 'dia-lupe';
    knopf.setAttribute('aria-label', 'Diagramm vergrößern'); knopf.title = 'Diagramm vergrößern';
    knopf.innerHTML = LUPE;
    knopf.addEventListener('click', () => oeffnen(b, knopf));
    rahmen.append(b, knopf);
  });
}
