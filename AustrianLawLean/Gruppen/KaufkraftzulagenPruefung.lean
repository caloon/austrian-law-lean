import AustrianLawLean.Gruppen.KaufkraftzulagenDaten

/-!
# Gruppe ‚Hundertsätze der Kaufkraftausgleichszulagen‘: Sätze über die ganze Liste

Zweite Ausbaustufe von ‚Kleine Vorschriften formal erfassen‘ (16. 12. 2026). Die Instanzen (`Kaufkraftzulagen.daten`, erzeugt von
`tools/gruppen_formal.py` aus dem RIS, Fassung vom 16. 12. 2026, 231 Verordnungen für August 2007 bis November 2026) und die
Prüffunktionen (`AustrianLawLean/Gruppen/Kaufkraftzulagen.lean`) sind getrennt von diesen Sätzen. Die Rechtsgrundlage (§ 21b Abs 1
bis 3 GehG, §§ 4 und 11 BGBlG 2004) steht im Kopf von `AustrianLawLean/Gruppen/Kaufkraftzulagen.lean`.

**Mitglieder der Gruppe:** nach `site/umfang.json` vom 9. 12. 2026 (Regel in `site/gesetzesgruppen.json`: Typ V im Bundesrecht, Kurztitel
beginnt mit ‚Festsetzung von Hundertsätzen für die Bemessung von‘ und dann ‚Kaufkraftausgleichszulagen‘, auch bei doppeltem Leerzeichen,
oder ‚für im Ausland verwendete‘, denn der Kurztitel von BGBl. II Nr. 343/2022 lässt das Wort aus). Dezember 2026 (BGBl. II
Nr. 365/2026, ausgegeben 9. 12. 2026) fehlt, weil `site/umfang.json` diesen Stand hat; es ist nicht erneuert worden.

**‚Kein Monat doppelt‘ gilt für die am Stichtag geltenden Verordnungen der Gruppe.** Im authentischen BGBl gab es für Juli 2024 zwei:
BGBl. II Nr. 195/2024 (ausgegeben 9. 7. 2024) wurde durch BGBl. II Nr. 206/2024 (ausgegeben 23. 7. 2024) aufgehoben, danach setzte BGBl. II
Nr. 216/2024 (ausgegeben 1. 8. 2024) den Juli 2024 fest. Im RIS-Bestand steht nur Nr. 216/2024.

## Befunde

* **Jeder Monat genau einmal, eine Lücke (`lueckenlos_2007_8_bis_2026_11`, `luecken_genau_diese`, `hoechstens_eine_je_monat`):** Von August
  2007 bis November 2026 (232 Monate) gibt es für jeden Monat genau eine Verordnung, außer für Jänner 2017. Diese Lücke ist nicht
  wegdefiniert, sondern als `luecken` eingetragen: BGBl. II Nr. 33/2017 (ausgegeben 24. 1. 2017) ist authentisch kundgemacht, im RIS aber
  nicht konsolidiert. Doppelte Monate gibt es nicht (`doppelt` ist leer). Der Satz prüft in beide Richtungen: Ein fehlender Monat ohne
  Eintrag, eine eingetragene Lücke mit Verordnung oder ein doppelter Monat machen ihn falsch (`lueckenlos_schlaegt_an`).
* **Kurztitel gegen Wortlaut (`titel_weicht_nur_einmal_ab`):** BGBl. II Nr. 124/2014: Der Kurztitel im RIS nennt Mai 2014, Wortlaut und
  authentisches BGBl (ausgegeben 4. 6. 2014) nennen Juni 2014; der BGBl-Titel trägt keinen Monat. Das ist ein Redaktionsfehler des
  RIS-Kurztitels, kein Fehler der Verordnung. Bei den übrigen 230 stimmen Kurztitel und Wortlaut überein. Das Modell nimmt den Monat des
  Wortlauts (nach § 21b Abs 2 Satz 2 GehG gilt der Hundertsatz ‚für den in der Verordnung festgesetzten Monat‘). Kandidat für
  `site/fehler/` als Fehler im RIS (nicht angelegt).
* **Rückwirkung (`ohne_rueckwirkung_beobachtet`, `lage_der_ausgabe`):** 16 Verordnungen treten spätestens am Monatsersten in Kraft (die
  Ausgabe liegt im Vormonat), 215 erst nach dem Monatsersten und gelten damit für einen schon begonnenen Monat teilweise rückwirkend. Bei 3
  (BGBl. II Nr. 332/2022 für August 2022, Nr. 216/2024 für Juli 2024, Nr. 230/2026 für Juli 2026) liegt die Ausgabe sogar nach dem Ende des
  Monats. § 21b Abs 2 Satz 2 GehG ordnet den Hundertsatz dem Monat zu; ob das für Tage vor der Kundmachung gilt, ist nicht geklärt: Das
  Ergebnis ist deshalb `offen`, nie `nein` (`ohne_rueckwirkung_nie_nein`).
* **Inkrafttreten am Folgetag der Ausgabe (`inkraft_folgetag_der_ausgabe`):** Bei allen 231 liegt das Inkrafttreten am Tag nach der Ausgabe
  des BGBl (BGBl authentisch, Teil II). Das ist der Regelfall des § 11 Abs 1 BGBlG 2004 (Wortlaut im Kopf von `AustrianLawLean/Gruppen/Kaufkraftzulagen.lean`):
  Verlautbarungen treten, soweit nicht ausdrücklich anderes bestimmt ist, ‚mit Ablauf des Tages der Freigabe zur Abfrage in Kraft‘.
  Annahme: Das Ausgabedatum ist der Tag der Freigabe zur Abfrage (Satz 2 der Norm: Jede Nummer enthält diesen Tag). Gelesen wurde keine abweichende Inkrafttretensbestimmung in den Verordnungen.
* **Kein ziffernmäßiger Rahmen für den Hundertsatz (`hundertsaetze_grenzen`, `ueber_hundert_nur_beirut`):** § 21b GehG setzt keinen
  ziffernmäßigen Rahmen. Maßstab ist Abs 2 (Dienstorte, „an denen die Kaufkraft des Euro geringer ist als in Wien“) und Abs 3 (Satz 1: „die
  Ergebnisse von wirtschaftswissenschaftlichen Kaufkrafterhebungs- und Kaufkraftberechnungsverfahren“ sind heranzuziehen; Satz 2: bei
  außerordentlichen Ereignissen im Aufenthaltsland sind „Hundertsätze näherungsweise festzusetzen“). Die Zahlen sind deshalb Kennzahlen,
  keine Pflicht. Beobachtet: kleinster Wert 1, größter 325 (Beirut, BGBl. II Nr. 56/2022). Werte über 100 stehen nur bei Beirut (vierzehn
  Verordnungen von 2021 bis 2023); eine Obergrenze von 100 hätte hier also nicht gestimmt.
* **Tabelle (`tabelle_kennzahlen`, `orte_eindeutig_beobachtet`, `wert_je_ort_im_ris_text`):** 219 von 231 Verordnungen haben eine lesbare
  Tabelle, mit 121 bis 140 Dienstorten, 29 226 Zeilen: 14 619 Hundertsätze, 14 606 Striche und 1 Zeile ohne Wert. Bei den übrigen 12 ist
  `zeilen` `none`, nie geraten: Bei zehn endet der RIS-Text bei ‚festgesetzt:‘ (bei BGBl. II Nr. 37/2010 steht dort ein Bild), bei zweien
  verschmilzt der Lesevorgang einen Dienstort ohne Wert mit dem nächsten Namen (erkannt am Vergleich aller Tabellen): Mai 2008 (BGBl. II Nr. 135/2008: die Unterschrift „Plassnik“ steht
  vor der Tabelle, „Abidjan“ fehlt als eigener Name) und Juni 2009 (BGBl. II Nr. 170/2009: „London  Rio de Janeiro 5“, im authentischen
  BGBl London 4 und Rio de Janeiro 5). Kein Dienstort steht in einer Tabelle doppelt.
* **RIS-Text gegen authentisches BGBl (`wert_je_ort_im_ris_text`):** Bei BGBl. II Nr. 45/2008 (Februar 2008) fehlt im RIS-Text der Wert bei
  „Zürich“; im authentischen BGBl steht 18. Dazu stehen in den RIS-Texten von Nr. 45/2008 und Nr. 85/2008 die Tippfehler „Ammam“ (authentisch
  „Amman“) und „Rio de Janeira“ (authentisch „Rio de Janeiro“); orteNamen führt sie als eigene Dienstorte. Das ist ein Fehler des RIS-Textes,
  keiner der Verordnung. Kandidat für `site/fehler/` als Fehler im RIS (nicht angelegt).
* **Nachträge für frühere Monate (`nachtraege_aendern_werte`):** Zwei Verordnungen tragen in einem zweiten Paragraphen Werte für einen früheren
  Monat nach (drei Monate bzw. ein Monat früher): BGBl. II Nr. 432/2020 § 2 (Juli 2020: Jeddah 5, Riyadh 4; die Verordnung für Juli 2020, Nr. 309/2020, führt dort Striche) und
  BGBl. II Nr. 61/2021 § 2 (Jänner 2021: Prag 6; Nr. 14/2021 führt 1). Für diese Dienstorte und Monate gibt es damit zwei verschiedene
  Festsetzungen. Welche gilt, regelt § 21b GehG nicht; das Modell entscheidet nicht. Eine mögliche Lesart (nicht belegt, nur ein Hinweis): die
  jüngere Verordnung gleichen Rangs geht vor.
* **Reihenfolge (`fundstellen_aufsteigend`, `inkraft_aufsteigend`):** Nach Monat geordnet steigen BGBl-Nummer und Inkrafttreten streng an.

## Nicht modelliert

* Warum Jänner 2017 im RIS nicht konsolidiert ist (BGBl. II Nr. 33/2017 ist authentisch kundgemacht, der Grund für die fehlende
  Konsolidierung ist nicht geprüft) und ob es weitere Verordnungen gibt, die `site/umfang.json` vom 9. 12. 2026 nicht zählt (BGBl. II
  Nr. 365/2026 für Dezember 2026 gehört dazu).
* Die zwölf Tabellen ohne gelesene Zeilen (Februar, Jänner, Mai, Juni 2010; April 2020, Mai 2021, März 2022, Jänner 2023, April 2023, Mai
  2025: Text fehlt im RIS; Mai 2008 und Juni 2009: nicht sicher gelesen, siehe oben): `zeilen` ist dort `none`. Dass die zehn ersten im RIS
  als Bild stehen, ist nur bei BGBl. II Nr. 37/2010 (Februar 2010) am HTML geprüft, bei den übrigen neun nicht.
* Ob ein Hundertsatz sachlich richtig ist (§ 21b Abs 3 GehG), die Höhe der Zulage, die Anwendung auf Vertragsbedienstete und die Fassung des
  § 21b GehG zum Inkrafttreten jeder einzelnen Verordnung (belegt sind nur die Fassungen von 2007 und 2026, `NOR40088993`, `NOR40274328`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 231 Verordnungen zu den Kaufkraftausgleichszulagen August 2007 bis November 2026, die Lücke, Rückwirkung und Tabellen als Sätze über die ganze Liste | `lueckenlos_2007_8_bis_2026_11`, `luecken_genau_diese`, `ohne_rueckwirkung_beobachtet`, `ueber_hundert_nur_beirut`, `nachtraege_aendern_werte`

namespace AustrianLawLean.Gruppen.Kaufkraftzulagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Stelle des Dienstorts `name` in `orteNamen` (Länge der Liste, wenn er nicht vorkommt). -/
def ort (name : String) : Nat := (orteNamen.findIdx (· == name))

/-- Die Monate ohne Verordnung im Bestand: nur Jänner 2017. Grund: BGBl. II Nr. 33/2017 (ausgegeben 24. 1. 2017) ist authentisch kundgemacht, im
RIS aber nicht konsolidiert, steht also nicht im Bestand der Gruppe (Bundesrecht konsolidiert, Fassung vom 16. 12. 2026). -/
def luecken : List Luecke :=
  [⟨⟨2017, 1⟩, "BGBl. II Nr. 33/2017 (ausgegeben 24. 1. 2017) authentisch kundgemacht, im RIS nicht konsolidiert"⟩]

/-- Die Monate, für die der Bestand zwei am Stichtag geltende Verordnungen führt: keine (zu Juli 2024 siehe den Kopf). -/
def doppelt : List Monat := []

/-- **Satz (jeder Monat genau einmal, Lücke eingetragen):** Für jeden Monat von August 2007 bis November 2026 gibt es genau eine
Verordnung, außer in der eingetragenen Lücke (Jänner 2017), und dort keine. -/
theorem lueckenlos_2007_8_bis_2026_11 : lueckenlos daten luecken doppelt ⟨2007, 8⟩ ⟨2026, 11⟩ = true := by decide +kernel

/-- **Satz (die Lücke ist genau diese):** Der einzige Monat von August 2007 bis November 2026 ohne Verordnung ist Jänner 2017. -/
theorem luecken_genau_diese :
    (List.range' (Monat.zaehler ⟨2007, 8⟩) 232).filter (fun z => (monatsZaehler daten).count z == 0) =
      [Monat.zaehler ⟨2017, 1⟩] := by decide +kernel

/-- **Satz (keine Doppelten):** Jeder festgesetzte Monat hat genau eine Verordnung. -/
theorem hoechstens_eine_je_monat : (monatsZaehler daten).all (fun z => (monatsZaehler daten).count z == 1) = true := by decide +kernel

/-- Alle 231 Instanzen tragen einen gesicherten Monat zwischen August 2007 und November 2026. -/
theorem alle_im_bereich : alleImBereich daten ⟨2007, 8⟩ ⟨2026, 11⟩ = true := by decide +kernel

/-- Die Liste hat 231 Verordnungen, 232 Monate abzüglich der einen Lücke. -/
theorem zahl_der_verordnungen : daten.length = 231 ∧ (monate daten).length = 231 := by decide +kernel

/-- **Satz (Kurztitel gegen Wortlaut):** Der Monat im Kurztitel stimmt bei 230 Verordnungen mit dem Monat des Wortlauts überein und weicht
bei genau einer ab: BGBl. II Nr. 124/2014. Der Kurztitel im RIS nennt Mai 2014, Wortlaut und authentisches BGBl (ausgegeben 4. 6. 2014) Juni
2014; der BGBl-Titel trägt keinen Monat. Das ist ein Redaktionsfehler des RIS-Kurztitels, kein Fehler der Verordnung und keiner des Modells
(Kandidat für `site/fehler/` als Fehler im RIS). -/
theorem titel_weicht_nur_einmal_ab :
    zaehle daten titelStimmt ja = 230 ∧ zaehle daten titelStimmt nein = 1 ∧ zaehle daten titelStimmt offen = 0 ∧
    (daten.filter (fun v => titelStimmt v == nein)).map (·.bgbl) = [⟨BglTeil.ii, 124, 2014⟩] := by decide +kernel

/-- **Satz (Rechtsgrundlage im Ingress):** Alle 231 Ingresse nennen § 21b Abs 2 und 3 des Gehaltsgesetzes 1956. -/
theorem grundlage_ueberall : alle daten grundlageStimmt = ja := by decide +kernel

/-- **Satz (Inkrafttreten nach § 11 Abs 1 BGBlG 2004):** Das Inkrafttreten ist bei allen 231 Verordnungen der Folgetag der Ausgabe des BGBl. Das
ist der Regelfall der Norm: ‚mit Ablauf des Tages der Freigabe zur Abfrage in Kraft‘, soweit nicht ausdrücklich anderes bestimmt ist. Annahme:
Das Ausgabedatum des BGBl authentisch ist der Tag der Freigabe zur Abfrage. -/
theorem inkraft_folgetag_der_ausgabe : alle daten inkraftFolgetagAusgabe = ja := by decide +kernel

/-- **Satz (Rückwirkung, Beobachtung):** 16 Verordnungen treten spätestens am Monatsersten in Kraft (`ja`: ohne Rückwirkung), 215 später (`offen`:
Der Hundertsatz gilt für einen schon begonnenen Monat; § 21b Abs 2 Satz 2 GehG ordnet ihn dem Monat zu, ob das für Tage vor der Kundmachung
gilt, ist nicht geklärt). -/
theorem ohne_rueckwirkung_beobachtet :
    zaehle daten ohneRueckwirkung ja = 16 ∧ zaehle daten ohneRueckwirkung offen = 215 := by decide +kernel

/-- Rückwirkung ist nie ‚verletzt‘: Das Ergebnis ist nie `nein`, weil nicht geklärt ist, ob § 21b Abs 2 Satz 2 GehG für Tage vor der Kundmachung
gilt. -/
theorem ohne_rueckwirkung_nie_nein : zaehle daten ohneRueckwirkung nein = 0 := by decide +kernel

/-- **Satz (Lage der Ausgabe):** 16 Verordnungen werden vor dem Geltungsmonat ausgegeben, 212 im Monat selbst, 3 nach seinem Ende
(BGBl. II Nr. 332/2022, 216/2024 und 230/2026). -/
theorem lage_der_ausgabe :
    (daten.filter (fun v => lage v == some .vorher)).length = 16 ∧ (daten.filter (fun v => lage v == some .imMonat)).length = 212 ∧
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

/-- **Satz (Hundertsätze, Kennzahlen):** Alle 14 619 Hundertsätze der gelesenen Tabellen liegen zwischen 1 und 325, beide Grenzen werden
erreicht. § 21b GehG setzt keinen ziffernmäßigen Rahmen (Maßstab sind Abs 2 und Abs 3, siehe den Kopf); das sind Beobachtungen. Mit 2 als
Untergrenze oder 324 als Obergrenze wäre der Satz falsch. -/
theorem hundertsaetze_grenzen :
    (prozentAlle).length = 14619 ∧ (prozentAlle).all (fun n => 1 ≤ n && n ≤ 325) = true ∧
    (prozentAlle).any (· == 1) = true ∧ (prozentAlle).any (· == 325) = true ∧
    (prozentAlle).all (fun n => 2 ≤ n) = false ∧ (prozentAlle).all (fun n => n ≤ 324) = false := by
  decide +kernel

/-- **Satz (Werte über 100):** In den gelesenen Tabellen steht ein Hundertsatz über 100 nur bei Beirut (vierzehn Verordnungen); der größte (325) ist
der von BGBl. II Nr. 56/2022. Eine Obergrenze von 100 würde die Daten nicht beschreiben. -/
theorem ueber_hundert_nur_beirut :
    (zeilenAlle).all (fun z => match z.satz with | .prozent n => n ≤ 100 || z.ort == ort "Beirut" | _ => true) = true ∧
    ((zeilenAlle).filter (fun z => match z.satz with | .prozent n => 100 < n | _ => false)).length = 14 ∧
    (daten.filter (fun v => (v.zeilen.getD []).any (· == ⟨ort "Beirut", .prozent 325⟩))).map (·.bgbl) = [⟨BglTeil.ii, 56, 2022⟩] := by
  decide +kernel

/-- **Satz (Tabellen, Kennzahlen):** 219 Verordnungen haben eine gelesene Tabelle, 12 nicht (`zeilen` ist `none`: bei zehn fehlt sie im RIS-Text, bei
Mai 2008 und Juni 2009 verschmilzt ein Name ohne Wert mit dem nächsten und die Tabelle gilt als nicht sicher gelesen); die Tabellen haben 121 bis
140 Dienstorte und zusammen 29 226 Zeilen (14 619 Hundertsätze, 14 606 Striche, 1 Zeile ohne Wert). Die zwölf ohne Tabelle sind genau BGBl. II
Nr. 135/2008 (Mai 2008), 170/2009 (Juni 2009), 7/2010, 37/2010, 131/2010, 155/2010, 137/2020, 209/2021, 107/2022, 10/2023, 91/2023 und 86/2025. -/
theorem tabelle_kennzahlen :
    (daten.filter (fun v => v.zeilen.isSome)).length = 219 ∧ (daten.filter (fun v => v.zeilen.isNone)).length = 12 ∧
    (daten.filter (fun v => v.zeilen.isNone)).map (·.bgbl) =
      [⟨BglTeil.ii, 135, 2008⟩, ⟨BglTeil.ii, 170, 2009⟩, ⟨BglTeil.ii, 7, 2010⟩, ⟨BglTeil.ii, 37, 2010⟩, ⟨BglTeil.ii, 131, 2010⟩,
       ⟨BglTeil.ii, 155, 2010⟩, ⟨BglTeil.ii, 137, 2020⟩, ⟨BglTeil.ii, 209, 2021⟩, ⟨BglTeil.ii, 107, 2022⟩, ⟨BglTeil.ii, 10, 2023⟩,
       ⟨BglTeil.ii, 91, 2023⟩, ⟨BglTeil.ii, 86, 2025⟩] ∧
    daten.all (fun v => match v.zeilen with | some z => 121 ≤ z.length && z.length ≤ 140 | none => true) = true ∧
    (zeilenAlle).length = 29226 ∧
    ((zeilenAlle).filter (fun z => z.satz == .strich)).length = 14606 ∧
    ((zeilenAlle).filter (fun z => z.satz == .ohneWert)).length = 1 := by decide +kernel

/-- **Satz (Dienstorte eindeutig):** In keiner der 219 gelesenen Tabellen steht ein Dienstort doppelt; für die 12 übrigen ist es `offen`. -/
theorem orte_eindeutig_beobachtet :
    zaehle daten orteEindeutig ja = 219 ∧ zaehle daten orteEindeutig nein = 0 ∧ zaehle daten orteEindeutig offen = 12 := by decide +kernel

/-- **Satz (Wert je Dienstort im RIS-Text, ein Defekt des RIS-Textes):** 218 gelesene Tabellen führen im RIS-Text bei jedem Dienstort einen Wert; bei
genau einer, BGBl. II Nr. 45/2008, fehlt er bei „Zürich“ (`nein`; im authentischen BGBl steht dort 18); 12 sind `offen`. Dazu die Tippfehler
„Ammam“ und „Rio de Janeira“ in den RIS-Texten von Nr. 45/2008 und Nr. 85/2008 (authentisch „Amman“, „Rio de Janeiro“). Das ist ein Fehler des
RIS-Textes, keiner der Verordnung. -/
theorem wert_je_ort_im_ris_text :
    zaehle daten wertJeOrtImRisText ja = 218 ∧ zaehle daten wertJeOrtImRisText nein = 1 ∧ zaehle daten wertJeOrtImRisText offen = 12 ∧
    (daten.filter (fun v => wertJeOrtImRisText v == nein)).map (·.bgbl) = [⟨BglTeil.ii, 45, 2008⟩] ∧
    (daten.filter (fun v => wertJeOrtImRisText v == nein)).map (fun v => (v.zeilen.getD []).filter (·.satz == .ohneWert)) =
      [[⟨ort "Zürich", .ohneWert⟩]] ∧
    (daten.filter (fun v => (v.zeilen.getD []).any (·.ort == ort "Ammam"))).map (·.bgbl) = [⟨BglTeil.ii, 45, 2008⟩, ⟨BglTeil.ii, 85, 2008⟩] ∧
    (daten.filter (fun v => (v.zeilen.getD []).any (·.ort == ort "Rio de Janeira"))).map (·.bgbl) =
      [⟨BglTeil.ii, 45, 2008⟩, ⟨BglTeil.ii, 85, 2008⟩] := by decide +kernel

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
    -- Rückwirkung: ja (ohne Rückwirkung, am oder vor dem Monatsersten) oder offen, nie nein
    ohneRueckwirkung muster = ja ∧ ohneRueckwirkung { muster with inkraft := ⟨2030, 1, 2⟩ } = offen ∧
    ohneRueckwirkung { muster with inkraft := ⟨2030, 1, 1⟩ } = ja ∧
    ohneRueckwirkung { muster with monat := none } = offen ∧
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
    wertJeOrtImRisText muster = ja ∧ wertJeOrtImRisText { muster with zeilen := some [⟨ort "Abuja", .ohneWert⟩] } = nein ∧
    wertJeOrtImRisText { muster with zeilen := none } = offen := by decide +kernel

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

/-- Der Satz über Lücken und Doppelte schlägt an: Eine Verordnung mehr für einen schon besetzten Monat (hier März 2010: Doppel), eine fehlende
und eine eingetragene Lücke, für die es doch eine Verordnung gibt, machen `lueckenlos` falsch; ein als doppelt eingetragener Monat mit zwei
Verordnungen besteht. -/
theorem lueckenlos_schlaegt_an :
    lueckenlos ({ muster with monat := some ⟨2010, 3⟩ } :: daten) luecken doppelt ⟨2007, 8⟩ ⟨2026, 11⟩ = false ∧
    lueckenlos (daten.drop 1) luecken doppelt ⟨2007, 8⟩ ⟨2026, 11⟩ = false ∧
    lueckenlos daten (⟨⟨2010, 3⟩, "x"⟩ :: luecken) doppelt ⟨2007, 8⟩ ⟨2026, 11⟩ = false ∧
    lueckenlos (daten ++ [{ muster with monat := some ⟨2010, 3⟩ }]) luecken [⟨2010, 3⟩] ⟨2007, 8⟩ ⟨2026, 11⟩ = true := by decide +kernel

end AustrianLawLean.Gruppen.Kaufkraftzulagen
