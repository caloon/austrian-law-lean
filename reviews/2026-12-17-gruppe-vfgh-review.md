# Review Gruppe „VfGH-Kundmachungen“ (Branch `gruppe-vfgh`, Commit b271db57), 17. 12. 2026

Geprüft im Worktree `/home/hsy/p/austrian-law-lean-vk` (nichts geändert, kein Gate, kein Vollbau). Methode: Schema, Sätze und Erzeuger gelesen; alle 501 RIS-Texte offline aus `.ris-cache` mit dem Erzeuger neu geparst (Auszug unter `/tmp/claude-1000/vfgh-rev/all.json`); B-VG-Fassungen und VfGG-Zitate gegen den Zwischenspeicher; die BGBl-PDFs für die Fehlerkandidaten und fünf Stichproben (Rohdateien `/tmp/claude-1000/vfgh-bgbl`). Python-Tests (97) und `gruppen_formal.py --pruefen` laufen grün, `zitate.py --offline` OK.

## Befunde

### Klasse 1 – falsches Recht
Keiner. Die Fassungsgeschichte der Fristobergrenzen stimmt (siehe Befund 9 für die Belege) und die Wortlaute der Rechtsgrundlagen sind wörtlich belegt.

### Klasse 2 – fehlende Stelle / unehrlicher Ergebnistyp

1. **„Tag der Kundmachung“ ist bei 21 von 63 Kundmachungen mit Frist falsch; `ausser_kraft_nach_kundmachung` und `reihenfolge_stimmt` sind dort leer erfüllt.**
   `VfghKundmachungen.lean:200` (`Kundmachung.tag` = Vortag des RIS-Inkrafttretens), Annahme im Kopf Zeile 44–45 und Bericht („an 175 BGBl I/II ab 2004 bestätigt“).
   Bei 21 Kundmachungen (alle BGBl 1986–1991 und LGBl 2005–2007; Liste: 10000830, 841, 848, 904, 909, 926, 927, 929, 949, 958, 986; 10001010, 011, 012, 021, 024, 029, 098; 20000333, 605, 606) führt das RIS als Inkrafttreten nicht den Folgetag der Ausgabe, sondern den **Tag, an dem die Aufhebung wirkt** (= Folgetag des Fristendes). Gegenproben am BGBl-PDF:
   * BGBl. Nr. 68/1986: ausgegeben **11. Feber 1986**, RIS-Inkrafttreten 1. 10. 1986 (Frist „mit Ablauf des 30. September 1986“) → `tag` = 30. 9. 1986, richtig wäre Feber 1986.
   * BGBl. Nr. 203/1986: ausgegeben 15. 4. 1986, RIS 1. 6. 1986.
   * BGBl. Nr. 495/1986: ausgegeben 12. 9. 1986 (204. Stück), RIS 1. 6. 1987.
   * BGBl. Nr. 591/1988: ausgegeben 11. 11. 1988, RIS 1. 12. 1988.
   * BGBl. Nr. 47/1989: ausgegeben 27. 1. 1989, RIS 1. 12. 1989.
   Ohne Frist stimmt die Annahme (BGBl. Nr. 250/1989: 31. 5. → 1. 6.; Nr. 372/1992: 30. 6. → 1. 7.; Nr. 289/1995: 28. 4. → 29. 4.; Nr. 676/1989: 29. 12. → 30. 12.). Die Annahme ist also nicht allgemein, sie bricht genau dort, wo eine Frist genannt ist, und das Merkmal ist erkennbar (`inkraft = folgetag(Fristende)`).
   Folgen: In den 65 `ja` von `ausser_kraft_nach_kundmachung` sind **21 leer** (der erste Wirkungstag ist per Konstruktion `tag + 1`) und 3 weitere (`kundmachungAm`) trivial; `erkenntnis_vor_kundmachung`/`reihenfolge_stimmt` sind für diese 21 am Ende leer; `frist_halt` kann bei ihnen nie `nein` werden (Frist ab falschem, zu spätem `tag`). Der Satz sieht dadurch stärker aus, als er ist.
   Richtig wäre: Ausgabetag aus dem PDF des Stücks (`Quelle.bgbl_alt` gibt es, Notare nutzen es) oder `tag` bei diesen als unbekannt (`offen`) führen; mindestens die Regel „RIS-Inkrafttreten gleich Folgetag des Fristendes ⇒ Tag der Kundmachung unbekannt“ und im Bericht die Zahl 21 nennen.

2. **`rechtsstand` im erzeugten `VfghKundmachungenDaten.lean` macht `gruppen_formal.py --pruefen` instabil.**
   `tools/gruppen_formal.py:2151` (`vf_rechtsstand`) schreibt alle Dateien aus `stand/` (718 Nummern, mit Doppelten wie `10000040`, `10000046` ×3) in die Datei. `verify/check_sources.sh:238–242` setzt bei Abweichung `fail=1`. Jede künftige Aufnahme eines Gesetzes in `stand/` (jedes Gesetzespaket) macht die Prüfung rot, bis jemand die Daten der VfGH-Gruppe neu erzeugt; bei parallelen Branches gibt das Konflikte in einer 5000-Zeilen-Datei. Kein anderer Gruppen-Erzeuger hängt von einem Verzeichnis außerhalb des RIS ab.
   Richtig wäre: Rechtsstand nicht in die Daten, sondern (falls der Satz bleibt, siehe 8) als Python-Hinweis in der Meldung; oder den Satz streichen.

3. **Die aufgehobene/geprüfte Norm ist nicht erfasst (Auftrag: „aufgehobene/geprüfte Norm (Gesetz oder Verordnung, Bestimmung, Fundstelle)“).**
   `VfghKundmachungen.lean:174–196`: nur `genannt : Option String` (Heuristik für ein Bundesgesetz) und `normart`. Offen gelegt („Nicht modelliert“, Kopf Z. 54), aber eine Abweichung vom Auftrag; folglich kann kein Satz prüfen, ob die aufgehobene **Stelle** im Projekt modelliert ist. Auch „welche Bestimmungen wieder in Kraft treten“ fehlt (nur ja/nein/nicht genannt). Entscheidung für den Hauptagenten, nicht für den Agenten.

4. **Eingang (`ingress`) wird bei 75 lesbaren Fällen nicht gelesen; `none` mischt „kein Eingang“ und „Muster versagt“.**
   `tools/gruppen_formal.py:2087` (`vf_ingress`). Von 86 Nicht-Kompetenz-Kundmachungen mit `ingress := none` nennen 75 im Kopf klar Art. 139 (67) oder Art. 140 (8): „Art. 139 Abs. 5 erster Satz B-VG“ (2020/21), „Art.139 Abs. 5 zweiter Satz B-VG“, „Art. 139 Abs. 5 des Bundes-Verfassungsgesetzes“, „Art. 140 Abs. 4, 5 und 6 sowie gemäß § 64 …“, „Art. 140 Abs. 4 bis 7 B-VG“, „verlautbart gemäß Art. 140 Abs. 5 B-VG:“ (NÖ, 20001087); BGBl. Nr. 591/1988, 194/1989, 207/1989 schreiben im BGBl selbst „§ 139 Abs. 5“. Ehrlich (`none`, nichts geraten), aber: `widrigkeit_passt` hat 157 `offen` statt etwa 80; 3–4 Gesetzesaufhebungen (10001032 Kleingartengesetz, 20000094 BVergG, 20001087 NÖ Tourismusgesetz) fehlen in `hebtGesetzAuf` (22 statt etwa 25) und damit in `wieder_genannt`; 20000094 hat dadurch `normart none`, `frist_halt offen`, obwohl die Frist (31. 12. 2000, 15 Monate nach dem Erkenntnis, Art. 140) `ja` wäre. Bei den 71 Kompetenzfeststellungen bedeutet dasselbe `none` „gibt es nicht“. Richtig wäre: Muster erweitern (Test mit den echten Wortlauten oben) und `none` nur für „Muster versagt“, für Kompetenz `some []`.

5. **Zwei Kundmachungen zum selben Erkenntnis bleiben als Doppel unentdeckt (GZ nicht gelesen).**
   BGBl. I Nr. 85/2004 (20003469, Text „G 198 200/01 10“ – Bindestriche fehlen im RIS) und BGBl. I Nr. 53/2005 (20004190, „G 198-200/01-10“, die berichtigte Neukundmachung): dasselbe Erkenntnis vom 21. 6. 2004, dieselbe Aufhebung (Tarifpost 7 RATG), dieselbe Frist 30. 6. 2005, dieselbe Widrigkeit. `doppelte_gz` (17, davon 2 gleicher Art) übersieht dieses Paar, weil bei 85/2004 die GZ `none` ist. Der Bericht führt es nicht als Doppel. Gleiches Risiko bei den anderen 8 ungelesenen GZ (die übrigen sind ohne Partner: 10000092/95/103, 10001011, 20000863, 20004307, 20008644, 20011490 – geprüft nach Erkenntnisdatum, kein weiteres Paar). Richtig wäre: Doppel auch über (Erkenntnisdatum, Widrigkeit, Ausspruch) melden oder die GZ-Muster um „G 198 200/01 10“/„V 535-2020-17“ ergänzen und das Paar im Bericht und im Satz nennen (`doppelte_gz` müsste dann 3 in `doppelteGleicheArt` zählen).

6. **Fassungen von B-VG-Artikeln, die der Code anwendet, stehen nicht in `stand/` und nicht alle im Kopf.**
   Der Kopf belegt acht historische Fassungen (NOR12002819, 12008238, 12012646, 12013669; 12006233, 12008237, 12012645, 12016022), aber **nicht** `NOR12002818` (Art. 139, 19. 12. 1945 – 20. 7. 1962, Frist sechs Monate) und **nicht** `NOR12012617` (Art. 140, 1. 7. 1988 – 31. 12. 1990, ein Jahr; deckt viele Instanzen); die Fassungen ab 2004 (NOR40045848, 40045849, 40094646) fehlen ebenfalls. Keine dieser Fassungen steht in `stand/B-VG-10000138.json` (weder `historisch` noch eigener Eintrag mit `ausser_kraft`), obwohl AGENTS.md 3d das für mehrfach zitierte Fassungen verlangt und `Scheidemuenzen` es für Art. 49 B-VG so gemacht hat. Inhaltlich stimmen die Zahlen (6/12/18 Monate, siehe 9).

7. **Art. 140a B-VG** (Auftrag nennt es) fehlt im Kopf; Bericht sagt nicht, dass es keine Instanz gibt (Eingänge im Bestand: nur Art. 138, 139, 140). Außerdem fehlt `20002988` (BGBlG) in `rechtsgrundlagen` von `site/gesetzesgruppen.json`, obwohl § 11 BGBlG tragende Annahme ist.

### Klasse 3 – schwacher Satz / Test

8. **`norm_im_rechtsstand` (Pruefung:168) sollte weg.** Der Name verspricht „die Norm ist im Rechtsstand“; geprüft wird nur, dass ein per Textsuche gefundenes Bundesgesetz irgendeine Datei in `stand/` hat. Das ist eine Aussage über die Abdeckung des Projekts, nicht über Recht; der Satz kann nie `nein` werden, hängt an einer Heuristik (`vf_genanntes_gesetz`, „nur ein Treffer“), ändert seinen Wert, sobald jemand ein Gesetz aufnimmt (66 → 67), und zieht Befund 2 nach sich. Ich habe die 73 Treffer durchgesehen: alle plausibel (z. B. 20003845 → AWG 2002, 10001091 → ASVG), aber 10001287 (Meldegesetz 1991) und mehrere Gesetze mit zwei Titeln bleiben `none`. Der Bericht nennt ihn „Hinweis“, der Lean-Satz und die Modultabelle nicht. Empfehlung: streichen (Feld `genannt` kann als Daten bleiben) oder, solange Befund 3 offen ist, `gesetz_hat_stand_hinweis` nennen und im Docstring „Heuristik, kein Rechtssatz“ schreiben.

9. **Fristen: Fassungsgeschichte geprüft, Satz ehrlich, aber die Hälfte `offen`.** (Beleg der Obergrenzen, alle gegen `.ris-cache`:) Gesetz Art. 140 Abs. 5: ein Jahr 19. 12. 1945 – 5. 6. 1992 (NOR12002819 „Diese Frist darf ein Jahr nicht überschreiten“, 12008238, 12012617, 12012646), 18 Monate seit 6. 6. 1992 (12013669). Verordnung Art. 139: sechs Monate bis 30. 6. 1976 (NOR12002818 Abs. 2, 12006233), sechs/zwölf 1. 7. 1976 – 29. 11. 1996 (12008237, 12012645), sechs/18 ab 30. 11. 1996 (12016022; 2004–2013: NOR40045848). `gesetzGrenze`/`verordnungGrenzen` bilden das richtig ab, jede Kundmachung nach `tag` und erstem Erkenntnis. Der Grenzfall `letzter ≤ plusMonate e s` ist richtig (≤), `nein` mit einem Tag Spielraum. Von den 63 Fristen sind 30 `offen`; nur 2 davon durch nicht gelesenen Eingang (10001032, 20000094), der Rest durch die ungeklärte Lesart (Fristbeginn, „gesetzliche Vorkehrungen“): ehrlich. Schwach: die Grenzen selbst sind nicht gebunden (Befund 19).

10. **`widrigkeit_passt` verlangt eine Konvention, die das B-VG nicht enthält.** `VfghKundmachungen.lean:347`: Art. 139 ⇒ „gesetzwidrig“. Art. 139 Abs. 1 prüft „Gesetzwidrigkeit von Verordnungen“, der VfGH nennt aber bei Satzungen und anderen Verordnungen auch „verfassungswidrig“ (BGBl. II Nr. 346/2013, 104/2017, 214/2017). Die 2 `nein` sind Fehlalarme (der Bericht räumt das selbst ein). Richtig wäre `offen` für „Art. 139 + verfassungswidrig“ und `nein` nur für „Art. 140 + gesetzwidrig“.

11. **`titel_art_stimmt` (20 `nein`) prüft das RIS-Kurztitelwort, kein Recht.** Ich habe 5 von 20 am Text geprüft (10000924, 10001533 „festgestellt, daß … gesetzwidrig war“ unter „VfGH-Aufhebung“; 20000729, 20007513 „…als gesetzwidrig aufgehoben“ unter „VfGH-Ausspruch“): wie berichtet RIS-Eigenheit, aber der Satz meldet sie als Verletzung. Sollte als eigene Rubrik („RIS-Hinweis“) stehen, nicht neben den Rechtsprüfungen.

12. **Zählsätze und leere Sätze.** `bestand_zaehlt`, `aussprueche_zaehlen`, `widrigkeiten_zaehlen`, `lesbarkeit_zaehlt`, `fristen_zaehlen`, `absender_zaehlt` sind genau die „Die Liste hat n Einträge“-Sätze, die AGENTS.md 3.2 ausschließt (als Ratsche für den Bestand brauchbar, aber ohne Rechtswert); `kundmachungstag_ist_keine_frist` (Pruefung:115) beweist nur die Definition von `istFrist`; `land_passt` (501/0/0) vergleicht zwei Felder, die aus demselben RIS-Kopf kommen (praktisch tautologisch).

13. **`gz_jahr_passt` ist teilweise zirkulär.** Das zweistellige Jahr wird im Erzeuger (`tools/gruppen_formal.py:1969`) so ergänzt, dass es nicht nach dem Erkenntnisjahr liegt; der Satz prüft dann dasselbe. Für Erkenntnisse ab 2000 mit zweistelligem Jahr nach dem Erkenntnisjahr (z. B. „/07“ im Jahr 2005) würde ein Tippfehler als 1907 gelesen und `ja` ergeben. In den echten Daten tritt das nicht auf (geprüft: kein GZ-Jahr < 1990 bei Erkenntnis ≥ 2000), es bleibt aber eine verdeckte Blindstelle.

14. **`absender_passt` wendet § 56 Abs. 4 VfGG in der Fassung 2013 auf Kundmachungen von 1931–1999 an** (25 Kompetenzfeststellungen mit „Bundeskanzler“ = `ja`). Die damalige Fassung des VfGG (1925/1953) ist nicht belegt; bei `ja` ist das nicht neutral.

19. **Die Fristobergrenzen und ihre Stichtage sind durch keinen Satz gebunden, ebenso `Kundmachung.tag`** (Mutation, Abschnitt unten): `gesetzGrenze`/`verordnungGrenzen` überleben 34 Mutanten (Stichtage ±1, Zahlen 18/(6,6)/(6,12)/(6,18) ±1), `grenzen` (Mischen der Fassungen) 3, die `nein`-Schwelle +1 Tag 1, `Kundmachung.tag := inkraft` (von Hand) überlebt. `gzNr`/`gzGruppen` (Eindeutigkeit, 64 Fächer) 9 Mutanten, `List.range 63` ließe Geschäftszahlen still verschwinden. Richtig wäre: je Stichtag ein Handmutant vor/nach dem Wechsel und Fristen genau an der Grenze; ein Satz „Fächer enthalten alle Paare“.

### Klasse 4 – Prosa / Kleinigkeiten

15. `tools/gruppen_formal.py:2080`: `r"nicht mehr anzuwenden|nicht mehr anzuwenden"` – doppelte Alternative (vermutlich war „nicht mehr anzuwenden|nicht anzuwenden“ gemeint).
16. Bericht und Kopf „Die Annahme … ist an 175 BGBl I/II ab 2004 bestätigt“ gilt nur dort; für ältere Jahrgänge ist sie für Kundmachungen mit Frist widerlegt (Befund 1). Der Bericht nennt unter „Nicht gelaufen“ „Abgleich der Texte mit den BGBl-PDFs“; das hätte Befund 1 früher gezeigt.
17. Pruefung-Kopf Z. 21: „Die Aufhebung wäre rückwirkend“ zu BGBl. Nr. 676/1989 ist belegt (siehe Fehlerkandidaten); die Kennzeichnung „zu prüfen gegen das PDF“ ist damit erledigt.
18. `rechtsstand` enthält Doppelte (`10000040` ×2, `10000046` ×3 …), wohl wegen mehrerer `stand/`-Dateien je Gesetz.

## Mutation

**Vorbemerkung: der Aufruf aus dem Auftrag ist hier nicht aussagekräftig.** `tools/mutiere.py` mutiert jede Datei für sich und übersetzt nur diese Kopie. `VfghKundmachungen.lean` (Schema) und `…Daten.lean` enthalten keine Sätze, also kann in ihnen kein Mutant „getötet“ werden (alle überleben oder sind ungültig); die Daten haben allein 22 226 Mutanten (rund zwölf Stunden). Ich habe deshalb Schema, Daten und Sätze zu **einer** Datei zusammengefügt (`/tmp/claude-1000/vfgh-rev/merged.lean`, unverändert 1:1 aus den drei Modulen, 5883 Zeilen; Zeilen 5–449 = Schema, 450–5476 = Daten, ab 5477 = Sätze), `daten` und `rechtsstand` ausgenommen (`--ohne`) und `mutiere.py` in einer Kopie (`/tmp/claude-1000/vfgh-rev/mutiere_m.py`, nur `ROOT` und `-M 4096` statt 2048, weil das Satzmodul rund 2,5 GB braucht) mit `-j 2` laufen lassen (17. 12. 2026, 15:15–17:15, 35 s je Mutant). Der Worktree wurde nicht verändert. **Der Befund gehört auch in das Werkzeug**: Für Gruppen, die Schema und Sätze auf getrennte Module verteilen (alle bisherigen), zeigt `mutiere.py` die Bindung Satz ↔ Definition nie; es braucht einen Modus „Mutant in Modul A, Sätze in Modul B bauen“.

Ergebnis: **318 Mutanten, 273 gültig, 174 getötet, 99 überlebt (54 im Schema, 45 in den Sätzen), 45 ungültig.** Sätze ohne brechenden Mutanten: 6 von 35. Definitionen ohne Killer: 4. Definitionen ohne gültigen Mutanten: 12.

**Sätze ohne brechenden Mutanten (6/35):** `bestand_zaehlt`, `aussprueche_zaehlen`, `widrigkeiten_zaehlen`, `lesbarkeit_zaehlt`, `fristen_zaehlen`, `absender_zaehlt`. Erwartet: reine Zählsätze über `daten` (ausgenommen); sie binden nur die Daten, keine Definition. Kein Mangel der Mutation, aber Beleg für Befund 12 (Rechtswert null).

**Definitionen ohne Killer (4):**
* `fruehestes` – Mutant `lt` → `le`: äquivalent (bei gleichem Datum kommt dasselbe heraus).
* `fristPlusDreiJahre`, `zustellungFrueh`, `ausserKraftFrueh` – Mutationsfunktionen der Daten; ihre Zahlen (36 → 35/37 Monate, 1900-1-1 ± 1 Tag, `.ablauf` ↔ `.ab`) ändern keinen Satz: äquivalent, die Datenmutanten sind nur grob wirksam.

**Definitionen ohne gültigen Mutanten (12):** `Wirkung.tag`, `Wirkung.letzterTag`, `Kundmachung.tag`, `grenzenBei`, `hatFrist`, `gzListe`, `verschiedene`, `zweiteKundmachung`, `erkenntnisSpaet`, `inkraftPlusEinTag`, `genanntUnbekannt`, `landEntfernt`. Das Werkzeug erzeugt für Namen mit Punkt bzw. kurze Rümpfe nur ungültige Mutanten; das ist für `Kundmachung.tag` und `Wirkung.tag` gerade die tragende Stelle. Ich habe zwei Mutanten von Hand gebaut (merged.lean, gleiche Übersetzung):
* `Wirkung.tag`: `.ablauf d => Datum.folgetag d` → `d`: **getötet** (zwei Sätze brechen: `mutant_ausser_kraft` und der Datenmutantensatz). Gut.
* **`Kundmachung.tag`: `Datum.vortag v.inkraft` → `v.inkraft` (also die Annahme „Tag der Kundmachung = Vortag des RIS-Inkrafttretens“ abgeschafft): überlebt, alle 35 Sätze bleiben grün.** Keine Probe, kein Satz bindet die Annahme, die bei 21 Kundmachungen falsch ist (Befund 1). `inkraft_stimmt` prüft sie nur dort, wo `ausgabe` bekannt ist.

**Überlebende (99), eingestuft:**

*Schema (54)*
* `gesetzGrenze` Z. 241–243 (10) und `verordnungGrenzen` Z. 248–251 (24): **Lücke, kein Äquivalent.** Weder die Stichtage (19. 12. 1945, 6. 6. 1992, 1. 7. 1976, 30. 11. 1996, je ±1 Tag/Jahr, `lt` ↔ `le`) noch die Zahlen 18 (Gesetz ab 1992), (6, 6) vor 1976, (6, 12) bis 1996 und (6, 18) ab 1996 sind festgelegt (Zahl ±1 überlebt überall dort). Die Sätze prüfen nur Gesetz 12 gegen 18 an zwei Beispieltagen (1991/1992) und die Verordnung 6/18 an einem Beispiel 2010; die echten Daten haben keine Frist vor 1986 und keine an einem Stichtag. Das ist gerade die Fassungsgeschichte, die der Auftrag verlangt. Abhilfe: je ein Satz mit Kundmachung am Tag vor und am Tag des Wechsels (5. 6./6. 6. 1992; 30. 6./1. 7. 1976; 29./30. 11. 1996; 18./19. 12. 1945) und Fristen genau an der Grenze.
* `grenzen` Z. 266–267 (3): `min s s'` → `max`, `max g g'` → `min`, `none => some (s, g)` → `none`: **Lücke.** Der Fall „Erkenntnis in anderer Fassung als die Kundmachung“ (Docstring Z. 259) ist weder in den Daten noch in einem Handmutanten geprüft.
* `fristPruefung` Z. 272 (`!istFrist ⇒ ja` → `nein`): äquivalent in der Praxis, da `fristHalt` nur Fristen übergibt; der Docstring („eine Wirkung ohne eigenen Tag ist `ja`“) wird aber nicht geprüft. Z. 278 (`lt` → `le` bei der `nein`-Schwelle): **Lücke**, kein Fall genau an der Grenze „plusMonate + 1 Tag“.
* `erkenntnisVorKundmachung` Z. 306 (`some [] ⇒ offen` → `ja`), `widrigkeitPasstZumArtikel` Z. 350/351 (`ws.isEmpty ⇒ offen` → `ja`), `absenderPasst` Z. 366 (`none ⇒ offen` → `ja`): **Lücke**, die Zweige „leer/nicht gelesen“ haben keine Probe (kommt in den Daten nicht vor).
* `gzNr` Z. 406 (6) und `gzGruppen` Z. 412–413 (3): **Lücke.** Weder die Eindeutigkeit der Zahl (im Docstring behauptet: „eindeutig für Nummern unter 10000“) noch die Vollständigkeit der 64 Fächer sind bewiesen; `List.range 63` statt 64 ließe alle Geschäftszahlen im Fach 63 still verschwinden und der Satz bliebe grün (die Doppelten liegen zufällig nicht dort). Ein Satz „Summe der Fächer = Zahl der Paare“ und zwei Gegenproben (verschiedene Register, gleiche Nummer) fehlen.
* `doppelteGleicheArt` Z. 435 (`gleicheArt a b` → `gleicheArt b a`): äquivalent (symmetrisch).

*Sätze (45)*
* `basisGesetz` (16) und `basisVerordnung` (6): Felder des Musters (Nummer des Stücks, `datiert` ±1, `erkenntnis` ±1, Geschäftszahl, Frist ±1 Tag, `.ablauf` ↔ `.ab`, Absender `bundesministerium`, `absender := none`). Meist äquivalent (Mustertext), aber **Lücke:** `Frist ±1 Tag` und `Erkenntnis ±1 Tag` heißt, die Gegenprobe `basis_besteht` bindet nicht die Ränder (Frist genau 18 bzw. 6 Monate), das ist dieselbe Lücke wie bei den Grenzen oben.
* `fristPlusDreiJahre`, `zustellungFrueh`, `ausserKraftFrueh`, `gzJahrSpaet`, `absenderMinister` (zusammen 23): Mutationen der Mutationsfunktionen; äquivalent (siehe „ohne Killer“).

**Fazit Mutation:** Die Prüffunktionen für Reihenfolge, Absender, Wiederinkrafttreten, Art und Eingang, Land und die Doppel sind gut gebunden (nur Zweige ohne Daten überleben); **die Fristobergrenzen und ihre Stichtage sowie `Kundmachung.tag` sind nicht gebunden**, also genau die Teile, die laut Auftrag am sorgfältigsten zu prüfen waren. Empfohlen: die Grenztests ergänzen und, wenn Befund 1 behoben ist, einen Satz, der die Annahme zu `Kundmachung.tag` an echten Ausgabetagen (PDF) bindet.

## Fehlerkandidaten

Alle drei am authentischen BGBl-PDF des RIS (`/tmp/claude-1000/vfgh-bgbl`) geprüft. Der Erzeuger liest den Text richtig; die Daten stimmen mit dem BGBl überein.

**BGBl. Nr. 676/1989** (`1989_676_0.pdf`, 274. Stück, „Ausgegeben am 29. Dezember 1989“, S. 4343):
> „676. Kundmachung des Bundesministers für wirtschaftliche Angelegenheiten vom 14. Dezember 1989 über die Aufhebung des § 2 Abs. 2 der Tiroler Ladenschlußverordnung durch den Verfassungsgerichtshof. Gemäß Art. 139 B-VG und gemäß §§ 60 Abs. 2 und 61 des Verfassungsgerichtshofgesetzes 1953, BGBl. Nr. 85, in der Fassung des Bundesgesetzes BGBl. Nr. 311/1976 wird kundgemacht: 1. Der Verfassungsgerichtshof hat mit Erkenntnis vom 14. März 1988, V 36/86-13, V 22/87-8, V 88/87-18, V 22/88-6, in der Fassung der Berichtigung vom 27. April 1988, … den § 2 Abs. 2 der Verordnung des Landeshauptmannes von Tirol vom 15. Juni 1965 über die Regelung des Ladenschlusses an Werktagen (Tiroler Ladenschlußverordnung 1965), LGBl. Nr. 19/1965, als gesetzwidrig aufgehoben. 2. Die Aufhebung tritt mit Ablauf des 30. November 1988 in Kraft.“

Das ist **ein echter Fehler im BGBl (verspätete Kundmachung), kein RIS- und kein Lesefehler**: Wortlaut, Datum (14. 3. 1988) und Frist stimmen mit dem RIS überein; die Kundmachung ist 21 Monate nach dem Erkenntnis ausgegeben und nennt ein Fristende, das 13 Monate zuvor lag. Dass das Datum ein Tippfehler für 1989 ist, ist unwahrscheinlich (30. 11. 1989 läge 20 Monate nach dem Erkenntnis, über der Obergrenze von einem Jahr für Verordnungen mit gesetzlichen Vorkehrungen); die gleichzeitige Wiener Verordnung (BGBl. Nr. 555/1988, Erkenntnis 14. 6. 1988) hat dieselbe Frist 30. 11. 1988. Es ist kein Textfehler einer Norm im Sinn von `site/fehler/` (Mangel der Kundmachung, nicht des Gesetzestexts); wenn aufgenommen, dann als Kundmachungsmangel, mit Hinweis auf Art. 139 Abs. 5 B-VG („unverzüglich“).

**BGBl. II Nr. 256/2010** (`II_256.pdf`, „Ausgegeben am 13. August 2010“):
> „Der Verfassungsgerichtshof hat mit Erkenntnis vom 17. Juni 2010, V 6/10-9, der Bundesministerin für Wissenschaft und Forschung zugestellt am 15. Juli 2008, ausgesprochen, dass die Verordnung des Rektorats (der Universität Salzburg) … gesetzwidrig war.“

**BGBl. II Nr. 364/2010** (`II_364.pdf`, „Ausgegeben am 29. November 2010“):
> „Der Verfassungsgerichtshof hat mit Erkenntnis vom 23. September 2010, V 5/10, der Bundesministerin für Wissenschaft und Forschung zugestellt am 9. November 2008, ausgesprochen, dass § 2 der Verordnung des Rektorats (der Leopold-Franzens-Universität Innsbruck) … gesetzwidrig war.“

Beide: **echter Fehler im authentischen BGBl** (Jahr der Zustellung 2008 statt vermutlich 2010; Innsbruck 9. 11. 2010 liegt zwischen Erkenntnis und Ausgabe, Salzburg 15. 7. 2010 ebenso). Kein RIS- und kein Lesefehler; der Erzeuger liest, was dort steht. Eine Berichtigung habe ich nicht gefunden (RIS-Suche `Titel=Berichtigung`, `Bgblnummer=256/2010`: 0 Treffer; nicht erschöpfend). Die PDFs sind 2017 neu amtssigniert (Datum/Zeit 27. 11. 2017), der Text ist unverändert.

## Nicht geprüft

* Die 22 226 Mutanten von `VfghKundmachungenDaten.lean` (generiert; `daten` und `rechtsstand` ausgenommen) und der Aufruf von `mutiere.py` in der Form des Auftrags (aussagelos, siehe Abschnitt Mutation).
* Vollständigkeit des Bestands (501): ob das RIS weitere VfGH-Kundmachungen führt, die der Titelfilter `^(VfGH|Kompetenzfeststellung durch den VfGH)` mit Typ K/k nicht trifft, und ob Landesrecht anderer Länder fehlt (nur Burgenland und Niederösterreich im Bestand).
* Die BGBl-PDFs der übrigen rund 495 Kundmachungen (nur 12 abgeglichen: 676/1989, 256/2010, 364/2010, 68/1986, 203/1986, 495/1986, 47/1989, 591/1988, 250/1989, 372/1992, 289/1995; Kompetenzfeststellungen nicht).
* LGBl-Originale der zwei Burgenländer Kundmachungen ohne Aussage zum Wiederinkrafttreten (LGBl. Nr. 24/2009, 82/2018): der RIS-Text enthält den Satz tatsächlich nicht (gelesen), das Landesgesetzblatt selbst nicht geprüft.
* Fassungen von VfGG und BGBlG vor den zitierten (nur geltende Fassung, siehe Befund 14); Vorgänger-Fassungen des Art. 138 Abs. 2 B-VG.
* Ob die Frist des Art. 139/140 Abs. 5 vom Erkenntnis oder von der Kundmachung zählt (Literatur/VfGH-Praxis): nicht recherchiert, der Satz lässt es richtig offen.
