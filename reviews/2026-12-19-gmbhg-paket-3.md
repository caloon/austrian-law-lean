# Bericht: GmbHG Paket 3 (§§ 34 bis 60 ohne § 43), 19. 12. 2026

Branch `gmbhg-paket-3`, frisch von `origin/main` (`8645412d`, Merge von Paket 2). Sieben neue Module in `AustrianLawLean/GmbHG/`:

* `Generalversammlung34`
* `Beschlussanfechtung41`
* `Minderheitsrechte45`
* `Vertragsaenderung49`
* `Kapitalerhoehung52`
* `Kapitalherabsetzung54`
* `VereinfachteHerabsetzung59`

Das ist Paket 3 der Paketliste `reviews/gmbhg-pakete.json`. Gearbeitet wurde wie in Paket 2:

* Teil-Agenten, höchstens zwei gleichzeitig. Zusammenführung und Durchsicht durch den Hauptagenten des Pakets.
* Eigener Klon, Build-Kopie unter `~/scratch/lean/builds/austrian-law-lean-btcat/`.

§ 43 GmbHG ist aufgehoben und gehört nicht zum Paket.

## Ergebnis

26 Bestimmungen: §§ 34 bis 42, 44 bis 60. Alle Absätze und Sätze sind zugeordnet. `tools/stellen.py --streng` lief nach `integrieren.py --eintraege` über die sieben Module: 89/89 Absätze, 158/158 Sätze, 0 Fehler, 0 Warnungen.

| Modul | Paragraphen | Absätze | Sätze | Lean-Sätze (`theorem`) | Spannungen | Rechtsprechungszeilen |
|---|---|---|---|---|---|---|
| `Generalversammlung34` | §§ 34 bis 39 | 20/20 | 40/40 | 57 | 8 | 45 |
| `Beschlussanfechtung41` | §§ 40 bis 42, 44 | 15/15 | 23/23 | 27 | 8 | 33 |
| `Minderheitsrechte45` | §§ 45 bis 48 | 18/18 | 28/28 | 29 | 5 | 17 |
| `Vertragsaenderung49` | §§ 49 bis 51 | 10/10 | 14/14 | 31 | 11 | 26 |
| `Kapitalerhoehung52` | §§ 52, 53 | 8/8 | 9/9 | 27 | 1 | 12 |
| `Kapitalherabsetzung54` | §§ 54 bis 58 | 13/13 | 25/25 | 30 | 1 | 9 |
| `VereinfachteHerabsetzung59` | §§ 59, 60 | 5/5 | 19/19 | 25 | 0 | 1 |

**Nicht modelliert:** Eine Stelle ist mit `@nicht-modelliert` markiert und im Kopf begründet: `10001720/p60/abs1/satz6` in `VereinfachteHerabsetzung59`. Der Nachweis gegenüber dem Notar ist ein Verfahrensschritt ohne Rechtsfolge im Modell.

Die Modellierung folgt `AGENTS.md` und Paket 2:

* Ausgänge laufen über `Ausgang` mit `folgeWenn`, `ausschlussWenn`, `notwendigeBedingung` und `kombiniere`.
* ‚nur‘, ‚bedarf‘, ‚setzt voraus‘ und ‚muß‘ sind notwendige Bedingungen.
* Unbestimmte Begriffe sind `Wertung`-Eingaben ohne Voreinstellung.
* Offene Lesarten sind Eingaben und werden beide gerechnet, zum Beispiel `Lesart6_52`, `Lesart6a_52`, `Lesart10_52` und `Bezug52`.
* Unmögliche Eingaben geben `none`.
* Fristen laufen über `Grundlagen.Fristende`.

**Strukturfelder:** In den neuen Modulen gibt es keine Feld-Voreinstellungen, weder `Option … := none` noch `Bool := …`. Die Zählung in `verify/check_sources.sh` ist unverändert und gleich dem Bestand: 1457 Bool-Voreinstellungen, 185 Option-none-Felder. Die eine Warnung des Skripts betrifft `KMG/Prospektverfahren` (Bestand). Bestehende Module sind nicht geändert.

## Rechtsprechung

Abgefragt wurden Justiz-Rechtssätze am 19. 12. 2026, je Paragraph die ersten zehn Treffer mit Text.

Treffer je Paragraph:

| Paragraph | 34 | 35 | 36 | 37 | 38 | 39 | 40 | 41 | 42 | 44 | 45 | 46 | 47 | 48 | 49 | 50 | 51 | 52 | 53 | 54 | 55 | 56 | 57 | 58 | 59 | 60 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Treffer | 17 | 45 | 8 | 2 | 25 | 62 | 11 | 111 | 30 | 2 | 17 | 2 | **0** | 6 | 13 | 33 | 8 | 41 | 2 | 10 | 1 | 1 | 1 | **0** | **0** | 1 |

Zu § 41 Abs 4 gab es zusätzlich eine gezielte Abfrage mit 7 Treffern, alle gelesen.

* Wo es mehr als zehn Treffer gibt, steht im Modulkopf, dass die gelesenen nur ein Ausschnitt sind.
* 0 Treffer heißt nur, dass im RIS unter der Norm nichts verzeichnet ist.
* Jede Rechtsprechungszeile hat eine Einordnung.
* Wörtliche Zitate stehen nur in »…« (Rechtssätze) oder „…“ (Gesetzestext). Eigene Wörter stehen in ‚…‘.

`tools/hinweise.py` über alle sieben Module: 0 Fehler, 238 Rechtssatz-Zitate geprüft. Es gibt einen Hinweis, in `Vertragsaenderung49`: `[umkehrschluss]` zu `abs4_nicht_einstimmig50`. Der Hinweis ist falsch-positiv. Das `false` dort ist das Ergebnis von `Gesellschafter.angenommen .einstimmig 4 1`, also ein Vergleich mit dem älteren Modul und kein Umkehrschluss aus dem Gesetz. Der Satz bleibt so.

VwGH und VfGH sind nicht abgefragt. Materialien sind nicht gelesen.

## Spannungen

34 Spannungen. Jede hat `Art`, Wortlaut, Rechtsprechung, Modell und einen unterscheidenden Satz oder eine Eingabe.

* **`Generalversammlung34` (8):**
  * Formlose Zustimmung aller genügt.
  * Der alleinige Gesellschafter beschließt durch Entschließung.
  * Allzuständigkeit der Versammlung.
  * Einberufung durch einen von mehreren Geschäftsführern.
  * Beim Verlust der Hälfte ist zu beschließen, nicht nur einzuberufen.
  * Einberufungs- und Ankündigungsmängel machen nur anfechtbar.
  * Die formlose Vollversammlung verlangt die Anwesenheit aller und keinen Widerspruch.
  * Die Stimme eines Ausgeschlossenen zählt, der Beschluss ist anfechtbar.
* **`Beschlussanfechtung41` (8):**
  * Ein nicht eingeschriebener Brief setzt die Frist in Lauf.
  * Widerspruch erst nach der Beschlussfassung und vor dem Schluss.
  * Scheinbeschluss: Feststellungsklage ohne Frist.
  * Ein Formverstoß ohne Kausalität ist kein Grund.
  * Schiedsgericht trotz ‚ausschließlich‘.
  * Das Urteil wirkt zurück.
  * Bindung des Nebenintervenienten und des Feststellungsurteils.
  * Klage vor dem Fristbeginn.
* **`Minderheitsrechte45` (5):**
  * Ein Prüfungsbeschluss ohne Bestellung und eine Scheinrevision gelten als Ablehnung.
  * Geschäftsführungsvorgänge, aber keine allgemeine Kontrolle.
  * Rechtsmittel nur für Gesellschaft und Antragsteller.
  * Der vereinbarte Prüfer hat die Rechte des Revisors.
  * Entlastung nach der Anmeldung hilft nicht.
* **`Vertragsaenderung49` (11):**
  * Der Notariatsakt aller Gesellschafter ersetzt die Beurkundung, der nur der Mehrheit nicht.
  * Ein Aufgriffsrecht verlangt den Notariatsakt; die Beurkundung reicht nicht.
  * Der Ergebnisabführungsvertrag wirkt ohne Eintragung.
  * Jahresabschluss für ein Rumpfgeschäftsjahr trotz Eintragung nach dem Stichtag.
  * Die Nachschusspflicht verlangt einen einstimmigen Beschluss.
  * Die Schiedsklausel verlangt die Zustimmung aller Gesellschafter.
  * Die rückwirkende Änderung der Übertragbarkeit verlangt die Zustimmung aller Betroffenen.
  * Der Beschluss ohne Zustimmung des Betroffenen ist anfechtbar, nicht schwebend unwirksam.
  * Die Anmeldung ohne die Unterschrift aller Geschäftsführer genügt nicht.
  * Im Konkurs meldet nur der Masseverwalter die Firmenänderung an.
  * Bei völliger Neufassung braucht es keine eigene Urkunde über den Wortlaut.
* **`Kapitalerhoehung52` (1):** Formmängel der Übernahmserklärung heilen durch die Eintragung.
* **`Kapitalherabsetzung54` (1):** Auch die Stundung ist eine vertragliche Minderung des Haftkapitals.
* **`VereinfachteHerabsetzung59`:** keine. Unter § 60 steht ein Rechtssatz, unter § 59 keiner.

## Zusammenführung (Hauptagent)

* **§ 48 Abs 1 mit § 38 Abs 3:** Die Rechtzeitigkeit der Anmeldung war im Anlass `Verfolgungsanlass48.nichtZurBeschlussfassungGebracht` nur eine Wertung. `anlassNachAnmeldung48` rechnet sie jetzt aus dem Ausgangstag und dem Tag der Anmeldung. Dafür nimmt es die Frist des § 38 Abs 3 aus `Generalversammlung34.ergaenzungsfrist38`; `Minderheitsrechte45` importiert dafür `Generalversammlung34`.
  * Dass diese Frist auch für die Anmeldung nach § 48 gilt, ist die Lesart des Verweises. Sie steht im Kopf.
  * `anmeldung48_feiertag` rechnet drei Fälle. Ende am Feiertag 8. 12. 2026: Es rückt auf den 9. 12. (rechtzeitig), am 10. 12. nicht mehr. Ende Samstag, 5. 12.: Die Anmeldung am Montag, 7. 12., ist `offen`. Eine Minderheit von einem Cent unter einem Zehntel ist nicht befugt.
* **Minderheit des § 37 und des § 48:** `minderheit48_wie_37` gilt für alle Eingaben ohne Vertragsbestimmung. Wer die Minderheit des § 37 Abs 1 erreicht, erreicht auch die des § 48 Abs 1. Unter dem Nennbetrag von 700 000 Euro rechnen beide gleich. Der Nennbetrag (§ 48 verweist auf § 45 Abs 1) ist der einzige Unterschied.
* **Querverbindungen der Teil-Agenten:**
  * `Kapitalerhoehung52` nimmt `Vertragsaenderung49.beschlossen49` und für ‚fristgemäß angekündigt‘ die Frist des § 38 Abs 4 (`Generalversammlung34.spaetesteAnkuendigung38`).
  * `Minderheitsrechte45` nimmt `Beschlussanfechtung41` (Sicht, Sicherheitsleistung, Haftung), `Aufsichtsrat30a` und `Aufsichtsrat30k`.
  * `VereinfachteHerabsetzung59` nimmt `Kapitalherabsetzung54.eintragungsfristEnde54` für § 188 Abs 3 AktG und § 60 Abs 2. Die Mindesteinzahlung des § 60 Abs 1 Satz 2 rechnet es wie `Kapitalerhoehung52` über `Anmeldung9`.
* **Namenskollisionen** zwischen Teil-Agenten sind vor dem Zusammenbau umbenannt: `Pruefgegenstand45`, `Verfolgungsanlass48`, `Herabsetzungsweg54`.
* **Fristen:** Wo der Text oder die Rechtsprechung keinen Rahmen festlegt, rechnen die Module zwischen zwei Rahmen und geben dazwischen `offen`. Bei Klagefristen sind das § 903 ABGB und Art 5 EuFrÜb; bei Fristen des Gerichts (§ 54 Abs 4, § 60 Abs 2) keine Verschiebung und Art 5 EuFrÜb. Eine Klage vor dem Beginn gibt `none` (§ 41, § 48), am Tag des Beginns ist sie rechtzeitig. Die Feiertagsbeispiele rechnen mit `kalender2026` (8. 12. 2026). Begründet ist das in den Köpfen. Die Linie ist durchgesehen, aber nicht in einem gemeinsamen Satz bewiesen.

## Befunde: Abgleich mit älteren Modulen

* **`GmbHG.Gesellschafter`:**
  * Schriftliche Abstimmung und Weg rechnen gleich: `schriftlich34_wie_gesellschafter`, `weg34_wie_gesellschafter`.
  * Stimmen ab der Mindeststammeinlage und Stimmrecht rechnen gleich: `stimmen39_wie_gesellschafter`, `stimmrecht39_wie_gesellschafter`.
  * Mehrheit und Anfechtbarkeit rechnen gleich: `mehrheit41_wie_gesellschafter`, `mehrheit50_wie_gesellschafter`.
  * Abweichung: Die Frist des § 35 Abs 1 Z 1 zählt `Gesellschafter` in ganzen Monaten (`frist35_abweichung_gesellschafter`).
  * Abweichung: Unter zehn Euro gibt es dort null Stimmen (`stimmen39_abweichung`).
  * Abweichung: Der Kommentar dort nennt für § 50 Abs 4 die Einstimmigkeit, nach dem Wortlaut genügen drei Viertel mit der Zustimmung aller Betroffenen (`abs4_nicht_einstimmig50`). `Gesellschafter` ist nicht geändert.
* **`IO.InsolvenzGmbH`:** § 36 Abs 2 rechnet wie `einberufungOhneVerzug`, wenn eine Beschlussfassung außerhalb der Versammlung nicht zulässig ist (`ohneVerzug36_wie_io`). Sonst gibt es hier `offen` (`ohneVerzug36_abweichung_io`).
* **`FlexKapGG.Anteile`:**
  * Die schriftliche Abstimmung ohne Einverständnis aller (`weg34_wie_flex`) ist ein Unterschied der Gesetze, kein Fehler.
  * § 9 Abs 5 FlexKapGG verlangt wie § 50 Abs 4 die Zustimmung aller Betroffenen; `FlexKapGG.Anteile` rechnet aber nur, ob sie nötig ist, darum kein Rechenvergleich (nach dem Review, siehe unten).
  * Abweichungen bei Form und Mindesteinlage: `form52_abweichung_flex`, `kapital52_abweichung_flex`.
* **`Aufsichtsrat30a`:** Unter 700 000 Euro gleicht der zehnte Teil des § 45 der Abberufungsminderheit des § 30b (`zehntel45_wie_30b`, `nennbetrag45_abweichung_30b`).
* **`Haftung25` und `Aufsichtsrat30k`:**
  * Die Minderheitsklage nach § 48 rechnet mit `ersatzpflicht25` und `klageRechtzeitig25` (`minderheitsklage48_geschaeftsfuehrer`, `minderheitsklage48_aufsichtsrat`).
  * Die ‚nächste‘ Generalversammlung des § 47 Abs 3 rechnet `berichtRechtzeitig32`.
* **`Pflichten21`:** Die Anfechtbarkeit des Feststellungsbeschlusses (§ 22) ist als Grund nach § 41 eingesetzt (`pflichten21_mit_frist41`).
* **`Anmeldung9`:**
  * § 51 rechnet in der Sicht der Rechtsprechung wie § 9 Abs 1 (`anmeldung51_wie_9`, Abweichung `anmeldung51_abweichung_9`).
  * § 52 Abs 6 mit § 10 rechnet gleich (`einzahlung52_wie_10`).
  * Die nominelle Kapitalerhöhung ist keine Erhöhung mit Sacheinlage (`differenz52_beispiel`).
* **`ZPO.Sicherheitsleistung56`:** Die Folgen des Nichterlags (§ 42 Abs 2, § 45, § 48) rechnen über `folge60`.

## Mutationstest

`tools/mutiere.py`. Die Teilläufe liefen am 19. 12. 2026 mit `-j 1`, die Verzeichnisse liegen unter `~/scratch/mut/gmbhg/`. Die Zahlen sind die des letzten ganzen Laufs je Modul. Wo ein erster Lauf nicht gleichwertige Überlebende hatte, sind Sätze ergänzt worden; das steht in den Köpfen.

| Modul | Mutanten | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|---|
| `Generalversammlung34` | 365 | 269 | 254 | 15 | 96 |
| `Beschlussanfechtung41` | 174 | 130 | 124 | 6 | 44 |
| `Minderheitsrechte45` | 198 | 161 | 158 | 3 | 37 |
| `Vertragsaenderung49` | 112 | 78 | 73 | 5 | 34 |
| `Kapitalerhoehung52` | 128 | 99 | 96 | 3 | 29 |
| `Kapitalherabsetzung54` | 147 | 116 | 112 | 4 | 31 |
| `VereinfachteHerabsetzung59` | 141 | 114 | 110 | 4 | 27 |

* **Überlebende:** Nach den Nachläufen sind alle gleichwertig.
  * Die meisten vertauschen die Operanden der kommutativen `Wertung.und`, `Wertung.oder` oder `kombiniere`.
  * Dazu kommen Argumente, die eine Lesart nicht liest, und symmetrische Gleichheiten.
  * Bei `Generalversammlung34` waren von 15 Überlebenden 7 nicht gleichwertig. Ein Nachlauf mit ergänzten Sätzen hat sie getötet, es bleiben 8 gleichwertige.
* **Handmutanten:** Für Definitionen ohne gültigen Werkzeug-Mutanten gibt es 51 Handmutanten. 50 sind getötet, einer hat in `Minderheitsrechte45` überlebt. Die Begründung steht im Kopf des Moduls, jeweils im Abschnitt „Mutationstest“.
* **Nachlauf nach der Zusammenführung (`-j 2`, `--def anlassNachAnmeldung48`):** 1 Mutant, ungültig. Die Definition reicht nur weiter. Drei Handmutanten sind alle von `anmeldung48_feiertag` getötet:
  * Ausgangstag statt Anmeldung verglichen.
  * Frist ab der Anmeldung gerechnet.
  * Rechtzeitigkeit verneint.

## Einzelprüfungen (kein Gate)

* **Build:** `lake build --wfail` der sieben Module ist erfolgreich. Für den API-Index lief `lake build AustrianLawLean` in der eigenen Build-Kopie (5745 Jobs).
* **Zitate:** `tools/zitate.py` über die sieben Module ist OK. Die AktG-Zitate in `Kapitalherabsetzung54` und `VereinfachteHerabsetzung59` sind mit `RIS_CACHE_DIRS=~/scratch/gmbhg/ris-cache` geprüft. Zu `tools/hinweise.py` siehe oben.
* **Stand:** `tools/integrieren.py --eintraege`, dann `tools/ris.py stand --hash-nachtragen --gesetz GmbHG`. Ergebnis: 26 Bestimmungen, 21 neu, 0 Fehler.
* **`stand/AktG-10002070.json`:** Diese Datei liegt außerhalb der vereinbarten Pfade, wie schon in Paket 2. Die Module zitieren AktG-Bestimmungen als Verweisziele, und `verify/check_sources.sh` verlangt jede zitierte Dokumentnummer im Stand. Deshalb gibt es acht neue Einträge:
  * § 181 (`NOR40109302`, für `Kapitalherabsetzung54`)
  * §§ 183, 185, 186, 187, 188, 190 und 191 (`NOR40109304`, `NOR12039587`, `NOR40070156`, `NOR40119926`, `NOR40109309`, `NOR12039590`, `NOR40109312`, für `VereinfachteHerabsetzung59`)

  Angelegt sind sie mit `integrieren.stand_mergen`. Die Hashes hat `ris.py stand --hash-nachtragen --gesetz AktG` nachgetragen: 8 neu, 0 Fehler.
* **Quellen:** `verify/check_sources.sh` endet mit Exit 0. `tools/module_erzeugen.py` und `--pruefen` sind OK (2870 Module, nach dem Merge von main 2879).
* **Richtlinien:** `verify/richtlinien_gate.py` meldet 0 Fehler und 0 Warnungen.
* **Linkprüfung:** lokal mit `verify/ApiIndex.lean` und `site/build.py --check-only --api-index …`: Exit 0. Die zwei Warnungen betreffen BPGG (Bestand). Eine Warnung zu `Beschlussanfechtung41` war berechtigt: Die Spannung „Schiedsgericht trotz ‚ausschließlich‘“ hatte die `Art` ‚Widerspruch‘, die es als Schlüssel nicht gibt. Sie ist jetzt `Höchstgericht`.
* **Namen:** Die Satz- und Definitionsnamen sind projektweit eindeutig. Es gibt keine verbotenen Konstrukte (`sorry`, `axiom`, `native_decide`) und keine Zählsätze.
* **Geänderte Dateien:**
  * `AustrianLawLean/GmbHG/`: sieben neue Dateien
  * `stand/GmbHG-10001720.json`, `stand/AktG-10002070.json`
  * `AustrianLawLean.lean` und `site/module.md`, beide über `tools/module_erzeugen.py`
  * `reviews/`

  `PLAN.md`, `Grundlagen/` und bestehende Module sind nicht angefasst.

## Offen und nicht geprüft

* **Gate und Vollbau sind nicht gelaufen** (nicht verlangt). `verify/zitate_gate.py` ist nicht gelaufen; der RIS-Zwischenspeicher dieses Klons ist unvollständig (siehe Paket 2).
* **Kein Mensch hat den Inhalt geprüft. Es gab kein unabhängiges Review.** Der Hauptagent hat die Module der Teil-Agenten durchgesehen und an den Nahtstellen ergänzt, aber nicht Zeile für Zeile gegen den Text gelesen.
* **Mutationszahlen:** Die Tabelle stammt aus den Teilläufen vor der Zusammenführung. Danach lief nur der Nachlauf über `anlassNachAnmeldung48`.
* **Lesart des Verweises in § 48 Abs 1:** Dass ‚rechtzeitig (§ 38 Abs. 3)‘ die Frist für die Aufnahme in die Tagesordnung meint, ist eine Annahme. Der Anlass mit der Wertung als Eingabe bleibt daneben abrufbar.
* **Fristenlinie:** Die Linie über §§ 35, 37, 38, 41, 48, 52, 54, 59 und 60 ist nur durchgesehen, nicht durch einen modulübergreifenden Satz gesichert.
* **Rechtsprechung:** Die Fassungsgeschichte der älteren Rechtssätze ist nicht geprüft. VwGH und VfGH sind nicht abgefragt. Bei Paragraphen mit mehr als zehn Treffern ist nur ein Ausschnitt gelesen.
* **Handmutanten** liegen unter `~/scratch/gmbhg/` und `~/scratch/mut/gmbhg-p3/`, nicht im Repository.

## Vorschläge außerhalb des Pakets

* Den Kommentar in `GmbHG.Gesellschafter` zu § 50 Abs 4 (Einstimmigkeit) an den Wortlaut angleichen (`abs4_nicht_einstimmig50`).
* Wie in Paket 1 und 2 bleibt der Umzug von `Ausgang` nach `Grundlagen` außerhalb dieses Pakets.

## Review und Fix

Grundlage: Review im PR (#1180, Kommentar vom 19. 12. 2026, Bericht in `reviews/2026-12-19-gmbhg-paket-3-review.md`), Befunde 1 bis 4 der Kurzliste. Umgesetzt als Fix-Commit auf `gmbhg-paket-3`; kein Gate, kein Vollbau. Die Theorem-Zahlen der Tabelle oben sind nach dem Fix.

| Befund | Umsetzung |
|---|---|
| 1. `rfl`-Sätze über wirkungslose Parameter | Parameter gestrichen und die drei Sätze mit ihnen: `anspruch55` ohne die bescheinigte Gefährdung (RS0112750 im Docstring), `zulassung52` ohne die Person (Abs 2 nennt beide gleich), `loeschung44` ohne den Ausspruch (Abs 1 nennt Urteil und Beschluss gleich; `einreichungPflicht44` behält ihn, dort zählt er). Aufrufer gab es nur in den Beispielsätzen derselben Module. Die Köpfe nennen die gestrichenen Sätze nur noch in Textform. |
| 2. Leeres Flex-Konjunkt | `abs4_wie_flex50` heißt `abs4_ohne_alle_betroffenen50` und beweist nur noch das erste Konjunkt (für alle Zahlen). § 9 Abs 5 FlexKapGG steht im Docstring als gleiche Anforderung; einen echten Rechenvergleich lässt `FlexKapGG.Anteile` nicht zu (es rechnet nur, ob die Zustimmung nötig ist). |
| 3. Unmögliche Eingaben | `minderheit37`: ein vertraglicher Teil mit Zähler 0 gibt `none` (`minderheit37_zaehler_null`). `minderheitErreicht48`: ein Vertragsbetrag von 0 gibt `none` (`minderheit48_vertrag_null`; `hoeherer_betrag_unerheblich48` angepasst). `beschlussfassungZulaessig60` und `beschlussfassungOffen60` geben `Option Ausgang`: keine neue Stammeinlage oder mehr eingezahlt als der Betrag gibt `none` (Zeilen in `beschlussfassung60_grenze`). `zustimmungNach50`: ein Eingriff (nicht `keiner`) mit `betroffene = 0` gibt `none` (`zustimmung50_ohne_betroffene`); ein Beispiel der Schiedsklausel mit 0 Betroffenen ist auf 2 Betroffene geändert. Null Einlagen ohne Vertragsteil bleiben möglich und erreichen die Minderheit nicht (`some false`). |
| 4. `verfuegung60` | Neue Eingabe `guthabenNachSatz3`: Ohne Zahlung auf ein Bankkonto nach Satz 3 sagen Satz 3 bis 5 nichts (‚nicht geregelt‘, auch keine Pfändungssperre). Neue Zeilen in `guthaben60_beispiele`. |

Zu Punkt 5 des Berichts (Samstag `offen` zwischen `abgb903` und `art5`): unverändert, wie im Review-Kommentar festgelegt.

**Prüfungen nach dem Fix:**

* `lake build --wfail` der sieben Module: erfolgreich.
* `stellen.py --streng`: 89/89 Absätze, 158/158 Sätze, 0 Fehler. `zitate.py`: OK.
* **Mutation, `-j 2`, `--def` über die geänderten Definitionen** (`~/scratch/mut/gmbhg-p3/review`):

| Modul | Definitionen | Mutanten | gültig | getötet | überlebt | ungültig |
|---|---|---|---|---|---|---|
| `Kapitalherabsetzung54` | `anspruch55` | 6 | 6 | 6 | 0 | 0 |
| `Kapitalerhoehung52` | `zulassung52` | 2 | 2 | 2 | 0 | 0 |
| `Beschlussanfechtung41` | `loeschung44` | 4 | 4 | 4 | 0 | 0 |
| `Vertragsaenderung49` | `zustimmungNach50` | 12 | 7 | 7 | 0 | 5 |
| `Generalversammlung34` | `minderheit37` | 22 | 22 | 19 | 3 | 0 |
| `Minderheitsrechte45` | `minderheitErreicht48` | 10 | 10 | 10 | 0 | 0 |
| `VereinfachteHerabsetzung59` | `beschlussfassungZulaessig60`, `beschlussfassungOffen60`, `verfuegung60` | 27 | 20 | 20 | 0 | 7 |

  Die drei Überlebenden in `minderheit37` sind gleichwertig. Sie ändern die Bedingung ‚vertraglicher Teil geringer als ein Zehntel‘ (`10 * z < n`). Ist der Teil nicht geringer, folgt aus der zweiten Bedingung schon der gesetzliche Zehntel; die Bedingung macht nur die Lesart sichtbar. Die Abschnitte „Mutationstest“ der Köpfe nennen den Nachlauf.
* `hinweise.py`: 0 Fehler, derselbe falsch-positive Hinweis wie oben. `lake build AustrianLawLean`, `module_erzeugen.py` (`site/module.md` neu, wegen der gestrichenen Satznamen), `check_sources.sh`: Exit 0. Linkprüfung: Exit 0, zwei BPGG-Warnungen (Bestand).
* **Nicht gelaufen:** kein Gate, kein Vollbau, kein ganzer Mutationslauf nach dem Fix.


## Gate (19. Dezember 2026)

Volles Gate nach dem Fix 05e3862f (main hineingemergt): alle Spalten grün, neg übersprungen (keine Änderung am Prüfcode). Den Fix hat der Hauptagent an den Kernstellen gegen die Befunde gelesen; kein zweites Review.
