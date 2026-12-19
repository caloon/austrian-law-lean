import AustrianLawLean.ZPO.UebergangRegel

/-!
# Übergangsbestimmungen aus BGBl. Nr. 343/1989 (Art. 41 ZPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): Art. 41 (`NOR12160149`).

Zitate:
* **Art. 41 ZPO (BGBl. Nr. 343/1989):**
  * Art 41 Z 1: „Dieses Bundesgesetz tritt mit dem 1. August 1989 in Kraft; dies soweit im folgenden nichts anderes bestimmt wird.“
  * Art 41 Z 2: „Der Art. I Z 1 bis 3 (§§ 389, 390 und 391 ABGB) gilt für Sachen, die nach dem 31. Juli 1989 gefunden worden sind.“
  * Art 41 Z 3: „Die Art. I Z 4 (§ 970 a ABGB), IV (ReichshaftpflichtG), XVII (Gastwirtehaftung), XIX (LuftverkehrsG), XXVI (EKHG) und XXXIII (RohrleitungsG) sind auf Schadensereignisse anzuwenden, die sich nach dem 31. Juli 1989 ereignet haben.“
  * Art 41 Z 4 Satz 1: „Der Art. II Z 1 (§§ 13 bis 16 AußStrG) gilt in Verfahren außer Streitsachen, die nicht im Außerstreitgesetz geregelt sind, nur, wenn in diesen Gesetzen das Außerstreitgesetz für anwendbar erklärt wird und diese Gesetze keine von diesem abweichenden oder dieses ergänzenden Regeln für die Anrufung des Obersten Gerichtshofs enthalten.“
  * Art 41 Z 4 Satz 2: „Gelten für solche Verfahren abweichende oder ergänzende Regeln für die Anrufung des Obersten Gerichtshofs, so sind, soweit durch dieses Bundesgesetz geänderte Gesetze hilfsweise heranzuziehen sind, diese in der bisherigen Fassung anzuwenden.“
  * Art 41 Z 5: „Die Art. II Z 1 (§§ 13 bis 16 AußStrG) und 6 (§§ 227 und 232 AußStrG), X Z 20 bis 24 (§§ 488, 500, 500a, 501 und 502 ZPO), 26 bis 30 (§§ 505 bis 508a ZPO), 31 lit. a und c (§ 510 ZPO), 33 (§ 519 ZPO) und 35 bis 39 (§§ 521 a, 523, 526 bis 528 ZPO), XI Z 2 (§ 83 EO) und 3 (§ 239 EO), XXIV Z 2 bis 6 (§§ 125 bis 129 GBG), XXXVI Z 4 (§ 25 GGG) sowie XXXVII Z 3 bis 5 (§§ 45 bis 47 ASGG) sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1989 liegt.“
  * Art 41 Z 6: „Die Art. III (WinkelschreibereiV), VI Z 1 (§ 29 GenG) und 2 (§ 87 GenG), VII (GenossenschaftsregisterV), VIII Z 1 (§ 53 EisenbahnbuchanlegungsG), X Z 4 bis 6 (§§ 199, 200 und 220 ZPO), XI Z 5 (§ 359 EO), XIII Z 1 (Art. X Tiroler GrundbuchsanlegungsG), soweit er sich auf den § 11 bezieht, XIV Z 1 (Art. IV Vorarlberger GrundbuchsanlegungsG), soweit er sich auf den § 11 bezieht, XV (§ 11 RevisionsG), XVIII Z 3 (§ 28 LiegenschaftsteilungsG), XX (Art. 6 Nr. 4 der 4. EV zHGB), XXIII (§ 5 UmwandlungsG), XXV (Art. 67 ScheckG) und XXXV (§ 20 MRG) sind auf Verhalten anzuwenden, die nach dem 31. Juli 1989 gesetzt worden sind.“
  * Art 41 Z 7 Satz 1: „Anzuwenden sind auf Verfahren, in denen die Klagen bei Gericht angebracht werden“
  * Art 41 Z 7 lit a: „nach dem 31. Juli 1989 die Art. V Z 1 (§ 5 NotO), IX Z 1 lit. b (§ 49 JN), 3 (§ 55 JN) und 6 (§ 104 JN), X Z 1 (§ 27 ZPO), 2 (§ 29 ZPO), 14 (§ 451 ZPO), 18 (§ 465 ZPO) und 34 (§ 520 ZPO), XI Z 1 (§ 74 EO), XXII Z 4 (§ 9 AHG), XXX Z 2 (§ 8 StEG) sowie XXXVI Z 5 (§ 31 GGG) und 7 (Anmerkungen zu den TP 1, 2, 3 und 4 GGG);“
  * Art 41 Z 7 lit b: „in der Zeit nach dem 31. Juli 1989 und vor dem 1. Juli 1991 die Art. IX Z 2 lit. a (§§ 49, 51 und 52 JN) und X Z 13 lit. a (§ 448 ZPO);“
  * Art 41 Z 7 lit c: „nach dem 30. Juni 1991 die Art. XXIX Z 2 (§ 23 RATG) und XXXVI Z 6 … ;“
  * Art 41 Z 7 lit d: „in der Zeit nach dem 30. Juni 1991 und vor dem 1. Juli 1993 die Art. IX Z 2 lit. b (§§ 49, 51 und 52 JN) und X Z 13 lit. b (§ 448 ZPO);“
  * Art 41 Z 7 lit e: „nach dem 30. Juni 1993 die Art. IX Z 2 lit. c (§§ 49, 51 und 52 JN) und X Z 13 lit. c (§ 448 ZPO).“
  * Art 41 Z 8: „Die Art. X Z 7 (§ 332 ZPO), XVI Z 1 (§ 116 KO), XXII Z 3 (hinsichtlich des § 8 Abs. 1 zweiter Satz AHG) und Art. XXVII Z 1 (§ 2 GEG 1962) sind anzuwenden, wenn das Datum des Beschlusses, der Art. X Z 3 (§ 54 a ZPO), wenn das Datum der Kostenentscheidung nach dem 31. Juli 1989 liegt.“
  * Art 41 Z 9: „Liegt das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1989, aber vor dem 1. Juli 1994, so fällt, wenn der Oberste Gerichtshof über die Bemessung des gesetzlichen Unterhalts zu entscheiden hätte, bei der Beurteilung, ob die Entscheidung von der Lösung einer Rechtsfrage abhängt, der zur Wahrung der Rechtseinheit, Rechtssicherheit oder Rechtsentwicklung erhebliche Bedeutung zukommt, (§ 14 Abs. 1 Außerstreitgesetz, § 502 Abs. 1 ZPO in der Fassung des Art. II Z 1 und des Art. X Z 24) nicht ins Gewicht, daß eine Rechtsprechung des Obersten Gerichtshofs fehlt, wohl aber, ob das Gericht zweiter Instanz von einer nicht mehr als drei Jahre zurückliegenden Rechtsprechung eines Gerichtes zweiter Instanz abweicht, die veröffentlicht oder vom Gericht zweiter Instanz oder vom Rechtsmittelwerber angeführt worden ist.“
  * Art 41 Z 10: „Die Art. X Z 10 (§ 415 ZPO) und 11 (§ 417 ZPO), XXII Z 1 (§ 1 AHG), 2 (§ 6 AHG), 3 (hinsichtlich des § 8 Abs. 1 erster Satz und Abs. 2 AHG) und 5 (§ 10 AHG) sowie XXXVIII (§ 7 Polizeibefugnis-EntschädigungsG) sind anzuwenden, wenn die mündliche Streitverhandlung erster Instanz nach dem 31. Juli 1989 geschlossen worden ist.“
  * Art 41 Z 11: „Die Art. X Z 9 (§ 414 ZPO), 12 (§ 417 a ZPO), 16 (§ 459 ZPO), 17 (§ 461 ZPO), 19 (§ 468 ZPO) und 32 (§ 518 ZPO) sowie XXIX Z 3 (TP 1 RATG) sind anzuwenden, wenn die Entscheidung nach dem 31. Juli 1989 verkündet worden ist.“
  * Art 41 Z 12: „Der Art. X Z 25 (§ 503 ZPO), 31 lit. b (§ 510 ZPO) und 40 (§ 528 a ZPO) ist anzuwenden, wenn das Datum der Entscheidung des Obersten Gerichtshofs nach dem 31. Juli 1989 liegt.“
  * Art 41 Z 13: „Der Art. XI Z 4 (§ 251 EO) ist auf Sachen anzuwenden, die nach dem 31. Juli 1989 gepfändet worden sind.“
  * Art 41 Z 14: „Der Art. XVI Z 2 (§ 169 KO) ist auf Konkurs- und Anschlußkonkursverfahren anzuwenden, die nach dem 31. Juli 1989 eröffnet worden sind; im Fall der Wiederaufnahme eines Konkurses (§ 158 Abs. 2 KO) ist der Tag des Wiederaufnahmebeschlusses maßgebend.“
  * Art 41 Z 15 Satz 1: „Es sind auf Vertretungsleistungen anzuwenden, die“
  * Art 41 Z 15 lit a: „in der Zeit nach dem 31. Juli 1989 und vor dem 1. Juli 1991 erbracht worden sind, der Art. XXIX Z 1 lit. a (§ 23 RATG);“
  * Art 41 Z 15 lit b: „in der Zeit nach dem 30. Juni 1991 und vor dem 1. Juli 1993 erbracht worden sind, der Art. XXIX Z 1 lit. b (§ 23 RATG);“
  * Art 41 Z 15 lit c: „nach dem 30. Juni 1993 erbracht worden sind, der Art. XXIX Z 1 lit. c (§ 23 RATG).“
  * Art 41 Z 16: „Die Art. XXXI (GebAG 1975) und XXXVII Z 1 (§ 32 ASGG) und 2 (§ 42 ASGG) sind auf alle Gebühren für eine Tätigkeit anzuwenden, die nach dem 31. Juli 1989 beendet worden ist.“
  * Art 41 Z 17: „Der Art. XXXII (Vollzugs- und WegegebührenG) ist auf Amtshandlungen anzuwenden, die nach dem 31. Juli 1989 vorgenommen worden sind.“
  * Art 41 Z 18: „Der Art. XXXVII Z 7 (§ 77 ASGG) ist auf Vertretungshandlungen anzuwenden, die nach dem 31. Juli 1989 vorgenommen worden sind.“
  * Art 41 Z 19: „Auf Grund des bisherigen § 93 ASGG hat der Hauptverband der österreichischen Sozialversicherungsträger an den Bundesminister für Justiz für das Jahr 1987 keinen Restbetrag, hingegen für das Jahr 1988 einen pauschalierten Restbetrag von 20 Millionen Schilling und die für das Jahr 1989 offene erste Jahresrate von 70 Millionen Schilling zu leisten; diese Beträge sind am 1. August 1989 zur Zahlung fällig; hievon betroffene Verwaltungsverfahren sind wiederaufzunehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Die Übergangsbestimmungen stehen im RIS als Art. 41 ZPO (BGBl. Nr. 343/1989). Das RIS führt Rechtsprechung dazu nicht unter „ZPO Art. 41“ (eine solche Abfrage ergäbe 0 Treffer, das hieße nicht ‚keine Rechtsprechung‘). Rechtsprechung zu dieser Übergangsbestimmung wurde nicht gelesen. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil Rechtsprechung zu den Übergangsbestimmungen nicht abgefragt wurde (das heißt nicht, dass es keine gibt).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚In Kraft mit …‘ und ‚nach dem …‘:** Der Text unterscheidet das Inkrafttreten mit dem 1. August 1989 (der Tag zählt, Z 1) von den Anknüpfungen ‚nach dem 31. Juli 1989‘ (der 31. Juli zählt nicht); die Zeiträume der Z 7 und Z 15 (‚in der Zeit nach dem 31. Juli 1989 und vor dem 1. Juli 1991‘) schließen beide Grenztage ein, wenn man sie als 1. August 1989 und 30. Juni 1991 liest.
* **Z 1 ‚soweit im folgenden nichts anderes bestimmt wird‘:** Ob eine andere Ziffer etwas anderes bestimmt, ist Eingabe (Wertung); bestimmt eine andere Ziffer etwas anderes, sagt Z 1 nichts.
* **Z 4 Satz 1 ‚nur, wenn … und …‘:** zwei notwendige Bedingungen, beide müssen erfüllt sein; sind beide erfüllt, folgt daraus allein nichts (‚nicht geregelt‘).
* **Z 9 ‚nicht mehr als drei Jahre zurückliegend‘:** Die Zählweise (derselbe Tag drei Jahre früher, am 29. Februar der letzte Tag des Februars) steht als Annahme im Modul; genau drei Jahre zählen noch (‚nicht mehr als‘ lässt den Grenztag zu). Das Fehlen von Rechtsprechung des OGH ist nach dem Text ohne Gewicht und daher keine Eingabe.
* **Z 14 Wiederaufnahme:** Maßgebend ist der Tag des Wiederaufnahmebeschlusses, nicht der der ersten Eröffnung (`konkursTag1989`).
* **Z 19 Wiederaufnahme der Verwaltungsverfahren:** Der Nachsatz, dass hievon betroffene Verwaltungsverfahren wiederaufzunehmen sind, ist nicht gerechnet (siehe Nicht modelliert).
* **Z 7 lit a bis e, Z 15 lit a bis c:** Die Ziffern führen mehrere Zeiträume derselben Gegenstände nacheinander (§ 448 ZPO, § 23 RATG); die Zeiträume überlappen nicht (lit b bis 30. Juni 1991, lit d ab 1. Juli 1991 bis 30. Juni 1993, lit e ab 1. Juli 1993).

## Befunde

Das Modul `Uebergang1989` bildet Art. 41 ZPO (Inkrafttreten und Übergang des Änderungsgesetzes BGBl. Nr. 343/1989) mit dem Schema aus `UebergangRegel` ab; alle Sätze sind vollständig bewiesen. Zu jeder Regel zeigt ein Satz mit dem Namensteil ‚grenzen‘ den Stichtag beidseitig, jede genannte Bestimmung (bei Paragraphenbereichen beide Grenzen und die Nachbarn außerhalb), das Ereignis und eine fremde Bestimmung.

* **Anwendung nach Stichtag:** ‚nach dem 31. Juli 1989‘ (Z 2, 3, 6, 7 lit a, 8, 10 bis 14, 16 bis 18), ‚nach dem 31. Dezember 1989‘ (Z 5, Entscheidung zweiter Instanz), Zeiträume bis 30. Juni 1991 und 30. Juni 1993 (Z 7 lit b bis e, Z 15).
* **Besondere Funktionen:** Z 4 (zwei notwendige Bedingungen, `art41_z4_beispiele`), Z 9 (Sondermaßstab und drei Jahre, `art41_z9_fenster`, `rechtsprechungDreiJahre1989_beispiele`), Z 14 (Konkurs und Wiederaufnahme, `konkursTag1989_beispiele`), Z 19 (Beträge und Fälligkeit, `art41_z19_beispiele`).

**Annahmen:**

* Kodierung: Die Rechtsfolge der Regel tritt ein = `besteht`; die Regel sagt nichts = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘ ist eine notwendige Bedingung (`ausgeschlossen`, wenn sie fehlt).
* Die Daten sind gregorianische Kalendertage (Eingaben `KalenderTag`); die Daten vor dem Jahr 2000 vergleicht die kalendarische Ordnung `Datum.lt` und `Datum.le`.
* Paragraphen der ZPO und des ABGB sind als Paragraphenbereiche aufgelöst, Bestimmungen anderer Gesetze (JN, EO, ASGG, AHG, GGG …) als Wortlaut der Angabe (`Bereich.stelle`), ebenso die Artikel und Ziffern des Änderungsgesetzes.
* Beträge in Groschen (100 Groschen sind ein Schilling).
* Rechtsprechung zu den Übergangsbestimmungen: nicht abgefragt.

## Mutationstest

Lauf am 19. Dezember 2026 (`-j 2`, Verzeichnis `~/scratch/mut/z18/`), Endstand nach dem Nachlauf: 246 Mutanten, 243 gültig, 237 getötet, 6 überlebt, 3 ungültig (Fehler in einer Definition). Im ersten Lauf überlebten zwei weitere Mutanten an der Grenze des Paragraphenbereichs von Z 9 (§ 502 Abs 1), die der Nachlauf mit der Einzelprüfung jeder Angabe tötet. Die sechs Überlebenden sind gleichwertig: vertauschte Operanden der kommutativen `Wertung.und` in `aussStrG13bis16Gilt1989`, `bisherigeFassungHilfsweise1989` und `abweichungFaelltInsGewicht1989` (Kommutativität in Lean bewiesen, Hilfsdatei `~/scratch/z18/aequiv.lean` außerhalb des Repositorys, übersetzt fehlerfrei); `tageImMonat` mit dem Jahr − 2 oder + 3 statt − 3 in `rechtsprechungNichtAelterAlsDreiJahre1989` (die Klemmung wirkt nur beim 29. Februar, den es nur in einem Schaltjahr gibt; die Jahre − 3, − 2 und + 3 davon sind keine Schaltjahre; das ist begründet, nicht in Lean bewiesen); `.offen` statt `.nein` als Zusatz in `paragraph169KoAnzuwenden1989` (die Regel `art41Z14` hat keinen Zusatz, die Wertung ist unerheblich, siehe `ohne_zusatz_unerheblich` im Baustein). Definitionen ohne Killer: keine. Satz ohne brechenden Werkzeug-Mutanten: `u1989_stichtage_gueltig` (prüft nur die Gültigkeit der aufgezählten Kalendertage). Definition ohne gültigen Werkzeug-Mutanten: `konkursTag1989` mit zwei Handmutanten (immer die Eröffnung; ein anderer Ersatztag), beide getötet. Handmutanten laufen über ein Skript außerhalb des Repositorys (`~/scratch/z18/handmut.py`, Kopien in `~/scratch/mut/z18/hand/`), ohne Protokoll im Repository.

## Nicht modelliert

Nicht abgebildet ist der Nachsatz von Z 19 (hievon betroffene Verwaltungsverfahren sind wiederaufzunehmen): eine Anordnung ohne Frist, Betrag oder Voraussetzung außer der Wertung ‚hievon betroffen‘, nur für das Jahr 1989. Die Verweisungsanpassungen und alle anderen Ziffern sind modelliert.


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 41 ZPO (Übergangsbestimmungen aus BGBl. Nr. 343/1989) | `u1989_art41Z7LitB_grenzen`, `u1989_art41Z7LitD_grenzen`, `u1989_art41Z15LitA_grenzen`, `art41_z4_beispiele`, `art41_z9_fenster`, `rechtsprechungDreiJahre1989_beispiele`, `konkursTag1989_beispiele`, `art41_z19_beispiele`

namespace AustrianLawLean.ZPO.Uebergang1989

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel

/-! ## Regeln -/

/-- **Art 41 Z 1 (BGBl. Nr. 343/1989):** Das Bundesgesetz tritt mit dem 1. August 1989 in Kraft, soweit im Folgenden nichts anderes bestimmt wird: `besteht` (in Kraft) am oder nach dem 1. 8. 1989, wenn nichts anderes bestimmt ist (Wertung `nein`); bestimmt eine andere Ziffer etwas anderes (`ja`), sagt die Ziffer nichts; davor ‚nicht geregelt‘.
    * @key art41/z1 -/
def art41Z1 : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .stichtag, fenster := .ab ⟨1989, 8, 1⟩,
    art := .anordnung, zusatz := .vorbehalt, wirkung := .inKraft,
    bereiche :=
      [Bereich.ganz "BGBl. Nr. 343/1989"] }

/-- **Art 41 Z 2 (BGBl. Nr. 343/1989):** Art. I Z 1 bis 3 (§§ 389, 390 und 391 ABGB) gilt für Sachen, die nach dem 31. Juli 1989 gefunden worden sind: `besteht` für Sachen, die nach dem 31. 7. 1989 gefunden wurden; sonst ‚nicht geregelt‘.
    * @key art41/z2 -/
def art41Z2 : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .sacheGefunden, fenster := .nach ⟨1989, 7, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ABGB" 389,
      Bereich.p "ABGB" 390,
      Bereich.p "ABGB" 391] }

/-- **Art 41 Z 3 (BGBl. Nr. 343/1989):** Art. I Z 4 (§ 970a ABGB), Art. IV (Reichshaftpflichtgesetz), XVII (Gastwirtehaftung), XIX (Luftverkehrsgesetz), XXVI (EKHG) und XXXIII (Rohrleitungsgesetz) sind auf Schadensereignisse anzuwenden, die sich nach dem 31. Juli 1989 ereignet haben: `besteht` für Schadensereignisse nach dem 31. 7. 1989; sonst ‚nicht geregelt‘.
    * @key art41/z3 -/
def art41Z3 : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .schadensereignis, fenster := .nach ⟨1989, 7, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.pz "ABGB" 970 "a",
      Bereich.ganz "ReichshaftpflichtG",
      Bereich.ganz "Gastwirtehaftung",
      Bereich.ganz "LuftverkehrsG",
      Bereich.ganz "EKHG",
      Bereich.ganz "RohrleitungsG"] }

/-- **Art 41 Z 5 (BGBl. Nr. 343/1989):** Art. II Z 1 und 6 (§§ 13 bis 16, 227 und 232 AußStrG), Art. X Z 20 bis 24, 26 bis 30, 31 lit. a und c, 33 und 35 bis 39 (§§ 488, 500, 500a, 501, 502, 505 bis 508a, 510, 519, 521a, 523, 526 bis 528 ZPO), Art. XI Z 2 und 3 (§§ 83 und 239 EO), Art. XXIV Z 2 bis 6 (§§ 125 bis 129 GBG), Art. XXXVI Z 4 (§ 25 GGG) und Art. XXXVII Z 3 bis 5 (§§ 45 bis 47 ASGG) sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1989 liegt: `besteht` für Entscheidungen zweiter Instanz nach dem 31. 12. 1989; sonst ‚nicht geregelt‘.
    * @key art41/z5 -/
def art41Z5 : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .entscheidungZweiterInstanz, fenster := .nach ⟨1989, 12, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "AußStrG" "§§ 13 bis 16",
      Bereich.stelle "AußStrG" "§§ 227 und 232",
      Bereich.p "ZPO" 488,
      Bereich.p "ZPO" 500,
      Bereich.pz "ZPO" 500 "a",
      Bereich.p "ZPO" 501,
      Bereich.p "ZPO" 502,
      Bereich.von "ZPO" 505 "" 508 "a",
      Bereich.p "ZPO" 510,
      Bereich.p "ZPO" 519,
      Bereich.pz "ZPO" 521 "a",
      Bereich.p "ZPO" 523,
      Bereich.von "ZPO" 526 "" 528 "",
      Bereich.stelle "EO" "§ 83",
      Bereich.stelle "EO" "§ 239",
      Bereich.stelle "GBG" "§§ 125 bis 129",
      Bereich.stelle "GGG" "§ 25",
      Bereich.stelle "ASGG" "§§ 45 bis 47"] }

/-- **Art 41 Z 6 (BGBl. Nr. 343/1989):** Art. III (WinkelschreibereiV), VI Z 1 und 2 (§§ 29 und 87 GenG), VII (GenossenschaftsregisterV), VIII Z 1 (§ 53 EisenbahnbuchanlegungsG), X Z 4 bis 6 (§§ 199, 200 und 220 ZPO), XI Z 5 (§ 359 EO), XIII Z 1 und XIV Z 1 (Art. X Tiroler beziehungsweise Art. IV Vorarlberger GrundbuchsanlegungsG, soweit er sich auf den § 11 bezieht), XV (§ 11 RevisionsG), XVIII Z 3 (§ 28 LiegenschaftsteilungsG), XX (Art. 6 Nr. 4 der 4. EV zHGB), XXIII (§ 5 UmwandlungsG), XXV (Art. 67 ScheckG) und XXXV (§ 20 MRG) sind auf Verhalten anzuwenden, die nach dem 31. Juli 1989 gesetzt worden sind: `besteht` für Verhalten nach dem 31. 7. 1989; sonst ‚nicht geregelt‘.
    * @key art41/z6 -/
def art41Z6 : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .verhaltenGesetzt, fenster := .nach ⟨1989, 7, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.ganz "WinkelschreibereiV",
      Bereich.stelle "GenG" "§§ 29 und 87",
      Bereich.ganz "GenossenschaftsregisterV",
      Bereich.stelle "EisenbahnbuchanlegungsG" "§ 53",
      Bereich.p "ZPO" 199,
      Bereich.p "ZPO" 200,
      Bereich.p "ZPO" 220,
      Bereich.stelle "EO" "§ 359",
      Bereich.stelle "Tiroler GrundbuchsanlegungsG" "Art. X, soweit er sich auf den § 11 bezieht",
      Bereich.stelle "Vorarlberger GrundbuchsanlegungsG" "Art. IV, soweit er sich auf den § 11 bezieht",
      Bereich.stelle "RevisionsG" "§ 11",
      Bereich.stelle "LiegenschaftsteilungsG" "§ 28",
      Bereich.stelle "4. EV zHGB" "Art. 6 Nr. 4",
      Bereich.stelle "UmwandlungsG" "§ 5",
      Bereich.stelle "ScheckG" "Art. 67",
      Bereich.stelle "MRG" "§ 20"] }

/-- **Art 41 Z 7 Satz 1, lit a (BGBl. Nr. 343/1989):** Art. V Z 1 (§ 5 NotO), IX Z 1 lit. b, 3 und 6 (§§ 49, 55, 104 JN), X Z 1, 2, 14, 18 und 34 (§§ 27, 29, 451, 465, 520 ZPO), XI Z 1 (§ 74 EO), XXII Z 4 (§ 9 AHG), XXX Z 2 (§ 8 StEG) sowie XXXVI Z 5 und 7 (§ 31 GGG und Anmerkungen zu den TP 1 bis 4 GGG) sind auf Verfahren anzuwenden, in denen die Klagen nach dem 31. Juli 1989 bei Gericht angebracht werden: `besteht` für Klagen nach dem 31. 7. 1989; sonst ‚nicht geregelt‘.
    * @key art41/z7/satz1, art41/z7/lita -/
def art41Z7LitA : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .klageAngebracht, fenster := .nach ⟨1989, 7, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "NotO" "§ 5",
      Bereich.stelle "JN" "§ 49",
      Bereich.stelle "JN" "§ 55",
      Bereich.stelle "JN" "§ 104",
      Bereich.p "ZPO" 27,
      Bereich.p "ZPO" 29,
      Bereich.p "ZPO" 451,
      Bereich.p "ZPO" 465,
      Bereich.p "ZPO" 520,
      Bereich.stelle "EO" "§ 74",
      Bereich.stelle "AHG" "§ 9",
      Bereich.stelle "StEG" "§ 8",
      Bereich.stelle "GGG" "§ 31",
      Bereich.stelle "GGG" "Anmerkungen zu den TP 1, 2, 3 und 4"] }

/-- **Art 41 Z 7 Satz 1, lit b (BGBl. Nr. 343/1989):** Art. IX Z 2 lit. a (§§ 49, 51 und 52 JN) und X Z 13 lit. a (§ 448 ZPO) sind auf Verfahren anzuwenden, in denen die Klagen in der Zeit nach dem 31. Juli 1989 und vor dem 1. Juli 1991 bei Gericht angebracht werden: `besteht` für Klagen im Zeitraum vom 1. 8. 1989 bis zum 30. 6. 1991 (beide Grenztage innerhalb); sonst ‚nicht geregelt‘.
    * @key art41/z7/satz1, art41/z7/litb -/
def art41Z7LitB : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .klageAngebracht, fenster := .zwischen ⟨1989, 7, 31⟩ ⟨1991, 7, 1⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "JN" "§§ 49, 51 und 52",
      Bereich.p "ZPO" 448] }

/-- **Art 41 Z 7 Satz 1, lit c (BGBl. Nr. 343/1989):** Art. XXIX Z 2 (§ 23 RATG) und XXXVI Z 6 (Anm. 2a zur TP 1 GGG) sind auf Verfahren anzuwenden, in denen die Klagen nach dem 30. Juni 1991 bei Gericht angebracht werden: `besteht` für Klagen nach dem 30. 6. 1991; sonst ‚nicht geregelt‘.
    * @key art41/z7/satz1, art41/z7/litc -/
def art41Z7LitC : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .klageAngebracht, fenster := .nach ⟨1991, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "RATG" "§ 23",
      Bereich.stelle "GGG" "Anm. 2a zur TP 1"] }

/-- **Art 41 Z 7 Satz 1, lit d (BGBl. Nr. 343/1989):** Art. IX Z 2 lit. b (§§ 49, 51 und 52 JN) und X Z 13 lit. b (§ 448 ZPO) sind auf Verfahren anzuwenden, in denen die Klagen in der Zeit nach dem 30. Juni 1991 und vor dem 1. Juli 1993 bei Gericht angebracht werden: `besteht` für Klagen vom 1. 7. 1991 bis zum 30. 6. 1993 (beide Grenztage innerhalb); sonst ‚nicht geregelt‘.
    * @key art41/z7/satz1, art41/z7/litd -/
def art41Z7LitD : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .klageAngebracht, fenster := .zwischen ⟨1991, 6, 30⟩ ⟨1993, 7, 1⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "JN" "§§ 49, 51 und 52",
      Bereich.p "ZPO" 448] }

/-- **Art 41 Z 7 Satz 1, lit e (BGBl. Nr. 343/1989):** Art. IX Z 2 lit. c (§§ 49, 51 und 52 JN) und X Z 13 lit. c (§ 448 ZPO) sind auf Verfahren anzuwenden, in denen die Klagen nach dem 30. Juni 1993 bei Gericht angebracht werden: `besteht` für Klagen nach dem 30. 6. 1993; sonst ‚nicht geregelt‘.
    * @key art41/z7/satz1, art41/z7/lite -/
def art41Z7LitE : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .klageAngebracht, fenster := .nach ⟨1993, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "JN" "§§ 49, 51 und 52",
      Bereich.p "ZPO" 448] }

/-- **Art 41 Z 8 (BGBl. Nr. 343/1989):** Art. X Z 7 (§ 332 ZPO), XVI Z 1 (§ 116 KO), XXII Z 3 (hinsichtlich des § 8 Abs. 1 zweiter Satz AHG) und XXVII Z 1 (§ 2 GEG 1962) sind anzuwenden, wenn das Datum des Beschlusses nach dem 31. Juli 1989 liegt: `besteht` für Beschlüsse nach dem 31. 7. 1989; sonst ‚nicht geregelt‘.
    * @key art41/z8 -/
def art41Z8Beschluss : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .beschlussGefasst, fenster := .nach ⟨1989, 7, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 332,
      Bereich.stelle "KO" "§ 116",
      Bereich.stelle "AHG" "§ 8 Abs. 1 zweiter Satz",
      Bereich.stelle "GEG 1962" "§ 2"] }

/-- **Art 41 Z 8 (BGBl. Nr. 343/1989):** Art. X Z 3 (§ 54a ZPO) ist anzuwenden, wenn das Datum der Kostenentscheidung nach dem 31. Juli 1989 liegt: `besteht` für Kostenentscheidungen nach dem 31. 7. 1989; sonst ‚nicht geregelt‘.
    * @key art41/z8 -/
def art41Z8Kosten : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .kostenentscheidung, fenster := .nach ⟨1989, 7, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.pz "ZPO" 54 "a"] }

/-- **Art 41 Z 10 (BGBl. Nr. 343/1989):** Art. X Z 10 und 11 (§§ 415 und 417 ZPO), XXII Z 1, 2, 3 und 5 (§§ 1, 6, 8 Abs. 1 erster Satz und Abs. 2, 10 AHG) und XXXVIII (§ 7 Polizeibefugnis-Entschädigungsgesetz) sind anzuwenden, wenn die mündliche Streitverhandlung erster Instanz nach dem 31. Juli 1989 geschlossen worden ist: `besteht` bei Schluss der mündlichen Verhandlung erster Instanz nach dem 31. 7. 1989; sonst ‚nicht geregelt‘.
    * @key art41/z10 -/
def art41Z10 : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .schlussMuendlicheVerhandlung, fenster := .nach ⟨1989, 7, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 415,
      Bereich.p "ZPO" 417,
      Bereich.stelle "AHG" "§§ 1, 6, 8 Abs. 1 erster Satz und Abs. 2, 10",
      Bereich.stelle "Polizeibefugnis-EntschädigungsG" "§ 7"] }

/-- **Art 41 Z 11 (BGBl. Nr. 343/1989):** Art. X Z 9, 12, 16, 17, 19 und 32 (§§ 414, 417a, 459, 461, 468, 518 ZPO) sowie XXIX Z 3 (TP 1 RATG) sind anzuwenden, wenn die Entscheidung nach dem 31. Juli 1989 verkündet worden ist: `besteht` für Entscheidungen, die nach dem 31. 7. 1989 verkündet wurden; sonst ‚nicht geregelt‘.
    * @key art41/z11 -/
def art41Z11 : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .entscheidungVerkuendet, fenster := .nach ⟨1989, 7, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 414,
      Bereich.pz "ZPO" 417 "a",
      Bereich.p "ZPO" 459,
      Bereich.p "ZPO" 461,
      Bereich.p "ZPO" 468,
      Bereich.p "ZPO" 518,
      Bereich.stelle "RATG" "TP 1"] }

/-- **Art 41 Z 12 (BGBl. Nr. 343/1989):** Art. X Z 25 (§ 503 ZPO), 31 lit. b (§ 510 ZPO) und 40 (§ 528a ZPO) sind anzuwenden, wenn das Datum der Entscheidung des Obersten Gerichtshofs nach dem 31. Juli 1989 liegt: `besteht` für Entscheidungen des OGH nach dem 31. 7. 1989; sonst ‚nicht geregelt‘.
    * @key art41/z12 -/
def art41Z12 : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .entscheidungObersterGerichtshof, fenster := .nach ⟨1989, 7, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 503,
      Bereich.p "ZPO" 510,
      Bereich.pz "ZPO" 528 "a"] }

/-- **Art 41 Z 13 (BGBl. Nr. 343/1989):** Art. XI Z 4 (§ 251 EO) ist auf Sachen anzuwenden, die nach dem 31. Juli 1989 gepfändet worden sind: `besteht` für Pfändungen nach dem 31. 7. 1989; sonst ‚nicht geregelt‘.
    * @key art41/z13 -/
def art41Z13 : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .sachePfaendet, fenster := .nach ⟨1989, 7, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "EO" "§ 251"] }

/-- **Art 41 Z 14 (BGBl. Nr. 343/1989):** Art. XVI Z 2 (§ 169 KO) ist auf Konkurs- und Anschlusskonkursverfahren anzuwenden, die nach dem 31. Juli 1989 eröffnet worden sind: `besteht` für Konkurseröffnungen nach dem 31. 7. 1989; sonst ‚nicht geregelt‘. Im Fall der Wiederaufnahme eines Konkurses (§ 158 Abs 2 KO) ist der Tag des Wiederaufnahmebeschlusses maßgebend (Funktion `konkursTag1989`).
    * @key art41/z14 -/
def art41Z14 : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .konkursEroeffnet, fenster := .nach ⟨1989, 7, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "KO" "§ 169"] }

/-- **Art 41 Z 15 (BGBl. Nr. 343/1989):** Art. XXIX Z 1 lit. a (§ 23 RATG) ist auf Vertretungsleistungen anzuwenden, die in der Zeit nach dem 31. Juli 1989 und vor dem 1. Juli 1991 (vom 1. 8. 1989 bis zum 30. 6. 1991) erbracht worden sind: `besteht` für Vertretungsleistungen in diesem Zeitraum; sonst ‚nicht geregelt‘.
    * @key art41/z15/satz1, art41/z15/lita -/
def art41Z15LitA : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .vertretungsleistungErbracht, fenster := .zwischen ⟨1989, 7, 31⟩ ⟨1991, 7, 1⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "RATG" "§ 23"] }

/-- **Art 41 Z 15 (BGBl. Nr. 343/1989):** Art. XXIX Z 1 lit. b (§ 23 RATG) ist auf Vertretungsleistungen anzuwenden, die in der Zeit nach dem 30. Juni 1991 und vor dem 1. Juli 1993 (vom 1. 7. 1991 bis zum 30. 6. 1993) erbracht worden sind: `besteht` für Vertretungsleistungen in diesem Zeitraum; sonst ‚nicht geregelt‘.
    * @key art41/z15/satz1, art41/z15/litb -/
def art41Z15LitB : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .vertretungsleistungErbracht, fenster := .zwischen ⟨1991, 6, 30⟩ ⟨1993, 7, 1⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "RATG" "§ 23"] }

/-- **Art 41 Z 15 (BGBl. Nr. 343/1989):** Art. XXIX Z 1 lit. c (§ 23 RATG) ist auf Vertretungsleistungen anzuwenden, die nach dem 30. Juni 1993 erbracht worden sind: `besteht` für Vertretungsleistungen in diesem Zeitraum; sonst ‚nicht geregelt‘.
    * @key art41/z15/satz1, art41/z15/litc -/
def art41Z15LitC : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .vertretungsleistungErbracht, fenster := .nach ⟨1993, 6, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "RATG" "§ 23"] }

/-- **Art 41 Z 16 (BGBl. Nr. 343/1989):** Art. XXXI (GebAG 1975) und XXXVII Z 1 und 2 (§§ 32 und 42 ASGG) sind auf alle Gebühren für eine Tätigkeit anzuwenden, die nach dem 31. Juli 1989 beendet worden ist: `besteht` für Tätigkeiten, die nach dem 31. 7. 1989 beendet wurden; sonst ‚nicht geregelt‘.
    * @key art41/z16 -/
def art41Z16 : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .taetigkeitBeendet, fenster := .nach ⟨1989, 7, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.ganz "GebAG 1975",
      Bereich.stelle "ASGG" "§§ 32 und 42"] }

/-- **Art 41 Z 17 (BGBl. Nr. 343/1989):** Art. XXXII (Vollzugs- und Wegegebührengesetz) ist auf Amtshandlungen anzuwenden, die nach dem 31. Juli 1989 vorgenommen worden sind: `besteht` für Amtshandlungen nach dem 31. 7. 1989; sonst ‚nicht geregelt‘.
    * @key art41/z17 -/
def art41Z17 : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .amtshandlungVorgenommen, fenster := .nach ⟨1989, 7, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.ganz "Vollzugs- und WegegebührenG"] }

/-- **Art 41 Z 18 (BGBl. Nr. 343/1989):** Art. XXXVII Z 7 (§ 77 ASGG) ist auf Vertretungshandlungen anzuwenden, die nach dem 31. Juli 1989 vorgenommen worden sind: `besteht` für Vertretungshandlungen nach dem 31. 7. 1989; sonst ‚nicht geregelt‘.
    * @key art41/z18 -/
def art41Z18 : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .vertretungshandlungVorgenommen, fenster := .nach ⟨1989, 7, 31⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "ASGG" "§ 77"] }

/-- **Art 41 Z 9 (BGBl. Nr. 343/1989):** Liegt das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1989, aber vor dem 1. Juli 1994 und hätte der OGH über die Bemessung des gesetzlichen Unterhalts zu entscheiden, so gilt für die Beurteilung der Rechtsfrage von erheblicher Bedeutung (§ 14 Abs. 1 AußStrG, § 502 Abs. 1 ZPO) ein besonderer Maßstab (Wirkung `besondererMassstab`): `besteht` für Entscheidungen vom 1. 1. 1990 bis zum 30. 6. 1994, wenn der OGH über die Bemessung des gesetzlichen Unterhalts zu entscheiden hätte (Wertung `ja`); sonst ‚nicht geregelt‘. Den Maßstab selbst (keine Rolle spielt das Fehlen von Rechtsprechung des OGH, wohl aber die Abweichung von Rechtsprechung zweiter Instanz) bildet `abweichungFaelltInsGewicht1989`.
    * @key art41/z9 -/
def art41Z9 : Regel :=
  { novelle := "BGBl. Nr. 343/1989", ereignis := .entscheidungZweiterInstanz, fenster := .zwischen ⟨1989, 12, 31⟩ ⟨1994, 7, 1⟩,
    art := .anordnung, zusatz := .voraussetzung, wirkung := .besondererMassstab,
    bereiche :=
      [Bereich.stelle "AußStrG" "§ 14 Abs. 1",
      Bereich.pars "ZPO" ⟨502, ""⟩ ⟨502, ""⟩ (some 1)] }

/-! ## Besondere Funktionen -/

/-- **Art 41 Z 4 Satz 1 (BGBl. Nr. 343/1989):** Die §§ 13 bis 16 AußStrG (Art. II Z 1) gelten in Verfahren außer Streitsachen, die nicht im AußStrG geregelt sind, nur, wenn in diesen Gesetzen das AußStrG für anwendbar erklärt wird und diese Gesetze keine abweichenden oder ergänzenden Regeln für die Anrufung des Obersten Gerichtshofs enthalten (zwei notwendige Bedingungen): fehlt eine, `ausgeschlossen`; sind beide erfüllt, folgt daraus allein nichts (‚nicht geregelt‘); `offen`, wenn eine offen ist und keine fehlt.
    * @key art41/z4/satz1 -/
def aussStrG13bis16Gilt1989 (fuerAnwendbarErklaert abweichendeOderErgaenzendeRegeln : Wertung) : Ausgang :=
  notwendigeBedingung (Wertung.und fuerAnwendbarErklaert (Wertung.nicht abweichendeOderErgaenzendeRegeln))

/-- **Art 41 Z 4 Satz 2 (BGBl. Nr. 343/1989):** Gelten für solche Verfahren abweichende oder ergänzende Regeln für die Anrufung des Obersten Gerichtshofs, so sind, soweit durch das Bundesgesetz geänderte Gesetze hilfsweise heranzuziehen sind, diese in der bisherigen Fassung anzuwenden: `besteht` (bisherige Fassung), wenn beides zutrifft; sonst ‚nicht geregelt‘; `offen`, wenn offen.
    * @key art41/z4/satz2 -/
def bisherigeFassungHilfsweise1989 (abweichendeOderErgaenzendeRegeln geaenderteGesetzeHilfsweiseHeranzuziehen : Wertung) : Ausgang :=
  folgeWenn (Wertung.und abweichendeOderErgaenzendeRegeln geaenderteGesetzeHilfsweiseHeranzuziehen)

/-- Ob eine Rechtsprechung des Gerichts zweiter Instanz vom Tag `rechtsprechungAm` nicht mehr als drei Jahre vor der Entscheidung zweiter Instanz am Tag `entscheidungAm` zurückliegt: `ja`, wenn sie am oder nach dem Tag drei Jahre vor der Entscheidung und nicht nach der Entscheidung liegt; `nein` sonst. Zählweise: drei Jahre zurück ist derselbe Tag drei Kalenderjahre früher, fehlt er (29. Februar), der letzte Tag des Monats (wie `Datum.plusMonate`).
    * @key art41/z9 -/
def rechtsprechungNichtAelterAlsDreiJahre1989 (rechtsprechungAm entscheidungAm : KalenderTag) : Wertung :=
  let r := rechtsprechungAm.1
  let e := entscheidungAm.1
  let grenze : Datum := ⟨e.jahr - 3, e.monat, min e.tag (Datum.tageImMonat (e.jahr - 3) e.monat)⟩
  Wertung.ofBool (Datum.le grenze r && Datum.le r e)

/-- **Art 41 Z 9 (BGBl. Nr. 343/1989):** Bei der Beurteilung, ob die Entscheidung von der Lösung einer Rechtsfrage abhängt, der erhebliche Bedeutung zukommt, fällt nicht ins Gewicht, dass eine Rechtsprechung des Obersten Gerichtshofs fehlt, wohl aber, ob das Gericht zweiter Instanz von einer nicht mehr als drei Jahre zurückliegenden Rechtsprechung eines Gerichts zweiter Instanz abweicht, die veröffentlicht oder vom Gericht zweiter Instanz oder vom Rechtsmittelwerber angeführt worden ist: `besteht` (die Abweichung fällt ins Gewicht), wenn die Rechtsprechung nicht älter als drei Jahre und veröffentlicht oder angeführt ist; sonst ‚nicht geregelt‘ (eine ältere oder nicht veröffentlichte Rechtsprechung nennt der Text nicht). Das Fehlen von Rechtsprechung des Obersten Gerichtshofs ist hier keine Eingabe: Es fällt nach dem Text nicht ins Gewicht.
    * @key art41/z9 -/
def abweichungFaelltInsGewicht1989 (rechtsprechungAm entscheidungAm : KalenderTag) (veroeffentlichtOderAngefuehrt : Bool) : Ausgang :=
  folgeWenn (Wertung.und (rechtsprechungNichtAelterAlsDreiJahre1989 rechtsprechungAm entscheidungAm) (Wertung.ofBool veroeffentlichtOderAngefuehrt))

/-- Der für die Anwendung des Art 41 Z 14 maßgebende Tag: der Tag der Eröffnung, im Fall der Wiederaufnahme eines Konkurses (§ 158 Abs 2 KO) der Tag des Wiederaufnahmebeschlusses.
    * @key art41/z14 -/
def konkursTag1989 (eroeffnetAm : KalenderTag) (wiederaufnahmebeschlussAm : Option KalenderTag) : KalenderTag :=
  wiederaufnahmebeschlussAm.getD eroeffnetAm

/-- **Art 41 Z 14 (BGBl. Nr. 343/1989):** § 169 KO ist auf Konkurs- und Anschlusskonkursverfahren anzuwenden, die nach dem 31. Juli 1989 eröffnet worden sind; maßgebend ist im Fall der Wiederaufnahme der Tag des Wiederaufnahmebeschlusses: `besteht`, wenn der maßgebende Tag nach dem 31. 7. 1989 liegt; sonst ‚nicht geregelt‘.
    * @key art41/z14 -/
def paragraph169KoAnzuwenden1989 (eroeffnetAm : KalenderTag) (wiederaufnahmebeschlussAm : Option KalenderTag) : Ausgang :=
  art41Z14.geltung (.stelle "KO" "§ 169") .konkursEroeffnet (konkursTag1989 eroeffnetAm wiederaufnahmebeschlussAm) .nein

/-- **Art 41 Z 19 (BGBl. Nr. 343/1989), Beträge:** Der Hauptverband der österreichischen Sozialversicherungsträger hat dem Bundesminister für Justiz für das Jahr 1987 keinen Restbetrag (0), für das Jahr 1988 einen pauschalierten Restbetrag von 20 Millionen Schilling und für das Jahr 1989 die offene erste Jahresrate von 70 Millionen Schilling zu leisten; Beträge in Groschen (100 Groschen sind ein Schilling). Für andere Jahre sagt die Bestimmung nichts (`none`).
    * @key art41/z19 -/
def leistungHauptverband1989 (jahr : Nat) : Option Nat :=
  match jahr with
  | 1987 => some 0
  | 1988 => some 2000000000
  | 1989 => some 7000000000
  | _ => none

/-- **Art 41 Z 19 (BGBl. Nr. 343/1989), Fälligkeit:** Die Beträge sind am 1. August 1989 zur Zahlung fällig: `besteht` (fällig) am oder nach dem 1. 8. 1989 für die drei genannten Jahre; davor und für andere Jahre ‚nicht geregelt‘.
    * @key art41/z19 -/
def leistungFaellig1989 (jahr : Nat) (t : KalenderTag) : Ausgang :=
  match leistungHauptverband1989 jahr with
  | none => .nichtGeregelt
  | some _ => folgeWenn (Wertung.ofBool (Datum.le ⟨1989, 8, 1⟩ t.1))

/-! ## Beispiele und Sätze -/

/-- Grenzfälle zu Art 41 Z 1 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z1_grenzen :
    art41Z1.geltung (.par "BGBl. Nr. 343/1989" ⟨1, ""⟩ none) .stichtag (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z1.geltung (.par "BGBl. Nr. 343/1989" ⟨1, ""⟩ none) .stichtag (kt 1989 8 1) .nein = .besteht ∧
    art41Z1.folge (.par "BGBl. Nr. 343/1989" ⟨1, ""⟩ none) .stichtag (kt 1989 8 1) .nein = some .inKraft ∧
    art41Z1.folge (.par "BGBl. Nr. 343/1989" ⟨1, ""⟩ none) .stichtag (kt 1989 7 31) .nein = none ∧
    art41Z1.geltung (.par "BGBl. Nr. 343/1989" ⟨1, ""⟩ none) .stichtag (kt 1989 8 1) .nein = .besteht ∧
    art41Z1.geltung (.par "BGBl. Nr. 343/1989" ⟨1, ""⟩ none) .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    art41Z1.geltung (.par "BGBl. Nr. 343/1989" ⟨1, ""⟩ none) .stichtag (kt 1989 8 1) .ja = .nichtGeregelt ∧
    art41Z1.geltung (.par "BGBl. Nr. 343/1989" ⟨1, ""⟩ none) .stichtag (kt 1989 8 1) .offen = .offen ∧
    art41Z1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 2 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z2_grenzen :
    art41Z2.geltung (.par "ABGB" ⟨389, ""⟩ none) .sacheGefunden (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z2.geltung (.par "ABGB" ⟨389, ""⟩ none) .sacheGefunden (kt 1989 8 1) .nein = .besteht ∧
    art41Z2.folge (.par "ABGB" ⟨389, ""⟩ none) .sacheGefunden (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z2.folge (.par "ABGB" ⟨389, ""⟩ none) .sacheGefunden (kt 1989 7 31) .nein = none ∧
    art41Z2.geltung (.par "ABGB" ⟨389, ""⟩ none) .sacheGefunden (kt 1989 8 1) .nein = .besteht ∧
    art41Z2.geltung (.par "ABGB" ⟨390, ""⟩ none) .sacheGefunden (kt 1989 8 1) .nein = .besteht ∧
    art41Z2.geltung (.par "ABGB" ⟨391, ""⟩ none) .sacheGefunden (kt 1989 8 1) .nein = .besteht ∧
    art41Z2.geltung (.par "ABGB" ⟨389, ""⟩ none) .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    (art41Z2.bereiche.getD 0 (.ganz "")).erfasst (.par "ABGB" ⟨389, ""⟩ none) = true ∧
    (art41Z2.bereiche.getD 0 (.ganz "")).erfasst (.par "ABGB" ⟨389, ""⟩ none) = true ∧
    (art41Z2.bereiche.getD 0 (.ganz "")).erfasst (.par "ABGB" ⟨388, ""⟩ none) = false ∧
    (art41Z2.bereiche.getD 0 (.ganz "")).erfasst (.par "ABGB" ⟨390, ""⟩ none) = false ∧
    (art41Z2.bereiche.getD 1 (.ganz "")).erfasst (.par "ABGB" ⟨390, ""⟩ none) = true ∧
    (art41Z2.bereiche.getD 1 (.ganz "")).erfasst (.par "ABGB" ⟨390, ""⟩ none) = true ∧
    (art41Z2.bereiche.getD 1 (.ganz "")).erfasst (.par "ABGB" ⟨389, ""⟩ none) = false ∧
    (art41Z2.bereiche.getD 1 (.ganz "")).erfasst (.par "ABGB" ⟨391, ""⟩ none) = false ∧
    (art41Z2.bereiche.getD 2 (.ganz "")).erfasst (.par "ABGB" ⟨391, ""⟩ none) = true ∧
    (art41Z2.bereiche.getD 2 (.ganz "")).erfasst (.par "ABGB" ⟨391, ""⟩ none) = true ∧
    (art41Z2.bereiche.getD 2 (.ganz "")).erfasst (.par "ABGB" ⟨390, ""⟩ none) = false ∧
    (art41Z2.bereiche.getD 2 (.ganz "")).erfasst (.par "ABGB" ⟨392, ""⟩ none) = false ∧
    art41Z2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .sacheGefunden (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 3 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z3_grenzen :
    art41Z3.geltung (.par "ABGB" ⟨970, "a"⟩ none) .schadensereignis (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z3.geltung (.par "ABGB" ⟨970, "a"⟩ none) .schadensereignis (kt 1989 8 1) .nein = .besteht ∧
    art41Z3.folge (.par "ABGB" ⟨970, "a"⟩ none) .schadensereignis (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z3.folge (.par "ABGB" ⟨970, "a"⟩ none) .schadensereignis (kt 1989 7 31) .nein = none ∧
    art41Z3.geltung (.par "ABGB" ⟨970, "a"⟩ none) .schadensereignis (kt 1989 8 1) .nein = .besteht ∧
    art41Z3.geltung (.par "ReichshaftpflichtG" ⟨1, ""⟩ none) .schadensereignis (kt 1989 8 1) .nein = .besteht ∧
    art41Z3.geltung (.par "Gastwirtehaftung" ⟨1, ""⟩ none) .schadensereignis (kt 1989 8 1) .nein = .besteht ∧
    art41Z3.geltung (.par "LuftverkehrsG" ⟨1, ""⟩ none) .schadensereignis (kt 1989 8 1) .nein = .besteht ∧
    art41Z3.geltung (.par "EKHG" ⟨1, ""⟩ none) .schadensereignis (kt 1989 8 1) .nein = .besteht ∧
    art41Z3.geltung (.par "RohrleitungsG" ⟨1, ""⟩ none) .schadensereignis (kt 1989 8 1) .nein = .besteht ∧
    art41Z3.geltung (.par "ABGB" ⟨970, "a"⟩ none) .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    (art41Z3.bereiche.getD 0 (.ganz "")).erfasst (.par "ABGB" ⟨970, "a"⟩ none) = true ∧
    (art41Z3.bereiche.getD 0 (.ganz "")).erfasst (.par "ABGB" ⟨970, "a"⟩ none) = true ∧
    (art41Z3.bereiche.getD 0 (.ganz "")).erfasst (.par "ABGB" ⟨970, ""⟩ none) = false ∧
    (art41Z3.bereiche.getD 0 (.ganz "")).erfasst (.par "ABGB" ⟨971, ""⟩ none) = false ∧
    art41Z3.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .schadensereignis (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 5 (BGBl. Nr. 343/1989) (Teil 1 von 4): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z5_grenzen :
    art41Z5.geltung (.stelle "AußStrG" "§§ 13 bis 16") .entscheidungZweiterInstanz (kt 1989 12 31) .nein = .nichtGeregelt ∧
    art41Z5.geltung (.stelle "AußStrG" "§§ 13 bis 16") .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.folge (.stelle "AußStrG" "§§ 13 bis 16") .entscheidungZweiterInstanz (kt 1990 1 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z5.folge (.stelle "AußStrG" "§§ 13 bis 16") .entscheidungZweiterInstanz (kt 1989 12 31) .nein = none ∧
    art41Z5.geltung (.stelle "AußStrG" "§§ 13 bis 16") .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (.stelle "AußStrG" "§§ 227 und 232") .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (zpo 488) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (zpo 500) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (zpoZ 500 "a") .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (zpo 501) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (zpo 502) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (zpo 505) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (zpoZ 508 "a") .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (zpo 510) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (zpo 519) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (zpoZ 521 "a") .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (zpo 523) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (zpo 526) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (zpo 528) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (.stelle "EO" "§ 83") .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (.stelle "EO" "§ 239") .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (.stelle "GBG" "§§ 125 bis 129") .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (.stelle "GGG" "§ 25") .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht ∧
    art41Z5.geltung (.stelle "ASGG" "§§ 45 bis 47") .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .besteht := by decide

/-- Grenzfälle zu Art 41 Z 5 (BGBl. Nr. 343/1989) (Teil 2 von 4): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z5_grenzen2 :
    art41Z5.geltung (zpo 504) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .nichtGeregelt ∧
    art41Z5.geltung (zpo 509) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .nichtGeregelt ∧
    art41Z5.geltung (zpo 525) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .nichtGeregelt ∧
    art41Z5.geltung (zpo 529) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .nichtGeregelt ∧
    art41Z5.geltung (.stelle "AußStrG" "§§ 13 bis 16") .klageEingelangt (kt 1990 1 1) .nein = .nichtGeregelt ∧
    (art41Z5.bereiche.getD 2 (.ganz "")).erfasst (zpo 488) = true ∧
    (art41Z5.bereiche.getD 2 (.ganz "")).erfasst (zpo 488) = true ∧
    (art41Z5.bereiche.getD 2 (.ganz "")).erfasst (zpo 487) = false ∧
    (art41Z5.bereiche.getD 2 (.ganz "")).erfasst (zpo 489) = false ∧
    (art41Z5.bereiche.getD 3 (.ganz "")).erfasst (zpo 500) = true ∧
    (art41Z5.bereiche.getD 3 (.ganz "")).erfasst (zpo 500) = true ∧
    (art41Z5.bereiche.getD 3 (.ganz "")).erfasst (zpo 499) = false ∧
    (art41Z5.bereiche.getD 3 (.ganz "")).erfasst (zpo 501) = false ∧
    (art41Z5.bereiche.getD 4 (.ganz "")).erfasst (zpoZ 500 "a") = true ∧
    (art41Z5.bereiche.getD 4 (.ganz "")).erfasst (zpoZ 500 "a") = true ∧
    (art41Z5.bereiche.getD 4 (.ganz "")).erfasst (zpo 500) = false ∧
    (art41Z5.bereiche.getD 4 (.ganz "")).erfasst (zpo 501) = false ∧
    (art41Z5.bereiche.getD 5 (.ganz "")).erfasst (zpo 501) = true ∧
    (art41Z5.bereiche.getD 5 (.ganz "")).erfasst (zpo 501) = true ∧
    (art41Z5.bereiche.getD 5 (.ganz "")).erfasst (zpo 500) = false ∧
    (art41Z5.bereiche.getD 5 (.ganz "")).erfasst (zpo 502) = false ∧
    (art41Z5.bereiche.getD 6 (.ganz "")).erfasst (zpo 502) = true ∧
    (art41Z5.bereiche.getD 6 (.ganz "")).erfasst (zpo 502) = true ∧
    (art41Z5.bereiche.getD 6 (.ganz "")).erfasst (zpo 501) = false := by decide

/-- Grenzfälle zu Art 41 Z 5 (BGBl. Nr. 343/1989) (Teil 3 von 4): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z5_grenzen3 :
    (art41Z5.bereiche.getD 6 (.ganz "")).erfasst (zpo 503) = false ∧
    (art41Z5.bereiche.getD 7 (.ganz "")).erfasst (zpo 505) = true ∧
    (art41Z5.bereiche.getD 7 (.ganz "")).erfasst (zpoZ 508 "a") = true ∧
    (art41Z5.bereiche.getD 7 (.ganz "")).erfasst (zpo 504) = false ∧
    (art41Z5.bereiche.getD 7 (.ganz "")).erfasst (zpo 509) = false ∧
    (art41Z5.bereiche.getD 8 (.ganz "")).erfasst (zpo 510) = true ∧
    (art41Z5.bereiche.getD 8 (.ganz "")).erfasst (zpo 510) = true ∧
    (art41Z5.bereiche.getD 8 (.ganz "")).erfasst (zpo 509) = false ∧
    (art41Z5.bereiche.getD 8 (.ganz "")).erfasst (zpo 511) = false ∧
    (art41Z5.bereiche.getD 9 (.ganz "")).erfasst (zpo 519) = true ∧
    (art41Z5.bereiche.getD 9 (.ganz "")).erfasst (zpo 519) = true ∧
    (art41Z5.bereiche.getD 9 (.ganz "")).erfasst (zpo 518) = false ∧
    (art41Z5.bereiche.getD 9 (.ganz "")).erfasst (zpo 520) = false ∧
    (art41Z5.bereiche.getD 10 (.ganz "")).erfasst (zpoZ 521 "a") = true ∧
    (art41Z5.bereiche.getD 10 (.ganz "")).erfasst (zpoZ 521 "a") = true ∧
    (art41Z5.bereiche.getD 10 (.ganz "")).erfasst (zpo 521) = false ∧
    (art41Z5.bereiche.getD 10 (.ganz "")).erfasst (zpo 522) = false ∧
    (art41Z5.bereiche.getD 11 (.ganz "")).erfasst (zpo 523) = true ∧
    (art41Z5.bereiche.getD 11 (.ganz "")).erfasst (zpo 523) = true ∧
    (art41Z5.bereiche.getD 11 (.ganz "")).erfasst (zpo 522) = false ∧
    (art41Z5.bereiche.getD 11 (.ganz "")).erfasst (zpo 524) = false ∧
    (art41Z5.bereiche.getD 12 (.ganz "")).erfasst (zpo 526) = true ∧
    (art41Z5.bereiche.getD 12 (.ganz "")).erfasst (zpo 528) = true ∧
    (art41Z5.bereiche.getD 12 (.ganz "")).erfasst (zpo 525) = false := by decide

/-- Grenzfälle zu Art 41 Z 5 (BGBl. Nr. 343/1989) (Teil 4 von 4): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z5_grenzen4 :
    (art41Z5.bereiche.getD 12 (.ganz "")).erfasst (zpo 529) = false ∧
    art41Z5.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 6 (BGBl. Nr. 343/1989) (Teil 1 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z6_grenzen :
    art41Z6.geltung (.par "WinkelschreibereiV" ⟨1, ""⟩ none) .verhaltenGesetzt (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z6.geltung (.par "WinkelschreibereiV" ⟨1, ""⟩ none) .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.folge (.par "WinkelschreibereiV" ⟨1, ""⟩ none) .verhaltenGesetzt (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z6.folge (.par "WinkelschreibereiV" ⟨1, ""⟩ none) .verhaltenGesetzt (kt 1989 7 31) .nein = none ∧
    art41Z6.geltung (.par "WinkelschreibereiV" ⟨1, ""⟩ none) .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (.stelle "GenG" "§§ 29 und 87") .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (.par "GenossenschaftsregisterV" ⟨1, ""⟩ none) .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (.stelle "EisenbahnbuchanlegungsG" "§ 53") .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (zpo 199) .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (zpo 200) .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (zpo 220) .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (.stelle "EO" "§ 359") .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (.stelle "Tiroler GrundbuchsanlegungsG" "Art. X, soweit er sich auf den § 11 bezieht") .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (.stelle "Vorarlberger GrundbuchsanlegungsG" "Art. IV, soweit er sich auf den § 11 bezieht") .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (.stelle "RevisionsG" "§ 11") .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (.stelle "LiegenschaftsteilungsG" "§ 28") .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (.stelle "4. EV zHGB" "Art. 6 Nr. 4") .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (.stelle "UmwandlungsG" "§ 5") .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (.stelle "ScheckG" "Art. 67") .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (.stelle "MRG" "§ 20") .verhaltenGesetzt (kt 1989 8 1) .nein = .besteht ∧
    art41Z6.geltung (.par "WinkelschreibereiV" ⟨1, ""⟩ none) .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    (art41Z6.bereiche.getD 4 (.ganz "")).erfasst (zpo 199) = true ∧
    (art41Z6.bereiche.getD 4 (.ganz "")).erfasst (zpo 199) = true ∧
    (art41Z6.bereiche.getD 4 (.ganz "")).erfasst (zpo 198) = false := by decide

/-- Grenzfälle zu Art 41 Z 6 (BGBl. Nr. 343/1989) (Teil 2 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z6_grenzen2 :
    (art41Z6.bereiche.getD 4 (.ganz "")).erfasst (zpo 200) = false ∧
    (art41Z6.bereiche.getD 5 (.ganz "")).erfasst (zpo 200) = true ∧
    (art41Z6.bereiche.getD 5 (.ganz "")).erfasst (zpo 200) = true ∧
    (art41Z6.bereiche.getD 5 (.ganz "")).erfasst (zpo 199) = false ∧
    (art41Z6.bereiche.getD 5 (.ganz "")).erfasst (zpo 201) = false ∧
    (art41Z6.bereiche.getD 6 (.ganz "")).erfasst (zpo 220) = true ∧
    (art41Z6.bereiche.getD 6 (.ganz "")).erfasst (zpo 220) = true ∧
    (art41Z6.bereiche.getD 6 (.ganz "")).erfasst (zpo 219) = false ∧
    (art41Z6.bereiche.getD 6 (.ganz "")).erfasst (zpo 221) = false ∧
    art41Z6.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .verhaltenGesetzt (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 7 Satz 1, lit a (BGBl. Nr. 343/1989) (Teil 1 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z7LitA_grenzen :
    art41Z7LitA.geltung (.stelle "NotO" "§ 5") .klageAngebracht (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z7LitA.geltung (.stelle "NotO" "§ 5") .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.folge (.stelle "NotO" "§ 5") .klageAngebracht (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z7LitA.folge (.stelle "NotO" "§ 5") .klageAngebracht (kt 1989 7 31) .nein = none ∧
    art41Z7LitA.geltung (.stelle "NotO" "§ 5") .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.geltung (.stelle "JN" "§ 49") .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.geltung (.stelle "JN" "§ 55") .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.geltung (.stelle "JN" "§ 104") .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.geltung (zpo 27) .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.geltung (zpo 29) .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.geltung (zpo 451) .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.geltung (zpo 465) .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.geltung (zpo 520) .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.geltung (.stelle "EO" "§ 74") .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.geltung (.stelle "AHG" "§ 9") .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.geltung (.stelle "StEG" "§ 8") .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.geltung (.stelle "GGG" "§ 31") .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.geltung (.stelle "GGG" "Anmerkungen zu den TP 1, 2, 3 und 4") .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitA.geltung (.stelle "NotO" "§ 5") .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    (art41Z7LitA.bereiche.getD 4 (.ganz "")).erfasst (zpo 27) = true ∧
    (art41Z7LitA.bereiche.getD 4 (.ganz "")).erfasst (zpo 27) = true ∧
    (art41Z7LitA.bereiche.getD 4 (.ganz "")).erfasst (zpo 26) = false ∧
    (art41Z7LitA.bereiche.getD 4 (.ganz "")).erfasst (zpo 28) = false ∧
    (art41Z7LitA.bereiche.getD 5 (.ganz "")).erfasst (zpo 29) = true := by decide

/-- Grenzfälle zu Art 41 Z 7 Satz 1, lit a (BGBl. Nr. 343/1989) (Teil 2 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z7LitA_grenzen2 :
    (art41Z7LitA.bereiche.getD 5 (.ganz "")).erfasst (zpo 29) = true ∧
    (art41Z7LitA.bereiche.getD 5 (.ganz "")).erfasst (zpo 28) = false ∧
    (art41Z7LitA.bereiche.getD 5 (.ganz "")).erfasst (zpo 30) = false ∧
    (art41Z7LitA.bereiche.getD 6 (.ganz "")).erfasst (zpo 451) = true ∧
    (art41Z7LitA.bereiche.getD 6 (.ganz "")).erfasst (zpo 451) = true ∧
    (art41Z7LitA.bereiche.getD 6 (.ganz "")).erfasst (zpo 450) = false ∧
    (art41Z7LitA.bereiche.getD 6 (.ganz "")).erfasst (zpo 452) = false ∧
    (art41Z7LitA.bereiche.getD 7 (.ganz "")).erfasst (zpo 465) = true ∧
    (art41Z7LitA.bereiche.getD 7 (.ganz "")).erfasst (zpo 465) = true ∧
    (art41Z7LitA.bereiche.getD 7 (.ganz "")).erfasst (zpo 464) = false ∧
    (art41Z7LitA.bereiche.getD 7 (.ganz "")).erfasst (zpo 466) = false ∧
    (art41Z7LitA.bereiche.getD 8 (.ganz "")).erfasst (zpo 520) = true ∧
    (art41Z7LitA.bereiche.getD 8 (.ganz "")).erfasst (zpo 520) = true ∧
    (art41Z7LitA.bereiche.getD 8 (.ganz "")).erfasst (zpo 519) = false ∧
    (art41Z7LitA.bereiche.getD 8 (.ganz "")).erfasst (zpo 521) = false ∧
    art41Z7LitA.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageAngebracht (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 7 Satz 1, lit b (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z7LitB_grenzen :
    art41Z7LitB.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z7LitB.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitB.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1991 6 30) .nein = .besteht ∧
    art41Z7LitB.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1991 7 1) .nein = .nichtGeregelt ∧
    art41Z7LitB.folge (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z7LitB.folge (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1989 7 31) .nein = none ∧
    art41Z7LitB.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitB.geltung (zpo 448) .klageAngebracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z7LitB.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    (art41Z7LitB.bereiche.getD 1 (.ganz "")).erfasst (zpo 448) = true ∧
    (art41Z7LitB.bereiche.getD 1 (.ganz "")).erfasst (zpo 448) = true ∧
    (art41Z7LitB.bereiche.getD 1 (.ganz "")).erfasst (zpo 447) = false ∧
    (art41Z7LitB.bereiche.getD 1 (.ganz "")).erfasst (zpo 449) = false ∧
    art41Z7LitB.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageAngebracht (kt 1991 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 7 Satz 1, lit c (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z7LitC_grenzen :
    art41Z7LitC.geltung (.stelle "RATG" "§ 23") .klageAngebracht (kt 1991 6 30) .nein = .nichtGeregelt ∧
    art41Z7LitC.geltung (.stelle "RATG" "§ 23") .klageAngebracht (kt 1991 7 1) .nein = .besteht ∧
    art41Z7LitC.folge (.stelle "RATG" "§ 23") .klageAngebracht (kt 1991 7 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z7LitC.folge (.stelle "RATG" "§ 23") .klageAngebracht (kt 1991 6 30) .nein = none ∧
    art41Z7LitC.geltung (.stelle "RATG" "§ 23") .klageAngebracht (kt 1991 7 1) .nein = .besteht ∧
    art41Z7LitC.geltung (.stelle "GGG" "Anm. 2a zur TP 1") .klageAngebracht (kt 1991 7 1) .nein = .besteht ∧
    art41Z7LitC.geltung (.stelle "RATG" "§ 23") .klageEingelangt (kt 1991 7 1) .nein = .nichtGeregelt ∧
    art41Z7LitC.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageAngebracht (kt 1991 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 7 Satz 1, lit d (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z7LitD_grenzen :
    art41Z7LitD.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1991 6 30) .nein = .nichtGeregelt ∧
    art41Z7LitD.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1991 7 1) .nein = .besteht ∧
    art41Z7LitD.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1993 6 30) .nein = .besteht ∧
    art41Z7LitD.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1993 7 1) .nein = .nichtGeregelt ∧
    art41Z7LitD.folge (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1991 7 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z7LitD.folge (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1991 6 30) .nein = none ∧
    art41Z7LitD.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1991 7 1) .nein = .besteht ∧
    art41Z7LitD.geltung (zpo 448) .klageAngebracht (kt 1991 7 1) .nein = .besteht ∧
    art41Z7LitD.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageEingelangt (kt 1991 7 1) .nein = .nichtGeregelt ∧
    (art41Z7LitD.bereiche.getD 1 (.ganz "")).erfasst (zpo 448) = true ∧
    (art41Z7LitD.bereiche.getD 1 (.ganz "")).erfasst (zpo 448) = true ∧
    (art41Z7LitD.bereiche.getD 1 (.ganz "")).erfasst (zpo 447) = false ∧
    (art41Z7LitD.bereiche.getD 1 (.ganz "")).erfasst (zpo 449) = false ∧
    art41Z7LitD.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageAngebracht (kt 1993 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 7 Satz 1, lit e (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z7LitE_grenzen :
    art41Z7LitE.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1993 6 30) .nein = .nichtGeregelt ∧
    art41Z7LitE.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1993 7 1) .nein = .besteht ∧
    art41Z7LitE.folge (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1993 7 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z7LitE.folge (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1993 6 30) .nein = none ∧
    art41Z7LitE.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageAngebracht (kt 1993 7 1) .nein = .besteht ∧
    art41Z7LitE.geltung (zpo 448) .klageAngebracht (kt 1993 7 1) .nein = .besteht ∧
    art41Z7LitE.geltung (.stelle "JN" "§§ 49, 51 und 52") .klageEingelangt (kt 1993 7 1) .nein = .nichtGeregelt ∧
    (art41Z7LitE.bereiche.getD 1 (.ganz "")).erfasst (zpo 448) = true ∧
    (art41Z7LitE.bereiche.getD 1 (.ganz "")).erfasst (zpo 448) = true ∧
    (art41Z7LitE.bereiche.getD 1 (.ganz "")).erfasst (zpo 447) = false ∧
    (art41Z7LitE.bereiche.getD 1 (.ganz "")).erfasst (zpo 449) = false ∧
    art41Z7LitE.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageAngebracht (kt 1993 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 8 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z8Beschluss_grenzen :
    art41Z8Beschluss.geltung (zpo 332) .beschlussGefasst (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z8Beschluss.geltung (zpo 332) .beschlussGefasst (kt 1989 8 1) .nein = .besteht ∧
    art41Z8Beschluss.folge (zpo 332) .beschlussGefasst (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z8Beschluss.folge (zpo 332) .beschlussGefasst (kt 1989 7 31) .nein = none ∧
    art41Z8Beschluss.geltung (zpo 332) .beschlussGefasst (kt 1989 8 1) .nein = .besteht ∧
    art41Z8Beschluss.geltung (.stelle "KO" "§ 116") .beschlussGefasst (kt 1989 8 1) .nein = .besteht ∧
    art41Z8Beschluss.geltung (.stelle "AHG" "§ 8 Abs. 1 zweiter Satz") .beschlussGefasst (kt 1989 8 1) .nein = .besteht ∧
    art41Z8Beschluss.geltung (.stelle "GEG 1962" "§ 2") .beschlussGefasst (kt 1989 8 1) .nein = .besteht ∧
    art41Z8Beschluss.geltung (zpo 332) .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    (art41Z8Beschluss.bereiche.getD 0 (.ganz "")).erfasst (zpo 332) = true ∧
    (art41Z8Beschluss.bereiche.getD 0 (.ganz "")).erfasst (zpo 332) = true ∧
    (art41Z8Beschluss.bereiche.getD 0 (.ganz "")).erfasst (zpo 331) = false ∧
    (art41Z8Beschluss.bereiche.getD 0 (.ganz "")).erfasst (zpo 333) = false ∧
    art41Z8Beschluss.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .beschlussGefasst (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 8 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z8Kosten_grenzen :
    art41Z8Kosten.geltung (zpoZ 54 "a") .kostenentscheidung (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z8Kosten.geltung (zpoZ 54 "a") .kostenentscheidung (kt 1989 8 1) .nein = .besteht ∧
    art41Z8Kosten.folge (zpoZ 54 "a") .kostenentscheidung (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z8Kosten.folge (zpoZ 54 "a") .kostenentscheidung (kt 1989 7 31) .nein = none ∧
    art41Z8Kosten.geltung (zpoZ 54 "a") .kostenentscheidung (kt 1989 8 1) .nein = .besteht ∧
    art41Z8Kosten.geltung (zpoZ 54 "a") .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    (art41Z8Kosten.bereiche.getD 0 (.ganz "")).erfasst (zpoZ 54 "a") = true ∧
    (art41Z8Kosten.bereiche.getD 0 (.ganz "")).erfasst (zpoZ 54 "a") = true ∧
    (art41Z8Kosten.bereiche.getD 0 (.ganz "")).erfasst (zpo 54) = false ∧
    (art41Z8Kosten.bereiche.getD 0 (.ganz "")).erfasst (zpo 55) = false ∧
    art41Z8Kosten.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .kostenentscheidung (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 10 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z10_grenzen :
    art41Z10.geltung (zpo 415) .schlussMuendlicheVerhandlung (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z10.geltung (zpo 415) .schlussMuendlicheVerhandlung (kt 1989 8 1) .nein = .besteht ∧
    art41Z10.folge (zpo 415) .schlussMuendlicheVerhandlung (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z10.folge (zpo 415) .schlussMuendlicheVerhandlung (kt 1989 7 31) .nein = none ∧
    art41Z10.geltung (zpo 415) .schlussMuendlicheVerhandlung (kt 1989 8 1) .nein = .besteht ∧
    art41Z10.geltung (zpo 417) .schlussMuendlicheVerhandlung (kt 1989 8 1) .nein = .besteht ∧
    art41Z10.geltung (.stelle "AHG" "§§ 1, 6, 8 Abs. 1 erster Satz und Abs. 2, 10") .schlussMuendlicheVerhandlung (kt 1989 8 1) .nein = .besteht ∧
    art41Z10.geltung (.stelle "Polizeibefugnis-EntschädigungsG" "§ 7") .schlussMuendlicheVerhandlung (kt 1989 8 1) .nein = .besteht ∧
    art41Z10.geltung (zpo 415) .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    (art41Z10.bereiche.getD 0 (.ganz "")).erfasst (zpo 415) = true ∧
    (art41Z10.bereiche.getD 0 (.ganz "")).erfasst (zpo 415) = true ∧
    (art41Z10.bereiche.getD 0 (.ganz "")).erfasst (zpo 414) = false ∧
    (art41Z10.bereiche.getD 0 (.ganz "")).erfasst (zpo 416) = false ∧
    (art41Z10.bereiche.getD 1 (.ganz "")).erfasst (zpo 417) = true ∧
    (art41Z10.bereiche.getD 1 (.ganz "")).erfasst (zpo 417) = true ∧
    (art41Z10.bereiche.getD 1 (.ganz "")).erfasst (zpo 416) = false ∧
    (art41Z10.bereiche.getD 1 (.ganz "")).erfasst (zpo 418) = false ∧
    art41Z10.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .schlussMuendlicheVerhandlung (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 11 (BGBl. Nr. 343/1989) (Teil 1 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z11_grenzen :
    art41Z11.geltung (zpo 414) .entscheidungVerkuendet (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z11.geltung (zpo 414) .entscheidungVerkuendet (kt 1989 8 1) .nein = .besteht ∧
    art41Z11.folge (zpo 414) .entscheidungVerkuendet (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z11.folge (zpo 414) .entscheidungVerkuendet (kt 1989 7 31) .nein = none ∧
    art41Z11.geltung (zpo 414) .entscheidungVerkuendet (kt 1989 8 1) .nein = .besteht ∧
    art41Z11.geltung (zpoZ 417 "a") .entscheidungVerkuendet (kt 1989 8 1) .nein = .besteht ∧
    art41Z11.geltung (zpo 459) .entscheidungVerkuendet (kt 1989 8 1) .nein = .besteht ∧
    art41Z11.geltung (zpo 461) .entscheidungVerkuendet (kt 1989 8 1) .nein = .besteht ∧
    art41Z11.geltung (zpo 468) .entscheidungVerkuendet (kt 1989 8 1) .nein = .besteht ∧
    art41Z11.geltung (zpo 518) .entscheidungVerkuendet (kt 1989 8 1) .nein = .besteht ∧
    art41Z11.geltung (.stelle "RATG" "TP 1") .entscheidungVerkuendet (kt 1989 8 1) .nein = .besteht ∧
    art41Z11.geltung (zpo 414) .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    (art41Z11.bereiche.getD 0 (.ganz "")).erfasst (zpo 414) = true ∧
    (art41Z11.bereiche.getD 0 (.ganz "")).erfasst (zpo 414) = true ∧
    (art41Z11.bereiche.getD 0 (.ganz "")).erfasst (zpo 413) = false ∧
    (art41Z11.bereiche.getD 0 (.ganz "")).erfasst (zpo 415) = false ∧
    (art41Z11.bereiche.getD 1 (.ganz "")).erfasst (zpoZ 417 "a") = true ∧
    (art41Z11.bereiche.getD 1 (.ganz "")).erfasst (zpoZ 417 "a") = true ∧
    (art41Z11.bereiche.getD 1 (.ganz "")).erfasst (zpo 417) = false ∧
    (art41Z11.bereiche.getD 1 (.ganz "")).erfasst (zpo 418) = false ∧
    (art41Z11.bereiche.getD 2 (.ganz "")).erfasst (zpo 459) = true ∧
    (art41Z11.bereiche.getD 2 (.ganz "")).erfasst (zpo 459) = true ∧
    (art41Z11.bereiche.getD 2 (.ganz "")).erfasst (zpo 458) = false ∧
    (art41Z11.bereiche.getD 2 (.ganz "")).erfasst (zpo 460) = false := by decide

/-- Grenzfälle zu Art 41 Z 11 (BGBl. Nr. 343/1989) (Teil 2 von 2): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z11_grenzen2 :
    (art41Z11.bereiche.getD 3 (.ganz "")).erfasst (zpo 461) = true ∧
    (art41Z11.bereiche.getD 3 (.ganz "")).erfasst (zpo 461) = true ∧
    (art41Z11.bereiche.getD 3 (.ganz "")).erfasst (zpo 460) = false ∧
    (art41Z11.bereiche.getD 3 (.ganz "")).erfasst (zpo 462) = false ∧
    (art41Z11.bereiche.getD 4 (.ganz "")).erfasst (zpo 468) = true ∧
    (art41Z11.bereiche.getD 4 (.ganz "")).erfasst (zpo 468) = true ∧
    (art41Z11.bereiche.getD 4 (.ganz "")).erfasst (zpo 467) = false ∧
    (art41Z11.bereiche.getD 4 (.ganz "")).erfasst (zpo 469) = false ∧
    (art41Z11.bereiche.getD 5 (.ganz "")).erfasst (zpo 518) = true ∧
    (art41Z11.bereiche.getD 5 (.ganz "")).erfasst (zpo 518) = true ∧
    (art41Z11.bereiche.getD 5 (.ganz "")).erfasst (zpo 517) = false ∧
    (art41Z11.bereiche.getD 5 (.ganz "")).erfasst (zpo 519) = false ∧
    art41Z11.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungVerkuendet (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 12 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z12_grenzen :
    art41Z12.geltung (zpo 503) .entscheidungObersterGerichtshof (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z12.geltung (zpo 503) .entscheidungObersterGerichtshof (kt 1989 8 1) .nein = .besteht ∧
    art41Z12.folge (zpo 503) .entscheidungObersterGerichtshof (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z12.folge (zpo 503) .entscheidungObersterGerichtshof (kt 1989 7 31) .nein = none ∧
    art41Z12.geltung (zpo 503) .entscheidungObersterGerichtshof (kt 1989 8 1) .nein = .besteht ∧
    art41Z12.geltung (zpo 510) .entscheidungObersterGerichtshof (kt 1989 8 1) .nein = .besteht ∧
    art41Z12.geltung (zpoZ 528 "a") .entscheidungObersterGerichtshof (kt 1989 8 1) .nein = .besteht ∧
    art41Z12.geltung (zpo 503) .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    (art41Z12.bereiche.getD 0 (.ganz "")).erfasst (zpo 503) = true ∧
    (art41Z12.bereiche.getD 0 (.ganz "")).erfasst (zpo 503) = true ∧
    (art41Z12.bereiche.getD 0 (.ganz "")).erfasst (zpo 502) = false ∧
    (art41Z12.bereiche.getD 0 (.ganz "")).erfasst (zpo 504) = false ∧
    (art41Z12.bereiche.getD 1 (.ganz "")).erfasst (zpo 510) = true ∧
    (art41Z12.bereiche.getD 1 (.ganz "")).erfasst (zpo 510) = true ∧
    (art41Z12.bereiche.getD 1 (.ganz "")).erfasst (zpo 509) = false ∧
    (art41Z12.bereiche.getD 1 (.ganz "")).erfasst (zpo 511) = false ∧
    (art41Z12.bereiche.getD 2 (.ganz "")).erfasst (zpoZ 528 "a") = true ∧
    (art41Z12.bereiche.getD 2 (.ganz "")).erfasst (zpoZ 528 "a") = true ∧
    (art41Z12.bereiche.getD 2 (.ganz "")).erfasst (zpo 528) = false ∧
    (art41Z12.bereiche.getD 2 (.ganz "")).erfasst (zpo 529) = false ∧
    art41Z12.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungObersterGerichtshof (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 13 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z13_grenzen :
    art41Z13.geltung (.stelle "EO" "§ 251") .sachePfaendet (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z13.geltung (.stelle "EO" "§ 251") .sachePfaendet (kt 1989 8 1) .nein = .besteht ∧
    art41Z13.folge (.stelle "EO" "§ 251") .sachePfaendet (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z13.folge (.stelle "EO" "§ 251") .sachePfaendet (kt 1989 7 31) .nein = none ∧
    art41Z13.geltung (.stelle "EO" "§ 251") .sachePfaendet (kt 1989 8 1) .nein = .besteht ∧
    art41Z13.geltung (.stelle "EO" "§ 251") .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    art41Z13.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .sachePfaendet (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 14 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z14_grenzen :
    art41Z14.geltung (.stelle "KO" "§ 169") .konkursEroeffnet (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z14.geltung (.stelle "KO" "§ 169") .konkursEroeffnet (kt 1989 8 1) .nein = .besteht ∧
    art41Z14.folge (.stelle "KO" "§ 169") .konkursEroeffnet (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z14.folge (.stelle "KO" "§ 169") .konkursEroeffnet (kt 1989 7 31) .nein = none ∧
    art41Z14.geltung (.stelle "KO" "§ 169") .konkursEroeffnet (kt 1989 8 1) .nein = .besteht ∧
    art41Z14.geltung (.stelle "KO" "§ 169") .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    art41Z14.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .konkursEroeffnet (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 15 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z15LitA_grenzen :
    art41Z15LitA.geltung (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z15LitA.geltung (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z15LitA.geltung (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1991 6 30) .nein = .besteht ∧
    art41Z15LitA.geltung (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1991 7 1) .nein = .nichtGeregelt ∧
    art41Z15LitA.folge (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z15LitA.folge (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1989 7 31) .nein = none ∧
    art41Z15LitA.geltung (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1989 8 1) .nein = .besteht ∧
    art41Z15LitA.geltung (.stelle "RATG" "§ 23") .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    art41Z15LitA.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .vertretungsleistungErbracht (kt 1991 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 15 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z15LitB_grenzen :
    art41Z15LitB.geltung (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1991 6 30) .nein = .nichtGeregelt ∧
    art41Z15LitB.geltung (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1991 7 1) .nein = .besteht ∧
    art41Z15LitB.geltung (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1993 6 30) .nein = .besteht ∧
    art41Z15LitB.geltung (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1993 7 1) .nein = .nichtGeregelt ∧
    art41Z15LitB.folge (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1991 7 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z15LitB.folge (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1991 6 30) .nein = none ∧
    art41Z15LitB.geltung (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1991 7 1) .nein = .besteht ∧
    art41Z15LitB.geltung (.stelle "RATG" "§ 23") .klageEingelangt (kt 1991 7 1) .nein = .nichtGeregelt ∧
    art41Z15LitB.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .vertretungsleistungErbracht (kt 1993 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 15 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z15LitC_grenzen :
    art41Z15LitC.geltung (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1993 6 30) .nein = .nichtGeregelt ∧
    art41Z15LitC.geltung (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1993 7 1) .nein = .besteht ∧
    art41Z15LitC.folge (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1993 7 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z15LitC.folge (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1993 6 30) .nein = none ∧
    art41Z15LitC.geltung (.stelle "RATG" "§ 23") .vertretungsleistungErbracht (kt 1993 7 1) .nein = .besteht ∧
    art41Z15LitC.geltung (.stelle "RATG" "§ 23") .klageEingelangt (kt 1993 7 1) .nein = .nichtGeregelt ∧
    art41Z15LitC.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .vertretungsleistungErbracht (kt 1993 7 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 16 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z16_grenzen :
    art41Z16.geltung (.par "GebAG 1975" ⟨1, ""⟩ none) .taetigkeitBeendet (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z16.geltung (.par "GebAG 1975" ⟨1, ""⟩ none) .taetigkeitBeendet (kt 1989 8 1) .nein = .besteht ∧
    art41Z16.folge (.par "GebAG 1975" ⟨1, ""⟩ none) .taetigkeitBeendet (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z16.folge (.par "GebAG 1975" ⟨1, ""⟩ none) .taetigkeitBeendet (kt 1989 7 31) .nein = none ∧
    art41Z16.geltung (.par "GebAG 1975" ⟨1, ""⟩ none) .taetigkeitBeendet (kt 1989 8 1) .nein = .besteht ∧
    art41Z16.geltung (.stelle "ASGG" "§§ 32 und 42") .taetigkeitBeendet (kt 1989 8 1) .nein = .besteht ∧
    art41Z16.geltung (.par "GebAG 1975" ⟨1, ""⟩ none) .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    art41Z16.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .taetigkeitBeendet (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 17 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z17_grenzen :
    art41Z17.geltung (.par "Vollzugs- und WegegebührenG" ⟨1, ""⟩ none) .amtshandlungVorgenommen (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z17.geltung (.par "Vollzugs- und WegegebührenG" ⟨1, ""⟩ none) .amtshandlungVorgenommen (kt 1989 8 1) .nein = .besteht ∧
    art41Z17.folge (.par "Vollzugs- und WegegebührenG" ⟨1, ""⟩ none) .amtshandlungVorgenommen (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z17.folge (.par "Vollzugs- und WegegebührenG" ⟨1, ""⟩ none) .amtshandlungVorgenommen (kt 1989 7 31) .nein = none ∧
    art41Z17.geltung (.par "Vollzugs- und WegegebührenG" ⟨1, ""⟩ none) .amtshandlungVorgenommen (kt 1989 8 1) .nein = .besteht ∧
    art41Z17.geltung (.par "Vollzugs- und WegegebührenG" ⟨1, ""⟩ none) .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    art41Z17.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .amtshandlungVorgenommen (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 18 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z18_grenzen :
    art41Z18.geltung (.stelle "ASGG" "§ 77") .vertretungshandlungVorgenommen (kt 1989 7 31) .nein = .nichtGeregelt ∧
    art41Z18.geltung (.stelle "ASGG" "§ 77") .vertretungshandlungVorgenommen (kt 1989 8 1) .nein = .besteht ∧
    art41Z18.folge (.stelle "ASGG" "§ 77") .vertretungshandlungVorgenommen (kt 1989 8 1) .nein = some .neueFassungAnzuwenden ∧
    art41Z18.folge (.stelle "ASGG" "§ 77") .vertretungshandlungVorgenommen (kt 1989 7 31) .nein = none ∧
    art41Z18.geltung (.stelle "ASGG" "§ 77") .vertretungshandlungVorgenommen (kt 1989 8 1) .nein = .besteht ∧
    art41Z18.geltung (.stelle "ASGG" "§ 77") .klageEingelangt (kt 1989 8 1) .nein = .nichtGeregelt ∧
    art41Z18.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .vertretungshandlungVorgenommen (kt 1989 8 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 41 Z 9 (BGBl. Nr. 343/1989): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u1989_art41Z9_grenzen :
    art41Z9.geltung (.stelle "AußStrG" "§ 14 Abs. 1") .entscheidungZweiterInstanz (kt 1989 12 31) .ja = .nichtGeregelt ∧
    art41Z9.geltung (.stelle "AußStrG" "§ 14 Abs. 1") .entscheidungZweiterInstanz (kt 1990 1 1) .ja = .besteht ∧
    art41Z9.geltung (.stelle "AußStrG" "§ 14 Abs. 1") .entscheidungZweiterInstanz (kt 1994 6 30) .ja = .besteht ∧
    art41Z9.geltung (.stelle "AußStrG" "§ 14 Abs. 1") .entscheidungZweiterInstanz (kt 1994 7 1) .ja = .nichtGeregelt ∧
    art41Z9.folge (.stelle "AußStrG" "§ 14 Abs. 1") .entscheidungZweiterInstanz (kt 1990 1 1) .ja = some .besondererMassstab ∧
    art41Z9.folge (.stelle "AußStrG" "§ 14 Abs. 1") .entscheidungZweiterInstanz (kt 1989 12 31) .ja = none ∧
    art41Z9.geltung (.stelle "AußStrG" "§ 14 Abs. 1") .entscheidungZweiterInstanz (kt 1990 1 1) .ja = .besteht ∧
    art41Z9.geltung (zpoAbs 502 1) .entscheidungZweiterInstanz (kt 1990 1 1) .ja = .besteht ∧
    art41Z9.geltung (zpoAbs 502 2) .entscheidungZweiterInstanz (kt 1990 1 1) .ja = .nichtGeregelt ∧
    art41Z9.geltung (zpo 502) .entscheidungZweiterInstanz (kt 1990 1 1) .ja = .nichtGeregelt ∧
    art41Z9.geltung (.stelle "AußStrG" "§ 14 Abs. 1") .klageEingelangt (kt 1990 1 1) .ja = .nichtGeregelt ∧
    art41Z9.geltung (.stelle "AußStrG" "§ 14 Abs. 1") .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .nichtGeregelt ∧
    art41Z9.geltung (.stelle "AußStrG" "§ 14 Abs. 1") .entscheidungZweiterInstanz (kt 1990 1 1) .offen = .offen ∧
    (art41Z9.bereiche.getD 1 (.ganz "")).erfasst (zpoAbs 502 1) = true ∧
    (art41Z9.bereiche.getD 1 (.ganz "")).erfasst (zpoAbs 502 1) = true ∧
    (art41Z9.bereiche.getD 1 (.ganz "")).erfasst (zpoAbs 501 1) = false ∧
    (art41Z9.bereiche.getD 1 (.ganz "")).erfasst (zpoAbs 503 1) = false ∧
    (art41Z9.bereiche.getD 1 (.ganz "")).erfasst (zpoAbs 502 2) = false ∧
    (art41Z9.bereiche.getD 1 (.ganz "")).erfasst (zpo 502) = false ∧
    art41Z9.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungZweiterInstanz (kt 1994 7 1) .ja = .nichtGeregelt := by decide

/-- Art 41 Z 4: Beide Voraussetzungen des Satzes 1 sind nötig: fehlt die Erklärung der Anwendbarkeit oder gibt es abweichende Regeln, `ausgeschlossen`; sind beide erfüllt, folgt allein nichts; Satz 2 braucht beide Umstände. -/
theorem art41_z4_beispiele :
    aussStrG13bis16Gilt1989 .nein .nein = .ausgeschlossen ∧ aussStrG13bis16Gilt1989 .ja .ja = .ausgeschlossen ∧
    aussStrG13bis16Gilt1989 .ja .nein = .nichtGeregelt ∧ aussStrG13bis16Gilt1989 .offen .nein = .offen ∧
    aussStrG13bis16Gilt1989 .nein .offen = .ausgeschlossen ∧
    bisherigeFassungHilfsweise1989 .ja .ja = .besteht ∧ bisherigeFassungHilfsweise1989 .ja .nein = .nichtGeregelt ∧
    bisherigeFassungHilfsweise1989 .nein .ja = .nichtGeregelt ∧ bisherigeFassungHilfsweise1989 .ja .offen = .offen := by decide

/-- Art 41 Z 9: Entscheidung zweiter Instanz am 31. 12. 1989 ist nicht erfasst, am 1. 1. 1990 ja (wenn der Unterhalt zu bemessen wäre); am 30. 6. 1994 ja, am 1. 7. 1994 nicht. -/
theorem art41_z9_fenster :
    art41Z9.geltung (zpoAbs 502 1) .entscheidungZweiterInstanz (kt 1989 12 31) .ja = .nichtGeregelt ∧
    art41Z9.geltung (zpoAbs 502 1) .entscheidungZweiterInstanz (kt 1990 1 1) .ja = .besteht ∧
    art41Z9.geltung (zpoAbs 502 1) .entscheidungZweiterInstanz (kt 1994 6 30) .ja = .besteht ∧
    art41Z9.geltung (zpoAbs 502 1) .entscheidungZweiterInstanz (kt 1994 7 1) .ja = .nichtGeregelt ∧
    art41Z9.geltung (zpoAbs 502 1) .entscheidungZweiterInstanz (kt 1990 1 1) .nein = .nichtGeregelt ∧
    art41Z9.folge (zpoAbs 502 1) .entscheidungZweiterInstanz (kt 1990 1 1) .ja = some .besondererMassstab := by decide

/-- Art 41 Z 9, drei Jahre: Genau drei Jahre vor der Entscheidung vom 15. 3. 1992 (15. 3. 1989) zählt noch, ein Tag davor nicht; nach der Entscheidung zählt nicht; bei einer Entscheidung am 29. 2. 1992 ist der 28. 2. 1989 die Grenze (der Tag fehlt im Jahr 1989). -/
theorem rechtsprechungDreiJahre1989_beispiele :
    rechtsprechungNichtAelterAlsDreiJahre1989 (kt 1989 3 15) (kt 1992 3 15) = .ja ∧
    rechtsprechungNichtAelterAlsDreiJahre1989 (kt 1989 3 14) (kt 1992 3 15) = .nein ∧
    rechtsprechungNichtAelterAlsDreiJahre1989 (kt 1992 3 15) (kt 1992 3 15) = .ja ∧
    rechtsprechungNichtAelterAlsDreiJahre1989 (kt 1992 3 16) (kt 1992 3 15) = .nein ∧
    rechtsprechungNichtAelterAlsDreiJahre1989 (kt 1989 2 28) (kt 1992 2 29) = .ja ∧
    rechtsprechungNichtAelterAlsDreiJahre1989 (kt 1989 2 27) (kt 1992 2 29) = .nein ∧
    abweichungFaelltInsGewicht1989 (kt 1990 1 1) (kt 1992 3 15) true = .besteht ∧
    abweichungFaelltInsGewicht1989 (kt 1990 1 1) (kt 1992 3 15) false = .nichtGeregelt ∧
    abweichungFaelltInsGewicht1989 (kt 1988 1 1) (kt 1992 3 15) true = .nichtGeregelt := by decide

/-- Art 41 Z 14: Bei der Wiederaufnahme zählt der Tag des Wiederaufnahmebeschlusses: ein vor dem 1. 8. 1989 eröffneter Konkurs, dessen Wiederaufnahme nach dem 31. 7. 1989 beschlossen wird, fällt unter die Regel; umgekehrt nicht. -/
theorem konkursTag1989_beispiele :
    paragraph169KoAnzuwenden1989 (kt 1989 8 1) none = .besteht ∧
    paragraph169KoAnzuwenden1989 (kt 1989 7 31) none = .nichtGeregelt ∧
    paragraph169KoAnzuwenden1989 (kt 1980 1 1) (some (kt 1989 8 1)) = .besteht ∧
    paragraph169KoAnzuwenden1989 (kt 1989 8 1) (some (kt 1989 7 31)) = .nichtGeregelt ∧
    (konkursTag1989 (kt 1980 1 1) (some (kt 1989 8 1))).1 = ⟨1989, 8, 1⟩ ∧ (konkursTag1989 (kt 1980 1 1) none).1 = ⟨1980, 1, 1⟩ := by decide

/-- Art 41 Z 19: Die Beträge (in Groschen), die Fälligkeit am 1. 8. 1989 (beidseitig) und andere Jahre. -/
theorem art41_z19_beispiele :
    leistungHauptverband1989 1987 = some 0 ∧ leistungHauptverband1989 1988 = some 2000000000 ∧
    leistungHauptverband1989 1989 = some 7000000000 ∧ leistungHauptverband1989 1990 = none ∧ leistungHauptverband1989 1986 = none ∧
    leistungFaellig1989 1988 (kt 1989 7 31) = .nichtGeregelt ∧ leistungFaellig1989 1988 (kt 1989 8 1) = .besteht ∧
    leistungFaellig1989 1990 (kt 1989 8 1) = .nichtGeregelt := by decide

/-- Alle Stichtage der Regeln dieses Moduls sind gültige Kalendertage (8 verschiedene). -/
theorem u1989_stichtage_gueltig :
    (Datum.gueltig ⟨1989, 7, 31⟩ = true) ∧
    (Datum.gueltig ⟨1989, 8, 1⟩ = true) ∧
    (Datum.gueltig ⟨1989, 12, 31⟩ = true) ∧
    (Datum.gueltig ⟨1991, 6, 30⟩ = true) ∧
    (Datum.gueltig ⟨1991, 7, 1⟩ = true) ∧
    (Datum.gueltig ⟨1993, 6, 30⟩ = true) ∧
    (Datum.gueltig ⟨1993, 7, 1⟩ = true) ∧
    (Datum.gueltig ⟨1994, 7, 1⟩ = true) := by decide

end AustrianLawLean.ZPO.Uebergang1989
