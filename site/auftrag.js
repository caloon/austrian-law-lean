// Keine Rechtsauskunft. Siehe README.
// Schnellstart: Nur Text zusammenstellen. Erst der eigene Agent kann eine Aufgabe übernehmen.
(function () {
  const box = document.getElementById('schnellstart');
  if (!box) return;
  const wahl = box.querySelector('.auftrag-wahl');
  const text = box.querySelector('#auftrag-text');
  const hinweis = box.querySelector('#auftrag-hinweis');
  const knopf = box.querySelector('#auftrag-kopieren');
  const auswahl = box.querySelector('#auftrag-auswahl');
  let issue = null;
  let vorher = {};
  const meldung = box.querySelector('[role=status]');
  const freigabe = {
    lokal: [hinweis.textContent, 'Erstelle nach meinem Okay nur lokale Entwürfe. Schreibe nichts auf GitHub.'],
    vorschlag: ['Dein Agent zeigt dir passende Aufgaben. Du entscheidest, ob du eine davon übernehmen willst.',
      'Schlage mir die Aufgaben nur vor. Bearbeite sie noch nicht und schreibe nichts auf GitHub.'],
    pruefen: ['Du gibst jeden öffentlichen Schritt einzeln frei, auch die Ansage im Issue.',
      'Bearbeite die Aufgaben nacheinander. Zeige mir vor jedem Kommentar, Push oder Pull Request den Inhalt und warte jeweils auf mein Okay.']
  };
  const wert = id => box.querySelector('#auftrag-' + id).value;
  const eintraege = [...document.querySelectorAll('.aufgaben li')];
  const treffer = document.querySelector('.aufgaben-treffer');
  const nurFrei = document.querySelector('.aufgaben-filter input');
  // Art und Größe oben filtern die Liste (leer = alle). Eine gewählte Aufgabe hebt den Filter auf.
  function filtern() {
    if (!eintraege.length) return;
    const art = issue ? '' : wert('art');
    const groesse = issue ? '' : wert('groesse');
    const frei = Boolean(nurFrei && nurFrei.checked);
    let n = 0;
    for (const e of eintraege) {
      const passt = (!art || e.dataset.art === art) && (!groesse || e.dataset.groesse === groesse) &&
        (!frei || e.dataset.status === 'frei');
      e.hidden = !passt;
      if (passt) n++;
    }
    const kriterien = [art, groesse && 'Größe ' + groesse, frei && 'frei'].filter(Boolean).join(' · ');
    if (!treffer) return;
    treffer.textContent = !kriterien ? '' : n
      ? n + ' von ' + eintraege.length + (eintraege.length === 1 ? ' Aufgabe' : ' Aufgaben') + (n === 1 ? ' passt' : ' passen') + ' zu: ' + kriterien + '.'
      : 'Keine Aufgabe passt zu: ' + kriterien + '. Wähle eine andere Art oder Größe oder „Alle“.';
  }
  function aktualisieren() {
    const anzahl = wert('zahl');
    const suche = issue
      ? 'Prüfe auf GitHub, ob Aufgabe #' + issue + ' (' + wert('art') + ', Größe ' + wert('groesse') +
        ') noch frei und freigegeben ist. Falls nicht oder bei Unklarheiten, stoppe. Beschränke dich auf diese eine Aufgabe. '
      : 'Suche dann höchstens ' + anzahl + (anzahl === '1' ? ' freie Aufgabe' : ' freie Aufgaben') +
        (wert('art') ? ' der Art ' + wert('art') : ' beliebiger Art') +
        (wert('groesse') ? ' in Größe ' + wert('groesse') + '. ' : ' in beliebiger Größe; nimm zuerst die kleinste freie (S vor M vor L). ') +
        'Falls keine passende Aufgabe frei ist, melde das und stoppe. ';
    const [info, erlaubnis] = freigabe[wert('modus')];
    hinweis.textContent = info;
    text.textContent = 'Lies https://raw.githubusercontent.com/haraldschilly/austrian-law-lean/main/protocol.txt und erkläre mir das Vorgehen. ' +
      'Warte auf mein Okay. ' + suche + erlaubnis;
    meldung.textContent = '';
  }
  wahl.addEventListener('change', () => { aktualisieren(); filtern(); });
  function waehlen(daten) {
    if (!issue) vorher = Object.fromEntries([...wahl.querySelectorAll('select')].map(f => [f.id, f.value]));
    issue = daten?.issue;
    auswahl.hidden = !issue;
    auswahl.querySelector('strong').textContent = issue ? 'Aufgabe #' + issue : '';
    for (const id of ['art', 'groesse', 'zahl']) {
      const feld = box.querySelector('#auftrag-' + id);
      feld.disabled = Boolean(issue);
      feld.value = issue ? (id === 'zahl' ? '1' : daten[id]) : vorher[feld.id];
    }
    aktualisieren();
    filtern();
    box.querySelector(issue ? '#auftrag-modus' : '#auftrag-art').focus({preventScroll: true});
    box.scrollIntoView();
  }
  auswahl.querySelector('button').addEventListener('click', () => waehlen(null));
  for (const button of document.querySelectorAll('.aufgaben button[data-issue]')) {
    button.hidden = false;
    button.addEventListener('click', () => waehlen(button.dataset));
  }
  const filter = document.querySelector('.aufgaben-filter');
  if (filter && document.querySelector('.aufgaben button[data-issue]')) {
    filter.hidden = !document.querySelector('.aufgaben li:not([data-status="frei"])');
    nurFrei.addEventListener('change', filtern);
  }
  aktualisieren();
  filtern();
  wahl.hidden = knopf.hidden = false;
  knopf.addEventListener('click', async () => {
    try {
      await navigator.clipboard.writeText(text.textContent);
      meldung.textContent = 'Auftrag kopiert.';
    } catch {
      const bereich = document.createRange();
      bereich.selectNodeContents(text);
      const auswahl = window.getSelection();
      auswahl.removeAllRanges();
      auswahl.addRange(bereich);
      meldung.textContent = 'Bitte den markierten Text manuell kopieren.';
    }
  });
})();
