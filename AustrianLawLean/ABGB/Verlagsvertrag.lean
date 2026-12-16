import AustrianLawLean.Grundlagen.Wertung

/-!
# Verlagsvertrag: Zahl der Auflagen und Verfügung des Urhebers (§ 1173 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), § 1173 (`NOR12018915`, ohne Überschrift im RIS-Text). Dokument im RIS ohne Absatzbezeichnung; die Vorschrift hat zwei Sätze.

Zitat:
* **§ 1173 ABGB:** „Wurde über die Anzahl der Auflagen nichts bestimmt, so ist der Verleger nur zu einer Auflage berechtigt. Vor dem Absatze der Auflage darf der Urheber über das Werk nur dann anderweitig verfügen, wenn er dem Verleger eine angemessene Schadloshaltung leistet.“

Quelle des Zitats: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, `ris.py judikatur "ABGB §1173" --text --anzahl 10`: 4 Treffer, alle gelesen (alle aus OGH 4Ob339/87, 16. 6. 1987, zugleich zu § 1172, einem Fall der Altfassung der Konkursordnung).
* **OGH RS0022058** (`ECLI:AT:OGH0002:1987:RS0022058`): Beim aufrechten Verlagsverhältnis muss der Verleger wegen seiner Treuepflicht auch beim unvermeidlich gewordenen Makulieren auf die Interessen des Verlaggebers Bedacht nehmen; ein Recht des Verlaggebers zum Erwerb der Restauflage zum Altpapierpreis besteht erst, wenn sich der Verleger zum Makulieren entschlossen hat.
* **OGH RS0022069** (`ECLI:AT:OGH0002:1987:RS0022069`): Verramschen ist der Verkauf einer zum Ladenpreis unabsetzbar gewordenen Restauflage zu einem in der Regel stark herabgesetzten Preis.
* **OGH RS0022064** (`ECLI:AT:OGH0002:1987:RS0022064`) und **RS0022090** (`ECLI:AT:OGH0002:1987:RS0022090`): Rückfall der Verwertungsrechte und Behandlung der Restbestände nach dem Rücktritt des Masseverwalters (Konkurs des Verlegers).
  Alle vier Rechtssätze betreffen Restauflagen und das Verlagsverhältnis nach Auflösung, nicht die Zahl der Auflagen und die Verfügung des Urhebers nach § 1173; sie sind nicht modelliert und kein Beleg für den Wortlaut des § 1173.

## Befunde

* **§ 1173 Satz 1: Ohne Bestimmung über die Zahl der Auflagen ist der Verleger zu genau einer Auflage berechtigt (`ohne_bestimmung_eine_auflage`, `bestimmte_anzahl_gilt`, `weitere_auflage_grenze`).**
* **§ 1173 Satz 2: Vor dem Absatz der Auflage darf der Urheber über das Werk nur anderweitig verfügen, wenn er eine angemessene Schadloshaltung leistet; fehlt sie, ist es ausgeschlossen. Ob es sonst zulässig ist, sagt der Satz nicht (`ohne_schadloshaltung_unzulaessig`,
  `mit_schadloshaltung_offen`, `nach_absatz_nichts_geregelt`).**

**Annahmen:** (1) Die Zahl der Auflagen wird als natürliche Zahl geführt; `some n` bedeutet, dass im Vertrag n Auflagen bestimmt sind. (2) Ob eine Schadloshaltung angemessen ist, ist eine Wertung (`ja`, `nein`, `offen`).

## Nicht modelliert

* **Wortlautfragen ohne Rechtssatz zum heutigen Text:**
  * Satz 1 sagt nicht, was gilt, wenn der Vertrag eine Zahl von Auflagen nur teilweise bestimmt (etwa nur eine Mindestzahl); das Modell kennt nur „bestimmt“ und „nichts bestimmt“.
  * Satz 2 verlangt für die anderweitige Verfügung des Urhebers „vor dem Absatze der Auflage“ eine angemessene Schadloshaltung; ob die Verfügung bei angemessener Schadloshaltung ohne weiteres zulässig ist (etwa trotz eines ausschließlichen Verlagsrechts nach dem Urheberrechtsgesetz) und was nach dem Absatz gilt, sagt der Wortlaut nicht. Das Modell liefert dann `offen`.
  * Satz 2 sagt nicht, was „Absatz der Auflage“ ist (ganzer oder teilweiser Verkauf, Verramschen, Makulieren); die Rechtssätze zum Makulieren (RS0022058, RS0022069) regeln das Verlagsverhältnis nach Auflösung, nicht den Zeitpunkt des Absatzes.
* Die Rechtsfolge einer unzulässigen Verfügung (Schadenersatz, Unterlassung), das Urheberrechtsgesetz, die Preisbildung und das Verramschen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1173 ABGB | `ohne_bestimmung_eine_auflage`, `weitere_auflage_grenze`, `ohne_schadloshaltung_unzulaessig`

namespace AustrianLawLean.ABGB.Verlagsvertrag

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 1173 Satz 1: Zu wie vielen Auflagen ist der Verleger berechtigt? `bestimmt`: Die im Vertrag bestimmte Zahl der Auflagen (`none`: nichts bestimmt). Ohne Bestimmung genau eine. -/
def auflagenBerechtigt (bestimmt : Option Nat) : Nat := bestimmt.getD 1

/-- Darf der Verleger eine weitere Auflage herstellen, wenn er bisher `bisher` Auflagen hergestellt hat? -/
def weitereAuflageBerechtigt (bestimmt : Option Nat) (bisher : Nat) : Bool := decide (bisher < auflagenBerechtigt bestimmt)

/-- **Befund (§ 1173 Satz 1):** Ohne Bestimmung über die Zahl der Auflagen ist der Verleger zu genau einer berechtigt. -/
theorem ohne_bestimmung_eine_auflage : auflagenBerechtigt none = 1 := rfl

/-- **Befund (§ 1173 Satz 1):** Eine im Vertrag bestimmte Zahl gilt unverändert. -/
theorem bestimmte_anzahl_gilt (n : Nat) : auflagenBerechtigt (some n) = n := rfl

/-- **Befund (§ 1173 Satz 1):** Ohne Bestimmung ist die erste Auflage erlaubt, die zweite nicht; bei bestimmten drei ist die dritte erlaubt, die vierte nicht (Grenze beidseitig). -/
theorem weitere_auflage_grenze :
    weitereAuflageBerechtigt none 0 = true ∧ weitereAuflageBerechtigt none 1 = false ∧
    weitereAuflageBerechtigt (some 3) 2 = true ∧ weitereAuflageBerechtigt (some 3) 3 = false := by decide

/-- § 1173 Satz 2: Darf der Urheber über das Werk anderweitig verfügen? Vor dem Absatz der Auflage nur, wenn er dem Verleger eine angemessene Schadloshaltung leistet (notwendige Bedingung: fehlt sie, ist die Verfügung ausgeschlossen); sonst sagt der Wortlaut nichts (`offen`). -/
def verfuegungUrheber (vorAbsatz : Bool) (schadloshaltungAngemessen : Wertung) : Wertung :=
  match vorAbsatz, schadloshaltungAngemessen with
  | true, .nein => .nein
  | _, _ => .offen

/-- **Befund (§ 1173 Satz 2):** Vor dem Absatz ist die Verfügung ohne angemessene Schadloshaltung ausgeschlossen. -/
theorem ohne_schadloshaltung_unzulaessig : verfuegungUrheber true .nein = .nein := rfl

/-- **Befund (§ 1173 Satz 2):** Mit angemessener Schadloshaltung (oder wenn das offen ist) folgt aus dem Satz nichts weiter. -/
theorem mit_schadloshaltung_offen : verfuegungUrheber true .ja = .offen ∧ verfuegungUrheber true .offen = .offen := by decide

/-- **Befund (Wortlautfrage zu § 1173 Satz 2):** Nach dem Absatz der Auflage regelt der Satz nichts. -/
theorem nach_absatz_nichts_geregelt (s : Wertung) : verfuegungUrheber false s = .offen := by cases s <;> rfl

end AustrianLawLean.ABGB.Verlagsvertrag
