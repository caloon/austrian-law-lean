# Review vom 12. Dezember 2026: Paket S, Seite „Grundrechte“ in Unterseiten (#917) und Größenwächter (#918)

Gegenstand: ungestagte Änderung im Arbeitsbaum auf `93b28c6` (Webseite und Werkzeuge, kein Lean-Code): neu `verify/check_seitengroesse.sh`, `verify/check_seitengroesse.py`, `verify/seitengroesse.json`; geändert `site/build.py`, `site/grundrechte.md`, `tools/grundrechte_karte.py`, `AGENTS.md` (Gate-Liste und 3b), `.github/workflows/docs.yml`, `.github/workflows/lean.yml`, `PLAN.md`. Dazu die Änderungen dieses Reviews (unten, Abschnitt „Was dieses Review geändert hat“). Unabhängiger Reviewer (zweiter Agent, nicht der Implementierer). Nichts unter `paper/`, keine Issues angelegt oder geändert, kein `git add`/`commit`/`push`.

## Gesamturteil: committen: ja, mit den Änderungen dieses Reviews

* **#917** ist sauber: Die Webseite vor (aus `HEAD`, eigener Worktree im Scratchpad) und nach der Änderung wurde gebaut und verglichen. Nichts ist verloren gegangen (Zeilen, Anker, Namen in Code-Schrift, Text, Zählung, Lückenliste, Hinweise, Prüfschablonen); jeder Link auf `grundrechte*` löst auf; alle anderen Seiten der Webseite sind byte-gleich (außer `plan.html` wegen der `PLAN.md`-Zeile).
* **#918** tut, was verlangt ist, und seine Randfälle verhalten sich richtig (Negativtests unten). Ein **praktischer Mangel** stand im Entwurf selbst: Der harte Ratchet für `plan.html` hätte bei jeder Ergänzung von `PLAN.md` angeschlagen (jedes Paket ergänzt `PLAN.md`; `PLAN.md` wuchs in den letzten zwölf Commits um 11 KB). Das Gate wäre bei der nächsten Sitzung rot, und der übliche Ausweg („Zahl von Hand hochsetzen“) höhlt den Ratchet aus. Dieses Review löst das klein und sicher: eigener Abschnitt `"wachsend"` mit Obergrenze und Begründung (Abschnitt 3).
* Offen (kein Hindernis für den Commit): zwei riesige generierte Prüfungsseiten, Reibung für externe PRs, Doppelbau; Issue-Kandidaten unten.

## 1. Nichts verloren (#917)

Vorgehen: `git worktree add --detach … HEAD` (Scratchpad) und Arbeitsbaum, beide mit demselben API-Index (181 471 Einträge, aus dem gebauten Arbeitsbaum) und den Schnappschüssen gebaut (`uv run --no-project --with markdown==3.7 --with pygments==2.21.0 python site/build.py … --api-index … --ausprobieren verify/snapshots/pruefungen`, je rund 40 s). Vergleich mit eigenen Skripten (Scratchpad `rs/cmp.py`, `rs/txt.py`, `rs/links.py`).

| Prüfung | HEAD | Arbeitsbaum | Ergebnis |
|---|---|---|---|
| Seiten insgesamt unterschiedlich | – | – | nur `grundrechte.html` (geändert), `grundrechte/` (neu), `plan.html` (PLAN-Zeile); alle übrigen Seiten byte-gleich (`diff -rq`), also auch Navigation, Startseitenkarte und alle Verweise von außen unverändert |
| Zeilen `<tr id="gr-…">` | 107 | 107 (Übersicht 3, `stgg` 22, `emrk` 18, `zp` 17, `bvg` 28, `minderheiten` 16, `datenschutz` 3) | Menge gleich; je Katalog Reihenfolge der Zeilen-Ids gleich der Abschnittsreihenfolge vorher (6 von 6) und gleich `site/grundrechte.json` (22+18+17+28+16+3 = 104 Einträge, dazu 3 Hinweise) |
| alle `id="…"` der Seite | Menge A | Menge A plus `kataloge` | nichts fehlt; neu nur die Überschrift „Kataloge“ |
| Tabellenzeilen `<tr` (alle Tabellen) | 148 | 148 | gleich |
| `<code>`-Angaben | 121 | 123 | Unterschied genau `AGENTS.md` und `verify/check_seitengroesse.sh` (neuer Text der Übersicht); sonst Multimenge gleich |
| als API-Link aufgelöste (`class="apiref"`) | 117 | 117 | gleich |
| sichtbarer Text (HTML zu Text, zeilenweise) | – | – | Unterschied nur: vier geänderte Absätze der Übersicht (siehe `site/grundrechte.md`), Überschrift und Kartenliste „Kataloge“, je Unterseite Brotkrume, Einleitungssatz mit Zählung, Vor und Zurück; alle Tabellenzeilen, die Zählung, die Lückenliste, „Ohne Geltung“, „Keine Frage …“, „Teile ohne Modell“, die Hinweise, die Prüfschablonen sind zeilengleich |
| Links auf `grundrechte*` in der ganzen Webseite | 1 261, 0 ohne Ziel | 1 296, 0 ohne Ziel | jeder `href` mit Datei und Anker aufgelöst (`links.py` über alle gebauten HTML, ohne `docs/`, `leanviz/`) |

* **Verweise von außen:** `grep -rn 'grundrechte\.html\|grundrechte/'` über `site/*.md`, `README.md`, `CONTRIBUTING.md`, `PLAN.md`, `AGENTS.md`, `tools/`, Workflows, `paper/`: Es gibt keinen Verweis auf einen Anker von `grundrechte.html`; `site/dot.md` und die Startseitenkarte zeigen auf die Übersicht und bleiben richtig. Die Webseite hat keine Sitemap oder Suche, die Unterseiten brauchen keinen Eintrag.
* **URL-Änderung (kein Rechtsergebnis, aber öffentlich):** Die Anker der Katalogüberschriften der Übersicht (`#staatsgrundgesetz-1867-stgg`, `#europaische-menschenrechtskonvention-emrk`, `#zusatzprotokolle-zur-emrk`, `#b-vg-und-bundesverfassungsgesetze`, `#minderheitenrechte`, `#datenschutz-und-gleichbehandlung`) und alle `#gr-…`-Anker von `grundrechte.html` gibt es dort nicht mehr; sie stehen auf den Unterseiten `grundrechte/<id>.html`. Wer von außerhalb des Repos auf einen solchen Anker verlinkt (Mails, Foren, aiXiv-Texte), landet oben auf der Übersicht. Im Repo ist nichts betroffen.
* **Brotkrumen, Vor und Zurück, Navigation (grep über die sechs Seiten):** jede Seite hat oben „Grundrechte › Titel“ (Link `../grundrechte.html`), unten Vor, „Übersicht Grundrechte“ und Zurück; Reihenfolge `stgg` → `emrk` → `zp` → `bvg` → `minderheiten` → `datenschutz`, erste Seite ohne „←“, letzte ohne „→“; „Grundrechte“ ist in der Navigation als aktuell markiert (`class=current`). Das Inhaltsverzeichnis der Übersicht (`MIT_INHALTSVERZEICHNIS`) führt jetzt Zählung, Schablonen, Kataloge, Hinweise, Pflege; die Unterseiten haben keins (eine Tabelle, je Zeile ein Anker; vertretbar, kein Fund).
* `python3 tools/grundrechte_karte.py --pruefen`: `OK: 0 Fehler` (zwei Hinweise wie bisher).
* **Mutation des Linkprüfers:** In einer Scratch-Kopie die letzte Unterseite (`datenschutz`) aus `katalog_seiten` weggelassen: Der Bau bricht ab (`grundrechte.md: Link auf eine Seite, die es nicht gibt: grundrechte/datenschutz.html`, Ausgang 1).
* Kleinigkeit, nicht von diesem Paket: `<div class="table-wrap"><div class="table-wrap">` doppelt verschachtelt (war schon vorher so, 10 Stellen alt, 1 je Unterseite neu); folgenlos.

Größen (Bau mit API-Index): `grundrechte.html` vorher 200 247 Byte, jetzt 25 385; Unterseiten `stgg` 41 574, `emrk` 35 987, `zp` 27 395, `bvg` 47 551 (größte), `minderheiten` 29 056, `datenschutz` 10 633; zusammen 217 581. Alle unter 60 KB.

## 2. Größenwächter (#918)

**Logik gelesen** (`verify/check_seitengroesse.py`, `verify/check_seitengroesse.sh`):

* Misst jede `*.html` unter dem Ausgabeverzeichnis außer `docs/` und `leanviz/` (Pfade mit `/`, Unterordner sind eingeschlossen). Grenze 60 KB = 61 440 Byte; „über der Grenze“ heißt echt größer: genau 61 440 Byte sind erlaubt.
* Seite nicht in der Liste und über 61 440: Fehler (Ausgang 1). Seite in der Liste und größer als der Eintrag: Fehler. Geschrumpft: Hinweis, kein Fehler; unter 60 KB: Hinweis „Eintrag entfernen“; Eintrag ohne Seite: Hinweis.
* `--aktualisieren`: schreibt nichts, solange ein Fehler besteht (Ausgang 1); sonst nur Seiten, die schon in der Liste standen und noch über 60 KB sind, mit `min(gemessen, alt)`; nimmt nie auf, hebt nie. Die JSON-Ausgabe ist byte-gleich zur eingecheckten Datei, wenn nichts zu senken ist (geprüft).
* Falscher Aufruf (kein oder falsches Verzeichnis, unbekannter Schalter, leeres Verzeichnis): Ausgang 2.
* `.sh`: baut wie `check_links.sh` (API-Index, Schnappschüsse der Prüfungsseiten, ohne `--api-docs`), `set -euo pipefail`, `trap` räumt auf, Ausführungsrecht gesetzt; Aufruf mit Verzeichnis misst ohne Bau (`verify/check_seitengroesse.sh VERZEICHNIS`, Ausgangscode wird durchgereicht). Da der Bau mit `--api-index` jeden unaufgelösten Namen als Fehler meldet, deckt das Skript `check_links.sh` mit ab (Superset); der Bau ist deterministisch (nur `stand.json`, keine Uhrzeit, kein `git`), zwei Läufe zu verschiedener Zeit liefern gleiche Seiten.

**Negativtests (selbst wiederholt, gegen einen Bau im Scratchpad; Liste und Repo dabei unverändert, Ausgang je Test mit `${PIPESTATUS[0]}` gelesen):**

| Nr. | Änderung | Erwartung | Ergebnis |
|---|---|---|---|
| N1 | `plan.html` (damals harter Eintrag, 205 027) um 1 Byte vergrößert | Fehler „gewachsen“ | Ausgang 1: `plan.html: 205028 Byte, über der Grenze der Ausnahmeliste (205027 Byte); … um 1 Byte gewachsen` |
| N2 | neue Datei `neu.html` mit 70 000 Byte | Fehler „neue Seite“ | Ausgang 1 |
| N3 | neue Seite mit genau 61 440 Byte und mit 61 441 Byte | 61 440 erlaubt, 61 441 Fehler | Ausgang 0 und Ausgang 1 |
| N4 | N3 (61 441) und `--aktualisieren` | Liste nicht schreiben | Ausgang 1, `cmp` mit der Liste: gleich |
| N5 | neue Seite `grundrechte/zz.html` mit 62 000 Byte (Unterordner) | Fehler | Ausgang 1 |
| N6 | 300 KB große Datei unter `docs/x.html` | wird nicht gezählt | Ausgang 0 |
| N7 | `plan.html` auf 200 000, `faelle/sonnenbrot.html` auf 50 000, `befunde.html` auf 70 000 gekürzt, `faelle/drohnen.html` gelöscht | Hinweise, Ausgang 0; `--aktualisieren` senkt und entfernt, nimmt nichts auf | Ausgang 0; Liste: 44 → 42, `befunde` 70 000, `plan` 200 000, `drohnen` und `sonnenbrot` entfernt; danach `befunde` wieder auf 91 042: Fehler (Ausgang 1, „um 21 042 Byte gewachsen“) |
| N8 | Seite, die aus der Liste gefallen war (`sonnenbrot`, 61 732), wächst wieder | Fehler „neue Seite“ | Ausgang 1 |
| N9 | **echter Bau** (`verify/check_seitengroesse.sh`), an `PLAN.md` 450 Absätze angehängt (danach `PLAN.md` wiederhergestellt, `cmp` gleich) | Fehler für `plan.html` | Ausgang 1: `plan.html: 235606 Byte, über der Obergrenze der wachsenden Seiten (225280 Byte; 10326 Byte zu viel)` |

**Gate-Einbindung:**

* `AGENTS.md`: Gate-Liste (Zeile unter `check_links.sh`) und 3b stimmen mit dem Skript überein (60 KB = 61 440 Byte, Ausnahmeliste, `--aktualisieren` nur Senken, `docs/` und `leanviz/` zählen nicht). Nachgezogen in diesem Review: Satz zu `wachsend`, Aufzählung „Noch in der Liste“ ohne `plan`.
* Workflows: beide YAML-Dateien laden (`yaml.safe_load`). `lean.yml` (läuft bei `push` und `pull_request`): neuer Schritt steht nach dem Schritt „Verweise der Webseite auf die API“; dort wurde schon `pip install markdown==3.7 pygments==2.21.0` ausgeführt, `lake build AustrianLawLean --wfail` ist durch (`lean-action`), `lake env lean --run verify/ApiIndex.lean` und die Schnappschüsse (im Repo) sind vorhanden: es fehlt nichts, `uv` wird nicht gebraucht (`PY=python3`, da `markdown` importierbar). Kein `BEGRENZT_MAX` nötig (kein Lean-Aufruf über `tools/begrenzt.sh`; `check_links.sh` hat auch keins). `docs.yml` (nur `push` auf `main` und `workflow_dispatch`): der Schritt steht hinter „Webseite bauen“ (dort ist `pip install` schon erfolgt) und vor `upload-pages-artifact`, ein Fehler hindert also die Veröffentlichung; er baut mit eigenem Verzeichnis (`mktemp`), nicht `_site`, ohne `--api-docs`. So messen lokales Gate, `lean.yml` und `docs.yml` dasselbe; **gemessen wird aber nicht, was veröffentlicht wird** (mit `--api-docs` und `--leanviz` sind Seiten etwas größer, vor allem durch zusätzliche API-Links). Da der Ratchet Regressionen verhindern soll, ist das vertretbar; die Reserve der Ausnahmeliste enthält keinen Sicherheitsabstand dafür.
* **Bau-Dauer:** `verify/check_seitengroesse.sh` 42,7 s, `verify/check_links.sh` 27,6 s (der `--check-only`-Bau spart die Syntaxhervorhebung). Im Gate kommen also 43 s dazu, in `lean.yml` etwa 40 s (auf dem Runner mehr), in `docs.yml` ein dritter Bau neben dem für `_site`. Bei Läufen von 10 bis 30 Minuten vertretbar, kein Eingriff nötig. Wer sparen will: `check_seitengroesse.sh` ist ein Superset von `check_links.sh`; in `lean.yml` könnte der Schritt `check_links.sh` entfallen (spart 28 s), lokal bliebe `check_links.sh` als schneller Zwischentest. Ich habe das nicht geändert (Gate-Struktur ist Sache des Hauptagenten), Vorschlag im Issue-Kandidat unten nur als Randnotiz.
* **Reibung für externe PRs:** Es stehen 43 Seiten in der Liste (26 unter `faelle/`, 7 unter `pruefungen/`, 3 unter `fragen/`, 2 `steuern/`, 3 oberste, `diagramme/`, `inhalt/`). Ein Fremd-PR, der ein paar Zeilen in `site/fragen/versammlungen-und-vereine.md` (Seite 62 367 Byte, 927 Byte über der Grenze) oder in einen der 26 Fälle ergänzt, macht `lean.yml` rot, obwohl er nichts falsch macht. `CONTRIBUTING.md` sagt das jetzt (siehe unten); der Hauptagent muss beim PR-Verfahren wissen, dass bei Fremd-PRs dann der Hauptagent die Seite zerlegt (oder die Zerlegung als Folgearbeit übernimmt).

## 3. Das Ratchet-Problem

**Befund.** Der Entwurf nennt 44 statt fünf Seiten; das ist richtig und nicht schlimm (die Größen kommen aus dem Bau mit API-Index, der jeden Namen in Code-Schrift zum Link macht). Das eigentliche Problem betrifft Seiten, die **aus Protokollen wachsen**:

* `plan.html` (205 KB) entsteht aus `PLAN.md` (164 715 Byte), dem Sitzungsprotokoll der Pakete. Jedes Paket ergänzt eine Zeile (die letzten zwölf Commits an `PLAN.md`: 151 920 → 163 404 Byte, im Mittel +1 KB pro Commit). Ein harter Ratchet (nie größer als 205 027 Byte) lässt jede Ergänzung scheitern, solange nicht im selben Commit mehr gekürzt wird. Ein Kürzen im selben Commit ist praktisch nicht verlangbar: Der in AGENTS.md 2 (Quelle B Nr. 3) vorgesehene Weg ist die Archivierung **ganzer fertiger Ringe**; „Ring 16“ (104 KB von 165 KB in `PLAN.md`, 90 Zeilen) ist nicht fertig, enthält aber 19 erledigte (durchgestrichene) Arbeitspakete mit 58 KB und 16 offene mit 23 KB. Erwartbares Verhalten der Agenten: Gate rot, Zahl in der JSON hochsetzen. Dann ist der Ratchet für `plan` ein Stempel.
* Fälle, Fragen und Befunde (`faelle*`, `fragen/*`, `befunde`) sind anders: Dort ist Zerlegen die richtige Antwort und ein harter Ratchet gewollt (so sagt es Harald).
* Zwei generierte Prüfungsseiten sind riesig: `pruefungen/mietvertragscheck.html` 859 491 Byte und `pruefungen/arbeitsvertragscheck.html` 624 148 Byte (je mit dem echten Bericht der Prüfer als Ausgabe eingebettet), dazu `karte.html` 1 772 326 Byte (eingebettete Daten). Sie sind im Ratchet, aber ein Auftrag zum Verkleinern fehlt (Issue-Kandidat unten).

**Umsetzung (klein, sicher, getestet).** `verify/seitengroesse.json` hat jetzt neben `"seiten"` (harter Ratchet) einen Abschnitt `"wachsend"`: je Seite `{"grenze": Byte, "grund": "…"}`. Eine Seite dort darf bis zur Obergrenze wachsen; darüber ist es ein Fehler; die Meldung sagt, dass erledigte Teile auszulagern oder die Seite zu zerlegen sind und eine Anhebung nur bewusst, von Hand, mit neuer Begründung geschieht. Unter 5 % Reserve gibt es einen Hinweis (kein Fehler). `--aktualisieren` ändert die Obergrenze nie, entfernt den Eintrag nur, wenn die Seite auf 60 KB oder weniger fällt. Eine Seite in beiden Abschnitten, eine Obergrenze ohne ganze Zahl und ein leerer `grund` brechen mit Ausgang 2 ab. `plan.html` steht dort mit Obergrenze 225 280 Byte (220 KB, Stand 205 116 Byte, Reserve rund 20 KB, also etwa 15 bis 20 Pakete); das ist eine Wahl des Reviewers und kann der Hauptagent oder Harald anders setzen. Sonst unverändert: alle anderen 43 Seiten sind harter Ratchet.

Tests dazu (auf dem Bau im Scratchpad): Grundzustand Ausgang 0 (`wachsend, Reserve 20253 Byte`); plus 10 KB: Hinweis „Reserve nur noch …“, Ausgang 0; plus 21 KB: Fehler, Ausgang 1; dasselbe mit `--aktualisieren`: Ausgang 1, Liste nicht geschrieben; `--aktualisieren` ohne Änderung: Liste byte-gleich; `plan.html` auf 50 000 Byte: Hinweis, `--aktualisieren` entfernt den Eintrag (`wachsend: {}`); Seite in beiden Abschnitten und leerer `grund`: Ausgang 2; echter Bau (N9 oben): Fehler.

**Beurteilung.** Das löst die Wachstumsfrage nur auf Zeit, nicht in der Sache: Die Seite ist 205 KB groß und bleibt über 60 KB. Das echte Mittel ist, `PLAN.md` kleiner zu machen: Die 58 KB erledigter Arbeitspakete in „Ring 16“ nach `plan-archiv/` auslagern (die Archive sind schon als Links auf GitHub in der Seite eingebunden; ein Eintrag je Archivdatei genügt) senkt `plan.html` auf rund 150 KB, die Zerlegung in Unterseiten (Übersicht, „Nächste Sitzung“, „Review-Stand“, „Querschnitt“, Archiv) ist #919. Beides habe ich **nicht** getan: Es verschiebt 58 KB Text, gegen den andere Pläne und Agenten Verweise haben, und gehört mit eigener Prüfung in ein eigenes Paket (Issue-Kandidat 1).

## 4. Docs

* **`AGENTS.md`**: Gate-Liste und 3b stimmen mit dem Verhalten überein (Prüfung gegen das Skript, Zahlen 60 KB und 61 440 Byte, `docs/` und `leanviz/`, `--aktualisieren` nur Senken). Ergänzt: Absatz „Sitzungsprotokoll `plan`“ (Obergrenze 220 KB, wann anheben, wofür das Feld nicht gedacht ist); „Noch in der Liste“ ohne `plan`.
* **`CONTRIBUTING.md`** (hier fehlte die Regel, obwohl `lean.yml` für Fremd-PRs läuft): `verify/check_seitengroesse.sh` in die Liste „Prüfen vor dem PR“ aufgenommen, ein Absatz erklärt Regel und Ausweg („zerlegen oder im PR darauf hinweisen; wir helfen“). `README.md` erwähnt die Regel nicht, nichts Falsches.
* **`PLAN.md`**, Eintrag „Paket S“: stimmt mit dem Befund überein (Werkzeuge, sechs Kataloge, 104 Einträge und 3 Hinweise vorher und nachher, `grundrechte` nicht mehr in der Liste, #917 und #918 nach dem Push zu schließen, #919 bleibt). Ergänzt: `plan.html` als Sitzungsprotokoll unter „wachsend“ mit Obergrenze 220 KB. Zahl der Ausnahmeseiten: 43 harte plus 1 wachsende (der Entwurf sagte 44 harte).
* **`site/grundrechte.md`** und Kopf von `site/build.py` / `tools/grundrechte_karte.py`: Beschreibung stimmt mit dem Code überein.
* Das Issue #918 nennt fünf Seiten und „lokalen Bau“; die Zahlen stimmen nicht mehr (mit API-Index: `plan` 205 KB, `befunde` 91 KB, `faelle` 68 KB). Beim Schließen genügt ein Satz im Kommentar (44 Seiten, `wachsend`).

## Was dieses Review geändert hat (im Arbeitsbaum, nicht committet)

* `verify/check_seitengroesse.py`: `wachsend` (Abschnitt 3); Docstring ergänzt; Konfigurationsfehler mit Ausgang 2.
* `verify/seitengroesse.json`: `plan.html` von `seiten` nach `wachsend` (Obergrenze 225 280, Begründung); Hinweistext ergänzt. Sonst unverändert (43 Seiten).
* `AGENTS.md` (3b), `CONTRIBUTING.md`, `PLAN.md` (eine Satzergänzung im Eintrag „Paket S“): wie oben.
* Diese Datei.

## Auffälligkeiten ohne Folgen für den Commit

1. Der Wächter misst den Bau ohne `--api-docs`; die veröffentlichten Seiten sind etwas größer. Wer eine Seite auf wenige Byte unter 60 KB drückt, kann sie so im Gate unter, in `_site` über 60 KB haben. Kein Fehler des Wächters, nur gutes Wissen beim Zerlegen (einige KB Reserve lassen).
2. Eine neue Deklaration, die einen bisher mehrdeutigen Namen eindeutig macht oder umgekehrt, kann eine Seite um einige Byte ändern; bei einer Seite genau auf ihrer Grenze (viele stehen auf dem Byte genau im Ratchet) schlägt das Gate dann an, ohne dass jemand Text ergänzt hat. Die Meldung nennt die Byte-Differenz; das Anheben um die wenigen Byte ist dann vertretbar (von Hand, im Commit begründen).
3. Mobilansicht nicht angesehen (nicht verlangt); das Stylesheet ist unverändert.
4. Meldungstext bei 61 441 Byte: „(60.0 KB) über der Grenze von 61440 Byte (60 KB)“ liest sich widersprüchlich, die Byte-Angabe daneben stimmt. Kosmetik, nicht geändert.

## Issue-Kandidaten

### PLAN.md verkleinern: erledigte Arbeitspakete aus „Ring 16“ nach `plan-archiv/` auslagern und die Seite „Plan“ zerlegen (#919)

`plan.html` hat 205 KB und wächst mit jeder Sitzung (+1 KB je Commit an `PLAN.md`); der Größenwächter führt sie seit Paket S unter `wachsend` mit Obergrenze 220 KB (`verify/seitengroesse.json`). In „Ring 16“ stehen 19 erledigte (durchgestrichene) Arbeitspakete mit zusammen 58 KB neben 16 offenen mit 23 KB. Vorschlag: erledigte Pakete in eine Archivdatei (`plan-archiv/ring-16-erledigt.md`, ca. 200 bis 400 Zeilen je Datei, einzeiliger Link unter „Erledigte Ringe (Archiv)“), danach `PLAN.md` in eine Übersicht mit Unterseiten zerlegen (Übersicht, „Nächste Sitzung“, „Review-Stand“, „Querschnitt“, offene Pakete je Ring; Muster „Fehler“). Beim Zerlegen darf nichts verloren gehen; die Obergrenze danach auf den neuen Stand senken oder `plan` aus `wachsend` nehmen. Gehört zu #919.

### Prüfungsseiten `pruefungen/mietvertragscheck.html` (859 KB) und `pruefungen/arbeitsvertragscheck.html` (624 KB) verkleinern

Beide Seiten betten den vollen Bericht der Prüfer ein und liegen weit über der 60-KB-Grenze (Ausnahmeliste, harter Ratchet). Vorschlag: den Bericht je Beispiel auf eine Unterseite legen oder ausklappen/abkürzen, die Übersicht mit Kartenliste; Schnappschüsse (`verify/snapshots/pruefungen/`) bleiben als Prüfung der Ausgabe. Ebenso `karte.html` (1,7 MB, eingebettete Deklarationsdaten): Daten als eigene Datei nachladen statt einbetten. Kein Auftrag bisher in #917 bis #919.

### Seitenzerlegung für Fälle und Fragen: Reihenfolge der 26 Fall- und 3 Fragenseiten über 60 KB

Ein Fremd-PR, der in eine dieser Seiten (etwa `fragen/versammlungen-und-vereine`, 927 Byte über der Grenze) ergänzt, macht `lean.yml` rot. Vorschlag: nach Größe sortiert die knappsten Seiten (`faelle/drohnen` 62 371, `fragen/versammlungen-und-vereine` 62 367, `faelle/sonnenbrot` 61 732 Byte) zuerst zerlegen oder um wenige hundert Byte kürzen, damit sie aus der Liste fallen; `verify/check_seitengroesse.sh --aktualisieren` zeigt den Fortschritt. Gehört zu #919.

## CORRECTIONS.md-Kandidat

Keiner. Es ändert sich kein Rechtsergebnis, kein Lean-Code, keine Aussage über das Recht: Die Seite „Grundrechte“ zeigt dieselben 104 Einträge und 3 Hinweise mit demselben Text (Vergleich in Abschnitt 1), und der Größenwächter betrifft nur den Bau der Webseite. Zu erwähnen ist eine **URL-Änderung**, keine Korrektur: Die Katalog-Tabellen der Seite „Grundrechte“ stehen unter `grundrechte/<id>.html`; die alten Anker `grundrechte.html#gr-…` und `grundrechte.html#<katalog>` gibt es nicht mehr (kein Verweis im Repo betroffen).

## Gate (alles selbst gelaufen, nach allen Änderungen dieses Reviews, im echten Baum, `source ~/scratch/lean/env.sh`, `BEGRENZT_MAX=5G`, Ausgangscode je Schritt ausgegeben, nicht über `| tail`)

* `tools/begrenzt.sh lake build AustrianLawLean --wfail`: Ausgang 0 (2 927 Jobs).
* `verify/check_sources.sh`: Ausgang 0 (`OK: Quellen`; Kernlogik 1 467 von 1 467, 0 harte Verstöße, 1 Warnung in `KMG/Prospektverfahren`, alt).
* `tools/begrenzt.sh lake env lean verify/Axioms.lean`: Ausgang 0 (202 090 Deklarationen, nur `propext`, `Classical.choice`, `Quot.sound`).
* `python3 verify/test_ris.py`: Ausgang 0 (19 Tests).
* `verify/check_snapshots.sh`: Ausgang 0 (alle Prüfungsseiten stimmen).
* `verify/check_links.sh`: Ausgang 0 (181 471 Einträge im Index).
* `python3 verify/kernlogik.py`: Ausgang 0.
* `python3 tools/grundrechte_karte.py --pruefen`: Ausgang 0 (`OK: 0 Fehler`).
* `verify/check_seitengroesse.sh`: Ausgang 0 (1 202 Seiten, 43 Seiten in der Ausnahmeliste und 1 unter `wachsend`; `plan.html` 205 116 Byte, Obergrenze 225 280, Reserve 20 164 Byte).
* Beide Workflow-Dateien laden mit `yaml.safe_load`. Eigene Worktrees im Scratchpad sind entfernt (`git worktree list`: nur der Hauptbaum), `PLAN.md` nach dem Test N9 wiederhergestellt, keine eigenen Prozesse übrig.
