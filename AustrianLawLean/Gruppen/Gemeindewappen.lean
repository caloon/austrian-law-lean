import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gruppe ‚Gemeindewappen und Gemeindefarben in Niederösterreich‘: Schema und Prüffunktionen

Gruppen kleiner Vorschriften formal erfassen (18. 12. 2026). Die Gruppe `gemeindewappen-noe` (Seite „Kleine Vorschriften“) besteht aus den Kundmachungen der NÖ Landesregierung
über die Verleihung eines Wappens und die Genehmigung der Gemeindefarben einer niederösterreichischen Gemeinde (Kurztitel meist ‚Wappen Gemeindefarben …‘). Jede Kundmachung nennt eine Gemeinde,
den Bescheid der Landesregierung (Tag und Rechtsgrundlage), die Beschreibung des Wappens und die Gemeindefarben (zwei Kundmachungen nur das Wappen, eine nur die Farben).

**Bestand.** Die Gruppe ist der Bestand des **konsolidierten Landesrechts Niederösterreich** im RIS (‚LrKons‘, Grundlage von `site/umfang.json`) mit diesen Kundmachungen: 326 mit dem Kurztitel ‚Wappen Gemeindefarben …‘ und
sieben mit anderem Kurztitel (‚Wappen Mistelbach‘ 1974, ‚Wappen Neustadtl an der Donau‘ 1977, ‚Gemeindefarben Aspang-Markt‘ 1982, ‚gebessertes Gemeindewappen Reichenau an der Rax‘ 2003 und die
Verleihungen für Hohenruppersdorf 2021, Groß-Enzersdorf 2023 und Glinzendorf 2025; sie stehen in der Regel der Gruppe unter `liste`). Das sind 333 Kundmachungen. Die Gruppe ist **keine vollständige Liste** der Wappenverleihungen in
Niederösterreich: Eine Gemeinde, deren Kundmachung das RIS nicht als eigene Vorschrift führt (etwa weil sie aufgehoben ist), fehlt; Rabenstein an der Pielach nennt ein Wappen von 1982, dessen Kundmachung nicht im Bestand steht (Hinweis `fruehereVorhanden`).

Das Schema ist starr: je Kundmachung die Fundstelle im Landesgesetzblatt (Loseblattfassung ‚LGBl. 1210/1-0‘ oder ‚LGBl. Nr. 55/2019‘), der Tag, den der Langtitel nennt (‚Kundmachung der NÖ Landesregierung vom …‘), der Tag des Bescheids laut Wortlaut,
der **Tag der Kundmachung** (der Ausgabetag des Landesgesetzblatts und, wo das RIS sie führt, die Stücknummer; für die Loseblatt-Kundmachungen aus der Abschrift des Landesgesetzblatts im RIS, Anwendung ‚LgblNO‘, für die Nummern ab 2015 aus ‚LgblAuth‘; nicht das Inkrafttreten im RIS), die Gemeinde und ihre Bezeichnung
(Gemeinde, Marktgemeinde, Stadtgemeinde), die Art des Wappenakts (verliehen, bestätigt, gebessert), die Rechtsgrundlage laut Eingang (Gemeindeordnung, Absatz des § 4), die Beschreibung des Wappens und die Gemeindefarben, beides wörtlich als Text
(keine Deutung und keine Abbildung). Die Instanzen stehen in `AustrianLawLean/Gruppen/GemeindewappenDaten.lean` (erzeugt von `tools/gruppen_formal.py`, nicht von Hand geändert), die Sätze über die ganze Liste in
`AustrianLawLean/Gruppen/GemeindewappenPruefung.lean`. Diese Datei hat nur Schema, die Fassungen der Rechtsgrundlage und die Prüffunktionen, damit die Daten sie importieren können.

Die Kundmachungen stehen nicht einzeln unter `stand/`; dort steht nur die Rechtsgrundlage mit ihren Fassungen (`stand/NOe-GemO-1973-20000105.json`, § 4 der NÖ Gemeindeordnung 1973).

**Fassungen von § 4 der NÖ Gemeindeordnung 1973** (Gesetzesnummer 20000105). Das konsolidierte Landesrecht (‚LrKons‘) führt § 4 **erst ab 1. 1. 2015** in Fassungen (Abfrage mit ‚Gesetzesnummer‘, ‚Abschnitt.Von‘/‚Abschnitt.Bis‘ und ‚Fassung.FassungVom‘, im RIS abgerufen am 18. 12. 2026;
für einen früheren Tag liefert es keine Fassung). Davor führt das RIS die Gemeindeordnung im **Altbestand des Landesgesetzblatts** (‚LgblNO‘, Loseblattfassung): als Gesamttext in den Stufen ‚1000-13‘ bis ‚1000-23‘, in denen § 4 **wortgleich** steht
(`LRNI_2007084` ausgegeben 25. 10. 2007, `LRNI_2009024`, `LRNI_2009085`, `LRNI_2009116`, `LRNI_2011066`, `LRNI_2012027`, `LRNI_2012028`, `LRNI_2012050`, `LRNI_2012128`, `LRNI_2013060` und `LRNI_2014039` ausgegeben 16. 5. 2014; die Stufen davor, 1973 bis 2007, führt das RIS nicht).
Die Fassung ab 25. 10. 2007 gilt hier vom Ausgabetag der Stufe 1000-13; bis 31. 12. 2014 gilt sie, weil das RIS zwischen Mai 2014 und Ende 2014 keine weitere Stufe führt (die Kundmachung LGBl. Nr. 108/2015 zitiert im Februar 2015 noch ‚LGBl. 1000-23‘) und die Fassung ab 1. 1. 2015 wortgleich ist.
Ob eine Stufe schon am Ausgabetag oder erst später in Kraft trat, ist nicht geprüft. Für jede Kundmachung gilt die Fassung am Tag des Bescheids (`Kundmachung.fassung`; die Landesregierung verleiht durch Bescheid, der Tag des Bescheids ist der Stichtag der Verleihungsnorm),
für den Eingang der Kundmachung die Fassung am Tag der Kundmachung (`Kundmachung.fassungKundmachung`). **Wo am Tag keine Fassung im RIS steht, sind die Rechtssätze `offen`, nie `nein`:** das sind die Kundmachungen mit Bescheid vor dem 25. 10. 2007 (rund 280)
sowie die auf Grund der NÖ Gemeindeordnung 1965, die das RIS gar nicht führt.

Zitate (Rechtsgrundlage; je Fassung die RIS-Dokumentnummer und die Geltung, Absätze 3 und 5 sind ausgelassen):

* **§ 4 NÖ Gemeindeordnung 1973 (`LRNI_2007084` bis `LRNI_2014039`, 25. 10. 2007 bis 31. 12. 2014):** „(1) Die Landesregierung kann Gemeinden auf Antrag des Gemeinderates das Recht zur Führung eines Wappens verleihen. Die Abbildung und Beschreibung des Wappens hat den Grundsätzen der Heraldik zu entsprechen; das Wappen ist in einer Wappenurkunde darzustellen. (2) Die Verleihung eines Gemeindewappens ist im Landesgesetzblatt kundzumachen. […] (4) Die dem Gemeinderat obliegende Festsetzung der Gemeindefarben bedarf der Genehmigung der Landesregierung. […]“
* **§ 4 NÖ Gemeindeordnung 1973 (`LNO40001669`, 1. 1. 2015 bis 19. 8. 2015, im Wortlaut wie die Stufen):** „(1) Die Landesregierung kann Gemeinden auf Antrag des Gemeinderates das Recht zur Führung eines Wappens verleihen. Die Abbildung und Beschreibung des Wappens hat den Grundsätzen der Heraldik zu entsprechen; das Wappen ist in einer Wappenurkunde darzustellen. (2) Die Verleihung eines Gemeindewappens ist im Landesgesetzblatt kundzumachen. […] (4) Die dem Gemeinderat obliegende Festsetzung der Gemeindefarben bedarf der Genehmigung der Landesregierung. […]“
* **§ 4 NÖ Gemeindeordnung 1973 (`LNO40015490`, in Kraft seit 20. 8. 2015):** „(1) Die Landesregierung kann Gemeinden auf Antrag des Gemeinderates das Recht zur Führung eines Wappens verleihen. Die Abbildung und Beschreibung des Wappens hat den Grundsätzen der Heraldik zu entsprechen. Es darf mit einem Wappen einer anderen Gebietskörperschaft nicht verwechselbar ähnlich sein. Das Wappen ist in einer Wappenurkunde darzustellen und die Verleihung im Landesgesetzblatt kundzumachen. (2) Die Festsetzung der Gemeindefarben obliegt dem Gemeinderat und bedarf der Genehmigung der Landesregierung. Die Gemeindefarben sind aus den Farben des Gemeindewappens abzuleiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Was die Normen nicht sagen.** Die Norm nennt keine Form des Verleihungsakts (die Kundmachungen sprechen von einem ‚Bescheid‘) und keine Frist; ob der Gemeinderat die Verleihung beantragt hat (‚auf Antrag des Gemeinderates‘), steht in keiner Kundmachung. Ein Wappen,
das der Heraldik entspricht und nicht verwechselbar ist (Fassung ab 20. 8. 2015), ist nicht Gegenstand eines Satzes; ebenso nicht, ob die Gemeindefarben aus dem Wappen abgeleitet sind (die Farben stehen als Text neben der Wappenbeschreibung, ohne Deutung).
Eine Kundmachung zu einem früheren Wappen oder früheren Gemeindefarben derselben Gemeinde ersetzt jene nicht ausdrücklich; der Hinweis `wappenGeltend` nennt sie ‚ersetzt‘, wenn eine spätere Kundmachung derselben Gemeinde ein Wappen (oder Farben) nennt.
Wann eine Kundmachung in Kraft tritt, regelt § 4 nicht; das RIS führt bei den meisten den Tag nach dem Ausgabetag (`inkraftFolgetag`), die Norm dafür ist hier nicht geprüft.

## Art der Sätze: was ein `nein` bedeutet

Nur wenige Sätze der Gruppe haben Rechtswert, und auch sie prüfen die **Gestalt der Kundmachung**, nicht die Voraussetzungen (Antrag des Gemeinderats, Heraldik); die Datei sagt bei jeder Prüfung, welche Art sie ist:

* **Rechtssatz** (Prüfung der Kundmachung an der Norm; `nein` hieße Verstoß, ein Kandidat): `wappenOrgan` (die Landesregierung nennt der Wortlaut als Organ der Verleihung, § 4 Abs 1 aller Fassungen) und `farbenGenehmigt` (der Wortlaut nennt die vom Gemeinderat festgesetzten Gemeindefarben als von der Landesregierung genehmigt,
  § 4 Abs 4 bis 19. 8. 2015, Abs 2 danach). Anwendbar nur, soweit am Tag des Bescheids eine Fassung im RIS steht, sonst `offen`. Beide kennen **kein `nein`**: Sie prüfen, ob die Landesregierung (und der Gemeinderat) im Wortlaut genannt ist (`ja`), und ein fehlendes Wort im Wortlaut ist Schweigen, kein Verstoß
  (`offen`). Alle Kundmachungen sind Kundmachungen **der** Landesregierung; die Sätze sind also nahe an einer Prüfung des Wortlauts gegen den Wortlaut und sagen wenig über die Rechtmäßigkeit.
* **Hinweis** (`nein` heißt: auffällig, kein Verstoß): der Eingang nennt einen anderen Absatz des § 4, als die Fassung hat (`eingangPasst`, für Wappen, Farben und Kundmachung mit der jeweils passenden Fassung), die Gemeinde gibt es unter diesem Namen heute nicht mehr (`gemeindeBesteht`), das im Wortlaut genannte
  frühere Wappen steht nicht im Bestand (`fruehereVorhanden`), eine spätere Kundmachung derselben Gemeinde ersetzt das Wappen oder die Farben (`wappenGeltend`, `farbenGeltend`; im Bestand **leer erfüllt**, siehe dort), der Name der Gemeinde im Wortlaut weicht vom Kurztitel ab (`gemeindeImTitel`),
  Titel und Wortlaut nennen verschiedene Arten des Wappenakts (`aktWieTitel`).
* **Konsistenz des Bestands** (`nein` heißt: Datenfehler oder Lücke im RIS; **keine Rechtssätze**, sondern Regressionsschutz des Erzeugers und Prüfung der RIS-Daten): der Tag im Langtitel liegt nicht vor dem Tag des Bescheids (`bescheidVorTitelTag`), das Inkrafttreten im RIS liegt nicht vor dem Bescheid
  (`inkraftNachBescheid`), die Kundmachung liegt nicht vor dem Bescheid (`bescheidVorKundmachung`), das Inkrafttreten im RIS ist der Tag nach dem Ausgabetag (`inkraftFolgetag`).

`offen` heißt in dieser Datei zweierlei: ‚nicht gelesen‘ (der Parser hat die Angabe nicht sicher gelesen oder das RIS hat sie nicht) und ‚nicht anwendbar‘ (für den Tag steht keine Fassung der Norm im RIS, es gibt kein Wappen oder keine Farben im Wortlaut).

## Befunde

Siehe `AustrianLawLean/Gruppen/GemeindewappenPruefung.lean`.

## Nicht modelliert

* Ob die Voraussetzungen der Gemeindeordnung vorlagen (Antrag des Gemeinderats, Grundsätze der Heraldik, keine Verwechselbarkeit) und ob die Gemeinde das Wappen führen darf: steht in keiner Kundmachung.
* Das Recht vor dem 25. 10. 2007 (Gemeindeordnung 1965 und die Stufen der Gemeindeordnung 1973 vor 1000-13): nicht im RIS, die Sätze sind dort `offen`.
* Der Tag der Kundmachung bei Gablitz: das RIS führt die Kundmachung (LGBl. 1210/45-0) im Altbestand nicht, `none`, nie das Inkrafttreten im RIS an dessen Stelle.
* Die Wappenurkunde, die Abbildung und die Bedeutung der Beschreibung; Gemeindefusionen und Namensänderungen (die Gemeindeliste wird nur als Hinweis herangezogen, Umbenennungen nur, wo das RIS sie kundmacht).
* Kundmachungen, die das RIS nicht als eigene Vorschrift führt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Gemeindewappen und Gemeindefarben in Niederösterreich (§ 4 NÖ Gemeindeordnung 1973 nach Fassungen ab 25. 10. 2007) | `wappenOrgan`, `farbenGenehmigt`, `eingangPasst`, `fruehereVorhanden`, `gemeindeBesteht`, `inkraftFolgetag`

namespace AustrianLawLean.Gruppen.Gemeindewappen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Gemeindeordnung, auf die der Eingang sich beruft: die NÖ Gemeindeordnung (LGBl. Nr. 369/1965) oder die NÖ Gemeindeordnung 1973 (in der Loseblattfassung ‚LGBl. 1000‘ mit Teilnummer). -/
inductive Ordnung where
  | noe1965
  | noe1973
  deriving DecidableEq, Repr

/-- Die Fundstelle im Landesgesetzblatt: die Loseblattfassung des Landesgesetzblatts (‚LGBl. 1210/1-0‘: Gliederungszahl, laufende Nummer, Stufe) oder die Nummer des Jahrgangs (‚LGBl. Nr. 55/2019‘). -/
inductive Fundstelle where
  | lose (gliederung lfd stufe : Nat)
  | nummer (nr jahr : Nat)
  deriving DecidableEq, Repr

/-- Die Bezeichnung der Gemeinde im Wortlaut: ‚Gemeinde‘, ‚Marktgemeinde‘ oder ‚Stadtgemeinde‘. -/
inductive Bezeichnung where
  | gemeinde
  | markt
  | stadt
  deriving DecidableEq, Repr

/-- Die Art des Wappenakts: der Wortlaut ‚verliehen‘ (auch ‚das nachstehend beschriebene gebesserte Gemeindewappen verliehen‘), ‚bestätigt‘ (Wappenrecht in sinngemäßer Anwendung des § 4 Abs 1), ‚bestätigt und gebessert‘;
im Langtitel auch ‚Bildung‘ und ‚Änderung‘ eines Wappens. -/
inductive Akt where
  | verliehen
  | bestaetigt
  | bestaetigtGebessert
  | gebildet
  | geaendert
  deriving DecidableEq, Repr

/-- Die Art des Farbenakts im Wortlaut: ‚genehmigt‘ (die vom Gemeinderat festgesetzten Farben) oder ‚abgeleitet‘ (‚Die aus dem Wappen abgeleiteten Gemeindefarben sind …‘). -/
inductive FarbenAkt where
  | genehmigt
  | abgeleitet
  deriving DecidableEq, Repr

/-- Die Gemeinde in der Gemeindeliste der Statistik Austria (Stand 1. 1. 2026; frühere Stände 2011 und 2014), gesucht mit dem Namen im Kurztitel, dann mit dem Namen im Wortlaut (dieselbe Zuordnung wie die Karte der Gruppenseite):
`heute` (es gibt die Gemeinde, unter diesem Namen oder in einer belegten anderen Schreibweise), `frueher` (keine heutige Gemeinde dieses Namens, aber 2011 oder 2014: zusammengelegt), `umbenannt` (dieselbe Gemeinde heißt heute anders; die Umbenennung
ist im RIS kundgemacht, siehe `Umbenennung`) und `unbekannt` (kein Treffer, mehrdeutig oder nur eine Ortschaft dieses Namens im Bezirk des Wortlauts; nie geraten). -/
inductive GemeindeStatus where
  | heute
  | frueher
  | umbenannt
  | unbekannt
  deriving DecidableEq, Repr

/-- Die Umbenennung einer Gemeinde, die das Land im Landesgesetzblatt kundgemacht hat (‚Kundmachung über die Genehmigung der Änderung des Namens der Gemeinde …‘, LGBl. Nr. `nummer`/`jahr`): der neue Name und der Tag des Inkrafttretens im RIS. -/
structure Umbenennung where
  neuerName : String
  nummer : Nat
  jahr : Nat
  inkraft : Datum
  deriving DecidableEq, Repr

/-- Die Rechtsgrundlage laut Wortlaut (‚gemäß § 4 Abs. 1 der NÖ Gemeindeordnung 1973, LGBl. 1000–4‘): die Gemeindeordnung (`none`: der Satz sagt nur ‚NÖ Gemeindeordnung‘ ohne Jahr und Fundstelle, nicht geraten),
der Absatz des § 4 (`none`: kein Absatz genannt) und ob das Wappenrecht ‚in sinngemäßer Anwendung‘ des Absatzes bestätigt wird. -/
structure Eingang where
  ordnung : Option Ordnung
  absatz : Option Nat
  sinngemaess : Bool
  deriving DecidableEq, Repr

/-- Eine Instanz der Gruppe: eine Kundmachung. `titel` ist der Kurztitel des RIS, `titelVor` sein Teil vor dem Namen der Gemeinde (‚Wappen Gemeindefarben ‘), `ort` der Name der Gemeinde nach dem Kurztitel (der Schlüssel, nach dem Kundmachungen derselben Gemeinde
zusammengehören) und `ortNr` derselbe Name als Zahl (`zahl`; verschiedene Namen haben verschiedene Zahlen, der Vergleich zweier Zahlen ist im Kernel billig, der zweier Zeichenketten nicht; `GemeindewappenPruefung.lean` prüft `ortNr = zahl ort`);
`fundstelle` die Fundstelle; `titelTag` der Tag, den der Langtitel nennt (‚Kundmachung der NÖ Landesregierung vom …‘); `bescheid` der Tag des Bescheids laut Wortlaut; `organ` ob der Wortlaut die Landesregierung als Organ des Bescheids nennt;
`kundmachung` der Tag der Ausgabe des Landesgesetzblatts (`none`, wo das RIS ihn nicht führt), `kundmachungBeleg` seine Quelle und `stueck` die Stücknummer (‚63‘, auch ‚22b‘), `inkraft` das Inkrafttretensdatum des RIS;
`gemeinde` die Gemeinde, wie der Wortlaut sie schreibt, `gemeindeTitel` die im Langtitel, `bezeichnung`, `bezirk` laut Wortlaut, `gemeindeStatus` der Abgleich mit der Gemeindeliste, `umbenennung` die kundgemachte Umbenennung (nur bei `umbenannt`);
`wappenAkt` die Art des Wappenakts im Wortlaut, `titelAkt` im Langtitel; `wappenEingang`, `farbenEingang` und `kundEingang` die Rechtsgrundlage laut Wortlaut für das Wappen, die Farben und die Kundmachung (‚verlautbart gemäß § 4 Abs. 2 …‘);
`beschreibung` die Beschreibung des Wappens und `farben` die Gemeindefarben, beides wörtlich (nur die Anführungszeichen des RIS gerade); `farbenGemeinderat` ob der Farbensatz den Gemeinderat als den nennt, der die Farben festgesetzt hat;
`zusatz` ein weiterer Absatz zwischen Beschreibung und Farben und `fruehererBescheid` der Tag des Bescheids eines früheren Wappens, das der Zusatz nennt (‚das mit Bescheid … vom 14. April 1982 verliehene Gemeindewappen‘). -/
structure Kundmachung where
  titel : String
  titelVor : String
  ort : String
  ortNr : Nat
  gesetzesnummer : String
  nor : String
  bestimmungen : List String
  fundstelle : Option Fundstelle
  titelTag : Option Datum
  bescheid : Option Datum
  organ : Bool
  kundmachung : Option Datum
  kundmachungBeleg : Option String
  stueck : Option String
  inkraft : Option Datum
  gemeinde : String
  gemeindeTitel : Option String
  bezeichnung : Option Bezeichnung
  bezirk : Option String
  gemeindeStatus : GemeindeStatus
  umbenennung : Option Umbenennung
  wappenAkt : Option Akt
  titelAkt : Option Akt
  wappenEingang : Option Eingang
  beschreibung : Option String
  farbenAkt : Option FarbenAkt
  farbenEingang : Option Eingang
  farben : Option String
  farbenGemeinderat : Bool
  kundEingang : Option Eingang
  zusatz : Option String
  fruehererBescheid : Option Datum
  deriving Repr

/-- Anzahl der Instanzen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def zaehle (l : List Kundmachung) (p : Kundmachung → Wertung) (w : Wertung) : Nat :=
  (l.filter fun a => p a == w).length

/-- Die Zeichenkette als Zahl (jedes Zeichen als Ziffer zur Basis 1114112, ohne Ziffer 0): verschiedene Zeichenketten haben verschiedene Zahlen. -/
def zahl (s : String) : Nat := s.toList.foldl (fun h c => h * 1114112 + c.toNat + 1) 0

/-! ## Die Norm in ihren Fassungen -/

/-- Eine Fassung von § 4 der NÖ Gemeindeordnung 1973, wie das RIS sie führt: `dok` die Dokumentnummer (bei den Stufen der Loseblattfassung die der ersten Stufe), `von` der erste und `bis` der letzte Geltungstag (`none`: noch in Kraft) und die Absätze der drei Aussagen:
die Verleihung des Wappens durch die Landesregierung (`absatzWappen`), die Kundmachung im Landesgesetzblatt (`absatzKundmachung`) und die Festsetzung der Gemeindefarben mit Genehmigung der Landesregierung (`absatzFarben`). -/
structure Fassung where
  dok : String
  von : Datum
  bis : Option Datum
  absatzWappen : Nat
  absatzKundmachung : Nat
  absatzFarben : Nat
  deriving DecidableEq, Repr

/-- Die Fassung gilt am Tag `d` (nicht vor `von`, nicht nach `bis`). -/
def Fassung.gilt (f : Fassung) (d : Datum) : Bool :=
  !Datum.lt d f.von && (match f.bis with | some b => !Datum.lt b d | none => true)

/-- Die Fassungen von § 4 der NÖ Gemeindeordnung 1973, die das RIS führt (Dokumentnummern und Geltung im Kopf zitiert): vom 25. 10. 2007 (Stufe 1000-13 der Loseblattfassung) bis 19. 8. 2015 Wappen in Abs 1, Kundmachung in Abs 2, Farben in Abs 4
(die Stufen 1000-13 bis 1000-23 und `LNO40001669` sind wortgleich, daher ein Eintrag je Zeitraum; die erste endet am 31. 12. 2014, die zweite beginnt mit dem konsolidierten Bestand am 1. 1. 2015); ab 20. 8. 2015 Wappen und Kundmachung in Abs 1, Farben in Abs 2.
Vor dem 25. 10. 2007 steht keine Fassung im RIS. -/
def fassungen : List Fassung :=
  [ ⟨"LRNI_2007084", ⟨2007, 10, 25⟩, some ⟨2014, 12, 31⟩, 1, 2, 4⟩,
    ⟨"LNO40001669", ⟨2015, 1, 1⟩, some ⟨2015, 8, 19⟩, 1, 2, 4⟩,
    ⟨"LNO40015490", ⟨2015, 8, 20⟩, none, 1, 1, 2⟩ ]

/-- Die Fassung, die am Tag `d` galt (`none`: das RIS führt für den Tag keine). -/
def fassungAm (d : Datum) : Option Fassung :=
  fassungen.find? (·.gilt d)

/-! ## Die Kundmachung und ihre Rechtsgrundlage -/

/-- Die Fassung von § 4 am Tag des Bescheids; `none`, wo der Wortlaut keinen Bescheid nennt oder das RIS für den Tag keine Fassung führt. Stichtag ist der Bescheid, weil die Landesregierung das Wappen durch Bescheid verleiht (§ 4 Abs 1);
die Kundmachung im Landesgesetzblatt (Abs 2 beziehungsweise Abs 1 letzter Satz) folgt danach und hat ihre eigene Fassung (`fassungKundmachung`). -/
def Kundmachung.fassung (a : Kundmachung) : Option Fassung :=
  a.bescheid.bind fassungAm

/-- Die Fassung von § 4 am Tag der Kundmachung (dem Ausgabetag); `none`, wo das RIS den Tag nicht führt oder für den Tag keine Fassung. -/
def Kundmachung.fassungKundmachung (a : Kundmachung) : Option Fassung :=
  a.kundmachung.bind fassungAm

/-- Die Gemeindeordnung des Farbensatzes: die des Farbensatzes selbst, sonst die des ersten Satzes derselben Kundmachung (‚der NÖ Gemeindeordnung‘ ohne Jahr bezieht sich auf die oben genannte Ordnung). -/
def Kundmachung.farbenOrdnung (a : Kundmachung) : Option Ordnung :=
  (a.farbenEingang.bind (·.ordnung)).orElse fun _ => a.wappenEingang.bind (·.ordnung)

/-- Die Gemeindeordnung des Eingangs der Kundmachung: die des Eingangs selbst, sonst die des ersten Satzes. -/
def Kundmachung.kundOrdnung (a : Kundmachung) : Option Ordnung :=
  (a.kundEingang.bind (·.ordnung)).orElse fun _ => a.wappenEingang.bind (·.ordnung)

/-- **Rechtssatz (Organ, § 4 Abs 1 aller Fassungen):** Eine Verleihung des Wappens (`wappenAkt = verliehen`) nennt die Landesregierung als Organ (‚Die Landesregierung kann Gemeinden … das Recht zur Führung eines Wappens verleihen‘): `ja`.
Ein Wortlaut, der die Landesregierung nicht nennt, ist Schweigen und kein Verstoß: `offen`; ein anderes Organ im Wortlaut ist nicht modelliert, daher gibt es in diesem Satz kein `nein`. `offen` auch, wo am Tag des Bescheids keine Fassung im RIS steht
(Bescheid vor dem 25. 10. 2007) und wo das Wappen nicht verliehen, sondern bestätigt, gebessert oder gar nicht genannt ist (die Norm sagt zur Bestätigung nichts). Der Satz prüft die Gestalt der Kundmachung, nicht die Voraussetzungen der Verleihung. -/
def wappenOrgan (a : Kundmachung) : Wertung :=
  match a.fassung, a.wappenAkt with
  | some _, some .verliehen => if a.organ then ja else offen
  | _, _ => offen

/-- **Rechtssatz (Gemeindefarben, § 4 Abs 4 der Fassungen bis 19. 8. 2015, Abs 2 danach):** Der Wortlaut nennt die vom Gemeinderat festgesetzten Gemeindefarben als von der Landesregierung genehmigt: `ja`. Wo er die Landesregierung oder den Gemeinderat nicht nennt, ist er still
(kein Verstoß): `offen`, ebenso wie ohne Fassung am Tag des Bescheids, bei abgeleiteten oder gar nicht genannten Farben. Es gibt in diesem Satz kein `nein` (wie bei `wappenOrgan`). Der Satz prüft die Gestalt der Kundmachung, nicht die Voraussetzungen. -/
def farbenGenehmigt (a : Kundmachung) : Wertung :=
  match a.fassung, a.farbenAkt with
  | some _, some .genehmigt => if a.organ && a.farbenGemeinderat then ja else offen
  | _, _ => offen

/-- Ein Teil des Eingangs gegen die Fassung: `none`, wo der Wortlaut für die Aussage keinen Absatz nennt (nichts zu prüfen); sonst `ja` oder `nein`, wo die Gemeindeordnung 1973 gilt (genannt oder aus dem ersten Satz übernommen)
und die Fassung einen Absatz `n` für die Aussage hat und er mit dem genannten stimmt, `offen`, wo der Absatz genannt ist, aber nicht prüfbar (Gemeindeordnung 1965, keine Ordnung, keine Fassung am Tag). -/
def eingangTeil (e : Option Eingang) (o : Option Ordnung) (n : Option Nat) : Option Wertung :=
  match e with
  | some ⟨_, some k, _⟩ =>
    match o, n with
    | some .noe1973, some m => some (ofBool (k == m))
    | _, _ => some offen
  | _ => none

/-- **Hinweis (Absatz im Eingang, `nein` ist kein Verstoß):** Der Eingang nennt für die Verleihung des Wappens, für die Genehmigung der Farben und für die Kundmachung (Präambel ‚verlautbart gemäß § 4 Abs. 2 …‘) jeweils den Absatz, den die Fassung am Tag des Bescheids
(Wappen, Farben) beziehungsweise am Tag der Kundmachung (Kundmachung) für die Aussage hat: `ja`, wenn **jeder genannte** Absatz stimmt. Ein anderer Absatz: `nein` (auffällig, am Landesgesetzblatt zu prüfen). `offen`, wo am Tag des Bescheids keine Fassung im RIS steht,
wo der Wortlaut keinen Absatz nennt und wo einer der genannten Absätze nicht prüfbar ist (Gemeindeordnung 1965 oder ohne Ordnung, keine Fassung am Tag der Kundmachung): ein `ja` bei einer Aussage genügt nicht, wenn eine andere offen bleibt. Ein bestätigtes oder gebessertes Wappen zählt nicht (die Norm nennt nur die Verleihung). -/
def eingangPasst (a : Kundmachung) : Wertung :=
  match a.fassung with
  | none => offen
  | some f =>
    let wappen : Option Wertung :=
      match a.wappenAkt with
      | some .verliehen => eingangTeil a.wappenEingang (a.wappenEingang.bind (·.ordnung)) (some f.absatzWappen)
      | _ => none
    let farben : Option Wertung := eingangTeil a.farbenEingang a.farbenOrdnung (some f.absatzFarben)
    let kund : Option Wertung := eingangTeil a.kundEingang a.kundOrdnung (a.fassungKundmachung.map (·.absatzKundmachung))
    let teile := [wappen, farben, kund].filterMap id
    if teile.contains nein then nein else if teile.isEmpty || teile.contains offen then offen else ja

/-- **Hinweis (früheres Wappen im Bestand, `nein` ist kein Verstoß):** Nennt der Zusatz der Kundmachung ein früheres Wappen derselben Gemeinde (‚das mit Bescheid vom 14. April 1982 verliehene Gemeindewappen‘, `fruehererBescheid`) und steht eine Kundmachung der Gemeinde
mit Bescheid an diesem Tag im Bestand: `ja`; steht sie nicht darin: `nein` (Lücke im Bestand: das frühere Wappen ist hier nicht erfasst; ob das RIS die Kundmachung führt, ist nicht gesagt). `offen`, wo kein früheres Wappen genannt ist.
Die Gemeinde wird an der Zahl `ortNr` erkannt (im Kernel billig). -/
def fruehereVorhanden (l : List Kundmachung) (a : Kundmachung) : Wertung :=
  match a.fruehererBescheid with
  | none => offen
  | some d => ofBool (l.any fun c => c.ortNr == a.ortNr && c.gesetzesnummer != a.gesetzesnummer && c.bescheid == some d)

/-- Eine spätere oder gleich alte Kundmachung derselben Gemeinde nennt ein Wappen (`wappen = true`) oder Farben (`wappen = false`). -/
def Kundmachung.hatAussage (a : Kundmachung) (wappen : Bool) : Bool :=
  if wappen then a.wappenAkt.isSome else a.farben.isSome

/-- Wie viele andere Kundmachungen derselben Gemeinde dieselbe Aussage (Wappen oder Farben) haben und danach (`spaeter`), am selben Tag (`gleich`) oder ohne Tag des Bescheids (`unklar`) beschlossen sind. Ein Durchgang über die Liste
(die Gemeinde wird an der Zahl `ortNr` erkannt, nicht am Namen, das ist im Kernel billig). -/
def andere (l : List Kundmachung) (a : Kundmachung) (wappen : Bool) (b : Datum) : Nat × Nat × Nat :=
  l.foldl (fun (r : Nat × Nat × Nat) c =>
    if c.ortNr == a.ortNr && c.gesetzesnummer != a.gesetzesnummer && c.hatAussage wappen then
      match c.bescheid with
      | some d => if Datum.lt b d then (r.1 + 1, r.2.1, r.2.2) else if d == b then (r.1, r.2.1 + 1, r.2.2) else r
      | none => (r.1, r.2.1, r.2.2 + 1)
    else r) (0, 0, 0)

/-- **Hinweis (geltendes Wappen, `nein` ist kein Verstoß; im Bestand leer erfüllt):** Die Kundmachung ist das jüngste Wappen der Gemeinde (nach dem Tag des Bescheids): `ja`; eine spätere Kundmachung derselben Gemeinde nennt wieder ein Wappen: `nein` (dieses Wappen ist ersetzt, die spätere gilt).
`offen`, wo die Kundmachung kein Wappen oder keinen Tag des Bescheids nennt, wo eine andere am selben Tag oder ohne Tag des Bescheids steht (die Reihenfolge ist nicht zu entscheiden). Je Gemeinde gilt höchstens ein Wappen.
**Im Bestand ist der Satz leer erfüllt:** Keine Gemeinde hat zwei Kundmachungen (`gemeinden_eindeutig`), also ist er für jede `ja`; die Gegenproben zeigen, dass die Prüfung bei mehreren Kundmachungen einer Gemeinde anschlägt, aber über die Daten sagt er nichts, daher steht kein Satz über die Daten dazu. -/
def wappenGeltend (l : List Kundmachung) (a : Kundmachung) : Wertung :=
  match a.wappenAkt, a.bescheid with
  | some _, some b =>
    let (s, g, u) := andere l a true b
    if s > 0 then nein else if g > 0 || u > 0 then offen else ja
  | _, _ => offen

/-- **Hinweis (geltende Farben, `nein` ist kein Verstoß; im Bestand leer erfüllt):** wie `wappenGeltend` für die Gemeindefarben: `ja`, wenn keine spätere Kundmachung derselben Gemeinde Farben nennt; `nein`, wenn eine spätere sie nennt (ersetzt); `offen` wie dort. -/
def farbenGeltend (l : List Kundmachung) (a : Kundmachung) : Wertung :=
  match a.farben, a.bescheid with
  | some _, some b =>
    let (s, g, u) := andere l a false b
    if s > 0 then nein else if g > 0 || u > 0 then offen else ja
  | _, _ => offen

/-- **Hinweis (Gemeinde in der Gemeindeliste, `nein` ist kein Verstoß):** Die Gemeinde gibt es heute (unter diesem Namen oder in einer belegten anderen Schreibweise; Statistik Austria, Stand 1. 1. 2026): `ja`. Hat das Land die Gemeinde umbenannt und die Umbenennung kundgemacht,
und tritt sie nach dem Bescheid des Wappens in Kraft (`umbenennung`): `ja` (die Gemeinde besteht unter dem neuen Namen); liegt sie vor dem Bescheid oder fehlt die Kundmachung der Umbenennung: `offen`. Die Gemeinde steht nur in einem früheren Stand (2011 oder 2014): `nein`
(zusammengelegt; das Wappen kann von der heutigen Gemeinde weitergeführt werden, nicht Gegenstand). `offen`, wo der Name nicht eindeutig zugeordnet ist. -/
def gemeindeBesteht (a : Kundmachung) : Wertung :=
  match a.gemeindeStatus with
  | .heute => ja
  | .frueher => nein
  | .umbenannt =>
    match a.umbenennung, a.bescheid with
    | some u, some b => if Datum.lt b u.inkraft then ja else offen
    | _, _ => offen
  | .unbekannt => offen

/-- **Hinweis (Gemeinde im Titel):** Die Gemeinde im Wortlaut ist die Gemeinde im Kurztitel (‚Wappen Gemeindefarben X‘) und im Langtitel (soweit dort genannt): `ja`; sonst `nein` (auffällig: abweichende Schreibweise, etwa ‚St.‘ statt ‚Sankt‘,
oder ein Schreibfehler im RIS oder im Wortlaut; ob am Landesgesetzblatt, ist nicht geprüft). `offen`, wo der Wortlaut keine Gemeinde nennt. -/
def gemeindeImTitel (a : Kundmachung) : Wertung :=
  if a.gemeinde == "" then offen
  else ofBool (a.gemeinde == a.ort && a.gemeindeTitel.all (· == a.gemeinde))

/-- **Hinweis (Art des Wappenakts):** Der Langtitel und der Wortlaut nennen dieselbe Art des Wappenakts (beide ‚verliehen‘ oder beide ‚bestätigt‘): `ja`; verschiedene: `nein` (auffällig, etwa Titel ‚Änderung des Wappens‘, Wortlaut ‚verliehen‘).
`offen`, wo eine der beiden Angaben fehlt. -/
def aktWieTitel (a : Kundmachung) : Wertung :=
  match a.wappenAkt, a.titelAkt with
  | some x, some y => ofBool (x == y)
  | _, _ => offen

/-- **Konsistenz des Bestands (Tag im Langtitel; kein Rechtssatz):** Der Tag im Langtitel (‚Kundmachung der NÖ Landesregierung vom …‘) liegt nicht vor dem Tag des Bescheids: `ja`; davor `nein` (Datenfehler oder Schreibfehler im Landesgesetzblatt).
`offen`, wo einer der beiden Tage fehlt. Regressionsschutz des Erzeugers, keine Aussage über das Recht. -/
def bescheidVorTitelTag (a : Kundmachung) : Wertung :=
  match a.bescheid, a.titelTag with
  | some b, some t => ofBool (!Datum.lt t b)
  | _, _ => offen

/-- **Konsistenz des Bestands (Inkrafttreten; kein Rechtssatz):** Das Inkrafttreten im RIS liegt nicht vor dem Tag des Bescheids: `ja`; davor `nein` (Datenfehler oder Lücke im RIS). `offen`, wo einer der beiden Tage fehlt. -/
def inkraftNachBescheid (a : Kundmachung) : Wertung :=
  match a.bescheid, a.inkraft with
  | some b, some i => ofBool (!Datum.lt i b)
  | _, _ => offen

/-- **Konsistenz des Bestands (Kundmachung; kein Rechtssatz):** Die Kundmachung (der Ausgabetag des Landesgesetzblatts) liegt nicht vor dem Tag des Bescheids: `ja`; davor `nein` (Datenfehler oder Schreibfehler im Landesgesetzblatt oder im RIS). `offen`, wo der Tag der Kundmachung fehlt. -/
def bescheidVorKundmachung (a : Kundmachung) : Wertung :=
  match a.bescheid, a.kundmachung with
  | some b, some k => ofBool (!Datum.lt k b)
  | _, _ => offen

/-- **Konsistenz des Bestands (Inkrafttreten nach der Kundmachung; kein Rechtssatz):** Das Inkrafttreten im RIS ist der Tag nach dem Ausgabetag des Landesgesetzblatts (mit Ablauf des Ausgabetages): `ja`; ein anderer Tag: `nein` (Datenfehler im RIS oder im Landesgesetzblatt, ein Kandidat).
`offen`, wo der Ausgabetag oder das Inkrafttreten fehlt. Die Norm, die das Inkrafttreten mit Ablauf des Ausgabetages ordnet, ist hier nicht geprüft; der Satz beschreibt, wie das RIS die Kundmachungen führt. -/
def inkraftFolgetag (a : Kundmachung) : Wertung :=
  match a.kundmachung, a.inkraft with
  | some k, some i => ofBool (i == k.folgetag)
  | _, _ => offen

end AustrianLawLean.Gruppen.Gemeindewappen
