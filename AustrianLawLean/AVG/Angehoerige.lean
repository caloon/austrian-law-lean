import AustrianLawLean.Grundlagen.Wertung

/-!
# Angehörige (§ 36a AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 36a (`NOR40205605`).

Zitate:
* **§ 36a AVG:**
  * § 36a Abs 1 Satz 1: „Angehörige im Sinne dieses Bundesgesetzes sind“
  * § 36a Abs 1 Z 1: „der Ehegatte,“
  * § 36a Abs 1 Z 2: „die Verwandten in gerader Linie und die Verwandten zweiten, dritten und vierten Grades in der Seitenlinie,“
  * § 36a Abs 1 Z 3: „die Verschwägerten in gerader Linie und die Verschwägerten zweiten Grades in der Seitenlinie,“
  * § 36a Abs 1 Z 4: „die Wahleltern und Wahlkinder und die Pflegeeltern und Pflegekinder,“
  * § 36a Abs 1 Z 5: „Personen, die miteinander in Lebensgemeinschaft leben, sowie Kinder und Enkel einer dieser Personen im Verhältnis zur anderen Person sowie“
  * § 36a Abs 1 Z 6: „der eingetragene Partner.“
  * § 36a Abs 2: „Abs. 1 Z 3 gilt für eingetragene Partner sinngemäß.“
  * § 36a Abs 3: „Die durch eine Ehe, Lebensgemeinschaft oder eingetragene Partnerschaft begründete Eigenschaft einer Person als Angehöriger bleibt aufrecht, auch wenn die Ehe, die Lebensgemeinschaft oder die eingetragene Partnerschaft nicht mehr besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 36a (0 Treffer; das heißt nur, dass unter „AVG §36a“ im RIS (Justiz) nichts verzeichnet ist). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegte Spannung (keine Rechtsprechung abgefragt gefunden).

## Befunde

* **Verwandte und Verschwägerte (`seitenlinie_grenzen`, `schwager_seitenlinie_zweiter_grad`):** In gerader Linie jeder Grad; in der Seitenlinie bei Verwandten der zweite bis vierte, bei Verschwägerten nur der zweite Grad. Die Grenzen sind beidseitig geprüft.
* **Eingetragene Partner (`partnerschaft_wie_ehe`):** Abs 2 überträgt die Schwägerschaft der Z 3 auf eingetragene Partner.
* **Ende der Verbindung (`ende_aendert_nichts`):** Nach Abs 3 bleibt die durch Ehe, Lebensgemeinschaft oder eingetragene Partnerschaft begründete Eigenschaft nach dem Ende erhalten.
* **Wahl- und Pflegeeltern (`pflege_nach_ende_offen`):** Abs 3 nennt sie nicht; ob ein beendetes Pflegeverhältnis noch Angehörigkeit begründet, sagt der Text nicht, das Modell gibt dort „offen“.

**Wortlautfragen, die das Modell nicht entscheidet:**
* Ob Abs 3 auch den Ehegatten selbst (Z 1) meint („die … begründete Eigenschaft einer Person als Angehöriger“), lässt der Wortlaut zu; das Modell liest ja.
* Ob die Aufzählung in Abs 1 abschließend ist („sind“), steht nicht ausdrücklich da; das Modell liest sie als abschließende Begriffsbestimmung und gibt für andere Beziehungen `nein`.

**Annahmen:**
* Die Beziehung (Verwandtschaft, Verschwägerung, Pflege, Lebensgemeinschaft) und ihr Grad sind feststehende Tatsachen; was eine „Lebensgemeinschaft“ ist, wird nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p36a/abs1/satz1: Einleitungssatz der Aufzählung; die Z 1 bis 6 sind in `istAngehoeriger` umgesetzt.
* Wann eine Lebensgemeinschaft vorliegt, wie der Grad der Verwandtschaft zu zählen ist (Zählung nach Zeugungen) und was Pflegeeltern sind; diese Begriffe stehen im ABGB und in anderen Gesetzen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 36a AVG (Angehörige: Verwandte, Verschwägerte, Pflege, Lebensgemeinschaft, eingetragene Partner) | `seitenlinie_grenzen`, `schwager_seitenlinie_zweiter_grad`, `partnerschaft_wie_ehe`, `ende_aendert_nichts`, `pflege_nach_ende_offen`

namespace AustrianLawLean.AVG.Angehoerige

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Verwandtschaft oder Schwägerschaft in gerader Linie oder in der Seitenlinie (mit dem Grad). -/
inductive Linie where
  /-- Gerade Linie, jeder Grad. -/
  | gerade
  /-- Seitenlinie im angegebenen Grad. -/
  | seite (grad : Nat)
  deriving DecidableEq, Repr

/-- Die Grundlage einer Schwägerschaft: Ehe (Z 3) oder eingetragene Partnerschaft (Abs 2). -/
inductive SchwaegerGrundlage where
  /-- Ehe. -/
  | ehe
  /-- Eingetragene Partnerschaft. -/
  | eingetragenePartnerschaft
  deriving DecidableEq, Repr

/-- Die Beziehung einer Person zu einer anderen im Sinn des Abs 1. -/
inductive Beziehung where
  /-- Z 1: der Ehegatte. -/
  | ehegatte
  /-- Z 2: Verwandte (gerade Linie, Seitenlinie). -/
  | verwandt (linie : Linie)
  /-- Z 3 und Abs 2: Verschwägerte (gerade Linie, Seitenlinie). -/
  | verschwaegert (grundlage : SchwaegerGrundlage) (linie : Linie)
  /-- Z 4: Wahleltern, Wahlkinder, Pflegeeltern und Pflegekinder. -/
  | wahlOderPflege
  /-- Z 5: Personen in Lebensgemeinschaft. -/
  | lebensgemeinschaft
  /-- Z 5: Kinder (Grad 1) und Enkel (Grad 2) einer der Personen im Verhältnis zur anderen. -/
  | kindOderEnkelLebensgemeinschaft (grad : Nat)
  /-- Z 6: der eingetragene Partner. -/
  | eingetragenerPartner
  deriving DecidableEq, Repr

/-- Abs 3: Die Eigenschaft ist durch Ehe, Lebensgemeinschaft oder eingetragene Partnerschaft begründet.
    @key p36a/abs3 -/
def Beziehung.begruendetDurchVerbindung : Beziehung → Bool
  | .ehegatte => true
  | .verschwaegert _ _ => true
  | .lebensgemeinschaft => true
  | .kindOderEnkelLebensgemeinschaft _ => true
  | .eingetragenerPartner => true
  | _ => false

/-- Ist die Person Angehörige im Sinn des § 36a Abs 1 bis 3? `besteht` sagt, ob die zugrunde liegende Verbindung
    (Ehe, Lebensgemeinschaft, Partnerschaft, Pflegeverhältnis) noch besteht. Ja bei den Z 1 bis 6 in den genannten Graden;
    die durch eine Verbindung begründete Eigenschaft überdauert deren Ende (Abs 3); bei Wahl- und Pflegeverhältnissen
    sagt der Text zum Ende nichts: dann offen. Andere Beziehungen und Grade: nein (abschließende Aufzählung, siehe Befunde).
    @key p36a/abs1/z1, p36a/abs1/z2, p36a/abs1/z3, p36a/abs1/z4, p36a/abs1/z5, p36a/abs1/z6, p36a/abs2, p36a/abs3 -/
def istAngehoeriger (b : Beziehung) (besteht : Bool) : Wertung :=
  match b with
  | .ehegatte => ja
  | .verwandt .gerade => ja
  | .verwandt (.seite g) => ofBool (decide (2 ≤ g ∧ g ≤ 4))
  | .verschwaegert _ .gerade => ja
  | .verschwaegert _ (.seite g) => ofBool (decide (g = 2))
  | .wahlOderPflege => if besteht then ja else offen
  | .lebensgemeinschaft => ja
  | .kindOderEnkelLebensgemeinschaft g => ofBool (decide (g = 1 ∨ g = 2))
  | .eingetragenerPartner => ja

/-- Seitenlinie beidseitig: Verwandte zweiten, dritten und vierten Grades sind Angehörige, ersten und fünften Grades nicht. -/
theorem seitenlinie_grenzen :
    istAngehoeriger (.verwandt (.seite 1)) true = nein ∧ istAngehoeriger (.verwandt (.seite 2)) true = ja ∧
    istAngehoeriger (.verwandt (.seite 4)) true = ja ∧ istAngehoeriger (.verwandt (.seite 5)) true = nein := by
  decide

/-- Verschwägerte in der Seitenlinie nur zweiten Grades; in gerader Linie jeder Grad. -/
theorem schwager_seitenlinie_zweiter_grad :
    istAngehoeriger (.verschwaegert .ehe (.seite 2)) true = ja ∧
    istAngehoeriger (.verschwaegert .ehe (.seite 3)) true = nein ∧
    istAngehoeriger (.verschwaegert .ehe .gerade) true = ja := by
  decide

/-- Abs 2: Für eingetragene Partner gilt die Schwägerschaft der Z 3 sinngemäß wie für Ehegatten. -/
theorem partnerschaft_wie_ehe (l : Linie) (b : Bool) :
    istAngehoeriger (.verschwaegert .eingetragenePartnerschaft l) b = istAngehoeriger (.verschwaegert .ehe l) b := by
  cases l <;> rfl

/-- Abs 3: Was durch Ehe, Lebensgemeinschaft oder eingetragene Partnerschaft begründet ist, besteht nach dem Ende fort:
    das Ende ändert nichts. -/
theorem ende_aendert_nichts (b : Beziehung) (h : b.begruendetDurchVerbindung = true) :
    istAngehoeriger b true = istAngehoeriger b false := by
  cases b with
  | verschwaegert g l => cases l <;> rfl
  | wahlOderPflege => simp [Beziehung.begruendetDurchVerbindung] at h
  | verwandt l => cases l <;> simp [Beziehung.begruendetDurchVerbindung] at h
  | _ => rfl

/-- Abs 3 erfasst Wahl- und Pflegeverhältnisse nicht: Nach dem Ende ist die Angehörigkeit offen, davor ja. -/
theorem pflege_nach_ende_offen :
    istAngehoeriger .wahlOderPflege false = offen ∧ istAngehoeriger .wahlOderPflege true = ja := by decide

/-- Z 5: Kinder und Enkel (Grad 1 und 2) einer Person in Lebensgemeinschaft, Urenkel nicht. -/
theorem lebensgemeinschaft_kind_enkel :
    istAngehoeriger (.kindOderEnkelLebensgemeinschaft 1) true = ja ∧
    istAngehoeriger (.kindOderEnkelLebensgemeinschaft 2) true = ja ∧
    istAngehoeriger (.kindOderEnkelLebensgemeinschaft 3) true = nein ∧
    istAngehoeriger (.kindOderEnkelLebensgemeinschaft 0) true = nein := by decide

/-- Welche Beziehungen durch Ehe, Lebensgemeinschaft oder eingetragene Partnerschaft begründet sind (Abs 3): Ehegatte, Verschwägerte,
    Lebensgemeinschaft samt Kindern und Enkeln und eingetragener Partner; nicht Verwandte, Wahl- und Pflegeverhältnisse. -/
theorem begruendet_durch_verbindung_faelle :
    Beziehung.ehegatte.begruendetDurchVerbindung = true ∧
    (Beziehung.verschwaegert .ehe .gerade).begruendetDurchVerbindung = true ∧
    (Beziehung.verschwaegert .eingetragenePartnerschaft (.seite 2)).begruendetDurchVerbindung = true ∧
    Beziehung.lebensgemeinschaft.begruendetDurchVerbindung = true ∧
    (Beziehung.kindOderEnkelLebensgemeinschaft 1).begruendetDurchVerbindung = true ∧
    Beziehung.eingetragenerPartner.begruendetDurchVerbindung = true ∧
    (Beziehung.verwandt .gerade).begruendetDurchVerbindung = false ∧
    Beziehung.wahlOderPflege.begruendetDurchVerbindung = false := by decide

/-- Z 1, 5 und 6 und gerade Linie im Beispiel. -/
theorem weitere_faelle :
    istAngehoeriger .ehegatte true = ja ∧ istAngehoeriger .lebensgemeinschaft true = ja ∧
    istAngehoeriger .eingetragenerPartner true = ja ∧ istAngehoeriger (.verwandt .gerade) true = ja := by decide

end AustrianLawLean.AVG.Angehoerige
