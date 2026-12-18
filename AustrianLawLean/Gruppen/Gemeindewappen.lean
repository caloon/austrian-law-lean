import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gruppe ‚Gemeindewappen und Gemeindefarben in Niederösterreich‘: Schema und Prüffunktionen

Gruppen kleiner Vorschriften formal erfassen (18. 12. 2026). Die Gruppe `gemeindewappen-noe` (Seite „Kleine Vorschriften“) besteht aus den Kundmachungen der NÖ Landesregierung
über die Verleihung eines Wappens und die Genehmigung der Gemeindefarben einer niederösterreichischen Gemeinde (Kurztitel ‚Wappen Gemeindefarben …‘). Jede Kundmachung nennt eine Gemeinde,
den Bescheid der Landesregierung (Tag und Rechtsgrundlage), die Beschreibung des Wappens und die Gemeindefarben.

**Bestand.** Die Gruppe ist der Bestand des **konsolidierten Landesrechts Niederösterreich** im RIS (‚LrKons‘, Grundlage von `site/umfang.json`) mit diesem Kurztitel. Sie ist **keine vollständige Liste** der
Wappenverleihungen in Niederösterreich: Eine Gemeinde, deren Kundmachung das RIS nicht als eigene Vorschrift führt (etwa weil sie aufgehoben ist oder vor dem konsolidierten Bestand liegt), fehlt.

Das Schema ist starr: je Kundmachung die Fundstelle im Landesgesetzblatt (Loseblattfassung ‚LGBl. 1210/1-0‘ oder ‚LGBl. Nr. 55/2019‘), der Tag, den der Langtitel nennt (‚Kundmachung der NÖ Landesregierung vom …‘), der Tag des Bescheids laut Wortlaut,
der Tag der Kundmachung (der Ausgabetag des Landesgesetzblatts, nur wo das RIS ihn führt, nicht das Inkrafttreten im RIS), die Gemeinde und ihre Bezeichnung (Gemeinde, Marktgemeinde, Stadtgemeinde), die Art des Wappenakts (verliehen, bestätigt, gebessert),
die Rechtsgrundlage laut Eingang (Gemeindeordnung, Absatz des § 4), die Beschreibung des Wappens und die Gemeindefarben, beides wörtlich als Text (keine Deutung und keine Abbildung). Die Instanzen stehen in `AustrianLawLean/Gruppen/GemeindewappenDaten.lean`
(erzeugt von `tools/gruppen_formal.py`, nicht von Hand geändert), die Sätze über die ganze Liste in `AustrianLawLean/Gruppen/GemeindewappenPruefung.lean`. Diese Datei hat nur Schema, die Fassungen der Rechtsgrundlage und die Prüffunktionen,
damit die Daten sie importieren können.

Die Kundmachungen stehen nicht einzeln unter `stand/`; dort steht nur die Rechtsgrundlage mit ihren Fassungen (`stand/NOe-GemO-1973-20000105.json`, § 4 der NÖ Gemeindeordnung 1973).

**Fassung.** Das RIS führt § 4 der NÖ Gemeindeordnung 1973 (Gesetzesnummer 20000105) **erst ab 1. 1. 2015** in Fassungen (Abfrage mit ‚Gesetzesnummer‘, ‚Abschnitt.Von‘/‚Abschnitt.Bis‘ und ‚Fassung.FassungVom‘, im RIS abgerufen am 18. 12. 2026;
für einen früheren Tag liefert das RIS keine Fassung). Für jede Kundmachung gilt die Fassung am Tag des Bescheids (`Kundmachung.fassung`), für den Eingang der Kundmachung die Fassung am Tag der Kundmachung (`Kundmachung.fassungKundmachung`).
**Wo am Tag keine Fassung im RIS steht, sind die Rechtssätze `offen`, nie `nein`:** das sind alle Kundmachungen mit Bescheid vor dem 1. 1. 2015 sowie die Kundmachungen auf Grund der NÖ Gemeindeordnung 1965, die das RIS gar nicht führt.

Zitate (Rechtsgrundlage; je Fassung die RIS-Dokumentnummer und die Geltung):

* **§ 4 NÖ Gemeindeordnung 1973 (`LNO40001669`, 1. 1. 2015 bis 19. 8. 2015):** „(1) Die Landesregierung kann Gemeinden auf Antrag des Gemeinderates das Recht zur Führung eines Wappens verleihen. Die Abbildung und Beschreibung des Wappens hat den Grundsätzen der Heraldik zu entsprechen; das Wappen ist in einer Wappenurkunde darzustellen. (2) Die Verleihung eines Gemeindewappens ist im Landesgesetzblatt kundzumachen.“ — „(4) Die dem Gemeinderat obliegende Festsetzung der Gemeindefarben bedarf der Genehmigung der Landesregierung.“
* **§ 4 NÖ Gemeindeordnung 1973 (`LNO40015490`, in Kraft seit 20. 8. 2015):** „(1) Die Landesregierung kann Gemeinden auf Antrag des Gemeinderates das Recht zur Führung eines Wappens verleihen. Die Abbildung und Beschreibung des Wappens hat den Grundsätzen der Heraldik zu entsprechen. Es darf mit einem Wappen einer anderen Gebietskörperschaft nicht verwechselbar ähnlich sein. Das Wappen ist in einer Wappenurkunde darzustellen und die Verleihung im Landesgesetzblatt kundzumachen. (2) Die Festsetzung der Gemeindefarben obliegt dem Gemeinderat und bedarf der Genehmigung der Landesregierung. Die Gemeindefarben sind aus den Farben des Gemeindewappens abzuleiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Was die Normen nicht sagen.** Die Norm nennt keine Form des Verleihungsakts (die Kundmachungen sprechen von einem ‚Bescheid‘) und keine Frist; ob der Gemeinderat die Verleihung beantragt hat (‚auf Antrag des Gemeinderates‘), steht in keiner Kundmachung. Ein Wappen,
das der Heraldik entspricht und nicht verwechselbar ist (Fassung ab 20. 8. 2015), ist nicht Gegenstand eines Satzes; ebenso nicht, ob die Gemeindefarben aus dem Wappen abgeleitet sind (die Farben stehen als Text neben der Wappenbeschreibung, ohne Deutung).
Eine Kundmachung zu einem früheren Wappen oder früheren Gemeindefarben derselben Gemeinde ersetzt jene nicht ausdrücklich; der Hinweis `wappenGeltend` nennt sie ‚ersetzt‘, wenn eine spätere Kundmachung derselben Gemeinde ein Wappen (oder Farben) nennt.

## Art der Sätze: was ein `nein` bedeutet

Nur wenige Sätze der Gruppe haben Rechtswert; die Datei sagt bei jeder Prüfung, welche Art sie ist:

* **Rechtssatz** (`nein` heißt: Verstoß gegen eine Norm, ein Kandidat): Die Landesregierung ist das Organ der Verleihung (`wappenOrgan`, § 4 Abs 1 beider Fassungen), und die Gemeindefarben sind vom Gemeinderat festgesetzt und von der Landesregierung genehmigt
  (`farbenGenehmigt`, § 4 Abs 4 der Fassung bis 19. 8. 2015, Abs 2 danach). Anwendbar nur, soweit am Tag des Bescheids eine Fassung im RIS steht, sonst `offen`.
* **Hinweis** (`nein` heißt: auffällig, kein Verstoß): der Eingang nennt einen anderen Absatz des § 4, als die Fassung für die Aussage hat (`eingangPasst`), die Gemeinde gibt es unter diesem Namen heute nicht mehr (`gemeindeBesteht`), eine spätere Kundmachung derselben Gemeinde
  ersetzt das Wappen oder die Farben (`wappenGeltend`, `farbenGeltend`), der Name der Gemeinde im Wortlaut weicht vom Kurztitel ab (`gemeindeImTitel`), Titel und Wortlaut nennen verschiedene Arten des Wappenakts (`aktWieTitel`).
* **Konsistenz des Bestands** (`nein` heißt: Datenfehler oder Lücke im RIS; **keine Rechtssätze**, sondern Regressionsschutz des Erzeugers und Prüfung der RIS-Daten): der Tag im Langtitel liegt nicht vor dem Tag des Bescheids (`bescheidVorTitelTag`), das Inkrafttreten im RIS liegt nicht vor dem Bescheid
  (`inkraftNachBescheid`), die Kundmachung liegt nicht vor dem Bescheid (`bescheidVorKundmachung`).

`offen` heißt in dieser Datei zweierlei: ‚nicht gelesen‘ (der Parser hat die Angabe nicht sicher gelesen oder das RIS hat sie nicht) und ‚nicht anwendbar‘ (für den Tag steht keine Fassung der Norm im RIS, es gibt kein Wappen oder keine Farben im Wortlaut).

## Befunde

Siehe `AustrianLawLean/Gruppen/GemeindewappenPruefung.lean`.

## Nicht modelliert

* Ob die Voraussetzungen der Gemeindeordnung vorlagen (Antrag des Gemeinderats, Grundsätze der Heraldik, keine Verwechselbarkeit) und ob die Gemeinde das Wappen führen darf: steht in keiner Kundmachung.
* Das Recht vor dem 1. 1. 2015 (Gemeindeordnung 1965 und die Fassungen der Gemeindeordnung 1973 vor 2015): nicht im RIS, die Sätze sind dort `offen`.
* Der Tag der Kundmachung, wo das RIS ihn nicht führt (alle Kundmachungen in der Loseblattfassung): `none`, nie das Inkrafttreten im RIS an seiner Stelle.
* Die Wappenurkunde, die Abbildung und die Bedeutung der Beschreibung; Gemeindefusionen und Namensänderungen (die Gemeindeliste wird nur als Hinweis herangezogen).
* Kundmachungen, die das RIS nicht als eigene Vorschrift führt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Gemeindewappen und Gemeindefarben in Niederösterreich (§ 4 NÖ Gemeindeordnung 1973 nach Fassungen ab 2015) | `wappenOrgan`, `farbenGenehmigt`, `eingangPasst`, `wappenGeltend`, `farbenGeltend`, `gemeindeBesteht`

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

/-- Die Art des Wappenakts: der Wortlaut ‚verliehen‘, ‚bestätigt‘ (Wappenrecht in sinngemäßer Anwendung des § 4 Abs 1), ‚bestätigt und gebessert‘; im Langtitel auch ‚Bildung‘ und ‚Änderung‘ eines Wappens. -/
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

/-- Die Gemeinde in der Gemeindeliste der Statistik Austria (Stand 1. 1. 2026; frühere Stände 2011 und 2014): `heute` (es gibt sie unter diesem Namen), `frueher` (keine heutige Gemeinde dieses Namens, aber 2011 oder 2014:
zusammengelegt oder umbenannt), `unbekannt` (kein Treffer oder mehrdeutig; nie geraten). -/
inductive GemeindeStatus where
  | heute
  | frueher
  | unbekannt
  deriving DecidableEq, Repr

/-- Die Rechtsgrundlage laut Wortlaut (‚gemäß § 4 Abs. 1 der NÖ Gemeindeordnung 1973, LGBl. 1000–4‘): die Gemeindeordnung (`none`: der Satz sagt nur ‚NÖ Gemeindeordnung‘ ohne Jahr und Fundstelle, nicht geraten),
der Absatz des § 4 (`none`: kein Absatz genannt) und ob das Wappenrecht ‚in sinngemäßer Anwendung‘ des Absatzes bestätigt wird. -/
structure Eingang where
  ordnung : Option Ordnung
  absatz : Option Nat
  sinngemaess : Bool
  deriving DecidableEq, Repr

/-- Eine Instanz der Gruppe: eine Kundmachung. `titel` ist der Kurztitel des RIS, `ort` der Name der Gemeinde nach diesem (‚Wappen Gemeindefarben X‘ ergibt ‚X‘; der Schlüssel, nach dem Kundmachungen derselben Gemeinde zusammengehören) und `ortNr` derselbe Name als Zahl (`zahl`; verschiedene Namen haben verschiedene Zahlen, der Vergleich zweier Zahlen ist im Kernel billig, der zweier Zeichenketten nicht; `GemeindewappenPruefung.lean` prüft `ortNr = zahl ort`); `fundstelle` die Fundstelle; `titelTag` der Tag, den der Langtitel nennt (‚Kundmachung der NÖ Landesregierung vom …‘); `bescheid` der Tag des Bescheids laut Wortlaut;
`organ` ob der Wortlaut die Landesregierung als Organ des Bescheids nennt; `kundmachung` der Tag der Ausgabe des Landesgesetzblatts (`none`, wo das RIS ihn nicht führt) und `kundmachungBeleg` seine Quelle; `inkraft` das Inkrafttretensdatum des RIS;
`gemeinde` die Gemeinde, wie der Wortlaut sie schreibt, `gemeindeTitel` die im Langtitel, `bezeichnung`, `bezirk` laut Wortlaut, `gemeindeStatus` der Abgleich mit der Gemeindeliste; `wappenAkt` die Art des Wappenakts im Wortlaut, `titelAkt` im Langtitel;
`wappenEingang`, `farbenEingang` und `kundEingang` die Rechtsgrundlage laut Wortlaut für das Wappen, die Farben und die Kundmachung (‚verlautbart gemäß § 4 Abs. 2 …‘); `beschreibung` die Beschreibung des Wappens und `farben` die Gemeindefarben,
beides wörtlich (nur die Anführungszeichen des RIS gerade); `farbenGemeinderat` ob der Farbensatz den Gemeinderat als den nennt, der die Farben festgesetzt hat; `zusatz` ein weiterer Absatz zwischen Beschreibung und Farben. -/
structure Kundmachung where
  titel : String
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
  inkraft : Option Datum
  gemeinde : String
  gemeindeTitel : Option String
  bezeichnung : Option Bezeichnung
  bezirk : Option String
  gemeindeStatus : GemeindeStatus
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
  deriving Repr

/-- Anzahl der Instanzen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def zaehle (l : List Kundmachung) (p : Kundmachung → Wertung) (w : Wertung) : Nat :=
  (l.filter fun a => p a == w).length

/-- Die Zeichenkette als Zahl (jedes Zeichen als Ziffer zur Basis 1114112, ohne Ziffer 0): verschiedene Zeichenketten haben verschiedene Zahlen. -/
def zahl (s : String) : Nat := s.toList.foldl (fun h c => h * 1114112 + c.toNat + 1) 0

/-! ## Die Norm in ihren Fassungen -/

/-- Eine Fassung von § 4 der NÖ Gemeindeordnung 1973, wie das RIS sie führt: `dok` die Dokumentnummer, `von` der erste und `bis` der letzte Geltungstag (`none`: noch in Kraft) und die Absätze der drei Aussagen:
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

/-- Die Fassungen von § 4 der NÖ Gemeindeordnung 1973, die das RIS führt (Dokumentnummern und Geltung im Kopf zitiert): bis 19. 8. 2015 Wappen in Abs 1, Kundmachung in Abs 2, Farben in Abs 4;
ab 20. 8. 2015 Wappen und Kundmachung in Abs 1, Farben in Abs 2. Vor dem 1. 1. 2015 steht keine Fassung im RIS. -/
def fassungen : List Fassung :=
  [ ⟨"LNO40001669", ⟨2015, 1, 1⟩, some ⟨2015, 8, 19⟩, 1, 2, 4⟩,
    ⟨"LNO40015490", ⟨2015, 8, 20⟩, none, 1, 1, 2⟩ ]

/-- Die Fassung, die am Tag `d` galt (`none`: das RIS führt für den Tag keine). -/
def fassungAm (d : Datum) : Option Fassung :=
  fassungen.find? (·.gilt d)

/-! ## Die Kundmachung und ihre Rechtsgrundlage -/

/-- Die Fassung von § 4 am Tag des Bescheids; `none`, wo der Wortlaut keinen Bescheid nennt oder das RIS für den Tag keine Fassung führt. -/
def Kundmachung.fassung (a : Kundmachung) : Option Fassung :=
  a.bescheid.bind fassungAm

/-- Die Fassung von § 4 am Tag der Kundmachung (dem Ausgabetag); `none`, wo das RIS den Tag nicht führt oder für den Tag keine Fassung. -/
def Kundmachung.fassungKundmachung (a : Kundmachung) : Option Fassung :=
  a.kundmachung.bind fassungAm

/-- Die Gemeindeordnung des Farbensatzes: die des Farbensatzes selbst, sonst die des ersten Satzes derselben Kundmachung (‚der NÖ Gemeindeordnung‘ ohne Jahr bezieht sich auf die oben genannte Ordnung). -/
def Kundmachung.farbenOrdnung (a : Kundmachung) : Option Ordnung :=
  (a.farbenEingang.bind (·.ordnung)).orElse fun _ => a.wappenEingang.bind (·.ordnung)

/-- **Rechtssatz (Organ, § 4 Abs 1 beider Fassungen):** Eine Verleihung des Wappens (`wappenAkt = verliehen`) geht vom richtigen Organ aus, wenn der Wortlaut die Landesregierung nennt (‚Die Landesregierung kann Gemeinden … das Recht zur Führung eines Wappens verleihen‘): `ja`;
sonst `nein` (Verstoß, ein Kandidat). `offen`, wo am Tag des Bescheids keine Fassung im RIS steht (Bescheid vor dem 1. 1. 2015) und wo das Wappen nicht verliehen, sondern bestätigt, gebessert oder gar nicht genannt ist (die Norm sagt zur Bestätigung nichts). -/
def wappenOrgan (a : Kundmachung) : Wertung :=
  match a.fassung, a.wappenAkt with
  | some _, some .verliehen => ofBool a.organ
  | _, _ => offen

/-- **Rechtssatz (Gemeindefarben, § 4 Abs 4 der Fassung bis 19. 8. 2015, Abs 2 danach):** Die Gemeindefarben sind vom Gemeinderat festgesetzt (‚Die dem Gemeinderat obliegende Festsetzung der Gemeindefarben‘) und von der Landesregierung genehmigt: `ja`, wenn der Wortlaut sagt, dass die vom Gemeinderat
festgesetzten Gemeindefarben genehmigt wurden und die Landesregierung das Organ ist; `nein`, wenn er die Farben genehmigt, aber die Landesregierung nicht nennt. `offen`, wo am Tag des Bescheids keine Fassung im RIS steht, wo die Farben nicht genehmigt, sondern abgeleitet oder gar nicht genannt sind,
und wo der Wortlaut den Gemeinderat nicht nennt (Schweigen des Wortlauts ist kein Verstoß). -/
def farbenGenehmigt (a : Kundmachung) : Wertung :=
  match a.fassung, a.farbenAkt with
  | some _, some .genehmigt => if a.organ then (if a.farbenGemeinderat then ja else offen) else nein
  | _, _ => offen

/-- **Hinweis (Absatz im Eingang, `nein` ist kein Verstoß):** Der Eingang nennt für die Verleihung des Wappens, für die Genehmigung der Farben und (soweit genannt) für die Kundmachung dieselbe Gemeindeordnung, § 4 und denselben Absatz wie die Fassung am Tag des Bescheids: `ja`;
einen anderen Absatz: `nein` (auffällig, am Landesgesetzblatt zu prüfen). `offen`, wo am Tag des Bescheids keine Fassung im RIS steht, wo der Eingang auf die Gemeindeordnung 1965 verweist oder keinen Absatz nennt. Geprüft wird nur, was der Wortlaut nennt. -/
def eingangPasst (a : Kundmachung) : Wertung :=
  match a.fassung with
  | none => offen
  | some f =>
    let wappen : Wertung :=
      match a.wappenEingang, a.wappenAkt with
      | some ⟨some .noe1973, some n, _⟩, some .verliehen => ofBool (n == f.absatzWappen)
      | _, _ => offen
    let farben : Wertung :=
      match a.farbenEingang, a.farbenOrdnung with
      | some ⟨_, some n, _⟩, some .noe1973 => ofBool (n == f.absatzFarben)
      | _, _ => offen
    -- offen und offen bleibt offen; ein `nein` genügt für `nein`, sonst genügt ein `ja`
    match wappen, farben with
    | nein, _ => nein
    | _, nein => nein
    | ja, _ => ja
    | _, ja => ja
    | _, _ => offen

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

/-- **Hinweis (geltendes Wappen, `nein` ist kein Verstoß):** Die Kundmachung ist das jüngste Wappen der Gemeinde (nach dem Tag des Bescheids): `ja`; eine spätere Kundmachung derselben Gemeinde nennt wieder ein Wappen: `nein` (dieses Wappen ist ersetzt, die spätere gilt).
`offen`, wo die Kundmachung kein Wappen oder keinen Tag des Bescheids nennt, wo eine andere am selben Tag oder ohne Tag des Bescheids steht (die Reihenfolge ist nicht zu entscheiden). Je Gemeinde gilt höchstens ein Wappen. -/
def wappenGeltend (l : List Kundmachung) (a : Kundmachung) : Wertung :=
  match a.wappenAkt, a.bescheid with
  | some _, some b =>
    let (s, g, u) := andere l a true b
    if s > 0 then nein else if g > 0 || u > 0 then offen else ja
  | _, _ => offen

/-- **Hinweis (geltende Farben, `nein` ist kein Verstoß):** wie `wappenGeltend` für die Gemeindefarben: `ja`, wenn keine spätere Kundmachung derselben Gemeinde Farben nennt; `nein`, wenn eine spätere sie nennt (ersetzt); `offen` wie dort. -/
def farbenGeltend (l : List Kundmachung) (a : Kundmachung) : Wertung :=
  match a.farben, a.bescheid with
  | some _, some b =>
    let (s, g, u) := andere l a false b
    if s > 0 then nein else if g > 0 || u > 0 then offen else ja
  | _, _ => offen

/-- **Hinweis (Gemeinde in der Gemeindeliste, `nein` ist kein Verstoß):** Die Gemeinde gibt es heute unter diesem Namen (Statistik Austria, Stand 1. 1. 2026): `ja`; sie steht nur in einem früheren Stand (2011 oder 2014): `nein`
(zusammengelegt oder umbenannt; das Wappen kann von der heutigen Gemeinde weitergeführt werden, nicht Gegenstand). `offen`, wo der Name nicht eindeutig zugeordnet ist. -/
def gemeindeBesteht (a : Kundmachung) : Wertung :=
  match a.gemeindeStatus with
  | .heute => ja
  | .frueher => nein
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

/-- **Konsistenz des Bestands (Tag im Langtitel; kein Rechtssatz):** Der Tag im Langtitel (‚Kundmachung der NÖ Landesregierung vom …‘) liegt nicht vor dem Tag des Bescheids: `ja`; davor `nein` (Datenfehler oder Schreibfehler im RIS).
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

/-- **Konsistenz des Bestands (Kundmachung; kein Rechtssatz):** Die Kundmachung (der Ausgabetag des Landesgesetzblatts) liegt nicht vor dem Tag des Bescheids: `ja`; davor `nein` (Datenfehler). `offen`, wo der Tag der Kundmachung fehlt. -/
def bescheidVorKundmachung (a : Kundmachung) : Wertung :=
  match a.bescheid, a.kundmachung with
  | some b, some k => ofBool (!Datum.lt k b)
  | _, _ => offen

end AustrianLawLean.Gruppen.Gemeindewappen
