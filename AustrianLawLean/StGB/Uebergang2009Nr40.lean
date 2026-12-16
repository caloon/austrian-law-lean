import AustrianLawLean.StGB.UebergangUrteilsregel

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 40/2009 (Art. 14 StGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): Art. 14 (`NOR40105226`). Der Artikel ist ein Anmerkungsartikel der Gesamtfassung des StGB: Er regelt das Inkrafttreten und die zeitliche Geltung von Änderungen durch das 2. Gewaltschutzgesetz. Die Änderungen selbst (Art. V Z 1 bis 15 des Änderungsgesetzes) stehen bei den geänderten Paragraphen und sind nicht Gegenstand dieses Moduls.

Zitate:
* **Art. 14 StGB (BGBl. I Nr. 40/2009):**
  * Art 14 Abs 1: „Art. II und Art. V Z 1 bis Z 15 sowie Art. XIII des 2. Gewaltschutzgesetzes, BGBl. I Nr. 40/2009, treten mit 1. Juni 2009 in Kraft.“
  * Art 14 Abs 2: „Art. V Z 8 ist auch auf vor dem Inkrafttreten des 2. Gewaltschutzgesetzes, BGBl. I Nr. 40/2009 begangene Taten anzuwenden, sofern die Strafbarkeit zu diesem Zeitpunkt noch nicht erloschen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 15. Dezember 2026: Suche mit den Suchworten „BGBl. I Nr. 40/2009“ (Volltext): 0 Treffer. Das ist kein Beleg dafür, dass es keine Rechtsprechung zu den geänderten Bestimmungen gibt, denn das RIS führt Rechtssätze unter den angewandten Normen, nicht unter dem Änderungsgesetz; welche Bestimmung Art. V Z 8 des Änderungsgesetzes ändert, steht im hier gelesenen Dokument nicht, deshalb wurde auch keine Abfrage zu einem Paragraphen gemacht. Es wurde kein Rechtssatz zu Art. 14 gelesen. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil keine Rechtsprechung zum Artikel gelesen wurde.

**Wortlautfragen** (nicht als Spannung geführt):
* Abs 2 verlangt, dass die Strafbarkeit „zu diesem Zeitpunkt noch nicht erloschen ist“; „zu diesem Zeitpunkt“ ist der Zeitpunkt des Inkrafttretens. Wann Strafbarkeit erlischt (zum Beispiel durch Verjährung), regelt der Artikel nicht; das Modell führt es als Wertung erloschen.
* Abs 1 nennt Art. V „Z 1 bis Z 15“; was Art. V darüber hinaus enthält (etwa Z 16 und folgende), regelt Abs 1 nicht. Das Modell gibt dafür none (nicht: später oder nie in Kraft).
* Abs 2 sagt nichts über Taten nach dem Inkrafttreten; für sie gilt das neue Recht ohne Übergangsregel. Das Modell nennt das nichtAngeordnet (nicht einschlägig), nicht „nicht anzuwenden“.

## Befunde

* **Inkrafttreten (`inkraftDatum`):** Art. II, Art. V Z 1 bis 15 und Art. XIII des Änderungsgesetzes: 1. Juni 2009; Art. V Z 16 und andere Artikel nennt Abs 1 nicht (`inkraft_grenzen`). Z 8, auf die Abs 2 verweist, liegt im genannten Bereich (`z8_inkraft`).
* **Rückwirkung (`z8AufAlttaten`):** Eine vor dem 1. Juni 2009 begangene Tat wird erfasst, wenn die Strafbarkeit noch nicht erloschen ist; ist sie erloschen, ordnet Abs 2 nichts an, auch wenn der Tatzeitpunkt noch unbekannt ist (feststehend schlägt offen, `erloschen_schlaegt_offen`). Ist die Strafbarkeit offen und die Tat alt, bleibt das Ergebnis offen.

**Annahmen:** (1) „Inkrafttreten des 2. Gewaltschutzgesetzes“ in Abs 2 ist der 1. Juni 2009 aus Abs 1 (Art. V Z 8 gehört zum Bereich der Z 1 bis 15). (2) Eine Tat „vor dem Inkrafttreten“ ist eine Tat vor dem 1. Juni 2009 (Tag des Inkrafttretens zählt nicht dazu).

## Nicht modelliert

* Der Inhalt von Art. II, Art. V und Art. XIII des 2. Gewaltschutzgesetzes (die Änderungen selbst; sie stehen bei den geänderten Paragraphen).
* Die Frage, wann die Strafbarkeit erlischt (Verjährung, Tod, Amnestie u. a.): Wertung `erloschen`, nicht berechnet; die Verjährung rechnet `StGB.Verjaehrungsablauf`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 14 StGB (BGBl. I Nr. 40/2009: Inkrafttreten Art. II, V Z 1 bis 15, XIII, Rückwirkung Art. V Z 8) | `inkraft_grenzen`, `z8_grenzen`, `erloschen_schlaegt_offen`, `angeordnet_nur_wenn_nicht_erloschen`

namespace AustrianLawLean.StGB.Uebergang2009Nr40

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.UebergangUrteilsregel (Anordnung)

/-- Art 14 Abs 1: Der Tag des Inkrafttretens der genannten Teile des 2. Gewaltschutzgesetzes: 1. Juni 2009. -/
def inkraft2009 : Datum := ⟨2009, 6, 1⟩

/-- Art 14 Abs 1: Wann Art. `art` (römisch gezählt als Zahl: II = 2, V = 5, XIII = 13) des 2. Gewaltschutzgesetzes in Kraft tritt, soweit Abs 1
    es sagt: Art. II ganz, Art. XIII ganz, von Art. V die Z 1 bis 15 (`z`), jeweils am 1. Juni 2009. Alles andere (andere Artikel, Z 16 und
    folgende, Art. V ohne Angabe der Ziffer) nennt Abs 1 nicht (`none`, nicht „nie in Kraft“).
    @key art14/abs1 -/
def inkraftDatum (art : Nat) (z : Option Nat) : Option Datum :=
  if art = 2 ∨ art = 13 then some inkraft2009
  else if art = 5 then
    match z with
    | some n => if 1 ≤ n ∧ n ≤ 15 then some inkraft2009 else none
    | none => none
  else none

/-- Art 14 Abs 2: Art. V Z 8 ist auch auf vor dem Inkrafttreten (1. Juni 2009) begangene Taten anzuwenden, sofern die Strafbarkeit
    zu diesem Zeitpunkt noch nicht erloschen ist. Feststehende Ausschlüsse schlagen offene Eingaben: Ist die Strafbarkeit erloschen oder die
    Tat nicht vor dem Inkrafttreten begangen, ordnet Abs 2 nichts an (`nichtAngeordnet`), auch wenn die andere Eingabe fehlt.
    @key art14/abs2 -/
def z8AufAlttaten (tat : Option Datum) (erloschen : Wertung) : Option Anordnung :=
  match erloschen with
  | .ja => some .nichtAngeordnet
  | .nein =>
    match tat with
    | none => none
    | some d => if Datum.lt d inkraft2009 then some .angeordnet else some .nichtAngeordnet
  | .offen =>
    match tat with
    | some d => if Datum.lt d inkraft2009 then none else some .nichtAngeordnet
    | none => none

/-- **Satz (Grenzen von Abs 1):** Art. V Z 1 und Z 15 sind im genannten Bereich, Z 0 und Z 16 nicht; Art. II und XIII ganz; Art. III, IV
    und Art. V ohne Ziffer nicht (Abs 1 sagt dazu nichts). -/
theorem inkraft_grenzen :
    inkraftDatum 5 (some 1) = some ⟨2009, 6, 1⟩ ∧ inkraftDatum 5 (some 15) = some ⟨2009, 6, 1⟩ ∧
    inkraftDatum 5 (some 0) = none ∧ inkraftDatum 5 (some 16) = none ∧ inkraftDatum 5 none = none ∧
    inkraftDatum 2 none = some ⟨2009, 6, 1⟩ ∧ inkraftDatum 13 none = some ⟨2009, 6, 1⟩ ∧
    inkraftDatum 3 none = none ∧ inkraftDatum 4 (some 1) = none ∧ inkraftDatum 14 none = none := by
  decide

/-- **Satz (Z 8 liegt im Bereich):** Art. V Z 8, auf das Abs 2 verweist, tritt nach Abs 1 am 1. Juni 2009 in Kraft; das ist das
    „Inkrafttreten“ des Abs 2. -/
theorem z8_inkraft : inkraftDatum 5 (some 8) = some inkraft2009 := by decide

/-- **Satz (Grenzfälle der Rückwirkung):** Tat am Vortag des Inkrafttretens und Strafbarkeit nicht erloschen: angeordnet; Tat am Tag des
    Inkrafttretens oder später: nicht einschlägig; Strafbarkeit erloschen: nichts angeordnet; Strafbarkeit offen bei alter Tat: offen. -/
theorem z8_grenzen :
    z8AufAlttaten (some ⟨2009, 5, 31⟩) .nein = some .angeordnet ∧
    z8AufAlttaten (some ⟨2009, 6, 1⟩) .nein = some .nichtAngeordnet ∧
    z8AufAlttaten (some ⟨2010, 1, 1⟩) .nein = some .nichtAngeordnet ∧
    z8AufAlttaten (some ⟨2009, 5, 31⟩) .ja = some .nichtAngeordnet ∧
    z8AufAlttaten (some ⟨2009, 5, 31⟩) .offen = none ∧
    z8AufAlttaten (some ⟨2009, 6, 1⟩) .offen = some .nichtAngeordnet ∧
    z8AufAlttaten none .nein = none ∧ z8AufAlttaten none .offen = none := by
  decide

/-- **Satz (feststehend schlägt offen):** Ist die Strafbarkeit erloschen, ordnet Abs 2 nichts an, auch ohne Tatzeitpunkt. -/
theorem erloschen_schlaegt_offen (tat : Option Datum) : z8AufAlttaten tat .ja = some .nichtAngeordnet := rfl

/-- **Satz (Neutat):** Eine Tat am oder nach dem Tag des Inkrafttretens wird von Abs 2 nicht erfasst, gleich wie die Strafbarkeit
    steht (auch bei offener Wertung). -/
theorem neutat_nicht_erfasst (d : Datum) (h : Datum.lt d inkraft2009 = false) (w : Wertung) :
    z8AufAlttaten (some d) w = some .nichtAngeordnet := by
  cases w <;> simp [z8AufAlttaten, h]

/-- **Satz (Erfassung nur mit feststehendem Nicht-Erlöschen):** Abs 2 ordnet die Anwendung nur an, wenn feststeht, dass die Strafbarkeit
    nicht erloschen ist. -/
theorem angeordnet_nur_wenn_nicht_erloschen (tat : Option Datum) (w : Wertung)
    (h : z8AufAlttaten tat w = some .angeordnet) : w = .nein := by
  cases w <;> simp_all [z8AufAlttaten] <;> split at h <;> simp_all

end AustrianLawLean.StGB.Uebergang2009Nr40
