/-!
# Kopf des Kinderbetreuungsgeldgesetzes (§ 0 KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Kinderbetreuungsgeldgesetz (KBGG,
Gesetzesnummer `20001474`): § 0 (`NOR30001602`, Kopfdokument des Gesetzes mit Titel und Fundstellen).

Zitate:
* **§ 0 KBGG (Kopfdokument), Titel:** „Kinderbetreuungsgeldgesetz (KBGG)“.
* **§ 0 KBGG, Stammfassung:** „StF: BGBl. I Nr. 103/2001“.
* **§ 0 KBGG, jüngste Fundstelle der Novellenliste:** „BGBl. I Nr. 84/2026“.
* **§ 0 KBGG, Kundmachung:** „Das Kinderbetreuungsgeldgesetz wurde in Artikel 1 des BGBl. I Nr. 103/2001 kundgemacht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Die Stammfassung ist älter als die jüngste Fundstelle (`stammfassung_aelter_als_juengste_fundstelle`):** Verglichen
  wird nach Jahr, bei gleichem Jahr nach der Nummer des Bundesgesetzblatts. Eine Fundstelle mit kleinerer Nummer in
  einem späteren Jahr ist trotzdem jünger (`spaeteres_jahr_kleinere_nummer_ist_juenger`).
* **Nicht-Leerheit:** `kopf_beispiel` rechnet beide Fundstellen.

**Annahme:** Die jüngste Fundstelle ist die letzte Nummer der im Kopfdokument gelesenen Novellenliste; die einzelnen
Novellen, Materialienverweise, CELEX-Nummern und der Hinweis auf die Aufwertungsverordnungen sind nicht Teil dieses Moduls.

## Nicht modelliert

* @nicht-modelliert 20001474/p0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre (Bundesgesetzblatt-Zählung
  ausgenommen). Die Novellenliste mit den Fundstellen im Nationalrat und Bundesrat, die CELEX-Nummern und die Verweise auf die
  Aufwertungsverordnungen sind nur zitiert, nicht als Daten geführt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 KBGG (Kopf: Stammfassung, jüngste Fundstelle) | `stammfassung_aelter_als_juengste_fundstelle`, `spaeteres_jahr_kleinere_nummer_ist_juenger`

namespace AustrianLawLean.KBGG.Gesetzeskopf

/-- Fundstelle im Bundesgesetzblatt I: Nummer und Jahr. -/
structure Fundstelle where
  /-- Nummer des Bundesgesetzblatts. -/
  nummer : Nat
  /-- Jahr der Kundmachung. -/
  jahr : Nat
  deriving DecidableEq, Repr

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. I Nr. 103/2001“). -/
def stammfassung : Fundstelle := ⟨103, 2001⟩

/-- Jüngste Fundstelle der Novellenliste im Kopfdokument („BGBl. I Nr. 84/2026“). -/
def juengsteFundstelle : Fundstelle := ⟨84, 2026⟩

/-- Ist `a` älter als `b`? Nach Jahr, bei gleichem Jahr nach der Nummer. -/
def aelterAls (a b : Fundstelle) : Bool :=
  decide (a.jahr < b.jahr) || (decide (a.jahr = b.jahr) && decide (a.nummer < b.nummer))

/-- Befund (§ 0): Die Stammfassung ist älter als die jüngste Fundstelle, nicht umgekehrt. -/
theorem stammfassung_aelter_als_juengste_fundstelle :
    aelterAls stammfassung juengsteFundstelle = true ∧ aelterAls juengsteFundstelle stammfassung = false := by decide

/-- Befund (§ 0): Eine Fundstelle mit kleinerer Nummer in einem späteren Jahr ist jünger; im selben Jahr entscheidet die
    Nummer, und dieselbe Fundstelle ist nicht älter als sie selbst. -/
theorem spaeteres_jahr_kleinere_nummer_ist_juenger :
    aelterAls ⟨200, 2001⟩ ⟨5, 2002⟩ = true ∧ aelterAls ⟨5, 2002⟩ ⟨200, 2001⟩ = false ∧
    aelterAls ⟨5, 2002⟩ ⟨6, 2002⟩ = true ∧ aelterAls ⟨6, 2002⟩ ⟨6, 2002⟩ = false := by decide

/-- Nicht-Leerheit: Nummer und Jahr beider Fundstellen. -/
theorem kopf_beispiel :
    stammfassung = ⟨103, 2001⟩ ∧ juengsteFundstelle = ⟨84, 2026⟩ := by decide

end AustrianLawLean.KBGG.Gesetzeskopf
