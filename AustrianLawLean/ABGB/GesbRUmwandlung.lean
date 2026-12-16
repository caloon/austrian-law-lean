import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.GesbRBeschluss

/-!
# Gesellschaft bürgerlichen Rechts: Umwandlung in eine offene Gesellschaft oder Kommanditgesellschaft (§§ 1206, 1207 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`):
§ 1206 (`NOR40165252`, „Umwandlung in eine offene Gesellschaft oder Kommanditgesellschaft“, unter der Überschrift „5. Abschnitt Umwandlung“),
§ 1207 (`NOR40165253`, „Wirkung gegenüber Dritten“). Die Beschlussmehrheit nach § 1192 steht in `ABGB.GesbRBeschluss`, die Haftung nach außen in `ABGB.Gesellschaft`.

Zitate:
* **§ 1206 ABGB:** „(1) Die Gesellschafter können die Errichtung einer offenen Gesellschaft oder einer Kommanditgesellschaft und zugleich die Einbringung des der Gesellschaft gewidmeten Vermögens in die offene Gesellschaft oder Kommanditgesellschaft beschließen. In diesem Fall geht das der Gesellschaft gewidmete Vermögen einschließlich aller Rechte und Pflichten mit der Eintragung der offenen Gesellschaft oder Kommanditgesellschaft im Firmenbuch im Weg der Gesamtrechtsnachfolge auf diese Gesellschaft über. Bücherliche Rechte sind nach den dafür geltenden Vorschriften zu übertragen. (2) Die Umwandlung erfordert einen einstimmigen Gesellschafterbeschluss. Die Gesellschafter legen fest, ob die Gesellschaft in eine offene Gesellschaft oder in eine Kommanditgesellschaft umgewandelt werden soll. Sie bestimmen die für die Eintragung erforderlichen Merkmale der neuen Gesellschaft. (3) Der Umwandlungsbeschluss enthält das von den geschäftsführenden Gesellschaftern aufgestellte Verzeichnis des Gesellschaftsvermögens (§ 1178 Abs. 1). Was im Vermögensverzeichnis nicht angeführt ist, verbleibt den Gesellschaftern wie bisher.“
* **§ 1207 ABGB:** „(1) Die Gesellschafter haften nach der Umwandlung für die vorher begründeten Verbindlichkeiten auch als Gesellschafter bürgerlichen Rechts weiter. (2) Solange ein Dritter von der Umwandlung nicht verständigt wurde und sie ihm auch sonst nicht bekannt geworden ist, kann er seine Leistung mit schuldbefreiender Wirkung so erbringen, als würde die Gesellschaft bürgerlichen Rechts noch bestehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1206 (6 Treffer, alle gelesen), § 1207 (8 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **Keine Übernahme:** Alle gelesenen Rechtssätze betreffen andere Gegenstände als die heutigen Bestimmungen: **OGH RS0022185** (`ECLI:AT:OGH0002:1983:RS0022185`): »Mit dem Tod eines Gesellschafters der zweigliedrigen Gesellschaft ist die Gesellschaft bürgerlichen Rechts beendet,
  die Gesellschaft verwandelt sich in eine schlichte Miteigentumsgemeinschaft bürgerlichen Rechts.« **RS0022263** (`ECLI:AT:OGH0002:1952:RS0022263`): Bei mehr als zwei Mitgliedern bewirke der Tod eines Gesellschafters, ausgenommen eine Sonderregelung, das Ende seiner Mitgliedschaft; die Gesellschaft
  werde von den Überlebenden fortgesetzt. **RS0022180** (`ECLI:AT:OGH0002:1983:RS0022180`) und **RS0022175**: Nur wenn die Gesellschaft ein Handelsgeschäft betreibe, werde vermutet, dass sie von den Erben fortgeführt wird. **RS0022171** (`ECLI:AT:OGH0002:1981:RS0022171`: Ausscheiden bei der
  Zweimanngesellschaft), **RS0012357**, **RS0022304**, **RS0022164**, **RS0026077**, **RS0026081**, **RS0026090**, **RS0026086** (Abtretung, Fusion, Rückgabe überlassener Sachen, Vererblichkeit). Sie gehören zu den alten Zählungen der Paragraphen (der alte § 1207 handelte vom Tod eines
  Gesellschafters, der heutige von der Wirkung der Umwandlung gegenüber Dritten); für § 1188 nennt OGH RS0131121 den 1. 1. 2015 als Zeitpunkt der neuen Fassung. Das Modell verwendet sie nicht als Beleg. Zur Wirkung des Todes im heutigen Text siehe `ABGB.GesbRAufloesung` (§ 1208 Z 5).

## Befunde

* **§ 1206 Abs 2: Die Umwandlung braucht einen einstimmigen Beschluss; eine Gegenstimme verhindert sie (`umwandlung_braucht_einstimmigkeit`, `umwandlung_beispiele`).**
* **§ 1206 Abs 1 Satz 2: Das gewidmete Vermögen geht erst mit der Eintragung im Firmenbuch über, am Eintragungstag selbst (`vermoegen_nicht_vor_eintragung`, `vermoegen_ab_eintragung`, `uebergang_beispiele`).**
* **§ 1206 Abs 1 und 3: Ob übergeht, was gewidmet, aber nicht im Verzeichnis angeführt ist (oder umgekehrt), ist eine Wortlautfrage; die Lesarten weichen genau dann ab, wenn Widmung und Verzeichnis auseinanderfallen
  (`lesarten_gleich_wenn_widmung_und_verzeichnis_uebereinstimmen`, `lesarten_weichen_nur_bei_auseinanderfallen_ab`, `verzeichnis_beispiele`).**
* **§ 1207 Abs 1: Für die vorher begründeten Verbindlichkeiten haften die Gesellschafter weiter auch als Gesellschafter bürgerlichen Rechts (`haftung_weiter_nur_vorher_begruendet`).**
* **§ 1207 Abs 2: Wer weder verständigt wurde noch es sonst wusste, kann an die Gesellschaft bürgerlichen Rechts schuldbefreiend leisten (`leistung_befreit_nur_ohne_kenntnis`, `leistung_beispiele`).**

**Annahmen:** (1) Der Beschluss ist einstimmig, wenn alle Berufenen zustimmen (`ABGB.GesbRBeschluss.einstimmig`). (2) Der Übergang tritt am Tag der Eintragung ein (Wortlaut „mit der Eintragung“); die Eintragung ist Eingabe. (3) Ob ein Vermögenswert „der Gesellschaft gewidmet“ ist, ist eine Wertung
(`ja`, `nein`, `offen`).

## Nicht modelliert

* **Wortlautfragen ohne Rechtssatz zum heutigen Text:**
  * § 1206 Abs 1 Satz 2 lässt „das der Gesellschaft gewidmete Vermögen einschließlich aller Rechte und Pflichten“ übergehen; Abs 3 Satz 2 sagt, was im Vermögensverzeichnis „nicht angeführt ist, verbleibt den Gesellschaftern wie bisher“. Was für gewidmetes, aber nicht angeführtes Vermögen gilt, sagt der Wortlaut nicht;
    beide Lesarten sind geführt (`LesartVerzeichnis`).
  * § 1207 Abs 2 spricht von Leistung „mit schuldbefreiender Wirkung so erbringen, als würde die Gesellschaft bürgerlichen Rechts noch bestehen“; ob die Leistung an einen Gesellschafter oder an die Gesamtheit zu erfolgen hat, sagt der Wortlaut nicht.
* Die Form des Beschlusses, die Anmeldung zum Firmenbuch, die Bestimmung der Merkmale der neuen Gesellschaft (§ 1206 Abs 2 Satz 2 und 3), bücherliche Rechte (§ 1206 Abs 1 Satz 3), die Haftung nach dem Unternehmensrecht (siehe `UGB.Personengesellschaften`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1206, 1207 ABGB | `umwandlung_braucht_einstimmigkeit`, `vermoegen_nicht_vor_eintragung`, `lesarten_weichen_nur_bei_auseinanderfallen_ab`, `haftung_weiter_nur_vorher_begruendet`, `leistung_befreit_nur_ohne_kenntnis`

namespace AustrianLawLean.ABGB.GesbRUmwandlung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ABGB.GesbRBeschluss (einstimmig)

/-- § 1206 Abs 2 Satz 1: Die Umwandlung erfordert einen einstimmigen Gesellschafterbeschluss. `stimmen`: die Stimmen der Berufenen (`true` = Zustimmung). -/
def umwandlungBeschlossen (stimmen : List Bool) : Bool := einstimmig stimmen

/-- § 1206 Abs 1 Satz 2: Das gewidmete Vermögen geht mit der Eintragung der offenen Gesellschaft oder Kommanditgesellschaft im Firmenbuch im Weg der Gesamtrechtsnachfolge über. Ergebnis: Ist es am Stichtag übergegangen?
`eintragungAm`: Tag der Eintragung, falls sie erfolgt ist. -/
def vermoegenUebergegangen (eintragungAm : Option Datum) (stichtag : Datum) : Bool :=
  match eintragungAm with
  | none => false
  | some e => Datum.le e stichtag

/-- Lesarten zu § 1206 Abs 1 Satz 2 und Abs 3 Satz 2: Was geht über? -/
inductive LesartVerzeichnis where
  /-- Maßgeblich ist das Vermögensverzeichnis des Umwandlungsbeschlusses (Abs 3 Satz 2). -/
  | verzeichnisMassgeblich
  /-- Maßgeblich ist die Widmung für die Gesellschaft (Abs 1 Satz 2). -/
  | widmungMassgeblich
  deriving DecidableEq, Repr

/-- Geht der Vermögenswert über? `gewidmet`: gehört er zum der Gesellschaft gewidmeten Vermögen? `imVerzeichnis`: steht er im Vermögensverzeichnis? -/
def gehtUeber (l : LesartVerzeichnis) (gewidmet : Wertung) (imVerzeichnis : Bool) : Wertung :=
  match l with
  | .verzeichnisMassgeblich => ofBool imVerzeichnis
  | .widmungMassgeblich => gewidmet

/-- § 1207 Abs 1: Die Gesellschafter haften nach der Umwandlung für die vorher begründeten Verbindlichkeiten auch als Gesellschafter bürgerlichen Rechts weiter. `true`: § 1207 Abs 1 ordnet die Weiterhaftung an; `false`
heißt: Die Vorschrift sagt für später begründete Verbindlichkeiten nichts. -/
def haftetWeiterAlsGesbR (vorherBegruendet : Bool) : Bool := vorherBegruendet

/-- § 1207 Abs 2: Solange ein Dritter von der Umwandlung nicht verständigt wurde und sie ihm auch sonst nicht bekannt geworden ist, kann er mit schuldbefreiender Wirkung so leisten, als bestünde die Gesellschaft bürgerlichen Rechts noch. -/
def leistungBefreit (verstaendigt sonstBekannt : Bool) : Bool := !verstaendigt && !sonstBekannt

/-- **Befund (§ 1206 Abs 2):** Eine Gegenstimme eines Berufenen verhindert die Umwandlung, und nur Zustimmung aller beschließt sie. -/
theorem umwandlung_braucht_einstimmigkeit (stimmen : List Bool) (h : false ∈ stimmen) :
    umwandlungBeschlossen stimmen = false := by
  unfold umwandlungBeschlossen
  exact AustrianLawLean.ABGB.GesbRBeschluss.eine_gegenstimme_verhindert stimmen h

/-- Beispiele (Grenzen): drei Zustimmungen: beschlossen; zwei Zustimmungen und eine Gegenstimme: nicht. -/
theorem umwandlung_beispiele :
    umwandlungBeschlossen [true, true, true] = true ∧ umwandlungBeschlossen [true, true, false] = false := by
  decide

/-- **Befund (§ 1206 Abs 1):** Ohne Eintragung ist das Vermögen nie übergegangen. -/
theorem vermoegen_nicht_vor_eintragung (st : Datum) : vermoegenUebergegangen none st = false := rfl

/-- **Befund (§ 1206 Abs 1):** Am Tag der Eintragung ist das Vermögen übergegangen. -/
theorem vermoegen_ab_eintragung (e : Datum) : vermoegenUebergegangen (some e) e = true := by
  simp [vermoegenUebergegangen, Datum.le]

/-- Beispiele (Grenzen): Eintragung am 1. 7. 2027: am 30. 6. noch nicht, am 1. 7. und danach ja. -/
theorem uebergang_beispiele :
    vermoegenUebergegangen (some ⟨2027, 7, 1⟩) ⟨2027, 6, 30⟩ = false ∧ vermoegenUebergegangen (some ⟨2027, 7, 1⟩) ⟨2027, 7, 1⟩ = true ∧
    vermoegenUebergegangen (some ⟨2027, 7, 1⟩) ⟨2027, 7, 2⟩ = true := by
  decide +kernel

/-- **Befund (§ 1206 Abs 1 und 3):** Stimmen Widmung und Verzeichnis überein (beide ja oder beide nein), rechnen die Lesarten gleich. -/
theorem lesarten_gleich_wenn_widmung_und_verzeichnis_uebereinstimmen :
    gehtUeber .verzeichnisMassgeblich .ja true = gehtUeber .widmungMassgeblich .ja true ∧
    gehtUeber .verzeichnisMassgeblich .nein false = gehtUeber .widmungMassgeblich .nein false := by
  decide

/-- **Befund (§ 1206 Abs 1 und 3):** Weichen die Lesarten ab, steht ein entschiedener Wert der Widmung dem Verzeichnis entgegen. -/
theorem lesarten_weichen_nur_bei_auseinanderfallen_ab (w : Wertung) (v : Bool)
    (h : gehtUeber .verzeichnisMassgeblich w v ≠ gehtUeber .widmungMassgeblich w v) :
    w ≠ ofBool v := by
  cases w <;> cases v <;> simp_all [gehtUeber, ofBool]

/-- Beispiele (Grenzen): gewidmet, aber nicht im Verzeichnis: nach der ersten Lesart geht es nicht über (nein), nach der zweiten schon (ja); im Verzeichnis, aber nicht gewidmet: umgekehrt. -/
theorem verzeichnis_beispiele :
    gehtUeber .verzeichnisMassgeblich .ja false = .nein ∧ gehtUeber .widmungMassgeblich .ja false = .ja ∧
    gehtUeber .verzeichnisMassgeblich .nein true = .ja ∧ gehtUeber .widmungMassgeblich .nein true = .nein := by
  decide

/-- **Befund (§ 1207 Abs 1):** Die Weiterhaftung als Gesellschafter bürgerlichen Rechts betrifft die vorher begründeten Verbindlichkeiten, nicht die späteren. -/
theorem haftung_weiter_nur_vorher_begruendet :
    haftetWeiterAlsGesbR true = true ∧ haftetWeiterAlsGesbR false = false := by decide

/-- **Befund (§ 1207 Abs 2):** Schuldbefreiend leisten kann der Dritte nur, wenn er weder verständigt wurde noch es sonst wusste. -/
theorem leistung_befreit_nur_ohne_kenntnis (v b : Bool) : leistungBefreit v b = true ↔ v = false ∧ b = false := by
  cases v <;> cases b <;> simp [leistungBefreit]

/-- Beispiele (Grenzen): ohne Kenntnis: befreit; verständigt oder sonst bekannt: nicht. -/
theorem leistung_beispiele :
    leistungBefreit false false = true ∧ leistungBefreit true false = false ∧ leistungBefreit false true = false := by
  decide

end AustrianLawLean.ABGB.GesbRUmwandlung
