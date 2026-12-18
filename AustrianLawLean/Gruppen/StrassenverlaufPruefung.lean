import AustrianLawLean.Gruppen.StrassenverlaufDaten

/-!
# Gruppe ‚Bestimmungen des Straßenverlaufs‘: Sätze über die 161 Verordnungen

Gruppen kleiner Vorschriften formal erfassen (18. 12. 2026). Die Sätze prüfen die Prüffunktionen aus `AustrianLawLean/Gruppen/Strassenverlauf.lean` gegen die 161 Verordnungen in `StrassenverlaufDaten.lean` (152 im Bundesgesetzblatt, 9 im Landesgesetzblatt des Burgenlandes:
der Bestand des konsolidierten Rechts im RIS am Stichtag, **nicht** die vollständige Liste aller je erlassenen Verordnungen, siehe unten ‚Lücke‘). Die Belege (die neun Fassungen von § 4 des Bundesstraßengesetzes 1971, § 4 Burgenländisches Straßengesetz 2005, die Fassungen der Anlage zu § 2 des Bundesministeriengesetzes 1986
und der Vorschriften über den Beginn der Rechtsverbindlichkeit im Bundesgesetzblatt) stehen im Kopf von `Strassenverlauf.lean` und, mit Beginn, Ende, Verordnungsgeber und Form, als Daten in `StrassenverlaufDaten.lean` (`rechtsgrundlagen`). Jede Verordnung wird gegen die Fassung geprüft, die am **Tag der Kundmachung**
(Ausgabetag des Gesetzblatts, nicht das Inkrafttreten im RIS) galt. Die Verordnungen sind hier mit Fundstelle und Kurztitel benannt, nie mit Nummern des RIS.

Die Gegenproben (`muster`, eine erfundene Verordnung, nicht aus dem RIS) zeigen, dass jede Prüfung `ja`, `nein` und `offen` auch wirklich liefert (außer `formWieFassung`: dort ist ein `nein` nicht vorgesehen) und dass sie an jeder Grenze einer Fassung umspringt. Bei jedem Satz steht, ob er ein **Rechtssatz** (`nein` wäre ein Verstoß, ein Kandidat),
ein **Hinweis** (`nein` ist auffällig, kein Verstoß) oder eine **Konsistenz des Bestands** ist (Regressionsschutz des Erzeugers und der RIS-Daten, **keine Rechtssätze**). Zählsätze über die Bestandsgröße stehen als Ratsche und sind als solche gekennzeichnet.

## Befunde

* **Das RIS führt § 4 BStG 1971 erst ab 1. 1. 1994 in Fassungen.** 56 Verordnungen sind vor diesem Tag kundgemacht: für sie ist die Form (`formWieFassung`) `offen` (für den Tag steht im RIS keine Fassung, das Schweigen ist kein Verstoß). Die **Zuständigkeit** (`organZustaendig`) ist auch für sie belegt: Das Bundesministeriengesetz 1986 führt im RIS
  die Anlage zu § 2 mit dem Teil, der die Bundesstraßen (bis 31. 3. 1987 beim Bundesministerium für Bauten und Technik, ‚des Straßenbaues‘, danach beim Bundesministerium für wirtschaftliche Angelegenheiten, ab 1. 4. 2000 beim Bundesministerium für Verkehr, Innovation und Technologie, ‚Angelegenheiten der Bundesstraßen‘) einem Ressort
  zuweist. Eine Verordnung ist zuständig (`ja`), wenn ihr Ressort das ist, das § 4 BStG in der Fassung des Tages nennt, **oder** das, dem das Bundesministeriengesetz die Bundesstraßen am Tag zuweist (so die 33 Verordnungen des Bundesministers für Verkehr, Innovation und Technologie zwischen 30. 5. 2000 und 31. 3. 2002, in der § 4 noch das Wirtschaftsressort nennt):
  **158 `ja`, 0 `nein`, 3 `offen`** (die drei Aufhebungsverordnungen ohne Eingang). Das Bundesministeriengesetz ist bis zum Ende der letzten Verordnung des Bundes (2009) gelesen.
* **Form der Bestimmung:** Bis 31. 12. 2004 bestimmt § 4 Abs 1 BStG 1971 den Straßenverlauf ‚durch Verordnung‘, ab 1. 1. 2005 ‚durch Bescheid‘ (Fassung `NOR40059877` bis heute). Die 19 Verordnungen aus 2005 bis 2009 (BGBl. II Nr. 6/2005 bis 268/2009) nennen im Eingang alle die Fassung BGBl. I Nr. 95/2004, also eine Fassung vor der Novelle
  BGBl. I Nr. 154/2004, die ab 1. 1. 2005 ‚durch Bescheid‘ sagt; § 34 Abs 4 und 5 BStG 1971 (geltend, `NOR40245719`) lässt die Bestimmung nach altem Recht für Vorhaben zu, deren Anhörungsverfahren bis 31. 12. 2004 eingeleitet war. `formWieFassung` ist bei ihnen `ja` (nicht `nein`). 103 `ja`, kein `nein`, 58 `offen` (56 vor 1994, 2 Aufhebungen ohne Eingang).
  Nach 2009 gibt es im Bund keine Verordnung mehr; die neun des Burgenlandes liegen in der Fassung des Landesgesetzes, die die Verordnung nennt.
* **Inkrafttreten:** Die Folgetag-Regel gilt für alle 152 Bundesgesetzblätter ab 1987, nicht nur ab 2004: § 4 Abs 1 des Bundesgesetzblattgesetzes 1985 (bis 31. 12. 1996), § 4 Abs 1 des Bundesgesetzblattes 1996 (1. 1. 1997 bis 31. 12. 2003) und § 11 Abs 1 des Bundesgesetzblattgesetzes 2004: **151 `ja`, 1 `nein`, 9 `offen`** (die neun
  Verordnungen des Landes).
* **Kandidaten für Fehler des RIS (nicht gemeldet):** (1) BGBl. II Nr. 366/2005: Kurztitel ‚A 23 Autobahn Südosttangente Wien im Bereich der Stadt Wien‘, aber Langtitel und Wortlaut betreffen die A 25 Welser Autobahn, Anschlussstelle Weißkirchen (Vollausbau); außerdem ist das Inkrafttreten im RIS der Ausgabetag (8. 11. 2005), nicht der Folgetag
  (`inkraftStimmt` und `inkraftNachKundmachung` sind dort `nein`: die beiden einzigen). (2) BGBl. Nr. 395/1990: Kurztitel ‚A 22 … Korneuburg West/Leobendorf …‘, aber Langtitel und Wortlaut betreffen die A 21 Wiener Außenring Autobahn, Anschlußstelle Alland/West. (3) BGBl. Nr. 546/1994: Kurztitel ‚Anschlußstelle „Loosdorf“ im Bereich der Gemeinden Loosdorf und Hürm‘,
  Langtitel und Wortlaut ‚Anschlußstelle Melk (Umbau)‘. (4) BGBl. II Nr. 446/2004 (A 6, Spange A 4 – Kittsee): Der Kurztitel dieser Gesetzesnummer im RIS ist der der Aufwertung nach dem ASVG. Bei (1) bis (4) sind Straße, Gemeinden und Titel dem Langtitel und dem Wortlaut entnommen, die Verordnung trägt den Hinweis (`titelHinweis`, `widerspruchGemeldet`).
  Daneben schreibt der Kurztitel von drei Verordnungen eine Gemeinde falsch (‚Keniaten in Tirol‘, ‚Wels-Siezenheim‘, ‚Prinzendorf‘: `gemeindeImWortlaut` `nein`, im RIS-Abweichungsverzeichnis der Webseite). Am Gesetzblatt selbst sind (1) bis (3) und die Ausgabe von (4) am RIS-Original (PDF) geprüft; im Bericht steht das Ergebnis.
* **Eingang ohne § 4 Abs 1:** Drei Verordnungen nennen § 1 Abs 1 BStG 1971 statt § 4 (BGBl. Nr. 689/1993 Graz, BGBl. II Nr. 284/2001 Wien, BGBl. II Nr. 261/2004 A 14 in Vorarlberg: ‚Straßenverlauf der Bundesstraßen in …‘); vier nennen § 4 mit anderem Absatz (Abs 6 oder Abs 8 und 2: `offen`); drei (die Aufhebungsverordnungen) haben keinen Eingang. 47 Eingänge nennen auch das Umweltverträglichkeitsprüfungsgesetz.
* **Straße im Verzeichnis:** Die Anlagen 1 und 2 des Bundesstraßengesetzes 1971 führen 19 Autobahnen (darunter die A 23 Südosttangente Wien) und 17 Schnellstraßen. 122 Verordnungen nennen nur Straßen, die im heutigen Verzeichnis stehen; eine nennt die A 15 (Bodensee Autobahn, BGBl. Nr. 396/1988, die Aufhebung der Verordnungen), die dort nicht mehr steht
  (Hinweis, kein Verstoß); 38 nennen im Kurztitel nur B- und L-Straßen oder keine Straße (`offen`).
* **Gemeinden und Länder:** 152 Verordnungen nennen im Titel oder Text Gemeinden, 156 nennen ein Land (die Verordnungen der Landesregierung nennen das Land, die des Bundes die Ämter der Landesregierungen im Text).
* **Aufhebungen:** 12 Verordnungen nennen 17 aufgehobene frühere Verordnungen (4 ganz, 13 nur teilweise, ‚von Plan-km … bis km …‘); die ganz aufgehobenen stehen nicht mehr im Bestand (`ersetztNichtImBestand`). Die teilweise aufgehobenen bleiben für den Rest in Kraft, ohne dass der Bestand sie als Doppelgänger führt.
* **Lücke:** Das RIS führt rund 200 weitere Verordnungen ‚Bestimmung des Straßenverlaufes …‘ als aufgehoben (überwiegend durch BGBl. I Nr. 61/2018); sie sind nicht im Bestand. Auch Vorarlberg hat zwei Landesstraßen-Verordnungen, die das RIS als aufgehoben führt. Die Zahl 161 ist deshalb der **geltende** Bestand, nicht die Geschichte.
  Nicht im Bestand sind auch die Verordnungen der Salzburger Landesregierung über die Umlegung von Landesstraßen (23 geltende, nach dem Salzburger Landesstraßengesetz, siehe den Bericht).

## Nicht modelliert

* Ob der Verlauf richtig bestimmt ist, ob Anhörung, Planauflage und Umweltverträglichkeitsprüfung stattfanden, und der Verlauf selbst (Prosa).
* Das Recht vor dem 1. 1. 1994 (nicht im RIS konsolidiert, die Prüfungen sind dort `offen`) und das Übergangsrecht der Novelle BGBl. I Nr. 154/2004.
* Die Bundesstraßen B (seit 2002 und 2018 Landesstraßen, kein Verzeichnis im Gesetz) und die Landesstraßen (kein Verzeichnis in den Daten): Der Satz über das Verzeichnis ist dort `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: 161 Verordnungen zur Bestimmung des Straßenverlaufs (Bund, Burgenland), Zuständigkeit (§ 4 BStG, Bundesministeriengesetz), Form (Übergangsrecht § 34 BStG), Inkrafttreten (BGBlG 1985, 1996, 2004), Eingang, Verzeichnis, Aufhebungen und Fassungen der Rechtsgrundlagen als Sätze über die ganze Liste | `bestand_zaehlt`, `organ_zustaendig_daten`, `inkraft_stimmt_daten`, `form_wie_fassung_daten`, `fassungen_grenzen`

namespace AustrianLawLean.Gruppen.Strassenverlauf

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Fundstellen der Verordnungen, bei denen die Prüfung `p` das Ergebnis `w` hat (in der Reihenfolge der Daten). -/
def stellen (l : List Verordnung) (p : Verordnung → Wertung) (w : Wertung) : List Fundstelle :=
  (l.filter fun v => p v == w).map (·.fundstelle)

/-- Die Zeichenkette als Zahl (jedes Zeichen als Ziffer zur Basis 1114112, ohne Ziffer 0): verschiedene Zeichenketten haben verschiedene Zahlen. Der Kernel vergleicht Zahlen billig, Zeichenketten nicht (160 Verordnungen). -/
def zahl (s : String) : Nat := s.toList.foldl (fun h c => h * 1114112 + c.toNat + 1) 0

/-- In eine aufsteigend geordnete Liste von Zahlen einfügen. -/
def einfuegen (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: einfuegen x ys

/-- Zahlen aufsteigend ordnen (Einfügen). -/
def ordne : List Nat → List Nat
  | [] => []
  | x :: xs => einfuegen x (ordne xs)

/-- Keine Zahl kommt in der Liste zweimal vor (geordnet, dann benachbarte Zahlen verschieden). -/
def ohneDoppelteZahlen (l : List Nat) : Bool :=
  let s := ordne l
  (s.zip s.tail).all fun p => p.1 != p.2

/-- Keine Zeichenkette kommt in der Liste zweimal vor. -/
def ohneDoppelte (l : List String) : Bool := ohneDoppelteZahlen (l.map zahl)

/-- Die Fundstelle als Zahl: Nummer und Jahr, dazu die Art (Teil des Bundesgesetzblatts oder Landesgesetzblatt); verschiedene Fundstellen haben verschiedene Zahlen. -/
def fundZahl : Fundstelle → Nat
  | .bgbl b => (b.nr + 100000 * b.jahr) * 10 + (match b.teil with | .alt => 0 | .i => 1 | .ii => 2 | .iii => 3)
  | .lgbl n j => (n + 100000 * j) * 10 + 9

/-- Eine Fundstelle im Bundesgesetzblatt vor 1997 (‚BGBl. Nr. 38/1987‘). -/
def alt (nr jahr : Nat) : Fundstelle := .bgbl ⟨BglTeil.alt, nr, jahr⟩

/-- Eine Fundstelle im Bundesgesetzblatt II (‚BGBl. II Nr. 366/2005‘). -/
def zwei (nr jahr : Nat) : Fundstelle := .bgbl ⟨BglTeil.ii, nr, jahr⟩

/-- Eine Verordnung mit `f` verändern, wo die Fundstelle `s` stimmt. -/
def aendere (s : Fundstelle) (f : Verordnung → Verordnung) (l : List Verordnung) : List Verordnung :=
  l.map fun v => if v.fundstelle == s then f v else v

/-- Eine erfundene Verordnung für Gegenproben (nicht aus dem RIS): BGBl. II Nr. 10/2003, ausgegeben am 10. 6. 2003, in Kraft am 11. 6. 2003, Bundesminister für Verkehr, Innovation und Technologie, Eingang § 4 Abs 1 BStG 1971 in der Fassung BGBl. I Nr. 50/2002, A 9. -/
def muster : Verordnung :=
  { titel := "Muster", art := .bestimmung, fundstelle := zwei 10 2003, gesetzesnummer := "1", nor := "N0", bestimmungen := ["N1"], erlassen := none,
    ausgabe := some ⟨2003, 6, 10⟩, ausgabeBeleg := some .bgblPdf, inkraft := ⟨2003, 6, 11⟩, inkraftText := none,
    organ := some (.bundesminister "Verkehr, Innovation und Technologie"),
    grundlage := some ⟨.bstg1971, [("4", [1])], some (.bgbl ⟨BglTeil.i, 50, 2002⟩), false⟩,
    strassen := [⟨.autobahn, 9, ""⟩], strassenLangtitel := [⟨.autobahn, 9, ""⟩], gemeinden := ["Muster"], laender := ["Steiermark"], abschnittKm := none,
    verlauf := none, ersetzt := [], geaendertDurch := none, aufgehobenDurch := none, titelHinweis := none }

/-- Eine Landesverordnung des Burgenlandes als Muster: LGBl. Nr. 5/2010, ausgegeben am 5. 3. 2010, Landesregierung, § 4 Abs 5 und 6 des Burgenländischen Straßengesetzes 2005. -/
def landMuster : Verordnung :=
  { muster with
    fundstelle := Fundstelle.lgbl 5 2010, gesetzesnummer := "2", nor := "N2", ausgabe := some ⟨2010, 3, 5⟩, ausgabeBeleg := some Beleg.lgbl,
    inkraft := ⟨2010, 3, 6⟩, organ := some (.landesregierung "Burgenland"), grundlage := some ⟨.bgldStrG2005, [("4", [5, 6])], none, false⟩,
    laender := ["Burgenland"] }

/-- Die Verordnung der Daten mit dieser Fundstelle (`muster`, wo es keine gibt). -/
def vo (s : Fundstelle) : Verordnung := (daten.find? (·.fundstelle == s)).getD muster

/-- Die Verordnungen im Bundesgesetzblatt. -/
def imBund (v : Verordnung) : Bool := match v.fundstelle with | .bgbl _ => true | .lgbl .. => false

/-- Die Verordnungen im Landesgesetzblatt. -/
def imLand (v : Verordnung) : Bool := !imBund v

/-- Die Verordnung wurde am oder nach dem 1. 1. 2005 kundgemacht (ab dann steht in § 4 Abs 1 BStG 1971 ‚durch Bescheid‘). -/
def seit2005 (v : Verordnung) : Bool := v.ausgabe.any fun a => !Datum.lt a ⟨2005, 1, 1⟩

/-- Die Verordnung wurde vor dem 1. 1. 1994 kundgemacht (das RIS führt für die Zeit keine Fassung von § 4). -/
def vor1994 (v : Verordnung) : Bool := v.ausgabe.any fun a => Datum.lt a ⟨1994, 1, 1⟩

/-! ## Bestand und Fassungen -/

/-- **Bestand (Zählsatz, ohne eigenen Rechtswert; als Ratsche):** 161 Verordnungen, 152 im Bundesgesetzblatt (68 vor 1997, 84 im Teil II) und 9 im Landesgesetzblatt; Gesetzesnummer, Dokumentnummer des Kopfs und Fundstelle kommen nicht doppelt vor, auch keine Dokumentnummer der Bestimmungen;
alle haben einen Ausgabetag (25 aus ‚BGBl. authentisch‘, 127 aus dem Kopf des gedruckten Stücks, 9 aus dem Landesgesetzblatt des RIS) und einen Verlauf als Wortlaut; die Art nach dem Titel: 145 Bestimmungen, 1 Änderung, 2 Verlegungen, 1 Aufhebung, 2 teilweise Aufhebungen, 10 mit anderem Anfang des Titels;
6 sind laut RIS in geänderter Fassung (die Daten stammen bei fünf aus der geänderten Fassung, bei LGBl. Nr. 25/2011 aus der Stammfassung), eine ist laut RIS aufgehoben (BGBl. II Nr. 96/1997, S 18, aufgehoben durch BGBl. I Nr. 5/2017, noch im Bestand als ‚aufgehoben durch‘ geführt). -/
theorem bestand_zaehlt :
    daten.length = 161 ∧ (daten.filter imBund).length = 152 ∧ (daten.filter imLand).length = 9 ∧
    (daten.filter fun v => match v.fundstelle with | .bgbl b => b.teil == BglTeil.alt | _ => false).length = 68 ∧
    (daten.filter fun v => match v.fundstelle with | .bgbl b => b.teil == BglTeil.ii | _ => false).length = 84 ∧
    ohneDoppelte (daten.map (·.gesetzesnummer)) = true ∧ ohneDoppelte (daten.map (·.nor)) = true ∧ ohneDoppelte (daten.flatMap (·.bestimmungen)) = true ∧
    ohneDoppelteZahlen (daten.map (fundZahl ·.fundstelle)) = true ∧
    (daten.filter fun v => v.ausgabe.isSome).length = 161 ∧ (daten.filter fun v => v.verlauf.isSome).length = 161 ∧
    (daten.filter fun v => v.ausgabeBeleg == some .bgblAuth).length = 25 ∧ (daten.filter fun v => v.ausgabeBeleg == some .bgblPdf).length = 127 ∧
    (daten.filter fun v => v.ausgabeBeleg == some .lgbl).length = 9 ∧
    [Art.bestimmung, .aenderung, .verlegung, .aufhebung, .teilweiseAufhebung, .verlauf].map (fun a => (daten.filter (·.art == a)).length) = [145, 1, 2, 1, 2, 10] ∧
    (daten.filter (·.geaendertDurch.isSome)).length = 6 ∧ (daten.filter (·.aufgehobenDurch.isSome)).map (·.fundstelle) = [zwei 96 1997] := by decide +kernel

/-- **Fassungen der Rechtsgrundlagen (Belege):** Die neun Fassungen von § 4 BStG 1971 schließen lückenlos aneinander, die erste beginnt am 1. 1. 1994, die letzte hat kein Ende (geltend); das Burgenländische Straßengesetz 2005 hat eine Fassung ab 1. 10. 2005; die drei Vorschriften über den Beginn der Rechtsverbindlichkeit im Bundesgesetzblatt
(Bundesgesetzblattgesetz 1985 ab 24. 5. 1985, Bundesgesetzblatt 1996 ab 1. 1. 1997, Bundesgesetzblattgesetz 2004 ab 1. 1. 2004) ebenso; die zwölf Fassungen des Teils der Anlage zu § 2 des Bundesministeriengesetzes 1986, der die Bundesstraßen einem Ressort zuweist, schließen aneinander an, die erste beginnt mit dem Gesetz am 21. 2. 1986, die letzte endet am 30. 6. 2012
(die Kette ist bis über die letzte Verordnung des Bundes gelesen). -/
theorem fassungen_lueckenlos :
    lueckenlos rechtsgrundlagen.bstg = true ∧ rechtsgrundlagen.bstg.length = 9 ∧ (rechtsgrundlagen.bstg.head?.map (·.von)) = some ⟨1994, 1, 1⟩ ∧
    lueckenlos rechtsgrundlagen.bgld = true ∧ rechtsgrundlagen.bgld.length = 1 ∧ (rechtsgrundlagen.bgld.head?.map (·.von)) = some ⟨2005, 10, 1⟩ ∧
    lueckenlos rechtsgrundlagen.bgblg = true ∧ rechtsgrundlagen.bgblg.length = 3 ∧ (rechtsgrundlagen.bgblg.head?.map (·.von)) = some ⟨1985, 5, 24⟩ ∧
    aneinander rechtsgrundlagen.bmg = true ∧ rechtsgrundlagen.bmg.length = 12 ∧ (rechtsgrundlagen.bmg.head?.map (·.von)) = some ⟨1986, 2, 21⟩ ∧
    (rechtsgrundlagen.bmg.getLast?.map (·.bis)) = some (some ⟨2012, 6, 30⟩) := by decide +kernel

/-- Die Fassungen an ihren Grenzen: am Tag vor dem Beginn die frühere, am Beginn die neue; vor dem 1. 1. 1994 keine; am Stichtag die geltende. Das Burgenland: vor dem 1. 10. 2005 keine, danach die eine. Das Bundesministeriengesetz: Wechsel der Fassung am 1. 4. 1987 (Ressortwechsel
von Bauten und Technik zu den wirtschaftlichen Angelegenheiten) und am 1. 4. 2000 (zu Verkehr, Innovation und Technologie); vor dem 21. 2. 1986 keine Fassung. Die Beginn-Vorschriften wechseln am 1. 1. 1997 und am 1. 1. 2004. -/
theorem fassungen_grenzen :
    (fassungAm rechtsgrundlagen.bstg ⟨1993, 12, 31⟩).isNone ∧
    (fassungAm rechtsgrundlagen.bstg ⟨1994, 1, 1⟩).map (·.nor) = some "NOR12147774" ∧ (fassungAm rechtsgrundlagen.bstg ⟨1997, 3, 27⟩).map (·.nor) = some "NOR12147774" ∧
    (fassungAm rechtsgrundlagen.bstg ⟨1997, 3, 28⟩).map (·.nor) = some "NOR12158116" ∧ (fassungAm rechtsgrundlagen.bstg ⟨1999, 8, 19⟩).map (·.nor) = some "NOR12158116" ∧
    (fassungAm rechtsgrundlagen.bstg ⟨1999, 8, 20⟩).map (·.nor) = some "NOR12159440" ∧ (fassungAm rechtsgrundlagen.bstg ⟨2002, 3, 31⟩).map (·.nor) = some "NOR12159440" ∧
    (fassungAm rechtsgrundlagen.bstg ⟨2002, 4, 1⟩).map (·.nor) = some "NOR40028890" ∧ (fassungAm rechtsgrundlagen.bstg ⟨2004, 12, 31⟩).map (·.nor) = some "NOR40028890" ∧
    (fassungAm rechtsgrundlagen.bstg ⟨2005, 1, 1⟩).map (·.nor) = some "NOR40059877" ∧ (fassungAm rechtsgrundlagen.bstg ⟨2006, 5, 9⟩).map (·.nor) = some "NOR40059877" ∧
    (fassungAm rechtsgrundlagen.bstg ⟨2006, 5, 10⟩).map (·.nor) = some "NOR40077345" ∧ (fassungAm rechtsgrundlagen.bstg ⟨2010, 4, 22⟩).map (·.nor) = some "NOR40077345" ∧
    (fassungAm rechtsgrundlagen.bstg ⟨2010, 4, 23⟩).map (·.nor) = some "NOR40117106" ∧ (fassungAm rechtsgrundlagen.bstg ⟨2017, 4, 12⟩).map (·.nor) = some "NOR40117106" ∧
    (fassungAm rechtsgrundlagen.bstg ⟨2017, 4, 13⟩).map (·.nor) = some "NOR40188936" ∧ (fassungAm rechtsgrundlagen.bstg ⟨2021, 7, 27⟩).map (·.nor) = some "NOR40188936" ∧
    (fassungAm rechtsgrundlagen.bstg ⟨2021, 7, 28⟩).map (·.nor) = some "NOR40236005" ∧ (fassungAm rechtsgrundlagen.bstg ⟨2026, 12, 16⟩).map (·.nor) = some "NOR40236005" ∧
    (fassungAm rechtsgrundlagen.bgld ⟨2005, 9, 30⟩).isNone ∧ (fassungAm rechtsgrundlagen.bgld ⟨2005, 10, 1⟩).map (·.nor) = some "LBG40005841" ∧
    (fassungAm rechtsgrundlagen.bmg ⟨1986, 2, 20⟩).isNone ∧ (fassungAm rechtsgrundlagen.bmg ⟨1986, 2, 21⟩).bind (·.ressort) = some "Bauten und Technik" ∧
    (fassungAm rechtsgrundlagen.bmg ⟨1987, 3, 31⟩).bind (·.ressort) = some "Bauten und Technik" ∧ (fassungAm rechtsgrundlagen.bmg ⟨1987, 4, 1⟩).bind (·.ressort) = some "wirtschaftliche Angelegenheiten" ∧
    (fassungAm rechtsgrundlagen.bmg ⟨2000, 3, 31⟩).bind (·.ressort) = some "wirtschaftliche Angelegenheiten" ∧ (fassungAm rechtsgrundlagen.bmg ⟨2000, 4, 1⟩).bind (·.ressort) = some "Verkehr, Innovation und Technologie" ∧
    (fassungAm rechtsgrundlagen.bmg ⟨2009, 12, 31⟩).map (·.nor) = some "NOR40103952" ∧ (fassungAm rechtsgrundlagen.bmg ⟨2012, 7, 1⟩).isNone ∧
    (fassungAm rechtsgrundlagen.bgblg ⟨1985, 5, 23⟩).isNone ∧ (fassungAm rechtsgrundlagen.bgblg ⟨1985, 5, 24⟩).map (·.nor) = some "NOR12011375" ∧
    (fassungAm rechtsgrundlagen.bgblg ⟨1996, 12, 31⟩).map (·.nor) = some "NOR12011375" ∧ (fassungAm rechtsgrundlagen.bgblg ⟨1997, 1, 1⟩).map (·.nor) = some "NOR12015591" ∧
    (fassungAm rechtsgrundlagen.bgblg ⟨2003, 12, 31⟩).map (·.nor) = some "NOR12015591" ∧ (fassungAm rechtsgrundlagen.bgblg ⟨2004, 1, 1⟩).map (·.nor) = some "NOR40045914" := by decide +kernel

/-- Die Form in den Fassungen von § 4 BStG: bis zum 31. 12. 2004 ‚durch Verordnung‘, ab dem 1. 1. 2005 ‚durch Bescheid‘; die Verordnungsgeber wechseln am 1. 4. 2002 (Verkehr, Innovation und Technologie) und am 28. 7. 2021. Das Bundesministeriengesetz weist die Bundesstraßen bis 31. 3. 1987 dem Bauten-Ressort, bis 31. 3. 2000
dem Wirtschaftsressort (fünf Fassungen), danach Verkehr, Innovation und Technologie (sechs Fassungen) zu. -/
theorem fassungen_form :
    (rechtsgrundlagen.bstg.map (·.form)) = [some .verordnung, some .verordnung, some .verordnung, some .verordnung, some .bescheid, some .bescheid, some .bescheid, some .bescheid, some .bescheid] ∧
    (rechtsgrundlagen.bstg.map (·.ressort)).take 4 =
      [some "wirtschaftliche Angelegenheiten", some "wirtschaftliche Angelegenheiten", some "wirtschaftliche Angelegenheiten", some "Verkehr, Innovation und Technologie"] ∧
    rechtsgrundlagen.bmg.map (·.ressort) = [some "Bauten und Technik"] ++ List.replicate 5 (some "wirtschaftliche Angelegenheiten") ++ List.replicate 6 (some "Verkehr, Innovation und Technologie") := by decide +kernel

/-- Das Verzeichnis (Anlagen 1 und 2 des Bundesstraßengesetzes 1971, Fassung vom Stichtag): 19 Autobahnen (A 1 bis A 14, A 21, A 22, A 23, A 25, A 26) und 17 Schnellstraßen, keine B- oder L-Straße; die A 23 (Südosttangente Wien) steht darin, die A 15 (Bodensee Autobahn) nicht. -/
theorem verzeichnis_zaehlt :
    verzeichnis.length = 36 ∧ (verzeichnis.filter (·.art == .autobahn)).length = 19 ∧ (verzeichnis.filter (·.art == .schnellstrasse)).length = 17 ∧
    verzeichnis.all (fun s => s.art == .autobahn || s.art == .schnellstrasse) = true ∧
    verzeichnis.contains ⟨.autobahn, 23, ""⟩ = true ∧ verzeichnis.contains ⟨.autobahn, 15, ""⟩ = false ∧ verzeichnis.contains ⟨.autobahn, 2, ""⟩ = true := by decide +kernel

/-! ## Kundmachung, Inkrafttreten, verordnende Stelle -/

/-- **Rechtssatz (Zuständigkeit, § 4 Abs 1 BStG 1971 beziehungsweise § 4 Abs 5 und 6 Bgld. StrG 2005, Bundesministeriengesetz 1986):** `ja` bei 158 Verordnungen (149 des Bundes ab 1987 und 9 des Burgenlands: das Ressort ist das, das § 4 in der Fassung am Tag der Kundmachung nennt, oder das, dem das Bundesministeriengesetz die Bundesstraßen am Tag zuweist);
ein `nein` kommt nicht vor; 3 sind `offen` (Aufhebungsverordnungen ohne Eingang). Die 56 Verordnungen vor dem 1. 1. 1994, für die das RIS keine Fassung von § 4 führt, sind über das Bundesministeriengesetz `ja` (bis auf die Aufhebung BGBl. Nr. 396/1988 ohne Eingang), die 33 des Bundesministers für Verkehr, Innovation und Technologie zwischen dem 30. 5. 2000 und dem 31. 3. 2002
ebenso (die Fassung von § 4 nennt dort noch das Wirtschaftsressort). -/
theorem organ_zustaendig_daten :
    zaehle daten (organZustaendig rechtsgrundlagen) ja = 158 ∧ zaehle daten (organZustaendig rechtsgrundlagen) nein = 0 ∧ zaehle daten (organZustaendig rechtsgrundlagen) offen = 3 ∧
    (daten.filter fun v => vor1994 v && organZustaendig rechtsgrundlagen v == offen).length = 1 ∧
    (daten.filter fun v => !vor1994 v && organZustaendig rechtsgrundlagen v == offen).length = 2 ∧
    (daten.filter fun v => imLand v && organZustaendig rechtsgrundlagen v == ja).length = 9 ∧
    (daten.filter fun v => v.grundlage.isNone).length = 3 ∧
    (daten.filter fun v => vor1994 v && organZustaendig rechtsgrundlagen v == ja).length = 55 ∧
    (daten.filter fun v => vor1994 v).length = 56 := by decide +kernel

/-- **Rechtssatz (Inkrafttreten nach § 11 Abs 1 BGBlG 2004, davor § 4 Abs 1 des Bundesgesetzblattgesetzes 1985 und des Bundesgesetzblattes 1996):** Bei 151 der 152 Verordnungen im Bundesgesetzblatt tritt die Verordnung am Folgetag der Ausgabe in Kraft (127 vor 2004, 24 ab 2004); BGBl. II Nr. 366/2005 (Kurztitel ‚A 23 Südosttangente‘, Wortlaut A 25 Weißkirchen) tritt laut RIS am Ausgabetag selbst in Kraft
(nein; Kandidat für einen Fehler des RIS, am Stück geprüft). Die 9 des Landesgesetzblatts sind `offen` (anderes Gesetz, nicht anwendbar). Keine Verordnung nennt im Wortlaut einen Tag des Inkrafttretens. Bei LGBl. Nr. 25/2011 (Burgenland) ist das Inkrafttreten im RIS der 24. 3. 2011 (die Stammfassung, Ausgabe 23. 3. 2011). -/
theorem inkraft_stimmt_daten :
    zaehle daten (inkraftStimmt rechtsgrundlagen) ja = 151 ∧ zaehle daten (inkraftStimmt rechtsgrundlagen) nein = 1 ∧ zaehle daten (inkraftStimmt rechtsgrundlagen) offen = 9 ∧
    stellen daten (inkraftStimmt rechtsgrundlagen) nein = [zwei 366 2005] ∧ (daten.filter (·.inkraftText.isSome)).length = 0 ∧
    (daten.filter fun v => match v.fundstelle with | .bgbl b => b.jahr < 2004 | _ => false).length = 127 ∧
    (daten.filter fun v => imLand v && inkraftStimmt rechtsgrundlagen v == offen).length = 9 ∧
    (vo (.lgbl 25 2011)).ausgabe = some ⟨2011, 3, 23⟩ ∧ (vo (.lgbl 25 2011)).inkraft = ⟨2011, 3, 24⟩ := by decide +kernel

/-- **Rechtssatz (Inkrafttreten nach der Kundmachung):** Bei 160 der 161 Verordnungen liegt das Inkrafttreten nach dem Tag der Ausgabe; nur BGBl. II Nr. 366/2005 (dasselbe Stück wie oben) tritt laut RIS am Ausgabetag in Kraft. -/
theorem inkraft_nach_kundmachung_daten :
    zaehle daten inkraftNachKundmachung ja = 160 ∧ zaehle daten inkraftNachKundmachung nein = 1 ∧ zaehle daten inkraftNachKundmachung offen = 0 ∧
    stellen daten inkraftNachKundmachung nein = [zwei 366 2005] := by decide +kernel

/-- **Rechtssatz (Form der Bestimmung):** 84 Verordnungen liegen in einer Fassung von § 4, die ‚durch Verordnung‘ sagt, und 19 Verordnungen aus 2005 bis 2009 (alle BGBl. II) in einer, die ‚durch Bescheid‘ sagt, aber im Eingang die Fassung BGBl. I Nr. 95/2004 nennen (vor der Novelle BGBl. I Nr. 154/2004, die ab 1. 1. 2005 den Bescheid einführt;
Übergangsrecht § 34 Abs 4 und 5 BStG 1971): zusammen 103 `ja`; 58 sind `offen` (56 vor 1994, 2 Aufhebungen ohne Eingang). Ein `nein` kommt nicht vor. Die 19 sind genau die Verordnungen im Bundesgesetzblatt ab 2005. -/
theorem form_wie_fassung_daten :
    zaehle daten (formWieFassung rechtsgrundlagen) ja = 103 ∧ zaehle daten (formWieFassung rechtsgrundlagen) nein = 0 ∧ zaehle daten (formWieFassung rechtsgrundlagen) offen = 58 ∧
    (daten.filter fun v => imBund v && seit2005 v).all (fun v => formWieFassung rechtsgrundlagen v == ja) = true ∧
    (daten.filter fun v => imBund v && seit2005 v).all (fun v => v.grundlage.any fun g => match g.fassung with | some f => f.jahr < 2005 | none => false) = true ∧
    (daten.filter fun v => imBund v && seit2005 v).length = 19 ∧
    (daten.filter fun v => imBund v && seit2005 v).all (fun v => match v.fundstelle with | .bgbl b => 2005 ≤ b.jahr && b.jahr ≤ 2009 | _ => false) = true ∧
    (daten.filter fun v => vor1994 v && formWieFassung rechtsgrundlagen v == offen).length = 56 := by decide +kernel

/-- **Konsistenz (Gesetzblatt):** Jede Verordnung steht im Gesetzblatt, das zur verordnenden Stelle passt (Bundesminister: BGBl., vor 1997 ohne Teil, ab 1997 Teil II; Landesregierung: LGBl.): 161 `ja`. -/
theorem fundstelle_passt_daten :
    zaehle daten fundstellePasst ja = 161 ∧ zaehle daten fundstellePasst nein = 0 ∧ zaehle daten fundstellePasst offen = 0 := by decide +kernel

/-! ## Eingang -/

/-- **Hinweis (Eingang nennt die Ermächtigung):** 151 Eingänge nennen § 4 Abs 1 BStG 1971 beziehungsweise § 4 Abs 5 und 6 Bgld. StrG 2005; drei nennen stattdessen § 1 Abs 1 BStG 1971 (`nein`: BGBl. Nr. 689/1993 für die Bundesstraßen in Graz, BGBl. II Nr. 284/2001 für die in Wien, BGBl. II Nr. 261/2004 für die A 14 in Vorarlberg; auffällig, andere Norm);
vier nennen § 4 mit anderem Absatz (`offen`: Abs 6 oder Abs 8 und 2, in den Fassungen bis 2004 Umlegung und Ausbau), drei haben keinen Eingang (die Aufhebungsverordnungen, `offen`). -/
theorem eingang_wie_norm_daten :
    zaehle daten eingangWieNorm ja = 151 ∧ zaehle daten eingangWieNorm nein = 3 ∧ zaehle daten eingangWieNorm offen = 7 ∧
    stellen daten eingangWieNorm nein = [alt 689 1993, zwei 284 2001, zwei 261 2004] ∧
    (daten.filter fun v => v.grundlage.isNone).length = 3 := by decide +kernel

/-- **Konsistenz (Fassung des Gesetzes im Eingang):** 155 Eingänge nennen eine Fassung, die nicht nach der Verordnung liegt; bei 6 nennt der Eingang keine (drei Aufhebungsverordnungen ohne Eingang, drei Eingänge ohne ‚in der Fassung‘). Ein `nein` kommt nicht vor. -/
theorem eingang_fassung_daten :
    zaehle daten eingangFassungNichtSpaeter ja = 155 ∧ zaehle daten eingangFassungNichtSpaeter nein = 0 ∧ zaehle daten eingangFassungNichtSpaeter offen = 6 := by decide +kernel

/-- Der Eingang nennt das Umweltverträglichkeitsprüfungsgesetz bei 47 Verordnungen; 149 stützen sich auf das Bundesstraßengesetz 1971 (je nach Zählweise), 9 auf das Burgenländische Straßengesetz 2005, 3 haben keinen Eingang. -/
theorem eingang_zaehlt :
    (daten.filter fun v => v.grundlage.any (·.uvp)).length = 47 ∧ (daten.filter fun v => v.grundlage.any (·.gesetz == .bstg1971)).length = 149 ∧
    (daten.filter fun v => v.grundlage.any (·.gesetz == .bgldStrG2005)).length = 9 ∧
    (daten.filter fun v => v.grundlage.any (·.gesetz == .bgldStrG2005)).all imLand = true := by decide +kernel

/-! ## Straße -/

/-- **Hinweis (Straße im Verzeichnis):** 122 Verordnungen nennen nur Autobahnen und Schnellstraßen, die heute im Verzeichnis 1 oder 2 stehen (die Straße ist die des Kurztitels, wo Langtitel und Wortlaut widersprechen, die des Langtitels); eine nennt die A 15 (BGBl. Nr. 396/1988, Aufhebung der Verordnungen für die Bodensee Autobahn), die dort nicht mehr steht
(`nein`, auffällig; das Verzeichnis der Fassung am Tag der Verordnung ist nicht gelesen); 38 nennen keine Autobahn und keine Schnellstraße (`offen`). -/
theorem strasse_im_verzeichnis_daten :
    zaehle daten (strasseImVerzeichnis verzeichnis) ja = 122 ∧ zaehle daten (strasseImVerzeichnis verzeichnis) nein = 1 ∧ zaehle daten (strasseImVerzeichnis verzeichnis) offen = 38 ∧
    stellen daten (strasseImVerzeichnis verzeichnis) nein = [alt 396 1988] ∧
    (vo (zwei 366 2005)).strassenGelten = [⟨.autobahn, 25, ""⟩] ∧ (vo (alt 395 1990)).strassenGelten = [⟨.autobahn, 21, ""⟩] := by decide +kernel

/-- **Hinweis (Kurztitel und Langtitel):** Bei 156 Verordnungen steht jede Straße des Kurztitels auch im Langtitel; bei zwei nicht (`nein`: BGBl. Nr. 395/1990 mit A 22 Korneuburg im Kurztitel gegen A 21 Alland im Langtitel und Wortlaut; BGBl. II Nr. 366/2005, A 23 Südosttangente gegen A 25 Weißkirchen; beide Kandidaten für Fehler des RIS, die Straße
gilt nach dem Langtitel, `strassenGelten`); 3 sind `offen` (der Kurztitel nennt keine Straße). -/
theorem strasse_im_langtitel_daten :
    zaehle daten strasseImLangtitel ja = 156 ∧ zaehle daten strasseImLangtitel nein = 2 ∧ zaehle daten strasseImLangtitel offen = 3 ∧
    stellen daten strasseImLangtitel nein = [alt 395 1990, zwei 366 2005] := by decide +kernel

/-- **Konsistenz (Hinweis auf den Widerspruch):** Beide Verordnungen, bei denen Kurztitel und Langtitel in der Straße widersprechen, tragen den `titelHinweis` (`ja`); die übrigen 159 sind `offen` (kein Widerspruch). Dazu trägt ihn die Verordnung mit dem fremden Kurztitel im RIS (BGBl. II Nr. 446/2004) und die mit dem anderen Ort im Kurztitel
(BGBl. Nr. 546/1994); mehr als diese vier Verordnungen haben keinen. -/
theorem widerspruch_gemeldet_daten :
    zaehle daten widerspruchGemeldet ja = 2 ∧ zaehle daten widerspruchGemeldet nein = 0 ∧ zaehle daten widerspruchGemeldet offen = 159 ∧
    (daten.filter (·.titelHinweis.isSome)).map (·.fundstelle) = [alt 395 1990, alt 546 1994, zwei 446 2004, zwei 366 2005] := by decide +kernel

/-- Die Straßen der Kurztitel: 98 Verordnungen nennen eine Autobahn, 27 eine Schnellstraße, 50 eine Bundesstraße B und 3 eine Landesstraße L (mehrere Arten möglich); 30 nennen mehr als eine Straße. -/
theorem strassen_zaehlt :
    (daten.filter fun v => v.strassen.any (·.art == .autobahn)).length = 98 ∧ (daten.filter fun v => v.strassen.any (·.art == .schnellstrasse)).length = 27 ∧
    (daten.filter fun v => v.strassen.any (·.art == .bundesstrasse)).length = 50 ∧ (daten.filter fun v => v.strassen.any (·.art == .landesstrasse)).length = 3 ∧
    (daten.filter fun v => v.strassen.length > 1).length = 30 := by decide +kernel

/-- Die Gemeinden: 152 Verordnungen nennen im Titel oder Text mindestens eine; die Länder: 156 nennen mindestens eines. -/
theorem gemeinden_zaehlt :
    (daten.filter fun v => !v.gemeinden.isEmpty).length = 152 ∧ (daten.filter fun v => !v.laender.isEmpty).length = 156 := by decide +kernel

/-- **Hinweis (Datum der Verordnung):** 45 Verordnungen nennen im Langtitel den Tag, an dem sie erlassen wurden; keiner liegt nach dem Tag der Ausgabe des Stücks (`ja`); 116 Langtitel nennen kein Datum (`offen`: nicht gelesen). -/
theorem erlassen_vor_kundmachung_daten :
    zaehle daten erlassenVorKundmachung ja = 45 ∧ zaehle daten erlassenVorKundmachung nein = 0 ∧ zaehle daten erlassenVorKundmachung offen = 116 ∧
    (daten.filter (·.erlassen.isSome)).length = 45 := by decide +kernel

/-- **Hinweis (Gemeinde im Wortlaut):** Bei 149 Verordnungen steht jede Gemeinde (Karte der Webseite) im Langtitel oder im Wortlaut; bei drei nicht (`nein`: der Kurztitel des RIS schreibt die Gemeinde falsch: ‚Keniaten in Tirol‘ in BGBl. Nr. 757/1990, ‚Wels-Siezenheim‘ in BGBl. Nr. 593/1993, ‚Prinzendorf‘ in BGBl. II Nr. 73/2002;
Kandidaten für Fehler des RIS, auf der Webseite als Abweichung geführt); 9 Verordnungen nennen keine Gemeinde (`offen`). -/
theorem gemeinde_im_wortlaut_daten :
    (daten.filter fun v => v.gemeinden.isEmpty).length = 9 := by decide +kernel

/-- Die Suche im Wortlaut ist für den Kernel teuer (er expandiert jede Zeichenkette); darum steht die Zahl der `ja` in drei Teilen: die ersten 54 Verordnungen der Daten (51 `ja`), die nächsten 54 (53) und die übrigen 53 (45), zusammen 149; die drei `nein` (BGBl. Nr. 757/1990 und 593/1993 im ersten Teil, BGBl. II Nr. 73/2002 im dritten) stehen bei den Teilen. -/
theorem gemeinde_im_wortlaut_teil1 :
    (daten.take 54).length = 54 ∧ zaehle (daten.take 54) gemeindeImWortlaut ja = 51 ∧
    stellen (daten.take 54) gemeindeImWortlaut nein = [alt 757 1990, alt 593 1993] := by decide +kernel

theorem gemeinde_im_wortlaut_teil2 :
    ((daten.drop 54).take 54).length = 54 ∧ zaehle ((daten.drop 54).take 54) gemeindeImWortlaut ja = 53 ∧
    stellen ((daten.drop 54).take 54) gemeindeImWortlaut nein = [] := by decide +kernel

theorem gemeinde_im_wortlaut_teil3 :
    (daten.drop 108).length = 53 ∧ zaehle (daten.drop 108) gemeindeImWortlaut ja = 45 ∧
    stellen (daten.drop 108) gemeindeImWortlaut nein = [zwei 73 2002] := by decide +kernel

/-! ## Aufhebungen -/

/-- **Konsistenz (Aufhebung):** 12 Verordnungen heben ältere Verordnungen auf (17 Aufhebungen, davon 4 ganz und 13 teilweise), jede aufgehobene ist älter; die übrigen 149 heben keine auf (`offen`). -/
theorem aufhebung_aelter_daten :
    zaehle daten aufhebungAelter ja = 12 ∧ zaehle daten aufhebungAelter nein = 0 ∧ zaehle daten aufhebungAelter offen = 149 ∧
    (daten.map fun v => v.ersetzt.length).foldl (· + ·) 0 = 17 ∧ ((daten.flatMap (·.ersetzt)).filter (·.teilweise)).length = 13 := by decide +kernel

/-- **Konsistenz (aufgehoben, nicht mehr im Bestand):** Keine **ganz** aufgehobene Verordnung steht noch im Bestand der 161: Zwei Verordnungen heben ganz auf (BGBl. Nr. 396/1988: drei Verordnungen der A 15; BGBl. II Nr. 284/2001: eine für Wien), keine der vier steht im Bestand. -/
theorem ersetzt_nicht_im_bestand_daten :
    zaehle daten (ersetztNichtImBestand daten) ja = 2 ∧ zaehle daten (ersetztNichtImBestand daten) nein = 0 ∧ zaehle daten (ersetztNichtImBestand daten) offen = 159 ∧
    stellen daten (ersetztNichtImBestand daten) ja = [alt 396 1988, zwei 284 2001] := by decide +kernel

/-- **Hinweis (Doppelgänger):** 67 Verordnungen haben genau einen Kilometerbereich im Wortlaut (‚zwischen km a und km b‘, ‚von km a bis km b‘, ohne Sätze über Aufhebungen); keine zwei Verordnungen derselben Straße nennen denselben Bereich ohne Aufhebung. 94 sind `offen` (kein oder mehrere Bereiche). -/
theorem abschnitt_einmal_daten :
    zaehle daten (abschnittEinmal daten) ja = 67 ∧ zaehle daten (abschnittEinmal daten) nein = 0 ∧ zaehle daten (abschnittEinmal daten) offen = 94 ∧
    (daten.filter (·.abschnittKm.isSome)).length = 67 := by decide +kernel

/-! ## Gegenproben an Mustervorlagen -/

/-- Zuständigkeit an den Grenzen der Fassungen und bei falscher Organart: Der Bundesminister für Verkehr, Innovation und Technologie ist ab 1. 4. 2002 nach § 4 BStG zuständig (`ja`), davor nennt § 4 den Bundesminister für wirtschaftliche Angelegenheiten, das Bundesministeriengesetz aber seit 1. 4. 2000 das Verkehrsressort (`ja`, auch vor dem 1. 4. 2002);
das Wirtschaftsressort ist nach dem 1. 4. 2002 weder nach § 4 noch nach dem Bundesministeriengesetz zuständig (`nein`). Vor dem 1. 1. 1994 gibt es keine Fassung von § 4, aber das Bundesministeriengesetz (ab 21. 2. 1986): Bauten und Technik bis 31. 3. 1987 (`ja`, danach `nein`), das Wirtschaftsressort bis 31. 3. 2000; vor dem 21. 2. 1986 weiß weder
das eine noch das andere etwas (`offen`). Ein Bundesminister, wo das Gesetz die Landesregierung nennt (und umgekehrt), ist `nein`; die Landesregierung ist ab dem 1. 10. 2005 zuständig, davor `offen`. -/
theorem organ_gegenproben :
    let wirtschaft : Option Organ := some (.bundesminister "wirtschaftliche Angelegenheiten")
    let bauten : Option Organ := some (.bundesminister "Bauten und Technik")
    organZustaendig rechtsgrundlagen muster = ja ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨2002, 4, 1⟩ } = ja ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨2002, 3, 31⟩ } = ja ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨2000, 4, 1⟩ } = ja ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨2000, 3, 31⟩ } = nein ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨2002, 3, 31⟩, organ := wirtschaft } = ja ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨2002, 4, 1⟩, organ := wirtschaft } = nein ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨2000, 3, 31⟩, organ := wirtschaft } = ja ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨1994, 1, 1⟩, organ := wirtschaft } = ja ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨1993, 12, 31⟩, organ := wirtschaft } = ja ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨1987, 4, 1⟩, organ := wirtschaft } = ja ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨1987, 3, 31⟩, organ := wirtschaft } = nein ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨1987, 3, 31⟩, organ := bauten } = ja ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨1986, 2, 21⟩, organ := bauten } = ja ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨1987, 4, 1⟩, organ := bauten } = nein ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨1986, 2, 20⟩, organ := bauten } = offen ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := some ⟨2005, 1, 1⟩ } = ja ∧
    organZustaendig rechtsgrundlagen { muster with ausgabe := none } = offen ∧ organZustaendig rechtsgrundlagen { muster with grundlage := none } = offen ∧
    organZustaendig rechtsgrundlagen { muster with organ := none } = offen ∧
    organZustaendig rechtsgrundlagen { muster with organ := some (.landesregierung "Burgenland") } = nein ∧
    organZustaendig rechtsgrundlagen { landMuster with organ := some (.bundesminister "Verkehr, Innovation und Technologie") } = nein ∧
    organZustaendig rechtsgrundlagen landMuster = ja ∧
    organZustaendig rechtsgrundlagen { landMuster with ausgabe := some ⟨2005, 10, 1⟩ } = ja ∧
    organZustaendig rechtsgrundlagen { landMuster with ausgabe := some ⟨2005, 9, 30⟩ } = offen ∧
    organZustaendig rechtsgrundlagen { landMuster with grundlage := none } = offen := by decide +kernel

/-- Form der Bestimmung an der Grenze 31. 12. 2004 / 1. 1. 2005: davor ‚durch Verordnung‘ (`ja`); danach ‚durch Bescheid‘, aber `ja`, wo der Eingang eine Fassung vor 2005 nennt (Übergangsrecht § 34 Abs 4 und 5 BStG 1971; die Fassung am Ende des Jahrgangs sagt ‚durch Verordnung‘), `offen`, wo er eine Fassung ab 2005 oder keine nennt oder
die Fassung für den Jahrgang fehlt (vor 1994); ohne Ausgabetag oder Eingang `offen`; die Landesverordnung liegt in der Fassung, die die Verordnung nennt. Ein `nein` liefert die Prüfung nicht. -/
theorem form_gegenproben :
    let fassungVon := fun (j : Nat) => some (Fundstelle.bgbl ⟨BglTeil.i, 50, j⟩)
    let mitFassung := fun (j : Option Nat) => some (⟨.bstg1971, [("4", [1])], j.bind fassungVon, false⟩ : Grundlage)
    formWieFassung rechtsgrundlagen muster = ja ∧
    formWieFassung rechtsgrundlagen { muster with ausgabe := some ⟨2004, 12, 31⟩ } = ja ∧
    formWieFassung rechtsgrundlagen { muster with ausgabe := some ⟨2005, 1, 1⟩ } = ja ∧
    formWieFassung rechtsgrundlagen { muster with ausgabe := some ⟨2005, 1, 1⟩, grundlage := mitFassung (some 2004) } = ja ∧
    formWieFassung rechtsgrundlagen { muster with ausgabe := some ⟨2005, 1, 1⟩, grundlage := mitFassung (some 2005) } = offen ∧
    formWieFassung rechtsgrundlagen { muster with ausgabe := some ⟨2005, 1, 1⟩, grundlage := mitFassung (some 2006) } = offen ∧
    formWieFassung rechtsgrundlagen { muster with ausgabe := some ⟨2005, 1, 1⟩, grundlage := mitFassung (some 1993) } = offen ∧
    formWieFassung rechtsgrundlagen { muster with ausgabe := some ⟨2005, 1, 1⟩, grundlage := mitFassung none } = offen ∧
    formWieFassung rechtsgrundlagen { muster with ausgabe := some ⟨2021, 7, 28⟩ } = ja ∧ formWieFassung rechtsgrundlagen { muster with ausgabe := some ⟨1994, 1, 1⟩ } = ja ∧
    formWieFassung rechtsgrundlagen { muster with ausgabe := some ⟨1993, 12, 31⟩ } = offen ∧ formWieFassung rechtsgrundlagen { muster with ausgabe := none } = offen ∧
    formWieFassung rechtsgrundlagen { muster with grundlage := none } = offen ∧ formWieFassung rechtsgrundlagen landMuster = ja ∧
    formWieFassung { rechtsgrundlagen with bgld := [] } landMuster = offen ∧
    (rechtsgrundlagen.bstg.find? (·.nor == "NOR40059877")).map (·.formVerordnung) = some nein ∧ (rechtsgrundlagen.bstg.find? (·.nor == "NOR40028890")).map (·.formVerordnung) = some ja ∧
    (⟨"N", ⟨2000, 1, 1⟩, none, none, none⟩ : Fassung).formVerordnung = offen := by decide +kernel

/-- Inkrafttreten (BGBlG 1985, Bundesgesetzblatt 1996, BGBlG 2004) und Kundmachung: Die Folgetag-Regel gilt ab 24. 5. 1985 (davor `offen`: das RIS führt keine Fassung), über die Grenzen 31. 12. 1996 / 1. 1. 1997 und 31. 12. 2003 / 1. 1. 2004; mit Tag im Wortlaut entscheidet dieser; der Folgetag über Monats- und Jahresgrenzen;
Landesrecht ist ohne Tag `offen`. -/
theorem inkraft_gegenproben :
    let ab := fun (a : Datum) (i : Datum) => inkraftStimmt rechtsgrundlagen { muster with fundstelle := zwei 10 2004, ausgabe := some a, inkraft := i }
    inkraftStimmt rechtsgrundlagen muster = ja ∧
    ab ⟨2004, 6, 10⟩ ⟨2004, 6, 11⟩ = ja ∧ ab ⟨2004, 6, 10⟩ ⟨2004, 6, 10⟩ = nein ∧ ab ⟨2004, 6, 10⟩ ⟨2004, 6, 12⟩ = nein ∧
    ab ⟨2004, 12, 31⟩ ⟨2005, 1, 1⟩ = ja ∧ ab ⟨2004, 2, 29⟩ ⟨2004, 3, 1⟩ = ja ∧
    ab ⟨2004, 1, 1⟩ ⟨2004, 1, 2⟩ = ja ∧ ab ⟨2003, 12, 31⟩ ⟨2004, 1, 1⟩ = ja ∧ ab ⟨2003, 12, 31⟩ ⟨2004, 1, 2⟩ = nein ∧
    ab ⟨1997, 1, 1⟩ ⟨1997, 1, 2⟩ = ja ∧ ab ⟨1996, 12, 31⟩ ⟨1997, 1, 1⟩ = ja ∧ ab ⟨1996, 12, 31⟩ ⟨1996, 12, 31⟩ = nein ∧
    ab ⟨1987, 2, 4⟩ ⟨1987, 2, 5⟩ = ja ∧ ab ⟨1987, 2, 4⟩ ⟨1987, 2, 10⟩ = nein ∧
    ab ⟨1985, 5, 24⟩ ⟨1985, 5, 25⟩ = ja ∧ ab ⟨1985, 5, 23⟩ ⟨1985, 5, 24⟩ = offen ∧
    inkraftStimmt rechtsgrundlagen { muster with fundstelle := zwei 10 2004, ausgabe := none } = offen ∧
    inkraftStimmt rechtsgrundlagen { muster with inkraftText := some ⟨2003, 7, 1⟩, inkraft := ⟨2003, 7, 1⟩ } = ja ∧
    inkraftStimmt rechtsgrundlagen { muster with inkraftText := some ⟨2003, 7, 1⟩ } = nein ∧
    inkraftStimmt rechtsgrundlagen landMuster = offen ∧ inkraftStimmt rechtsgrundlagen { landMuster with inkraftText := some ⟨2010, 3, 6⟩ } = ja ∧
    inkraftStimmt rechtsgrundlagen { landMuster with inkraftText := some ⟨2010, 3, 7⟩ } = nein ∧
    inkraftNachKundmachung muster = ja ∧ inkraftNachKundmachung { muster with inkraft := ⟨2003, 6, 10⟩ } = nein ∧
    inkraftNachKundmachung { muster with inkraft := ⟨2003, 6, 9⟩ } = nein ∧ inkraftNachKundmachung { muster with inkraft := ⟨2003, 7, 1⟩ } = ja ∧
    inkraftNachKundmachung { muster with ausgabe := none } = offen := by decide +kernel

/-- Das Gesetzblatt passt zur verordnenden Stelle: vor 1997 ohne Teil, ab 1997 Teil II (Teil I oder III `nein`); ein Bundesminister im Landesgesetzblatt und eine Landesregierung im Bundesgesetzblatt `nein`; ohne verordnende Stelle `offen`. -/
theorem fundstelle_gegenproben :
    fundstellePasst muster = ja ∧ fundstellePasst { muster with fundstelle := alt 100 1996 } = ja ∧ fundstellePasst { muster with fundstelle := alt 100 1997 } = nein ∧
    fundstellePasst { muster with fundstelle := zwei 100 1996 } = nein ∧ fundstellePasst { muster with fundstelle := zwei 100 1997 } = ja ∧
    fundstellePasst { muster with fundstelle := .bgbl ⟨BglTeil.i, 100, 2003⟩ } = nein ∧ fundstellePasst { muster with fundstelle := .bgbl ⟨BglTeil.iii, 100, 2003⟩ } = nein ∧
    fundstellePasst { muster with fundstelle := .lgbl 5 2010 } = nein ∧ fundstellePasst landMuster = ja ∧
    fundstellePasst { landMuster with fundstelle := zwei 5 2010 } = nein ∧ fundstellePasst { muster with organ := none } = offen := by decide +kernel

/-- Der Eingang nennt die Ermächtigung: § 4 Abs 1 (auch neben anderen Paragraphen) `ja`; § 4 mit anderem Absatz `offen`; kein § 4 `nein`; beim Burgenland § 4 Abs 5 und 6 beide verlangt, nur einer oder ein anderer Absatz `offen`, ein anderer Paragraph `nein`; ohne Eingang `offen`. -/
theorem eingang_gegenproben :
    eingangWieNorm muster = ja ∧
    eingangWieNorm { muster with grundlage := some ⟨.bstg1971, [("4", [6])], none, false⟩ } = offen ∧
    eingangWieNorm { muster with grundlage := some ⟨.bstg1971, [("4", [8, 2])], none, false⟩ } = offen ∧
    eingangWieNorm { muster with grundlage := some ⟨.bstg1971, [("4", [8, 1])], none, false⟩ } = ja ∧
    eingangWieNorm { muster with grundlage := some ⟨.bstg1971, [("1", [1])], none, false⟩ } = nein ∧
    eingangWieNorm { muster with grundlage := some ⟨.bstg1971, [], none, false⟩ } = nein ∧
    eingangWieNorm { muster with grundlage := some ⟨.bstg1971, [("1", [1]), ("4", [1])], none, false⟩ } = ja ∧
    eingangWieNorm { muster with grundlage := none } = offen ∧
    eingangWieNorm landMuster = ja ∧
    eingangWieNorm { landMuster with grundlage := some ⟨.bgldStrG2005, [("4", [5])], none, false⟩ } = offen ∧
    eingangWieNorm { landMuster with grundlage := some ⟨.bgldStrG2005, [("4", [6])], none, false⟩ } = offen ∧
    eingangWieNorm { landMuster with grundlage := some ⟨.bgldStrG2005, [("3", [5, 6])], none, false⟩ } = nein ∧
    eingangFassungNichtSpaeter muster = ja ∧
    eingangFassungNichtSpaeter { muster with grundlage := some ⟨.bstg1971, [("4", [1])], some (.bgbl ⟨BglTeil.i, 10, 2003⟩), false⟩ } = ja ∧
    eingangFassungNichtSpaeter { muster with grundlage := some ⟨.bstg1971, [("4", [1])], some (.bgbl ⟨BglTeil.i, 10, 2004⟩), false⟩ } = nein ∧
    eingangFassungNichtSpaeter { muster with grundlage := some ⟨.bstg1971, [("4", [1])], none, false⟩ } = offen ∧
    eingangFassungNichtSpaeter { muster with grundlage := none } = offen ∧
    eingangFassungNichtSpaeter { landMuster with grundlage := some ⟨.bgldStrG2005, [("4", [5, 6])], some (.lgbl 3 2011), false⟩ } = nein ∧
    eingangFassungNichtSpaeter { landMuster with grundlage := some ⟨.bgldStrG2005, [("4", [5, 6])], some (.lgbl 3 2010), false⟩ } = ja := by decide +kernel

/-- Straße im Verzeichnis: Autobahn und Schnellstraße im Verzeichnis `ja` (auch die A 23), eine nicht darin (die A 15) `nein` (auch wenn eine andere darin steht), B- und L-Straßen sowie keine Straße `offen`, eine B-Straße neben einer Autobahn im Verzeichnis ändert nichts; der Buchstabe (‚S 5a‘) zählt für das Verzeichnis nicht.
Kurztitel und Langtitel: `ja` bei Teilmenge, `nein` bei fehlender Straße, `offen` ohne Straße in einem der beiden; die geltende Straße ist die des Kurztitels, nur bei Widerspruch die des Langtitels, und das Verzeichnis prüft sie. -/
theorem strasse_gegenproben :
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.autobahn, 2, ""⟩], strassenLangtitel := [⟨.autobahn, 2, ""⟩] } = ja ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.autobahn, 23, ""⟩], strassenLangtitel := [⟨.autobahn, 23, ""⟩] } = ja ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.autobahn, 15, ""⟩], strassenLangtitel := [⟨.autobahn, 15, ""⟩] } = nein ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.autobahn, 24, ""⟩], strassenLangtitel := [⟨.autobahn, 24, ""⟩] } = nein ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.autobahn, 2, ""⟩, ⟨.autobahn, 15, ""⟩], strassenLangtitel := [⟨.autobahn, 2, ""⟩, ⟨.autobahn, 15, ""⟩] } = nein ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.schnellstrasse, 1, ""⟩, ⟨.bundesstrasse, 3, ""⟩], strassenLangtitel := [⟨.schnellstrasse, 1, ""⟩, ⟨.bundesstrasse, 3, ""⟩] } = ja ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.schnellstrasse, 1, ""⟩, ⟨.bundesstrasse, 3, ""⟩, ⟨.autobahn, 15, ""⟩], strassenLangtitel := [⟨.schnellstrasse, 1, ""⟩, ⟨.bundesstrasse, 3, ""⟩, ⟨.autobahn, 15, ""⟩] } = nein ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.bundesstrasse, 70, "b"⟩], strassenLangtitel := [⟨.bundesstrasse, 70, "b"⟩] } = offen ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.landesstrasse, 274, ""⟩], strassenLangtitel := [⟨.landesstrasse, 274, ""⟩] } = offen ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [], strassenLangtitel := [] } = offen ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.schnellstrasse, 5, "a"⟩], strassenLangtitel := [⟨.schnellstrasse, 5, "a"⟩] } = ja ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.autobahn, 1, ""⟩], strassenLangtitel := [⟨.autobahn, 1, ""⟩] } = ja ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.schnellstrasse, 1, ""⟩], strassenLangtitel := [⟨.schnellstrasse, 1, ""⟩] } = ja ∧
    strasseImVerzeichnis [⟨.autobahn, 2, ""⟩] { muster with strassen := [⟨.schnellstrasse, 2, ""⟩], strassenLangtitel := [⟨.schnellstrasse, 2, ""⟩] } = nein ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.autobahn, 15, ""⟩], strassenLangtitel := [⟨.autobahn, 2, ""⟩] } = ja ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.autobahn, 2, ""⟩], strassenLangtitel := [⟨.autobahn, 15, ""⟩] } = nein ∧
    strasseImVerzeichnis verzeichnis { muster with strassen := [⟨.autobahn, 15, ""⟩], strassenLangtitel := [] } = nein ∧
    strasseImLangtitel muster = ja ∧ strasseImLangtitel { muster with strassenLangtitel := [⟨.autobahn, 9, ""⟩, ⟨.autobahn, 2, ""⟩] } = ja ∧
    strasseImLangtitel { muster with strassenLangtitel := [⟨.autobahn, 2, ""⟩] } = nein ∧
    strasseImLangtitel { muster with strassenLangtitel := [⟨.autobahn, 9, "a"⟩] } = nein ∧
    strasseImLangtitel { muster with strassen := [⟨.autobahn, 9, ""⟩, ⟨.autobahn, 2, ""⟩] } = nein ∧
    strasseImLangtitel { muster with strassen := [] } = offen ∧ strasseImLangtitel { muster with strassenLangtitel := [] } = offen ∧
    muster.strassenGelten = [⟨.autobahn, 9, ""⟩] ∧ ({ muster with strassenLangtitel := [⟨.autobahn, 2, ""⟩] } : Verordnung).strassenGelten = [⟨.autobahn, 2, ""⟩] ∧
    ({ muster with strassenLangtitel := [] } : Verordnung).strassenGelten = [⟨.autobahn, 9, ""⟩] ∧
    ({ muster with strassenLangtitel := [⟨.autobahn, 9, ""⟩, ⟨.autobahn, 2, ""⟩] } : Verordnung).strassenGelten = [⟨.autobahn, 9, ""⟩] ∧
    ({ muster with strassen := [] } : Verordnung).strassenGelten = [] := by decide +kernel

/-- Datum, Wortlaut und Hinweis: ‚erlassen‘ am Tag der Ausgabe oder davor `ja`, einen Tag danach `nein`, ohne Datum oder Ausgabetag `offen`; die Gemeinde im Langtitel, im ersten oder in einem weiteren Dokument des Wortlauts `ja`, in keinem `nein`, bei einer unter mehreren fehlenden `nein`, ohne Gemeinde `offen`;
der Hinweis auf den Widerspruch: wo die Straße des Kurztitels im Langtitel fehlt, ist er nötig (`ja`, wenn da, `nein`, wenn nicht), sonst `offen`. -/
theorem titel_gegenproben :
    erlassenVorKundmachung muster = offen ∧
    erlassenVorKundmachung { muster with erlassen := some ⟨2003, 6, 10⟩ } = ja ∧ erlassenVorKundmachung { muster with erlassen := some ⟨2003, 6, 9⟩ } = ja ∧
    erlassenVorKundmachung { muster with erlassen := some ⟨2003, 6, 11⟩ } = nein ∧ erlassenVorKundmachung { muster with erlassen := some ⟨2004, 1, 1⟩ } = nein ∧
    erlassenVorKundmachung { muster with erlassen := some ⟨2003, 6, 9⟩, ausgabe := none } = offen ∧
    let m : Verordnung := { muster with langtitel := "Verordnung betreffend die Gemeinde Murau", verlauf := some "Im Gebiet von Spielberg wird bestimmt.", wortlautWeitere := ["Die Stadt Zeltweg"] }
    gemeindeImWortlaut { m with gemeinden := ["Murau"] } = ja ∧ gemeindeImWortlaut { m with gemeinden := ["Spielberg"] } = ja ∧ gemeindeImWortlaut { m with gemeinden := ["Zeltweg"] } = ja ∧
    gemeindeImWortlaut { m with gemeinden := ["Murau", "Spielberg", "Zeltweg"] } = ja ∧ gemeindeImWortlaut { m with gemeinden := ["Knittelfeld"] } = nein ∧
    gemeindeImWortlaut { m with gemeinden := ["Murau", "Knittelfeld"] } = nein ∧ gemeindeImWortlaut { m with gemeinden := ["Murauu"] } = nein ∧ gemeindeImWortlaut { m with gemeinden := ["urau"] } = ja ∧
    gemeindeImWortlaut { m with gemeinden := [] } = offen ∧ gemeindeImWortlaut { m with gemeinden := ["Murau"], langtitel := "", verlauf := none, wortlautWeitere := [] } = nein ∧
    gemeindeImWortlaut { m with gemeinden := [""] } = ja ∧ teilVon [] [] = true ∧ teilVon ['a'] [] = false ∧ teilVon ['a'] ['b', 'a'] = true ∧ teilVon ['a', 'b'] ['a'] = false ∧
    widerspruchGemeldet muster = offen ∧
    widerspruchGemeldet { muster with strassenLangtitel := [⟨.autobahn, 2, ""⟩] } = nein ∧
    widerspruchGemeldet { muster with strassenLangtitel := [⟨.autobahn, 2, ""⟩], titelHinweis := some "Widerspruch" } = ja ∧
    widerspruchGemeldet { muster with titelHinweis := some "Hinweis ohne Widerspruch" } = offen := by decide +kernel

/-- Aufhebungen: Die aufgehobene Verordnung ist älter (früherer Jahrgang oder kleinere Nummer im selben Teil und Jahrgang) `ja`; dieselbe, spätere oder jüngere Jahrgänge `nein`; im selben Jahrgang in einem anderen Teil oder Gesetzblatt `offen`; keine Aufhebung `offen`; im Landesgesetzblatt gilt die kleinere Nummer im selben Jahr.
Eine ganz aufgehobene Verordnung im Bestand `nein`, eine teilweise aufgehobene im Bestand zählt nicht (der Satz ist dann `offen`), eine nicht im Bestand `ja`. -/
theorem aufhebung_gegenproben :
    aufhebungAelter muster = offen ∧
    aufhebungAelter { muster with ersetzt := [⟨zwei 9 2003, none, false⟩] } = ja ∧
    aufhebungAelter { muster with ersetzt := [⟨alt 999 1996, none, false⟩] } = ja ∧
    aufhebungAelter { muster with ersetzt := [⟨zwei 10 2003, none, false⟩] } = nein ∧
    aufhebungAelter { muster with ersetzt := [⟨zwei 11 2003, none, true⟩] } = nein ∧
    aufhebungAelter { muster with ersetzt := [⟨zwei 5 2004, none, false⟩] } = nein ∧
    aufhebungAelter { muster with ersetzt := [⟨.bgbl ⟨BglTeil.i, 99, 2003⟩, none, false⟩] } = offen ∧
    aufhebungAelter { muster with ersetzt := [⟨.lgbl 99 2003, none, false⟩] } = offen ∧
    aufhebungAelter { muster with ersetzt := [⟨zwei 9 2003, none, false⟩, ⟨zwei 11 2003, none, false⟩] } = nein ∧
    aufhebungAelter { muster with ersetzt := [⟨alt 200 1996, none, false⟩, ⟨zwei 9 2003, none, true⟩] } = ja ∧
    aufhebungAelter { landMuster with ersetzt := [⟨.lgbl 4 2010, none, false⟩] } = ja ∧
    aufhebungAelter { landMuster with ersetzt := [⟨.lgbl 5 2010, none, false⟩] } = nein ∧
    aufhebungAelter { landMuster with ersetzt := [⟨.lgbl 6 2010, none, false⟩] } = nein ∧
    aufhebungAelter { landMuster with ersetzt := [⟨.lgbl 99 2009, none, false⟩] } = ja ∧
    ersetztNichtImBestand [muster] muster = offen ∧
    ersetztNichtImBestand [muster, { landMuster with ersetzt := [⟨muster.fundstelle, none, false⟩] }] { landMuster with ersetzt := [⟨muster.fundstelle, none, false⟩] } = nein ∧
    ersetztNichtImBestand [{ landMuster with ersetzt := [⟨muster.fundstelle, none, false⟩] }] { landMuster with ersetzt := [⟨muster.fundstelle, none, false⟩] } = ja ∧
    ersetztNichtImBestand [muster, { landMuster with ersetzt := [⟨muster.fundstelle, none, true⟩] }] { landMuster with ersetzt := [⟨muster.fundstelle, none, true⟩] } = offen ∧
    ersetztNichtImBestand [muster, { landMuster with ersetzt := [⟨muster.fundstelle, none, true⟩, ⟨alt 5 1990, none, false⟩] }]
      { landMuster with ersetzt := [⟨muster.fundstelle, none, true⟩, ⟨alt 5 1990, none, false⟩] } = ja := by decide +kernel

/-- Doppelgänger: Zwei Verordnungen derselben Straße mit demselben Kilometerbereich, von denen keine die andere aufhebt, sind `nein` (beide); hebt die spätere die frühere auf (ganz oder teilweise) oder umgekehrt, `ja`; bei verschiedenem Bereich oder verschiedener Straße `ja`; ohne Bereich oder ohne Straße `offen`. -/
theorem abschnitt_gegenproben :
    let a : Verordnung := { muster with abschnittKm := some ("1,0", "3,0") }
    let b : Verordnung := { a with fundstelle := zwei 11 2003, gesetzesnummer := "3" }
    abschnittEinmal [a] a = ja ∧ abschnittEinmal [a, b] a = nein ∧ abschnittEinmal [a, b] b = nein ∧
    abschnittEinmal [a, { b with abschnittKm := some ("1,0", "3,1") }] a = ja ∧
    abschnittEinmal [a, { b with strassen := [⟨.autobahn, 10, ""⟩], strassenLangtitel := [⟨.autobahn, 10, ""⟩] }] a = ja ∧
    abschnittEinmal [a, { b with strassen := [⟨.autobahn, 9, ""⟩, ⟨.autobahn, 10, ""⟩], strassenLangtitel := [⟨.autobahn, 9, ""⟩, ⟨.autobahn, 10, ""⟩] }] a = ja ∧
    abschnittEinmal [a, { b with ersetzt := [⟨a.fundstelle, none, true⟩] }] a = ja ∧
    abschnittEinmal [a, { b with ersetzt := [⟨a.fundstelle, none, false⟩] }] { b with ersetzt := [⟨a.fundstelle, none, false⟩] } = ja ∧
    abschnittEinmal [{ a with ersetzt := [⟨b.fundstelle, none, false⟩] }, b] { a with ersetzt := [⟨b.fundstelle, none, false⟩] } = ja ∧
    abschnittEinmal [muster] muster = offen ∧ abschnittEinmal [{ a with strassen := [], strassenLangtitel := [] }] { a with strassen := [], strassenLangtitel := [] } = offen := by decide +kernel

/-! ## Gegenproben an erfundenen Fassungen -/

/-- Zusammenhang der Fassungen (`lueckenlos`) an erfundenen Listen: leer und eine offene Fassung sind lückenlos; eine einzelne Fassung mit Ende, eine Lücke (nur im ersten oder nur im zweiten Paar),
eine offene Fassung vor einer weiteren sind es nicht. Eine Fassung ohne Ressort oder ohne Form lässt die Zuständigkeit beziehungsweise die Form `offen`. -/
theorem fassungen_gegenproben :
    let f1 : Fassung := ⟨"a", ⟨2000, 1, 1⟩, some ⟨2000, 12, 31⟩, none, none⟩
    let f2 : Fassung := ⟨"b", ⟨2001, 1, 1⟩, some ⟨2001, 12, 31⟩, none, none⟩
    let f3 : Fassung := ⟨"c", ⟨2002, 1, 1⟩, none, none, none⟩
    lueckenlos [] = true ∧ lueckenlos [f3] = true ∧ lueckenlos [f1] = false ∧ lueckenlos [f1, f2, f3] = true ∧
    lueckenlos [f1, { f2 with von := ⟨2001, 1, 2⟩ }, f3] = false ∧ lueckenlos [f1, f2, { f3 with von := ⟨2002, 1, 5⟩ }] = false ∧
    lueckenlos [f3, { f3 with von := ⟨2003, 1, 1⟩ }] = false ∧
    let ohneRessort : Rechtsgrundlagen := { rechtsgrundlagen with bstg := [⟨"N", ⟨1994, 1, 1⟩, none, none, some .verordnung⟩], bmg := [] }
    let ohneForm : Rechtsgrundlagen := { rechtsgrundlagen with bstg := [⟨"N", ⟨1994, 1, 1⟩, none, some "wirtschaftliche Angelegenheiten", none⟩] }
    organZustaendig ohneRessort { muster with ausgabe := some ⟨1995, 1, 1⟩ } = offen ∧
    organZustaendig ohneForm { muster with ausgabe := some ⟨1995, 1, 1⟩, organ := some (.bundesminister "wirtschaftliche Angelegenheiten") } = ja ∧
    formWieFassung ohneRessort { muster with ausgabe := some ⟨1995, 1, 1⟩ } = ja ∧
    formWieFassung ohneForm { muster with ausgabe := some ⟨1995, 1, 1⟩ } = offen := by decide +kernel

/-- Zusammenhang der Fassungen (`aneinander`, wie `lueckenlos`, aber die letzte darf ein Ende haben) an erfundenen Listen: leer, eine und anschließende Fassungen sind es; eine Lücke im ersten oder im zweiten Paar
und eine offene Fassung vor einer weiteren sind es nicht. -/
theorem aneinander_gegenproben :
    let f1 : Fassung := ⟨"a", ⟨2000, 1, 1⟩, some ⟨2000, 12, 31⟩, none, none⟩
    let f2 : Fassung := ⟨"b", ⟨2001, 1, 1⟩, some ⟨2001, 12, 31⟩, none, none⟩
    let f3 : Fassung := ⟨"c", ⟨2002, 1, 1⟩, none, none, none⟩
    aneinander [] = true ∧ aneinander [f1] = true ∧ aneinander [f1, f2, f3] = true ∧ aneinander [f1, f2] = true ∧
    aneinander [f1, { f2 with von := ⟨2001, 1, 2⟩ }, f3] = false ∧ aneinander [f1, f2, { f3 with von := ⟨2002, 1, 5⟩ }] = false ∧
    aneinander [f3, { f3 with von := ⟨2003, 1, 1⟩ }] = false := by decide +kernel

/-- Form bei ‚Bescheid‘ (Übergangsrecht, § 34 Abs 4 und 5 BStG) an erfundenen Fassungen: Nennt der Eingang einen Jahrgang vor 2005 und galt an dessen letztem Tag (31. 12.) ‚durch Verordnung‘, ist es `ja`; Jahrgang 2005 oder früher mit
‚Bescheid‘ am letzten Tag, fehlende Fassung am letzten Tag und fehlende Angabe im Eingang sind `offen`. -/
theorem form_uebergang_gegenproben :
    let a : Fassung := ⟨"a", ⟨1994, 1, 1⟩, some ⟨2004, 12, 30⟩, none, some .bescheid⟩
    let b : Fassung := ⟨"b", ⟨2004, 12, 31⟩, some ⟨2004, 12, 31⟩, none, some .verordnung⟩
    let c : Fassung := ⟨"c", ⟨2005, 1, 1⟩, none, none, some .bescheid⟩
    let r : Rechtsgrundlagen := { rechtsgrundlagen with bstg := [a, b, c] }
    let eingang : Nat → Option Fundstelle := fun j => some (.bgbl ⟨BglTeil.i, 95, j⟩)
    let v : Nat → Verordnung := fun j => { muster with ausgabe := some ⟨2006, 6, 1⟩, grundlage := some ⟨.bstg1971, [("4", [1])], eingang j, false⟩ }
    formWieFassung r (v 2004) = ja ∧ formWieFassung r (v 2005) = offen ∧
    -- Jahrgang 2005, aber am letzten Tag noch ‚durch Verordnung‘ (Fassung P bis 31. 12. 2005, Q danach ‚Bescheid‘): trotzdem `offen`
    let p : Fassung := ⟨"p", ⟨1994, 1, 1⟩, some ⟨2005, 12, 31⟩, none, some .verordnung⟩
    let q : Fassung := ⟨"q", ⟨2006, 1, 1⟩, none, none, some .bescheid⟩
    formWieFassung { r with bstg := [p, q] } (v 2005) = offen ∧
    -- Jahrgang 2004, aber am letzten Tag ‚Bescheid‘: `offen`
    formWieFassung { r with bstg := [⟨"x", ⟨1994, 1, 1⟩, none, none, some .bescheid⟩] } (v 2004) = offen ∧
    -- keine Fassung am letzten Tag des Jahrgangs und kein Jahrgang im Eingang
    formWieFassung { r with bstg := [⟨"x", ⟨2005, 1, 1⟩, none, none, some .bescheid⟩] } (v 2004) = offen ∧
    formWieFassung r { (v 2004) with grundlage := some ⟨.bstg1971, [("4", [1])], none, false⟩ } = offen := by decide +kernel

/-! ## Handmutanten an den Daten -/

/-- Veränderungen an einer Verordnung der Daten schlagen auf die Prüfungen durch: Das Inkrafttreten von BGBl. II Nr. 6/2005 (die erste der 19 Verordnungen aus 2005 bis 2009) um einen Tag verschoben wird `nein`, der Ausgabetag von BGBl. II Nr. 366/2005 auf den Vortag gelegt macht das Inkrafttreten stimmig (`ja`) und beseitigt den Kandidaten,
das Ressort der Verordnung BGBl. II Nr. 6/2005 durch den Landeshauptmann (oder das Bauten-Ressort) ersetzt macht die Organart (oder das Ressort) falsch (`nein`), der Ausgabetag von BGBl. II Nr. 366/2005 auf den 31. 12. 1993 gelegt macht die Form `offen` und das Ressort unzuständig, die Straße einer alten Verordnung (BGBl. Nr. 38/1987) durch die A 15 ersetzt macht das Verzeichnis `nein`.
Ohne die Gemeinde einer Verordnung (BGBl. Nr. 38/1987, Wien) zählt die Ratsche `gemeinden_zaehlt` 151 statt 152; mit einer zweiten Verordnung gleicher Fundstelle sind es 162 und `bestand_zaehlt` bräche (`ohneDoppelteZahlen` liefert `false`). Das Datum der Verordnung ein Jahr nach der Ausgabe macht `erlassenVorKundmachung` `nein`, das Inkrafttreten einer alten Verordnung (BGBl. Nr. 38/1987) um fünf Tage verschoben `inkraftStimmt` `nein`,
die Gemeinde von BGBl. Nr. 395/1990 (Alland) durch eine aus dem falschen Kurztitel (Korneuburg und Leobendorf) ersetzt `gemeindeImWortlaut` `nein`, der gestrichene Hinweis `widerspruchGemeldet` `nein`. -/
theorem handmutanten_daten :
    let erste := ((daten.filter fun v => imBund v && seit2005 v).head?.map (·.fundstelle)).getD muster.fundstelle
    let d1 := aendere erste (fun v => { v with inkraft := Datum.folgetag v.inkraft }) daten
    zaehle d1 (inkraftStimmt rechtsgrundlagen) nein = 2 ∧ zaehle d1 inkraftNachKundmachung nein = 1 ∧
    let d2 := aendere (zwei 366 2005) (fun v => { v with ausgabe := some ⟨2005, 11, 7⟩ }) daten
    zaehle d2 (inkraftStimmt rechtsgrundlagen) nein = 0 ∧ zaehle d2 inkraftNachKundmachung nein = 0 ∧ zaehle d2 (inkraftStimmt rechtsgrundlagen) ja = 152 ∧
    let d3 := aendere erste (fun v => { v with organ := some (.landesregierung "Burgenland") }) daten
    zaehle d3 (organZustaendig rechtsgrundlagen) nein = 1 ∧ zaehle d3 fundstellePasst nein = 1 ∧
    let d10 := aendere erste (fun v => { v with organ := some (.bundesminister "Bauten und Technik") }) daten
    zaehle d10 (organZustaendig rechtsgrundlagen) nein = 1 ∧ zaehle d10 (organZustaendig rechtsgrundlagen) ja = 157 := by decide +kernel

/-- Handmutanten, Fortsetzung (je Teil ein Satz, der Kernel-Speicher reicht nicht für alle zugleich): Form und Ressort (Ausgabetag vor 1994), Straße und Langtitel. -/
theorem handmutanten_strasse :
    let d4 := aendere (zwei 366 2005) (fun v => { v with ausgabe := some ⟨1993, 12, 31⟩ }) daten
    zaehle d4 (formWieFassung rechtsgrundlagen) ja = 102 ∧ zaehle d4 (formWieFassung rechtsgrundlagen) offen = 59 ∧
    zaehle d4 (organZustaendig rechtsgrundlagen) ja = 157 ∧ zaehle d4 (organZustaendig rechtsgrundlagen) nein = 1 ∧
    let d5 := aendere (alt 38 1987) (fun v => { v with strassen := [⟨.autobahn, 15, ""⟩], strassenLangtitel := [⟨.autobahn, 15, ""⟩] }) daten
    zaehle d5 (strasseImVerzeichnis verzeichnis) nein = 2 ∧ zaehle d5 strasseImLangtitel nein = 2 ∧
    let d6 := aendere (alt 395 1990) (fun v => { v with strassenLangtitel := v.strassen }) daten
    zaehle d6 strasseImLangtitel nein = 1 ∧ zaehle d6 strasseImLangtitel ja = 157 ∧ zaehle d6 widerspruchGemeldet ja = 1 := by decide +kernel

/-- Handmutanten, Fortsetzung: Aufhebung, fehlende Gemeinde, doppelte Fundstelle, Datum der Verordnung. -/
theorem handmutanten_aufhebung :
    let d7 := aendere (alt 38 1987) (fun v => { v with ersetzt := [⟨alt 50 1988, none, false⟩] }) daten
    zaehle d7 aufhebungAelter nein = 1 ∧ zaehle d7 (ersetztNichtImBestand d7) nein = 1 ∧
    let d8 := aendere (alt 38 1987) (fun v => { v with gemeinden := [] }) daten
    (d8.filter fun v => !v.gemeinden.isEmpty).length = 151 ∧
    let d9 := daten ++ [{ muster with fundstelle := alt 38 1987 }]
    d9.length = 162 ∧ ohneDoppelteZahlen (d9.map (fundZahl ·.fundstelle)) = false ∧
    let d11 := aendere (alt 38 1987) (fun v => { v with erlassen := some ⟨1988, 1, 19⟩ }) daten
    zaehle d11 erlassenVorKundmachung nein = 1 ∧ zaehle d11 erlassenVorKundmachung ja = 44 := by decide +kernel

/-- Handmutanten, Fortsetzung: Inkrafttreten wie vor, gestrichener Hinweis. -/
theorem handmutanten_hinweis :
    let d12 := aendere (alt 38 1987) (fun v => { v with inkraft := ⟨1987, 2, 10⟩ }) daten
    zaehle d12 (inkraftStimmt rechtsgrundlagen) nein = 2 ∧
    let d14 := aendere (alt 395 1990) (fun v => { v with titelHinweis := none }) daten
    zaehle d14 widerspruchGemeldet nein = 1 := by decide +kernel

/-- Handmutanten, Fortsetzung: Die Gemeinde von BGBl. Nr. 395/1990 (Alland) durch eine aus dem falschen Kurztitel ersetzt macht `gemeindeImWortlaut` `nein` (im ersten Teil der Daten, siehe `gemeinde_im_wortlaut_teil1`: drei statt zwei `nein`; die Suche über alle Verordnungen ist für den Kernel zu teuer). -/
theorem handmutanten_gemeinde :
    let d13 := aendere (alt 395 1990) (fun v => { v with gemeinden := ["Korneuburg", "Leobendorf"] }) (daten.take 54)
    zaehle d13 gemeindeImWortlaut nein = 3 := by decide +kernel


end AustrianLawLean.Gruppen.Strassenverlauf
