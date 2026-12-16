import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EStG.UebergangEinkuenfte
import AustrianLawLean.EStG.LohnsteuerkarteGemeinde

/-!
# Anwendungsbeginn, Vollziehung und Inkrafttreten (§§ 124a, 125, 126, 127, 130 bis 134 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer `10004570`): § 124a (`NOR40096440`), § 125 (`NOR12050056`), § 126 (`NOR40034395`), § 127 (`NOR12053111`), § 130 (`NOR12053112`), § 131 (`NOR12055225`), § 132 (`NOR12056870`), § 133 (`NOR12056480`), § 134 (`NOR40099709`).

Diese Paragraphen sind Schluss- und Übergangsbestimmungen: der Anwendungsbeginn des Gesetzes (§ 125), die Anwendungsstichtage der Novelle 1996 (§ 124a), das Ende der
Lohnsteuerkarte und die Übergangsregeln dazu (§ 127), die Vollziehung (§ 126) und fünf Inkrafttretensanordnungen (§§ 130 bis 134). Die Anwendungsbeginne rechnet dieses Modul als
Stichtagsregeln mit beidseitigen Grenzfällen; die reinen Daten der Inkrafttretensanordnungen sind als Konstanten mit Prüfsätzen geführt. Das Verfahren der Lohnsteuerkarte
selbst (§§ 49 bis 61) steht in `LohnsteuerkarteGemeinde`; dort ist die Jahresrechnung `anwendbar` über das Jahr; hier steht die genauere Rechnung nach dem Tag. Den Typ `Anordnung` liefert
`UebergangEinkuenfte`.

Zitate:
* **§ 124a EStG 1988:**
  * § 124a Z 1: „§ 108 Abs. 1 und 2 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 gelten für Beiträge an Bausparkassen, die nach dem 31. Dezember 1995 geleistet werden, ausgenommen für Vertragsverhältnisse, die infolge Zeitablaufes vor dem 1. Juni 1996 enden.“
  * § 124a Z 2: „§ 2 Abs. 2 zweiter Satz, § 4 Abs. 11, § 4 Abs. 12, § 8 Abs. 2, § 8 Abs. 6, § 12 Abs. 3, § 12 Abs. 8, § 15 Abs. 4, § 27 Abs. 1 Z 7, § 28 Abs. 3 Z 3, § 31 Abs. 2 und 3, § 41 Abs. 1 Z 2 und § 97 Abs. 1 und 2, jeweils in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996, sind erstmalig bei der Veranlagung für das Kalenderjahr 1996 anzuwenden.“
  * § 124a Z 3: „§ 18 Abs. 1 Z 3 lit. c, § 18 Abs. 3 Z 2 und § 20 Abs. 1 Z 2 lit. d und e, jeweils in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996, sind, wenn die Einkommensteuer veranlagt wird, erstmalig bei der Veranlagung für das Kalenderjahr 1996, wenn die Einkommensteuer (Lohnsteuer) durch Abzug eingehoben oder durch Arbeitnehmerveranlagung festgesetzt wird, für Lohnzahlungszeiträume, die nach dem 31. Dezember 1995 enden, anzuwenden.“
  * § 124a Z 4 Satz 1: „§ 24 Abs. 4 und Abs. 6 und § 37, jeweils in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996, sind erstmalig auf Vorgänge nach dem 14. Februar 1996 anzuwenden.“
  * § 124a Z 4 Satz 2: „Liegt dem Vorgang ein Rechtsgeschäft zugrunde, so sind die vorgenannten Bestimmungen jeweils in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 noch nicht anzuwenden, wenn das zugrunde liegende Rechtsgeschäft nachweislich vor dem 15. Februar 1996 abgeschlossen worden ist.“
* **§ 125 EStG 1988:**
  * § 125 Satz 1: „Dieses Bundesgesetz ist anzuwenden,“
  * § 125 Z 1: „wenn die Einkommensteuer veranlagt wird, erstmalig bei der Veranlagung für das Kalenderjahr 1989,“
  * § 125 Z 2: „wenn die Einkommensteuer (Lohnsteuer) durch Abzug eingehoben oder durch Jahresausgleich festgesetzt wird, für Lohnzahlungszeiträume, die nach dem 31. Dezember 1988 enden,“
  * § 125 Z 3: „beim Steuerabzug in sonstigen Fällen für Zeiträume nach dem 31. Dezember 1988, sofern sich aus § 123 nicht anderes ergibt.“
* **§ 126 EStG 1988:**
  * § 126 Satz 1: „Mit der Vollziehung dieses Bundesgesetzes sind“
  * § 126 Z 1: „hinsichtlich des § 4 Abs. 4 Z 4 zweiter Satz der Bundesminister für wirtschaftliche Angelegenheiten,“
  * § 126 Z 2: „hinsichtlich des § 4 Abs. 4 Z 5 dritt- und vorletzter Satz der Bundesminister für Wissenschaft und Forschung,“
  * § 126 Z 3: „hinsichtlich des § 103 Abs. 4 zweiter Satz der Bundesminister für Wissenschaft und Forschung,“
  * § 126 Z 4: „hinsichtlich des § 106 der Bundesminister für Finanzen im Einvernehmen mit dem Bundesminister für Justiz,“
  * § 126 Z 5: „hinsichtlich des § 111 der jeweils in Betracht kommende Bundesminister,“
  * § 126 Z 6: „hinsichtlich der §§ 84 und 86 in der Fassung des Bundesgesetzes BGBl. I Nr. 132/2002 der Bundesminister für Finanzen im Einvernehmen mit dem Bundesminister für soziale Sicherheit und Generationen,“
  * § 126 Z 7: „hinsichtlich der übrigen Bestimmungen der Bundesminister für Finanzen“
  * § 126 Schlussteil: „betraut.“
* **§ 127 EStG 1988:**
  * § 127 Abs 1: „Die §§ 48 bis 61, 65 und 71 bis 75 sind für Lohnzahlungszeiträume, die nach dem 31. Dezember 1993 enden, nicht mehr anzuwenden.“
  * § 127 Abs 2: „Dem Arbeitgeber bis zum 31. Dezember 1993 vorgelegte Lohnsteuerkarten sind vom Arbeitgeber bis zum 31. Dezember 1998 aufzubewahren und in der Folge zu vernichten.“
  * § 127 Abs 3 Satz 1: „Wurde vom Arbeitgeber im Jahre 1993 auf Grund der Eintragung auf der Lohnsteuerkarte der Alleinverdiener- oder Alleinerzieherabsetzbetrag berücksichtigt, ist der Absetzbetrag vorerst ohne Erklärung gemäß § 129 bis längstens 31. Dezember 1994 weiter zu berücksichtigen.“
  * § 127 Abs 3 Satz 2: „Den Wegfall der Voraussetzungen für die Berücksichtigung des Alleinverdiener- oder des Alleinerzieherabsetzbetrages muß der Arbeitnehmer dem Arbeitgeber innerhalb eines Monats melden.“
  * § 127 Abs 3 Satz 3: „Ab dem Zeitpunkt der Meldung hat der Arbeitgeber den Alleinverdiener- oder den Alleinerzieherabsetzbetrag nicht mehr zu berücksichtigen.“
* **§ 130 EStG 1988:**
  * § 130: „§ 3 Abs. 1 Z 5 lit. d in der Fassung des Bundesgesetzes BGBl. Nr. 314/1994 tritt mit 1. Juli 1994 in Kraft.“
* **§ 131 EStG 1988:**
  * § 131: „§ 69 Abs. 4 in der Fassung des Bundesgesetzes BGBl. Nr. 417/1996 tritt mit 1. Juli 1996 in Kraft.“
* **§ 132 EStG 1988:**
  * § 132: „Die §§ 3 Abs. 1 Z 22 lit. a und 35 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 30/1998 treten mit 1. Jänner 1998 in Kraft.“
* **§ 133 EStG 1988:**
  * § 133: „§ 20 Abs. 1 Z 1, § 33 Abs. 4 Z 3 lit. a und c, § 33 Abs. 8, § 34 Abs. 7 Z 1 und 2, § 40, § 97 Abs. 4 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 79/1998 treten mit Ablauf des 31. Dezember 1998 in Kraft.“
* **§ 134 EStG 1988:**
  * § 134 Abs 1: „§ 3 Abs. 1 Z 5 lit. d tritt mit 28. Juni 2008 in Kraft.“
  * § 134 Abs 2: „§ 25 Abs. 1 Z 2 lit. e, § 69 Abs. 6 Z 1 und 2 und § 84 Abs. 1 Z 3 lit. b in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2008 treten mit 1. Juli 2008 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `EStG §124a` bis `EStG §134`, mit Text, erste 10 Treffer): für jeden dieser Paragraphen 0 Treffer. 0 Treffer heißt nur, dass unter dieser Norm im RIS
(Justiz) nichts verzeichnet ist; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist damit nicht geprüft. VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen, nicht entschieden:**

* **„mit Ablauf des 31. Dezember 1998“ (§ 133):** Das Inkrafttreten „mit Ablauf“ eines Tages kann als Beginn mit dem Ende dieses Tages oder als Beginn am folgenden Tag gelesen werden. Das Modell liest es
  als ersten Tag den 1. Jänner 1999 (`inKraftMitAblauf`): Am 31. Dezember 1998 selbst gelten die Bestimmungen noch nicht.
* **Zwei Inkrafttretensdaten für dieselbe Bestimmung (§ 130 und § 134 Abs 1):** § 3 Abs 1 Z 5 lit d tritt in der Fassung BGBl. Nr. 314/1994 am 1. Juli 1994 in Kraft (§ 130), nach § 134 Abs 1 am 28. Juni 2008 (ohne
  Fassungsangabe im Text). Der Text sagt nicht, ob es zwei aufeinanderfolgende Fassungen sind; das Modell führt beide Daten und entscheidet das nicht.
* **Lesart „Monat“ in § 127 Abs 3 Satz 2:** „innerhalb eines Monats“ rechnet das Modell mit `Datum.plusMonate` (gleicher Tag des Folgemonats, bei kürzerem Monat dessen letzter Tag); die Fristberechnung ist in den Grundlagen
  der Fristen nicht für Lohnsteuerverfahren geregelt.
* **Offenes Vernichtungsdatum (§ 127 Abs 2):** „in der Folge zu vernichten“ nennt kein Datum; das Modell sagt nur, dass nach Ablauf der Aufbewahrungsfrist vernichtet werden muss
  (`Aufbewahrung.nachFristZuVernichten`).
* **Ressortbezeichnungen (§ 126):** Der Text nennt Bundesminister mit ihren Ressortbezeichnungen aus der Zeit der Stammfassung und der Novelle 2002; wer heute zuständig ist, regelt nicht § 126 (nicht
  entschieden).

## Befunde

* **Anwendungsbeginn des Gesetzes (§ 125; `veranlagungAnzuwenden`, `lohnsteuerAnzuwenden`, `sonstigerAbzugAnzuwenden`):** Für die Veranlagung gilt das Gesetz erstmals für 1989, für den Lohnsteuerabzug für Lohnzahlungszeiträume,
  die nach dem 31. Dezember 1988 enden, beim sonstigen Steuerabzug für Zeiträume nach diesem Tag, vorbehaltlich § 123: Der Vorbehalt ist eine Wertung, offen bleibt offen (`sonstiger_abzug_vorbehalt`, `vorbehalt_monoton`).
* **Ende der Lohnsteuerkarte (§ 127 Abs 1; `lohnsteuerkarteEnde_grenzen`, `lohnsteuerkarte_stimmt_mit_jahresrechnung`):** Das Gesetz sagt „nach dem 31. Dezember 1993“; der 31. Dezember 1993 zählt noch, der 1. Jänner 1994 nicht. Die
  Tagesrechnung stimmt mit der Jahresrechnung von `LohnsteuerkarteGemeinde.anwendbar` überein, soweit der Beginn 1989 gilt.
* **Alleinverdienerabsetzbetrag 1994 (§ 127 Abs 3; `absetzbetragFolge_grenzen`):** Bis 31. Dezember 1994 ohne Erklärung weiter, ab dem Tag der Meldung nicht mehr; der Tag der Meldung selbst zählt nicht mehr.
* **Aufbewahrung (§ 127 Abs 2; `aufbewahrung_grenzen`):** Der 31. Dezember 1998 ist noch Aufbewahrungsfrist, ab 1. Jänner 1999 ist zu vernichten.
* **Anwendungsstichtage der Novelle 1996 (§ 124a; `bausparbeitrag_grenzen`, `z4_grenzen`):** Beiträge ab 1. Jänner 1996, Vorgänge ab 15. Februar 1996; ein vor dem 15. Februar 1996 nachweislich geschlossenes Rechtsgeschäft nimmt aus.
* **Inkrafttreten (§§ 130 bis 134; `inkrafttreten_grenzen`):** Jeweils beidseitig der Tag davor und der Tag des Inkrafttretens.
* **Vollziehung (§ 126; `vollziehung_je_stelle`):** Jede Stelle hat genau eine Zuständigkeit; was Z 1 bis 6 nicht nennen, fällt nach Z 7 an den Bundesminister für Finanzen.
* **Nicht-Leerheit:** `inkrafttreten_beispiel` und `absetzbetrag_beispiel` rechnen Fälle durch.

**Annahmen:** Alle Daten sind Kalendertage. Die Frage, ob ein Lohnzahlungszeitraum „endet“, ob etwas „nachweislich“ ist oder ob § 123 etwas „anderes“ ergibt, sind Tatsachen oder Wertungen als Eingaben. Die in
§ 124a genannten Bestimmungen (§§ 2, 4, 8, 12, 15, 18, 20, 24, 27, 28, 31, 37, 41, 97, 108) sind nur genannt, nicht nachgebaut; wo sie im Repository modelliert sind, steht das in den Modulen zu ihnen.

## Mutationstest

Lauf mit `tools/mutiere.py` am 15. Dezember 2026: 150 Mutanten, 136 gültig, 136 getötet, 0 überlebt, 14 ungültig (Fehler in einer Definition).

* **Satz ohne brechenden Mutanten, `vorbehalt_monoton`:** Er folgt unmittelbar aus `Wertung.nicht_mono` (Bibliothekssatz) und trägt allein nichts; die Absicherung des Vorbehalts steht in `sonstiger_abzug_vorbehalt`, den jeder Mutant von `vorbehaltParagraph123` bricht.
* **Definition ohne gültigen Mutanten, `vorbehaltParagraph123`:** Die Definition ist ein einziger Aufruf von `Wertung.nicht`; mutiert man ihn weg (`anderesAusParagraph123` unverändert), bricht `sonstiger_abzug_vorbehalt` (von Hand geprüft).
* **Überlebende:** keine.

## Nicht modelliert

* Zu § 124a Z 2: Aufzählung der Paragraphen, die erstmals bei der Veranlagung 1996 anzuwenden sind, ohne eigene Rechenregel; die Stichtagsregel (Veranlagung ab 1996) steht in `veranlagungAb1996`, die Inhalte der aufgezählten Paragraphen in deren eigenen Modulen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 124a bis 127 und 130 bis 134 EStG 1988 (Anwendungsbeginn, Inkrafttreten, Vollziehung) | `beginn1996_grenzen`, `sonstiger_abzug_grenze`, `vorbehalt_monoton`

namespace AustrianLawLean.EStG.Anwendungsbeginn

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.EStG.UebergangEinkuenfte

/-! ## § 125: Anwendungsbeginn des Gesetzes -/

/-- Eine Erhebungsform der Einkommensteuer für Zwecke der Anwendungsbeginne. -/
inductive Erhebung where
  /-- Die Einkommensteuer wird veranlagt, für das Kalenderjahr. -/
  | veranlagung (kalenderjahr : Nat)
  /-- Die Einkommensteuer (Lohnsteuer) wird durch Abzug eingehoben oder durch Jahresausgleich bzw. Arbeitnehmerveranlagung festgesetzt; der Lohnzahlungszeitraum endet am Tag. -/
  | lohnsteuerabzug (lohnzahlungszeitraumEnde : Datum)
  deriving DecidableEq, Repr

/-- Stichtagsregel für die Veranlagung: erstmals für das Kalenderjahr `veranlagungAb` anzuwenden; für frühere Jahre sagt die Anordnung nichts. -/
def veranlagungBeginn (veranlagungAb kalenderjahr : Nat) : Anordnung :=
  if veranlagungAb ≤ kalenderjahr then .angeordnet else .hierNichtGeregelt

/-- Stichtagsregel für den Lohnsteuerabzug: für Lohnzahlungszeiträume anzuwenden, die nach dem Tag `lohnEndeNach` enden; für frühere sagt die Anordnung nichts. -/
def lohnBeginn (lohnEndeNach lohnzahlungszeitraumEnde : Datum) : Anordnung :=
  if Datum.lt lohnEndeNach lohnzahlungszeitraumEnde then .angeordnet else .hierNichtGeregelt

/-- Gemeinsame Stichtagsregel je Erhebungsform (Veranlagung oder Lohnsteuerabzug). -/
def beginnAnzuwenden (veranlagungAb : Nat) (lohnEndeNach : Datum) : Erhebung → Anordnung
  | .veranlagung kj => veranlagungBeginn veranlagungAb kj
  | .lohnsteuerabzug ende => lohnBeginn lohnEndeNach ende

/-- § 125 Satz 1 und Z 1: Dieses Bundesgesetz ist anzuwenden, wenn die Einkommensteuer veranlagt wird, erstmalig bei der Veranlagung für das Kalenderjahr 1989.
    @key p125/t1/satz1
    @key p125/z1 -/
def veranlagungAnzuwenden (kalenderjahr : Nat) : Anordnung := veranlagungBeginn 1989 kalenderjahr

/-- § 125 Satz 1 und Z 2: Wenn die Einkommensteuer (Lohnsteuer) durch Abzug eingehoben oder durch Jahresausgleich festgesetzt wird, für Lohnzahlungszeiträume, die nach dem 31. Dezember 1988 enden.
    @key p125/z2 -/
def lohnsteuerAnzuwenden (lohnzahlungszeitraumEnde : Datum) : Anordnung := lohnBeginn ⟨1988, 12, 31⟩ lohnzahlungszeitraumEnde

/-- Der Vorbehalt in Z 3 („sofern sich aus § 123 nicht anderes ergibt“) als Wertung: Das Gesetz gilt, wenn § 123 nichts anderes ergibt. -/
def vorbehaltParagraph123 (anderesAusParagraph123 : Wertung) : Wertung := Wertung.nicht anderesAusParagraph123

/-- § 125 Satz 1 und Z 3: Beim Steuerabzug in sonstigen Fällen für Zeiträume nach dem 31. Dezember 1988, sofern sich aus § 123 nicht anderes ergibt. `some ja`: anzuwenden; `some nein`: § 123
    ergibt anderes; `some offen`: der Vorbehalt ist nicht entschieden; `none`: § 125 Z 3 sagt für Zeiträume bis 31. 12. 1988 nichts.
    @key p125/z3 -/
def sonstigerAbzugAnzuwenden (zeitraum : Datum) (anderesAusParagraph123 : Wertung) : Option Wertung :=
  if Datum.lt ⟨1988, 12, 31⟩ zeitraum then some (vorbehaltParagraph123 anderesAusParagraph123) else none

/-- Grenzfälle des Anwendungsbeginns beidseitig: Veranlagung 1988 nicht, 1989 ja; Lohnzahlungszeitraum endet am 31. 12. 1988 nicht, am 1. 1. 1989 ja. -/
theorem beginn1989_grenzen :
    veranlagungAnzuwenden 1988 = .hierNichtGeregelt ∧ veranlagungAnzuwenden 1989 = .angeordnet ∧
    lohnsteuerAnzuwenden ⟨1988, 12, 31⟩ = .hierNichtGeregelt ∧ lohnsteuerAnzuwenden ⟨1989, 1, 1⟩ = .angeordnet := by decide

/-- Der erste Tag des Zeitraums nach Z 3 ist der 1. 1. 1989 (der 31. 12. 1988 gehört nicht dazu). -/
theorem sonstiger_abzug_grenze :
    sonstigerAbzugAnzuwenden ⟨1989, 1, 1⟩ .nein = some .ja ∧ sonstigerAbzugAnzuwenden ⟨1988, 12, 31⟩ .ja = none ∧
    sonstigerAbzugAnzuwenden ⟨1988, 12, 30⟩ .offen = none := by decide

/-- Der Vorbehalt: Ergibt § 123 anderes, gilt das Gesetz nicht (`nein`); ergibt § 123 nichts anderes, gilt es (`ja`); offen bleibt offen; bis 31. 12. 1988 sagt Z 3 nichts. -/
theorem sonstiger_abzug_vorbehalt :
    sonstigerAbzugAnzuwenden ⟨1989, 6, 1⟩ .ja = some .nein ∧ sonstigerAbzugAnzuwenden ⟨1989, 6, 1⟩ .nein = some .ja ∧
    sonstigerAbzugAnzuwenden ⟨1989, 6, 1⟩ .offen = some .offen ∧ sonstigerAbzugAnzuwenden ⟨1988, 12, 31⟩ .nein = none := by decide

/-- Der Vorbehalt ist monoton: Eine Entscheidung der offenen Wertung verfeinert das Ergebnis. -/
theorem vorbehalt_monoton (a b : Wertung) (h : Wertung.Verfeinert a b) : Wertung.Verfeinert (vorbehaltParagraph123 a) (vorbehaltParagraph123 b) :=
  Wertung.nicht_mono h

/-! ## § 127: Ende der Lohnsteuerkarte -/

/-- § 127 Abs 1: Die §§ 48 bis 61, 65 und 71 bis 75 sind für Lohnzahlungszeiträume, die nach dem 31. Dezember 1993 enden, nicht mehr anzuwenden. `angeordnet` heißt hier: Die Nichtanwendung
    ist angeordnet; für Zeiträume, die bis 31. Dezember 1993 enden, sagt Abs 1 nichts.
    @key p127/abs1 -/
def lohnsteuerkarteNichtMehrAnzuwenden (lohnzahlungszeitraumEnde : Datum) : Anordnung :=
  if Datum.lt ⟨1993, 12, 31⟩ lohnzahlungszeitraumEnde then .angeordnet else .hierNichtGeregelt

/-- Grenzfälle: Ein Zeitraum, der am 31. 12. 1993 endet, zählt noch, der am 1. 1. 1994 endende nicht mehr. -/
theorem lohnsteuerkarteEnde_grenzen :
    lohnsteuerkarteNichtMehrAnzuwenden ⟨1993, 12, 31⟩ = .hierNichtGeregelt ∧ lohnsteuerkarteNichtMehrAnzuwenden ⟨1994, 1, 1⟩ = .angeordnet := by decide

/-- Die Tagesrechnung stimmt mit der Jahresrechnung von `LohnsteuerkarteGemeinde.anwendbar` überein: Für gültige Tage ab 1989 ist die Lohnsteuerkarte genau dann nicht mehr anzuwenden,
    wenn die Jahresrechnung (Beginn 1989) „nicht anwendbar“ sagt. -/
theorem lohnsteuerkarte_stimmt_mit_jahresrechnung (d : Datum) (hd : d.gueltig = true) (h89 : 1989 ≤ d.jahr) :
    lohnsteuerkarteNichtMehrAnzuwenden d = .angeordnet ↔ LohnsteuerkarteGemeinde.anwendbar (some 1989) d.jahr = false := by
  have h31 := Datum.tag_le_31 d hd
  have hm : d.monat ≤ 12 := by
    simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
    omega
  unfold lohnsteuerkarteNichtMehrAnzuwenden LohnsteuerkarteGemeinde.anwendbar LohnsteuerkarteGemeinde.letztesJahr Datum.lt
  by_cases h : d.jahr ≤ 1993
  · by_cases h2 : d.jahr < 1993
    · simp [h, h89]
      omega
    · have : d.jahr = 1993 := by omega
      simp [this]
      omega
  · have : 1993 < d.jahr := by omega
    simp [this, h]

/-- Letzter Tag der Aufbewahrung der bis 1993 vorgelegten Lohnsteuerkarten: 31. Dezember 1998 (§ 127 Abs 2). -/
def aufbewahrungEnde : Datum := ⟨1998, 12, 31⟩

/-- Pflicht zu den Lohnsteuerkarten nach § 127 Abs 2. -/
inductive Aufbewahrung where
  /-- Bis zum 31. Dezember 1998 aufzubewahren. -/
  | aufzubewahren
  /-- Nach Ablauf der Frist zu vernichten („in der Folge“; ein Datum nennt der Text nicht). -/
  | nachFristZuVernichten
  deriving DecidableEq, Repr

/-- § 127 Abs 2: Dem Arbeitgeber bis zum 31. Dezember 1993 vorgelegte Lohnsteuerkarten sind vom Arbeitgeber bis zum 31. Dezember 1998 aufzubewahren und in der Folge zu vernichten.
    @key p127/abs2 -/
def aufbewahrung (heute : Datum) : Aufbewahrung :=
  if Datum.le heute aufbewahrungEnde then .aufzubewahren else .nachFristZuVernichten

/-- Grenzfälle: Der 31. 12. 1998 ist noch Aufbewahrungsfrist, der 1. 1. 1999 nicht. -/
theorem aufbewahrung_grenzen :
    aufbewahrung ⟨1998, 12, 31⟩ = .aufzubewahren ∧ aufbewahrung ⟨1999, 1, 1⟩ = .nachFristZuVernichten ∧ aufbewahrung ⟨1994, 1, 1⟩ = .aufzubewahren := by decide

/-- Was der Arbeitgeber 1994 mit dem Alleinverdiener- oder Alleinerzieherabsetzbetrag tut (§ 127 Abs 3). -/
inductive Absetzbetragsfolge where
  /-- Satz 1: vorerst ohne Erklärung nach § 129 weiter zu berücksichtigen. -/
  | weiterOhneErklaerung
  /-- Satz 3: ab dem Zeitpunkt der Meldung nicht mehr zu berücksichtigen. -/
  | nichtMehr
  /-- Der Text sagt zu diesem Fall nichts (nach 1994 oder wenn 1993 nicht berücksichtigt wurde). -/
  | hierNichtGeregelt
  deriving DecidableEq, Repr

/-- § 127 Abs 3 Sätze 1 und 3: Wurde 1993 aufgrund der Eintragung auf der Lohnsteuerkarte der Alleinverdiener- oder Alleinerzieherabsetzbetrag berücksichtigt, ist er vorerst ohne
    Erklärung nach § 129 bis längstens 31. Dezember 1994 weiter zu berücksichtigen; ab dem Zeitpunkt der Meldung des Wegfalls nicht mehr.
    @key p127/abs3/satz1
    @key p127/abs3/satz3 -/
def absetzbetragFolge (imJahr1993Beruecksichtigt : Bool) (tag : Datum) (meldungWegfall : Option Datum) : Absetzbetragsfolge :=
  if !imJahr1993Beruecksichtigt || Datum.lt ⟨1994, 12, 31⟩ tag then .hierNichtGeregelt
  else match meldungWegfall with
    | some m => if Datum.le m tag then .nichtMehr else .weiterOhneErklaerung
    | none => .weiterOhneErklaerung

/-- § 127 Abs 3 Satz 2: Den Wegfall der Voraussetzungen muss der Arbeitnehmer dem Arbeitgeber innerhalb eines Monats melden (Annahme: bis zum gleichen Tag des Folgemonats, bei kürzerem
    Folgemonat dessen letzter Tag).
    @key p127/abs3/satz2 -/
def monatsfristEingehalten (wegfall meldung : Datum) : Bool := Datum.le meldung (Datum.plusMonate wegfall 1)

/-- Grenzfälle: Bis 31. 12. 1994 weiter, ab 1. 1. 1995 nichts geregelt; der Tag der Meldung zählt nicht mehr; ohne Berücksichtigung 1993 nichts geregelt; Meldefrist am gleichen Tag des Folgemonats
    noch rechtzeitig, einen Tag später nicht. -/
theorem absetzbetragFolge_grenzen :
    absetzbetragFolge true ⟨1994, 12, 31⟩ none = .weiterOhneErklaerung ∧ absetzbetragFolge true ⟨1995, 1, 1⟩ none = .hierNichtGeregelt ∧
    absetzbetragFolge true ⟨1994, 5, 10⟩ (some ⟨1994, 5, 10⟩) = .nichtMehr ∧ absetzbetragFolge true ⟨1994, 5, 9⟩ (some ⟨1994, 5, 10⟩) = .weiterOhneErklaerung ∧
    absetzbetragFolge false ⟨1994, 5, 9⟩ none = .hierNichtGeregelt ∧
    monatsfristEingehalten ⟨1994, 3, 15⟩ ⟨1994, 4, 15⟩ = true ∧ monatsfristEingehalten ⟨1994, 3, 15⟩ ⟨1994, 4, 16⟩ = false := by decide

/-- Nicht-Leerheit: Ein 1993 berücksichtigter Absetzbetrag wird im Februar 1994 ohne Erklärung weitergeführt, nach der Meldung im März nicht mehr, und die Meldung vom 10. März zum Wegfall am
    15. Februar war rechtzeitig. -/
theorem absetzbetrag_beispiel :
    absetzbetragFolge true ⟨1994, 2, 1⟩ (some ⟨1994, 3, 10⟩) = .weiterOhneErklaerung ∧ absetzbetragFolge true ⟨1994, 3, 31⟩ (some ⟨1994, 3, 10⟩) = .nichtMehr ∧
    monatsfristEingehalten ⟨1994, 2, 15⟩ ⟨1994, 3, 10⟩ = true := by decide

/-! ## § 124a: Anwendungsstichtage der Novelle 1996 -/

/-- Wie ein Rechtsgeschäft dem Vorgang zugrunde liegt (§ 124a Z 4 Satz 2). -/
inductive Rechtsgeschaeft where
  /-- Dem Vorgang liegt kein Rechtsgeschäft zugrunde. -/
  | keines
  /-- Das zugrunde liegende Rechtsgeschäft wurde am Tag abgeschlossen; `nachweislich`: Der Abschluss ist nachgewiesen (ein unbestimmter Begriff, daher eine Wertung; `offen`: nicht entschieden). -/
  | abgeschlossen (am : Datum) (nachweislich : Wertung)
  deriving DecidableEq, Repr

/-- § 124a Z 1: Die §§ 108 Abs 1 und 2 in der Fassung BGBl. Nr. 201/1996 gelten für Beiträge an Bausparkassen, die nach dem 31. Dezember 1995 geleistet werden, ausgenommen für Vertragsverhältnisse,
    die infolge Zeitablaufes vor dem 1. Juni 1996 enden (`vertragsendeInfolgeZeitablauf`).
    @key p124a/z1 -/
def bausparbeitragAnzuwenden (beitrag : Datum) (vertragsendeInfolgeZeitablauf : Option Datum) : Anordnung :=
  if Datum.lt ⟨1995, 12, 31⟩ beitrag &&
      !(match vertragsendeInfolgeZeitablauf with | some e => Datum.lt e ⟨1996, 6, 1⟩ | none => false)
  then .angeordnet else .hierNichtGeregelt

/-- Grenzfälle zu Z 1: Der 31. 12. 1995 zählt nicht, der 1. 1. 1996 ja; ein Vertrag, der am 31. 5. 1996 endet, ist ausgenommen, einer vom 1. 6. 1996 nicht. -/
theorem bausparbeitrag_grenzen :
    bausparbeitragAnzuwenden ⟨1995, 12, 31⟩ none = .hierNichtGeregelt ∧ bausparbeitragAnzuwenden ⟨1996, 1, 1⟩ none = .angeordnet ∧
    bausparbeitragAnzuwenden ⟨1996, 1, 1⟩ (some ⟨1996, 5, 31⟩) = .hierNichtGeregelt ∧ bausparbeitragAnzuwenden ⟨1996, 1, 1⟩ (some ⟨1996, 6, 1⟩) = .angeordnet := by decide

/-- § 124a Z 2: Die dort aufgezählten Bestimmungen in der Fassung BGBl. Nr. 201/1996 sind erstmalig bei der Veranlagung für das Kalenderjahr 1996 anzuwenden.
    @key p124a/z2 -/
def veranlagungAb1996 (kalenderjahr : Nat) : Anordnung := veranlagungBeginn 1996 kalenderjahr

/-- § 124a Z 3: Die dort genannten Bestimmungen sind, wenn die Einkommensteuer veranlagt wird, erstmalig bei der Veranlagung für 1996, wenn sie (als Lohnsteuer) durch Abzug eingehoben oder durch
    Arbeitnehmerveranlagung festgesetzt wird, für Lohnzahlungszeiträume anzuwenden, die nach dem 31. Dezember 1995 enden.
    @key p124a/z3 -/
def lohnOderVeranlagungAb1996 (e : Erhebung) : Anordnung := beginnAnzuwenden 1996 ⟨1995, 12, 31⟩ e

/-- § 124a Z 4 Sätze 1 und 2: § 24 Abs 4 und 6 und § 37 in der Fassung BGBl. Nr. 201/1996 sind erstmalig auf Vorgänge nach dem 14. Februar 1996 anzuwenden; liegt dem Vorgang ein Rechtsgeschäft
    zugrunde, sind sie noch nicht anzuwenden, wenn dieses nachweislich vor dem 15. Februar 1996 abgeschlossen worden ist.
    @key p124a/z4/satz1
    @key p124a/z4/satz2 -/
def z4Anzuwenden (vorgang : Datum) (rg : Rechtsgeschaeft) : Option Anordnung :=
  if !Datum.lt ⟨1996, 2, 14⟩ vorgang then some .hierNichtGeregelt
  else match rg with
    | .keines => some .angeordnet
    | .abgeschlossen am nachweislich =>
        if Datum.lt am ⟨1996, 2, 15⟩ then
          (match nachweislich with
            | Wertung.ja => some .hierNichtGeregelt
            | Wertung.nein => some .angeordnet
            | Wertung.offen => none)
        else some .angeordnet

/-- Grenzfälle zu Z 2 und Z 3 (1996): Veranlagung 1995 nicht, 1996 ja; Lohnzahlungszeitraum endet am 31. 12. 1995 nicht, am 1. 1. 1996 ja; beide Wege in Z 3 getrennt. -/
theorem beginn1996_grenzen :
    veranlagungAb1996 1995 = .hierNichtGeregelt ∧ veranlagungAb1996 1996 = .angeordnet ∧ veranlagungAb1996 1997 = .angeordnet ∧
    lohnOderVeranlagungAb1996 (.veranlagung 1995) = .hierNichtGeregelt ∧ lohnOderVeranlagungAb1996 (.veranlagung 1996) = .angeordnet ∧
    lohnOderVeranlagungAb1996 (.lohnsteuerabzug ⟨1995, 12, 31⟩) = .hierNichtGeregelt ∧ lohnOderVeranlagungAb1996 (.lohnsteuerabzug ⟨1996, 1, 1⟩) = .angeordnet ∧
    lohnOderVeranlagungAb1996 (.lohnsteuerabzug ⟨1995, 12, 30⟩) = .hierNichtGeregelt ∧ lohnOderVeranlagungAb1996 (.lohnsteuerabzug ⟨1996, 12, 31⟩) = .angeordnet := by decide

/-- Grenzfälle zu Z 4: Der Vorgang am 14. 2. 1996 zählt nicht, am 15. 2. ja; ein am 14. 2. nachweislich geschlossenes Rechtsgeschäft nimmt den späteren Vorgang aus, ein am 15. 2. geschlossenes nicht,
    ein nicht nachweislich am 14. 2. geschlossenes auch nicht; ist die Nachweislichkeit offen, ist das Ergebnis offen (`none`). -/
theorem z4_grenzen :
    z4Anzuwenden ⟨1996, 2, 14⟩ .keines = some .hierNichtGeregelt ∧ z4Anzuwenden ⟨1996, 2, 15⟩ .keines = some .angeordnet ∧
    z4Anzuwenden ⟨1996, 5, 1⟩ (.abgeschlossen ⟨1996, 2, 14⟩ .ja) = some .hierNichtGeregelt ∧ z4Anzuwenden ⟨1996, 5, 1⟩ (.abgeschlossen ⟨1996, 2, 15⟩ .ja) = some .angeordnet ∧
    z4Anzuwenden ⟨1996, 5, 1⟩ (.abgeschlossen ⟨1996, 2, 14⟩ .nein) = some .angeordnet ∧ z4Anzuwenden ⟨1996, 5, 1⟩ (.abgeschlossen ⟨1996, 2, 14⟩ .offen) = none ∧
    z4Anzuwenden ⟨1996, 5, 1⟩ (.abgeschlossen ⟨1996, 2, 15⟩ .offen) = some .angeordnet ∧ z4Anzuwenden ⟨1996, 2, 14⟩ (.abgeschlossen ⟨1996, 2, 14⟩ .offen) = some .hierNichtGeregelt := by decide

/-! ## §§ 130 bis 134: Inkrafttreten -/

/-- Eine Bestimmung ist in Kraft, wenn der Tag nicht vor dem Tag des Inkrafttretens liegt („tritt mit … in Kraft“). -/
def inKraft (beginn tag : Datum) : Bool := Datum.le beginn tag

/-- Tritt mit Ablauf eines Tages in Kraft: Erster Tag in Kraft ist der Folgetag. -/
def inKraftMitAblauf (letzterTagDavor tag : Datum) : Bool := Datum.lt letzterTagDavor tag

/-- § 130: § 3 Abs 1 Z 5 lit d in der Fassung BGBl. Nr. 314/1994 tritt mit 1. Juli 1994 in Kraft.
    @key p130/t1 -/
def beginn130 : Datum := ⟨1994, 7, 1⟩

/-- § 131: § 69 Abs 4 in der Fassung BGBl. Nr. 417/1996 tritt mit 1. Juli 1996 in Kraft.
    @key p131/t1 -/
def beginn131 : Datum := ⟨1996, 7, 1⟩

/-- § 132: Die §§ 3 Abs 1 Z 22 lit a und 35 Abs 2 in der Fassung BGBl. I Nr. 30/1998 treten mit 1. Jänner 1998 in Kraft.
    @key p132/t1 -/
def beginn132 : Datum := ⟨1998, 1, 1⟩

/-- § 133: Die dort genannten Bestimmungen in der Fassung BGBl. I Nr. 79/1998 treten mit Ablauf des 31. Dezember 1998 in Kraft: Letzter Tag davor ist der 31. 12. 1998.
    @key p133/t1 -/
def letzterTagVor133 : Datum := ⟨1998, 12, 31⟩

/-- § 134 Abs 1: § 3 Abs 1 Z 5 lit d tritt mit 28. Juni 2008 in Kraft.
    @key p134/abs1 -/
def beginn134Abs1 : Datum := ⟨2008, 6, 28⟩

/-- § 134 Abs 2: § 25 Abs 1 Z 2 lit e, § 69 Abs 6 Z 1 und 2 und § 84 Abs 1 Z 3 lit b in der Fassung BGBl. I Nr. 82/2008 treten mit 1. Juli 2008 in Kraft.
    @key p134/abs2 -/
def beginn134Abs2 : Datum := ⟨2008, 7, 1⟩

/-- Grenzfälle der Inkrafttretensanordnungen beidseitig: der Tag davor ist nicht, der Tag selbst ist in Kraft; bei § 133 „mit Ablauf“ erst der Folgetag. -/
theorem inkrafttreten_grenzen :
    inKraft beginn130 ⟨1994, 6, 30⟩ = false ∧ inKraft beginn130 ⟨1994, 7, 1⟩ = true ∧
    inKraft beginn131 ⟨1996, 6, 30⟩ = false ∧ inKraft beginn131 ⟨1996, 7, 1⟩ = true ∧
    inKraft beginn132 ⟨1997, 12, 31⟩ = false ∧ inKraft beginn132 ⟨1998, 1, 1⟩ = true ∧
    inKraftMitAblauf letzterTagVor133 ⟨1998, 12, 31⟩ = false ∧ inKraftMitAblauf letzterTagVor133 ⟨1999, 1, 1⟩ = true ∧
    inKraft beginn134Abs1 ⟨2008, 6, 27⟩ = false ∧ inKraft beginn134Abs1 ⟨2008, 6, 28⟩ = true ∧
    inKraft beginn134Abs2 ⟨2008, 6, 30⟩ = false ∧ inKraft beginn134Abs2 ⟨2008, 7, 1⟩ = true := by decide

/-- Nicht-Leerheit: Am 15. Mai 1998 ist § 132 in Kraft, § 133 noch nicht. -/
theorem inkrafttreten_beispiel : inKraft beginn132 ⟨1998, 5, 15⟩ = true ∧ inKraftMitAblauf letzterTagVor133 ⟨1998, 5, 15⟩ = false := by decide

/-! ## § 126: Vollziehung -/

/-- Die Bundesminister nach den Bezeichnungen in § 126. -/
inductive Ressort where
  /-- Bundesminister für wirtschaftliche Angelegenheiten. -/
  | wirtschaft
  /-- Bundesminister für Wissenschaft und Forschung. -/
  | wissenschaftForschung
  /-- Bundesminister für Finanzen. -/
  | finanzen
  /-- Bundesminister für Justiz. -/
  | justiz
  /-- Bundesminister für soziale Sicherheit und Generationen. -/
  | sozialeSicherheit
  deriving DecidableEq, Repr

/-- Wer eine Bestimmung vollzieht. -/
inductive Zustaendigkeit where
  /-- Ein Bundesminister allein. -/
  | allein (r : Ressort)
  /-- Der erste Bundesminister im Einvernehmen mit dem zweiten. -/
  | einvernehmen (r1 r2 : Ressort)
  /-- „Der jeweils in Betracht kommende Bundesminister“. -/
  | jeweilsInBetrachtKommend
  deriving DecidableEq, Repr

/-- Die Stellen des Gesetzes, die § 126 Z 1 bis 7 einzeln nennt. -/
inductive Stelle where
  /-- Z 1: § 4 Abs 4 Z 4 zweiter Satz. -/
  | paragraph4Abs4Z4Satz2
  /-- Z 2: § 4 Abs 4 Z 5 dritt- und vorletzter Satz. -/
  | paragraph4Abs4Z5
  /-- Z 3: § 103 Abs 4 zweiter Satz. -/
  | paragraph103Abs4Satz2
  /-- Z 4: § 106. -/
  | paragraph106
  /-- Z 5: § 111. -/
  | paragraph111
  /-- Z 6: §§ 84 und 86 in der Fassung BGBl. I Nr. 132/2002. -/
  | paragraph84Und86
  /-- Z 7: alle übrigen Bestimmungen. -/
  | uebrige
  deriving DecidableEq, Repr

/-- § 126 Z 1 bis 7: Mit der Vollziehung des Gesetzes sind betraut: für § 4 Abs 4 Z 4 zweiter Satz der Bundesminister für wirtschaftliche Angelegenheiten; für § 4 Abs 4 Z 5 dritt- und vorletzten Satz
    und § 103 Abs 4 zweiter Satz der Bundesminister für Wissenschaft und Forschung; für § 106 der Bundesminister für Finanzen im Einvernehmen mit dem Bundesminister für Justiz; für § 111 der jeweils in
    Betracht kommende Bundesminister; für §§ 84 und 86 in der Fassung 132/2002 der Bundesminister für Finanzen im Einvernehmen mit dem Bundesminister für soziale Sicherheit und Generationen; für die
    übrigen der Bundesminister für Finanzen.
    @key p126/t1/satz1
    @key p126/z1
    @key p126/z2
    @key p126/z3
    @key p126/z4
    @key p126/z5
    @key p126/z6
    @key p126/z7
    @key p126/s1 -/
def vollziehung : Stelle → Zustaendigkeit
  | .paragraph4Abs4Z4Satz2 => .allein .wirtschaft
  | .paragraph4Abs4Z5 => .allein .wissenschaftForschung
  | .paragraph103Abs4Satz2 => .allein .wissenschaftForschung
  | .paragraph106 => .einvernehmen .finanzen .justiz
  | .paragraph111 => .jeweilsInBetrachtKommend
  | .paragraph84Und86 => .einvernehmen .finanzen .sozialeSicherheit
  | .uebrige => .allein .finanzen

/-- Befund: Jede Stelle hat genau eine Zuständigkeit; die Stellen der Z 1 bis 6 weichen vom Regelfall der Z 7 ab (alles andere: Bundesminister für Finanzen). -/
theorem vollziehung_je_stelle :
    vollziehung .uebrige = .allein .finanzen ∧ vollziehung .paragraph106 = .einvernehmen .finanzen .justiz ∧
    vollziehung .paragraph84Und86 = .einvernehmen .finanzen .sozialeSicherheit ∧ vollziehung .paragraph111 = .jeweilsInBetrachtKommend ∧
    vollziehung .paragraph4Abs4Z4Satz2 = .allein .wirtschaft ∧ vollziehung .paragraph4Abs4Z5 = .allein .wissenschaftForschung ∧
    vollziehung .paragraph103Abs4Satz2 = .allein .wissenschaftForschung ∧
    (∀ s : Stelle, s ≠ .uebrige → vollziehung s ≠ .allein .finanzen) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, ?_⟩
  intro s hs
  cases s <;> simp [vollziehung] at hs ⊢

end AustrianLawLean.EStG.Anwendungsbeginn
