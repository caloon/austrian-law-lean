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

Fassung: RIS, Straßenverkehrsordnung 1960 (StVO) § 98a in drei Fassungen: `NOR40104586` (26. März 2009 bis 24. Mai 2018, Abs 1 ohne Satz 4), `NOR40202088` (25. Mai 2018 bis 27. Dezember 2019, Satz 4 neu) und
`NOR40220070` (ab 28. Dezember 2019, geltend, im RIS abgerufen für den Stichtag 17. Dezember 2026); Straßenverkehrsordnung 1960 § 100 in drei Fassungen: `NOR40065127` (1. Juli 2005 bis 25. März 2009, Abs 5b: Tatort der Messstrecke),
`NOR40175093` (6. Oktober 2015 bis 16. Mai 2018: Abs 5b ist das Organmandat, die Tatortregel steht in Abs 5d) und `NOR40261458` (geltend, Abs 5d); Bundesgesetzblattgesetz 2004 § 11 (`NOR40045914`, Stammfassung BGBl. I Nr. 100/2003).

Zitate (Rechtsgrundlage):
* **§ 98a Abs 1 StVO 1960 (Sätze 1 bis 3, in allen drei Fassungen wortgleich: `NOR40104586`, `NOR40202088`, `NOR40220070`):** „Wenn es zur Erhöhung oder Gewährleistung der Verkehrssicherheit oder zur Fernhaltung von Gefahren oder Belästigungen, insbesondere durch Lärm, Geruch oder Schadstoffe und zum Schutz der Bevölkerung oder der Umwelt dringend erforderlich erscheint, darf die Behörde zur automationsunterstützten Feststellung einer Überschreitung einer ziffernmäßig festgesetzten zulässigen Höchstgeschwindigkeit bildverarbeitende technische Einrichtungen verwenden, mit denen die durchschnittliche Fahrgeschwindigkeit eines Fahrzeuges auf einer festgelegten Wegstrecke gemessen werden kann. Diese technischen Einrichtungen umfassen jeweils alle Anlagenteile, die dem vorgenannten Zweck dienen. Die Messstrecke ist durch Verordnung festzulegen.“
* **§ 98a Abs 1 StVO 1960 (Satz 4 seit 25. 5. 2018: `NOR40202088` und `NOR40220070`; fehlt in `NOR40104586`):** „Der Einsatz dieser technischen Einrichtungen ist der Landespolizeidirektion, in deren örtlichem Wirkungsbereich die festgelegte Messstrecke endet, sieben Tage vor seinem Beginn für Zwecke des Abs. 2 erster Satz mitzuteilen.“
* **§ 98a Abs 4 StVO 1960 (alle drei Fassungen):** „Beginn und Ende der mit einer technischen Einrichtung gemäß Abs. 1 überwachten Messstrecke sind anzukündigen.“
* **§ 100 Abs 5b StVO 1960 (Fassung 2007, `NOR40065127`, bis 25. 3. 2009):** „Werden zur Feststellung einer Überschreitung … automatische Geschwindigkeitsmesssysteme verwendet … gilt die Messstrecke als Ort der Begehung …“ (verkürzt zitiert: der Absatz regelt den Tatort, enthält keine ausdrückliche Verordnungsermächtigung; § 98a gab es damals noch nicht).
* **§ 100 Abs 5b StVO 1960 (Fassung `NOR40175093`, 6. 10. 2015 bis 16. 5. 2018):** „Bei mit Messgeräten festgestellten Überschreitungen der auf Autobahnen erlaubten Höchstgeschwindigkeit von 130 km/h können - sofern in diesen Fällen nicht Umstände im Sinne des § 99 Abs. 2 lit. c vorliegen – die Bestimmungen des § 50 VStG mit der Maßgabe angewendet werden, dass …“ (Organmandat, keine Messstrecke); die Tatortregel steht dort in Abs 5d: „… gilt die Messstrecke als Ort der Begehung der Übertretung.“ Spätestens seit dem 6. 10. 2015 steht die Tatortregel also in Abs 5d (davor, zwischen dem 1. 9. 2009 und dem 6. 10. 2015, ist die Fassung nicht gelesen).
* **§ 11 Abs 1 BGBlG 2004:** „Verlautbarungen im Bundesgesetzblatt mit verbindlichem Inhalt treten, soweit darin oder gesetzlich nicht ausdrücklich anderes bestimmt ist, mit Ablauf des Tages der Freigabe zur Abfrage in Kraft. Jede Nummer des Bundesgesetzblattes hat diesen Tag zu enthalten.“ Das Modell nimmt den Tag der Ausgabe aus ‚BGBl. authentisch‘ des RIS (Ausgabedatum des Stücks, nicht das Inkrafttreten der Verordnung).

**§ 98a hat in keiner Fassung eine Beschränkung auf Autobahnen oder Schnellstraßen und keine Mindest- oder Höchstlänge der Messstrecke.** Der Wortlaut sagt nur, dass die Messstrecke durch
Verordnung festzulegen ist (Abs 1), dass Beginn und Ende anzukündigen sind (Abs 4), und dass die Behörde nur eine ‚ziffernmäßig festgesetzte zulässige Höchstgeschwindigkeit‘ überwachen darf. Deshalb gibt es hier keinen Satz
‚die Strecke liegt auf einer erlaubten Straße‘ und keinen Satz ‚die Länge liegt zwischen Mindest- und Höchstlänge‘ (beide wären ohne Rechtswert). Keine der 45 Verordnungen nennt eine Länge oder eine zulässige Höchstgeschwindigkeit; beides ist deshalb
im Schema offen (`laenge`) oder gar nicht vorhanden (die Höchstgeschwindigkeit steht in einer anderen Verordnung, § 43 StVO, nicht in dieser Gruppe).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Art der Sätze: was ein `nein` bedeutet

Nur wenige Sätze der Gruppe haben Rechtswert; die Datei sagt bei jeder Prüfung, welche Art sie ist (Review vom 17. 12. 2026, Befund 6 bis 8):

* **Rechtssatz** (`nein` heißt: Verstoß gegen eine Norm, ein Kandidat, am Text und am BGBl-PDF zu prüfen): Inkrafttreten nach § 11 Abs 1 BGBlG (`inkraftStimmt`) und nicht vor der Kundmachung (`inkraftNachKundmachung`).
* **Hinweis** (`nein` heißt: auffällig, kein Verstoß; die Norm verbietet es nicht oder die Rechtsfolge ist offen): der Eingang nennt nicht § 98a Abs 1 (`ermaechtigung98a`), zitiert die StVO falsch (`stvoFundstelle`), sagt ‚anzuzeigen‘ statt ‚anzukündigen‘
  (`ankuendigungWieAbs4`), zählt die Kilometer gegen die Mehrheit (`zaehlrichtungEinheitlich`), überlappt mit einer anderen Messstrecke (`ueberlappungsfrei`), schließt nicht nahtlos an die aufgehobene an (`ersatzNahtlos`), nennt im Kurztitel eine andere Straße als in § 1 (`strasseImTitel`).
* **Konsistenz des Bestands** (`nein` heißt: Datenfehler oder Lücke im RIS): jede aufgehobene Verordnung ist älter (`aufhebungAelter`) und nicht mehr im Bestand (`ersetztNichtImBestand`), die Strecke hat positive Länge (`streckePositiv`), die genannte Länge stimmt (`laengeStimmt`),
  das Außerkrafttreten liegt nicht vor dem Inkrafttreten (`befristungNachInkraft`).

`offen` heißt in dieser Datei zweierlei: ‚nicht gelesen‘ (der Parser hat die Angabe nicht sicher gelesen) und ‚nicht anwendbar‘ (die Verordnung hebt nichts auf, nennt keine Fundstelle der StVO, die Norm gab es zur Zeit der Verordnung noch nicht). Der Zähler der Sätze trennt beides nicht;
bei den Gegenproben steht jeweils, welches gemeint ist.

## Befunde

Siehe `AustrianLawLean/Gruppen/SectionControlPruefung.lean`.

## Nicht modelliert

* Ob eine Messstrecke ‚dringend erforderlich‘ war (§ 98a Abs 1, unbestimmter Rechtsbegriff), ob die Landespolizeidirektion verständigt wurde (Satz 4) und ob die Ankündigung (Abs 4) tatsächlich erfolgte: steht in keiner Verordnung.
* Die zulässige Höchstgeschwindigkeit der Strecke und ihre Kundmachung (§ 43 StVO, andere Verordnungen); die technische Ausführung der Anlage.
* Straßenkilometer sind Meter nach der Verordnung; die Lage der Kilometer im Gelände (Gemeinden, Ortsnamen) ist nur als Namensliste aus Titel und Text erfasst, nicht als Koordinate.
* Die Stammfassung bei geänderten Verordnungen (`geaendertDurch`): Die Daten stammen aus der geänderten Fassung (die Liste dieser Verordnungen steht im Bestandssatz).
* Eine Befristung, die nicht im Text der Verordnung selbst steht (‚2017-2018‘ im Kurztitel); das Außerkrafttreten im Wortlaut (`ausserKraftText`) ist erfasst.
* Welche der drei Fassungen von § 98a (`NOR40104586`, `NOR40202088`, `NOR40220070`) bei einer Verordnung galt: Modelliert ist nur der Beginn der ersten Fassung (`beginn98a`, 26. 3. 2009); Abs 1 Satz 1 bis 3 und Abs 4 sind in allen drei Fassungen wortgleich,
  Satz 4 (Mitteilung an die Landespolizeidirektion) und Abs 2 sind nicht Gegenstand eines Satzes.
* Die Fassung von § 100 StVO zwischen dem 1. 9. 2009 und dem 6. 10. 2015 (wann die Tatortregel von Abs 5b nach Abs 5d wanderte).
* Abschnitte, die der Wortlaut mit Rampen, ‚bzw.‘, Anmerkungen des RIS oder Schreibfehlern (‚k 2,745‘) angibt: nicht gelesen (`abschnitte := none`, alle Sätze über Abschnitte `offen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Schema der Section Control-Messstreckenverordnungen (§ 98a StVO 1960, § 11 BGBlG 2004) | `Verordnung`, `Abschnitt`, `inkraftStimmt`, `inkraftNachKundmachung`, `ueberlappungsfrei`, `zaehlrichtungEinheitlich`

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

/-- Das Außerkrafttreten, das die Verordnung selbst nennt (BGBl. II Nr. 273/2021, `NOR40235301`: „tritt mit Ablauf des 22. August 2021 außer Kraft“, dort für § 1 Z 1 lit. a): der Tag, mit dessen Ablauf sie (oder eine Bestimmung von ihr) außer Kraft tritt, und ob nur ein Teil gemeint ist (`teilweise`: etwa § 1 Z 1 lit. a,
nicht die ganze Verordnung). -/
structure AusserKraft where
  mitAblauf : Datum
  teilweise : Bool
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
führt); `inkraft` das Inkrafttretensdatum des RIS; `inkraftText` der Tag, den der Wortlaut selbst nennt; `ausserKraftText` das Außerkrafttreten, das der Wortlaut selbst nennt (`none`: keines; sonst nur der Tag und ob ein Teil gemeint ist); `grundlage` die Ermächtigung aus dem Eingang (`none`: der Eingang folgt keiner bekannten Form);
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
  ausserKraftText : Option AusserKraft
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

/-- Der erste Tag, an dem § 98a StVO 1960 gilt: der 26. März 2009 (BGBl. I Nr. 16/2009; RIS `NOR40104586`). Eine Verordnung, die vor diesem Tag in Kraft trat, konnte sich nicht auf § 98a stützen und dessen Absatz 4 nicht verfehlen;
dort sind die Prüfungen nach § 98a `offen` (nicht anwendbar), nie `nein`. -/
def beginn98a : Datum := ⟨2009, 3, 26⟩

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

/-- **Konsistenz des Bestands:** Das Außerkrafttreten, das der Wortlaut nennt, liegt nicht vor dem Inkrafttreten (der Tag, mit dessen Ablauf die Verordnung außer Kraft tritt, ist nicht früher als der Tag des Inkrafttretens): `ja`; liegt er davor, `nein`
(Datenfehler oder Lücke); `offen` (nicht anwendbar), wo der Wortlaut kein Außerkrafttreten nennt. -/
def befristungNachInkraft (v : Verordnung) : Wertung :=
  match v.ausserKraftText with
  | some a => ofBool (!Datum.lt a.mitAblauf v.inkraft)
  | none => offen

/-! ## Ermächtigung, Fundstelle und Ankündigung (Hinweise) -/

/-- **Hinweis (`nein` ist kein Verstoß):** Der Eingang stützt die Verordnung auf § 98a Abs 1 StVO 1960 (`ja`); auf eine andere Bestimmung (`nein`: auffällig, am BGBl-PDF zu prüfen; ob eine falsch zitierte Grundlage die Verordnung angreifbar macht, ist nicht Gegenstand).
`offen`, wo der Eingang nicht gelesen ist (nicht gelesen) **und wo die Verordnung vor dem 26. 3. 2009 in Kraft trat** (`beginn98a`; nicht anwendbar: § 98a gab es noch nicht, die Verordnung konnte sich auf § 100 Abs 5b alt stützen, der damals die Tatortregel für
Messstrecken enthielt). -/
def ermaechtigung98a (v : Verordnung) : Wertung :=
  if Datum.lt v.inkraft beginn98a then offen
  else match v.grundlage with
    | some g => ofBool (g.paragraph == "98a" && g.absatz == "1")
    | none => offen

/-- **Hinweis:** Die StVO ist im Eingang als BGBl. Nr. 159/1960 zitiert (`ja`), mit einer anderen Fundstelle `nein` (auffällig: Schreibfehler im BGBl, die Rechtsfolge ist keine Frage dieser Prüfung); `offen`, wo der Eingang keine Fundstelle nennt (nicht anwendbar). -/
def stvoFundstelle (v : Verordnung) : Wertung :=
  match v.grundlage with
  | some ⟨_, _, some b, _⟩ => ofBool (b == ⟨BglTeil.alt, 159, 1960⟩)
  | _ => offen

/-- **Hinweis (`nein` ist keine Rechtswidrigkeit):** Die Ankündigung heißt wie in § 98a Abs 4 (‚sind anzukündigen‘): `ja`; heißt sie ‚sind anzuzeigen‘ (`anzeigen`): `nein` (die Verordnung weicht im Wortlaut vom Gesetz ab; sie wiederholt dieses nur, die Pflicht folgt aus
dem Gesetz). `offen`, wo der Text keines von beiden hat (nicht gelesen) und **vor dem 26. 3. 2009** (`beginn98a`; nicht anwendbar: Abs 4 gab es noch nicht). -/
def ankuendigungWieAbs4 (v : Verordnung) : Wertung :=
  if Datum.lt v.inkraft beginn98a then offen
  else match v.ankuendigung with
    | some .ankuendigen => ja
    | some .anzeigen => nein
    | none => offen

/-! ## Straße und Abschnitte -/

/-- **Hinweis:** Die Straße im Kurztitel gehört zu den Straßen, die § 1 nennt (`ja`); sonst `nein` (auffällig: Titel und Text einer Verordnung widersprechen einander). `offen`, wo eine der beiden Angaben fehlt (der Kurztitel nennt keine Straße: nicht anwendbar). -/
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

/-- **Konsistenz des Bestands:** Die Messstrecken haben positive Länge (Beginn ungleich Ende; § 98a Abs 1 spricht von einer ‚Wegstrecke‘): `ja`; sonst `nein`; `offen`, wo die Abschnitte nicht gelesen sind. -/
def streckePositiv (v : Verordnung) : Wertung :=
  match v.abschnitte with
  | none => offen
  | some l => ofBool (!l.isEmpty && l.all fun a => a.beginn != a.ende)

/-- **Konsistenz des Bestands:** Die genannte Länge stimmt mit Ende minus Beginn überein (Betrag): `ja`; stimmt eine nicht, `nein`; `offen`, wo kein Abschnitt eine Länge nennt (nicht anwendbar: **keine der 45 Verordnungen nennt eine**, dieser Satz ist über die Daten leer und nur
an Gegenproben und Mutanten geprüft) oder die Abschnitte nicht gelesen sind. -/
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

/-- Die Zählungen aller Abschnitte der Straße `s` in Richtung `n` in den Verordnungen der Liste außer `v` (ohne ‚keine‘). -/
def zaehlungenAndere (l : List Verordnung) (v : Verordnung) (s : Strasse) (n : String) : List Zaehlung :=
  l.flatMap fun w => if w.gesetzesnummer == v.gesetzesnummer then [] else match w.einzigeStrasse, w.abschnitte with
    | some t, some as =>
      if t == s then (as.filter fun a => a.richtungsname == some n && a.zaehlung != .keine).map (·.zaehlung) else []
    | _, _ => []

/-- `w` kann auf der Straße `s` Abschnitte haben, ist aber nicht gelesen: `w` nennt die Straße `s` (oder weiß man sie nicht), aber keine lesbaren Abschnitte oder nicht genau eine Straße. -/
def strasseUnlesbar (s : Strasse) (w : Verordnung) : Bool :=
  (match w.strassen with | some ss => ss.contains s | none => true) && (w.abschnitte.isNone || w.einzigeStrasse.isNone)

/-- Der Vergleich einer Zählung `z` mit den Zählungen `andere` derselben Straße und Richtung in den anderen Verordnungen: Mit dem eigenen Abschnitt zählt `z` so oft wie gleich gezählt wird (die anderen mit `z` und der eigene Abschnitt), so oft anders
(die anderen mit der Gegenzählung). `ja`, wo mehr gleich zählen als anders; `nein`, wo mehr anders zählen (der Abschnitt weicht von der Mehrheit ab); `offen` bei Gleichstand (zwei Verordnungen, die einander widersprechen: keine ist die Mehrheit) und wo es nichts zu vergleichen gibt. -/
def vergleichMehrheit (andere : List Zaehlung) (z : Zaehlung) : Wertung :=
  let gleich := (andere.filter (· == z)).length + 1
  let anders := (andere.filter (· != z)).length
  if andere.isEmpty then offen else if anders < gleich then ja else if gleich < anders then nein else offen

/-- **Hinweis (`nein` ist kein Verstoß):** Die Zählrichtung der Straßenkilometer ist einheitlich: Jeder Abschnitt von `v`, der eine Richtung nennt, wird auf seiner Straße in dieser Richtung wie die Mehrheit der Abschnitte der **anderen** Verordnungen gezählt
(A 2 Richtung Wien fallend, Richtung Italien steigend, und so weiter). `ja`: alle benannten Abschnitte von `v` stehen mit der Mehrheit; `nein`: ein Abschnitt zählt gegen die Mehrheit (auffällig, am BGBl-PDF zu prüfen: Vertauschung von Beginn und Ende oder der Richtung im
Text; nur die abweichende Verordnung ist `nein`, nicht die mit der Mehrheit); `offen`: nichts zu vergleichen oder Gleichstand (nicht anwendbar), `v` oder eine andere Verordnung auf derselben Straße nicht gelesen (`strasseUnlesbar`, nicht gelesen). Weil jede nicht gelesene Verordnung auf der Straße das Ergebnis
auf `offen` setzt, wird aus einem `ja` nicht später ein `nein`, wenn eine solche gelesen wird (anders als eine Zählung der nur gelesenen Verordnungen). -/
def zaehlrichtungEinheitlich (l : List Verordnung) (v : Verordnung) : Wertung :=
  match v.einzigeStrasse, v.abschnitte with
  | some s, some as =>
    if l.any fun w => w.gesetzesnummer != v.gesetzesnummer && strasseUnlesbar s w then offen
    else
      let benannt := as.filterMap fun a => match a.richtungsname with
        | some n => if a.zaehlung == .keine then none else some (n, a.zaehlung)
        | none => none
      if benannt.isEmpty then offen
      else benannt.foldl (fun r (n, z) => und r (vergleichMehrheit (zaehlungenAndere l v s n) z)) ja
  | _, _ => offen

/-! ## Aufhebungen -/

/-- Die Fundstelle `a` ist älter als `b`: früherer Jahrgang, oder im selben Jahrgang und Teil die kleinere Nummer. Im selben Jahrgang in verschiedenen Teilen ist die Reihenfolge nicht entscheidbar (`none`). -/
def aelterAls (a b : Bgbl) : Option Bool :=
  if a.jahr < b.jahr then some true
  else if b.jahr < a.jahr then some false
  else if a.teil == b.teil then some (a.nr < b.nr)
  else none

/-- **Konsistenz des Bestands:** Jede aufgehobene Verordnung ist älter als die Verordnung selbst: `ja`; ist eine nicht älter (auch dieselbe), `nein` (Datenfehler). `offen`, wo die Verordnung keine aufhebt (nicht anwendbar) oder die Reihenfolge nicht entscheidbar ist (nicht gelesen: selber Jahrgang, anderer Teil). -/
def aufhebungAelter (v : Verordnung) : Wertung :=
  if v.ersetzt.isEmpty then offen
  else v.ersetzt.foldl (fun r a => und r (match aelterAls a.bgbl v.bgbl with | some b => ofBool b | none => offen)) ja

/-- **Hinweis (kein Gebot, `nein` ist keine Rechtswidrigkeit):** Wo die Aufhebungen Tage nennen (‚tritt mit Ablauf des d außer Kraft‘), schließt die neue Verordnung bei **jeder** nahtlos an: Sie tritt am Folgetag von `d` in Kraft (`ja`); schließt sie bei einer Aufhebung nicht an
(Lücke oder Überlappung der Geltung), `nein`. `offen`, wo keine Aufhebung einen Tag nennt (nicht anwendbar). Gegenprobe mit zwei Aufhebungen, von denen eine nicht nahtlos ist: `aufhebung_gegenproben`. -/
def ersatzNahtlos (v : Verordnung) : Wertung :=
  let mit := v.ersetzt.filterMap (·.mitAblauf)
  if mit.isEmpty then offen else ofBool (mit.all fun d => v.inkraft == Datum.folgetag d)

/-- **Konsistenz des Bestands:** Keine aufgehobene Verordnung steht noch im Bestand der Gruppe (alle gelten laut RIS): `ja`; steht eine noch im Bestand, `nein` (das RIS führt eine Verordnung als geltend, die eine andere aufgehoben hat; ein RIS-Datenfehler wäre der einzige Weg,
da das RIS aufgehobene Verordnungen nicht führt). `offen`, wo die Verordnung keine aufhebt (nicht anwendbar). -/
def ersetztNichtImBestand (l : List Verordnung) (v : Verordnung) : Wertung :=
  if v.ersetzt.isEmpty then offen
  else ofBool (v.ersetzt.all fun a => !(l.any fun w => w.bgbl == a.bgbl))

/-! ## Überlappende Messstrecken (Hinweis) -/

/-- Der erste Tag, an dem die Verordnung `v` nicht mehr gilt, nach den Aufhebungen der Liste und ihrem eigenen Außerkrafttreten im Wortlaut (`none`: nicht aufgehoben, gilt bis auf Weiteres): bei ‚mit Ablauf des d‘ der Folgetag von `d`, sonst das Inkrafttreten
der aufhebenden Verordnung. Ein nur teilweises Außerkrafttreten (`teilweise`) beendet die Verordnung nicht. -/
def endeTag (l : List Verordnung) (v : Verordnung) : Option Datum :=
  let eigen := match v.ausserKraftText with
    | some ⟨d, false⟩ => [Datum.folgetag d]
    | _ => []
  let tage := eigen ++ l.flatMap fun w => (w.ersetzt.filter (·.bgbl == v.bgbl)).map fun a => match a.mitAblauf with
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
def ueberlapptMit (l : List Verordnung) (v w : Verordnung) : Bool :=
  match v.einzigeStrasse, w.einzigeStrasse, v.abschnitte, w.abschnitte with
  | some s, some t, some as, some bs =>
    s == t && zeitlichUeberlappt l v w && as.any fun a => bs.any fun b => abschnittUeberlappt a b
  | _, _, _, _ => false

/-- `w` kann `v` überdecken, ist aber nicht gelesen: `w` nennt die Straße von `v` (oder mehrere Straßen, darunter diese), aber keine lesbaren Abschnitte oder nicht genau eine Straße, und die Geltungszeiträume überschneiden sich. -/
def unlesbarMit (l : List Verordnung) (s : Strasse) (v w : Verordnung) : Bool :=
  strasseUnlesbar s w && zeitlichUeberlappt l v w

/-- **Hinweis (`nein` ist kein Verstoß):** Keine zwei Verordnungen legen für dieselbe Straße und Richtung überlappende Messstrecken zu überlappender Geltung fest. `ja`: `v` überlappt mit keiner anderen Verordnung der Liste; `nein`: `v` überlappt mit
einer anderen (auffällig; § 98a StVO verbietet das nicht, es kann eine Lücke der Aufhebung oder Absicht sein, der Text sagt es nicht); `offen`, wo `v` nicht lesbar ist oder eine nicht lesbare Verordnung `v` überdecken könnte (nicht gelesen). -/
def ueberlappungsfrei (l : List Verordnung) (v : Verordnung) : Wertung :=
  match v.einzigeStrasse, v.abschnitte with
  | some s, some _ =>
    let andere := l.filter fun w => w.gesetzesnummer != v.gesetzesnummer
    if andere.any (ueberlapptMit l v) then nein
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
