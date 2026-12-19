import AustrianLawLean.ZPO.UebergangRegel

/-!
# Übergangsbestimmungen der Änderungsgesetze 1986 und 1991 (Art. 8 § 2 und Art. 34 ZPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): Art. 8 § 2 (`NOR12160148`), Art. 34 (`NOR12160150`).

Zitate:
* **Art. 8 § 2 ZPO (BGBl. Nr. 71/1986):**
  * Art 8 § 2 Satz 1: „Es sind anzuwenden“
  * Art 8 § 2 Z 1: „betrifft die JN, RGBl. Nr. 111/1895;“
  * Art 8 § 2 Z 2: „der Art. II Z 5 bis 7, der Art. III Z 2 und 4 sowie der Art. V, wenn die Frist zur Einbringung des Rechtsmittels nach dem 28. Feber 1986 zu laufen beginnt;“
  * Art 8 § 2 Z 3: „betrifft die EO, RGBl. Nr. 79/1896;“
  * Art 8 § 2 Z 4: „betrifft das ASVG, BGBl. Nr. 189/1955.“
* **Art. 34 ZPO (BGBl. Nr. 628/1991):**
  * Art 34 Abs 12 Satz 1: „Art. XXXI Z 1 ist auf Verfahren anzuwenden, in denen die Klage nach dem 29. Februar 1992 bei Gericht angebracht wird.“
  * Art 34 Abs 12 Satz 2: „Art. XXXI Z 2 ist anzuwenden, wenn das Datum der Entscheidung über das Rechtsmittel nach dem 29. Februar 1992 liegt.“
  * Art 34 Abs 13: „Soweit in anderen Bundesgesetzen und Verordnungen auf Bestimmungen verwiesen wird, die durch dieses Bundesgesetz geändert oder aufgehoben werden, erhält die Verweisung ihren Inhalt aus den entsprechenden Bestimmungen dieses Bundesgesetzes.“
  * Art 34 Abs 14: „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
  * Art 34 Abs 15 Satz 1: „Verordnungen nach diesem Bundesgesetz können bereits ab dem auf seine Kundmachung folgenden Tag erlassen werden.“
  * Art 34 Abs 15 Satz 2: „Sie dürfen jedoch frühestens mit diesem Bundesgesetz in Kraft treten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026 im RIS (Judikatur, Justiz). Normabfragen „ZPO Art8“ und „ZPO Art34“ ergaben 0 Treffer, weil das RIS Rechtsprechung zu Übergangsbestimmungen unter der Norm des Änderungsgesetzes führt; gefunden wurde sie mit den Volltextsuchen „ZVN 1986“ (2 Treffer) und „Art VIII“ mit „RATG“ (1 Treffer). Zu BGBl. Nr. 628/1991 (Art. 34) ergab „BGBl 1991/628“ 1 Treffer (ABGB § 140, nicht einschlägig). Einschlägig ist der folgende Rechtssatz (OGH, im Zwischenspeicher abgelegt), er gehört zu keiner Regel des Moduls:

* Art. 8 § 2 Z 1 (BGBl. Nr. 71/1986), OGH **RS0042434** (`ECLI:AT:OGH0002:1988:RS0042434`, 4Ob501/88; 8Ob608/91; 2024-05-23): »Diese durch Art I Z 2 ZVN 1986 BGBl 1986/71 eingeführte Bestimmung ist auf nach dem 28.02.1986 angebrachte Klagen anzuwenden (Art VIII § 2 Z 1 Nov 1986).« Einordnung: Kontext, nicht modelliert. Z 1 ist eine Regel zur JN (RIS-Verweis, Art. I Z 2 ZVN 1986 fügt § 56 Abs 2 JN einen Satz an), nicht zur ZPO; der Rechtssatz spricht von ‚angebracht‘, der Text von Art. VIII § 2 Z 1 (im PDF gelesen) von ‚eingebracht‘. Für die modellierte Z 2 (Beginn der Frist zur Einbringung des Rechtsmittels, Ereignis `fristBeginntZuLaufen`) sagt er nichts; er gehört zu keiner Regel des Moduls.

Nicht abgefragt: VwGH und VfGH. Das Fehlen weiterer Treffer heißt nicht, dass es keine weitere Rechtsprechung gibt.

## Spannungen

Keine Spannung festgestellt: Der einzige gefundene Rechtssatz (RS0042434) betrifft die JN und keine Regel dieses Moduls (siehe Rechtsprechung).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nach dem …‘:** Der Text unterscheidet die Stichtage (‚nach dem 28. Februar 1986‘ und ‚nach dem 29. Februar 1992‘: der Stichtag zählt nicht, 1992 ist ein Schaltjahr). Das Modell rechnet jede Grenze in beide Richtungen (Sätze mit dem Zusatz ‚Grenzen‘ im Namen).
* **Art. 34 Abs 15:** Kundmachungstag und Inkrafttreten stehen im Text nicht und sind Eingaben; die Verordnung darf erst ‚ab dem auf die Kundmachung folgenden Tag‘ erlassen werden (der Kundmachungstag selbst zählt nicht).

## Befunde

Das Modul `Uebergang1986Und1991` bildet die Inkrafttretens- und Anwendungsregeln von zwei alten Änderungsgesetzen zur ZPO (1986, 1991) mit dem Schema aus `UebergangRegel` ab; alle Sätze sind vollständig bewiesen. Zu jeder Regel zeigt ein Satz mit dem Namensteil ‚grenzen‘ den Stichtag beidseitig, jede genannte Bestimmung (bei Paragraphenbereichen beide Grenzen und die Nachbarn außerhalb), das Ereignis, eine fremde Bestimmung und mit dem Inhalt der Bereichsliste deren Länge (ein zusätzlicher Eintrag fällt auf). Die Änderungsgesetze 1973 und 1983 stehen im Modul `Uebergang1973Bis1983`, das von 1989 in `Uebergang1989`.

* **Anwendung nach Stichtag:** ‚nach dem 28. Februar 1986‘ (Art. 8 § 2 Z 2, Beginn der Frist zur Einbringung des Rechtsmittels) und ‚nach dem 29. Februar 1992‘ (Art. 34 Abs 12, Schaltjahr).
* **Notwendige Bedingung:** Art. 34 Abs 15 Satz 2 (nicht vor dem Inkrafttreten); Kundmachungstag und Inkrafttreten sind Eingaben.

**Annahmen:**

* Kodierung: Die Rechtsfolge der Regel tritt ein = `besteht`; die Regel sagt nichts = ‚nicht geregelt‘ (kein Umkehrschluss); ‚frühestens‘ ist eine notwendige Bedingung (`ausgeschlossen`, wenn sie fehlt).
* Die Daten sind gregorianische Kalendertage (Eingaben `KalenderTag`); die Daten vor dem Jahr 2000 vergleicht die kalendarische Ordnung `Datum.lt` und `Datum.le`.
* Die Ziffern des Art. II (BGBl. Nr. 71/1986) und des Art. XXXI (BGBl. Nr. 628/1991) sind nach dem Text des Änderungsgesetzes (PDF des RIS, abgerufen am 19. Dezember 2026) in die ZPO-Paragraphen aufgelöst, die sie ändern; die übrigen Artikel und Ziffern (EO, RATG …) stehen als Wortlaut der Angabe (`Bereich.stelle`). Ziffern unterhalb des Absatzes stehen im Doc-Kommentar, die Regel deckt den ganzen Absatz (Obermenge).
* ‚Klage‘ steht auch für ‚verfahrenseinleitender Antrag‘ (ein Ereignis); ‚angebracht‘ (`klageAngebracht`) und ‚eingebracht‘ sind getrennte Ereignisse und folgen je dem Wortlaut der Regel.
* Rechtsprechung: ein Rechtssatz (RS0042434) zur JN gelesen, er gehört zu keiner Regel des Moduls; zu den übrigen Artikeln keine einschlägigen gefunden (Suchbegriffe und Datum unter Rechtsprechung).

## Mutationstest

Lauf am 19. Dezember 2026 nach dem zweiten Review (`-j 2`, Verzeichnis `~/scratch/mut/z18c/voll/`), Endstand: 34 Mutanten, 34 gültig, 34 getötet, 0 überlebt, 0 ungültig. Definitionen ohne Killer: keine. Sätze ohne brechenden Werkzeug-Mutanten: `u8691_art34Abs15Satz1_grenzen`, `u8691_art34Abs15Satz2_grenzen`, `art34_abs15_beispiele` (die Definitionen `art34Abs15Satz1` und `art34Abs15Satz2` haben keinen gültigen Werkzeug-Mutanten) und `u8691_stichtage_gueltig` (prüft nur die Gültigkeit der aufgezählten Kalendertage). Für die beiden Definitionen sieben Handmutanten (Fenster `nach`, `ab` und `vor`, Regelart, Wirkung, Ereignis); sechs getötet, der siebte (andere Wirkung bei `art34Abs15Satz2`) gleichwertig, weil `Regel.folge` bei einer notwendigen Bedingung nie eine Wirkung liefert. Handmutanten laufen über ein Skript außerhalb des Repositorys (`~/scratch/z18/handmut.py`, Kopien in `~/scratch/mut/z18c/hand/`), ohne Protokoll im Repository.


## Nicht modelliert

Nicht abgebildet sind die Übergangsregeln, die ein anderes Gesetz betreffen (JN, EO, ASVG: RIS-Verweise) und die Verweisungsanpassungen des Art. 34 Abs 13 und 14.
* @nicht-modelliert art8p2/z1: RIS-Verweis ‚betrifft die JN, RGBl. Nr. 111/1895‘: Übergangsregel zu einem anderen Gesetz; der Text nennt in diesem Artikel keine Bestimmung der ZPO (die Regel liegt im Zielgesetz).
* @nicht-modelliert art8p2/z3: RIS-Verweis ‚betrifft die EO, RGBl. Nr. 79/1896‘: Übergangsregel zu einem anderen Gesetz, keine Bestimmung der ZPO genannt.
* @nicht-modelliert art8p2/z4: RIS-Verweis ‚betrifft das ASVG, BGBl. Nr. 189/1955‘: Übergangsregel zu einem anderen Gesetz, keine Bestimmung der ZPO genannt.
* @nicht-modelliert art34/t1/satz1: Anmerkung des RIS: Die Absätze 1 bis 11 betreffen die EO, die Ausgleichsordnung, die Konkursordnung und das Rechtspflegergesetz; keine Bestimmung der ZPO.
* @nicht-modelliert art34/abs13: Verweisungsanpassung ohne Stichtag, Frist oder Betrag: Verweisungen in anderen Bundesgesetzen erhalten ihren Inhalt aus den entsprechenden neuen Bestimmungen; welche Bestimmung ‚entsprechend‘ ist, ist eine Wertung je Verweis (Gegenstand sind Verweise in anderen Gesetzen, nicht die ZPO).
* @nicht-modelliert art34/abs14: Dynamische Verweisung: Verweisungen des Änderungsgesetzes auf Bestimmungen anderer Bundesgesetze gelten in der jeweils geltenden Fassung; keine Zahl, Frist oder Voraussetzung, aus der sich ein Ergebnis berechnen ließe.
* @nicht-modelliert art34/abs15/satz3: Anmerkung des RIS: Abs. 16 betrifft die EO; keine Bestimmung der ZPO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 8 § 2 und 34 ZPO (Übergangsbestimmungen 1986 und 1991) | `u8691_art8p2Z2_grenzen`, `u8691_art34Abs12Satz1_grenzen`, `u8691_art34Abs12Satz2_grenzen`, `art34_abs15_beispiele`

namespace AustrianLawLean.ZPO.Uebergang1986Und1991

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel

/-! ## Regeln -/

/-- **Art 8 § 2 Z 2 (BGBl. Nr. 71/1986):** Art. II Z 5 bis 7 (ZPO: § 517, § 518 Abs. 3 und § 521 Abs. 2 nach dem Text des Änderungsgesetzes), Art. III Z 2 und 4 (EO) sowie Art. V (RATG) des Änderungsgesetzes sind anzuwenden, wenn die Frist zur Einbringung des Rechtsmittels nach dem 28. Februar 1986 zu laufen beginnt: `besteht` für den Beginn der Frist nach dem 28. 2. 1986 (der 28. 2. selbst zählt nicht); sonst ‚nicht geregelt‘. Der Einleitungssatz (Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art8p2/t1/satz1, art8p2/z2 -/
def art8p2Z2 : Regel :=
  { novelle := "BGBl. Nr. 71/1986", ereignis := .fristBeginntZuLaufen, fenster := .nach ⟨1986, 2, 28⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 517,
      Bereich.pars "ZPO" ⟨518, ""⟩ ⟨518, ""⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨521, ""⟩ ⟨521, ""⟩ (some ⟨2, ""⟩),
      Bereich.stelle "BGBl. Nr. 71/1986" "Art. III Z 2 und 4",
      Bereich.stelle "BGBl. Nr. 71/1986" "Art. V"] }

/-- **Art 34 Abs 12 Satz 1 (BGBl. Nr. 628/1991):** Art. XXXI Z 1 (ZPO § 27 Abs. 2 nach dem Text des Änderungsgesetzes) ist auf Verfahren anzuwenden, in denen die Klage nach dem 29. Februar 1992 bei Gericht angebracht wird: `besteht` für Klagen nach dem 29. 2. 1992 (der 29. 2. 1992 selbst zählt nicht, 1992 ist ein Schaltjahr); sonst ‚nicht geregelt‘.
    * @key art34/abs12/satz1 -/
def art34Abs12Satz1 : Regel :=
  { novelle := "BGBl. Nr. 628/1991", ereignis := .klageAngebracht, fenster := .nach ⟨1992, 2, 29⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.pars "ZPO" ⟨27, ""⟩ ⟨27, ""⟩ (some ⟨2, ""⟩)] }

/-- **Art 34 Abs 12 Satz 2 (BGBl. Nr. 628/1991):** Art. XXXI Z 2 (ZPO § 50, Abs. 1 und 2 nach dem Text des Änderungsgesetzes) ist anzuwenden, wenn das Datum der Entscheidung über das Rechtsmittel nach dem 29. Februar 1992 liegt: `besteht` für Entscheidungen über das Rechtsmittel nach dem 29. 2. 1992; sonst ‚nicht geregelt‘.
    * @key art34/abs12/satz2 -/
def art34Abs12Satz2 : Regel :=
  { novelle := "BGBl. Nr. 628/1991", ereignis := .entscheidungAufRechtsmittel, fenster := .nach ⟨1992, 2, 29⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 50] }

/-- **Art 34 Abs 15 Satz 1 (BGBl. Nr. 628/1991):** Verordnungen nach dem Bundesgesetz können bereits ab dem auf seine Kundmachung folgenden Tag erlassen werden: `besteht` die Befugnis für Verordnungen, die nach dem Kundmachungstag erlassen werden (der Kundmachungstag selbst zählt nicht); sonst ‚nicht geregelt‘. Der Kundmachungstag steht nicht im Text und ist Eingabe (Parameter `kundmachungAm`). Die Verordnungen nach diesem Bundesgesetz sind die der EO (Art. I: § 54a Abs. 2, §§ 292f und 292g EO), keine Bestimmung der ZPO; die Regel nennt deshalb das ganze Änderungsgesetz.
    * @key art34/abs15/satz1 -/
def art34Abs15Satz1 (kundmachungAm : KalenderTag) : Regel :=
  { novelle := "BGBl. Nr. 628/1991", ereignis := .verordnungErlassenOderMassnahmeGetroffen, fenster := .nach kundmachungAm.1,
    art := .anordnung, zusatz := .keiner, wirkung := .befugnis,
    bereiche :=
      [Bereich.ganz "BGBl. Nr. 628/1991"] }

/-- **Art 34 Abs 15 Satz 2 (BGBl. Nr. 628/1991):** Die Verordnungen dürfen jedoch frühestens mit diesem Bundesgesetz in Kraft treten (notwendige Bedingung): Eine Verordnung, die vor dem Inkrafttreten des Bundesgesetzes in Kraft tritt, ist `ausgeschlossen`; am oder nach dem Inkrafttreten folgt allein nichts (‚nicht geregelt‘). Das Inkrafttreten steht nicht in diesem Artikel und ist Eingabe (Parameter `inkrafttretenAm`).
    * @key art34/abs15/satz2 -/
def art34Abs15Satz2 (inkrafttretenAm : KalenderTag) : Regel :=
  { novelle := "BGBl. Nr. 628/1991", ereignis := .wirksamkeitGesetzt, fenster := .ab inkrafttretenAm.1,
    art := .notwendig, zusatz := .keiner, wirkung := .wirksamAb,
    bereiche :=
      [Bereich.ganz "BGBl. Nr. 628/1991"] }

/-! ## Beispiele und Sätze -/

/-- Grenzfälle zu Art 8 § 2 Z 2 (BGBl. Nr. 71/1986): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u8691_art8p2Z2_grenzen :
    art8p2Z2.geltung (zpo 517) .fristBeginntZuLaufen (kt 1986 2 28) .nein = .nichtGeregelt ∧
    art8p2Z2.geltung (zpo 517) .fristBeginntZuLaufen (kt 1986 3 1) .nein = .besteht ∧
    art8p2Z2.folge (zpo 517) .fristBeginntZuLaufen (kt 1986 3 1) .nein = some .neueFassungAnzuwenden ∧
    art8p2Z2.folge (zpo 517) .fristBeginntZuLaufen (kt 1986 2 28) .nein = none ∧
    ([(zpoAbs 518 3), (zpoAbs 521 2), (.stelle "BGBl. Nr. 71/1986" "Art. III Z 2 und 4"), (.stelle "BGBl. Nr. 71/1986" "Art. V")] : List Ziel).all (fun z => art8p2Z2.geltung z .fristBeginntZuLaufen (kt 1986 3 1) .nein == .besteht) = true ∧
    ([(zpoAbs 518 4), (zpo 518), (zpoAbs 521 3), (zpo 521)] : List Ziel).all (fun z => art8p2Z2.geltung z .fristBeginntZuLaufen (kt 1986 3 1) .nein == .nichtGeregelt) = true ∧
    art8p2Z2.geltung (zpo 517) .klageEingelangt (kt 1986 3 1) .nein = .nichtGeregelt ∧
    ([Bereich.p "ZPO" 517, Bereich.pars "ZPO" ⟨518, ""⟩ ⟨518, ""⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨521, ""⟩ ⟨521, ""⟩ (some ⟨2, ""⟩), Bereich.stelle "BGBl. Nr. 71/1986" "Art. III Z 2 und 4", Bereich.stelle "BGBl. Nr. 71/1986" "Art. V"] : List Bereich).all (fun b => art8p2Z2.bereiche.contains b) = true ∧ art8p2Z2.bereiche.length = 5 ∧
    art8p2Z2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .fristBeginntZuLaufen (kt 1986 3 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 34 Abs 12 Satz 1 (BGBl. Nr. 628/1991): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u8691_art34Abs12Satz1_grenzen :
    art34Abs12Satz1.geltung (zpoAbs 27 2) .klageAngebracht (kt 1992 2 29) .nein = .nichtGeregelt ∧
    art34Abs12Satz1.geltung (zpoAbs 27 2) .klageAngebracht (kt 1992 3 1) .nein = .besteht ∧
    art34Abs12Satz1.folge (zpoAbs 27 2) .klageAngebracht (kt 1992 3 1) .nein = some .neueFassungAnzuwenden ∧
    art34Abs12Satz1.folge (zpoAbs 27 2) .klageAngebracht (kt 1992 2 29) .nein = none ∧
    ([(zpoAbs 27 3), (zpo 27)] : List Ziel).all (fun z => art34Abs12Satz1.geltung z .klageAngebracht (kt 1992 3 1) .nein == .nichtGeregelt) = true ∧
    art34Abs12Satz1.geltung (zpoAbs 27 2) .klageEingelangt (kt 1992 3 1) .nein = .nichtGeregelt ∧
    ([Bereich.pars "ZPO" ⟨27, ""⟩ ⟨27, ""⟩ (some ⟨2, ""⟩)] : List Bereich).all (fun b => art34Abs12Satz1.bereiche.contains b) = true ∧ art34Abs12Satz1.bereiche.length = 1 ∧
    art34Abs12Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageAngebracht (kt 1992 3 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 34 Abs 12 Satz 2 (BGBl. Nr. 628/1991): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u8691_art34Abs12Satz2_grenzen :
    art34Abs12Satz2.geltung (zpo 50) .entscheidungAufRechtsmittel (kt 1992 2 29) .nein = .nichtGeregelt ∧
    art34Abs12Satz2.geltung (zpo 50) .entscheidungAufRechtsmittel (kt 1992 3 1) .nein = .besteht ∧
    art34Abs12Satz2.folge (zpo 50) .entscheidungAufRechtsmittel (kt 1992 3 1) .nein = some .neueFassungAnzuwenden ∧
    art34Abs12Satz2.folge (zpo 50) .entscheidungAufRechtsmittel (kt 1992 2 29) .nein = none ∧
    art34Abs12Satz2.geltung (zpo 50) .klageEingelangt (kt 1992 3 1) .nein = .nichtGeregelt ∧
    ([Bereich.p "ZPO" 50] : List Bereich).all (fun b => art34Abs12Satz2.bereiche.contains b) = true ∧ art34Abs12Satz2.bereiche.length = 1 ∧
    art34Abs12Satz2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungAufRechtsmittel (kt 1992 3 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 34 Abs 15 Satz 1 (BGBl. Nr. 628/1991): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u8691_art34Abs15Satz1_grenzen :
    (art34Abs15Satz1 (kt 1991 12 31)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1991 12 31) .nein = .nichtGeregelt ∧
    (art34Abs15Satz1 (kt 1991 12 31)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1992 1 1) .nein = .besteht ∧
    (art34Abs15Satz1 (kt 1991 12 31)).folge (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1992 1 1) .nein = some .befugnis ∧
    (art34Abs15Satz1 (kt 1991 12 31)).folge (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1991 12 31) .nein = none ∧
    (art34Abs15Satz1 (kt 1991 12 31)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .klageEingelangt (kt 1992 1 1) .nein = .nichtGeregelt ∧
    ([Bereich.ganz "BGBl. Nr. 628/1991"] : List Bereich).all (fun b => (art34Abs15Satz1 (kt 1991 12 31)).bereiche.contains b) = true ∧ (art34Abs15Satz1 (kt 1991 12 31)).bereiche.length = 1 ∧
    (art34Abs15Satz1 (kt 1991 12 31)).geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1992 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 34 Abs 15 Satz 2 (BGBl. Nr. 628/1991): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u8691_art34Abs15Satz2_grenzen :
    (art34Abs15Satz2 (kt 1992 3 1)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 2 29) .nein = .ausgeschlossen ∧
    (art34Abs15Satz2 (kt 1992 3 1)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 3 1) .nein = .nichtGeregelt ∧
    (art34Abs15Satz2 (kt 1992 3 1)).folge (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 3 1) .nein = none ∧
    (art34Abs15Satz2 (kt 1992 3 1)).folge (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 2 29) .nein = none ∧
    (art34Abs15Satz2 (kt 1992 3 1)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .klageEingelangt (kt 1992 3 1) .nein = .nichtGeregelt ∧
    ([Bereich.ganz "BGBl. Nr. 628/1991"] : List Bereich).all (fun b => (art34Abs15Satz2 (kt 1992 3 1)).bereiche.contains b) = true ∧ (art34Abs15Satz2 (kt 1992 3 1)).bereiche.length = 1 ∧
    (art34Abs15Satz2 (kt 1992 3 1)).geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 3 1) .nein = .nichtGeregelt := by decide

/-- Art 34 Abs 15 Satz 1: der Kundmachungstag selbst zählt nicht (hier als Beispiel der 31. 12. 1991 angenommen), der folgende Tag ja. -/
theorem art34_abs15_beispiele :
    (art34Abs15Satz1 (kt 1991 12 31)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1991 12 31) .nein = .nichtGeregelt ∧
    (art34Abs15Satz1 (kt 1991 12 31)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1992 1 1) .nein = .besteht := by decide

/-- Die Paragraphen der ZPO, die die Änderungsgesetze von 1986 und 1991 ändern, sind als Anfrage erreichbar (Zuordnung nach dem Text des Änderungsgesetzes): § 517, § 518 Abs. 3 und § 521 Abs. 2 (Art. II Z 5 bis 7 der Zivilverfahrens-Novelle 1986, Fristbeginn nach dem 28. 2. 1986); § 27 Abs. 2 (Art. XXXI Z 1, Klage nach dem 29. 2. 1992) und § 50 (Z 2, Entscheidung nach dem 29. 2. 1992). -/
theorem uebergang_zpo_anfragen_1986_1991_beispiele :
    art8p2Z2.geltung (zpo 517) .fristBeginntZuLaufen (kt 1986 3 1) .nein = .besteht ∧
    art8p2Z2.geltung (zpoAbs 518 3) .fristBeginntZuLaufen (kt 1986 3 1) .nein = .besteht ∧
    art8p2Z2.geltung (zpoAbs 521 2) .fristBeginntZuLaufen (kt 1986 3 1) .nein = .besteht ∧
    art8p2Z2.geltung (zpoAbs 521 2) .fristBeginntZuLaufen (kt 1986 2 28) .nein = .nichtGeregelt ∧
    art8p2Z2.geltung (zpoAbs 521 1) .fristBeginntZuLaufen (kt 1986 3 1) .nein = .nichtGeregelt ∧
    art34Abs12Satz1.geltung (zpoAbs 27 2) .klageAngebracht (kt 1992 3 1) .nein = .besteht ∧
    art34Abs12Satz1.geltung (zpoAbs 27 2) .klageAngebracht (kt 1992 2 29) .nein = .nichtGeregelt ∧
    art34Abs12Satz2.geltung (zpoAbs 50 2) .entscheidungAufRechtsmittel (kt 1992 3 1) .nein = .besteht ∧
    art34Abs12Satz2.geltung (zpo 49) .entscheidungAufRechtsmittel (kt 1992 3 1) .nein = .nichtGeregelt := by decide

/-- Alle Stichtage der Regeln dieses Moduls sind gültige Kalendertage (2 verschiedene). -/
theorem u8691_stichtage_gueltig :
    (Datum.gueltig ⟨1986, 2, 28⟩ = true) ∧
    (Datum.gueltig ⟨1992, 2, 29⟩ = true) := by decide

end AustrianLawLean.ZPO.Uebergang1986Und1991
