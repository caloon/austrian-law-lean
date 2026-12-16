import AustrianLawLean.Gruppen.Fundstelle
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gruppe ‚Hundertsätze der Kaufkraftausgleichszulagen‘: Schema und Prüffunktionen

Zweite Ausbaustufe von ‚Kleine Vorschriften formal erfassen‘ (16. 12. 2026). Die Gruppe `kaufkraftausgleichszulagen` (Seite „Kleine
Vorschriften“) besteht aus den monatlichen Verordnungen der Bundesministerin oder des Bundesministers für europäische und
internationale Angelegenheiten, die für im Ausland verwendete Bundesbedienstete die Hundertsätze der Kaufkraftausgleichszulage
festsetzen, je Verordnung für einen Monat. Das Schema ist starr: der Geltungsmonat, die Fundstelle im BGBl (Teil II), der Tag der
Ausgabe, das Inkrafttretensdatum, die Rechtsgrundlage aus dem Ingress und die Tabelle (je Dienstort ein Hundertsatz, ein Strich
oder, wo der RIS-Text keinen Wert führt, kein Wert). Die Instanzen stehen in
`AustrianLawLean/Gruppen/KaufkraftzulagenDaten.lean` (erzeugt von `tools/gruppen_formal.py`, nicht von Hand geändert), die Sätze
über die ganze Liste in `AustrianLawLean/Gruppen/KaufkraftzulagenPruefung.lean`. Diese Datei hat nur Schema, Belege und
Prüffunktionen, damit die Daten sie importieren können.

Fassung: RIS, § 21b GehG (`NOR40274328`, geltende Fassung am 16. Dezember 2026; `NOR40088993`, Fassung am 23. August 2007, dem
Inkrafttreten der ältesten Verordnung der Gruppe). Bundesgesetzblattgesetz 2004 § 4 (`NOR40263272`) und § 11 (`NOR40045914`, Stammfassung
BGBl. I Nr. 100/2003, ELI bgbl/i/2003/100/P11).

Zitate (Rechtsgrundlage, geltende Fassung):
* **§ 21b Abs 1 GehG:** „Dem Beamten gebührt, solange für seinen ausländischen Dienstort ein Hundertsatz nach Abs. 2 festgesetzt ist, eine Kaufkraftausgleichszulage im Ausmaß dieses Hundertsatzes seines Monatsbezuges, seiner Sonderzahlung und seiner Auslandsverwendungszulage.“
* **§ 21b Abs 2 GehG:** „Die Bundesministerin oder der Bundesminister für europäische und internationale Angelegenheiten hat im Einvernehmen mit der Bundeskanzlerin oder dem Bundeskanzler für Dienstorte im Ausland, an denen die Kaufkraft des Euro geringer ist als in Wien, durch Verordnung monatliche Hundertsätze für die Bemessung von Kaufkraftausgleichszulagen festzusetzen.“ und „Der kundgemachte Hundertsatz gilt jeweils für den in der Verordnung festgesetzten Monat.“
* **§ 21b Abs 3 GehG** (Satz 1): „Zum Zwecke der Festsetzung der monatlichen Hundertsätze nach Abs. 2 sind die Ergebnisse von wirtschaftswissenschaftlichen Kaufkrafterhebungs- und Kaufkraftberechnungsverfahren heranzuziehen, die auf möglichst zeitnahen Wirtschaftsdaten beruhen.“ (Satz 2): „Können für einzelne Dienstorte Kaufkrafterhebungen und Kaufkraftberechnungen auf Grund außerordentlicher Ereignisse im Aufenthaltsland nicht oder nur unter Aufbietung unverhältnismäßig hoher Mittel durchgeführt werden, sind für diese Dienstorte mit Bedacht auf die Gegebenheiten des jeweiligen Landes Hundertsätze näherungsweise festzusetzen.“
* **§ 21b Abs 2 GehG, Fassung ab 2007** (`NOR40088993`, Satz 1, Ressortbezeichnung damals): „Der Bundesminister für europäische und internationale Angelegenheiten hat im Einvernehmen mit dem Bundeskanzler für Dienstorte im Ausland, an denen die Kaufkraft des Euro geringer ist als in Wien, durch Verordnung monatliche Hundertsätze für die Bemessung von Kaufkraftausgleichszulagen festzusetzen.“
* **§ 4 Abs 1 Z 2 BGBlG 2004** (Auszug): „Das Bundesgesetzblatt II (BGBl. II) ist bestimmt zur Verlautbarung […] der Verordnungen der Bundesregierung und der Bundesminister […]“
* **§ 11 Abs 1 BGBlG 2004:** „Verlautbarungen im Bundesgesetzblatt mit verbindlichem Inhalt treten, soweit darin oder gesetzlich nicht ausdrücklich anderes bestimmt ist, mit Ablauf des Tages der Freigabe zur Abfrage in Kraft. Jede Nummer des Bundesgesetzblattes hat diesen Tag zu enthalten.“ Das Modell nimmt an, dass das Ausgabedatum des BGBl authentisch (Teil II) dieser Tag ist (Annahme: Ausgabedatum gleich Tag der Freigabe zur Abfrage); `Verordnung.inkraft` ist das Inkrafttretensdatum der RIS-Metadaten.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

Siehe `AustrianLawLean/Gruppen/KaufkraftzulagenPruefung.lean`.

## Nicht modelliert

* Die Höhe der Zulage (das Ausmaß ergibt sich aus Monatsbezug, Sonderzahlung und Auslandsverwendungszulage nach § 21b Abs 1 GehG),
  die Kaufkraftberechnung (§ 21b Abs 3 GehG: ‚wirtschaftswissenschaftliche Verfahren‘) und die Frage, ob ein Hundertsatz sachlich
  richtig ist.
* Eine eigene Inkrafttretensbestimmung einer Verordnung (dann ginge sie nach § 11 Abs 1 BGBlG 2004 vor: ‚soweit darin … ausdrücklich
  anderes bestimmt ist‘) und die Papierausgabe nach § 11 Abs 2 BGBlG 2004 (Fall des § 7 Abs 3): Gelesen wurde keine eigene
  Inkrafttretensbestimmung der Verordnungen; der Satz prüft nur das Ergebnis (Folgetag der Ausgabe) gegen die RIS-Metadaten.
* Ob eine Verordnung für einen Monat gilt, der vor ihrer Kundmachung begonnen hat (Rückwirkung): § 21b Abs 2 Satz 2 GehG ordnet den
  Hundertsatz dem Monat zu; ob das für Tage vor der Kundmachung gilt, ist nicht geklärt. Solche Verordnungen sind `offen`, nie ‚verletzt‘.
* Vertragsbedienstete: Der Titel der Verordnungen nennt ‚Beamte und Vertragsbedienstete des Bundes‘, § 21b Abs 1 GehG nur ‚dem Beamten‘.
  Wie die Hundertsätze auf Vertragsbedienstete (Vertragsbedienstetengesetz 1948) wirken, ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Schema der Hundertsätze der Kaufkraftausgleichszulagen (§ 21b Abs 1 bis 3 GehG, §§ 4, 11 BGBlG 2004) | `Verordnung`, `monatStimmt`, `ohneRueckwirkung`, `nachtragAendert`

namespace AustrianLawLean.Gruppen.Kaufkraftzulagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ein Kalendermonat (Jahr, Monat 1 bis 12): der Monat, für den eine Verordnung die Hundertsätze festsetzt. -/
structure Monat where
  jahr : Nat
  monat : Nat
  deriving DecidableEq, Repr

/-- Der erste Tag des Monats. -/
def Monat.erster (m : Monat) : Datum := ⟨m.jahr, m.monat, 1⟩

/-- Der letzte Tag des Monats. -/
def Monat.letzter (m : Monat) : Datum := ⟨m.jahr, m.monat, Datum.tageImMonat m.jahr m.monat⟩

/-- Der Monat als fortlaufende Zahl (Jänner 2000 gleich 24000). -/
def Monat.zaehler (m : Monat) : Nat := m.jahr * 12 + m.monat - 1

/-- Der Wert, den die Tabelle einer Verordnung bei einem Dienstort führt: ein Hundertsatz, ein Strich (so steht es im Wortlaut,
§ 21b Abs 1 GehG gewährt die Zulage nur, ‚solange … ein Hundertsatz … festgesetzt ist‘) oder gar kein Wert (im RIS-Text endet die Zeile
beim Namen; das ist eine Beobachtung am RIS-Text, keine Rechtsfolge und kein Fehler der Verordnung). -/
inductive Satz where
  | prozent (n : Nat)
  | strich
  | ohneWert
  deriving DecidableEq, Repr

/-- Eine Zeile der Tabelle: ein Dienstort im Ausland und sein Wert. `ort` ist die Stelle des Dienstorts in `orteNamen` (in
`KaufkraftzulagenDaten.lean`); so vergleicht der Kernel Dienstorte als Zahlen statt als Zeichenketten. -/
structure Zeile where
  ort : Nat
  satz : Satz
  deriving DecidableEq, Repr

/-- Die Ermächtigung, die der Ingress nennt (‚Auf Grund des § 21b Abs. 2 und 3 des Gehaltsgesetzes 1956‘): Paragraph und Absätze. -/
structure Grundlage where
  paragraph : String
  absaetze : List Nat
  deriving DecidableEq, Repr

/-- Eine weitere Tabelle derselben Verordnung, meist für einen früheren Monat (ein zweiter Paragraph ‚… für den Monat Juli 2020 wie
folgt festgesetzt‘, der einzelne Dienstorte nachträgt). Bedeutung der Felder wie bei `Verordnung`. -/
structure Nachtrag where
  monat : Option Monat
  zeilen : Option (List Zeile)
  nor : String
  deriving Repr

/-- Eine Instanz der Gruppe: eine Verordnung, die die Hundertsätze für einen Monat festsetzt. `monat` ist der Monat aus dem Wortlaut
der ersten Tabelle (‚für den Monat … wie folgt festgesetzt‘), `titelMonat` der Monat am Ende des Kurztitels (beide können verschieden
sein: das ist ein Befund, keiner wird gewählt oder geändert). `ausgabe` ist der Tag der Ausgabe des BGBl (BGBl authentisch),
`inkraft` das Inkrafttretensdatum des RIS. `zeilen` ist die Tabelle, `none`, wo sie im RIS-Text fehlt oder nicht sicher lesbar ist (etwa
als Bild). `nachtraege` sind weitere Tabellen derselben Verordnung. -/
structure Verordnung where
  monat : Option Monat
  titelMonat : Option Monat
  bgbl : Bgbl
  ausgabe : Option Datum
  inkraft : Datum
  grundlage : Option Grundlage
  zeilen : Option (List Zeile)
  nachtraege : List Nachtrag
  gesetzesnummer : String
  nor : String
  norKopf : String
  deriving Repr

/-! ## Monate, Lücken und Doppelte -/

/-- Die Geltungsmonate der Liste (Instanzen ohne gesicherten Monat fehlen hier). -/
def monate (l : List Verordnung) : List Monat := l.filterMap (·.monat)

/-- Die Geltungsmonate der Liste als fortlaufende Zahlen (`Monat.zaehler`): damit zählt der Kernel Zahlen statt Paare. -/
def monatsZaehler (l : List Verordnung) : List Nat := (monate l).map Monat.zaehler

/-- Wie oft die Liste den Monat `m` festsetzt. -/
def anzahl (l : List Verordnung) (m : Monat) : Nat := (monatsZaehler l).count m.zaehler

/-- Ein Monat, für den im Bestand keine Verordnung steht, mit dem Grund (hier nur, was belegt ist). -/
structure Luecke where
  monat : Monat
  grund : String
  deriving Repr

/-- Der Monat mit der Zahl `z` (`Monat.zaehler`) stimmt, wenn `zs` die Zahlen der festgesetzten Monate sind: genau eine Verordnung; steht
er als Lücke in `luecken`, keine; steht er in `doppelt`, genau zwei. Eine eingetragene Lücke mit Verordnung, ein eingetragener
Doppelmonat mit anderer Zahl oder ein Monat ohne Verordnung und ohne Eintrag sind jeweils ein Fehler. -/
def monatStimmtZ (zs : List Nat) (luecken : List Luecke) (doppelt : List Monat) (z : Nat) : Bool :=
  if luecken.any (·.monat.zaehler == z) then zs.count z == 0
  else if doppelt.any (·.zaehler == z) then zs.count z == 2
  else zs.count z == 1

/-- Der Monat `m` stimmt (siehe `monatStimmtZ`). -/
def monatStimmt (l : List Verordnung) (luecken : List Luecke) (doppelt : List Monat) (m : Monat) : Bool :=
  monatStimmtZ (monatsZaehler l) luecken doppelt m.zaehler

/-- Alle Monate von `von` bis `bis` (einschließlich, nach `Monat.zaehler`) stimmen. -/
def lueckenlos (l : List Verordnung) (luecken : List Luecke) (doppelt : List Monat) (von bis : Monat) : Bool :=
  (List.range' von.zaehler (bis.zaehler + 1 - von.zaehler)).all (monatStimmtZ (monatsZaehler l) luecken doppelt)

/-- Alle Instanzen tragen einen gesicherten Monat zwischen `von` und `bis`. -/
def alleImBereich (l : List Verordnung) (von bis : Monat) : Bool :=
  l.all fun v => match v.monat with
    | some m => von.zaehler ≤ m.zaehler && m.zaehler ≤ bis.zaehler
    | none => false

/-! ## Kundmachung, Inkrafttreten, Rückwirkung -/

/-- Der Tag der Ausgabe liegt vor, im oder nach dem Geltungsmonat. -/
inductive Lage where
  | vorher
  | imMonat
  | nachher
  deriving DecidableEq, Repr

/-- Wo liegt die Ausgabe des BGBl gegenüber dem Geltungsmonat? `none`, wo Monat oder Ausgabedatum fehlen. -/
def lage (v : Verordnung) : Option Lage :=
  match v.monat, v.ausgabe with
  | some m, some a =>
    if Datum.lt a m.erster then some .vorher
    else if Datum.lt m.letzter a then some .nachher
    else some .imMonat
  | _, _ => none

/-- Gilt die Verordnung ohne Rückwirkung, tritt sie also spätestens mit dem ersten Tag des Geltungsmonats in Kraft? `ja` heißt: keine
Rückwirkung (das Inkrafttreten liegt am oder vor dem Monatsersten). Sonst `offen`, nie `nein`: § 21b Abs 2 Satz 2 GehG ordnet den
Hundertsatz dem Monat zu (‚Der kundgemachte Hundertsatz gilt jeweils für den in der Verordnung festgesetzten Monat‘); ob das für Tage vor der
Kundmachung gilt, ist nicht geklärt. `offen` auch ohne gesicherten Monat. -/
def ohneRueckwirkung (v : Verordnung) : Wertung :=
  match v.monat with
  | some m => if Datum.le v.inkraft m.erster then ja else offen
  | none => offen

/-- Das Inkrafttreten ist der Folgetag der Ausgabe des BGBl: der Regelfall des § 11 Abs 1 BGBlG 2004 (‚mit Ablauf des Tages der Freigabe zur
Abfrage in Kraft‘), wenn weder die Verordnung noch ein Gesetz ausdrücklich anderes bestimmt. Annahme: Das Ausgabedatum des BGBl authentisch ist
der Tag der Freigabe zur Abfrage. `offen`, wenn die Ausgabe nicht bekannt ist. -/
def inkraftFolgetagAusgabe (v : Verordnung) : Wertung :=
  match v.ausgabe with
  | some d => ofBool (v.inkraft == Datum.folgetag d)
  | none => offen

/-- Der Ingress nennt als Ermächtigung § 21b Abs 2 und 3 GehG. `offen`, wo der Ingress nicht gelesen ist. -/
def grundlageStimmt (v : Verordnung) : Wertung :=
  match v.grundlage with
  | some g => ofBool (g.paragraph == "21b" && g.absaetze == [2, 3])
  | none => offen

/-! ## Die Tabelle -/

/-- Die Hundertsätze (ohne Striche und ohne Zeilen ohne Wert) einer Verordnung. -/
def hundertsaetze (v : Verordnung) : List Nat :=
  (v.zeilen.getD []).filterMap fun z => match z.satz with
    | .prozent n => some n
    | _ => none

/-- Die Dienstorte der Tabelle (als Stellen in `orteNamen`). -/
def orte (v : Verordnung) : List Nat := (v.zeilen.getD []).map (·.ort)

/-- Keine Zahl der Liste kommt zweimal vor. Gerechnet wird mit einer Bitmaske der schon gesehenen Zahlen (Zahl `a` gesehen, wenn
Bit `a` gesetzt ist); das ist ein Durchgang statt eines Vergleichs jedes Paares. -/
def ohneDoppelte (l : List Nat) : Bool :=
  (l.foldl (fun (r : Bool × Nat) a => (r.1 && !r.2.testBit a, r.2 ||| (1 <<< a))) (true, 0)).1

/-- Jeder Dienstort steht in der Tabelle höchstens einmal; `offen`, wo die Tabelle nicht gelesen ist. -/
def orteEindeutig (v : Verordnung) : Wertung :=
  match v.zeilen with
  | some z => ofBool (ohneDoppelte (z.map (·.ort)))
  | none => offen

/-- Misst einen Defekt des RIS-Textes, keinen der Verordnung: Jede Zeile der gelesenen Tabelle führt im RIS-Text einen Wert (Hundertsatz oder
Strich). `nein`, wo der RIS-Text bei einem Dienstort keinen Wert führt (BGBl. II Nr. 45/2008, Zürich: im authentischen BGBl steht dort 18),
`offen`, wo die Tabelle nicht gelesen ist. -/
def wertJeOrtImRisText (v : Verordnung) : Wertung :=
  match v.zeilen with
  | some z => ofBool (z.all fun a => a.satz != .ohneWert)
  | none => offen

/-- Der Monat im Kurztitel ist der Monat des Wortlauts; `offen`, wo einer der beiden fehlt. -/
def titelStimmt (v : Verordnung) : Wertung :=
  match v.monat, v.titelMonat with
  | some a, some b => ofBool (a == b)
  | _, _ => offen

/-- Alle Zeilen aller ersten Tabellen der Liste (Dienstort und Wert je Verordnung). -/
def alleZeilen (l : List Verordnung) : List Zeile := l.flatMap (·.zeilen.getD [])

/-- Alle Hundertsätze (ohne Striche und Zeilen ohne Wert) der Liste. -/
def alleHundertsaetze (l : List Verordnung) : List Nat := l.flatMap hundertsaetze

/-! ## Nachträge -/

/-- Die Verordnung der Liste, deren Geltungsmonat `m` ist (die erste, falls es mehrere gäbe). -/
def verordnungFuer (l : List Verordnung) (m : Monat) : Option Verordnung := (l.filter (·.monat == some m)).head?

/-- Der Nachtrag `n` gilt für einen früheren Monat als den der Verordnung `v`. -/
def nachtragFrueher (v : Verordnung) (n : Nachtrag) : Bool :=
  match v.monat, n.monat with
  | some a, some b => b.zaehler < a.zaehler
  | _, _ => false

/-- Ändert der Nachtrag `n` die Werte der Verordnung seines Monats? `ja`, wenn jeder Dienstort des Nachtrags in der Tabelle der
Verordnung dieses Monats mit einem anderen Wert steht; `nein`, wenn einer mit demselben Wert dort steht; sonst `offen` (kein Monat,
keine Verordnung für den Monat, keine lesbare Tabelle oder ein Dienstort, den die Tabelle nicht führt). -/
def nachtragAendert (l : List Verordnung) (n : Nachtrag) : Wertung :=
  match n.monat, n.zeilen with
  | some m, some nz =>
    match (verordnungFuer l m).bind (·.zeilen) with
    | some hz =>
      if nz.all (fun a => hz.any (fun b => b.ort == a.ort && b.satz != a.satz)) then ja
      else if nz.any (fun a => hz.any (fun b => b.ort == a.ort && b.satz == a.satz)) then nein
      else offen
    | none => offen
  | _, _ => offen

/-- Alle Instanzen erfüllen die dreiwertige Prüfung `p` (`ja`) oder keine verletzt sie und mindestens eine ist offen (`offen`);
verletzt eine, ist das Ergebnis `nein`. -/
def alle (l : List Verordnung) (p : Verordnung → Wertung) : Wertung :=
  l.foldl (fun r v => und r (p v)) ja

/-- Anzahl der Instanzen, bei denen die Prüfung `p` das Ergebnis `w` hat. -/
def zaehle (l : List Verordnung) (p : Verordnung → Wertung) (w : Wertung) : Nat :=
  (l.filter fun v => p v == w).length

end AustrianLawLean.Gruppen.Kaufkraftzulagen
