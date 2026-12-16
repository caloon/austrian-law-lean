import AustrianLawLean.Grundlagen.Wertung

/-!
# Vollziehung (§ 59 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): § 59 (`NOR12039919`).

Zitate:
* **§ 59 MRG:**
  * § 59 Satz 1: „Mit der Vollziehung dieses Bundesgesetzes sind betraut:“
  * § 59 Z 1: „der Bundesminister für Finanzen hinsichtlich des § 39 Abs. 5, des § 57 und des § 58 Abs. 2;“
  * § 59 Z 2: „der Bundesminister für Inneres hinsichtlich der im § 30 Abs. 2 Z 15 geregelten Bescheide der Bezirksverwaltungsbehörde, der § 27 Abs. 5, § 38, § 39 Abs. 3 und 4 sowie § 40 Abs. 3;“
  * § 59 Z 3: „der Bundesminister für Justiz gemeinsam mit dem Bundesminister für Inneres hinsichtlich des § 39 Abs. 2;“
  * § 59 Z 4: „die Landesregierungen hinsichtlich des § 29a und des § 54, wobei der Bundesminister für Bauten und Technik mit der Wahrnehmung der Rechte des Bundes nach Art. 15 Abs. 8 B-VG betraut ist;“
  * § 59 Z 5: „der Bundesminister für Justiz für alle übrigen Bestimmungen.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 59 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Verweis auf eine aufgehobene Bestimmung (Z 4):** Z 4 nennt § 29a, den die Wohnrechtsnovelle 2000 aufgehoben hat (§ 49c Abs 1: »die Aufhebung der §§ 29a und 44«); der Verweis steht im geltenden Text. Das Modell führt die Stelle (`Stelle.p29a`), weil der Wortlaut sie nennt.
* Z 4 nennt den „Bundesminister für Bauten und Technik“; welches Ministerium heute die Rechte des Bundes nach Art. 15 Abs. 8 B-VG wahrnimmt, sagt der Wortlaut nicht, das Modell übernimmt die Bezeichnung des Textes (`BundesRechte`).
* Z 2 nennt »die im § 30 Abs. 2 Z 15 geregelten Bescheide der Bezirksverwaltungsbehörde«; das Modell führt sie als eine Stelle (`Stelle.bescheideP30abs2z15`), ohne § 30 Abs 2 Z 15 zu prüfen.

## Befunde

* **Vollzug (§ 59; `vollzug_beispiele`, `justiz_nur_uebrige`):** Je Ziffer ein Vollzug (Finanzen, Inneres, Justiz mit Inneres, Landesregierungen) und Justiz für alle übrigen Bestimmungen und nur für diese.
* **Rechte des Bundes (Z 4; `bundesrechte_nur_landesregierungen`):** Der Bundesminister für Bauten und Technik ist nur dort genannt, wo die Landesregierungen vollziehen.

**Annahmen:** Die Aufzählung der Stellen (`Stelle`) folgt dem Wortlaut; jede andere Bestimmung ist `Stelle.uebrige`. Es gibt keine Voreinstellungen. Überschneidungsfreiheit ist die Annahme des Modells (der Wortlaut nennt keine Stelle in zwei Ziffern).

## Nicht modelliert



Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 59 MRG (Vollziehung) | `vollzug_beispiele`, `bundesrechte_nur_landesregierungen`, `justiz_nur_uebrige`

namespace AustrianLawLean.MRG.Vollziehung

/-- Die Bestimmungen, die § 59 einzeln nennt, und alle übrigen. -/
inductive Stelle where
  /-- § 39 Abs 5. -/
  | p39abs5
  /-- § 57 (abgabenrechtliche Vorschrift). -/
  | p57
  /-- § 58 Abs 2. -/
  | p58abs2
  /-- Die in § 30 Abs 2 Z 15 geregelten Bescheide der Bezirksverwaltungsbehörde. -/
  | bescheideP30abs2z15
  /-- § 27 Abs 5. -/
  | p27abs5
  /-- § 38. -/
  | p38
  /-- § 39 Abs 3. -/
  | p39abs3
  /-- § 39 Abs 4. -/
  | p39abs4
  /-- § 40 Abs 3. -/
  | p40abs3
  /-- § 39 Abs 2. -/
  | p39abs2
  /-- § 29a. -/
  | p29a
  /-- § 54. -/
  | p54
  /-- Jede andere Bestimmung des Gesetzes. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Die mit der Vollziehung betrauten Stellen. -/
inductive Vollzug where
  /-- Der Bundesminister für Finanzen. -/
  | finanzen
  /-- Der Bundesminister für Inneres. -/
  | inneres
  /-- Der Bundesminister für Justiz gemeinsam mit dem Bundesminister für Inneres. -/
  | justizMitInneres
  /-- Die Landesregierungen. -/
  | landesregierungen
  /-- Der Bundesminister für Justiz allein. -/
  | justiz
  deriving DecidableEq, Repr

/-- § 59 MRG:
    @key p59/t1/satz1
    @key p59/z1
    @key p59/z2
    @key p59/z3
    @key p59/z4
    @key p59/z5
    Wer mit der Vollziehung der Stelle betraut ist: Z 1 Finanzen (§ 39 Abs 5, § 57, § 58 Abs 2); Z 2 Inneres (die Bescheide nach § 30 Abs 2 Z 15, § 27 Abs 5,
    § 38, § 39 Abs 3 und 4, § 40 Abs 3); Z 3 Justiz gemeinsam mit Inneres (§ 39 Abs 2); Z 4 die Landesregierungen (§ 29a, § 54); Z 5 Justiz für alle übrigen
    Bestimmungen. Die Fallgruppen sind überschneidungsfrei: Jede Stelle hat genau einen Vollzug. -/
def vollzug : Stelle → Vollzug
  | .p39abs5 | .p57 | .p58abs2 => .finanzen
  | .bescheideP30abs2z15 | .p27abs5 | .p38 | .p39abs3 | .p39abs4 | .p40abs3 => .inneres
  | .p39abs2 => .justizMitInneres
  | .p29a | .p54 => .landesregierungen
  | .uebrige => .justiz

/-- Die Organe, die Z 4 nennt: der Bundesminister für Bauten und Technik für die Rechte des Bundes nach Art. 15 Abs. 8 B-VG. -/
inductive BundesRechte where
  /-- Der Bundesminister für Bauten und Technik (Wortlaut von Z 4). -/
  | bundesministerBautenTechnik
  deriving DecidableEq, Repr

/-- § 59 Z 4 MRG (zweiter Teil von Z 4, deren Schlüssel oben steht): Bei den Bestimmungen, die die Landesregierungen vollziehen, nimmt der Bundesminister für Bauten
    und Technik die Rechte des Bundes nach Art. 15 Abs. 8 B-VG wahr; für alle anderen Stellen sagt Z 4 dazu nichts (`none`). -/
def rechteDesBundes : Stelle → Option BundesRechte
  | .p29a | .p54 => some .bundesministerBautenTechnik
  | _ => none

/-- **Befund (§ 59):** Je Ziffer ein Beispiel: Finanzen für § 57, Inneres für § 38, Justiz mit Inneres für § 39 Abs 2, Landesregierungen für § 54,
    Justiz für alles Übrige (und nur dafür). -/
theorem vollzug_beispiele :
    vollzug .p57 = .finanzen ∧ vollzug .p38 = .inneres ∧ vollzug .p39abs2 = .justizMitInneres ∧
    vollzug .p54 = .landesregierungen ∧ vollzug .uebrige = .justiz := by
  decide

/-- Nur bei den Landesregierungen nimmt der Bundesminister für Bauten und Technik die Rechte des Bundes wahr, sonst keiner. -/
theorem bundesrechte_nur_landesregierungen (s : Stelle) :
    rechteDesBundes s ≠ none ↔ vollzug s = .landesregierungen := by
  cases s <;> decide

/-- Nicht-Leerheit: `justiz` ist nur für die übrigen Bestimmungen der Vollzug (keine der namentlich genannten Stellen hat ihn). -/
theorem justiz_nur_uebrige (s : Stelle) : vollzug s = .justiz ↔ s = .uebrige := by
  cases s <;> decide

end AustrianLawLean.MRG.Vollziehung
