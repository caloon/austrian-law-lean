import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Inkrafttreten

/-!
# Schlussbestimmungen (§§ 55 bis 59 VwGVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGVG (Gesetzesnummer `20008255`): § 55 (`NOR40147968`), § 56 (`NOR40147969`), § 57 (`NOR40205683`), § 58 (`NOR40205680`), § 59 (`NOR40254647`).

Zitate:
* **§ 55 VwGVG:**
  * § 55: „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
* **§ 56 VwGVG:**
  * § 56 Satz 1: „Soweit sich die in diesem Bundesgesetz verwendeten Bezeichnungen auf natürliche Personen beziehen, gilt die gewählte Form für beide Geschlechter.“
  * § 56 Satz 2: „Bei der Anwendung dieser Bezeichnungen auf bestimmte natürliche Personen ist die jeweils geschlechtsspezifische Form zu verwenden.“
* **§ 57 VwGVG:**
  * § 57 Abs 1: „§ 38a Abs. 1, 2, 3, 5 und 6 und § 52 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 57/2018 dienen der Umsetzung der Richtlinie 2010/64 EU über das Recht auf Dolmetschleistungen und Übersetzungen in Strafverfahren, ABl. Nr. L 280 vom 26.10.2010 S. 1.“
  * § 57 Abs 2: „§ 31 Abs. 3, § 38a Abs. 3 und § 50 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 57/2018 dienen der Umsetzung der Richtlinie 2012/13 EU über das Recht auf Belehrung und Unterrichtung in Strafverfahren, ABl. Nr. L 142 vom 01.06.2012 S. 1.“
* **§ 58 VwGVG:**
  * § 58: „Mit der Vollziehung dieses Bundesgesetzes ist, soweit darin nicht anderes bestimmt ist, die Bundesregierung betraut.“
* **§ 59 VwGVG:**
  * § 59 Abs 1: „Dieses Bundesgesetz tritt mit 1. Jänner 2014 in Kraft.“
  * § 59 Abs 2: „Entgegenstehende Bestimmungen in Bundes- oder Landesgesetzen, die zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes bereits kundgemacht sind, bleiben unberührt.“
  * § 59 Abs 3 Satz 1: „§ 3 samt Überschrift, § 13 Abs. 4 und § 15 Abs. 2 erster Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 122/2013 treten mit 1. Jänner 2014 in Kraft.“
  * § 59 Abs 3 Satz 2: „Entgegenstehende Bestimmungen in Bundes- oder Landesgesetzen, die zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes bereits kundgemacht sind, bleiben unberührt.“
  * § 59 Abs 4: „Das Inhaltsverzeichnis, § 8a samt Überschrift, § 13 Abs. 3, § 24 Abs. 2 Z 2 und 3 und Abs. 4, § 25 Abs. 6a, § 29 Abs. 2a, 2b und 5, § 30 Z 3 und 4, § 31 Abs. 3, § 33 Abs. 4a, § 34 Abs. 1, § 40 samt Überschrift, § 44 Abs. 4, § 45 Abs. 1, § 46 Abs. 1, § 47 Abs. 2 und § 50 in der Fassung des Bundesgesetzes BGBl. I Nr. 24/2017 treten mit 1. Jänner 2017 in Kraft.“
  * § 59 Abs 5 Satz 1: „§ 3 Abs. 2, § 7 Abs. 4, § 9 Abs. 1 bis 3, § 13, § 24 Abs. 2 Z 1, § 27 und § 54 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 138/2017 treten mit 1. Jänner 2019 in Kraft; gleichzeitig treten § 14 Abs. 3 und § 28 Abs. 8 außer Kraft.“
  * § 59 Abs 5 Satz 2: „Die mit Ablauf des 31. Dezember 2018 anhängigen Verfahren über Beschwerden gemäß Art. 130 Abs. 1 Z 4 B-VG (Weisungsbeschwerden) in der bis zum Ablauf des 31. Dezember 2018 geltenden Fassung gelten als eingestellt.“
  * § 59 Abs 5 Satz 3: „§ 7 Abs. 4 Z 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 109/2021 tritt mit 1. Jänner 2019 in Kraft.“
  * § 59 Abs 6: „Das Inhaltsverzeichnis, § 25 Abs. 6a bis 6c, § 31 Abs. 3, § 38a samt Überschrift, § 47 Abs. 1 und 3, § 48, § 50 Abs. 3, § 52 Abs. 3, § 57 (neu) samt Überschrift und die Paragraphenbezeichnungen der §§ 58 und 59 (neu) in der Fassung des Bundesgesetzes BGBl. I Nr. 57/2018 treten mit Ablauf des Monats der Kundmachung in Kraft.“
  * § 59 Abs 7: „§ 8a Abs. 3, § 13 Abs. 4, § 14 Abs. 2, § 15 Abs. 2 und 3, § 16 Abs. 2, § 33 Abs. 3, § 34 Abs. 1, § 35 Abs. 3a und § 59 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 109/2021 treten mit Ablauf des Tages der Kundmachung des Bundesgesetzes BGBl. I Nr. 109/2021 in Kraft.“
  * § 59 Abs 8 Satz 1: „Die Einträge im Inhaltsverzeichnis zu § 25a und § 48a, § 25a samt Überschrift, § 27, § 34 Abs. 1, § 40 Abs. 2, § 46 Abs. 3 Z 1 und § 48a samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 88/2023 treten mit Ablauf des Tages der Kundmachung des genannten Bundesgesetzes in Kraft.“
  * § 59 Abs 8 Satz 2: „Gleichzeitig treten § 9 Abs. 3 und § 25 Abs. 6b außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: Justiz am 15. Dezember 2026 (`ris.py judikatur "VwGVG §55"` bis `"VwGVG §59"`): je 0 Treffer. VwGH und VfGH: nicht abgefragt; diese Paragraphen bleiben ohne gelesenen Rechtssatz.

## Spannungen

* § 59 Abs 2 und Abs 3 Satz 2 sagen, entgegenstehende Bestimmungen, die „zum Zeitpunkt des Inkrafttretens“ bereits kundgemacht sind, blieben unberührt. Ob eine am Tag des Inkrafttretens selbst kundgemachte Bestimmung „bereits“ kundgemacht ist, sagt der Text nicht; das Modell sagt nur für Kundmachungen vor dem Tag des Inkrafttretens `some true`, sonst `none` (`entgegenstehendUnberuehrt`).
* § 59 Abs 5 Satz 3 setzt § 7 Abs 4 Z 4 in der Fassung BGBl. I Nr. 109/2021 mit 1. Jänner 2019 in Kraft, also rückwirkend vor der Kundmachung dieser Fassung; der Text nennt keine Übergangsregel zu den dazwischen liegenden Tagen. Das Modell gibt nur den Termin (`termine`).
* § 59 Abs 6 setzt § 59 Abs 6 selbst nach Abs 7 in der Fassung BGBl. I Nr. 109/2021 erneut mit Ablauf des Tages der Kundmachung in Kraft (Abs 7 nennt „§ 59 Abs. 6“); der Text sagt nicht, ob dies den früheren Termin ändert. Das Modell führt beide Termine getrennt (`abs6`, `abs7`).

## Befunde

* **Feste Termine (`termine_beispiele`, `termine_zeilenweise`, `ausserKraft_grenzen`):** 1. Jänner 2014, 2017 und 2019; die gleichzeitige Außerkraftsetzung nach Abs 5 Satz 1 hat den letzten Geltungstag 31. Dezember 2018.
* **Relative Termine (`abs6_beispiele`, `abs7_beispiele`, `abs8_beispiele`):** Mit Ablauf des Monats der Kundmachung gilt ab dem Ersten des Folgemonats; mit Ablauf des Tages der Kundmachung ab dem Folgetag; die gleichzeitige Außerkraftsetzung nach Abs 8 Satz 2 lässt die Bestimmung am Kundmachungstag noch gelten.
* **Übergang (`eingestellt_beispiele`):** Die zum 31. Dezember 2018 anhängigen Weisungsbeschwerden gelten als eingestellt; für andere Verfahren sagt der Text nichts.
* **Unberührt (`unberuehrt_beispiele`):** Entgegenstehende, vor dem Inkrafttreten kundgemachte Bestimmungen bleiben unberührt.

**Annahmen:**
* Die Kundmachungstage der Novellen (BGBl. I Nr. 57/2018, 109/2021, 88/2023) stehen nicht im Text und sind Parameter; die Beispiele nehmen frei gewählte Tage.
* Die Termine übernehmen die Hilfsfunktionen und die Termin-Struktur von `AVG/Inkrafttreten.lean`.

## Nicht modelliert

* @nicht-modelliert p55/t1: dynamischer Verweis auf andere Bundesgesetze in ihrer jeweils geltenden Fassung; die Fassungen der anderen Gesetze sind nicht Teil dieses Modells, und die Bestimmung hat keine Voraussetzung, Frist oder Ausnahme, die eine Rechenregel ergäbe.
* @nicht-modelliert p56/t1/satz1: Sprachregel (gewählte Form gilt für beide Geschlechter); keine Rechenregel.
* @nicht-modelliert p56/t1/satz2: Sprachregel (geschlechtsspezifische Form bei bestimmten Personen); keine Rechenregel.
* @nicht-modelliert p57/abs1: Hinweis, dass bestimmte Vorschriften der Umsetzung der Richtlinie 2010/64/EU dienen; keine Rechtsfolge und keine Rechenregel (die Vorschriften selbst stehen in `VwGVG/Strafsachen.lean` und `VwGVG/Kosten.lean`).
* @nicht-modelliert p57/abs2: Hinweis, dass bestimmte Vorschriften der Umsetzung der Richtlinie 2012/13/EU dienen; keine Rechtsfolge und keine Rechenregel.
* @nicht-modelliert p58/t1: Zuständigkeitsvorschrift (Vollziehung durch die Bundesregierung, soweit nicht anderes bestimmt ist); eine Organisationsvorschrift ohne Rechenregel.
* Welche Vorschriften die in § 59 genannten Paragraphen im Einzelnen enthalten, steht in den anderen VwGVG-Modulen; hier wird nur der Termin geführt.

## Mutationstest

Lauf mit `tools/mutiere.py` (`-j 4`): 52 Mutanten, 40 gültig, 40 getötet, 0 überlebt, 12 ungültig.
* Sätze ohne brechenden Mutanten: `abs6_beispiele`, `abs7_beispiele` und `abs8_beispiele`; die Definitionen `abs6`, `abs7`, `abs8Inkraft` und `abs8AusserKraft` sind Aliase der Hilfsfunktionen aus `AVG/Inkrafttreten.lean` (`ersterTagNachAblaufDesMonats`, `ersterTagNachAblaufDesTages`) beziehungsweise die Identität des Kundmachungstages; ihre Mutanten übersetzen nicht oder entsprechen dem Original. Die Sätze prüfen die Werte an den Monats- und Jahresgrenzen.
* Definitionen ohne gültigen Mutanten: `abs6`, `abs7`, `abs8Inkraft` und `abs8AusserKraft`, aus demselben Grund; die Mutationen der Hilfsfunktionen selbst prüft das Modul `AVG/Inkrafttreten.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55, 56, 57, 58, 59 VwGVG | `termine_zeilenweise`, `termine_beispiele`, `ausserKraft_grenzen`, `abs6_beispiele`

namespace AustrianLawLean.VwGVG.Schlussbestimmungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Inkrafttreten (Termin ersterTagNachAblaufDesTages ersterTagNachAblaufDesMonats inKraftGetreten ausserKraftGetreten)

/-! ## Feste Termine des § 59 -/

/-- Die festen Termine des § 59 VwGVG (Schlüssel der Stelle, erster Tag der Wirkung, letzter Tag der Geltung). Betroffene Bestimmungen: abs1 das ganze Bundesgesetz;
    abs3/satz1 § 3, § 13 Abs 4 und § 15 Abs 2 erster Satz in der Fassung BGBl. I Nr. 122/2013; abs4 Inhaltsverzeichnis, § 8a und weitere in der Fassung BGBl. I
    Nr. 24/2017; abs5/satz1 § 3 Abs 2, § 7 Abs 4, § 9 Abs 1 bis 3, § 13, § 24 Abs 2 Z 1, § 27 und § 54 Abs 3 in der Fassung BGBl. I Nr. 138/2017, zugleich
    treten § 14 Abs 3 und § 28 Abs 8 außer Kraft (abs5/satz1/gleichzeitig); abs5/satz3 § 7 Abs 4 Z 4 in der Fassung BGBl. I Nr. 109/2021.
    @key p59/abs1
    @key p59/abs3/satz1
    @key p59/abs4
    @key p59/abs5/satz1
    @key p59/abs5/satz3 -/
def termine : List Termin :=
  [ ⟨"abs1", some ⟨2014, 1, 1⟩, none⟩, ⟨"abs3/satz1", some ⟨2014, 1, 1⟩, none⟩, ⟨"abs4", some ⟨2017, 1, 1⟩, none⟩,
    ⟨"abs5/satz1", some ⟨2019, 1, 1⟩, none⟩, ⟨"abs5/satz1/gleichzeitig", none, some ⟨2018, 12, 31⟩⟩,
    ⟨"abs5/satz3", some ⟨2019, 1, 1⟩, none⟩ ]

/-- Der Termin zu einer Stelle, falls die Tabelle ihn führt. -/
def termin (stelle : String) : Option Termin := termine.find? (fun t => t.stelle == stelle)

/-- **Satz (Tabelle Zeile für Zeile, Datum als JJJJMMTT):** Jede Zeile führt genau den im RIS-Text gelesenen Tag. -/
theorem termine_zeilenweise :
    termine.map (fun t => (t.stelle, t.ersterTag.map (fun d => d.jahr * 10000 + d.monat * 100 + d.tag),
        t.letzterTag.map (fun d => d.jahr * 10000 + d.monat * 100 + d.tag))) =
      [ ("abs1", some 20140101, none), ("abs3/satz1", some 20140101, none), ("abs4", some 20170101, none),
        ("abs5/satz1", some 20190101, none), ("abs5/satz1/gleichzeitig", none, some 20181231),
        ("abs5/satz3", some 20190101, none) ] := by
  decide

/-- **Satz (Beispiele, beidseitig):** Abs 1: am 31. 12. 2013 noch nicht, am 1. 1. 2014 in Kraft; Abs 4: am 31. 12. 2016 noch nicht, am 1. 1. 2017 in Kraft; Abs 5 Satz 1 und Satz 3:
    am 31. 12. 2018 noch nicht, am 1. 1. 2019 in Kraft; eine Zeile ohne Inkrafttretensdatum gibt `none`. -/
theorem termine_beispiele :
    (termin "abs1").bind (fun t => inKraftGetreten t ⟨2013, 12, 31⟩) = some false ∧
    (termin "abs1").bind (fun t => inKraftGetreten t ⟨2014, 1, 1⟩) = some true ∧
    (termin "abs3/satz1").bind (fun t => inKraftGetreten t ⟨2013, 12, 31⟩) = some false ∧
    (termin "abs3/satz1").bind (fun t => inKraftGetreten t ⟨2014, 1, 1⟩) = some true ∧
    (termin "abs4").bind (fun t => inKraftGetreten t ⟨2016, 12, 31⟩) = some false ∧
    (termin "abs4").bind (fun t => inKraftGetreten t ⟨2017, 1, 1⟩) = some true ∧
    (termin "abs5/satz1").bind (fun t => inKraftGetreten t ⟨2018, 12, 31⟩) = some false ∧
    (termin "abs5/satz1").bind (fun t => inKraftGetreten t ⟨2019, 1, 1⟩) = some true ∧
    (termin "abs5/satz3").bind (fun t => inKraftGetreten t ⟨2018, 12, 31⟩) = some false ∧
    (termin "abs5/satz3").bind (fun t => inKraftGetreten t ⟨2019, 1, 1⟩) = some true ∧
    (termin "abs5/satz1/gleichzeitig").bind (fun t => inKraftGetreten t ⟨2019, 1, 1⟩) = none := by
  decide

/-- **Satz (Außerkrafttreten mit Ablauf, beidseitig):** Nach Abs 5 Satz 1 gelten die ersetzten Bestimmungen am 31. 12. 2018 noch, am 1. 1. 2019 nicht mehr; eine Zeile ohne
    Außerkrafttreten gibt `none`. -/
theorem ausserKraft_grenzen :
    (termin "abs5/satz1/gleichzeitig").bind (fun t => ausserKraftGetreten t ⟨2018, 12, 31⟩) = some false ∧
    (termin "abs5/satz1/gleichzeitig").bind (fun t => ausserKraftGetreten t ⟨2019, 1, 1⟩) = some true ∧
    (termin "abs1").bind (fun t => ausserKraftGetreten t ⟨2020, 1, 1⟩) = none := by
  decide

/-! ## Relative Termine des § 59 -/

/-- § 59 Abs 6 VwGVG: Die genannten Bestimmungen in der Fassung BGBl. I Nr. 57/2018 treten mit Ablauf des Monats der Kundmachung in Kraft: der erste Tag der Wirkung ist der Erste des
    Folgemonats.
    @key p59/abs6 -/
def abs6 (kundmachung : Datum) : Datum := ersterTagNachAblaufDesMonats kundmachung

/-- **Satz (Beispiele, beidseitig):** Kundmachung am 1. oder am 31. eines Monats: derselbe erste Tag der Wirkung; Kundmachung im Dezember: ab 1. Jänner des Folgejahres. -/
theorem abs6_beispiele :
    abs6 ⟨2018, 6, 1⟩ = ⟨2018, 7, 1⟩ ∧ abs6 ⟨2018, 6, 30⟩ = ⟨2018, 7, 1⟩ ∧ abs6 ⟨2018, 12, 31⟩ = ⟨2019, 1, 1⟩ := by
  decide

/-- § 59 Abs 7 VwGVG: Die genannten Bestimmungen in der Fassung BGBl. I Nr. 109/2021 treten mit Ablauf des Tages der Kundmachung in Kraft: der erste Tag der Wirkung ist der Folgetag.
    @key p59/abs7 -/
def abs7 (kundmachung : Datum) : Datum := ersterTagNachAblaufDesTages kundmachung

/-- **Satz (Beispiele, beidseitig):** Kundmachung am Monatsletzten, am Jahresletzten und am Schalttag. -/
theorem abs7_beispiele :
    abs7 ⟨2021, 3, 31⟩ = ⟨2021, 4, 1⟩ ∧ abs7 ⟨2021, 12, 31⟩ = ⟨2022, 1, 1⟩ ∧ abs7 ⟨2024, 2, 29⟩ = ⟨2024, 3, 1⟩ := by
  decide

/-- § 59 Abs 8 Satz 1 VwGVG: Die genannten Bestimmungen in der Fassung BGBl. I Nr. 88/2023 treten mit Ablauf des Tages der Kundmachung in Kraft: der erste Tag der Wirkung ist der Folgetag.
    @key p59/abs8/satz1 -/
def abs8Inkraft (kundmachung : Datum) : Datum := ersterTagNachAblaufDesTages kundmachung

/-- § 59 Abs 8 Satz 2 VwGVG: Gleichzeitig treten § 9 Abs 3 und § 25 Abs 6b außer Kraft: der letzte Tag der Geltung ist der Kundmachungstag selbst.
    @key p59/abs8/satz2 -/
def abs8AusserKraft (kundmachung : Datum) : Datum := kundmachung

/-- **Satz (Beispiele, beidseitig):** Die Bestimmungen in der neuen Fassung gelten ab dem Folgetag, die außer Kraft tretenden noch am Kundmachungstag, am Folgetag nicht mehr. -/
theorem abs8_beispiele :
    abs8Inkraft ⟨2023, 7, 15⟩ = ⟨2023, 7, 16⟩ ∧ abs8AusserKraft ⟨2023, 7, 15⟩ = ⟨2023, 7, 15⟩ ∧
    Datum.lt (abs8AusserKraft ⟨2023, 7, 15⟩) (abs8Inkraft ⟨2023, 7, 15⟩) = true ∧
    abs8Inkraft ⟨2023, 12, 31⟩ = ⟨2024, 1, 1⟩ := by
  decide

/-! ## Entgegenstehende Bestimmungen und Übergang -/

/-- § 59 Abs 2 und Abs 3 Satz 2 VwGVG: Entgegenstehende Bestimmungen in Bundes- oder Landesgesetzen, die zum Zeitpunkt des Inkrafttretens bereits kundgemacht sind, bleiben unberührt. Das
    ist für Kundmachungen vor dem Tag des Inkrafttretens gegeben; für eine Kundmachung am Tag des Inkrafttretens oder danach sagt der Text nichts (`none`).
    @key p59/abs2
    @key p59/abs3/satz2 -/
def entgegenstehendUnberuehrt (kundmachung inkrafttreten : Datum) : Option Bool :=
  if Datum.lt kundmachung inkrafttreten then some true else none

/-- **Satz (Grenzfälle, beidseitig):** Kundmachung am 31. 12. 2013 (Inkrafttreten 1. 1. 2014): unberührt; am 1. 1. 2014 oder danach: der Text sagt nichts. -/
theorem unberuehrt_beispiele :
    entgegenstehendUnberuehrt ⟨2013, 12, 31⟩ ⟨2014, 1, 1⟩ = some true ∧ entgegenstehendUnberuehrt ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ = none ∧
    entgegenstehendUnberuehrt ⟨2014, 1, 2⟩ ⟨2014, 1, 1⟩ = none := by
  decide

/-- § 59 Abs 5 Satz 2 VwGVG: Die mit Ablauf des 31. Dezember 2018 anhängigen Verfahren über Weisungsbeschwerden (Art 130 Abs 1 Z 4 B-VG) gelten als eingestellt. Für andere
    Verfahren sagt der Text nichts (`none`).
    @key p59/abs5/satz2 -/
def giltAlsEingestellt (anhaengigMitAblauf31122018 weisungsbeschwerde : Bool) : Option Bool :=
  if anhaengigMitAblauf31122018 && weisungsbeschwerde then some true else none

/-- **Satz (Beispiele, beidseitig):** Nur die anhängige Weisungsbeschwerde gilt als eingestellt; für andere sagt der Text nichts. -/
theorem eingestellt_beispiele :
    giltAlsEingestellt true true = some true ∧ giltAlsEingestellt true false = none ∧ giltAlsEingestellt false true = none ∧
    giltAlsEingestellt false false = none := by
  decide

end AustrianLawLean.VwGVG.Schlussbestimmungen
