import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Nichtigkeitsbeschwerde zur Wahrung des Gesetzes (§ 23 StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 23 (`NOR40123702`).

Das Modul rechnet, wann die Generalprokuratur Nichtigkeitsbeschwerde zur Wahrung des Gesetzes erheben kann (Abs 1 und 1a), und die Vorlage an die
Oberstaatsanwaltschaft (Abs 2 Satz 1).

Zitate:
* **§ 23 StPO:**
  * § 23 Abs 1: „Die Generalprokuratur kann von Amts wegen oder im Auftrag des Bundesministers für Justiz gegen Urteile der Strafgerichte, die auf einer Verletzung oder unrichtigen Anwendung des Gesetzes beruhen, sowie gegen jeden gesetzwidrigen Beschluss oder Vorgang eines Strafgerichts Nichtigkeitsbeschwerde zur Wahrung des Gesetzes erheben, und zwar auch nach Rechtskraft der Entscheidung sowie dann, wenn die berechtigten Personen in der gesetzlichen Frist von einem Rechtsmittel oder Rechtsbehelf keinen Gebrauch gemacht haben.“
  * § 23 Abs 1a: „Auf Anregung des Rechtschutzbeauftragten kann die Generalprokuratur gegen die gesetzwidrige Durchführung einer Zwangsmaßnahme durch die Kriminalpolizei oder die gesetzwidrige Anordnung einer Zwangsmaßnahme sowie eine Entscheidung der Staatsanwaltschaft über die Beendigung des Ermittlungsverfahrens Nichtigkeitsbeschwerde zur Wahrung des Gesetzes erheben, sofern die zur Einbringung von Rechtsbehelfen Berechtigten einen solchen Rechtsbehelf nicht eingebracht haben oder ein solcher Berechtigter nicht ermittelt werden konnte.“
  * § 23 Abs 2 Satz 1: „Die Staatsanwaltschaften haben Fälle, in denen sie eine Beschwerde für erforderlich halten, von Amts wegen den Oberstaatsanwaltschaften vorzulegen; diese entscheiden, ob die Fälle an die Generalprokuratur weiter zu leiten sind.“
  * § 23 Abs 2 Satz 2: „Im Übrigen ist jedermann berechtigt, die Erhebung einer Nichtigkeitsbeschwerde zur Wahrung des Gesetzes anzuregen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 von 23 Treffern gelesen. Nicht abgefragt: VwGH und VfGH. Die übrigen 13 Treffer sind nicht gelesen.
Gelesen und nicht übernommen, weil sie andere Gegenstände betreffen (Probezeit nach einer Beschwerde, Beurkundungsmängel nach der Geschäftsordnung, Erneuerungsanträge nach dem Grundrechtsschutz, Entscheidungen über Zuständigkeitsfragen): RS0092039, RS0102164, RS0124740, RS0124838, RS0126648, RS0126458.

* **OGH RS0125225** (`ECLI:AT:OGH0002:2009:RS0125225`): »Gegenstand der Nichtigkeitsbeschwerde zur Wahrung des Gesetzes sind Urteile, Beschlüsse oder sonstige Vorgänge eines Strafgerichts, welche auf einer Verletzung oder unrichtigen Anwendung des Gesetzes beruhen« Objektiv unrichtige Tatumstände begründen für sich keine Gesetzwidrigkeit, solange das Verfahren und die Begründung rechtlich nicht zu beanstanden sind (`gesetzwidrig`, `objektive_unrichtigkeit_allein_nicht`).
* **OGH RS0132725** (`ECLI:AT:OGH0002:2019:RS0132725`): »Die Tatsachenannahmen eines Beschlusses verletzen das Gesetz, wenn sie ein Begründungsdefizit iSd § 281 Abs 1 Z 5 StPO aufweisen und demnach willkürlich getroffen wurden« Das Modell führt das als Begründungsmangel unter den Gründen der Gesetzwidrigkeit.
* **OGH RS0130723** (`ECLI:AT:OGH0002:2016:RS0130723`): »Eine Abweichung des verkündeten Urteils von der Beschlussfassung des Schöffengerichts kann (nur) mit Nichtigkeitsbeschwerde zur Wahrung des Gesetzes bekämpft werden.« (`abweichungVonBeschlussfassung`).
* **OGH RS0134051** (`ECLI:AT:OGH0002:2022:RS0134051`): Entscheidungen über die Höhe von Geldbeträgen nach § 115 Abs 5 StPO und § 207a Abs 2 FinStrG sind richterliche Ermessensentscheidungen. Sie sind nur anfechtbar, soweit Ermessensschranken überschritten oder das Ermessen willkürlich gebraucht wurde (`ermessensentscheidungAnfechtbar`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Gesetzwidrigkeit bei Abs 1a:** Abs 1a nennt ‚gesetzwidrige Durchführung‘ und ‚gesetzwidrige Anordnung‘ einer Zwangsmaßnahme, bei der Entscheidung über die Beendigung des Ermittlungsverfahrens steht das Wort nicht. Das Modell verlangt für alle drei Gegenstände Gesetzwidrigkeit, weil die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes nach Abs 1 an eine Gesetzesverletzung anknüpft (Annahme).
* **‚kann … erheben‘:** Der Text gibt der Generalprokuratur eine Befugnis, keine Pflicht. Das Modell zeigt, ob die Befugnis besteht; ob sie ausgeübt wird, liegt im Ermessen der Generalprokuratur.
* **Wirkung der Anregung:** Abs 2 Satz 2 erlaubt jedermann die Anregung, sagt aber nichts darüber, ob die Generalprokuratur bei einer Anregung erheben muss; das Modell trifft dazu keine Aussage (`anregungSonstiger` begründet keine Befugnis).

## Befunde

* **Gegenstand und Auslöser (`befugnis_wahrung_beispiele`, `nach_rechtskraft_egal`, `anregung_noetig_bei_zwangsmassnahmen`):** Gegen Urteile, Beschlüsse und Vorgänge eines Strafgerichts besteht die Befugnis von Amts wegen oder im Auftrag des Bundesministers, auch nach Rechtskraft; gegen Zwangsmaßnahmen der Kriminalpolizei und Entscheidungen der Staatsanwaltschaft nur auf Anregung des Rechtsschutzbeauftragten, wenn Berechtigte keinen Rechtsbehelf einbrachten.
* **Gesetzwidrigkeit (`objektive_unrichtigkeit_allein_nicht`):** Objektiv unrichtige Tatumstände allein reichen nicht.
* **Vorlage (`vorlage_wahrung_beispiele`):** Hält die Staatsanwaltschaft eine Beschwerde für erforderlich, hat sie die Sache von Amts wegen der Oberstaatsanwaltschaft vorzulegen; diese entscheidet über die Weiterleitung.

**Annahmen:** Die Gesetzwidrigkeit ergibt sich aus einer Verletzung bei der Rechtsanwendung (Wertung), einem mangelhaften Verfahren oder einem Begründungsmangel.

## Mutationstest

`tools/mutiere.py` (`-j 2`, `~/scratch/mut/s01/`): 12 Mutanten, 12 gültig, 12 getötet, 0 überlebt, 0 ungültig.

Sätze ohne brechenden Mutanten im Werkzeuglauf (3 von 8): `objektive_unrichtigkeit_allein_nicht`, `nach_rechtskraft_egal`, `abweichung_nur_wahrung_gesetzes`. Definitionen ohne gültigen Werkzeug-Mutanten: `abweichungVonBeschlussfassung`, `entscheidetUeberWeiterleitung`. Dafür sechs Handmutanten (beide Zweige der beiden Definitionen, `gesetzwidrig` mit wirksamer Unrichtigkeit, `befugnisGeneralprokuratur` mit wirksamer Rechtskraft), alle gültig und getötet (`abweichung_nur_wahrung_gesetzes`, `vorlage_wahrung_beispiele`, `befugnis_wahrung_beispiele`; der Mutant zu `gesetzwidrig` bricht `objektive_unrichtigkeit_allein_nicht`, geprüft mit `lake env lean`; die Werkzeugläufe führen ihn als ungültig, weil der Fehler im Satz steht).

## Nicht modelliert

* @nicht-modelliert p23/abs2/satz2: Jedermann darf die Erhebung anregen: Berechtigung ohne Bedingung und ohne Folge für die Generalprokuratur; der Satz enthält keine Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 StPO, OGH RS0125225, RS0130723 | `befugnis_wahrung_beispiele`, `nach_rechtskraft_egal`, `objektive_unrichtigkeit_allein_nicht`, `vorlage_wahrung_beispiele`

namespace AustrianLawLean.StPO.Wahrung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen

/-- Was mit der Nichtigkeitsbeschwerde zur Wahrung des Gesetzes angefochten werden soll. -/
inductive Angefochten where
  | urteilStrafgericht
  | beschlussStrafgericht
  | vorgangStrafgericht
  /-- Die Durchführung einer Zwangsmaßnahme durch die Kriminalpolizei. -/
  | durchfuehrungZwangsmassnahme
  /-- Die Anordnung einer Zwangsmaßnahme. -/
  | anordnungZwangsmassnahme
  /-- Eine Entscheidung der Staatsanwaltschaft über die Beendigung des Ermittlungsverfahrens. -/
  | beendigungsentscheidungStaatsanwaltschaft
  /-- Alles andere. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Wer die Erhebung veranlasst. -/
inductive Ausloeser where
  | vonAmtsWegen
  | imAuftragBundesminister
  | anregungRechtsschutzbeauftragter
  | anregungSonstiger
  deriving DecidableEq, Repr

/-- Ob eine Entscheidung auf einer Verletzung oder unrichtigen Anwendung des Gesetzes beruht (RS0125225, RS0132725): Die Ableitung der Rechtsfolge verletzt das
    Gesetz (Wertung), das Verfahren ist rechtlich mangelhaft oder die Begründung weist einen Mangel auf. Dass der Sachverhalt objektiv unrichtig war, ändert
    für sich nichts. -/
def gesetzwidrig (ableitungVerletztGesetz : Wertung) (verfahrenMangelhaft begruendungsmangel : Bool) (_sachverhaltObjektivUnrichtig : Bool) : Wertung :=
  Wertung.oder ableitungVerletztGesetz (Wertung.ofBool (verfahrenMangelhaft || begruendungsmangel))

/-- Objektive Unrichtigkeit des Sachverhalts allein macht eine Entscheidung nicht gesetzwidrig (RS0125225). -/
theorem objektive_unrichtigkeit_allein_nicht (a : Wertung) (v b : Bool) :
    gesetzwidrig a v b true = gesetzwidrig a v b false := rfl

/-- Ohne Rechtsanwendungsfehler, Verfahrensmangel und Begründungsmangel liegt keine Gesetzwidrigkeit vor, auch wenn der Sachverhalt unrichtig war. -/
theorem keine_gesetzwidrigkeit_ohne_fehler :
    gesetzwidrig .nein false false true = .nein ∧ gesetzwidrig .nein true false false = .ja ∧ gesetzwidrig .nein false true false = .ja ∧
    gesetzwidrig .offen false false false = .offen := by
  decide

/-- § 23 Abs 1 und 1a: Die Generalprokuratur kann von Amts wegen oder im Auftrag des Bundesministers für Justiz gegen gesetzwidrige Urteile, Beschlüsse und
    Vorgänge eines Strafgerichts Nichtigkeitsbeschwerde zur Wahrung des Gesetzes erheben, auch nach Rechtskraft und auch wenn die Berechtigten keinen Gebrauch von
    einem Rechtsmittel gemacht haben (Abs 1). Auf Anregung des Rechtsschutzbeauftragten kann sie gegen gesetzwidrige Durchführung oder Anordnung einer
    Zwangsmaßnahme und Entscheidungen der Staatsanwaltschaft über die Beendigung des Ermittlungsverfahrens erheben, sofern Berechtigte keinen Rechtsbehelf eingebracht
    haben oder nicht ermittelt werden konnten (Abs 1a). Ist die Entscheidung gesetzwidrig, besteht die Befugnis; ist sie es nicht, ist sie ausgeschlossen; fehlt
    der Auslöser oder die Bedingung des Abs 1a, sagt die Norm nichts (nicht geregelt). Der Zeitpunkt (nach Rechtskraft) ändert nichts.
    * @key p23/abs1
    * @key p23/abs1a -/
def befugnisGeneralprokuratur (g : Angefochten) (a : Ausloeser) (gesetzwidrigWertung : Wertung) (_nachRechtskraft : Bool)
    (berechtigteOhneRechtsbehelf : Bool) : Ausgang :=
  match g with
  | .urteilStrafgericht | .beschlussStrafgericht | .vorgangStrafgericht =>
      match a with
      | .vonAmtsWegen | .imAuftragBundesminister => Ausgang.vonWertungAusloesend gesetzwidrigWertung
      | _ => .nichtGeregelt
  | .durchfuehrungZwangsmassnahme | .anordnungZwangsmassnahme | .beendigungsentscheidungStaatsanwaltschaft =>
      match a with
      | .anregungRechtsschutzbeauftragter =>
          if berechtigteOhneRechtsbehelf then Ausgang.vonWertungAusloesend gesetzwidrigWertung else .nichtGeregelt
      | _ => .nichtGeregelt
  | .sonstiges => .nichtGeregelt

/-- Beispiele zu Abs 1 und 1a. -/
theorem befugnis_wahrung_beispiele :
    befugnisGeneralprokuratur .urteilStrafgericht .vonAmtsWegen .ja false false = .besteht ∧
    befugnisGeneralprokuratur .beschlussStrafgericht .imAuftragBundesminister .ja false false = .besteht ∧
    befugnisGeneralprokuratur .urteilStrafgericht .vonAmtsWegen .nein false false = .ausgeschlossen ∧
    befugnisGeneralprokuratur .vorgangStrafgericht .vonAmtsWegen .offen false false = .offen ∧
    befugnisGeneralprokuratur .anordnungZwangsmassnahme .anregungRechtsschutzbeauftragter .ja false true = .besteht ∧
    befugnisGeneralprokuratur .beendigungsentscheidungStaatsanwaltschaft .anregungRechtsschutzbeauftragter .ja false true = .besteht := by
  decide

/-- Die Befugnis besteht auch nach Rechtskraft: Der Zeitpunkt ändert das Ergebnis nicht. -/
theorem nach_rechtskraft_egal (g : Angefochten) (a : Ausloeser) (w : Wertung) (b : Bool) :
    befugnisGeneralprokuratur g a w true b = befugnisGeneralprokuratur g a w false b := rfl

/-- Gegen Zwangsmaßnahmen und Beendigungsentscheidungen ist ohne Anregung des Rechtsschutzbeauftragten oder bei eingebrachtem Rechtsbehelf nichts geregelt. -/
theorem anregung_noetig_bei_zwangsmassnahmen (g : Angefochten) (w : Wertung) (n : Bool)
    (h : g = .durchfuehrungZwangsmassnahme ∨ g = .anordnungZwangsmassnahme ∨ g = .beendigungsentscheidungStaatsanwaltschaft) :
    befugnisGeneralprokuratur g .vonAmtsWegen w n true = .nichtGeregelt ∧
    befugnisGeneralprokuratur g .anregungRechtsschutzbeauftragter w n false = .nichtGeregelt := by
  rcases h with rfl | rfl | rfl <;> exact ⟨rfl, rfl⟩

/-- Die Rechtsbehelfe, mit denen eine Entscheidung angefochten werden kann. -/
inductive Rechtsbehelf where
  | nichtigkeitsbeschwerde
  | berufung
  | nichtigkeitsbeschwerdeWahrungGesetzes
  deriving DecidableEq, Repr

/-- RS0130723: Eine Abweichung des verkündeten Urteils von der Beschlussfassung des Schöffengerichts kann nur mit Nichtigkeitsbeschwerde zur Wahrung des Gesetzes
    bekämpft werden: Sie ist es (besteht), andere Rechtsbehelfe sind ausgeschlossen.
    * Rechtsprechung zu § 23; ein Rechtssatz über den Anwendungsbereich dieses Rechtsbehelfs. -/
def abweichungVonBeschlussfassung (r : Rechtsbehelf) : Ausgang :=
  match r with
  | .nichtigkeitsbeschwerdeWahrungGesetzes => .besteht
  | _ => .ausgeschlossen

/-- Nur die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes. -/
theorem abweichung_nur_wahrung_gesetzes :
    abweichungVonBeschlussfassung .nichtigkeitsbeschwerdeWahrungGesetzes = .besteht ∧
    abweichungVonBeschlussfassung .nichtigkeitsbeschwerde = .ausgeschlossen ∧ abweichungVonBeschlussfassung .berufung = .ausgeschlossen := by
  decide

/-- RS0134051: Eine Ermessensentscheidung über Geldbeträge ist der Anfechtung nur zugänglich, soweit Ermessensschranken überschritten wurden oder das Ermessen
    willkürlich gebraucht wurde. Trifft keines zu, ist die Anfechtung ausgeschlossen; trifft eines zu, folgt daraus allein nichts (nicht geregelt: die
    Gesetzwidrigkeit nach `gesetzwidrig` kommt hinzu).
    * Rechtsprechung zu § 23. -/
def ermessensentscheidungAnfechtbar (schrankenUeberschritten willkuerlich : Bool) : Ausgang :=
  if schrankenUeberschritten || willkuerlich then .nichtGeregelt else .ausgeschlossen

/-- Beispiele zu RS0134051. -/
theorem ermessen_wahrung_beispiele :
    ermessensentscheidungAnfechtbar false false = .ausgeschlossen ∧ ermessensentscheidungAnfechtbar true false = .nichtGeregelt ∧
    ermessensentscheidungAnfechtbar false true = .nichtGeregelt := by
  decide

/-- § 23 Abs 2 Satz 1: Die Staatsanwaltschaften haben Fälle, in denen sie eine Beschwerde für erforderlich halten, von Amts wegen den Oberstaatsanwaltschaften
    vorzulegen; diese entscheiden, ob die Fälle an die Generalprokuratur weiterzuleiten sind. Hält die Staatsanwaltschaft sie für erforderlich, besteht die Pflicht
    zur Vorlage; sonst sagt der Satz nichts (nicht geregelt). Über die Weiterleitung entscheidet die Oberstaatsanwaltschaft, keine andere Stelle.
    * @key p23/abs2/satz1 -/
def vorlagepflicht (staHaeltBeschwerdeFuerErforderlich : Bool) : Ausgang :=
  if staHaeltBeschwerdeFuerErforderlich then .besteht else .nichtGeregelt

/-- Wer über die Weiterleitung an die Generalprokuratur entscheidet: die Oberstaatsanwaltschaft; für andere Stellen sagt Satz 1 nichts. -/
def entscheidetUeberWeiterleitung (s : Stelle) : Ausgang :=
  match s with
  | .oberstaatsanwaltschaft => .besteht
  | _ => .nichtGeregelt

/-- Beispiele zur Vorlage. -/
theorem vorlage_wahrung_beispiele :
    vorlagepflicht true = .besteht ∧ vorlagepflicht false = .nichtGeregelt ∧
    entscheidetUeberWeiterleitung .oberstaatsanwaltschaft = .besteht ∧ entscheidetUeberWeiterleitung .staatsanwaltschaft = .nichtGeregelt ∧
    entscheidetUeberWeiterleitung .generalprokuratur = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.Wahrung
