# Review-Fixes PR #1128: `formularText` des Umlaufbeschlusses aus dem Lean-Wert (Teil von #903)

Inoffiziell, keine Rechtsauskunft. Fixes durch Claude (Sonnet 5.5) am 16. 12. 2026 im Worktree `austrian-law-lean-pr1128`
(Branch `pr1128`), nichts gepusht.

**Zu den Befundnummern:** Im Auftrag standen die Befunde 1 bis 5 (Klasse 1: Datum, Abweichung Text/Wert; Klasse 2: Gate, AGENTS.md;
PR-Text). Die Befunde 6 bis 10 des Reviews sind unten unter „Nachtrag (koordinierende Sitzung)“ zugeordnet; unter „Weitere Funde“
stehen die Punkte, die beim Erledigen aufgefallen sind (A bis E).

## Befunde und Erledigung

1. **Klasse 1, Datum im Snapshot.** `tagText` schrieb „10. 2. 2027“ statt „10. Februar 2027“. Neu: `tagTextLang` (Monatsnamen, österreichisch
   „Jänner“; ungültige Monatsnummer bleibt eine Zahl) nur für `formularText`; `tagText` bleibt, weil die Berichte unverändert
   „10. 2. 2027“ schreiben (der Snapshot der Berichte ändert sich nicht). Der Text des ersten Blocks hat wieder
   „10. Februar 2027“ und „11. März 2027“.
2. **Klasse 1, Abweichungen vom geprüften Wert.**
   * (a) Vertretungen: `Vertretung.art` (neu) teilt jede Vertretung wie `Vertretung.wirksam` ein, mit derselben Funktion
     `vertretungWirksam` für „Vollmacht allein genügt“: Vollmacht (höchstens 36 Monate), Vorsorgevollmacht/Erwachsenenvertretung,
     zu alte Vollmacht mit/ohne Genehmigung, ohne Vollmacht mit/ohne Genehmigung. Satz `Vertretung.art_wirksam` (bewiesen,
     alle Wertkombinationen): Die Art ist genau dann wirksam, wenn `Vertretung.wirksam`; Satz `Vertretung.art_mem_alle`: Keine Vertretung fällt
     aus dem Text. Der Text sagt also nicht mehr „mit schriftlicher Vollmacht“, wo `wirksam` falsch ist.
   * (b) Mehrere Vertretungen: ein Satz je vorkommender Art mit Anzahl („Eine Stimme wurde …“, „2 Stimmen wurden durch Vertreterinnen …“).
   * (c) „die übrigen nicht geantwortet“ nur, wenn `ja + nein < gesamt`.
   * (d) Je Feld ein Satz: `informationMehrheitsregeln`, `hinweisSchweigenVerhindertNicht` (Zeile 1), `alleHabenGelegenheit`,
     `stimmrechtBeachtet` (Zeile 2), `hinweisAnschlagMassgeblich`, `tagDesAnschlagsGenannt` (Zeile 3), jeweils „enthält die
     Information/den Hinweis …“ bzw. „enthält keine Information/keinen Hinweis …“, „Allen/Nicht allen Wohnungseigentümern wurde Gelegenheit zur
     Äußerung gegeben“, „Ein Stimmrechtsausschluss in eigener Sache (§ 24 Abs 3 WEG) wurde beachtet/missachtet“. Wortlaut wie `mangelText` und
     `UmlaufEntwurf` (§ 24 WEG), keine Wertung.
   * Neue `#eval`-Varianten (siehe Snapshot unten): `musterUmlaufbeschluss`; alle Arten von Vertretungen samt alter Vollmacht; alle
     Anteile abgegeben mit allen fehlenden Hinweisen, ohne Anschlag, nicht übersandt, ohne Fristende.
3. **Klasse 2, Gate zu schwach.** `verify/pruefungen_formular_gate.py` bereinigt die Datei (Kommentare `--`, `/- … -/` verschachtelt; Strings
   werden `""`, in `s!"{…}"` bleibt der Code der Interpolation) und verlangt: `def formularText` mit ausdrücklichem Parameter und Ergebnistyp
   `String`; der Rumpf verwendet einen Parameter (gibt es einen, der nicht `String` ist, muss es einer davon sein, damit `titel` allein
   nicht genügt); eine `#eval`-Anweisung (auch über mehrere Zeilen) ruft `formularText` mit mindestens einem Argument auf, das kein String-Literal ist.
   Altfälle in `ALT_BESTAND` bleiben geduldet; ein umgestellter Altfall oder ein Eintrag ohne JSON-Seite gibt „Bestand kann gesenkt werden“
   mit **Ausgang 1**. Die Wurzel kann als Argument übergeben werden (nur lesend). 26 Tests in `verify/test_pruefungen_formular.py`, darunter
   die Umgehungen `def formularText (_x : Unit) : String := "hand"` und `def formularText := "h"` (beide Fehler), Datei fehlt, `ALT_BESTAND` ohne
   JSON, umgestellter Altfall, Kommentar/String mit Definition, nur Titel verwendet, `#eval` nur mit Literal oder im Kommentar, Ausgang von `main`.
   Bekannte Grenze: Wer den Parameter nur zum Schein verwendet (`let e := …`), wird nicht erkannt; das Gate prüft die Form, nicht die Sätze
   (das tun Gegenbeispiele und Schnappschuss). Steht so in der Kopfzeile des Skripts.
4. **Klasse 2, AGENTS.md.** Abschnitt 3a: „von Hand abgeglichen“ ersetzt durch die Regel (Text aus dem Wert, Funktion `formularText`, Satz je Feld, Anzahl,
   gleiche Funktion für Unterscheidungen, Altfälle nur in `ALT_BESTAND`, nur schrumpfend, blockiert das Gate gewollte Arbeit: Harald vorlegen, nicht
   umgehen; Zweige hinter `-- NUR SCHNAPPSCHUSS`). Beide Befehle stehen in der Liste der lokalen Gates; beide laufen in `verify/check_sources.sh`
   (Punkt 16, Kommentar angepasst; „OK: Quellen“ lokal bestätigt).
5. **PR-Text:** nicht von mir (liegt beim Auftraggeber).

## Weitere Funde beim Erledigen

* **A (Hinweis zum Auftrag):** Der Auftrag nannte `verify/kernlogik.py` als Muster für Ausgang 1 bei „Bestand kann gesenkt werden“. Dort ist
  der Ausgang aber 0 (nur Fehler geben 1). Ich habe wie beauftragt Ausgang 1 gewählt: Sonst könnte ein umgestellter Altfall unbemerkt zu einem
  handgeschriebenen String zurückfallen. Soll es wie bei `kernlogik.py` Ausgang 0 sein, ist es eine Zeile in `main`.
* **B (Webseite):** Die neuen `#eval`-Varianten stünden sonst auf der Webseite (alles vor dem ersten `PRÜFBERICHT:` ist dort das Formular, alles danach
  gehört zum letzten Bericht, und die `#eval`-Quelltexte würden mitgedruckt). `site/build.py` schneidet deshalb die Ausgabe ab der ersten Zeile
  `ZUSATZ-SCHNAPPSCHUSS` ab und lässt `lean_evals` an der Zeile `-- NUR SCHNAPPSCHUSS` enden. Geprüft: Die erzeugte Markdown-Seite hat
  gegenüber dem Stand vor den Varianten nur die drei geänderten Zeilen des Formulars (1 bis 3), keine ZUSATZ-Zeile, keine neuen `#eval`.
* **C (Text der Seite):** `site/pruefungen/umlaufbeschluss.md` sagte, die Übersetzung Text → Wert sei von Hand gemacht und kein Satz halte fest,
  dass beide dasselbe sagen. Das stimmt nicht mehr; Absatz angepasst (Text entsteht aus dem Wert, Sätze `Vertretung.art_wirksam`/`art_mem_alle`).
* **D (nicht abgefangen):** Ist `ja + nein > gesamt`, sagt der Text nur die Zahlen (weder Prüfung noch Text melden das); kein Anlass in diesem PR.
* **E (Wortlaut):** Der Muster-Text spricht von „Vertreterinnen“ (so schon im alten Text, Einzahl „Vertreterin“); Mehrzahl daher „Vertreterinnen“.

## Änderung am Snapshot `verify/snapshots/pruefungen/umlaufbeschluss.txt`

Gegenüber `main` (vor dem PR) und gegenüber dem PR-Stand:

* Zeile 1 des Dokuments: **neu** zwei Sätze (Information über die Mehrheitsregeln, Hinweis zum Schweigen), für `beispielEntwurf` beide „enthält keine/keinen …“ (Befund 2d, gewollt).
* Zeile 2: **neu** Sätze zur Gelegenheit zur Äußerung und zum Stimmrechtsausschluss (2d); der Rest bis „… nicht nachträglich genehmigt.“ ist
  wörtlich gleich dem alten Text (Vertretung ohne Vollmacht, nicht genehmigt).
* Zeile 3: **neu** zwei Sätze (Hinweis auf die Maßgeblichkeit des Anschlags: keiner; Tag des Anschlags: genannt); Datum wieder „10. Februar 2027“ (Befund 1).
* Zeile 4: wie `main` („bis 11. März 2027“); gegenüber dem PR-Stand (Zahlen) wieder ausgeschrieben.
* Alle Prüfberichte unverändert („10. 2. 2027“).
* Am Ende: drei Blöcke `ZUSATZ-SCHNAPPSCHUSS` (Muster; alle Arten von Vertretungen; alle Anteile abgegeben mit allen fehlenden Hinweisen), nicht auf der Webseite.

Erzeugt mit `lean` auf der Datei (Einzelbau mit den Modulen aus dem gebauten Hauptbaum, gleiche Ausgabe wie `tools/pruefungen_ausgaben.sh`); ohne
Warnungen oder Fehler.

## Prüfung gegen PR #1127 (nur lesend)

`python3 verify/pruefungen_formular_gate.py /home/hsy/p/austrian-law-lean-pr1127`: Die vier neuen Seiten **Abgabenliste, Gesellschaftsvertrag,
OnlineShopAGB, Wohnungskaufvertrag** bestehen alle Prüfungen (`formularText (titel : String) (e : …) : String` mit Wertparameter im Rumpf, `#eval` mit
Titel-Literal und Wert). Einziger Fehler im #1127-Baum allein ist `Umlaufbeschluss.lean`: Dort gibt es #1128 noch nicht, die Datei ist parameterlos
und steht nicht in `ALT_BESTAND`. Mit #1128 zusammen (Dateien aus #1127 plus die Umlaufbeschluss-Datei aus diesem Branch in einem Probeverzeichnis): `OK`, Ausgang 0.
Nach dem Zusammenführen ändert sich an `ALT_BESTAND` nichts (vier Altfälle).

## Prüfungen (lokal, kein Gate, kein Vollbau)

* `lean AustrianLawLean/Pruefungen/Umlaufbeschluss.lean` (Einzelbau, mit den Modulen des Hauptbaums): Ausgang 0, Ausgabe gleich dem neuen Snapshot.
* `python3 verify/pruefungen_formular_gate.py`: OK (4 Altfälle); `python3 verify/test_pruefungen_formular.py`: 26 Tests OK.
* `bash verify/check_sources.sh`: `OK: Quellen`.
* Seitenbau für `umlaufbeschluss` (Funktion `pruefung_seite`, ohne Markdown-Bibliothek) gegen Snapshot: Seite wie beschrieben.

## Offen / nicht gemacht

* Kein `lake build`/`check_snapshots.sh` über alle Seiten, keine Mutationsläufe (CPU-Regel). `verify/check_snapshots.sh umlaufbeschluss` im Gate nachholen.
* Befund 10 (Satzbau „… angeschlagen … und nicht allen Eigentümern übersandt“) ist Folgearbeit.

## Nachtrag (koordinierende Sitzung, Claude Opus 5.5)
| Nr | Befund | Erledigung |
|---|---|---|
| 5 | #1127 und das Gate | erledigt: Die vier neuen Seiten bestehen das verschärfte Gate (siehe oben) |
| 6 | „Fixes #903“ zu weit | PR-Text auf „Refs #903 (Teil …)“ geändert; die vier Altseiten bleiben offen |
| 7 | Tests dünn | erledigt: 26 Tests, mit den Umgehungen, „Datei fehlt“ und `ALT_BESTAND` ohne JSON-Eintrag |
| 8 | weicher Hinweis bei umgestelltem Altfall | erledigt: Ausgang 1 („Bestand kann gesenkt werden“) |
| 9 | nur `beispielEntwurf` im Snapshot | erledigt: zusätzliche Blöcke (Muster, alle Vertretungsarten, alle Anteile abgegeben) |
| 10 | Satzbau beim Übersenden | Folgearbeit (rein sprachlich) |
