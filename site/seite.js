// Kleine Helfer der Webseite; ohne JavaScript bleiben Menü und alle Seiten benutzbar.
(function () {
  const basis = document.currentScript.dataset.basis;
  const menue = document.getElementById('menue');
  const breit = matchMedia('(min-width: 72rem)');

  // Inhaltsverzeichnis: kommt offen aus dem Bau; über dem Text (schmal) zugeklappt
  const toc = document.querySelector('details.toc');
  const platz = matchMedia('(min-width: 80rem)');
  const tocStellen = () => { if (toc) toc.open = platz.matches; };
  tocStellen(); platz.addEventListener('change', tocStellen);

  // Menügruppen im Kopf schließen sich bei Klick daneben und mit Escape
  const zu = () => menue.querySelectorAll('details[open]').forEach(d => { d.open = false; });
  const alsKopf = () => breit.matches;
  document.addEventListener('click', e => { if (alsKopf() && !e.target.closest('#menue details')) zu(); });
  document.addEventListener('keydown', e => { if (e.key === 'Escape' && alsKopf()) zu(); });

  // Hell, Dunkel oder wie das System: Sonne oder Mond zeigt, was gerade gilt
  const sonne = '<svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="4.2"/><path d="M12 2.8v2.4M12 18.8v2.4M2.8 12h2.4M18.8 12h2.4M5.5 5.5l1.7 1.7M16.8 16.8l1.7 1.7M5.5 18.5l1.7-1.7M16.8 7.2l1.7-1.7"/></svg>';
  const mond = '<svg viewBox="0 0 24 24"><path d="M20 14.2A8.3 8.3 0 0 1 9.8 4a8.3 8.3 0 1 0 10.2 10.2z"/></svg>';
  const modus = document.createElement('details');
  modus.className = 'modus';
  modus.innerHTML = '<summary></summary><div>' + [['light', 'Hell'], ['dark', 'Dunkel'], ['system', 'System']]
    .map(([w, n]) => `<button type="button" value="${w}">${n}</button>`).join('') + '</div>';
  const modusZeigen = () => {
    const dunkel = document.documentElement.dataset.theme === 'dark', knopf = modus.firstChild;
    knopf.innerHTML = dunkel ? mond : sonne;
    knopf.title = 'Farbschema: ' + (dunkel ? 'dunkel' : 'hell') + (modusWahl() === 'system' ? ' (wie das System)' : '');
    knopf.setAttribute('aria-label', knopf.title);
    modus.querySelectorAll('button').forEach(b => b.setAttribute('aria-pressed', b.value === modusWahl()));
  };
  modus.addEventListener('click', e => {
    const b = e.target.closest('button');
    if (b) { modusSetzen(b.value); modus.open = false; modus.firstChild.focus(); }
  });
  addEventListener('modus', modusZeigen); modusZeigen();
  document.querySelector('header .brand').after(modus);
  document.addEventListener('click', e => { if (!modus.contains(e.target)) modus.open = false; });
  document.addEventListener('keydown', e => { if (e.key === 'Escape') modus.open = false; });

  // Suche über die Titel aller Seiten; das Verzeichnis wird erst beim ersten Tippen geladen
  const feld = document.createElement('div');
  feld.className = 'suche';
  feld.innerHTML = '<input type="search" placeholder="Seite suchen" aria-label="Seite suchen" autocomplete="off"><ul hidden></ul>';
  document.querySelector('header .brand').after(feld);
  const ein = feld.firstChild, liste = feld.lastChild;
  const flach = s => s.toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/ß/g, 'ss');
  let seiten, wahl = -1;
  const laden = () => seiten ||= fetch(basis + 'suche.json').then(r => r.json())
    .then(l => l.map(([titel, pfad, bereich]) => ({ titel, pfad, bereich, flach: flach(titel + ' ' + bereich), kopf: flach(titel) })))
    .catch(() => { seiten = undefined; return null; });  // beim nächsten Tippen neu versuchen
  const hinweis = text => Object.assign(document.createElement('li'), { className: 'leer', textContent: text });
  async function suchen() {
    const eingabe = ein.value, worte = flach(eingabe).split(/\s+/).filter(Boolean);
    wahl = -1;
    if (!worte.length) { liste.hidden = true; return; }
    const verzeichnis = await laden();
    if (ein.value !== eingabe) return;  // inzwischen weitergetippt oder geleert
    if (!verzeichnis) { liste.replaceChildren(hinweis('Das Verzeichnis der Seiten ließ sich nicht laden. Bitte noch einmal tippen.')); liste.hidden = false; return; }
    const alle = verzeichnis.filter(s => worte.every(w => s.flach.includes(w)));
    const rang = s => (s.kopf.startsWith(worte[0]) ? 0 : s.kopf.includes(worte[0]) ? 1 : 2) + (s.pfad.includes('/') ? .5 : 0);
    alle.sort((a, b) => rang(a) - rang(b));
    liste.replaceChildren(...(alle.length ? alle.slice(0, 12).map(s => {
      const li = document.createElement('li'), a = document.createElement('a'), k = document.createElement('small');
      a.href = basis + s.pfad; a.textContent = s.titel; k.textContent = s.bereich; a.append(k); li.append(a); return li;
    }) : [hinweis('Keine Seite mit diesem Titel. Versuchen Sie ein Gesetz (ABGB) oder ein Thema (Miete).')]));
    if (alle.length > 12) liste.append(hinweis(`${alle.length - 12} weitere, bitte genauer suchen`));
    liste.hidden = false;
  }
  ein.addEventListener('input', suchen);
  ein.addEventListener('focus', () => { laden(); if (ein.value) suchen(); });
  ein.addEventListener('keydown', e => {
    const a = liste.hidden ? [] : [...liste.querySelectorAll('a')];
    if (e.key === 'Escape') { liste.hidden = true; return; }
    if (e.key === 'Enter' && a.length) { location.href = a[Math.max(wahl, 0)].href; return; }
    if (e.key !== 'ArrowDown' && e.key !== 'ArrowUp' || !a.length) return;
    e.preventDefault();
    wahl = (wahl + (e.key === 'ArrowDown' ? 1 : -1) + a.length) % a.length;
    a.forEach((x, i) => x.classList.toggle('wahl', i === wahl));
  });
  document.addEventListener('click', e => { if (!feld.contains(e.target)) liste.hidden = true; });
  document.addEventListener('keydown', e => {
    if (e.key === '/' && !/INPUT|TEXTAREA/.test(document.activeElement.tagName)) { e.preventDefault(); ein.focus(); }
  });

  // Tabellen, die am Telefon nicht in die Breite passen, werden gestapelt (style.css, `.stapel`)
  const schmal = matchMedia('(max-width: 45rem)');
  const tabellen = [...document.querySelectorAll('.table-wrap > table')].filter(t => t.tHead);
  const stapeln = () => tabellen.forEach(t => {
    t.classList.remove('stapel');
    if (!schmal.matches || t.parentNode.scrollWidth <= t.parentNode.clientWidth + 2) return;
    const namen = [...t.tHead.rows[0].cells].map(c => c.textContent.trim());
    for (const zeile of t.tBodies[0].rows) [...zeile.cells].forEach((z, i) => { if (namen[i] && !z.dataset.label) z.dataset.label = namen[i]; });
    t.classList.add('stapel');
  });
  stapeln(); schmal.addEventListener('change', stapeln);

  // Bilder im Text: Klick zeigt sie groß; X, Klick oder Escape schließt. Bilder in einem Link führen weiter zum Link.
  const bilder = [...document.querySelectorAll('main img')].filter(b => !b.closest('a'));
  if (bilder.length) {
    const gross = document.createElement('dialog');
    gross.className = 'gross';
    gross.innerHTML = '<button type="button" aria-label="Schließen" title="Schließen">✕</button><div><img alt=""></div>';
    document.body.append(gross);
    const bild = gross.querySelector('img');
    gross.addEventListener('click', () => gross.close());
    const oeffnen = b => {
      bild.src = b.src; bild.alt = b.alt;
      // so groß, wie es ganz auf den Schirm passt, aber nie kleiner als in voller Größe (dann scrollt es)
      const passt = Math.min((innerWidth - 32) / b.naturalWidth, (innerHeight - 32) / b.naturalHeight);
      bild.style.width = Math.round(b.naturalWidth * Math.max(passt, 1)) + 'px';
      gross.showModal();
    };
    bilder.forEach(b => {
      b.tabIndex = 0; b.setAttribute('role', 'button'); b.title = 'Vergrößern'; b.classList.add('klickbar');
      b.addEventListener('click', () => oeffnen(b));
      b.addEventListener('keydown', e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); oeffnen(b); } });
    });
  }

  // Startseite: 183 Sitze, die Regel aus BVG/Verfassungsgesetz.lean (`beschlossen`)
  const ab = document.getElementById('abstimmung');
  if (!ab) return;
  const N = 183, [ja, nein] = ab.querySelectorAll('input'), [aja, anein] = ab.querySelectorAll('output');
  const reihen = 7, r0 = 46, dr = 13, laengen = Array.from({ length: reihen }, (_, i) => r0 + i * dr);
  const summe = laengen.reduce((a, b) => a + b);
  let anz = laengen.map(r => Math.round(N * r / summe)); anz[reihen - 1] += N - anz.reduce((a, b) => a + b);
  const punkte = [];
  anz.forEach((n, i) => { for (let k = 0; k < n; k++) { const w = Math.PI * (1 - k / (n - 1)); punkte.push([w, 130 + laengen[i] * Math.cos(w), 130 - laengen[i] * Math.sin(w)]); } });
  punkte.sort((a, b) => b[0] - a[0]);
  ab.querySelector('.sitze').innerHTML = '<svg viewBox="0 0 260 136">' + punkte.map(p => `<circle cx="${p[1].toFixed(1)}" cy="${p[2].toFixed(1)}" r="4.4"/>`).join('') + '</svg>';
  const kreise = [...ab.querySelectorAll('circle')], aus = ab.querySelector('.ergebnis');
  const probe = ab.querySelectorAll('.probe li'), beispiel = ab.querySelector('.beispiel pre'), womit = ab.querySelector('.womit');
  function zeigen(e) {
    let j = +ja.value, n = +nein.value;
    if (j + n > N) { if (e && e.target === ja) { n = N - j; nein.value = n; } else { j = N - n; ja.value = j; } }
    aja.value = j; anein.value = n;
    kreise.forEach((c, i) => c.setAttribute('class', i < j ? 'ja' : i >= N - n ? 'nein' : ''));
    const da = j + n, gut = 2 * da >= N && j > 0 && 3 * j >= 2 * da;
    ab.dataset.ergebnis = gut ? 'ja' : 'nein';
    const grund = 2 * da < N ? `Nur ${da} von 183 stimmen ab, nötig ist die Anwesenheit von mindestens 92.`
      : gut ? `${j} von ${da} abgegebenen Stimmen sind ${3 * j === 2 * da ? 'genau' : 'mehr als'} zwei Drittel.`
      : `${j} von ${da} abgegebenen Stimmen sind weniger als zwei Drittel.`;
    aus.innerHTML = `<b>${gut ? 'Beschlossen.' : 'Nicht beschlossen.'}</b> ${grund}`;
    // rechts: dieselben Zahlen in der Lean-Definition, dazu der Satz, den Lean für genau diese Abstimmung prüft
    const J = `<b class="j">${j}</b>`, Z = `<b class="n">${n}</b>`;
    [[`2 * ${da} ≥ 183`, 2 * da >= N], [`0 < ${j}`, j > 0], [`3 * ${j} ≥ 2 * (${j} + ${n})`, 3 * j >= 2 * da], [`${j} + ${n} ≤ ${da}`, true]]
      .forEach(([text, gilt], i) => { probe[i].className = gilt ? '' : 'nein'; probe[i].firstChild.textContent = text; });
    const satz = 3 * n > da;
    beispiel.innerHTML = gut ? `<b class="k">example</b> : beschlossen ${da} ${J} ${Z} := <b class="k">by</b> decide`
      : `<b class="k">example</b> : ¬ beschlossen ${da} ${J} ${Z} :=\n  ` + (satz ? `sperrminoritaet ${da} ${J} ${Z} (<b class="k">by</b> decide)` : '<b class="k">by</b> decide');
    womit.textContent = !gut && satz ? 'Mehr als ein Drittel Nein: Hier genügt der allgemeine Satz von unten.' : 'Lean rechnet diesen einen Fall aus.';
  }
  ja.addEventListener('input', zeigen); nein.addEventListener('input', zeigen); zeigen();
})();
