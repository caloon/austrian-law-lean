import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Anzuwendendes Recht und Vollstreckung der Erkenntnisse (§§ 62, 63 VwGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Verwaltungsgerichtshofgesetz 1985 (VwGG, Gesetzesnummer `10000795`): § 62 (`NOR40148096`), § 63 (`NOR40148097`).

Zitate:
* **§ 62 VwGG:**
  * § 62 Abs 1: „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist, ist auf das Verfahren vor dem Verwaltungsgerichtshof das AVG anzuwenden.“
  * § 62 Abs 2: „Entscheidet der Verwaltungsgerichtshof in der Sache selbst, so hat er, soweit in diesem Bundesgesetz nicht anderes bestimmt ist, jene Vorschriften anzuwenden, die das Verwaltungsgericht anzuwenden hätte.“
* **§ 63 VwGG:**
  * § 63 Abs 1: „Wenn der Verwaltungsgerichtshof einer Revision stattgegeben hat, sind die Verwaltungsgerichte und die Verwaltungsbehörden verpflichtet, in der betreffenden Rechtssache mit den ihnen zu Gebote stehenden rechtlichen Mitteln unverzüglich den der Rechtsanschauung des Verwaltungsgerichtshofes entsprechenden Rechtszustand herzustellen.“
  * § 63 Abs 2 Satz 1: „In einem Erkenntnis, mit dem der Verwaltungsgerichtshof in der Sache selbst entscheidet, hat er auch das Gericht oder die Verwaltungsbehörde zu bestimmen, das bzw. die das Erkenntnis zu vollstrecken hat.“
  * § 63 Abs 2 Satz 2: „Das Vollstreckungsverfahren richtet sich nach den für dieses Gericht bzw. diese Verwaltungsbehörde sonst geltenden Vorschriften.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz (OGH) und VwGH, mit Text, erste 10 Treffer je Paragraph (VwGH: § 62 1048 Treffer, § 63 732 Treffer; OGH: kein Treffer; mehr als zehn: nur die ersten zehn gesichtet, im Wortlaut gelesen sind die hier genannten; VfGH nicht abgefragt). Gelesen und nicht übernommen: die Rechtssätze zu § 62 Abs 1 in Steuer- und Unionsrechtsverfahren (§ 38 AVG, Aussetzung; Ra 2023/13/0029, Ro 2024/15/0012 und andere), weil sie die Anwendung des AVG im Einzelfall betreffen, nicht die Regel des § 62 Abs 1. Im Modell:
* **§ 62 Abs 1, VwGH Ra 2025/15/0008, 15. 4. 2025** (`ECLI:AT:VWGH:2025:RA2025150008.L04`, Stammrechtssatz 91/16/0069): »Gem § 33 Abs 3 AVG in Verbindung mit § 62 Abs 1 VwGG werden die Tage des Postenlaufes in die Frist nicht eingerechnet.« Die Fristrechnung des AVG steht in `AustrianLawLean.AVG.Fristen`; hier wird nur die Verweisung modelliert (`abs1`).
* **§ 62 Abs 1, VwGH Ra 2023/13/0171, 19. 12. 2025** (`ECLI:AT:VWGH:2025:RA2023130171.L06`): »Der vom VwGH zugesprochene Aufwandersatz unterliegt daher keiner Verzinsung (vgl. § 62 Abs. 1 VwGG).« Im Modell nicht gerechnet (kein Zinsmodell); als Grenze der Verweisung auf die ZPO im Text festgehalten.
* **§ 63 Abs 1, VwGH Ra 2025/06/0189, 13. 11. 2025** (`ECLI:AT:VWGH:2025:RA2025060189.L01`): »Eine Bindung an die Rechtsansicht des VwGH besteht nur insoweit, als die Rechtsansicht für die Aufhebung des angefochtenen Erkenntnisses maßgebend, das heißt "tragende Begründung" der Aufhebung war.« Im Modell die Wertung „tragend“ (`bindung`).
* **§ 63 Abs 1, VwGH Ra 2022/04/0026, 15. 4. 2026** (`ECLI:AT:VWGH:2026:RA2022040026.L06`): »Die Bestimmung des § 63 Abs. 1 VwGG ist nicht auf Einstellungsbeschlüsse gemäß § 38 Abs. 4 VwGG anwendbar.« Im Modell `Bindung.nichtAnwendbar`.
* **§ 63 Abs 1, VwGH Ra 2023/02/0051, 11. 12. 2025** (`ECLI:AT:VWGH:2025:RA2023020051.L03`, Stammrechtssatz Ro 2016/15/0041): »Auch der Verwaltungsgerichtshof ist an diese überbundene Rechtsauffassung in der Weise gebunden, dass er selbst durch einen verstärkten Senat nicht von ihr abgehen kann.« und, mit Ra 2026/02/0041, 29. 6. 2026 (`ECLI:AT:VWGH:2026:RA2026020041.L01`): »Im fortgesetzten Verfahren ist auch der Verwaltungsgerichtshof selbst gemäß § 63 Abs. 1 VwGG an die im aufhebenden Erkenntnis geäußerten Rechtsansichten gebunden« (Adressat `vwgh`, siehe Spannungen).
* **§ 63 Abs 1, VwGH Ra 2022/04/0026, 15. 4. 2026** (`ECLI:AT:VWGH:2026:RA2022040026.L04`): »Für die Bindung an die Rechtsanschauung des VwGH reicht es aus, dass der VwGH im aufhebenden Erkenntnis die eine notwendige Voraussetzung für dessen Inhalt darstellende Rechtsansicht nur implizit zum Ausdruck bringt« (die Wertung „tragend“ schließt implizite Rechtsansichten ein).

## Spannungen

### Die Bindung nach § 63 Abs 1 trifft nach dem Wortlaut nur Verwaltungsgerichte und Verwaltungsbehörden, nach der Rechtsprechung auch den Gerichtshof selbst
**Art:** Ergänzung

**Wortlaut:** § 63 Abs 1: „Wenn der Verwaltungsgerichtshof einer Revision stattgegeben hat, sind die Verwaltungsgerichte und die Verwaltungsbehörden verpflichtet, in der betreffenden Rechtssache mit den ihnen zu Gebote stehenden rechtlichen Mitteln unverzüglich den der Rechtsanschauung des Verwaltungsgerichtshofes entsprechenden Rechtszustand herzustellen.“ (`NOR40148097`)

**Rechtsprechung:** VwGH Ra 2026/02/0041, 29. 6. 2026 (`ECLI:AT:VWGH:2026:RA2026020041.L01`): »Im fortgesetzten Verfahren ist auch der Verwaltungsgerichtshof selbst gemäß § 63 Abs. 1 VwGG an die im aufhebenden Erkenntnis geäußerten Rechtsansichten gebunden«

**Modell:** `bindung` folgt der Rechtsprechung für alle drei Adressaten; `bindungWortlaut` gibt für den Gerichtshof selbst `Bindung.nichtGeregelt` (`bindung_vwgh_nur_rechtsprechung`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 63 Abs 1 „unverzüglich“: Eine Zahl von Tagen nennt der Text nicht; das Modell rechnet keine Frist.
* § 63 Abs 2 Satz 1: Was gilt, wenn der Gerichtshof in einem Erkenntnis in der Sache selbst das vollstreckende Organ nicht bestimmt hat, sagt der Text nicht; das Modell gibt `Vollstreckung.bestimmungFehlt` aus und entscheidet die Folge nicht.
* § 62 Abs 1: „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist“: ob eine Bestimmung des VwGG „anderes bestimmt“, ist eine Auslegungsfrage des Einzelfalls; das Modell nimmt sie als Tatsache (Eingabe von `abs1`).

## Befunde

* **Verweisung auf das AVG (`abs1_beispiele`):** Bestimmt das VwGG nichts, gilt das AVG; bestimmt es etwas, gilt das VwGG. Für die Entscheidung in der Sache selbst gelten die Vorschriften des Verwaltungsgerichts (`abs2_beispiele`), sonst gibt Abs 2 nichts vor (nicht `false`, sondern `none`).
* **Bindung (`bindung_beispiele`):** Nur bei einer Stattgabe und, außer bei Einstellungsbeschlüssen, in den tragenden Gründen; ein Hinweis, der nicht trägt (obiter dictum), bindet nicht. Ist offen, ob die Rechtsansicht trägt, ist die Bindung offen (`bindung_monoton`).
* **Feststehend schlägt offen (`bindung_feststehend_schlaegt_offen`):** Fehlt die Stattgabe, ist es gleichgültig, ob die Rechtsansicht trägt.
* **Vollstreckendes Organ (`vollstreckung_beispiele`):** Bestimmt der Gerichtshof das Organ, richtet sich das Verfahren nach den Vorschriften dieses Organs (Abs 2 Satz 2); eine Bestimmung ist nur bei einer Entscheidung in der Sache selbst nötig.

**Annahmen:**
* Die Eingaben „Stattgabe“, „Einstellungsbeschluss“ und „in der Sache selbst“ sind Tatsachen des Verfahrens und werden vom Aufrufer angegeben.
* Das vollstreckende Organ wird nur als Kennung (`Nat`) geführt.

## Nicht modelliert

* **Fristen und Zustellung nach dem AVG:** die Fristrechnung (Postenlauf nach § 33 Abs 3 AVG) steht in `AustrianLawLean.AVG.Fristen`.
* **Das Vollstreckungsverfahren selbst (§ 63 Abs 2 Satz 2):** Es richtet sich nach Vorschriften anderer Gesetze (Verwaltungsvollstreckungsgesetz und andere); hier nur der Verweis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62, 63 VwGG (anzuwendendes Recht, Bindung an die Rechtsansicht, Vollstreckung), VwGH Ra 2025/15/0008, Ra 2022/04/0026 | `bindung_monoton`, `bindung_feststehend_schlaegt_offen`, `bindung_vwgh_nur_rechtsprechung`, `keine_stattgabe_keine_pflicht`

namespace AustrianLawLean.VwGG.VerfahrenVollstreckung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## § 62: anzuwendendes Recht -/

/-- Woraus sich die anzuwendenden Vorschriften ergeben. -/
inductive Quelle where
  /-- Das VwGG selbst. -/
  | vwgg
  /-- Das AVG. -/
  | avg
  /-- Die Vorschriften, die das Verwaltungsgericht anzuwenden hätte. -/
  | vorschriftenDesVerwaltungsgerichts
  deriving DecidableEq, Repr

/-- Das Verfahren vor dem Verwaltungsgerichtshof: das VwGG, soweit es etwas bestimmt, sonst das AVG.
@key p62/abs1 -/
def abs1 (regeltDasVwGG : Bool) : Quelle :=
  if regeltDasVwGG then .vwgg else .avg

/-- Die Entscheidung in der Sache selbst: die Vorschriften des Verwaltungsgerichts, soweit das VwGG nichts anderes bestimmt;
`none`, wenn der Gerichtshof nicht in der Sache selbst entscheidet (Abs 2 gilt dann nicht).
@key p62/abs2 -/
def abs2 (inDerSacheSelbst regeltDasVwGG : Bool) : Option Quelle :=
  if !inDerSacheSelbst then none
  else if regeltDasVwGG then some .vwgg else some .vorschriftenDesVerwaltungsgerichts

/-! ## § 63: Bindung und Vollstreckung -/

/-- Wer an die Rechtsanschauung des Gerichtshofes gebunden sein kann. -/
inductive Adressat where
  /-- Ein Verwaltungsgericht. -/
  | verwaltungsgericht
  /-- Eine Verwaltungsbehörde. -/
  | verwaltungsbehoerde
  /-- Der Verwaltungsgerichtshof selbst im fortgesetzten Verfahren (nur nach der Rechtsprechung). -/
  | vwgh
  deriving DecidableEq, Repr

/-- Die Bindung an die Rechtsansicht eines aufhebenden Erkenntnisses. -/
inductive Bindung where
  /-- Abs 1 ist nicht anzuwenden (keine Stattgabe oder ein Einstellungsbeschluss): keine Verpflichtung nach dieser Stelle. -/
  | nichtAnwendbar
  /-- Gebunden: unverzüglich den entsprechenden Rechtszustand herzustellen. -/
  | verpflichtet
  /-- Nicht gebunden: die Äußerung trägt die Aufhebung nicht (obiter dictum). -/
  | keineBindung
  /-- Ob die Rechtsansicht die Aufhebung trägt, ist offen. -/
  | offen
  /-- Für diesen Adressaten nicht geregelt (nur Wortlaut). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Bindung nach Abs 1 in der Lesart der Rechtsprechung: bei Stattgabe (und außer bei Einstellungsbeschlüssen nach § 38 Abs 4)
sind Verwaltungsgerichte, Verwaltungsbehörden und der Gerichtshof selbst im Rahmen der tragenden Gründe gebunden.
@key p63/abs1 -/
def bindung (stattgegeben einstellungsbeschluss : Bool) (traegt : Wertung) : Bindung :=
  if !stattgegeben || einstellungsbeschluss then .nichtAnwendbar
  else match traegt with
    | .ja => .verpflichtet
    | .nein => .keineBindung
    | .offen => .offen

/-- Die Bindung nach dem bloßen Wortlaut: nur Verwaltungsgerichte und Verwaltungsbehörden sind genannt; für den Gerichtshof selbst
sagt der Wortlaut nichts. -/
def bindungWortlaut (a : Adressat) (stattgegeben einstellungsbeschluss : Bool) (traegt : Wertung) : Bindung :=
  match a with
  | .vwgh => .nichtGeregelt
  | _ => bindung stattgegeben einstellungsbeschluss traegt

/-- Wer das Erkenntnis vollstreckt, wenn der Gerichtshof in der Sache selbst entscheidet. -/
inductive Vollstreckung where
  /-- Keine Bestimmung nötig (keine Entscheidung in der Sache selbst). -/
  | nichtNoetig
  /-- Der Gerichtshof hat das Gericht oder die Behörde bestimmt; deren sonst geltende Vorschriften gelten. -/
  | organ (kennung : Nat)
  /-- Der Gerichtshof hat entschieden, aber kein Organ bestimmt: das Gesetz sagt nicht, was folgt. -/
  | bestimmungFehlt
  deriving DecidableEq, Repr

/-- Die Bestimmung des vollstreckenden Organs (Satz 1) und das anzuwendende Vollstreckungsverfahren (Satz 2: die für dieses Organ
sonst geltenden Vorschriften).
@key p63/abs2/satz1
@key p63/abs2/satz2 -/
def vollstreckung (inDerSacheSelbst : Bool) (bestimmt : Option Nat) : Vollstreckung :=
  if !inDerSacheSelbst then .nichtNoetig
  else match bestimmt with
    | some k => .organ k
    | none => .bestimmungFehlt

/-! ## Beispiele -/

/-- Beispiel zu § 62 (alle Ausgänge, beide Seiten). -/
theorem abs1_beispiele : abs1 true = .vwgg ∧ abs1 false = .avg := by decide

/-- Beispiel zu § 62 Abs 2 (alle Ausgänge): ohne Entscheidung in der Sache selbst nichts. -/
theorem abs2_beispiele :
    abs2 true false = some .vorschriftenDesVerwaltungsgerichts ∧ abs2 true true = some .vwgg ∧ abs2 false false = none := by
  decide

/-- Beispiel (alle Ausgänge von `bindung`). -/
theorem bindung_beispiele :
    bindung true false .ja = .verpflichtet ∧ bindung true false .nein = .keineBindung ∧ bindung true false .offen = .offen ∧
    bindung false false .ja = .nichtAnwendbar ∧ bindung true true .ja = .nichtAnwendbar := by
  decide

/-- Beispiel (alle Ausgänge von `vollstreckung`). -/
theorem vollstreckung_beispiele :
    vollstreckung false none = .nichtNoetig ∧ vollstreckung true (some 4) = .organ 4 ∧ vollstreckung true none = .bestimmungFehlt := by
  decide

/-! ## Sätze -/

/-- Für den Gerichtshof selbst gilt die Bindung nur nach der Rechtsprechung: Der Wortlaut sagt nichts. -/
theorem bindung_vwgh_nur_rechtsprechung :
    bindungWortlaut .vwgh true false .ja = .nichtGeregelt ∧ bindung true false .ja = .verpflichtet ∧
    bindungWortlaut .verwaltungsgericht true false .ja = .verpflichtet ∧
    bindungWortlaut .verwaltungsbehoerde true false .ja = .verpflichtet := by
  decide

/-- Feststehend schlägt offen: Ohne Stattgabe oder bei einem Einstellungsbeschluss ist die Wertung „trägt“ gleichgültig. -/
theorem bindung_feststehend_schlaegt_offen (e : Bool) (w w' : Wertung) :
    bindung false e w = bindung false e w' ∧ bindung true true w = bindung true true w' := by
  exact ⟨rfl, rfl⟩

/-- Monotonie (AGENTS.md 3.2): Wird die Wertung „trägt“ entschieden, bleibt eine entschiedene Bindung gleich. -/
theorem bindung_monoton (s e : Bool) :
    letI := Verfeinerbar.flach Bindung.offen
    Monoton (bindung s e) := by
  letI := Verfeinerbar.flach Bindung.offen
  intro a a' h
  have h' : a = Wertung.offen ∨ a = a' := h
  show bindung s e a = Bindung.offen ∨ bindung s e a = bindung s e a'
  rcases h' with h' | h'
  · subst h'
    cases s <;> cases e <;> simp [bindung]
  · subst h'
    exact Or.inr rfl

/-- Ohne Stattgabe gibt es keine Verpflichtung, auch wenn die Rechtsansicht trägt. -/
theorem keine_stattgabe_keine_pflicht (e : Bool) (w : Wertung) : bindung false e w ≠ .verpflichtet := by
  intro h
  cases h

/-- Nicht-Leerheit: Es gibt eine Lage, in der die Bindung eintritt. -/
theorem bindung_nicht_leer : ∃ w, bindung true false w = .verpflichtet := ⟨.ja, rfl⟩

/-- Eine Bestimmung des Organs ist nur bei Entscheidung in der Sache selbst nötig: Sonst ändert sie nichts. -/
theorem vollstreckung_ohne_sache_selbst (b : Option Nat) : vollstreckung false b = .nichtNoetig := rfl

end AustrianLawLean.VwGG.VerfahrenVollstreckung
