import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Gebärdensprachdolmetscher (§ 73a ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 73a (`NOR40105041`).

Zitate:
* **§ 73a ZPO:**
  * § 73a Abs 1 Satz 1: „Ist eine Partei gehörlos, hochgradig hörbehindert oder sprachbehindert, so ist dem Verfahren ein Dolmetscher für die Gebärdensprache beizuziehen, sofern sich die Partei in dieser verständigen kann.“
  * § 73a Abs 1 Satz 2: „Die Kosten des Dolmetschers trägt der Bund.“
  * § 73a Abs 2 Satz 1: „Der Bund trägt auch die Gebärdensprachdolmetscher-Kosten, die die Partei für den zur Führung des Verfahrens notwendigen Kontakt mit ihrem Rechtsvertreter aufgewendet hat.“
  * § 73a Abs 2 Satz 2: „Diese sind ihr bis zu dem Ausmaß zu vergüten, das sich in sinngemäßer Anwendung der Bestimmungen des Gebührenanspruchsgesetzes 1975 ergibt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 73a (1 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 73a, OGH **RS0133001** (`ECLI:AT:OGH0002:2020:RS0133001`, 3Ob242/19p; 2020-01-22): »§ 73a ZPO bezieht sich ausschließlich auf die Kommunikation des Betroffenen mit dem Gericht, sei es in oder außerhalb einer Verhandlung (Tagsatzung), sodass seine Anwendung auf die Kommunikation des Betroffenen mit seinem gesetzlichen Vertreter keinesfalls in Betracht kommt. Nach § 73a Abs 2 ZPO muss die Partei selbst für einen Dolmetscher sorgen und dessen Gebühren vorerst selbst tragen.« Modelliert: Kosten des Kontakts mit dem gesetzlichen Vertreter trägt der Bund nach § 73a nicht (`bundTraegtKontaktkosten`, Rechtsprechung); »vorerst selbst tragen« (Vorfinanzierung durch die Partei) ist nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 73a Abs 1 Satz 1 nennt „gehörlos, hochgradig hörbehindert oder sprachbehindert“; ob eine Person hochgradig hörbehindert ist, ist eine Wertung (`Beeintraechtigung`). Für Personen, die sich nicht in der Gebärdensprache verständigen können, ordnet die Bestimmung nichts an (`dolmetscherBeizuziehen`: `nichtGeregelt`, kein Umkehrschluss auf ein Verbot).
* § 73a Abs 2 Satz 1 nennt „Rechtsvertreter“. Dass die Kosten des Kontakts mit dem gesetzlichen Vertreter nicht darunter fallen, ergibt sich aus OGH RS0133001; ein Auseinandergehen von Wortlaut und Rechtsprechung ist nicht belegt.
* § 73a Abs 2 Satz 2 verweist für das Ausmaß auf eine „sinngemäße Anwendung“ des Gebührenanspruchsgesetzes 1975; die Beträge stehen dort und sind hier Eingabe.

## Befunde

* **Beiziehung (`beizuziehen_beispiele`, `beizuziehen_ohne_verstaendigung_nicht_offen`):** Die Pflicht besteht, wenn eine der drei Beeinträchtigungen vorliegt und die Partei sich in der Gebärdensprache verständigen kann. Kann sie das nicht, ist das Ergebnis `nichtGeregelt`, auch wenn die Beeinträchtigung offen ist (feststehend schlägt offen).
* **Kosten (`kosten_beispiele`):** Der Bund trägt die Kosten des beigezogenen Dolmetschers und die notwendigen Kosten des Kontakts mit dem Rechtsvertreter; für den gesetzlichen Vertreter besteht keine Pflicht des Bundes (RS0133001).
* **Vergütung (`verguetung_beispiele`, `verguetung_hoechstens_aufwand`, `verguetung_hoechstens_gebuehrenausmass`):** Vergütet wird der Aufwand bis zum Ausmaß nach dem Gebührenanspruchsgesetz; der Betrag ist der kleinere der beiden und liegt an den Grenzen genau darauf.
* **Monotonie:** `dolmetscherBeizuziehen_monoton` (Schnittstelle `Grundlagen.WertungSchnittstelle`).

**Annahmen:** Die Beeinträchtigungen sind Wertungen (Voreinstellung gibt es nicht); das Ausmaß nach dem Gebührenanspruchsgesetz 1975 ist ein Betrag in Cent, den der Aufrufer einsetzt.

## Mutationstest

`tools/mutiere.py`: 9 Mutanten, 9 gültig, 8 getötet, 1 überlebt, 0 ungültig. Sätze ohne brechenden Mutanten: keine (0 von 7); Definitionen ohne Killer: keine. Der Überlebende vertauscht die Argumente von `Wertung.oder` in `Beeintraechtigung.vorliegt`; `Wertung.oder` ist kommutativ (für alle neun Wertungspaare nachgerechnet), der Mutant ist gleichwertig.

## Nicht modelliert

* Die Vorfinanzierung der Dolmetschkosten durch die Partei („vorerst selbst tragen“, RS0133001) und die Bestimmung der Gebühren nach dem Gebührenanspruchsgesetz 1975 im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 73a ZPO, OGH RS0133001 | `beizuziehen_ohne_verstaendigung_nicht_offen`, `dolmetscherBeizuziehen_monoton`, `verguetung_hoechstens_aufwand`, `verguetung_hoechstens_gebuehrenausmass`

namespace AustrianLawLean.ZPO.Gebaerdensprachdolmetscher

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Die Beeinträchtigung einer Partei nach § 73a Abs 1 Satz 1; jede der drei Alternativen ist eine Wertung ohne Voreinstellung. -/
structure Beeintraechtigung where
  /-- Die Partei ist gehörlos. -/
  gehoerlos : Wertung
  /-- Die Partei ist hochgradig hörbehindert. -/
  hochgradigHoerbehindert : Wertung
  /-- Die Partei ist sprachbehindert. -/
  sprachbehindert : Wertung

/-- Liegt eine der drei Beeinträchtigungen vor? Die Alternativen sind durch „oder“ verbunden. -/
def Beeintraechtigung.vorliegt (b : Beeintraechtigung) : Wertung :=
  Wertung.oder b.gehoerlos (Wertung.oder b.hochgradigHoerbehindert b.sprachbehindert)

/-- Ist dem Verfahren ein Dolmetscher für die Gebärdensprache beizuziehen? Ja (`besteht`), wenn eine Beeinträchtigung vorliegt und sich die Partei
    in der Gebärdensprache verständigen kann. Kann sie das nicht, sagt die Bestimmung nichts (`nichtGeregelt`); das schlägt eine offene
    Beeinträchtigung (feststehend schlägt offen).
    @key p73a/abs1/satz1 -/
def dolmetscherBeizuziehen (b : Beeintraechtigung) (kannSichInGebaerdenspracheVerstaendigen : Bool) : Ausgang :=
  if !kannSichInGebaerdenspracheVerstaendigen then .nichtGeregelt
  else Ausgang.ausWertung b.vorliegt

theorem beizuziehen_beispiele :
    dolmetscherBeizuziehen ⟨.ja, .nein, .nein⟩ true = .besteht ∧ dolmetscherBeizuziehen ⟨.nein, .ja, .nein⟩ true = .besteht ∧
    dolmetscherBeizuziehen ⟨.nein, .nein, .ja⟩ true = .besteht ∧ dolmetscherBeizuziehen ⟨.nein, .nein, .nein⟩ true = .nichtGeregelt ∧
    dolmetscherBeizuziehen ⟨.nein, .offen, .nein⟩ true = .offen ∧ dolmetscherBeizuziehen ⟨.ja, .offen, .offen⟩ true = .besteht ∧
    dolmetscherBeizuziehen ⟨.ja, .ja, .ja⟩ false = .nichtGeregelt := by decide

/-- Feststehend schlägt offen: Kann sich die Partei nicht in der Gebärdensprache verständigen, ist das Ergebnis nicht offen. -/
theorem beizuziehen_ohne_verstaendigung_nicht_offen (b : Beeintraechtigung) :
    dolmetscherBeizuziehen b false = .nichtGeregelt := by
  simp [dolmetscherBeizuziehen]

/-- Die Beurteilung „hochgradig hörbehindert“ ist monoton: Wird sie entschieden, ändert sich ein entschiedener Ausgang nicht. -/
theorem dolmetscherBeizuziehen_monoton (g s : Wertung) (v : Bool) :
    Monoton (fun w : Wertung => dolmetscherBeizuziehen ⟨g, w, s⟩ v) := by
  intro x y h
  cases g <;> cases s <;> cases v <;> cases x <;> cases y <;>
    simp_all [dolmetscherBeizuziehen, Beeintraechtigung.vorliegt, Ausgang.ausWertung, Wertung.oder,
      Verfeinerbar.Verfeinert, Wertung.Verfeinert]

/-- Trägt der Bund die Kosten des nach Abs 1 beigezogenen Dolmetschers?
    @key p73a/abs1/satz2 -/
def bundTraegtDolmetscherKosten (nachAbs1Beigezogen : Bool) : Ausgang :=
  if nachAbs1Beigezogen then .besteht else .nichtGeregelt

/-- Mit wem die Partei Kontakt hatte, für den sie einen Gebärdensprachdolmetscher aufgewendet hat. -/
inductive Vertreter where
  /-- Der Rechtsvertreter (§ 73a Abs 2 Satz 1). -/
  | rechtsvertreter
  /-- Der gesetzliche Vertreter: nicht erfasst (OGH RS0133001). -/
  | gesetzlicherVertreter
  deriving DecidableEq, Repr

/-- Trägt der Bund die Kosten, die die Partei für den Kontakt mit ihrem Vertreter aufgewendet hat? Für den Rechtsvertreter, wenn der Kontakt zur
    Führung des Verfahrens notwendig war (`besteht`; ist er es nicht, sagt Abs 2 nichts). Für den gesetzlichen Vertreter schließt die Rechtsprechung
    es aus (OGH RS0133001: „keinesfalls in Betracht“, `ausgeschlossen`).
    @key p73a/abs2/satz1 -/
def bundTraegtKontaktkosten (v : Vertreter) (notwendigFuerVerfahren : Bool) : Ausgang :=
  match v with
  | .rechtsvertreter => if notwendigFuerVerfahren then .besteht else .nichtGeregelt
  | .gesetzlicherVertreter => .ausgeschlossen

/-- Der vergütete Betrag in Cent: der Aufwand der Partei, höchstens das Ausmaß, das sich in sinngemäßer Anwendung des Gebührenanspruchsgesetzes 1975
    ergibt (Eingabe `gebuehrenausmass`).
    @key p73a/abs2/satz2 -/
def verguetung (aufwand gebuehrenausmass : Nat) : Nat := min aufwand gebuehrenausmass

theorem kosten_beispiele :
    bundTraegtDolmetscherKosten true = .besteht ∧ bundTraegtDolmetscherKosten false = .nichtGeregelt ∧
    bundTraegtKontaktkosten .rechtsvertreter true = .besteht ∧ bundTraegtKontaktkosten .rechtsvertreter false = .nichtGeregelt ∧
    bundTraegtKontaktkosten .gesetzlicherVertreter true = .ausgeschlossen ∧
    bundTraegtKontaktkosten .gesetzlicherVertreter false = .ausgeschlossen := by decide

theorem verguetung_beispiele :
    verguetung 5000 8000 = 5000 ∧ verguetung 8000 5000 = 5000 ∧ verguetung 5000 5000 = 5000 ∧ verguetung 5001 5000 = 5000 ∧
    verguetung 4999 5000 = 4999 := by decide

theorem verguetung_hoechstens_aufwand (a g : Nat) : verguetung a g ≤ a := by
  unfold verguetung; omega

theorem verguetung_hoechstens_gebuehrenausmass (a g : Nat) : verguetung a g ≤ g := by
  unfold verguetung; omega

end AustrianLawLean.ZPO.Gebaerdensprachdolmetscher
