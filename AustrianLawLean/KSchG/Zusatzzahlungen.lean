import AustrianLawLean.KSchG.Informationspflichten

/-!
# Kosten telefonischer Kontaktaufnahme und zusätzliche Zahlungen (§§ 6b, 6c KSchG)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`):
§ 6b (`NOR40162140`) und § 6c (`NOR40162141`), beide in der Fassung BGBl. I Nr. 33/2014 (§ 6c Abs 4 in der Fassung BGBl. I Nr. 59/2026 mit Verweis auf § 5a Abs 2).

Zitate:
* **§ 6b KSchG:** „Hat der Unternehmer einen Telefonanschluss eingerichtet, um im Zusammenhang mit geschlossenen Verbraucherverträgen seinen Vertragspartnern eine telefonische Kontaktnahme mit ihm zu ermöglichen, so darf er einem Verbraucher, der diese
  Möglichkeit in Anspruch nimmt, dafür kein Entgelt anlasten. Das Recht von Anbietern von Telekommunikationsdiensten, Entgelte für eigentliche Kommunikationsdienstleistungen zu verlangen, bleibt dadurch unberührt.“
* **§ 6c Abs 1 KSchG:** „Eine Vereinbarung, mit der sich ein Verbraucher neben dem für die Hauptleistung vereinbarten Entgelt zu weiteren Zahlungen – etwa als Entgelt für eine Zusatzleistung des Unternehmers – verpflichtet, kommt nur wirksam zustande, wenn ihr
  der Verbraucher ausdrücklich zustimmt. Eine solche Zustimmung liegt insbesondere dann nicht vor, wenn der Verbraucher zur Vermeidung einer Vertragserklärung eine vom Unternehmer vorgenommene Voreinstellung ablehnen müsste, diese Ablehnung jedoch
  unterlässt.“
* **§ 6c Abs 2 KSchG:** „Fehlt die nach Abs. 1 erforderliche Zustimmung, so hat der Unternehmer dem Verbraucher geleistete zusätzliche Zahlungen zurückzuerstatten.“
* **§ 6c Abs 3 KSchG:** „Der Verbraucher kann die Wirksamkeit der Vereinbarung nachträglich herbeiführen, indem er dieser im Sinn des Abs. 1 ausdrücklich zustimmt.“
* **§ 6c Abs 4 KSchG:** „Die Abs. 1 bis 3 gelten nicht für die in § 5a Abs. 2 Z 3 bis 8, 10 bis 12, 14 und 15 angeführten Verträge.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026: `ris.py judikatur "KSchG §6b"` (Justiz, 2 Treffer, mit Text gelesen), `ris.py judikatur "KSchG §6c"` (Justiz): 0 Treffer.
* **§ 6b, OGH RS0132016** (`ECLI:AT:OGH0002:2018:RS0132016`, 4 Ob 169/17g, 22. 3. 2018): »Soweit § 6b KSchG einen Zusammenhang mit dem geschlossenen Vertrag verlangt, ist diese Bestimmung weit zu verstehen und geht insbesondere über die den Unternehmer
  treffenden Hauptleistungspflichten hinaus. Erfasst werden sämtliche Anfragen, Reklamationen oder Beschwerden des Verbrauchers an den Unternehmer im Zusammenhang mit der Vertragsabwicklung.« Das Modell bildet das als Anlässe `anfrage`, `reklamation`, `beschwerde` ab.
* **§ 6b, OGH RS0132252** (`ECLI:AT:OGH0002:2018:RS0132252`, 6 Ob 140/18h, 31. 8. 2018): »Die Bestimmung des § 6b KSchG steht einer kostenpflichtigen Bestellhotline für Neukunden nicht entgegen.« Das Modell bildet das als Anlass `bestellhotlineNeukunde` ab.

## Spannungen

Keine belegt. Die Weite des Zusammenhangs (RS0132016) und die Ausnahme der Bestellhotline für Neukunden (RS0132252) sind zwei Auslegungen derselben Bestimmung, die nebeneinander stehen: Maßgeblich ist, ob die Kontaktaufnahme einen geschlossenen Vertrag betrifft (Abwicklung) oder noch keinen (Bestellung).

## Befunde

* **§ 6b: Der Unternehmer darf für die Kontaktnahme zu einem geschlossenen Vertrag nichts anlasten (`entgelt_verboten_gdw`), wohl aber für die Bestellhotline für Neukunden (`neukunden_hotline_zulaessig`, RS0132252); Anfragen, Reklamationen und Beschwerden sind
  alle erfasst (`abwicklung_immer_erfasst`, RS0132016). Das Entgelt des Telekommunikationsanbieters für die Kommunikationsdienstleistung bleibt unberührt (`telekom_entgelt_bleibt`).**
* **§ 6c: Eine Zusatzzahlung ist nur bei ausdrücklicher Zustimmung wirksam; das Unterlassen der Ablehnung einer Voreinstellung ist keine Zustimmung (`nur_ausdrueckliche_zustimmung`, `voreinstellung_keine_zustimmung`); für ausgenommene Verträge sagt § 6c nichts, sie gelten nicht als „wirksam“ (`ausgenommen_nicht_geregelt`); fehlt die Zustimmung, sind
  geleistete Zahlungen zu erstatten (`fehlende_zustimmung_erstattung`), und die Wirksamkeit lässt sich durch ausdrückliche Zustimmung nachträglich herbeiführen (`nachtraeglich_wirksam`).**
* **§ 6c Abs 4 nimmt die Verträge der § 5a Abs 2 Z 3 bis 8, 10 bis 12, 14 und 15 aus; nicht ausgenommen sind Z 1, 2, 9, 13 und 16 (`ausnahme_abs4_genau`).** Insbesondere gilt § 6c auch für Verträge, die dem FAGG unterliegen (Z 2), obwohl diese von den Informationspflichten
  des § 5a ausgenommen sind (`fagg_vertrag_nicht_ausgenommen`); das ist der Wortlaut, ob es gewollt ist, wurde nicht untersucht.
* **Nicht-Leerheit:** `hotline_beispiele`, `zusatzzahlung_beispiele`.

**Annahmen:** (1) Mit „Zustimmung“ ist die Zustimmung zur Vereinbarung über die Zusatzzahlung gemeint; eine Zustimmung durch schlüssiges Handeln, die nicht „ausdrücklich“ ist, genügt nicht (Wortlaut „ausdrücklich“). (2) Ein Vertrag, auf den mehrere
Ausnahmen des § 5a Abs 2 zutreffen, ist ausgenommen, wenn mindestens eine davon in Abs 4 genannt ist (`ausgenommenAbs4`). (3) Die Rückerstattung umfasst die geleisteten zusätzlichen Zahlungen in voller Höhe.

## Nicht modelliert

* § 6b: Der Begriff des Telefonanschlusses ‚eingerichtet, um im Zusammenhang mit geschlossenen Verbraucherverträgen eine telefonische Kontaktnahme zu ermöglichen‘ ist als Tatsache `eingerichtet` geführt; die Höhe des erlaubten Entgelts der Telekommunikationsanbieter und das
  Telekommunikationsrecht sind nicht modelliert.
* § 6c: Was eine ‚weitere Zahlung neben dem für die Hauptleistung vereinbarten Entgelt‘ und eine „Voreinstellung“ ist; die Rechtsfolge einer fehlenden Zustimmung über die Rückerstattung hinaus (der Wortlaut sagt „kommt nur wirksam zustande“); Verzinsung der Rückerstattung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6b, 6c KSchG (Hotline, Zusatzentgelte, Voreinstellung) | `entgelt_verboten_gdw`, `voreinstellung_keine_zustimmung`, `ausgenommen_nicht_geregelt`, `ausnahme_abs4_genau`, `nachtraeglich_wirksam`

namespace AustrianLawLean.KSchG.Zusatzzahlungen

open AustrianLawLean.KSchG.Informationspflichten

/-! ## Kosten telefonischer Kontaktaufnahme (§ 6b KSchG) -/

/-- Anlass des Anrufs beim Unternehmer. -/
inductive Anlass where
  /-- Eine Bestellhotline für Neukunden, also vor einem Vertrag (RS0132252). -/
  | bestellhotlineNeukunde
  /-- Eine Anfrage im Zusammenhang mit der Vertragsabwicklung (RS0132016). -/
  | anfrage
  /-- Eine Reklamation (RS0132016). -/
  | reklamation
  /-- Eine Beschwerde (RS0132016). -/
  | beschwerde
  deriving DecidableEq, Repr

/-- Betrifft der Anruf einen geschlossenen Vertrag (und damit die Abwicklung)? -/
def betrifftGeschlossenenVertrag : Anlass → Bool
  | .bestellhotlineNeukunde => false
  | _ => true

/-- § 6b Satz 1: Darf der Unternehmer dem Verbraucher für den Anruf ein Entgelt anlasten? Nein, wenn er den Anschluss für geschlossene Verbraucherverträge eingerichtet hat und der Anruf einen geschlossenen Vertrag betrifft. -/
def darfEntgeltAnlasten (eingerichtet : Bool) (a : Anlass) : Bool := !(eingerichtet && betrifftGeschlossenenVertrag a)

/-- Befund (§ 6b Satz 1): Das Entgelt ist verboten genau dann, wenn der Anschluss für geschlossene Verträge eingerichtet ist und der Anruf einen geschlossenen Vertrag betrifft. -/
theorem entgelt_verboten_gdw (e : Bool) (a : Anlass) :
    darfEntgeltAnlasten e a = false ↔ (e = true ∧ betrifftGeschlossenenVertrag a = true) := by
  simp [darfEntgeltAnlasten]

/-- Rechtsprechungssatz (RS0132016): Anfragen, Reklamationen und Beschwerden im Zusammenhang mit der Vertragsabwicklung sind immer erfasst, wenn der Anschluss dafür eingerichtet ist. -/
theorem abwicklung_immer_erfasst :
    darfEntgeltAnlasten true .anfrage = false ∧ darfEntgeltAnlasten true .reklamation = false ∧ darfEntgeltAnlasten true .beschwerde = false := by
  decide

/-- Rechtsprechungssatz (RS0132252): Eine kostenpflichtige Bestellhotline für Neukunden steht § 6b nicht entgegen. -/
theorem neukunden_hotline_zulaessig (e : Bool) : darfEntgeltAnlasten e .bestellhotlineNeukunde = true := by
  cases e <;> rfl

/-- § 6b Satz 2: Das Recht des Telekommunikationsanbieters, Entgelte für eigentliche Kommunikationsdienstleistungen zu verlangen, bleibt unberührt (unabhängig vom Anlass und davon, ob der Unternehmer einen Anschluss eingerichtet hat). -/
def anbieterDarfVerlangen (_eingerichtet : Bool) (_a : Anlass) : Bool := true

/-- Befund (§ 6b Satz 2): Das Verbot für den Unternehmer ändert nichts am Entgelt des Telekommunikationsanbieters. -/
theorem telekom_entgelt_bleibt (e : Bool) (a : Anlass) : anbieterDarfVerlangen e a = true := rfl

/-- Beispiele (alle Ausgänge): Eine Hotline für Reklamationen: kein Entgelt. Dieselbe Hotline für eine Neukundenbestellung: Entgelt zulässig. Kein Anschluss eingerichtet: kein Verbot. -/
theorem hotline_beispiele :
    darfEntgeltAnlasten true .reklamation = false ∧ darfEntgeltAnlasten true .bestellhotlineNeukunde = true ∧
    darfEntgeltAnlasten false .reklamation = true := by
  decide

/-! ## Zusätzliche Zahlungen (§ 6c KSchG) -/

/-- Wie der Verbraucher einer Vereinbarung über eine Zusatzzahlung zugestimmt hat. -/
inductive Zustimmung where
  /-- Ausdrückliche Zustimmung (Abs 1 Satz 1). -/
  | ausdruecklich
  /-- Der Verbraucher hat eine vom Unternehmer vorgenommene Voreinstellung nicht abgelehnt (Abs 1 Satz 2: keine Zustimmung). -/
  | voreinstellungNichtAbgelehnt
  /-- Keine Zustimmung. -/
  | keine
  deriving DecidableEq, Repr

/-- § 6c Abs 4: Ist die Ausnahme Z `a` des § 5a Abs 2 in Abs 4 genannt (Z 3 bis 8, 10 bis 12, 14 und 15)? -/
def ausnahmeAbs4Genannt : Ausnahme → Bool
  | .z3SozialeDienstleistung | .z4Gesundheit | .z5Gluecksspiel | .z6Finanz | .z7Liegenschaft | .z8BauUndWohnraum => true
  | .z10Teilzeitnutzung | .z11Amtstraeger | .z12Haustuerlieferung | .z14Automat | .z15Fernsprecher => true
  | .z1TaeglichesLeben | .z2Fagg | .z9Pauschalreise | .z13Personenbefoerderung | .z16Zwangsvollstreckung => false

/-- § 6c Abs 4 (Annahme 2): Der Vertrag ist von § 6c ausgenommen, wenn mindestens eine seiner Ausnahmen aus § 5a Abs 2 in Abs 4 genannt ist. -/
def ausgenommenAbs4 (ausnahmen : List Ausnahme) : Bool := ausnahmen.any ausnahmeAbs4Genannt

/-- Wirkung der Vereinbarung über die Zusatzzahlung nach § 6c. -/
inductive Wirkung where
  /-- Wirksam zustande gekommen (ausdrückliche Zustimmung). -/
  | wirksam
  /-- Nicht wirksam zustande gekommen (Zustimmung fehlt). -/
  | unwirksam
  /-- Der Vertrag ist nach Abs 4 ausgenommen: § 6c sagt nichts (nicht „wirksam“; andere Regeln bestimmen das). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 6c Abs 1 und 4: Kommt die Vereinbarung über die Zusatzzahlung wirksam zustande? Nur bei ausdrücklicher Zustimmung; für Verträge nach Abs 4 sagt § 6c nichts. -/
def wirkung (ausnahmen : List Ausnahme) (z : Zustimmung) : Wirkung :=
  if ausgenommenAbs4 ausnahmen then .nichtGeregelt else if z = .ausdruecklich then .wirksam else .unwirksam

/-- § 6c Abs 2 (Annahme 3): Was ist zurückzuerstatten? Alle geleisteten zusätzlichen Zahlungen, wenn die Zustimmung nach Abs 1 fehlt (nicht bei Verträgen nach Abs 4). -/
def erstattungCent (ausnahmen : List Ausnahme) (z : Zustimmung) (geleistetCent : Nat) : Nat :=
  if wirkung ausnahmen z = .unwirksam then geleistetCent else 0

/-- § 6c Abs 3: Wirkung nach nachträglicher Zustimmung: Eine ausdrückliche Zustimmung nachträglich führt die Wirksamkeit herbei, jede andere nicht. -/
def wirkungNachNachtraeglicherZustimmung (ausnahmen : List Ausnahme) (urspruenglich nachtraeglich : Zustimmung) : Wirkung :=
  if ausgenommenAbs4 ausnahmen then .nichtGeregelt
  else if urspruenglich = .ausdruecklich || nachtraeglich = .ausdruecklich then .wirksam else .unwirksam

/-- Befund (§ 6c Abs 1): Ohne Ausnahme nach Abs 4 ist die Vereinbarung nur bei ausdrücklicher Zustimmung wirksam. -/
theorem nur_ausdrueckliche_zustimmung (z : Zustimmung) :
    wirkung [] z = .wirksam ↔ z = .ausdruecklich := by
  cases z <;> simp [wirkung, ausgenommenAbs4]

/-- Befund (§ 6c Abs 1 Satz 2): Das Unterlassen der Ablehnung einer Voreinstellung ist keine Zustimmung. -/
theorem voreinstellung_keine_zustimmung : wirkung [] .voreinstellungNichtAbgelehnt = .unwirksam := by
  decide

/-- Befund (§ 6c Abs 2): Fehlt die Zustimmung (ohne Ausnahme nach Abs 4), ist alles Geleistete zu erstatten; mit Zustimmung nichts. -/
theorem fehlende_zustimmung_erstattung (g : Nat) :
    erstattungCent [] .voreinstellungNichtAbgelehnt g = g ∧ erstattungCent [] .keine g = g ∧ erstattungCent [] .ausdruecklich g = 0 := by
  simp [erstattungCent, wirkung, ausgenommenAbs4]

/-- Befund (§ 6c Abs 3): Die Wirksamkeit lässt sich durch ausdrückliche Zustimmung nachträglich herbeiführen, durch eine Zustimmung anderer Art nicht. -/
theorem nachtraeglich_wirksam :
    wirkungNachNachtraeglicherZustimmung [] .keine .ausdruecklich = .wirksam ∧
    wirkungNachNachtraeglicherZustimmung [] .keine .voreinstellungNichtAbgelehnt = .unwirksam ∧
    wirkungNachNachtraeglicherZustimmung [] .keine .keine = .unwirksam := by
  decide

/-- Befund (§ 6c Abs 4): Für einen ausgenommenen Vertrag ist weder „wirksam“ noch „unwirksam“ gesagt, und es ist nichts zu erstatten. -/
theorem ausgenommen_nicht_geregelt (a : Ausnahme) (rest : List Ausnahme) (h : ausnahmeAbs4Genannt a = true) (z : Zustimmung) (g : Nat) :
    wirkung (a :: rest) z = .nichtGeregelt ∧ erstattungCent (a :: rest) z g = 0 := by
  simp [wirkung, erstattungCent, ausgenommenAbs4, h]

/-- Befund (§ 6c Abs 4): Genau die Ausnahmen Z 3 bis 8, 10 bis 12, 14 und 15 sind genannt; nicht genannt sind Z 1, 2, 9, 13 und 16. -/
theorem ausnahme_abs4_genau (a : Ausnahme) :
    ausnahmeAbs4Genannt a = false ↔
      (a = .z1TaeglichesLeben ∨ a = .z2Fagg ∨ a = .z9Pauschalreise ∨ a = .z13Personenbefoerderung ∨ a = .z16Zwangsvollstreckung) := by
  cases a <;> simp [ausnahmeAbs4Genannt]

/-- Befund (§ 6c Abs 4): Für Verträge, die dem FAGG unterliegen (§ 5a Abs 2 Z 2), gilt § 6c nach dem Wortlaut, obwohl sie von § 5a Abs 1 ausgenommen sind. -/
theorem fagg_vertrag_nicht_ausgenommen :
    ausgenommenAbs4 [Ausnahme.z2Fagg] = false ∧ geschuldet
      ⟨false, true, false, false, false, false, false, false, false, false, false⟩ [Ausnahme.z2Fagg] [] = [] := by
  decide

/-- Beispiele (alle Ausgänge): Ein Mietwagen mit vorangekreuzter Versicherung für 30 Euro (3 000 Cent), die der Verbraucher nicht abgewählt hat: unwirksam, 3 000 Cent zu erstatten. Ausdrücklich zugestimmt: wirksam, nichts zu erstatten. Nachträglich ausdrücklich zugestimmt: wirksam. Finanzdienstleistung (Z 6 genannt):
    ausgenommen, § 6c sagt nichts, nichts zu erstatten. -/
theorem zusatzzahlung_beispiele :
    wirkung [] .voreinstellungNichtAbgelehnt = .unwirksam ∧ erstattungCent [] .voreinstellungNichtAbgelehnt 3000 = 3000 ∧
    wirkung [] .ausdruecklich = .wirksam ∧ erstattungCent [] .ausdruecklich 3000 = 0 ∧
    wirkungNachNachtraeglicherZustimmung [] .voreinstellungNichtAbgelehnt .ausdruecklich = .wirksam ∧
    wirkung [Ausnahme.z6Finanz] .keine = .nichtGeregelt ∧ erstattungCent [Ausnahme.z6Finanz] .keine 3000 = 0 := by
  decide

end AustrianLawLean.KSchG.Zusatzzahlungen
