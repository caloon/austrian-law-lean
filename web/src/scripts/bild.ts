// Bilder im Text: Klick zeigt sie groß; X, Klick oder Escape schließt (aus site/seite.js). Nur auf Seiten mit Bildern geladen.
export function einrichten(bilder: HTMLImageElement[]): void {
  const gross = document.createElement('dialog');
  gross.className = 'gross';
  gross.innerHTML = '<button type="button" aria-label="Schließen" title="Schließen">✕</button><div><img alt=""></div>';
  document.body.append(gross);
  const bild = gross.querySelector('img')!;
  gross.addEventListener('click', () => gross.close());
  const oeffnen = (b: HTMLImageElement) => {
    bild.src = b.src; bild.alt = b.alt;
    // so groß, wie es ganz auf den Schirm passt, aber nie kleiner als in voller Größe (dann scrollt es)
    const passt = Math.min((innerWidth - 32) / b.naturalWidth, (innerHeight - 32) / b.naturalHeight);
    bild.style.width = Math.round(b.naturalWidth * Math.max(passt, 1)) + 'px';
    gross.showModal();
  };
  bilder.forEach((b) => {
    b.tabIndex = 0; b.setAttribute('role', 'button'); b.title = 'Vergrößern'; b.classList.add('klickbar');
    b.addEventListener('click', () => oeffnen(b));
    b.addEventListener('keydown', (e) => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); oeffnen(b); } });
  });
}
