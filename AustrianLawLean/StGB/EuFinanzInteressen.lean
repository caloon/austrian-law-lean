import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.Vermoegensrahmen
import AustrianLawLean.StGB.Delikte

/-!
# Betrug und Mittelmissbrauch zum Nachteil der finanziellen Interessen der Europäischen Union (§§ 168f, 168g StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 168f (`NOR40234380`), § 168g (`NOR40234377`).

Das Modul prüft den ausgabenseitigen Betrug (§ 168f) und den Missbrauch von Mitteln durch Amtsträger (§ 168g) und gibt den
Prüfausgang `Vermoegensrahmen.Ergebnis` aus: „Tatbestand nicht erfüllt“ ist nie „straflos“, eine fehlende Wertung führt zu
`offen`. Beide Tatbestände haben dieselbe Stufenfolge nach dem Schaden: Grundstrafdrohung, über 5 000 Euro oder bei einer
kriminellen Vereinigung drei Jahre, über 100 000 Euro sechs Monate bis fünf Jahre, über 300 000 Euro ein bis zehn Jahre. Die
Wertgrenzen 5 000 und 300 000 Euro sind die aus `StGB.Delikte` (`Delikte.wertgrenzeKleinCent`, `Delikte.wertgrenzeGrossCent`),
die Grenze 100 000 Euro steht als lokale Konstante `wertgrenzeMittelCent` im Modul. „Übersteigt“ ist streng: genau die Grenze
genügt nicht. Die Stufenfolge (`stufe`) gilt für beide Paragraphen; die Strafdrohung der strengsten erfüllten Stufe zählt.
Beteiligung (§ 12), Versuch (§ 15) und Schuld prüft der Aufrufer getrennt.

Zitate:
* **§ 168f StGB Abs 1:** „Wer in Bezug auf Ausgaben, die nicht in Zusammenhang mit einer Auftragsvergabe (Abs. 5) stehen, Mittel oder Vermögenswerte aus dem Gesamthaushalt der Europäischen Union oder aus den Haushalten, die von der Europäischen Union oder in deren Auftrag verwaltet werden, […] unter Verwendung oder Vorlage falscher, unrichtiger oder unvollständiger Erklärungen oder Unterlagen oder unter Verletzung einer spezifischen Informationspflicht unrechtmäßig erlangt oder zurückbehält, oder […] zu anderen Zwecken als jenen, für die sie ursprünglich gewährt wurden, missbräuchlich verwendet, […] ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 168f StGB Abs 2:** „Ebenso ist zu bestrafen, wer einen Betrug zum Nachteil der finanziellen Interessen der Europäischen Union (Abs. 1) in Bezug auf Ausgaben, die in Zusammenhang mit einer Auftragsvergabe (Abs. 5) stehen, mit dem Vorsatz begeht, sich oder einen Dritten unrechtmäßig zu bereichern.“
* **§ 168f StGB Abs 3:** „Wer durch die Tat (Abs. 1 oder 2) einen 5 000 Euro übersteigenden Schaden herbeiführt oder die Tat im Rahmen einer kriminellen Vereinigung begeht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 168f StGB Abs 4:** „Wer durch die Tat (Abs. 1 oder 2) einen 100 000 Euro übersteigenden Schaden herbeiführt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren, wer durch die Tat einen 300 000 Euro übersteigenden Schaden herbeiführt, mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 168f StGB Abs 5:** „Ausgaben im Zusammenhang mit der Vergabe öffentlicher Aufträge sind alle Ausgaben in Verbindung mit öffentlichen Aufträgen im Sinne des Art. 101 Abs. 1 der Verordnung (EU, Euratom) Nr. 966/2012 über die Haushaltsordnung für den Gesamthaushaltsplan der Union und zur Aufhebung der Verordnung (EG, Euratom) Nr. 1605/2002 des Rates, ABl. […] L 298 vom 26.10.2012, S. 1.“
* **§ 168g StGB Abs 1:** „Wer als Amtsträger unmittelbar oder mittelbar Mittel oder Vermögenswerte verwaltet und diese Mittel entgegen ihrer Zweckbestimmung bindet oder ausbezahlt oder sonstige Vermögenswerte entgegen ihrer Zweckbestimmung zuweist oder verwendet und dadurch die finanziellen Interessen der Union schädigt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“
* **§ 168g StGB Abs 2:** „Wer durch die Tat einen 5 000 Euro übersteigenden Schaden herbeiführt oder die Tat im Rahmen einer kriminellen Vereinigung begeht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 168g StGB Abs 3:** „Wer durch die Tat einen 100 000 Euro übersteigenden Schaden herbeiführt, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren, wer durch die Tat einen 300 000 Euro übersteigenden Schaden herbeiführt, mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text: § 168f (0 Treffer), § 168g (0 Treffer). Nicht abgefragt: VwGH, VfGH und der
EuGH. Das Modell stützt sich allein auf den Wortlaut.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (es gibt keine Rechtsprechung im RIS-Abfrageergebnis).

**Wortlautfragen:**
* § 168f Abs 1 spricht von Mitteln oder Vermögenswerten aus dem Haushalt der Union oder aus von ihr oder in ihrem Auftrag verwalteten Haushalten; ob ein bestimmter Haushalt darunterfällt, ist die Wertung `unionsmittel`.
* § 168f Abs 5 verweist auf Art 101 Abs 1 der Haushaltsordnung (EU, Euratom) Nr 966/2012; der Inhalt der Verordnung ist nicht abgefragt, `auftragsvergabe` ist eine Wertung.
* § 168g Abs 1 nennt „sonstige Vermögenswerte“; ihre Abgrenzung ist nicht modelliert.

## Befunde

* **Stufenfolge (`stufe_grenzen`):** Genau 5 000 Euro Schaden sind keine Stufe, ein Cent mehr drei Jahre; genau 100 000 Euro bleiben bei
  drei Jahren, ein Cent mehr sechs Monate bis fünf Jahre; genau 300 000 Euro bleiben bei fünf Jahren, ein Cent mehr ein bis zehn Jahre.
* **Kriminelle Vereinigung (`stufe_vereinigung`):** hebt auf drei Jahre, ohne die höheren Stufen auszuschließen.
* **Betrug außerhalb und innerhalb der Auftragsvergabe (`betrug168f_abs1_abs2`):** Innerhalb der Auftragsvergabe verlangt Abs 2 zusätzlich den Bereicherungsvorsatz.
* **Mittelmissbrauch (`missbrauch168g_amtstraeger`):** nur durch Amtsträger.

**Annahmen:**
* Schaden in Cent; der Schaden ist Eingabe, auch dass er durch die Tat herbeigeführt wurde.
* Die Wertungen sind Eingaben; ob jemand Amtsträger ist, bestimmt das Modell nicht.

## Nicht modelliert

* @nicht-modelliert p168f/abs5/satz2: Fundstelle der Verordnung im Amtsblatt (Abkürzungszerlegung der Satzzählung), kein Rechtssatz.
* Beteiligung, Versuch, Konkurrenzen, Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGB.EuFinanzInteressen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Vermoegensrahmen (Rahmen Ergebnis aus uebersteigt)

/-- Die Grenze von 100 000 Euro in Cent (§ 168f Abs 4, § 168g Abs 3); lokal, nicht aus `StGB.Delikte`. -/
def wertgrenzeMittelCent : Nat := 10000000

/-- Die Stufenfolge nach dem Schaden (§ 168f Abs 3 und 4, § 168g Abs 2 und 3): Grundstrafdrohung bis sechs Monate oder Geldstrafe
    bis 360 Tagessätze; bei einem Schaden über 5 000 Euro oder einer kriminellen Vereinigung bis drei Jahre; über 100 000 Euro sechs
    Monate bis fünf Jahre; über 300 000 Euro ein bis zehn Jahre.
    @key p168f/abs1/s1 p168f/abs3 p168f/abs4 p168g/abs2 p168g/abs3 -/
def stufe (schadenCent : Nat) (vereinigung : Bool) : Rahmen :=
  if uebersteigt schadenCent Delikte.wertgrenzeGrossCent then Rahmen.vonBis 12 120
  else if uebersteigt schadenCent wertgrenzeMittelCent then Rahmen.vonBis 6 60
  else if uebersteigt schadenCent Delikte.wertgrenzeKleinCent || vereinigung then Rahmen.bis' 36
  else Rahmen.bisOderGeld 6 360

/-- **Satz (Grenzfälle der Stufen):** Auf jeder Grenze gilt noch die untere Stufe, einen Cent darüber die obere. -/
theorem stufe_grenzen :
    stufe 0 false = Rahmen.bisOderGeld 6 360 ∧
    stufe Delikte.wertgrenzeKleinCent false = Rahmen.bisOderGeld 6 360 ∧
    stufe (Delikte.wertgrenzeKleinCent + 1) false = Rahmen.bis' 36 ∧
    stufe wertgrenzeMittelCent false = Rahmen.bis' 36 ∧
    stufe (wertgrenzeMittelCent + 1) false = Rahmen.vonBis 6 60 ∧
    stufe Delikte.wertgrenzeGrossCent false = Rahmen.vonBis 6 60 ∧
    stufe (Delikte.wertgrenzeGrossCent + 1) false = Rahmen.vonBis 12 120 := by decide

/-- **Satz (kriminelle Vereinigung):** Sie hebt auf drei Jahre, auch bei geringem Schaden; die höheren Stufen bleiben höher. -/
theorem stufe_vereinigung :
    stufe 0 true = Rahmen.bis' 36 ∧
    stufe (Delikte.wertgrenzeGrossCent + 1) true = Rahmen.vonBis 12 120 ∧
    stufe (wertgrenzeMittelCent + 1) true = Rahmen.vonBis 6 60 := by decide

/-! ## § 168f: ausgabenseitiger Betrug -/

/-- Sachverhalt des ausgabenseitigen Betrugs. -/
structure Betrug where
  /-- Mittel oder Vermögenswerte aus dem Haushalt der Union oder einem von ihr oder in ihrem Auftrag verwalteten Haushalt. -/
  unionsmittel : Wertung
  /-- Die Ausgaben stehen im Zusammenhang mit einer Auftragsvergabe (Abs 5). -/
  auftragsvergabe : Wertung
  /-- Z 1: unter Verwendung oder Vorlage falscher, unrichtiger oder unvollständiger Erklärungen oder Unterlagen oder unter
      Verletzung einer spezifischen Informationspflicht unrechtmäßig erlangt oder zurückbehält. -/
  z1ErlangtOderZurueckbehalten : Wertung
  /-- Z 2: zu anderen Zwecken als jenen, für die sie ursprünglich gewährt wurden, missbräuchlich verwendet. -/
  z2Missbraeuchlich : Wertung
  /-- Abs 2: Vorsatz, sich oder einen Dritten unrechtmäßig zu bereichern (bei Auftragsvergabe). -/
  bereicherungsvorsatz : Wertung
  /-- Durch die Tat herbeigeführter Schaden in Cent. -/
  schadenCent : Nat
  /-- Die Tat wird im Rahmen einer kriminellen Vereinigung begangen. -/
  vereinigung : Bool

/-- § 168f Abs 1 und 2: Tatbestand. Außerhalb der Auftragsvergabe genügt die Handlung (Abs 1); innerhalb verlangt Abs 2 zusätzlich
    den Bereicherungsvorsatz.
    @key p168f/abs1/satz1 p168f/abs1/z1 p168f/abs1/z2 p168f/abs2 p168f/abs5/satz1 -/
def tatbestand168f (t : Betrug) : Wertung :=
  Wertung.und t.unionsmittel
    (Wertung.und (Wertung.oder t.z1ErlangtOderZurueckbehalten t.z2Missbraeuchlich)
      (match t.auftragsvergabe with
       | .nein => .ja
       | .ja => t.bereicherungsvorsatz
       | .offen => .offen))

/-- § 168f: Prüfausgang mit der Strafdrohung der Stufe nach dem Schaden. -/
def betrug168f (t : Betrug) : Ergebnis :=
  aus (tatbestand168f t) (stufe t.schadenCent t.vereinigung)

/-- Beispiel: Fördermittel werden mit falschen Erklärungen erlangt; keine Auftragsvergabe. -/
def beispielBetrug : Betrug :=
  { unionsmittel := .ja, auftragsvergabe := .nein, z1ErlangtOderZurueckbehalten := .ja, z2Missbraeuchlich := .nein,
    bereicherungsvorsatz := .nein, schadenCent := 100000, vereinigung := false }

/-- **Satz (Abs 1 und Abs 2):** Außerhalb der Auftragsvergabe genügt die Handlung; innerhalb der Auftragsvergabe braucht es den
    Bereicherungsvorsatz; ist die Auftragsvergabe offen, bleibt der Ausgang offen. Wo die Handlung feststeht nicht vorliegt, ist
    der Tatbestand nicht erfüllt. -/
theorem betrug168f_abs1_abs2 :
    betrug168f beispielBetrug = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    betrug168f { beispielBetrug with auftragsvergabe := .ja } = .nichtErfuellt ∧
    betrug168f { beispielBetrug with auftragsvergabe := .ja, bereicherungsvorsatz := .ja } =
      .strafbar (Rahmen.bisOderGeld 6 360) ∧
    betrug168f { beispielBetrug with auftragsvergabe := .offen } = .offen ∧
    betrug168f { beispielBetrug with z1ErlangtOderZurueckbehalten := .nein, auftragsvergabe := .offen } = .nichtErfuellt ∧
    betrug168f { beispielBetrug with z1ErlangtOderZurueckbehalten := .nein, z2Missbraeuchlich := .ja } =
      .strafbar (Rahmen.bisOderGeld 6 360) ∧
    betrug168f { beispielBetrug with z1ErlangtOderZurueckbehalten := .offen } = .offen ∧
    betrug168f { beispielBetrug with z1ErlangtOderZurueckbehalten := .offen, z2Missbraeuchlich := .ja } =
      .strafbar (Rahmen.bisOderGeld 6 360) ∧
    betrug168f { beispielBetrug with unionsmittel := .nein } = .nichtErfuellt := by decide

/-- **Satz (Schadensstufen bei § 168f):** Die Strafdrohung folgt dem Schaden; bei genau 5 000 Euro noch die Grundstufe. -/
theorem betrug168f_stufen :
    betrug168f { beispielBetrug with schadenCent := Delikte.wertgrenzeKleinCent } = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    betrug168f { beispielBetrug with schadenCent := Delikte.wertgrenzeKleinCent + 1 } = .strafbar (Rahmen.bis' 36) ∧
    betrug168f { beispielBetrug with schadenCent := Delikte.wertgrenzeGrossCent + 1 } = .strafbar (Rahmen.vonBis 12 120) ∧
    betrug168f { beispielBetrug with vereinigung := true } = .strafbar (Rahmen.bis' 36) := by decide

/-! ## § 168g: Mittelmissbrauch durch Amtsträger -/

/-- Sachverhalt des Mittelmissbrauchs. -/
structure Missbrauch where
  /-- Der Täter ist Amtsträger und verwaltet unmittelbar oder mittelbar Mittel oder Vermögenswerte. -/
  amtstraeger : Wertung
  /-- Die Mittel werden entgegen ihrer Zweckbestimmung gebunden, ausbezahlt, zugewiesen oder verwendet. -/
  zweckwidrig : Wertung
  /-- Dadurch werden die finanziellen Interessen der Union geschädigt. -/
  unionGeschaedigt : Wertung
  /-- Durch die Tat herbeigeführter Schaden in Cent. -/
  schadenCent : Nat
  vereinigung : Bool

/-- § 168g Abs 1: Tatbestand.
    @key p168g/abs1 -/
def tatbestand168g (t : Missbrauch) : Wertung :=
  Wertung.und t.amtstraeger (Wertung.und t.zweckwidrig t.unionGeschaedigt)

/-- § 168g: Prüfausgang mit der Stufe nach dem Schaden. -/
def missbrauch168g (t : Missbrauch) : Ergebnis :=
  aus (tatbestand168g t) (stufe t.schadenCent t.vereinigung)

/-- Beispiel: Ein Amtsträger weist Mittel zweckwidrig zu. -/
def beispielMissbrauch : Missbrauch :=
  { amtstraeger := .ja, zweckwidrig := .ja, unionGeschaedigt := .ja, schadenCent := 100000, vereinigung := false }

/-- **Satz (nur Amtsträger):** Wer nicht Amtsträger ist, erfüllt § 168g nicht; ob jemand Amtsträger ist, kann offen sein. Die
    Stufen sind dieselben wie bei § 168f. -/
theorem missbrauch168g_amtstraeger :
    missbrauch168g beispielMissbrauch = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    missbrauch168g { beispielMissbrauch with amtstraeger := .nein } = .nichtErfuellt ∧
    missbrauch168g { beispielMissbrauch with amtstraeger := .offen } = .offen ∧
    missbrauch168g { beispielMissbrauch with schadenCent := wertgrenzeMittelCent + 1 } = .strafbar (Rahmen.vonBis 6 60) ∧
    missbrauch168g { beispielMissbrauch with schadenCent := wertgrenzeMittelCent } = .strafbar (Rahmen.bis' 36) ∧
    missbrauch168g { beispielMissbrauch with schadenCent := Delikte.wertgrenzeKleinCent + 1 } = .strafbar (Rahmen.bis' 36) := by decide

/-- **Satz (Grenze von 100 000 Euro, Zahl festgehalten):** Genau 100 000 Euro (10 000 000 Cent) bleiben bei drei Jahren, ein Cent mehr
    hebt auf sechs Monate bis fünf Jahre. -/
theorem mittlere_grenze_zahl :
    wertgrenzeMittelCent = 10000000 ∧ stufe 10000000 false = Rahmen.bis' 36 ∧ stufe 10000001 false = Rahmen.vonBis 6 60 ∧
    betrug168f { beispielBetrug with schadenCent := 10000001 } = .strafbar (Rahmen.vonBis 6 60) ∧
    betrug168f { beispielBetrug with schadenCent := 10000000 } = .strafbar (Rahmen.bis' 36) := by decide

/-- **Satz (jedes Merkmal des § 168g nötig):** Ohne zweckwidrige Verwendung oder ohne Schädigung der Interessen der Union ist § 168g
    nicht erfüllt. -/
theorem missbrauch168g_merkmale :
    missbrauch168g { beispielMissbrauch with zweckwidrig := .nein } = .nichtErfuellt ∧
    missbrauch168g { beispielMissbrauch with unionGeschaedigt := .nein } = .nichtErfuellt := by decide

end AustrianLawLean.StGB.EuFinanzInteressen
