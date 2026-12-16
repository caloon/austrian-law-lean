import AustrianLawLean.Gruppen.KaufkraftzulagenDaten

/-!
# Gruppe ‚Hundertsätze der Kaufkraftausgleichszulagen‘: Sätze über die ganze Liste

Zweite Ausbaustufe von ‚Kleine Vorschriften formal erfassen‘ (16. 12. 2026). Die Instanzen (`Kaufkraftzulagen.daten`, erzeugt von
`tools/gruppen_formal.py` aus dem RIS, Fassung vom 16. 12. 2026, 228 Verordnungen für August 2007 bis November 2026) und die
Prüffunktionen (`AustrianLawLean/Gruppen/Kaufkraftzulagen.lean`) sind getrennt von diesen Sätzen. Die Rechtsgrundlage (§ 21b Abs 1
bis 3 GehG, § 4 BGBlG 2004) steht im Kopf von `AustrianLawLean/Gruppen/Kaufkraftzulagen.lean`.

## Befunde

* **Jeder Monat genau einmal, vier Lücken (`lueckenlos_2007_8_bis_2026_11`, `luecken_genau_diese`, `hoechstens_eine_je_monat`):** Von August
  2007 bis November 2026 (232 Monate) gibt es für jeden Monat genau eine Verordnung, außer für Jänner 2017, April 2022, September 2022 und
  Juni 2023. Diese vier Lücken sind nicht wegdefiniert, sondern als `luecken` eingetragen (Grund: im Bestand der Gruppe nicht vorhanden;
  warum, ist nicht geprüft). Doppelte Monate gibt es nicht (`doppelt` ist leer). Der Satz prüft in beide Richtungen: Ein fehlender
  Monat ohne Eintrag, eine eingetragene Lücke mit Verordnung oder ein doppelter Monat machen ihn falsch (`lueckenlos_schlaegt_an`).
* **Kurztitel gegen Wortlaut (`titel_weicht_nur_einmal_ab`):** Bei BGBl. II Nr. 124/2014 nennt der Kurztitel „Mai 2014“, der Wortlaut von
  Art. 1 „für den Monat Juni 2014“; bei allen übrigen 227 stimmen beide überein. Das Modell nimmt den Monat des Wortlauts (nach § 21b Abs 2
  Satz 2 GehG gilt der Hundertsatz ‚für den in der Verordnung festgesetzten Monat‘). Kandidat für `site/fehler/` (nicht angelegt).
* **Rückwirkung (`rueckwirkung_beobachtet`, `lage_der_ausgabe`):** 16 Verordnungen treten spätestens am Monatsersten in Kraft (die Ausgabe
  liegt im Vormonat), 212 erst nach dem Monatsersten und gelten damit für einen schon begonnenen Monat teilweise rückwirkend. Bei 3
  (BGBl. II Nr. 332/2022 für August 2022, Nr. 216/2024 für Juli 2024, Nr. 230/2026 für Juli 2026) liegt die Ausgabe sogar nach dem Ende des
  Monats. Ob das zulässig ist, regelt § 21b Abs 2 GehG nicht ausdrücklich, und eine allgemeine Norm dazu ist nicht belegt: Das Ergebnis ist
  deshalb `offen`, nie `nein` (`rueckwirkung_nie_nein`).
* **Inkrafttreten am Folgetag der Ausgabe (`inkraft_folgetag_der_ausgabe`):** Bei allen 228 liegt das Inkrafttreten am Tag nach der Ausgabe
  des BGBl (BGBl authentisch, Teil II). Das ist eine Beobachtung an den Daten; eine Norm für Verordnungen allgemein ist nicht belegt (Art. 49
  Abs 1 B-VG regelt Bundesgesetze).
* **Kein Rahmen für den Hundertsatz (`hundertsaetze_grenzen`, `ueber_hundert_nur_beirut`):** § 21b GehG setzt keinen Rahmen für die
  Hundertsätze; die Zahlen sind Kennzahlen, keine Pflicht. Beobachtet: kleinster Wert 1, größter 325 (Beirut, BGBl. II Nr. 56/2022). Werte über
  100 stehen nur bei Beirut (zwölf Verordnungen von 2021 bis 2023); eine Obergrenze von 100 hätte hier also nicht gestimmt.
* **Tabelle (`tabelle_kennzahlen`, `orte_eindeutig_beobachtet`, `wert_je_ort_beobachtet`):** 218 von 228 Verordnungen haben eine lesbare Tabelle
  (bei den übrigen 10 endet der RIS-Text bei ‚festgesetzt:‘, bei BGBl. II Nr. 37/2010 steht dort ein Bild), mit 121 bis 140 Dienstorten, 29 076 Zeilen: 14 528 Hundertsätze, 14 547 Striche und 1 Zeile ohne Wert.
  Kein Dienstort steht in einer Tabelle doppelt. Bei BGBl. II Nr. 45/2008 (Februar 2008) endet der RIS-Text bei „Zürich“ ohne Wert
  (`wert_je_ort_beobachtet`); das ist am authentischen BGBl nicht geprüft. Kandidat für `site/fehler/` (nicht angelegt, kein gesicherter Fund).
* **Nachträge für frühere Monate (`nachtraege_aendern_werte`):** Zwei Verordnungen tragen in einem zweiten Paragraphen Werte für einen früheren
  Monat nach (drei Monate bzw. ein Monat früher): BGBl. II Nr. 432/2020 § 2 (Juli 2020: Jeddah 5, Riyadh 4; die Verordnung für Juli 2020, Nr. 309/2020, führt dort Striche) und
  BGBl. II Nr. 61/2021 § 2 (Jänner 2021: Prag 6; Nr. 14/2021 führt 1). Für diese Dienstorte und Monate gibt es damit zwei verschiedene
  Festsetzungen. Welche gilt, regelt § 21b GehG nicht; das Modell entscheidet es nicht.
* **Reihenfolge (`fundstellen_aufsteigend`, `inkraft_aufsteigend`):** Nach Monat geordnet steigen BGBl-Nummer und Inkrafttreten streng an.

## Nicht modelliert

* Warum Jänner 2017, April 2022, September 2022 und Juni 2023 fehlen (Verordnung nicht ergangen, nicht im RIS, anders betitelt oder
  nicht in der Zählung der Gruppe): ungeprüft. Die Gruppe folgt `site/umfang.json`; BGBl. II Nr. 365/2026 vom 9. 12. 2026 (Dezember 2026) steht
  nicht darin.
* Die zehn Tabellen, die im RIS-Text fehlen (Februar, Jänner, Mai, Juni 2010; April 2020, Mai 2021, März 2022, Jänner 2023, April 2023,
  Mai 2025): `zeilen` ist dort `none`, nicht erraten. Dass sie im RIS als Bild stehen, ist nur bei BGBl. II Nr. 37/2010 (Februar 2010) am
  HTML geprüft, bei den übrigen neun nicht.
* Ob ein Hundertsatz sachlich richtig ist (§ 21b Abs 3 GehG), die Höhe der Zulage und die Fassung des § 21b GehG zum Inkrafttreten jeder
  einzelnen Verordnung (belegt sind nur die Fassungen von 2007 und 2026, `NOR40088993`, `NOR40274328`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 228 Verordnungen zu den Kaufkraftausgleichszulagen August 2007 bis November 2026, Lücken, Rückwirkung und Tabellen als Sätze über die ganze Liste | `lueckenlos_2007_8_bis_2026_11`, `luecken_genau_diese`, `rueckwirkung_beobachtet`, `ueber_hundert_nur_beirut`, `nachtraege_aendern_werte`

namespace AustrianLawLean.Gruppen.Kaufkraftzulagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Stelle des Dienstorts `name` in `orteNamen` (Länge der Liste, wenn er nicht vorkommt). -/
def ort (name : String) : Nat := (orteNamen.findIdx (· == name))

/-- Die Monate ohne Verordnung im Bestand. Grund: im Bestand der Gruppe (Bundesrecht konsolidiert, Fassung vom 16. 12. 2026) nicht
vorhanden; warum, ist nicht geprüft. -/
def luecken : List Luecke :=
  [⟨⟨2017, 1⟩, "nicht im Bestand"⟩, ⟨⟨2022, 4⟩, "nicht im Bestand"⟩, ⟨⟨2022, 9⟩, "nicht im Bestand"⟩, ⟨⟨2023, 6⟩, "nicht im Bestand"⟩]

/-- Die Monate, für die der Bestand zwei Verordnungen führt: keine. -/
def doppelt : List Monat := []

/-- **Satz (jeder Monat genau einmal, Lücken eingetragen):** Für jeden Monat von August 2007 bis November 2026 gibt es genau eine
Verordnung, außer in den eingetragenen Lücken, und dort keine. -/
theorem lueckenlos_2007_8_bis_2026_11 : lueckenlos daten luecken doppelt ⟨2007, 8⟩ ⟨2026, 11⟩ = true := by decide +kernel

/-- **Satz (die Lücken sind genau diese):** Die Monate von August 2007 bis November 2026 ohne Verordnung sind genau Jänner 2017, April
2022, September 2022 und Juni 2023. -/
theorem luecken_genau_diese :
    (List.range' (Monat.zaehler ⟨2007, 8⟩) 232).filter (fun z => (monatsZaehler daten).count z == 0) =
      [Monat.zaehler ⟨2017, 1⟩, Monat.zaehler ⟨2022, 4⟩, Monat.zaehler ⟨2022, 9⟩, Monat.zaehler ⟨2023, 6⟩] := by decide +kernel

/-- **Satz (keine Doppelten):** Jeder festgesetzte Monat hat genau eine Verordnung. -/
theorem hoechstens_eine_je_monat : (monatsZaehler daten).all (fun z => (monatsZaehler daten).count z == 1) = true := by decide +kernel

/-- Alle 228 Instanzen tragen einen gesicherten Monat zwischen August 2007 und November 2026. -/
theorem alle_im_bereich : alleImBereich daten ⟨2007, 8⟩ ⟨2026, 11⟩ = true := by decide +kernel

/-- Die Liste hat 228 Verordnungen, 232 Monate abzüglich der vier Lücken. -/
theorem zahl_der_verordnungen : daten.length = 228 ∧ (monate daten).length = 228 := by decide +kernel

/-- **Satz (Kurztitel gegen Wortlaut):** Der Monat im Kurztitel stimmt bei 227 Verordnungen mit dem Monat des Wortlauts überein und weicht
bei genau einer ab: BGBl. II Nr. 124/2014 (Kurztitel Mai 2014, Wortlaut Juni 2014). Das ist kein Fehler des Modells, sondern ein
Befund am RIS-Datensatz (Kandidat für `site/fehler/`). -/
theorem titel_weicht_nur_einmal_ab :
    zaehle daten titelStimmt ja = 227 ∧ zaehle daten titelStimmt nein = 1 ∧ zaehle daten titelStimmt offen = 0 ∧
    (daten.filter (fun v => titelStimmt v == nein)).map (·.bgbl) = [⟨BglTeil.ii, 124, 2014⟩] := by decide +kernel

/-- **Satz (Rechtsgrundlage im Ingress):** Alle 228 Ingresse nennen § 21b Abs 2 und 3 des Gehaltsgesetzes 1956. -/
theorem grundlage_ueberall : alle daten grundlageStimmt = ja := by decide +kernel

/-- **Satz (Art der Kundmachung, Beobachtung):** Das Inkrafttreten ist bei allen 228 Verordnungen der Folgetag der Ausgabe des BGBl. -/
theorem inkraft_folgetag_der_ausgabe : alle daten inkraftFolgetagAusgabe = ja := by decide +kernel

/-- **Satz (Rückwirkung, Beobachtung):** 16 Verordnungen treten spätestens am Monatsersten in Kraft (`ja`), 212 später (`offen`: Rückwirkung
auf den schon begonnenen Monat; `§ 21b Abs 2` regelt sie nicht). -/
theorem rueckwirkung_beobachtet :
    zaehle daten rueckwirkung ja = 16 ∧ zaehle daten rueckwirkung offen = 212 := by decide +kernel

/-- Rückwirkung ist nie ‚verletzt‘: Das Ergebnis ist nie `nein`, weil die Rechtsgrundlage sie weder erlaubt noch verbietet. -/
theorem rueckwirkung_nie_nein : zaehle daten rueckwirkung nein = 0 := by decide +kernel

/-- **Satz (Lage der Ausgabe):** 16 Verordnungen werden vor dem Geltungsmonat ausgegeben, 209 im Monat selbst, 3 nach seinem Ende
(BGBl. II Nr. 332/2022, 216/2024 und 230/2026). -/
theorem lage_der_ausgabe :
    (daten.filter (fun v => lage v == some .vorher)).length = 16 ∧ (daten.filter (fun v => lage v == some .imMonat)).length = 209 ∧
    (daten.filter (fun v => lage v == some .nachher)).length = 3 ∧ (daten.filter (fun v => (lage v).isNone)).length = 0 ∧
    (daten.filter (fun v => lage v == some .nachher)).map (·.bgbl) =
      [⟨BglTeil.ii, 332, 2022⟩, ⟨BglTeil.ii, 216, 2024⟩, ⟨BglTeil.ii, 230, 2026⟩] := by decide +kernel

/-- Die Fundstellen im BGBl sind entlang der Liste (nach Monat geordnet) streng aufsteigend. -/
def fundstellenAufsteigend : List Verordnung → Bool
  | a :: b :: rest => (a.bgbl.jahr < b.bgbl.jahr || (a.bgbl.jahr == b.bgbl.jahr && a.bgbl.nr < b.bgbl.nr)) &&
      fundstellenAufsteigend (b :: rest)
  | _ => true

/-- Das Inkrafttreten ist entlang der Liste streng aufsteigend. -/
def inkraftAufsteigend : List Verordnung → Bool
  | a :: b :: rest => Datum.lt a.inkraft b.inkraft && inkraftAufsteigend (b :: rest)
  | _ => true

/-- **Satz (Reihenfolge):** Nach Monat geordnet steigen BGBl-Nummer und Inkrafttreten streng an; keine Fundstelle kommt zweimal vor. -/
theorem fundstellen_aufsteigend : fundstellenAufsteigend daten = true := by decide +kernel

theorem inkraft_aufsteigend : inkraftAufsteigend daten = true := by decide +kernel

/-! ## Die Tabellen -/

/-- Alle Zeilen aller ersten Tabellen der Liste `daten`, einmal gebildet (für die Sätze unten). -/
def zeilenAlle : List Zeile := alleZeilen daten

/-- Alle Hundertsätze der Liste `daten`, einmal gebildet. -/
def prozentAlle : List Nat := alleHundertsaetze daten

/-- **Satz (Hundertsätze, Kennzahlen):** Alle 14 528 Hundertsätze liegen zwischen 1 und 325, beide Grenzen werden erreicht (§ 21b GehG
setzt keinen Rahmen; das sind Beobachtungen). Mit 2 als Untergrenze oder 324 als Obergrenze wäre der Satz falsch. -/
theorem hundertsaetze_grenzen :
    (prozentAlle).length = 14528 ∧ (prozentAlle).all (fun n => 1 ≤ n && n ≤ 325) = true ∧
    (prozentAlle).any (· == 1) = true ∧ (prozentAlle).any (· == 325) = true ∧
    (prozentAlle).all (fun n => 2 ≤ n) = false ∧ (prozentAlle).all (fun n => n ≤ 324) = false := by
  decide +kernel

/-- **Satz (Werte über 100):** Ein Hundertsatz über 100 steht nur bei Beirut (zwölf Verordnungen); der größte (325) ist der von BGBl. II
Nr. 56/2022. Eine Obergrenze von 100 würde die Daten nicht beschreiben. -/
theorem ueber_hundert_nur_beirut :
    (zeilenAlle).all (fun z => match z.satz with | .prozent n => n ≤ 100 || z.ort == ort "Beirut" | _ => true) = true ∧
    ((zeilenAlle).filter (fun z => match z.satz with | .prozent n => 100 < n | _ => false)).length = 12 ∧
    (daten.filter (fun v => (v.zeilen.getD []).any (· == ⟨ort "Beirut", .prozent 325⟩))).map (·.bgbl) = [⟨BglTeil.ii, 56, 2022⟩] := by
  decide +kernel

/-- **Satz (Tabellen, Kennzahlen):** 218 Verordnungen haben eine lesbare Tabelle, 10 nicht (im RIS-Text fehlt sie); die Tabellen haben 121 bis 140
Dienstorte und zusammen 29 076 Zeilen (14 528 Hundertsätze, 14 547 Striche, 1 Zeile ohne Wert). -/
theorem tabelle_kennzahlen :
    (daten.filter (fun v => v.zeilen.isSome)).length = 218 ∧ (daten.filter (fun v => v.zeilen.isNone)).length = 10 ∧
    daten.all (fun v => match v.zeilen with | some z => 121 ≤ z.length && z.length ≤ 140 | none => true) = true ∧
    (zeilenAlle).length = 29076 ∧
    ((zeilenAlle).filter (fun z => z.satz == .strich)).length = 14547 ∧
    ((zeilenAlle).filter (fun z => z.satz == .ohneWert)).length = 1 := by decide +kernel

/-- **Satz (Dienstorte eindeutig):** In keiner der 218 lesbaren Tabellen steht ein Dienstort doppelt; für die 10 übrigen ist es `offen`. -/
theorem orte_eindeutig_beobachtet :
    zaehle daten orteEindeutig ja = 218 ∧ zaehle daten orteEindeutig nein = 0 ∧ zaehle daten orteEindeutig offen = 10 := by decide +kernel

/-- **Satz (Wert je Dienstort):** 217 lesbare Tabellen führen bei jedem Dienstort einen Wert; bei genau einer, BGBl. II Nr. 45/2008, endet der
RIS-Text bei „Zürich“ ohne Wert (`nein`); 10 sind `offen`. -/
theorem wert_je_ort_beobachtet :
    zaehle daten wertJeOrt ja = 217 ∧ zaehle daten wertJeOrt nein = 1 ∧ zaehle daten wertJeOrt offen = 10 ∧
    (daten.filter (fun v => wertJeOrt v == nein)).map (·.bgbl) = [⟨BglTeil.ii, 45, 2008⟩] ∧
    (daten.filter (fun v => wertJeOrt v == nein)).map (fun v => (v.zeilen.getD []).filter (·.satz == .ohneWert)) =
      [[⟨ort "Zürich", .ohneWert⟩]] := by decide +kernel

/-! ## Nachträge -/

/-- **Satz (Nachträge):** Es gibt genau zwei Nachträge (BGBl. II Nr. 432/2020 und Nr. 61/2021, je ein zweiter Paragraph); beide gelten für einen
früheren Monat als den der Verordnung (Juli statt Oktober 2020, Jänner statt Februar 2021) und ändern für jeden genannten Dienstort den Wert, den die Verordnung dieses Monats führt (Juli 2020: Striche gegen
5 und 4; Jänner 2021: 1 gegen 6). Für diese Dienstorte und Monate stehen also zwei Festsetzungen nebeneinander. -/
theorem nachtraege_aendern_werte :
    (daten.flatMap (·.nachtraege)).length = 2 ∧
    daten.all (fun v => v.nachtraege.all (nachtragFrueher v)) = true ∧
    daten.all (fun v => v.nachtraege.all (fun n => nachtragAendert daten n == ja)) = true ∧
    (daten.filter (fun v => !v.nachtraege.isEmpty)).map (·.bgbl) = [⟨BglTeil.ii, 432, 2020⟩, ⟨BglTeil.ii, 61, 2021⟩] := by decide +kernel

/-! ## Nicht-Leerheit: Die Prüfungen erreichen jeden Ausgang -/

/-- Eine erfundene Verordnung für Jänner 2030: ausgegeben am 20. 12. 2029, in Kraft am 21. 12. 2029, mit zwei Dienstorten. -/
def muster : Verordnung :=
  { monat := some ⟨2030, 1⟩, titelMonat := some ⟨2030, 1⟩, bgbl := ⟨BglTeil.ii, 1, 2029⟩, ausgabe := some ⟨2029, 12, 20⟩,
    inkraft := ⟨2029, 12, 21⟩, grundlage := some ⟨"21b", [2, 3]⟩,
    zeilen := some [⟨ort "Abuja", .prozent 3⟩, ⟨ort "Damaskus", .strich⟩], nachtraege := [], gesetzesnummer := "0", nor := "0", norKopf := "0" }

theorem pruefungen_erreichen_jeden_ausgang :
    -- Rückwirkung: ja (vor dem Monatsersten) oder offen, nie nein
    rueckwirkung muster = ja ∧ rueckwirkung { muster with inkraft := ⟨2030, 1, 2⟩ } = offen ∧
    rueckwirkung { muster with monat := none } = offen ∧
    -- Folgetag der Ausgabe
    inkraftFolgetagAusgabe muster = ja ∧ inkraftFolgetagAusgabe { muster with inkraft := ⟨2029, 12, 22⟩ } = nein ∧
    inkraftFolgetagAusgabe { muster with ausgabe := none } = offen ∧
    -- Lage der Ausgabe, auch an den Grenzen (31. 12. 2029, 1. und 31. 1. 2030, 1. 2. 2030)
    lage muster = some .vorher ∧ lage { muster with ausgabe := some ⟨2029, 12, 31⟩ } = some .vorher ∧
    lage { muster with ausgabe := some ⟨2030, 1, 1⟩ } = some .imMonat ∧ lage { muster with ausgabe := some ⟨2030, 1, 31⟩ } = some .imMonat ∧
    lage { muster with ausgabe := some ⟨2030, 2, 1⟩ } = some .nachher ∧ lage { muster with ausgabe := none } = none ∧
    -- Titel
    titelStimmt muster = ja ∧ titelStimmt { muster with titelMonat := some ⟨2030, 2⟩ } = nein ∧
    titelStimmt { muster with titelMonat := none } = offen ∧
    -- Grundlage
    grundlageStimmt muster = ja ∧ grundlageStimmt { muster with grundlage := some ⟨"21b", [2]⟩ } = nein ∧
    grundlageStimmt { muster with grundlage := none } = offen ∧
    -- Tabelle
    orteEindeutig muster = ja ∧ orteEindeutig { muster with zeilen := some [⟨ort "Abuja", .prozent 3⟩, ⟨ort "Abuja", .strich⟩] } = nein ∧
    orteEindeutig { muster with zeilen := none } = offen ∧
    wertJeOrt muster = ja ∧ wertJeOrt { muster with zeilen := some [⟨ort "Abuja", .ohneWert⟩] } = nein ∧
    wertJeOrt { muster with zeilen := none } = offen := by decide +kernel

/-- Die Nachtrags-Prüfung erreicht jeden Ausgang: Ändert er den Wert (`ja`), wiederholt er ihn (`nein`), oder fehlt Monat, Verordnung,
Tabelle oder Dienstort (`offen`). -/
theorem nachtrag_erreicht_jeden_ausgang :
    nachtragAendert [muster] ⟨some ⟨2030, 1⟩, some [⟨ort "Abuja", .prozent 4⟩], "n"⟩ = ja ∧
    nachtragAendert [muster] ⟨some ⟨2030, 1⟩, some [⟨ort "Abuja", .prozent 3⟩], "n"⟩ = nein ∧
    nachtragAendert [muster] ⟨some ⟨2030, 1⟩, some [⟨ort "Abuja", .prozent 4⟩, ⟨ort "Damaskus", .strich⟩], "n"⟩ = nein ∧
    nachtragAendert [muster] ⟨some ⟨2030, 1⟩, some [⟨ort "Kairo", .prozent 4⟩], "n"⟩ = offen ∧
    nachtragAendert [muster] ⟨some ⟨2030, 2⟩, some [⟨ort "Abuja", .prozent 4⟩], "n"⟩ = offen ∧
    nachtragAendert [{ muster with zeilen := none }] ⟨some ⟨2030, 1⟩, some [⟨ort "Abuja", .prozent 4⟩], "n"⟩ = offen ∧
    nachtragAendert [muster] ⟨none, some [⟨ort "Abuja", .prozent 4⟩], "n"⟩ = offen ∧
    nachtragFrueher muster ⟨some ⟨2029, 12⟩, none, "n"⟩ = true ∧
    nachtragFrueher muster ⟨some ⟨2030, 1⟩, none, "n"⟩ = false ∧ nachtragFrueher muster ⟨some ⟨2030, 2⟩, none, "n"⟩ = false := by decide +kernel

/-- Der Satz über Lücken und Doppelte schlägt an: Eine Verordnung mehr (doppelter Monat), eine fehlende und eine eingetragene Lücke, für die
es doch eine Verordnung gibt, machen `lueckenlos` falsch; ein als doppelt eingetragener Monat mit zwei Verordnungen besteht. -/
theorem lueckenlos_schlaegt_an :
    lueckenlos (muster :: daten) luecken doppelt ⟨2007, 8⟩ ⟨2030, 1⟩ = false ∧
    lueckenlos (daten.drop 1) luecken doppelt ⟨2007, 8⟩ ⟨2026, 11⟩ = false ∧
    lueckenlos daten (⟨⟨2010, 3⟩, "x"⟩ :: luecken) doppelt ⟨2007, 8⟩ ⟨2026, 11⟩ = false ∧
    lueckenlos (daten ++ [{ muster with monat := some ⟨2010, 3⟩ }]) luecken [⟨2010, 3⟩] ⟨2007, 8⟩ ⟨2026, 11⟩ = true := by decide +kernel

end AustrianLawLean.Gruppen.Kaufkraftzulagen
