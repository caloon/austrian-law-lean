import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.GmbHG.Uebergang1980
import AustrianLawLean.GmbHG.Uebergang1998
import AustrianLawLean.GmbHG.Schlussbestimmungen121
import AustrianLawLean.ABGB.UebergangFundHaftung

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 98/2001 (Art. 96 GmbHG)

Art. 96 des Bundesgesetzes BGBl. I Nr. 98/2001 (Umstellung von Bundesgesetzen auf den Euro im Bereich der Justiz) regelt Inkrafttreten und Übergang des Abschnitts; das RIS führt ihn beim GmbHG ‚zu § 125‘, weil sein Art. 55 den § 125 GmbHG ändert (Zwangsstrafen bis zu 3 600 Euro statt bis zu 50 000 S). Das Modul rechnet das Inkrafttreten mit 1. Jänner 2002 (Z 1), welche Artikel und Ziffern Z 4 nennt und dass sie auf Handlungen nach dem 31. Dezember 2001 anzuwenden sind (wörtlich und in der Gegenlesart ‚nur auf spätere‘), und den Höchstbetrag der Zwangsstrafe nach § 125 in der Fassung BGBl. I Nr. 98/2001. Abgeglichen werden `GmbHG.Schlussbestimmungen121` (§§ 125, 127) und `ABGB.UebergangFundHaftung` (dasselbe Art 96 beim ABGB); die älteren Module bleiben unverändert.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): Art. 96 (`NOR40021732`).

Zitate:
* **Art. 96 GmbHG (BGBl. I Nr. 98/2001):**
  * Art 96 Z 1: „Die Bestimmungen dieses Abschnitts treten - soweit im Folgenden nichts anderes bestimmt ist - mit 1. Jänner 2002 in Kraft.“
  * Art 96 Z 2: „und 3.“
  * Art 96 Z 4: „Die Art. 36 Z 2 (§ 258 Abs. 1 AktG), 39 (Ausbeutungsverordnung), 47 (Eisenbahnbuchanlegungsgesetz), 50 (Firmenbuchgesetz), 51 (Fortpflanzungsmedizingesetz), 55 (GmbH-Gesetz), 58 (HGB), 61 Z 4 und 5 (§§ 137 Abs. 1, 142 Kartellgesetz), 69 Z 7 (§ 186 Notariatsordnung), 74 Z 3 und 4 (§§ 20, 21 Produktsicherheitsgesetz 1994), 75 Z 9 (§ 57 Rechtsanwaltsordnung), 80 Z 2 (§ 41 Rohrleitungsgesetz), 81 (Scheckgesetz), 83 Z 2 (§ 11 Abs. 2 Tiroler Grundbuchsanlegungsreichsgesetz), 83 Z 2 (§ 11 Abs. 2 Vorarlberger Grundbuchsanlegungsreichsgesetz) sowie 94 Z 4 bis 6 und 10 (§§ 199 Abs. 1, 200 Abs. 1, 220 Abs. 1, 448a Abs. 1 ZPO) sind auf Handlungen anzuwenden, die nach dem 31. Dezember 2001 gesetzt worden sind.“
  * Art 96 Z 5: „- 30.“
* **Verweisziel des Art 55, § 125 Satz 1 GmbHG in zwei Fassungen (RIS, historische Fassungen, abgerufen am 20. Dezember 2026; Fundstelle und Geltungszeitraum aus den Metadaten):**
  * Fassung BGBl. Nr. 10/1991, in Kraft vom 1. Jänner 1991 bis 31. Dezember 2001 (`NOR12023123`): „Die Geschäftsführer oder die Liquidatoren, im Falle einer inländischen Zweigniederlassung die für diese im Inland vertretungsbefugten Personen, sind, unbeschadet der allgemeinen handelsrechtlichen Vorschriften, zur Befolgung der §§ 30d, 30j Abs. 2 und 3, 91 Abs. 1 erster Satz und 93 Abs. 3 dieses Bundesgesetzes sowie der §§ 14, 222 Abs. 1 und 281 HGB vom Gericht durch Zwangsstrafen bis zu 50 000 S anzuhalten.“
  * Fassung BGBl. I Nr. 98/2001, in Kraft vom 1. Jänner 2002 bis 30. Juni 2006 (`NOR40021730`): „Die Geschäftsführer oder die Liquidatoren, im Falle einer inländischen Zweigniederlassung die für diese im Inland vertretungsbefugten Personen, sind, unbeschadet der allgemeinen handelsrechtlichen Vorschriften, zur Befolgung der §§ 30d, 30j Abs. 2 und 3, 91 Abs. 1 erster Satz und 93 Abs. 3 dieses Bundesgesetzes sowie der §§ 14, 222 Abs. 1 und 281 HGB vom Gericht durch Zwangsstrafen bis zu 3 600 Euro anzuhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Art. 96: nicht abgefragt. Das RIS führt Rechtsprechung zu Übergangsbestimmungen aus Änderungsgesetzen nicht unter ‚GmbHG Art. 96‘ (eine solche Abfrage ergäbe 0 Treffer, das hieße nicht ‚keine Rechtsprechung‘), sondern allenfalls unter dem Änderungsgesetz BGBl. I Nr. 98/2001; dort wurde nicht gesucht. VwGH/VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Handlungen bis zum 31. Dezember 2001 (Z 4):** Z 4 ordnet die Anwendung auf spätere Handlungen an, ohne ‚nur‘. Ob die genannten Artikel auf frühere Handlungen nicht anzuwenden sind, sagt der Text nicht: `LesartFruehereA96`, beide rechnen (`anzuwendenNachA96`); `anzuwendenA96_grenzen` zeigt die Abweichung am 31. Dezember 2001 (`offen`). Für die Höhe der Zwangsstrafe nach einer früheren Handlung sagt Art 96 in beiden Lesarten nichts (`zwangsstrafeA96_grenzen`).
* **Welche Handlung bei § 125:** Z 4 knüpft an ‚Handlungen‘ an. Ob bei der Zwangsstrafe der Pflichtverstoß der Geschäftsführer oder eine Handlung des Gerichts (Androhung, Verhängung) gemeint ist, sagt der Text nicht; der Tag ist Eingabe von `zwangsstrafeA96`.
* **‚soweit im Folgenden nichts anderes bestimmt ist‘ (Z 1):** Z 4 bestimmt, auf welche Handlungen die genannten Artikel anzuwenden sind, keinen anderen Tag des Inkrafttretens; beide Tage passen zusammen (`inKraftA96_wie_z4`). Was ‚dieser Abschnitt‘ umfasst, sagt der beim GmbHG geführte Text nicht; `inKraftA96` rechnet nur den Tag.
* **Art 83 Z 2 zweimal (Z 4):** Z 4 nennt ‚83 Z 2‘ für das Tiroler und das Vorarlberger Grundbuchsanlegungsreichsgesetz. Das Modell nimmt die Angabe, wie sie steht (`genanntA96`); welche Stelle das Vorarlberger Gesetz ändert, ist nicht am Bundesgesetzblatt geprüft.
* **Rohrleitungsgesetz in Z 3 und Z 4:** Beim ABGB führt das RIS Z 3 (Art 80, Rohrleitungsgesetz, auf Schadensereignisse nach dem 31. Dezember 2001), hier Z 4 (Art 80 Z 2, § 41 Rohrleitungsgesetz, auf Handlungen nach dem 31. Dezember 2001). Liegt die Handlung vor und der Schaden nach dem Stichtag, knüpfen die Ziffern verschieden an; das Modul rechnet das Rohrleitungsgesetz nicht (`stichtageA96_wie_abgb`).

## Befunde

Das Modul `Uebergang2001` bildet Art 96 Z 1 und 4 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Inkrafttreten und Stichtag (`inKraftA96_wie_z4`, `stichtagA96_vor_inkrafttreten`, `inKraftA96_feiertag`):** Für jeden gültigen Tag ist der Abschnitt genau dann in Kraft, wenn Art 55 auf eine an diesem Tag gesetzte Handlung anzuwenden ist; der Stichtag ist der Tag vor dem Inkrafttreten. Der 1. Jänner 2002 ist ein Feiertag; das Inkrafttreten mit diesem Tag ist kein Fristende und wird nicht verschoben.
* **Umfang der Z 4 (`genanntA96_umfang`):** Art 55 (GmbH-Gesetz) ist ganz genannt; bei Art 36, 61, 69, 74, 75, 80, 83 und 94 nur die angeführten Ziffern.
* **Zwangsstrafe (`zwangsstrafeA96_grenzen`, `hoechstbetrag125A96_vergleich`):** Für eine Handlung am 1. Jänner 2002 sind 3 600 Euro zulässig, 3 600,01 Euro nicht. Mit dem Kurs aus `GmbHG.Uebergang1998` (Annahme) sind 3 600 Euro 49 537,08 S, 462,92 S weniger als die 50 000 S der früheren Fassung (Folgerung; Art 96 rechnet nicht um).
* **Abgleich mit `GmbHG.Schlussbestimmungen121` (`zwangsstrafeA96_wie_125`, `fassung125A96_und_127`):** Für eine Handlung nach dem 31. Dezember 2001 rechnet `zwangsstrafeA96` jeden Betrag wie die erste Zwangsstrafe nach `Schlussbestimmungen121.betrag125`. Für einen Verstoß am 1. Juni 2002 ordnet § 127 keine Fassung des § 125 an (`Schlussbestimmungen121.fassungAnzuwenden125`: ‚nicht geregelt‘); Art 96 Z 4 ordnet die Fassung BGBl. I Nr. 98/2001 an und ergänzt § 127 für die Zeit vor dem Budgetbegleitgesetz 2011.
* **Abgleich mit `ABGB.UebergangFundHaftung` (`stichtageA96_wie_abgb`):** Inkrafttreten (1. Jänner 2002) und Stichtag (31. Dezember 2001) sind dort dieselben.

**Annahmen:**

* Kodierung: ‚tritt mit … in Kraft‘ gilt ab Beginn dieses Tages, davor `ausgeschlossen`; ‚sind auf Handlungen anzuwenden, die nach dem … gesetzt worden sind‘ gibt für spätere Handlungen `besteht`, für frühere nach dem Wortlaut ‚nicht geregelt‘ (Gegenlesart `ausgeschlossen`). ‚bis zu‘ ist eine Obergrenze: darüber `ausgeschlossen`. Ein Betrag von 0 ist keine Zwangsstrafe (`none`).
* Tage sind `KalenderTag`; alle Tage liegen nach 2000, verglichen wird mit `Datum.lt`. Art 96 enthält keine Frist; nichts wird verschoben.
* Die Zuordnung des Art 55 zu § 125 GmbHG stammt aus der Anmerkung des RIS (‚zu § 125‘) und den Metadaten der Fassungen des § 125, nicht aus dem Text des Art 96. Eine Stelle mit Ziffernangabe deckt nur die genannten Ziffern; eine Anfrage ohne Ziffer ist bei solchen Artikeln nicht erfasst.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 20. Dezember 2026, `-j 2`, Verzeichnis `~/scratch/mut/gmbhg-p6/Uebergang2001`): 38 Mutanten, 32 gültig, 30 getötet, 2 überlebt, 6 ungültig (Fehler in einer Definition). Die beiden Überlebenden verschoben `hoechstbetragS125A96` um einen Groschen; `hoechstbetrag125A96_vergleich` nennt jetzt den genauen Unterschied (462,92 S). Nachlauf `--def hoechstbetragS125A96` (`…/Uebergang2001b`): 2 Mutanten, 2 gültig, 2 getötet, 0 überlebt.

* **Sätze ohne brechenden Mutanten im vollen Lauf:** keine. **Definitionen ohne Killer oder ohne gültigen Werkzeug-Mutanten:** keine.

## Nicht modelliert

Nicht abgebildet sind der Inhalt der in Z 4 genannten Artikel außer Art 55 (AktG, Ausbeutungsverordnung, Eisenbahnbuchanlegungsgesetz, Firmenbuchgesetz, Fortpflanzungsmedizingesetz, HGB, Kartellgesetz, Notariatsordnung, Produktsicherheitsgesetz 1994, Rechtsanwaltsordnung, Rohrleitungsgesetz, Scheckgesetz, Grundbuchsanlegungsreichsgesetze, ZPO; gerechnet ist, ob Z 4 sie nennt und ab wann sie anzuwenden sind) und die übrigen Teile des § 125 (welche Pflichten, Verweis auf § 283 Abs 2 HGB), die `GmbHG.Schlussbestimmungen121` in der geltenden Fassung rechnet.
* @nicht-modelliert art96/z2: Anmerkung des RIS (Z 2 und 3 betreffen andere Rechtsvorschriften); beim GmbHG kein Normtext. Z 2 und 3 rechnet `ABGB.UebergangFundHaftung`.
* @nicht-modelliert art96/z5: Anmerkung des RIS (Z 5 bis 30 betreffen andere Rechtsvorschriften); kein Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 96 GmbHG (BGBl. I Nr. 98/2001, Euro im Bereich der Justiz; § 125) | `inKraftA96_wie_z4`, `zwangsstrafeA96_wie_125`, `fassung125A96_und_127`, `anzuwendenA96_grenzen`, `inKraftA96_feiertag`

namespace AustrianLawLean.GmbHG.Uebergang2001

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.GmbHG.Uebergang1980 (Schilling1980)

/-! ## Inkrafttreten (Z 1) -/

/-- **Art 96 Z 1:** der 1. Jänner 2002, mit dem die Bestimmungen des Abschnitts in Kraft treten.
    * @key art96/z1 -/
def inkrafttretenA96 : Datum := ⟨2002, 1, 1⟩

/-- **Art 96 Z 4:** der 31. Dezember 2001 (‚nach dem 31. Dezember 2001 gesetzt‘).
    * @key art96/z4 -/
def stichtagA96 : Datum := ⟨2001, 12, 31⟩

/-- **Art 96 Z 1:** Sind die Bestimmungen des Abschnitts am Tag `tag` in Kraft? Ab dem 1. Jänner 2002 `besteht`, davor `ausgeschlossen` (‚treten … mit 1. Jänner 2002 in Kraft‘). ‚soweit im Folgenden nichts anderes bestimmt ist‘: Z 4 bestimmt, auf welche Handlungen die dort genannten Artikel anzuwenden sind (`anzuwendenA96`), keinen anderen Tag des Inkrafttretens.
    * @key art96/z1 -/
def inKraftA96 (tag : KalenderTag) : Ausgang :=
  if Datum.lt tag.val inkrafttretenA96 then .ausgeschlossen else .besteht

/-! ## Anwendung auf Handlungen (Z 4) -/

/-- Eine Stelle des Bundesgesetzes BGBl. I Nr. 98/2001: Artikel und, wo angegeben, Ziffer (`none`: der ganze Artikel). -/
structure StelleA96 where
  /-- Der Artikel. -/
  artikel : Nat
  /-- Die Ziffer (`none`: ohne Ziffer). -/
  ziffer : Option Nat
  deriving DecidableEq, Repr

/-- **Art 96 Z 4:** Nennt Z 4 die Stelle? Ganze Artikel: 39 (Ausbeutungsverordnung), 47 (Eisenbahnbuchanlegungsgesetz), 50 (Firmenbuchgesetz), 51 (Fortpflanzungsmedizingesetz), 55 (GmbH-Gesetz), 58 (HGB), 81 (Scheckgesetz); Ziffern: Art 36 Z 2 (§ 258 Abs 1 AktG), Art 61 Z 4 und 5 (Kartellgesetz), Art 69 Z 7 (Notariatsordnung), Art 74 Z 3 und 4 (Produktsicherheitsgesetz 1994), Art 75 Z 9 (Rechtsanwaltsordnung), Art 80 Z 2 (Rohrleitungsgesetz), Art 83 Z 2 (zweimal genannt), Art 94 Z 4 bis 6 und 10 (ZPO). Bei einem Artikel mit Ziffernangabe ist eine Anfrage ohne Ziffer nicht erfasst.
    * @key art96/z4 -/
def genanntA96 (s : StelleA96) : Bool :=
  match s.artikel, s.ziffer with
  | 39, _ | 47, _ | 50, _ | 51, _ | 55, _ | 58, _ | 81, _ => true
  | 36, some 2 | 61, some 4 | 61, some 5 | 69, some 7 | 74, some 3 | 74, some 4 | 75, some 9
  | 80, some 2 | 83, some 2 | 94, some 4 | 94, some 5 | 94, some 6 | 94, some 10 => true
  | _, _ => false

/-- **Art 55 BGBl. I Nr. 98/2001:** die Stelle, die das GmbH-Gesetz ändert (nach dem RIS ‚zu § 125‘). -/
def gmbhgA96 : StelleA96 := ⟨55, none⟩

/-- Was Z 4 für Handlungen bis zum 31. Dezember 2001 sagt (Lesart, keine Voreinstellung). -/
inductive LesartFruehereA96 where
  /-- Wörtlich: Z 4 nennt nur spätere Handlungen und sagt über frühere nichts. -/
  | wortlaut
  /-- Gegenlesart: nur auf spätere Handlungen, auf frühere nicht. -/
  | nurSpaetere
  deriving DecidableEq, Repr

/-- **Art 96 Z 4 (eine Lesart):** Ist die Stelle `s` auf eine am Tag `handlung` gesetzte Handlung anzuwenden? Genannt und nach dem 31. Dezember 2001: `besteht`. Davor nach dem Wortlaut ‚nicht geregelt‘, nach der Gegenlesart `ausgeschlossen`. Nicht genannte Stellen: ‚nicht geregelt‘.
    * @key art96/z4 -/
def anzuwendenNachA96 (l : LesartFruehereA96) (s : StelleA96) (handlung : KalenderTag) : Ausgang :=
  if !genanntA96 s then .nichtGeregelt
  else if Datum.lt stichtagA96 handlung.val then .besteht
  else match l with
    | .wortlaut => .nichtGeregelt
    | .nurSpaetere => .ausgeschlossen

/-- **Art 96 Z 4 (beide Lesarten):** gleich, dann dieses Ergebnis; sonst `offen`.
    * @key art96/z4 -/
def anzuwendenA96 (s : StelleA96) (handlung : KalenderTag) : Ausgang :=
  let a := anzuwendenNachA96 .wortlaut s handlung
  let b := anzuwendenNachA96 .nurSpaetere s handlung
  if a = b then a else .offen

/-! ## § 125 GmbHG in der Fassung BGBl. I Nr. 98/2001 -/

/-- **§ 125 Satz 1 GmbHG in der Fassung BGBl. I Nr. 98/2001 (Verweisziel des Art 55):** Zwangsstrafen bis zu 3 600 Euro, in Cent.
    * @key art96/z4 -/
def hoechstbetragEuro125A96 : Nat := 360000

/-- **§ 125 Satz 1 GmbHG in der früheren Fassung (BGBl. Nr. 10/1991):** Zwangsstrafen bis zu 50 000 S, in Groschen. Nur für den Vergleich; Art 96 ordnet diese Fassung nicht an. -/
def hoechstbetragS125A96 : Schilling1980 := ⟨5000000⟩

/-- **Art 96 Z 4 mit § 125 Satz 1 in der Fassung BGBl. I Nr. 98/2001:** Darf für eine am Tag `handlung` gesetzte Handlung eine Zwangsstrafe von `cent` verhängt werden? Ist Art 55 auf die Handlung anzuwenden (`anzuwendenA96` gibt `besteht`), bis 3 600 Euro `besteht`, darüber `ausgeschlossen` (‚bis zu‘); sonst sagt Art 96 in beiden Lesarten nichts über die Höhe (die frühere Fassung mit 50 000 S ordnet er nicht an; nach der Gegenlesart ist nur die neue Fassung ausgeschlossen, nicht die Strafe). Betrag 0: keine Strafe, `none`. Welche Handlung bei § 125 maßgeblich ist (Pflichtverstoß oder Handlung des Gerichts), sagt der Text nicht; der Tag ist Eingabe.
    * @key art96/z4 -/
def zwangsstrafeA96 (handlung : KalenderTag) (cent : Nat) : Option Ausgang :=
  if cent = 0 then none
  else if anzuwendenA96 gmbhgA96 handlung = .besteht then
    some (if cent ≤ hoechstbetragEuro125A96 then .besteht else .ausgeschlossen)
  else some .nichtGeregelt

/-! ## Sätze -/

/-- **Stichtage:** Der 31. Dezember 2001 ist der Tag vor dem Inkrafttreten. -/
theorem stichtagA96_vor_inkrafttreten : Datum.folgetag stichtagA96 = inkrafttretenA96 := by decide

/-- **Z 1 und Z 4 passen zusammen:** Für jeden gültigen Tag ist der Abschnitt genau dann in Kraft, wenn eine an diesem Tag gesetzte Handlung nach dem 31. Dezember 2001 liegt und Art 55 auf sie anzuwenden ist. Ohne Gültigkeit wiche der 32. Dezember 2001 ab. -/
theorem inKraftA96_wie_z4 (t : KalenderTag) :
    (inKraftA96 t = .besteht) ↔ (anzuwendenA96 gmbhgA96 t = .besteht) := by
  rcases t with ⟨⟨j, m, d⟩, h⟩
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨_, _⟩, _⟩, h4⟩ := h
  have hd : (Datum.lt ⟨j, m, d⟩ ⟨2002, 1, 1⟩ = true) ↔ (Datum.lt ⟨2001, 12, 31⟩ ⟨j, m, d⟩ = false) := by
    simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Bool.or_eq_false_iff,
      Bool.and_eq_false_iff, beq_eq_false_iff_ne, ne_eq, decide_eq_false_iff_not]
    by_cases hj : j = 2001
    · subst hj
      by_cases hm : m = 12
      · subst hm
        have h31 : Datum.tageImMonat 2001 12 = 31 := by decide
        rw [h31] at h4
        omega
      · omega
    · omega
  simp only [inKraftA96, anzuwendenA96, anzuwendenNachA96, gmbhgA96, genanntA96, inkrafttretenA96, stichtagA96]
  by_cases h1 : Datum.lt ⟨j, m, d⟩ ⟨2002, 1, 1⟩ = true
  · have h2 : Datum.lt ⟨2001, 12, 31⟩ ⟨j, m, d⟩ = false := hd.mp h1
    simp [h1, h2]
  · have h2 : Datum.lt ⟨2001, 12, 31⟩ ⟨j, m, d⟩ = true := by
      cases h3 : Datum.lt ⟨2001, 12, 31⟩ ⟨j, m, d⟩
      · exact absurd (hd.mpr h3) h1
      · rfl
    simp [h1, h2]

/-- **Z 1 am Feiertag:** Der 1. Jänner 2002 ist ein Feiertag (§ 7 Abs 2 ARG); das Inkrafttreten mit diesem Tag ist kein Fristende und wird nicht verschoben: am 1. Jänner 2002 in Kraft, am 31. Dezember 2001 nicht. -/
theorem inKraftA96_feiertag :
    ARG.Feiertage.istFeiertag ⟨2002, 1, 1⟩ = true ∧
    inKraftA96 (kt 2002 1 1) = .besteht ∧ inKraftA96 (kt 2001 12 31) = .ausgeschlossen := by decide

/-- **Z 4, Umfang:** Art 55 (GmbH-Gesetz) ganz; Art 61 nur Z 4 und 5, Art 94 nur Z 4 bis 6 und 10; Art 61 ohne Ziffer und Art 56 nicht. -/
theorem genanntA96_umfang :
    genanntA96 gmbhgA96 = true ∧ genanntA96 ⟨55, some 3⟩ = true ∧
    genanntA96 ⟨61, some 4⟩ = true ∧ genanntA96 ⟨61, some 5⟩ = true ∧ genanntA96 ⟨61, some 3⟩ = false ∧
    genanntA96 ⟨61, none⟩ = false ∧ genanntA96 ⟨94, some 6⟩ = true ∧ genanntA96 ⟨94, some 7⟩ = false ∧
    genanntA96 ⟨94, some 10⟩ = true ∧ genanntA96 ⟨36, some 2⟩ = true ∧ genanntA96 ⟨36, some 1⟩ = false ∧
    genanntA96 ⟨83, some 2⟩ = true ∧ genanntA96 ⟨80, some 2⟩ = true ∧ genanntA96 ⟨80, some 1⟩ = false ∧
    genanntA96 ⟨56, none⟩ = false ∧ genanntA96 ⟨81, none⟩ = true ∧ genanntA96 ⟨39, none⟩ = true ∧
    genanntA96 ⟨47, none⟩ = true ∧ genanntA96 ⟨50, none⟩ = true ∧ genanntA96 ⟨51, none⟩ = true ∧
    genanntA96 ⟨58, none⟩ = true ∧ genanntA96 ⟨69, some 7⟩ = true ∧ genanntA96 ⟨74, some 3⟩ = true ∧
    genanntA96 ⟨74, some 4⟩ = true ∧ genanntA96 ⟨75, some 9⟩ = true ∧ genanntA96 ⟨94, some 4⟩ = true ∧
    genanntA96 ⟨94, some 5⟩ = true := by decide

/-- **Z 4, Stichtag und Lesarten:** Eine Handlung am 1. Jänner 2002: Art 55 anzuwenden; am 31. Dezember 2001: nach dem Wortlaut ‚nicht geregelt‘, nach der Gegenlesart `ausgeschlossen`, zusammen `offen`. Eine nicht genannte Stelle bleibt ‚nicht geregelt‘. -/
theorem anzuwendenA96_grenzen :
    anzuwendenA96 gmbhgA96 (kt 2002 1 1) = .besteht ∧
    anzuwendenNachA96 .wortlaut gmbhgA96 (kt 2001 12 31) = .nichtGeregelt ∧
    anzuwendenNachA96 .nurSpaetere gmbhgA96 (kt 2001 12 31) = .ausgeschlossen ∧
    anzuwendenA96 gmbhgA96 (kt 2001 12 31) = .offen ∧
    anzuwendenA96 ⟨56, none⟩ (kt 2002 1 1) = .nichtGeregelt ∧
    anzuwendenA96 ⟨56, none⟩ (kt 2001 12 31) = .nichtGeregelt := by decide

/-- **Zwangsstrafe (§ 125 in der Fassung BGBl. I Nr. 98/2001):** Handlung am 1. Jänner 2002: 3 600 Euro zulässig, 3 600,01 Euro nicht; Handlung am 31. Dezember 2001: Art 96 sagt nichts über die Höhe; Betrag 0: `none`. -/
theorem zwangsstrafeA96_grenzen :
    zwangsstrafeA96 (kt 2002 1 1) 360000 = some .besteht ∧
    zwangsstrafeA96 (kt 2002 1 1) 360001 = some .ausgeschlossen ∧
    zwangsstrafeA96 (kt 2001 12 31) 360000 = some .nichtGeregelt ∧
    zwangsstrafeA96 (kt 2001 12 31) 360001 = some .nichtGeregelt ∧
    zwangsstrafeA96 (kt 2002 1 1) 0 = none := by decide

/-- **Vergleich der Höchstbeträge (Folgerung mit dem Kurs aus `GmbHG.Uebergang1998`):** 3 600 Euro sind genau 49 537,08 S, 462,92 S weniger als die 50 000 S der früheren Fassung. Art 96 rechnet nicht um; der Kurs ist die Annahme `Uebergang1998.kursA10p6`. -/
theorem hoechstbetrag125A96_vergleich :
    hoechstbetragEuro125A96 * Uebergang1998.kursA10p6 = 4953708 * 10000 ∧
    hoechstbetragS125A96.groschen - 4953708 = 46292 := by decide

/-! ## Abgleich mit älteren Modulen -/

/-- **Abgleich mit `GmbHG.Schlussbestimmungen121` (Höchstbetrag):** Für eine Handlung nach dem 31. Dezember 2001 rechnet `zwangsstrafeA96` jeden Betrag wie die erste Zwangsstrafe nach `Schlussbestimmungen121.betrag125` (geltende Fassung, 3 600 Euro): Der Höchstbetrag ist seit BGBl. I Nr. 98/2001 gleich. -/
theorem zwangsstrafeA96_wie_125 (klasse : UGB.Rechnungslegung.Klasse) (c : Nat) :
    zwangsstrafeA96 (kt 2002 1 1) c = Schlussbestimmungen121.betrag125 klasse 1 c := by
  have hA : anzuwendenA96 gmbhgA96 (kt 2002 1 1) = .besteht := by decide
  simp only [zwangsstrafeA96, Schlussbestimmungen121.betrag125, hA, hoechstbetragEuro125A96,
    Schlussbestimmungen121.grenze125]
  by_cases h0 : c = 0
  · simp [h0]
  · simp only [h0, ite_false, ite_true]
    by_cases h1 : c ≤ 360000 <;> simp [h1]

/-- **Abgleich mit `GmbHG.Schlussbestimmungen121` (Fassung des § 125, Ergänzung):** Für einen Verstoß am 1. Juni 2002 ordnet § 127 keine Fassung an (`Schlussbestimmungen121.fassungAnzuwenden125` gibt für die Fassung vor dem Budgetbegleitgesetz 2011 ‚nicht geregelt‘); Art 96 Z 4 ordnet für eine an diesem Tag gesetzte Handlung die Fassung BGBl. I Nr. 98/2001 an, die zu den Fassungen vor dem Budgetbegleitgesetz 2011 gehört. -/
theorem fassung125A96_und_127 :
    Schlussbestimmungen121.fassungAnzuwenden125 ⟨2002, 6, 1⟩ false .vorBBG2011 = .nichtGeregelt ∧
    anzuwendenA96 gmbhgA96 (kt 2002 6 1) = .besteht := by decide

/-- **Abgleich mit `ABGB.UebergangFundHaftung`:** Dasselbe Art 96 führt das RIS auch beim ABGB (Z 1 bis 3). Inkrafttreten und Stichtag sind dort dieselben. Das Rohrleitungsgesetz steht in beiden Listen: Art 80 in Z 3 (Schadensereignisse nach dem 31. Dezember 2001), Art 80 Z 2 in Z 4 (Handlungen nach dem 31. Dezember 2001). -/
theorem stichtageA96_wie_abgb :
    ABGB.UebergangFundHaftung.inkrafttreten .bgbl2001 = inkrafttretenA96 ∧
    ABGB.UebergangFundHaftung.schadenLetzterTag .bgbl2001 = stichtagA96 ∧
    ABGB.UebergangFundHaftung.fundLetzterTag .bgbl2001 = stichtagA96 ∧
    ABGB.UebergangFundHaftung.genannt .bgbl2001 .rohrleitungsgesetz = true ∧
    genanntA96 ⟨80, some 2⟩ = true := by decide

end AustrianLawLean.GmbHG.Uebergang2001
