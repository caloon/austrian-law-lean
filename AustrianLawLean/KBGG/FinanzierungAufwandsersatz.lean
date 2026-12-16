import AustrianLawLean.Grundlagen.Wertung

/-!
# Finanzierung: Aufwandsersatz und Verrechnung (§§ 38, 39 KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, KBGG (Gesetzesnummer `20001474`): § 38 (`NOR40210516`), § 39 (`NOR40210517`).

Zitate:
* **§ 38 KBGG:**
  * § 38 Abs 1 Satz 1: „Für die finanzielle Abwicklung dieses Bundesgesetzes sind eigene Rechnungskreise einzurichten, die eine Zuordnung des erforderlichen Aufwandes der Krankenversicherungsträger unter Berücksichtigung der Grundsätze der Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit eindeutig ermöglichen.“
  * § 38 Abs 1 Satz 2: „Der Ausgleichsfonds für Familienbeihilfen hat der Österreichischen Gesundheitskasse die nachgewiesenen, erforderlichen und zuordenbaren Aufwendungen für die Leistungen, die Verfahrenskosten, die Zustellgebühren, den entsprechenden Anteil an den Verwaltungsaufwendungen sowie die sonstigen Aufwendungen nach diesem Bundesgesetz zu ersetzen.“
  * § 38 Abs 2 Satz 1: „Die anteiligen Verwaltungsaufwendungen einschließlich der Kosten für den Betrieb des Kompetenzzentrums und der Verbindungsstelle gemäß 25 Abs. 3 können pauschal ermittelt und in der Höhe der festgesetzten Pauschalbeträge ersetzt werden.“
  * § 38 Abs 2 Satz 2: „Die Bundesministerin für Familien und Jugend hat die Pauschalbeträge nach Anhörung des Dachverbandes der Sozialversicherungsträger im Einvernehmen mit dem Bundesminister für Finanzen durch Verordnung festzusetzen.“
  * § 38 Abs 2 Satz 3: „Die Pauschalbeträge sind neu festzusetzen, wenn die anteiligen Verwaltungsaufwendungen, insbesondere auf Grund von Gesetzesänderungen, um mehr als 5 vH zu- oder abnehmen.“
  * § 38 Abs 2 Satz 4: „Mit Wirkung ab 1. Jänner eines jeden Jahres sind die Pauschalbeträge mit der Aufwertungszahl des jeweiligen Kalenderjahres (§ 108a ASVG) zu vervielfachen und auf einen Cent zu runden.“
  * § 38 Abs 3 Satz 1: „Der Ausgleichsfonds für Familienbeihilfen hat der Österreichischen Gesundheitskasse den nachgewiesenen, für die Herstellung der Voraussetzungen zur Vollziehung dieses Bundesgesetzes, auch im Falle von Gesetzesänderungen, unter Berücksichtigung der Grundsätze der Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit erforderlichen einmaligen Aufwand einschließlich der Implementierungskosten aller Krankenversicherungsträger zu ersetzen.“
  * § 38 Abs 3 Satz 2: „Die anteiligen erforderlichen und zuordenbaren Errichtungs- und Entwicklungskosten des Datennetzes sind dem Dachverband der Sozialversicherungsträger zu ersetzen.“
  * § 38 Abs 4: „Für nachträgliche Anpassungen oder Investitionen insbesondere technischer Natur, die anlässlich der Vollziehung oder von Änderungen dieses Bundesgesetzes erforderlich werden, ist Abs. 3 sinngemäß anzuwenden.“
* **§ 39 KBGG:**
  * § 39 Satz 1: „Der Ausgleichsfonds für Familienbeihilfen kann der Österreichischen Gesundheitskasse die Aufwendungen aller zuständigen Krankenversicherungsträger für die Leistungen nach diesem Bundesgesetz bevorschussen.“
  * § 39 Satz 2: „Die Endabrechnung ist jährlich im Nachhinein vorzunehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text: § 38 und § 39 (je 0 Treffer; 0 Treffer heißt nur, dass unter der Norm nichts verzeichnet ist). Nicht abgefragt: VwGH und VfGH. Das Modell stützt sich auf den Wortlaut.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 38 Abs 2 Satz 3 sagt „um mehr als 5 vH zu- oder abnehmen“. Bezugsgröße der Prozente ist nicht genannt; das Modell nimmt den bisherigen Betrag als Basis (Annahme). Genau 5 vH lösen nicht aus.
* § 38 Abs 2 Satz 4 nennt die Aufwertungszahl „des jeweiligen Kalenderjahres (§ 108a ASVG)“; die Zahl selbst wird in anderen Rechtsakten festgesetzt und ist Eingabe. Die Rundung „auf einen Cent“ meint kaufmännisches Runden (wie § 33 Abs 3); der Wortlaut sagt es hier nicht ausdrücklich.
* § 38 Abs 3 Satz 2 nennt den Datennetz-Ersatz an den Dachverband ohne Frist. § 50 Abs 20 sagt, dass dieser Satz in der Fassung BGBl I Nr. 35/2014 mit 1. Jänner 2017 außer Kraft tritt; der heutige Satz 2 steht in der Fassung BGBl I Nr. 100/2018 (§ 50 Abs 22, in Kraft 1. Jänner 2020). Ob und wie beide zusammenhängen, steht im Modul zu den Übergangsbestimmungen.
* § 39 Satz 1 sagt „Bevorschussung“ ohne Höhe; § 39 Satz 2 „im Nachhinein“ ohne Frist. Das Modell gibt für die Endabrechnung nur den frühesten Zeitpunkt (Folgejahr) an.

## Befunde

* **Ersatzfähigkeit (§ 38 Abs 1, 3, 4; ersatzbetrag_beispiele, abs4_wie_abs3):** Nur nachgewiesene, erforderliche, zuordenbare Aufwendungen werden ersetzt; nachträgliche Anpassungen sind ebenso zu behandeln.
* **Neufestsetzung der Pauschalen (§ 38 Abs 2 Satz 3; neufestsetzung_grenzen):** erst bei mehr als 5 vH Änderung.
* **Aufwertung (§ 38 Abs 2 Satz 4; aufwertung_grenzen):** mit der Aufwertungszahl vervielfacht, kaufmännisch auf einen Cent gerundet.
* **Endabrechnung (§ 39 Satz 2; endabrechnung_grenzen):** erst nach Ablauf des Abrechnungsjahres.

**Annahmen:** (1) Beträge in Cent; die Aufwertungszahl ist ein Bruch aus Zähler und Nenner (Eingabe). (2) Nachweis und Zuordenbarkeit der Aufwendungen sind Tatsachen als Eingabe; „erforderlich“ ist ein unbestimmter Rechtsbegriff und eine Wertung (Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit fließen nur dort ein); ein feststehendes Nein bei Nachweis oder Zuordenbarkeit schlägt eine offene Erforderlichkeit. (3) Die Prozentgrenze rechnet vom bisherigen Betrag.

## Mutationstest

`python3 tools/mutiere.py` (29 Mutanten, 27 übersetzbar, 25 getötet, 2 überlebt, 2 nicht übersetzbar). Überlebende: (1) `ersatzfaehig`, Vertauschen der Argumente der inneren `Wertung.und`: gleichwertig, weil `und` kommutativ ist (zu `nein_schlaegt_offen`); (2) `neuFestsetzungErforderlich`, `<` statt `≤` im Betrag der Änderung: gleichwertig, weil bei Gleichheit beide Zweige die Differenz 0 liefern. Satz ohne brechenden Mutanten: `abs4_wie_abs3` (`rfl`); `ersatzfaehigNachtraeglich` hat keinen übersetzbaren Mutanten. Definitionen ohne Killer: keine.

## Nicht modelliert

* @nicht-modelliert p38/abs1/satz1: Organisationsnorm: Einrichtung eigener Rechnungskreise bei den Krankenversicherungsträgern; keine Zahl, Frist oder Ausnahme, die an einem Fall zu prüfen wäre.
* @nicht-modelliert p38/abs2/satz1: Ermessen („können“) der Pauschalierung der anteiligen Verwaltungsaufwendungen; der Text nennt keine Voraussetzung, die Pauschalen kommen aus der Verordnung (Satz 2).
* @nicht-modelliert p38/abs2/satz2: Verordnungsermächtigung der Bundesministerin (nach Anhörung des Dachverbandes, im Einvernehmen mit dem Bundesminister für Finanzen); die Verordnung selbst ist nicht Teil des Gesetzes.
* @nicht-modelliert p38/abs3/satz2: Der Ersatz der anteiligen Errichtungs- und Entwicklungskosten des Datennetzes an den Dachverband ist eine Zahlungsanordnung ohne eigene Voraussetzung; die Eigenschaften erforderlich und zuordenbar prüft das Modell bei Abs 3 Satz 1 und Abs 4.
* @nicht-modelliert p39/t1/satz1: Ermessen („kann“): Bevorschussung der Aufwendungen der Krankenversicherungsträger; der Text nennt weder Voraussetzung noch Höhe.
* Die Höhe der Pauschalbeträge (Verordnung), die Rechnungskreise im Einzelnen, die Verordnung zur Aufwertungszahl nach § 108a ASVG und die Verwaltungsaufwendungen im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38, 39 KBGG | `ersatzbetrag_beispiele`, `neufestsetzung_grenzen`, `endabrechnung_grenzen`

namespace AustrianLawLean.KBGG.FinanzierungAufwandsersatz

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Ersatz des Aufwandes (§ 38) -/

/-- Eine Aufwandsposition der Österreichischen Gesundheitskasse, für die Ersatz verlangt wird (Betrag in Cent). -/
structure Aufwand where
  /-- Der Betrag in Cent. -/
  betragCent : Nat
  /-- Der Aufwand ist nachgewiesen. -/
  nachgewiesen : Bool
  /-- Er war erforderlich (unter Berücksichtigung von Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit); unbestimmter Rechtsbegriff, daher
      eine Wertung (`ja`, `nein` oder `offen`). -/
  erforderlich : Wertung
  /-- Er ist dem Vollzug des Gesetzes zuordenbar. -/
  zuordenbar : Bool
  deriving DecidableEq, Repr

/-- § 38 Abs 1 Satz 2 und Abs 3 Satz 1 KBGG: Ersetzt werden nachgewiesene, erforderliche und zuordenbare Aufwendungen (Leistungen,
    Verfahrenskosten, Zustellgebühren, anteilige Verwaltungsaufwendungen, sonstige Aufwendungen; Abs 3 Satz 1: der einmalige Aufwand
    einschließlich der Implementierungskosten). Der Ausgleichsfonds für Familienbeihilfen hat sie zu ersetzen.
    @key p38/abs1/satz2
    @key p38/abs3/satz1 -/
def ersatzfaehig (a : Aufwand) : Wertung :=
  Wertung.und (Wertung.und (Wertung.ofBool a.nachgewiesen) a.erforderlich) (Wertung.ofBool a.zuordenbar)

/-- Die Summe der Aufwandspositionen in Cent, deren Ersatzfähigkeit das Ergebnis `w` hat. -/
def betragMit (w : Wertung) (l : List Aufwand) : Nat :=
  (l.filter (fun a => ersatzfaehig a = w)).foldl (fun s a => s + a.betragCent) 0

/-- Der feststehend zu ersetzende Betrag einer Liste von Aufwandspositionen in Cent (nur die Positionen mit Ergebnis `ja`). -/
def ersatzbetragCent (l : List Aufwand) : Nat := betragMit .ja l

/-- Der Betrag der Positionen, deren Ersatzfähigkeit offen ist (Cent). -/
def offenerBetragCent (l : List Aufwand) : Nat := betragMit .offen l

/-- Befund: Jede der drei Voraussetzungen ist nötig; nur die ersatzfähigen Positionen zählen. -/
theorem ersatzbetrag_beispiele :
    ersatzbetragCent [⟨100, true, .ja, true⟩, ⟨200, false, .ja, true⟩, ⟨400, true, .nein, true⟩, ⟨800, true, .ja, false⟩] = 100 ∧
    ersatzbetragCent [⟨100, true, .ja, true⟩, ⟨200, true, .ja, true⟩] = 300 ∧ ersatzbetragCent [] = 0 ∧
    ersatzbetragCent [⟨100, true, .offen, true⟩, ⟨200, true, .ja, true⟩] = 200 ∧
    offenerBetragCent [⟨100, true, .offen, true⟩, ⟨200, true, .ja, true⟩, ⟨400, false, .offen, true⟩] = 100 := by decide

/-- Befund: Ein feststehendes Nein (nicht nachgewiesen oder nicht zuordenbar) schlägt eine offene Erforderlichkeit. -/
theorem nein_schlaegt_offen :
    ersatzfaehig ⟨100, false, .offen, true⟩ = .nein ∧ ersatzfaehig ⟨100, true, .offen, false⟩ = .nein ∧
    ersatzfaehig ⟨100, true, .offen, true⟩ = .offen ∧ ersatzfaehig ⟨100, true, .nein, true⟩ = .nein ∧
    ersatzfaehig ⟨100, true, .ja, true⟩ = .ja := by decide

/-- § 38 Abs 4 KBGG: Für nachträgliche Anpassungen oder Investitionen, insbesondere technischer Natur, die anlässlich der Vollziehung oder
    von Änderungen des Gesetzes erforderlich werden, ist Abs 3 sinngemäß anzuwenden: Auch sie sind nur ersatzfähig, wenn sie
    nachgewiesen, erforderlich und zuordenbar sind.
    @key p38/abs4 -/
def ersatzfaehigNachtraeglich (a : Aufwand) : Wertung := ersatzfaehig a

/-- Befund: Abs 4 stellt die nachträglichen Anpassungen den einmaligen Aufwendungen gleich. -/
theorem abs4_wie_abs3 (a : Aufwand) : ersatzfaehigNachtraeglich a = ersatzfaehig a := rfl

/-- § 38 Abs 2 Satz 3 KBGG: Die Pauschalbeträge sind neu festzusetzen, wenn die anteiligen Verwaltungsaufwendungen um mehr als 5 vH zu-
    oder abnehmen. Der Vergleich: Die Änderung `neu` gegenüber `alt` (in Cent) beträgt mehr als 5 vH von `alt`.
    @key p38/abs2/satz3 -/
def neuFestsetzungErforderlich (altCent neuCent : Nat) : Bool :=
  decide (5 * altCent < 100 * (if neuCent ≤ altCent then altCent - neuCent else neuCent - altCent))

/-- Befund: Genau 5 vH lösen nicht aus, mehr als 5 vH lösen aus (Zunahme und Abnahme). -/
theorem neufestsetzung_grenzen :
    neuFestsetzungErforderlich 10000 10500 = false ∧ neuFestsetzungErforderlich 10000 10501 = true ∧
    neuFestsetzungErforderlich 10000 9500 = false ∧ neuFestsetzungErforderlich 10000 9499 = true ∧
    neuFestsetzungErforderlich 10000 10000 = false ∧ neuFestsetzungErforderlich 0 1 = true := by decide

/-- § 38 Abs 2 Satz 4 KBGG: Mit Wirkung ab 1. Jänner eines jeden Jahres sind die Pauschalbeträge mit der Aufwertungszahl des jeweiligen
    Kalenderjahres (§ 108a ASVG) zu vervielfachen und auf einen Cent zu runden. Die Aufwertungszahl steht als Bruch aus Zähler und Nenner
    (Eingabe, etwa tausendstel); gerundet wird kaufmännisch (ab einem halben Cent auf).
    @key p38/abs2/satz4 -/
def aufgewertetCent (pauschaleCent zaehler nenner : Nat) : Nat := (2 * pauschaleCent * zaehler + nenner) / (2 * nenner)

/-- Befund: Die Aufwertung rundet kaufmännisch; mit Zahl 1 bleibt der Betrag; beidseitiger Grenzfall: 1,5 Cent auf 2. -/
theorem aufwertung_grenzen :
    aufgewertetCent 10000 1 1 = 10000 ∧ aufgewertetCent 10000 1035 1000 = 10350 ∧ aufgewertetCent 1 3 2 = 2 ∧
    aufgewertetCent 1 29 20 = 1 ∧ aufgewertetCent 3 1 2 = 2 := by decide

/-! ## Verrechnung (§ 39) -/

/-- § 39 Satz 2 KBGG: Die Endabrechnung ist jährlich im Nachhinein vorzunehmen: für das Jahr `jahr` frühestens im Folgejahr (Annahme:
    „im Nachhinein“ heißt nach Ablauf des Jahres).
    @key p39/t1/satz2 -/
def endabrechnungMoeglich (abrechnungsjahr aktuellesJahr : Nat) : Bool := decide (abrechnungsjahr < aktuellesJahr)

/-- Befund: Das laufende Jahr kann noch nicht endabgerechnet werden, das Vorjahr schon. -/
theorem endabrechnung_grenzen :
    endabrechnungMoeglich 2027 2027 = false ∧ endabrechnungMoeglich 2027 2028 = true ∧ endabrechnungMoeglich 2027 2026 = false := by decide

end AustrianLawLean.KBGG.FinanzierungAufwandsersatz
