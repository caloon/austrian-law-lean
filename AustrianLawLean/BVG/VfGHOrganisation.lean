import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Zusammensetzung und Mitglieder des Verfassungsgerichtshofes (Art 147, 148 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 147 (`NOR40263245`), Art. 148 (`NOR40045858`).

Das Modul erfasst, was an Art 147 B-VG eine Rechenregel hat: die Zahl der Mitglieder und Ersatzmitglieder und ihre
Aufteilung auf die Ernennungswege (Abs 1 und 2), den Berufskreis für die auf Vorschlag der Bundesregierung ernannten
Mitglieder, die Mindestzahl der Mitglieder mit ständigem Wohnsitz außerhalb Wiens, den Entfall der Bezüge bei
Verwaltungsbeamten im Dienststand (Abs 2 Satz 4 und 5), die Ernennungsvoraussetzungen (Abs 3: Studium und zehn Jahre
Berufserfahrung), die Unvereinbarkeiten (Abs 4) und ihre Karenzzeiten von fünf und drei Jahren (Abs 5), die Altersgrenze
mit dem 31. Dezember des Jahres, in dem das siebzigste Lebensjahr vollendet wird (Abs 6 Satz 2), den Verlust der
Mitgliedschaft nach drei unentschuldigt versäumten Einladungen (Abs 7), die Diensthoheit (Abs 8) und das Teilnahmerecht des
Präsidenten bei den Budgetverhandlungen (Abs 9). Art 148 verweist nur auf das Verfassungsgerichtshofgesetz und die
Geschäftsordnung. Die Zuständigkeiten des Gerichtshofes stehen in `VfGHZustaendigkeit`, `VfGHWahlen` und `VfGHAnklage`.
Die Richtergarantien der Art 87 und 88, auf die Abs 6 verweist, sind in `Gerichtsbarkeit` behandelt.

Zitate:
* **Art. 147 B-VG:**
  * Art 147 Abs 1: „Der Verfassungsgerichtshof besteht aus einem Präsidenten, einem Vizepräsidenten, zwölf weiteren Mitgliedern und sechs Ersatzmitgliedern.“
  * Art 147 Abs 2 Satz 1: „Den Präsidenten, den Vizepräsidenten, sechs weitere Mitglieder und drei Ersatzmitglieder ernennt der Bundespräsident auf Vorschlag der Bundesregierung; diese Mitglieder und Ersatzmitglieder sind aus dem Kreis der Richter, Verwaltungsbeamten und Professoren eines rechtswissenschaftlichen Faches an einer Universität zu entnehmen.“
  * Art 147 Abs 2 Satz 2: „Die übrigen sechs Mitglieder und drei Ersatzmitglieder ernennt der Bundespräsident auf Grund von Vorschlägen, die für drei Mitglieder und zwei Ersatzmitglieder der Nationalrat und für drei Mitglieder und ein Ersatzmitglied der Bundesrat erstatten.“
  * Art 147 Abs 2 Satz 3: „Drei Mitglieder und zwei Ersatzmitglieder müssen ihren ständigen Wohnsitz außerhalb der Bundeshauptstadt Wien haben.“
  * Art 147 Abs 2 Satz 4: „Verwaltungsbeamte des Dienststandes, die zu Mitgliedern oder Ersatzmitgliedern ernannt werden, sind unter Entfall ihrer Bezüge außer Dienst zu stellen.“
  * Art 147 Abs 2 Satz 5: „Dies gilt nicht für zum Ersatzmitglied ernannte Verwaltungsbeamte, die von allen weisungsgebundenen Tätigkeiten befreit worden sind, für die Dauer dieser Befreiung.“
  * Art 147 Abs 3: „Die Mitglieder und die Ersatzmitglieder des Verfassungsgerichtshofes müssen das Studium der Rechtswissenschaften oder die rechts- und staatswissenschaftlichen Studien abgeschlossen haben und über eine zehnjährige juristische Berufserfahrung verfügen.“
  * Art 147 Abs 4 Satz 1: „Dem Verfassungsgerichtshof können Mitglieder der Bundesregierung, einer Landesregierung, eines allgemeinen Vertretungskörpers oder des Europäischen Parlaments nicht angehören; für Mitglieder eines allgemeinen Vertretungskörpers oder des Europäischen Parlaments, die auf eine bestimmte Gesetzgebungs- oder Funktionsperiode gewählt wurden, dauert die Unvereinbarkeit auch bei vorzeitigem Verzicht auf das Mandat bis zum Ablauf der Gesetzgebungs- oder Funktionsperiode fort.“
  * Art 147 Abs 4 Satz 2: „Endlich können dem Verfassungsgerichtshof Personen nicht angehören, die Angestellte oder sonstige Funktionäre einer politischen Partei sind.“
  * Art 147 Abs 5 Satz 1: „Zum Präsidenten oder Vizepräsidenten des Verfassungsgerichtshofes kann nicht ernannt werden, wer eine der im Abs. 4 bezeichneten Funktionen in den letzten fünf Jahren ausgeübt hat.“
  * Art 147 Abs 5 Satz 2: „Zum sonstigen Mitglied oder Ersatzmitglied des Verfassungsgerichtshofes kann nicht ernannt werden, wer eine dieser Funktionen in den letzten drei Jahren ausgeübt hat.“
  * Art 147 Abs 6 Satz 1: „Auf die Mitglieder und die Ersatzmitglieder des Verfassungsgerichtshofes finden Art. 87 Abs. 1 und 2 und Art. 88 Abs. 2 Anwendung; die näheren Bestimmungen werden in dem gemäß Art. 148 ergehenden Bundesgesetz geregelt.“
  * Art 147 Abs 6 Satz 2: „Als Altersgrenze, nach deren Erreichung ihr Amt endet, wird der 31. Dezember des Jahres bestimmt, in dem das Mitglied oder das Ersatzmitglied das siebzigste Lebensjahr vollendet hat.“
  * Art 147 Abs 7 Satz 1: „Wenn ein Mitglied oder Ersatzmitglied drei aufeinanderfolgenden Einladungen zu einer Verhandlung des Verfassungsgerichtshofes ohne genügende Entschuldigung keine Folge geleistet hat, so hat dies nach seiner Anhörung der Verfassungsgerichtshof festzustellen.“
  * Art 147 Abs 7 Satz 2: „Diese Feststellung hat den Verlust der Mitgliedschaft oder der Eigenschaft als Ersatzmitglied zur Folge.“
  * Art 147 Abs 8: „Die Diensthoheit gegenüber den beim Verfassungsgerichtshof Bediensteten wird vom Präsidenten ausgeübt.“
  * Art 147 Abs 9 Satz 1: „Der Präsident des Verfassungsgerichtshofes ist berechtigt, an den Verhandlungen über die den Verfassungsgerichtshof betreffenden Untergliederungen des Entwurfes des Bundesfinanzgesetzes in den Ausschüssen (Unterausschüssen) des Nationalrates teilzunehmen und auf sein Verlangen jedes Mal gehört zu werden.“
  * Art 147 Abs 9 Satz 2: „Näheres bestimmt das Bundesgesetz über die Geschäftsordnung des Nationalrates.“
  * Art 147 Abs 10: „Durch Bundesgesetz können Zuständigkeiten des Präsidenten des Verfassungsgerichtshofes für die Mitwirkung an der Bestellung von Organen vorgesehen werden.“
* **Art. 148 B-VG:**
  * Art 148: „Die näheren Bestimmungen über die Organisation und das Verfahren des Verfassungsgerichtshofes werden durch ein besonderes Bundesgesetz und auf Grund dieses durch eine vom Verfassungsgerichtshof zu beschließende Geschäftsordnung geregelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text): Art 147 und Art 148 ohne Treffer (0 Treffer heißt nur: unter dieser Norm ist im RIS Justiz nichts verzeichnet, nicht, dass es keine Rechtsprechung gibt). VwGH und VfGH nicht abgefragt. Es gibt nichts zu lesen und einzuordnen.

## Spannungen

Keine belegten Spannungen: Zu diesen Artikeln liegt im Zwischenspeicher keine Rechtsprechung vor, die vom Wortlaut abwiche. Zur Frage, wann ein Lebensjahr vollendet ist (Abs 6 Satz 2), gibt es die Spannung zwischen VwGH 84/03/0354 und VwGH 95/08/0240; sie ist in `Grundlagen/Lebensalter` festgehalten und wirkt hier nur für am 1. Jänner Geborene (`amtImJahrDerAltersgrenze`).

## Befunde

**Wortlautfragen, die das Modell offenlässt (nicht entscheidet):**
* Ob zu den „drei Mitgliedern“ mit Wohnsitz außerhalb Wiens (Abs 2 Satz 3) auch der Präsident und der Vizepräsident zählen, sagt der Text nicht; `wohnsitzquoteErfuellt` nimmt die Zahl der Mitglieder und der Ersatzmitglieder mit Wohnsitz außerhalb Wiens als Eingabe und prüft eine Mindestzahl (`wohnsitz_grenzen`).
* Ob die zehnjährige Berufserfahrung nach Abs 3 mit dem Abschluss des Studiums beginnt, sagt der Text nicht; die Zahl der Jahre juristischer Berufserfahrung ist Eingabe.
* Ob in den letzten fünf (drei) Jahren am Tag, an dem genau fünf (drei) Jahre seit dem Ende einer Funktion vergangen sind, noch gilt, sagt der Text nicht: `karenzHindernis` liefert dort `offen` (`karenz_grenzen`).
* Ob für einen am 1. Jänner Geborenen das 70. Lebensjahr noch im Vorjahr (mit Ablauf des Tages vor dem Geburtstag) oder erst im Jahr des 70. Geburtstages vollendet ist, sagt der Text nicht; für diese Geburtstage liefert `amtImJahrDerAltersgrenze` im Jahr des 70. Geburtstages `offen` (`altersgrenze_grenzen`).
* Wie lange „bis zum Ablauf der Gesetzgebungs- oder Funktionsperiode“ die Unvereinbarkeit nach Mandatsverzicht dauert, ist als letzter Tag der Periode festgelegt (Eingabe); das Gesetz nennt keinen Tag.

**Befunde zu den Rechenregeln:**
* **Die Ernennungswege ergeben die Gesamtzahl (`ernennungswege_summieren`):** Bundesregierung (Präsident, Vizepräsident, sechs Mitglieder, drei Ersatzmitglieder), Nationalrat (drei und zwei) und Bundesrat (drei und eins) ergeben Präsident, Vizepräsident, zwölf weitere Mitglieder und sechs Ersatzmitglieder (Art 147 Abs 1).
* **Der Berufskreis gilt nur für den Vorschlag der Bundesregierung (`berufskreis_beispiele`):** Richter, Verwaltungsbeamte und Professoren eines rechtswissenschaftlichen Faches an einer Universität; für die Vorschläge des Nationalrates und des Bundesrates nennt Abs 2 Satz 1 keinen Kreis.
* **Ernannt wird, wer Studium und zehn Jahre Erfahrung hat (`ernennbarNachAbs3_grenzen`):** neun Jahre reichen nicht, zehn reichen.
* **Die Karenzzeit ist für das Präsidium länger (`karenz_grenzen`):** fünf Jahre für Präsident und Vizepräsident, drei für die übrigen Mitglieder und die Ersatzmitglieder.
* **Der Mandatsverzicht beendet die Unvereinbarkeit nicht (`verzicht_beispiele`):** wer auf eine bestimmte Periode gewählt war, bleibt bis zu deren Ablauf unvereinbar, auch nach vorzeitigem Verzicht.
* **Die Altersgrenze ist ein fester Kalendertag (`altersgrenze_grenzen`):** der 31. Dezember des Jahres, in dem das 70. Lebensjahr vollendet wird; am Tag davor besteht das Amt, am Tag danach nicht.
* **Drei Versäumnisse entscheiden (`versaeumnis_grenzen`):** zwei unentschuldigt versäumte Einladungen in Folge genügen nicht, drei genügen; erst nach Anhörung.

**Annahmen:** (1) Die Zahlen des Abs 1 sind Mindest- und Höchstzahl zugleich (genau 14 Mitglieder, 6 Ersatzmitglieder). (2) Unbestimmte Merkmale (Funktionär einer politischen Partei, genügende Entschuldigung) sind Eingaben vom Typ `Wertung`. (3) Fristen von Jahren rechnen nach `Datum.plusJahre` mit Klemmregel. (4) Die Aufteilung nach Abs 2 Satz 2 nimmt „drei Mitglieder und zwei Ersatzmitglieder“ (Nationalrat) und „drei Mitglieder und ein Ersatzmitglied“ (Bundesrat) als Zahlen; welche Personen das sind, regelt der Text nicht.

**Mutationstest** (`tools/mutiere.py`): 117 Mutanten, 117 gültig, 112 getötet, 5 überlebt, 0 ungültig. Überlebt haben vier Datumsmutanten in `amtImJahrDerAltersgrenze` (Monat 13 oder Tag 32 statt 12 und 31; vor dem Vergleich mit Daten bis zum 31. Dezember wirkungslos, gleichwertig) und ein Operandentausch in `feststellungVerlust` (gleichwertig). Alle Sätze haben einen brechenden Mutanten.

## Nicht modelliert

* @nicht-modelliert art147/abs6/satz1: Verweis auf Art 87 Abs 1 und 2 und Art 88 Abs 2 (Richtergarantien) und auf das Gesetz nach Art 148; der Inhalt der Art 88 steht in `Gerichtsbarkeit`, die näheren Bestimmungen stehen im Verfassungsgerichtshofgesetz; der Satz hat keine eigene Zahl, Frist oder Ausnahme
* @nicht-modelliert art147/abs9/satz2: Verweis auf das Bundesgesetz über die Geschäftsordnung des Nationalrates (Näheres zum Teilnahmerecht); der Inhalt steht nicht im B-VG
* @nicht-modelliert art147/abs10: Ermächtigung an den Bundesgesetzgeber, Zuständigkeiten des Präsidenten bei der Bestellung von Organen vorzusehen; ohne Zahl, Frist oder prüfbare Voraussetzung, der Inhalt steht in dem Bundesgesetz
* @nicht-modelliert art148/t1: Verweis auf das besondere Bundesgesetz (Verfassungsgerichtshofgesetz) und die vom Gerichtshof zu beschließende Geschäftsordnung; der Inhalt steht in diesen Rechtsvorschriften, der Artikel nennt weder Zahl noch Frist noch Ausnahme

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 147, 148 B-VG: Zahl der Mitglieder und Ersatzmitglieder, Ernennungswege, Berufskreise, Wohnsitzquote, Unvereinbarkeit, Altersgrenze, Verlust des Amtes, Teilnahme- und Anhörungsrecht | `ernennbar`, `karenzHindernis`, `amtImJahrDerAltersgrenze`, `feststellungVerlust`

namespace AustrianLawLean.BVG.VfGHOrganisation

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Zahl der Mitglieder und Ernennungswege (Art 147 Abs 1 und 2) -/

/-- Die Zahl der Stellen im Gerichtshof: Präsident, Vizepräsident, weitere Mitglieder, Ersatzmitglieder. -/
structure Stellen where
  /-- Zahl der Präsidenten. -/
  praesident : Nat
  /-- Zahl der Vizepräsidenten. -/
  vizepraesident : Nat
  /-- Zahl der weiteren Mitglieder. -/
  weitereMitglieder : Nat
  /-- Zahl der Ersatzmitglieder. -/
  ersatzmitglieder : Nat
  deriving DecidableEq, Repr

/-- Summe zweier Stellenzahlen. -/
def Stellen.plus (a b : Stellen) : Stellen :=
  ⟨a.praesident + b.praesident, a.vizepraesident + b.vizepraesident, a.weitereMitglieder + b.weitereMitglieder,
    a.ersatzmitglieder + b.ersatzmitglieder⟩

/-- Art 147 Abs 1: Der Verfassungsgerichtshof besteht aus einem Präsidenten, einem Vizepräsidenten, zwölf weiteren
    Mitgliedern und sechs Ersatzmitgliedern.
    @key art147/abs1 -/
def sollStellen : Stellen := ⟨1, 1, 12, 6⟩

/-- Art 147 Abs 2 Satz 1: Den Präsidenten, den Vizepräsidenten, sechs weitere Mitglieder und drei Ersatzmitglieder ernennt
    der Bundespräsident auf Vorschlag der Bundesregierung.
    @key art147/abs2/satz1 -/
def aufVorschlagBundesregierung : Stellen := ⟨1, 1, 6, 3⟩

/-- Art 147 Abs 2 Satz 2: Von den übrigen sechs Mitgliedern und drei Ersatzmitgliedern ernennt der Bundespräsident auf
    Vorschlag des Nationalrates drei Mitglieder und zwei Ersatzmitglieder.
    @key art147/abs2/satz2 -/
def aufVorschlagNationalrat : Stellen := ⟨0, 0, 3, 2⟩

/-- Art 147 Abs 2 Satz 2: Auf Vorschlag des Bundesrates drei Mitglieder und ein Ersatzmitglied.
    @key art147/abs2/satz2 -/
def aufVorschlagBundesrat : Stellen := ⟨0, 0, 3, 1⟩

/-- Die drei Ernennungswege ergeben genau die Zahl des Abs 1. -/
theorem ernennungswege_summieren :
    (aufVorschlagBundesregierung.plus aufVorschlagNationalrat).plus aufVorschlagBundesrat = sollStellen ∧
    sollStellen.praesident + sollStellen.vizepraesident + sollStellen.weitereMitglieder = 14 ∧
    Stellen.plus ⟨1, 1, 0, 0⟩ ⟨1, 1, 0, 0⟩ = ⟨2, 2, 0, 0⟩ := by
  decide

/-- Die Zahl der Mitglieder, einschließlich Präsident und Vizepräsident. -/
def mitgliederzahl (s : Stellen) : Nat := s.praesident + s.vizepraesident + s.weitereMitglieder

/-- Ist die Zusammensetzung die des Abs 1? -/
def zusammensetzungKorrekt (s : Stellen) : Bool := s == sollStellen

/-- Beidseitig: genau 14 und 6 sind richtig, 13 Mitglieder oder 7 Ersatzmitglieder nicht. -/
theorem zusammensetzung_grenzen :
    zusammensetzungKorrekt ⟨1, 1, 12, 6⟩ = true ∧ zusammensetzungKorrekt ⟨1, 1, 11, 6⟩ = false ∧
    zusammensetzungKorrekt ⟨1, 1, 12, 7⟩ = false ∧ zusammensetzungKorrekt ⟨1, 1, 12, 5⟩ = false ∧
    zusammensetzungKorrekt ⟨1, 0, 12, 6⟩ = false ∧ mitgliederzahl sollStellen = 14 := by
  decide

/-- Der Vorschlagsweg einer Ernennung. -/
inductive Vorschlagsweg where
  /-- Vorschlag der Bundesregierung. -/
  | bundesregierung
  /-- Vorschlag des Nationalrates. -/
  | nationalrat
  /-- Vorschlag des Bundesrates. -/
  | bundesrat
  deriving DecidableEq, Repr

/-- Der Beruf des Vorgeschlagenen. -/
inductive Beruf where
  /-- Richter. -/
  | richter
  /-- Verwaltungsbeamter. -/
  | verwaltungsbeamter
  /-- Professor eines rechtswissenschaftlichen Faches an einer Universität. -/
  | professorRechtswissenschaft
  /-- Ein anderer Beruf. -/
  | anderer
  deriving DecidableEq, Repr

/-- Art 147 Abs 2 Satz 1: Die auf Vorschlag der Bundesregierung ernannten Mitglieder und Ersatzmitglieder sind aus dem
    Kreis der Richter, Verwaltungsbeamten und Professoren eines rechtswissenschaftlichen Faches an einer Universität zu
    entnehmen: Wer nicht dazu gehört, ist ausgeschlossen (`nein`). Für die Vorschläge des Nationalrates und des Bundesrates
    nennt der Satz keinen Kreis; Abs 2 steht der Ernennung dann nicht entgegen (`ja`).
    @key art147/abs2/satz1 -/
def berufskreisErfuellt (weg : Vorschlagsweg) (beruf : Beruf) : Wertung :=
  match weg, beruf with
  | .bundesregierung, .anderer => .nein
  | _, _ => .ja

/-- Alle Berufe beim Vorschlag der Bundesregierung und die anderen Wege mit beliebigem Beruf. -/
theorem berufskreis_beispiele :
    berufskreisErfuellt .bundesregierung .richter = .ja ∧ berufskreisErfuellt .bundesregierung .verwaltungsbeamter = .ja ∧
    berufskreisErfuellt .bundesregierung .professorRechtswissenschaft = .ja ∧
    berufskreisErfuellt .bundesregierung .anderer = .nein ∧
    berufskreisErfuellt .nationalrat .anderer = .ja ∧ berufskreisErfuellt .bundesrat .anderer = .ja := by
  decide

/-- Art 147 Abs 2 Satz 3: Drei Mitglieder und zwei Ersatzmitglieder müssen ihren ständigen Wohnsitz außerhalb der
    Bundeshauptstadt Wien haben. Die Zahlen sind Mindestzahlen.
    @key art147/abs2/satz3 -/
def wohnsitzquoteErfuellt (mitgliederAusserhalbWien ersatzmitgliederAusserhalbWien : Nat) : Bool :=
  decide (3 ≤ mitgliederAusserhalbWien) && decide (2 ≤ ersatzmitgliederAusserhalbWien)

/-- Beidseitig für Mitglieder und Ersatzmitglieder. -/
theorem wohnsitz_grenzen :
    wohnsitzquoteErfuellt 3 2 = true ∧ wohnsitzquoteErfuellt 2 2 = false ∧ wohnsitzquoteErfuellt 3 1 = false ∧
    wohnsitzquoteErfuellt 14 6 = true ∧ wohnsitzquoteErfuellt 0 0 = false := by
  decide

/-- Art 147 Abs 2 Satz 4 und 5: Verwaltungsbeamte des Dienststandes, die zu Mitgliedern oder Ersatzmitgliedern ernannt
    werden, sind unter Entfall ihrer Bezüge außer Dienst zu stellen; das gilt nicht für zum Ersatzmitglied ernannte
    Verwaltungsbeamte, die von allen weisungsgebundenen Tätigkeiten befreit worden sind, für die Dauer dieser Befreiung.
    @key art147/abs2/satz4
    @key art147/abs2/satz5 -/
def ausserDienstOhneBezuege (verwaltungsbeamterImDienststand ersatzmitglied vonWeisungsgebundenenTaetigkeitenBefreit : Bool) :
    Bool :=
  verwaltungsbeamterImDienststand && !(ersatzmitglied && vonWeisungsgebundenenTaetigkeitenBefreit)

/-- Alle Ausgänge: Mitglied außer Dienst; Ersatzmitglied nur, wenn nicht befreit; Nicht-Beamte nie. -/
theorem ausser_dienst_beispiele :
    ausserDienstOhneBezuege true false false = true ∧ ausserDienstOhneBezuege true false true = true ∧
    ausserDienstOhneBezuege true true false = true ∧ ausserDienstOhneBezuege true true true = false ∧
    ausserDienstOhneBezuege false false false = false ∧ ausserDienstOhneBezuege false true false = false := by
  decide

/-! ## Ernennungsvoraussetzungen und Unvereinbarkeiten (Art 147 Abs 3 bis 5) -/

/-- Art 147 Abs 3: Die Mitglieder und Ersatzmitglieder müssen das Studium der Rechtswissenschaften oder die rechts- und
    staatswissenschaftlichen Studien abgeschlossen haben und über eine zehnjährige juristische Berufserfahrung verfügen.
    Geprüft wird nur Abs 3; die Unvereinbarkeiten und die Karenz (Abs 4 und 5) sind getrennt zu prüfen
    (`unvereinbarMitMitgliedschaft`, `karenzHindernis`).
    @key art147/abs3 -/
def ernennbarNachAbs3 (studiumAbgeschlossen : Bool) (jahreJuristischerBerufserfahrung : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool studiumAbgeschlossen) (Wertung.ofBool (decide (10 ≤ jahreJuristischerBerufserfahrung)))

/-- Beidseitig: zehn Jahre reichen, neun nicht; ohne Studium nie. -/
theorem ernennbarNachAbs3_grenzen :
    ernennbarNachAbs3 true 10 = .ja ∧ ernennbarNachAbs3 true 9 = .nein ∧ ernennbarNachAbs3 true 0 = .nein ∧ ernennbarNachAbs3 false 10 = .nein ∧
    ernennbarNachAbs3 false 9 = .nein ∧ ernennbarNachAbs3 true 30 = .ja := by
  decide

/-- Funktionen, die mit einer Mitgliedschaft unvereinbar sind (Art 147 Abs 4). -/
inductive Funktion where
  /-- Mitglied der Bundesregierung. -/
  | bundesregierung
  /-- Mitglied einer Landesregierung. -/
  | landesregierung
  /-- Mitglied eines allgemeinen Vertretungskörpers. -/
  | allgemeinerVertretungskoerper
  /-- Mitglied des Europäischen Parlaments. -/
  | europaparlament
  /-- Angestellter oder sonstiger Funktionär einer politischen Partei; ob jemand das ist, ist Wertung. -/
  | parteiFunktionaer (istFunktionaer : Wertung)
  /-- Eine andere Funktion. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 147 Abs 4: Dem Verfassungsgerichtshof können Mitglieder der Bundesregierung, einer Landesregierung, eines allgemeinen
    Vertretungskörpers oder des Europäischen Parlaments nicht angehören; ebenso nicht Angestellte oder sonstige Funktionäre
    einer politischen Partei. Eine andere Funktion nennt der Text nicht (`offen`).
    @key art147/abs4/satz1
    @key art147/abs4/satz2 -/
def unvereinbarMitMitgliedschaft : Funktion → Wertung
  | .bundesregierung => .ja
  | .landesregierung => .ja
  | .allgemeinerVertretungskoerper => .ja
  | .europaparlament => .ja
  | .parteiFunktionaer w => w
  | .andere => .offen

/-- Alle Funktionen, die Wertung der Parteifunktion in allen drei Ausgängen. -/
theorem unvereinbar_beispiele :
    unvereinbarMitMitgliedschaft .bundesregierung = .ja ∧ unvereinbarMitMitgliedschaft .landesregierung = .ja ∧
    unvereinbarMitMitgliedschaft .allgemeinerVertretungskoerper = .ja ∧ unvereinbarMitMitgliedschaft .europaparlament = .ja ∧
    unvereinbarMitMitgliedschaft (.parteiFunktionaer .ja) = .ja ∧ unvereinbarMitMitgliedschaft (.parteiFunktionaer .nein) = .nein ∧
    unvereinbarMitMitgliedschaft (.parteiFunktionaer .offen) = .offen ∧ unvereinbarMitMitgliedschaft .andere = .offen := by
  decide

/-- Art 147 Abs 4 Satz 1 zweiter Teil: Für Mitglieder eines allgemeinen Vertretungskörpers oder des Europäischen
    Parlaments, die auf eine bestimmte Gesetzgebungs- oder Funktionsperiode gewählt wurden, dauert die Unvereinbarkeit auch
    bei vorzeitigem Verzicht auf das Mandat bis zum Ablauf der Periode fort. `letzterTagDerPeriode` ist der letzte Tag der
    Periode. War die Wahl nicht auf eine bestimmte Periode gerichtet, sagt der Satz nichts über eine Fortdauer (`offen`).
    @key art147/abs4/satz1 -/
def unvereinbarkeitNachVerzicht (aufBestimmtePeriodeGewaehlt : Bool) (letzterTagDerPeriode heute : Datum) : Wertung :=
  if aufBestimmtePeriodeGewaehlt then Wertung.ofBool (heute.le letzterTagDerPeriode) else .offen

/-- Bis zum letzten Tag der Periode besteht die Unvereinbarkeit fort, am Tag danach nicht mehr; ohne bestimmte Periode ist
    es offen. -/
theorem verzicht_beispiele :
    unvereinbarkeitNachVerzicht true ⟨2029, 10, 22⟩ ⟨2027, 3, 1⟩ = .ja ∧
    unvereinbarkeitNachVerzicht true ⟨2029, 10, 22⟩ ⟨2029, 10, 22⟩ = .ja ∧
    unvereinbarkeitNachVerzicht true ⟨2029, 10, 22⟩ ⟨2029, 10, 23⟩ = .nein ∧
    unvereinbarkeitNachVerzicht false ⟨2029, 10, 22⟩ ⟨2027, 3, 1⟩ = .offen := by
  decide +kernel

/-- Die Stelle, zu der ernannt werden soll (Abs 5). -/
inductive Amt where
  /-- Präsident oder Vizepräsident. -/
  | praesidium
  /-- Sonstiges Mitglied oder Ersatzmitglied. -/
  | sonstigesMitglied
  deriving DecidableEq, Repr

/-- Die Karenzzeit in Jahren: fünf für Präsident und Vizepräsident, drei für die übrigen (Abs 5 Satz 1 und 2). -/
def karenzJahre : Amt → Nat
  | .praesidium => 5
  | .sonstigesMitglied => 3

/-- Art 147 Abs 5: Zum Präsidenten oder Vizepräsidenten kann nicht ernannt werden, wer eine der Funktionen des Abs 4 in den
    letzten fünf Jahren ausgeübt hat, zum sonstigen Mitglied oder Ersatzmitglied nicht, wer eine in den letzten drei Jahren
    ausgeübt hat. `letzteAusuebung` ist der letzte Tag der Ausübung (bei noch ausgeübter Funktion der Tag der Ernennung),
    `none` heißt nie ausgeübt. Liegt das Ende weniger als die Karenzzeit zurück, besteht ein Hindernis (`ja`); mehr als die
    Karenzzeit, keines (`nein`); genau die Karenzzeit, sagt der Text nichts (`offen`).
    @key art147/abs5/satz1
    @key art147/abs5/satz2 -/
def karenzHindernis (amt : Amt) (letzteAusuebung : Option Datum) (ernennung : Datum) : Wertung :=
  match letzteAusuebung with
  | none => .nein
  | some e =>
    let grenze := e.plusJahre (karenzJahre amt)
    if ernennung.lt grenze then .ja else if ernennung = grenze then .offen else .nein

/-- Beidseitig für beide Karenzzeiten: ein Tag vor Ablauf Hindernis, am Stichtag offen, danach keines; nie ausgeübt: keines. -/
theorem karenz_grenzen :
    karenzHindernis .praesidium (some ⟨2021, 6, 10⟩) ⟨2026, 6, 9⟩ = .ja ∧
    karenzHindernis .praesidium (some ⟨2021, 6, 10⟩) ⟨2026, 6, 10⟩ = .offen ∧
    karenzHindernis .praesidium (some ⟨2021, 6, 10⟩) ⟨2026, 6, 11⟩ = .nein ∧
    karenzHindernis .sonstigesMitglied (some ⟨2023, 6, 10⟩) ⟨2026, 6, 9⟩ = .ja ∧
    karenzHindernis .sonstigesMitglied (some ⟨2023, 6, 10⟩) ⟨2026, 6, 10⟩ = .offen ∧
    karenzHindernis .sonstigesMitglied (some ⟨2023, 6, 10⟩) ⟨2026, 6, 11⟩ = .nein ∧
    karenzHindernis .sonstigesMitglied (some ⟨2021, 6, 10⟩) ⟨2026, 6, 9⟩ = .nein ∧
    karenzHindernis .praesidium (some ⟨2023, 6, 10⟩) ⟨2026, 6, 11⟩ = .ja ∧
    karenzHindernis .praesidium none ⟨2026, 6, 10⟩ = .nein := by
  decide +kernel

/-! ## Altersgrenze, Verlust der Mitgliedschaft, Diensthoheit, Teilnahmerecht (Art 147 Abs 6 bis 9) -/

/-- Art 147 Abs 6 Satz 2: Als Altersgrenze, nach deren Erreichung das Amt endet, wird der 31. Dezember des Jahres bestimmt, in
    dem das Mitglied oder Ersatzmitglied das siebzigste Lebensjahr vollendet hat. Besteht das Amt am Tag `heute` noch?
    Für alle außer am 1. Jänner Geborene ist das Jahr der Vollendung das Jahr des 70. Geburtstages; wer am 1. Jänner geboren
    ist, vollendet das 70. Lebensjahr nach VwGH 95/08/0240 mit Ablauf des Vortags, also im Vorjahr, nach der Lesart
    „am Geburtstag“ im Jahr des 70. Geburtstages (`Grundlagen/Lebensalter`): im Jahr des 70. Geburtstages ist das Ergebnis
    dort `offen`.
    @key art147/abs6/satz2 -/
def amtImJahrDerAltersgrenze (geburt heute : Datum) : Wertung :=
  let spaet : Datum := ⟨geburt.jahr + 70, 12, 31⟩
  let frueh : Datum := ⟨geburt.jahr + 69, 12, 31⟩
  if geburt.monat = 1 && geburt.tag = 1 then
    (if heute.le frueh then .ja else if heute.le spaet then .offen else .nein)
  else
    (if heute.le spaet then .ja else .nein)

/-- Beidseitig: am 31. Dezember des Jahres des 70. Geburtstages besteht das Amt noch, am 1. Jänner danach nicht; für am
    1. Jänner Geborene ist das ganze Jahr des 70. Geburtstages offen. -/
theorem altersgrenze_grenzen :
    amtImJahrDerAltersgrenze ⟨1956, 12, 31⟩ ⟨2026, 12, 31⟩ = .ja ∧
    amtImJahrDerAltersgrenze ⟨1956, 12, 31⟩ ⟨2027, 1, 1⟩ = .nein ∧
    amtImJahrDerAltersgrenze ⟨1956, 6, 15⟩ ⟨2026, 12, 31⟩ = .ja ∧
    amtImJahrDerAltersgrenze ⟨1956, 6, 15⟩ ⟨2027, 1, 1⟩ = .nein ∧
    amtImJahrDerAltersgrenze ⟨1957, 1, 1⟩ ⟨2026, 12, 31⟩ = .ja ∧
    amtImJahrDerAltersgrenze ⟨1957, 1, 1⟩ ⟨2027, 1, 1⟩ = .offen ∧
    amtImJahrDerAltersgrenze ⟨1957, 1, 1⟩ ⟨2027, 12, 31⟩ = .offen ∧
    amtImJahrDerAltersgrenze ⟨1957, 1, 1⟩ ⟨2028, 1, 1⟩ = .nein ∧
    amtImJahrDerAltersgrenze ⟨1956, 1, 15⟩ ⟨2026, 12, 31⟩ = .ja ∧
    amtImJahrDerAltersgrenze ⟨1956, 1, 15⟩ ⟨2027, 1, 1⟩ = .nein ∧
    amtImJahrDerAltersgrenze ⟨1956, 6, 1⟩ ⟨2026, 12, 31⟩ = .ja ∧
    amtImJahrDerAltersgrenze ⟨1956, 6, 1⟩ ⟨2027, 1, 1⟩ = .nein := by
  decide +kernel

/-- Folge der Feststellung nach Abs 7. -/
inductive Verlustfolge where
  /-- Verlust der Mitgliedschaft. -/
  | mitgliedschaft
  /-- Verlust der Eigenschaft als Ersatzmitglied. -/
  | ersatzmitgliedschaft
  /-- Keine Folge. -/
  | keine
  deriving DecidableEq, Repr

/-- Art 147 Abs 7 Satz 1: Hat ein Mitglied oder Ersatzmitglied drei aufeinanderfolgenden Einladungen zu einer Verhandlung ohne
    genügende Entschuldigung keine Folge geleistet, hat der VfGH das nach seiner Anhörung festzustellen. Drei Einladungen in
    Folge, ohne genügende Entschuldigung (Wertung) und nach Anhörung; ein feststehend fehlendes Merkmal macht das Ergebnis
    `nein`.
    @key art147/abs7/satz1 -/
def feststellungVerlust (aufeinanderfolgendeVersaeumnisse : Nat) (ohneGenuegendeEntschuldigung : Wertung) (angehoert : Bool) :
    Wertung :=
  Wertung.und (Wertung.ofBool (decide (3 ≤ aufeinanderfolgendeVersaeumnisse)))
    (Wertung.und ohneGenuegendeEntschuldigung (Wertung.ofBool angehoert))

/-- Art 147 Abs 7 Satz 2: Die Feststellung hat den Verlust der Mitgliedschaft oder der Eigenschaft als Ersatzmitglied zur Folge.
    @key art147/abs7/satz2 -/
def folgeDerFeststellung (ersatzmitglied festgestellt : Bool) : Verlustfolge :=
  if festgestellt then (if ersatzmitglied then .ersatzmitgliedschaft else .mitgliedschaft) else .keine

/-- Beidseitig: zwei Versäumnisse genügen nicht, drei genügen; ohne Anhörung oder bei genügender Entschuldigung nicht;
    die Folge für Mitglied und Ersatzmitglied und ohne Feststellung. -/
theorem versaeumnis_grenzen :
    feststellungVerlust 3 .ja true = .ja ∧ feststellungVerlust 2 .ja true = .nein ∧ feststellungVerlust 4 .ja true = .ja ∧
    feststellungVerlust 3 .ja false = .nein ∧ feststellungVerlust 3 .nein true = .nein ∧
    feststellungVerlust 3 .offen true = .offen ∧ feststellungVerlust 2 .offen true = .nein ∧
    folgeDerFeststellung false true = .mitgliedschaft ∧ folgeDerFeststellung true true = .ersatzmitgliedschaft ∧
    folgeDerFeststellung false false = .keine ∧ folgeDerFeststellung true false = .keine := by
  decide

/-- Wer übt die Diensthoheit gegenüber den Bediensteten aus? -/
inductive Stelle where
  /-- Der Präsident des Verfassungsgerichtshofes. -/
  | praesident
  /-- Der Vizepräsident. -/
  | vizepraesident
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 147 Abs 8: Die Diensthoheit gegenüber den beim VfGH Bediensteten wird vom Präsidenten ausgeübt. Für den Vizepräsidenten
    und andere Stellen sagt der Text nichts (`offen`; die Vertretung regelt das Verfassungsgerichtshofgesetz).
    @key art147/abs8 -/
def uebtDiensthoheitAus : Stelle → Wertung
  | .praesident => .ja
  | .vizepraesident => .offen
  | .andere => .offen

/-- Das Gremium des Nationalrates (Abs 9). -/
inductive Gremium where
  /-- Ein Ausschuss des Nationalrates. -/
  | ausschuss
  /-- Ein Unterausschuss des Nationalrates. -/
  | unterausschuss
  /-- Das Plenum des Nationalrates. -/
  | plenum
  /-- Der Bundesrat oder einer seiner Ausschüsse. -/
  | bundesrat
  deriving DecidableEq, Repr

/-- Art 147 Abs 9 Satz 1: Der Präsident ist berechtigt, an den Verhandlungen über die den VfGH betreffenden Untergliederungen
    des Entwurfes des Bundesfinanzgesetzes in den Ausschüssen (Unterausschüssen) des Nationalrates teilzunehmen und auf sein
    Verlangen jedes Mal gehört zu werden. Das Plenum und der Bundesrat nennt der Satz nicht (`offen`); bei einem anderen
    Gegenstand als den Untergliederungen des VfGH gilt der Satz nicht (`nein`).
    @key art147/abs9/satz1 -/
def teilnahmeUndAnhoerungsrecht (g : Gremium) (untergliederungDesVfGH : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool untergliederungDesVfGH)
    (match g with
      | .ausschuss => .ja
      | .unterausschuss => .ja
      | .plenum => .offen
      | .bundesrat => .offen)

/-- Alle Gremien beidseitig und der fremde Gegenstand. -/
theorem teilnahme_beispiele :
    teilnahmeUndAnhoerungsrecht .ausschuss true = .ja ∧ teilnahmeUndAnhoerungsrecht .unterausschuss true = .ja ∧
    teilnahmeUndAnhoerungsrecht .plenum true = .offen ∧ teilnahmeUndAnhoerungsrecht .bundesrat true = .offen ∧
    teilnahmeUndAnhoerungsrecht .ausschuss false = .nein ∧ teilnahmeUndAnhoerungsrecht .plenum false = .nein ∧
    uebtDiensthoheitAus .praesident = .ja ∧ uebtDiensthoheitAus .vizepraesident = .offen ∧
    uebtDiensthoheitAus .andere = .offen := by
  decide

end AustrianLawLean.BVG.VfGHOrganisation
