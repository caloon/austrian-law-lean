# Review: Mitmachen, Aufgaben freigeben und filtern (17. 12. 2026)


Geprüft: `git diff origin/main...HEAD` in /home/hsy/p/austrian-law-lean-ma, nur gelesen.
`python3 -m unittest verify.test_beitraege` läuft grün (8 Tests).
Nicht gestartet: Astro, npm-Build, Lean, Gate. Das JavaScript habe ich nur gelesen, nicht im Browser ausgeführt.

## Befunde

1. **mittel – Auftragstext bei „Alle“ ist unscharf** (`site/auftrag.js:50-52`, `site/mitmachen.md:11,18`)
   - „Alle Arten“ und „Alle Größen“ sind jetzt die Voreinstellung. Der Text lautet dann:
     „Suche dann höchstens 1 freie Aufgabe beliebiger Art in beliebiger Größe.“
   - Die Seite empfiehlt Recherche als Einstieg ohne Lean. Ein Neuling mit Voreinstellung kann von seinem Agenten eine Lean-Aufgabe der Größe L zugewiesen bekommen.
   - Die Arbeitsweise „lokal“ erlaubt nach dem Okay direkt die Bearbeitung. Der Agent wählt die Aufgabe also selbst.
   - Vorschlag: Bei leerer Art oder Größe einen Satz anfügen, etwa
     „Nenne mir zuerst die passenden Aufgaben mit Art und Größe, bevorzuge die kleinsten, und wähle Lean-Aufgaben nur, wenn ich Lean installiert habe.“
   - Alternativ die Voreinstellung bei Recherche S lassen und „Alle“ nur als Option anbieten.
   - Das noscript-Textfeld (`mitmachen.md:37`) nennt weiter „Recherche … Größe S“. Das passt zum Hinweis, aber nicht mehr zur Voreinstellung im ausgewählten Feld. Es ist nur ein kurzes Aufblitzen, solange das Skript noch nicht lief.

2. **mittel – `role="status"` ist im leeren Zustand `display:none`** (`site/style.css:709`)
   - Eine Live-Region, die gleichzeitig mit dem Inhalt erst sichtbar wird, wird von manchen Screenreadern beim ersten Mal nicht angesagt.
   - Vorschlag: `.aufgaben-treffer:empty { margin: 0; }` statt `display: none`. Ein leeres `<p>` hat ohnehin keine Höhe, und die Region bleibt im Accessibility-Baum.
   - Gut: Die Region liegt außerhalb von `#schnellstart`. Das bestehende `box.querySelector('[role=status]')` (`auftrag.js:13`) trifft sie nicht, die beiden stören sich nicht. Das hängt aber am Gültigkeitsbereich `box`. Ein Kommentar dort wäre hilfreich.

3. **niedrig – Wortlaut der Trefferzeile** (`site/auftrag.js:41`)
   - „1 von 17 Aufgaben passen“ ist falsch, es muss „passt“ heißen. Genauso „1 von 1 Aufgabe passen“.
   - „passen zu: frei.“ klingt holprig, wenn nur „Nur freie Aufgaben“ aktiv ist. Besser: „… Aufgaben sind frei.“ oder „Filter: nur freie“.
   - Vorschlag: `n === 1 ? ' passt' : ' passen'` und „Filter:“ statt „zu:“.

4. **niedrig – Leeres `<ul>` bleibt als Linie sichtbar** (`site/style.css:711`)
   - Wenn kein Eintrag passt, sind alle `li` hidden. Das `ul` zeigt dann weiter seinen 2-px-Rand in der Akzentfarbe.
   - Vorschlag: In `filtern()` bei `n === 0` die Liste verstecken, oder `.aufgaben:not(:has(li:not([hidden]))) { border: 0 }`.

5. **niedrig – Gewählte Aufgabe ist in der Liste nicht markiert** (`site/auftrag.js:60-74`)
   - Mit Auswahl wird der Filter aufgehoben, die Liste zeigt wieder alle Aufgaben. Das ist dokumentiert und logisch, weil die Felder gesperrt sind.
   - Das war schon vorher so, wirkt aber jetzt stärker: Wer nach „Lean“ gefiltert hat, sieht nach dem Klick plötzlich wieder alle. Beim Aufheben springt die Liste zurück. `box.scrollIntoView()` verdeckt das zum Glück.
   - Optional: bei der Auswahl `aria-pressed` oder eine Klasse am Knopf oder `li` setzen.

6. **niedrig – Testabdeckung**
   - Der Python-Test deckt ab, was das Python erzeugt: `data-art`/`data-groesse` je `li` (4 Treffer, Test grün), `role="status"` und die Escapes.
   - Für `filtern()`/`aktualisieren()` gibt es keinen automatischen Test. Das gilt auch für die Kombinationen mit „Nur freie“, Auswahl und Aufheben. Ein Skript-Test existiert im Repo nicht. Das Risiko ist klein, aber die Logik hat jetzt vier Zustände (Art, Größe, frei, Auswahl).
   - Manuelle Prüfung vor dem Merge: Art=Lean, dann Größe=S, dann Auswahl von #933, dann Aufheben, dann Reload.
   - Fehlt noch im Test: der Fall „Liste leer“. Dort wird kein `<p class="aufgaben-treffer">` erzeugt. Das JS fängt es mit `if (!eintraege.length) return;` und `if (!treffer) return;` ab. Es wäre ein Einzeiler im Test (`assertNotIn('aufgaben-treffer', …)`).

## Geprüft, ohne Befund

- **Logik filtern()/aktualisieren()**
  - `art`/`groesse` sind bei `issue` leer, die Auswahl hebt den Filter auf. Das ist konsistent mit den gesperrten Feldern.
  - „Nur freie“ wirkt UND-verknüpft mit Art und Größe.
  - `vorher` wird nur beim ersten Auswählen gespeichert. Mehrfaches Umwählen zwischen Aufgaben bewahrt die ursprünglichen Werte. „Auswahl aufheben“ stellt sie wieder her und ruft `filtern()` auf.
  - Der Startaufruf `aktualisieren(); filtern();` berücksichtigt auch vom Browser wiederhergestellte Select- und Checkbox-Werte (Firefox bei Reload).
  - Der Filter „Nur freie“ ist weiter versteckt, solange alle 17 Aufgaben frei sind. Der Handler hängt nur dann, wenn es auch Knöpfe gibt (`auftrag.js:81-84`). Das ist unproblematisch, die Art- und Größenfilter laufen unabhängig.
  - CSS: `.aufgaben li:not([hidden]) { display:flex }` respektiert `hidden`, kein Konflikt.
  - `wahl`-change feuert `filtern()` auch bei „Höchstens“ und „Arbeitsweise“. Das ist harmlos.
- **Escaping** (`tools/beitraege.py:71-95`)
  - `art` und `groesse` sind vor dem Einsetzen gegen `aufgaben.ARTEN`/`GROESSEN` geprüft, `nr` ist `int > 0`, `zustand` ist durch die if/elif-Kette auf vier Werte beschränkt (sonst ValueError). Die neuen Attribute `data-art`/`data-groesse` am `li` sind damit sicher.
  - Titel und Konto laufen weiter durch `html.escape`.
- **Farben:** `.aufgaben-treffer` nutzt nur `var(--muted)` und `var(--sans)`, keine festen Farben.
- **Daten:** `site/mitarbeit.json` ist laut `docs.yml:140-143` der eingecheckte Rückfallstand, der Stand 2026-12-17T15:18 ist schlüssig. Der Teil `beitraege` ist unverändert. Alle 17 Aufgaben haben Status „frei“ und `prs: []`: 8× Recherche S, 2× Recherche M, 2× Gegenprobe S, 1× Gegenprobe M, 2× Lean S, 2× Lean M.

## Stichprobe der Issues (5 von 17, plus Kopfzeile aller 17)

Alle 17 Issues beginnen mit „Aufgabe: <Art> <Größe>“, passend zur JSON. Autor und Kommentare sind nur `haraldschilly`. Es gibt keine Assignees. Ich habe alle 17 Texte nach @-Konten, E-Mails und „Herr/Frau“ durchsucht und nichts gefunden.

| Nr | Kopfzeile | Inhalt | Passt? |
|---|---|---|---|
| #785 | Gegenprobe M | Zwei Lesarten (`jeZurHaelfte`/`jeVoll`) mit Rechenbeispiel (2 572 € gegen 934 €), Gegenprobe plausibel, M passt | ja |
| #859 | Recherche S | Eine Auslegungsfrage zu § 13 Abs 5 GSchG mit Beispiel, RIS ohne Treffer | ja |
| #933 | Lean S | Eine Umstellung (`pruefen` auf `pruefenKalender`), Label „good first issue“ | ja |
| #1045 | Lean M | Lücke im Modell (§ 11 Abs 6 UStG, zweiter Satz), Eingabewert und Beweise nötig | ja |
| #1068 | Recherche S | Eine Frage („oder“ gegen „beide“) mit Quellenlage | ja |

Keine Privatpersonen. Genannt werden Aktenzeichen und öffentliche Stellen (Stadt Graz, LVwG Steiermark, VwGH).

Nebenbefund (niedrig): #864 und #924 sind „Gegenprobe S“, lesen sich aber eher wie Recherche. Beide suchen Materialien oder die Verwaltungspraxis, keine Rechnung aus dem Gesetz. #864 hat ein Rechenbeispiel, #924 nicht. Das ist Geschmackssache. Wenn die Bedeutung von „Gegenprobe“ (Regel erst selbst nachrechnen, dann vergleichen) streng gelten soll, wären beide „Recherche S“.

## Urteil

Urteil: nach Fix mergen

Vorher machen: Befund 1 (Text bei „Alle“ präzisieren oder Voreinstellung zurück auf Recherche S) und Befund 2 (Live-Region nicht per `display:none` ausblenden). Die Punkte 3 bis 6 sind Kleinigkeiten und können im selben Zug oder später folgen.

## Behoben

- Auftragstext bei „Alle Größen“: der Agent nimmt zuerst die kleinste freie Aufgabe (S vor M vor L).
- Trefferzeile bleibt im Baum (kein display:none), damit Screenreader die erste Änderung ansagen.
- „1 von 17 Aufgaben passt“.

Offen (niedrig): Markierung der gewählten Aufgabe, JS-Tests; #864 und #924 auf Recherche S umgestuft.

## Gate (17. 12. 2026)

Nach dem Merge von `origin/main` grün: alle 19 Prüfungen 0.
