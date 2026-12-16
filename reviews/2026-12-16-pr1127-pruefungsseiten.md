# Review PR #1127: neue Prüfungsseiten Online-Shop-AGB, Wohnungskauf, Gesellschaftsvertrag, Abgabenliste (16. 12. 2026)

Der PR (Issue #901) macht vier Prüfungen zu Seiten unter „Ausprobieren“: Prüfung 3 (Online-Shop-AGB), 5 (Wohnungskaufvertrag), 6 (Gesellschaftsvertrag einer GmbH) und 12 (Abgaben-Aufstellung). Jede Seite hat ein `formularText`, Berichte und einen Schnappschuss unter `verify/snapshots/pruefungen/`. Dieser Bericht hält die Befunde des Reviews und ihre Erledigung fest. Der Review hat nur gelesen; die Korrekturen stehen in einem Folge-Commit auf dem Zweig `pr1127`.

## Befunde und Erledigung

### Klasse 2

* **2.1 Wohnungskauf: Mangelarten fehlen in den Berichten.** AGENTS.md 3a verlangt jede Mangelart in mindestens einem Bericht. Es fehlten `.kaufpreisGesetzwidrig` und `.sonstigerMangel`, und `.rechtsgrund` ist im Prüfer nicht erreichbar.
  * Zwei Entwürfe (`entwurfPreisGesetzwidrig`, `entwurfSonstigerMangel`), zwei Berichte (`#eval`), Einträge in `site/pruefungen.json` (`defs`, `berichte`) und Text auf der Seite (`bericht_6`, `bericht_7`). Der Satz `entwuerfe_stufe1_alle_gruende` beweist, dass alle vier Ungültigkeitsgründe vorkommen.
  * `.rechtsgrund`: Der Satz `rechtsgrund_im_pruefer_nie_gemeldet` beweist, dass `pruefe` den Mangel nie meldet (der Rechtsgrund der Urkunde ist der Kaufvertrag; ist er ungültig, endet die Prüfung in Stufe 1). Das steht im Dateikopf, im Kommentar zu `gbgMangelBeschreibung` und auf der Seite. Der Satz `entwuerfe_neun_gbg_maengelarten` beweist, dass die beiden Berichte mit Grundbuch-Mängeln jeden anderen der zehn Mängel zeigen. Der Seitensatz „alle Grundbuch-Mängel“ ist durch „neun der zehn“ ersetzt.
* **2.2 Tausch-Bericht zu absolut.** Der Bericht für `.kaufpreisNichtInGeld` sagte „kein Kaufvertrag“ und „UNGÜLTIG“. Jetzt:
  * Text: „Der Kaufpreis besteht nicht (nur) in barem Geld (§ 1054 Satz 2 ABGB); ob Tausch oder gemischter Vertrag (§ 1055) vorliegt, prüft das Modell nicht.“
  * Stufe-1-Zeile: „ALS KAUF NICHT GÜLTIG.“; Ergebniszeile: „ALS KAUF IM MODELL NICHT VERBÜCHERBAR; Tausch und gemischte Verträge nicht geprüft.“
  * Docstrings von `Ungueltig.kaufpreisNichtInGeld` und `gegenbeispiel_kaufpreis`, Seitentext und Überschrift des Berichts entsprechend.
* **2.3 `formularText` gab nicht alle Felder wieder.**
  * Wohnungskauf: `allgemeineGueltigkeit` ist aufgenommen.
  * Gesellschaftsvertrag: je Einlage bar, Sach, eingezahlt und `sachBewirkt`; `ausnahme6a` und `vereinfachtVoraussetzungen`. Das Stammkapital steht auf den Cent genau.
* **2.4 `site/pruefungen.json` (Gesellschaftsvertrag, `defs`):** `nurSchriftlich` und `schlechteKlauseln` stehen vor `beispielEntwurf`.

### Klasse 3

* **Satz zu `entwurfAlleKlauseln`:** `entwurf_alle_klauseln` (`pruefe entwurfAlleKlauseln = (.tauglich, [… sechs Paare …])`). Die Seite nennt ihn statt `klauseln_aendern_stufe1_nicht` (dieser bleibt im Nachwort als allgemeiner Satz).
* **„alle elf Mängel“ (Gesellschaftsvertrag):** belegt durch `entwuerfe_alle_elf_mangelarten` (über `mangelListe`, `cases m <;> decide`) und `alle_klauselarten`. Der bisherige Satz `entwuerfe_alle_mangelarten` heißt nun `entwuerfe_kapital_und_leer`, weil er die Formmängel nicht abdeckt. **Online-Shop-AGB** ebenso: `entwuerfe_alle_mangelarten` belegt „alle zehn Mangelarten“.
* **„im Modell“ in den Ergebniszeilen:** ZULÄSSIG / NICHT ZULÄSSIG, TAUGLICH / EINTRAGUNGSHINDERNIS / STUFE 1 TAUGLICH, VERBÜCHERUNGSFÄHIG / TITEL GÜLTIG, ABER NICHT VERBÜCHERBAR / KAUFVERTRAG UNGÜLTIG tragen „im Modell“. Abgabenliste: „BESTANDEN im Modell (0 Abweichungen; 2 Posten nicht prüfbar, kein Beweis der Richtigkeit)“ und „NICHT BESTANDEN im Modell (4 Befunde; …)“.
* **Doppelter Punkt „wirken..“:** Die Klauselbeschreibungen werden in `formularText` ohne den Schlusspunkt verbunden (`dropEndWhile '.'`).
* **„1 Mängel“:** `maengelText` und `klauselnText` (Singular/Plural) in Wohnungskauf, Online-Shop-AGB und Gesellschaftsvertrag; Abgabenliste „1 Befund“/„n Befunde“.
* **Geburtsdatum-Zeile bei Beglaubigung „keine“:** zeigt „–“ statt „NEIN“.
* **Verschachtelte Klammern in der Abgabenliste:** `grundText` und der Befundblock sind ohne Klammern formuliert („Das Modell nennt keinen Betrag: Eingabe fehlt, nämlich Gemeindesatz, Einheitswert oder Verbrauch.“).
* **Kaufpreis auf den Cent genau:** Wohnungskauf zeigt „300000,00 Euro“ (`centText`), der Gesellschaftsvertrag ebenso.
* **RS-Spalte mit „einschlägig:“:** RS0010950 und RS0060642 (Aufsandungserklärung) und RS0065562 (Wahlrecht, § 12 Abs 2 VGG): Die Rechtssätze tragen die Aussage nicht selbst (sie betreffen Teil des Konsensualvertrags, Abweisung bei Zweifeln und die Unabdingbarkeit des § 9 KSchG), deshalb „einschlägig: OGH …“. Gleiches in den Seitentexten.
* **§ 76 Abs 2 GmbHG, Folge:** gegen RIS geprüft (`ris.py judikatur --suchworte RS0060256`, Norm „GmbHG §76 Abs2“; der Wortlaut „nicht rechtswirksam, ja gar nicht vorhanden“ steht in `GmbHG/Gesellschafter.lean`). Der Bericht nennt jetzt: „Übertragung ohne Notariatsakt unwirksam (§ 76 Abs 2 GmbHG; RS0060256); Klausel ohne rechtliche Wirkung (§ 4 Abs 2 GmbHG)“ (`klauselFolgeText`).
* **Gutschein-Text:** gegen RIS geprüft (`ris.py "Fern- und Auswärtsgeschäfte-Gesetz" § 14`): Abs 1 Satz 2 verlangt dasselbe Zahlungsmittel; ein anderes ist nur bei ausdrücklicher Vereinbarung und ohne Kosten zulässig. Der Bericht sagt „ohne ausdrückliche Vereinbarung mit dem Verbraucher“ und „die Vereinbarung prüft das Modell nicht“.
* **Wohnungskauf, Seitensatz zum Nichtgeprüften:** WEG (Nutzwert und weitere Regeln), Treuhandabwicklung, Grunderwerbsteuer und Eintragungsgebühr, Grundverkehr.
* **Abgabenliste, zwei Sätze zur Lebenslage:** Familie aus `Faelle.Abgabenjahr` (erfunden), Verweis auf `liste_familie` und `luecken_familie`; die Seite prüft nur, ob eine Aufstellung dazu passt.
* **Überschrift der Feldlisten:** `_vorlage.md` hat den Platzhalter `{{formular_ueberschrift}}`, `site/build.py` nimmt den Wert aus dem Feld `formular_ueberschrift` des Eintrags in `site/pruefungen.json` (Standard bleibt „Das Dokument, wie die Parteien es lesen“). Online-Shop-AGB, Wohnungskauf und Gesellschaftsvertrag: „Feldübersicht des Entwurfs“; Abgabenliste: „Die Aufstellung als Liste der Posten“. Die übrigen Seiten bleiben unverändert.
* **PLAN.md (Zeile 320):** „Folgearbeit: Seiten für Rechnung 7, Gesellschaftsvertrag 6 u. a.“ ist durchgestrichen und als erledigt vermerkt. Noch ohne eigene Seite sind die Prüfungen 2, 4 und 9.

## Änderungen an den Schnappschüssen (Kurzform)

`verify/check_snapshots.sh --aktualisieren onlineshop-agb wohnungskauf gesellschaftsvertrag abgabenliste`, Unterschied angesehen:

* **wohnungskauf:** Feldübersicht mit Zeile „Allgemeine Gültigkeit …“, Kaufpreis „300000,00 Euro“, Geburtsdatum im Vermerk „–“; Ergebniszeilen mit „im Modell“; zwei neue Berichte (gesetzwidriger Preis, sonstiger Mangel); Bericht „Kaufpreis nicht in Geld“ ohne „kein Kaufvertrag“; RS in der Aufsandungs-Zeile mit „einschlägig:“.
* **gesellschaftsvertrag:** Feldübersicht mit Einlagezeilen, `ausnahme6a`, `vereinfachtVoraussetzungen`, Kapital auf den Cent und ohne „..“; Ergebniszeilen mit „im Modell“; „1 Mangel“; Folge der formlosen Abtretung.
* **onlineshop-agb:** Ergebniszeilen mit „im Modell“, „n Mängel“ nach `maengelText`, Gutschein-Text, RS-Zusatz „einschlägig:“.
* **abgabenliste:** „BESTANDEN im Modell (…; kein Beweis der Richtigkeit)“ bzw. „NICHT BESTANDEN im Modell (4 Befunde; …)“, Gründe ohne verschachtelte Klammern.

Die Berichte und Beispielwerte sind sonst unverändert.

## Eigene Prüfung

* Einzelbau der vier Module (`lake build AustrianLawLean.Pruefungen.<…>`) ohne Fehler und ohne Warnungen; `lake env lean` je Datei.
* `verify/check_snapshots.sh` für die vier Seiten: OK (nach `--aktualisieren`).
* `bash verify/check_sources.sh`: OK.
* Gate von PR #1128 (`verify/pruefungen_formular_gate.py WURZEL`, Aufruf mit dem Worktree dieses PR, nur lesend): Die vier Seiten erfüllen es (Funktion mit Wert-Parameter, im Rumpf verwendet, `#eval formularText "…" wert`). Gemeldet wird nur `Umlaufbeschluss.lean`, das PR #1128 selbst umstellt.
* `site/build.py --check-only` mit `--ausprobieren verify/snapshots/pruefungen`: keine Fehler auf den vier Seiten (unter „ausprobieren/“ und „pruefungen/“). Der Index der API stammt aus dem Einzelbau auf einer älteren Kopie des Baums und ist deshalb für andere Seiten unvollständig; deren Meldungen gehören nicht zu diesem PR.

## Was nicht geprüft ist

* **Kein volles Gate, kein Vollbau, kein `check_links`, keine Seitengröße, keine Mutationstests** (CPU-Regel; `tools/mutiere.py` für die vier Module und die neuen Sätze steht aus). Das Gate läuft in der koordinierenden Sitzung.
* Die RIS-Abfragen beschränken sich auf RS0060256 und § 14 FAGG; die übrigen Rechtssätze sind nur mit den Wortlauten in den Modulen (`GBG/Eintragung.lean`, `FAGG/Verbraucherkauf.lean`) abgeglichen.
* Ob die Berichte juristisch vollständig sind (z. B. Zustimmung zur Gutschein-Erstattung, Sachleistung beim Gesellschaftsvertrag), prüft das Modell nicht; die Seiten sagen es.
* Die Verbindung von `formularText` und Lean-Wert bleibt von Hand abgeglichen (AGENTS.md 3a); neu ist nur, dass jedes Feld vorkommt.
