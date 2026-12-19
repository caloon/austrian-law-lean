import AustrianLawLean.ZPO.UebergangRegel

/-!
# Übergangsbestimmungen der Änderungsgesetze 1994 bis 2001 (Art. 10 § 2, Art. 8, Art. 32, Art. 33 und Art. 96 ZPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): Art. 10 § 2 (`NOR12160302`), Art. 8 (`NOR12160317`), Art. 32 (`NOR12160347`), Art. 33 (`NOR40007726`), Art. 96 (`NOR40022206`).

Zitate:
* **Art. 10 § 2 ZPO (BGBl. Nr. 624/1994):**
  * Art 10 § 2: „Es sind anzuwenden … 17. der Art. II (§ 321 ZPO), wenn die Vernehmung nach dem 31. Dezember 1994 stattfindet;“
* **Art. 8 ZPO (BGBl. Nr. 519/1995):**
  * Art 8 Abs 1 Satz 1: „Art. I Z 7, 8, 9, 22 bis 26, 77, 79 und 80 (§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381 EO), Art. IV und VI treten mit 1. Oktober 1995 in Kraft.“
  * Art 8 Abs 1 Satz 2: „Sie sind auf Anträge anzuwenden, die nach dem 30. September 1995 bei Gericht angebracht werden.“
* **Art. 32 ZPO (BGBl. I Nr. 140/1997):**
  * Art 32 Z 8: „Die Art. VI Z 1 bis 9 lit. a (§§ 7a, 27a, 28, 29, 32, 42 bis 44 und 49 Abs. 1 JN), 10 bis 12 (§§ 51, 52 und 56 JN) und 14 (§ 104 JN), VII Z 1 und 2 (§§ 27 und 29 ZPO), 11 bis 18 (§§ 182, 230, 230a, 239, 240, 243, 260 und 261 ZPO), 24 und 25 (§§ 448 und 451 ZPO), 29, 31 und 32 (§§ 471, 475 und 477 ZPO), 35 (§ 501 ZPO), 44 und 45 (§§ 517 und 518 ZPO) und 49 (§ 550 ZPO), VIII Z 1 bis 3 (§§ 38, 54b und 66 EO), XIII (§ 15b VersVG), XV Z 1 (§ 2 GEG 1962), XVIII (§ 1 des Bundesgesetzes über die Bestimmung der Kosten, die einem durch die Bezirksverwaltungsbehörde vertretenen Minderjährigen in gerichtlichen Verfahren zu ersetzen sind), XXIII (§ 14 KSchG), XXVI Z 1, 3 und 4 (§§ 9, 38 und 44 ASGG - soweit sich dessen Abs. 1 nicht auf den § 508 ZPO bezieht), XXVII Z 2 (§ 32 UVG 1985) und XXVIII (§§ 19 und 22 RpflG) sind auf Verfahren anzuwenden, in denen die Klagen oder verfahrenseinleitenden Anträge bei Gericht nach dem 31. Dezember 1997 angebracht werden.“
  * Art 32 Z 9: „Die Art. VII Z 4 bis 9 und 27 (§§ 63, 64, 68, 71, 73, 85 und 464 ZPO) und XXV (§ 31 GGG) sind anzuwenden, wenn der Antrag auf Bewilligung der Verfahrenshilfe nach dem 31. Dezember 1997 gestellt wird.“
  * Art 32 Z 10: „Der Art. VII Z 10 lit. a und 19 (§§ 179 und 275 ZPO) ist auf Verfahren, die zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes bereits anhängig sind, erst ab dem 1. Juli 1998 anzuwenden.“
  * Art 32 Z 12: „Die Art. VII Z 23 (§ 417a ZPO) und 26 (§ 461 ZPO) sowie XXVI Z 10 (§ 75 ASGG) sind anzuwenden, wenn die Entscheidung nach dem 31. Dezember 1997 verkündet worden ist.“
  * Art 32 Z 13 Satz 1: „Die Art. VII Z 28, 30 und 33 (§§ 468, 473a und 492 ZPO).“
  * Art 32 Z 13 Satz 2: „XVII Z 2 lit. b (§ 23 Abs. 9 und 10 RATG) sowie XXVI Z 2 (§ 11a ASGG) sind anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 1997 liegt.“
  * Art 32 Z 14: „Die Art. II Z 1 bis 3 (§§ 13, 14, 14a, 14b und 16 AußStrG), VI Z 9 lit. b und c (§ 49 Abs. 2 Z 1 und 1a JN), VII Z 34 und 36 bis 42 (§§ 500, 502, 505 bis 508a ZPO), 43 lit. b (§ 510 Abs. 3 dritter Satz ZPO) und 46 bis 48 (§§ 521a, 527 und 528 ZPO), VIII Z 5 (§ 371 EO), XII Z 1 bis 4 (§§ 125 bis 127 und 129 GBG 1955), XXI (§ 26 WEG 1975), XXII (§ 22 WGG), XXIV Z 2 (§ 37 MRG), XXVI Z 4 lit. a (§ 44 Abs. 1 ASGG - soweit sich dieser auf den § 508 ZPO bezieht), 5 bis 7 (§§ 45, 46 und 47 ASGG), XXVII Z 1 (§ 15 Abs. 3 UVG 1985) und XXIX (§ 25 HeizKG) sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1997 liegt.“
  * Art 32 Z 15: „Die Art. VII Z 43 lit. a (§ 510 Abs. 3 zweiter Satz ZPO) und XXVI Z 8 (§ 48 ASGG) sind anzuwenden, wenn das Datum der Entscheidung des Obersten Gerichtshofs nach dem 31. Dezember 1997 liegt.“
* **Art. 33 ZPO (BGBl. I Nr. 26/2000):**
  * Art 33 Abs 1 Satz 1: „Dieses Bundesgesetz tritt - soweit sich dies nicht bereits aus den einzelnen Artikeln ergibt - in Kraft:“
  * Art 33 Abs 1 Z 1: „hinsichtlich des Art. 7 (Gerichtsgebührengesetz): Z 1 bis 3 (§ 4 Abs. 2 und 4, Entfall des § 6a) und 5 bis 13 (§ 31; Anmerkung 9 zu Tarifpost 1, Anmerkung 6 zu Tarifpost 2, Anmerkung 6 zu Tarifpost 3; Tarifpost 6, 13 und 14) mit 1. Juni 2000, Z 4 (§ 21 Abs. 4) mit 1. Jänner 2001;“
  * Art 33 Abs 1 Z 2: „hinsichtlich des Art. 8 (Gerichtliches Einbringungsgesetz 1962) mit 1. Jänner 2001;“
  * Art 33 Abs 1 Z 3: „hinsichtlich der Art. 3 (Gerichtsorganisationsgesetz), 4 (Zivilprozessordnung), 5 (Strafprozessordnung 1975), 6 (Strafvollzugsgesetz), 11 (Finanzstrafgesetz), 27 (Altlastensanierungsgesetz), 28 (Umweltförderungsgesetz) und 29 (Telekommunikationsgesetz) mit 1. Juni 2000.“
  * Art 33 Abs 2: „§ 31a GGG ist für die mit Art. 7 dieses Bundesgesetzes sowie mit dem Bundesgesetz BGBl. I Nr. 106/1999 jeweils zahlenmäßig geänderten Gerichtsgebührenbeträge mit der Maßgabe anzuwenden, dass Ausgangsgrundlage für die Neufestsetzung der geänderten Gebührenbeträge die für August 1994 verlautbarte Indexzahl des vom Österreichischen Statistischen Zentralamt veröffentlichten Verbraucherpreisindex 1986 ist.“
  * Art 33 Abs 3: „Art. 7 Z 1 bis 3 und 5 bis 13 sind auf alle Schriften und Amtshandlungen anzuwenden, hinsichtlich deren der Anspruch auf die Gebühr nach dem 31. Mai 2000 begründet wird.“
  * Art 33 Abs 4 Satz 1: „Mit Ablauf des 31. Dezember 2000 werden die Einbringungsstellen bei den Oberlandesgerichten Linz, Graz und Innsbruck aufgelassen.“
  * Art 33 Abs 4 Satz 2: „Die Einbringungsstelle beim Oberlandesgericht Wien erhält mit Wirkung vom 1. Jänner 2001 die Bezeichnung … Einbringungsstelle … und ist mit diesem Tag auch für die Aufgaben der aufgelassenen Einbringungsstellen bei den anderen Oberlandesgerichten zuständig.“
  * Art 33 Abs 4 Satz 3: „Eintreibungen sowie Stundungs- und Nachlassverfahren, die im Zeitpunkt des Inkrafttretens des Art. 8 bei den Einbringungsstellen bei den Oberlandesgerichten Linz, Graz und Innsbruck anhängig sind, sind ab diesem Zeitpunkt von der Einbringungsstelle weiter zu führen.“
* **Art. 96 ZPO (BGBl. I Nr. 98/2001):**
  * Art 96 Z 1: „Die Bestimmungen dieses Abschnitts treten - soweit im Folgenden nichts anderes bestimmt ist - mit 1. Jänner 2002 in Kraft.“
  * Art 96 Z 4: „Die Art. 36 Z 2 (§ 258 Abs. 1 AktG), 39 (Ausbeutungsverordnung), 47 (Eisenbahnbuchanlegungsgesetz), 50 (Firmenbuchgesetz), 51 (Fortpflanzungsmedizingesetz), 55 (GmbH-Gesetz), 58 (HGB), 61 Z 4 und 5 (§§ 137 Abs. 1, 142 Kartellgesetz), 69 Z 7 (§ 186 Notariatsordnung), 74 Z 3 und 4 (§§ 20, 21 Produktsicherheitsgesetz 1994), 75 Z 9 (§ 57 Rechtsanwaltsordnung), 80 Z 2 (§ 41 Rohrleitungsgesetz), 81 (Scheckgesetz), 83 Z 2 (§ 11 Abs. 2 Tiroler Grundbuchsanlegungsreichsgesetz), 83 Z 2 (§ 11 Abs. 2 Vorarlberger Grundbuchsanlegungsreichsgesetz) sowie 94 Z 4 bis 6 und 10 (§§ 199 Abs. 1, 200 Abs. 1, 220 Abs. 1, 448a Abs. 1 ZPO) sind auf Handlungen anzuwenden, die nach dem 31. Dezember 2001 gesetzt worden sind.“
  * Art 96 Z 5: „Die Art. 37 Z 1 und 2 (§§ 42 Abs. 1 Z 1, 44 Abs. 2 ASGG), 49 Z 3 (§ 66 Abs. 2 EO), 63 Z 6 (§ 138 Abs. 4 KO) sowie Art. 94 Z 7, 8, 13, 17 und 18 (§§ 332 Abs. 1 und Abs. 2, 440 Abs. 6, 501 Abs. 1, 517 Abs. 1, 518 Abs. 3 ZPO) sind anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2001 liegt.“
  * Art 96 Z 6: „Die Art. 37 Z 3 (§ 46 Abs. 3 Z 1 ASGG), Art. 41 Z 1 bis 3 (§§ 13 Abs. 2, 14 Abs. 3 und Abs. 5, 14a Abs. 1 AußStrG) sowie Art. 94 Z 12, 14 bis 16 und 21 (§§ 500 Abs. 2 Z 1, 502 Abs. 2, Abs. 3 und Abs. 4, 505 Abs. 4, 508 Abs. 1, 528 Abs. 2 Z 1 und Z 1a ZPO) sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 2001 liegt.“
  * Art 96 Z 13: „Die Art. 49 Z 1 und 2 (§§ 54b Abs. 1 Z 2, 54g EO), 59 (Jurisdiktionsnorm), 77 Z 2, 3 und 5 (§§ 17a Abs. 2 Z 1, 18 Abs. 2 Z 1 lit. a, 22 Abs. 2 Z 1 lit. b und Z 2 lit. a RPflG) sowie 94 Z 1, 2, 9 und 11 (§§ 27 Abs. 1 und Abs. 3, 29 Abs. 1, 448 Abs. 1, 451 Abs. 1 ZPO) sind auf Verfahren anzuwenden, in denen die Klage oder der verfahrenseinleitende Antrag bei Gericht nach dem 31. Dezember 2001 angebracht wird.“
  * Art 96 Z 26: „Die Art. 76 (RATG) sowie 94 Z 3, 6, 19 und 20 (§§ 69, 220 Abs. 3, 521 Abs. 1, 521a Abs. 1 ZPO) treten nach Ablauf des Tages der Kundmachung dieses Bundesgesetzes in Kraft. Art. 76 (RATG) sowie die §§ 521 und 521a ZPO in der Fassung dieses Bundesgesetzes sind anzuwenden, wenn die angefochtene Entscheidung nach diesem Zeitpunkt ergangen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Die Übergangsbestimmungen stehen im RIS als Artikel der Änderungsgesetze (Art. 10 § 2, Art. 8, Art. 32, Art. 33 und Art. 96 ZPO; BGBl. Nr. 624/1994, BGBl. Nr. 519/1995, BGBl. I Nr. 140/1997, BGBl. I Nr. 26/2000, BGBl. I Nr. 98/2001). Das RIS führt Rechtsprechung dazu nicht unter diesen Artikeln, eine Abfrage unter „ZPO Art. 32“ und ähnlichen Normen ergäbe 0 Treffer, das hieße nicht ‚keine Rechtsprechung‘. Rechtsprechung zu diesen Übergangsbestimmungen wurde nicht gelesen. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil Rechtsprechung zu den Übergangsbestimmungen nicht abgefragt wurde (das heißt nicht, dass es keine gibt).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Mit 1. Oktober 1995 in Kraft‘ und ‚nach dem 30. September 1995 angebracht‘ (Art. 8 Abs 1):** Der Tag des Inkrafttretens zählt; die Anwendung beginnt am selben Tag, weil ‚nach dem 30. September‘ der 1. Oktober ist. Das Modell rechnet jede Grenze in beide Richtungen (Sätze mit dem Zusatz ‚grenzen‘ im Namen).
* **‚Mit Ablauf des 31. Dezember 2000 aufgelassen‘ (Art. 33 Abs 4 Satz 1):** Die Einbringungsstelle besteht am 31. Dezember 2000 noch, ab dem 1. Jänner 2001 nicht mehr; vorher sagt der Satz nichts.
* **‚Soweit sich dies nicht bereits aus den einzelnen Artikeln ergibt‘ (Art. 33 Abs 1) und ‚soweit im Folgenden nichts anderes bestimmt ist‘ (Art. 96 Z 1):** Ob eine andere Bestimmung etwas anderes sagt, ist Eingabe (Wertung); bestimmt sie etwas anderes, sagt die Ziffer nichts.
* **‚Erst ab dem 1. Juli 1998‘ (Art. 32 Z 10):** Für bereits anhängige Verfahren ist die Anwendung davor `ausgeschlossen` (‚erst‘ ist eine Untergrenze). Welche Verfahren zum Zeitpunkt des Inkrafttretens (Z 1, 1. Jänner 1998) bereits anhängig waren, ist Eingabe (Wertung).
* **‚Nach Ablauf des Tages der Kundmachung‘ (Art. 96 Z 26):** Der Kundmachungstag steht im Text nicht und ist Eingabe; er zählt selbst nicht.
* **Art. 33 Abs 1 Z 1 teilt den Art. 7 (GGG) in zwei Zeitpunkte** (1. Juni 2000 für Z 1 bis 3 und 5 bis 13, 1. Jänner 2001 für Z 4): `art33Abs1Z1a` und `art33Abs1Z1b`.
* **‚Anmerkungen des RIS‘:** Die Ziffern, die der Text nur als ‚Anm.: … betrifft andere Rechtsvorschriften‘ wiedergibt, sind nicht modelliert (siehe Nicht modelliert).

## Befunde

Das Modul `Uebergang1994Bis2001` bildet die Inkrafttretens- und Anwendungsregeln von fünf Änderungsgesetzen zur ZPO (1994, 1995, 1997, 2000, 2001) mit dem Schema aus `UebergangRegel` ab; alle Sätze sind vollständig bewiesen. Zu jeder Regel zeigt ein Satz mit dem Namensteil ‚grenzen‘ den Stichtag beidseitig, jede genannte Bestimmung (bei Paragraphenbereichen beide Grenzen und die Nachbarn außerhalb), das Ereignis und eine fremde Bestimmung.

* **Anwendung nach Stichtag:** ‚nach dem 31. Dezember 1997‘ (Art. 32 Z 8, 9, 12 bis 15), ‚nach dem 31. Dezember 2001‘ (Art. 96 Z 4, 5, 6, 13) und die einzelnen Ereignisse (Vernehmung, Antrag, Entscheidung erster und zweiter Instanz, Entscheidung des OGH, Handlung, Gebührenanspruch).
* **In Kraft:** Art. 8 Abs 1 Satz 1, Art. 33 Abs 1 (mit Vorbehalt), Art. 96 Z 1 (mit Vorbehalt) und Z 26 (mit der Kundmachung als Eingabe).
* **‚Erst ab‘:** Art. 32 Z 10 (`art32_z10_beispiele`).
* **Einbringungsstellen:** Art. 33 Abs 4 (Auflassung mit Ablauf des 31. Dezember 2000, Übergang der Zuständigkeit und Weiterführung ab dem 1. Jänner 2001).

**Annahmen:**

* Kodierung: Die Rechtsfolge der Regel tritt ein = `besteht`; die Regel sagt nichts = ‚nicht geregelt‘ (kein Umkehrschluss); ‚erst ab‘ ist eine notwendige Bedingung (`ausgeschlossen`, wenn sie fehlt).
* Die Daten sind gregorianische Kalendertage (Eingaben `KalenderTag`).
* Paragraphen der ZPO sind als Paragraphenbereiche aufgelöst (mit Buchstabenzusatz und Absatz), Feineres (‚§ 500 Abs. 2 Z 1‘, Satzangaben) und Bestimmungen anderer Gesetze als Wortlaut der Angabe (`Bereich.stelle`).
* Rechtsprechung zu den Übergangsbestimmungen: nicht abgefragt.

## Mutationstest

Lauf am 19. Dezember 2026 (`-j 2`, Verzeichnis `~/scratch/mut/z18/`), Endstand nach dem Nachlauf: 342 Mutanten, 342 gültig, 342 getötet, 0 überlebt, 0 ungültig. Im ersten Lauf überlebten 46 Mutanten, die Grenzen von Paragraphenbereichen um eins verschoben, weil Überschneidungen mit anderen Angaben derselben Regel die Nachbarn verdeckten; seither prüft jeder Satz `…_grenzen` jede Angabe einzeln (über `Regel.bereiche`), und alle diese Mutanten werden getötet. Definitionen ohne Killer: keine. Satz ohne brechenden Werkzeug-Mutanten: `u9401_stichtage_gueltig` (prüft nur die Gültigkeit der aufgezählten Kalendertage).

## Nicht modelliert

Nicht abgebildet sind die Anmerkungen des RIS zu Übergangsregeln anderer Rechtsvorschriften und die Indexbasis des § 31a GGG (Art. 33 Abs 2).
* @nicht-modelliert art8/abs1/satz3: Anmerkung des RIS: Die Absätze 2 bis 8 betreffen andere Rechtsvorschriften; keine Bestimmung der ZPO.
* @nicht-modelliert art32/t1: Anmerkungen des RIS: Z 1 (Inkrafttreten), Z 2 (Außerkrafttreten), Z 3 bis 7, Z 11 und Z 16 bis 20 sind Übergangsregeln zu anderen Artikeln der Sammelnovelle BGBl. I Nr. 140/1997; keine Bestimmung der ZPO genannt.
* @nicht-modelliert art33/abs2: Konstante für § 31a GGG: Ausgangsgrundlage für die Neufestsetzung der Gerichtsgebühren ist die für August 1994 verlautbarte Indexzahl des Verbraucherpreisindex 1986; die Rechenregel liegt in § 31a GGG, nicht in der ZPO (nur ein Basismonat ohne Betrag oder Verfahrensfolge).
* @nicht-modelliert art96/t1: Anmerkungen des RIS: Z 2, 3, 7 bis 12, 14 bis 25 und 27 bis 30 betreffen andere Rechtsvorschriften; keine Bestimmung der ZPO genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 10 § 2, 8, 32, 33 und 96 ZPO (Übergangsbestimmungen 1994 bis 2001) | `u9401_art32Z10_grenzen`, `u9401_art32Z14_grenzen`, `u9401_art33Abs1Z1a_grenzen`, `u9401_art96Z5_grenzen`, `u9401_art96Z26Satz2_grenzen`, `u9401_art10p2_grenzen`, `art32_z10_beispiele`

namespace AustrianLawLean.ZPO.Uebergang1994Bis2001

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel

/-! ## Regeln -/

/-- **Art 10 § 2 (BGBl. Nr. 624/1994):** Art. II (§ 321 ZPO; Ziffer 17 der Aufzählung, die Ziffern 1 bis 16 und 18 bis 21 betreffen andere Rechtsvorschriften) ist anzuwenden, wenn die Vernehmung nach dem 31. Dezember 1994 stattfindet: `besteht` für Vernehmungen nach dem 31. 12. 1994; sonst ‚nicht geregelt‘.
    * @key art10p2/t1 -/
def art10p2 : Regel :=
  { novelle := "BGBl. Nr. 624/1994", ereignis := .vernehmung, fenster := .nach ⟨1994, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 321] }

/-- **Art 8 Abs 1 Satz 1 (BGBl. Nr. 519/1995):** Art. I Z 7, 8, 9, 22 bis 26, 77, 79 und 80 (§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381 EO), Art. IV und VI treten mit 1. Oktober 1995 in Kraft: `besteht` (in Kraft) am oder nach dem 1. 10. 1995; davor ‚nicht geregelt‘.
    * @key art8/abs1/satz1 -/
def art8Abs1Satz1 : Regel :=
  { novelle := "BGBl. Nr. 519/1995", ereignis := .stichtag, fenster := .ab ⟨1995, 10, 1⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .inKraft,
    bereiche :=
      [Bereich.stelle "EO" "§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381",
      Bereich.stelle "BGBl. Nr. 519/1995" "Art. IV",
      Bereich.stelle "BGBl. Nr. 519/1995" "Art. VI"] }

/-- **Art 8 Abs 1 Satz 2 (BGBl. Nr. 519/1995):** Die in Satz 1 genannten Bestimmungen sind auf Anträge anzuwenden, die nach dem 30. September 1995 bei Gericht angebracht werden: `besteht` für Anträge nach dem 30. 9. 1995; sonst ‚nicht geregelt‘. Inkrafttreten (am 1. 10. 1995) und Anwendung (nach dem 30. 9. 1995) fallen auf denselben ersten Tag.
    * @key art8/abs1/satz2 -/
def art8Abs1Satz2 : Regel :=
  { novelle := "BGBl. Nr. 519/1995", ereignis := .antragAngebracht, fenster := .nach ⟨1995, 9, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "EO" "§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381",
      Bereich.stelle "BGBl. Nr. 519/1995" "Art. IV",
      Bereich.stelle "BGBl. Nr. 519/1995" "Art. VI"] }

/-- **Art 32 Z 8 (BGBl. I Nr. 140/1997):** Die Art. VI Z 1 bis 9 lit. a, 10 bis 12 und 14 (JN), VII Z 1 und 2, 11 bis 18, 24 und 25, 29, 31 und 32, 35, 44 und 45 und 49 (ZPO), VIII Z 1 bis 3 (EO), XIII (§ 15b VersVG), XV Z 1 (§ 2 GEG 1962), XVIII, XXIII (§ 14 KSchG), XXVI Z 1, 3 und 4, XXVII Z 2 (§ 32 UVG 1985) und XXVIII (§§ 19 und 22 RpflG) sind auf Verfahren anzuwenden, in denen die Klagen oder verfahrenseinleitenden Anträge bei Gericht nach dem 31. Dezember 1997 angebracht werden: `besteht` für Klagen oder Anträge nach dem 31. 12. 1997; sonst ‚nicht geregelt‘.
    * @key art32/z8 -/
def art32Z8 : Regel :=
  { novelle := "BGBl. I Nr. 140/1997", ereignis := .klageAngebracht, fenster := .nach ⟨1997, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "JN" "§§ 7a, 27a, 28, 29, 32, 42 bis 44 und 49 Abs. 1",
      Bereich.stelle "JN" "§§ 51, 52 und 56",
      Bereich.stelle "JN" "§ 104",
      Bereich.p "ZPO" 27,
      Bereich.p "ZPO" 29,
      Bereich.p "ZPO" 182,
      Bereich.p "ZPO" 230,
      Bereich.pz "ZPO" 230 "a",
      Bereich.p "ZPO" 239,
      Bereich.p "ZPO" 240,
      Bereich.p "ZPO" 243,
      Bereich.p "ZPO" 260,
      Bereich.p "ZPO" 261,
      Bereich.p "ZPO" 448,
      Bereich.p "ZPO" 451,
      Bereich.p "ZPO" 471,
      Bereich.p "ZPO" 475,
      Bereich.p "ZPO" 477,
      Bereich.p "ZPO" 501,
      Bereich.p "ZPO" 517,
      Bereich.p "ZPO" 518,
      Bereich.p "ZPO" 550,
      Bereich.stelle "EO" "§§ 38, 54b und 66",
      Bereich.stelle "VersVG" "§ 15b",
      Bereich.stelle "GEG 1962" "§ 2",
      Bereich.stelle "Bundesgesetz über die Bestimmung der Kosten, die einem durch die Bezirksverwaltungsbehörde vertretenen Minderjährigen in gerichtlichen Verfahren zu ersetzen sind" "§ 1",
      Bereich.stelle "KSchG" "§ 14",
      Bereich.stelle "ASGG" "§§ 9, 38 und 44, soweit sich dessen Abs. 1 nicht auf den § 508 ZPO bezieht",
      Bereich.stelle "UVG 1985" "§ 32",
      Bereich.stelle "RpflG" "§§ 19 und 22"] }

/-- **Art 32 Z 9 (BGBl. I Nr. 140/1997):** Die Art. VII Z 4 bis 9 und 27 (§§ 63, 64, 68, 71, 73, 85 und 464 ZPO) und XXV (§ 31 GGG) sind anzuwenden, wenn der Antrag auf Bewilligung der Verfahrenshilfe nach dem 31. Dezember 1997 gestellt wird: `besteht` für Anträge nach dem 31. 12. 1997; sonst ‚nicht geregelt‘.
    * @key art32/z9 -/
def art32Z9 : Regel :=
  { novelle := "BGBl. I Nr. 140/1997", ereignis := .antragGestellt, fenster := .nach ⟨1997, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 63,
      Bereich.p "ZPO" 64,
      Bereich.p "ZPO" 68,
      Bereich.p "ZPO" 71,
      Bereich.p "ZPO" 73,
      Bereich.p "ZPO" 85,
      Bereich.p "ZPO" 464,
      Bereich.stelle "GGG" "§ 31"] }

/-- **Art 32 Z 10 (BGBl. I Nr. 140/1997):** Art. VII Z 10 lit. a und 19 (§§ 179 und 275 ZPO) ist auf Verfahren, die zum Zeitpunkt des Inkrafttretens bereits anhängig sind, erst ab dem 1. Juli 1998 anzuwenden: Für bereits anhängige Verfahren (Wertung `ja`) ist die Anwendung vor dem 1. 7. 1998 `ausgeschlossen`, ab dem 1. 7. 1998 `besteht` sie; für andere Verfahren sagt der Satz nichts (‚nicht geregelt‘). Das Inkrafttreten (1. 1. 1998) steht in Z 1 und ist hier nicht gerechnet.
    * @key art32/z10 -/
def art32Z10 : Regel :=
  { novelle := "BGBl. I Nr. 140/1997", ereignis := .stichtag, fenster := .ab ⟨1998, 7, 1⟩,
    art := .erstAb, zusatz := .voraussetzung, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 179,
      Bereich.p "ZPO" 275] }

/-- **Art 32 Z 12 (BGBl. I Nr. 140/1997):** Die Art. VII Z 23 (§ 417a ZPO) und 26 (§ 461 ZPO) sowie XXVI Z 10 (§ 75 ASGG) sind anzuwenden, wenn die Entscheidung nach dem 31. Dezember 1997 verkündet worden ist: `besteht` für Entscheidungen, die nach dem 31. 12. 1997 verkündet wurden; sonst ‚nicht geregelt‘.
    * @key art32/z12 -/
def art32Z12 : Regel :=
  { novelle := "BGBl. I Nr. 140/1997", ereignis := .entscheidungVerkuendet, fenster := .nach ⟨1997, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.pz "ZPO" 417 "a",
      Bereich.p "ZPO" 461,
      Bereich.stelle "ASGG" "§ 75"] }

/-- **Art 32 Z 13 (BGBl. I Nr. 140/1997):** Die Art. VII Z 28, 30 und 33 (§§ 468, 473a und 492 ZPO), XVII Z 2 lit. b (§ 23 Abs. 9 und 10 RATG) sowie XXVI Z 2 (§ 11a ASGG) sind anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 1997 liegt: `besteht` für Entscheidungen erster Instanz nach dem 31. 12. 1997; sonst ‚nicht geregelt‘ (das RIS trennt die Ziffer in Satz 1 und Satz 2).
    * @key art32/z13/satz1, art32/z13/satz2 -/
def art32Z13 : Regel :=
  { novelle := "BGBl. I Nr. 140/1997", ereignis := .entscheidungErsterInstanz, fenster := .nach ⟨1997, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 468,
      Bereich.pz "ZPO" 473 "a",
      Bereich.p "ZPO" 492,
      Bereich.stelle "RATG" "§ 23 Abs. 9 und 10",
      Bereich.stelle "ASGG" "§ 11a"] }

/-- **Art 32 Z 14 (BGBl. I Nr. 140/1997):** Die Art. II Z 1 bis 3 (§§ 13, 14, 14a, 14b und 16 AußStrG), VI Z 9 lit. b und c (§ 49 Abs. 2 Z 1 und 1a JN), VII Z 34 und 36 bis 42, 43 lit. b und 46 bis 48 (§§ 500, 502, 505 bis 508a, 510 Abs. 3 dritter Satz, 521a, 527 und 528 ZPO), VIII Z 5 (§ 371 EO), XII Z 1 bis 4 (§§ 125 bis 127 und 129 GBG 1955), XXI (§ 26 WEG 1975), XXII (§ 22 WGG), XXIV Z 2 (§ 37 MRG), XXVI Z 4 lit. a (§ 44 Abs. 1 ASGG, soweit sich dieser auf den § 508 ZPO bezieht), 5 bis 7 (§§ 45, 46 und 47 ASGG), XXVII Z 1 (§ 15 Abs. 3 UVG 1985) und XXIX (§ 25 HeizKG) sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1997 liegt: `besteht` für Entscheidungen zweiter Instanz nach dem 31. 12. 1997; sonst ‚nicht geregelt‘.
    * @key art32/z14 -/
def art32Z14 : Regel :=
  { novelle := "BGBl. I Nr. 140/1997", ereignis := .entscheidungZweiterInstanz, fenster := .nach ⟨1997, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "AußStrG" "§§ 13, 14, 14a, 14b und 16",
      Bereich.stelle "JN" "§ 49 Abs. 2 Z 1 und 1a",
      Bereich.p "ZPO" 500,
      Bereich.p "ZPO" 502,
      Bereich.von "ZPO" 505 "" 508 "a",
      Bereich.pz "ZPO" 521 "a",
      Bereich.p "ZPO" 527,
      Bereich.p "ZPO" 528,
      Bereich.stelle "ZPO" "§ 510 Abs. 3 dritter Satz",
      Bereich.stelle "EO" "§ 371",
      Bereich.stelle "GBG 1955" "§§ 125 bis 127 und 129",
      Bereich.stelle "WEG 1975" "§ 26",
      Bereich.stelle "WGG" "§ 22",
      Bereich.stelle "MRG" "§ 37",
      Bereich.stelle "ASGG" "§ 44 Abs. 1, soweit sich dieser auf den § 508 ZPO bezieht",
      Bereich.stelle "ASGG" "§§ 45, 46 und 47",
      Bereich.stelle "UVG 1985" "§ 15 Abs. 3",
      Bereich.stelle "HeizKG" "§ 25"] }

/-- **Art 32 Z 15 (BGBl. I Nr. 140/1997):** Die Art. VII Z 43 lit. a (§ 510 Abs. 3 zweiter Satz ZPO) und XXVI Z 8 (§ 48 ASGG) sind anzuwenden, wenn das Datum der Entscheidung des Obersten Gerichtshofs nach dem 31. Dezember 1997 liegt: `besteht` für Entscheidungen des OGH nach dem 31. 12. 1997; sonst ‚nicht geregelt‘.
    * @key art32/z15 -/
def art32Z15 : Regel :=
  { novelle := "BGBl. I Nr. 140/1997", ereignis := .entscheidungObersterGerichtshof, fenster := .nach ⟨1997, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "ZPO" "§ 510 Abs. 3 zweiter Satz",
      Bereich.stelle "ASGG" "§ 48"] }

/-- **Art 33 Abs 1 Satz 1 und Z 1, erster Teil (BGBl. I Nr. 26/2000):** Das Bundesgesetz tritt, soweit sich dies nicht bereits aus den einzelnen Artikeln ergibt, hinsichtlich des Art. 7 (GGG) Z 1 bis 3 (§ 4 Abs. 2 und 4, Entfall des § 6a) und 5 bis 13 (§ 31; Anmerkung 9 zu Tarifpost 1, Anmerkung 6 zu Tarifpost 2, Anmerkung 6 zu Tarifpost 3; Tarifpost 6, 13 und 14) mit 1. Juni 2000 in Kraft: `besteht` (in Kraft) am oder nach dem 1. 6. 2000, wenn sich nichts anderes aus den einzelnen Artikeln ergibt (Wertung `nein`); ergibt es sich anders (`ja`), sagt die Ziffer nichts; davor ‚nicht geregelt‘.
    * @key art33/abs1/satz1, art33/abs1/z1 -/
def art33Abs1Z1a : Regel :=
  { novelle := "BGBl. I Nr. 26/2000", ereignis := .stichtag, fenster := .ab ⟨2000, 6, 1⟩,
    art := .anordnung, zusatz := .vorbehalt, wirkung := .inKraft,
    bereiche :=
      [Bereich.stelle "GGG" "§ 4 Abs. 2 und 4",
      Bereich.stelle "GGG" "Entfall des § 6a",
      Bereich.stelle "GGG" "§ 31",
      Bereich.stelle "GGG" "Anmerkung 9 zu Tarifpost 1",
      Bereich.stelle "GGG" "Anmerkung 6 zu Tarifpost 2",
      Bereich.stelle "GGG" "Anmerkung 6 zu Tarifpost 3",
      Bereich.stelle "GGG" "Tarifpost 6, 13 und 14"] }

/-- **Art 33 Abs 1 Satz 1 und Z 1, zweiter Teil (BGBl. I Nr. 26/2000):** Hinsichtlich des Art. 7 (GGG) Z 4 (§ 21 Abs. 4) tritt das Bundesgesetz mit 1. Jänner 2001 in Kraft (Vorbehalt wie im ersten Teil): `besteht` (in Kraft) am oder nach dem 1. 1. 2001, wenn sich nichts anderes aus den einzelnen Artikeln ergibt; davor ‚nicht geregelt‘.
    * @key art33/abs1/satz1, art33/abs1/z1 -/
def art33Abs1Z1b : Regel :=
  { novelle := "BGBl. I Nr. 26/2000", ereignis := .stichtag, fenster := .ab ⟨2001, 1, 1⟩,
    art := .anordnung, zusatz := .vorbehalt, wirkung := .inKraft,
    bereiche :=
      [Bereich.stelle "GGG" "§ 21 Abs. 4"] }

/-- **Art 33 Abs 1 Satz 1 und Z 2 (BGBl. I Nr. 26/2000):** Hinsichtlich des Art. 8 (Gerichtliches Einbringungsgesetz 1962) tritt das Bundesgesetz mit 1. Jänner 2001 in Kraft (Vorbehalt wie in Z 1): `besteht` (in Kraft) am oder nach dem 1. 1. 2001, wenn sich nichts anderes aus den einzelnen Artikeln ergibt; davor ‚nicht geregelt‘.
    * @key art33/abs1/satz1, art33/abs1/z2 -/
def art33Abs1Z2 : Regel :=
  { novelle := "BGBl. I Nr. 26/2000", ereignis := .stichtag, fenster := .ab ⟨2001, 1, 1⟩,
    art := .anordnung, zusatz := .vorbehalt, wirkung := .inKraft,
    bereiche :=
      [Bereich.ganz "Gerichtliches Einbringungsgesetz 1962"] }

/-- **Art 33 Abs 1 Satz 1 und Z 3 (BGBl. I Nr. 26/2000):** Hinsichtlich der Art. 3 (GOG), 4 (ZPO), 5 (StPO 1975), 6 (StVG), 11 (FinStrG), 27 (AlSAG), 28 (UFG) und 29 (TKG) tritt das Bundesgesetz mit 1. Juni 2000 in Kraft (Vorbehalt wie in Z 1): `besteht` (in Kraft) am oder nach dem 1. 6. 2000, wenn sich nichts anderes aus den einzelnen Artikeln ergibt; davor ‚nicht geregelt‘.
    * @key art33/abs1/satz1, art33/abs1/z3 -/
def art33Abs1Z3 : Regel :=
  { novelle := "BGBl. I Nr. 26/2000", ereignis := .stichtag, fenster := .ab ⟨2000, 6, 1⟩,
    art := .anordnung, zusatz := .vorbehalt, wirkung := .inKraft,
    bereiche :=
      [Bereich.stelle "BGBl. I Nr. 26/2000" "Art. 3 (Gerichtsorganisationsgesetz)",
      Bereich.stelle "BGBl. I Nr. 26/2000" "Art. 4 (Zivilprozessordnung)",
      Bereich.stelle "BGBl. I Nr. 26/2000" "Art. 5 (Strafprozessordnung 1975)",
      Bereich.stelle "BGBl. I Nr. 26/2000" "Art. 6 (Strafvollzugsgesetz)",
      Bereich.stelle "BGBl. I Nr. 26/2000" "Art. 11 (Finanzstrafgesetz)",
      Bereich.stelle "BGBl. I Nr. 26/2000" "Art. 27 (Altlastensanierungsgesetz)",
      Bereich.stelle "BGBl. I Nr. 26/2000" "Art. 28 (Umweltförderungsgesetz)",
      Bereich.stelle "BGBl. I Nr. 26/2000" "Art. 29 (Telekommunikationsgesetz)"] }

/-- **Art 33 Abs 3 (BGBl. I Nr. 26/2000):** Art. 7 Z 1 bis 3 und 5 bis 13 (GGG) sind auf alle Schriften und Amtshandlungen anzuwenden, hinsichtlich deren der Anspruch auf die Gebühr nach dem 31. Mai 2000 begründet wird: `besteht` für Gebührenansprüche, die nach dem 31. 5. 2000 begründet werden; sonst ‚nicht geregelt‘.
    * @key art33/abs3 -/
def art33Abs3 : Regel :=
  { novelle := "BGBl. I Nr. 26/2000", ereignis := .gebuehrenanspruchBegruendet, fenster := .nach ⟨2000, 5, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "GGG" "§ 4 Abs. 2 und 4",
      Bereich.stelle "GGG" "Entfall des § 6a",
      Bereich.stelle "GGG" "§ 31",
      Bereich.stelle "GGG" "Anmerkung 9 zu Tarifpost 1",
      Bereich.stelle "GGG" "Anmerkung 6 zu Tarifpost 2",
      Bereich.stelle "GGG" "Anmerkung 6 zu Tarifpost 3",
      Bereich.stelle "GGG" "Tarifpost 6, 13 und 14"] }

/-- **Art 33 Abs 4 Satz 1 (BGBl. I Nr. 26/2000):** Mit Ablauf des 31. Dezember 2000 werden die Einbringungsstellen bei den Oberlandesgerichten Linz, Graz und Innsbruck aufgelassen: `besteht` (aufgelassen) ab dem 1. 1. 2001; am 31. 12. 2000 selbst besteht die Einbringungsstelle noch (‚nicht geregelt‘: der Text sagt nur, wann sie endet).
    * @key art33/abs4/satz1 -/
def art33Abs4Satz1 : Regel :=
  { novelle := "BGBl. I Nr. 26/2000", ereignis := .stichtag, fenster := .nach ⟨2000, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .aufgelassen,
    bereiche :=
      [Bereich.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck"] }

/-- **Art 33 Abs 4 Satz 2 (BGBl. I Nr. 26/2000):** Die Einbringungsstelle beim Oberlandesgericht Wien erhält mit Wirkung vom 1. Jänner 2001 die Bezeichnung ‚Einbringungsstelle‘ und ist mit diesem Tag auch für die Aufgaben der aufgelassenen Einbringungsstellen bei den anderen Oberlandesgerichten zuständig: `besteht` (Bezeichnung und Zuständigkeit) am oder nach dem 1. 1. 2001; davor ‚nicht geregelt‘.
    * @key art33/abs4/satz2 -/
def art33Abs4Satz2 : Regel :=
  { novelle := "BGBl. I Nr. 26/2000", ereignis := .stichtag, fenster := .ab ⟨2001, 1, 1⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .zustaendigkeitUebergang,
    bereiche :=
      [Bereich.stelle "Einbringungsstellen" "beim Oberlandesgericht Wien"] }

/-- **Art 33 Abs 4 Satz 3 (BGBl. I Nr. 26/2000):** Eintreibungen sowie Stundungs- und Nachlassverfahren, die im Zeitpunkt des Inkrafttretens des Art. 8 bei den Einbringungsstellen bei den Oberlandesgerichten Linz, Graz und Innsbruck anhängig sind, sind ab diesem Zeitpunkt von der Einbringungsstelle weiter zu führen: `besteht` (weiterzuführen) ab dem 1. 1. 2001, wenn sie bei einer der aufgelassenen Einbringungsstellen anhängig waren (Wertung `ja`); sonst ‚nicht geregelt‘.
    * @key art33/abs4/satz3 -/
def art33Abs4Satz3 : Regel :=
  { novelle := "BGBl. I Nr. 26/2000", ereignis := .stichtag, fenster := .ab ⟨2001, 1, 1⟩,
    art := .anordnung, zusatz := .voraussetzung, wirkung := .weiterzufuehren,
    bereiche :=
      [Bereich.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck anhängige Eintreibungen sowie Stundungs- und Nachlassverfahren"] }

/-- **Art 96 Z 1 (BGBl. I Nr. 98/2001):** Die Bestimmungen dieses Abschnitts treten, soweit im Folgenden nichts anderes bestimmt ist, mit 1. Jänner 2002 in Kraft: `besteht` (in Kraft) am oder nach dem 1. 1. 2002, wenn nichts anderes bestimmt ist (Wertung `nein`); bestimmt eine andere Ziffer etwas anderes (`ja`), sagt die Ziffer nichts; davor ‚nicht geregelt‘.
    * @key art96/z1 -/
def art96Z1 : Regel :=
  { novelle := "BGBl. I Nr. 98/2001", ereignis := .stichtag, fenster := .ab ⟨2002, 1, 1⟩,
    art := .anordnung, zusatz := .vorbehalt, wirkung := .inKraft,
    bereiche :=
      [Bereich.ganz "BGBl. I Nr. 98/2001"] }

/-- **Art 96 Z 4 (BGBl. I Nr. 98/2001):** Art. 36 Z 2, 39, 47, 50, 51, 55, 58, 61 Z 4 und 5, 69 Z 7, 74 Z 3 und 4, 75 Z 9, 80 Z 2, 81, 83 Z 2 sowie 94 Z 4 bis 6 und 10 (§§ 199 Abs. 1, 200 Abs. 1, 220 Abs. 1, 448a Abs. 1 ZPO und die in Klammern genannten Bestimmungen anderer Gesetze) sind auf Handlungen anzuwenden, die nach dem 31. Dezember 2001 gesetzt worden sind: `besteht` für Handlungen nach dem 31. 12. 2001; sonst ‚nicht geregelt‘.
    * @key art96/z4 -/
def art96Z4 : Regel :=
  { novelle := "BGBl. I Nr. 98/2001", ereignis := .handlungGesetzt, fenster := .nach ⟨2001, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "AktG" "§ 258 Abs. 1",
      Bereich.ganz "Ausbeutungsverordnung",
      Bereich.ganz "Eisenbahnbuchanlegungsgesetz",
      Bereich.ganz "Firmenbuchgesetz",
      Bereich.ganz "Fortpflanzungsmedizingesetz",
      Bereich.ganz "GmbH-Gesetz",
      Bereich.ganz "HGB",
      Bereich.stelle "Kartellgesetz" "§§ 137 Abs. 1 und 142",
      Bereich.stelle "Notariatsordnung" "§ 186",
      Bereich.stelle "Produktsicherheitsgesetz 1994" "§§ 20 und 21",
      Bereich.stelle "Rechtsanwaltsordnung" "§ 57",
      Bereich.stelle "Rohrleitungsgesetz" "§ 41",
      Bereich.ganz "Scheckgesetz",
      Bereich.stelle "Tiroler Grundbuchsanlegungsreichsgesetz" "§ 11 Abs. 2",
      Bereich.stelle "Vorarlberger Grundbuchsanlegungsreichsgesetz" "§ 11 Abs. 2",
      Bereich.pars "ZPO" ⟨199, ""⟩ ⟨199, ""⟩ (some 1),
      Bereich.pars "ZPO" ⟨200, ""⟩ ⟨200, ""⟩ (some 1),
      Bereich.pars "ZPO" ⟨220, ""⟩ ⟨220, ""⟩ (some 1),
      Bereich.pars "ZPO" ⟨448, "a"⟩ ⟨448, "a"⟩ (some 1)] }

/-- **Art 96 Z 5 (BGBl. I Nr. 98/2001):** Art. 37 Z 1 und 2, 49 Z 3, 63 Z 6 sowie 94 Z 7, 8, 13, 17 und 18 (§§ 42 Abs. 1 Z 1, 44 Abs. 2 ASGG, § 66 Abs. 2 EO, § 138 Abs. 4 KO, §§ 332 Abs. 1 und Abs. 2, 440 Abs. 6, 501 Abs. 1, 517 Abs. 1, 518 Abs. 3 ZPO) sind anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2001 liegt: `besteht` für Entscheidungen erster Instanz nach dem 31. 12. 2001; sonst ‚nicht geregelt‘.
    * @key art96/z5 -/
def art96Z5 : Regel :=
  { novelle := "BGBl. I Nr. 98/2001", ereignis := .entscheidungErsterInstanz, fenster := .nach ⟨2001, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "ASGG" "§§ 42 Abs. 1 Z 1 und 44 Abs. 2",
      Bereich.stelle "EO" "§ 66 Abs. 2",
      Bereich.stelle "KO" "§ 138 Abs. 4",
      Bereich.pars "ZPO" ⟨332, ""⟩ ⟨332, ""⟩ (some 1),
      Bereich.pars "ZPO" ⟨332, ""⟩ ⟨332, ""⟩ (some 2),
      Bereich.pars "ZPO" ⟨440, ""⟩ ⟨440, ""⟩ (some 6),
      Bereich.pars "ZPO" ⟨501, ""⟩ ⟨501, ""⟩ (some 1),
      Bereich.pars "ZPO" ⟨517, ""⟩ ⟨517, ""⟩ (some 1),
      Bereich.pars "ZPO" ⟨518, ""⟩ ⟨518, ""⟩ (some 3)] }

/-- **Art 96 Z 6 (BGBl. I Nr. 98/2001):** Art. 37 Z 3, 41 Z 1 bis 3 sowie 94 Z 12, 14 bis 16 und 21 (§ 46 Abs. 3 Z 1 ASGG, §§ 13 Abs. 2, 14 Abs. 3 und Abs. 5, 14a Abs. 1 AußStrG, §§ 500 Abs. 2 Z 1, 502 Abs. 2, Abs. 3 und Abs. 4, 505 Abs. 4, 508 Abs. 1, 528 Abs. 2 Z 1 und Z 1a ZPO) sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 2001 liegt: `besteht` für Entscheidungen zweiter Instanz nach dem 31. 12. 2001; sonst ‚nicht geregelt‘.
    * @key art96/z6 -/
def art96Z6 : Regel :=
  { novelle := "BGBl. I Nr. 98/2001", ereignis := .entscheidungZweiterInstanz, fenster := .nach ⟨2001, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "ASGG" "§ 46 Abs. 3 Z 1",
      Bereich.stelle "AußStrG" "§§ 13 Abs. 2, 14 Abs. 3 und Abs. 5, 14a Abs. 1",
      Bereich.stelle "ZPO" "§ 500 Abs. 2 Z 1",
      Bereich.pars "ZPO" ⟨502, ""⟩ ⟨502, ""⟩ (some 2),
      Bereich.pars "ZPO" ⟨502, ""⟩ ⟨502, ""⟩ (some 3),
      Bereich.pars "ZPO" ⟨502, ""⟩ ⟨502, ""⟩ (some 4),
      Bereich.pars "ZPO" ⟨505, ""⟩ ⟨505, ""⟩ (some 4),
      Bereich.pars "ZPO" ⟨508, ""⟩ ⟨508, ""⟩ (some 1),
      Bereich.stelle "ZPO" "§ 528 Abs. 2 Z 1 und Z 1a"] }

/-- **Art 96 Z 13 (BGBl. I Nr. 98/2001):** Art. 49 Z 1 und 2, 59 (Jurisdiktionsnorm), 77 Z 2, 3 und 5 sowie 94 Z 1, 2, 9 und 11 (§§ 54b Abs. 1 Z 2, 54g EO, §§ 17a Abs. 2 Z 1, 18 Abs. 2 Z 1 lit. a, 22 Abs. 2 Z 1 lit. b und Z 2 lit. a RPflG, §§ 27 Abs. 1 und Abs. 3, 29 Abs. 1, 448 Abs. 1, 451 Abs. 1 ZPO) sind auf Verfahren anzuwenden, in denen die Klage oder der verfahrenseinleitende Antrag bei Gericht nach dem 31. Dezember 2001 angebracht wird: `besteht` für Klagen oder Anträge nach dem 31. 12. 2001; sonst ‚nicht geregelt‘.
    * @key art96/z13 -/
def art96Z13 : Regel :=
  { novelle := "BGBl. I Nr. 98/2001", ereignis := .klageAngebracht, fenster := .nach ⟨2001, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "EO" "§§ 54b Abs. 1 Z 2 und 54g",
      Bereich.ganz "Jurisdiktionsnorm",
      Bereich.stelle "RPflG" "§§ 17a Abs. 2 Z 1, 18 Abs. 2 Z 1 lit. a, 22 Abs. 2 Z 1 lit. b und Z 2 lit. a",
      Bereich.pars "ZPO" ⟨27, ""⟩ ⟨27, ""⟩ (some 1),
      Bereich.pars "ZPO" ⟨27, ""⟩ ⟨27, ""⟩ (some 3),
      Bereich.pars "ZPO" ⟨29, ""⟩ ⟨29, ""⟩ (some 1),
      Bereich.pars "ZPO" ⟨448, ""⟩ ⟨448, ""⟩ (some 1),
      Bereich.pars "ZPO" ⟨451, ""⟩ ⟨451, ""⟩ (some 1)] }

/-- **Art 96 Z 26 Satz 1 (BGBl. I Nr. 98/2001):** Die Art. 76 (RATG) sowie 94 Z 3, 6, 19 und 20 (§§ 69, 220 Abs. 3, 521 Abs. 1, 521a Abs. 1 ZPO) treten nach Ablauf des Tages der Kundmachung des Bundesgesetzes in Kraft: `besteht` (in Kraft) für Tage nach dem Kundmachungstag (der Tag der Kundmachung selbst zählt nicht); sonst ‚nicht geregelt‘. Der Kundmachungstag steht nicht im Text und ist Eingabe (Parameter `kundmachungAm`).
    * @key art96/z26 -/
def art96Z26Satz1 (kundmachungAm : Datum) : Regel :=
  { novelle := "BGBl. I Nr. 98/2001", ereignis := .stichtag, fenster := .nach kundmachungAm,
    art := .anordnung, zusatz := .keiner, wirkung := .inKraft,
    bereiche :=
      [Bereich.ganz "RATG",
      Bereich.p "ZPO" 69,
      Bereich.pars "ZPO" ⟨220, ""⟩ ⟨220, ""⟩ (some 3),
      Bereich.pars "ZPO" ⟨521, ""⟩ ⟨521, ""⟩ (some 1),
      Bereich.pars "ZPO" ⟨521, "a"⟩ ⟨521, "a"⟩ (some 1)] }

/-- **Art 96 Z 26 Satz 2 (BGBl. I Nr. 98/2001):** Art. 76 (RATG) sowie die §§ 521 und 521a ZPO in der Fassung des Bundesgesetzes sind anzuwenden, wenn die angefochtene Entscheidung nach diesem Zeitpunkt (nach Ablauf des Tages der Kundmachung) ergangen ist: `besteht` für Entscheidungen, die nach dem Kundmachungstag ergangen sind; sonst ‚nicht geregelt‘. Der Kundmachungstag ist Eingabe (Parameter `kundmachungAm`).
    * @key art96/z26 -/
def art96Z26Satz2 (kundmachungAm : Datum) : Regel :=
  { novelle := "BGBl. I Nr. 98/2001", ereignis := .angefochteneEntscheidungErgangen, fenster := .nach kundmachungAm,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.ganz "RATG",
      Bereich.p "ZPO" 521,
      Bereich.pz "ZPO" 521 "a"] }

/-! ## Beispiele und Sätze -/

/-- Grenzfälle zu Art 10 § 2 (BGBl. Nr. 624/1994): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art10p2_grenzen :
    art10p2.geltung (zpo 321) .vernehmung (kt 1994 12 31) .nein = .nichtGeregelt ∧
    art10p2.geltung (zpo 321) .vernehmung (kt 1995 1 1) .nein = .besteht ∧
    art10p2.folge (zpo 321) .vernehmung (kt 1995 1 1) .nein = some .neueFassungAnzuwenden ∧
    art10p2.folge (zpo 321) .vernehmung (kt 1994 12 31) .nein = none ∧
    art10p2.geltung (zpo 321) .vernehmung (kt 1995 1 1) .nein = .besteht ∧
    art10p2.geltung (zpo 321) .klageEingelangt (kt 1995 1 1) .nein = .nichtGeregelt ∧
    (art10p2.bereiche.getD 0 (.ganz "")).erfasst (zpo 321) = true ∧
    (art10p2.bereiche.getD 0 (.ganz "")).erfasst (zpo 321) = true ∧
    (art10p2.bereiche.getD 0 (.ganz "")).erfasst (zpo 320) = false ∧
    (art10p2.bereiche.getD 0 (.ganz "")).erfasst (zpo 322) = false ∧
    art10p2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .vernehmung (kt 1995 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 8 Abs 1 Satz 1 (BGBl. Nr. 519/1995): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art8Abs1Satz1_grenzen :
    art8Abs1Satz1.geltung (.stelle "EO" "§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381") .stichtag (kt 1995 9 30) .nein = .nichtGeregelt ∧
    art8Abs1Satz1.geltung (.stelle "EO" "§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381") .stichtag (kt 1995 10 1) .nein = .besteht ∧
    art8Abs1Satz1.folge (.stelle "EO" "§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381") .stichtag (kt 1995 10 1) .nein = some .inKraft ∧
    art8Abs1Satz1.folge (.stelle "EO" "§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381") .stichtag (kt 1995 9 30) .nein = none ∧
    art8Abs1Satz1.geltung (.stelle "EO" "§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381") .stichtag (kt 1995 10 1) .nein = .besteht ∧
    art8Abs1Satz1.geltung (.stelle "BGBl. Nr. 519/1995" "Art. IV") .stichtag (kt 1995 10 1) .nein = .besteht ∧
    art8Abs1Satz1.geltung (.stelle "BGBl. Nr. 519/1995" "Art. VI") .stichtag (kt 1995 10 1) .nein = .besteht ∧
    art8Abs1Satz1.geltung (.stelle "EO" "§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381") .klageEingelangt (kt 1995 10 1) .nein = .nichtGeregelt ∧
    art8Abs1Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 1995 10 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 8 Abs 1 Satz 2 (BGBl. Nr. 519/1995): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art8Abs1Satz2_grenzen :
    art8Abs1Satz2.geltung (.stelle "EO" "§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381") .antragAngebracht (kt 1995 9 30) .nein = .nichtGeregelt ∧
    art8Abs1Satz2.geltung (.stelle "EO" "§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381") .antragAngebracht (kt 1995 10 1) .nein = .besteht ∧
    art8Abs1Satz2.folge (.stelle "EO" "§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381") .antragAngebracht (kt 1995 10 1) .nein = some .neueFassungAnzuwenden ∧
    art8Abs1Satz2.folge (.stelle "EO" "§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381") .antragAngebracht (kt 1995 9 30) .nein = none ∧
    art8Abs1Satz2.geltung (.stelle "EO" "§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381") .antragAngebracht (kt 1995 10 1) .nein = .besteht ∧
    art8Abs1Satz2.geltung (.stelle "BGBl. Nr. 519/1995" "Art. IV") .antragAngebracht (kt 1995 10 1) .nein = .besteht ∧
    art8Abs1Satz2.geltung (.stelle "BGBl. Nr. 519/1995" "Art. VI") .antragAngebracht (kt 1995 10 1) .nein = .besteht ∧
    art8Abs1Satz2.geltung (.stelle "EO" "§§ 31, 39, 42, 79 bis 86a, 370, 379 und 381") .klageEingelangt (kt 1995 10 1) .nein = .nichtGeregelt ∧
    art8Abs1Satz2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .antragAngebracht (kt 1995 10 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 32 Z 8 (BGBl. I Nr. 140/1997) (Teil 1 von 5): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art32Z8_grenzen :
    art32Z8.geltung (.stelle "JN" "§§ 7a, 27a, 28, 29, 32, 42 bis 44 und 49 Abs. 1") .klageAngebracht (kt 1997 12 31) .nein = .nichtGeregelt ∧
    art32Z8.geltung (.stelle "JN" "§§ 7a, 27a, 28, 29, 32, 42 bis 44 und 49 Abs. 1") .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.folge (.stelle "JN" "§§ 7a, 27a, 28, 29, 32, 42 bis 44 und 49 Abs. 1") .klageAngebracht (kt 1998 1 1) .nein = some .neueFassungAnzuwenden ∧
    art32Z8.folge (.stelle "JN" "§§ 7a, 27a, 28, 29, 32, 42 bis 44 und 49 Abs. 1") .klageAngebracht (kt 1997 12 31) .nein = none ∧
    art32Z8.geltung (.stelle "JN" "§§ 7a, 27a, 28, 29, 32, 42 bis 44 und 49 Abs. 1") .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (.stelle "JN" "§§ 51, 52 und 56") .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (.stelle "JN" "§ 104") .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 27) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 29) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 182) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 230) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpoZ 230 "a") .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 239) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 240) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 243) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 260) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 261) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 448) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 451) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 471) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 475) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 477) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 501) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 517) .klageAngebracht (kt 1998 1 1) .nein = .besteht := by decide

/-- Grenzfälle zu Art 32 Z 8 (BGBl. I Nr. 140/1997) (Teil 2 von 5): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art32Z8_grenzen2 :
    art32Z8.geltung (zpo 518) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (zpo 550) .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (.stelle "EO" "§§ 38, 54b und 66") .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (.stelle "VersVG" "§ 15b") .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (.stelle "GEG 1962" "§ 2") .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (.stelle "Bundesgesetz über die Bestimmung der Kosten, die einem durch die Bezirksverwaltungsbehörde vertretenen Minderjährigen in gerichtlichen Verfahren zu ersetzen sind" "§ 1") .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (.stelle "KSchG" "§ 14") .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (.stelle "ASGG" "§§ 9, 38 und 44, soweit sich dessen Abs. 1 nicht auf den § 508 ZPO bezieht") .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (.stelle "UVG 1985" "§ 32") .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (.stelle "RpflG" "§§ 19 und 22") .klageAngebracht (kt 1998 1 1) .nein = .besteht ∧
    art32Z8.geltung (.stelle "JN" "§§ 7a, 27a, 28, 29, 32, 42 bis 44 und 49 Abs. 1") .klageEingelangt (kt 1998 1 1) .nein = .nichtGeregelt ∧
    (art32Z8.bereiche.getD 3 (.ganz "")).erfasst (zpo 27) = true ∧
    (art32Z8.bereiche.getD 3 (.ganz "")).erfasst (zpo 27) = true ∧
    (art32Z8.bereiche.getD 3 (.ganz "")).erfasst (zpo 26) = false ∧
    (art32Z8.bereiche.getD 3 (.ganz "")).erfasst (zpo 28) = false ∧
    (art32Z8.bereiche.getD 4 (.ganz "")).erfasst (zpo 29) = true ∧
    (art32Z8.bereiche.getD 4 (.ganz "")).erfasst (zpo 29) = true ∧
    (art32Z8.bereiche.getD 4 (.ganz "")).erfasst (zpo 28) = false ∧
    (art32Z8.bereiche.getD 4 (.ganz "")).erfasst (zpo 30) = false ∧
    (art32Z8.bereiche.getD 5 (.ganz "")).erfasst (zpo 182) = true ∧
    (art32Z8.bereiche.getD 5 (.ganz "")).erfasst (zpo 182) = true ∧
    (art32Z8.bereiche.getD 5 (.ganz "")).erfasst (zpo 181) = false ∧
    (art32Z8.bereiche.getD 5 (.ganz "")).erfasst (zpo 183) = false ∧
    (art32Z8.bereiche.getD 6 (.ganz "")).erfasst (zpo 230) = true := by decide

/-- Grenzfälle zu Art 32 Z 8 (BGBl. I Nr. 140/1997) (Teil 3 von 5): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art32Z8_grenzen3 :
    (art32Z8.bereiche.getD 6 (.ganz "")).erfasst (zpo 230) = true ∧
    (art32Z8.bereiche.getD 6 (.ganz "")).erfasst (zpo 229) = false ∧
    (art32Z8.bereiche.getD 6 (.ganz "")).erfasst (zpo 231) = false ∧
    (art32Z8.bereiche.getD 7 (.ganz "")).erfasst (zpoZ 230 "a") = true ∧
    (art32Z8.bereiche.getD 7 (.ganz "")).erfasst (zpoZ 230 "a") = true ∧
    (art32Z8.bereiche.getD 7 (.ganz "")).erfasst (zpo 230) = false ∧
    (art32Z8.bereiche.getD 7 (.ganz "")).erfasst (zpo 231) = false ∧
    (art32Z8.bereiche.getD 8 (.ganz "")).erfasst (zpo 239) = true ∧
    (art32Z8.bereiche.getD 8 (.ganz "")).erfasst (zpo 239) = true ∧
    (art32Z8.bereiche.getD 8 (.ganz "")).erfasst (zpo 238) = false ∧
    (art32Z8.bereiche.getD 8 (.ganz "")).erfasst (zpo 240) = false ∧
    (art32Z8.bereiche.getD 9 (.ganz "")).erfasst (zpo 240) = true ∧
    (art32Z8.bereiche.getD 9 (.ganz "")).erfasst (zpo 240) = true ∧
    (art32Z8.bereiche.getD 9 (.ganz "")).erfasst (zpo 239) = false ∧
    (art32Z8.bereiche.getD 9 (.ganz "")).erfasst (zpo 241) = false ∧
    (art32Z8.bereiche.getD 10 (.ganz "")).erfasst (zpo 243) = true ∧
    (art32Z8.bereiche.getD 10 (.ganz "")).erfasst (zpo 243) = true ∧
    (art32Z8.bereiche.getD 10 (.ganz "")).erfasst (zpo 242) = false ∧
    (art32Z8.bereiche.getD 10 (.ganz "")).erfasst (zpo 244) = false ∧
    (art32Z8.bereiche.getD 11 (.ganz "")).erfasst (zpo 260) = true ∧
    (art32Z8.bereiche.getD 11 (.ganz "")).erfasst (zpo 260) = true ∧
    (art32Z8.bereiche.getD 11 (.ganz "")).erfasst (zpo 259) = false ∧
    (art32Z8.bereiche.getD 11 (.ganz "")).erfasst (zpo 261) = false ∧
    (art32Z8.bereiche.getD 12 (.ganz "")).erfasst (zpo 261) = true := by decide

/-- Grenzfälle zu Art 32 Z 8 (BGBl. I Nr. 140/1997) (Teil 4 von 5): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art32Z8_grenzen4 :
    (art32Z8.bereiche.getD 12 (.ganz "")).erfasst (zpo 261) = true ∧
    (art32Z8.bereiche.getD 12 (.ganz "")).erfasst (zpo 260) = false ∧
    (art32Z8.bereiche.getD 12 (.ganz "")).erfasst (zpo 262) = false ∧
    (art32Z8.bereiche.getD 13 (.ganz "")).erfasst (zpo 448) = true ∧
    (art32Z8.bereiche.getD 13 (.ganz "")).erfasst (zpo 448) = true ∧
    (art32Z8.bereiche.getD 13 (.ganz "")).erfasst (zpo 447) = false ∧
    (art32Z8.bereiche.getD 13 (.ganz "")).erfasst (zpo 449) = false ∧
    (art32Z8.bereiche.getD 14 (.ganz "")).erfasst (zpo 451) = true ∧
    (art32Z8.bereiche.getD 14 (.ganz "")).erfasst (zpo 451) = true ∧
    (art32Z8.bereiche.getD 14 (.ganz "")).erfasst (zpo 450) = false ∧
    (art32Z8.bereiche.getD 14 (.ganz "")).erfasst (zpo 452) = false ∧
    (art32Z8.bereiche.getD 15 (.ganz "")).erfasst (zpo 471) = true ∧
    (art32Z8.bereiche.getD 15 (.ganz "")).erfasst (zpo 471) = true ∧
    (art32Z8.bereiche.getD 15 (.ganz "")).erfasst (zpo 470) = false ∧
    (art32Z8.bereiche.getD 15 (.ganz "")).erfasst (zpo 472) = false ∧
    (art32Z8.bereiche.getD 16 (.ganz "")).erfasst (zpo 475) = true ∧
    (art32Z8.bereiche.getD 16 (.ganz "")).erfasst (zpo 475) = true ∧
    (art32Z8.bereiche.getD 16 (.ganz "")).erfasst (zpo 474) = false ∧
    (art32Z8.bereiche.getD 16 (.ganz "")).erfasst (zpo 476) = false ∧
    (art32Z8.bereiche.getD 17 (.ganz "")).erfasst (zpo 477) = true ∧
    (art32Z8.bereiche.getD 17 (.ganz "")).erfasst (zpo 477) = true ∧
    (art32Z8.bereiche.getD 17 (.ganz "")).erfasst (zpo 476) = false ∧
    (art32Z8.bereiche.getD 17 (.ganz "")).erfasst (zpo 478) = false ∧
    (art32Z8.bereiche.getD 18 (.ganz "")).erfasst (zpo 501) = true := by decide

/-- Grenzfälle zu Art 32 Z 8 (BGBl. I Nr. 140/1997) (Teil 5 von 5): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art32Z8_grenzen5 :
    (art32Z8.bereiche.getD 18 (.ganz "")).erfasst (zpo 501) = true ∧
    (art32Z8.bereiche.getD 18 (.ganz "")).erfasst (zpo 500) = false ∧
    (art32Z8.bereiche.getD 18 (.ganz "")).erfasst (zpo 502) = false ∧
    (art32Z8.bereiche.getD 19 (.ganz "")).erfasst (zpo 517) = true ∧
    (art32Z8.bereiche.getD 19 (.ganz "")).erfasst (zpo 517) = true ∧
    (art32Z8.bereiche.getD 19 (.ganz "")).erfasst (zpo 516) = false ∧
    (art32Z8.bereiche.getD 19 (.ganz "")).erfasst (zpo 518) = false ∧
    (art32Z8.bereiche.getD 20 (.ganz "")).erfasst (zpo 518) = true ∧
    (art32Z8.bereiche.getD 20 (.ganz "")).erfasst (zpo 518) = true ∧
    (art32Z8.bereiche.getD 20 (.ganz "")).erfasst (zpo 517) = false ∧
    (art32Z8.bereiche.getD 20 (.ganz "")).erfasst (zpo 519) = false ∧
    (art32Z8.bereiche.getD 21 (.ganz "")).erfasst (zpo 550) = true ∧
    (art32Z8.bereiche.getD 21 (.ganz "")).erfasst (zpo 550) = true ∧
    (art32Z8.bereiche.getD 21 (.ganz "")).erfasst (zpo 549) = false ∧
    (art32Z8.bereiche.getD 21 (.ganz "")).erfasst (zpo 551) = false ∧
    art32Z8.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageAngebracht (kt 1998 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 32 Z 9 (BGBl. I Nr. 140/1997) (Teil 1 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art32Z9_grenzen :
    art32Z9.geltung (zpo 63) .antragGestellt (kt 1997 12 31) .nein = .nichtGeregelt ∧
    art32Z9.geltung (zpo 63) .antragGestellt (kt 1998 1 1) .nein = .besteht ∧
    art32Z9.folge (zpo 63) .antragGestellt (kt 1998 1 1) .nein = some .neueFassungAnzuwenden ∧
    art32Z9.folge (zpo 63) .antragGestellt (kt 1997 12 31) .nein = none ∧
    art32Z9.geltung (zpo 63) .antragGestellt (kt 1998 1 1) .nein = .besteht ∧
    art32Z9.geltung (zpo 64) .antragGestellt (kt 1998 1 1) .nein = .besteht ∧
    art32Z9.geltung (zpo 68) .antragGestellt (kt 1998 1 1) .nein = .besteht ∧
    art32Z9.geltung (zpo 71) .antragGestellt (kt 1998 1 1) .nein = .besteht ∧
    art32Z9.geltung (zpo 73) .antragGestellt (kt 1998 1 1) .nein = .besteht ∧
    art32Z9.geltung (zpo 85) .antragGestellt (kt 1998 1 1) .nein = .besteht ∧
    art32Z9.geltung (zpo 464) .antragGestellt (kt 1998 1 1) .nein = .besteht ∧
    art32Z9.geltung (.stelle "GGG" "§ 31") .antragGestellt (kt 1998 1 1) .nein = .besteht ∧
    art32Z9.geltung (zpo 63) .klageEingelangt (kt 1998 1 1) .nein = .nichtGeregelt ∧
    (art32Z9.bereiche.getD 0 (.ganz "")).erfasst (zpo 63) = true ∧
    (art32Z9.bereiche.getD 0 (.ganz "")).erfasst (zpo 63) = true ∧
    (art32Z9.bereiche.getD 0 (.ganz "")).erfasst (zpo 62) = false ∧
    (art32Z9.bereiche.getD 0 (.ganz "")).erfasst (zpo 64) = false ∧
    (art32Z9.bereiche.getD 1 (.ganz "")).erfasst (zpo 64) = true ∧
    (art32Z9.bereiche.getD 1 (.ganz "")).erfasst (zpo 64) = true ∧
    (art32Z9.bereiche.getD 1 (.ganz "")).erfasst (zpo 63) = false ∧
    (art32Z9.bereiche.getD 1 (.ganz "")).erfasst (zpo 65) = false ∧
    (art32Z9.bereiche.getD 2 (.ganz "")).erfasst (zpo 68) = true ∧
    (art32Z9.bereiche.getD 2 (.ganz "")).erfasst (zpo 68) = true ∧
    (art32Z9.bereiche.getD 2 (.ganz "")).erfasst (zpo 67) = false := by decide

/-- Grenzfälle zu Art 32 Z 9 (BGBl. I Nr. 140/1997) (Teil 2 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art32Z9_grenzen2 :
    (art32Z9.bereiche.getD 2 (.ganz "")).erfasst (zpo 69) = false ∧
    (art32Z9.bereiche.getD 3 (.ganz "")).erfasst (zpo 71) = true ∧
    (art32Z9.bereiche.getD 3 (.ganz "")).erfasst (zpo 71) = true ∧
    (art32Z9.bereiche.getD 3 (.ganz "")).erfasst (zpo 70) = false ∧
    (art32Z9.bereiche.getD 3 (.ganz "")).erfasst (zpo 72) = false ∧
    (art32Z9.bereiche.getD 4 (.ganz "")).erfasst (zpo 73) = true ∧
    (art32Z9.bereiche.getD 4 (.ganz "")).erfasst (zpo 73) = true ∧
    (art32Z9.bereiche.getD 4 (.ganz "")).erfasst (zpo 72) = false ∧
    (art32Z9.bereiche.getD 4 (.ganz "")).erfasst (zpo 74) = false ∧
    (art32Z9.bereiche.getD 5 (.ganz "")).erfasst (zpo 85) = true ∧
    (art32Z9.bereiche.getD 5 (.ganz "")).erfasst (zpo 85) = true ∧
    (art32Z9.bereiche.getD 5 (.ganz "")).erfasst (zpo 84) = false ∧
    (art32Z9.bereiche.getD 5 (.ganz "")).erfasst (zpo 86) = false ∧
    (art32Z9.bereiche.getD 6 (.ganz "")).erfasst (zpo 464) = true ∧
    (art32Z9.bereiche.getD 6 (.ganz "")).erfasst (zpo 464) = true ∧
    (art32Z9.bereiche.getD 6 (.ganz "")).erfasst (zpo 463) = false ∧
    (art32Z9.bereiche.getD 6 (.ganz "")).erfasst (zpo 465) = false ∧
    art32Z9.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .antragGestellt (kt 1998 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 32 Z 10 (BGBl. I Nr. 140/1997): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art32Z10_grenzen :
    art32Z10.geltung (zpo 179) .stichtag (kt 1998 6 30) .ja = .ausgeschlossen ∧
    art32Z10.geltung (zpo 179) .stichtag (kt 1998 7 1) .ja = .besteht ∧
    art32Z10.folge (zpo 179) .stichtag (kt 1998 7 1) .ja = some .neueFassungAnzuwenden ∧
    art32Z10.folge (zpo 179) .stichtag (kt 1998 6 30) .ja = none ∧
    art32Z10.geltung (zpo 179) .stichtag (kt 1998 7 1) .ja = .besteht ∧
    art32Z10.geltung (zpo 275) .stichtag (kt 1998 7 1) .ja = .besteht ∧
    art32Z10.geltung (zpo 179) .klageEingelangt (kt 1998 7 1) .ja = .nichtGeregelt ∧
    art32Z10.geltung (zpo 179) .stichtag (kt 1998 7 1) .nein = .nichtGeregelt ∧
    art32Z10.geltung (zpo 179) .stichtag (kt 1998 7 1) .offen = .offen ∧
    art32Z10.geltung (zpo 179) .stichtag (kt 1998 6 30) .offen = .offen ∧
    art32Z10.geltung (zpo 179) .stichtag (kt 1998 6 30) .nein = .nichtGeregelt ∧
    (art32Z10.bereiche.getD 0 (.ganz "")).erfasst (zpo 179) = true ∧
    (art32Z10.bereiche.getD 0 (.ganz "")).erfasst (zpo 179) = true ∧
    (art32Z10.bereiche.getD 0 (.ganz "")).erfasst (zpo 178) = false ∧
    (art32Z10.bereiche.getD 0 (.ganz "")).erfasst (zpo 180) = false ∧
    (art32Z10.bereiche.getD 1 (.ganz "")).erfasst (zpo 275) = true ∧
    (art32Z10.bereiche.getD 1 (.ganz "")).erfasst (zpo 275) = true ∧
    (art32Z10.bereiche.getD 1 (.ganz "")).erfasst (zpo 274) = false ∧
    (art32Z10.bereiche.getD 1 (.ganz "")).erfasst (zpo 276) = false ∧
    art32Z10.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 1998 7 1) .ja = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 32 Z 12 (BGBl. I Nr. 140/1997): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art32Z12_grenzen :
    art32Z12.geltung (zpoZ 417 "a") .entscheidungVerkuendet (kt 1997 12 31) .nein = .nichtGeregelt ∧
    art32Z12.geltung (zpoZ 417 "a") .entscheidungVerkuendet (kt 1998 1 1) .nein = .besteht ∧
    art32Z12.folge (zpoZ 417 "a") .entscheidungVerkuendet (kt 1998 1 1) .nein = some .neueFassungAnzuwenden ∧
    art32Z12.folge (zpoZ 417 "a") .entscheidungVerkuendet (kt 1997 12 31) .nein = none ∧
    art32Z12.geltung (zpoZ 417 "a") .entscheidungVerkuendet (kt 1998 1 1) .nein = .besteht ∧
    art32Z12.geltung (zpo 461) .entscheidungVerkuendet (kt 1998 1 1) .nein = .besteht ∧
    art32Z12.geltung (.stelle "ASGG" "§ 75") .entscheidungVerkuendet (kt 1998 1 1) .nein = .besteht ∧
    art32Z12.geltung (zpoZ 417 "a") .klageEingelangt (kt 1998 1 1) .nein = .nichtGeregelt ∧
    (art32Z12.bereiche.getD 0 (.ganz "")).erfasst (zpoZ 417 "a") = true ∧
    (art32Z12.bereiche.getD 0 (.ganz "")).erfasst (zpoZ 417 "a") = true ∧
    (art32Z12.bereiche.getD 0 (.ganz "")).erfasst (zpo 417) = false ∧
    (art32Z12.bereiche.getD 0 (.ganz "")).erfasst (zpo 418) = false ∧
    (art32Z12.bereiche.getD 1 (.ganz "")).erfasst (zpo 461) = true ∧
    (art32Z12.bereiche.getD 1 (.ganz "")).erfasst (zpo 461) = true ∧
    (art32Z12.bereiche.getD 1 (.ganz "")).erfasst (zpo 460) = false ∧
    (art32Z12.bereiche.getD 1 (.ganz "")).erfasst (zpo 462) = false ∧
    art32Z12.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungVerkuendet (kt 1998 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 32 Z 13 (BGBl. I Nr. 140/1997): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art32Z13_grenzen :
    art32Z13.geltung (zpo 468) .entscheidungErsterInstanz (kt 1997 12 31) .nein = .nichtGeregelt ∧
    art32Z13.geltung (zpo 468) .entscheidungErsterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z13.folge (zpo 468) .entscheidungErsterInstanz (kt 1998 1 1) .nein = some .neueFassungAnzuwenden ∧
    art32Z13.folge (zpo 468) .entscheidungErsterInstanz (kt 1997 12 31) .nein = none ∧
    art32Z13.geltung (zpo 468) .entscheidungErsterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z13.geltung (zpoZ 473 "a") .entscheidungErsterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z13.geltung (zpo 492) .entscheidungErsterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z13.geltung (.stelle "RATG" "§ 23 Abs. 9 und 10") .entscheidungErsterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z13.geltung (.stelle "ASGG" "§ 11a") .entscheidungErsterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z13.geltung (zpo 468) .klageEingelangt (kt 1998 1 1) .nein = .nichtGeregelt ∧
    (art32Z13.bereiche.getD 0 (.ganz "")).erfasst (zpo 468) = true ∧
    (art32Z13.bereiche.getD 0 (.ganz "")).erfasst (zpo 468) = true ∧
    (art32Z13.bereiche.getD 0 (.ganz "")).erfasst (zpo 467) = false ∧
    (art32Z13.bereiche.getD 0 (.ganz "")).erfasst (zpo 469) = false ∧
    (art32Z13.bereiche.getD 1 (.ganz "")).erfasst (zpoZ 473 "a") = true ∧
    (art32Z13.bereiche.getD 1 (.ganz "")).erfasst (zpoZ 473 "a") = true ∧
    (art32Z13.bereiche.getD 1 (.ganz "")).erfasst (zpo 473) = false ∧
    (art32Z13.bereiche.getD 1 (.ganz "")).erfasst (zpo 474) = false ∧
    (art32Z13.bereiche.getD 2 (.ganz "")).erfasst (zpo 492) = true ∧
    (art32Z13.bereiche.getD 2 (.ganz "")).erfasst (zpo 492) = true ∧
    (art32Z13.bereiche.getD 2 (.ganz "")).erfasst (zpo 491) = false ∧
    (art32Z13.bereiche.getD 2 (.ganz "")).erfasst (zpo 493) = false ∧
    art32Z13.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungErsterInstanz (kt 1998 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 32 Z 14 (BGBl. I Nr. 140/1997) (Teil 1 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art32Z14_grenzen :
    art32Z14.geltung (.stelle "AußStrG" "§§ 13, 14, 14a, 14b und 16") .entscheidungZweiterInstanz (kt 1997 12 31) .nein = .nichtGeregelt ∧
    art32Z14.geltung (.stelle "AußStrG" "§§ 13, 14, 14a, 14b und 16") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.folge (.stelle "AußStrG" "§§ 13, 14, 14a, 14b und 16") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = some .neueFassungAnzuwenden ∧
    art32Z14.folge (.stelle "AußStrG" "§§ 13, 14, 14a, 14b und 16") .entscheidungZweiterInstanz (kt 1997 12 31) .nein = none ∧
    art32Z14.geltung (.stelle "AußStrG" "§§ 13, 14, 14a, 14b und 16") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (.stelle "JN" "§ 49 Abs. 2 Z 1 und 1a") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (zpo 500) .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (zpo 502) .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (zpo 505) .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (zpoZ 508 "a") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (zpoZ 521 "a") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (zpo 527) .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (zpo 528) .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (.stelle "ZPO" "§ 510 Abs. 3 dritter Satz") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (.stelle "EO" "§ 371") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (.stelle "GBG 1955" "§§ 125 bis 127 und 129") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (.stelle "WEG 1975" "§ 26") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (.stelle "WGG" "§ 22") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (.stelle "MRG" "§ 37") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (.stelle "ASGG" "§ 44 Abs. 1, soweit sich dieser auf den § 508 ZPO bezieht") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (.stelle "ASGG" "§§ 45, 46 und 47") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (.stelle "UVG 1985" "§ 15 Abs. 3") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (.stelle "HeizKG" "§ 25") .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .besteht ∧
    art32Z14.geltung (zpo 504) .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 32 Z 14 (BGBl. I Nr. 140/1997) (Teil 2 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art32Z14_grenzen2 :
    art32Z14.geltung (zpo 509) .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .nichtGeregelt ∧
    art32Z14.geltung (.stelle "AußStrG" "§§ 13, 14, 14a, 14b und 16") .klageEingelangt (kt 1998 1 1) .nein = .nichtGeregelt ∧
    (art32Z14.bereiche.getD 2 (.ganz "")).erfasst (zpo 500) = true ∧
    (art32Z14.bereiche.getD 2 (.ganz "")).erfasst (zpo 500) = true ∧
    (art32Z14.bereiche.getD 2 (.ganz "")).erfasst (zpo 499) = false ∧
    (art32Z14.bereiche.getD 2 (.ganz "")).erfasst (zpo 501) = false ∧
    (art32Z14.bereiche.getD 3 (.ganz "")).erfasst (zpo 502) = true ∧
    (art32Z14.bereiche.getD 3 (.ganz "")).erfasst (zpo 502) = true ∧
    (art32Z14.bereiche.getD 3 (.ganz "")).erfasst (zpo 501) = false ∧
    (art32Z14.bereiche.getD 3 (.ganz "")).erfasst (zpo 503) = false ∧
    (art32Z14.bereiche.getD 4 (.ganz "")).erfasst (zpo 505) = true ∧
    (art32Z14.bereiche.getD 4 (.ganz "")).erfasst (zpoZ 508 "a") = true ∧
    (art32Z14.bereiche.getD 4 (.ganz "")).erfasst (zpo 504) = false ∧
    (art32Z14.bereiche.getD 4 (.ganz "")).erfasst (zpo 509) = false ∧
    (art32Z14.bereiche.getD 5 (.ganz "")).erfasst (zpoZ 521 "a") = true ∧
    (art32Z14.bereiche.getD 5 (.ganz "")).erfasst (zpoZ 521 "a") = true ∧
    (art32Z14.bereiche.getD 5 (.ganz "")).erfasst (zpo 521) = false ∧
    (art32Z14.bereiche.getD 5 (.ganz "")).erfasst (zpo 522) = false ∧
    (art32Z14.bereiche.getD 6 (.ganz "")).erfasst (zpo 527) = true ∧
    (art32Z14.bereiche.getD 6 (.ganz "")).erfasst (zpo 527) = true ∧
    (art32Z14.bereiche.getD 6 (.ganz "")).erfasst (zpo 526) = false ∧
    (art32Z14.bereiche.getD 6 (.ganz "")).erfasst (zpo 528) = false ∧
    (art32Z14.bereiche.getD 7 (.ganz "")).erfasst (zpo 528) = true ∧
    (art32Z14.bereiche.getD 7 (.ganz "")).erfasst (zpo 528) = true := by decide

/-- Grenzfälle zu Art 32 Z 14 (BGBl. I Nr. 140/1997) (Teil 3 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art32Z14_grenzen3 :
    (art32Z14.bereiche.getD 7 (.ganz "")).erfasst (zpo 527) = false ∧
    (art32Z14.bereiche.getD 7 (.ganz "")).erfasst (zpo 529) = false ∧
    art32Z14.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungZweiterInstanz (kt 1998 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 32 Z 15 (BGBl. I Nr. 140/1997): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art32Z15_grenzen :
    art32Z15.geltung (.stelle "ZPO" "§ 510 Abs. 3 zweiter Satz") .entscheidungObersterGerichtshof (kt 1997 12 31) .nein = .nichtGeregelt ∧
    art32Z15.geltung (.stelle "ZPO" "§ 510 Abs. 3 zweiter Satz") .entscheidungObersterGerichtshof (kt 1998 1 1) .nein = .besteht ∧
    art32Z15.folge (.stelle "ZPO" "§ 510 Abs. 3 zweiter Satz") .entscheidungObersterGerichtshof (kt 1998 1 1) .nein = some .neueFassungAnzuwenden ∧
    art32Z15.folge (.stelle "ZPO" "§ 510 Abs. 3 zweiter Satz") .entscheidungObersterGerichtshof (kt 1997 12 31) .nein = none ∧
    art32Z15.geltung (.stelle "ZPO" "§ 510 Abs. 3 zweiter Satz") .entscheidungObersterGerichtshof (kt 1998 1 1) .nein = .besteht ∧
    art32Z15.geltung (.stelle "ASGG" "§ 48") .entscheidungObersterGerichtshof (kt 1998 1 1) .nein = .besteht ∧
    art32Z15.geltung (.stelle "ZPO" "§ 510 Abs. 3 zweiter Satz") .klageEingelangt (kt 1998 1 1) .nein = .nichtGeregelt ∧
    art32Z15.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungObersterGerichtshof (kt 1998 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 33 Abs 1 Satz 1 und Z 1, erster Teil (BGBl. I Nr. 26/2000): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art33Abs1Z1a_grenzen :
    art33Abs1Z1a.geltung (.stelle "GGG" "§ 4 Abs. 2 und 4") .stichtag (kt 2000 5 31) .nein = .nichtGeregelt ∧
    art33Abs1Z1a.geltung (.stelle "GGG" "§ 4 Abs. 2 und 4") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z1a.folge (.stelle "GGG" "§ 4 Abs. 2 und 4") .stichtag (kt 2000 6 1) .nein = some .inKraft ∧
    art33Abs1Z1a.folge (.stelle "GGG" "§ 4 Abs. 2 und 4") .stichtag (kt 2000 5 31) .nein = none ∧
    art33Abs1Z1a.geltung (.stelle "GGG" "§ 4 Abs. 2 und 4") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z1a.geltung (.stelle "GGG" "Entfall des § 6a") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z1a.geltung (.stelle "GGG" "§ 31") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z1a.geltung (.stelle "GGG" "Anmerkung 9 zu Tarifpost 1") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z1a.geltung (.stelle "GGG" "Anmerkung 6 zu Tarifpost 2") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z1a.geltung (.stelle "GGG" "Anmerkung 6 zu Tarifpost 3") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z1a.geltung (.stelle "GGG" "Tarifpost 6, 13 und 14") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z1a.geltung (.stelle "GGG" "§ 4 Abs. 2 und 4") .klageEingelangt (kt 2000 6 1) .nein = .nichtGeregelt ∧
    art33Abs1Z1a.geltung (.stelle "GGG" "§ 4 Abs. 2 und 4") .stichtag (kt 2000 6 1) .ja = .nichtGeregelt ∧
    art33Abs1Z1a.geltung (.stelle "GGG" "§ 4 Abs. 2 und 4") .stichtag (kt 2000 6 1) .offen = .offen ∧
    art33Abs1Z1a.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2000 6 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 33 Abs 1 Satz 1 und Z 1, zweiter Teil (BGBl. I Nr. 26/2000): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art33Abs1Z1b_grenzen :
    art33Abs1Z1b.geltung (.stelle "GGG" "§ 21 Abs. 4") .stichtag (kt 2000 12 31) .nein = .nichtGeregelt ∧
    art33Abs1Z1b.geltung (.stelle "GGG" "§ 21 Abs. 4") .stichtag (kt 2001 1 1) .nein = .besteht ∧
    art33Abs1Z1b.folge (.stelle "GGG" "§ 21 Abs. 4") .stichtag (kt 2001 1 1) .nein = some .inKraft ∧
    art33Abs1Z1b.folge (.stelle "GGG" "§ 21 Abs. 4") .stichtag (kt 2000 12 31) .nein = none ∧
    art33Abs1Z1b.geltung (.stelle "GGG" "§ 21 Abs. 4") .stichtag (kt 2001 1 1) .nein = .besteht ∧
    art33Abs1Z1b.geltung (.stelle "GGG" "§ 21 Abs. 4") .klageEingelangt (kt 2001 1 1) .nein = .nichtGeregelt ∧
    art33Abs1Z1b.geltung (.stelle "GGG" "§ 21 Abs. 4") .stichtag (kt 2001 1 1) .ja = .nichtGeregelt ∧
    art33Abs1Z1b.geltung (.stelle "GGG" "§ 21 Abs. 4") .stichtag (kt 2001 1 1) .offen = .offen ∧
    art33Abs1Z1b.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2001 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 33 Abs 1 Satz 1 und Z 2 (BGBl. I Nr. 26/2000): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art33Abs1Z2_grenzen :
    art33Abs1Z2.geltung (.par "Gerichtliches Einbringungsgesetz 1962" ⟨1, ""⟩ none) .stichtag (kt 2000 12 31) .nein = .nichtGeregelt ∧
    art33Abs1Z2.geltung (.par "Gerichtliches Einbringungsgesetz 1962" ⟨1, ""⟩ none) .stichtag (kt 2001 1 1) .nein = .besteht ∧
    art33Abs1Z2.folge (.par "Gerichtliches Einbringungsgesetz 1962" ⟨1, ""⟩ none) .stichtag (kt 2001 1 1) .nein = some .inKraft ∧
    art33Abs1Z2.folge (.par "Gerichtliches Einbringungsgesetz 1962" ⟨1, ""⟩ none) .stichtag (kt 2000 12 31) .nein = none ∧
    art33Abs1Z2.geltung (.par "Gerichtliches Einbringungsgesetz 1962" ⟨1, ""⟩ none) .stichtag (kt 2001 1 1) .nein = .besteht ∧
    art33Abs1Z2.geltung (.par "Gerichtliches Einbringungsgesetz 1962" ⟨1, ""⟩ none) .klageEingelangt (kt 2001 1 1) .nein = .nichtGeregelt ∧
    art33Abs1Z2.geltung (.par "Gerichtliches Einbringungsgesetz 1962" ⟨1, ""⟩ none) .stichtag (kt 2001 1 1) .ja = .nichtGeregelt ∧
    art33Abs1Z2.geltung (.par "Gerichtliches Einbringungsgesetz 1962" ⟨1, ""⟩ none) .stichtag (kt 2001 1 1) .offen = .offen ∧
    art33Abs1Z2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2001 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 33 Abs 1 Satz 1 und Z 3 (BGBl. I Nr. 26/2000): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art33Abs1Z3_grenzen :
    art33Abs1Z3.geltung (.stelle "BGBl. I Nr. 26/2000" "Art. 3 (Gerichtsorganisationsgesetz)") .stichtag (kt 2000 5 31) .nein = .nichtGeregelt ∧
    art33Abs1Z3.geltung (.stelle "BGBl. I Nr. 26/2000" "Art. 3 (Gerichtsorganisationsgesetz)") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z3.folge (.stelle "BGBl. I Nr. 26/2000" "Art. 3 (Gerichtsorganisationsgesetz)") .stichtag (kt 2000 6 1) .nein = some .inKraft ∧
    art33Abs1Z3.folge (.stelle "BGBl. I Nr. 26/2000" "Art. 3 (Gerichtsorganisationsgesetz)") .stichtag (kt 2000 5 31) .nein = none ∧
    art33Abs1Z3.geltung (.stelle "BGBl. I Nr. 26/2000" "Art. 3 (Gerichtsorganisationsgesetz)") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z3.geltung (.stelle "BGBl. I Nr. 26/2000" "Art. 4 (Zivilprozessordnung)") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z3.geltung (.stelle "BGBl. I Nr. 26/2000" "Art. 5 (Strafprozessordnung 1975)") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z3.geltung (.stelle "BGBl. I Nr. 26/2000" "Art. 6 (Strafvollzugsgesetz)") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z3.geltung (.stelle "BGBl. I Nr. 26/2000" "Art. 11 (Finanzstrafgesetz)") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z3.geltung (.stelle "BGBl. I Nr. 26/2000" "Art. 27 (Altlastensanierungsgesetz)") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z3.geltung (.stelle "BGBl. I Nr. 26/2000" "Art. 28 (Umweltförderungsgesetz)") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z3.geltung (.stelle "BGBl. I Nr. 26/2000" "Art. 29 (Telekommunikationsgesetz)") .stichtag (kt 2000 6 1) .nein = .besteht ∧
    art33Abs1Z3.geltung (.stelle "BGBl. I Nr. 26/2000" "Art. 3 (Gerichtsorganisationsgesetz)") .klageEingelangt (kt 2000 6 1) .nein = .nichtGeregelt ∧
    art33Abs1Z3.geltung (.stelle "BGBl. I Nr. 26/2000" "Art. 3 (Gerichtsorganisationsgesetz)") .stichtag (kt 2000 6 1) .ja = .nichtGeregelt ∧
    art33Abs1Z3.geltung (.stelle "BGBl. I Nr. 26/2000" "Art. 3 (Gerichtsorganisationsgesetz)") .stichtag (kt 2000 6 1) .offen = .offen ∧
    art33Abs1Z3.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2000 6 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 33 Abs 3 (BGBl. I Nr. 26/2000): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art33Abs3_grenzen :
    art33Abs3.geltung (.stelle "GGG" "§ 4 Abs. 2 und 4") .gebuehrenanspruchBegruendet (kt 2000 5 31) .nein = .nichtGeregelt ∧
    art33Abs3.geltung (.stelle "GGG" "§ 4 Abs. 2 und 4") .gebuehrenanspruchBegruendet (kt 2000 6 1) .nein = .besteht ∧
    art33Abs3.folge (.stelle "GGG" "§ 4 Abs. 2 und 4") .gebuehrenanspruchBegruendet (kt 2000 6 1) .nein = some .neueFassungAnzuwenden ∧
    art33Abs3.folge (.stelle "GGG" "§ 4 Abs. 2 und 4") .gebuehrenanspruchBegruendet (kt 2000 5 31) .nein = none ∧
    art33Abs3.geltung (.stelle "GGG" "§ 4 Abs. 2 und 4") .gebuehrenanspruchBegruendet (kt 2000 6 1) .nein = .besteht ∧
    art33Abs3.geltung (.stelle "GGG" "Entfall des § 6a") .gebuehrenanspruchBegruendet (kt 2000 6 1) .nein = .besteht ∧
    art33Abs3.geltung (.stelle "GGG" "§ 31") .gebuehrenanspruchBegruendet (kt 2000 6 1) .nein = .besteht ∧
    art33Abs3.geltung (.stelle "GGG" "Anmerkung 9 zu Tarifpost 1") .gebuehrenanspruchBegruendet (kt 2000 6 1) .nein = .besteht ∧
    art33Abs3.geltung (.stelle "GGG" "Anmerkung 6 zu Tarifpost 2") .gebuehrenanspruchBegruendet (kt 2000 6 1) .nein = .besteht ∧
    art33Abs3.geltung (.stelle "GGG" "Anmerkung 6 zu Tarifpost 3") .gebuehrenanspruchBegruendet (kt 2000 6 1) .nein = .besteht ∧
    art33Abs3.geltung (.stelle "GGG" "Tarifpost 6, 13 und 14") .gebuehrenanspruchBegruendet (kt 2000 6 1) .nein = .besteht ∧
    art33Abs3.geltung (.stelle "GGG" "§ 4 Abs. 2 und 4") .klageEingelangt (kt 2000 6 1) .nein = .nichtGeregelt ∧
    art33Abs3.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .gebuehrenanspruchBegruendet (kt 2000 6 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 33 Abs 4 Satz 1 (BGBl. I Nr. 26/2000): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art33Abs4Satz1_grenzen :
    art33Abs4Satz1.geltung (.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck") .stichtag (kt 2000 12 31) .nein = .nichtGeregelt ∧
    art33Abs4Satz1.geltung (.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck") .stichtag (kt 2001 1 1) .nein = .besteht ∧
    art33Abs4Satz1.folge (.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck") .stichtag (kt 2001 1 1) .nein = some .aufgelassen ∧
    art33Abs4Satz1.folge (.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck") .stichtag (kt 2000 12 31) .nein = none ∧
    art33Abs4Satz1.geltung (.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck") .stichtag (kt 2001 1 1) .nein = .besteht ∧
    art33Abs4Satz1.geltung (.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck") .klageEingelangt (kt 2001 1 1) .nein = .nichtGeregelt ∧
    art33Abs4Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2001 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 33 Abs 4 Satz 2 (BGBl. I Nr. 26/2000): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art33Abs4Satz2_grenzen :
    art33Abs4Satz2.geltung (.stelle "Einbringungsstellen" "beim Oberlandesgericht Wien") .stichtag (kt 2000 12 31) .nein = .nichtGeregelt ∧
    art33Abs4Satz2.geltung (.stelle "Einbringungsstellen" "beim Oberlandesgericht Wien") .stichtag (kt 2001 1 1) .nein = .besteht ∧
    art33Abs4Satz2.folge (.stelle "Einbringungsstellen" "beim Oberlandesgericht Wien") .stichtag (kt 2001 1 1) .nein = some .zustaendigkeitUebergang ∧
    art33Abs4Satz2.folge (.stelle "Einbringungsstellen" "beim Oberlandesgericht Wien") .stichtag (kt 2000 12 31) .nein = none ∧
    art33Abs4Satz2.geltung (.stelle "Einbringungsstellen" "beim Oberlandesgericht Wien") .stichtag (kt 2001 1 1) .nein = .besteht ∧
    art33Abs4Satz2.geltung (.stelle "Einbringungsstellen" "beim Oberlandesgericht Wien") .klageEingelangt (kt 2001 1 1) .nein = .nichtGeregelt ∧
    art33Abs4Satz2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2001 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 33 Abs 4 Satz 3 (BGBl. I Nr. 26/2000): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art33Abs4Satz3_grenzen :
    art33Abs4Satz3.geltung (.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck anhängige Eintreibungen sowie Stundungs- und Nachlassverfahren") .stichtag (kt 2000 12 31) .ja = .nichtGeregelt ∧
    art33Abs4Satz3.geltung (.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck anhängige Eintreibungen sowie Stundungs- und Nachlassverfahren") .stichtag (kt 2001 1 1) .ja = .besteht ∧
    art33Abs4Satz3.folge (.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck anhängige Eintreibungen sowie Stundungs- und Nachlassverfahren") .stichtag (kt 2001 1 1) .ja = some .weiterzufuehren ∧
    art33Abs4Satz3.folge (.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck anhängige Eintreibungen sowie Stundungs- und Nachlassverfahren") .stichtag (kt 2000 12 31) .ja = none ∧
    art33Abs4Satz3.geltung (.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck anhängige Eintreibungen sowie Stundungs- und Nachlassverfahren") .stichtag (kt 2001 1 1) .ja = .besteht ∧
    art33Abs4Satz3.geltung (.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck anhängige Eintreibungen sowie Stundungs- und Nachlassverfahren") .klageEingelangt (kt 2001 1 1) .ja = .nichtGeregelt ∧
    art33Abs4Satz3.geltung (.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck anhängige Eintreibungen sowie Stundungs- und Nachlassverfahren") .stichtag (kt 2001 1 1) .nein = .nichtGeregelt ∧
    art33Abs4Satz3.geltung (.stelle "Einbringungsstellen" "bei den Oberlandesgerichten Linz, Graz und Innsbruck anhängige Eintreibungen sowie Stundungs- und Nachlassverfahren") .stichtag (kt 2001 1 1) .offen = .offen ∧
    art33Abs4Satz3.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2001 1 1) .ja = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 96 Z 1 (BGBl. I Nr. 98/2001): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z1_grenzen :
    art96Z1.geltung (.par "BGBl. I Nr. 98/2001" ⟨1, ""⟩ none) .stichtag (kt 2001 12 31) .nein = .nichtGeregelt ∧
    art96Z1.geltung (.par "BGBl. I Nr. 98/2001" ⟨1, ""⟩ none) .stichtag (kt 2002 1 1) .nein = .besteht ∧
    art96Z1.folge (.par "BGBl. I Nr. 98/2001" ⟨1, ""⟩ none) .stichtag (kt 2002 1 1) .nein = some .inKraft ∧
    art96Z1.folge (.par "BGBl. I Nr. 98/2001" ⟨1, ""⟩ none) .stichtag (kt 2001 12 31) .nein = none ∧
    art96Z1.geltung (.par "BGBl. I Nr. 98/2001" ⟨1, ""⟩ none) .stichtag (kt 2002 1 1) .nein = .besteht ∧
    art96Z1.geltung (.par "BGBl. I Nr. 98/2001" ⟨1, ""⟩ none) .klageEingelangt (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z1.geltung (.par "BGBl. I Nr. 98/2001" ⟨1, ""⟩ none) .stichtag (kt 2002 1 1) .ja = .nichtGeregelt ∧
    art96Z1.geltung (.par "BGBl. I Nr. 98/2001" ⟨1, ""⟩ none) .stichtag (kt 2002 1 1) .offen = .offen ∧
    art96Z1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2002 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 96 Z 4 (BGBl. I Nr. 98/2001) (Teil 1 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z4_grenzen :
    art96Z4.geltung (.stelle "AktG" "§ 258 Abs. 1") .handlungGesetzt (kt 2001 12 31) .nein = .nichtGeregelt ∧
    art96Z4.geltung (.stelle "AktG" "§ 258 Abs. 1") .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.folge (.stelle "AktG" "§ 258 Abs. 1") .handlungGesetzt (kt 2002 1 1) .nein = some .neueFassungAnzuwenden ∧
    art96Z4.folge (.stelle "AktG" "§ 258 Abs. 1") .handlungGesetzt (kt 2001 12 31) .nein = none ∧
    art96Z4.geltung (.stelle "AktG" "§ 258 Abs. 1") .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.par "Ausbeutungsverordnung" ⟨1, ""⟩ none) .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.par "Eisenbahnbuchanlegungsgesetz" ⟨1, ""⟩ none) .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.par "Firmenbuchgesetz" ⟨1, ""⟩ none) .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.par "Fortpflanzungsmedizingesetz" ⟨1, ""⟩ none) .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.par "GmbH-Gesetz" ⟨1, ""⟩ none) .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.par "HGB" ⟨1, ""⟩ none) .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.stelle "Kartellgesetz" "§§ 137 Abs. 1 und 142") .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.stelle "Notariatsordnung" "§ 186") .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.stelle "Produktsicherheitsgesetz 1994" "§§ 20 und 21") .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.stelle "Rechtsanwaltsordnung" "§ 57") .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.stelle "Rohrleitungsgesetz" "§ 41") .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.par "Scheckgesetz" ⟨1, ""⟩ none) .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.stelle "Tiroler Grundbuchsanlegungsreichsgesetz" "§ 11 Abs. 2") .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.stelle "Vorarlberger Grundbuchsanlegungsreichsgesetz" "§ 11 Abs. 2") .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (zpoAbs 199 1) .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (zpoAbs 200 1) .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (zpoAbs 220 1) .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (.par "ZPO" ⟨448, "a"⟩ (some 1)) .handlungGesetzt (kt 2002 1 1) .nein = .besteht ∧
    art96Z4.geltung (zpoAbs 199 2) .handlungGesetzt (kt 2002 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 96 Z 4 (BGBl. I Nr. 98/2001) (Teil 2 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z4_grenzen2 :
    art96Z4.geltung (zpo 199) .handlungGesetzt (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z4.geltung (zpoAbs 200 2) .handlungGesetzt (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z4.geltung (zpo 200) .handlungGesetzt (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z4.geltung (zpoAbs 220 2) .handlungGesetzt (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z4.geltung (zpo 220) .handlungGesetzt (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z4.geltung (.par "ZPO" ⟨448, "a"⟩ (some 2)) .handlungGesetzt (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z4.geltung (zpoZ 448 "a") .handlungGesetzt (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z4.geltung (.stelle "AktG" "§ 258 Abs. 1") .klageEingelangt (kt 2002 1 1) .nein = .nichtGeregelt ∧
    (art96Z4.bereiche.getD 15 (.ganz "")).erfasst (zpoAbs 199 1) = true ∧
    (art96Z4.bereiche.getD 15 (.ganz "")).erfasst (zpoAbs 199 1) = true ∧
    (art96Z4.bereiche.getD 15 (.ganz "")).erfasst (zpoAbs 198 1) = false ∧
    (art96Z4.bereiche.getD 15 (.ganz "")).erfasst (zpoAbs 200 1) = false ∧
    (art96Z4.bereiche.getD 15 (.ganz "")).erfasst (zpoAbs 199 2) = false ∧
    (art96Z4.bereiche.getD 15 (.ganz "")).erfasst (zpo 199) = false ∧
    (art96Z4.bereiche.getD 16 (.ganz "")).erfasst (zpoAbs 200 1) = true ∧
    (art96Z4.bereiche.getD 16 (.ganz "")).erfasst (zpoAbs 200 1) = true ∧
    (art96Z4.bereiche.getD 16 (.ganz "")).erfasst (zpoAbs 199 1) = false ∧
    (art96Z4.bereiche.getD 16 (.ganz "")).erfasst (zpoAbs 201 1) = false ∧
    (art96Z4.bereiche.getD 16 (.ganz "")).erfasst (zpoAbs 200 2) = false ∧
    (art96Z4.bereiche.getD 16 (.ganz "")).erfasst (zpo 200) = false ∧
    (art96Z4.bereiche.getD 17 (.ganz "")).erfasst (zpoAbs 220 1) = true ∧
    (art96Z4.bereiche.getD 17 (.ganz "")).erfasst (zpoAbs 220 1) = true ∧
    (art96Z4.bereiche.getD 17 (.ganz "")).erfasst (zpoAbs 219 1) = false ∧
    (art96Z4.bereiche.getD 17 (.ganz "")).erfasst (zpoAbs 221 1) = false := by decide

/-- Grenzfälle zu Art 96 Z 4 (BGBl. I Nr. 98/2001) (Teil 3 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z4_grenzen3 :
    (art96Z4.bereiche.getD 17 (.ganz "")).erfasst (zpoAbs 220 2) = false ∧
    (art96Z4.bereiche.getD 17 (.ganz "")).erfasst (zpo 220) = false ∧
    (art96Z4.bereiche.getD 18 (.ganz "")).erfasst (.par "ZPO" ⟨448, "a"⟩ (some 1)) = true ∧
    (art96Z4.bereiche.getD 18 (.ganz "")).erfasst (.par "ZPO" ⟨448, "a"⟩ (some 1)) = true ∧
    (art96Z4.bereiche.getD 18 (.ganz "")).erfasst (zpoAbs 448 1) = false ∧
    (art96Z4.bereiche.getD 18 (.ganz "")).erfasst (zpoAbs 449 1) = false ∧
    (art96Z4.bereiche.getD 18 (.ganz "")).erfasst (.par "ZPO" ⟨448, "a"⟩ (some 2)) = false ∧
    (art96Z4.bereiche.getD 18 (.ganz "")).erfasst (zpoZ 448 "a") = false ∧
    art96Z4.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .handlungGesetzt (kt 2002 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 96 Z 5 (BGBl. I Nr. 98/2001) (Teil 1 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z5_grenzen :
    art96Z5.geltung (.stelle "ASGG" "§§ 42 Abs. 1 Z 1 und 44 Abs. 2") .entscheidungErsterInstanz (kt 2001 12 31) .nein = .nichtGeregelt ∧
    art96Z5.geltung (.stelle "ASGG" "§§ 42 Abs. 1 Z 1 und 44 Abs. 2") .entscheidungErsterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z5.folge (.stelle "ASGG" "§§ 42 Abs. 1 Z 1 und 44 Abs. 2") .entscheidungErsterInstanz (kt 2002 1 1) .nein = some .neueFassungAnzuwenden ∧
    art96Z5.folge (.stelle "ASGG" "§§ 42 Abs. 1 Z 1 und 44 Abs. 2") .entscheidungErsterInstanz (kt 2001 12 31) .nein = none ∧
    art96Z5.geltung (.stelle "ASGG" "§§ 42 Abs. 1 Z 1 und 44 Abs. 2") .entscheidungErsterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z5.geltung (.stelle "EO" "§ 66 Abs. 2") .entscheidungErsterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z5.geltung (.stelle "KO" "§ 138 Abs. 4") .entscheidungErsterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z5.geltung (zpoAbs 332 1) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z5.geltung (zpoAbs 332 2) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z5.geltung (zpoAbs 440 6) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z5.geltung (zpoAbs 501 1) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z5.geltung (zpoAbs 517 1) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z5.geltung (zpoAbs 518 3) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z5.geltung (zpo 332) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z5.geltung (zpoAbs 332 3) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z5.geltung (zpoAbs 440 7) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z5.geltung (zpo 440) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z5.geltung (zpoAbs 501 2) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z5.geltung (zpo 501) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z5.geltung (zpoAbs 517 2) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z5.geltung (zpo 517) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z5.geltung (zpoAbs 518 4) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z5.geltung (zpo 518) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z5.geltung (.stelle "ASGG" "§§ 42 Abs. 1 Z 1 und 44 Abs. 2") .klageEingelangt (kt 2002 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 96 Z 5 (BGBl. I Nr. 98/2001) (Teil 2 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z5_grenzen2 :
    (art96Z5.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 332 1) = true ∧
    (art96Z5.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 332 1) = true ∧
    (art96Z5.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 331 1) = false ∧
    (art96Z5.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 333 1) = false ∧
    (art96Z5.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 332 2) = false ∧
    (art96Z5.bereiche.getD 3 (.ganz "")).erfasst (zpo 332) = false ∧
    (art96Z5.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 332 2) = true ∧
    (art96Z5.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 332 2) = true ∧
    (art96Z5.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 331 2) = false ∧
    (art96Z5.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 333 2) = false ∧
    (art96Z5.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 332 3) = false ∧
    (art96Z5.bereiche.getD 4 (.ganz "")).erfasst (zpo 332) = false ∧
    (art96Z5.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 440 6) = true ∧
    (art96Z5.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 440 6) = true ∧
    (art96Z5.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 439 6) = false ∧
    (art96Z5.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 441 6) = false ∧
    (art96Z5.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 440 7) = false ∧
    (art96Z5.bereiche.getD 5 (.ganz "")).erfasst (zpo 440) = false ∧
    (art96Z5.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 501 1) = true ∧
    (art96Z5.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 501 1) = true ∧
    (art96Z5.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 500 1) = false ∧
    (art96Z5.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 502 1) = false ∧
    (art96Z5.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 501 2) = false ∧
    (art96Z5.bereiche.getD 6 (.ganz "")).erfasst (zpo 501) = false := by decide

/-- Grenzfälle zu Art 96 Z 5 (BGBl. I Nr. 98/2001) (Teil 3 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z5_grenzen3 :
    (art96Z5.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 517 1) = true ∧
    (art96Z5.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 517 1) = true ∧
    (art96Z5.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 516 1) = false ∧
    (art96Z5.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 518 1) = false ∧
    (art96Z5.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 517 2) = false ∧
    (art96Z5.bereiche.getD 7 (.ganz "")).erfasst (zpo 517) = false ∧
    (art96Z5.bereiche.getD 8 (.ganz "")).erfasst (zpoAbs 518 3) = true ∧
    (art96Z5.bereiche.getD 8 (.ganz "")).erfasst (zpoAbs 518 3) = true ∧
    (art96Z5.bereiche.getD 8 (.ganz "")).erfasst (zpoAbs 517 3) = false ∧
    (art96Z5.bereiche.getD 8 (.ganz "")).erfasst (zpoAbs 519 3) = false ∧
    (art96Z5.bereiche.getD 8 (.ganz "")).erfasst (zpoAbs 518 4) = false ∧
    (art96Z5.bereiche.getD 8 (.ganz "")).erfasst (zpo 518) = false ∧
    art96Z5.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungErsterInstanz (kt 2002 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 96 Z 6 (BGBl. I Nr. 98/2001) (Teil 1 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z6_grenzen :
    art96Z6.geltung (.stelle "ASGG" "§ 46 Abs. 3 Z 1") .entscheidungZweiterInstanz (kt 2001 12 31) .nein = .nichtGeregelt ∧
    art96Z6.geltung (.stelle "ASGG" "§ 46 Abs. 3 Z 1") .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z6.folge (.stelle "ASGG" "§ 46 Abs. 3 Z 1") .entscheidungZweiterInstanz (kt 2002 1 1) .nein = some .neueFassungAnzuwenden ∧
    art96Z6.folge (.stelle "ASGG" "§ 46 Abs. 3 Z 1") .entscheidungZweiterInstanz (kt 2001 12 31) .nein = none ∧
    art96Z6.geltung (.stelle "ASGG" "§ 46 Abs. 3 Z 1") .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z6.geltung (.stelle "AußStrG" "§§ 13 Abs. 2, 14 Abs. 3 und Abs. 5, 14a Abs. 1") .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z6.geltung (.stelle "ZPO" "§ 500 Abs. 2 Z 1") .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z6.geltung (zpoAbs 502 2) .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z6.geltung (zpoAbs 502 3) .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z6.geltung (zpoAbs 502 4) .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z6.geltung (zpoAbs 505 4) .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z6.geltung (zpoAbs 508 1) .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z6.geltung (.stelle "ZPO" "§ 528 Abs. 2 Z 1 und Z 1a") .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .besteht ∧
    art96Z6.geltung (zpo 502) .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z6.geltung (zpoAbs 502 5) .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z6.geltung (zpoAbs 505 5) .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z6.geltung (zpo 505) .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z6.geltung (zpoAbs 508 2) .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z6.geltung (zpo 508) .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z6.geltung (.stelle "ASGG" "§ 46 Abs. 3 Z 1") .klageEingelangt (kt 2002 1 1) .nein = .nichtGeregelt ∧
    (art96Z6.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 502 2) = true ∧
    (art96Z6.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 502 2) = true ∧
    (art96Z6.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 501 2) = false ∧
    (art96Z6.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 503 2) = false := by decide

/-- Grenzfälle zu Art 96 Z 6 (BGBl. I Nr. 98/2001) (Teil 2 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z6_grenzen2 :
    (art96Z6.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 502 3) = false ∧
    (art96Z6.bereiche.getD 3 (.ganz "")).erfasst (zpo 502) = false ∧
    (art96Z6.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 502 3) = true ∧
    (art96Z6.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 502 3) = true ∧
    (art96Z6.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 501 3) = false ∧
    (art96Z6.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 503 3) = false ∧
    (art96Z6.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 502 4) = false ∧
    (art96Z6.bereiche.getD 4 (.ganz "")).erfasst (zpo 502) = false ∧
    (art96Z6.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 502 4) = true ∧
    (art96Z6.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 502 4) = true ∧
    (art96Z6.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 501 4) = false ∧
    (art96Z6.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 503 4) = false ∧
    (art96Z6.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 502 5) = false ∧
    (art96Z6.bereiche.getD 5 (.ganz "")).erfasst (zpo 502) = false ∧
    (art96Z6.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 505 4) = true ∧
    (art96Z6.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 505 4) = true ∧
    (art96Z6.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 504 4) = false ∧
    (art96Z6.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 506 4) = false ∧
    (art96Z6.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 505 5) = false ∧
    (art96Z6.bereiche.getD 6 (.ganz "")).erfasst (zpo 505) = false ∧
    (art96Z6.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 508 1) = true ∧
    (art96Z6.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 508 1) = true ∧
    (art96Z6.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 507 1) = false ∧
    (art96Z6.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 509 1) = false := by decide

/-- Grenzfälle zu Art 96 Z 6 (BGBl. I Nr. 98/2001) (Teil 3 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z6_grenzen3 :
    (art96Z6.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 508 2) = false ∧
    (art96Z6.bereiche.getD 7 (.ganz "")).erfasst (zpo 508) = false ∧
    art96Z6.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungZweiterInstanz (kt 2002 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 96 Z 13 (BGBl. I Nr. 98/2001) (Teil 1 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z13_grenzen :
    art96Z13.geltung (.stelle "EO" "§§ 54b Abs. 1 Z 2 und 54g") .klageAngebracht (kt 2001 12 31) .nein = .nichtGeregelt ∧
    art96Z13.geltung (.stelle "EO" "§§ 54b Abs. 1 Z 2 und 54g") .klageAngebracht (kt 2002 1 1) .nein = .besteht ∧
    art96Z13.folge (.stelle "EO" "§§ 54b Abs. 1 Z 2 und 54g") .klageAngebracht (kt 2002 1 1) .nein = some .neueFassungAnzuwenden ∧
    art96Z13.folge (.stelle "EO" "§§ 54b Abs. 1 Z 2 und 54g") .klageAngebracht (kt 2001 12 31) .nein = none ∧
    art96Z13.geltung (.stelle "EO" "§§ 54b Abs. 1 Z 2 und 54g") .klageAngebracht (kt 2002 1 1) .nein = .besteht ∧
    art96Z13.geltung (.par "Jurisdiktionsnorm" ⟨1, ""⟩ none) .klageAngebracht (kt 2002 1 1) .nein = .besteht ∧
    art96Z13.geltung (.stelle "RPflG" "§§ 17a Abs. 2 Z 1, 18 Abs. 2 Z 1 lit. a, 22 Abs. 2 Z 1 lit. b und Z 2 lit. a") .klageAngebracht (kt 2002 1 1) .nein = .besteht ∧
    art96Z13.geltung (zpoAbs 27 1) .klageAngebracht (kt 2002 1 1) .nein = .besteht ∧
    art96Z13.geltung (zpoAbs 27 3) .klageAngebracht (kt 2002 1 1) .nein = .besteht ∧
    art96Z13.geltung (zpoAbs 29 1) .klageAngebracht (kt 2002 1 1) .nein = .besteht ∧
    art96Z13.geltung (zpoAbs 448 1) .klageAngebracht (kt 2002 1 1) .nein = .besteht ∧
    art96Z13.geltung (zpoAbs 451 1) .klageAngebracht (kt 2002 1 1) .nein = .besteht ∧
    art96Z13.geltung (zpoAbs 27 2) .klageAngebracht (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z13.geltung (zpo 27) .klageAngebracht (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z13.geltung (zpoAbs 27 4) .klageAngebracht (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z13.geltung (zpoAbs 29 2) .klageAngebracht (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z13.geltung (zpo 29) .klageAngebracht (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z13.geltung (zpoAbs 448 2) .klageAngebracht (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z13.geltung (zpo 448) .klageAngebracht (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z13.geltung (zpoAbs 451 2) .klageAngebracht (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z13.geltung (zpo 451) .klageAngebracht (kt 2002 1 1) .nein = .nichtGeregelt ∧
    art96Z13.geltung (.stelle "EO" "§§ 54b Abs. 1 Z 2 und 54g") .klageEingelangt (kt 2002 1 1) .nein = .nichtGeregelt ∧
    (art96Z13.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 27 1) = true ∧
    (art96Z13.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 27 1) = true := by decide

/-- Grenzfälle zu Art 96 Z 13 (BGBl. I Nr. 98/2001) (Teil 2 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z13_grenzen2 :
    (art96Z13.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 26 1) = false ∧
    (art96Z13.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 28 1) = false ∧
    (art96Z13.bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 27 2) = false ∧
    (art96Z13.bereiche.getD 3 (.ganz "")).erfasst (zpo 27) = false ∧
    (art96Z13.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 27 3) = true ∧
    (art96Z13.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 27 3) = true ∧
    (art96Z13.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 26 3) = false ∧
    (art96Z13.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 28 3) = false ∧
    (art96Z13.bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 27 4) = false ∧
    (art96Z13.bereiche.getD 4 (.ganz "")).erfasst (zpo 27) = false ∧
    (art96Z13.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 29 1) = true ∧
    (art96Z13.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 29 1) = true ∧
    (art96Z13.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 28 1) = false ∧
    (art96Z13.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 30 1) = false ∧
    (art96Z13.bereiche.getD 5 (.ganz "")).erfasst (zpoAbs 29 2) = false ∧
    (art96Z13.bereiche.getD 5 (.ganz "")).erfasst (zpo 29) = false ∧
    (art96Z13.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 448 1) = true ∧
    (art96Z13.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 448 1) = true ∧
    (art96Z13.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 447 1) = false ∧
    (art96Z13.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 449 1) = false ∧
    (art96Z13.bereiche.getD 6 (.ganz "")).erfasst (zpoAbs 448 2) = false ∧
    (art96Z13.bereiche.getD 6 (.ganz "")).erfasst (zpo 448) = false ∧
    (art96Z13.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 451 1) = true ∧
    (art96Z13.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 451 1) = true := by decide

/-- Grenzfälle zu Art 96 Z 13 (BGBl. I Nr. 98/2001) (Teil 3 von 3): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z13_grenzen3 :
    (art96Z13.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 450 1) = false ∧
    (art96Z13.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 452 1) = false ∧
    (art96Z13.bereiche.getD 7 (.ganz "")).erfasst (zpoAbs 451 2) = false ∧
    (art96Z13.bereiche.getD 7 (.ganz "")).erfasst (zpo 451) = false ∧
    art96Z13.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageAngebracht (kt 2002 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 96 Z 26 Satz 1 (BGBl. I Nr. 98/2001) (Teil 1 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z26Satz1_grenzen :
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (.par "RATG" ⟨1, ""⟩ none) .stichtag (kt 2001 12 31) .nein = .nichtGeregelt ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (.par "RATG" ⟨1, ""⟩ none) .stichtag (kt 2002 1 1) .nein = .besteht ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).folge (.par "RATG" ⟨1, ""⟩ none) .stichtag (kt 2002 1 1) .nein = some .inKraft ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).folge (.par "RATG" ⟨1, ""⟩ none) .stichtag (kt 2001 12 31) .nein = none ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (.par "RATG" ⟨1, ""⟩ none) .stichtag (kt 2002 1 1) .nein = .besteht ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (zpo 69) .stichtag (kt 2002 1 1) .nein = .besteht ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (zpoAbs 220 3) .stichtag (kt 2002 1 1) .nein = .besteht ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (zpoAbs 521 1) .stichtag (kt 2002 1 1) .nein = .besteht ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (.par "ZPO" ⟨521, "a"⟩ (some 1)) .stichtag (kt 2002 1 1) .nein = .besteht ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (zpoAbs 220 4) .stichtag (kt 2002 1 1) .nein = .nichtGeregelt ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (zpo 220) .stichtag (kt 2002 1 1) .nein = .nichtGeregelt ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (zpoAbs 521 2) .stichtag (kt 2002 1 1) .nein = .nichtGeregelt ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (zpo 521) .stichtag (kt 2002 1 1) .nein = .nichtGeregelt ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (.par "ZPO" ⟨521, "a"⟩ (some 2)) .stichtag (kt 2002 1 1) .nein = .nichtGeregelt ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (zpoZ 521 "a") .stichtag (kt 2002 1 1) .nein = .nichtGeregelt ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (.par "RATG" ⟨1, ""⟩ none) .klageEingelangt (kt 2002 1 1) .nein = .nichtGeregelt ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 1 (.ganz "")).erfasst (zpo 69) = true ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 1 (.ganz "")).erfasst (zpo 69) = true ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 1 (.ganz "")).erfasst (zpo 68) = false ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 1 (.ganz "")).erfasst (zpo 70) = false ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 2 (.ganz "")).erfasst (zpoAbs 220 3) = true ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 2 (.ganz "")).erfasst (zpoAbs 220 3) = true ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 2 (.ganz "")).erfasst (zpoAbs 219 3) = false ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 2 (.ganz "")).erfasst (zpoAbs 221 3) = false := by decide

/-- Grenzfälle zu Art 96 Z 26 Satz 1 (BGBl. I Nr. 98/2001) (Teil 2 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z26Satz1_grenzen2 :
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 2 (.ganz "")).erfasst (zpoAbs 220 4) = false ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 2 (.ganz "")).erfasst (zpo 220) = false ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 521 1) = true ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 521 1) = true ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 520 1) = false ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 522 1) = false ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 3 (.ganz "")).erfasst (zpoAbs 521 2) = false ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 3 (.ganz "")).erfasst (zpo 521) = false ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 4 (.ganz "")).erfasst (.par "ZPO" ⟨521, "a"⟩ (some 1)) = true ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 4 (.ganz "")).erfasst (.par "ZPO" ⟨521, "a"⟩ (some 1)) = true ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 521 1) = false ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 4 (.ganz "")).erfasst (zpoAbs 522 1) = false ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 4 (.ganz "")).erfasst (.par "ZPO" ⟨521, "a"⟩ (some 2)) = false ∧
    ((art96Z26Satz1 ⟨2001, 12, 31⟩).bereiche.getD 4 (.ganz "")).erfasst (zpoZ 521 "a") = false ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2002 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 96 Z 26 Satz 2 (BGBl. I Nr. 98/2001): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u9401_art96Z26Satz2_grenzen :
    (art96Z26Satz2 ⟨2001, 12, 31⟩).geltung (.par "RATG" ⟨1, ""⟩ none) .angefochteneEntscheidungErgangen (kt 2001 12 31) .nein = .nichtGeregelt ∧
    (art96Z26Satz2 ⟨2001, 12, 31⟩).geltung (.par "RATG" ⟨1, ""⟩ none) .angefochteneEntscheidungErgangen (kt 2002 1 1) .nein = .besteht ∧
    (art96Z26Satz2 ⟨2001, 12, 31⟩).folge (.par "RATG" ⟨1, ""⟩ none) .angefochteneEntscheidungErgangen (kt 2002 1 1) .nein = some .neueFassungAnzuwenden ∧
    (art96Z26Satz2 ⟨2001, 12, 31⟩).folge (.par "RATG" ⟨1, ""⟩ none) .angefochteneEntscheidungErgangen (kt 2001 12 31) .nein = none ∧
    (art96Z26Satz2 ⟨2001, 12, 31⟩).geltung (.par "RATG" ⟨1, ""⟩ none) .angefochteneEntscheidungErgangen (kt 2002 1 1) .nein = .besteht ∧
    (art96Z26Satz2 ⟨2001, 12, 31⟩).geltung (zpo 521) .angefochteneEntscheidungErgangen (kt 2002 1 1) .nein = .besteht ∧
    (art96Z26Satz2 ⟨2001, 12, 31⟩).geltung (zpoZ 521 "a") .angefochteneEntscheidungErgangen (kt 2002 1 1) .nein = .besteht ∧
    (art96Z26Satz2 ⟨2001, 12, 31⟩).geltung (.par "RATG" ⟨1, ""⟩ none) .klageEingelangt (kt 2002 1 1) .nein = .nichtGeregelt ∧
    ((art96Z26Satz2 ⟨2001, 12, 31⟩).bereiche.getD 1 (.ganz "")).erfasst (zpo 521) = true ∧
    ((art96Z26Satz2 ⟨2001, 12, 31⟩).bereiche.getD 1 (.ganz "")).erfasst (zpo 521) = true ∧
    ((art96Z26Satz2 ⟨2001, 12, 31⟩).bereiche.getD 1 (.ganz "")).erfasst (zpo 520) = false ∧
    ((art96Z26Satz2 ⟨2001, 12, 31⟩).bereiche.getD 1 (.ganz "")).erfasst (zpo 522) = false ∧
    ((art96Z26Satz2 ⟨2001, 12, 31⟩).bereiche.getD 2 (.ganz "")).erfasst (zpoZ 521 "a") = true ∧
    ((art96Z26Satz2 ⟨2001, 12, 31⟩).bereiche.getD 2 (.ganz "")).erfasst (zpoZ 521 "a") = true ∧
    ((art96Z26Satz2 ⟨2001, 12, 31⟩).bereiche.getD 2 (.ganz "")).erfasst (zpo 521) = false ∧
    ((art96Z26Satz2 ⟨2001, 12, 31⟩).bereiche.getD 2 (.ganz "")).erfasst (zpo 522) = false ∧
    (art96Z26Satz2 ⟨2001, 12, 31⟩).geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .angefochteneEntscheidungErgangen (kt 2002 1 1) .nein = .nichtGeregelt := by decide

/-- Art 32 Z 10: Für ein bereits anhängiges Verfahren sind die §§ 179 und 275 ZPO vor dem 1. 7. 1998 nicht anzuwenden (`ausgeschlossen`), ab dem 1. 7. 1998 anzuwenden; für ein Verfahren, das nicht bereits anhängig war, sagt die Ziffer nichts; eine offene Anhängigkeit vor dem Stichtag bleibt `offen`. -/
theorem art32_z10_beispiele :
    art32Z10.geltung (zpo 179) .stichtag (kt 1998 6 30) .ja = .ausgeschlossen ∧
    art32Z10.geltung (zpo 179) .stichtag (kt 1998 7 1) .ja = .besteht ∧
    art32Z10.geltung (zpo 275) .stichtag (kt 1998 6 30) .nein = .nichtGeregelt ∧
    art32Z10.geltung (zpo 275) .stichtag (kt 1998 7 1) .nein = .nichtGeregelt ∧
    art32Z10.geltung (zpo 179) .stichtag (kt 1998 6 30) .offen = .offen ∧
    art32Z10.geltung (zpo 180) .stichtag (kt 1998 6 30) .ja = .nichtGeregelt := by decide

/-- Art 96 Z 26: Mit dem Kundmachungstag 31. 12. 2001 (Beispiel) tritt § 521a ZPO am 1. 1. 2002 in Kraft und gilt für Entscheidungen ab dem 1. 1. 2002 (der Kundmachungstag selbst zählt in beiden Sätzen nicht). -/
theorem art96_z26_beispiele :
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (zpoAbs 521 1) .stichtag (kt 2001 12 31) .nein = .nichtGeregelt ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (zpoZ 521 "a") .stichtag (kt 2002 1 1) .nein = .nichtGeregelt ∧
    (art96Z26Satz1 ⟨2001, 12, 31⟩).geltung (.par "ZPO" ⟨521, "a"⟩ (some 1)) .stichtag (kt 2002 1 1) .nein = .besteht ∧
    (art96Z26Satz2 ⟨2001, 12, 31⟩).geltung (zpoZ 521 "a") .angefochteneEntscheidungErgangen (kt 2002 1 1) .nein = .besteht ∧
    (art96Z26Satz2 ⟨2001, 12, 31⟩).geltung (zpoZ 521 "a") .angefochteneEntscheidungErgangen (kt 2001 12 31) .nein = .nichtGeregelt := by decide

/-- Alle Stichtage der Regeln dieses Moduls sind gültige Kalendertage (11 verschiedene). -/
theorem u9401_stichtage_gueltig :
    (Datum.gueltig ⟨1994, 12, 31⟩ = true) ∧
    (Datum.gueltig ⟨1995, 9, 30⟩ = true) ∧
    (Datum.gueltig ⟨1995, 10, 1⟩ = true) ∧
    (Datum.gueltig ⟨1997, 12, 31⟩ = true) ∧
    (Datum.gueltig ⟨1998, 7, 1⟩ = true) ∧
    (Datum.gueltig ⟨2000, 5, 31⟩ = true) ∧
    (Datum.gueltig ⟨2000, 6, 1⟩ = true) ∧
    (Datum.gueltig ⟨2000, 12, 31⟩ = true) ∧
    (Datum.gueltig ⟨2001, 1, 1⟩ = true) ∧
    (Datum.gueltig ⟨2001, 12, 31⟩ = true) ∧
    (Datum.gueltig ⟨2002, 1, 1⟩ = true) := by decide

end AustrianLawLean.ZPO.Uebergang1994Bis2001
