import AustrianLawLean.Grundlagen.Wertung

/-!
# Anlage 1 zu § 4 Abs 4 Z 2 lit b EStG 1988: Vervielfacher der laufenden Unterstützungen nach dem Alter

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer `10004570`): Anl. 1 (`NOR12053118`). Die Anlage heißt „Anlage 1 (zu § 4 Abs. 4 Z 2 lit. b)“; Inkrafttreten laut RIS 27. 8. 1994.

Die Anlage ist eine Tabelle: Die Jahresbeträge der laufenden Unterstützungen sind mit einem Faktor zu vervielfachen, der vom erreichten Alter des Unterstützungsempfängers (bis 24 bis 100 Jahre)
abhängt, und zwar getrennt für Unterstützungen an ehemalige Betriebszugehörige und an Witwen (Waisen) ehemaliger Betriebszugehöriger. Der Text steht im RIS als Tabelle mit Punktlinien; die
Satz-Zerlegung des Textes verschiebt die Zahlen um eine Zeile gegenüber dem Alter. Das Modell liest die Tabelle zeilenweise, wie sie die RIS-Seite zeigt: Alter, Faktor für Betriebszugehörige, Faktor
für Witwen (Waisen) stehen in einer Zeile (zum Beispiel „bis 24 …… 10 | 20“).

Zitate:
* **Anl. 1 EStG 1988:**
  * Anl 1 Satz 1: „Die Jahresbeträge der laufenden Unterstützungen sind zu vervielfachen Erreichtes Alter des Unterstützungsempfängers (Jahre) bei Unterstützungen an ehemalige Betriebszugehörige mit bei Unterstützungen an Witwen (Waisen) ehemaliger Betriebszugehöriger mit bis 24 ..................................“
  * Anl 1 Satz 2: „10 20 25 .......................................“
  * Anl 1 Satz 3: „11 20 26 .......................................“
  * Anl 1 Satz 4: „12 20 27 bis 28 ............................“
  * Anl 1 Satz 5: „13 20 29 bis 31 ............................“
  * Anl 1 Satz 6: „14 20 32 bis 37 ............................“
  * Anl 1 Satz 7: „15 19 38 bis 43 ............................“
  * Anl 1 Satz 8: „15 18 44 bis 46 ............................“
  * Anl 1 Satz 9: „15 17 47 bis 49 ............................“
  * Anl 1 Satz 10: „15 16 50 ......................................“
  * Anl 1 Satz 11: „15 15 51 bis 52 ...........................“
  * Anl 1 Satz 12: „14 15 53 bis 55 ...........................“
  * Anl 1 Satz 13: „14 14 56 bis 57 ...........................“
  * Anl 1 Satz 14: „14 13 58 bis 60 ...........................“
  * Anl 1 Satz 15: „13 12 61 bis 62 ...........................“
  * Anl 1 Satz 16: „13 11 63 bis 64 ...........................“
  * Anl 1 Satz 17: „12 10 65 .....................................“
  * Anl 1 Satz 18: „11 10 66 bis 67 ..........................“
  * Anl 1 Satz 19: „11 9 68 .....................................“
  * Anl 1 Satz 20: „10 9 69 .....................................“
  * Anl 1 Satz 21: „10 8 70 .....................................“
  * Anl 1 Satz 22: „9 8 71 bis 72 ..........................“
  * Anl 1 Satz 23: „9 7 73 .....................................“
  * Anl 1 Satz 24: „8 7 74 bis 75 ..........................“
  * Anl 1 Satz 25: „8 6 76 .....................................“
  * Anl 1 Satz 26: „7 6 77 .....................................“
  * Anl 1 Satz 27: „7 5 78 bis 79 ..........................“
  * Anl 1 Satz 28: „6 5 80 .....................................“
  * Anl 1 Satz 29: „6 4 81 bis 84 ..........................“
  * Anl 1 Satz 30: „5 4 85 bis 87 ..........................“
  * Anl 1 Satz 31: „4 3 88 bis 91 ..........................“
  * Anl 1 Satz 32: „3 3 92 bis 97 ..........................“
  * Anl 1 Satz 33: „2 2 98 bis 100 .........................“
  * Anl 1 Satz 34: „1 1“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `EStG §1`, mit Text, erste 10 Treffer; das Werkzeug fragt Anlagen unter der Nummer 1 ab): 2 Treffer, beide gelesen und gestrichen, weil sie § 1 EStG betreffen (RS0022732: persönliche Steuer
und Ersatz durch Dritte; RS0058232: Einkünfte vor Begründung der unbeschränkten Steuerpflicht), nicht diese Anlage. Zur Anlage selbst: keine Rechtsprechung gefunden; VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen, nicht entschieden:**

* **Verhältnis zu § 4 Abs 4 Z 2 lit b:** Die Anlage nennt nur die Faktoren; wofür sie vervielfacht werden (Dotierung der Unterstützungskasse oder ähnliches), regelt § 4 Abs 4 Z 2 lit b, nicht die Anlage, und ist hier nicht
  nachgebaut. Das Modell rechnet nur das Vielfache `kapitalwertCent`.
* **Alter über 100:** Die Tabelle endet bei 98 bis 100 Jahren; für ein höheres Alter sagt der Text nichts, das Modell liefert dort `none`.

## Befunde

* **Lückenlos und geordnet (`tabelle_luckenlos`):** Die Zeilen beginnen bei 0 und schließen ohne Lücke und ohne Überschneidung an (Alter bis 100).
* **Der Faktor fällt mit dem Alter (`faktoren_nichtsteigend_witwen`):** Für Witwen (Waisen) fällt er nie; für Betriebszugehörige steigt er zunächst (von 10 auf 15 bis zum 32. Lebensjahr) und fällt dann (`faktor_steigt_dann_faellt`).
* **Jede Zeile an beiden Rändern (`vervielfacher_zeilengrenzen_1` bis `vervielfacher_zeilengrenzen_9`):** Für jede Zeile der Tabelle sind das erste und das letzte Alter geprüft.
* **Alter außerhalb (`ueber_100`):** 101 hat keinen Faktor.
* **Nicht-Leerheit:** `beispiel_kapitalwert` rechnet einen Jahresbetrag durch.

**Annahmen:** Das Alter ist ein ganzzahliges Alter in Jahren; „bis 24“ umfasst auch jüngere Empfänger (Alter 0 bis 24). Beträge in ganzen Cent.

## Nicht modelliert

Keine Stelle ausgelassen: Die Anlage ist als Tabelle `tabelle` erfasst.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EStG.Anlage1Unterstuetzung

/-- Wer die laufende Unterstützung bezieht. -/
inductive Empfaenger where
  /-- Ehemalige Betriebszugehörige. -/
  | ehemaligerBetriebszugehoeriger
  /-- Witwen (Waisen) ehemaliger Betriebszugehöriger. -/
  | witweOderWaise
  deriving DecidableEq, Repr

/-- Die Tabelle der Anlage 1: je Zeile (erstes Alter, letztes Alter, Faktor für ehemalige Betriebszugehörige, Faktor für Witwen und Waisen). Die erste Zeile („bis 24“) beginnt bei 0.
    @key anl1/t1 -/
def tabelle : List (Nat × Nat × Nat × Nat) := [
  (0, 24, 10, 20),
  (25, 25, 11, 20),
  (26, 26, 12, 20),
  (27, 28, 13, 20),
  (29, 31, 14, 20),
  (32, 37, 15, 19),
  (38, 43, 15, 18),
  (44, 46, 15, 17),
  (47, 49, 15, 16),
  (50, 50, 15, 15),
  (51, 52, 14, 15),
  (53, 55, 14, 14),
  (56, 57, 14, 13),
  (58, 60, 13, 12),
  (61, 62, 13, 11),
  (63, 64, 12, 10),
  (65, 65, 11, 10),
  (66, 67, 11, 9),
  (68, 68, 10, 9),
  (69, 69, 10, 8),
  (70, 70, 9, 8),
  (71, 72, 9, 7),
  (73, 73, 8, 7),
  (74, 75, 8, 6),
  (76, 76, 7, 6),
  (77, 77, 7, 5),
  (78, 79, 6, 5),
  (80, 80, 6, 4),
  (81, 84, 5, 4),
  (85, 87, 4, 3),
  (88, 91, 3, 3),
  (92, 97, 2, 2),
  (98, 100, 1, 1)
]

/-- Der Faktor für ein erreichtes Alter und einen Empfängerkreis; `none` für ein Alter über 100 (der Text endet bei „98 bis 100“). -/
def vervielfacher (e : Empfaenger) (alter : Nat) : Option Nat :=
  (tabelle.find? fun z => z.1 ≤ alter && alter ≤ z.2.1).map fun z =>
    match e with
    | .ehemaligerBetriebszugehoeriger => z.2.2.1
    | .witweOderWaise => z.2.2.2

/-- Der vervielfachte Jahresbetrag der laufenden Unterstützung (Cent), `none` ohne Faktor. -/
def kapitalwertCent (e : Empfaenger) (alter jahresbetragCent : Nat) : Option Nat :=
  (vervielfacher e alter).map fun f => f * jahresbetragCent

/-- Die Zeilen schließen lückenlos aneinander: Die nächste beginnt am Tag nach dem Ende der vorigen, jede Zeile hat ein erstes Alter vor oder gleich dem letzten. -/
def zeilenLueckenlos : List (Nat × Nat × Nat × Nat) → Bool
  | [] => true
  | [z] => z.1 ≤ z.2.1
  | z :: w :: r => z.1 ≤ z.2.1 && w.1 == z.2.1 + 1 && zeilenLueckenlos (w :: r)

/-- Befund: Die Tabelle ist lückenlos, beginnt bei 0 und endet bei 100. -/
theorem tabelle_luckenlos :
    zeilenLueckenlos tabelle = true ∧ (tabelle.head?.map (·.1)) = some 0 ∧ (tabelle.getLast?.map (·.2.1)) = some 100 := by decide

/-- Negativproben zu `zeilenLueckenlos`: leere Liste und eine Zeile sind lückenlos, eine Lücke, eine Überlappung und eine verkehrte Zeile nicht. -/
theorem lueckenlos_proben :
    zeilenLueckenlos [] = true ∧ zeilenLueckenlos [(0, 5, 1, 1)] = true ∧ zeilenLueckenlos [(5, 5, 1, 1)] = true ∧ zeilenLueckenlos [(6, 5, 1, 1)] = false ∧
    zeilenLueckenlos [(0, 5, 1, 1), (6, 9, 1, 1)] = true ∧ zeilenLueckenlos [(0, 5, 1, 1), (7, 9, 1, 1)] = false ∧
    zeilenLueckenlos [(0, 5, 1, 1), (5, 9, 1, 1)] = false ∧ zeilenLueckenlos [(0, 5, 1, 1), (6, 9, 1, 1), (11, 12, 1, 1)] = false ∧
    zeilenLueckenlos [(0, 5, 1, 1), (6, 9, 1, 1), (10, 12, 1, 1)] = true ∧ zeilenLueckenlos [(0, 5, 1, 1), (6, 5, 1, 1)] = false := by decide

/-- Prüfsätze, Teil 1: für jede Zeile der Tabelle (Alter 0 bis 28) das erste und das letzte Alter, für beide Spalten. -/
theorem vervielfacher_zeilengrenzen_1 :
    vervielfacher .ehemaligerBetriebszugehoeriger 0 = some 10 ∧ vervielfacher .witweOderWaise 0 = some 20 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 24 = some 10 ∧ vervielfacher .witweOderWaise 24 = some 20 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 25 = some 11 ∧ vervielfacher .witweOderWaise 25 = some 20 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 26 = some 12 ∧ vervielfacher .witweOderWaise 26 = some 20 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 27 = some 13 ∧ vervielfacher .witweOderWaise 27 = some 20 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 28 = some 13 ∧ vervielfacher .witweOderWaise 28 = some 20 := by decide

/-- Prüfsätze, Teil 2: für jede Zeile der Tabelle (Alter 29 bis 46) das erste und das letzte Alter, für beide Spalten. -/
theorem vervielfacher_zeilengrenzen_2 :
    vervielfacher .ehemaligerBetriebszugehoeriger 29 = some 14 ∧ vervielfacher .witweOderWaise 29 = some 20 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 31 = some 14 ∧ vervielfacher .witweOderWaise 31 = some 20 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 32 = some 15 ∧ vervielfacher .witweOderWaise 32 = some 19 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 37 = some 15 ∧ vervielfacher .witweOderWaise 37 = some 19 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 38 = some 15 ∧ vervielfacher .witweOderWaise 38 = some 18 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 43 = some 15 ∧ vervielfacher .witweOderWaise 43 = some 18 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 44 = some 15 ∧ vervielfacher .witweOderWaise 44 = some 17 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 46 = some 15 ∧ vervielfacher .witweOderWaise 46 = some 17 := by decide

/-- Prüfsätze, Teil 3: für jede Zeile der Tabelle (Alter 47 bis 55) das erste und das letzte Alter, für beide Spalten. -/
theorem vervielfacher_zeilengrenzen_3 :
    vervielfacher .ehemaligerBetriebszugehoeriger 47 = some 15 ∧ vervielfacher .witweOderWaise 47 = some 16 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 49 = some 15 ∧ vervielfacher .witweOderWaise 49 = some 16 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 50 = some 15 ∧ vervielfacher .witweOderWaise 50 = some 15 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 51 = some 14 ∧ vervielfacher .witweOderWaise 51 = some 15 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 52 = some 14 ∧ vervielfacher .witweOderWaise 52 = some 15 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 53 = some 14 ∧ vervielfacher .witweOderWaise 53 = some 14 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 55 = some 14 ∧ vervielfacher .witweOderWaise 55 = some 14 := by decide

/-- Prüfsätze, Teil 4: für jede Zeile der Tabelle (Alter 56 bis 64) das erste und das letzte Alter, für beide Spalten. -/
theorem vervielfacher_zeilengrenzen_4 :
    vervielfacher .ehemaligerBetriebszugehoeriger 56 = some 14 ∧ vervielfacher .witweOderWaise 56 = some 13 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 57 = some 14 ∧ vervielfacher .witweOderWaise 57 = some 13 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 58 = some 13 ∧ vervielfacher .witweOderWaise 58 = some 12 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 60 = some 13 ∧ vervielfacher .witweOderWaise 60 = some 12 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 61 = some 13 ∧ vervielfacher .witweOderWaise 61 = some 11 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 62 = some 13 ∧ vervielfacher .witweOderWaise 62 = some 11 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 63 = some 12 ∧ vervielfacher .witweOderWaise 63 = some 10 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 64 = some 12 ∧ vervielfacher .witweOderWaise 64 = some 10 := by decide

/-- Prüfsätze, Teil 5: für jede Zeile der Tabelle (Alter 65 bis 69) das erste und das letzte Alter, für beide Spalten. -/
theorem vervielfacher_zeilengrenzen_5 :
    vervielfacher .ehemaligerBetriebszugehoeriger 65 = some 11 ∧ vervielfacher .witweOderWaise 65 = some 10 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 66 = some 11 ∧ vervielfacher .witweOderWaise 66 = some 9 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 67 = some 11 ∧ vervielfacher .witweOderWaise 67 = some 9 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 68 = some 10 ∧ vervielfacher .witweOderWaise 68 = some 9 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 69 = some 10 ∧ vervielfacher .witweOderWaise 69 = some 8 := by decide

/-- Prüfsätze, Teil 6: für jede Zeile der Tabelle (Alter 70 bis 75) das erste und das letzte Alter, für beide Spalten. -/
theorem vervielfacher_zeilengrenzen_6 :
    vervielfacher .ehemaligerBetriebszugehoeriger 70 = some 9 ∧ vervielfacher .witweOderWaise 70 = some 8 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 71 = some 9 ∧ vervielfacher .witweOderWaise 71 = some 7 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 72 = some 9 ∧ vervielfacher .witweOderWaise 72 = some 7 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 73 = some 8 ∧ vervielfacher .witweOderWaise 73 = some 7 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 74 = some 8 ∧ vervielfacher .witweOderWaise 74 = some 6 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 75 = some 8 ∧ vervielfacher .witweOderWaise 75 = some 6 := by decide

/-- Prüfsätze, Teil 7: für jede Zeile der Tabelle (Alter 76 bis 80) das erste und das letzte Alter, für beide Spalten. -/
theorem vervielfacher_zeilengrenzen_7 :
    vervielfacher .ehemaligerBetriebszugehoeriger 76 = some 7 ∧ vervielfacher .witweOderWaise 76 = some 6 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 77 = some 7 ∧ vervielfacher .witweOderWaise 77 = some 5 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 78 = some 6 ∧ vervielfacher .witweOderWaise 78 = some 5 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 79 = some 6 ∧ vervielfacher .witweOderWaise 79 = some 5 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 80 = some 6 ∧ vervielfacher .witweOderWaise 80 = some 4 := by decide

/-- Prüfsätze, Teil 8: für jede Zeile der Tabelle (Alter 81 bis 97) das erste und das letzte Alter, für beide Spalten. -/
theorem vervielfacher_zeilengrenzen_8 :
    vervielfacher .ehemaligerBetriebszugehoeriger 81 = some 5 ∧ vervielfacher .witweOderWaise 81 = some 4 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 84 = some 5 ∧ vervielfacher .witweOderWaise 84 = some 4 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 85 = some 4 ∧ vervielfacher .witweOderWaise 85 = some 3 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 87 = some 4 ∧ vervielfacher .witweOderWaise 87 = some 3 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 88 = some 3 ∧ vervielfacher .witweOderWaise 88 = some 3 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 91 = some 3 ∧ vervielfacher .witweOderWaise 91 = some 3 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 92 = some 2 ∧ vervielfacher .witweOderWaise 92 = some 2 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 97 = some 2 ∧ vervielfacher .witweOderWaise 97 = some 2 := by decide

/-- Prüfsätze, Teil 9: für jede Zeile der Tabelle (Alter 98 bis 100) das erste und das letzte Alter, für beide Spalten. -/
theorem vervielfacher_zeilengrenzen_9 :
    vervielfacher .ehemaligerBetriebszugehoeriger 98 = some 1 ∧ vervielfacher .witweOderWaise 98 = some 1 ∧
    vervielfacher .ehemaligerBetriebszugehoeriger 100 = some 1 ∧ vervielfacher .witweOderWaise 100 = some 1 := by decide

/-- Befund: Für Witwen (Waisen) steigt der Faktor mit dem Alter nie (er fällt von 20 auf 1). -/
theorem faktoren_nichtsteigend_witwen :
    ∀ a : Fin 100, (vervielfacher .witweOderWaise (a.val + 1)).getD 0 ≤ (vervielfacher .witweOderWaise a.val).getD 0 := by decide

/-- Befund: Für ehemalige Betriebszugehörige steigt der Faktor bis zum Alter 32 (10, 11, 12, 13, 14, 15) und fällt danach nie. -/
theorem faktor_steigt_dann_faellt :
    (∀ a : Fin 31, (vervielfacher .ehemaligerBetriebszugehoeriger a.val).getD 0 ≤ (vervielfacher .ehemaligerBetriebszugehoeriger (a.val + 1)).getD 0) ∧
    (∀ a : Fin 68, (vervielfacher .ehemaligerBetriebszugehoeriger (a.val + 33)).getD 0 ≤ (vervielfacher .ehemaligerBetriebszugehoeriger (a.val + 32)).getD 0) := by decide

/-- Befund: Für ein Alter über 100 gibt die Anlage keinen Faktor. -/
theorem ueber_100 : vervielfacher .ehemaligerBetriebszugehoeriger 101 = none ∧ vervielfacher .witweOderWaise 101 = none ∧
    kapitalwertCent .witweOderWaise 101 5000 = none := by decide

/-- Nicht-Leerheit: Eine laufende Unterstützung von 1 200 Euro im Jahr (120 000 Cent) an eine Witwe im Alter von 50 Jahren wird mit 15 vervielfacht (1 800 000 Cent), an einen 40-jährigen ehemaligen
    Betriebszugehörigen ebenfalls mit 15. -/
theorem beispiel_kapitalwert :
    kapitalwertCent .witweOderWaise 50 120000 = some 1800000 ∧ kapitalwertCent .ehemaligerBetriebszugehoeriger 40 120000 = some 1800000 ∧
    kapitalwertCent .ehemaligerBetriebszugehoeriger 24 100 = some 1000 := by decide

end AustrianLawLean.EStG.Anlage1Unterstuetzung
