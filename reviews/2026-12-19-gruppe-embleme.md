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

**Nicht in irgendeinem Text** (daher nie geraten, nicht in den Daten, Eingaben der Prüffunktionen `ausgeschlossenNachLitC` und `ausgeschlossenNachLitCUndPvue`): die Mitteilung über das Internationale Büro der WIPO (Art. 6ter Abs 3 lit b PVÜ) und ihr Datum, ein Hinweis auf Art. 6ter PVÜ, die Beschreibung des Emblems, die Zugehörigkeit des Staates der Organisation zum Pariser Verband. Das Datum der WIPO-Mitteilung ist deshalb **nirgends** als Wert geführt; ein Feld dafür gäbe es nur mit `none`.

## Rechtsgrundlagen (wörtlich im Kopf von `Embleme.lean`)

* **Markenschutzgesetz 1970** (Fassungen je Tag, in den Daten): § 4 Abs 1 Z 1 lit c (3 Fassungen, NOR12041053/54, NOR40209563) und § 6 (3 Fassungen, NOR12028526, NOR12041055, NOR40024986). Der Wortlaut der lit c wird vom Erzeuger in jeder Fassung gelesen; die Voraussetzung ‚Eindruck einer Verbindung zu der betreffenden Organisation‘ steht erst seit **14. 1. 2019** im Text (`verbindungSeit`).
* **Pariser Verbandsübereinkunft** (Stockholmer Fassung) Art. 6ter (im RIS „Art. 6b“, NOR12029405), neu in `stand/PVUE-10002271.json`.
* **Übergangsrecht Markenschutzgesetz 1970** (neu nach dem Review): § 81c Abs 1 (NOR40252866, Fassung ab 20. 5. 2023) und § 77f Abs 1 und 2 (NOR40209601, ab 14. 1. 2019), wörtlich im Kopf, in `stand/MSchG-10002180.json` mit Hash.
* **Bundesgesetzblatt 1996** (BGBl. Nr. 660/1996) § 2 Abs 3 und § 4 (Kundmachungen im Teil II; Beginn der Rechtsverbindlichkeit am Folgetag), **BGBlG 2004** § 4 Abs 2 und § 11 Abs 1: `kundmachung` sieben Fassungen (NOR12015589 … NOR40140121, das Ende der Kette am 30. 6. 2013), `beginn` zwei (NOR12015591, NOR40045914). Die Fassungen stehen in `stand/` (BGBlG 1996 §§ 2, 4; BGBlG 2004 § 4 mit `historisch` NOR40045907/NOR40140121, § 11; MSchG §§ 4, 6; PVÜ).
* **Änderungen des Markenschutzgesetzes** (Reihenfolge der Fundstellen mit Ausgabetag, für den Satz ‚zuletzt geändert durch‘): BGBl. Nr. 109/1993, I 111/1999, I 191/1999, I 143/2001, I 149/2004, I 131/2005, I 151/2005, I 96/2006, I 81/2007, I 126/2009.

## Aufbau

* `AustrianLawLean/Gruppen/Embleme.lean`: Schema (`Beleg`, `Gut`, `Wirkung`, `Einzel`, `Gegenstand`, `Eingang`, `Fassung`, `Aenderung`, `Rechtsgrundlagen`, `Kundmachung`, Eingabe `Zeichen`) und Prüffunktionen.
* `EmblemeDaten.lean`: die 43 Instanzen und die `rechtsgrundlagen`, **erzeugt** von `python3 tools/gruppen_formal.py --gruppe embleme` (nicht von Hand).
* `EmblemePruefung.lean`: 37 Theoreme mit `decide +kernel`, alle mit Vorsilbe `emb_`.
* `tools/gruppen_formal.py`: Abschnitt „Gruppe 12“ (Regelwerk für Güter, Organisationen, Abkürzungen, Kurztitel und Langtitel, Eingang, Änderungen des MSchG, Ketten der Fassungen). `verify/test_gruppen_formal.py`: `TestEmbleme` mit echten Textbeispielen (BGBl. II Nr. 77/1998, 153/2001, 402/2002, 344/2005, 240/2000 und ein BgblAuth-Beispiel). `--pruefen` deckt die Gruppe ab.
* `site/gesetzesgruppen.json` (`beschreibung`, `regel_text` mit dem Hinweis auf die Lücke, `rechtsgrundlagen`), `AustrianLawLean.lean`, `site/module.md` (Modultabelle; `python3 tools/module_erzeugen.py`).
* `verify/test_umfang_karte.py`: die Aussage „es gibt Gruppen, die nur Navigation sind“ ist entfallen, weil mit `embleme` keine Gruppe mehr nur Navigation ist (sonst rot).
* **Nichts der Kundmachungen in `stand/`**; neu in `stand/` sind nur die Vorschriften (PVÜ-Datei, MSchG § 6, Fassungen von BGBlG 1996 und 2004).

## Sätze (37 Theoreme; nach dem Review und Fix, siehe unten)

Art: **R** Rechtssatz, **H** Hinweis (`nein` ist auffällig, kein Verstoß), **K** Konsistenz des Bestands (kein Rechtssatz), **Ratsche** Zählsatz (gekennzeichnet).

| Satz | Art | Inhalt |
|---|---|---|
| `emb_inkraft_stimmt_daten` | R | Kundmachung tritt am Folgetag des Ausgabetags in Kraft (§ 4 Abs 1 BGBlG 1996, § 11 Abs 1 BGBlG 2004): 43 `ja` |
| `emb_teil_passt_daten` | R | Kundmachung eines Bundesministers steht im Teil II (§ 2 Abs 3 BGBlG 1996, § 4 Abs 2 BGBlG 2004): 43 `ja` |
| `emb_grundlage_passt_daten` | R | Eingang nennt die Vorschrift, die die Wirkung trägt, und ihre Fassung gilt am Tag der Kundmachung: 43 `ja` |
| `emb_einsicht_verlautbart_daten` | R | Das Zeichen liegt im Markenregister zur Einsicht auf (§ 6 Abs 2 letzter Satz MSchG); Eingabe: ob das Stück eine Darstellung enthält |
| `emb_ausschluss_daten` | Rechtsfolge mit Eingaben | Ausschluss **nach lit c** (`ausgeschlossenNachLitC`; `nein` heißt ‚nicht nach lit c ausgeschlossen‘, kein Verstoß): ab Inkrafttreten, mit Zeichen (Organisation, Gut), ausschließlich, Mitgliedsland, seit 14. 1. 2019 Eignung zur Verbindung; **Eingaben ohne Voreinstellung** |
| `emb_ausschluss_gut_daten` | Rechtsfolge mit Eingaben | Bezug zu den genannten Gütern: von 235 Paaren (Kundmachung, Organisation, Gut) sind 146 genannt; 143 `ja`, 87 `nein`, 5 `offen` (IEPI); BGBl. II Nr. 106/2003: Abkürzung der Europäischen Agentur für Sicherheit und Gesundheitsschutz `nein` |
| `emb_ausschluss_massgeblicher_tag_daten` | Rechtsfolge mit Eingaben | **Maßgeblicher Tag** (offen: Anmeldung, Entscheidung, Löschungsantrag; § 81c Abs 1, § 77f Abs 1 und 2 MSchG): unterscheidet die Lesarten (Anmeldung 1. 6. 2018 `ja`, Entscheidung 1. 3. 2019 `nein` bei fehlender Eignung zur Verbindung) |
| `emb_ausschluss_pvue_daten` | Auslegung | `ausgeschlossenNachLitCUndPvue`: Mitteilung und Zwei-Monats-Frist (Art. 6ter Abs 3 lit b, Abs 6 PVÜ) als zusätzliche Voraussetzung; wo lit c `ja` ergibt und die Mitteilung `nein`, ergibt die Auslegung `nein` |
| `emb_zuletzt_geaendert_daten` | H | „zuletzt geändert durch“ nennt die jüngste Änderung des MSchG vor dem Tag: 42 `ja`, 1 `nein` (BGBl. II Nr. 29/2007) |
| `emb_kurztitel_passt_daten` | H | Kurztitel nennt dieselben Güter wie der Wortlaut: 41 `ja`, 2 `nein` (BGBl. II Nr. 98/1998, 196/1998) |
| `emb_langtitel_passt_daten` | H | Langtitel und Wortlaut nennen dieselben Gegenstände: 43 `ja` |
| `emb_abkuerzung_genannt_daten` | H | Wo die Abkürzung geschützt ist, steht sie im Text: 22 `ja`, 21 `nein` (nur Verweis auf das Markenregister) |
| `emb_abkuerzung_eindeutig_daten` | H | Abkürzung nur einer Organisation der Gruppe zugeordnet (kein Verstoß, nur auffällig): 23 `ja`, 20 `offen`, 0 `nein` |
| `emb_neues_emblem_daten` | H | ‚neues‘ Emblem hat eine frühere Kundmachung in der Gruppe: 1 `nein` (BGBl. II Nr. 389/2009, EZB; Vorgänger BGBl. II Nr. 337/2005 ist außer Kraft), 42 `offen` |
| `emb_jahrgang_beleg_daten` | K | Jahrgang = Jahr des Ausgabetags; Beleg des Ausgabetags passt zum Jahrgang |
| `emb_ausgabe_folgt_daten` | K | Ausgabetage folgen der Nummer im Jahrgang |
| `emb_fussnote_aelter_daten` | K | Fundstellen der Fußnote (BGBl. II Nr. 153/2001) sind älter als die Kundmachung |
| `emb_ressort_folgt_daten` | K | Bezeichnungen von Stelle und Einvernehmen wechseln nur in der Reihenfolge der Zeit |
| `emb_gelesen_daten` | K | alle Angaben gelesen (kein `none`, kein leerer Gegenstand) |
| `emb_bestand_zaehlt` | Ratsche | 43 Kundmachungen; 42/1 je Wirkung; 27 mit Art. 1; 19/24 je Beleg; 47 Gegenstände; Nummern ohne Doppelungen |
| `emb_felder_zaehlt` | Ratsche | die 47 Organisationen (wörtlich, alle verschieden), Sprachen, 24 Abkürzungen (alle verschieden), Zahl der Güter je Art (wörtliche Angaben, die kein anderer Satz prüft); als Funktion `felderStand`, die auch die Handmutanten prüfen |
| `emb_fassungen_belege` | K | Fassungsketten lückenlos, mit Wechsel an den richtigen Tagen |
| 12 Gegenproben (`emb_fassungen_`, `_inkraft_`, `_teil_`, `_grundlage_`, `_einsicht_`, `_ausschluss_`, `_ausschluss_pvue_`, `_zuletzt_`, `_titel_`, `_abkuerzung_`, `_neu_`, `_konsistenz_gegenproben`) | | erfundene Kundmachung `muster` (nicht aus dem RIS): jede Prüfung liefert `ja`, `nein`, `offen` und springt an jeder Grenze einer Fassung um |
| 3 Handmutanten (`emb_handmutanten_recht`, `_hinweise`, `_bestand`) | | je eine Angabe der echten Daten verändert, der betreffende Satz fällt |

Nicht in den Sätzen: RIS-Nummern der Einzelfälle (nur Fundstellen), Kundmachungen als Rechtssätze ohne Rechtswert, Zeit-Verstöße als `nein`, die keine sind.

## Befunde

* **Inkrafttreten:** Alle 43 Kundmachungen treten laut RIS am Folgetag des Ausgabetags in Kraft; keine bestimmt ein eigenes Inkrafttreten.
* **Ausgabetag:** der RIS-Wert „Inkrafttretensdatum“ ist nicht der Tag der Kundmachung, sondern Ausgabetag + 1. Bei den 24 BgblAuth-Stücken stimmt „Ausgegeben am“ im PDF mit dem Ausgabedatum der Metadaten überein; bei den 19 älteren steht der Ausgabetag im Kopf des gedruckten Stücks.
* **BGBl. II Nr. 29/2007** (ausgegeben 7. 2. 2007): „zuletzt geändert durch“ nennt BGBl. I Nr. 151/2005, obwohl BGBl. I Nr. 96/2006 (23. 6. 2006) das MSchG inzwischen geändert hat (Hinweis `nein`, kein Verstoß: die Angabe hat keine eigene Rechtswirkung).
* **BGBl. II Nr. 344/2005 (IEPI)** ist die einzige Kundmachung mit § 6 Abs 2 (Verbot) statt § 4 Abs 1 Z 1 lit c (Ausschluss).
* **Kurztitel gegen Wortlaut:** BGBl. II Nr. 98/1998 (der Wortlaut nennt auch die Fahne und die Mehrzahl) und Nr. 196/1998 (Kurztitel beginnt mit dem Namen, Wortlaut mit dem Emblem): maßgeblich ist der Wortlaut. Außerdem, ohne Satz: Nr. 104/2003 (Kurztitel „Kommission über das umfassende Verbot …“, Wortlaut „Vorbereitende Kommission für die Organisation des Vertrages über das umfassende Verbot von Nuklearversuchen“), Nr. 333/2008 („Amt“ im Kurztitel, „Amtes“ im Wortlaut).
* **Abkürzung:** 21 von 43 Kundmachungen nennen die geschützte Abkürzung nicht im Text; welche Abkürzung geschützt ist, geht daraus nicht hervor.
* **BGBl. II Nr. 389/2009 (EZB):** spricht vom ‚neuen‘ Emblem; der Vorgänger **BGBl. II Nr. 337/2005** ist seit 1. 12. 2009 außer Kraft und deshalb nicht in der Gruppe (siehe unten, Lücke); der Hinweis `emb_neues_emblem_daten` nennt ihn.
* **Offene Rechtsfrage (berichtigt nach dem Review):** Nicht ‚wirkt die Fassung von 2019 auf Kundmachungen zurück‘ (die Eignung zur Verbindung ist Voraussetzung der **Eintragung**, nicht des Alters der Kundmachung), sondern: **welcher Tag ist maßgeblich** (Anmeldung, Entscheidung oder Löschungsantrag)? Das Übergangsrecht steht im RIS: § 81c Abs 1 MSchG (neue Fassung von § 4 Abs 1 Z 1 lit c mit 14. 1. 2019 in Kraft) und § 77f Abs 1 und 2 (für vor diesem Tag eingereichte Löschungsanträge bleibt die alte Fassung, für Löschungsanträge danach gegen vorher registrierte Marken gilt die neue); für Anmeldungen vor diesem Tag nennt § 77f Abs 1 und 2 keine Regel. `d` ist Eingabe ohne Vorgabe; `emb_ausschluss_massgeblicher_tag_daten` zeigt, dass die Lesarten verschiedene Ergebnisse liefern. Der Wortlaut beider Vorschriften steht im Kopf von `Embleme.lean` und in `stand/MSchG-10002180.json`.

## Lücken, Dubletten, Auffälliges

**Suchregel unvollständig.** Die Gruppenregel (Kurztitel beginnt mit „Name, Abkürzung“) fängt nur diese 43 Kundmachungen. Gleiches regeln im BGBl. II viele weitere Kundmachungen, die wir **nicht** in die Gruppe nehmen und hier nur benennen (nicht gefüllt, nicht geraten):

* Titelsuche (RIS Bundesrecht, `BgblAuth`, `BgblPdf`, `BgblAlt`, Titel „Emblem“, „Embleme“, „Abkürzung“): 188 Dokumente. Darunter **121 Kundmachungen im Teil II** (BGBl. II 1997 bis 2013): 42 sind die Gruppe (eine der 43 enthält keinen der Suchbegriffe), **79 liegen außerhalb**. Von diesen 79 stehen **76 im konsolidierten Bundesrecht unter anderen Kurztiteln** („Emblem – …“, „Name und Emblem …“, „Wappen …“), **3 nicht in der Gruppe und zunächst als ‚nur im BGBl.‘ gezählt: das war falsch (Review, siehe unten):** BGBl. II Nr. 94/1998 und Nr. 32/2007 stehen im konsolidierten Bestand **unter anderem Kurztitel** (94/1998: ‚Name und abgekürzter Name (jeweils in Englisch, Französisch, Spanisch, Russisch, Arabisch und Japanisch) …‘, Gesetzesnummer 10003559; 32/2007: ‚Rotterdam Konvention‘, 20005230); BGBl. II Nr. 337/2005 (Name, Abkürzung und Emblem der Europäischen Zentralbank, ausgegeben am 18. 10. 2005, Gesetzesnummer 20004351) passt zur Regel, ist aber seit 1. 12. 2009 **außer Kraft** (Befund des Reviews am RIS-Kopf) und deshalb nicht im Bestand und nicht in der Gruppe; sie ist der Vorgänger von BGBl. II Nr. 389/2009 (‚neues‘ Emblem; Text des Stücks von 337/2005 am RIS-PDF gelesen: Name, Abkürzung und Emblem der Europäischen Zentralbank in den zwanzig offiziellen Sprachen).
* Im konsolidierten Bestand (Typ K oder V, Bund) tragen **166 weitere Einträge** Emblem, Wappen, Flagge, Siegel oder Bezeichnung im Titel, ohne mit „Name, Abkürzung“ zu beginnen: 110 mit Fundstelle im BGBl. II (ab 1997; rund 10 davon ohne Bezug, etwa Bezeichnungen von Fachhochschulen, Bergbaugebieten, Reisedokumenten), 55 im BGBl. vor 1997, 1 unklar. 34 davon findet die Titelsuche in der Kundmachung nicht.
* Die Titelsuche wurde nicht auf Vollständigkeit (Bundesgesetzblatt vor 1997, Verordnungen, ältere Kundmachungen) geprüft. **Ob es Kundmachungen gibt, die nur im authentischen BGBl. stehen und nicht im konsolidierten Bestand, ist nicht gezeigt** (die drei zunächst genannten sind keine Belege).
* **Umfang, genau (Zählung der Umfangskarte `site/umfang.json`, Stand 9. 12. 2026):** Im konsolidierten Bundesrecht (Typ K) beginnen **158** Kundmachungen mit Name, Namen, Abkürzung, Abkürzungen, Emblem, Embleme, Fahne oder Flagge; **43** sind die Gruppe, **115 stehen außerhalb** (ein Teil davon im Bundesgesetzblatt vor 1997, der Rest ab 1997 im Teil II; nicht einzeln aufgeteilt). Der Kurztitel ist im RIS uneinheitlich; dieselbe Rechtsgrundlage und derselbe Satzbau gelten für die 115. **Entscheidung:** Der Gruppenname bleibt; Beschreibung und `regel_text` in `site/gesetzesgruppen.json` und die Köpfe der Module sagen genau, was die Gruppe enthält (43 geltende Kundmachungen mit Kurztitel ‚Name, Abkürzung …‘) und was noch nicht (115). Die Erweiterung (Schema um Siegel, Wappen, Staatsemblem, Regel `^(Name|Namen|Abkürzung|Abkürzungen|Emblem|Embleme|Fahne|Flagge)\b`, Kundmachungsorgan BGBl. II) macht eine spätere Tranche.

**Doppel über die Gruppengrenze** (dieselbe Organisation, verschiedene Kundmachungen, nicht in der Gruppe): OECD (BGBl. II Nr. 402/2002 in der Gruppe, 64/2009 und 12/2013 außerhalb); Europäische Zentralbank (389/2009 in der Gruppe, 118/2012 außerhalb, der Vorgänger 337/2005 außer Kraft); Europäische Fischereiaufsichtsagentur (393/2009, 388/2013); Europäische Arzneimittel-Agentur (18/2008, 49/2011); Europäische Stiftung für Berufsbildung (399/2002, 153/2004) und weitere. In der Gruppe selbst keine Doppelung (47 verschiedene Gegenstände, kein Name zweimal).

**Kurztitel und Wortlaut weichen ab** (Hinweis, kein Verstoß): siehe oben; dazu Schreibweisen im Kurztitel von BGBl. II Nr. 341/2005 (‚,,…‘‘-Anführung) und Nr. 391/2009 (‚…‘ statt „…“), rein äußerlich.

## RIS-Kandidaten (nicht gemeldet, nicht auf der Seite)

Der Wortlaut des RIS wurde für alle 43 gegen das gedruckte Stück verglichen (19 mal der Kopf des BgblPdf, 24 mal die PDF-Datei des BgblAuth): **41 stimmen Wort für Wort überein**; **zwei rein äußerliche Abweichungen:**

1. **BGBl. II Nr. 153/2001:** Fußnotenzeichen „1 )“ im RIS, „1)“ im Stück (dazu der Fußnotentext).
2. **BGBl. II Nr. 402/2002:** „Energie - Agentur“ (Bindestrich) im RIS, „Energie – Agentur“ (Halbgeviertstrich) im Stück.

Keine Rechtswirkung, **keine Seite** unter `site/ris-abweichungen/`, **nichts gemeldet**. Die Kurztitel-Schreibweisen (BGBl. II Nr. 341/2005, 391/2009) sind nicht am Stück gegengelesen (der Kurztitel steht nicht im gedruckten Text).

## Prüfungen

* `lake build AustrianLawLean.Gruppen.Embleme`, `…EmblemeDaten`, `…EmblemePruefung`: alle OK, rund 1 s, 1 s und 4 s (zusammen unter 10 s; Stand des ersten Commits, nach dem Review siehe unten), kein `native_decide`, kein `sorry`, kein Axiom.
* `python3 tools/zitate.py` (beide Lean-Dateien), `python3 tools/hinweise.py` (drei Dateien: 0 Fehler, 0 Hinweise), `python3 tools/gruppen_formal.py --pruefen --gruppe embleme` (stimmt überein), `python3 tools/gruppen_erfasst.py` (43 Instanzen, 70 Dokumente), `python3 tools/module_erzeugen.py --pruefen`, `bash verify/check_sources.sh`, `verify/hash_gate.py`, `verify/test_ris.py`, `verify/zitate_gate.py` (Stand siehe unten), `verify/test_gruppen_formal.py` (201 Tests), `verify/test_gesetzesgruppen.py` (69), `verify/test_umfang_karte.py` (29): alle OK.

## Mutation

`python3 tools/mutiere.py AustrianLawLean/Gruppen/Embleme.lean --saetze-in AustrianLawLean/Gruppen/EmblemePruefung.lean --mut ~/scratch/mut/emb -j 2` (Stand des ersten Commits; Endstand nach dem Review im Abschnitt ‚Review und Fix‘):

* **Erster Lauf:** 193 Mutanten, 164 gültig, 152 getötet, **12 überlebt**, 29 ungültig. Folgen: zwei **ungenutzte** Definitionen (`vorhandene`, `ohneWiederholung`) gelöscht; `letzteAenderung` (`lt` → `le`, Gleichstand zweier Ausgabetage) mit neuer Gegenprobe (Gleichstand) in `emb_zuletzt_gegenproben` getötet; `ressortFolgt` (`lt` → `le` und `| _, _ => true`) mit neuen Gegenproben in `emb_konsistenz_gegenproben` getötet; der tote Zweig `| _, _ => false` durch Umbau in `ressortFolgtBei` entfernt.
* **Zweiter Lauf (Stand vor dem Review, `--zwischen-neu`):** 187 Mutanten, 158 gültig, **155 getötet, 3 überlebt**, 29 ungültig. Die drei Überlebenden sind **gleichwertig**:
  * `ausgabeFolgtNummer` Zeile 345, `<` → `≤` in der Nummer: der Vergleich einer Kundmachung mit sich selbst; die Fundstellen kommen nach `emb_bestand_zaehlt` nicht doppelt vor, die Abweichung ist daher nicht beobachtbar.
  * `stelleRang` Zeile 351 und `einvernehmenRang` Zeile 357, Rang 1 → 2: die Ränge werden nur verglichen, nur ihre Reihenfolge zählt (wie `ressortRang` bei den ADR-Kundmachungen).
* Sätze ohne brechenden Mutanten: `emb_bestand_zaehlt` und `emb_felder_zaehlt` (Ratschen über die **Daten**, nicht über die Definitionen; sie fallen mit jeder Änderung des Bestands). Definitionen ohne gültigen Mutanten: `fassungAm`, `guetersorten` (jeder Mutant ist ein Typfehler); beide sind durch Gegenproben abgedeckt (`emb_fassungen_gegenproben`, `emb_titel_gegenproben`).
* **Handmutanten der Daten** (`emb_handmutanten_recht`, `_hinweise`, `_bestand`): je eine Angabe der Kundmachung BGBl. II Nr. 77/1998 (und bei der IEPI-Kundmachung die Wirkung) verändert: Inkrafttreten, Ausgabetag, Teil, Eingang (Litera, Ziffer, Absatz, Paragraph), Wirkung, Ort der Einsicht; in den Rechtsgrundlagen die erste Fassung von § 4 BGBlG oder § 4 MSchG entfernt, `verbindungSeit` verschoben; bei den Hinweisen Änderung, Güter des Kurztitels, Langtitel, Abkürzung, ‚neues‘ Emblem, Fußnote; bei den Konsistenzsätzen Ressort, Ausgabetag und Nummer.
  Die wörtlichen Felder ohne zweite Quelle (Organisation, Sprachen, Abkürzungen, Güter) fängt die Ratsche `emb_felder_zaehlt` (Funktion `felderStand`); **Korrektur nach dem Review:** Sie hielt zunächst nur die Zahl der Organisationen fest, nicht ihre Wörter (siehe Review M3).
  **Nicht** gefangen werden die Felder `titel`, `nor`, `gesetzesnummer` (nur auf Doppelungen geprüft) und ein gemeinsam verschobener Ausgabe- und Inkrafttretenstag; das fängt allein `python3 tools/gruppen_formal.py --pruefen` im Vergleich mit dem RIS. Die Aussage ‚jede Änderung wird gefangen‘ gilt für diese Felder nicht.

## Review und Fix (19. 12. 2026)

Review: `reviews/2026-12-19-gruppe-embleme-review.md` (Empfehlung: nach Fixes mergen; Daten stimmen, 10 von 10 Stichproben). Die Fixes stehen auf demselben Branch; Nummern nach dem Review (in Klammern die Nummer im Auftrag).

**Muss.**

* **M1 (1) Lückenbefund:** berichtigt (Bericht, `site/gesetzesgruppen.json`, Köpfe): BGBl. II Nr. 94/1998 und Nr. 32/2007 stehen im konsolidierten Bestand unter anderem Kurztitel; Nr. 337/2005 passt zur Regel, ist seit 1. 12. 2009 außer Kraft und deshalb nicht im Bestand und nicht in der Gruppe; sie ist der Vorgänger von Nr. 389/2009 (Stück am RIS-PDF gelesen, ausgegeben 18. 10. 2005). Der Hinweis `neuesEmblemVorgaenger` und `emb_neues_emblem_daten` nennen ihn. Der Satz ‚mindestens die drei genannten‘ entfällt; ob es Kundmachungen nur im authentischen BGBl. gibt, ist nicht gezeigt. ‚Außer Kraft kommt bei keiner der 43 vor‘ ist als durch die Auswahl bedingt gekennzeichnet.
* **M2 (2) Übergangsrecht:** § 81c Abs 1 und § 77f Abs 1 (Satz 1) und 2 MSchG wörtlich im Kopf von `Embleme.lean` und in `stand/MSchG-10002180.json` (NOR40252866, NOR40209601; Hash über `ris.py stand --hash-nachtragen --gesetz MSchG`, `verify/hash_gate.py` grün). Die ‚Rückwirkung‘ ist gestrichen: offen ist nur der **maßgebliche Tag `d`** (Anmeldung, Entscheidung, Löschungsantrag), Eingabe ohne Vorgabe; neuer Satz `emb_ausschluss_massgeblicher_tag_daten` unterscheidet die Lesarten (Anmeldung 1. 6. 2018 `ja`, Entscheidung 1. 3. 2019 `nein` bei fehlender Eignung zur Verbindung). ‚Nicht kundgemacht‘ am Ausgabetag berichtigt: kundgemacht, noch nicht in Kraft.
* **M3 (3) Organisation:** `emb_felder_zaehlt` hält die 47 Organisationen wörtlich fest (als Funktion `felderStand`, mit `ohneDoppelte` für Organisationen und Abkürzungen); Handmutanten (Name in `gegenstaende` und Langtitel gleich verändert: 194/1998, 5/2012, 77/1998) fallen jetzt, und `langtitelPasst` bleibt dabei `ja` (im Satz `emb_handmutanten_bestand`); Bericht berichtigt.

**Soll.**

* **S1 (4) `ausgeschlossenAm`:** umbenannt in `ausgeschlossenNachLitC` (`nein` heißt ‚nicht nach lit c ausgeschlossen‘, andere Gründe wie § 4 Abs 1 Z 7 unberührt). `Zeichen` hat jetzt `organisation` und `gut`: die Kundmachung muss dieses Gut dieser Organisation nennen (`nenntGut`); BGBl. II Nr. 106/2003, Abkürzung der Europäischen Agentur für Sicherheit und Gesundheitsschutz: `nein` (Satz `emb_ausschluss_gut_daten`: 235 Paare, 146 genannt; 143 `ja`, 87 `nein`, 5 `offen`). Mitteilung und Zwei-Monats-Frist stammen aus Art. 6ter Abs 3 lit b und Abs 6 PVÜ (Frist bezogen auf die **Eintragung**) und stehen als **Auslegung** in der eigenen Funktion `ausgeschlossenNachLitCUndPvue` mit der Eingabe `mitgeteiltSeitZweiMonaten` (Satz `emb_ausschluss_pvue_daten`: wo lit c `ja` ergibt und die Mitteilung `nein`, unterscheiden sich die Lesarten).
* **S2 (5) IEPI, § 6:** ‚kein Ausschluss, nur Verbot‘ ersetzt: die Kundmachung spricht keinen Ausschluss nach lit c aus, sondern ordnet § 6 Abs 1 an (`offen`, nicht anwendbar); § 6 Abs 1 betrifft nach dem Wortlaut die in lit c genannten Zeichen (gilt für die 42 ohne weiteres); § 6 Abs 2 verlangt für ausländische staatliche Hoheitszeichen eine zwischenstaatliche Vereinbarung oder Gegenseitigkeit: unter ‚Nicht modelliert‘ genannt, ebenso lit a.
* **S3 (6) Teil II:** `teilPasst` und die Köpfe nennen beide Alternativen (‚sofern sie rechtsverbindlichen Inhalt haben **oder** ihre Verlautbarung in anderen Rechtsvorschriften angeordnet ist‘; ‚können‘ ist keine Pflicht; hier trägt die zweite); der rechtsverbindliche Inhalt bleibt nur Annahme von `inkraftStimmt`.
* **S4 (7) Abgrenzung:** Gruppenname **nicht** geändert; `beschreibung` und `regel_text` in `site/gesetzesgruppen.json` und die Köpfe sagen genau, was die Gruppe enthält (43 geltende Kundmachungen mit Kurztitel ‚Name, Abkürzung …‘) und was noch nicht (158 Bundeskundmachungen mit Name/Abkürzung/Emblem/Fahne/Flagge, 115 außerhalb). Die Erweiterung macht eine spätere Tranche.
* **S5 (8) `verify/test_umfang_karte.py`:** `test_navigation_zaehlt_nicht` springt bei leerer Liste mit `skipTest` und Grund (Lauf: 29 Tests, 1 übersprungen).
* **S6 (9) Abkürzung eindeutig:** Hinweis `abkuerzungEindeutig` (Schema), Satz `emb_abkuerzung_eindeutig_daten` (23 `ja`, 20 `offen`, 0 `nein`; kein Verstoß, nur für die Gruppe) mit Gegenproben und Handmutanten; `ohneDoppelte` für Organisationen und Abkürzungen in der Ratsche.
* **S7 (10) Modultabelle:** nur Rechtssätze, Hinweise und Rechtsfolgen (`emb_inkraft_stimmt_daten`, `…teil_passt…`, `…grundlage_passt…`, `…einsicht_verlautbart…`, `…ausschluss…`, `…ausschluss_massgeblicher_tag…`, `…abkuerzung_genannt…`, `…langtitel_passt…`, `…ressort_folgt…`); `python3 tools/module_erzeugen.py` ausgeführt.
* **S8 (11) Tautologie:** der Sprachen-Handmutant ist durch `felderStand (Mutante) = false` ersetzt.

**Kann.** K1 gemacht (Kopf, Modulkopf des Prüfmoduls und dieser Bericht sagen, welche Felder kein Satz fängt: `titel`, `nor`, `gesetzesnummer`, gemeinsam verschobener Ausgabe-/Inkrafttretenstag). K2 gemacht (Kopf: Sprachen am Gegenstand, nicht am Gut, als Vergröberung). K3 gemacht (Beschreibung: 42 Ausschluss, eine Anwendung des Verbots). K4: Namen in Code-Schrift der Köpfe statisch gezählt (alle in der eigenen Datei oder projektweit eindeutig, neue Namen eindeutig; keine Ausnahme in `site/code-ohne-api.txt` nötig); die Auflösung in `site/build.py` und `verify/check_links.sh` nicht gelaufen (kein npm, kein Vollbau). Der entbehrliche Satz zur Novelle 2006 in `emb_zuletzt_geaendert_daten` ist entfernt.

**Prüfungen nach dem Fix** (einzeln; kein Gate, kein Vollbau): `lake build` der drei Module OK (Prüfmodul wenige Sekunden), kein `native_decide`, `sorry`, Axiom; `tools/zitate.py`, `tools/hinweise.py` (0 Fehler), `tools/gruppen_formal.py --pruefen --gruppe embleme` (Daten unverändert, Erzeuger unverändert), `tools/gruppen_erfasst.py` (43 Instanzen, 70 Dokumente), `tools/module_erzeugen.py --pruefen`, `verify/check_sources.sh`, `verify/hash_gate.py`, `verify/test_ris.py` (87), `verify/zitate_gate.py` (Bestand nicht verschlechtert), `verify/test_gruppen_formal.py` (201), `verify/test_gesetzesgruppen.py` (69), `verify/test_umfang_karte.py` (29, 1 übersprungen): alle OK. Erzeuger und `TestEmbleme` sind unverändert (die Daten ändern sich nicht), deshalb kein neuer Test mit echtem Text.

**Mutation nach dem Fix** (`python3 tools/mutiere.py AustrianLawLean/Gruppen/Embleme.lean --saetze-in AustrianLawLean/Gruppen/EmblemePruefung.lean --mut ~/scratch/mut/emb-fix -j 2`, ohne `--zwischen-neu`): 199 Mutanten, 168 gültig, **165 getötet, 3 überlebt**, 31 ungültig. Die drei Überlebenden sind dieselben **gleichwertigen** wie vorher (`ausgabeFolgtNummer` `<` → `≤` in der Nummer, `stelleRang` und `einvernehmenRang` Rang 1 → 2). Sätze ohne brechenden Mutanten: die Ratschen `emb_bestand_zaehlt`, `emb_felder_zaehlt`. Ohne gültigen Mutanten: `fassungAm`, `guetersorten` (Typfehler, durch Gegenproben abgedeckt) und `abkuerzungenMitOrganisation` (durch `emb_abkuerzung_gegenproben` und die Zahl 24 gedeckt).
**Handmutanten der Daten** (Skript des Reviews, 23 Mutanten, Kopie von `EmblemeDaten.lean` mit einer Änderung): **fallen** alle bis auf vier: Organisation (194/1998, 5/2012, 77/1998; im Gegenstand und im Langtitel gleich verändert) fällt jetzt an `emb_felder_zaehlt`; Abkürzung, Sprachen, Güter, Eingang, Wirkung, Stelle, Einvernehmen, Fußnote, Änderung, Langtitel, Kurztitel-Güter, Beleg, Einsicht fallen an ihren Sätzen. **Überleben:** `titel` (Tippfehler im Kurztitel), `nor`, `gesetzesnummer` (77/1998) und ein gemeinsam um einen Tag verschobener Ausgabe- und Inkrafttretenstag (5/2012): kein Satz hat dafür eine zweite Quelle; fängt allein `gruppen_formal.py --pruefen`.

**Offen.** Die Auflösung der Namen in Code-Schrift gegen die API (`site/build.py`, `verify/check_links.sh`) und der Seitenbau sind nicht gelaufen. Die Aussage ‚BGBl. II Nr. 337/2005 ist seit 1. 12. 2009 außer Kraft‘ stammt aus dem Review (RIS-Kopf), ich habe nur das Stück selbst gelesen. Die Erweiterung der Gruppe auf die 115 Kundmachungen (und das Schema um Siegel, Wappen, Staatsemblem) ist eine spätere Tranche. Maßgeblicher Tag: Rechtsfrage bleibt offen (Eingabe).

## Nicht geprüft

* Zuständigkeit der Bundesminister (Bundesministeriengesetz 1986) und das Einvernehmen: nur Wortlaut, nicht modelliert.
* WIPO-Mitteilung (Art. 6ter Abs 3 lit b PVÜ) und ihr Datum, Beschreibung des Emblems, Mitgliedschaft im Pariser Verband: nirgends im Text, Eingaben ohne Voreinstellung.
* Inhalt des Markenregisters (welche Zeichen dort aufliegen); die Verletzung des Verbots nach § 6 Abs 1 (es betrifft nach dem Wortlaut die in lit c genannten Zeichen; Zustimmung der Berechtigten, Benutzung: nicht modelliert), bei der Kundmachung nach § 6 Abs 2 auch die zwischenstaatliche Vereinbarung oder Gegenseitigkeit.
* Die 79 Kundmachungen und rund 100 konsolidierten Einträge außerhalb der Gruppe (Lücke): nicht aufgenommen.
* Kurztitel am Original (der Kurztitel steht nicht im gedruckten Text).
* Kein Gate, kein Vollbau, kein Astro-Build (Auftrag); Karte und Seite der Gruppe im Browser nicht angesehen.

## Gate (19. 12. 2026)

Volles Gate grün auf 514220a1 und nach dem Fix auf bda4852a (mit main): build, src, ax, ris, richtlinien, verweise, hoeflich, snap, links, kern, size, dot, neg, golden, karte, stellen, hinweise, zitate und werkzeuge.
