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

  // Tabellen mit Klasse `sortierbar` (z. B. gesetze/alle.html): Klick auf den Spaltenkopf ordnet, der Trichter filtert.
  // Angaben am Kopf: `data-art="zahl"` (nach `data-wert` der Zellen, zuerst absteigend), `data-filter` = text | wahl | zahl,
  // `data-einheit` (für die Zahlenfelder). `aria-sort` aus dem Bau sagt, wonach die Tabelle schon geordnet ist. An einer Zelle
  // ersetzt `data-wahl` den Text für Auswahlfilter und Ordnung. Zwischenzeilen `tr.gruppe` (Gliederung, `data-tiefe`) bleiben
  // nur in der Reihenfolge aus dem Bau stehen; der dritte Klick auf einen Kopf stellt sie wieder her.
  const trichter = '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3.5 5h17l-6.6 7.6v5.6l-3.8 1.9v-7.5z"/></svg>';
  const esc = s => s.replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c]);
  let filterZaehler = 0;
  document.querySelectorAll('table.sortierbar').forEach(t => {
    const koepfe = [...t.tHead.rows[0].cells], body = t.tBodies[0], alle = [...body.rows];
    const zeilen = alle.filter(z => !z.classList.contains('gruppe'));
    zeilen.forEach((z, i) => { z.dataset.nr = i; });  // ursprüngliche Reihenfolge, bei Gleichstand entscheidet sie
    const start = koepfe.findIndex(k => k.hasAttribute('aria-sort'));
    let gebaut = true;  // Reihenfolge aus dem Bau
    const ordnung = new Intl.Collator('de', { numeric: true, sensitivity: 'base' }).compare;
    const zahlig = i => koepfe[i].dataset.art === 'zahl';
    const text = (z, i) => z.cells[i].textContent.trim();
    const schluessel = (z, i) => z.cells[i].dataset.wahl ?? text(z, i);
    const zahlwert = (z, i) => parseFloat(z.cells[i].dataset.wert ?? text(z, i).replace(/\s/g, '').replace(',', '.'));
    const filter = new Map();  // Spalte → Prüfung je Zeile

    const stand = document.createElement('p');
    stand.className = 'tabellenstand'; stand.hidden = true; stand.setAttribute('aria-live', 'polite');
    t.closest('.table-wrap').before(stand);
    const anwenden = () => {
      let sichtbar = 0;
      for (const z of zeilen) { const ja = [...filter.values()].every(f => f(z)); z.hidden = !ja; sichtbar += ja; }
      // eine Gliederungszeile steht nur, wenn bis zur nächsten gleich hohen Einheit eine Zeile sichtbar ist
      const tiefe = z => +(z.dataset.tiefe || 0);
      alle.forEach((g, gi) => {
        if (!g.classList.contains('gruppe')) return;
        let da = false;
        for (let j = gi + 1; j < alle.length && !da; j++) {
          const z = alle[j];
          if (z.classList.contains('gruppe')) { if (tiefe(z) <= tiefe(g)) break; } else da = !z.hidden;
        }
        g.hidden = !gebaut || !da;
      });
      koepfe.forEach((k, i) => k.querySelector('.trichter')?.classList.toggle('aktiv', filter.has(i)));
      stand.hidden = !filter.size;
      if (filter.size) {
        stand.innerHTML = `Gezeigt: <b>${sichtbar}</b> von ${zeilen.length} <button type="button">Filter zurücksetzen</button>`;
        stand.querySelector('button').onclick = () => { filter.clear(); koepfe.forEach(k => k.leeren?.()); anwenden(); };
      }
    };

    const ordnen = (i, richtung) => {
      gebaut = !richtung;
      if (gebaut) {
        zeilen.sort((a, b) => a.dataset.nr - b.dataset.nr); body.append(...alle);
        i = start; richtung = start >= 0 && koepfe[start].dataset.startSort;
      } else {
        const r = richtung === 'ascending' ? 1 : -1;
        const wert = zahlig(i) ? (a, b) => (zahlwert(a, i) || 0) - (zahlwert(b, i) || 0) : (a, b) => ordnung(schluessel(a, i), schluessel(b, i));
        zeilen.sort((a, b) => r * wert(a, b) || a.dataset.nr - b.dataset.nr);
        body.append(...zeilen);
      }
      koepfe.forEach((k, j) => { if (j === i && richtung) k.setAttribute('aria-sort', richtung); else k.removeAttribute('aria-sort'); });
      anwenden();
    };
    if (start >= 0) koepfe[start].dataset.startSort = koepfe[start].getAttribute('aria-sort');

    koepfe.forEach((k, i) => {
      const name = k.textContent.trim();
      const knopf = document.createElement('button');
      knopf.type = 'button'; knopf.className = 'ordnen'; knopf.textContent = name; knopf.title = `Nach „${name}“ ordnen`;
      // erster Klick: A–Z bzw. größte Zahl zuerst, zweiter: umgekehrt, dritter: wieder wie gebaut
      knopf.addEventListener('click', () => {
        const jetzt = k.getAttribute('aria-sort'), erste = zahlig(i) ? 'descending' : 'ascending';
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
      feld.addEventListener('beforetoggle', e => {
        if (e.newState !== 'open') return;
        const r = auf.getBoundingClientRect();
        feld.style.top = r.bottom + scrollY + 6 + 'px';
        feld.style.left = Math.max(8, Math.min(r.left + scrollX, scrollX + innerWidth - 300)) + 'px';
      });
      feld.addEventListener('toggle', e => { if (e.newState === 'open') feld.querySelector('input')?.focus(); });

      if (art === 'text') {
        feld.innerHTML = `<label>${n} enthält<input type="search" autocomplete="off"></label>`;
        const ein = feld.querySelector('input');
        ein.addEventListener('input', () => {
          const w = flach(ein.value.trim());
          if (w) filter.set(i, z => flach(text(z, i)).includes(w)); else filter.delete(i);
          anwenden();
        });
        ein.addEventListener('keydown', e => { if (e.key === 'Enter') feld.hidePopover(); });
        k.leeren = () => { ein.value = ''; };
      } else if (art === 'wahl') {
        const anzahl = new Map();
        zeilen.forEach(z => anzahl.set(schluessel(z, i), (anzahl.get(schluessel(z, i)) || 0) + 1));
        const werte = [...anzahl.keys()].sort(ordnung);
        feld.innerHTML = `<fieldset><legend>${n}</legend>` + werte.map(w =>
          `<label><input type="checkbox" checked value="${esc(w)}"> ${esc(w)} <small>${anzahl.get(w)}</small></label>`).join('')
          + '</fieldset><p><button type="button" value="alle">Alle</button> <button type="button" value="keine">Keine</button></p>';
        const kaestchen = [...feld.querySelectorAll('input')];
        const lesen = () => {
          const an = new Set(kaestchen.filter(c => c.checked).map(c => c.value));
          if (an.size === kaestchen.length) filter.delete(i); else filter.set(i, z => an.has(schluessel(z, i)));
          anwenden();
        };
        feld.addEventListener('change', lesen);
        feld.querySelectorAll('p button').forEach(b => b.addEventListener('click', () => {
          kaestchen.forEach(c => { c.checked = b.value === 'alle'; }); lesen();
        }));
        k.leeren = () => kaestchen.forEach(c => { c.checked = true; });
      } else if (art === 'zahl') {
        const einheit = k.dataset.einheit ? ` <small>${esc(k.dataset.einheit)}</small>` : '';
        feld.innerHTML = `<fieldset><legend>${n}</legend>`
          + `<label>mindestens<input type="number" inputmode="decimal" step="any" data-grenze="von">${einheit}</label>`
          + `<label>höchstens<input type="number" inputmode="decimal" step="any" data-grenze="bis">${einheit}</label></fieldset>`;
        const [von, bis] = feld.querySelectorAll('input');
        const lesen = () => {
          const a = von.value === '' ? -Infinity : +von.value, b = bis.value === '' ? Infinity : +bis.value;
          if (a === -Infinity && b === Infinity) filter.delete(i);
          else filter.set(i, z => { const x = zahlwert(z, i); return x >= a && x <= b; });
          anwenden();
        };
        feld.addEventListener('input', lesen);
        feld.addEventListener('keydown', e => { if (e.key === 'Enter') feld.hidePopover(); });
        k.leeren = () => { von.value = bis.value = ''; };
      }
      k.append(auf);
      document.body.append(feld);
    });
  });

  // Startseite: mehrere Beispiele, je ein Reiter; ohne JavaScript stehen sie untereinander
  const rahmen = document.getElementById('beispiele');
  if (!rahmen) return;
  const felder = [...rahmen.children], leiste = document.createElement('div');
  leiste.className = 'reiter'; leiste.setAttribute('role', 'tablist'); leiste.setAttribute('aria-label', 'Beispiele');
  const reiter = felder.map(f => {
    const b = document.createElement('button');
    b.type = 'button'; b.id = 'reiter-' + f.id; b.innerHTML = f.dataset.reiter.replace(/:.*/, '<span>$&</span>'); b.setAttribute('role', 'tab'); b.setAttribute('aria-controls', f.id);
    f.setAttribute('role', 'tabpanel'); f.setAttribute('aria-labelledby', b.id);
    b.addEventListener('click', () => waehlen(f));
    leiste.append(b); return b;
  });
  function waehlen(feld) {
    felder.forEach((f, i) => { f.hidden = f !== feld; reiter[i].setAttribute('aria-selected', f === feld); reiter[i].tabIndex = f === feld ? 0 : -1; });
  }
  leiste.addEventListener('keydown', e => {
    if (e.key !== 'ArrowRight' && e.key !== 'ArrowLeft') return;
    const i = (reiter.indexOf(document.activeElement) + (e.key === 'ArrowRight' ? 1 : -1) + reiter.length) % reiter.length;
    waehlen(felder[i]); reiter[i].focus();
  });
  rahmen.prepend(leiste);
  const ausAdresse = () => felder.find(f => '#' + f.id === location.hash);
  waehlen(ausAdresse() || felder[0]);
  addEventListener('hashchange', () => { const f = ausAdresse(); if (f) { waehlen(f); f.scrollIntoView(); } });
  umlauf(document.getElementById('umlaufbeschluss'));
  steuer(document.getElementById('einkommensteuer'));

  // Wohnhaus: die Regel aus WEG/Beschluss.lean (`mehrheitAller`, `zweiDrittel`, `ergebnis`), gezählt nach Anteilen
  function umlauf(um) {
    // je Stockwerk drei Wohnungen mit zusammen 240 Anteilen: So ist die Breite (und die Fläche) jeder Wohnung ihr Anteil
    const haus = [[130, 'j', 70, '', 40, 'j'], [85, '', 95, 'j', 60, 'n'], [120, 'n', 45, '', 75, ''], [65, '', 105, 'j', 70, ''],
      [90, 'j', 30, '', 120, ''], [55, '', 100, 'j', 85, ''], [110, '', 80, 'j', 50, 'n']];
    const wohnungen = [], G = 1680, worte = { j: 'Ja', n: 'Nein', '': 'Enthaltung' }, weiter = { j: 'n', n: '', '': 'j' };
    haus.forEach((stock, i) => {
      const reihe = document.createElement('div');
      for (let k = 0; k < 6; k += 2) {
        const b = document.createElement('button'), w = { anteil: stock[k], stimme: stock[k + 1], top: (6 - i) * 3 + k / 2 + 1, knopf: b };
        b.type = 'button'; b.style.flexGrow = w.anteil;
        b.addEventListener('click', () => { w.stimme = weiter[w.stimme]; rechnen(); });
        wohnungen.push(w); reihe.append(b);
      }
      um.querySelector('.haus').append(reihe);
    });
    const P = (teil, r) => [100 - r * Math.cos(Math.PI * teil), 100 - r * Math.sin(Math.PI * teil)].map(x => x.toFixed(2)).join(' ');
    const strich = (teil, r1, r2, art) => `<path class="${art}" d="M${P(teil, r1)}L${P(teil, r2)}"/>`;
    const text = (teil, r, s) => { const [x, y] = P(teil, r).split(' '); return `<text x="${x}" y="${y}" text-anchor="${teil < .42 ? 'end' : teil > .58 ? 'start' : 'middle'}">${s}</text>`; };
    const zeilen = um.querySelectorAll('.probe li'), code = um.querySelector('.beispiel pre');
    function rechnen() {
      const summe = s => wohnungen.filter(w => w.stimme === s).reduce((a, w) => a + w.anteil, 0);
      const j = summe('j'), n = summe('n'), da = j + n;
      wohnungen.forEach(w => {
        w.knopf.className = { j: 'ja', n: 'nein', '': '' }[w.stimme]; w.knopf.textContent = w.anteil;
        w.knopf.setAttribute('aria-label', `Top ${w.top}, ${w.anteil} Anteile: ${worte[w.stimme]}`); w.knopf.title = `Top ${w.top}: ${worte[w.stimme]}`;
      });
      // der Halbkreis ist das ganze Haus: links die Ja-Anteile, rechts die Nein-Anteile, je Wohnung eine Stufe
      let von = 0;
      const stufen = ['j', '', 'n'].flatMap(s => wohnungen.filter(w => w.stimme === s)).map(w => {
        const bis = von + w.anteil / G, a = von + .0012, b = bis - .0012; von = bis;
        return `<path class="${{ j: 'ja', n: 'nein', '': '' }[w.stimme]}" d="M${P(a, 88)}A88 88 0 0 1 ${P(b, 88)}L${P(b, 58)}A58 58 0 0 0 ${P(a, 58)}Z"/>`;
      });
      um.querySelector('.bogen').innerHTML = '<svg viewBox="-12 -6 224 110">' + stufen.join('') + strich(1 / 3, 56, 92, 'marke') + text(1 / 3, 95, '⅓ aller')
        + strich(1 / 2, 56, 92, 'marke') + text(1 / 2, 95, '½ aller') + (da ? strich(2 / 3 * da / G, 50, 66, 'marke zwei') : '')
        + `<text class="zahl" x="100" y="84" text-anchor="middle">${j}</text><text x="100" y="97" text-anchor="middle">Ja von ${G} Anteilen</text></svg>`;
      const haelfte = G < 2 * j, zweidrittel = 2 * da <= 3 * j, drittel = G <= 3 * j, weg2 = zweidrittel && drittel;
      const gericht = !haelfte && !weg2 && j === n && j > 0, art = haelfte || weg2 ? 'beschlossen' : gericht ? 'gericht' : 'abgelehnt';
      um.dataset.ergebnis = { beschlossen: 'ja', gericht: 'offen', abgelehnt: 'nein' }[art];
      const grund = haelfte && weg2 ? `Beide Wege führen zum Ja: ${j} Anteile sind mehr als die Hälfte aller ${G} und mindestens zwei Drittel der ${da} abgegebenen.`
        : haelfte ? `Weg 1: ${j} Anteile sind mehr als die Hälfte aller ${G}.`
        : weg2 ? `Weg 2: ${j} der ${da} abgegebenen Anteile sind mindestens zwei Drittel und auch mindestens ein Drittel aller ${G}.`
        : gericht ? `${j} Anteile dafür, ebenso viele dagegen. Jeder Wohnungseigentümer kann das Gericht entscheiden lassen.`
        : !da ? 'Niemand hat abgestimmt.'
        : !drittel ? `${j} Anteile sind weniger als ein Drittel aller ${G}. Das reicht auf keinem Weg.`
        : `${j} Anteile sind nicht mehr als die Hälfte aller ${G} und weniger als zwei Drittel der ${da} abgegebenen.`;
      um.querySelector('.ergebnis').innerHTML = `<b>${{ beschlossen: 'Beschlossen.', gericht: 'Stimmengleichheit.', abgelehnt: 'Nicht beschlossen.' }[art]}</b> ${grund}`;
      [[haelfte], [haelfte, `${G} < 2 * ${j}`], [weg2], [zweidrittel, `2 * (${j} + ${n}) ≤ 3 * ${j}`], [drittel, `${G} ≤ 3 * ${j}`]].forEach(([gilt, formel], i) => {
        zeilen[i].classList.toggle('nein', !gilt); if (formel) zeilen[i].firstChild.textContent = formel;
      });
      code.innerHTML = `<b class="k">example</b> : ${gericht ? 'ergebnis' : 'beschlossen'} ${G} <b class="j">${j}</b> <b class="n">${n}</b> = ${gericht ? '.gericht' : art === 'beschlossen'} := <b class="k">by</b> decide`;
      um.querySelector('.womit').textContent = gericht ? 'Im Modell ist das Gericht bei Stimmengleichheit ein eigener Ausgang, neben beschlossen und abgelehnt.' : 'Lean rechnet diesen einen Fall aus.';
    }
    rechnen();
  }

  // Einkommensteuer 2026: EStG/Tarif.lean (`steuerGenau`, `tarif2026`) und EStG/Absetzbetraege.lean (`steuerNachAbsetzbetraegen`,
  // `avabEuro`, `verkehrsabsetzbetragCent`). Das Einkommen steht in Euro, jede Steuer in Cent.
  function steuer(est) {
    const grenzen = [13539, 21992, 36458, 70365, 104859, 120000], saetze = [20, 30, 40, 48, 50], ende = 120000;
    const zahl = n => String(n).replace(/\B(?=(\d{3})+$)/g, ' ');
    const euro = c => zahl(Math.floor(Math.abs(c) / 100)) + ',' + String(Math.abs(c) % 100).padStart(2, '0');
    const teil = (x, a, b) => Math.max(Math.min(x, b) - a, 0);
    const tarif = x => saetze.reduce((s, p, i) => s + p * teil(x, grenzen[i], grenzen[i + 1]), 0);
    // bis zu welchem Einkommen reicht eine Steuer von c Cent? So wird aus einem Absetzbetrag eine Fläche
    const bis = c => { let i = 0; while (i < 4 && c > saetze[i] * (grenzen[i + 1] - grenzen[i])) { c -= saetze[i] * (grenzen[i + 1] - grenzen[i]); i++; } return Math.min(grenzen[i] + c / saetze[i], ende); };
    const X = x => 8 + x * 384 / ende, flaeche = (a, b, art) => saetze.map((p, i) => {
      const von = Math.max(a, grenzen[i]), zu = Math.min(b, grenzen[i + 1]);
      return zu > von ? `<rect class="${art || 's' + (i + 1)}" x="${X(von).toFixed(1)}" y="${154 - p * 2.6}" width="${(X(zu) - X(von)).toFixed(1)}" height="${p * 2.6}"/>` : '';
    }).join('');
    const muster = (id, d) => `<pattern id="${id}" width="5" height="5" patternUnits="userSpaceOnUse"><path d="${d}"/></pattern>`;
    const fest = '<defs>' + muster('streif1', 'M-1 1L1 -1M0 5L5 0M4 6L6 4') + muster('streif2', 'M-1 4L1 6M0 0L5 5M4 -1L6 1') + '</defs>' + flaeche(0, ende, 'frei')
      + saetze.map((p, i) => `<text x="${((X(grenzen[i]) + X(grenzen[i + 1])) / 2).toFixed(1)}" y="${149 - p * 2.6}" text-anchor="middle">${p} %</text>`).join('')
      + [0, 3, 6, 9, 12].map(t => `<text x="${X(t * 1e4)}" y="168" text-anchor="${t % 12 ? 'middle' : t ? 'end' : 'start'}">${zahl(t * 1e4)}</text>`).join('');
    const bild = est.querySelector('.treppe'), [schieber, feld] = est.querySelectorAll('[type=range], [type=number]');
    const betraege = est.querySelectorAll('.abzug output'), klein = est.querySelectorAll('.abzug small'), schnitt = est.querySelectorAll('.saetze b');
    const allein = est.querySelector('[name=allein]'), arbeit = est.querySelector('[name=arbeit]'), zeilen = est.querySelectorAll('.probe li');
    let x = +feld.value;
    function rechnen() {
      const kinder = +est.querySelector('[name=kinder]:checked').value, T = tarif(x), ohneKind = !kinder;
      allein.disabled = ohneKind;
      const bonus = kinder * 200016, wirkt = Math.min(T, bonus);  // der Familienbonus Plus endet bei null (Abs 2 Z 1)
      const ae = allein.checked && kinder ? [61200, 82800, 110100][kinder - 1] : 0;
      const zuschlag = x <= 19761 ? 80400 : x >= 30259 ? 0 : 80400 - Math.floor(80400 * (x - 19761) / (30259 - 19761));
      const va = arbeit.checked ? 49600 + zuschlag : 0, S = T - wirkt - ae - va;
      const a = bis(wirkt), b = Math.min(bis(wirkt + ae + va), x);  // Streifen nur, wo Steuer ist
      bild.innerHTML = '<svg viewBox="0 0 400 172">' + fest + flaeche(0, x)
        + (wirkt ? flaeche(0, a, 'weg') + flaeche(0, a, 'bonus') : '') + (ae + va ? flaeche(a, b, 'weg') + flaeche(a, b, 'absetz') : '')
        + `<path class="griff" d="M${X(x).toFixed(1)} 6V154"/><circle class="griff" cx="${X(x).toFixed(1)}" cy="6" r="5"/></svg>`;
      schieber.value = x; schieber.setAttribute('aria-valuetext', zahl(x) + ' Euro');
      const stufe = saetze.findIndex((p, i) => x < grenzen[i + 1] || i === 4), satz = x < grenzen[0] ? 0 : saetze[stufe];  // Satz für den nächsten Euro
      const oben = saetze.findIndex((p, i) => x <= grenzen[i + 1]);  // Stufe des letzten Euro
      schnitt[0].textContent = satz + ' %'; schnitt[1].textContent = (x ? T / x : 0).toFixed(1).replace('.', ',') + ' %';
      const minus = c => c ? '− ' + euro(c) : '0,00';
      [euro(T), minus(wirkt), minus(ae), minus(va), (S < 0 ? '− ' : '') + euro(S)].forEach((t, i) => { betraege[i].textContent = t; });
      betraege[5].textContent = (x && S > 0 ? S / x : 0).toFixed(1).replace('.', ',') + ' %';  // Cent je Euro = Prozent
      est.querySelector('.summe div').textContent = S < 0 ? 'Steuer, rechnerisch' : 'Steuer';
      klein[0].textContent = wirkt < bonus ? `Familienbonus Plus: ${euro(bonus)}, aber nie unter null` : 'Familienbonus Plus';
      klein[2].textContent = va && zuschlag ? 'Verkehrsabsetzbetrag mit Zuschlag' + (x > 19761 ? ', der mit dem Einkommen sinkt' : '') : 'Verkehrsabsetzbetrag';
      est.querySelector('.ergebnis').innerHTML = S > 0 ? `<b>${euro(S)} Euro Steuer.</b> ` + (T > S ? `Die Absetzbeträge nehmen ${euro(T - S)} Euro von der Steuer weg. Das Einkommen bleibt bei ${zahl(x)} Euro.`
          : `${saetze[oben]} % gelten nur für den Teil über ${zahl(grenzen[oben])} Euro (${zahl(x - grenzen[oben])} Euro), nicht für das ganze Einkommen.`)
        : S < 0 ? `<b>Keine Steuer.</b> Rechnerisch liegt sie ${euro(S)} Euro unter null. Ob davon etwas ausbezahlt wird, regelt § 33 Abs 8; das rechnet dieses Bild nicht.`
        : '<b>Keine Steuer.</b> ' + (T ? ae + va ? 'Die Absetzbeträge sind genau so hoch wie die Steuer nach dem Tarif.' : 'Der Familienbonus Plus drückt sie auf null, aber nicht darunter.' : `Die ersten ${zahl(grenzen[0])} Euro sind frei${bonus ? ', da hat der Familienbonus Plus nichts abzuziehen' : ''}.`);
      // rechts: die Summanden von `steuerGenau` und der Satz, den Lean für genau diese Wahl prüft
      saetze.forEach((p, i) => {
        const t = teil(x, grenzen[i], grenzen[i + 1]);
        zeilen[i].classList.toggle('leer', !t); zeilen[i].firstChild.textContent = `${p} * ${t * 100}`;
        zeilen[i].lastChild.textContent = t ? `${p} % von ${zahl(t)} Euro` : `${p} % ab ${zahl(grenzen[i])} Euro`;
      });
      const uebrige = [ae && `100 * avabEuro betraege2026 ${kinder}`, va && `verkehrsabsetzbetragCent betraege2026\n    true false ${x * 100}`].filter(Boolean).join('\n    + ') || '0';
      est.querySelector('.beispiel pre').innerHTML = '<b class="k">example</b> : ' + (bonus || va
        ? `steuerNachAbsetzbetraegen\n  (steuerGenau tarif2026 ${x * 100} / 100)\n  (${kinder} * fbpJahrCent false)\n  (${uebrige})\n  = ${S}`
        : `steuerGenau tarif2026 ${x * 100} = ${T * 100}`) + ' := <b class="k">by</b> decide';
    }
    const setzen = wert => { x = Math.min(Math.max(Math.round(wert) || 0, 0), ende); rechnen(); };
    schieber.addEventListener('input', () => { setzen(schieber.value); feld.value = x; });
    feld.addEventListener('input', () => setzen(feld.value)); feld.addEventListener('change', () => { feld.value = x; });
    est.querySelectorAll('.abzug input').forEach(e => e.addEventListener('change', rechnen));
    const ziehen = e => {
      const r = bild.firstChild.getBoundingClientRect();
      setzen(Math.round(((e.clientX - r.left) / r.width * 400 - 8) / 384 * ende / 100) * 100); feld.value = x;
    };
    bild.addEventListener('pointerdown', e => { bild.setPointerCapture(e.pointerId); ziehen(e); });
    bild.addEventListener('pointermove', e => { if (e.buttons) ziehen(e); });
    rechnen();
  }

  // Nationalrat: 183 Sitze, die Regel aus BVG/Verfassungsgesetz.lean (`beschlossen`)
  const ab = document.getElementById('abstimmung');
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
