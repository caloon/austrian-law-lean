import AustrianLawLean.Gruppen.Fundstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gruppe ‚Section Control-Messstreckenverordnungen‘: Schema und Prüffunktionen

Gruppen kleiner Vorschriften formal erfassen (17. 12. 2026). Die Gruppe `section-control` (Seite „Kleine Vorschriften“) besteht aus den Verordnungen
des Verkehrsministeriums, die nach § 98a Abs 1 StVO 1960 eine Messstrecke für die abschnittsbezogene Geschwindigkeitsüberwachung (Section Control)
festlegen (Typ V, Bund, Kurztitel ‚Section Control-Messstreckenverordnung …‘). Das Schema ist starr: je Verordnung die Fundstelle, der Tag der Ausgabe
des Stücks (Kundmachung), der Tag des Inkrafttretens nach dem RIS, die Ermächtigung aus dem Eingang, die technische Einrichtung und die Ankündigung, die
Straße (Autobahn oder Schnellstraße), die Abschnitte (Richtungsfahrbahn, Fahrtrichtung, Beginn und Ende in Straßenkilometern), die Aufhebungen und die
Ortsangaben aus Kurztitel, Langtitel und Text. Die Instanzen stehen in `AustrianLawLean/Gruppen/SectionControlDaten.lean` (erzeugt von
`tools/gruppen_formal.py`, nicht von Hand geändert), die Sätze über die ganze Liste in `AustrianLawLean/Gruppen/SectionControlPruefung.lean`. Diese Datei hat nur
Schema, Belege und Prüffunktionen, damit die Daten sie importieren können.

Fassung: RIS, Straßenverkehrsordnung 1960 (StVO) § 98a (`NOR40220070`, geltende Fassung, im RIS abgerufen für den Stichtag 17. Dezember 2026; `NOR40104586`, Fassung vom
1. Jänner 2012, ohne den vierten Satz von Abs 1), Straßenverkehrsordnung 1960 § 100 (`NOR40065127`, Fassung 2007 mit Abs 5b alt; geltende Fassung `NOR40261458` mit Abs 5d),
Bundesgesetzblattgesetz 2004 § 11 (`NOR40045914`, Stammfassung BGBl. I Nr. 100/2003).

Zitate (Rechtsgrundlage):
* **§ 98a Abs 1 StVO 1960 (geltende Fassung `NOR40220070`, Sätze 1 bis 3):** „Wenn es zur Erhöhung oder Gewährleistung der Verkehrssicherheit oder zur Fernhaltung von Gefahren oder Belästigungen, insbesondere durch Lärm, Geruch oder Schadstoffe und zum Schutz der Bevölkerung oder der Umwelt dringend erforderlich erscheint, darf die Behörde zur automationsunterstützten Feststellung einer Überschreitung einer ziffernmäßig festgesetzten zulässigen Höchstgeschwindigkeit bildverarbeitende technische Einrichtungen verwenden, mit denen die durchschnittliche Fahrgeschwindigkeit eines Fahrzeuges auf einer festgelegten Wegstrecke gemessen werden kann. Diese technischen Einrichtungen umfassen jeweils alle Anlagenteile, die dem vorgenannten Zweck dienen. Die Messstrecke ist durch Verordnung festzulegen.“
* **§ 98a Abs 1 StVO 1960 (geltende Fassung, Satz 4; fehlt in `NOR40104586`):** „Der Einsatz dieser technischen Einrichtungen ist der Landespolizeidirektion, in deren örtlichem Wirkungsbereich die festgelegte Messstrecke endet, sieben Tage vor seinem Beginn für Zwecke des Abs. 2 erster Satz mitzuteilen.“
* **§ 98a Abs 4 StVO 1960 (beide Fassungen):** „Beginn und Ende der mit einer technischen Einrichtung gemäß Abs. 1 überwachten Messstrecke sind anzukündigen.“
* **§ 100 Abs 5b StVO 1960 (alte Fassung, `NOR40065127`, Stand 2007):** „Werden zur Feststellung einer Überschreitung … automatische Geschwindigkeitsmesssysteme verwendet … gilt die Messstrecke als Ort der Begehung …“ (verkürzt zitiert: der Absatz regelt den Tatort, enthält keine ausdrückliche Verordnungsermächtigung; heute steht diese Regel in Abs 5d, `NOR40261458`, und Abs 5b ist eine andere Bestimmung).
* **§ 11 Abs 1 BGBlG 2004:** „Verlautbarungen im Bundesgesetzblatt mit verbindlichem Inhalt treten, soweit darin oder gesetzlich nicht ausdrücklich anderes bestimmt ist, mit Ablauf des Tages der Freigabe zur Abfrage in Kraft. Jede Nummer des Bundesgesetzblattes hat diesen Tag zu enthalten.“ Das Modell nimmt den Tag der Ausgabe aus ‚BGBl. authentisch‘ des RIS (Ausgabedatum des Stücks, nicht das Inkrafttreten der Verordnung).

**§ 98a hat in keiner Fassung eine Beschränkung auf Autobahnen oder Schnellstraßen und keine Mindest- oder Höchstlänge der Messstrecke.** Der Wortlaut sagt nur, dass die Messstrecke durch
Verordnung festzulegen ist (Abs 1), dass Beginn und Ende anzukündigen sind (Abs 4), und dass die Behörde nur eine ‚ziffernmäßig festgesetzte zulässige Höchstgeschwindigkeit‘ überwachen darf. Deshalb gibt es hier keinen Satz
‚die Strecke liegt auf einer erlaubten Straße‘ und keinen Satz ‚die Länge liegt zwischen Mindest- und Höchstlänge‘ (beide wären ohne Rechtswert). Keine der 44 Verordnungen nennt eine Länge oder eine zulässige Höchstgeschwindigkeit; beides ist deshalb
im Schema offen (`laenge`) oder gar nicht vorhanden (die Höchstgeschwindigkeit steht in einer anderen Verordnung, § 43 StVO, nicht in dieser Gruppe).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

Siehe `AustrianLawLean/Gruppen/SectionControlPruefung.lean`.

## Nicht modelliert

* Ob eine Messstrecke ‚dringend erforderlich‘ war (§ 98a Abs 1, unbestimmter Rechtsbegriff), ob die Landespolizeidirektion verständigt wurde (Satz 4) und ob die Ankündigung (Abs 4) tatsächlich erfolgte: steht in keiner Verordnung.
* Die zulässige Höchstgeschwindigkeit der Strecke und ihre Kundmachung (§ 43 StVO, andere Verordnungen); die technische Ausführung der Anlage.
* Straßenkilometer sind Meter nach der Verordnung; die Lage der Kilometer im Gelände (Gemeinden, Ortsnamen) ist nur als Namensliste aus Titel und Text erfasst, nicht als Koordinate.
* Die Stammfassung bei geänderten Verordnungen (`geaendertDurch`): Die Daten stammen aus der geänderten Fassung; das Ergebnis ist dort `offen`.
* Wann § 98a StVO erstmals in Kraft trat und wann die einzelnen Fassungen von Abs 1 und Abs 4 galten: Die Fassungen (`NOR40104586`, `NOR40220070`) sind zitiert, aber nicht den Verordnungen nach Tag zugeordnet.
* Abschnitte, die der Wortlaut mit Rampen, ‚bzw.‘, Anmerkungen des RIS oder Schreibfehlern (‚k 2,745‘) angibt: nicht gelesen (`abschnitte := none`, alle Sätze über Abschnitte `offen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Schema der Section Control-Messstreckenverordnungen (§ 98a StVO 1960, § 11 BGBlG 2004) | `Verordnung`, `Abschnitt`, `inkraftStimmt`, `inkraftNachKundmachung`, `doppelFrei`, `zaehlrichtungStimmt`

namespace AustrianLawLean.Gruppen.SectionControl

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Autobahn (‚A 9‘) oder Schnellstraße (‚S 33‘). -/
inductive StrassenArt where
  | autobahn
  | schnellstrasse
  deriving DecidableEq, Repr

/-- Eine Straße des Bundes mit Nummer (‚A 22‘, ‚S 3‘). -/
structure Strasse where
  art : StrassenArt
  nr : Nat
  deriving DecidableEq, Repr

/-- Die technische Einrichtung, wie der Wortlaut sie nennt: ‚bildgebende‘ oder ‚bildverarbeitende technische Einrichtung‘ (so § 98a Abs 1 StVO 1960) oder ‚automatisches Geschwindigkeitsmesssystem‘
(so § 100 Abs 5b StVO 1960 alt). -/
inductive Einrichtung where
  | bildgebend
  | bildverarbeitend
  | messsystem
  deriving DecidableEq, Repr

/-- Wie die Verordnung die Messstrecke bekannt macht: ‚sind anzukündigen‘ (so § 98a Abs 4 StVO 1960) oder ‚sind anzuzeigen‘. -/
inductive Ankuendigung where
  | ankuendigen
  | anzeigen
  deriving DecidableEq, Repr

/-- Die Ermächtigung aus dem Eingang: Paragraph (‚98a‘, ‚100‘), Absatz (‚1‘, ‚5b‘), die Fundstelle der StVO, wie der Eingang sie nennt (BGBl. Nr. 159/1960), und die Fassung (‚zuletzt geändert durch …‘). -/
structure Grundlage where
  paragraph : String
  absatz : String
  stvo : Option Bgbl
  fassung : Option Bgbl
  deriving DecidableEq, Repr

/-- Eine Messstrecke. `fahrbahn` ist der Name der Richtungsfahrbahn, `fahrtrichtung` die Fahrtrichtung (wo der Wortlaut sie nennt, etwa bei Gegenverkehr), `beide`: Der Wortlaut
nennt beide Richtungsfahrbahnen oder beide Fahrtrichtungen; `beginn` und `ende` sind die Straßenkilometer in Metern (‚km 73,05‘ ist 73050; bei fallender Zählung ist `ende < beginn`), `laenge` eine im
Wortlaut ausdrücklich genannte Länge in Metern (bei keiner Verordnung der Gruppe). -/
structure Abschnitt where
  fahrbahn : Option String
  beide : Bool
  fahrtrichtung : Option String
  beginn : Nat
  ende : Nat
  laenge : Option Nat
  deriving DecidableEq, Repr

/-- Eine Aufhebung: die Verordnung (Fundstelle), die diese aufhebt oder außer Kraft setzt, und der Tag, mit dessen Ablauf sie außer Kraft tritt (`none`: ‚wird aufgehoben‘ ohne Tag). -/
structure Aufhebung where
  bgbl : Bgbl
  mitAblauf : Option Datum
  deriving DecidableEq, Repr

/-- Die Art einer Ortsangabe: ein Ort (Gemeinde, Ortsteil), ein Knoten, eine Anschlussstelle oder ein Bauwerk (Tunnel, Brücke, Hochstraße, Talübergang). -/
inductive OrtArt where
  | ort
  | knoten
  | anschlussstelle
  | bauwerk
  deriving DecidableEq, Repr

/-- Woher eine Ortsangabe stammt: aus Kurztitel oder Langtitel (`titel`) oder aus dem Wortlaut von § 1 (`text`). -/
inductive Herkunft where
  | titel
  | text
  deriving DecidableEq, Repr

/-- Eine Ortsangabe aus Titel oder Text, wörtlich (so wie die Verordnung den Namen schreibt). -/
structure Ort where
  name : String
  art : OrtArt
  herkunft : Herkunft
  deriving DecidableEq, Repr

/-- Eine Instanz der Gruppe: eine Verordnung. `titel` ist der Kurztitel des RIS; `bgbl` die Fundstelle im BGBl. II; `ausgabe` der Tag der Ausgabe des Stücks (Kundmachung, `none`, wo ‚BGBl. authentisch‘ keinen Tag
führt); `inkraft` das Inkrafttretensdatum des RIS; `inkraftText` der Tag, den der Wortlaut selbst nennt; `grundlage` die Ermächtigung aus dem Eingang (`none`: der Eingang folgt keiner bekannten Form);
`strassen` die Straßen, die § 1 nennt, `titelStrasse` die Straße im Kurztitel; `abschnitte` die gelesenen Abschnitte (`none`: nicht sicher gelesen); `ersetzt` die Verordnungen, die diese aufhebt;
`geaendertDurch` die Änderung des RIS (`none`: keine; sonst stammen die Daten aus der geänderten Fassung). -/
structure Verordnung where
  titel : String
  bgbl : Bgbl
  gesetzesnummer : String
  nor : String
  bestimmungen : List String
  ausgabe : Option Datum
  inkraft : Datum
  inkraftText : Option Datum
  grundlage : Option Grundlage
  einrichtung : Option Einrichtung
  ankuendigung : Option Ankuendigung
  titelStrasse : Option Strasse
  strassen : Option (List Strasse)
  abschnitte : Option (List Abschnitt)
  ersetzt : List Aufhebung
  orte : List Ort
  geaendertDurch : Option String
  deriving Repr

/-- Anzahl der Instanzen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def zaehle (l : List Verordnung) (p : Verordnung → Wertung) (w : Wertung) : Nat :=
  (l.filter fun v => p v == w).length

/-- Anzahl der Ergebnisse `w` in einer Ergebnisliste. -/
def anzahl (l : List Wertung) (w : Wertung) : Nat := (l.filter (· == w)).length

/-! ## Kundmachung und Inkrafttreten -/

/-- § 11 Abs 1 BGBlG 2004: Ohne eigene Bestimmung tritt die Verordnung mit Ablauf des Tages der Ausgabe in Kraft, also am Folgetag. Nennt der Wortlaut selbst einen Tag, gilt dieser
(‚soweit darin … ausdrücklich anderes bestimmt ist‘). `offen`, wo weder Ausgabe noch Text einen Tag liefern. -/
def inkraftStimmt (v : Verordnung) : Wertung :=
  match v.inkraftText, v.ausgabe with
  | some d, _ => ofBool (v.inkraft == d)
  | none, some a => ofBool (v.inkraft == Datum.folgetag a)
  | none, none => offen

/-- Das Inkrafttreten liegt nach der Ausgabe des Stücks (Kundmachung). `offen`, wo die Ausgabe nicht bekannt ist. -/
def inkraftNachKundmachung (v : Verordnung) : Wertung :=
  match v.ausgabe with
  | some a => ofBool (Datum.lt a v.inkraft)
  | none => offen

/-- Das RIS führt keine Änderung der Verordnung (`ja`): Die Abschnitte stammen aus der Stammfassung. Führt es eine (`geaendertDurch`), ist das Ergebnis `offen`: Die Daten stammen dann aus der geänderten Fassung. -/
def fassungUnveraendert (v : Verordnung) : Wertung :=
  match v.geaendertDurch with
  | none => ja
  | some _ => offen

/-! ## Ermächtigung, Einrichtung und Ankündigung -/

/-- Der Eingang stützt die Verordnung auf § 98a Abs 1 StVO 1960 (`ja`); auf eine andere Bestimmung (`nein`: Kandidat, der Eingang ist am BGBl-PDF zu prüfen; § 100 Abs 5b StVO alt regelte 2007
den Tatort, nicht die Festlegung der Messstrecke); `offen`, wo der Eingang nicht gelesen ist. -/
def ermaechtigung98a (v : Verordnung) : Wertung :=
  match v.grundlage with
  | some g => ofBool (g.paragraph == "98a" && g.absatz == "1")
  | none => offen

/-- Die StVO ist im Eingang als BGBl. Nr. 159/1960 zitiert (`ja`), mit einer anderen Fundstelle `nein` (Kandidat: Schreibfehler im Eingang); `offen`, wo der Eingang keine Fundstelle nennt. -/
def stvoFundstelle (v : Verordnung) : Wertung :=
  match v.grundlage with
  | some ⟨_, _, some b, _⟩ => ofBool (b == ⟨BglTeil.alt, 159, 1960⟩)
  | _ => offen

/-- Die im Eingang genannte Fassung der StVO ist nicht jünger als die Verordnung (Jahr des BGBl; ein Vergleich der Nummern ginge nur im selben Jahrgang und Teil). `offen`, wo der Eingang keine Fassung nennt. -/
def fassungNichtJuenger (v : Verordnung) : Wertung :=
  match v.grundlage with
  | some ⟨_, _, _, some f⟩ => ofBool (f.jahr ≤ v.bgbl.jahr)
  | _ => offen

/-- Die technische Einrichtung heißt im Wortlaut wie in § 98a Abs 1 (‚bildverarbeitende technische Einrichtung‘): `ja`. Heißt sie anders (‚bildgebend‘, ‚automatisches Geschwindigkeitsmesssystem‘), ist das Ergebnis
`offen`, nie `nein`: Es ist eine Abweichung im Wortlaut, ob die Anlage dieselbe ist, sagt keine der Verordnungen. -/
def einrichtungWortlaut (v : Verordnung) : Wertung :=
  match v.einrichtung with
  | some .bildverarbeitend => ja
  | _ => offen

/-- Die Ankündigung heißt wie in § 98a Abs 4 (‚sind anzukündigen‘): `ja`; heißt sie ‚sind anzuzeigen‘ (`anzeigen`): `nein` (Kandidat, Abweichung vom Gesetzeswortlaut); `offen`, wo der Text keines von beiden hat. -/
def ankuendigungAbs4 (v : Verordnung) : Wertung :=
  match v.ankuendigung with
  | some .ankuendigen => ja
  | some .anzeigen => nein
  | none => offen

/-! ## Straße und Abschnitte -/

/-- Die Straße im Kurztitel gehört zu den Straßen, die § 1 nennt. `offen`, wo eine der beiden Angaben fehlt. -/
def strasseImTitel (v : Verordnung) : Wertung :=
  match v.titelStrasse, v.strassen with
  | some s, some l => ofBool (l.contains s)
  | _, _ => offen

/-- Die Zählung der Straßenkilometer entlang einer Messstrecke: steigend (Beginn vor Ende), fallend oder keine (Beginn gleich Ende). -/
inductive Zaehlung where
  | steigend
  | fallend
  | keine
  deriving DecidableEq, Repr

/-- Die Zählung eines Abschnitts. -/
def Abschnitt.zaehlung (a : Abschnitt) : Zaehlung :=
  if a.beginn < a.ende then .steigend else if a.ende < a.beginn then .fallend else .keine

/-- Der kleinere der beiden Straßenkilometer in Metern. -/
def Abschnitt.untere (a : Abschnitt) : Nat := min a.beginn a.ende

/-- Der größere der beiden Straßenkilometer in Metern. -/
def Abschnitt.obere (a : Abschnitt) : Nat := max a.beginn a.ende

/-- Die Länge nach Beginn und Ende in Metern (Betrag der Differenz). -/
def Abschnitt.laengeBerechnet (a : Abschnitt) : Nat := a.obere - a.untere

/-- Die Messstrecken haben positive Länge (Beginn ungleich Ende): `ja`; sonst `nein`; `offen`, wo die Abschnitte nicht gelesen sind. -/
def streckePositiv (v : Verordnung) : Wertung :=
  match v.abschnitte with
  | none => offen
  | some l => ofBool (!l.isEmpty && l.all fun a => a.beginn != a.ende)

/-- Die genannte Länge stimmt mit Ende minus Beginn überein (Betrag): `ja`; stimmt eine nicht, `nein`; `offen`, wo kein Abschnitt eine Länge nennt oder die Abschnitte nicht gelesen sind. -/
def laengeStimmt (v : Verordnung) : Wertung :=
  match v.abschnitte with
  | none => offen
  | some l =>
    if l.any (·.laenge.isSome) then ofBool (l.all fun a => match a.laenge with | some n => n == a.laengeBerechnet | none => true)
    else offen

/-- Der Name der Richtung, in der ein Abschnitt befahren wird: die Fahrtrichtung, wo der Wortlaut sie nennt, sonst der Name der Richtungsfahrbahn. `none` bei ‚beide‘ oder ohne Namen. -/
def Abschnitt.richtungsname (a : Abschnitt) : Option String :=
  if a.beide then none else match a.fahrtrichtung with
    | some n => some n
    | none => a.fahrbahn

/-- Die einzige Straße der Verordnung (`none`, wo § 1 keine oder mehrere Straßen nennt, etwa Rampen oder Querungen). -/
def Verordnung.einzigeStrasse (v : Verordnung) : Option Strasse :=
  match v.strassen with
  | some [s] => some s
  | _ => none

/-- Die Zählungen aller Abschnitte der Straße `s` in Richtung `n` in der Liste (ohne ‚keine‘). -/
def zaehlungen (l : List Verordnung) (s : Strasse) (n : String) : List Zaehlung :=
  l.flatMap fun w => match w.einzigeStrasse, w.abschnitte with
    | some t, some as =>
      if t == s then (as.filter fun a => a.richtungsname == some n && a.zaehlung != .keine).map (·.zaehlung) else []
    | _, _ => []

/-- Die Zählrichtung ist über die Liste einheitlich: Jeder Abschnitt, der eine Richtung nennt, wird auf seiner Straße in dieser Richtung in allen Verordnungen gleich gezählt (A 2 Richtung Wien fallend,
Richtung Italien steigend, und so weiter). Zwei Abschnitte derselben Verordnung, die auf derselben Straße in einander entgegengesetzten Richtungen liegen, müssen entgegengesetzt gezählt sein (das
ist die Folge, wenn die Richtungen verschieden sind). `ja`, wo alle benannten Abschnitte einheitlich sind; `nein`, wo einer gegen einen anderen derselben Richtung zählt (Kandidat: Vertauschung von Beginn und Ende
oder der Richtung); `offen`, wo kein Abschnitt Straße und Richtung nennt. -/
def zaehlrichtungStimmt (l : List Verordnung) (v : Verordnung) : Wertung :=
  match v.einzigeStrasse, v.abschnitte with
  | some s, some as =>
    let benannt := as.filterMap fun a => match a.richtungsname with
      | some n => if a.zaehlung == .keine then none else some (n, a.zaehlung)
      | none => none
    if benannt.isEmpty then offen
    else ofBool (benannt.all fun (n, z) => (zaehlungen l s n).all (· == z))
  | _, _ => offen

/-! ## Aufhebungen -/

/-- Die Fundstelle `a` ist älter als `b`: früherer Jahrgang, oder im selben Jahrgang und Teil die kleinere Nummer. Im selben Jahrgang in verschiedenen Teilen ist die Reihenfolge nicht entscheidbar (`none`). -/
def aelterAls (a b : Bgbl) : Option Bool :=
  if a.jahr < b.jahr then some true
  else if b.jahr < a.jahr then some false
  else if a.teil == b.teil then some (a.nr < b.nr)
  else none

/-- Jede aufgehobene Verordnung ist älter als die Verordnung selbst: `ja`; ist eine nicht älter (auch dieselbe), `nein`. `offen`, wo die Verordnung keine aufhebt. -/
def aufhebungAelter (v : Verordnung) : Wertung :=
  if v.ersetzt.isEmpty then offen
  else v.ersetzt.foldl (fun r a => und r (match aelterAls a.bgbl v.bgbl with | some b => ofBool b | none => offen)) ja

/-- Wo die Aufhebung einen Tag nennt (‚tritt mit Ablauf des d außer Kraft‘), schließt die neue Verordnung nahtlos an: Sie tritt am Folgetag von `d` in Kraft (`ja`), sonst `nein`. `offen`, wo keine Aufhebung einen Tag nennt. -/
def ersatzNahtlos (v : Verordnung) : Wertung :=
  let mit := v.ersetzt.filterMap (·.mitAblauf)
  if mit.isEmpty then offen else ofBool (mit.all fun d => v.inkraft == Datum.folgetag d)

/-- Keine aufgehobene Verordnung steht noch im Bestand der Gruppe (alle 44 gelten laut RIS): `ja`; steht eine noch im Bestand, `nein` (Kandidat: Das RIS führt eine Verordnung als geltend, die eine andere aufgehoben hat).
`offen`, wo die Verordnung keine aufhebt. -/
def ersetztNichtImBestand (l : List Verordnung) (v : Verordnung) : Wertung :=
  if v.ersetzt.isEmpty then offen
  else ofBool (v.ersetzt.all fun a => !(l.any fun w => w.bgbl == a.bgbl))

/-! ## Doppelte Messstrecken -/

/-- Der erste Tag, an dem die Verordnung `v` nicht mehr gilt, nach den Aufhebungen der Liste (`none`: nicht aufgehoben, gilt bis auf Weiteres): bei ‚mit Ablauf des d‘ der Folgetag von `d`, sonst das Inkrafttreten der aufhebenden Verordnung. -/
def endeTag (l : List Verordnung) (v : Verordnung) : Option Datum :=
  let tage := l.flatMap fun w => (w.ersetzt.filter (·.bgbl == v.bgbl)).map fun a => match a.mitAblauf with
    | some d => Datum.folgetag d
    | none => w.inkraft
  tage.foldl (fun r d => match r with | none => some d | some e => if Datum.lt d e then some d else some e) none

/-- Die beiden Geltungszeiträume (`inkraft` bis `endeTag`, ausschließlich) überschneiden sich. -/
def zeitlichUeberlappt (l : List Verordnung) (v w : Verordnung) : Bool :=
  (match endeTag l w with | some e => Datum.lt v.inkraft e | none => true) &&
  (match endeTag l v with | some e => Datum.lt w.inkraft e | none => true)

/-- Zwei Abschnitte derselben Straße überlappen sich auf einer Länge größer als null Meter und in derselben Richtung (Zählung gleich, oder einer von beiden gilt für ‚beide‘). -/
def abschnittUeberlappt (a b : Abschnitt) : Bool :=
  max a.untere b.untere < min a.obere b.obere &&
  (a.beide || b.beide || a.zaehlung == b.zaehlung)

/-- `v` und `w` legen auf derselben (einzigen) Straße eine Messstrecke fest, die sich in Strecke, Richtung und Geltungszeitraum überschneidet. -/
def doppeltMit (l : List Verordnung) (v w : Verordnung) : Bool :=
  match v.einzigeStrasse, w.einzigeStrasse, v.abschnitte, w.abschnitte with
  | some s, some t, some as, some bs =>
    s == t && zeitlichUeberlappt l v w && as.any fun a => bs.any fun b => abschnittUeberlappt a b
  | _, _, _, _ => false

/-- `w` kann `v` überdecken, ist aber nicht gelesen: `w` nennt die Straße von `v` (oder mehrere Straßen, darunter diese), aber keine lesbaren Abschnitte oder nicht genau eine Straße, und die Geltungszeiträume überschneiden sich. -/
def unlesbarMit (l : List Verordnung) (s : Strasse) (v w : Verordnung) : Bool :=
  (match w.strassen with | some ss => ss.contains s | none => true) &&
  (w.abschnitte.isNone || w.einzigeStrasse.isNone) && zeitlichUeberlappt l v w

/-- **Doppel:** Keine zwei Verordnungen legen für dieselbe Straße und Richtung überlappende Messstrecken zu überlappender Geltung fest. `nein`, wo `v` mit einer anderen Verordnung der Liste doppelt (Kandidat);
`offen`, wo `v` nicht lesbar ist oder eine nicht lesbare Verordnung `v` überdecken könnte; sonst `ja`. -/
def doppelFrei (l : List Verordnung) (v : Verordnung) : Wertung :=
  match v.einzigeStrasse, v.abschnitte with
  | some s, some _ =>
    let andere := l.filter fun w => w.gesetzesnummer != v.gesetzesnummer
    if andere.any (doppeltMit l v) then nein
    else if andere.any (unlesbarMit l s v) then offen
    else ja
  | _, _ => offen

/-! ## Ortsangaben -/

/-- Eine Ortsangabe mit diesem Namen und dieser Art, aus dem Titel. -/
def Ort.imTitel (o : Ort) : Bool := o.herkunft == .titel

/-- Die Namen der Orte (ohne Bauwerke) einer Verordnung; Quelle der Gemeinde-Zuordnung auf der Webseite. -/
def Verordnung.ortNamen (v : Verordnung) : List String :=
  (v.orte.filter fun o => o.art != .bauwerk).map (·.name)

end AustrianLawLean.Gruppen.SectionControl
