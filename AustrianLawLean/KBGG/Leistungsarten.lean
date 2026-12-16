import AustrianLawLean.KBGG.Kinderbetreuungsgeld

/-!
# Leistungsarten und Anwendung auf das einkommensabhängige Modell (§§ 1, 24e KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Kinderbetreuungsgeldgesetz (KBGG, Gesetzesnummer `20001474`):
§ 1 (`NOR40182272`), § 24e (`NOR40254088`).

Zitate:
* **§ 1 KBGG:**
  * § 1 Satz 1: „Als Leistungen werden nach Maßgabe dieses Bundesgesetzes gewährt:“
  * § 1 Z 1: „das pauschale Kinderbetreuungsgeld als Konto;“
  * § 1 Z 2: „das Kinderbetreuungsgeld als Ersatz des Erwerbseinkommens;“
  * § 1 Z 3: „die Beihilfe zum pauschalen Kinderbetreuungsgeld;“
  * § 1 Z 4: „der Partnerschaftsbonus.“
  * § 1 Schlussteil: „Der Bezug von pauschalem Kinderbetreuungsgeld als Konto schließt einen Bezug von Kinderbetreuungsgeld als Ersatz des Erwerbseinkommens aus und umgekehrt.“
* **§ 24e KBGG:**
  * § 24e Satz 1: „§ 1, § 2 Abs. 6 bis 8, § 4, § 4a, § 5b, § 6, § 7 Abs. 1, § 8, § 8a Abs. 1 sowie Abschnitte 5a bis 12 sind neben dem pauschalen Kinderbetreuungsgeld als Konto auch auf das Kinderbetreuungsgeld als Ersatz des Erwerbseinkommens anzuwenden.“
  * § 24e Satz 2: „Ein Umstieg von Kinderbetreuungsgeld als Ersatz des Erwerbseinkommens auf das pauschale Kinderbetreuungsgeld als Konto oder umgekehrt ist ausgenommen im Fall des § 26a dritter Satz nicht möglich.“
  * § 24e Satz 3: „Abweichend von § 42 gilt das Kinderbetreuungsgeld nach diesem Abschnitt als Einkommen des beziehenden Elternteiles und mindert dessen Unterhaltsansprüche.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zusammenhang: Das ältere Modul `AustrianLawLean.KBGG.Kinderbetreuungsgeld` führt die beiden Modelle als `Modell` (Konto und
einkommensabhängig). Dieses Modul ordnet sie den vier Leistungsarten des § 1 zu (`Leistung`, `modellLeistung`), statt sie ein
zweites Mal zu modellieren.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 1 (0 Treffer), § 24e (0 Treffer). 0 Treffer heißt nur: Unter
„KBGG §1“ und „KBGG §24e“ ist im RIS (Justiz) nichts verzeichnet. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegten. § 24e Satz 3 ordnet das einkommensabhängige Kinderbetreuungsgeld dem Einkommen des beziehenden Elternteils zu und
weicht damit ausdrücklich von § 42 ab; das ist eine im Text selbst angeordnete Abweichung, kein Auseinandergehen von Wortlaut und
Rechtsprechung.

## Befunde

* **Konto und Ersatz des Erwerbseinkommens schließen einander aus (`zwei_modelle_schliessen_sich_aus`):** Für zwei verschiedene
  `Modell`-Werte gibt `verhaeltnis` immer `ausgeschlossen`; für dasselbe Modell nie. Die Beziehung ist symmetrisch
  (`ausschluss_symmetrisch`).
* **§ 1 nennt nur diesen einen Ausschluss (`beihilfe_und_bonus_nicht_durch_paragraph1_ausgeschlossen`):** Für Beihilfe und
  Partnerschaftsbonus sagt § 1 selbst nichts über ein Nebeneinander; das Ergebnis ist deshalb `ausParagraph1NichtAusgeschlossen`
  und nicht „zulässig“. Andere Vorschriften (etwa § 9 Abs 2 für die Beihilfe) können Voraussetzungen setzen.
* **Anwendungsliste des § 24e Satz 1 (`ea_anwendung_beispiele`):** Auf das einkommensabhängige Modell sind die genannten
  Bestimmungen anzuwenden (`angeordnet`); für alle anderen sagt Satz 1 nichts (`nichtAngeordnet`, nicht „nicht anwendbar“).
  Die Liste nennt zum Beispiel § 2 Abs 2 und 3 nicht.
* **Umstieg (`umstieg_nur_mit_ausnahme`):** Ein Umstieg zwischen den Modellen ist nur im Fall des § 26a dritter Satz möglich;
  dessen Voraussetzungen sind hier eine Eingabe (die Bestimmung gehört zu einem anderen Paket).
* **Unterhalt (`ea_zaehlt_als_einkommen`):** Beim einkommensabhängigen Modell gilt das Kinderbetreuungsgeld als Einkommen des
  beziehenden Elternteils; für das Konto verweist das Modell auf § 42 (nicht hier modelliert).

**Annahmen:** (1) `Bestimmung` führt nur die in § 24e Satz 1 genannten und einige nicht genannte Bestimmungen als Beispiele; die Liste
ist keine Aufzählung des ganzen Gesetzes. (2) „Abschnitte 5a bis 12“ steht als ein Wert (`abschnitte5aBis12`).

## Nicht modelliert

* Die Rechtsfolgen der einzelnen angewendeten Bestimmungen (sie stehen in den jeweiligen Modulen); hier nur, ob § 24e Satz 1 ihre
  Anwendung anordnet.
* § 42 selbst (Unterhalt beim Konto) und § 26a dritter Satz (Umstiegsausnahme).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 24e KBGG | `zwei_modelle_schliessen_sich_aus`, `ea_anwendung_beispiele`, `umstieg_nur_mit_ausnahme`, `ea_zaehlt_als_einkommen`

namespace AustrianLawLean.KBGG.Leistungsarten

open AustrianLawLean.KBGG.Kinderbetreuungsgeld (Modell)

/-- Die vier Leistungen nach § 1.
    @key p1/t1/satz1
    @key p1/z1
    @key p1/z2
    @key p1/z3
    @key p1/z4 -/
inductive Leistung where
  /-- § 1 Z 1: das pauschale Kinderbetreuungsgeld als Konto. -/
  | konto
  /-- § 1 Z 2: das Kinderbetreuungsgeld als Ersatz des Erwerbseinkommens. -/
  | einkommensabhaengig
  /-- § 1 Z 3: die Beihilfe zum pauschalen Kinderbetreuungsgeld. -/
  | beihilfe
  /-- § 1 Z 4: der Partnerschaftsbonus. -/
  | partnerschaftsbonus
  deriving DecidableEq, Repr

/-- Zuordnung der beiden Modelle des älteren Moduls zu den Leistungen des § 1.
    @key p1/z1
    @key p1/z2 -/
def modellLeistung : Modell → Leistung
  | .konto => .konto
  | .einkommensabhaengig => .einkommensabhaengig

/-- Ergebnis der Prüfung, ob § 1 zwei Leistungen gegeneinander ausschließt. Schweigt § 1, ist das ausdrücklich nicht „zulässig“. -/
inductive Verhaeltnis where
  /-- § 1 Schlussteil schließt den gleichzeitigen Bezug aus. -/
  | ausgeschlossen
  /-- § 1 schließt die beiden Leistungen nicht aus (sagt aber auch nicht, dass sie zusammen zustehen). -/
  | ausParagraph1NichtAusgeschlossen
  deriving DecidableEq, Repr

/-- § 1 Schlussteil: Der Bezug von pauschalem Kinderbetreuungsgeld als Konto schließt einen Bezug als Ersatz des
    Erwerbseinkommens aus und umgekehrt; weitere Ausschlüsse nennt § 1 nicht.
    @key p1/s1 -/
def verhaeltnis : Leistung → Leistung → Verhaeltnis
  | .konto, .einkommensabhaengig => .ausgeschlossen
  | .einkommensabhaengig, .konto => .ausgeschlossen
  | _, _ => .ausParagraph1NichtAusgeschlossen

/-- Befund: Zwei verschiedene Modelle schließen einander aus, dasselbe Modell mit sich selbst nicht. -/
theorem zwei_modelle_schliessen_sich_aus (m n : Modell) :
    verhaeltnis (modellLeistung m) (modellLeistung n) = .ausgeschlossen ↔ m ≠ n := by
  cases m <;> cases n <;> simp [verhaeltnis, modellLeistung]

/-- Befund: Der Ausschluss ist symmetrisch („und umgekehrt“). -/
theorem ausschluss_symmetrisch (a b : Leistung) : verhaeltnis a b = verhaeltnis b a := by
  cases a <;> cases b <;> rfl

/-- Befund: § 1 schließt weder Beihilfe noch Partnerschaftsbonus gegen eine andere Leistung aus. -/
theorem beihilfe_und_bonus_nicht_durch_paragraph1_ausgeschlossen (a : Leistung) :
    verhaeltnis .beihilfe a = .ausParagraph1NichtAusgeschlossen ∧
    verhaeltnis .partnerschaftsbonus a = .ausParagraph1NichtAusgeschlossen ∧
    verhaeltnis a .beihilfe = .ausParagraph1NichtAusgeschlossen ∧
    verhaeltnis a .partnerschaftsbonus = .ausParagraph1NichtAusgeschlossen := by
  cases a <;> simp [verhaeltnis]

/-- Nicht-Leerheit: Beide Ausgänge kommen vor. -/
example : verhaeltnis .konto .einkommensabhaengig = .ausgeschlossen ∧
    verhaeltnis .konto .partnerschaftsbonus = .ausParagraph1NichtAusgeschlossen ∧
    verhaeltnis .konto .konto = .ausParagraph1NichtAusgeschlossen := by decide

/-! ## Anwendung auf das einkommensabhängige Modell (§ 24e) -/

/-- Bestimmungen, von denen § 24e Satz 1 handelt (genannte und einige nicht genannte, als Beispiele). -/
inductive Bestimmung where
  | p1 | p2Abs1 | p2Abs2 | p2Abs3 | p2Abs6 | p2Abs7 | p2Abs8 | p3 | p4 | p4a | p5 | p5b | p5c | p6
  | p7Abs1 | p7Abs2 | p8 | p8aAbs1 | p8aAbs2 | p9
  /-- „Abschnitte 5a bis 12“ als ein Wert. -/
  | abschnitte5aBis12
  deriving DecidableEq, Repr

/-- Ergebnis: Ordnet § 24e Satz 1 die Anwendung an? Schweigt Satz 1, heißt das nicht „nicht anwendbar“. -/
inductive Anwendung where
  | angeordnet
  | nichtAngeordnet
  deriving DecidableEq, Repr

/-- § 24e Satz 1: Angeordnet ist die Anwendung von § 1, § 2 Abs 6 bis 8, § 4, § 4a, § 5b, § 6, § 7 Abs 1, § 8, § 8a Abs 1 und der
    Abschnitte 5a bis 12 auf das Kinderbetreuungsgeld als Ersatz des Erwerbseinkommens; alle anderen Bestimmungen nennt Satz 1
    nicht.
    @key p24e/t1/satz1 -/
def eaAnwendung : Bestimmung → Anwendung
  | .p1 | .p2Abs6 | .p2Abs7 | .p2Abs8 | .p4 | .p4a | .p5b | .p6 | .p7Abs1 | .p8 | .p8aAbs1
  | .abschnitte5aBis12 => .angeordnet
  | _ => .nichtAngeordnet

/-- Beispiele: § 2 Abs 6 und § 8a Abs 1 sind angeordnet, § 2 Abs 1, § 3, § 5, § 8a Abs 2 und § 9 nicht genannt; die Grenze
    zwischen § 2 Abs 6 und § 2 Abs 3 sowie zwischen § 8a Abs 1 und Abs 2 liegt beidseitig fest. -/
theorem ea_anwendung_beispiele :
    eaAnwendung .p2Abs6 = .angeordnet ∧ eaAnwendung .p2Abs8 = .angeordnet ∧ eaAnwendung .p2Abs3 = .nichtAngeordnet ∧
    eaAnwendung .p8aAbs1 = .angeordnet ∧ eaAnwendung .p8aAbs2 = .nichtAngeordnet ∧
    eaAnwendung .p7Abs1 = .angeordnet ∧ eaAnwendung .p7Abs2 = .nichtAngeordnet ∧
    eaAnwendung .p2Abs1 = .nichtAngeordnet ∧ eaAnwendung .p3 = .nichtAngeordnet ∧ eaAnwendung .p5 = .nichtAngeordnet ∧
    eaAnwendung .p5c = .nichtAngeordnet ∧ eaAnwendung .p9 = .nichtAngeordnet ∧ eaAnwendung .p1 = .angeordnet ∧
    eaAnwendung .p4 = .angeordnet ∧ eaAnwendung .p4a = .angeordnet ∧ eaAnwendung .p5b = .angeordnet ∧
    eaAnwendung .p6 = .angeordnet ∧ eaAnwendung .p8 = .angeordnet ∧ eaAnwendung .p2Abs2 = .nichtAngeordnet ∧
    eaAnwendung .p2Abs7 = .angeordnet ∧ eaAnwendung .abschnitte5aBis12 = .angeordnet := by decide

/-- § 24e Satz 2: Ein Umstieg zwischen den beiden Modellen ist ausgenommen im Fall des § 26a dritter Satz nicht möglich
    (`ausnahme26a`: Eingabe, die Voraussetzungen jenes Satzes sind hier nicht modelliert). Gleiches Modell: kein Umstieg.
    @key p24e/t1/satz2 -/
def umstiegMoeglich (von nach : Modell) (ausnahme26a : Bool) : Bool :=
  decide (von ≠ nach) && ausnahme26a

/-- Befund: Ohne die Ausnahme des § 26a ist kein Umstieg möglich, mit ihr nur zwischen verschiedenen Modellen. -/
theorem umstieg_nur_mit_ausnahme (von nach : Modell) :
    umstiegMoeglich von nach false = false ∧ (umstiegMoeglich von nach true = true ↔ von ≠ nach) := by
  cases von <;> cases nach <;> simp [umstiegMoeglich]

/-- Nicht-Leerheit: Konto zu einkommensabhängig geht nur mit der Ausnahme, zum selben Modell nie. -/
example : umstiegMoeglich .konto .einkommensabhaengig false = false ∧
    umstiegMoeglich .konto .einkommensabhaengig true = true ∧
    umstiegMoeglich .konto .konto true = false := by decide

/-- Wie das Kinderbetreuungsgeld beim Unterhalt zählt. -/
inductive Unterhaltseinkommen where
  /-- § 24e Satz 3: gilt als Einkommen des beziehenden Elternteils und mindert dessen Unterhaltsansprüche. -/
  | zaehltAlsEinkommen
  /-- Es gilt § 42 (nicht in diesem Modul modelliert). -/
  | nachParagraph42
  deriving DecidableEq, Repr

/-- § 24e Satz 3: Abweichend von § 42 gilt das einkommensabhängige Kinderbetreuungsgeld als Einkommen des beziehenden
    Elternteils; für das Konto bleibt es bei § 42.
    @key p24e/t1/satz3 -/
def unterhaltseinkommen : Modell → Unterhaltseinkommen
  | .konto => .nachParagraph42
  | .einkommensabhaengig => .zaehltAlsEinkommen

/-- Befund: Nur das einkommensabhängige Modell zählt nach § 24e Satz 3 selbst als Einkommen. -/
theorem ea_zaehlt_als_einkommen (m : Modell) :
    unterhaltseinkommen m = .zaehltAlsEinkommen ↔ m = .einkommensabhaengig := by
  cases m <;> simp [unterhaltseinkommen]

end AustrianLawLean.KBGG.Leistungsarten
