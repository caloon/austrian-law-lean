import AustrianLawLean

/-!
# Werte für den Test der Rechner auf der Startseite

Die drei Rechner der Startseite (`web/src/scripts/rechner/regeln.ts`) schreiben die Regeln aus den Lean-Dateien ab. Dieses
Programm rechnet dieselben Fälle mit den Lean-Definitionen und gibt sie als JSON aus; `web/test/rechner.test.ts` vergleicht.
Aufruf (in `verify/check_astro.sh`): `lake env lean --run verify/RechnerWerte.lean > rechner-werte.json`.

* `nationalrat`: je Zeile `ja` (0 bis 183) eine Zeichenkette über `nein` (0 bis 183 − ja), `1` wenn
  `BVG.Verfassungsgesetz.beschlossen (ja + nein) ja nein` gilt, sonst `0`.
* `wohnhaus`: bei 1680 Anteilen je Zeile `ja` (0 bis 1680 in Schritten von 5, wie die Anteile der Wohnungen) eine
  Zeichenkette über `nein` (ebenso), `b`, `g` oder `a` für `WEG.Beschluss.ergebnis`.
* `tarif`: `EStG.Tarif.steuerGenau tarif2026 (100 * x)` für jedes Einkommen `x` von 0 bis 120 000 Euro.
* `verkehr`: `verkehrsabsetzbetragCent betraege2026 true false (100 * x)` für dieselben `x`.
* `avab`: `100 * avabEuro betraege2026 k` für k = 0 bis 3; `fbp`: `fbpJahrCent false`.
* `steuer`: `steuerNachAbsetzbetraegen` für `x` in Schritten von 100 Euro, je Kinderzahl 0 bis 3, Alleinverdiener ja/nein und
  Arbeitnehmer ja/nein, als `[x, kinder, allein, arbeit, Steuer]`.
-/

open AustrianLawLean

def zeichen (b : Bool) (ja nein : Char) : Char := if b then ja else nein

def main : IO Unit := do
  let out ← IO.getStdout
  out.putStr "{\"nationalrat\":["
  for j in [0:184] do
    let s := String.ofList ((List.range (184 - j)).map fun n =>
      zeichen (decide (BVG.Verfassungsgesetz.beschlossen (j + n) j n)) '1' '0')
    out.putStr s!"{if j > 0 then "," else ""}\"{s}\""
  out.putStr "],\"wohnhaus\":["
  for k in [0:337] do
    let j := 5 * k
    let s := String.ofList ((List.range (337 - k)).map fun m =>
      match WEG.Beschluss.ergebnis 1680 j (5 * m) with
      | .beschlossen => 'b' | .gericht => 'g' | .abgelehnt => 'a')
    out.putStr s!"{if k > 0 then "," else ""}\"{s}\""
  out.putStr "],\"tarif\":["
  for x in [0:120001] do
    out.putStr s!"{if x > 0 then "," else ""}{EStG.Tarif.steuerGenau EStG.Tarif.tarif2026 (100 * x)}"
  out.putStr "],\"verkehr\":["
  for x in [0:120001] do
    out.putStr s!"{if x > 0 then "," else ""}{EStG.Absetzbetraege.verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2026 true false (100 * x)}"
  let avab := (List.range 4).map fun k => 100 * EStG.Absetzbetraege.avabEuro EStG.Absetzbetraege.betraege2026 k
  out.putStr s!"],\"avab\":{avab},\"fbp\":{EStG.Absetzbetraege.fbpJahrCent false},\"steuer\":["
  let mut erste := true
  for i in [0:1201] do
    let x := 100 * i
    for kinder in [0:4] do
      for allein in [false, true] do
        for arbeit in [false, true] do
          let ae := if allein && kinder > 0 then 100 * EStG.Absetzbetraege.avabEuro EStG.Absetzbetraege.betraege2026 kinder else 0
          let va := if arbeit then EStG.Absetzbetraege.verkehrsabsetzbetragCent EStG.Absetzbetraege.betraege2026 true false (100 * x) else 0
          let s := EStG.Absetzbetraege.steuerNachAbsetzbetraegen
            (EStG.Tarif.steuerGenau EStG.Tarif.tarif2026 (100 * x) / 100) (kinder * EStG.Absetzbetraege.fbpJahrCent false) (ae + va)
          out.putStr s!"{if erste then "" else ","}[{x},{kinder},{allein},{arbeit},{s}]"
          erste := false
  out.putStrLn "]}"
