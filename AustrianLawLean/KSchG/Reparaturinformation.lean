import AustrianLawLean.VGG.Garantie

/-!
# Europäisches Formular für Reparaturinformationen und Informationspflichten der Hersteller (§§ 5d, 9d KSchG)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`):
§ 5d (`NOR40279532`) und § 9d (`NOR40279536`), beide aus BGBl. I Nr. 60/2026 (Umsetzung der Richtlinie (EU) 2024/1799), Geltung ab 1. Oktober 2026 (`NOR40280301`, § 41a Abs 45; siehe `VGG.Garantie`).

Zitate:
* **§ 5d Abs 1 KSchG:** „Reparaturbetriebe können Verbrauchern das Europäische Formular für Reparaturinformationen ( Anhang I ) zur Verfügung stellen.“
* **§ 5d Abs 2 KSchG:** „Ein Reparaturbetrieb im Sinne dieser Bestimmung ist jede natürliche oder juristische Person, die im Zusammenhang mit ihrer gewerblichen, geschäftlichen, handwerklichen oder
  beruflichen Tätigkeit eine Reparaturdienstleistung erbringt.“
* **§ 5d Abs 3 Z 1 und 2 KSchG:** „1. Der Reparaturbetrieb hat das Europäische Formular für Reparaturinformationen auf einem dauerhaften Datenträger und innerhalb einer angemessenen Frist nach der Anfrage
  und bevor der Verbraucher durch einen Vertrag über die Erbringung von Reparaturdienstleistungen gebunden ist zur Verfügung zu stellen. 2. Der Reparaturbetrieb hat das Europäische Formular für
  Reparaturinformationen kostenlos zur Verfügung zu stellen. Nur wenn eine Diagnosedienstleistung, sei es vor Ort oder im Rahmen einer Fernüberprüfung, erforderlich ist, um die Art des Defekts und die Art der
  Reparatur zu bestimmen und die Kosten für die Reparatur zu schätzen, kann der Reparaturbetrieb vom Verbraucher verlangen, dass dieser die erforderlichen Kosten für diese Dienstleistung trägt. Unbeschadet
  der Anforderungen des Fern- und Auswärtsgeschäfte-Gesetzes und des § 5a hat der Reparaturbetrieb den Verbraucher vorab über die Kosten der Diagnosedienstleistung zu informieren.“
* **§ 5d Abs 3 Z 3 KSchG (Einleitung):** „3. Im Europäischen Formular für Reparaturinformationen sind die folgenden Bedingungen für die Reparatur klar und verständlich anzugeben: a) die Identität des Reparaturbetriebs,
  b) die Anschrift, an der der Reparaturbetrieb niedergelassen ist, sowie seine Telefonnummer und E-Mail-Adresse [...] c) die zu reparierende Ware, d) die Art des Defekts und die Art der vorgeschlagenen Reparatur,
  e) der Preis oder, falls der Preis vernünftigerweise nicht im Voraus berechnet werden kann, die Art und Weise, wie der Preis berechnet wird, und der Höchstpreis für die Reparatur, f) die Dauer der Reparatur,
  g) die Verfügbarkeit vorübergehender Ersatzwaren während der Reparatur und gegebenenfalls die Kosten des vorübergehenden Ersatzes für den Verbraucher, h) der Ort, an dem der Verbraucher die Ware zur Reparatur
  übergibt, i) gegebenenfalls die Verfügbarkeit der vom Reparaturbetrieb angebotenen Nebenleistungen [...] j) die Gültigkeitsdauer des Europäischen Formulars für Reparaturinformationen sowie k) gegebenenfalls
  zusätzliche Informationen.“
* **§ 5d Abs 3 Z 4 KSchG:** „4. Der Reparaturbetrieb darf die im Europäischen Formular für Reparaturinformationen angegebenen Bedingungen für die Reparatur während eines Zeitraums von 30 Kalendertagen ab dem Tag,
  an dem das Formular einem Verbraucher zur Verfügung gestellt wurde, nicht ändern. Der Reparaturbetrieb und der Verbraucher können eine längere Gültigkeitsdauer für das Europäische Formular für
  Reparaturinformationen vereinbaren. Wenn der Verbraucher innerhalb der Gültigkeitsdauer die Bedingungen, die in dem Europäischen Formular für Reparaturinformationen festgelegt sind, akzeptiert, kommt der Vertrag über
  die Reparaturdienstleistung mit dem darin angegebenen Inhalt zustande.“
* **§ 5d Abs 4 KSchG (Einleitung):** „Hat der Reparaturbetrieb dem Verbraucher ein vollständiges und korrektes Europäisches Formular für Reparaturinformationen zur Verfügung gestellt, so gelten folgende Anforderungen als
  erfüllt: 1. Informationspflichten in Bezug auf die wesentlichen Merkmale der Reparaturdienstleistung gemäß § 5a Abs. 1 Z 1 KSchG [...] 4. Informationspflichten in Bezug auf die Modalitäten der Leistung und den Zeitpunkt
  der Erbringung der Reparaturdienstleistung gemäß § 5a Abs. 1 Z 4 KSchG und § 4 Abs. 1 Z 7 FAGG.“
* **§ 9d Abs 1 KSchG:** „Der Hersteller hat zumindest für die gesamte Dauer seiner Reparaturverpflichtung nach § 9b Informationen über seine Reparaturdienstleistungen in leicht zugänglicher, klarer und verständlicher Weise
  kostenlos bereitzustellen.“
* **§ 9d Abs 2 KSchG:** „Der Hersteller hat zudem sicherzustellen, dass die Verbraucher über eine frei zugängliche Website auf Informationen über die Richtpreise zugreifen können, die für die typische Reparatur von Waren,
  die unter die in Anhang II der Richtlinie (EU) 2024/1799 aufgeführten Rechtsakte der Europäischen Union fallen, berechnet werden.“
* **§ 9d Abs 3 KSchG:** „Wenn für den Bevollmächtigten, den Importeur oder den Vertreiber eine Reparaturverpflichtung nach § 9c besteht, hat auch dieser insoweit die Informationspflichten nach Abs. 1 und 2 zu erfüllen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026: `ris.py judikatur "KSchG §5d"` (Justiz, 6 Treffer, alle mit Text gelesen), `ris.py judikatur "KSchG §9d"` (Justiz): 0 Treffer. **Die Rechtssätze unter „KSchG §5d“ betreffen die Vorfassung** (Fassung vom 1. 1. 2014,
`NOR12041204`: „Der Verbraucher muß rechtzeitig während der Erfüllung des Vertrags […] eine schriftliche Bestätigung der in § 5c Abs. 1 Z 1 bis 6 genannten Informationen erhalten […]“), nicht den heutigen § 5d über das Europäische Formular für
Reparaturinformationen. Sie gelten damit nicht für das Modell; zwei seien genannt:
* **OGH RS0123554** (`ECLI:AT:OGH0002:2008:RS0123554`, 4 Ob 18/08p, 20. 5. 2008, zur Vorfassung): »Auch eine E-Mail ist als ‚dauerhafter Datenträger‘ im Sinn des § 5d KSchG anzusehen.« Ob das für den „dauerhaften Datenträger“ des heutigen § 5d Abs 3 Z 1 übertragbar ist, wurde nicht
  geprüft (wäre Analogie); das Modell führt den Datenträger nicht.
* **OGH RS0123553** (4 Ob 18/08p; 7 Ob 84/12x, zur Vorfassung): § 5d soll dem Verbraucher ermöglichen, die für die Abwicklung des Vertrags und für allfällige Streitigkeiten maßgebenden Punkte dauerhaft zu dokumentieren (Zweck; nicht modelliert).

## Spannungen

* **„30 Kalendertagen ab dem Tag, an dem das Formular einem Verbraucher zur Verfügung gestellt wurde“: wann endet die Bindung?** Wortlaut: § 5d Abs 3 Z 4 „[…] während eines Zeitraums von 30 Kalendertagen ab dem Tag, an dem das Formular einem Verbraucher zur Verfügung gestellt wurde, nicht ändern.“ (`NOR40279532`) Rechtsprechung: Keine gefunden (`ris.py judikatur "KSchG §5d"`: nur Rechtssätze zur Vorfassung). Modell: Zählt der Tag der Zurverfügungstellung mit („ab dem Tag“), ist der 30. Kalendertag der Tag 29 nach der Zurverfügungstellung; zählt er nicht mit (Frist beginnt am Folgetag), der Tag 30. Die beiden Lesarten (`Tagzaehlung.tagMitgezaehlt`, `Tagzaehlung.folgetag`) unterscheiden sich genau um einen Tag (`lesarten_einen_tag_auseinander`); das Modell entscheidet nicht und rechnet beide.

## Befunde

* **Die Gültigkeitsdauer ist mindestens 30 Kalendertage; eine kürzere Vereinbarung wirkt nicht (`dauer_mindestens_30`, `laengere_vereinbarung_gilt`).** Die Bedingungen dürfen bis zum letzten Tag der Gültigkeit nicht geändert werden, danach schon
  (`aenderung_erst_nach_ablauf`); nur die Annahme am letzten Tag oder davor lässt den Vertrag mit dem Inhalt des Formulars zustande kommen (`annahme_grenzen_beidseitig`).
* **Das Formular ist kostenlos; verlangt werden darf nur der erforderliche Diagnoseaufwand (`formular_kostenlos`, `nur_erforderliche_diagnose`).**
* **Ein vollständiges und korrektes Formular erfüllt die Anforderungen des Abs 4; ein unvollständiges nie (`unvollstaendig_nie_erfuellt`), ein vollständiges ist bei offener Korrektheit offen (`vollstaendig_korrektheit_offen`).**
* **§ 9d: Die Informationen sind mindestens für die ganze Dauer der Reparaturverpflichtung bereitzustellen (`dauer_genuegt_grenzen`); den Informationspflichten unterliegen der Hersteller und, wenn nach § 9c jemand anderes die Reparatur schuldet, auch dieser
  (`hersteller_immer_informationspflichtig`, `verpflichteter_nach_9c_auch`).**
* **Nicht-Leerheit:** `formular_beispiele`, `erfuellt_beispiele`, `info_pflicht_beispiele`.

**Annahmen:** (1) Eine vereinbarte Gültigkeitsdauer unter 30 Tagen wirkt nicht (Wortlaut: „können eine längere Gültigkeitsdauer für das Europäische Formular für Reparaturinformationen vereinbaren“), `dauer` ist daher mindestens 30. (2) Die Bindung (Verbot der Änderung) und die Annahmefrist enden am selben Tag, am letzten
Tag der Gültigkeitsdauer; der Wortlaut nennt die Gültigkeitsdauer für beides. (3) Die Annahme ist ab dem Tag der Zurverfügungstellung möglich (vorher gab es kein Formular). (4) Die Beträge der Diagnosekosten sind Eingabe. (5) „Korrekt“ ist eine Wertung.

## Nicht modelliert

* § 5d Abs 1 und 2: „Reparaturbetrieb“ und die Freiwilligkeit („können“); Abs 3 Z 1: „angemessenen Frist nach der Anfrage“ und „dauerhafter Datenträger“; Abs 3 Z 3: der Inhalt jeder Angabe (nur das Vorhandensein), „klar und verständlich“; Anhang I (Muster des Formulars, `NOR40279537`).
* § 5d Abs 4 Z 1 bis 4: Die Verweise auf FAGG, DLG und E-Commerce-Gesetz (nur zitiert); wann das Formular „vollständig und korrekt“ ist, ist Wertung (`korrekt`).
* § 9d Abs 2: Der Inhalt der Richtpreise und die Rechtsakte des Anhangs II der Richtlinie (EU) 2024/1799; § 9d Abs 1: wie „leicht zugänglicher, klarer und verständlicher Weise“ zu verstehen ist; die Dauer der Reparaturverpflichtung nach § 9b selbst ist Eingabe (siehe `VGG.Garantie`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5d, 9d KSchG (Reparaturinformation, Formular, Dauer des Angebots) | `dauer_mindestens_30`, `lesarten_einen_tag_auseinander`, `annahme_grenzen_beidseitig`, `nur_erforderliche_diagnose`, `hersteller_immer_informationspflichtig`

namespace AustrianLawLean.KSchG.Reparaturinformation

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Das Europäische Formular für Reparaturinformationen (§ 5d KSchG) -/

/-- Die Lesart der Zählung der 30 Kalendertage (siehe Spannungen). -/
inductive Tagzaehlung where
  /-- Der Tag der Zurverfügungstellung ist der erste Tag der Frist („ab dem Tag“). -/
  | tagMitgezaehlt
  /-- Die Frist beginnt am Folgetag. -/
  | folgetag
  deriving DecidableEq, Repr

/-- § 5d Abs 3 Z 4: Die Gültigkeitsdauer in Kalendertagen: mindestens 30, eine längere Vereinbarung gilt (Annahme 1). -/
def dauer (vereinbarteTage : Option Nat) : Nat := max 30 (vereinbarteTage.getD 30)

/-- § 5d Abs 3 Z 4: Der letzte Tag der Gültigkeit des Formulars, das am Tag `ueberlassen` zur Verfügung gestellt wurde. -/
def letzterTag (z : Tagzaehlung) (ueberlassen : Nat) (vereinbarteTage : Option Nat) : Nat :=
  match z with
  | .tagMitgezaehlt => ueberlassen + dauer vereinbarteTage - 1
  | .folgetag => ueberlassen + dauer vereinbarteTage

/-- § 5d Abs 3 Z 4 Satz 1: Darf der Reparaturbetrieb die Bedingungen am Tag `heute` ändern? Erst nach dem letzten Tag der Gültigkeit (Annahme 2). -/
def aenderungZulaessig (z : Tagzaehlung) (ueberlassen : Nat) (vereinbarteTage : Option Nat) (heute : Nat) : Bool :=
  decide (letzterTag z ueberlassen vereinbarteTage < heute)

/-- § 5d Abs 3 Z 4 Satz 3: Kommt der Vertrag mit dem Inhalt des Formulars zustande, wenn der Verbraucher am Tag `annahme` akzeptiert? Ab der Zurverfügungstellung und bis zum letzten Tag der Gültigkeit
    (Annahme 3). -/
def vertragKommtZustande (z : Tagzaehlung) (ueberlassen : Nat) (vereinbarteTage : Option Nat) (annahme : Nat) : Bool :=
  decide (ueberlassen ≤ annahme) && decide (annahme ≤ letzterTag z ueberlassen vereinbarteTage)

/-- Befund (§ 5d Abs 3 Z 4): Die Gültigkeitsdauer beträgt mindestens 30 Tage; auch eine kürzere Vereinbarung ändert daran nichts. -/
theorem dauer_mindestens_30 (v : Option Nat) : 30 ≤ dauer v := by
  unfold dauer; omega

/-- Befund (§ 5d Abs 3 Z 4 Satz 2): Eine längere Vereinbarung gilt, eine kürzere nicht. -/
theorem laengere_vereinbarung_gilt (n : Nat) : dauer (some (30 + n)) = 30 + n ∧ dauer (some 10) = 30 ∧ dauer none = 30 := by
  simp [dauer]

/-- Lesart (§ 5d Abs 3 Z 4): Die beiden Zählungen unterscheiden sich genau um einen Tag. -/
theorem lesarten_einen_tag_auseinander (u : Nat) (v : Option Nat) :
    letzterTag .folgetag u v = letzterTag .tagMitgezaehlt u v + 1 := by
  have := dauer_mindestens_30 v
  simp only [letzterTag]; omega

/-- Befund (§ 5d Abs 3 Z 4), Grenze beidseitig, mit dem Tag der Zurverfügungstellung als erstem Tag: Am 30. Tag (Tag 29 danach) darf der Reparaturbetrieb die Bedingungen noch nicht ändern, am Tag danach schon. -/
theorem aenderung_erst_nach_ablauf (u : Nat) :
    aenderungZulaessig .tagMitgezaehlt u none (u + 29) = false ∧ aenderungZulaessig .tagMitgezaehlt u none (u + 30) = true ∧
    aenderungZulaessig .folgetag u none (u + 30) = false ∧ aenderungZulaessig .folgetag u none (u + 31) = true := by
  simp [aenderungZulaessig, letzterTag, dauer]

/-- Befund (§ 5d Abs 3 Z 4 Satz 3): Die Annahme am letzten Tag oder davor lässt den Vertrag zustande kommen, eine spätere nicht (beide Lesarten, beidseitig). -/
theorem annahme_grenzen_beidseitig (u : Nat) :
    vertragKommtZustande .tagMitgezaehlt u none (u + 29) = true ∧ vertragKommtZustande .tagMitgezaehlt u none (u + 30) = false ∧
    vertragKommtZustande .folgetag u none (u + 30) = true ∧ vertragKommtZustande .folgetag u none (u + 31) = false ∧
    vertragKommtZustande .folgetag u none (u + 5) = true := by
  simp [vertragKommtZustande, letzterTag, dauer]

/-- Befund (§ 5d Abs 3 Z 4): Vor der Zurverfügungstellung kann das Formular nicht angenommen werden. -/
theorem vor_ueberlassung_kein_vertrag (z : Tagzaehlung) (u : Nat) (v : Option Nat) (a : Nat) (h : a < u) :
    vertragKommtZustande z u v a = false := by
  simp [vertragKommtZustande]; omega

/-- § 5d Abs 3 Z 2: Was darf der Reparaturbetrieb für das Formular verlangen? Das Formular ist kostenlos; verlangt werden kann nur der erforderliche Diagnoseaufwand (Annahme 4). -/
def verlangbarCent (diagnoseErforderlich : Bool) (diagnosekostenCent : Nat) : Nat :=
  if diagnoseErforderlich then diagnosekostenCent else 0

/-- Befund (§ 5d Abs 3 Z 2): Ist keine Diagnosedienstleistung erforderlich, ist das Formular kostenlos. -/
theorem formular_kostenlos (k : Nat) : verlangbarCent false k = 0 := rfl

/-- Befund (§ 5d Abs 3 Z 2): Nur der erforderliche Diagnoseaufwand, nie mehr, darf verlangt werden. -/
theorem nur_erforderliche_diagnose (d : Bool) (k : Nat) : verlangbarCent d k ≤ k := by
  cases d <;> simp [verlangbarCent]

/-- Die Angaben des Formulars (§ 5d Abs 3 Z 3 lit a bis j; lit k ist „gegebenenfalls“ und nicht verlangt). Alle Felder sind Tatsachen. -/
structure Formularangaben where
  identitaet : Bool
  anschriftUndKontakt : Bool
  ware : Bool
  defektUndReparatur : Bool
  preisOderBerechnungMitHoechstpreis : Bool
  dauerDerReparatur : Bool
  ersatzwareVerfuegbarkeit : Bool
  uebergabeort : Bool
  nebenleistungenWennAngeboten : Bool
  gueltigkeitsdauer : Bool

/-- Sind alle verlangten Angaben vorhanden? -/
def Formularangaben.vollstaendig (a : Formularangaben) : Bool :=
  a.identitaet && a.anschriftUndKontakt && a.ware && a.defektUndReparatur && a.preisOderBerechnungMitHoechstpreis && a.dauerDerReparatur &&
    a.ersatzwareVerfuegbarkeit && a.uebergabeort && a.nebenleistungenWennAngeboten && a.gueltigkeitsdauer

/-- § 5d Abs 4: Gelten die Anforderungen (Z 1 bis 4) als erfüllt? Bei vollständigem und korrektem Formular; die Korrektheit ist eine Wertung (Annahme 5). -/
def erfuelltAnforderungen (a : Formularangaben) (korrekt : Wertung) : Wertung :=
  und (ofBool a.vollstaendig) korrekt

/-- Befund (§ 5d Abs 4): Ein unvollständiges Formular lässt die Anforderungen nie als erfüllt gelten, auch bei offener Korrektheit. -/
theorem unvollstaendig_nie_erfuellt (a : Formularangaben) (k : Wertung) (h : a.vollstaendig = false) :
    erfuelltAnforderungen a k = .nein := by
  simp [erfuelltAnforderungen, h, ofBool, und]

/-- Befund (§ 5d Abs 4): Ist das Formular vollständig und seine Korrektheit offen, ist es auch das Ergebnis. -/
theorem vollstaendig_korrektheit_offen (a : Formularangaben) (h : a.vollstaendig = true) :
    erfuelltAnforderungen a .offen = .offen := by
  simp [erfuelltAnforderungen, h, ofBool, und]

/-- Beispiele (alle Ausgänge): 30 Tage ab dem 1. des Monats (Tag 100): Bindung bis Tag 129 (mitgezählt) bzw. 130 (Folgetag); Annahme am Tag 129 und 130 je nach Lesart; Vereinbarung von 60 Tagen
    verlängert; ein vollständiges Formular mit korrekter Angabe erfüllt, mit offener Korrektheit offen, ein unvollständiges nie. -/
theorem formular_beispiele :
    letzterTag .tagMitgezaehlt 100 none = 129 ∧ letzterTag .folgetag 100 none = 130 ∧
    vertragKommtZustande .tagMitgezaehlt 100 none 130 = false ∧ vertragKommtZustande .folgetag 100 none 130 = true ∧
    letzterTag .tagMitgezaehlt 100 (some 60) = 159 ∧ letzterTag .tagMitgezaehlt 100 (some 10) = 129 ∧
    verlangbarCent true 4500 = 4500 ∧ verlangbarCent false 4500 = 0 := by
  decide

/-- Beispiele zu Abs 4: Siehe `formular_beispiele`. -/
theorem erfuellt_beispiele :
    let voll : Formularangaben := ⟨true, true, true, true, true, true, true, true, true, true⟩
    erfuelltAnforderungen voll .ja = .ja ∧ erfuelltAnforderungen voll .offen = .offen ∧ erfuelltAnforderungen voll .nein = .nein ∧
    erfuelltAnforderungen { voll with gueltigkeitsdauer := false } .ja = .nein := by
  decide

/-! ## Informationspflichten der Hersteller (§ 9d KSchG) -/

open AustrianLawLean.VGG.Garantie

/-- § 9d Abs 1: Genügt die Dauer der Bereitstellung? Die Informationen sind „zumindest für die gesamte Dauer“ der Reparaturverpflichtung nach § 9b bereitzustellen: von mindestens Beginn bis mindestens Ende
    der Reparaturverpflichtung (Tage als Zahlen). -/
def dauerGenuegt (infoVon infoBis reparaturVon reparaturBis : Nat) : Bool :=
  decide (infoVon ≤ reparaturVon) && decide (reparaturBis ≤ infoBis)

/-- § 9d Abs 1 bis 3: Wer hat die Informationspflichten zu erfüllen? Immer der Hersteller; wenn nach § 9c jemand anderes die Reparaturverpflichtung hat (`VGG.Garantie.Verpflichteter`), auch dieser. -/
def informationspflichtige (v : Verpflichteter) : List Verpflichteter :=
  match v with
  | .hersteller => [.hersteller]
  | .niemand => [.hersteller]
  | x => [.hersteller, x]

/-- Befund (§ 9d Abs 1): Die Informationen müssen nie später enden als die Reparaturverpflichtung (Grenzen beidseitig). -/
theorem dauer_genuegt_grenzen (v b : Nat) :
    dauerGenuegt v b v b = true ∧ dauerGenuegt v (b + 1) v b = true ∧ dauerGenuegt (v + 1) b v b = false ∧
      (0 < b → dauerGenuegt v (b - 1) v b = false) := by
  simp [dauerGenuegt]
  intro h; omega

/-- Befund (§ 9d Abs 1 und 3): Der Hersteller ist in jedem Fall informationspflichtig. -/
theorem hersteller_immer_informationspflichtig (v : Verpflichteter) : Verpflichteter.hersteller ∈ informationspflichtige v := by
  cases v <;> simp [informationspflichtige]

/-- Befund (§ 9d Abs 3): Hat nach § 9c der Bevollmächtigte, Importeur oder Vertreiber die Reparaturverpflichtung, ist auch er informationspflichtig. -/
theorem verpflichteter_nach_9c_auch (i v : Bool) :
    Verpflichteter.bevollmaechtigter ∈ informationspflichtige (verpflichteter false true i v) := by
  simp [verpflichteter, informationspflichtige]

/-- Beispiele: Hersteller mit Sitz in der EU: nur er. Hersteller außerhalb der EU mit Bevollmächtigtem: auch dieser; ohne Bevollmächtigten, aber mit Importeur: der Importeur; niemand in der Kette: nur der Hersteller. -/
theorem info_pflicht_beispiele :
    informationspflichtige (verpflichteter true false false false) = [.hersteller] ∧
    informationspflichtige (verpflichteter false true false false) = [.hersteller, .bevollmaechtigter] ∧
    informationspflichtige (verpflichteter false false true false) = [.hersteller, .importeur] ∧
    informationspflichtige (verpflichteter false false false false) = [.hersteller] := by
  decide

end AustrianLawLean.KSchG.Reparaturinformation
