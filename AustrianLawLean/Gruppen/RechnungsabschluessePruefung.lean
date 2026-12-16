import AustrianLawLean.Gruppen.RechnungsabschluesseDaten

/-!
# Gruppe „Genehmigung des Bundesrechnungsabschlusses“: Sätze über die ganze Liste

Pilot „Kleine Vorschriften formal erfassen“ (16. 12. 2026). Die Instanzen (`Rechnungsabschluesse.daten`, erzeugt von
`tools/gruppen_formal.py` aus dem RIS, Fassung vom 16. 12. 2026) und die Prüffunktionen (`AustrianLawLean/Gruppen/Rechnungsabschluesse.lean`)
sind getrennt von diesen Sätzen. Die Rechtsgrundlagen (Art. 121 Abs 2 und Art. 49 Abs 1 B-VG, § 9 Abs 1 RHG 1948, § 4 BHG 2013) stehen
im Kopf von `AustrianLawLean/Gruppen/Rechnungsabschluesse.lean`.

## Befunde

* **Jedes Finanzjahr genau einmal, Lücken sichtbar (`lueckenlos_1993_bis_2025`, `luecken_genau_diese`, `jedes_jahr_hoechstens_einmal`):** Von 1993
  bis 2025 gibt es für jedes Finanzjahr genau eine Genehmigung, außer für 1994 bis 1997. Diese vier Lücken sind nicht
  wegdefiniert, sondern als `luecken` eingetragen (Grund: im Bestand der Gruppe nicht vorhanden; der Grund ist nicht geprüft). Der Satz
  prüft in beide Richtungen: Eine eingetragene Lücke mit Genehmigung oder ein Jahr ohne Genehmigung und ohne Eintrag macht ihn falsch.
* **Nach dem Ende des Finanzjahres (`inkraft_nach_jahresende`):** Alle 29 Gesetze treten nach dem 31. Dezember des Finanzjahres in
  Kraft (Finanzjahr ist das Kalenderjahr, § 4 BHG 2013; für die Jahre vor 2013 ist das nicht belegt, siehe Nicht modelliert).
* **Abstand 9 bis 22 Monate (`abstand_beobachtet`, `abstand_grenzen_erreicht`):** Das Inkrafttreten liegt höchstens 22 Monate (Finanzjahr
  2005: BGBl. I Nr. 69/2007) und mindestens 9 Monate (2023: BGBl. I Nr. 141/2024) nach dem Jahresende. Das ist eine Beobachtung an
  den Daten, keine Rechtspflicht; § 9 Abs 1 RHG 1948 regelt nur die Vorlage an den Nationalrat bis 30. Juni des folgenden Jahres, nicht
  den Beschluss.
* **Kundmachung und Inkrafttreten (`inkraft_folgetag_der_ausgabe`):** Wo das RIS das Ausgabedatum führt (24 von 29, ab 2004), ist das
  Inkrafttreten der Folgetag der Ausgabe, wie es Art. 49 Abs 1 B-VG ohne ausdrückliche Anordnung verlangt (die Genehmigungsgesetze
  haben keine Inkrafttretensbestimmung). Für die fünf älteren Fälle bleibt das Ergebnis `offen`.
* **Reihenfolge (`inkraft_aufsteigend`):** Die Genehmigungen treten in der Reihenfolge der Finanzjahre in Kraft.

## Nicht modelliert

* Der Tag der Vorlage an den Nationalrat (nicht im RIS-Datensatz); damit bleibt die Frist des § 9 Abs 1 RHG 1948 ungeprüft.
* Warum 1994 bis 1997 fehlen (Genehmigungen im RIS nicht konsolidiert, nicht vorhanden oder nicht auffindbar): ungeprüft.
* Dass das Finanzjahr vor 2013 das Kalenderjahr war (BHG 1986 ist aufgehoben; § 4 BHG 2013 belegt es erst ab 2013).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 29 Bundesrechnungsabschlüsse 1993–2025, Lücken und Fristen als Sätze über die ganze Liste | `lueckenlos_1993_bis_2025`, `luecken_genau_diese`, `abstand_beobachtet`, `inkraft_folgetag_der_ausgabe`

namespace AustrianLawLean.Gruppen.Rechnungsabschluesse

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Finanzjahre ohne Genehmigung im Bestand. Grund: im Bestand der Gruppe (Bundesrecht konsolidiert, Fassung vom 16. 12. 2026)
nicht vorhanden; warum, ist nicht geprüft. -/
def luecken : List Luecke :=
  [⟨1994, "nicht im Bestand"⟩, ⟨1995, "nicht im Bestand"⟩, ⟨1996, "nicht im Bestand"⟩, ⟨1997, "nicht im Bestand"⟩]

/-- **Satz (jedes Finanzjahr genau einmal, Lücken eingetragen):** Für jedes Finanzjahr von 1993 bis 2025 gibt es genau eine
Genehmigung, außer in den eingetragenen Lücken, und dort keine. -/
theorem lueckenlos_1993_bis_2025 : lueckenlos daten luecken 1993 2025 = true := by decide

/-- **Satz (die Lücken sind genau diese):** Die Jahre von 1993 bis 2025 ohne Genehmigung sind genau 1994 bis 1997. -/
theorem luecken_genau_diese :
    (List.range' 1993 33).filter (fun j => anzahl daten j == 0) = [1994, 1995, 1996, 1997] := by decide

/-- **Satz (keine Doppelten):** Kein Finanzjahr ist mehrfach genehmigt. -/
theorem jedes_jahr_hoechstens_einmal : (List.range' 1993 33).all (fun j => anzahl daten j ≤ 1) = true := by decide

/-- Alle Instanzen tragen ein gesichertes Finanzjahr im Bereich 1993 bis 2025. -/
theorem alle_im_bereich : alleImBereich daten 1993 2025 = true := by decide

/-- **Satz (nach dem Ende des Finanzjahres):** Jedes Gesetz tritt nach dem Ende des Finanzjahres in Kraft, das es genehmigt. -/
theorem inkraft_nach_jahresende : alle daten inkraftNachJahresende = ja := by decide

/-- Die Ausgabe des BGBl liegt, wo bekannt (24 von 29), nach dem Ende des Finanzjahres; für 5 ältere Gesetze führt das RIS kein
Ausgabedatum (`offen`), kein Gesetz verletzt es. -/
theorem ausgabe_nach_jahresende :
    zaehle daten ausgabeNachJahresende ja = 24 ∧ zaehle daten ausgabeNachJahresende nein = 0 ∧
    zaehle daten ausgabeNachJahresende offen = 5 := by decide

/-- **Satz (Art. 49 Abs 1 B-VG):** Wo das Ausgabedatum bekannt ist, ist das Inkrafttreten der Folgetag der Ausgabe. -/
theorem inkraft_folgetag_der_ausgabe :
    zaehle daten inkraftFolgetagAusgabe ja = 24 ∧ zaehle daten inkraftFolgetagAusgabe nein = 0 ∧
    zaehle daten inkraftFolgetagAusgabe offen = 5 := by decide

/-- Der Nationalrat beschließt, wo bekannt, vor der Ausgabe des BGBl. -/
theorem beschluss_vor_ausgabe :
    zaehle daten beschlussVorAusgabe ja = 24 ∧ zaehle daten beschlussVorAusgabe nein = 0 := by decide

/-- **Satz (Abstand, Beobachtung):** Das Inkrafttreten liegt zwischen 9 und 22 Monaten nach dem Ende des Finanzjahres. -/
theorem abstand_beobachtet : daten.all (fun a => abstandMindestens a 9 && abstandHoechstens a 22) = true := by decide

/-- Beide Grenzen werden erreicht: Es gibt einen Abschluss mit genau 9 und einen mit genau 22 Monaten; mit 10 als Untergrenze oder 21
als Obergrenze wäre der Satz falsch. -/
theorem abstand_grenzen_erreicht :
    daten.any (fun a => abstandMonate a == some 9) = true ∧ daten.any (fun a => abstandMonate a == some 22) = true ∧
    daten.all (fun a => abstandMindestens a 10) = false ∧ daten.all (fun a => abstandHoechstens a 21) = false := by decide

/-- Das Inkrafttreten ist entlang der Liste (nach Finanzjahr geordnet) streng aufsteigend. -/
def inkraftAufsteigend : List Abschluss → Bool
  | a :: b :: rest => Datum.lt a.inkraft b.inkraft && inkraftAufsteigend (b :: rest)
  | _ => true

/-- **Satz (Reihenfolge):** Die Genehmigungen treten in der Reihenfolge der Finanzjahre in Kraft. -/
theorem inkraft_aufsteigend : inkraftAufsteigend daten = true := by decide

/-! ## Nicht-Leerheit: Die Prüfungen erreichen jeden Ausgang -/

/-- Ein erfundener Abschluss für Finanzjahr 2030 mit Inkrafttreten schon im Oktober 2030 (also vor dem Ende des Finanzjahres). -/
def musterZuFrueh : Abschluss :=
  { jahr := some 2030, bgbl := ⟨BglTeil.i, 1, 2030⟩, inkraft := ⟨2030, 10, 2⟩, ausgabe := some ⟨2030, 10, 1⟩, beschluss := none,
    gesetzesnummer := "0", nor := "0" }

/-- Ein erfundener Abschluss ohne gesichertes Finanzjahr. -/
def musterOhneJahr : Abschluss := { musterZuFrueh with jahr := none }

theorem pruefungen_erreichen_jeden_ausgang :
    inkraftNachJahresende musterZuFrueh = nein ∧ inkraftNachJahresende musterOhneJahr = offen ∧
    inkraftNachJahresende (daten.getD 0 musterZuFrueh) = ja ∧
    inkraftFolgetagAusgabe musterZuFrueh = ja ∧ inkraftFolgetagAusgabe { musterZuFrueh with inkraft := ⟨2030, 10, 5⟩ } = nein ∧
    inkraftFolgetagAusgabe { musterZuFrueh with ausgabe := none } = offen ∧
    beschlussVorAusgabe { musterZuFrueh with beschluss := some ⟨2030, 10, 1⟩ } = nein := by decide

/-- Der Satz über Lücken und Doppelte schlägt an: Ein doppelt eingetragenes Jahr, ein entferntes Jahr und eine Lücke, für die es doch
eine Genehmigung gibt, machen `lueckenlos` falsch. -/
theorem lueckenlos_schlaegt_an :
    lueckenlos (daten.getD 0 musterZuFrueh :: daten) luecken 1993 2025 = false ∧
    lueckenlos (daten.drop 1) luecken 1993 2025 = false ∧
    lueckenlos daten (⟨2010, "x"⟩ :: luecken) 1993 2025 = false := by decide

end AustrianLawLean.Gruppen.Rechnungsabschluesse
