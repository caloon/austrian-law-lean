import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Hoechstdauer

/-!
# Vorarlberger Jagdgesetz 1988: Jagdkarte, Gästejagdkarte und jagdliche Verlässlichkeit (§§ 24, 25, 26)

Fassung: RIS, Landesrecht Vorarlberg, geltende Fassung am 15. Dezember 2026. Jagdgesetz (Vorarlberg, 1988),
Gesetzesnummer 20000567, StF LGBl. Nr. 32/1988; zuletzt geändert durch LGBl. Nr. 24/2026. Dokumentnummern der
Einzelbestimmungen (RIS, Liste vom 15. 12. 2026): § 24 `LVB40007394` (01.10.2008; Fußnote in der Gesamtfassung: „Fassung LGBl.Nr.
67/1993, 54/2008“; die Novelle LGBl. Nr. 24/2026 betrifft § 23, nicht § 24), § 25 `LVB40041909` (08.12.2021), § 26 `LVB40042188` (01.07.2022).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 24 Abs 2:** „Eine Jagdkarte kann nur erlangen, wer die jagdliche Eignung (§ 25) und die jagdliche Verlässlichkeit (§ 26)
  besitzt und für die Dauer der Gültigkeit der Jagdkarte eine Jagdhaftpflichtversicherung abgeschlossen hat (Abs. 4). Die
  Jagdkarte ist für mindestens ein, höchstens aber für sechs Jagdjahre auszustellen. Sie gilt für das ganze Land.“
* **§ 24 Abs 3:** „Eine Gästejagdkarte kann nur erlangen, wer die jagdliche Verlässlichkeit (§ 26) besitzt und für die
  Geltungsdauer der Gästejagdkarte eine Jagdhaftpflichtversicherung abgeschlossen hat (Abs. 4). Die Gästejagdkarte darf nur
  im Rahmen einer gemäß § 23 erteilten Jagderlaubnis für bestimmte Jagdgebiete eines Verwaltungsbezirks auf die Dauer von
  höchstens einer Woche ausgestellt werden. Für dieselbe Person darf höchstens dreimal im Jagdjahr eine Gästejagdkarte
  ausgestellt werden.“
* **§ 24 Abs 5 (Satz 1):** „Die Behörde darf die Jagdkarte oder die Gästejagdkarte der antragstellenden Person nur aushändigen,
  wenn sie gleichzeitig die Entrichtung des Jagdförderungsbeitrages nachweist.“
* **§ 24 Abs 6:** „Die Behörde hat die Jagdkarte oder Gästejagdkarte mit Bescheid zu versagen oder zu entziehen, wenn die
  Voraussetzungen gemäß Abs. 2 oder 3 nicht erfüllt sind.“
* **§ 25 Abs 1:** „Als jagdlich geeignet gilt, wer die Jagdprüfung (Abs. 3 und 4) erfolgreich abgelegt hat.“
* **§ 26 (Einleitung und lit a):** „Die jagdliche Verlässlichkeit mangelt Personen, a) die das 18. Lebensjahr noch nicht
  vollendet haben,“
* **§ 26 lit b:** „die aus Gründen der Gesundheit oder einer sonstigen Beeinträchtigung nicht geeignet sind, ein Jagdgewehr
  sicher zu führen,“
* **§ 26 lit c (Auszug):** „die wegen eines Verbrechens, eines Vergehens gegen die Freiheit oder Leib und Leben, welches unter
  Gebrauch von Schusswaffen, Munition oder anderen Explosivstoffen begangen wurde, wegen Diebstahls, Veruntreuung,
  Unterschlagung, Eingriffs in fremdes Jagd- oder Fischereirecht, Tierquälerei, Betruges, Untreue oder Hehlerei zu einer
  Freiheitsstrafe oder einer Geldstrafe von mehr als 180 Tagessätzen verurteilt sind,“
* **§ 26 lit d:** „gegen die ein rechtskräftiges Waffenverbot besteht oder“
* **§ 26 lit e:** „die wegen einer vorsätzlich begangenen Übertretung oder in den letzten fünf Jahren mehr als zweimal wegen
  fahrlässig begangener Übertretungen dieses Gesetzes, die auch ein Jagdgast begehen kann, oder des Tierschutzgesetzes bestraft
  worden sind.“
* **§ 26 Abs 3:** „Umstände gemäß Abs. 1 lit. c schließen die jagdliche Verlässlichkeit für höchstens zehn Jahre, Umstände gemäß
  Abs. 1 lit. e für höchstens fünf Jahre ab Rechtskraft des Urteils oder des Straferkenntnisses aus. Die Behörde hat im Bescheid
  über die Versagung oder Entziehung der Jagdkarte wegen eines solchen Umstandes den Zeitpunkt festzusetzen, bis zu welchem die
  jagdliche Verlässlichkeit ausgeschlossen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: RIS-Suche nach „Jagdkarte Vorarlberg“, Vwgh (15. 12. 2026); zwei Treffer, beide gelesen.
* **VwGH 99/03/0046** (Erkenntnis 26. 5. 1999, Rechtssatz): Die Maßnahme der Entziehung einer Jagdkarte nach § 24 Abs 5 Vlbg JagdG 1988
  (damalige Absatzzählung; die Versagung und Entziehung steht heute in § 24 Abs 6) laut ECLI:AT:VWGH:1999:1999030046.X03 »stellt keine Strafe, sondern eine Administrativentscheidung dar«. Das ist ein Rechtsprechungssatz zur Einordnung, nicht zum Wortlaut; im Modell zeigt er, dass die Entziehung (`jagdkarteEntziehen`) denselben Voraussetzungen folgt wie die
  Versagung und keine zusätzliche Strafe verlangt. Die Dauer des Ausschlusses folgt nicht aus ihm, sondern aus § 26 Abs 3.
  Der Treffer 92/03/0238 betrifft § 64 AVG und ist hier nicht einschlägig.

## Befunde

* **Unter 18 gibt es keine Verlässlichkeit, also weder Jagdkarte noch Gästejagdkarte (`unter_18_nein`, `gast_unter_18_nein`):** Die Altersgrenze hängt
  an § 26 lit a, nicht an der Eignung; auch mit bestandener Jagdprüfung scheidet die Karte aus.
* **Die Verlässlichkeit ist eine Wertung nur bei der Gesundheit (`gesundheit_offen_offen`):** Die übrigen Tatbestände des § 26
  sind Tatsachen; die Gesundheit (lit b) bleibt `offen`, wenn niemand sie entscheidet, und lässt die Karte dann offen.
* **„Höchstens zehn“ und „höchstens fünf Jahre“ sind Obergrenzen, keine Dauern (`verurteilt_ohne_festsetzung_offen`, `lit_e_ohne_festsetzung_offen`, `frist_abgelaufen_ja`):**
  § 26 Abs 3 sagt, die Umstände nach lit c und lit e schließen die Verlässlichkeit „für höchstens zehn Jahre“ bzw. „höchstens fünf Jahre“ aus; die
  Behörde setzt im Bescheid fest, bis wann (Satz 2). Das Modell nimmt die festgesetzte Dauer als Eingabe (`Lauf`): Ab der Obergrenze mangelt die
  Verlässlichkeit nicht mehr (`frist_abgelaufen_ja`, `verlaesslichkeit_nach_obergrenze`), davor entscheidet die festgesetzte Dauer, und ohne sie ist die Antwort
  `offen`, nicht „mangelt“ (`verurteilt_ohne_festsetzung_offen`). Eine Untergrenze nennt § 26 nicht.
* **Ein feststehender Mangel schlägt offene Wertung (`verurteilt_schlaegt_offen`, `waffenverbot_nein`):** Eine rechtskräftige
  Verurteilung nach lit c innerhalb der festgesetzten Dauer oder ein Waffenverbot nach lit d verweigert, auch wenn die
  Gesundheit offen ist (`waffenverbot_schlaegt_offen`).
* **Lit e hat zwei Alternativen (`lit_e_vorsatz_nein`, `lit_e_fahrlaessig_nein`):** Die vorsätzliche Übertretung und die mehr als zweimalige fahrlässige
  in den letzten fünf Jahren sind getrennte Tatsachen mit je eigenem Lauf; jede genügt für sich.
* **Die Entziehung folgt der Versagung (`entziehen_wie_versagen`):** § 24 Abs 6 versagt und entzieht die Karte aus demselben Grund (Abs 2 oder 3 nicht erfüllt).
* **Die Gästejagdkarte: höchstens eine Woche, höchstens dreimal im Jagdjahr, nur mit Jagderlaubnis (`gast_dauer_zulaessig`,
  `gast_vierte_nein`, `gast_ohne_jagderlaubnis_nein`):** Die vierte Gästejagdkarte im selben Jagdjahr und eine Karte ohne
  Jagderlaubnis nach § 23 scheiden aus; die Karte darf höchstens eine Woche gelten (`gastDauerZulaessig`), die Jagdkarte
ein bis sechs Jagdjahre (`jagdkarteDauerZulaessig`).

**Annahmen:** Tatsachen sind Pflichtfelder (keine Voreinstellung). Die Gesundheit (lit b) ist eine Wertung, die der Aufrufer
entscheidet. Die Häufigkeit (lit e: „in den letzten fünf Jahren mehr als zweimal“) gibt der Aufrufer als Tatsache ein. Die Fristen nach lit c und lit e
sind Läufe (`Lauf`): Die vollendeten Monate seit Rechtskraft des Urteils oder Straferkenntnisses und, wenn bekannt, die im Bescheid festgesetzte
Dauer (§ 26 Abs 3 Satz 2) gibt der Aufrufer ein; das Modell rechnet kein Datum. Eine festgesetzte Dauer über der Obergrenze zählt als Obergrenze. Die
Eignung nach § 25 Abs 2 (anderes Land, EU-Ausbildung) ist als Tatsache „eignung“ übernommen. Die Jagderlaubnis nach § 23 und die
Zahl der im Jagdjahr schon ausgestellten Gästejagdkarten sind Tatsachen.

## Nicht modelliert

* § 23 (Jagdgäste, Jagderlaubnis; nur als Tatsache `jagderlaubnis`), § 24 Abs 3 letzter Satz (Jagen nur in Begleitung) und § 24 Abs 4 (Jagdhaftpflichtversicherung im Einzelnen, Mindestversicherungssummen).
* Die Entziehung der Gästejagdkarte ist nur mit Verlässlichkeit und Haftpflicht modelliert (`gaestejagdkarteEntziehen`); ob Jagderlaubnis und Zahl der Karten sie tragen, nicht.
* § 24 Abs 7 und 8 (Mitführen, Mitteilung an andere Länder) und § 25 Abs 3 bis 10 (Jagdprüfungskommission, Wiederholung, Verordnung).
* Die Entziehung im Verfahren (Bescheid, Rückgabe) und die Bemessung des Zeitpunkts im Bescheid (§ 26 Abs 3 Satz 2). Die festgesetzte Dauer
  gibt der Aufrufer als Eingabe an (`Lauf`).
* § 26 Abs 2 (Übertretungen jagdrechtlicher Bestimmungen eines anderen Bundeslandes oder des Auslands, die zur Versagung oder zum Entzug geführt
  haben, zählen für lit e wie Übertretungen dieses Gesetzes): Ob eine solche Übertretung vorliegt, gibt der Aufrufer in `vorsatzUebertretung` und
  `mehrfachFahrlaessig` ein; das Modell prüft das nicht.
* § 26 Abs 4 bis 6 (Nachweise zur Verlässlichkeit: ärztliches Zeugnis, Strafregisterbescheinigung, Erklärung der Jagdgäste).
* § 26 lit e im Einzelnen (die Zählung der Fahrlässigkeitsübertretungen) und § 24 Abs 5 (Jagdförderungsbeitrag, Tatsache
  `beitragEntrichtet`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 25, 26 Vorarlberger Jagdgesetz 1988: jagdliche Verlässlichkeit (unter 18 mangelt sie; lit c und lit e höchstens zehn bzw. fünf Jahre, von der Behörde festgesetzt), Jagdkarte 1 bis 6 Jagdjahre, Gästejagdkarte eine Woche, Entziehung; VwGH 99/03/0046 | `unter_18_nein`, `grenze_achtzehn`, `gesundheit_offen_offen`, `verurteilt_schlaegt_offen`, `verurteilt_ohne_festsetzung_offen`, `gast_dauer_zulaessig`

namespace AustrianLawLean.VbgJagdG.Jagdkarte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Hoechstdauer

/-- § 26 lit a: Verlässlichkeit mangelt bis zur Vollendung des 18. Lebensjahres. -/
def volljaehrigkeitJagd : Nat := 18

/-- § 24 Abs 2: kleinste Gültigkeit einer Jagdkarte in Jagdjahren. -/
def jahreMin : Nat := 1

/-- § 24 Abs 2: größte Gültigkeit einer Jagdkarte in Jagdjahren. -/
def jahreMax : Nat := 6

/-- § 24 Abs 3: größte Geltungsdauer einer Gästejagdkarte in Tagen (eine Woche). -/
def gastMaxTage : Nat := 7

/-- § 26 Abs 3 und Abs 1 lit c: Spanne, für die Umstände nach lit c die Verlässlichkeit ausschließen (höchstens zehn Jahre ab Rechtskraft des
    Urteils; eine Untergrenze nennt das Gesetz nicht). Die Dauer innerhalb der Spanne setzt die Behörde im Bescheid fest. -/
def spanneLitC : Spanne := Spanne.jahre 0 10

/-- § 26 Abs 3 und Abs 1 lit e: Spanne, für die Umstände nach lit e die Verlässlichkeit ausschließen (höchstens fünf Jahre ab Rechtskraft des
    Straferkenntnisses). Die Dauer innerhalb der Spanne setzt die Behörde im Bescheid fest. -/
def spanneLitE : Spanne := Spanne.jahre 0 5

/-- § 24 Abs 3: höchstens so viele Gästejagdkarten je Person und Jagdjahr. -/
def gastMaxProJahr : Nat := 3

/-- Die Tatsachen und Wertungen über eine Bewerberin oder einen Bewerber. Jedes Feld ist Pflicht, ohne Voreinstellung. -/
structure Bewerber where
  /-- Vollendete Lebensjahre. -/
  lebensjahre : Nat
  /-- § 25: jagdliche Eignung (Jagdprüfung oder Anerkennung nach § 25 Abs 2). -/
  eignung : Bool
  /-- § 24 Abs 2 und 3: Jagdhaftpflichtversicherung für die Dauer der Gültigkeit abgeschlossen (Abs 4). -/
  haftpflicht : Bool
  /-- § 24 Abs 5: Jagdförderungsbeitrag entrichtet. -/
  beitragEntrichtet : Bool
  /-- § 26 lit b: aus Gründen der Gesundheit oder einer sonstigen Beeinträchtigung nicht geeignet, ein Jagdgewehr sicher zu
      führen (Wertung). -/
  gesundheitMangel : Wertung
  /-- § 26 lit c: `none`, wenn keine Verurteilung wegen der dort genannten Taten zu Freiheits- oder Geldstrafe über 180 Tagessätzen
      vorliegt; sonst der Lauf (§ 26 Abs 3: höchstens zehn Jahre ab Rechtskraft des Urteils, die Dauer setzt die Behörde im Bescheid fest):
      vollendete Monate seit Rechtskraft und die festgesetzte Dauer, falls bekannt. -/
  schwerVerurteilt : Option Lauf
  /-- § 26 lit d: rechtskräftiges Waffenverbot. -/
  waffenverbotRechtskraeftig : Bool
  /-- § 26 lit e, erster Teil: `none`, wenn keine Bestrafung wegen einer vorsätzlich begangenen Übertretung (dieses Gesetzes, auch eines anderen
      Bundeslandes oder des Auslands nach Abs 2, oder des Tierschutzgesetzes) vorliegt; sonst der Lauf (§ 26 Abs 3: höchstens fünf Jahre ab
      Rechtskraft des Straferkenntnisses, die Dauer setzt die Behörde im Bescheid fest). -/
  vorsatzUebertretung : Option Lauf
  /-- § 26 lit e, zweiter Teil: `none`, wenn nicht in den letzten fünf Jahren mehr als zweimal wegen fahrlässiger Übertretung bestraft; sonst der
      Lauf ab Rechtskraft des letzten Straferkenntnisses (wie bei `vorsatzUebertretung`). -/
  mehrfachFahrlaessig : Option Lauf
  /-- § 24 Abs 3 Satz 2 (nur Gästejagdkarte): eine Jagderlaubnis nach § 23 für bestimmte Jagdgebiete liegt vor. -/
  jagderlaubnis : Bool
  /-- § 24 Abs 3 Satz 3 (nur Gästejagdkarte): so viele Gästejagdkarten wurden dieser Person im laufenden Jagdjahr schon ausgestellt. -/
  gastkartenImJagdjahr : Nat
  deriving Repr

/-- § 26 lit e: Die Verlässlichkeit mangelt wegen einer vorsätzlichen oder mehrfach fahrlässigen Übertretung, soweit die Dauer (höchstens
    fünf Jahre, von der Behörde festgesetzt) reicht; jede der beiden Alternativen genügt. -/
def litE (b : Bewerber) : Wertung :=
  oder (spanneLitE.wirktBei b.vorsatzUebertretung) (spanneLitE.wirktBei b.mehrfachFahrlaessig)

/-- § 26: Die jagdliche Verlässlichkeit mangelt (`ja`), fehlt nicht (`nein`) oder ist offen (lit b, und lit c und lit e zwischen Beginn und
    Obergrenze, solange die Behörde keine Dauer festgesetzt hat). -/
def verlaesslichkeitMangelt (b : Bewerber) : Wertung :=
  oder (ofBool (b.lebensjahre < volljaehrigkeitJagd || b.waffenverbotRechtskraeftig))
    (oder (spanneLitC.wirktBei b.schwerVerurteilt) (oder (litE b) b.gesundheitMangel))

/-- § 24 Abs 2: Die Jagdkarte darf ausgestellt werden (`ja`), darf nicht (`nein`) oder ist offen. Feststehende
    Voraussetzungen (Eignung, Haftpflicht, Beitrag) schlagen die offene Wertung. -/
def jagdkarte (b : Bewerber) : Wertung :=
  und (ofBool (b.eignung && b.haftpflicht && b.beitragEntrichtet)) (nicht (verlaesslichkeitMangelt b))

/-- § 24 Abs 3 und 5: Die Gästejagdkarte braucht Verlässlichkeit, Haftpflicht, den Jagdförderungsbeitrag und eine Jagderlaubnis
    nach § 23 (Satz 2), keine Jagdprüfung; im Jagdjahr dürfen vorher höchstens zwei ausgestellt worden sein (Satz 3: höchstens dreimal). -/
def gaestejagdkarte (b : Bewerber) : Wertung :=
  und (ofBool (b.haftpflicht && b.beitragEntrichtet && b.jagderlaubnis && decide (b.gastkartenImJagdjahr < gastMaxProJahr)))
    (nicht (verlaesslichkeitMangelt b))

/-- § 24 Abs 6: Die Jagdkarte ist zu entziehen (`ja`), wenn die Voraussetzungen nach Abs 2 (Eignung, Verlässlichkeit, Haftpflicht) nicht (mehr)
    erfüllt sind, nicht zu entziehen (`nein`), wenn sie erfüllt sind, sonst `offen`. Der Jagdförderungsbeitrag (Abs 5, Aushändigung) gehört nicht
    zu den Voraussetzungen des Abs 2; sein Fehlen führt nach Abs 5 zur Zurückweisung des Antrags, nicht zur Entziehung nach Abs 6. Die Entziehung
    ist keine Strafe (VwGH 99/03/0046). -/
def jagdkarteEntziehen (b : Bewerber) : Wertung :=
  nicht (und (ofBool (b.eignung && b.haftpflicht)) (nicht (verlaesslichkeitMangelt b)))

/-- § 24 Abs 6 mit Abs 3: Die Gästejagdkarte ist zu entziehen, wenn die Voraussetzungen nach Abs 3 (Verlässlichkeit, Haftpflicht) nicht (mehr) erfüllt
    sind. Jagderlaubnis und Zahl der Karten im Jagdjahr (Abs 3 Satz 2 und 3) betreffen die Ausstellung; ob sie die Entziehung tragen, sagt Abs 6 nicht
    ausdrücklich und ist hier nicht modelliert; der Beitrag (Abs 5) gehört nicht dazu. -/
def gaestejagdkarteEntziehen (b : Bewerber) : Wertung :=
  nicht (und (ofBool b.haftpflicht) (nicht (verlaesslichkeitMangelt b)))

/-- § 24 Abs 2: Die Gültigkeit einer auszustellenden Jagdkarte ist zulässig, wenn sie ein bis sechs Jagdjahre beträgt. -/
def jagdkarteDauerZulaessig (jagdjahre : Nat) : Bool := jahreMin ≤ jagdjahre && jagdjahre ≤ jahreMax

/-- § 24 Abs 3: Die Geltungsdauer einer auszustellenden Gästejagdkarte ist zulässig, wenn sie höchstens eine Woche (sieben Tage) beträgt
    (und mindestens einen Tag, sonst gibt es keine Karte). -/
def gastDauerZulaessig (tage : Nat) : Bool := 1 ≤ tage && tage ≤ gastMaxTage

/-- Musterperson: erwachsen, geeignet, versichert, Beitrag bezahlt, kein Mangel, Gesundheit `nein` (keine Beeinträchtigung);
    Jagderlaubnis vorhanden, im Jagdjahr noch keine Gästejagdkarte. -/
def beispiel (lebensjahre : Nat) : Bewerber where
  lebensjahre := lebensjahre
  eignung := true
  haftpflicht := true
  beitragEntrichtet := true
  gesundheitMangel := nein
  schwerVerurteilt := none
  waffenverbotRechtskraeftig := false
  vorsatzUebertretung := none
  mehrfachFahrlaessig := none
  jagderlaubnis := true
  gastkartenImJagdjahr := 0

/-- § 26 lit a: Unter 18 mangelt die Verlässlichkeit; die Jagdkarte scheidet aus, auch mit bestandener Prüfung. -/
theorem unter_18_nein (b : Bewerber) (h : b.lebensjahre < 18) : jagdkarte b = nein := by
  have hm : verlaesslichkeitMangelt b = ja := by
    unfold verlaesslichkeitMangelt volljaehrigkeitJagd
    have h18 : b.lebensjahre < 18 := h
    simp [h18, ofBool, oder]
  unfold jagdkarte
  rw [hm]
  cases (b.eignung && b.haftpflicht && b.beitragEntrichtet) <;> rfl

/-- § 26 lit a an der Grenze: 17 Jahre nein, 18 Jahre ja (alles andere erfüllt). -/
theorem grenze_achtzehn : jagdkarte (beispiel 17) = nein ∧ jagdkarte (beispiel 18) = ja := by
  decide

/-- § 26 lit a gilt auch für die Gästejagdkarte. -/
theorem gast_unter_18_nein (b : Bewerber) (h : b.lebensjahre < 18) : gaestejagdkarte b = nein := by
  have hm : verlaesslichkeitMangelt b = ja := by
    unfold verlaesslichkeitMangelt volljaehrigkeitJagd
    simp [h, ofBool, oder]
  unfold gaestejagdkarte
  rw [hm]
  cases (b.haftpflicht && b.beitragEntrichtet && b.jagderlaubnis && decide (b.gastkartenImJagdjahr < gastMaxProJahr)) <;> rfl

/-- § 26 lit b: Eine offene Gesundheitsfrage lässt die Karte offen. -/
theorem gesundheit_offen_offen : jagdkarte { beispiel 30 with gesundheitMangel := offen } = offen := by
  decide

/-- § 26 lit c, Abs 3: Eine Verurteilung innerhalb der festgesetzten Dauer (60 von 96 Monaten) verweigert die Karte, auch wenn die Gesundheit offen ist. -/
theorem verurteilt_schlaegt_offen :
    jagdkarte { beispiel 30 with schwerVerurteilt := some (Lauf.mit 60 96), gesundheitMangel := offen } = nein := by
  decide

/-- § 26 Abs 3: „Höchstens zehn Jahre“ ist eine Obergrenze. Ohne festgesetzte Dauer ist die Antwort innerhalb der zehn Jahre `offen`
    (Beispiel: nach fünf Jahren), nicht `nein`; nach zehn Jahren (120 Monate) mangelt die Verlässlichkeit nicht mehr. -/
theorem verurteilt_ohne_festsetzung_offen :
    jagdkarte { beispiel 30 with schwerVerurteilt := some (Lauf.ohne 60) } = offen ∧
    jagdkarte { beispiel 30 with schwerVerurteilt := some (Lauf.ohne 119) } = offen ∧
    jagdkarte { beispiel 30 with schwerVerurteilt := some (Lauf.ohne 120) } = ja := by
  decide

/-- § 26 Abs 3: Nach Ablauf der zehn Jahre verweigert die Verurteilung nicht mehr (Beispiel 30 Jahre, Gesundheit unbedenklich); ebenso
    nach der festgesetzten Dauer. -/
theorem frist_abgelaufen_ja :
    jagdkarte { beispiel 30 with schwerVerurteilt := some (Lauf.mit 96 96) } = ja ∧
    jagdkarte { beispiel 30 with schwerVerurteilt := some (Lauf.mit 95 96) } = nein := by
  decide

/-- § 26 Abs 3: Die Verlässlichkeit mangelt wegen Umständen nach lit c höchstens zehn Jahre, wie auch die Behörde die Dauer festsetzt
    (jeder Lauf mit 120 vollendeten Monaten oder mehr: kein Mangel). -/
theorem verlaesslichkeit_nach_obergrenze (l : Lauf) (h : 120 ≤ l.vergangen) :
    jagdkarte { beispiel 30 with schwerVerurteilt := some l } = ja := by
  have hw : spanneLitC.wirkt l = nein :=
    nach_obergrenze_nein spanneLitC l (by simpa [spanneLitC, Spanne.jahre] using h)
  unfold jagdkarte verlaesslichkeitMangelt litE
  simp [beispiel, Spanne.wirktBei, hw, volljaehrigkeitJagd, und, oder, nicht, ofBool]

/-- § 26 lit e, Abs 3: Eine vorsätzliche Übertretung innerhalb der festgesetzten Dauer (36 von 60 Monaten) verweigert die Karte; ohne
    festgesetzte Dauer ist die Antwort offen; nach fünf Jahren (60 Monate) mangelt die Verlässlichkeit nicht mehr. -/
theorem lit_e_vorsatz_nein :
    jagdkarte { beispiel 30 with vorsatzUebertretung := some (Lauf.mit 36 60) } = nein ∧
    jagdkarte { beispiel 30 with vorsatzUebertretung := some (Lauf.mit 60 60) } = ja ∧
    jagdkarte { beispiel 30 with vorsatzUebertretung := some (Lauf.ohne 36) } = offen ∧
    jagdkarte { beispiel 30 with vorsatzUebertretung := some (Lauf.ohne 60) } = ja := by
  decide

/-- § 26 Abs 3: Für lit c und lit e nennt das Gesetz keine Untergrenze: Auch kurz nach der Rechtskraft (0 Monate) ist die Antwort ohne festgesetzte
    Dauer `offen`, nicht `nein`. -/
theorem keine_untergrenze_offen :
    jagdkarte { beispiel 30 with schwerVerurteilt := some (Lauf.ohne 0) } = offen ∧
    jagdkarte { beispiel 30 with vorsatzUebertretung := some (Lauf.ohne 0) } = offen ∧
    jagdkarte { beispiel 30 with mehrfachFahrlaessig := some (Lauf.ohne 0) } = offen := by
  decide

/-- § 26 lit e, zweiter Teil: Mehr als zweimal fahrlässig bestraft (Frist läuft) verweigert für sich; nach fünf Jahren nicht mehr. -/
theorem lit_e_fahrlaessig_nein :
    jagdkarte { beispiel 30 with mehrfachFahrlaessig := some (Lauf.mit 12 60) } = nein ∧
    jagdkarte { beispiel 30 with mehrfachFahrlaessig := some (Lauf.ohne 60) } = ja := by
  decide

/-- § 26 lit e: Ohne festgesetzte Dauer bleibt die Antwort offen; die Obergrenze von fünf Jahren gilt für beide Alternativen. -/
theorem lit_e_ohne_festsetzung_offen :
    jagdkarte { beispiel 30 with mehrfachFahrlaessig := some (Lauf.ohne 30) } = offen ∧
    jagdkarte { beispiel 30 with mehrfachFahrlaessig := some (Lauf.ohne 59) } = offen := by
  decide

/-- § 26 lit e: Ist eine Alternative nach fünf Jahren erledigt, die andere aber feststehend, so verweigert die Karte (jede Alternative genügt). -/
theorem lit_e_eine_genuegt :
    jagdkarte { beispiel 30 with vorsatzUebertretung := some (Lauf.ohne 61), mehrfachFahrlaessig := some (Lauf.mit 12 60) } = nein ∧
    jagdkarte { beispiel 30 with vorsatzUebertretung := some (Lauf.mit 12 60), mehrfachFahrlaessig := some (Lauf.ohne 61) } = nein := by
  decide

/-- § 24 Abs 3: Die Gästejagdkarte verlangt 18 Jahre (§ 26 lit a) an der Grenze 17/18. -/
theorem gast_grenze_achtzehn : gaestejagdkarte (beispiel 17) = nein ∧ gaestejagdkarte (beispiel 18) = ja := by
  decide

/-- § 26 lit d: Ein rechtskräftiges Waffenverbot verweigert die Gästejagdkarte und die Jagdkarte. -/
theorem waffenverbot_nein :
    jagdkarte { beispiel 30 with waffenverbotRechtskraeftig := true } = nein ∧
    gaestejagdkarte { beispiel 30 with waffenverbotRechtskraeftig := true } = nein := by
  decide

/-- § 26 lit d: Ein rechtskräftiges Waffenverbot verweigert auch bei offener Gesundheit (lit b). -/
theorem waffenverbot_schlaegt_offen :
    jagdkarte { beispiel 30 with waffenverbotRechtskraeftig := true, gesundheitMangel := offen } = nein := by
  decide

/-- § 25 Abs 1: Ohne Eignung (Jagdprüfung) keine Jagdkarte, auch bei voller Verlässlichkeit. -/
theorem ohne_eignung_nein : jagdkarte { beispiel 30 with eignung := false } = nein := by
  decide

/-- § 24 Abs 3: Die Gästejagdkarte ist auch ohne Jagdprüfung möglich (Beispiel 30 Jahre, `eignung := false`). -/
theorem gast_ohne_eignung_ja : gaestejagdkarte { beispiel 30 with eignung := false } = ja := by
  decide

/-- § 24 Abs 2: Die Gültigkeit einer auszustellenden Jagdkarte ist von einem bis zu sechs Jagdjahren zulässig, null und sieben nicht. -/
theorem jagdkarte_dauer_zulaessig :
    jagdkarteDauerZulaessig 0 = false ∧ jagdkarteDauerZulaessig 1 = true ∧
    jagdkarteDauerZulaessig 6 = true ∧ jagdkarteDauerZulaessig 7 = false := by
  decide

/-- § 24 Abs 3: Die Gästejagdkarte darf höchstens eine Woche gelten (sieben Tage), nicht acht. -/
theorem gast_dauer_zulaessig :
    gastDauerZulaessig 1 = true ∧ gastDauerZulaessig 7 = true ∧ gastDauerZulaessig 8 = false ∧ gastDauerZulaessig 0 = false := by
  decide

/-- § 24 Abs 3 Satz 3: Die dritte Gästejagdkarte im Jagdjahr ist noch möglich, die vierte nicht (Grenze, sonst alles erfüllt). -/
theorem gast_vierte_nein :
    gaestejagdkarte { beispiel 30 with gastkartenImJagdjahr := 2 } = ja ∧
    gaestejagdkarte { beispiel 30 with gastkartenImJagdjahr := 3 } = nein := by
  decide

/-- § 24 Abs 3 Satz 2: Ohne Jagderlaubnis nach § 23 keine Gästejagdkarte; für die Jagdkarte spielt sie keine Rolle. -/
theorem gast_ohne_jagderlaubnis_nein :
    gaestejagdkarte { beispiel 30 with jagderlaubnis := false } = nein ∧
    jagdkarte { beispiel 30 with jagderlaubnis := false } = ja := by
  decide

/-- § 24 Abs 6: Die Entziehung folgt der Versagung: Fällt nach der Ausstellung die Verlässlichkeit weg (hier: rechtskräftiges Waffenverbot), ist die
    Karte zu entziehen (`ja`); sind alle Voraussetzungen erfüllt, nicht (`nein`); bei offener Gesundheit bleibt es offen. -/
theorem entziehen_wie_versagen :
    jagdkarteEntziehen { beispiel 30 with waffenverbotRechtskraeftig := true } = ja ∧
    jagdkarteEntziehen (beispiel 30) = nein ∧
    jagdkarteEntziehen { beispiel 30 with gesundheitMangel := offen } = offen ∧
    jagdkarteEntziehen { beispiel 30 with eignung := false } = ja := by
  decide

/-- § 24 Abs 5 und 6: Ohne Jagdförderungsbeitrag ist die Karte nicht auszuhändigen (Ausstellung `nein`), aber nicht aus diesem Grund zu entziehen. -/
theorem ohne_beitrag_kein_entziehen :
    jagdkarteEntziehen { beispiel 30 with beitragEntrichtet := false } = nein ∧
    jagdkarte { beispiel 30 with beitragEntrichtet := false } = nein := by
  decide

/-- § 24 Abs 6 mit Abs 3: Die Gästejagdkarte ist bei fehlender Haftpflicht oder rechtskräftigem Waffenverbot zu entziehen, bei fehlendem Beitrag oder
    fehlender Jagderlaubnis nicht aus diesem Grund. -/
theorem gast_entziehen :
    gaestejagdkarteEntziehen { beispiel 30 with haftpflicht := false } = ja ∧
    gaestejagdkarteEntziehen { beispiel 30 with waffenverbotRechtskraeftig := true } = ja ∧
    gaestejagdkarteEntziehen { beispiel 30 with beitragEntrichtet := false } = nein ∧
    gaestejagdkarteEntziehen { beispiel 30 with jagderlaubnis := false } = nein ∧
    gaestejagdkarteEntziehen { beispiel 30 with eignung := false } = nein := by
  decide

end AustrianLawLean.VbgJagdG.Jagdkarte
