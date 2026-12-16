import AustrianLawLean.AVG.Fristen

/-!
# Zustellformulare, Verweisungen, Vollziehung, Inkrafttreten, sprachliche Gleichbehandlung und Notifikationshinweis (§§ 27, 38, 39, 40, 41 und Art. 5 ZustG)

Fassung: RIS, geltende Fassung am 14. Dezember 2026, CC BY 4.0. Zustellgesetz (ZustG, BGBl. Nr. 200/1982, Gesetzesnummer `10005522`): § 27 (`NOR40148262`, seit 1. 3. 2013), § 38 (`NOR40096055`) und § 41 (`NOR40096058`) in der
Fassung BGBl. I Nr. 5/2008 (seit 1. 1. 2008), § 39 (`NOR40211392`, seit 1. 12. 2019), § 40 (`NOR40249214`, in der Fassung BGBl. I Nr. 205/2022, seit 30. 12. 2022) und Artikel 5 des Bundesgesetzes BGBl. I Nr. 5/2008
(`NOR40096059`, Notifikationshinweis); dazu das Kopfdokument § 0 (`NOR40211382`).

Zitate:
* **§ 27 ZustG:** „Soweit dies erforderlich ist, hat die Bundesregierung durch Verordnung nähere Bestimmungen über 1. die Ausstattung der zuzustellenden Dokumente, 2. die bei der Zustellung verwendbaren Formulare und 3. die für
  die elektronische Übermittlung gemäß § 22 Abs. 3 sowie für die Speicherung und Übermittlung der die Beurkundung der Zustellung betreffenden Daten erforderlichen technischen Voraussetzungen zu erlassen.“
* **§ 38 Abs 1 ZustG:** „Verweisungen in den Verfahrensvorschriften auf Bestimmungen, die Angelegenheiten des Zustellwesens regeln, gelten als Verweisungen auf die entsprechenden Bestimmungen dieses Bundesgesetzes.“
* **§ 38 Abs 2 ZustG:** „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
* **§ 39 ZustG:** „Mit der Vollziehung dieses Bundesgesetzes ist hinsichtlich der §§ 28a, 28b, 30 bis 32 und § 37b der Bundesminister für Digitalisierung und Wirtschaftsstandort, hinsichtlich der übrigen Bestimmungen die
  Bundesregierung betraut.“
* **§ 40 Abs 1 Satz 1 ZustG:** „§ 15 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 158/1998 tritt mit 1. Jänner 1998 in Kraft.“
* **§ 40 Abs 5 Satz 2 ZustG:** „§ 37 samt Überschrift in der Fassung des Art. 4 Z 48 des Bundesgesetzes BGBl. I Nr. 5/2008 tritt mit 1. Jänner 2009 in Kraft.“
* **§ 40 Abs 10 ZustG:** „Elektronische Zustelldienste, die gemäß § 30 in der Fassung vor der Novelle BGBl. I Nr. 104/2018 zugelassen wurden, gelten als elektronische Zustelldienste gemäß § 30 in der Fassung dieser Novelle und
  haben spätestens nach Ablauf von zwei Jahren ab Inkrafttreten der genannten Bestimmung in der Fassung der genannten Novelle ein Konformitätsbewertungsgutachten gemäß § 30 Abs. 1 vorzulegen.“
* **§ 40 Abs 11 ZustG:** „Die Kosten des Teilnehmerverzeichnisses gemäß § 28a Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2018 und jene des Anzeigemoduls gemäß § 37b in der Fassung des Bundesgesetzes BGBl. I Nr.
  104/2018 sind bis zu einem Einlieferungsvolumen von 25 Millionen pro Jahr nicht zu verrechnen und vom Bundesminister für Digitalisierung und Wirtschaftsstandort zu tragen. Wird diese Menge überschritten, hat der
  Bundesminister für Digitalisierung und Wirtschaftsstandort ab dem Beginn des übernächsten Jahres die Kosten zu verrechnen, wobei pro Einlieferung in Summe höchstens 7 Cent für die Kosten des Teilnehmerverzeichnisses und des
  Anzeigemoduls verrechnet werden dürfen.“
* **§ 40 Abs 12 ZustG:** „§ 28 Abs. 2 bis 4, § 28b Abs. 1 bis 3 und 6, § 29 Abs. 1 und 3 bis 5, § 30 Abs. 1, 3 bis 5, § 31, § 34 samt Überschrift, § 35 Abs. 1 bis 5, § 36 samt Überschrift, § 37 Abs. 1a bis 5, § 37b Abs. 1, 2,
  4, 6 und 8 sowie § 39 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2018 treten mit Beginn des siebenten auf den Tag der Kundmachung der Verfügbarkeit des Teilnehmerverzeichnisses gemäß § 28a Abs. 3 folgenden Monats in
  Kraft. Zugleich treten § 29 Abs. 2 und 6, § 32 samt Überschrift, § 33 samt Überschrift, § 35 Abs. 9 und § 40 Abs. 6 außer Kraft. Die Überschrift zu § 28b und § 28b Abs. 4 und 5 in der Fassung des Bundesgesetzes BGBl. I Nr.
  104/2018 treten mit Beginn des zweiten auf den Tag der Kundmachung der Verfügbarkeit des Teilnehmerverzeichnisses gemäß § 28a Abs. 3 folgenden Monats in Kraft“, dazu die Anmerkung „Die Kundmachung erfolgte am 28.5.2019 mit
  BGBl. II Nr. 140/2019.“
* **§ 41 ZustG:** „Soweit sich die in diesem Bundesgesetz verwendeten Bezeichnungen auf natürliche Personen beziehen, gilt die gewählte Form für beide Geschlechter. Bei der Anwendung dieser Bezeichnungen auf bestimmte
  natürliche Personen ist die jeweils geschlechtsspezifische Form zu verwenden.“
* **Art. 5 (Notifikationshinweis gemäß Artikel 12 der Richtlinie 83/189/EWG, BGBl. I Nr. 5/2008):** „Dieses Bundesgesetz wurde unter Einhaltung der Bestimmungen der Richtlinie 83/189/EWG des Rates über ein Informationsverfahren
  auf dem Gebiet der Normen und technischen Vorschriften in der Fassung der Richtlinien 88/182/EWG und 94/10/EWG der Europäischen Kommission notifiziert (Notifikationsnummer 2007/549/A).“
* **§ 0 ZustG (Kopfdokument), Anmerkung zum Inhaltsverzeichnis:** „(§§ 32 und 33 mit 30.11.2019 aufgehoben durch BGBl. I Nr. 104/2018)“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026 (beim VwGH, mit Text gelesen): `ris.py judikatur "ZustG §40"` (7 Treffer), `"ZustG §27"` und `"ZustG §39"` (je kein Treffer). Zu §§ 38 und 41 wurde nicht abgefragt. Die sieben Rechtssätze zu § 40 betreffen die
früheren Fassungen von § 40 Abs 4 und 5 (Weiterführung bestehender Verfahren der elektronischen Zustellung, etwa durch Telefax, bis 31. 12. 2007) und § 26a (COVID-19, `§ 40 Abs 14`); keiner betrifft die hier modellierten Absätze. Sie
sind nicht modelliert.

## Spannungen

* **Vollziehung eines aufgehobenen Paragraphen (§ 39).** § 39 betraut hinsichtlich „§§ 28a, 28b, 30 bis 32 und § 37b“ den Bundesminister für Digitalisierung und Wirtschaftsstandort. Der § 32 ist aber mit 30. 11. 2019 aufgehoben
  (§ 40 Abs 12 Satz 2: „§ 32 samt Überschrift“ tritt außer Kraft; das Kopfdokument vermerkt: „§§ 32 und 33 mit 30.11.2019 aufgehoben durch BGBl. I Nr. 104/2018“), und § 39 in der geltenden Fassung (seit 1. 12. 2019) nennt ihn
  trotzdem. Das Modell hält fest, dass der Verweis ins Leere geht (`vollziehung_nennt_aufgehobenen_32`), und rechnet nichts daraus: Die Vollziehung der übrigen genannten Bestimmungen bleibt davon unberührt. Ob es sich um ein
  Redaktionsversehen handelt, ist hier nicht festgestellt; die Materialien (BGBl. I Nr. 104/2018) wurden nicht gelesen.
* **Aufzählung in § 40 Abs 4.** Das RIS vermerkt zu Abs 4 selbst: „in der Aufzählung fehlt Abs. 6“; der Abs 6 ist inzwischen aufgehoben („Abs. 6 aufgehoben durch Art. 6 Z 39, BGBl. I Nr. 104/2018“), die Frage ist ohne Folge.
* **„Übernächstes Jahr“ (Abs 11).** Der Text sagt nicht, auf welches Jahr sich „übernächstes“ bezieht; das Modell liest es als das Jahr nach dem Folgejahr der Überschreitung (Überschreitung 2026: Verrechnung ab 1. 1. 2028;
  Anwendung, nicht entschieden). Ob nur die über 25 Millionen hinausgehende Menge oder alle Einlieferungen zu verrechnen sind, sagt der Text ebenfalls nicht (nicht modelliert).

## Befunde

* **Vollziehung (`vollziehung_beispiele`):** Der Bundesminister für Digitalisierung und Wirtschaftsstandort vollzieht §§ 28a, 28b, 30, 31, 32 und 37b, alles andere die Bundesregierung (so § 29, § 33, § 36, § 37).
* **Inkrafttreten nach Kundmachung (`inkrafttreten_beispiele`):** Der Beginn des n-ten auf den Tag der Kundmachung folgenden Monats ist der Erste des Monats, der n Monate nach dem Kundmachungsmonat liegt. Bei Kundmachung am 28. Mai 2019
  (BGBl. II Nr. 140/2019) ergibt sich für das siebente Monat der 1. Dezember 2019 (die Fassung der §§ 28b, 29, 30, 31, 34, 36, 37 im RIS gilt ab 1. 12. 2019) und für das zweite der 1. Juli 2019.
* **Kostenfreiheit (`kostenfrei_grenze`, `verrechnung_ab_beispiel`, `hoechstentgelt_beispiele`):** Bis einschließlich 25 Millionen Einlieferungen im Jahr kostenfrei, bei 25 000 001 nicht mehr; je Einlieferung in Summe höchstens 7 Cent.

**Annahmen:** (1) Der Tag der Kundmachung zählt für „folgenden Monats“ nicht; das erste folgende Monat ist der Monat nach dem Kundmachungsmonat. (2) „Bis zu einem Einlieferungsvolumen von 25 Millionen“ schließt 25 Millionen ein; „wird diese
Menge überschritten“ heißt mehr als 25 Millionen. (3) Die Kosten von Teilnehmerverzeichnis und Anzeigemodul sind Eingaben in Cent je Einlieferung.

## Nicht modelliert

* § 0 und Art. 5: Das Kopfdokument und der Notifikationshinweis haben keine Rechtsfolge, die zu rechnen wäre; der Hinweis belegt nur, dass das Gesetz nach der Richtlinie 83/189/EWG notifiziert wurde.
* § 27: Die Verordnung der Bundesregierung über Ausstattung der Dokumente, Zustellformulare und technische Voraussetzungen ist nicht gelesen und nicht modelliert; der Paragraph enthält nur die Ermächtigung („soweit dies
  erforderlich ist“).
* § 38: Dass Verweisungen in Verfahrensvorschriften auf Bestimmungen des Zustellwesens als solche auf das ZustG gelten (Abs 1) und die dynamische Verweisung auf andere Bundesgesetze (Abs 2), sind keine Rechenregeln; welche
  Verweisungen betroffen sind, ist eine Frage der Verfahrensgesetze (zur Prüfung von Verweisen siehe `Grundlagen.Verweispruefung`, hier nicht angewandt).
* § 39: Welcher Bundesminister im Einzelfall zuständig ist (Ressortbezeichnung ändert sich mit dem Bundesministeriengesetz), und die Vollziehung selbst.
* § 40: Die übrigen Absätze (Abs 1 bis 9, 12 bis 15 im Einzelnen): Welche Fassung zu welchem Zeitpunkt in Kraft trat, ist im RIS als Fassungsgeschichte dokumentiert; modelliert ist nur die Rechenregel ‚Beginn des n-ten
  folgenden Monats‘ und Abs 11. Die Gutachtenfrist der Altzulassungen (Abs 10), die COVID-19-Sonderregeln des § 26a und die Weitergeltung der Zustelldiensteverordnung (Abs 5) sind nicht modelliert. Welche Fassung eines
  Paragraphen an einem Stichtag galt, beantwortet das RIS, nicht dieses Modul.
* § 41: Die sprachliche Gleichbehandlung (Bezeichnungen gelten für beide Geschlechter; bei bestimmten Personen die geschlechtsspezifische Form) hat keine Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 38, 39, 40, 41 und Art. 5 ZustG (Formulare, Verweisungen, Vollziehung, Inkrafttreten, Kosten des Teilnehmerverzeichnisses, Notifikation) | `vollziehung_beispiele`, `vollziehung_nennt_aufgehobenen_32`, `inkrafttreten_beispiele`, `kostenfrei_grenze`, `hoechstens_sieben_cent`

namespace AustrianLawLean.ZustG.Schlussbestimmungen

open AustrianLawLean.AVG.Fristen

/-! ## Vollziehung (§ 39 ZustG) -/

/-- Wer mit der Vollziehung betraut ist (§ 39). -/
inductive Vollzug where
  /-- Der Bundesminister für Digitalisierung und Wirtschaftsstandort. -/
  | bundesminister
  /-- Die Bundesregierung. -/
  | bundesregierung
  deriving DecidableEq, Repr

/-- Die in § 39 ausdrücklich dem Bundesminister zugewiesenen Paragraphen: §§ 28a, 28b, 30 bis 32 und § 37b. -/
def ministerParagraphen : List String := ["28a", "28b", "30", "31", "32", "37b"]

/-- Die Paragraphen, die laut Kopfdokument (§ 0) und § 40 Abs 12 mit 30. 11. 2019 aufgehoben sind. -/
def aufgehobeneParagraphen : List String := ["32", "33"]

/-- § 39 ZustG: Mit der Vollziehung ist hinsichtlich der §§ 28a, 28b, 30 bis 32 und § 37b der Bundesminister für
    Digitalisierung und Wirtschaftsstandort betraut, hinsichtlich der übrigen Bestimmungen die Bundesregierung. Der
    Paragraph wird als Zeichenkette ohne „§“ angegeben (zum Beispiel `"28a"`). -/
def vollziehung (paragraph : String) : Vollzug :=
  if paragraph ∈ ministerParagraphen then .bundesminister else .bundesregierung

/-- Befund (§ 39): Die genannten Paragraphen vollzieht der Bundesminister, alle anderen die Bundesregierung. -/
theorem vollziehung_beispiele :
    vollziehung "28a" = .bundesminister ∧ vollziehung "28b" = .bundesminister ∧ vollziehung "30" = .bundesminister ∧
    vollziehung "31" = .bundesminister ∧ vollziehung "32" = .bundesminister ∧ vollziehung "37b" = .bundesminister ∧
    vollziehung "29" = .bundesregierung ∧ vollziehung "33" = .bundesregierung ∧ vollziehung "36" = .bundesregierung ∧
    vollziehung "37" = .bundesregierung ∧ vollziehung "17" = .bundesregierung ∧ vollziehung "37a" = .bundesregierung := by
  decide

/-- Befund (Spannung): Unter den Paragraphen, die § 39 dem Bundesminister zuweist, ist ein aufgehobener (§ 32). -/
theorem vollziehung_nennt_aufgehobenen_32 :
    ∃ p, p ∈ ministerParagraphen ∧ p ∈ aufgehobeneParagraphen ∧ vollziehung p = .bundesminister :=
  ⟨"32", by decide, by decide, by decide⟩

/-! ## Inkrafttreten nach der Kundmachung der Verfügbarkeit (§ 40 Abs 12) -/

/-- § 40 Abs 12 ZustG: ‚Beginn des n-ten auf den Tag der Kundmachung … folgenden Monats‘: der erste Tag des Monats, der
    `n` Monate nach dem Monat der Kundmachung liegt (der Tag der Kundmachung zählt nicht, Annahme 1). -/
def beginnDesNtenMonats (kundmachung : Datum) (n : Nat) : Datum :=
  plusMonate ⟨kundmachung.jahr, kundmachung.monat, 1⟩ n

/-- Beispiele (Grenzen, mit dem RIS verglichen): Kundmachung der Verfügbarkeit des Teilnehmerverzeichnisses am
    28. Mai 2019: Beginn des siebenten Monats danach am 1. Dezember 2019 (`§ 28b`, `§ 29`, `§ 30`, `§ 31`, `§ 34`, `§ 36`,
    `§ 37` im RIS gelten ab diesem Tag), Beginn des zweiten Monats am 1. Juli 2019. Kundmachung am 31. Mai (letzter Tag
    des Monats) ändert den Monat nicht; am 1. Juni liegt der erste folgende Monat im Juli. -/
theorem inkrafttreten_beispiele :
    beginnDesNtenMonats ⟨2019, 5, 28⟩ 7 = ⟨2019, 12, 1⟩ ∧ beginnDesNtenMonats ⟨2019, 5, 28⟩ 2 = ⟨2019, 7, 1⟩ ∧
    beginnDesNtenMonats ⟨2019, 5, 31⟩ 7 = ⟨2019, 12, 1⟩ ∧ beginnDesNtenMonats ⟨2019, 6, 1⟩ 7 = ⟨2020, 1, 1⟩ := by
  decide

/-! ## Kosten des Teilnehmerverzeichnisses und des Anzeigemoduls (§ 40 Abs 11) -/

/-- § 40 Abs 11 Satz 1 ZustG: Bis zu einem Einlieferungsvolumen von 25 Millionen pro Jahr sind die Kosten nicht zu
    verrechnen (25 Millionen eingeschlossen, Annahme 2). -/
def kostenfrei (einlieferungenImJahr : Nat) : Bool := decide (einlieferungenImJahr ≤ 25000000)

/-- § 40 Abs 11 Satz 2 ZustG: Wird die Menge überschritten, sind die Kosten ab dem Beginn des übernächsten Jahres zu
    verrechnen (Jahr der Überschreitung plus 2; Anwendung, siehe Spannungen). -/
def verrechnungAbJahr (jahrDerUeberschreitung : Nat) : Nat := jahrDerUeberschreitung + 2

/-- § 40 Abs 11 Satz 2 ZustG: Je Einlieferung dürfen in Summe höchstens 7 Cent für die Kosten des Teilnehmerverzeichnisses
    und des Anzeigemoduls verrechnet werden. -/
def hoechstentgeltCent (teilnehmerverzeichnisCent anzeigemodulCent : Nat) : Nat :=
  min (teilnehmerverzeichnisCent + anzeigemodulCent) 7

/-- Befund (Grenzen beidseitig): 25 Millionen Einlieferungen sind kostenfrei, 25 000 001 nicht mehr. -/
theorem kostenfrei_grenze : kostenfrei 25000000 = true ∧ kostenfrei 25000001 = false := by decide

/-- Beispiel: Wird die Menge im Jahr 2026 überschritten, wird 2027 noch nicht, 2028 verrechnet. -/
theorem verrechnung_ab_beispiel :
    verrechnungAbJahr 2026 = 2028 ∧ ¬ (verrechnungAbJahr 2026 ≤ 2027) ∧ verrechnungAbJahr 2026 ≤ 2028 := by decide

/-- Befund (Rechenbeispiele, an der Grenze genau): Bei Sätzen von 3 und 4 Cent werden genau 7 Cent verrechnet, bei 4 und 4
    Cent nur 7 (nicht 8), bei 2 und 3 Cent die Summe 5. -/
theorem hoechstentgelt_beispiele :
    hoechstentgeltCent 3 4 = 7 ∧ hoechstentgeltCent 4 4 = 7 ∧ hoechstentgeltCent 2 3 = 5 := by decide

/-- Befund (§ 40 Abs 11): Je Einlieferung werden nie mehr als 7 Cent verrechnet. -/
theorem hoechstens_sieben_cent (a b : Nat) : hoechstentgeltCent a b ≤ 7 := by
  unfold hoechstentgeltCent
  exact Nat.min_le_right _ _

end AustrianLawLean.ZustG.Schlussbestimmungen
