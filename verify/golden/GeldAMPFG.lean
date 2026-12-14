import AustrianLawLean.AMPFG.Arbeitslosenversicherung

/-!
# Vergleichsrechnung (Golden Vectors) für den Arbeitslosenversicherungsbeitrag nach AMPFG: Tabelle der Lean-Funktionen

Aufruf (aus `verify/check_golden.sh`): `lake env lean --run verify/golden/GeldAMPFG.lean > lean.tsv`. Das Programm gibt für ein festes
Raster von Eingaben die Ergebnisse von `AMPFG.Arbeitslosenversicherung` als TSV aus (Spalten durch Tabulator, Beträge in ganzen Cent,
Sätze in Hundertstel Prozent, also 295 = 2,95 vH). `verify/golden/geld_ref.py` rechnet dieselbe Tabelle unabhängig aus dem Gesetzestext
(§ 2, § 2a, § 11 Abs 6 AMPFG); `verify/check_golden.sh` vergleicht beide Zeile für Zeile.

Die Zeilenarten (erste Spalte); die letzte Spalte ist jeweils das Ergebnis, die davor sind die Eingabe (der Schlüssel):

* `AS  Art  Satz  Wert`: `satz` (Gesamtsatz, § 2 Abs 1: Lehrling 2,3 vH, übrige 5,9 vH) und `satzHaelfte` (§ 2 Abs 3: zu gleichen Teilen),
  `Satz` ist `gesamt` oder `haelfte`; dazu `anteilDg` (`AS dienstgeber uebrige ...`, § 2a Abs 3).
* `AB  Beitragsgrundlage  Satz  Beitrag`: `beitrag` (Cent aus Beitragsgrundlage und Satz, auf Cent abgerundet: Annahme des Modells).
* `AT  g1  g2  g3  Beitragsgrundlage  Stufe`: `stufe` (Staffel nach § 2a Abs 1; Grenzen in Euro, Beitragsgrundlage in Cent).
* `AA  Lage  Jahr  Stufe  Anteil`: `anteilDnJahr` (Dienstnehmeranteil nach § 2a Abs 1 und § 11 Abs 6), Jahre 2026 bis 2036.
* `AD  g1  g2  g3  Lage  Jahr  Beitragsgrundlage  Beitrag`: `beitragDn` (Beitrag des Dienstnehmers, Cent).
* `AR  g1  g2  g3  Lage  Jahr  Beitragsgrundlage  Rest`: `nachAlv` (Beitragsgrundlage nach Abzug des Beitrags des Dienstnehmers).

Lage: `bestehend` (am 31. 12. 2026 aufrechtes Dienstverhältnis) oder `neu`. Stufe: `eins`, `zwei`, `drei`, `keine`.
Nicht verglichen: die Staffel für Selbständige (`beitragSelbstStaffel`, `beitragSelbstJahr`; Lesart zu § 2a Abs 5, kein eindeutiger
Wortlaut) und die Beitragsgrundlage (`bgl`, Höchstbeitragsgrundlage nach ASVG).
Keine Rechtsauskunft. Siehe README.
-/

open AustrianLawLean.AMPFG.Arbeitslosenversicherung

def stufeText : Stufe → String
  | .eins => "eins"
  | .zwei => "zwei"
  | .drei => "drei"
  | .keine => "keine"

def lageText : Dv → String
  | .bestehend => "bestehend"
  | .neu => "neu"

/-- Die Grenzen (Euro): die Grundbeträge des Gesetzestextes, zwei andere Werte (aufgewertet), kleine und entartete Werte. -/
def grenzenRaster : List (Nat × Nat × Nat) :=
  [(1648, 1798, 1948), (1700, 1850, 2000), (1, 2, 3), (5, 5, 10), (0, 0, 0), (7, 9, 9)]

/-- Beitragsgrundlagen (Cent) für gegebene Grenzen: Randwerte um jede Grenze und feste Werte. -/
def bglRaster (g : Nat × Nat × Nat) : List Nat :=
  let rand := [g.1, g.2.1, g.2.2].foldr (fun e acc =>
    [100 * e - 100, 100 * e - 2, 100 * e - 1, 100 * e, 100 * e + 1, 100 * e + 2, 100 * e + 100, 100 * e + 1000] ++ acc) []
  (rand ++ [0, 1, 99, 100, 299999, 300000, 693000, 1000000, 10000000]).eraseDups

def main : IO Unit := do
  let out ← IO.getStdout
  let mut puffer : String := ""
  -- AS: Sätze
  puffer := puffer ++ s!"AS\tlehrling\tgesamt\t{satz .lehrling}\n"
  puffer := puffer ++ s!"AS\tuebrige\tgesamt\t{satz .uebrige}\n"
  puffer := puffer ++ s!"AS\tlehrling\thaelfte\t{satzHaelfte .lehrling}\n"
  puffer := puffer ++ s!"AS\tuebrige\thaelfte\t{satzHaelfte .uebrige}\n"
  puffer := puffer ++ s!"AS\tdienstgeber\tuebrige\t{anteilDg}\n"
  -- AB: Beitrag
  for bp in [0, 1, 50, 100, 115, 150, 200, 230, 250, 295, 590, 10000] do
    for b in (List.range 301) ++ [999, 1000, 1001, 9999, 10000, 10001, 123456, 299999, 300000, 693000, 1000000, 99999999] do
      puffer := puffer ++ s!"AB\t{b}\t{bp}\t{beitrag b bp}\n"
  -- AT: Stufe
  for g in grenzenRaster do
    for b in bglRaster g do
      puffer := puffer ++ s!"AT\t{g.1}\t{g.2.1}\t{g.2.2}\t{b}\t{stufeText (stufe ⟨g.1, g.2.1, g.2.2⟩ b)}\n"
  -- AA: Satz je Lage, Jahr, Stufe
  for dv in [Dv.bestehend, Dv.neu] do
    for j in [2026:2037] do
      for st in [Stufe.eins, .zwei, .drei, .keine] do
        puffer := puffer ++ s!"AA\t{lageText dv}\t{j}\t{stufeText st}\t{anteilDnJahr dv j st}\n"
  -- AD, AR: Beitrag des Dienstnehmers und Rest
  for g in grenzenRaster do
    for dv in [Dv.bestehend, Dv.neu] do
      for j in [2026:2037] do
        for b in bglRaster g do
          let gr : Grenzen := ⟨g.1, g.2.1, g.2.2⟩
          puffer := puffer ++ s!"AD\t{g.1}\t{g.2.1}\t{g.2.2}\t{lageText dv}\t{j}\t{b}\t{beitragDn gr dv j b}\n"
          puffer := puffer ++ s!"AR\t{g.1}\t{g.2.1}\t{g.2.2}\t{lageText dv}\t{j}\t{b}\t{nachAlv gr dv j b}\n"
  out.putStr puffer
