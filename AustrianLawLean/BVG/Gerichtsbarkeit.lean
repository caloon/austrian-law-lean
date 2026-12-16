import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Beurteilung

/-!
# Ordentliche Gerichtsbarkeit und Richter (Art 82, 84, 86, 87a, 88, 88a B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 82 (`NOR40139671`), Art. 84 (`NOR12002758`), Art. 86 (`NOR40139673`), Art. 87a (`NOR40105680`), Art. 88 (`NOR40139675`), Art. 88a (`NOR40139676`).

Das Modul erfasst, was an diesen Artikeln eine Rechenregel hat: die Mindestzahl der Personen im Besetzungsvorschlag (Art 86 Abs 2), die
Voraussetzungen der Ernennung (Art 86 Abs 1), die Altersgrenze der Richter (Art 88 Abs 1), die Voraussetzungen der Amtsentsetzung und der
Versetzung wider Willen samt der Ausnahme bei Änderung der Gerichtsorganisation (Art 88 Abs 2), die zeitweise Enthebung (Art 88 Abs 3), die
Obergrenze von drei vH für Sprengelrichterstellen und die Betrauung der Sprengelrichter (Art 88a), die Übertragung von Geschäften auf
nichtrichterliche Bundesbedienstete (Art 87a) und das Nichturteil nach der Rechtsprechung des OGH. Die Gerichte, ihr Instanzenzug und die
Verhandlungsgrundsätze (Art 90 bis 94) stehen im Modul `BVG.Justiz`, die Beschwerde an den Verfassungsgerichtshof wegen des gesetzlichen Richters
in `BVG.Beschwerde`.

Zitate:
* **Art. 82 B-VG:**
  * Art 82 Abs 1: „Die ordentliche Gerichtsbarkeit geht vom Bund aus.“
  * Art 82 Abs 2: „Die Urteile und Erkenntnisse werden im Namen der Republik verkündet und ausgefertigt.“
* **Art. 84 B-VG:**
  * Art 84: „Die Militärgerichtsbarkeit ist - außer für Kriegszeiten - aufgehoben.“
* **Art. 86 B-VG:**
  * Art 86 Abs 1: „Die Richter werden, sofern nicht in diesem Gesetz anderes bestimmt ist, gemäß dem Antrag der Bundesregierung vom Bundespräsidenten oder auf Grund seiner Ermächtigung vom zuständigen Bundesminister ernannt; die Bundesregierung oder der Bundesminister hat Besetzungsvorschläge der durch Bundesgesetz hiezu berufenen Senate einzuholen.“
  * Art 86 Abs 2: „Der dem zuständigen Bundesminister vorzulegende und der von ihm an die Bundesregierung zu leitende Besetzungsvorschlag hat, wenn genügend Bewerber vorhanden sind, mindestens drei Personen, wenn aber mehr als eine Stelle zu besetzen ist, mindestens doppelt so viele Personen zu umfassen, als Richter zu ernennen sind.“
* **Art. 87a B-VG:**
  * Art 87a Abs 1: „Durch Bundesgesetz kann die Besorgung einzelner, genau zu bezeichnender Arten von Geschäften der Gerichtsbarkeit erster Instanz besonders ausgebildeten nichtrichterlichen Bundesbediensteten übertragen werden.“
  * Art 87a Abs 2: „Der nach der Geschäftsverteilung zuständige Richter kann jedoch jederzeit die Erledigung solcher Geschäfte sich vorbehalten oder an sich ziehen.“
  * Art 87a Abs 3: „Bei der Besorgung der im Abs. 1 bezeichneten Geschäfte sind die nichtrichterlichen Bundesbediensteten nur an die Weisungen des nach der Geschäftsverteilung zuständigen Richters gebunden. Art. 20 Abs. 1 dritter Satz ist anzuwenden.“
* **Art. 88 B-VG:**
  * Art 88 Abs 1: „Durch Bundesgesetz wird eine Altersgrenze bestimmt, mit deren Erreichung die Richter in den dauernden Ruhestand treten.“
  * Art 88 Abs 2 Satz 1: „Im Übrigen dürfen Richter nur in den vom Gesetz vorgeschriebenen Fällen und Formen und auf Grund eines förmlichen richterlichen Erkenntnisses ihres Amtes entsetzt oder wider ihren Willen an eine andere Stelle oder in den Ruhestand versetzt werden.“
  * Art 88 Abs 2 Satz 2: „Diese Bestimmungen finden jedoch auf Übersetzungen und Versetzungen in den Ruhestand keine Anwendung, die durch eine Änderung der Gerichtsorganisation nötig werden.“
  * Art 88 Abs 2 Satz 3: „In einem solchen Fall wird durch das Gesetz festgestellt, innerhalb welchen Zeitraumes Richter ohne die sonst vorgeschriebenen Förmlichkeiten übersetzt und in den Ruhestand versetzt werden können.“
  * Art 88 Abs 3: „Die zeitweise Enthebung der Richter vom Amt darf nur durch Verfügung des Gerichtsvorstehers oder Gerichtspräsidenten oder der übergeordneten Gerichtsbehörde bei gleichzeitiger Verweisung der Sache an das zuständige ordentliche Gericht stattfinden.“
* **Art. 88a B-VG:**
  * Art 88a Satz 1: „Durch Bundesgesetz kann bestimmt werden, dass bei einem übergeordneten ordentlichen Gericht Stellen für Sprengelrichter vorgesehen werden können.“
  * Art 88a Satz 2: „Die Zahl der Sprengelrichterstellen darf 3 vH der bei den nachgeordneten ordentlichen Gerichten bestehenden Richterstellen nicht übersteigen.“
  * Art 88a Satz 3: „Die Verwendung der Sprengelrichter bei den nachgeordneten ordentlichen Gerichten und gegebenenfalls bei dem übergeordneten ordentlichen Gericht selbst wird von dem durch Bundesgesetz hiezu berufenen Senat des übergeordneten ordentlichen Gerichtes bestimmt.“
  * Art 88a Satz 4: „Sprengelrichter dürfen nur mit der Vertretung von Richtern nachgeordneter ordentlicher Gerichte beziehungsweise von Richtern des übergeordneten ordentlichen Gerichtes selbst und nur im Falle der Verhinderung dieser Richter oder dann betraut werden, wenn diese Richter wegen des Umfangs ihrer Aufgaben an deren Erledigung innerhalb einer angemessenen Frist gehindert sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: Art. 82 (1 Treffer), Art. 84 (0 Treffer), Art. 86 (5 Treffer), Art. 87a (0 Treffer), Art. 88 (4 Treffer), Art. 88a (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* Art. 82, OGH **RS0042144** (`ECLI:AT:OGH0002:1959:RS0042144`, 2Ob468/58; 6Ob196/68; 1968-09-11): »Das Berufungsgericht hat über die Berufung (oder über mehrere Berufungen) eine einheitliche Entscheidung zu treffen; in ihr sind die urteilsmäßigen und die beschlußmäßigen Aussprüche zusammenzufassen. - Der urteilsmäßige Inhalt bestimmt die Form des Gesamterkenntnisses, dessen Ausfertigung "Im Namen der Republik" ändert aber nichts am Charakter und an der (Unanfechtbarkeit) Anfechtbarkeit des eingegliederten Beschlusses.«
* Art. 86, OGH **RS0040740** (`ECLI:AT:OGH0002:1974:RS0040740`, 5Ob268/74; 4Ob350/74 (4Ob351/74); 6Ob220/74; 6Ob34/75; 3Ob113/75; 7Ob36/75; 2Ob306/74; 4Ob323/75; 4Ob365/74 (4Ob366/74); 10ObS233/98g; 8ObS185/02t; 6Ob80/06t; 8Ob99/16s; 4Ob76/20k; 2020-07-02): »Es liegt ein Nichturteil vor, wenn ein Urteil von einer Person gefällt wurde, die nicht zum Richter oder vom Gesetz zur Ausübung des Richteramtes bestellt wurde. Dies ist auch dann der Fall, wenn bei Senatsgerichtsbarkeit auch nur ein nicht zum Richteramt bestelltes Mitglied an der von diesem Senat gefällten Entscheidung mitgewirkt hat, weil hier der Senat als Ganzes Repräsentant des Staates und damit Träger der Gerichtsbarkeit ist (vgl Fasching III, 563; IV 115; Petschek ZBl 1933,16 f, Sperl, Lehrbuch 702; Wolff, Grundriß des österreichischen Zivilprozeßrechtes 2.Auflage, 261; RZ 1973,217) (Hier Teilnahme eines nicht zum fachmännischen Laienrichter bestellten Kommerzialrates).«
* Art. 86, OGH **RS0053678** (`ECLI:AT:OGH0002:1992:RS0053678`, Okt9/91; 1992-05-25): »Die vom Kartellgesetz mit der Ausübung der Kartellgerichtsbarkeit betrauten Organe bilden nicht bloß (Sondergerichte) Gerichte des Privatrechts, sondern sind auch in verfassungskonformer Weise zusammengesetzt. Auch die Beisitzer des Kartellgerichts und des Kartellobergerichts sind mit allen Merkmalen der richterlichen Weisungsfreiheit und deren Garantien, der Unversetzbarkeit und Unabsetzbarkeit, ausgestattet, die die Art 83 ff B-VG als Eigenschaften eines Richters voraussetzen. Bloß die Einholung von Besetzungsvorschlägen der Personalsenate (Art 86 Abs 1 zweiter Halbsatz B-VG) fehlt; dies muß jedoch der einfache Gesetzgeber nicht für alle Richter vorsehen (VfSlg 8524/1979).«
* Art. 86, OGH **RS0041400** (`ECLI:AT:OGH0002:1975:RS0041400`, 4Ob35/75; 1975-07-08): »Wird ein Richter zum Vorsitzenden des ArbGerG bestellt, handelt es sich jedenfalls um eine im Sinne Art 86 - 88 B - VG zum Richter ernannte und zur Ausübung des Richteramtes befähigte Person, weshalb die Annahme eines - keine Entscheidungswirkungen nach sich ziehenden und daher auch einer Anfechtung im Rechtsmittelweg unzugänglichen - Nichtbeschlusses der ersten Instanz ausscheidet.«
* Art. 86, OGH **RS0040737** (`ECLI:AT:OGH0002:1974:RS0040737`, 5Ob268/74; 6Ob220/74; 1974-11-21): »Ein Zivilurteil ist eine in feierlicher Form auf Grund eines zivilgerichtlichen Verfahrens durch das Gericht, dh durch im Sinne der Art 86 bis 88 B - VG zum Richter ernannte Personen, gefällte Sachentscheidung über einen Urteilsantrag der Parteien.«
* Art. 88, OGH **RS0129775** (`ECLI:AT:OGH0002:2014:RS0129775`, 1Ob195/14d; 2014-10-22): »Wird eine Bewerbung auf eine zu besetzende Planstelle eines Richters (hier: des Bundesverwaltungsgerichts) unter Hinweis auf sein Lebensalter und die Bestimmung des § 99 RStDG nicht berücksichtigt, liegt weder eine Altersdiskriminierung nach österreichischem Verfassungsrecht noch nach dem Recht der Europäischen Union vor.«
* Art. 88, OGH **RS0053525** (`ECLI:AT:OGH0002:1977:RS0053525`, 4Ob122/77; 1977-12-20): »Die richterliche Unabhängigkeit bedeutet im wesentlichen, daß der Richter bei Ausübung seines Amtes ausschließlich an die Gesetze gebunden ist, daß jede Beeinflussung der Rechtsprechung aus Anlaß der Geschäftsverteilung ausgeschaltet wird und daß der Richter unabsetzbar und unversetzbar ist.«

## Spannungen

**Wortlautfragen und Abweichungen der Rechtsprechung:**
* Art 86 Abs 1 verlangt, dass die Bundesregierung oder der Bundesminister Besetzungsvorschläge der durch Bundesgesetz hiezu berufenen Senate
  einzuholen hat. Nach OGH RS0053678 (Okt9/91) muss der einfache Gesetzgeber dies nicht für alle Richter vorsehen (dort die Beisitzer des
  Kartellgerichts, mit Hinweis auf VfSlg 8524/1979). Das Modell folgt dem Wortlaut: Ist kein Senat durch Bundesgesetz berufen, entfällt die
  Einholung; ob ein Senat berufen sein muss, entscheidet das Modell nicht.
* Art 88 Abs 1 verlangt eine Altersgrenze durch Bundesgesetz, nennt aber keine Zahl. Nach OGH RS0129775 liegt in der Nichtberücksichtigung einer
  Bewerbung unter Hinweis auf das Lebensalter und § 99 RStDG weder eine Altersdiskriminierung nach österreichischem Verfassungsrecht noch nach dem
  Recht der Europäischen Union vor. Das Modell rechnet die Grenze als Parameter, nicht als Zahl.
* Art 88 Abs 2 Satz 1 nennt die Entsetzung und die Versetzung wider Willen; Satz 2 nimmt nur Übersetzungen und Versetzungen in den Ruhestand wegen
  einer Änderung der Gerichtsorganisation aus, nicht die Entsetzung. Das Modell folgt dem Wortlaut (`Eingriff.entsetzung` wird nie befreit).
* Art 86 Abs 2: „wenn genügend Bewerber vorhanden sind“ sagt nicht, was gilt, wenn es zu wenige gibt. Das Modell nimmt die Zahl aus dem zweiten
  Halbsatz als „genügend“ (drei bzw. doppelt so viele wie Stellen) und lässt den Fall darunter ungeregelt.

## Befunde

* **Eine Stelle braucht drei Personen, mehrere Stellen das Doppelte** (`mindestzahl_beispiele`, `mindestzahl_doppelt_ab_zwei`): bei einer Stelle drei,
  bei zwei Stellen vier, bei drei Stellen sechs; die Mindestzahl steigt mit den Stellen nie (`mindestzahl_mono`).
* **Beidseitige Grenzfälle** (`vorschlag_grenzfaelle`): bei einer Stelle und fünf Bewerbern genügen drei Personen, zwei nicht; bei nur zwei Bewerbern
  ist die Mindestzahl ungeregelt.
* **Sprengelrichter** (`sprengel_grenzfaelle`): drei von hundert Stellen sind zulässig, vier nicht; eine Stelle bei 33 Richterstellen ist zu viel
  (100 gegen 99), bei 34 zulässig.
* **Die Entsetzung kennt keine Ausnahme** (`entsetzung_nie_befreit`): auch bei einer Änderung der Gerichtsorganisation braucht sie Fall, Form und
  Erkenntnis.
* **Ein einziger nicht bestellter Mitwirkender macht das Urteil zum Nichturteil** (`nichturteil_ein_mitglied`), und der Senat als Ganzes ist
  maßgeblich.
* **Nicht-Leerheit:** `ernennung_beispiel`, `amtsenthebung_beispiele`, `enthebung_beispiele`, `uebertragung_beispiele` erreichen jeden Ausgang.

**Annahmen:** Die Mindestzahl des Art 86 Abs 2 gilt für mindestens eine zu besetzende Stelle (bei null Stellen ist nichts vorzuschlagen). Die
Altersgrenze und die Fristen nach Art 88 Abs 2 Satz 3 sind Parameter und stehen nicht im B-VG. „Nicht ausgeschlossen“ heißt nur, dass die
verfassungsrechtlichen Voraussetzungen des Artikels erfüllt sind; die einfachgesetzlichen Voraussetzungen prüft das Modell nicht.

**Mutationstest:** 67 Mutanten, 66 gültig, 66 getötet, 0 überlebt, 1 ungültig; alle Sätze und Definitionen mit Killer. (`tools/mutiere.py`)

## Nicht modelliert

* @nicht-modelliert art82/abs1: Grundsatzaussage („geht vom Bund aus“) ohne Voraussetzung, Zahl, Frist oder Ausnahme; die Kompetenzverteilung steht in `BVG.Kompetenz`.
* @nicht-modelliert art82/abs2: Formvorschrift (Verkündung und Ausfertigung „im Namen der Republik“) ohne Zahl, Frist oder Ausnahme; der OGH ordnet die Formel nur ein (RS0042144, zitiert).
* @nicht-modelliert art88a/t1/satz1: Ermächtigung an den Bundesgesetzgeber („kann bestimmt werden“); der prüfbare Inhalt steht in Satz 2 und Satz 4.
* @nicht-modelliert art88a/t1/satz3: Zuständigkeit eines durch Bundesgesetz berufenen Senats; das Bundesgesetz ist nicht Gegenstand dieses Pakets.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 82, 84, 86, 87a, 88, 88a B-VG: Mindestzahl des Besetzungsvorschlags (drei, bei mehreren Stellen das Doppelte, bei zu wenigen Bewerbern ungeregelt), Ernennung der Richter, Übertragung auf nichtrichterliche Bedienstete, Altersgrenze, Entsetzung und Versetzung wider Willen samt Ausnahme bei Änderung der Gerichtsorganisation (Entsetzung nie befreit), zeitweise Enthebung, Sprengelrichter bis 3 vH, Nichturteil (OGH RS0040740) | `mindestzahl_beispiele`, `vorschlag_grenzfaelle`, `ernennung_beispiel`, `entsetzung_nie_befreit`, `amtsenthebung_beispiele`, `sprengel_grenzfaelle`, `nichturteil_ein_mitglied`

namespace AustrianLawLean.BVG.Gerichtsbarkeit

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Beurteilung (Beurteilung)

/-! ### Art 84: Militärgerichtsbarkeit -/

/-- Art 84: Die Militärgerichtsbarkeit ist außer für Kriegszeiten aufgehoben. In Kriegszeiten ist sie nicht aufgehoben; das heißt nicht, dass sie
    dann bestehen muss.
    @key art84/t1 -/
def militaergerichtsbarkeitAufgehoben (kriegszeit : Bool) : Bool := !kriegszeit

/-- Beide Seiten: in Friedenszeiten aufgehoben, in Kriegszeiten nicht. -/
theorem militaergerichtsbarkeit_faelle :
    militaergerichtsbarkeitAufgehoben false = true ∧ militaergerichtsbarkeitAufgehoben true = false := ⟨rfl, rfl⟩

/-! ### Art 86 Abs 2: Besetzungsvorschlag -/

/-- Art 86 Abs 2: Mindestzahl der Personen im Besetzungsvorschlag: bei einer Stelle drei Personen, bei mehr als einer Stelle mindestens doppelt so
    viele Personen, als Richter zu ernennen sind. Gilt für mindestens eine Stelle; bei null Stellen ist nichts vorzuschlagen (Wert 0).
    @key art86/abs2 -/
def mindestzahlVorschlag (stellen : Nat) : Nat :=
  if stellen = 0 then 0 else if stellen = 1 then 3 else 2 * stellen

/-- Ausgang der Prüfung eines Besetzungsvorschlags. -/
inductive Vorschlagsurteil where
  /-- Es ist nichts zu besetzen. -/
  | keineStelle
  /-- Es sind nicht genügend Bewerber vorhanden; der Text nennt dann keine Mindestzahl. -/
  | mindestzahlNichtGeregelt
  /-- Der Vorschlag erreicht die Mindestzahl. -/
  | genuegt
  /-- Der Vorschlag bleibt unter der Mindestzahl, obwohl genügend Bewerber vorhanden sind. -/
  | zuWenig
  deriving DecidableEq, Repr

/-- Art 86 Abs 2: Ist die Zahl der Bewerber mindestens die Mindestzahl („genügend Bewerber“), muss der Vorschlag diese Zahl erreichen; sind es zu
    wenige Bewerber, sagt der Text nichts. Ohne zu besetzende Stelle gibt es nichts zu prüfen.
    @key art86/abs2 -/
def besetzungsvorschlag (stellen bewerber vorschlag : Nat) : Vorschlagsurteil :=
  if stellen = 0 then .keineStelle
  else if bewerber < mindestzahlVorschlag stellen then .mindestzahlNichtGeregelt
  else if mindestzahlVorschlag stellen ≤ vorschlag then .genuegt
  else .zuWenig

/-- Eine Stelle: drei; zwei Stellen: vier; drei Stellen: sechs. -/
theorem mindestzahl_beispiele :
    mindestzahlVorschlag 0 = 0 ∧ mindestzahlVorschlag 1 = 3 ∧ mindestzahlVorschlag 2 = 4 ∧ mindestzahlVorschlag 3 = 6 := by decide

/-- Ab zwei Stellen gilt exakt das Doppelte. -/
theorem mindestzahl_doppelt_ab_zwei (s : Nat) (h : 2 ≤ s) : mindestzahlVorschlag s = 2 * s := by
  unfold mindestzahlVorschlag
  have h0 : s ≠ 0 := by omega
  have h1 : s ≠ 1 := by omega
  simp [h0, h1]

/-- Die Mindestzahl nimmt mit der Zahl der Stellen nicht ab. -/
theorem mindestzahl_mono (a b : Nat) (h : a ≤ b) : mindestzahlVorschlag a ≤ mindestzahlVorschlag b := by
  unfold mindestzahlVorschlag
  by_cases ha : a = 0 <;> by_cases hb : b = 0 <;> by_cases ha1 : a = 1 <;> by_cases hb1 : b = 1 <;> simp [ha, hb, ha1, hb1] <;> omega

/-- Grenzfälle beidseitig: bei einer Stelle und fünf Bewerbern genügen drei Personen, zwei nicht; bei zwei Stellen genügen vier, drei nicht; bei nur
    zwei Bewerbern ist die Mindestzahl ungeregelt; ohne Stelle gibt es nichts zu prüfen. -/
theorem vorschlag_grenzfaelle :
    besetzungsvorschlag 1 5 3 = .genuegt ∧ besetzungsvorschlag 1 5 2 = .zuWenig ∧
    besetzungsvorschlag 2 5 4 = .genuegt ∧ besetzungsvorschlag 2 5 3 = .zuWenig ∧
    besetzungsvorschlag 1 3 3 = .genuegt ∧ besetzungsvorschlag 1 2 2 = .mindestzahlNichtGeregelt ∧
    besetzungsvorschlag 0 5 3 = .keineStelle := by decide

/-! ### Art 86 Abs 1: Ernennung -/

/-- Wer ernennt. -/
inductive Ernenner where
  /-- Der Bundespräsident. -/
  | bundespraesident
  /-- Der zuständige Bundesminister auf Grund einer Ermächtigung des Bundespräsidenten. -/
  | ministerMitErmaechtigung
  /-- Der zuständige Bundesminister ohne Ermächtigung. -/
  | ministerOhneErmaechtigung
  deriving DecidableEq, Repr

/-- Eine Richterernennung. -/
structure Ernennung where
  /-- Antrag der Bundesregierung liegt vor. -/
  antragDerBundesregierung : Bool
  /-- Wer ernennt. -/
  ernenner : Ernenner
  /-- Durch Bundesgesetz ist ein Senat berufen, Besetzungsvorschläge zu erstatten. -/
  senatBerufen : Bool
  /-- Der Besetzungsvorschlag des Senats wurde eingeholt. -/
  vorschlagEingeholt : Bool
  /-- Das B-VG bestimmt für diesen Richter etwas anderes (Art 86 Abs 1 „sofern nicht in diesem Gesetz anderes bestimmt ist“). -/
  bvgBestimmtAnderes : Bool
  deriving DecidableEq, Repr

/-- Art 86 Abs 1: Bestimmt das B-VG für den Richter etwas anderes, gilt die Regel nicht (`nichtErfasst`). Sonst muss ein Antrag der Bundesregierung
    vorliegen, der Bundespräsident (oder der auf Grund seiner Ermächtigung handelnde Minister) ernennen und, wo ein Senat durch Bundesgesetz
    berufen ist, dessen Vorschlag eingeholt sein.
    @key art86/abs1 -/
def Ernennung.beurteilung (e : Ernennung) : Beurteilung :=
  if e.bvgBestimmtAnderes then .nichtErfasst
  else if e.antragDerBundesregierung && e.ernenner != .ministerOhneErmaechtigung && (!e.senatBerufen || e.vorschlagEingeholt)
  then .nichtAusgeschlossen
  else .verletzt

/-- Muster: Ernennung durch den Bundespräsidenten nach Antrag und Vorschlag. -/
def musterErnennung : Ernennung :=
  { antragDerBundesregierung := true, ernenner := .bundespraesident, senatBerufen := true, vorschlagEingeholt := true,
    bvgBestimmtAnderes := false }

/-- Jeder Ausgang, beidseitig: Muster nicht ausgeschlossen; ohne Antrag, ohne Ermächtigung, ohne eingeholten Vorschlag verletzt; ohne berufenen Senat
    entfällt die Einholung; bei anderer Bestimmung im B-VG nicht erfasst. -/
theorem ernennung_beispiel :
    musterErnennung.beurteilung = .nichtAusgeschlossen ∧
    { musterErnennung with antragDerBundesregierung := false }.beurteilung = .verletzt ∧
    { musterErnennung with ernenner := .ministerOhneErmaechtigung }.beurteilung = .verletzt ∧
    { musterErnennung with ernenner := .ministerMitErmaechtigung }.beurteilung = .nichtAusgeschlossen ∧
    { musterErnennung with vorschlagEingeholt := false }.beurteilung = .verletzt ∧
    { musterErnennung with vorschlagEingeholt := false, senatBerufen := false }.beurteilung = .nichtAusgeschlossen ∧
    { musterErnennung with bvgBestimmtAnderes := true, antragDerBundesregierung := false }.beurteilung = .nichtErfasst := by decide

/-! ### Art 87a: Geschäfte nichtrichterlicher Bundesbediensteter -/

/-- Eine Übertragung von Geschäften der Gerichtsbarkeit. -/
structure Uebertragung where
  /-- Durch Bundesgesetz. -/
  durchBundesgesetz : Bool
  /-- Es geht um Geschäfte der Gerichtsbarkeit erster Instanz. -/
  ersteInstanz : Bool
  /-- Die Arten von Geschäften sind genau bezeichnet. -/
  genauBezeichnet : Bool
  /-- Die Bediensteten sind besonders ausgebildet. -/
  besondersAusgebildet : Bool
  deriving DecidableEq, Repr

/-- Art 87a Abs 1: Die Übertragung einzelner, genau bezeichneter Arten von Geschäften der Gerichtsbarkeit erster Instanz auf besonders
    ausgebildete nichtrichterliche Bundesbedienstete ist nur durch Bundesgesetz möglich; fehlt eine Voraussetzung, ist sie verletzt.
    @key art87a/abs1 -/
def Uebertragung.beurteilung (u : Uebertragung) : Beurteilung :=
  if u.durchBundesgesetz && u.ersteInstanz && u.genauBezeichnet && u.besondersAusgebildet then .nichtAusgeschlossen else .verletzt

/-- Art 87a Abs 2: Der nach der Geschäftsverteilung zuständige Richter kann sich die Erledigung jederzeit vorbehalten oder an sich ziehen; für
    andere Richter sagt der Text nichts (`none`). Eine Bedingung der Zeit gibt es nicht.
    @key art87a/abs2 -/
def richterKannAnsichziehen (zustaendigerRichter : Bool) : Option Bool :=
  if zustaendigerRichter then some true else none

/-- Wer bei der Besorgung dieser Geschäfte Weisungen erteilen darf. -/
inductive Weisungsgeber where
  /-- Der nach der Geschäftsverteilung zuständige Richter. -/
  | zustaendigerRichter
  /-- Jede andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 87a Abs 3 Satz 1: Die Bediensteten sind nur an Weisungen des nach der Geschäftsverteilung zuständigen Richters gebunden.
    @key art87a/abs3 -/
def weisungBindet (w : Weisungsgeber) : Bool := w == .zustaendigerRichter

/-- Jede Voraussetzung ist nötig (je eine fehlende macht die Übertragung unzulässig) und der Richter ist der einzige Weisungsgeber. -/
theorem uebertragung_beispiele :
    (Uebertragung.beurteilung ⟨true, true, true, true⟩ = .nichtAusgeschlossen) ∧
    (Uebertragung.beurteilung ⟨false, true, true, true⟩ = .verletzt) ∧
    (Uebertragung.beurteilung ⟨true, false, true, true⟩ = .verletzt) ∧
    (Uebertragung.beurteilung ⟨true, true, false, true⟩ = .verletzt) ∧
    (Uebertragung.beurteilung ⟨true, true, true, false⟩ = .verletzt) ∧
    richterKannAnsichziehen true = some true ∧ richterKannAnsichziehen false = none ∧
    weisungBindet .zustaendigerRichter = true ∧ weisungBindet .andere = false := by decide

/-! ### Art 88: Unabsetzbarkeit und Unversetzbarkeit -/

/-- Art 88 Abs 1: Mit Erreichung der durch Bundesgesetz bestimmten Altersgrenze treten die Richter in den dauernden Ruhestand. Die Grenze ist ein
    Parameter (die Zahl steht nicht im B-VG).
    @key art88/abs1 -/
def trittInRuhestand (alter altersgrenze : Nat) : Bool := altersgrenze ≤ alter

/-- Grenzfall: mit Erreichung der Grenze, nicht davor. -/
theorem ruhestand_grenzfall (g : Nat) (h : 0 < g) : trittInRuhestand g g = true ∧ trittInRuhestand (g - 1) g = false := by
  unfold trittInRuhestand
  constructor
  · simp
  · simp; omega

/-- Die Eingriffe des Art 88 Abs 2. -/
inductive Eingriff where
  /-- Entsetzung des Amtes. -/
  | entsetzung
  /-- Versetzung an eine andere Stelle (Übersetzung). -/
  | versetzung
  /-- Versetzung in den Ruhestand. -/
  | ruhestandsversetzung
  deriving DecidableEq, Repr

/-- Ein Eingriff in das Amt eines Richters. -/
structure Amtseingriff where
  /-- Art des Eingriffs. -/
  art : Eingriff
  /-- Der Richter will es (nur für Versetzungen von Belang). -/
  mitWillen : Bool
  /-- Ein vom Gesetz vorgeschriebener Fall liegt vor. -/
  gesetzlicherFall : Bool
  /-- Die vom Gesetz vorgeschriebene Form ist gewahrt. -/
  gesetzlicheForm : Bool
  /-- Ein förmliches richterliches Erkenntnis liegt vor. -/
  richterlichesErkenntnis : Bool
  /-- Der Eingriff wurde durch eine Änderung der Gerichtsorganisation nötig. -/
  durchOrganisationsaenderung : Bool
  /-- Er liegt innerhalb des Zeitraums, den das Gesetz dafür festgestellt hat. -/
  innerhalbGesetzlicherFrist : Bool
  deriving DecidableEq, Repr

/-- Art 88 Abs 2 Satz 2 und 3: Übersetzungen und Versetzungen in den Ruhestand, die durch eine Änderung der Gerichtsorganisation nötig werden, sind
    von den Förmlichkeiten befreit, wenn sie innerhalb des vom Gesetz festgestellten Zeitraums liegen. Die Entsetzung wird nie befreit.
    @key art88/abs2/satz2, art88/abs2/satz3 -/
def Amtseingriff.befreit (e : Amtseingriff) : Bool :=
  e.art != .entsetzung && e.durchOrganisationsaenderung && e.innerhalbGesetzlicherFrist

/-- Art 88 Abs 2 Satz 1: Eine Entsetzung oder eine Versetzung wider Willen ist nur in den vom Gesetz vorgeschriebenen Fällen und Formen und auf
    Grund eines förmlichen richterlichen Erkenntnisses zulässig. Eine Versetzung mit Willen ist nicht erfasst; die Befreiung nach Satz 2 geht vor.
    @key art88/abs2/satz1 -/
def Amtseingriff.beurteilung (e : Amtseingriff) : Beurteilung :=
  if e.art != .entsetzung && e.mitWillen then .nichtErfasst
  else if e.befreit then .nichtAusgeschlossen
  else if e.gesetzlicherFall && e.gesetzlicheForm && e.richterlichesErkenntnis then .nichtAusgeschlossen
  else .verletzt

/-- Muster: Versetzung wider Willen mit Fall, Form und Erkenntnis. -/
def musterEingriff : Amtseingriff :=
  { art := .versetzung, mitWillen := false, gesetzlicherFall := true, gesetzlicheForm := true, richterlichesErkenntnis := true,
    durchOrganisationsaenderung := false, innerhalbGesetzlicherFrist := false }

/-- Muster: Versetzung ohne Erkenntnis, aber durch eine Änderung der Gerichtsorganisation nötig und innerhalb der gesetzlichen Frist. -/
def musterOrganisation : Amtseingriff :=
  { musterEingriff with richterlichesErkenntnis := false, durchOrganisationsaenderung := true, innerhalbGesetzlicherFrist := true }

/-- Die Entsetzung wird auch bei einer Änderung der Gerichtsorganisation und innerhalb der Frist nie befreit. -/
theorem entsetzung_nie_befreit (e : Amtseingriff) (h : e.art = .entsetzung) : e.befreit = false := by
  simp [Amtseingriff.befreit, h]

/-- Jeder Ausgang beidseitig: das Muster ist nicht ausgeschlossen, ohne Erkenntnis verletzt, mit Willen nicht erfasst; wegen einer Änderung der
    Gerichtsorganisation innerhalb der Frist befreit, außerhalb nicht; eine Entsetzung ohne Erkenntnis bleibt auch dann verletzt. -/
theorem amtsenthebung_beispiele :
    musterEingriff.beurteilung = .nichtAusgeschlossen ∧
    { musterEingriff with richterlichesErkenntnis := false }.beurteilung = .verletzt ∧
    { musterEingriff with gesetzlicherFall := false }.beurteilung = .verletzt ∧
    { musterEingriff with gesetzlicheForm := false }.beurteilung = .verletzt ∧
    { musterEingriff with mitWillen := true, richterlichesErkenntnis := false }.beurteilung = .nichtErfasst ∧
    musterOrganisation.beurteilung = .nichtAusgeschlossen ∧
    { musterOrganisation with innerhalbGesetzlicherFrist := false }.beurteilung = .verletzt ∧
    { musterOrganisation with art := .entsetzung }.beurteilung = .verletzt ∧
    { musterOrganisation with art := .ruhestandsversetzung }.beurteilung = .nichtAusgeschlossen := by decide

/-- Wer eine zeitweise Enthebung verfügt. -/
inductive Verfuegender where
  /-- Der Gerichtsvorsteher. -/
  | gerichtsvorsteher
  /-- Der Gerichtspräsident. -/
  | gerichtspraesident
  /-- Die übergeordnete Gerichtsbehörde. -/
  | uebergeordneteGerichtsbehoerde
  /-- Jede andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 88 Abs 3: Die zeitweise Enthebung vom Amt darf nur durch Verfügung des Gerichtsvorstehers, des Gerichtspräsidenten oder der übergeordneten
    Gerichtsbehörde bei gleichzeitiger Verweisung der Sache an das zuständige ordentliche Gericht stattfinden.
    @key art88/abs3 -/
def zeitweiseEnthebung (v : Verfuegender) (sacheVerwiesen : Bool) : Beurteilung :=
  if v != .andere && sacheVerwiesen then .nichtAusgeschlossen else .verletzt

/-- Beide Voraussetzungen sind nötig. -/
theorem enthebung_beispiele :
    zeitweiseEnthebung .gerichtsvorsteher true = .nichtAusgeschlossen ∧ zeitweiseEnthebung .gerichtspraesident true = .nichtAusgeschlossen ∧
    zeitweiseEnthebung .uebergeordneteGerichtsbehoerde true = .nichtAusgeschlossen ∧
    zeitweiseEnthebung .gerichtsvorsteher false = .verletzt ∧ zeitweiseEnthebung .andere true = .verletzt := by decide

/-! ### Art 88a: Sprengelrichter -/

/-- Art 88a Satz 2: Die Zahl der Sprengelrichterstellen darf 3 vH der bei den nachgeordneten ordentlichen Gerichten bestehenden Richterstellen
    nicht übersteigen (ganzzahlig: 100 mal Sprengelrichterstellen höchstens 3 mal Richterstellen).
    @key art88a/t1/satz2 -/
def sprengelrichterZulaessig (sprengelrichterstellen nachgeordneteRichterstellen : Nat) : Bool :=
  100 * sprengelrichterstellen ≤ 3 * nachgeordneteRichterstellen

/-- Grenzfälle: 3 von 100 zulässig, 4 von 100 nicht; 1 von 34 zulässig (100 ≤ 102), 1 von 33 nicht (100 > 99); null Stellen immer zulässig. -/
theorem sprengel_grenzfaelle :
    sprengelrichterZulaessig 3 100 = true ∧ sprengelrichterZulaessig 4 100 = false ∧
    sprengelrichterZulaessig 1 34 = true ∧ sprengelrichterZulaessig 1 33 = false ∧ sprengelrichterZulaessig 0 0 = true := by decide

/-- Art 88a Satz 4: Sprengelrichter dürfen nur mit der Vertretung von Richtern nachgeordneter ordentlicher Gerichte oder des übergeordneten Gerichts
    betraut werden, und nur im Falle der Verhinderung dieser Richter oder dann, wenn diese wegen des Umfangs ihrer Aufgaben an deren Erledigung
    innerhalb einer angemessenen Frist gehindert sind. Ob die Frist angemessen ist, ist eine Wertung; eine feststehende Nichtvertretung oder eine
    feststehende Nichtverhinderung schlägt ein offenes Merkmal. Der Satz nennt nur notwendige Bedingungen („nur“): `ja` heißt, Satz 4 steht der Betrauung
    nicht entgegen, nicht, dass sie zulässig ist; `nein`, dass sie ihm feststehend widerspricht (Konvention in `Grundlagen.Beurteilung`).
    @key art88a/t1/satz4 -/
def betrauungNichtAusgeschlossen (vertretungEinesRichters verhindert : Bool) (ueberlastetInAngemessenerFrist : Wertung) : Wertung :=
  und (ofBool vertretungEinesRichters) (oder (ofBool verhindert) ueberlastetInAngemessenerFrist)

/-- Ohne Vertretung nie zulässig (auch bei offener Überlastung); mit Vertretung und Verhinderung zulässig; mit Vertretung, ohne Verhinderung hängt
    es an der Wertung (ja, nein, offen). -/
theorem betrauung_faelle :
    betrauungNichtAusgeschlossen false true offen = nein ∧ betrauungNichtAusgeschlossen true true offen = ja ∧
    betrauungNichtAusgeschlossen true false ja = ja ∧ betrauungNichtAusgeschlossen true false nein = nein ∧ betrauungNichtAusgeschlossen true false offen = offen := by decide

/-! ### Nichturteil (OGH RS0040740) -/

/-- Ein Urteil ist ein Nichturteil, wenn ein Mitglied des Gerichts nicht zum Richter oder vom Gesetz zur Ausübung des Richteramtes bestellt wurde;
    bei Senatsgerichtsbarkeit genügt ein einziges solches Mitglied, weil der Senat als Ganzes Träger der Gerichtsbarkeit ist (OGH RS0040740, über den
    Wortlaut von Art 86 bis 88 hinaus). Jedes Element der Liste sagt, ob das Mitglied bestellt war. Der Rechtssatz nennt nur diese hinreichende
    Bedingung: Ist ein Mitglied nicht bestellt, ist es ein Nichturteil (`some true`); sind alle bestellt, sagt der Rechtssatz nichts (`none`), denn
    andere Gründe für ein Nichturteil schließt er nicht aus.
    @key art86/abs1 -/
def istNichturteil (mitgliederBestellt : List Bool) : Option Bool :=
  if mitgliederBestellt.any (fun b => !b) then some true else none

/-- Ein einziges nicht bestelltes Mitglied macht das Senatsurteil zum Nichturteil; sind alle bestellt, sagt der Rechtssatz nichts (`none`, nicht `false`). -/
theorem nichturteil_ein_mitglied :
    istNichturteil [true, true, false] = some true ∧ istNichturteil [false] = some true ∧ istNichturteil [true, true, true] = none ∧
    istNichturteil [] = none := by decide

end AustrianLawLean.BVG.Gerichtsbarkeit
