import AustrianLawLean.Grundlagen.Wertung

/-!
# Einfuhrumsatzsteuer: Erstattung, Erlass und Fehlbetrag (§ 26 UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Umsatzsteuergesetz 1994 (UStG 1994, Gesetzesnummer `10004873`): § 26 (`NOR40254355`).

§ 26 ist im Modul `Einfuhr.Einfuhrumsatzsteuer` schon zum großen Teil modelliert (Zuständigkeit nach Abs 3, Fälligkeit nach Abs 5 lit a, Schuldner nach Abs 5 lit e, Vorsteuerabzug aus der Einfuhrumsatzsteuer). Hier steht, was dort fehlt: die Erstattung und der Erlass (Abs 1 Satz 2) und der Fehlbetrag bei unrichtiger Zollanmeldung (Abs 5 lit d). Die Fassung ab 1. Jänner 2027 (`NOR40279897`) ändert Abs 3 Z 2 (Bescheid wegen Verdachts eines Finanzvergehens) und ist dort behandelt.

Zitate:
* **§ 26 UStG:**
  * § 26 Abs 1 Satz 1: „Soweit in diesem Bundesgesetz nichts anderes bestimmt ist, gelten für die Einfuhrumsatzsteuer die Rechtsvorschriften für Zölle sinngemäß; ausgenommen sind die Vorschriften über den passiven Veredlungsverkehr und Art. 124 Abs. 1 lit. e des Zollkodex.“
  * § 26 Abs 1 Satz 2: „Eine Erstattung oder ein Erlaß der Einfuhrumsatzsteuer findet in den Fällen der Art. 116 bis 123 des Zollkodex statt, ausgenommen der Antragsteller ist in vollem Umfang zum Vorsteuerabzug berechtigt; diese Einschränkung gilt in den Fällen des des Art. 116 Abs. 1 lit. a des Zollkodex nicht, wenn ein ausdrücklicher Antrag auf Erstattung oder Erlaß der Einfuhrumsatzsteuer gestellt wird.“
  * § 26 Abs 2: „In der Zollanmeldung von einfuhrumsatzsteuerbaren Waren sind auch alle für die Festsetzung der Einfuhrumsatzsteuer maßgeblichen Angaben zu machen und die erforderlichen Unterlagen beizufügen.“
  * § 26 Abs 3 Z 1: „Für die Erhebung der Einfuhrumsatzsteuer ist das Zollamt Österreich zuständig.“
  * § 26 Abs 3 Z 2 Satz 1: „Abweichend davon sind für die Einhebung und zwangsweise Einbringung der Einfuhrumsatzsteuer unter folgenden Voraussetzungen die Finanzämter zuständig:“
  * § 26 Abs 3 Z 2 Strich 1: „Die Einfuhrumsatzsteuerschuld ist nach Art. 77 des Zollkodex entstanden und es handelt sich um keine nachträgliche Berichtigung,“
  * § 26 Abs 3 Z 2 Strich 2: „der Schuldner der Einfuhrumsatzsteuer ist Unternehmer (§ 2), im Inland zur Umsatzsteuer erfasst und die Gegenstände werden für sein Unternehmen eingeführt und“
  * § 26 Abs 3 Z 2 Strich 3: „der Schuldner der Einfuhrumsatzsteuer erklärt in der Zollanmeldung, dass er von dieser Regelung Gebrauch macht.“
  * § 26 Abs 4: „Die Abs. 1 bis 3 gelten entsprechend für Gegenstände, die nicht Waren im Sinne des Zollrechts sind und für die keine Zollvorschriften bestehen.“
  * § 26 Abs 5 Satz 1: „In den Fällen des Abs. 3 Z 2 gilt weiters Folgendes:“
  * § 26 Abs 5 lit a: „Die Einfuhrumsatzsteuer wird am 15. des Kalendermonates, der dem Tage der Verbuchung auf dem Abgabenkonto folgt, frühestens am 15. Tag des auf den Voranmeldungszeitraum, in dem die Einfuhrumsatzsteuerschuld entsteht, zweitfolgenden Kalendermonates fällig.“
  * § 26 Abs 5 lit b: „Die Gebarung der Einfuhrumsatzsteuer ist mit jener der Umsatzsteuer in laufender Rechnung zusammengefasst zu verbuchen.“
  * § 26 Abs 5 lit c: „Einfuhrumsatzsteuerschulden, die in einem Kalendermonat entstanden sind, gelten für die Einhebung und zwangsweise Einbringung als eine Abgabe.“
  * § 26 Abs 5 lit d: „Wurde eine unrichtige Zollanmeldung eingereicht, so gilt ein sich daraus ergebender Fehlbetrag an Einfuhrumsatzsteuer als nicht entrichtete Abgabe im Sinne des Finanzstrafgesetzes.“
  * § 26 Abs 5 lit e Satz 1: „Im Falle der indirekten Vertretung ist der Anmelder nicht Schuldner der Einfuhrumsatzsteuer, wenn dem Anmelder ein schriftlicher Auftrag des Vertretenen zur Anwendung der Regelung des Abs. 3 Z 2 vorliegt.“
  * § 26 Abs 5 lit e Satz 2: „Dies gilt nicht, wenn der Zollanmeldung unrichtige Angaben zugrunde liegen und der Anmelder wusste oder vernünftigerweise hätte wissen müssen, dass die Angaben unrichtig sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 26 (2 Treffer). Nicht abgefragt: VwGH und VfGH (die einschlägigen VwGH-Rechtssätze zu § 26 stehen im Modul `Einfuhr.Einfuhrumsatzsteuer`).
* **RS0124512** (`ECLI:AT:OGH0002:2009:RS0124512`, 13Os9/08k; 13Os27/09h; 13Os83/11x; 2011-11-17): »Diese fällt nur bei einer aus dem Drittlandsgebiet unmittelbar in das Inland erfolgenden Einfuhr an.« Eingeordnet als Bestätigung des Wortlauts (Einfuhr aus dem Drittland in das Inland); das Modell der Einfuhr (`Einfuhrumsatzsteuer.einfuhr_nur_inland`) bildet das ab. Kein Rechtsprechungssatz im Sinn von AGENTS.md.
* RS0036195 (zu § 26 Abs 2, 8 und 9 UStG 1972, Übergangsvorschriften von 1972 zum alten Steuersatz): gelesen und gestrichen; sie betrifft nicht § 26 UStG 1994.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 26 Abs 1 Satz 2: „diese Einschränkung gilt in den Fällen des des Art. 116 Abs. 1 lit. a des Zollkodex nicht, wenn ein ausdrücklicher Antrag auf Erstattung oder Erlaß der Einfuhrumsatzsteuer gestellt wird“ (Doppelwort „des des“ im Text): Das Modell liest die Einschränkung als die Ausnahme für den vollen Vorsteuerabzug.
* § 26 Abs 5 lit d: Die Bestimmung gilt „in den Fällen des Abs. 3 Z 2“; was bei einer unrichtigen Zollanmeldung außerhalb davon gilt, sagt sie nicht (`none`).

## Befunde

* **Wer nicht voll vorsteuerabzugsberechtigt ist, bekommt Erstattung oder Erlass in den Fällen der Art. 116 bis 123 (`EinfuhrVerfahren.ohne_vollen_abzug_erstattung`).**
* **Wer voll vorsteuerabzugsberechtigt ist, bekommt sie nicht, außer im Fall des Art. 116 Abs. 1 lit. a mit ausdrücklichem Antrag (`EinfuhrVerfahren.voller_abzug_nur_mit_antrag_bei_lit_a`).**
* **Außerhalb der Art. 116 bis 123 regelt der Satz nichts (`EinfuhrVerfahren.ausserhalb_nicht_geregelt`).**
* **Der Fehlbetrag gilt nur bei unrichtiger Anmeldung als nicht entrichtete Abgabe (`EinfuhrVerfahren.fehlbetrag_gilt_nur_bei_unrichtiger_anmeldung`).**

**Annahmen:** Die Fälle des Zollkodex sind Eingaben; die Rechtsfolge „findet statt“ ist `some true`, „findet nicht statt“ `some false`. Der Fehlbetrag ist ein Betrag in Cent.

## Mutationstest

Letzter Lauf (`tools/mutiere.py`): 14 Mutanten, 12 gültig, 12 getötet, 0 überlebt, 2 ungültig. Keine Zeile offen.

## Nicht modelliert

* @nicht-modelliert p26/abs1/satz1: Siehe Modul `Einfuhr.Einfuhrumsatzsteuer`: Die sinngemäße Geltung der Zollvorschriften und die Beschränkung auf die Einfuhr aus dem Drittland in das Inland (`Einfuhrumsatzsteuer.einfuhr_nur_inland`) stehen dort; die Ausnahmen (passiver Veredlungsverkehr, Art. 124 Abs. 1 lit. e) sind Verweisungen auf das Zollrecht.
* @nicht-modelliert p26/abs2: Pflicht, in der Zollanmeldung alle für die Festsetzung maßgeblichen Angaben zu machen und Unterlagen beizufügen: Verfahrenspflicht ohne Zahl oder Frist.
* @nicht-modelliert p26/abs3: Siehe Modul `Einfuhr.Einfuhrumsatzsteuer`: Zuständigkeit des Zollamts und Ausnahme der Finanzämter (`Einfuhrumsatzsteuer.zustaendig`), in beiden Fassungen.
* @nicht-modelliert p26/abs4: Entsprechende Geltung der Abs 1 bis 3 für Gegenstände, die keine Waren im Sinn des Zollrechts sind: Verweisung ohne eigene Rechenregel.
* @nicht-modelliert p26/abs5/satz1: Einleitung zu lit a bis e (Fälle des Abs 3 Z 2); ohne eigene Regel.
* @nicht-modelliert p26/abs5/lita: Siehe Modul `Einfuhr.Einfuhrumsatzsteuer`: Fälligkeit (`Einfuhrumsatzsteuer.faelligMonat`).
* @nicht-modelliert p26/abs5/litb: Gebarung der Einfuhrumsatzsteuer mit jener der Umsatzsteuer in laufender Rechnung verbucht: Buchungsregel ohne Rechenregel.
* @nicht-modelliert p26/abs5/litc: Einfuhrumsatzsteuerschulden eines Kalendermonats gelten für Einhebung und Einbringung als eine Abgabe: Fiktion ohne Rechenregel.
* @nicht-modelliert p26/abs5/lite: Siehe Modul `Einfuhr.Einfuhrumsatzsteuer`: Schuldner bei indirekter Vertretung (`Einfuhrumsatzsteuer.anmelderSchuldner`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 26 UStG 1994 (Abs 1 Satz 2, Abs 5 lit d), OGH RS0124512 | `voller_abzug_nur_mit_antrag_bei_lit_a`, `ohne_vollen_abzug_erstattung`, `fehlbetrag_gilt_nur_bei_unrichtiger_anmeldung`

namespace AustrianLawLean.UStG.EinfuhrVerfahren

/-! ## Erstattung und Erlass der Einfuhrumsatzsteuer (§ 26 Abs 1 Satz 2) -/

/-- Der Zollkodex-Fall, aus dem die Erstattung oder der Erlass verlangt wird. -/
inductive Fall where
  /-- Art. 116 Abs. 1 lit. a des Zollkodex. -/
  | art116Abs1LitA
  /-- Ein anderer Fall der Art. 116 bis 123 des Zollkodex. -/
  | art116Bis123Sonst
  /-- Ein Fall außerhalb der Art. 116 bis 123. -/
  | ausserhalb
  deriving DecidableEq, Repr

/-- § 26 Abs 1 Satz 2: In den Fällen der Art. 116 bis 123 des Zollkodex findet Erstattung oder Erlass statt, ausgenommen der Antragsteller ist
    in vollem Umfang zum Vorsteuerabzug berechtigt; im Fall des Art. 116 Abs. 1 lit. a gilt diese Einschränkung nicht, wenn ein ausdrücklicher
    Antrag gestellt wird. `none`: Der Satz regelt den Fall nicht (außerhalb der Art. 116 bis 123).
    @key 10004873/p26/abs1/satz2 -/
def erstattungOderErlass (f : Fall) (vollerVorsteuerabzug ausdruecklicherAntrag : Bool) : Option Bool :=
  match f with
  | .ausserhalb => none
  | .art116Abs1LitA => some (!vollerVorsteuerabzug || ausdruecklicherAntrag)
  | .art116Bis123Sonst => some !vollerVorsteuerabzug

theorem ohne_vollen_abzug_erstattung (f : Fall) (h : f ≠ .ausserhalb) (a : Bool) : erstattungOderErlass f false a = some true := by
  cases f <;> simp_all [erstattungOderErlass]

theorem voller_abzug_nur_mit_antrag_bei_lit_a :
    erstattungOderErlass .art116Abs1LitA true false = some false ∧ erstattungOderErlass .art116Abs1LitA true true = some true ∧
      erstattungOderErlass .art116Bis123Sonst true true = some false := by
  decide

theorem ausserhalb_nicht_geregelt (v a : Bool) : erstattungOderErlass .ausserhalb v a = none := rfl

/-! ## Unrichtige Zollanmeldung (§ 26 Abs 5 lit d) -/

/-- § 26 Abs 5 lit d (in den Fällen des Abs 3 Z 2): Ein Fehlbetrag an Einfuhrumsatzsteuer aus einer unrichtigen Zollanmeldung gilt als nicht
    entrichtete Abgabe im Sinne des Finanzstrafgesetzes. Der Betrag in Cent; bei richtiger Anmeldung regelt die Bestimmung nichts (`none`).
    @key 10004873/p26/abs5/litd -/
def nichtEntrichteteAbgabe (abs3Z2 unrichtigeAnmeldung : Bool) (fehlbetrag : Nat) : Option Nat :=
  if abs3Z2 && unrichtigeAnmeldung then some fehlbetrag else none

theorem fehlbetrag_gilt_nur_bei_unrichtiger_anmeldung (b : Nat) :
    nichtEntrichteteAbgabe true true b = some b ∧ nichtEntrichteteAbgabe true false b = none ∧ nichtEntrichteteAbgabe false true b = none := by
  simp [nichtEntrichteteAbgabe]

end AustrianLawLean.UStG.EinfuhrVerfahren