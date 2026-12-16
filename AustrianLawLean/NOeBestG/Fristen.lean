import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Bestattungsgesetz 2007: Totenbeschau-Frist, Bestattungsfrist und Aufschub

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Bestattungsgesetz 2007 (LGBl. 9480-0), Gesetzesnummer 20000968, Fassung vom 14. Dezember 2026
(Abruf der Gesamtfassung und der Paragraphenseiten am 14. Dezember 2026), CC BY 4.0. Dokumentnummern der geltenden
Fassungen: § 6 Abs 1 `LNO40014719` (gültig ab 7. Juli 2015), § 11 Abs 1 und 2 `LNO40014724` (gültig ab 7. Juli 2015).
Keine Bestimmung ist künftig geändert oder außer Kraft gesetzt (Stand 14. Dezember 2026).

**§ 6 Abs 1 NÖ BestG 2007:** „Der Totenbeschauer oder die Totenbeschauerin hat die Totenbeschau unverzüglich,
spätestens aber binnen 24 Stunden nach Erhalt der Todesfallanzeige durchzuführen.“

**§ 11 Abs 1 NÖ BestG 2007:** „Jede Leiche ist vor Ablauf von vier Tagen nach Ausstellen der Todesbescheinigung zu
bestatten. Sind geeignete Kühl- oder Konservierungsmöglichkeiten vorhanden, ist die Leiche vor Ablauf von zehn Tagen
nach Ausstellung der Todesbescheinigung zu bestatten.“

**§ 11 Abs 2 NÖ BestG 2007:** „Ein Aufschub der Bestattung über zehn Tage ist zulässig, wenn durch geeignete Maßnahmen
eine ausreichende Verzögerung der Verwesung der Leiche gewährleistet ist. Dieser Aufschub ist vom Bestattungsunternehmen
der Gemeinde des Aufbahrungs- oder Aufbewahrungsortes unverzüglich, spätestens jedoch am zehnten Tag nach Ausstellung
der Todesbescheinigung anzuzeigen.“

## Lesarten

* **Tage ab der Todesbescheinigung (Lesart):** § 11 Abs 1 zählt ab dem Ausstellen der Todesbescheinigung, nicht ab dem
  Tod. Das Modell zählt ganze Tage `n` nach der Ausstellung; der Ausstellungstag zählt nicht mit (wie im
  Fristenmodell des Hauses, `Grundlagen.Datum`).
* **„Vor Ablauf von vier Tagen“ (Lesart):** Die Bestattung am vierten Tag ist noch rechtzeitig, am fünften nicht mehr.
  Das ist dieselbe Lesart wie bei den übrigen Landesbestattungsgesetzen im Repository (`StmkLBG.Fristen`).
* **„Binnen 24 Stunden“ (Lesart):** Das Modell zählt die nach Erhalt der Anzeige verstrichenen vollen Stunden. Eine
  Totenbeschau nach 24 verstrichenen Stunden ist rechtzeitig, nach 25 nicht mehr.
* **Aufschub (Wertung):** Ob „geeignete Maßnahmen“ eine ausreichende Verzögerung gewährleisten, ist eine Wertung und
  kommt als Parameter `aufschubGeeignet` hinein. Ohne Entscheidung bleibt das Ergebnis `offen`.

## Rechtsprechung

Abgefragt am 14. Dezember 2026 (Lvwg, Vwgh und Justiz, Suchworte „Bestattungsgesetz“ und „Bestattung“). Keine
gefundene Entscheidung legt die Fristen des § 6 Abs 1 oder des § 11 Abs 1 und 2 aus. Die Treffer des Lvwg NÖ betreffen
Bestattungsanlagen und Grabstellen, der VwGH Ro 2023/11/0017 vom 23. September 2026
(ECLI:AT:VWGH:2026:RO2023110017.J00) den Anlagenbegriff der §§ 20 und 21; sie betreffen andere Bestimmungen. Die Fristen sind deshalb im Modell nach dem Wortlaut gelesen, nicht nach einer Auslegung.

## Befunde

* **Vier Tage ohne, zehn Tage mit Kühlung (`kuehlung_verlaengert`):** Was ohne geeignete Kühlung rechtzeitig ist, ist
  mit Kühlung erst recht rechtzeitig; die Frist wird also durch die Kühlung verlängert, nicht verkürzt.
* **Die Grenze liegt beidseitig fest (`bestattungRechtzeitig` am vierten und fünften Tag, am zehnten und elften Tag mit
  Kühlung).**
* **Zwischen fünftem und zehntem Tag ohne Kühlung ist das Ergebnis `nein`, für jede Wertung (`nein_zwischen_fuenf_und_zehn`):**
  Der Aufschub nach § 11 Abs 2 gilt erst „über zehn Tage“.
* **Kühlung und Aufschub sind getrennte Eingaben (Grenze des Modells, kein Befund über das Gesetz):** Das Modell
  führt die Tatsache „geeignete Kühl- oder Konservierungsmöglichkeiten vorhanden“ (Abs 1) und die Wertung, ob
  „durch geeignete Maßnahmen eine ausreichende Verzögerung der Verwesung der Leiche gewährleistet“ ist (Abs 2), unabhängig voneinander. Ob solche
  Maßnahmen ohne Kühl- oder Konservierungsmöglichkeit im Sinn von Abs 1 überhaupt denkbar sind, entscheidet es nicht.
  Setzt man ohne Kühlung den Aufschub auf `ja`, ergibt das Modell am zehnten Tag `nein` und am elften `ja`; das ist eine
  Folge der getrennten Eingaben, keine Aussage, dass bloßes Zuwarten eine Bestattung zulässig macht.
* **Bis zum zehnten Tag entscheidet das Gesetz selbst (`offen_nur_nach_zehn`):** Das Ergebnis ist dort `ja` oder `nein`,
  für jede Wertung des Aufschubs; ab dem elften Tag ist es genau diese Wertung (`ab_elftem_tag_wertung`).

## Nicht modelliert

* Die Anzeige des Aufschubs an die Gemeinde (§ 11 Abs 2 letzter Satz) und deren Frist: Das Modell hält nur die
  Wertung zum Aufschub fest, nicht die Pflicht zur Anzeige.
* Der Zeitpunkt des Todes und der „unverzügliche“ Beginn der Totenbeschau (§ 6 Abs 1 erster Halbsatz).
* Die Pflicht der nahen Angehörigen und ersatzweise der Gemeinde, für die Bestattung zu sorgen (§ 11 Abs 3 und 4),
  die Sammelbestattung von Tot- und Fehlgeburten (§ 11 Abs 5) und die Ausnahme historisch, anthropologisch oder religiös
  bedeutsamer Gebeine von der Bestattungspflicht (§ 11 Abs 6).
* Die übrigen Pflichten bei der Totenbeschau (§ 6 Abs 2 bis 6), Todesbescheinigung und Obduktion (§§ 7 bis 10),
  Bestattungsart und Bestimmungsberechtigte (§§ 12 ff), Maßnahmen an Grabstellen (§ 33) und Gebühren (§§ 35 ff).
-/

-- Modultabelle: §§ 6 Abs 1, 11 Abs 1 und 2 NÖ BestG 2007: Totenbeschau-Frist, Bestattungsfrist mit und ohne Kühlung, Aufschub | `kuehlung_verlaengert`, `bestattung_grenze_mit_kuehlung`, `offen_nur_nach_zehn`

namespace AustrianLawLean.NOeBestG.Fristen

open AustrianLawLean.Grundlagen.Wertung

/-- § 6 Abs 1 NÖ BestG 2007: Die Totenbeschau ist spätestens 24 Stunden nach Erhalt der Todesfallanzeige durchzuführen. -/
def totenbeschauFristStunden : Nat := 24

/-- § 6 Abs 1 (Lesart: „binnen 24 Stunden“ heißt bis zur 24. Stunde): Die Totenbeschau ist rechtzeitig, wenn sie
`stunden` Stunden nach Erhalt der Todesfallanzeige stattfindet. -/
def totenbeschauRechtzeitig (stunden : Nat) : Bool :=
  decide (stunden ≤ totenbeschauFristStunden)

/-- § 11 Abs 1 NÖ BestG 2007: vier Tage nach Ausstellung der Todesbescheinigung; mit geeigneter Kühl- oder
Konservierungsmöglichkeit zehn Tage. `kuehl` ist die Tatsache „geeignete Kühl- oder Konservierungsmöglichkeiten
vorhanden“. -/
def bestattungsfristTage (kuehl : Bool) : Nat :=
  if kuehl then 10 else 4

/-- § 11 Abs 1 (Lesart, Tage ab der Ausstellung der Todesbescheinigung): Die Bestattung am `n`-ten Tag ist
rechtzeitig, wenn `n` die Frist des § 11 Abs 1 nicht überschreitet. -/
def bestattungRechtzeitig (kuehl : Bool) (n : Nat) : Bool :=
  decide (n ≤ bestattungsfristTage kuehl)

/-- § 11 Abs 1 und 2 NÖ BestG 2007 als Ergebnis. Bis zum zehnten Tag entscheidet § 11 Abs 1 selbst (`ja` innerhalb
der Frist, sonst `nein`, weil der Aufschub erst „über zehn Tage“ gilt). Ab dem elften Tag entscheidet die Wertung
`aufschubGeeignet` (§ 11 Abs 2 „durch geeignete Maßnahmen“). Die Anzeige nach § 11 Abs 2 letzter Satz ist nicht
modelliert. -/
def bestattungsfristW (kuehl : Bool) (n : Nat) (aufschubGeeignet : Wertung) : Wertung :=
  if n ≤ bestattungsfristTage kuehl then .ja
  else if n ≤ 10 then .nein
  else aufschubGeeignet

/-- Eine Kühlung verlängert die Frist: Was ohne Kühlung rechtzeitig ist, ist mit Kühlung erst recht rechtzeitig. -/
theorem kuehlung_verlaengert (n : Nat) (h : bestattungRechtzeitig false n = true) :
    bestattungRechtzeitig true n = true := by
  simp [bestattungRechtzeitig, bestattungsfristTage] at h ⊢
  omega

/-- Die Kühlung verlängert die Frist strikt: Am fünften Tag ist die Bestattung mit Kühlung rechtzeitig, ohne nicht. -/
theorem kuehlung_verlaengert_strikt :
    bestattungRechtzeitig true 5 = true ∧ bestattungRechtzeitig false 5 = false := by
  decide

/-- Die Grenzen der Totenbeschau-Frist: 24 Stunden noch rechtzeitig, 25 nicht mehr. -/
theorem totenbeschau_grenze :
    totenbeschauRechtzeitig 24 = true ∧ totenbeschauRechtzeitig 25 = false := by
  decide

/-- Die Grenzen der Bestattungsfrist ohne Kühlung: vierter Tag rechtzeitig, fünfter nicht mehr. -/
theorem bestattung_grenze_ohne_kuehlung :
    bestattungRechtzeitig false 4 = true ∧ bestattungRechtzeitig false 5 = false := by
  decide

/-- Die Grenzen der Bestattungsfrist mit Kühlung: zehnter Tag rechtzeitig, elfter nicht mehr. -/
theorem bestattung_grenze_mit_kuehlung :
    bestattungRechtzeitig true 10 = true ∧ bestattungRechtzeitig true 11 = false := by
  decide

/-- Zwischen dem fünften und dem zehnten Tag ohne Kühlung ist das Ergebnis `nein`, für jede Wertung des Aufschubs:
der Aufschub gilt erst über zehn Tage. -/
theorem nein_zwischen_fuenf_und_zehn (w : Wertung) (n : Nat) (h5 : 5 ≤ n) (h10 : n ≤ 10) :
    bestattungsfristW false n w = .nein := by
  unfold bestattungsfristW bestattungsfristTage
  have h1 : ¬ n ≤ 4 := by omega
  simp [h1, h10]

/-- Ab dem elften Tag entscheidet allein die Wertung des Aufschubs, unabhängig von der Kühlung. -/
theorem ab_elftem_tag_wertung (kuehl : Bool) (n : Nat) (w : Wertung) (h : 11 ≤ n) :
    bestattungsfristW kuehl n w = w := by
  have hf : bestattungsfristTage kuehl ≤ 10 := by
    cases kuehl <;> simp [bestattungsfristTage]
  have h1 : ¬ n ≤ bestattungsfristTage kuehl := by omega
  have h2 : ¬ n ≤ 10 := by omega
  unfold bestattungsfristW
  simp [h1, h2]

/-- Bis zum zehnten Tag ist das Ergebnis `ja` oder `nein`, für jede Wertung des Aufschubs: § 11 Abs 1 entscheidet dort selbst. -/
theorem offen_nur_nach_zehn :
    ∀ kuehl : Bool, ∀ n : Nat, n < 11 → ∀ w : Wertung, bestattungsfristW kuehl n w = .ja ∨ bestattungsfristW kuehl n w = .nein := by
  intro kuehl n hn w
  unfold bestattungsfristW
  by_cases h1 : n ≤ bestattungsfristTage kuehl
  · simp [h1]
  · have h2 : n ≤ 10 := by omega
    simp [h1, h2]

/-- Beispiele, die jedes Ergebnis erreichen: `ja` innerhalb der Frist, `nein` zwischen fünftem und zehntem Tag ohne
Kühlung, `ja` über zehn Tage mit geeignetem Aufschub, `offen` über zehn Tage ohne Entscheidung. -/
example : bestattungsfristW false 4 .offen = .ja := by decide
example : bestattungsfristW false 5 .offen = .nein := by decide
example : bestattungsfristW false 12 .ja = .ja := by decide
example : bestattungsfristW true 11 .offen = .offen := by decide

/-- Die allgemeinen Sätze an Zahlen: am vierten Tag ohne Kühlung rechtzeitig, also auch mit; am siebenten Tag ohne
Kühlung `nein` auch bei geeignetem Aufschub; am 14. Tag mit Kühlung entscheidet die Wertung; am neunten Tag ist das
Ergebnis entschieden. -/
example : bestattungRechtzeitig true 4 = true := kuehlung_verlaengert 4 (by decide)
example : bestattungsfristW false 7 .ja = .nein := nein_zwischen_fuenf_und_zehn .ja 7 (by decide) (by decide)
example : bestattungsfristW true 14 .offen = .offen := ab_elftem_tag_wertung true 14 .offen (by decide)
example : bestattungsfristW true 9 .offen = .ja ∨ bestattungsfristW true 9 .offen = .nein :=
  offen_nur_nach_zehn true 9 (by decide) .offen

end AustrianLawLean.NOeBestG.Fristen
