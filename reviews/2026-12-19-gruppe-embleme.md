# Gruppe „Schutz von Namen und Emblemen internationaler Organisationen“ formal erfasst: Bericht (19. 12. 2026)

Branch `gruppe-embleme` (Worktree `austrian-law-lean-emb`), lokal committet, nicht gepusht. Gruppe `embleme`: **43 Kundmachungen** im Bundesgesetzblatt II (BGBl. II Nr. 77/1998 bis Nr. 119/2012). Kein Gate, kein Vollbau, kein Push (Auftrag); die Prüfungen sind einzeln gelaufen. Issue #1143 ist nicht geändert. An das RIS und an andere Stellen wurde nichts gemeldet; es gibt keine Seite unter `site/ris-abweichungen/`.

## Was die Gruppe ist

Regel in `site/gesetzesgruppen.json`: Typ `K`, Kreis Bund, Kurztitel beginnt mit „Name, Abkürzung“. Das sind **43 Kundmachungen der Bundesministerin oder des Bundesministers für Verkehr, Innovation und Technologie** (1998: für wirtschaftliche Angelegenheiten) im Einvernehmen mit dem Ressort für auswärtige (ab 2008: europäische und internationale) Angelegenheiten. Alle stehen im Teil II des Bundesgesetzblattes.

| Art | Zahl | Anmerkung |
|---|---|---|
| Ausschluss von der Registrierung als Marke (Eingang § 4 Abs 1 Z 1 lit c Markenschutzgesetz 1970, `ausschluss`) | 42 | |
| Anwendung des Verbots (Eingang § 6 Abs 2 MSchG, `verbot`) | 1 | BGBl. II Nr. 344/2005 (Ecuadorianisches Institut für geistiges Eigentum, IEPI) |
| mit Art. 1 neben dem Kopf (70 Dokumente insgesamt) | 27 | |
| nur der Kopf (§ 0) | 16 | |
| Ausgabetag aus dem Kopf des gedruckten Stücks (`BgblPdf`) | 19 | 1998 bis 2003 |
| Ausgabetag aus „BGBl. authentisch“ (`BgblAuth`) | 24 | ab 2004 |

Dazu **47 Gegenstände** (Organisationen): BGBl. II Nr. 402/2002 nennt drei, Nr. 106/2003 und Nr. 29/2007 je zwei.

**Vollständig erfasst:** Fundstelle, Gesetzesnummer, Dokumentnummern (NOR), **Ausgabetag (= Tag der Kundmachung)** mit Beleg, Inkrafttreten laut RIS, kundmachende Stelle, Einvernehmen, Eingang (Paragraph, Absatz, Ziffer, Buchstabe), Wirkung, „zuletzt geändert durch“, Ort der Einsicht, Organisation (wörtlich), genannte Abkürzung, Güter (Name, Abkürzung, Emblem, Fahne, Flagge; Mehrzahl; ‚neues‘ Emblem), Sprachen, Langtitel, Güter im Kurztitel, Fußnote: bei allen 43.

**Nicht in irgendeinem Text** (daher nie geraten, nicht in den Daten, Eingaben des Satzes `ausgeschlossenAm`): die Mitteilung über das Internationale Büro der WIPO (Art. 6ter Abs 3 lit b PVÜ) und ihr Datum, ein Hinweis auf Art. 6ter PVÜ, die Beschreibung des Emblems, die Zugehörigkeit des Staates der Organisation zum Pariser Verband. Das Datum der WIPO-Mitteilung ist deshalb **nirgends** als Wert geführt; ein Feld dafür gäbe es nur mit `none`.

## Rechtsgrundlagen (wörtlich im Kopf von `Embleme.lean`)

* **Markenschutzgesetz 1970** (Fassungen je Tag, in den Daten): § 4 Abs 1 Z 1 lit c (3 Fassungen, NOR12041053/54, NOR40209563) und § 6 (3 Fassungen, NOR12028526, NOR12041055, NOR40024986). Der Wortlaut der lit c wird vom Erzeuger in jeder Fassung gelesen; die Voraussetzung ‚Eindruck einer Verbindung zu der betreffenden Organisation‘ steht erst seit **14. 1. 2019** im Text (`verbindungSeit`).
* **Pariser Verbandsübereinkunft** (Stockholmer Fassung) Art. 6ter (im RIS „Art. 6b“, NOR12029405), neu in `stand/PVUE-10002271.json`.
* **Bundesgesetzblatt 1996** (BGBl. Nr. 660/1996) § 2 Abs 3 und § 4 (Kundmachungen im Teil II; Beginn der Rechtsverbindlichkeit am Folgetag), **BGBlG 2004** § 4 Abs 2 und § 11 Abs 1: `kundmachung` sieben Fassungen (NOR12015589 … NOR40140121, das Ende der Kette am 30. 6. 2013), `beginn` zwei (NOR12015591, NOR40045914). Die Fassungen stehen in `stand/` (BGBlG 1996 §§ 2, 4; BGBlG 2004 § 4 mit `historisch` NOR40045907/NOR40140121, § 11; MSchG §§ 4, 6; PVÜ).
* **Änderungen des Markenschutzgesetzes** (Reihenfolge der Fundstellen mit Ausgabetag, für den Satz ‚zuletzt geändert durch‘): BGBl. Nr. 109/1993, I 111/1999, I 191/1999, I 143/2001, I 149/2004, I 131/2005, I 151/2005, I 96/2006, I 81/2007, I 126/2009.

## Aufbau

* `AustrianLawLean/Gruppen/Embleme.lean`: Schema (`Beleg`, `Gut`, `Wirkung`, `Einzel`, `Gegenstand`, `Eingang`, `Fassung`, `Aenderung`, `Rechtsgrundlagen`, `Kundmachung`, Eingabe `Zeichen`) und Prüffunktionen.
* `EmblemeDaten.lean`: die 43 Instanzen und die `rechtsgrundlagen`, **erzeugt** von `python3 tools/gruppen_formal.py --gruppe embleme` (nicht von Hand).
* `EmblemePruefung.lean`: 31 Theoreme mit `decide +kernel`, alle mit Vorsilbe `emb_`.
* `tools/gruppen_formal.py`: Abschnitt „Gruppe 12“ (Regelwerk für Güter, Organisationen, Abkürzungen, Kurztitel und Langtitel, Eingang, Änderungen des MSchG, Ketten der Fassungen). `verify/test_gruppen_formal.py`: `TestEmbleme` mit echten Textbeispielen (BGBl. II Nr. 77/1998, 153/2001, 402/2002, 344/2005, 240/2000 und ein BgblAuth-Beispiel). `--pruefen` deckt die Gruppe ab.
* `site/gesetzesgruppen.json` (`beschreibung`, `regel_text` mit dem Hinweis auf die Lücke, `rechtsgrundlagen`), `AustrianLawLean.lean`, `site/module.md` (Modultabelle; `python3 tools/module_erzeugen.py`).
* `verify/test_umfang_karte.py`: die Aussage „es gibt Gruppen, die nur Navigation sind“ ist entfallen, weil mit `embleme` keine Gruppe mehr nur Navigation ist (sonst rot).
* **Nichts der Kundmachungen in `stand/`**; neu in `stand/` sind nur die Vorschriften (PVÜ-Datei, MSchG § 6, Fassungen von BGBlG 1996 und 2004).

## Sätze (31 Theoreme)

Art: **R** Rechtssatz, **H** Hinweis (`nein` ist auffällig, kein Verstoß), **K** Konsistenz des Bestands (kein Rechtssatz), **Ratsche** Zählsatz (gekennzeichnet).

| Satz | Art | Inhalt |
|---|---|---|
| `emb_inkraft_stimmt_daten` | R | Kundmachung tritt am Folgetag des Ausgabetags in Kraft (§ 4 Abs 1 BGBlG 1996, § 11 Abs 1 BGBlG 2004): 43 `ja` |
| `emb_teil_passt_daten` | R | Kundmachung eines Bundesministers steht im Teil II (§ 2 Abs 3 BGBlG 1996, § 4 Abs 2 BGBlG 2004): 43 `ja` |
| `emb_grundlage_passt_daten` | R | Eingang nennt die Vorschrift, die die Wirkung trägt, und ihre Fassung gilt am Tag der Kundmachung: 43 `ja` |
| `emb_einsicht_verlautbart_daten` | R | Das Zeichen liegt im Markenregister zur Einsicht auf (§ 6 Abs 2 letzter Satz MSchG); Eingabe: ob das Stück eine Darstellung enthält |
| `emb_ausschluss_daten` | R | Ausschluss des Zeichens von der Registrierung ab Inkrafttreten (dreiwertig, vier **Eingaben ohne Voreinstellung**, davon `verbindung` mit der offenen Frage der Rückwirkung der Fassung von 2019) |
| `emb_zuletzt_geaendert_daten` | H | „zuletzt geändert durch“ nennt die jüngste Änderung des MSchG vor dem Tag: 42 `ja`, 1 `nein` (BGBl. II Nr. 29/2007) |
| `emb_kurztitel_passt_daten` | H | Kurztitel nennt dieselben Güter wie der Wortlaut: 41 `ja`, 2 `nein` (BGBl. II Nr. 98/1998, 196/1998) |
| `emb_langtitel_passt_daten` | H | Langtitel und Wortlaut nennen dieselben Gegenstände: 43 `ja` |
| `emb_abkuerzung_genannt_daten` | H | Wo die Abkürzung geschützt ist, steht sie im Text: 22 `ja`, 21 `nein` (nur Verweis auf das Markenregister) |
| `emb_neues_emblem_daten` | H | ‚neues‘ Emblem hat eine frühere Kundmachung in der Gruppe: 1 `nein` (BGBl. II Nr. 389/2009, EZB), 42 `offen` |
| `emb_jahrgang_beleg_daten` | K | Jahrgang = Jahr des Ausgabetags; Beleg des Ausgabetags passt zum Jahrgang |
| `emb_ausgabe_folgt_daten` | K | Ausgabetage folgen der Nummer im Jahrgang |
| `emb_fussnote_aelter_daten` | K | Fundstellen der Fußnote (BGBl. II Nr. 153/2001) sind älter als die Kundmachung |
| `emb_ressort_folgt_daten` | K | Bezeichnungen von Stelle und Einvernehmen wechseln nur in der Reihenfolge der Zeit |
| `emb_gelesen_daten` | K | alle Angaben gelesen (kein `none`, kein leerer Gegenstand) |
| `emb_bestand_zaehlt` | Ratsche | 43 Kundmachungen; 42/1 je Wirkung; 27 mit Art. 1; 19/24 je Beleg; 47 Gegenstände; Nummern ohne Doppelungen |
| `emb_felder_zaehlt` | Ratsche | die 47 Organisationen, Sprachen, 24 Abkürzungen, Zahl der Güter je Art (wörtliche Angaben, die kein anderer Satz prüft) |
| `emb_fassungen_belege` | K | Fassungsketten lückenlos, mit Wechsel an den richtigen Tagen |
| 10 Gegenproben (`emb_fassungen_`, `_inkraft_`, `_teil_`, `_grundlage_`, `_einsicht_`, `_ausschluss_`, `_zuletzt_`, `_titel_`, `_neu_`, `_konsistenz_gegenproben`) | | erfundene Kundmachung `muster` (nicht aus dem RIS): jede Prüfung liefert `ja`, `nein`, `offen` und springt an jeder Grenze einer Fassung um |
| 3 Handmutanten (`emb_handmutanten_recht`, `_hinweise`, `_bestand`) | | je eine Angabe der echten Daten verändert, der betreffende Satz fällt |

Nicht in den Sätzen: RIS-Nummern der Einzelfälle (nur Fundstellen), Kundmachungen als Rechtssätze ohne Rechtswert, Zeit-Verstöße als `nein`, die keine sind.

## Befunde

* **Inkrafttreten:** Alle 43 Kundmachungen treten laut RIS am Folgetag des Ausgabetags in Kraft; keine bestimmt ein eigenes Inkrafttreten.
* **Ausgabetag:** der RIS-Wert „Inkrafttretensdatum“ ist nicht der Tag der Kundmachung, sondern Ausgabetag + 1. Bei den 24 BgblAuth-Stücken stimmt „Ausgegeben am“ im PDF mit dem Ausgabedatum der Metadaten überein; bei den 19 älteren steht der Ausgabetag im Kopf des gedruckten Stücks.
* **BGBl. II Nr. 29/2007** (ausgegeben 7. 2. 2007): „zuletzt geändert durch“ nennt BGBl. I Nr. 151/2005, obwohl BGBl. I Nr. 96/2006 (23. 6. 2006) das MSchG inzwischen geändert hat (Hinweis `nein`, kein Verstoß: die Angabe hat keine eigene Rechtswirkung).
* **BGBl. II Nr. 344/2005 (IEPI)** ist die einzige Kundmachung mit § 6 Abs 2 (Verbot) statt § 4 Abs 1 Z 1 lit c (Ausschluss).
* **Kurztitel gegen Wortlaut:** BGBl. II Nr. 98/1998 (der Wortlaut nennt auch die Fahne und die Mehrzahl) und Nr. 196/1998 (Kurztitel beginnt mit dem Namen, Wortlaut mit dem Emblem): maßgeblich ist der Wortlaut. Außerdem, ohne Satz: Nr. 104/2003 (Kurztitel „Kommission über das umfassende Verbot …“, Wortlaut „Vorbereitende Kommission für die Organisation des Vertrages über das umfassende Verbot von Nuklearversuchen“), Nr. 333/2008 („Amt“ im Kurztitel, „Amtes“ im Wortlaut).
* **Abkürzung:** 21 von 43 Kundmachungen nennen die geschützte Abkürzung nicht im Text; welche Abkürzung geschützt ist, geht daraus nicht hervor.
* **BGBl. II Nr. 389/2009 (EZB):** spricht vom ‚neuen‘ Emblem; eine frühere Kundmachung der EZB ist nicht in der Gruppe (siehe unten, Doppel).
* **Offene Rechtsfrage:** Wirkt die seit 14. 1. 2019 verlangte Eignung zur Verbindung („beim Publikum den Eindruck einer Verbindung zu der betreffenden Organisation“) auf Kundmachungen vor 2019 zurück? Eingabe `verbindung` ohne Voreinstellung; Sätze nennen die Frage nur, entscheiden sie nicht.

## Lücken, Dubletten, Auffälliges

**Suchregel unvollständig.** Die Gruppenregel (Kurztitel beginnt mit „Name, Abkürzung“) fängt nur diese 43 Kundmachungen. Gleiches regeln im BGBl. II viele weitere Kundmachungen, die wir **nicht** in die Gruppe nehmen und hier nur benennen (nicht gefüllt, nicht geraten):

* Titelsuche (RIS Bundesrecht, `BgblAuth`, `BgblPdf`, `BgblAlt`, Titel „Emblem“, „Embleme“, „Abkürzung“): 188 Dokumente. Darunter **121 Kundmachungen im Teil II** (BGBl. II 1997 bis 2013): 42 sind die Gruppe (eine der 43 enthält keinen der Suchbegriffe), **79 liegen außerhalb**. Von diesen 79 stehen **76 im konsolidierten Bundesrecht unter anderen Kurztiteln** („Emblem – …“, „Name und Emblem …“, „Wappen …“), **3 nur im BGBl.** (BGBl. II Nr. 94/1998, 337/2005, 32/2007; Kundmachungen, die nicht im konsolidierten Bestand stehen und daher nicht in `stand/` und nicht in der Gruppenregel sind).
* Im konsolidierten Bestand (Typ K oder V, Bund) tragen **166 weitere Einträge** Emblem, Wappen, Flagge, Siegel oder Bezeichnung im Titel, ohne mit „Name, Abkürzung“ zu beginnen: 110 mit Fundstelle im BGBl. II (ab 1997; rund 10 davon ohne Bezug, etwa Bezeichnungen von Fachhochschulen, Bergbaugebieten, Reisedokumenten), 55 im BGBl. vor 1997, 1 unklar. 34 davon findet die Titelsuche in der Kundmachung nicht.
* Die Titelsuche wurde nicht auf Vollständigkeit (Bundesgesetzblatt vor 1997, Verordnungen, ältere Kundmachungen) geprüft. **Kundmachungen nur im authentischen BGBl.** (ab 2004), die nicht im konsolidierten Bestand stehen, sind mindestens die drei genannten.
* Die Gruppe führt daher den **Bestand des konsolidierten Rechts mit diesem Kurztitel**, nicht alle Kundmachungen zum Schutz von Namen und Emblemen. `regel_text` in `site/gesetzesgruppen.json` nennt das.

**Doppel über die Gruppengrenze** (dieselbe Organisation, verschiedene Kundmachungen, nicht in der Gruppe): OECD (BGBl. II Nr. 402/2002 in der Gruppe, 64/2009 und 12/2013 außerhalb); Europäische Zentralbank (389/2009 in der Gruppe, 118/2012 außerhalb); Europäische Fischereiaufsichtsagentur (393/2009, 388/2013); Europäische Arzneimittel-Agentur (18/2008, 49/2011); Europäische Stiftung für Berufsbildung (399/2002, 153/2004) und weitere. In der Gruppe selbst keine Doppelung (47 verschiedene Gegenstände, kein Name zweimal).

**Kurztitel und Wortlaut weichen ab** (Hinweis, kein Verstoß): siehe oben; dazu Schreibweisen im Kurztitel von BGBl. II Nr. 341/2005 (‚,,…‘‘-Anführung) und Nr. 391/2009 (‚…‘ statt „…“), rein äußerlich.

## RIS-Kandidaten (nicht gemeldet, nicht auf der Seite)

Der Wortlaut des RIS wurde für alle 43 gegen das gedruckte Stück verglichen (19 mal der Kopf des BgblPdf, 24 mal die PDF-Datei des BgblAuth): **41 stimmen Wort für Wort überein**; **zwei rein äußerliche Abweichungen:**

1. **BGBl. II Nr. 153/2001:** Fußnotenzeichen „1 )“ im RIS, „1)“ im Stück (dazu der Fußnotentext).
2. **BGBl. II Nr. 402/2002:** „Energie - Agentur“ (Bindestrich) im RIS, „Energie – Agentur“ (Halbgeviertstrich) im Stück.

Keine Rechtswirkung, **keine Seite** unter `site/ris-abweichungen/`, **nichts gemeldet**. Die Kurztitel-Schreibweisen (BGBl. II Nr. 341/2005, 391/2009) sind nicht am Stück gegengelesen (der Kurztitel steht nicht im gedruckten Text).

## Prüfungen

* `lake build AustrianLawLean.Gruppen.Embleme`, `…EmblemeDaten`, `…EmblemePruefung`: alle OK, rund 1 s, 1 s und 4 s (zusammen unter 10 s), kein `native_decide`, kein `sorry`, kein Axiom.
* `python3 tools/zitate.py` (beide Lean-Dateien), `python3 tools/hinweise.py` (drei Dateien: 0 Fehler, 0 Hinweise), `python3 tools/gruppen_formal.py --pruefen --gruppe embleme` (stimmt überein), `python3 tools/gruppen_erfasst.py` (43 Instanzen, 70 Dokumente), `python3 tools/module_erzeugen.py --pruefen`, `bash verify/check_sources.sh`, `verify/hash_gate.py`, `verify/test_ris.py`, `verify/zitate_gate.py` (Stand siehe unten), `verify/test_gruppen_formal.py` (201 Tests), `verify/test_gesetzesgruppen.py` (69), `verify/test_umfang_karte.py` (29): alle OK.

## Mutation

`python3 tools/mutiere.py AustrianLawLean/Gruppen/Embleme.lean --saetze-in AustrianLawLean/Gruppen/EmblemePruefung.lean --mut ~/scratch/mut/emb -j 2`:

* **Erster Lauf:** 193 Mutanten, 164 gültig, 152 getötet, **12 überlebt**, 29 ungültig. Folgen: zwei **ungenutzte** Definitionen (`vorhandene`, `ohneWiederholung`) gelöscht; `letzteAenderung` (`lt` → `le`, Gleichstand zweier Ausgabetage) mit neuer Gegenprobe (Gleichstand) in `emb_zuletzt_gegenproben` getötet; `ressortFolgt` (`lt` → `le` und `| _, _ => true`) mit neuen Gegenproben in `emb_konsistenz_gegenproben` getötet; der tote Zweig `| _, _ => false` durch Umbau in `ressortFolgtBei` entfernt.
* **Zweiter Lauf (Endstand, `--zwischen-neu`):** 187 Mutanten, 158 gültig, **155 getötet, 3 überlebt**, 29 ungültig. Die drei Überlebenden sind **gleichwertig**:
  * `ausgabeFolgtNummer` Zeile 345, `<` → `≤` in der Nummer: der Vergleich einer Kundmachung mit sich selbst; die Fundstellen kommen nach `emb_bestand_zaehlt` nicht doppelt vor, die Abweichung ist daher nicht beobachtbar.
  * `stelleRang` Zeile 351 und `einvernehmenRang` Zeile 357, Rang 1 → 2: die Ränge werden nur verglichen, nur ihre Reihenfolge zählt (wie `ressortRang` bei den ADR-Kundmachungen).
* Sätze ohne brechenden Mutanten: `emb_bestand_zaehlt` und `emb_felder_zaehlt` (Ratschen über die **Daten**, nicht über die Definitionen; sie fallen mit jeder Änderung des Bestands). Definitionen ohne gültigen Mutanten: `fassungAm`, `guetersorten` (jeder Mutant ist ein Typfehler); beide sind durch Gegenproben abgedeckt (`emb_fassungen_gegenproben`, `emb_titel_gegenproben`).
* **Handmutanten der Daten** (`emb_handmutanten_recht`, `_hinweise`, `_bestand`): je eine Angabe der Kundmachung BGBl. II Nr. 77/1998 (und bei der IEPI-Kundmachung die Wirkung) verändert: Inkrafttreten, Ausgabetag, Teil, Eingang (Litera, Ziffer, Absatz, Paragraph), Wirkung, Ort der Einsicht; in den Rechtsgrundlagen die erste Fassung von § 4 BGBlG oder § 4 MSchG entfernt, `verbindungSeit` verschoben; bei den Hinweisen Änderung, Güter des Kurztitels, Langtitel, Abkürzung, ‚neues‘ Emblem, Fußnote; bei den Konsistenzsätzen Ressort, Ausgabetag und Nummer. Jede dieser Änderungen wird vom Satz gefangen, der die Angabe prüft; die wörtlichen Felder ohne zweite Quelle (Organisation, Sprachen, Abkürzungen) nur von der Ratsche `emb_felder_zaehlt`.

## Nicht geprüft

* Zuständigkeit der Bundesminister (Bundesministeriengesetz 1986) und das Einvernehmen: nur Wortlaut, nicht modelliert.
* WIPO-Mitteilung (Art. 6ter Abs 3 lit b PVÜ) und ihr Datum, Beschreibung des Emblems, Mitgliedschaft im Pariser Verband: nirgends im Text, Eingaben ohne Voreinstellung.
* Inhalt des Markenregisters (welche Zeichen dort aufliegen); das Verbot nach § 6 Abs 1 bei den 42 Kundmachungen nach lit c (§ 6 Abs 1 verweist auf diese Zeichen; ob es neben dem Ausschluss gilt, ist nicht geprüft).
* Die 79 Kundmachungen und rund 100 konsolidierten Einträge außerhalb der Gruppe (Lücke): nicht aufgenommen.
* Kurztitel am Original (der Kurztitel steht nicht im gedruckten Text).
* Kein Gate, kein Vollbau, kein Astro-Build (Auftrag); Karte und Seite der Gruppe im Browser nicht angesehen.
