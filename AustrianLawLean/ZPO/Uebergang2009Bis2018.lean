import AustrianLawLean.ZPO.UebergangRegel

/-!
# Übergangsbestimmungen der Änderungsgesetze 2009 bis 2018 (Art. 14, 16, 18, 39 und 114 ZPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): Art. 14 (`NOR40105117`), Art. 16 (`NOR40106077`), Art. 18 § 1 (`NOR40109625`), Art. 18 § 3 (`NOR40108956`), Art. 18 § 4 (`NOR40109626`), Art. 39 (`NOR40125515`), Art. 114 (`NOR40203117`).

Zitate:
* **Art. 14 ZPO (BGBl. I Nr. 30/2009):**
  * Art 14 Abs 1: „Die Art. I, II, III, VIII und Art. X dieses Bundesgesetzes treten, soweit nichts anderes angeordnet ist, mit 1. April 2009 in Kraft.“
  * Art 14 Abs 2 Satz 1: „Art. III Z 15 und 16 (§§ 521, 521a ZPO) sind anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. März 2009 liegt.“
  * Art 14 Abs 2 Satz 2: „Art. III Z 10 (§ 252 ZPO) tritt mit 1. Juli 2009 in Kraft; § 252 Abs. 2 erster Satz und Abs. 3 ZPO sind auf Anträge anzuwenden, die nach dem 30. Juni 2009 bei Gericht eingelangt sind.“
  * Art 14 Abs 4: „Mit der Vollziehung dieses Bundesgesetzes ist die Bundesministerin für Justiz betraut.“
* **Art. 16 ZPO (BGBl. I Nr. 52/2009):**
  * Art 16 Abs 1 Satz 1: „Die Art. 4, 5, 6, 7, 8, 10, 11, 12, 14 und 15 treten, soweit nichts anderes angeordnet ist, mit 1. Juli 2009 in Kraft.“
  * Art 16 Abs 3: „Art. 15 Z 14, 15, 16 und 18 lit. b (§§ 480, 483, 492 und 501 Abs. 1 letzter Satz ZPO) in der Fassung dieses Bundesgesetzes ist anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 30. Juni 2009 liegt.“
  * Art 16 Abs 4: „Art. 5 Z 1 und 2 (§§ 62 und 63 AußStrG) und Art. 16 Z 17, 19, 20, 21 und 24 (§§ 500, 502, 505, 508 und § 528 ZPO) in der Fassung dieses Bundesgesetzes sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 30. Juni 2009 liegt.“
  * Art 16 Abs 5 Satz 1: „Art. 5 Z 3 und 4 (§§ 101 und 162 AußStrG), Art. 12 Z 1, 2 und 3 (§§ 7a, 56 und § 60 JN), Art. 6 Z 1 (§ 54b EO) und Art. 15 Z 1, 2 und 9 (§§ 27, 29 und 244 ZPO) in der Fassung dieses Bundesgesetzes sind auf Verfahren anzuwenden, in denen die Klage oder der verfahrenseinleitende Antrag nach dem 30. Juni 2009 bei Gericht angebracht wurde.“
  * Art 16 Abs 5 Satz 2: „(Anm.: Abs. 6 und .“
  * Art 16 Abs 5 Satz 3: „7 betreffen andere Rechtsvorschriften)“
  * Art 16 Abs 8 Satz 1: „Art. 6 Z 3 (§ 66 EO) und Art. 15 Z 11, 13, 18 lit. a, 22 und 23 (§§ 332, 440, 501 Abs. 1 erster Satz, 517 und § 518 ZPO) in der Fassung dieses Bundesgesetzes sind anzuwenden, wenn das Datum der Entscheidung der ersten Instanz nach dem 30. Juni 2009 liegt.“
  * Art 16 Abs 10: „Art. 15 Z 2a (§ 54 ZPO) in der Fassung dieses Bundesgesetzes ist auf Verfahren anzuwenden, in denen der Schluss der mündlichen Verhandlung erster Instanz nach dem 30. Juni 2009 liegt.“
  * Art 16 Abs 11: „Art. 15 Z 3 (§ 63 ZPO) in der Fassung dieses Bundesgesetzes ist anzuwenden, wenn der Antrag auf Bewilligung der Verfahrenshilfe nach dem 30. Juni 2009 gestellt wird.“
  * Art 16 Abs 12 Satz 1: „Art. 15 Z 4 und 12 (§§ 93 und 371 ZPO) treten mit 1. Jänner 2010 in Kraft.“
  * Art 16 Abs 12 Satz 2: „Sie sind in der Fassung dieses Bundesgesetzes anzuwenden, wenn das zuzustellende Schriftstück nach dem 31. Dezember 2009 abgefertigt wird.“
  * Art 16 Abs 13: „Art. 15 Z 5 (§ 106 ZPO) in der Fassung dieses Bundesgesetzes ist anzuwenden, wenn das zuzustellende Schriftstück nach dem 30. Juni 2009 abgefertigt wird.“
* **Art. 18 § 1 ZPO (BGBl. I Nr. 75/2009):**
  * Art 18 § 1: „Bei allen personenbezogenen Bezeichnungen gilt die gewählte Form für beide Geschlechter.“
* **Art. 18 § 3 ZPO (BGBl. I Nr. 75/2009):**
  * Art 18 § 3: „§ 181 ABGB, § 95 AußStrG, die §§ 82, 87, 97 und 98 EheG sowie § 460 ZPO sind in der Fassung dieses Bundesgesetzes anzuwenden, wenn der verfahrenseinleitende Antrag oder die Klage nach dem 31. Dezember 2009 bei Gericht eingebracht wird.“
* **Art. 18 § 4 ZPO (BGBl. I Nr. 75/2009):**
  * Art 18 § 4: „Auf vor dem Inkrafttreten dieses Bundesgesetzes geschlossene Ehepakte sind die bisher geltenden Bestimmungen weiter anzuwenden.“
* **Art. 39 ZPO (BGBl. I Nr. 111/2010):**
  * Art 39 Abs 1: „Art. 16, 20, 26, 27, 37 und 38 (Baurechtsgesetz, FMedG, JN, NO, WEG 2002, ZPO) treten, soweit im Folgenden nichts anderes angeordnet ist, mit 1. Mai 2011 in Kraft.“
  * Art 39 Abs 2: „Art. 21 Z 2 bis 4 (§§ 20, 39 und 64 GebAG) und Art. 38 Z 2 lit. b und c (§ 54 Abs. 1a vorletzter und letzter Satz ZPO) treten mit 1. Jänner 2011 in Kraft.“
  * Art 39 Abs 3 Satz 1: „Art. 21 Z 1 (§ 1 GebAG) tritt mit 1. Juli 2011 in Kraft.“
  * Art 39 Abs 4a Satz 1: „Art. 38 Z 1, 3, 5 und 16b (§§ 52, 86a, 92 und 469 Abs. 3 ZPO) tritt mit 1. Juli 2011 in Kraft.“
  * Art 39 Abs 8 Satz 1: „Art. 26 Z 1 (§ 8a JN) und Art. 38 Z 12 bis 15, 16 lit. a und 17 bis 20 (§§ 461, 465, 467, 468, 469 Abs. 1, 473a, 517, 520 und 521a ZPO) in der Fassung dieses Bundesgesetzes sind anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 30. April 2011 liegt.“
  * Art 39 Abs 10: „Art. 38 Z 1 (§ 52 ZPO) ist in der Fassung dieses Bundesgesetzes in Verfahren anzuwenden, in denen der Schluss der mündlichen Verhandlung erster Instanz nach dem 30. Juni 2011 liegt.“
  * Art 39 Abs 10a: „Art. 38 Z 2 lit. c (§ 54 Abs. 1a letzter Satz ZPO) in der Fassung dieses Bundesgesetzes ist in Verfahren anzuwenden, in denen der Schluss der mündlichen Verhandlung erster Instanz nach dem 31. Dezember 2010 liegt.“
  * Art 39 Abs 11: „Art. 38 Z 5 (§ 92 ZPO) in der Fassung dieses Bundesgesetzes ist anzuwenden, wenn die Klage nach dem 30. Juni 2011 bei Gericht angebracht wird.“
  * Art 39 Abs 12: „Art. 38 Z 3 (§ 86a ZPO) in der Fassung dieses Bundesgesetzes ist auf Schriftsätze anzuwenden, die nach dem 30. Juni 2011 bei Gericht angebracht werden.“
  * Art 39 Abs 13: „Art. 38 Z 16 lit. b (§ 469 Abs. 3 ZPO) in der Fassung dieses Bundesgesetzes ist anzuwenden, wenn das Datum des Versäumungsurteils nach dem 30. Juni 2011 liegt.“
* **Art. 114 ZPO (BGBl. I Nr. 32/2018):**
  * Art 114 Satz 1: „(JN) … und Art. 114 (ZPO) … in der Fassung des Materien-Datenschutz-Anpassungsgesetzes 2018, BGBl. I Nr. 32/2018, treten mit 25. Mai 2018 in Kraft.“
  * Art 114 Satz 2: „§ 37 Abs. 6 und § 37a JN sind in dieser Fassung auf Ersuchen anzuwenden, die nach dem 24. Mai 2018 gestellt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Die Übergangsbestimmungen stehen im RIS als Artikel der Änderungsgesetze (Art. 14 aus BGBl. I Nr. 30/2009, Art. 16 aus BGBl. I Nr. 52/2009, Art. 18 aus BGBl. I Nr. 75/2009, Art. 39 aus BGBl. I Nr. 111/2010, Art. 114 aus BGBl. I Nr. 32/2018). Das RIS führt Rechtsprechung dazu nicht unter diesen Artikeln, eine Abfrage unter „ZPO Art. 39“ und ähnlichen Normen ergäbe 0 Treffer, das hieße nicht ‚keine Rechtsprechung‘. Rechtsprechung zu diesen Übergangsbestimmungen wurde nicht gelesen. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil Rechtsprechung zu den Übergangsbestimmungen nicht abgefragt wurde (das heißt nicht, dass es keine gibt).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Zwei Artikel 16:** Das RIS führt zwei Dokumente ‚Art. 16‘ (aus BGBl. I Nr. 128/2004 und aus BGBl. I Nr. 52/2009). Die Schlüssel unterscheiden sie mit der Dokumentnummer (`art16@NOR40106077`); in diesem Modul steht der Art. 16 aus BGBl. I Nr. 52/2009, der Art. 16 aus 2004 steht in `Uebergang2002Bis2006`.
* **‚Nach dem 30. Juni 2009 angebracht‘ und ‚mit 1. Juli 2009 in Kraft‘ (Art. 14 Abs 2 Satz 2):** Das Inkrafttreten zählt am 1. Juli 2009, die Anwendung beginnt mit Anträgen ab demselben Tag, weil ‚nach dem 30. Juni‘ der 1. Juli ist.
* **Art. 16 Abs 12:** Das Inkrafttreten von §§ 93 und 371 ZPO am 1. Jänner 2010 und ihre Anwendung auf Schriftstücke, die nach dem 31. Dezember 2009 abgefertigt werden, sind getrennt geführt (`art16Abs12Satz1`, `art16Abs12Satz2`).
* **Art. 18 § 4 ‚vor dem Inkrafttreten‘:** Der Tag des Inkrafttretens steht in diesem Artikel nicht und ist Eingabe (`inkrafttretenAm`); der Beispielwert in den Sätzen ist nur ein Beispiel, kein Befund aus dem Text.
* **Art. 39 Abs 10 und 10a:** Für § 52 ZPO gilt der Stichtag 30. Juni 2011 (Abs 10), für § 54 Abs. 1a letzter Satz ZPO der 31. Dezember 2010 (Abs 10a); beide knüpfen an den Schluss der mündlichen Verhandlung erster Instanz an.
* **Art. 114 Satz 1:** Der Text nennt die Artikel ohne Nummer (‚(JN)‘) beziehungsweise mit einer Nummer, die das RIS in einer Anmerkung berichtigt (‚richtig Art. 106‘, ‚richtig Art. 113‘); das Modell hält die Angabe mit der RIS-Anmerkung wörtlich und prüft die Nummern nicht.
* **‚Soweit nichts anderes angeordnet ist‘ (Art. 14 Abs 1, Art. 16 Abs 1 Satz 1, Art. 39 Abs 1):** Ob eine andere Stelle etwas anderes anordnet, ist Eingabe (Wertung); wenn ja, sagt die Regel nichts.
* **‚Anmerkungen des RIS‘:** Die Sätze, die der Text nur als ‚Anm.: … betrifft andere Rechtsvorschriften‘ wiedergibt, sind nicht modelliert (siehe Nicht modelliert).

## Befunde

Das Modul `Uebergang2009Bis2018` bildet die Inkrafttretens- und Anwendungsregeln von fünf Änderungsgesetzen zur ZPO (2009 mit drei Gesetzen, 2010, 2018) mit dem Schema aus `UebergangRegel` ab; alle Sätze sind vollständig bewiesen. Zu jeder Regel zeigt ein Satz mit dem Namensteil ‚grenzen‘ den Stichtag beidseitig, jede genannte Bestimmung (bei Paragraphenbereichen beide Grenzen und die Nachbarn außerhalb), das Ereignis und eine fremde Bestimmung.

* **Anwendung nach Stichtag:** ‚nach dem 31. März 2009‘ (Art. 14), ‚nach dem 30. Juni 2009‘ (Art. 16 Abs 3, 4, 5, 8, 10, 11, 13 und Art. 14 Abs 2 Satz 2), ‚nach dem 31. Dezember 2009‘ (Art. 16 Abs 12 Satz 2, Art. 18 § 3), ‚nach dem 30. April 2011‘ und ‚nach dem 30. Juni 2011‘ (Art. 39) und die einzelnen Ereignisse (Entscheidung erster und zweiter Instanz, Klage oder Antrag, Schluss der mündlichen Verhandlung, Abfertigung, Schriftsatz, Versäumungsurteil, Ersuchen).
* **In Kraft:** Art. 14 Abs 1 und Abs 2 Satz 2, Art. 16 Abs 1 Satz 1 und Abs 12 Satz 1, Art. 39 Abs 1, 2, 3 und 4a, Art. 114 Satz 1 (Vorbehalt dort, wo der Text ‚soweit nichts anderes angeordnet ist‘ sagt).
* **Bisheriges Recht:** Art. 18 § 4 (Ehepakte, die vor dem Inkrafttreten geschlossen wurden; der Tag des Inkrafttretens ist Eingabe).

**Annahmen:**

* Kodierung: Die Rechtsfolge der Regel tritt ein = `besteht`; die Regel sagt nichts = ‚nicht geregelt‘ (kein Umkehrschluss).
* Die Daten sind gregorianische Kalendertage (Eingaben `KalenderTag`).
* Paragraphen der ZPO sind als Paragraphenbereiche aufgelöst (mit Buchstabenzusatz und Absatz), Feineres (‚§ 54 Abs. 1a letzter Satz‘, ‚§ 501 Abs. 1 letzter Satz‘) und Bestimmungen anderer Gesetze als Wortlaut der Angabe (`Bereich.stelle`).
* Rechtsprechung zu den Übergangsbestimmungen: nicht abgefragt.

## Mutationstest

Lauf am 19. Dezember 2026 (`-j 2`, Verzeichnis `~/scratch/mut/z18/`), Endstand nach dem Nachlauf: 216 Mutanten, 216 gültig, 216 getötet, 0 überlebt, 0 ungültig. Im ersten Lauf überlebten 8 Mutanten, die Grenzen von Paragraphenbereichen um eins verschoben, weil Überschneidungen mit anderen Angaben derselben Regel die Nachbarn verdeckten; seither prüft jeder Satz `…_grenzen` jede Angabe einzeln (über `Regel.bereiche`), und alle diese Mutanten werden getötet. Definitionen ohne Killer: keine. Sätze ohne brechenden Werkzeug-Mutanten: `u0918_art18p4_grenzen`, `art18_abs4_beispiele` (die Definition `art18p4` hat keinen gültigen Werkzeug-Mutanten) und `u0918_stichtage_gueltig` (prüft nur die Gültigkeit der aufgezählten Kalendertage). Für `art18p4` fünf Handmutanten (Fenster `vor` gegen `nach` und `ab`, Wirkung, Ereignis, Zusatz), alle getötet. Handmutanten laufen über ein Skript außerhalb des Repositorys (`~/scratch/z18/handmut.py`, Kopien in `~/scratch/mut/z18/hand/`), ohne Protokoll im Repository.

## Nicht modelliert

Nicht abgebildet sind die Anmerkungen des RIS zu Übergangsregeln anderer Rechtsvorschriften, die Geschlechtsklausel (Art. 18 § 1) und die Vollziehungsklausel (Art. 14 Abs 4).
* @nicht-modelliert art14/abs2/satz3: Anmerkung des RIS: Der Absatz 3 betrifft andere Rechtsvorschriften; keine Bestimmung der ZPO.
* @nicht-modelliert art14/abs4: Vollziehungsklausel (Betrauung der Bundesministerin für Justiz); keine Verfahrensfolge und kein Stichtag.
* @nicht-modelliert art16@NOR40106077/abs1/satz2: Anmerkung des RIS: Der Absatz 2 betrifft andere Rechtsvorschriften; keine Bestimmung der ZPO.
* @nicht-modelliert art16@NOR40106077/abs5/satz2: Anmerkung des RIS (im Text abgebrochen): Die Absätze 6 und 7 betreffen andere Rechtsvorschriften; keine Bestimmung der ZPO.
* @nicht-modelliert art16@NOR40106077/abs5/satz3: Fortsetzung der Anmerkung des RIS zu den Absätzen 6 und 7 (andere Rechtsvorschriften); keine Bestimmung der ZPO.
* @nicht-modelliert art16@NOR40106077/abs8/satz2: Anmerkung des RIS: Der Absatz 9 betrifft andere Rechtsvorschrift; keine Bestimmung der ZPO.
* @nicht-modelliert art18p1/t1: Geschlechtsklausel (die gewählte Form gilt für beide Geschlechter); keine Verfahrensfolge und kein Stichtag.
* @nicht-modelliert art39/abs3/satz2: Anmerkung des RIS: Der Absatz 4 betrifft andere Rechtsvorschrift; keine Bestimmung der ZPO.
* @nicht-modelliert art39/abs4a/satz2: Anmerkung des RIS: Die Absätze 5 bis 7 betreffen andere Rechtsvorschriften; keine Bestimmung der ZPO.
* @nicht-modelliert art39/abs8/satz2: Anmerkung des RIS: Der Absatz 9 betrifft andere Rechtsvorschrift; keine Bestimmung der ZPO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 14, 16, 18, 39 und 114 ZPO (Übergangsbestimmungen 2009 bis 2018) | `u0918_art14Abs2Satz2Anwendung_grenzen`, `u0918_art16Abs12Satz2_grenzen`, `u0918_art18p3_grenzen`, `u0918_art18p4_grenzen`, `u0918_art39Abs10a_grenzen`, `u0918_art114Satz2_grenzen`, `art18_abs4_beispiele`, `art39_abs10_und_10a_beispiele`

namespace AustrianLawLean.ZPO.Uebergang2009Bis2018

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel

/-! ## Regeln -/

/-- **Art 14 Abs 1 (BGBl. I Nr. 30/2009):** Die Art. I, II, III, VIII und X des Bundesgesetzes treten, soweit nichts anderes angeordnet ist, mit 1. April 2009 in Kraft: `besteht` (in Kraft) am oder nach dem 1. 4. 2009, wenn nichts anderes angeordnet ist (Wertung `nein`); ordnet eine andere Stelle etwas anderes an (`ja`), sagt der Absatz nichts; davor ‚nicht geregelt‘.
    * @key art14/abs1 -/
def art14Abs1 : Regel :=
  { novelle := "BGBl. I Nr. 30/2009", ereignis := .stichtag, fenster := .ab ⟨2009, 4, 1⟩,
    art := .anordnung, zusatz := .vorbehalt, wirkung := .inKraft,
    bereiche :=
      [Bereich.stelle "BGBl. I Nr. 30/2009" "Art. I, II, III, VIII und X"] }

/-- **Art 14 Abs 2 Satz 1 (BGBl. I Nr. 30/2009):** Art. III Z 15 und 16 (§§ 521, 521a ZPO) sind anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. März 2009 liegt: `besteht` für Entscheidungen erster Instanz nach dem 31. 3. 2009; sonst ‚nicht geregelt‘.
    * @key art14/abs2/satz1 -/
def art14Abs2Satz1 : Regel :=
  { novelle := "BGBl. I Nr. 30/2009", ereignis := .entscheidungErsterInstanz, fenster := .nach ⟨2009, 3, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 521,
      Bereich.pz "ZPO" 521 "a"] }

/-- **Art 14 Abs 2 Satz 2, erster Teil (BGBl. I Nr. 30/2009):** Art. III Z 10 (§ 252 ZPO) tritt mit 1. Juli 2009 in Kraft: `besteht` (in Kraft) am oder nach dem 1. 7. 2009; davor ‚nicht geregelt‘.
    * @key art14/abs2/satz2 -/
def art14Abs2Satz2Inkraft : Regel :=
  { novelle := "BGBl. I Nr. 30/2009", ereignis := .stichtag, fenster := .ab ⟨2009, 7, 1⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .inKraft,
    bereiche :=
      [Bereich.p "ZPO" 252] }

/-- **Art 14 Abs 2 Satz 2, zweiter Teil (BGBl. I Nr. 30/2009):** § 252 Abs. 2 erster Satz und Abs. 3 ZPO sind auf Anträge anzuwenden, die nach dem 30. Juni 2009 bei Gericht eingelangt sind: `besteht` für Anträge, die nach dem 30. 6. 2009 eingelangt sind; sonst ‚nicht geregelt‘. Inkrafttreten (am 1. 7. 2009) und Anwendung (nach dem 30. 6. 2009) fallen auf denselben ersten Tag.
    * @key art14/abs2/satz2 -/
def art14Abs2Satz2Anwendung : Regel :=
  { novelle := "BGBl. I Nr. 30/2009", ereignis := .antragEingelangt, fenster := .nach ⟨2009, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.pars "ZPO" ⟨252, ""⟩ ⟨252, ""⟩ (some 3),
      Bereich.stelle "ZPO" "§ 252 Abs. 2 erster Satz"] }

/-- **Art 16 Abs 1 Satz 1 (BGBl. I Nr. 52/2009):** Die Art. 4, 5, 6, 7, 8, 10, 11, 12, 14 und 15 treten, soweit nichts anderes angeordnet ist, mit 1. Juli 2009 in Kraft: `besteht` (in Kraft) am oder nach dem 1. 7. 2009, wenn nichts anderes angeordnet ist (Wertung `nein`); ordnet eine andere Stelle etwas anderes an (`ja`), sagt der Satz nichts; davor ‚nicht geregelt‘.
    * @key art16@NOR40106077/abs1/satz1 -/
def art16Abs1Satz1 : Regel :=
  { novelle := "BGBl. I Nr. 52/2009", ereignis := .stichtag, fenster := .ab ⟨2009, 7, 1⟩,
    art := .anordnung, zusatz := .vorbehalt, wirkung := .inKraft,
    bereiche :=
      [Bereich.stelle "BGBl. I Nr. 52/2009" "Art. 4, 5, 6, 7, 8, 10, 11, 12, 14 und 15"] }

/-- **Art 16 Abs 3 (BGBl. I Nr. 52/2009):** Art. 15 Z 14, 15, 16 und 18 lit. b (§§ 480, 483, 492 und 501 Abs. 1 letzter Satz ZPO) in der Fassung des Bundesgesetzes ist anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 30. Juni 2009 liegt: `besteht` für Entscheidungen erster Instanz nach dem 30. 6. 2009; sonst ‚nicht geregelt‘.
    * @key art16@NOR40106077/abs3 -/
def art16Abs3 : Regel :=
  { novelle := "BGBl. I Nr. 52/2009", ereignis := .entscheidungErsterInstanz, fenster := .nach ⟨2009, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 480,
      Bereich.p "ZPO" 483,
      Bereich.p "ZPO" 492,
      Bereich.stelle "ZPO" "§ 501 Abs. 1 letzter Satz"] }

/-- **Art 16 Abs 4 (BGBl. I Nr. 52/2009):** Art. 5 Z 1 und 2 (§§ 62 und 63 AußStrG) und Art. 16 Z 17, 19, 20, 21 und 24 (§§ 500, 502, 505, 508 und 528 ZPO) in der Fassung des Bundesgesetzes sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 30. Juni 2009 liegt: `besteht` für Entscheidungen zweiter Instanz nach dem 30. 6. 2009; sonst ‚nicht geregelt‘.
    * @key art16@NOR40106077/abs4 -/
def art16Abs4 : Regel :=
  { novelle := "BGBl. I Nr. 52/2009", ereignis := .entscheidungZweiterInstanz, fenster := .nach ⟨2009, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "AußStrG" "§§ 62 und 63",
      Bereich.p "ZPO" 500,
      Bereich.p "ZPO" 502,
      Bereich.p "ZPO" 505,
      Bereich.p "ZPO" 508,
      Bereich.p "ZPO" 528] }

/-- **Art 16 Abs 5 Satz 1 (BGBl. I Nr. 52/2009):** Art. 5 Z 3 und 4 (§§ 101 und 162 AußStrG), Art. 12 Z 1, 2 und 3 (§§ 7a, 56 und 60 JN), Art. 6 Z 1 (§ 54b EO) und Art. 15 Z 1, 2 und 9 (§§ 27, 29 und 244 ZPO) in der Fassung des Bundesgesetzes sind auf Verfahren anzuwenden, in denen die Klage oder der verfahrenseinleitende Antrag nach dem 30. Juni 2009 bei Gericht angebracht wurde: `besteht` für Klagen oder Anträge nach dem 30. 6. 2009; sonst ‚nicht geregelt‘.
    * @key art16@NOR40106077/abs5/satz1 -/
def art16Abs5Satz1 : Regel :=
  { novelle := "BGBl. I Nr. 52/2009", ereignis := .klageAngebracht, fenster := .nach ⟨2009, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "AußStrG" "§§ 101 und 162",
      Bereich.stelle "JN" "§§ 7a, 56 und 60",
      Bereich.stelle "EO" "§ 54b",
      Bereich.p "ZPO" 27,
      Bereich.p "ZPO" 29,
      Bereich.p "ZPO" 244] }

/-- **Art 16 Abs 8 Satz 1 (BGBl. I Nr. 52/2009):** Art. 6 Z 3 (§ 66 EO) und Art. 15 Z 11, 13, 18 lit. a, 22 und 23 (§§ 332, 440, 501 Abs. 1 erster Satz, 517 und 518 ZPO) in der Fassung des Bundesgesetzes sind anzuwenden, wenn das Datum der Entscheidung der ersten Instanz nach dem 30. Juni 2009 liegt: `besteht` für Entscheidungen erster Instanz nach dem 30. 6. 2009; sonst ‚nicht geregelt‘.
    * @key art16@NOR40106077/abs8/satz1 -/
def art16Abs8Satz1 : Regel :=
  { novelle := "BGBl. I Nr. 52/2009", ereignis := .entscheidungErsterInstanz, fenster := .nach ⟨2009, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "EO" "§ 66",
      Bereich.p "ZPO" 332,
      Bereich.p "ZPO" 440,
      Bereich.p "ZPO" 517,
      Bereich.p "ZPO" 518,
      Bereich.stelle "ZPO" "§ 501 Abs. 1 erster Satz"] }

/-- **Art 16 Abs 10 (BGBl. I Nr. 52/2009):** Art. 15 Z 2a (§ 54 ZPO) in der Fassung des Bundesgesetzes ist auf Verfahren anzuwenden, in denen der Schluss der mündlichen Verhandlung erster Instanz nach dem 30. Juni 2009 liegt: `besteht` für Verfahren mit Schluss der mündlichen Verhandlung erster Instanz nach dem 30. 6. 2009; sonst ‚nicht geregelt‘.
    * @key art16@NOR40106077/abs10 -/
def art16Abs10 : Regel :=
  { novelle := "BGBl. I Nr. 52/2009", ereignis := .schlussMuendlicheVerhandlung, fenster := .nach ⟨2009, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 54] }

/-- **Art 16 Abs 11 (BGBl. I Nr. 52/2009):** Art. 15 Z 3 (§ 63 ZPO) in der Fassung des Bundesgesetzes ist anzuwenden, wenn der Antrag auf Bewilligung der Verfahrenshilfe nach dem 30. Juni 2009 gestellt wird: `besteht` für Anträge nach dem 30. 6. 2009; sonst ‚nicht geregelt‘.
    * @key art16@NOR40106077/abs11 -/
def art16Abs11 : Regel :=
  { novelle := "BGBl. I Nr. 52/2009", ereignis := .antragGestellt, fenster := .nach ⟨2009, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 63] }

/-- **Art 16 Abs 12 Satz 1 (BGBl. I Nr. 52/2009):** Art. 15 Z 4 und 12 (§§ 93 und 371 ZPO) treten mit 1. Jänner 2010 in Kraft: `besteht` (in Kraft) am oder nach dem 1. 1. 2010; davor ‚nicht geregelt‘.
    * @key art16@NOR40106077/abs12/satz1 -/
def art16Abs12Satz1 : Regel :=
  { novelle := "BGBl. I Nr. 52/2009", ereignis := .stichtag, fenster := .ab ⟨2010, 1, 1⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .inKraft,
    bereiche :=
      [Bereich.p "ZPO" 93,
      Bereich.p "ZPO" 371] }

/-- **Art 16 Abs 12 Satz 2 (BGBl. I Nr. 52/2009):** Die §§ 93 und 371 ZPO sind in der Fassung des Bundesgesetzes anzuwenden, wenn das zuzustellende Schriftstück nach dem 31. Dezember 2009 abgefertigt wird: `besteht` für Schriftstücke, die nach dem 31. 12. 2009 abgefertigt werden; sonst ‚nicht geregelt‘.
    * @key art16@NOR40106077/abs12/satz2 -/
def art16Abs12Satz2 : Regel :=
  { novelle := "BGBl. I Nr. 52/2009", ereignis := .schriftstueckAbgefertigt, fenster := .nach ⟨2009, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 93,
      Bereich.p "ZPO" 371] }

/-- **Art 16 Abs 13 (BGBl. I Nr. 52/2009):** Art. 15 Z 5 (§ 106 ZPO) in der Fassung des Bundesgesetzes ist anzuwenden, wenn das zuzustellende Schriftstück nach dem 30. Juni 2009 abgefertigt wird: `besteht` für Schriftstücke, die nach dem 30. 6. 2009 abgefertigt werden; sonst ‚nicht geregelt‘.
    * @key art16@NOR40106077/abs13 -/
def art16Abs13 : Regel :=
  { novelle := "BGBl. I Nr. 52/2009", ereignis := .schriftstueckAbgefertigt, fenster := .nach ⟨2009, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 106] }

/-- **Art 18 § 3 (BGBl. I Nr. 75/2009):** § 181 ABGB, § 95 AußStrG, die §§ 82, 87, 97 und 98 EheG sowie § 460 ZPO sind in der Fassung des Bundesgesetzes anzuwenden, wenn der verfahrenseinleitende Antrag oder die Klage nach dem 31. Dezember 2009 bei Gericht eingebracht wird: `besteht` für Klagen oder Anträge nach dem 31. 12. 2009; sonst ‚nicht geregelt‘.
    * @key art18p3/t1 -/
def art18p3 : Regel :=
  { novelle := "BGBl. I Nr. 75/2009", ereignis := .klageAngebracht, fenster := .nach ⟨2009, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "ABGB" "§ 181",
      Bereich.stelle "AußStrG" "§ 95",
      Bereich.stelle "EheG" "§§ 82, 87, 97 und 98",
      Bereich.p "ZPO" 460] }

/-- **Art 18 § 4 (BGBl. I Nr. 75/2009):** Auf vor dem Inkrafttreten des Bundesgesetzes geschlossene Ehepakte sind die bisher geltenden Bestimmungen weiter anzuwenden: `besteht` (bisheriges Recht anzuwenden) für Ehepakte, die vor dem Tag des Inkrafttretens geschlossen wurden; sonst ‚nicht geregelt‘. Der Tag des Inkrafttretens steht in diesem Artikel nicht und ist Eingabe (Parameter `inkrafttretenAm`). Der Text nennt die bisher geltenden Bestimmungen nicht einzeln, das Modell hält die Angabe wörtlich.
    * @key art18p4/t1 -/
def art18p4 (inkrafttretenAm : Datum) : Regel :=
  { novelle := "BGBl. I Nr. 75/2009", ereignis := .ehepaktGeschlossen, fenster := .vor inkrafttretenAm,
    art := .anordnung, zusatz := .keiner, wirkung := .bisherigesRechtAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. I Nr. 75/2009" "die bisher geltenden Bestimmungen über Ehepakte"] }

/-- **Art 39 Abs 1 (BGBl. I Nr. 111/2010):** Art. 16, 20, 26, 27, 37 und 38 (Baurechtsgesetz, FMedG, JN, NO, WEG 2002, ZPO) treten, soweit im Folgenden nichts anderes angeordnet ist, mit 1. Mai 2011 in Kraft: `besteht` (in Kraft) am oder nach dem 1. 5. 2011, wenn nichts anderes angeordnet ist (Wertung `nein`); ordnet ein anderer Absatz etwas anderes an (`ja`), sagt der Absatz nichts; davor ‚nicht geregelt‘.
    * @key art39/abs1 -/
def art39Abs1 : Regel :=
  { novelle := "BGBl. I Nr. 111/2010", ereignis := .stichtag, fenster := .ab ⟨2011, 5, 1⟩,
    art := .anordnung, zusatz := .vorbehalt, wirkung := .inKraft,
    bereiche :=
      [Bereich.stelle "BGBl. I Nr. 111/2010" "Art. 16, 20, 26, 27, 37 und 38"] }

/-- **Art 39 Abs 2 (BGBl. I Nr. 111/2010):** Art. 21 Z 2 bis 4 (§§ 20, 39 und 64 GebAG) und Art. 38 Z 2 lit. b und c (§ 54 Abs. 1a vorletzter und letzter Satz ZPO) treten mit 1. Jänner 2011 in Kraft: `besteht` (in Kraft) am oder nach dem 1. 1. 2011; davor ‚nicht geregelt‘.
    * @key art39/abs2 -/
def art39Abs2 : Regel :=
  { novelle := "BGBl. I Nr. 111/2010", ereignis := .stichtag, fenster := .ab ⟨2011, 1, 1⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .inKraft,
    bereiche :=
      [Bereich.stelle "GebAG" "§§ 20, 39 und 64",
      Bereich.stelle "ZPO" "§ 54 Abs. 1a vorletzter und letzter Satz"] }

/-- **Art 39 Abs 3 Satz 1 (BGBl. I Nr. 111/2010):** Art. 21 Z 1 (§ 1 GebAG) tritt mit 1. Juli 2011 in Kraft: `besteht` (in Kraft) am oder nach dem 1. 7. 2011; davor ‚nicht geregelt‘.
    * @key art39/abs3/satz1 -/
def art39Abs3Satz1 : Regel :=
  { novelle := "BGBl. I Nr. 111/2010", ereignis := .stichtag, fenster := .ab ⟨2011, 7, 1⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .inKraft,
    bereiche :=
      [Bereich.stelle "GebAG" "§ 1"] }

/-- **Art 39 Abs 4a Satz 1 (BGBl. I Nr. 111/2010):** Art. 38 Z 1, 3, 5 und 16b (§§ 52, 86a, 92 und 469 Abs. 3 ZPO) tritt mit 1. Juli 2011 in Kraft: `besteht` (in Kraft) am oder nach dem 1. 7. 2011; davor ‚nicht geregelt‘.
    * @key art39/abs4a/satz1 -/
def art39Abs4aSatz1 : Regel :=
  { novelle := "BGBl. I Nr. 111/2010", ereignis := .stichtag, fenster := .ab ⟨2011, 7, 1⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .inKraft,
    bereiche :=
      [Bereich.p "ZPO" 52,
      Bereich.pz "ZPO" 86 "a",
      Bereich.p "ZPO" 92,
      Bereich.pars "ZPO" ⟨469, ""⟩ ⟨469, ""⟩ (some 3)] }

/-- **Art 39 Abs 8 Satz 1 (BGBl. I Nr. 111/2010):** Art. 26 Z 1 (§ 8a JN) und Art. 38 Z 12 bis 15, 16 lit. a und 17 bis 20 (§§ 461, 465, 467, 468, 469 Abs. 1, 473a, 517, 520 und 521a ZPO) in der Fassung des Bundesgesetzes sind anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 30. April 2011 liegt: `besteht` für Entscheidungen erster Instanz nach dem 30. 4. 2011; sonst ‚nicht geregelt‘.
    * @key art39/abs8/satz1 -/
def art39Abs8Satz1 : Regel :=
  { novelle := "BGBl. I Nr. 111/2010", ereignis := .entscheidungErsterInstanz, fenster := .nach ⟨2011, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "JN" "§ 8a",
      Bereich.p "ZPO" 461,
      Bereich.p "ZPO" 465,
      Bereich.p "ZPO" 467,
      Bereich.p "ZPO" 468,
      Bereich.pars "ZPO" ⟨469, ""⟩ ⟨469, ""⟩ (some 1),
      Bereich.pz "ZPO" 473 "a",
      Bereich.p "ZPO" 517,
      Bereich.p "ZPO" 520,
      Bereich.pz "ZPO" 521 "a"] }

/-- **Art 39 Abs 10 (BGBl. I Nr. 111/2010):** Art. 38 Z 1 (§ 52 ZPO) ist in der Fassung des Bundesgesetzes in Verfahren anzuwenden, in denen der Schluss der mündlichen Verhandlung erster Instanz nach dem 30. Juni 2011 liegt: `besteht` für Verfahren mit Schluss der mündlichen Verhandlung erster Instanz nach dem 30. 6. 2011; sonst ‚nicht geregelt‘.
    * @key art39/abs10 -/
def art39Abs10 : Regel :=
  { novelle := "BGBl. I Nr. 111/2010", ereignis := .schlussMuendlicheVerhandlung, fenster := .nach ⟨2011, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 52] }

/-- **Art 39 Abs 10a (BGBl. I Nr. 111/2010):** Art. 38 Z 2 lit. c (§ 54 Abs. 1a letzter Satz ZPO) in der Fassung des Bundesgesetzes ist in Verfahren anzuwenden, in denen der Schluss der mündlichen Verhandlung erster Instanz nach dem 31. Dezember 2010 liegt: `besteht` für Verfahren mit Schluss der mündlichen Verhandlung erster Instanz nach dem 31. 12. 2010; sonst ‚nicht geregelt‘.
    * @key art39/abs10a -/
def art39Abs10a : Regel :=
  { novelle := "BGBl. I Nr. 111/2010", ereignis := .schlussMuendlicheVerhandlung, fenster := .nach ⟨2010, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "ZPO" "§ 54 Abs. 1a letzter Satz"] }

/-- **Art 39 Abs 11 (BGBl. I Nr. 111/2010):** Art. 38 Z 5 (§ 92 ZPO) in der Fassung des Bundesgesetzes ist anzuwenden, wenn die Klage nach dem 30. Juni 2011 bei Gericht angebracht wird: `besteht` für Klagen nach dem 30. 6. 2011; sonst ‚nicht geregelt‘.
    * @key art39/abs11 -/
def art39Abs11 : Regel :=
  { novelle := "BGBl. I Nr. 111/2010", ereignis := .klageAngebracht, fenster := .nach ⟨2011, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 92] }

/-- **Art 39 Abs 12 (BGBl. I Nr. 111/2010):** Art. 38 Z 3 (§ 86a ZPO) in der Fassung des Bundesgesetzes ist auf Schriftsätze anzuwenden, die nach dem 30. Juni 2011 bei Gericht angebracht werden: `besteht` für Schriftsätze nach dem 30. 6. 2011; sonst ‚nicht geregelt‘.
    * @key art39/abs12 -/
def art39Abs12 : Regel :=
  { novelle := "BGBl. I Nr. 111/2010", ereignis := .schriftsatzAngebracht, fenster := .nach ⟨2011, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.pz "ZPO" 86 "a"] }

/-- **Art 39 Abs 13 (BGBl. I Nr. 111/2010):** Art. 38 Z 16 lit. b (§ 469 Abs. 3 ZPO) in der Fassung des Bundesgesetzes ist anzuwenden, wenn das Datum des Versäumungsurteils nach dem 30. Juni 2011 liegt: `besteht` für Versäumungsurteile nach dem 30. 6. 2011; sonst ‚nicht geregelt‘.
    * @key art39/abs13 -/
def art39Abs13 : Regel :=
  { novelle := "BGBl. I Nr. 111/2010", ereignis := .versaeumungsurteil, fenster := .nach ⟨2011, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.pars "ZPO" ⟨469, ""⟩ ⟨469, ""⟩ (some 3)] }

/-- **Art 114 Satz 1 (BGBl. I Nr. 32/2018):** Art. (JN) (RIS-Anmerkung: richtig Art. 106) und Art. 114 (ZPO) (RIS-Anmerkung: richtig Art. 113) in der Fassung des Materien-Datenschutz-Anpassungsgesetzes 2018 treten mit 25. Mai 2018 in Kraft: `besteht` (in Kraft) am oder nach dem 25. 5. 2018; davor ‚nicht geregelt‘.
    * @key art114/t1/satz1 -/
def art114Satz1 : Regel :=
  { novelle := "BGBl. I Nr. 32/2018", ereignis := .stichtag, fenster := .ab ⟨2018, 5, 25⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .inKraft,
    bereiche :=
      [Bereich.stelle "BGBl. I Nr. 32/2018" "Art. (JN) (RIS-Anm.: richtig Art. 106)",
      Bereich.stelle "BGBl. I Nr. 32/2018" "Art. 114 (ZPO) (RIS-Anm.: richtig Art. 113)"] }

/-- **Art 114 Satz 2 (BGBl. I Nr. 32/2018):** § 37 Abs. 6 und § 37a JN sind in dieser Fassung auf Ersuchen anzuwenden, die nach dem 24. Mai 2018 gestellt werden: `besteht` für Ersuchen nach dem 24. 5. 2018; sonst ‚nicht geregelt‘.
    * @key art114/t1/satz2 -/
def art114Satz2 : Regel :=
  { novelle := "BGBl. I Nr. 32/2018", ereignis := .ersuchenGestellt, fenster := .nach ⟨2018, 5, 24⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "JN" "§ 37 Abs. 6",
      Bereich.stelle "JN" "§ 37a"] }

/-! ## Beispiele und Sätze -/

/-- Grenzfälle zu Art 14 Abs 1 (BGBl. I Nr. 30/2009): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art14Abs1_grenzen :
    art14Abs1.geltung (.stelle "BGBl. I Nr. 30/2009" "Art. I, II, III, VIII und X") .stichtag (kt 2009 3 31) .nein = .nichtGeregelt ∧
    art14Abs1.geltung (.stelle "BGBl. I Nr. 30/2009" "Art. I, II, III, VIII und X") .stichtag (kt 2009 4 1) .nein = .besteht ∧
    art14Abs1.folge (.stelle "BGBl. I Nr. 30/2009" "Art. I, II, III, VIII und X") .stichtag (kt 2009 4 1) .nein = some .inKraft ∧
    art14Abs1.folge (.stelle "BGBl. I Nr. 30/2009" "Art. I, II, III, VIII und X") .stichtag (kt 2009 3 31) .nein = none ∧
    art14Abs1.geltung (.stelle "BGBl. I Nr. 30/2009" "Art. I, II, III, VIII und X") .stichtag (kt 2009 4 1) .nein = .besteht ∧
    art14Abs1.geltung (.stelle "BGBl. I Nr. 30/2009" "Art. I, II, III, VIII und X") .klageEingelangt (kt 2009 4 1) .nein = .nichtGeregelt ∧
    art14Abs1.geltung (.stelle "BGBl. I Nr. 30/2009" "Art. I, II, III, VIII und X") .stichtag (kt 2009 4 1) .ja = .nichtGeregelt ∧
    art14Abs1.geltung (.stelle "BGBl. I Nr. 30/2009" "Art. I, II, III, VIII und X") .stichtag (kt 2009 4 1) .offen = .offen ∧
    art14Abs1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2009 4 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 14 Abs 2 Satz 1 (BGBl. I Nr. 30/2009): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art14Abs2Satz1_grenzen :
    art14Abs2Satz1.geltung (zpo 521) .entscheidungErsterInstanz (kt 2009 3 31) .nein = .nichtGeregelt ∧
    art14Abs2Satz1.geltung (zpo 521) .entscheidungErsterInstanz (kt 2009 4 1) .nein = .besteht ∧
    art14Abs2Satz1.folge (zpo 521) .entscheidungErsterInstanz (kt 2009 4 1) .nein = some .neueFassungAnzuwenden ∧
    art14Abs2Satz1.folge (zpo 521) .entscheidungErsterInstanz (kt 2009 3 31) .nein = none ∧
    art14Abs2Satz1.geltung (zpo 521) .entscheidungErsterInstanz (kt 2009 4 1) .nein = .besteht ∧
    art14Abs2Satz1.geltung (zpoZ 521 "a") .entscheidungErsterInstanz (kt 2009 4 1) .nein = .besteht ∧
    art14Abs2Satz1.geltung (zpo 521) .klageEingelangt (kt 2009 4 1) .nein = .nichtGeregelt ∧
    (art14Abs2Satz1.bereiche.getD 0 (.ganz "")).erfasst (zpo 521) = true ∧
    (art14Abs2Satz1.bereiche.getD 0 (.ganz "")).erfasst (zpo 521) = true ∧
    (art14Abs2Satz1.bereiche.getD 0 (.ganz "")).erfasst (zpo 520) = false ∧
    (art14Abs2Satz1.bereiche.getD 0 (.ganz "")).erfasst (zpo 522) = false ∧
    (art14Abs2Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpoZ 521 "a") = true ∧
    (art14Abs2Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpoZ 521 "a") = true ∧
    (art14Abs2Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 521) = false ∧
    (art14Abs2Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 522) = false ∧
    art14Abs2Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungErsterInstanz (kt 2009 4 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 14 Abs 2 Satz 2, erster Teil (BGBl. I Nr. 30/2009): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art14Abs2Satz2Inkraft_grenzen :
    art14Abs2Satz2Inkraft.geltung (zpo 252) .stichtag (kt 2009 6 30) .nein = .nichtGeregelt ∧
    art14Abs2Satz2Inkraft.geltung (zpo 252) .stichtag (kt 2009 7 1) .nein = .besteht ∧
    art14Abs2Satz2Inkraft.folge (zpo 252) .stichtag (kt 2009 7 1) .nein = some .inKraft ∧
    art14Abs2Satz2Inkraft.folge (zpo 252) .stichtag (kt 2009 6 30) .nein = none ∧
    art14Abs2Satz2Inkraft.geltung (zpo 252) .stichtag (kt 2009 7 1) .nein = .besteht ∧
    art14Abs2Satz2Inkraft.geltung (zpo 252) .klageEingelangt (kt 2009 7 1) .nein = .nichtGeregelt ∧
    (art14Abs2Satz2Inkraft.bereiche.getD 0 (.ganz "")).erfasst (zpo 252) = true ∧
    (art14Abs2Satz2Inkraft.bereiche.getD 0 (.ganz "")).erfasst (zpo 252) = true ∧
    (art14Abs2Satz2Inkraft.bereiche.getD 0 (.ganz "")).erfasst (zpo 251) = false ∧
    (art14Abs2Satz2Inkraft.bereiche.getD 0 (.ganz "")).erfasst (zpo 253) = false ∧
    art14Abs2Satz2Inkraft.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2009 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 14 Abs 2 Satz 2, zweiter Teil (BGBl. I Nr. 30/2009): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art14Abs2Satz2Anwendung_grenzen :
    art14Abs2Satz2Anwendung.geltung (zpoAbs 252 3) .antragEingelangt (kt 2009 6 30) .nein = .nichtGeregelt ∧
    art14Abs2Satz2Anwendung.geltung (zpoAbs 252 3) .antragEingelangt (kt 2009 7 1) .nein = .besteht ∧
    art14Abs2Satz2Anwendung.folge (zpoAbs 252 3) .antragEingelangt (kt 2009 7 1) .nein = some .neueFassungAnzuwenden ∧
    art14Abs2Satz2Anwendung.folge (zpoAbs 252 3) .antragEingelangt (kt 2009 6 30) .nein = none ∧
    art14Abs2Satz2Anwendung.geltung (zpoAbs 252 3) .antragEingelangt (kt 2009 7 1) .nein = .besteht ∧
    art14Abs2Satz2Anwendung.geltung (.stelle "ZPO" "§ 252 Abs. 2 erster Satz") .antragEingelangt (kt 2009 7 1) .nein = .besteht ∧
    art14Abs2Satz2Anwendung.geltung (zpoAbs 252 4) .antragEingelangt (kt 2009 7 1) .nein = .nichtGeregelt ∧
    art14Abs2Satz2Anwendung.geltung (zpo 252) .antragEingelangt (kt 2009 7 1) .nein = .nichtGeregelt ∧
    art14Abs2Satz2Anwendung.geltung (zpoAbs 252 3) .klageEingelangt (kt 2009 7 1) .nein = .nichtGeregelt ∧
    (art14Abs2Satz2Anwendung.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 252 3) = true ∧
    (art14Abs2Satz2Anwendung.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 252 3) = true ∧
    (art14Abs2Satz2Anwendung.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 251 3) = false ∧
    (art14Abs2Satz2Anwendung.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 253 3) = false ∧
    (art14Abs2Satz2Anwendung.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 252 4) = false ∧
    (art14Abs2Satz2Anwendung.bereiche.getD 0 (.ganz "")).erfasst (zpo 252) = false ∧
    art14Abs2Satz2Anwendung.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .antragEingelangt (kt 2009 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 16 Abs 1 Satz 1 (BGBl. I Nr. 52/2009): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art16Abs1Satz1_grenzen :
    art16Abs1Satz1.geltung (.stelle "BGBl. I Nr. 52/2009" "Art. 4, 5, 6, 7, 8, 10, 11, 12, 14 und 15") .stichtag (kt 2009 6 30) .nein = .nichtGeregelt ∧
    art16Abs1Satz1.geltung (.stelle "BGBl. I Nr. 52/2009" "Art. 4, 5, 6, 7, 8, 10, 11, 12, 14 und 15") .stichtag (kt 2009 7 1) .nein = .besteht ∧
    art16Abs1Satz1.folge (.stelle "BGBl. I Nr. 52/2009" "Art. 4, 5, 6, 7, 8, 10, 11, 12, 14 und 15") .stichtag (kt 2009 7 1) .nein = some .inKraft ∧
    art16Abs1Satz1.folge (.stelle "BGBl. I Nr. 52/2009" "Art. 4, 5, 6, 7, 8, 10, 11, 12, 14 und 15") .stichtag (kt 2009 6 30) .nein = none ∧
    art16Abs1Satz1.geltung (.stelle "BGBl. I Nr. 52/2009" "Art. 4, 5, 6, 7, 8, 10, 11, 12, 14 und 15") .stichtag (kt 2009 7 1) .nein = .besteht ∧
    art16Abs1Satz1.geltung (.stelle "BGBl. I Nr. 52/2009" "Art. 4, 5, 6, 7, 8, 10, 11, 12, 14 und 15") .klageEingelangt (kt 2009 7 1) .nein = .nichtGeregelt ∧
    art16Abs1Satz1.geltung (.stelle "BGBl. I Nr. 52/2009" "Art. 4, 5, 6, 7, 8, 10, 11, 12, 14 und 15") .stichtag (kt 2009 7 1) .ja = .nichtGeregelt ∧
    art16Abs1Satz1.geltung (.stelle "BGBl. I Nr. 52/2009" "Art. 4, 5, 6, 7, 8, 10, 11, 12, 14 und 15") .stichtag (kt 2009 7 1) .offen = .offen ∧
    art16Abs1Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2009 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 16 Abs 3 (BGBl. I Nr. 52/2009): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art16Abs3_grenzen :
    art16Abs3.geltung (zpo 480) .entscheidungErsterInstanz (kt 2009 6 30) .nein = .nichtGeregelt ∧
    art16Abs3.geltung (zpo 480) .entscheidungErsterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs3.folge (zpo 480) .entscheidungErsterInstanz (kt 2009 7 1) .nein = some .neueFassungAnzuwenden ∧
    art16Abs3.folge (zpo 480) .entscheidungErsterInstanz (kt 2009 6 30) .nein = none ∧
    art16Abs3.geltung (zpo 480) .entscheidungErsterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs3.geltung (zpo 483) .entscheidungErsterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs3.geltung (zpo 492) .entscheidungErsterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs3.geltung (.stelle "ZPO" "§ 501 Abs. 1 letzter Satz") .entscheidungErsterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs3.geltung (zpo 480) .klageEingelangt (kt 2009 7 1) .nein = .nichtGeregelt ∧
    (art16Abs3.bereiche.getD 0 (.ganz "")).erfasst (zpo 480) = true ∧
    (art16Abs3.bereiche.getD 0 (.ganz "")).erfasst (zpo 480) = true ∧
    (art16Abs3.bereiche.getD 0 (.ganz "")).erfasst (zpo 479) = false ∧
    (art16Abs3.bereiche.getD 0 (.ganz "")).erfasst (zpo 481) = false ∧
    (art16Abs3.bereiche.getD 1 (.ganz "")).erfasst (zpo 483) = true ∧
    (art16Abs3.bereiche.getD 1 (.ganz "")).erfasst (zpo 483) = true ∧
    (art16Abs3.bereiche.getD 1 (.ganz "")).erfasst (zpo 482) = false ∧
    (art16Abs3.bereiche.getD 1 (.ganz "")).erfasst (zpo 484) = false ∧
    (art16Abs3.bereiche.getD 2 (.ganz "")).erfasst (zpo 492) = true ∧
    (art16Abs3.bereiche.getD 2 (.ganz "")).erfasst (zpo 492) = true ∧
    (art16Abs3.bereiche.getD 2 (.ganz "")).erfasst (zpo 491) = false ∧
    (art16Abs3.bereiche.getD 2 (.ganz "")).erfasst (zpo 493) = false ∧
    art16Abs3.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungErsterInstanz (kt 2009 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 16 Abs 4 (BGBl. I Nr. 52/2009) (Teil 1 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art16Abs4_grenzen :
    art16Abs4.geltung (.stelle "AußStrG" "§§ 62 und 63") .entscheidungZweiterInstanz (kt 2009 6 30) .nein = .nichtGeregelt ∧
    art16Abs4.geltung (.stelle "AußStrG" "§§ 62 und 63") .entscheidungZweiterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs4.folge (.stelle "AußStrG" "§§ 62 und 63") .entscheidungZweiterInstanz (kt 2009 7 1) .nein = some .neueFassungAnzuwenden ∧
    art16Abs4.folge (.stelle "AußStrG" "§§ 62 und 63") .entscheidungZweiterInstanz (kt 2009 6 30) .nein = none ∧
    art16Abs4.geltung (.stelle "AußStrG" "§§ 62 und 63") .entscheidungZweiterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs4.geltung (zpo 500) .entscheidungZweiterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs4.geltung (zpo 502) .entscheidungZweiterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs4.geltung (zpo 505) .entscheidungZweiterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs4.geltung (zpo 508) .entscheidungZweiterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs4.geltung (zpo 528) .entscheidungZweiterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs4.geltung (.stelle "AußStrG" "§§ 62 und 63") .klageEingelangt (kt 2009 7 1) .nein = .nichtGeregelt ∧
    (art16Abs4.bereiche.getD 1 (.ganz "")).erfasst (zpo 500) = true ∧
    (art16Abs4.bereiche.getD 1 (.ganz "")).erfasst (zpo 500) = true ∧
    (art16Abs4.bereiche.getD 1 (.ganz "")).erfasst (zpo 499) = false ∧
    (art16Abs4.bereiche.getD 1 (.ganz "")).erfasst (zpo 501) = false ∧
    (art16Abs4.bereiche.getD 2 (.ganz "")).erfasst (zpo 502) = true ∧
    (art16Abs4.bereiche.getD 2 (.ganz "")).erfasst (zpo 502) = true ∧
    (art16Abs4.bereiche.getD 2 (.ganz "")).erfasst (zpo 501) = false ∧
    (art16Abs4.bereiche.getD 2 (.ganz "")).erfasst (zpo 503) = false ∧
    (art16Abs4.bereiche.getD 3 (.ganz "")).erfasst (zpo 505) = true ∧
    (art16Abs4.bereiche.getD 3 (.ganz "")).erfasst (zpo 505) = true ∧
    (art16Abs4.bereiche.getD 3 (.ganz "")).erfasst (zpo 504) = false ∧
    (art16Abs4.bereiche.getD 3 (.ganz "")).erfasst (zpo 506) = false ∧
    (art16Abs4.bereiche.getD 4 (.ganz "")).erfasst (zpo 508) = true := by decide

/-- Grenzfälle zu Art 16 Abs 4 (BGBl. I Nr. 52/2009) (Teil 2 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art16Abs4_grenzen2 :
    (art16Abs4.bereiche.getD 4 (.ganz "")).erfasst (zpo 508) = true ∧
    (art16Abs4.bereiche.getD 4 (.ganz "")).erfasst (zpo 507) = false ∧
    (art16Abs4.bereiche.getD 4 (.ganz "")).erfasst (zpo 509) = false ∧
    (art16Abs4.bereiche.getD 5 (.ganz "")).erfasst (zpo 528) = true ∧
    (art16Abs4.bereiche.getD 5 (.ganz "")).erfasst (zpo 528) = true ∧
    (art16Abs4.bereiche.getD 5 (.ganz "")).erfasst (zpo 527) = false ∧
    (art16Abs4.bereiche.getD 5 (.ganz "")).erfasst (zpo 529) = false ∧
    art16Abs4.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungZweiterInstanz (kt 2009 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 16 Abs 5 Satz 1 (BGBl. I Nr. 52/2009): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art16Abs5Satz1_grenzen :
    art16Abs5Satz1.geltung (.stelle "AußStrG" "§§ 101 und 162") .klageAngebracht (kt 2009 6 30) .nein = .nichtGeregelt ∧
    art16Abs5Satz1.geltung (.stelle "AußStrG" "§§ 101 und 162") .klageAngebracht (kt 2009 7 1) .nein = .besteht ∧
    art16Abs5Satz1.folge (.stelle "AußStrG" "§§ 101 und 162") .klageAngebracht (kt 2009 7 1) .nein = some .neueFassungAnzuwenden ∧
    art16Abs5Satz1.folge (.stelle "AußStrG" "§§ 101 und 162") .klageAngebracht (kt 2009 6 30) .nein = none ∧
    art16Abs5Satz1.geltung (.stelle "AußStrG" "§§ 101 und 162") .klageAngebracht (kt 2009 7 1) .nein = .besteht ∧
    art16Abs5Satz1.geltung (.stelle "JN" "§§ 7a, 56 und 60") .klageAngebracht (kt 2009 7 1) .nein = .besteht ∧
    art16Abs5Satz1.geltung (.stelle "EO" "§ 54b") .klageAngebracht (kt 2009 7 1) .nein = .besteht ∧
    art16Abs5Satz1.geltung (zpo 27) .klageAngebracht (kt 2009 7 1) .nein = .besteht ∧
    art16Abs5Satz1.geltung (zpo 29) .klageAngebracht (kt 2009 7 1) .nein = .besteht ∧
    art16Abs5Satz1.geltung (zpo 244) .klageAngebracht (kt 2009 7 1) .nein = .besteht ∧
    art16Abs5Satz1.geltung (.stelle "AußStrG" "§§ 101 und 162") .klageEingelangt (kt 2009 7 1) .nein = .nichtGeregelt ∧
    (art16Abs5Satz1.bereiche.getD 3 (.ganz "")).erfasst (zpo 27) = true ∧
    (art16Abs5Satz1.bereiche.getD 3 (.ganz "")).erfasst (zpo 27) = true ∧
    (art16Abs5Satz1.bereiche.getD 3 (.ganz "")).erfasst (zpo 26) = false ∧
    (art16Abs5Satz1.bereiche.getD 3 (.ganz "")).erfasst (zpo 28) = false ∧
    (art16Abs5Satz1.bereiche.getD 4 (.ganz "")).erfasst (zpo 29) = true ∧
    (art16Abs5Satz1.bereiche.getD 4 (.ganz "")).erfasst (zpo 29) = true ∧
    (art16Abs5Satz1.bereiche.getD 4 (.ganz "")).erfasst (zpo 28) = false ∧
    (art16Abs5Satz1.bereiche.getD 4 (.ganz "")).erfasst (zpo 30) = false ∧
    (art16Abs5Satz1.bereiche.getD 5 (.ganz "")).erfasst (zpo 244) = true ∧
    (art16Abs5Satz1.bereiche.getD 5 (.ganz "")).erfasst (zpo 244) = true ∧
    (art16Abs5Satz1.bereiche.getD 5 (.ganz "")).erfasst (zpo 243) = false ∧
    (art16Abs5Satz1.bereiche.getD 5 (.ganz "")).erfasst (zpo 245) = false ∧
    art16Abs5Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageAngebracht (kt 2009 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 16 Abs 8 Satz 1 (BGBl. I Nr. 52/2009) (Teil 1 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art16Abs8Satz1_grenzen :
    art16Abs8Satz1.geltung (.stelle "EO" "§ 66") .entscheidungErsterInstanz (kt 2009 6 30) .nein = .nichtGeregelt ∧
    art16Abs8Satz1.geltung (.stelle "EO" "§ 66") .entscheidungErsterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs8Satz1.folge (.stelle "EO" "§ 66") .entscheidungErsterInstanz (kt 2009 7 1) .nein = some .neueFassungAnzuwenden ∧
    art16Abs8Satz1.folge (.stelle "EO" "§ 66") .entscheidungErsterInstanz (kt 2009 6 30) .nein = none ∧
    art16Abs8Satz1.geltung (.stelle "EO" "§ 66") .entscheidungErsterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs8Satz1.geltung (zpo 332) .entscheidungErsterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs8Satz1.geltung (zpo 440) .entscheidungErsterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs8Satz1.geltung (zpo 517) .entscheidungErsterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs8Satz1.geltung (zpo 518) .entscheidungErsterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs8Satz1.geltung (.stelle "ZPO" "§ 501 Abs. 1 erster Satz") .entscheidungErsterInstanz (kt 2009 7 1) .nein = .besteht ∧
    art16Abs8Satz1.geltung (.stelle "EO" "§ 66") .klageEingelangt (kt 2009 7 1) .nein = .nichtGeregelt ∧
    (art16Abs8Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 332) = true ∧
    (art16Abs8Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 332) = true ∧
    (art16Abs8Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 331) = false ∧
    (art16Abs8Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 333) = false ∧
    (art16Abs8Satz1.bereiche.getD 2 (.ganz "")).erfasst (zpo 440) = true ∧
    (art16Abs8Satz1.bereiche.getD 2 (.ganz "")).erfasst (zpo 440) = true ∧
    (art16Abs8Satz1.bereiche.getD 2 (.ganz "")).erfasst (zpo 439) = false ∧
    (art16Abs8Satz1.bereiche.getD 2 (.ganz "")).erfasst (zpo 441) = false ∧
    (art16Abs8Satz1.bereiche.getD 3 (.ganz "")).erfasst (zpo 517) = true ∧
    (art16Abs8Satz1.bereiche.getD 3 (.ganz "")).erfasst (zpo 517) = true ∧
    (art16Abs8Satz1.bereiche.getD 3 (.ganz "")).erfasst (zpo 516) = false ∧
    (art16Abs8Satz1.bereiche.getD 3 (.ganz "")).erfasst (zpo 518) = false ∧
    (art16Abs8Satz1.bereiche.getD 4 (.ganz "")).erfasst (zpo 518) = true := by decide

/-- Grenzfälle zu Art 16 Abs 8 Satz 1 (BGBl. I Nr. 52/2009) (Teil 2 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art16Abs8Satz1_grenzen2 :
    (art16Abs8Satz1.bereiche.getD 4 (.ganz "")).erfasst (zpo 518) = true ∧
    (art16Abs8Satz1.bereiche.getD 4 (.ganz "")).erfasst (zpo 517) = false ∧
    (art16Abs8Satz1.bereiche.getD 4 (.ganz "")).erfasst (zpo 519) = false ∧
    art16Abs8Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungErsterInstanz (kt 2009 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 16 Abs 10 (BGBl. I Nr. 52/2009): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art16Abs10_grenzen :
    art16Abs10.geltung (zpo 54) .schlussMuendlicheVerhandlung (kt 2009 6 30) .nein = .nichtGeregelt ∧
    art16Abs10.geltung (zpo 54) .schlussMuendlicheVerhandlung (kt 2009 7 1) .nein = .besteht ∧
    art16Abs10.folge (zpo 54) .schlussMuendlicheVerhandlung (kt 2009 7 1) .nein = some .neueFassungAnzuwenden ∧
    art16Abs10.folge (zpo 54) .schlussMuendlicheVerhandlung (kt 2009 6 30) .nein = none ∧
    art16Abs10.geltung (zpo 54) .schlussMuendlicheVerhandlung (kt 2009 7 1) .nein = .besteht ∧
    art16Abs10.geltung (zpo 54) .klageEingelangt (kt 2009 7 1) .nein = .nichtGeregelt ∧
    (art16Abs10.bereiche.getD 0 (.ganz "")).erfasst (zpo 54) = true ∧
    (art16Abs10.bereiche.getD 0 (.ganz "")).erfasst (zpo 54) = true ∧
    (art16Abs10.bereiche.getD 0 (.ganz "")).erfasst (zpo 53) = false ∧
    (art16Abs10.bereiche.getD 0 (.ganz "")).erfasst (zpo 55) = false ∧
    art16Abs10.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .schlussMuendlicheVerhandlung (kt 2009 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 16 Abs 11 (BGBl. I Nr. 52/2009): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art16Abs11_grenzen :
    art16Abs11.geltung (zpo 63) .antragGestellt (kt 2009 6 30) .nein = .nichtGeregelt ∧
    art16Abs11.geltung (zpo 63) .antragGestellt (kt 2009 7 1) .nein = .besteht ∧
    art16Abs11.folge (zpo 63) .antragGestellt (kt 2009 7 1) .nein = some .neueFassungAnzuwenden ∧
    art16Abs11.folge (zpo 63) .antragGestellt (kt 2009 6 30) .nein = none ∧
    art16Abs11.geltung (zpo 63) .antragGestellt (kt 2009 7 1) .nein = .besteht ∧
    art16Abs11.geltung (zpo 63) .klageEingelangt (kt 2009 7 1) .nein = .nichtGeregelt ∧
    (art16Abs11.bereiche.getD 0 (.ganz "")).erfasst (zpo 63) = true ∧
    (art16Abs11.bereiche.getD 0 (.ganz "")).erfasst (zpo 63) = true ∧
    (art16Abs11.bereiche.getD 0 (.ganz "")).erfasst (zpo 62) = false ∧
    (art16Abs11.bereiche.getD 0 (.ganz "")).erfasst (zpo 64) = false ∧
    art16Abs11.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .antragGestellt (kt 2009 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 16 Abs 12 Satz 1 (BGBl. I Nr. 52/2009): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art16Abs12Satz1_grenzen :
    art16Abs12Satz1.geltung (zpo 93) .stichtag (kt 2009 12 31) .nein = .nichtGeregelt ∧
    art16Abs12Satz1.geltung (zpo 93) .stichtag (kt 2010 1 1) .nein = .besteht ∧
    art16Abs12Satz1.folge (zpo 93) .stichtag (kt 2010 1 1) .nein = some .inKraft ∧
    art16Abs12Satz1.folge (zpo 93) .stichtag (kt 2009 12 31) .nein = none ∧
    art16Abs12Satz1.geltung (zpo 93) .stichtag (kt 2010 1 1) .nein = .besteht ∧
    art16Abs12Satz1.geltung (zpo 371) .stichtag (kt 2010 1 1) .nein = .besteht ∧
    art16Abs12Satz1.geltung (zpo 93) .klageEingelangt (kt 2010 1 1) .nein = .nichtGeregelt ∧
    (art16Abs12Satz1.bereiche.getD 0 (.ganz "")).erfasst (zpo 93) = true ∧
    (art16Abs12Satz1.bereiche.getD 0 (.ganz "")).erfasst (zpo 93) = true ∧
    (art16Abs12Satz1.bereiche.getD 0 (.ganz "")).erfasst (zpo 92) = false ∧
    (art16Abs12Satz1.bereiche.getD 0 (.ganz "")).erfasst (zpo 94) = false ∧
    (art16Abs12Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 371) = true ∧
    (art16Abs12Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 371) = true ∧
    (art16Abs12Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 370) = false ∧
    (art16Abs12Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 372) = false ∧
    art16Abs12Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2010 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 16 Abs 12 Satz 2 (BGBl. I Nr. 52/2009): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art16Abs12Satz2_grenzen :
    art16Abs12Satz2.geltung (zpo 93) .schriftstueckAbgefertigt (kt 2009 12 31) .nein = .nichtGeregelt ∧
    art16Abs12Satz2.geltung (zpo 93) .schriftstueckAbgefertigt (kt 2010 1 1) .nein = .besteht ∧
    art16Abs12Satz2.folge (zpo 93) .schriftstueckAbgefertigt (kt 2010 1 1) .nein = some .neueFassungAnzuwenden ∧
    art16Abs12Satz2.folge (zpo 93) .schriftstueckAbgefertigt (kt 2009 12 31) .nein = none ∧
    art16Abs12Satz2.geltung (zpo 93) .schriftstueckAbgefertigt (kt 2010 1 1) .nein = .besteht ∧
    art16Abs12Satz2.geltung (zpo 371) .schriftstueckAbgefertigt (kt 2010 1 1) .nein = .besteht ∧
    art16Abs12Satz2.geltung (zpo 93) .klageEingelangt (kt 2010 1 1) .nein = .nichtGeregelt ∧
    (art16Abs12Satz2.bereiche.getD 0 (.ganz "")).erfasst (zpo 93) = true ∧
    (art16Abs12Satz2.bereiche.getD 0 (.ganz "")).erfasst (zpo 93) = true ∧
    (art16Abs12Satz2.bereiche.getD 0 (.ganz "")).erfasst (zpo 92) = false ∧
    (art16Abs12Satz2.bereiche.getD 0 (.ganz "")).erfasst (zpo 94) = false ∧
    (art16Abs12Satz2.bereiche.getD 1 (.ganz "")).erfasst (zpo 371) = true ∧
    (art16Abs12Satz2.bereiche.getD 1 (.ganz "")).erfasst (zpo 371) = true ∧
    (art16Abs12Satz2.bereiche.getD 1 (.ganz "")).erfasst (zpo 370) = false ∧
    (art16Abs12Satz2.bereiche.getD 1 (.ganz "")).erfasst (zpo 372) = false ∧
    art16Abs12Satz2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .schriftstueckAbgefertigt (kt 2010 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 16 Abs 13 (BGBl. I Nr. 52/2009): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art16Abs13_grenzen :
    art16Abs13.geltung (zpo 106) .schriftstueckAbgefertigt (kt 2009 6 30) .nein = .nichtGeregelt ∧
    art16Abs13.geltung (zpo 106) .schriftstueckAbgefertigt (kt 2009 7 1) .nein = .besteht ∧
    art16Abs13.folge (zpo 106) .schriftstueckAbgefertigt (kt 2009 7 1) .nein = some .neueFassungAnzuwenden ∧
    art16Abs13.folge (zpo 106) .schriftstueckAbgefertigt (kt 2009 6 30) .nein = none ∧
    art16Abs13.geltung (zpo 106) .schriftstueckAbgefertigt (kt 2009 7 1) .nein = .besteht ∧
    art16Abs13.geltung (zpo 106) .klageEingelangt (kt 2009 7 1) .nein = .nichtGeregelt ∧
    (art16Abs13.bereiche.getD 0 (.ganz "")).erfasst (zpo 106) = true ∧
    (art16Abs13.bereiche.getD 0 (.ganz "")).erfasst (zpo 106) = true ∧
    (art16Abs13.bereiche.getD 0 (.ganz "")).erfasst (zpo 105) = false ∧
    (art16Abs13.bereiche.getD 0 (.ganz "")).erfasst (zpo 107) = false ∧
    art16Abs13.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .schriftstueckAbgefertigt (kt 2009 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 18 § 3 (BGBl. I Nr. 75/2009): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art18p3_grenzen :
    art18p3.geltung (.stelle "ABGB" "§ 181") .klageAngebracht (kt 2009 12 31) .nein = .nichtGeregelt ∧
    art18p3.geltung (.stelle "ABGB" "§ 181") .klageAngebracht (kt 2010 1 1) .nein = .besteht ∧
    art18p3.folge (.stelle "ABGB" "§ 181") .klageAngebracht (kt 2010 1 1) .nein = some .neueFassungAnzuwenden ∧
    art18p3.folge (.stelle "ABGB" "§ 181") .klageAngebracht (kt 2009 12 31) .nein = none ∧
    art18p3.geltung (.stelle "ABGB" "§ 181") .klageAngebracht (kt 2010 1 1) .nein = .besteht ∧
    art18p3.geltung (.stelle "AußStrG" "§ 95") .klageAngebracht (kt 2010 1 1) .nein = .besteht ∧
    art18p3.geltung (.stelle "EheG" "§§ 82, 87, 97 und 98") .klageAngebracht (kt 2010 1 1) .nein = .besteht ∧
    art18p3.geltung (zpo 460) .klageAngebracht (kt 2010 1 1) .nein = .besteht ∧
    art18p3.geltung (.stelle "ABGB" "§ 181") .klageEingelangt (kt 2010 1 1) .nein = .nichtGeregelt ∧
    (art18p3.bereiche.getD 3 (.ganz "")).erfasst (zpo 460) = true ∧
    (art18p3.bereiche.getD 3 (.ganz "")).erfasst (zpo 460) = true ∧
    (art18p3.bereiche.getD 3 (.ganz "")).erfasst (zpo 459) = false ∧
    (art18p3.bereiche.getD 3 (.ganz "")).erfasst (zpo 461) = false ∧
    art18p3.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageAngebracht (kt 2010 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 18 § 4 (BGBl. I Nr. 75/2009): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art18p4_grenzen :
    (art18p4 ⟨2010, 1, 1⟩).geltung (.stelle "BGBl. I Nr. 75/2009" "die bisher geltenden Bestimmungen über Ehepakte") .ehepaktGeschlossen (kt 2009 12 31) .nein = .besteht ∧
    (art18p4 ⟨2010, 1, 1⟩).geltung (.stelle "BGBl. I Nr. 75/2009" "die bisher geltenden Bestimmungen über Ehepakte") .ehepaktGeschlossen (kt 2010 1 1) .nein = .nichtGeregelt ∧
    (art18p4 ⟨2010, 1, 1⟩).folge (.stelle "BGBl. I Nr. 75/2009" "die bisher geltenden Bestimmungen über Ehepakte") .ehepaktGeschlossen (kt 2009 12 31) .nein = some .bisherigesRechtAnzuwenden ∧
    (art18p4 ⟨2010, 1, 1⟩).folge (.stelle "BGBl. I Nr. 75/2009" "die bisher geltenden Bestimmungen über Ehepakte") .ehepaktGeschlossen (kt 2010 1 1) .nein = none ∧
    (art18p4 ⟨2010, 1, 1⟩).geltung (.stelle "BGBl. I Nr. 75/2009" "die bisher geltenden Bestimmungen über Ehepakte") .ehepaktGeschlossen (kt 2009 12 31) .nein = .besteht ∧
    (art18p4 ⟨2010, 1, 1⟩).geltung (.stelle "BGBl. I Nr. 75/2009" "die bisher geltenden Bestimmungen über Ehepakte") .klageEingelangt (kt 2009 12 31) .nein = .nichtGeregelt ∧
    (art18p4 ⟨2010, 1, 1⟩).geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .ehepaktGeschlossen (kt 2010 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 39 Abs 1 (BGBl. I Nr. 111/2010): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art39Abs1_grenzen :
    art39Abs1.geltung (.stelle "BGBl. I Nr. 111/2010" "Art. 16, 20, 26, 27, 37 und 38") .stichtag (kt 2011 4 30) .nein = .nichtGeregelt ∧
    art39Abs1.geltung (.stelle "BGBl. I Nr. 111/2010" "Art. 16, 20, 26, 27, 37 und 38") .stichtag (kt 2011 5 1) .nein = .besteht ∧
    art39Abs1.folge (.stelle "BGBl. I Nr. 111/2010" "Art. 16, 20, 26, 27, 37 und 38") .stichtag (kt 2011 5 1) .nein = some .inKraft ∧
    art39Abs1.folge (.stelle "BGBl. I Nr. 111/2010" "Art. 16, 20, 26, 27, 37 und 38") .stichtag (kt 2011 4 30) .nein = none ∧
    art39Abs1.geltung (.stelle "BGBl. I Nr. 111/2010" "Art. 16, 20, 26, 27, 37 und 38") .stichtag (kt 2011 5 1) .nein = .besteht ∧
    art39Abs1.geltung (.stelle "BGBl. I Nr. 111/2010" "Art. 16, 20, 26, 27, 37 und 38") .klageEingelangt (kt 2011 5 1) .nein = .nichtGeregelt ∧
    art39Abs1.geltung (.stelle "BGBl. I Nr. 111/2010" "Art. 16, 20, 26, 27, 37 und 38") .stichtag (kt 2011 5 1) .ja = .nichtGeregelt ∧
    art39Abs1.geltung (.stelle "BGBl. I Nr. 111/2010" "Art. 16, 20, 26, 27, 37 und 38") .stichtag (kt 2011 5 1) .offen = .offen ∧
    art39Abs1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2011 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 39 Abs 2 (BGBl. I Nr. 111/2010): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art39Abs2_grenzen :
    art39Abs2.geltung (.stelle "GebAG" "§§ 20, 39 und 64") .stichtag (kt 2010 12 31) .nein = .nichtGeregelt ∧
    art39Abs2.geltung (.stelle "GebAG" "§§ 20, 39 und 64") .stichtag (kt 2011 1 1) .nein = .besteht ∧
    art39Abs2.folge (.stelle "GebAG" "§§ 20, 39 und 64") .stichtag (kt 2011 1 1) .nein = some .inKraft ∧
    art39Abs2.folge (.stelle "GebAG" "§§ 20, 39 und 64") .stichtag (kt 2010 12 31) .nein = none ∧
    art39Abs2.geltung (.stelle "GebAG" "§§ 20, 39 und 64") .stichtag (kt 2011 1 1) .nein = .besteht ∧
    art39Abs2.geltung (.stelle "ZPO" "§ 54 Abs. 1a vorletzter und letzter Satz") .stichtag (kt 2011 1 1) .nein = .besteht ∧
    art39Abs2.geltung (.stelle "GebAG" "§§ 20, 39 und 64") .klageEingelangt (kt 2011 1 1) .nein = .nichtGeregelt ∧
    art39Abs2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2011 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 39 Abs 3 Satz 1 (BGBl. I Nr. 111/2010): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art39Abs3Satz1_grenzen :
    art39Abs3Satz1.geltung (.stelle "GebAG" "§ 1") .stichtag (kt 2011 6 30) .nein = .nichtGeregelt ∧
    art39Abs3Satz1.geltung (.stelle "GebAG" "§ 1") .stichtag (kt 2011 7 1) .nein = .besteht ∧
    art39Abs3Satz1.folge (.stelle "GebAG" "§ 1") .stichtag (kt 2011 7 1) .nein = some .inKraft ∧
    art39Abs3Satz1.folge (.stelle "GebAG" "§ 1") .stichtag (kt 2011 6 30) .nein = none ∧
    art39Abs3Satz1.geltung (.stelle "GebAG" "§ 1") .stichtag (kt 2011 7 1) .nein = .besteht ∧
    art39Abs3Satz1.geltung (.stelle "GebAG" "§ 1") .klageEingelangt (kt 2011 7 1) .nein = .nichtGeregelt ∧
    art39Abs3Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2011 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 39 Abs 4a Satz 1 (BGBl. I Nr. 111/2010) (Teil 1 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art39Abs4aSatz1_grenzen :
    art39Abs4aSatz1.geltung (zpo 52) .stichtag (kt 2011 6 30) .nein = .nichtGeregelt ∧
    art39Abs4aSatz1.geltung (zpo 52) .stichtag (kt 2011 7 1) .nein = .besteht ∧
    art39Abs4aSatz1.folge (zpo 52) .stichtag (kt 2011 7 1) .nein = some .inKraft ∧
    art39Abs4aSatz1.folge (zpo 52) .stichtag (kt 2011 6 30) .nein = none ∧
    art39Abs4aSatz1.geltung (zpo 52) .stichtag (kt 2011 7 1) .nein = .besteht ∧
    art39Abs4aSatz1.geltung (zpoZ 86 "a") .stichtag (kt 2011 7 1) .nein = .besteht ∧
    art39Abs4aSatz1.geltung (zpo 92) .stichtag (kt 2011 7 1) .nein = .besteht ∧
    art39Abs4aSatz1.geltung (zpoAbs 469 3) .stichtag (kt 2011 7 1) .nein = .besteht ∧
    art39Abs4aSatz1.geltung (zpoAbs 469 4) .stichtag (kt 2011 7 1) .nein = .nichtGeregelt ∧
    art39Abs4aSatz1.geltung (zpo 469) .stichtag (kt 2011 7 1) .nein = .nichtGeregelt ∧
    art39Abs4aSatz1.geltung (zpo 52) .klageEingelangt (kt 2011 7 1) .nein = .nichtGeregelt ∧
    (art39Abs4aSatz1.bereiche.getD 0 (.ganz "")).erfasst (zpo 52) = true ∧
    (art39Abs4aSatz1.bereiche.getD 0 (.ganz "")).erfasst (zpo 52) = true ∧
    (art39Abs4aSatz1.bereiche.getD 0 (.ganz "")).erfasst (zpo 51) = false ∧
    (art39Abs4aSatz1.bereiche.getD 0 (.ganz "")).erfasst (zpo 53) = false ∧
    (art39Abs4aSatz1.bereiche.getD 1 (.ganz "")).erfasst (zpoZ 86 "a") = true ∧
    (art39Abs4aSatz1.bereiche.getD 1 (.ganz "")).erfasst (zpoZ 86 "a") = true ∧
    (art39Abs4aSatz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 86) = false ∧
    (art39Abs4aSatz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 87) = false ∧
    (art39Abs4aSatz1.bereiche.getD 2 (.ganz "")).erfasst (zpo 92) = true ∧
    (art39Abs4aSatz1.bereiche.getD 2 (.ganz "")).erfasst (zpo 92) = true ∧
    (art39Abs4aSatz1.bereiche.getD 2 (.ganz "")).erfasst (zpo 91) = false ∧
    (art39Abs4aSatz1.bereiche.getD 2 (.ganz "")).erfasst (zpo 93) = false ∧
    (art39Abs4aSatz1.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 469 3) = true := by decide

/-- Grenzfälle zu Art 39 Abs 4a Satz 1 (BGBl. I Nr. 111/2010) (Teil 2 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art39Abs4aSatz1_grenzen2 :
    (art39Abs4aSatz1.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 469 3) = true ∧
    (art39Abs4aSatz1.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 468 3) = false ∧
    (art39Abs4aSatz1.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 470 3) = false ∧
    (art39Abs4aSatz1.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 469 4) = false ∧
    (art39Abs4aSatz1.bereiche.getD 3 (.ganz "")).erfasst (zpo 469) = false ∧
    art39Abs4aSatz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2011 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 39 Abs 8 Satz 1 (BGBl. I Nr. 111/2010) (Teil 1 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art39Abs8Satz1_grenzen :
    art39Abs8Satz1.geltung (.stelle "JN" "§ 8a") .entscheidungErsterInstanz (kt 2011 4 30) .nein = .nichtGeregelt ∧
    art39Abs8Satz1.geltung (.stelle "JN" "§ 8a") .entscheidungErsterInstanz (kt 2011 5 1) .nein = .besteht ∧
    art39Abs8Satz1.folge (.stelle "JN" "§ 8a") .entscheidungErsterInstanz (kt 2011 5 1) .nein = some .neueFassungAnzuwenden ∧
    art39Abs8Satz1.folge (.stelle "JN" "§ 8a") .entscheidungErsterInstanz (kt 2011 4 30) .nein = none ∧
    art39Abs8Satz1.geltung (.stelle "JN" "§ 8a") .entscheidungErsterInstanz (kt 2011 5 1) .nein = .besteht ∧
    art39Abs8Satz1.geltung (zpo 461) .entscheidungErsterInstanz (kt 2011 5 1) .nein = .besteht ∧
    art39Abs8Satz1.geltung (zpo 465) .entscheidungErsterInstanz (kt 2011 5 1) .nein = .besteht ∧
    art39Abs8Satz1.geltung (zpo 467) .entscheidungErsterInstanz (kt 2011 5 1) .nein = .besteht ∧
    art39Abs8Satz1.geltung (zpo 468) .entscheidungErsterInstanz (kt 2011 5 1) .nein = .besteht ∧
    art39Abs8Satz1.geltung (zpoAbs 469 1) .entscheidungErsterInstanz (kt 2011 5 1) .nein = .besteht ∧
    art39Abs8Satz1.geltung (zpoZ 473 "a") .entscheidungErsterInstanz (kt 2011 5 1) .nein = .besteht ∧
    art39Abs8Satz1.geltung (zpo 517) .entscheidungErsterInstanz (kt 2011 5 1) .nein = .besteht ∧
    art39Abs8Satz1.geltung (zpo 520) .entscheidungErsterInstanz (kt 2011 5 1) .nein = .besteht ∧
    art39Abs8Satz1.geltung (zpoZ 521 "a") .entscheidungErsterInstanz (kt 2011 5 1) .nein = .besteht ∧
    art39Abs8Satz1.geltung (zpoAbs 469 2) .entscheidungErsterInstanz (kt 2011 5 1) .nein = .nichtGeregelt ∧
    art39Abs8Satz1.geltung (zpo 469) .entscheidungErsterInstanz (kt 2011 5 1) .nein = .nichtGeregelt ∧
    art39Abs8Satz1.geltung (.stelle "JN" "§ 8a") .klageEingelangt (kt 2011 5 1) .nein = .nichtGeregelt ∧
    (art39Abs8Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 461) = true ∧
    (art39Abs8Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 461) = true ∧
    (art39Abs8Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 460) = false ∧
    (art39Abs8Satz1.bereiche.getD 1 (.ganz "")).erfasst (zpo 462) = false ∧
    (art39Abs8Satz1.bereiche.getD 2 (.ganz "")).erfasst (zpo 465) = true ∧
    (art39Abs8Satz1.bereiche.getD 2 (.ganz "")).erfasst (zpo 465) = true ∧
    (art39Abs8Satz1.bereiche.getD 2 (.ganz "")).erfasst (zpo 464) = false := by decide

/-- Grenzfälle zu Art 39 Abs 8 Satz 1 (BGBl. I Nr. 111/2010) (Teil 2 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art39Abs8Satz1_grenzen2 :
    (art39Abs8Satz1.bereiche.getD 2 (.ganz "")).erfasst (zpo 466) = false ∧
    (art39Abs8Satz1.bereiche.getD 3 (.ganz "")).erfasst (zpo 467) = true ∧
    (art39Abs8Satz1.bereiche.getD 3 (.ganz "")).erfasst (zpo 467) = true ∧
    (art39Abs8Satz1.bereiche.getD 3 (.ganz "")).erfasst (zpo 466) = false ∧
    (art39Abs8Satz1.bereiche.getD 3 (.ganz "")).erfasst (zpo 468) = false ∧
    (art39Abs8Satz1.bereiche.getD 4 (.ganz "")).erfasst (zpo 468) = true ∧
    (art39Abs8Satz1.bereiche.getD 4 (.ganz "")).erfasst (zpo 468) = true ∧
    (art39Abs8Satz1.bereiche.getD 4 (.ganz "")).erfasst (zpo 467) = false ∧
    (art39Abs8Satz1.bereiche.getD 4 (.ganz "")).erfasst (zpo 469) = false ∧
    (art39Abs8Satz1.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 469 1) = true ∧
    (art39Abs8Satz1.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 469 1) = true ∧
    (art39Abs8Satz1.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 468 1) = false ∧
    (art39Abs8Satz1.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 470 1) = false ∧
    (art39Abs8Satz1.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 469 2) = false ∧
    (art39Abs8Satz1.bereiche.getD 5 (.ganz "")).erfasst (zpo 469) = false ∧
    (art39Abs8Satz1.bereiche.getD 6 (.ganz "")).erfasst (zpoZ 473 "a") = true ∧
    (art39Abs8Satz1.bereiche.getD 6 (.ganz "")).erfasst (zpoZ 473 "a") = true ∧
    (art39Abs8Satz1.bereiche.getD 6 (.ganz "")).erfasst (zpo 473) = false ∧
    (art39Abs8Satz1.bereiche.getD 6 (.ganz "")).erfasst (zpo 474) = false ∧
    (art39Abs8Satz1.bereiche.getD 7 (.ganz "")).erfasst (zpo 517) = true ∧
    (art39Abs8Satz1.bereiche.getD 7 (.ganz "")).erfasst (zpo 517) = true ∧
    (art39Abs8Satz1.bereiche.getD 7 (.ganz "")).erfasst (zpo 516) = false ∧
    (art39Abs8Satz1.bereiche.getD 7 (.ganz "")).erfasst (zpo 518) = false ∧
    (art39Abs8Satz1.bereiche.getD 8 (.ganz "")).erfasst (zpo 520) = true := by decide

/-- Grenzfälle zu Art 39 Abs 8 Satz 1 (BGBl. I Nr. 111/2010) (Teil 3 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art39Abs8Satz1_grenzen3 :
    (art39Abs8Satz1.bereiche.getD 8 (.ganz "")).erfasst (zpo 520) = true ∧
    (art39Abs8Satz1.bereiche.getD 8 (.ganz "")).erfasst (zpo 519) = false ∧
    (art39Abs8Satz1.bereiche.getD 8 (.ganz "")).erfasst (zpo 521) = false ∧
    (art39Abs8Satz1.bereiche.getD 9 (.ganz "")).erfasst (zpoZ 521 "a") = true ∧
    (art39Abs8Satz1.bereiche.getD 9 (.ganz "")).erfasst (zpoZ 521 "a") = true ∧
    (art39Abs8Satz1.bereiche.getD 9 (.ganz "")).erfasst (zpo 521) = false ∧
    (art39Abs8Satz1.bereiche.getD 9 (.ganz "")).erfasst (zpo 522) = false ∧
    art39Abs8Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungErsterInstanz (kt 2011 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 39 Abs 10 (BGBl. I Nr. 111/2010): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art39Abs10_grenzen :
    art39Abs10.geltung (zpo 52) .schlussMuendlicheVerhandlung (kt 2011 6 30) .nein = .nichtGeregelt ∧
    art39Abs10.geltung (zpo 52) .schlussMuendlicheVerhandlung (kt 2011 7 1) .nein = .besteht ∧
    art39Abs10.folge (zpo 52) .schlussMuendlicheVerhandlung (kt 2011 7 1) .nein = some .neueFassungAnzuwenden ∧
    art39Abs10.folge (zpo 52) .schlussMuendlicheVerhandlung (kt 2011 6 30) .nein = none ∧
    art39Abs10.geltung (zpo 52) .schlussMuendlicheVerhandlung (kt 2011 7 1) .nein = .besteht ∧
    art39Abs10.geltung (zpo 52) .klageEingelangt (kt 2011 7 1) .nein = .nichtGeregelt ∧
    (art39Abs10.bereiche.getD 0 (.ganz "")).erfasst (zpo 52) = true ∧
    (art39Abs10.bereiche.getD 0 (.ganz "")).erfasst (zpo 52) = true ∧
    (art39Abs10.bereiche.getD 0 (.ganz "")).erfasst (zpo 51) = false ∧
    (art39Abs10.bereiche.getD 0 (.ganz "")).erfasst (zpo 53) = false ∧
    art39Abs10.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .schlussMuendlicheVerhandlung (kt 2011 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 39 Abs 10a (BGBl. I Nr. 111/2010): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art39Abs10a_grenzen :
    art39Abs10a.geltung (.stelle "ZPO" "§ 54 Abs. 1a letzter Satz") .schlussMuendlicheVerhandlung (kt 2010 12 31) .nein = .nichtGeregelt ∧
    art39Abs10a.geltung (.stelle "ZPO" "§ 54 Abs. 1a letzter Satz") .schlussMuendlicheVerhandlung (kt 2011 1 1) .nein = .besteht ∧
    art39Abs10a.folge (.stelle "ZPO" "§ 54 Abs. 1a letzter Satz") .schlussMuendlicheVerhandlung (kt 2011 1 1) .nein = some .neueFassungAnzuwenden ∧
    art39Abs10a.folge (.stelle "ZPO" "§ 54 Abs. 1a letzter Satz") .schlussMuendlicheVerhandlung (kt 2010 12 31) .nein = none ∧
    art39Abs10a.geltung (.stelle "ZPO" "§ 54 Abs. 1a letzter Satz") .schlussMuendlicheVerhandlung (kt 2011 1 1) .nein = .besteht ∧
    art39Abs10a.geltung (.stelle "ZPO" "§ 54 Abs. 1a letzter Satz") .klageEingelangt (kt 2011 1 1) .nein = .nichtGeregelt ∧
    art39Abs10a.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .schlussMuendlicheVerhandlung (kt 2011 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 39 Abs 11 (BGBl. I Nr. 111/2010): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art39Abs11_grenzen :
    art39Abs11.geltung (zpo 92) .klageAngebracht (kt 2011 6 30) .nein = .nichtGeregelt ∧
    art39Abs11.geltung (zpo 92) .klageAngebracht (kt 2011 7 1) .nein = .besteht ∧
    art39Abs11.folge (zpo 92) .klageAngebracht (kt 2011 7 1) .nein = some .neueFassungAnzuwenden ∧
    art39Abs11.folge (zpo 92) .klageAngebracht (kt 2011 6 30) .nein = none ∧
    art39Abs11.geltung (zpo 92) .klageAngebracht (kt 2011 7 1) .nein = .besteht ∧
    art39Abs11.geltung (zpo 92) .klageEingelangt (kt 2011 7 1) .nein = .nichtGeregelt ∧
    (art39Abs11.bereiche.getD 0 (.ganz "")).erfasst (zpo 92) = true ∧
    (art39Abs11.bereiche.getD 0 (.ganz "")).erfasst (zpo 92) = true ∧
    (art39Abs11.bereiche.getD 0 (.ganz "")).erfasst (zpo 91) = false ∧
    (art39Abs11.bereiche.getD 0 (.ganz "")).erfasst (zpo 93) = false ∧
    art39Abs11.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageAngebracht (kt 2011 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 39 Abs 12 (BGBl. I Nr. 111/2010): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art39Abs12_grenzen :
    art39Abs12.geltung (zpoZ 86 "a") .schriftsatzAngebracht (kt 2011 6 30) .nein = .nichtGeregelt ∧
    art39Abs12.geltung (zpoZ 86 "a") .schriftsatzAngebracht (kt 2011 7 1) .nein = .besteht ∧
    art39Abs12.folge (zpoZ 86 "a") .schriftsatzAngebracht (kt 2011 7 1) .nein = some .neueFassungAnzuwenden ∧
    art39Abs12.folge (zpoZ 86 "a") .schriftsatzAngebracht (kt 2011 6 30) .nein = none ∧
    art39Abs12.geltung (zpoZ 86 "a") .schriftsatzAngebracht (kt 2011 7 1) .nein = .besteht ∧
    art39Abs12.geltung (zpoZ 86 "a") .klageEingelangt (kt 2011 7 1) .nein = .nichtGeregelt ∧
    (art39Abs12.bereiche.getD 0 (.ganz "")).erfasst (zpoZ 86 "a") = true ∧
    (art39Abs12.bereiche.getD 0 (.ganz "")).erfasst (zpoZ 86 "a") = true ∧
    (art39Abs12.bereiche.getD 0 (.ganz "")).erfasst (zpo 86) = false ∧
    (art39Abs12.bereiche.getD 0 (.ganz "")).erfasst (zpo 87) = false ∧
    art39Abs12.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .schriftsatzAngebracht (kt 2011 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 39 Abs 13 (BGBl. I Nr. 111/2010): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art39Abs13_grenzen :
    art39Abs13.geltung (zpoAbs 469 3) .versaeumungsurteil (kt 2011 6 30) .nein = .nichtGeregelt ∧
    art39Abs13.geltung (zpoAbs 469 3) .versaeumungsurteil (kt 2011 7 1) .nein = .besteht ∧
    art39Abs13.folge (zpoAbs 469 3) .versaeumungsurteil (kt 2011 7 1) .nein = some .neueFassungAnzuwenden ∧
    art39Abs13.folge (zpoAbs 469 3) .versaeumungsurteil (kt 2011 6 30) .nein = none ∧
    art39Abs13.geltung (zpoAbs 469 3) .versaeumungsurteil (kt 2011 7 1) .nein = .besteht ∧
    art39Abs13.geltung (zpoAbs 469 4) .versaeumungsurteil (kt 2011 7 1) .nein = .nichtGeregelt ∧
    art39Abs13.geltung (zpo 469) .versaeumungsurteil (kt 2011 7 1) .nein = .nichtGeregelt ∧
    art39Abs13.geltung (zpoAbs 469 3) .klageEingelangt (kt 2011 7 1) .nein = .nichtGeregelt ∧
    (art39Abs13.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 469 3) = true ∧
    (art39Abs13.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 469 3) = true ∧
    (art39Abs13.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 468 3) = false ∧
    (art39Abs13.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 470 3) = false ∧
    (art39Abs13.bereiche.getD 0 (.ganz "")).erfasst (zpoAbs 469 4) = false ∧
    (art39Abs13.bereiche.getD 0 (.ganz "")).erfasst (zpo 469) = false ∧
    art39Abs13.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .versaeumungsurteil (kt 2011 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 114 Satz 1 (BGBl. I Nr. 32/2018): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art114Satz1_grenzen :
    art114Satz1.geltung (.stelle "BGBl. I Nr. 32/2018" "Art. (JN) (RIS-Anm.: richtig Art. 106)") .stichtag (kt 2018 5 24) .nein = .nichtGeregelt ∧
    art114Satz1.geltung (.stelle "BGBl. I Nr. 32/2018" "Art. (JN) (RIS-Anm.: richtig Art. 106)") .stichtag (kt 2018 5 25) .nein = .besteht ∧
    art114Satz1.folge (.stelle "BGBl. I Nr. 32/2018" "Art. (JN) (RIS-Anm.: richtig Art. 106)") .stichtag (kt 2018 5 25) .nein = some .inKraft ∧
    art114Satz1.folge (.stelle "BGBl. I Nr. 32/2018" "Art. (JN) (RIS-Anm.: richtig Art. 106)") .stichtag (kt 2018 5 24) .nein = none ∧
    art114Satz1.geltung (.stelle "BGBl. I Nr. 32/2018" "Art. (JN) (RIS-Anm.: richtig Art. 106)") .stichtag (kt 2018 5 25) .nein = .besteht ∧
    art114Satz1.geltung (.stelle "BGBl. I Nr. 32/2018" "Art. 114 (ZPO) (RIS-Anm.: richtig Art. 113)") .stichtag (kt 2018 5 25) .nein = .besteht ∧
    art114Satz1.geltung (.stelle "BGBl. I Nr. 32/2018" "Art. (JN) (RIS-Anm.: richtig Art. 106)") .klageEingelangt (kt 2018 5 25) .nein = .nichtGeregelt ∧
    art114Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2018 5 25) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 114 Satz 2 (BGBl. I Nr. 32/2018): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u0918_art114Satz2_grenzen :
    art114Satz2.geltung (.stelle "JN" "§ 37 Abs. 6") .ersuchenGestellt (kt 2018 5 24) .nein = .nichtGeregelt ∧
    art114Satz2.geltung (.stelle "JN" "§ 37 Abs. 6") .ersuchenGestellt (kt 2018 5 25) .nein = .besteht ∧
    art114Satz2.folge (.stelle "JN" "§ 37 Abs. 6") .ersuchenGestellt (kt 2018 5 25) .nein = some .neueFassungAnzuwenden ∧
    art114Satz2.folge (.stelle "JN" "§ 37 Abs. 6") .ersuchenGestellt (kt 2018 5 24) .nein = none ∧
    art114Satz2.geltung (.stelle "JN" "§ 37 Abs. 6") .ersuchenGestellt (kt 2018 5 25) .nein = .besteht ∧
    art114Satz2.geltung (.stelle "JN" "§ 37a") .ersuchenGestellt (kt 2018 5 25) .nein = .besteht ∧
    art114Satz2.geltung (.stelle "JN" "§ 37 Abs. 6") .klageEingelangt (kt 2018 5 25) .nein = .nichtGeregelt ∧
    art114Satz2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .ersuchenGestellt (kt 2018 5 25) .nein = .nichtGeregelt := by decide

/-- Art 18 § 4: Mit dem Tag des Inkrafttretens 1. 1. 2010 (Beispiel) sind auf Ehepakte, die am 31. 12. 2009 oder früher geschlossen wurden, die bisher geltenden Bestimmungen weiter anzuwenden; für Ehepakte ab dem 1. 1. 2010 sagt der Paragraph nichts. -/
theorem art18_abs4_beispiele :
    (art18p4 ⟨2010, 1, 1⟩).geltung (.stelle "BGBl. I Nr. 75/2009" "die bisher geltenden Bestimmungen über Ehepakte") .ehepaktGeschlossen (kt 2009 12 31) .nein = .besteht ∧
    (art18p4 ⟨2010, 1, 1⟩).geltung (.stelle "BGBl. I Nr. 75/2009" "die bisher geltenden Bestimmungen über Ehepakte") .ehepaktGeschlossen (kt 2010 1 1) .nein = .nichtGeregelt ∧
    (art18p4 ⟨2010, 1, 1⟩).folge (.stelle "BGBl. I Nr. 75/2009" "die bisher geltenden Bestimmungen über Ehepakte") .ehepaktGeschlossen (kt 2009 12 31) .nein = some .bisherigesRechtAnzuwenden := by decide

/-- Art 39 Abs 10 und 10a: Der Schluss der mündlichen Verhandlung erster Instanz am 31. 12. 2010 liegt für § 54 Abs. 1a letzter Satz noch vor dem Stichtag, am 1. 1. 2011 danach; für § 52 ist der Stichtag erst der 30. 6. 2011. -/
theorem art39_abs10_und_10a_beispiele :
    art39Abs10a.geltung (.stelle "ZPO" "§ 54 Abs. 1a letzter Satz") .schlussMuendlicheVerhandlung (kt 2010 12 31) .nein = .nichtGeregelt ∧
    art39Abs10a.geltung (.stelle "ZPO" "§ 54 Abs. 1a letzter Satz") .schlussMuendlicheVerhandlung (kt 2011 1 1) .nein = .besteht ∧
    art39Abs10.geltung (zpo 52) .schlussMuendlicheVerhandlung (kt 2011 1 1) .nein = .nichtGeregelt ∧
    art39Abs10.geltung (zpo 52) .schlussMuendlicheVerhandlung (kt 2011 7 1) .nein = .besteht := by decide

/-- Alle Stichtage der Regeln dieses Moduls sind gültige Kalendertage (14 verschiedene). -/
theorem u0918_stichtage_gueltig :
    (Datum.gueltig ⟨2009, 3, 31⟩ = true) ∧
    (Datum.gueltig ⟨2009, 4, 1⟩ = true) ∧
    (Datum.gueltig ⟨2009, 6, 30⟩ = true) ∧
    (Datum.gueltig ⟨2009, 7, 1⟩ = true) ∧
    (Datum.gueltig ⟨2009, 12, 31⟩ = true) ∧
    (Datum.gueltig ⟨2010, 1, 1⟩ = true) ∧
    (Datum.gueltig ⟨2010, 12, 31⟩ = true) ∧
    (Datum.gueltig ⟨2011, 1, 1⟩ = true) ∧
    (Datum.gueltig ⟨2011, 4, 30⟩ = true) ∧
    (Datum.gueltig ⟨2011, 5, 1⟩ = true) ∧
    (Datum.gueltig ⟨2011, 6, 30⟩ = true) ∧
    (Datum.gueltig ⟨2011, 7, 1⟩ = true) ∧
    (Datum.gueltig ⟨2018, 5, 24⟩ = true) ∧
    (Datum.gueltig ⟨2018, 5, 25⟩ = true) := by decide

end AustrianLawLean.ZPO.Uebergang2009Bis2018
