import AustrianLawLean.PartG.Valorisierung

/-!
# Vergleichsrechnung (Golden Vectors) für die Valorisierung nach § 14 Abs 2 PartG: Tabelle der Lean-Funktionen

Aufruf (aus `verify/check_golden.sh`): `lake env lean --run verify/golden/GeldPartG.lean > lean.tsv`. Das Programm gibt für ein festes
Raster von Eingaben die Ergebnisse von `PartG.Valorisierung` als TSV aus (Spalten durch Tabulator, Beträge in ganzen Cent).
`verify/golden/geld_partg_ref.py` rechnet dieselbe Tabelle unabhängig aus dem Gesetzestext (ganzzahlig, `fractions`); `verify/check_golden.sh`
vergleicht beide Zeile für Zeile.

Die Zeilenarten (erste Spalte); die letzte Spalte ist jeweils das Ergebnis, die davor sind die Eingabe (der Schlüssel):

* `A  Cent  Ergebnis`: `aufrunden5` (Aufrundung auf den nächsthöheren 5-Euro-Betrag, 500 Cent).
* `F  Vorjahr  Promille  Ergebnis`: `fortschreiben` (Vorjahresbetrag in Cent mal Faktor in Promille, aufgerundet auf 5 Euro).
* `X  Vorjahr  Promille  Ergebnis`: `fortschreibenStrikt` (strikte Lesart von „nächsthöheren“, nur zum Vergleich im Modell).
* `W  Feld  Betrag`: die Beträge des Gesetzestexts (`wortlaut`).
* `B  Jahr  Feld  Betrag`: die verlautbarten Beträge 2022 (`betraege2022`, nur Abschrift) und 2023 bis 2026 (`betraege`).
* `N  Jahr  Ergebnis`: ob `betraege` für das Jahr einen Betrag liefert (`ja`/`nein`), Jahre 2015 bis 2030.
* `G  Jahr  Feld  Promille  Ergebnis`: `fortgeschrieben` (alle 13 Beträge des Vorjahres fortgeschrieben) für die Jahre 2023 bis 2026
  aus den Beträgen des Vorjahres.

Die 13 Felder (Schlüssel `Feld`) heißen nach der Norm: `P4_1_wahlwerbung` (§ 4 Abs 1), `P4_1_freibetrag`, `P6_1a_gesamt` (§ 6 Abs 1a),
`P6_1a_landtag`, `P6_2_melde` (§ 6 Abs 2), `P6_2_plz`, `P6_5_spender` (§ 6 Abs 5), `P6_6z6_ausland` (§ 6 Abs 6 Z 6), `P6_6z7_bar`,
`P6_6z8_anonym`, `P6_6z9_dritter`, `P7_1_sponsoring` (§ 7 Abs 1), `P7_2_inserat` (§ 7 Abs 2).

Das Raster der Beträge und Promillewerte steht hier und in `geld_partg_ref.py` je für sich (`beträge`, `promille`, siehe dort).
Keine Rechtsauskunft. Siehe README.
-/

open AustrianLawLean.PartG.Valorisierung

/-- Die dreizehn Felder mit ihrem Schlüssel. -/
def felder : List (String × (Betraege → Nat)) :=
  [("P4_1_wahlwerbung", (·.wahlwerbungHoechst)), ("P4_1_freibetrag", (·.freibetragWahlwerber)),
   ("P6_1a_gesamt", (·.spendenGesamt)), ("P6_1a_landtag", (·.landtagZuschlag)),
   ("P6_2_melde", (·.meldeschwelle)), ("P6_2_plz", (·.plzSchwelle)),
   ("P6_5_spender", (·.spenderJahr)), ("P6_6z6_ausland", (·.auslandSchwelle)),
   ("P6_6z7_bar", (·.barSchwelle)), ("P6_6z8_anonym", (·.anonymSchwelle)),
   ("P6_6z9_dritter", (·.weiterleitungSchwelle)), ("P7_1_sponsoring", (·.sponsoringSchwelle)),
   ("P7_2_inserat", (·.inseratSchwelle))]

/-- Beträge in Cent, die als Vorjahresbetrag und Aufrundungseingabe vorkommen (Beträge des Gesetzestexts und der Verlautbarung 2022 bis 2026,
    Zwischenwerte der Verlautbarung, Grenzfälle). -/
def tabellenBetraege : List Nat :=
  [700000000, 740619500, 803572500, 866251500, 892239500, 923468000,
   1500000, 1587042, 1722000, 1856500, 1912500, 1979500,
   75000000, 79352091, 86097000, 92813000, 95597500, 98943500,
   20000000, 21160000, 22959000, 24750000, 25492500, 26385000,
   15000, 16500, 17000, 18000, 50000, 54000, 56000, 58000,
   750000, 793521, 861000, 928500, 956500, 990000,
   808500, 833000, 862500, 269500, 278000, 288000, 250000, 79352000, 1587000, 793500]

/-- Die Vorjahresbeträge (Cent): 0 bis 400 vollständig, Vielfache von 500 mit Nachbarn (Rundungsstellen) bis 60 000, einige größere,
    die Beträge der Tabelle mit Nachbarn. -/
def rasterBetraege : List Nat :=
  let klein := List.range 401
  let stellen := (List.range 121).foldr (fun k acc =>
    [500 * k, 500 * k + 1, 500 * k + 2, 500 * k + 499, 500 * k + 501] ++ acc) []
  let gross : List Nat := [1000000, 1000001, 2500000, 2500001, 7500000, 7500001, 12345000, 12345001, 99999999, 100000000, 100000001,
    1000000000, 1000000001, 9999999999, 10000000000]
  let tab := tabellenBetraege.foldr (fun b acc => [b - 1, b, b + 1] ++ acc) []
  (klein ++ stellen ++ gross ++ tab).eraseDups

/-- Die Promillewerte (1000 = unverändert): 950 bis 1150 vollständig, dazu Randwerte und die verlautbarten Werte. -/
def promille : List Nat :=
  (List.range 201).map (· + 950) ++ [0, 1, 2, 10, 100, 250, 500, 750, 900, 925, 940, 949, 1151, 1200, 1250, 1500, 1999, 2000, 3000, 10000]

def main : IO Unit := do
  let out ← IO.getStdout
  let mut puffer : String := ""
  let spuelen (p : String) : IO String := do
    if p.length > 1000000 then
      out.putStr p
      return ""
    return p
  -- A: Aufrundung
  let aEingaben := (List.range 3001) ++ rasterBetraege ++ ((List.range 40).map (· * 123457)) ++ [(10 ^ 12) - 1, 10 ^ 12, 10 ^ 12 + 1, 10 ^ 12 + 499, 10 ^ 12 + 500, 10 ^ 12 + 501]
  for c in aEingaben.eraseDups do
    puffer := puffer ++ s!"A\t{c}\t{aufrunden5 c}\n"
    puffer ← spuelen puffer
  -- F, X: Fortschreibung
  for v in rasterBetraege do
    for p in promille do
      puffer := puffer ++ s!"F\t{v}\t{p}\t{fortschreiben v p}\n"
      if p % 5 == 0 || [1020, 1030, 1035, 1078, 1085].contains p then
        puffer := puffer ++ s!"X\t{v}\t{p}\t{fortschreibenStrikt v p}\n"
    puffer ← spuelen puffer
  -- W, B, N, G: Beträge
  for (f, g) in felder do
    puffer := puffer ++ s!"W\t{f}\t{g wortlaut}\n"
    puffer := puffer ++ s!"B\t2022\t{f}\t{g betraege2022}\n"
    for j in [2023:2027] do
      match AustrianLawLean.PartG.Valorisierung.betraege j with
      | some b => puffer := puffer ++ s!"B\t{j}\t{f}\t{g b}\n"
      | none => puffer := puffer ++ s!"B\t{j}\t{f}\tnone\n"
  for j in [2015:2031] do
    puffer := puffer ++ s!"N\t{j}\t{if (AustrianLawLean.PartG.Valorisierung.betraege j).isSome then "ja" else "nein"}\n"
  let schritte : List (Nat × Betraege) := [(2023, betraege2022), (2024, betraege2023), (2025, betraege2024), (2026, betraege2025)]
  for (j, b) in schritte do
    for p in [980, 1000, 1020, 1030, 1035, 1078, 1085] do
      let n := fortgeschrieben b p
      for (f, g) in felder do
        puffer := puffer ++ s!"G\t{j}\t{f}\t{p}\t{g n}\n"
  out.putStr puffer
