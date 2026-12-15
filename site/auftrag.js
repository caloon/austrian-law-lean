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
  function aktualisieren() {
    const wert = id => box.querySelector('#auftrag-' + id).value;
    const anzahl = wert('zahl');
    const suche = issue
      ? 'Prüfe auf GitHub, ob Aufgabe #' + issue + ' (' + wert('art') + ', Größe ' + wert('groesse') +
        ') noch frei und freigegeben ist. Falls nicht oder bei Unklarheiten, stoppe. Beschränke dich auf diese eine Aufgabe. '
      : 'Suche dann höchstens ' + anzahl + (anzahl === '1' ? ' freie Aufgabe' : ' freie Aufgaben') +
        ' der Art ' + wert('art') + ' in Größe ' + wert('groesse') + '. ' +
        'Falls keine passende Aufgabe frei ist, melde das und stoppe. ';
    const [info, erlaubnis] = freigabe[wert('modus')];
    hinweis.textContent = info;
    text.textContent = 'Lies https://raw.githubusercontent.com/haraldschilly/austrian-law-lean/main/protocol.txt und erkläre mir das Vorgehen. ' +
      'Warte auf mein Okay. ' + suche + erlaubnis;
    meldung.textContent = '';
  }
  wahl.addEventListener('change', aktualisieren);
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
    const belegt = document.querySelectorAll('.aufgaben li:not([data-status="frei"])');
    filter.hidden = belegt.length === 0;
    const feld = filter.querySelector('input');
    const filtern = () => belegt.forEach(e => { e.hidden = feld.checked; });
    feld.addEventListener('change', filtern);
    filtern();
  }
  aktualisieren();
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
