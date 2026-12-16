import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wahlanfechtung, Mandats- und Amtsverlust vor dem Verfassungsgerichtshof (Art 141 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 141 (`NOR40180901`).

Das Modul erfasst, was an Art 141 B-VG eine Rechenregel hat: wer den Antrag auf Mandats- oder Amtsverlust stellen darf
(Abs 1 lit c bis g, mit den Quoren Drittel der Mitglieder und Hälfte der in Österreich gewählten Mitglieder des
Europäischen Parlaments), welcher Grund zu welcher Zuständigkeit gehört (Abs 1 Schlussteil Satz 1), wann der
Verfassungsgerichtshof einer Anfechtung stattzugeben hat (Satz 2: Rechtswidrigkeit erwiesen und von Einfluss), die
Parteistellung im Verwaltungsverfahren (Satz 3), die Anfechtung von Bescheiden und Entscheidungen der Verwaltungsgerichte
(lit j) und die Wiederholungswahl binnen 100 Tagen mit dem Zeitpunkt des Mandatsverlustes (Abs 2). Die übrigen
Zuständigkeiten des Gerichtshofes stehen in `VfGHZustaendigkeit`, die Anklage in `VfGHAnklage`, die Zusammensetzung in
`VfGHOrganisation`. Wahlrechtliche Einzelheiten (Fristen, Wählerevidenz, Gründe des Mandatsverlustes in den Wahlgesetzen)
regeln die Gesetze, nicht das B-VG; sie sind hier nicht modelliert.

Zitate:
* **Art. 141 B-VG:**
  * Art 141 Abs 1 Satz 1: „Der Verfassungsgerichtshof erkennt“
  * Art 141 Abs 1 lit a: „über die Anfechtung der Wahl des Bundespräsidenten, von Wahlen zu den allgemeinen Vertretungskörpern, zum Europäischen Parlament und zu den satzungsgebenden Organen (Vertretungskörpern) der gesetzlichen beruflichen Vertretungen;“
  * Art 141 Abs 1 lit b: „über Anfechtungen von Wahlen in die Landesregierung und in die mit der Vollziehung betrauten Organe einer Gemeinde;“
  * Art 141 Abs 1 lit c: „auf Antrag eines allgemeinen Vertretungskörpers auf Mandatsverlust eines seiner Mitglieder oder – sofern in den das Verfahren des jeweiligen Vertretungskörpers regelnden Rechtsvorschriften vorgesehen – auf Antrag des Vorsitzenden oder eines Drittels der Mitglieder des Vertretungskörpers; auf Antrag von mindestens der Hälfte der in Österreich gewählten Mitglieder des Europäischen Parlaments auf Mandatsverlust eines dieser Mitglieder des Europäischen Parlaments;“
  * Art 141 Abs 1 lit d: „auf Antrag der Bundesversammlung auf Amtsverlust des Bundespräsidenten;“
  * Art 141 Abs 1 lit e: „auf Antrag des Nationalrates auf Amtsverlust eines Mitgliedes der Bundesregierung, eines Staatssekretärs, des Präsidenten des Rechnungshofes oder eines Mitgliedes der Volksanwaltschaft;“
  * Art 141 Abs 1 lit f: „auf Antrag eines Landtages auf Amtsverlust eines Mitgliedes der Landesregierung;“
  * Art 141 Abs 1 lit g: „auf Antrag eines Gemeinderates auf Mandatsverlust eines Mitgliedes des mit der Vollziehung betrauten Organs der Gemeinde hinsichtlich dieser Funktion und auf Antrag eines satzungsgebenden Organs (Vertretungskörpers) einer gesetzlichen beruflichen Vertretung auf Mandatsverlust eines seiner Mitglieder;“
  * Art 141 Abs 1 lit h: „über die Anfechtung des Ergebnisses von Volksbegehren, Volksabstimmungen, Volksbefragungen und Europäischen Bürgerinitiativen;“
  * Art 141 Abs 1 lit i: „über die Aufnahme von Personen in Wählerevidenzen und die Streichung von Personen aus Wählerevidenzen;“
  * Art 141 Abs 1 lit j: „über die Anfechtung von selbstständig anfechtbaren Bescheiden und Entscheidungen der Verwaltungsbehörden sowie – sofern bundes- oder landesgesetzlich vorgesehen – der Verwaltungsgerichte in den Fällen der lit. a bis c und g bis i.“
  * Art 141 Abs 1 Schlussteil Satz 1: „Die Anfechtung gemäß lit. a, b, h, i und j kann auf die behauptete Rechtswidrigkeit des Verfahrens gegründet werden, der Antrag gemäß lit. c und g auf einen gesetzlich vorgesehenen Grund für den Verlust der Mitgliedschaft in einem allgemeinen Vertretungskörper, im Europäischen Parlament, in einem mit der Vollziehung betrauten Organ einer Gemeinde oder in einem satzungsgebenden Organ (Vertretungskörper) einer gesetzlichen beruflichen Vertretung, der Antrag gemäß lit. d, e und f auf einen gesetzlich vorgesehenen Grund für den Amtsverlust.“
  * Art 141 Abs 1 Schlussteil Satz 2: „Der Verfassungsgerichtshof hat einer Anfechtung stattzugeben, wenn die behauptete Rechtswidrigkeit des Verfahrens erwiesen wurde und auf das Verfahrensergebnis von Einfluss war.“
  * Art 141 Abs 1 Schlussteil Satz 3: „In einem Verfahren vor der Verwaltungsbehörde haben auch der allgemeine Vertretungskörper und das satzungsgebende Organ (Vertretungskörper) der gesetzlichen beruflichen Vertretung Parteistellung.“
  * Art 141 Abs 2 Satz 1: „Wird einer Anfechtung gemäß Abs. 1 lit. a stattgegeben und dadurch die teilweise oder gänzliche Wiederholung der Wahl zu einem allgemeinen Vertretungskörper, zum Europäischen Parlament oder zu einem satzungsgebenden Organ der gesetzlichen beruflichen Vertretungen erforderlich, so verlieren die betroffenen Mitglieder dieses Vertretungskörpers ihr Mandat im Zeitpunkt der Übernahme desselben durch jene Mitglieder, die bei der innerhalb von 100 Tagen nach der Zustellung des Erkenntnisses des Verfassungsgerichtshofes durchzuführenden Wiederholungswahl gewählt wurden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text): Art 141 ohne Treffer (0 Treffer heißt nur: unter dieser Norm ist im RIS Justiz nichts verzeichnet, nicht, dass es keine Rechtsprechung gibt). VwGH und VfGH nicht abgefragt. Es gibt nichts zu lesen und einzuordnen.

## Spannungen

Keine belegten Spannungen: Zu Art 141 liegt im Zwischenspeicher keine Rechtsprechung vor, die vom Wortlaut abwiche.

## Befunde

**Wortlautfragen, die das Modell offenlässt (nicht entscheidet):**
* Ob „eines Drittels der Mitglieder“ und „mindestens der Hälfte“ Mindestzahlen sind, die auf die nächste ganze Zahl aufgerundet werden, sagt der Text nicht; das Modell rechnet `gesamt ≤ 3 * n` beziehungsweise `gesamt ≤ 2 * n` (`quorum_grenzen`).
* Ob „Einfluss“ auf das Verfahrensergebnis vorliegt, ist Wertung (Eingabe, Voreinstellung des Aufrufers `.offen`); `stattgabepflicht` bleibt dann `offen`.
* Ob die Wiederholungswahl am selben Tag wie die Zustellung noch „nach der Zustellung“ liegt, sagt der Text nicht: `wiederholungswahlFrist` liefert dort `offen` (`wiederholungswahl_grenzen`).
* Wie viele Mitglieder des Europäischen Parlaments in Österreich gewählt sind, nennt Art 141 nicht; die Zahl ist Eingabe.

**Befunde zu den Rechenregeln:**
* **Jede Ziffer hat genau einen Grund (`grund_je_ziffer`):** die Anfechtung nach lit a, b, h, i und j beruht auf Rechtswidrigkeit des Verfahrens, der Antrag nach lit c und g auf einem gesetzlichen Grund für den Mitgliedschaftsverlust, der nach lit d, e und f auf einem gesetzlichen Amtsverlustgrund (Abs 1 Schlussteil Satz 1).
* **Stattgabe nur bei beidem (`stattgabepflicht_beide`):** Die Pflicht zur Stattgabe besteht, wenn die Rechtswidrigkeit erwiesen wurde und auf das Ergebnis von Einfluss war; fehlt eines, begründet Satz 2 keine Pflicht (`nein`); ist der Einfluss offen, bleibt es `offen`.
* **Quoren beidseitig (`quorum_grenzen`):** ein Drittel von 12 sind 4 (3 reichen nicht), die Hälfte von 20 sind 10 (9 reichen nicht).
* **Die Wiederholungswahl hat eine Frist von 100 Tagen nach der Zustellung (`wiederholungswahl_grenzen`):** der 100. Tag ist noch rechtzeitig, der 101. nicht.
* **Mandatsverlust erst mit der Übernahme (`mandatsverlust_beispiele`):** vor der Übernahme durch die Gewählten der Wiederholungswahl behalten die betroffenen Mitglieder ihr Mandat; mit dem Tag der Übernahme verlieren sie es.
* **Die Anfechtung nach lit j ist begrenzt (`lit_j_beispiele`):** sie umfasst nur selbständig anfechtbare Bescheide und Entscheidungen, nur für die Fälle der lit a bis c und g bis i, und bei Verwaltungsgerichten nur, wenn ein Gesetz es vorsieht.

**Annahmen:** (1) „Drittel“ und „Hälfte“ sind Mindestzahlen (aufgerundet). (2) Fristen nach Tagen laufen ohne den Tag der Zustellung (`Datum.plusTage`); der 100. Tag nach der Zustellung ist der letzte rechtzeitige. (3) Merkmale wie „Einfluss“ sind Eingaben vom Typ `Wertung`. (4) Der Mandatsverlust nach Abs 2 setzt voraus, dass einer Anfechtung nach Abs 1 lit a stattgegeben wurde und die Wiederholung erforderlich ist.

**Mutationstest** (`tools/mutiere.py`): 66 Mutanten, 66 gültig, 65 getötet, 1 überlebt, 0 ungültig. Überlebt hat der Operandentausch in `stattgabepflicht` (`Wertung.und` ist vertauschbar, gleichwertig). Alle Sätze haben einen brechenden Mutanten.

## Nicht modelliert

* @nicht-modelliert art141/abs1/satz1: Einleitung („Der Verfassungsgerichtshof erkennt“) ohne eigene Voraussetzung; die Ziffern lit a bis j sind einzeln zugeordnet
* @nicht-modelliert art141/abs2/satz2: Anmerkung der Redaktion zur Aufhebung des Abs 3 durch BGBl. I Nr. 51/2012, kein Normtext

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 141 B-VG: Anfechtung von Wahlen, Antragsteller, Drittel- und Hälfte-Quoren, Wiederholungswahl binnen 100 Tagen, Mandatsverlust | `antragsberechtigt`, `wiederholungswahlFrist`, `mandatsverlust`

namespace AustrianLawLean.BVG.VfGHWahlen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Die Zuständigkeiten nach Abs 1 und ihre Gründe -/

/-- Die Buchstaben des Art 141 Abs 1. -/
inductive Lit where
  /-- lit a: Anfechtung der Wahl des Bundespräsidenten, von Wahlen zu den allgemeinen Vertretungskörpern, zum Europäischen
      Parlament und zu den satzungsgebenden Organen der gesetzlichen beruflichen Vertretungen. -/
  | a
  /-- lit b: Anfechtung von Wahlen in die Landesregierung und in die mit der Vollziehung betrauten Organe einer Gemeinde. -/
  | b
  /-- lit c: Mandatsverlust eines Mitgliedes eines allgemeinen Vertretungskörpers oder des Europäischen Parlaments. -/
  | c
  /-- lit d: Amtsverlust des Bundespräsidenten. -/
  | d
  /-- lit e: Amtsverlust eines Mitgliedes der Bundesregierung, eines Staatssekretärs, des Präsidenten des Rechnungshofes
      oder eines Mitgliedes der Volksanwaltschaft. -/
  | e
  /-- lit f: Amtsverlust eines Mitgliedes der Landesregierung. -/
  | f
  /-- lit g: Mandatsverlust in einem mit der Vollziehung betrauten Organ einer Gemeinde oder in einem satzungsgebenden
      Organ einer gesetzlichen beruflichen Vertretung. -/
  | g
  /-- lit h: Anfechtung des Ergebnisses von Volksbegehren, Volksabstimmungen, Volksbefragungen und Europäischen
      Bürgerinitiativen. -/
  | h
  /-- lit i: Aufnahme von Personen in Wählerevidenzen und Streichung aus ihnen. -/
  | i
  /-- lit j: Anfechtung von selbständig anfechtbaren Bescheiden und Entscheidungen in den Fällen der lit a bis c und g
      bis i. -/
  | j
  deriving DecidableEq, Repr

/-- Worauf die Anfechtung oder der Antrag gegründet wird (Abs 1 Schlussteil Satz 1). -/
inductive Grund where
  /-- Die behauptete Rechtswidrigkeit des Verfahrens. -/
  | rechtswidrigkeitDesVerfahrens
  /-- Ein gesetzlich vorgesehener Grund für den Verlust der Mitgliedschaft. -/
  | gesetzlicherMitgliedschaftsverlust
  /-- Ein gesetzlich vorgesehener Grund für den Amtsverlust. -/
  | gesetzlicherAmtsverlust
  deriving DecidableEq, Repr

/-- Abs 1 Schlussteil Satz 1: Die Anfechtung gemäß lit a, b, h, i und j kann auf die behauptete Rechtswidrigkeit des
    Verfahrens gegründet werden, der Antrag gemäß lit c und g auf einen gesetzlichen Grund für den Verlust der
    Mitgliedschaft, der Antrag gemäß lit d, e und f auf einen gesetzlichen Grund für den Amtsverlust. Die Zuordnung
    nennt zugleich die Zuständigkeiten der Ziffern.
    @key art141/abs1/lita
    @key art141/abs1/litb
    @key art141/abs1/litc
    @key art141/abs1/litd
    @key art141/abs1/lite
    @key art141/abs1/litf
    @key art141/abs1/litg
    @key art141/abs1/lith
    @key art141/abs1/liti
    @key art141/abs1/litj
    @key art141/abs1/s1/satz1 -/
def grundFuer : Lit → Grund
  | .a => .rechtswidrigkeitDesVerfahrens
  | .b => .rechtswidrigkeitDesVerfahrens
  | .h => .rechtswidrigkeitDesVerfahrens
  | .i => .rechtswidrigkeitDesVerfahrens
  | .j => .rechtswidrigkeitDesVerfahrens
  | .c => .gesetzlicherMitgliedschaftsverlust
  | .g => .gesetzlicherMitgliedschaftsverlust
  | .d => .gesetzlicherAmtsverlust
  | .e => .gesetzlicherAmtsverlust
  | .f => .gesetzlicherAmtsverlust

/-- Ist der Grund für die Ziffer vorgesehen? -/
def grundVorgesehen (l : Lit) (g : Grund) : Bool := grundFuer l == g

/-- Jede der zehn Ziffern hat genau einen Grund, und jeder andere Grund ist nicht vorgesehen. -/
theorem grund_je_ziffer :
    grundVorgesehen .a .rechtswidrigkeitDesVerfahrens = true ∧ grundVorgesehen .a .gesetzlicherAmtsverlust = false ∧
    grundVorgesehen .b .rechtswidrigkeitDesVerfahrens = true ∧ grundVorgesehen .b .gesetzlicherMitgliedschaftsverlust = false ∧
    grundVorgesehen .c .gesetzlicherMitgliedschaftsverlust = true ∧ grundVorgesehen .c .rechtswidrigkeitDesVerfahrens = false ∧
    grundVorgesehen .d .gesetzlicherAmtsverlust = true ∧ grundVorgesehen .d .gesetzlicherMitgliedschaftsverlust = false ∧
    grundVorgesehen .e .gesetzlicherAmtsverlust = true ∧ grundVorgesehen .e .rechtswidrigkeitDesVerfahrens = false ∧
    grundVorgesehen .f .gesetzlicherAmtsverlust = true ∧ grundVorgesehen .f .gesetzlicherMitgliedschaftsverlust = false ∧
    grundVorgesehen .g .gesetzlicherMitgliedschaftsverlust = true ∧ grundVorgesehen .g .gesetzlicherAmtsverlust = false ∧
    grundVorgesehen .h .rechtswidrigkeitDesVerfahrens = true ∧ grundVorgesehen .h .gesetzlicherAmtsverlust = false ∧
    grundVorgesehen .i .rechtswidrigkeitDesVerfahrens = true ∧ grundVorgesehen .i .gesetzlicherMitgliedschaftsverlust = false ∧
    grundVorgesehen .j .rechtswidrigkeitDesVerfahrens = true ∧ grundVorgesehen .j .gesetzlicherAmtsverlust = false := by
  decide

/-! ## Wer den Antrag auf Mandats- oder Amtsverlust stellt (lit c bis g) -/

/-- Antragsteller nach Abs 1 lit c bis g. -/
inductive Antragsteller where
  /-- Ein allgemeiner Vertretungskörper (lit c). -/
  | allgemeinerVertretungskoerper
  /-- Der Vorsitzende des Vertretungskörpers (lit c); nur, wenn die Rechtsvorschriften über sein Verfahren es vorsehen. -/
  | vorsitzender (vorgesehen : Bool)
  /-- `n` von `gesamt` Mitgliedern des Vertretungskörpers (lit c); nur, wenn die Rechtsvorschriften es vorsehen. -/
  | mitgliederDesVertretungskoerpers (n gesamt : Nat) (vorgesehen : Bool)
  /-- `n` von `gesamt` in Österreich gewählten Mitgliedern des Europäischen Parlaments (lit c). -/
  | mitgliederEuropaparlament (n gesamt : Nat)
  /-- Die Bundesversammlung (lit d). -/
  | bundesversammlung
  /-- Der Nationalrat (lit e). -/
  | nationalrat
  /-- Ein Landtag (lit f). -/
  | landtag
  /-- Ein Gemeinderat (lit g). -/
  | gemeinderat
  /-- Ein satzungsgebendes Organ einer gesetzlichen beruflichen Vertretung (lit g). -/
  | satzungsgebendesOrgan
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Ein Drittel: `n` von `gesamt` sind ein Drittel, wenn `gesamt ≤ 3 * n`. -/
def drittelErreicht (gesamt n : Nat) : Bool := decide (gesamt ≤ 3 * n)

/-- Mindestens die Hälfte: `n` von `gesamt` sind die Hälfte, wenn `gesamt ≤ 2 * n`. -/
def haelfteErreicht (gesamt n : Nat) : Bool := decide (gesamt ≤ 2 * n)

/-- Beidseitig: 4 von 12 sind ein Drittel, 3 nicht; 10 von 20 sind die Hälfte, 9 nicht; 13 von 38 sind ein Drittel
    (aufgerundet), 12 nicht. -/
theorem quorum_grenzen :
    drittelErreicht 12 4 = true ∧ drittelErreicht 12 3 = false ∧ haelfteErreicht 20 10 = true ∧
    haelfteErreicht 20 9 = false ∧ drittelErreicht 38 13 = true ∧ drittelErreicht 38 12 = false := by
  decide

/-- Abs 1 lit c bis g: Wer darf den Antrag stellen? lit c: der allgemeine Vertretungskörper; „sofern in den das Verfahren
    des jeweiligen Vertretungskörpers regelnden Rechtsvorschriften vorgesehen“ der Vorsitzende oder ein Drittel der
    Mitglieder; für das Europäische Parlament mindestens die Hälfte der in Österreich gewählten Mitglieder. lit d: die
    Bundesversammlung; lit e: der Nationalrat; lit f: ein Landtag; lit g: ein Gemeinderat oder ein satzungsgebendes
    Organ. Wer nicht genannt ist, ist `offen`; wer genannt ist, aber die Voraussetzung (Vorsehen, Quorum) verfehlt, `nein`.
    @key art141/abs1/litc
    @key art141/abs1/litd
    @key art141/abs1/lite
    @key art141/abs1/litf
    @key art141/abs1/litg -/
def antragsberechtigt : Lit → Antragsteller → Wertung
  | .c, .allgemeinerVertretungskoerper => .ja
  | .c, .vorsitzender v => Wertung.ofBool v
  | .c, .mitgliederDesVertretungskoerpers n gesamt v => Wertung.ofBool (v && drittelErreicht gesamt n)
  | .c, .mitgliederEuropaparlament n gesamt => Wertung.ofBool (haelfteErreicht gesamt n)
  | .d, .bundesversammlung => .ja
  | .e, .nationalrat => .ja
  | .f, .landtag => .ja
  | .g, .gemeinderat => .ja
  | .g, .satzungsgebendesOrgan => .ja
  | _, _ => .offen

/-- Alle Ziffern mit je einem Antragsteller und das Quorum beidseitig. -/
theorem antragsberechtigt_beispiele :
    antragsberechtigt .c .allgemeinerVertretungskoerper = .ja ∧
    antragsberechtigt .c (.vorsitzender true) = .ja ∧ antragsberechtigt .c (.vorsitzender false) = .nein ∧
    antragsberechtigt .c (.mitgliederDesVertretungskoerpers 4 12 true) = .ja ∧
    antragsberechtigt .c (.mitgliederDesVertretungskoerpers 3 12 true) = .nein ∧
    antragsberechtigt .c (.mitgliederDesVertretungskoerpers 4 12 false) = .nein ∧
    antragsberechtigt .c (.mitgliederEuropaparlament 10 20) = .ja ∧
    antragsberechtigt .c (.mitgliederEuropaparlament 9 20) = .nein ∧
    antragsberechtigt .d .bundesversammlung = .ja ∧ antragsberechtigt .e .nationalrat = .ja ∧
    antragsberechtigt .f .landtag = .ja ∧ antragsberechtigt .g .gemeinderat = .ja ∧
    antragsberechtigt .g .satzungsgebendesOrgan = .ja ∧
    antragsberechtigt .d .nationalrat = .offen ∧ antragsberechtigt .e .bundesversammlung = .offen ∧
    antragsberechtigt .f .gemeinderat = .offen ∧ antragsberechtigt .c .andere = .offen ∧
    antragsberechtigt .a .nationalrat = .offen := by
  decide

/-! ## Stattgabe (Abs 1 Schlussteil Satz 2) und Parteistellung (Satz 3) -/

/-- Satz 2: Der VfGH hat einer Anfechtung stattzugeben, wenn die behauptete Rechtswidrigkeit des Verfahrens erwiesen wurde
    und auf das Verfahrensergebnis von Einfluss war. Ausgewiesen ist die Pflicht aus Satz 2: sie besteht (`ja`), wenn
    beides feststeht; fehlt die Rechtswidrigkeit oder steht fest, dass sie ohne Einfluss war, begründet Satz 2 keine
    Pflicht (`nein`, das heißt nicht, dass die Anfechtung aus anderen Gründen scheitern müsste); ist der Einfluss offen,
    bleibt es `offen`. Satz 2 spricht von der Anfechtung und gilt daher für lit a, b, h, i und j; für die Anträge nach lit c bis g
    (Mandats- und Amtsverlust) sagt er nichts (`offen`).
    @key art141/abs1/s1/satz2 -/
def stattgabepflicht (lit : Lit) (rechtswidrigkeitErwiesen : Bool) (einfluss : Wertung) : Wertung :=
  match lit with
  | .a | .b | .h | .i | .j => Wertung.und (Wertung.ofBool rechtswidrigkeitErwiesen) einfluss
  | _ => .offen

/-- Alle Ausgänge bei der Anfechtung (lit a, b, h, i, j): beides feststehend, Rechtswidrigkeit nicht erwiesen, ohne Einfluss, Einfluss
    offen; bei den Anträgen nach lit c bis g sagt Satz 2 nichts. -/
theorem stattgabepflicht_beide :
    stattgabepflicht .a true .ja = .ja ∧ stattgabepflicht .a false .ja = .nein ∧ stattgabepflicht .a true .nein = .nein ∧
    stattgabepflicht .a true .offen = .offen ∧ stattgabepflicht .a false .offen = .nein ∧
    stattgabepflicht .b true .ja = .ja ∧ stattgabepflicht .h true .ja = .ja ∧ stattgabepflicht .i true .ja = .ja ∧
    stattgabepflicht .j true .ja = .ja ∧ stattgabepflicht .j false .ja = .nein ∧
    stattgabepflicht .c true .ja = .offen ∧ stattgabepflicht .d true .ja = .offen ∧ stattgabepflicht .e true .ja = .offen ∧
    stattgabepflicht .f true .ja = .offen ∧ stattgabepflicht .g true .ja = .offen := by
  decide

/-- Wer hat im Verfahren vor der Verwaltungsbehörde Parteistellung (Satz 3)? -/
inductive Partei where
  /-- Der allgemeine Vertretungskörper. -/
  | allgemeinerVertretungskoerper
  /-- Das satzungsgebende Organ (der Vertretungskörper) der gesetzlichen beruflichen Vertretung. -/
  | satzungsgebendesOrgan
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Satz 3: In einem Verfahren vor der Verwaltungsbehörde haben auch der allgemeine Vertretungskörper und das satzungsgebende
    Organ der gesetzlichen beruflichen Vertretung Parteistellung. Für andere Stellen sagt der Satz nichts (`offen`).
    @key art141/abs1/s1/satz3 -/
def parteistellungVerwaltungsverfahren : Partei → Wertung
  | .allgemeinerVertretungskoerper => .ja
  | .satzungsgebendesOrgan => .ja
  | .andere => .offen

/-- Beide genannten Stellen und eine andere. -/
theorem parteistellung_beispiele :
    parteistellungVerwaltungsverfahren .allgemeinerVertretungskoerper = .ja ∧
    parteistellungVerwaltungsverfahren .satzungsgebendesOrgan = .ja ∧ parteistellungVerwaltungsverfahren .andere = .offen := by
  decide

/-! ## Anfechtung von Bescheiden und Entscheidungen (lit j) -/

/-- Wer hat die angefochtene Entscheidung getroffen? -/
inductive Entscheider where
  /-- Eine Verwaltungsbehörde. -/
  | verwaltungsbehoerde
  /-- Ein Verwaltungsgericht; `gesetzlichVorgesehen` sagt, ob ein Bundes- oder Landesgesetz die Anfechtung vorsieht. -/
  | verwaltungsgericht (gesetzlichVorgesehen : Bool)
  deriving DecidableEq, Repr

/-- Ist der Fall einer der Ziffern lit a bis c oder g bis i? -/
def fallDerLitJ : Lit → Wertung
  | .a => .ja
  | .b => .ja
  | .c => .ja
  | .g => .ja
  | .h => .ja
  | .i => .ja
  | _ => .nein

/-- lit j: Anfechtung von selbständig anfechtbaren Bescheiden und Entscheidungen der Verwaltungsbehörden sowie, sofern bundes-
    oder landesgesetzlich vorgesehen, der Verwaltungsgerichte in den Fällen der lit a bis c und g bis i. Alle drei
    Merkmale müssen vorliegen; ein feststehend fehlendes Merkmal macht das Ergebnis `nein`.
    @key art141/abs1/litj -/
def anfechtbarLitJ (e : Entscheider) (fall : Lit) (selbstaendigAnfechtbar : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool selbstaendigAnfechtbar)
    (Wertung.und (fallDerLitJ fall)
      (match e with
        | .verwaltungsbehoerde => .ja
        | .verwaltungsgericht v => Wertung.ofBool v))

/-- Behörde und Gericht, jedes Merkmal einzeln fehlend und die Fälle, die lit j nicht nennt (d, e, f und j selbst). -/
theorem lit_j_beispiele :
    anfechtbarLitJ .verwaltungsbehoerde .a true = .ja ∧ anfechtbarLitJ .verwaltungsbehoerde .i true = .ja ∧
    anfechtbarLitJ (.verwaltungsgericht true) .g true = .ja ∧
    anfechtbarLitJ (.verwaltungsgericht false) .g true = .nein ∧
    anfechtbarLitJ .verwaltungsbehoerde .b true = .ja ∧ anfechtbarLitJ .verwaltungsbehoerde .c true = .ja ∧
    anfechtbarLitJ .verwaltungsbehoerde .h true = .ja ∧
    anfechtbarLitJ .verwaltungsbehoerde .a false = .nein ∧
    anfechtbarLitJ .verwaltungsbehoerde .d true = .nein ∧ anfechtbarLitJ .verwaltungsbehoerde .e true = .nein ∧
    anfechtbarLitJ .verwaltungsbehoerde .f true = .nein ∧ anfechtbarLitJ .verwaltungsbehoerde .j true = .nein := by
  decide

/-! ## Wiederholungswahl und Mandatsverlust (Abs 2) -/

/-- Art der Wahl, deren Anfechtung stattgegeben wurde. -/
inductive Wahlart where
  /-- Wahl des Bundespräsidenten. -/
  | bundespraesident
  /-- Wahl zu einem allgemeinen Vertretungskörper. -/
  | allgemeinerVertretungskoerper
  /-- Wahl zum Europäischen Parlament. -/
  | europaparlament
  /-- Wahl zu einem satzungsgebenden Organ einer gesetzlichen beruflichen Vertretung. -/
  | satzungsgebendesOrgan
  /-- Eine andere Wahl. -/
  | andere
  deriving DecidableEq, Repr

/-- Abs 2 Satz 1, Anwendungsbereich: Die Regel gilt bei Wiederholung der Wahl zu einem allgemeinen Vertretungskörper, zum
    Europäischen Parlament oder zu einem satzungsgebenden Organ (`ja`); die Wahl des Bundespräsidenten hat keine
    „betroffenen Mitglieder“ (`nein`); andere Wahlen nennt der Satz nicht (`offen`).
    @key art141/abs2/satz1 -/
def wiederholungMitMandaten : Wahlart → Wertung
  | .bundespraesident => .nein
  | .allgemeinerVertretungskoerper => .ja
  | .europaparlament => .ja
  | .satzungsgebendesOrgan => .ja
  | .andere => .offen

/-- Alle fünf Wahlarten. -/
theorem wiederholungMitMandaten_beispiele :
    wiederholungMitMandaten .bundespraesident = .nein ∧ wiederholungMitMandaten .allgemeinerVertretungskoerper = .ja ∧
    wiederholungMitMandaten .europaparlament = .ja ∧ wiederholungMitMandaten .satzungsgebendesOrgan = .ja ∧
    wiederholungMitMandaten .andere = .offen := by
  decide

/-- Die Wiederholungswahl ist „innerhalb von 100 Tagen nach der Zustellung des Erkenntnisses“ durchzuführen. Am 100. Tag
    nach der Zustellung ist sie rechtzeitig (`ja`), am 101. nicht (`nein`); am Tag der Zustellung selbst liegt sie nicht
    „nach“ ihr im Sinn des Textes (`offen`); vorher ist sie keine Wiederholungswahl dieses Erkenntnisses (`nein`).
    @key art141/abs2/satz1 -/
def wiederholungswahlFrist (zustellung wahltag : Datum) : Wertung :=
  if wahltag.lt zustellung then .nein
  else if wahltag = zustellung then .offen
  else if wahltag.le (zustellung.plusTage 100) then .ja
  else .nein

/-- Beidseitig: der Tag vor der Zustellung, der Zustellungstag, der Tag danach, der 100. und der 101. Tag. -/
theorem wiederholungswahl_grenzen :
    wiederholungswahlFrist ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩ = .nein ∧
    wiederholungswahlFrist ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ = .offen ∧
    wiederholungswahlFrist ⟨2026, 1, 15⟩ ⟨2026, 1, 16⟩ = .ja ∧
    wiederholungswahlFrist ⟨2026, 1, 15⟩ ⟨2026, 4, 25⟩ = .ja ∧
    wiederholungswahlFrist ⟨2026, 1, 15⟩ ⟨2026, 4, 26⟩ = .nein := by
  decide +kernel

/-- Abs 2 Satz 1: Wird einer Anfechtung nach Abs 1 lit a stattgegeben und dadurch die Wiederholung der Wahl erforderlich,
    verlieren die betroffenen Mitglieder ihr Mandat im Zeitpunkt der Übernahme durch jene, die bei der Wiederholungswahl
    gewählt wurden. `uebernahme` ist der Tag dieser Übernahme (`none`: noch nicht erfolgt). Fehlt eine Voraussetzung,
    begründet Abs 2 keinen Mandatsverlust (`nein`); vor der Übernahme behalten die Mitglieder ihr Mandat (`nein`), ab dem
    Tag der Übernahme verlieren sie es (`ja`).
    @key art141/abs2/satz1 -/
def mandatsverlust (stattgegeben wiederholungErforderlich : Bool) (wahl : Wahlart) (uebernahme : Option Datum)
    (heute : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool stattgegeben)
    (Wertung.und (Wertung.ofBool wiederholungErforderlich)
      (Wertung.und (wiederholungMitMandaten wahl)
        (match uebernahme with
          | none => .nein
          | some u => Wertung.ofBool (u.le heute))))

/-- Alle Ausgänge: Verlust ab dem Tag der Übernahme, nicht am Tag davor, nicht ohne Übernahme, nicht ohne Stattgabe oder
    Wiederholung, nicht bei der Bundespräsidentenwahl, offen bei einer anderen Wahl. -/
theorem mandatsverlust_beispiele :
    mandatsverlust true true .allgemeinerVertretungskoerper (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = .ja ∧
    mandatsverlust true true .europaparlament (some ⟨2026, 6, 1⟩) ⟨2026, 6, 2⟩ = .ja ∧
    mandatsverlust true true .satzungsgebendesOrgan (some ⟨2026, 6, 1⟩) ⟨2026, 5, 31⟩ = .nein ∧
    mandatsverlust true true .allgemeinerVertretungskoerper none ⟨2026, 6, 1⟩ = .nein ∧
    mandatsverlust false true .allgemeinerVertretungskoerper (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = .nein ∧
    mandatsverlust true false .allgemeinerVertretungskoerper (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = .nein ∧
    mandatsverlust true true .bundespraesident (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = .nein ∧
    mandatsverlust true true .andere (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = .offen := by
  decide +kernel

end AustrianLawLean.BVG.VfGHWahlen
