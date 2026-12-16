import AustrianLawLean.Gruppen.Fundstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gruppe ‚Akademische Grade von Universitätslehrgängen‘: Schema, Belege und Prüffunktionen

Pilot ‚Kleine Vorschriften formal erfassen‘ (16. 12. 2026). Die Gruppe `akademische-grade` (Seite „Kleine Vorschriften“)
besteht aus Verordnungen, die für einen Universitätslehrgang den akademischen Grad festlegen („Akademischer Grad …“, BGBl. II
2000 bis 2005). Das Schema ist starr: Einrichtung, Lehrgang, Grad (Wortlaut, Abkürzung, Art), Umfang (wenn der Wortlaut ihn
nennt), Inkrafttreten, Außerkrafttreten, die Rechtsgrundlagen aus dem Ingress samt Beleg im RIS, Fundstelle und Dokumentnummern.
Die Instanzen stehen in `AustrianLawLean/Gruppen/AkademischeGradeDaten.lean` (erzeugt von `tools/gruppen_formal.py`, nicht von
Hand geändert), die Sätze über die ganze Liste in `AustrianLawLean/Gruppen/AkademischeGradePruefung.lean`. Diese Datei hat
Schema, Belege und Prüffunktionen, damit die Daten sie importieren können.

Fassung: RIS, Bundesrecht konsolidiert; die Stammgesetze in der Fassung, die am Inkrafttreten der Verordnung galt (abgefragt mit
Fassung.FassungVom). Universitäts-Studiengesetz, Gesetzesnummer 10010060: § 26 in der Fassung bis 31. 8. 2001 (`NOR12128762`),
§ 26 in der Fassung vom 1. 9. 2001 bis 31. 12. 2003 (`NOR40022708`), § 79a vom 1. 9. 2001 bis 31. 12. 2003 (`NOR40022743`), § 78
(`NOR12127938`). DUK-Gesetz (Donau-Universität Krems), Gesetzesnummer 10009941: § 3 (`NOR12127612`, 15. 8. 1998 bis 30. 6. 2005).

Zitate (Rechtsgrundlagen, nur die Teile, die das Modell prüft):
* **§ 26 Abs 1 UniStG idF bis 31. 8. 2001** (Anfang): „Die Bundesministerin oder der Bundesminister hat durch Verordnung den
  akademischen Grad“ (Master of Advanced Studies, MAS) „mit einem in einen Klammerausdruck aufzunehmenden den Fachbereich
  bezeichnenden Zusatz festzulegen, der den Absolventinnen und Absolventen jener Universitätslehrgänge zu verleihen ist“, bei denen
  die Zulassung einen Studienabschluss voraussetzt und „die Lehrveranstaltungen im Ausmaß von mindestens 50 Semesterstunden
  umfassen“ (Z 2) oder 35 Semesterstunden mit Master-Thesis (Z 3).
* **§ 26 Abs 1 UniStG idF 1. 9. 2001 bis 31. 12. 2003:** „Die Bundesministerin oder der Bundesminister ist berechtigt, im jeweiligen
  Fach international gebräuchliche Mastergrade festzulegen, die den Absolventinnen und Absolventen jener Universitätslehrgänge zu
  verleihen sind“.
* **§ 79a Abs 1 UniStG idF 1. 9. 2001 bis 31. 12. 2003** (Anfang): „ist die Bundesministerin oder der Bundesminister bis zum Ablauf
  des 31. August 2003 berechtigt, durch Verordnung den akademischen Grad“ (Master of Advanced Studies, MAS) „mit einem in einen
  Klammerausdruck aufzunehmenden, den Fachbereich bezeichnenden Zusatz festzulegen“.
* **§ 3 Abs 4 DUK-Gesetz:** „Das Universitäts-Studiengesetz ist auf die Studierenden und die Studien am Universitätszentrum für
  Weiterbildung (Donau-Universität Krems) anzuwenden, soweit sich aus diesem Bundesgesetz nichts anderes ergibt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine abgefragt (die Verordnungen sind nur Gegenstand der Prüfung, kein Rechtssatz ist Beleg).

## Befunde

Siehe `AustrianLawLean/Gruppen/AkademischeGradePruefung.lean`.

## Nicht modelliert

* Der Wortlaut der Verordnung nach späteren Änderungen (BGBl. II Nr. 539/2003 ändert viele der Verordnungen von 2003; das RIS
  führt den geltenden Text, die Prüfung nimmt das Inkrafttreten der Stammverordnung).
* Übergangsrecht (§ 79a Abs 2 UniStG idF 105/2001: MAS, die nach früherem Recht festgelegt waren, dürfen weiter verliehen werden,
  wenn die Zulassung vor dem 1. 9. 2003 erfolgte): Es wird nur geprüft, was die Verordnung als Grundlage zitiert.
* „International gebräuchlich“ (§ 26 Abs 1 UniStG idF ab 1. 9. 2001) ist ein unbestimmter Rechtsbegriff: Das Ergebnis ist dort `offen`,
  nie `ja`. Die Zulassungsvoraussetzung (Studienabschluss) steht in keiner Verordnung der Gruppe.
* Der Mindestumfang (50 Semesterstunden, § 26 Abs 1 Z 2 UniStG idF bis 31. 8. 2001): Die Verordnungen nennen den Umfang nicht
  (das Feld `umfang` ist überall `none`); die Prüfung `umfangPruefung` bleibt `offen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Schema der Verordnungen „Akademischer Grad“ und Prüfung gegen §§ 26, 78, 79a UniStG und § 3 DUK-G | `Verordnung`, `gradGedeckt`, `pruefung`

namespace AustrianLawLean.Gruppen.AkademischeGrade

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Einheit eines Umfangs, soweit der Wortlaut sie nennt. -/
inductive Einheit where
  | semesterstunden
  | semester
  | ects
  deriving DecidableEq, Repr

/-- Umfang eines Lehrgangs, wie ihn der Wortlaut der Verordnung nennt (nie geraten). -/
structure Umfang where
  zahl : Nat
  einheit : Einheit
  deriving DecidableEq, Repr

/-- Die Art des Grads für die Prüfung (aus dem Wortlaut gelesen, `tools/gruppen_formal.py`, `grad_art`):
`masMitZusatz` ist ‚Master of Advanced Studies (Zusatz)‘, abgekürzt „MAS“; `masOhneZusatz` derselbe Grad ohne Klammerzusatz (oder ohne
die Abkürzung „MAS“); `mastergrad` ein anderer Grad „Master of …“ oder „Master in …“; `anderer` jeder sonstige; `unbekannt`,
wenn der Wortlaut nicht gelesen wurde. -/
inductive GradArt where
  | masMitZusatz
  | masOhneZusatz
  | mastergrad
  | anderer
  | unbekannt
  deriving DecidableEq, Repr

/-- Beleg im RIS für eine Rechtsgrundlage am Inkrafttreten der Verordnung: `fassung nor absatzDa` heißt, das RIS führt am Tag genau
eine Fassung des zitierten Paragraphen (Dokumentnummer `nor`); `absatzDa` sagt, ob der zitierte Absatz im Wortlaut dieser Fassung
steht (`none`: kein Absatz zitiert). `keine`: Das RIS führt am Tag keine Fassung dieses Paragraphen. `offen`: nicht abgefragt oder
mehrdeutig. -/
inductive Beleg where
  | fassung (nor : String) (absatzDa : Option Bool)
  | keine
  | offen
  deriving DecidableEq, Repr

/-- Eine Rechtsgrundlage aus dem Ingress (‚Gemäß § 26 Abs. 1 … UniStG, … zuletzt geändert durch BGBl. I Nr. 142/2000‘): Gesetz
(Kürzel), Paragraph, Absatz, die im Ingress zitierte Fassung des Stammgesetzes und der Beleg im RIS. -/
structure Grundlage where
  gesetz : String
  paragraph : String
  absatz : Option Nat
  fassung : Option Bgbl
  beleg : Beleg
  deriving DecidableEq, Repr

/-- Eine Verordnung, die eine andere außer Kraft setzt (‚tritt mit Ablauf des 31. März 2003 außer Kraft‘): ihre Fundstelle und
der letzte Tag ihrer Geltung. -/
structure Ersetzt where
  bgbl : Bgbl
  letzterTag : Datum
  deriving DecidableEq, Repr

/-- Eine Instanz der Gruppe: eine Verordnung „Akademischer Grad …“ im RIS-Bestand. `inkraft` ist das Inkrafttretensdatum der
Metadaten des RIS, `inkraftText` das Datum aus dem Wortlaut (‚tritt mit 1. März 2000 in Kraft‘); `ausser` das Außerkrafttretensdatum
des RIS (`none`: am Stichtag in Kraft). `grundlagen` ist `none`, wenn der Ingress nicht eindeutig gelesen wurde. -/
structure Verordnung where
  bgbl : Bgbl
  inkraft : Datum
  inkraftText : Option Datum
  ausser : Option Datum
  einrichtung : Option String
  lehrgang : Option String
  grad : Option String
  abkuerzung : Option String
  gradArt : GradArt
  umfang : Option Umfang
  grundlagen : Option (List Grundlage)
  ersetzt : List Ersetzt
  gesetzesnummer : String
  nor : String
  norGrad : Option String
  deriving Repr

/-! ## Prüfung der Rechtsgrundlagen -/

/-- Die zitierte Bestimmung gibt es am Inkrafttreten der Verordnung: das RIS führt an dem Tag eine Fassung des Paragraphen, und der
zitierte Absatz steht darin (`ja`); sonst `nein`; `offen`, wenn nicht abgefragt. -/
def grundlageGilt (g : Grundlage) : Wertung :=
  match g.beleg with
  | .fassung _ (some false) => nein
  | .fassung _ _ => ja
  | .keine => nein
  | .offen => offen

/-- Alle zitierten Rechtsgrundlagen gibt es (`ja`), eine fehlt (`nein`), oder nichts steht fest (`offen`, auch ohne gelesenen Ingress). -/
def grundlagenGelten (v : Verordnung) : Wertung :=
  match v.grundlagen with
  | none => offen
  | some [] => offen
  | some l => l.foldl (fun r g => und r (grundlageGilt g)) ja

/-! ## Prüfung des Grads gegen die Fassung des Stammgesetzes -/

/-- Was eine zitierte Bestimmung über den Grad sagt (in der am Inkrafttreten geltenden Fassung, belegt durch Dokumentnummer):
* `masAlt`: § 26 Abs 1 UniStG idF bis 31. 8. 2001: Master of Advanced Studies mit Klammerzusatz;
* `masBis letzter`: § 79a Abs 1 UniStG: derselbe Grad, aber nur, wenn die Verordnung bis zum `letzter` (31. 8. 2003) in Kraft tritt;
* `mastergradFach`: § 26 Abs 1 UniStG idF ab 1. 9. 2001: im Fach international gebräuchliche Mastergrade (unbestimmt);
* `ohneAussage`: die Bestimmung sagt nichts über den Grad (etwa § 3 Abs 4 DUK-Gesetz, § 78 Abs 1 UniStG);
* `unbekannt`: eine Fassung, die das Modell nicht kennt. -/
inductive Regel where
  | masAlt
  | masBis (letzter : Datum)
  | mastergradFach
  | ohneAussage
  | unbekannt

/-- Welche Regel gilt für die Fassung `nor` (Dokumentnummer des RIS) und den zitierten Absatz? Gesamte Paragraphen (kein Absatz)
sind `unbekannt`. -/
def regelZu (nor : String) (absatz : Option Nat) : Regel :=
  match absatz with
  | some 1 =>
    if nor == "NOR12128762" then .masAlt
    else if nor == "NOR40022708" then .mastergradFach
    else if nor == "NOR40022743" then .masBis ⟨2003, 8, 31⟩
    else if nor == "NOR12127938" then .ohneAussage
    else .unbekannt
  | some 4 => if nor == "NOR12127612" then .ohneAussage else .unbekannt
  | _ => .unbekannt

/-- Deckt die Regel den Grad der Verordnung? `ja`, `nein` oder `offen` (Wertung des Stammgesetzes unbestimmt oder Grad nicht gelesen). -/
def Regel.deckt (r : Regel) (art : GradArt) (inkraft : Datum) : Wertung :=
  match r, art with
  | _, .unbekannt => offen
  | .masAlt, .masMitZusatz => ja
  | .masAlt, _ => nein
  | .masBis letzter, .masMitZusatz => ofBool (Datum.le inkraft letzter)
  | .masBis _, _ => nein
  | .mastergradFach, .mastergrad => offen
  | .mastergradFach, _ => nein
  | .ohneAussage, _ => offen
  | .unbekannt, _ => offen

/-- Die Regeln mit Aussage über den Grad, die die zitierten Grundlagen der Verordnung in der am Inkrafttreten geltenden Fassung
tragen (Grundlagen ohne Beleg oder ohne Fassung liefern keine Regel; `ohneAussage` bleibt außen vor). -/
def gradRegeln (v : Verordnung) : List Regel :=
  match v.grundlagen with
  | none => []
  | some l => l.filterMap fun g =>
    match g.beleg with
    | .fassung nor _ => match regelZu nor g.absatz with
      | .ohneAussage => none
      | r => some r
    | _ => none

/-- Der Grad der Verordnung ist von einer der zitierten Bestimmungen getragen: `ja`, wenn eine Regel ihn deckt; `nein`, wenn jede
Regel mit Aussage ihn nicht deckt; sonst `offen` (auch, wenn keine Regel mit Aussage übrig ist). Kleene-Oder über die Regeln. -/
def gradGedeckt (v : Verordnung) : Wertung :=
  match gradRegeln v with
  | [] => offen
  | rs => rs.foldl (fun r x => oder r (x.deckt v.gradArt v.inkraft)) nein

/-- Prüfung des Mindestumfangs: nur, wenn der Wortlaut den Umfang nennt (das tut keine Verordnung der Gruppe). § 26 Abs 1 Z 2 UniStG
idF bis 31. 8. 2001 verlangt mindestens 50 Semesterstunden; Z 3 lässt 35 mit Master-Thesis genügen, die Thesis ist nicht erfasst:
unter 50 ist das Ergebnis `offen`, nicht `nein`. -/
def umfangPruefung (v : Verordnung) : Wertung :=
  match v.gradArt, v.umfang with
  | .masMitZusatz, some u =>
    if u.einheit == .semesterstunden then (if 50 ≤ u.zahl then ja else offen) else offen
  | _, _ => offen

/-- Gesamtergebnis ohne Umfang: Rechtsgrundlagen und Grad. -/
def pruefung (v : Verordnung) : Wertung := und (grundlagenGelten v) (gradGedeckt v)

/-- Gesamtergebnis mit Umfang. -/
def pruefungMitUmfang (v : Verordnung) : Wertung := und (pruefung v) (umfangPruefung v)

/-! ## Weitere Konsistenz -/

/-- Das Inkrafttreten im Wortlaut („tritt mit … in Kraft“) stimmt mit dem Datum des RIS überein (`ja`/`nein`); `offen`, wenn der
Wortlaut kein eindeutiges Datum liefert. -/
def inkraftStimmt (v : Verordnung) : Wertung :=
  match v.inkraftText with
  | some d => ofBool (d == v.inkraft)
  | none => offen

/-- Die ersetzte Verordnung ist nicht mehr im Bestand `l` (sie ist außer Kraft) und ihr letzter Geltungstag ist der Vortag des
Inkrafttretens der ersetzenden Verordnung. -/
def ersetzungStimmt (l : List Verordnung) (v : Verordnung) (e : Ersetzt) : Bool :=
  !(l.any fun w => w.bgbl == e.bgbl) && Datum.vortag v.inkraft == e.letzterTag

/-- Alle Ersetzungen der Verordnung stimmen. -/
def ersetzungenStimmen (l : List Verordnung) (v : Verordnung) : Bool := v.ersetzt.all (ersetzungStimmt l v)

/-- Anzahl der Verordnungen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def zaehle (l : List Verordnung) (p : Verordnung → Wertung) (w : Wertung) : Nat :=
  (l.filter fun v => p v == w).length

/-- Die Gesetzesnummern der Verordnungen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def nummern (l : List Verordnung) (p : Verordnung → Wertung) (w : Wertung) : List String :=
  (l.filter fun v => p v == w).map (·.gesetzesnummer)

/-- Die Fundstellen sind paarweise verschieden. -/
def fundstellenEindeutig (l : List Verordnung) : Bool :=
  l.all fun v => (l.filter fun w => w.bgbl == v.bgbl).length == 1

/-- Die Fundstellen sind nach Jahr und Nummer aufsteigend geordnet (die Reihenfolge der erzeugten Datei). -/
def nachFundstelleGeordnet : List Verordnung → Bool
  | a :: b :: rest => (a.bgbl.jahr < b.bgbl.jahr || (a.bgbl.jahr == b.bgbl.jahr && a.bgbl.nr < b.bgbl.nr)) && nachFundstelleGeordnet (b :: rest)
  | _ => true

end AustrianLawLean.Gruppen.AkademischeGrade
