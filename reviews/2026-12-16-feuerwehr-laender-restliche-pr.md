Gegenprüfung durch ein Claude-Modell (Gemini nicht verfügbar)

# Review: Landes-Feuerwehrgesetze OÖ, Stmk, NÖ, Ktn, Vbg (zweite, unabhängige Prüfung)

Geprüft: `AustrianLawLean/{OoeFwG,StmkFwG,NOeFwG,KtnFwG,VbgFwG}/Dienstpflicht.lean` und `AustrianLawLean/Fragen/FeuerwehrLaender.lean`
gegen die Textabzüge in `fleet/state/ris-web/feuerwehr-laender-restliche/` (offline, kein RIS, kein Netz). Schwerpunkt: Lean-Aussagen,
Leerheit, Prosa gegen Satz, Fundstellen, Grenzen, Lesarten. Verfassungsfragen und Vollständigkeit nicht geprüft. Es wurde nichts gebaut.

## Zusammenfassung

* Klasse 1 (Fehler im Modell, verdrehte Grenze): keine. Alle Grenzen stimmen mit dem Wortlaut überein (Oö 16 und `g + 65 < j`; Stmk 15 und `< 70`;
  NÖ 15 und `< 65`; Ktn 15 bis 60 als ausgewiesene Lesart, `55 ≤`, `j ≤ g + 65`; Vbg 18 bis 60 als ausgewiesene Lesart).
* Klasse 2 (falsche Aussage in Prosa): 1 Fund (Oö-Kopf, Definition von `geburtsjahr`).
* Klasse 3 (Überzogenes, Unschärfe): 5 Funde (Fragen mit unbedingtem „Ja“, Ktn „Reserve auf Wunsch“, Vbg-Befund Frauen, Vbg § 36 Abs 3, Ktn Abs 5).
* Klasse 4 (Stil, kleinere Unschärfe): 3 Funde.
* Leerheit: keine leeren Voraussetzungen. Sätze, die nur die Definition entfalten, sind teils ausgewiesen (`ooeReserve_iff`, `*_Fenster_iff`),
  teils nicht (Fund 8).

Fundstellen, Paragraphen-, Absatz- und Ziffernangaben, Wortlaute und Gesetzes-/LGBl.-Angaben im Kopf stimmen mit den Textabzügen überein
(Oö § 23 Abs 3 Z 3, Abs 5, § 23 Abs 4, § 30 Abs 9, § 44 Abs 1 Z 3; Stmk § 6 Abs 1 und 2, § 8 Abs 2 Z 6; NÖ § 40 Abs 3, LVwG-Punkt 3.1.6;
Ktn § 6 Abs 3 Z 7, § 8 Abs 1 Z 3, § 9 Abs 1, § 71 Abs 7 Z 1; Vbg § 15 Abs 1, § 36 Abs 3). Die genannten NOR-Nummern kommen in den Abzügen vor.
Die Rechtsprechungsangabe NÖ (LVwG AV-236/001-2017) gibt Punkt 3.1.6 richtig wieder.

## Funde

### Klasse 2

**1. `OoeFwG/Dienstpflicht.lean`, Modulkopf (Zeilen 14 bis 16), `ooeReserve`:** Der Kopf sagt, `geburtsjahr` sei „das Jahr, in dem das
65. Lebensjahr vollendet wird“, und im selben Satz, das Modell rechne mit `geburtsjahr + 65`. Das widerspricht sich: Ist `geburtsjahr` das Jahr
der Vollendung, wäre `+ 65` falsch. Der Code, die Docstrings und die Sätze (`ooe_reserve_allgemein`: `g + 65` noch nicht, `g + 66` Reserve;
Beispiel 1960 gegen 2025 und 2026) meinen das Geburtsjahr. Zu berichtigen: „`geburtsjahr` ist das Geburtsjahr; das 65. Lebensjahr wird im Jahr
`geburtsjahr + 65` vollendet.“

### Klasse 3

**2. `Fragen/FeuerwehrLaender.lean`, `frage_ooe_mit_16`, `frage_stmk_mit_15`, `frage_ktn_mit_58`, `frage_vbg_dienstpflicht_45`:** Die Frage lautet
„Darf ich …?“, „Ist das möglich?“, „Bin ich dienstpflichtig?“, die Antwort beginnt mit „Ja“. Bewiesen ist nur, dass die Altersvoraussetzung
erfüllt ist; weitere Voraussetzungen fehlen im Modell (Oö § 23 Abs 3 Z 1, 2, 4 und Zustimmung nach Abs 2; Stmk Eignung und Ausschließungsgrund;
Ktn § 8 Abs 1 Z 1, Abs 2; Vbg „nach Maßgabe des bestehenden Bedarfes“, Befreiung nach § 16). Nur `frage_ooe_mit_16` und `frage_vbg_dienstpflicht_45`
nennen den Vorbehalt in der Antwort, auch dort nach dem „Ja“. Vorschlag: Fragen auf das Alter beziehen („Erfülle ich die Altersvoraussetzung …?“)
oder „Ja, was das Alter betrifft; …“.

**3. `KtnFwG/Dienstpflicht.lean`, `ktnReserveAufWunsch`, Befund „Reserve auf Wunsch ab 55“:** § 6 Abs 3 Z 7 ist eine Aufgabe des
Ortsfeuerwehrkommandanten („über Wunsch eines aktiven Mitgliedes, das das 55. Lebensjahr vollendet hat, die Überstellung …“), kein Anspruch
des Mitglieds und kein Verbot unter 55. `false` bei 54 liest sich wie „nicht zulässig“; der Wortlaut sagt das nur im Wege des Umkehrschlusses
und regelt andere Wege der Überstellung (§ 6 Abs 3 Z 7 enthält weitere Überstellungen) nicht aus. Die Bezeichnung „auf Wunsch ab 55“ und der Titel
des Moduls versprechen mehr als der Wortlaut. Vorschlag: Docstring und Befund nennen „Zuständigkeit des Ortsfeuerwehrkommandanten; ob darunter
eine Überstellung möglich ist, regelt die Stelle nicht (Umkehrschluss)“.

**4. `VbgFwG/Dienstpflicht.lean`, Befund (Zeile 120) und `vbg_frau_nicht_verpflichtet`, `frage_vbg_frau`:** „Frauen sind nach dem Wortlaut nicht
verpflichtet, unabhängig vom Alter“ und „trifft die Pflicht nur Männer“ sind ein Umkehrschluss aus § 15 Abs 1. Das ist plausibel, aber nicht
ausgewiesen; § 30 Abs 1 zeigt Frauen im Alter von 16 bis 60 Jahren als freiwillig Gemeldete, ohne eine Pflicht auszuschließen oder zu begründen.
Der Satz `vbg_frau_nicht_verpflichtet` ist zudem nur das Ausrollen von `maennlich && …` (nicht ausgewiesen, siehe Fund 8). Außerdem steht `false`
für „keine Dienstpflicht nach § 15 Abs 1“, nicht für „nicht verpflichtet nach irgendeiner Norm“. Vorschlag: „nach § 15 Abs 1“ in Befund und Antwort,
Umkehrschluss als Lesart nennen, Satz als Definitionsentfaltung ausweisen.

**5. `VbgFwG/Dienstpflicht.lean`, Lesarten (Zeilen 98 bis 101):** Der Kopf zitiert § 36 Abs 3 („bis zum vollendeten 60. Lebensjahr“) und sagt
zugleich, er werde „in diesem Modell nicht gelesen“. Das ist unscharf: Die Stelle wurde gelesen (der Text im Kopf zeigt es) und regelt
denselben Personenkreis mit anderen Worten („vom vollendeten 18. bis zum vollendeten 60. Lebensjahr“), wobei „bis zum vollendeten 60.“ je nach
Lesart das Alter 60 aus- oder einschließt. Das gehört als Spannung zwischen zwei Stellen derselben Norm in `## Lesarten` (kurz: „§ 36 Abs 3 ist
nicht modelliert und kann die Grenze 60 anders lesen“), nicht als „nicht gelesen“.

**6. `KtnFwG/Dienstpflicht.lean`, `ktnAufnahme`, Kopf „Aufnahme 15 bis 60“:** § 8 Abs 1 Z 2 verweist für die Aufnahme auf Probe auf Abs 2 und 3 „soweit
Abs. 5 nicht anderes bestimmt“. Abs 5 ändert nur Z 1 des Abs 2 (Wohnsitz), nicht das Alter; das Modell ist insoweit richtig. Der Kopf sagt aber nur
„übrige Voraussetzungen nicht modelliert“. Nützlich wäre ein Satz, dass Abs 5 die Altersgrenze nicht berührt, damit der Leser die Grenze nicht
als „Abs 5 kann sie ändern“ missversteht. (Nur Hinweis, kein Fehler.)

### Klasse 4

**7. `KtnFwG/Dienstpflicht.lean`, `ktnAktiv`:** Die Funktion ist total über alle `jahr`, auch vor der Geburt (`ktnAktiv 2000 1990 = true`).
Gegenstück `ooeReserve` liefert dort `false`. Die Docstrings sagen nur „aktiv bis zum Ablauf des Jahres …“. Ein Hinweis „nur sinnvoll für
`jahr` ab Eintritt“ genügt.

**8. Definitionsentfaltung ohne Ausweis:** `stmk_grenze_15/70`, `noe_grenze_15/65`, `ktn_grenzen`, `ktn_reserve_grenze`, `ktn_aktiv_grenze`,
`vbg_grenzen` sind reine Grenzbeispiele (`decide` über die Definition), als „Befunde“ geführt. Das ist für Grenzsätze üblich und ausreichend
beidseitig gesichert. Nur `vbg_frau_nicht_verpflichtet` ist ein Satz, der die Definition entfaltet, ohne dass der Docstring das nennt (Stmk und NÖ
weisen ihre `_iff` aus, Oö ebenso).

**9. `FeuerwehrLaender.lean`, `frage_ktn_aktiv_ende`:** „Ich bin in Kärnten 66 Jahre alt (Geburtsjahr 1959) und bin aktives Mitglied. Bin ich
2025 noch aktiv? Nein.“ Das Alter 66 hängt vom Stichtag ab (Geburtsjahr 1959 ergibt im Jahr 2025 je nach Geburtstag 65 oder 66) und die Frage
widerspricht sich leicht („bin aktives Mitglied“, Antwort „nein“). Vorschlag: „Ich bin 1959 geboren und war bis 2024 aktives Mitglied. Bin ich
2025 noch aktiv?“

## Geprüft und in Ordnung

* Grenzen und Operatoren (`≤`, `<`) gegen Wortlaut: Oö 16 inklusive, Reserve `g + 65 < j`; Stmk Dienst `15 ≤ a`, Ende `a < 70`; NÖ `15 ≤ a`, `a < 65`;
  Ktn `15 ≤ a ≤ 60` (ausgewiesene Lesart „noch nicht überschritten“), `55 ≤ a`, `j ≤ g + 65`; Vbg `18 ≤ a ≤ 60` (ausgewiesene Lesart).
  Jede Grenze ist beidseitig durch einen Satz abgesichert.
* Keine `Bool := true/false`-Defaults, keine `Wertung`-Projektion; Tatsachen (Geschlecht, Wohnsitz) sind Pflichtparameter.
* Alle in Modultabelle und `## Befunde` genannten Satznamen existieren und beweisen die danebenstehende Aussage.
* Nicht-modelliert-Listen stimmen mit dem Text überein (Oö § 23 Abs 4, § 30 Abs 9, § 44; Stmk § 6 Abs 1; NÖ Reserve; Ktn § 9 Abs 1 Reserve, § 71 Abs 7).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (Oö Kopf `geburtsjahr`) | Kopf berichtigt: Geburtsjahr, Vollendung im Jahr `geburtsjahr + 65`. |
| 2 (Fragen mit unbedingtem „Ja“) | Fragen und Antworten auf die Altersvoraussetzung bezogen („Ja, was das Alter betrifft“). |
| 3 (Ktn Überstellung) | Docstring nennt Zuständigkeit, keinen Anspruch, Umkehrschluss. |
| 4 (Vbg Frauen) | „nach § 15 Abs 1“, Umkehrschluss genannt; Satz als Definitionsentfaltung ausgewiesen. |
| 5 (Vbg § 36 Abs 3) | Formulierung als Spannung innerhalb derselben Norm. |
| 9 (Ktn Frage Alter 66) | Frage ohne Lebensalter, nur Geburtsjahr. |
| 6, 7, 8 | Hinweise zur Kenntnis genommen, keine Änderung (6: Abs 5 berührt das Alter nicht, Modell richtig; 7: `ktnAktiv` nur ab Eintritt sinnvoll; 8: Grenzbeispiele üblich). |

## Nachtrag der Schlussprüfung (16. 12. 2026)

Beim Gegenlesen der Gesamtfassungen fielen zwei Punkte auf, die über die Funde oben hinausgehen:

* **Grenze 60 in Kärnten und Vorarlberg.** Die Köpfe nannten die Grenze „offen“, die Funktionen gaben für das Alter 60 aber
  `true` aus. Jetzt liefern `KtnFwG.Dienstpflicht.ktnAufnahme` und `VbgFwG.Dienstpflicht.vbgAlter` eine `Wertung`: 60 ist
  `.offen`, darunter (ab 15 bzw. 18) `.ja`, sonst `.nein` (`ktn_grenzen`, `ktnAufnahme_offen_gdw`, `vbg_grenzen`). Die Fragen
  fragen nur Alter abseits der Grenze (58, 45) und bleiben bei „Ja“.
* **Vorarlberg § 16 Abs 1.** § 16 Abs 1 nimmt Personen mit Gebrechen und Personen im Heeres-, öffentlichen Sicherheits-,
  Gesundheits- oder Seelsorgedienst von der Dienstpflicht nach §§ 14 und 15 aus. Die Funktion hieß „Dienstpflicht“, prüfte
  diese Befreiungen aber nicht. Sie heißt jetzt `vbgPersonenkreis` (Personenkreis des § 15 Abs 1), § 16 Abs 1 steht unter
  „Nicht modelliert“, und die Frage nennt die nicht geprüften Befreiungen. Der Satz `vbg_frau_nicht_verpflichtet` gilt jetzt
  für jedes Alter und jeden Wohnsitz, auch beim offenen Alter 60 (feststehendes fehlendes Merkmal vor offener Grenze).
