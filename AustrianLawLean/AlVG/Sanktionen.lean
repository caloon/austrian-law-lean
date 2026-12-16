import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Sanktionen beim Arbeitslosengeld: Anspruchsverlust, Sperre, Streik (Art. 2 §§ 10, 11 und 13 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 10 (`NOR40144543`), Art. 2 § 11 (`NOR40095433`), Art. 2 § 13 (`NOR12098175`).

Dieses Modul bildet die Folgen von Pflichtverletzungen und Beendigungen ab: den Verlust des Anspruchs bei Weigerung oder mangelnden Bemühungen (§ 10) mit Mindestdauer 6 bis 8 Wochen, die vierwöchige Sperre bei Selbstkündigung und Verschulden (§ 11) und den Ausschluss bei Streik und Abwehraussperrung (§ 13). Ob eine Beschäftigung zumutbar ist, beurteilt `AlVG.Zumutbarkeit`; die Berücksichtigungswürdigkeit für die Nachsicht ist eine `Wertung`. Der Beginn des Verlusts ist nicht modelliert (nur die Dauer).

Zitate:
* **Art. 2 § 10 AlVG:**
  * § 10 Abs 1 Satz 1: „Wenn die arbeitslose Person“
  * § 10 Abs 1 Z 1: „sich weigert, eine ihr von der regionalen Geschäftsstelle oder einen vom Arbeitsmarktservice beauftragten, die Arbeitsvermittlung im Einklang mit den Vorschriften der §§ 2 bis 7 AMFG durchführenden Dienstleister zugewiesene zumutbare Beschäftigung anzunehmen oder die Annahme einer solchen Beschäftigung vereitelt, oder“
  * § 10 Abs 1 Z 2: „sich ohne wichtigen Grund weigert, einem Auftrag zur Nach(Um)schulung zu entsprechen oder durch ihr Verschulden den Erfolg der Nach(Um)schulung vereitelt, oder“
  * § 10 Abs 1 Z 3: „ohne wichtigen Grund die Teilnahme an einer Maßnahme zur Wiedereingliederung in den Arbeitsmarkt verweigert oder den Erfolg der Maßnahme vereitelt, oder“
  * § 10 Abs 1 Z 4: „auf Aufforderung durch die regionale Geschäftsstelle nicht bereit oder in der Lage ist, ausreichende Anstrengungen zur Erlangung einer Beschäftigung nachzuweisen,“
  * § 10 Abs 1 Schlussteil Satz 1: „so verliert sie für die Dauer der Weigerung, mindestens jedoch für die Dauer der auf die Pflichtverletzung gemäß Z 1 bis 4 folgenden sechs Wochen, den Anspruch auf Arbeitslosengeld.“
  * § 10 Abs 1 Schlussteil Satz 2: „Die Mindestdauer des Anspruchsverlustes erhöht sich mit jeder weiteren Pflichtverletzung gemäß Z 1 bis 4 um weitere zwei Wochen auf acht Wochen.“
  * § 10 Abs 1 Schlussteil Satz 3: „Die Erhöhung der Mindestdauer des Anspruchsverlustes gilt jeweils bis zum Erwerb einer neuen Anwartschaft.“
  * § 10 Abs 1 Schlussteil Satz 4: „Die Zeiten des Anspruchsverlustes verlängern sich um die in ihnen liegenden Zeiträume, während derer Krankengeld bezogen wurde.“
  * § 10 Abs 2: „Hat sich die arbeitslose Person auf einen durch unwahre Angaben über Umfang und Ausmaß von Teilzeitbeschäftigungen begründeten besonderen Entgeltschutz nach Teilzeitbeschäftigungen berufen, so erhöht sich die Mindestdauer des Anspruchsverlustes nach Abs. 1 um weitere zwei Wochen.“
  * § 10 Abs 3: „Der Verlust des Anspruches gemäß Abs. 1 ist in berücksichtigungswürdigen Fällen wie zB bei Aufnahme einer anderen Beschäftigung nach Anhörung des Regionalbeirates ganz oder teilweise nachzusehen.“
  * § 10 Abs 4: „Wer, ohne dadurch den Erfolg der Schulungsmaßnahme zu gefährden, tageweise nicht an einer Schulungsmaßnahme teilnimmt, verliert den Anspruch auf Arbeitslosengeld für Tage des Fernbleibens, außer wenn dieses durch zwingende Gründe gerechtfertigt ist.“
* **Art. 2 § 11 AlVG:**
  * § 11 Abs 1 Satz 1: „Arbeitslose, deren Dienstverhältnis in Folge eigenen Verschuldens beendet worden ist oder die ihr Dienstverhältnis freiwillig gelöst haben, erhalten für die Dauer von vier Wochen, gerechnet vom Tage der Beendigung des Dienstverhältnisses an, kein Arbeitslosengeld.“
  * § 11 Abs 1 Satz 2: „Dies gilt auch für gemäß § 3 versicherte Personen, deren Erwerbstätigkeit in Folge eigenen Verschuldens oder freiwillig beendet worden ist.“
  * § 11 Abs 2: „Der Ausschluss vom Bezug des Arbeitslosengeldes ist in berücksichtigungswürdigen Fällen, wie zB wegen Aufnahme einer anderen Beschäftigung, freiwilliger Beendigung eines Dienstverhältnisses oder einer Erwerbstätigkeit aus zwingenden gesundheitlichen Gründen oder Einstellung der Erwerbstätigkeit wegen drohender Überschuldung oder Zahlungsunfähigkeit oder bei Saisonabhängigkeit wegen Saisonende, nach Anhörung des Regionalbeirates ganz oder teilweise nachzusehen.“
* **Art. 2 § 13 AlVG:**
  * § 13: „Wenn die Arbeitslosigkeit die unmittelbare Folge eines durch Streik verursachten Betriebsstillstandes ist, gebührt während dessen Dauer kein Arbeitslosengeld; das gleiche gilt für den Fall einer Aussperrung in einem Betrieb, sofern sie als Abwehrmaßnahme gegen einen Teilstreik, eine passive Resistenz oder eine sonstige die Fortführung der Arbeiten in diesem Betrieb vereitelnde Kampfmaßnahmen erfolgt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §10“, „AlVG §11“, „AlVG §13“ (der Vorschlag des Vorbereitungswerkzeugs fand nichts und wurde ersetzt): § 10 (1 Treffer), § 11 und § 13 (je 0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet). Nicht abgefragt: VwGH und VfGH (zu § 10 wäre die VwGH-Rechtsprechung die wichtigere Quelle).
* **RS0128211** (`ECLI:AT:OGH0002:2012:RS0128211`, 10ObS85/12s; 10ObS56/13b; 10ObS10/14i; 2014-02-25), zu §§ 9, 10: »Das Bestehen einer Sanktionsmöglichkeit iSd §§ 9, 10 AlVG ist als ausschlaggebendes Moment für das Bestehen des Unfallversicherungsschutzes gemäß § 176 Abs 1 Z 8 ASVG anzusehen. Da aber die Rechtmäßigkeit der Verhängung einer Sanktion erst im Nachhinein beurteilt wird, kommt es für das Bestehen des Unfallversicherungsschutzes darauf an, ob der Arbeitslose im konkreten Fall vom AMS unter Sanktionsandrohung verpflichtet wurde, sich um eine konkrete Stelle zu bewerben bzw eine bestimmte Zahl an Bewerbungen nachzuweisen (und nicht darauf, ob die Weigerung des Arbeitslosen tatsächlich sanktionierbar wäre).« Der Rechtssatz betrifft den Unfallversicherungsschutz; für die Dauer des Verlusts oder die Sperre sagt er nichts (gelesen, nicht modelliert).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 10 Abs 1 Schlussteil Satz 2: „um weitere zwei Wochen auf acht Wochen“. Das Modell liest es so, dass die Mindestdauer bei der ersten Pflichtverletzung sechs, bei jeder weiteren acht Wochen beträgt (`Sanktionen.mindestdauer_beispiele`); Satz 3 begrenzt die Erhöhung auf die Zeit bis zum Erwerb einer neuen Anwartschaft (Zählung der Pflichtverletzungen seitdem ist Eingabe).
* § 10 Abs 2: Die zusätzlichen zwei Wochen kommen auf die Mindestdauer nach Abs 1, auch auf die erhöhte (also bis zu zehn Wochen).
* § 11 Abs 1: „gerechnet vom Tage der Beendigung des Dienstverhältnisses an“: Der Tag der Beendigung zählt mit; die Sperre endet am 28. Tag (`Sanktionen.sperrfrist_beispiele`).
* § 10 Abs 3 und § 11 Abs 2: Die Nachsicht ist zwingend („ist … nachzusehen“), ihr Ausmaß („ganz oder teilweise“) legt der Text nicht fest; das Modell nimmt das Ausmaß als Eingabe.

## Befunde

* **Mindestdauer 6, dann 8 Wochen, plus 2 bei unwahren Angaben (`Sanktionen.mindestdauer_beispiele`, `Sanktionen.mindestdauer_monoton`, `Sanktionen.mindestdauer_sechs_oder_acht`).**
* **Der Verlust ist nie kürzer als die Mindestdauer und verlängert sich um Krankengeld (`Sanktionen.verlust_beispiele`, `Sanktionen.verlust_mindestens`).**
* **Nachsicht (`Sanktionen.nachsicht_beispiele`, `Sanktionen.nachsicht_nie_mehr`, `Sanktionen.sperre_nachsicht_beispiele`).**
* **Fernbleiben von der Schulung (`Sanktionen.fernbleiben_beispiele`).**
* **Sperre von 28 Tagen mit beidseitigen Grenzfällen (`Sanktionen.sperrfrist_beispiele`, `Sanktionen.sperrfrist_ueber_monatsende`).**
* **Streik: andere Aussperrungen sind nicht geregelt, nicht „es gebührt“ (`Sanktionen.streik_beispiele`).**

**Annahmen:** (1) Die Zahl der Pflichtverletzungen zählt seit dem Erwerb der letzten Anwartschaft. (2) Der Beginn der Sechs-Wochen-Frist (nach der Pflichtverletzung) ist nicht modelliert; das Modell rechnet nur die Dauer in Tagen. (3) Die Tage mit Krankengeldbezug im Zeitraum des Verlusts sind Eingabe. (4) Die Wertungen „zumutbare Beschäftigung“, „wichtiger Grund“ und „berücksichtigungswürdig“ sind nicht Teil des Moduls.

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen): 50 Mutanten, 43 gültig, 43 getötet, 0 überlebt, 7 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: sperrfristNachsicht (reicht nur an nachsicht weiter); gezielt von Hand mutiert (Argumente vertauscht, Nachsichtstage null): beide getötet.

## Nicht modelliert

Keine Stelle ist ausgenommen; alle Stellen sind einer Definition oder einem Satz zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 11, 13 AlVG | `mindestdauer_beispiele`, `mindestdauer_monoton`, `mindestdauer_sechs_oder_acht`, `verlust_beispiele`, `verlust_mindestens`, `nachsicht_beispiele`

namespace AustrianLawLean.AlVG.Sanktionen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 10: Verlust des Anspruchs -/

/-- Die Pflichtverletzungen des § 10 Abs 1 Z 1 bis 4.
    @key art2p10/abs1/satz1, art2p10/abs1/z1, art2p10/abs1/z2, art2p10/abs1/z3, art2p10/abs1/z4 -/
inductive Pflichtverletzung where
  /-- Z 1: Weigerung, eine zugewiesene zumutbare Beschäftigung anzunehmen, oder Vereitelung der Annahme. -/
  | beschaeftigungAblehnen
  /-- Z 2: Weigerung ohne wichtigen Grund, einem Auftrag zur Nach(Um)schulung zu entsprechen, oder Vereitelung des Erfolgs durch Verschulden. -/
  | schulungVerweigern
  /-- Z 3: Verweigerung der Teilnahme an einer Wiedereingliederungsmaßnahme ohne wichtigen Grund oder Vereitelung des Erfolgs. -/
  | wiedereingliederungVerweigern
  /-- Z 4: Auf Aufforderung nicht bereit oder in der Lage, ausreichende Anstrengungen zur Erlangung einer Beschäftigung nachzuweisen. -/
  | anstrengungenNichtNachweisen
  deriving DecidableEq, Repr

/-- Abs 1 Schlussteil Satz 1 und 2 und Abs 2: Die Mindestdauer des Anspruchsverlusts in Wochen. Bei der ersten Pflichtverletzung (seit dem
    Erwerb der Anwartschaft) sechs Wochen, mit jeder weiteren um zwei Wochen mehr, höchstens acht Wochen; hat sich die Person auf einen
    durch unwahre Angaben begründeten besonderen Entgeltschutz berufen, kommen weitere zwei Wochen hinzu. Ohne Pflichtverletzung (`0`)
    gibt es keinen Anspruchsverlust.
    @key art2p10/abs1/s1/satz1, art2p10/abs1/s1/satz2, art2p10/abs1/s1/satz3, art2p10/abs2 -/
def mindestdauerWochen (pflichtverletzungen : Nat) (unwahreAngabenEntgeltschutz : Bool) : Option Nat :=
  if pflichtverletzungen = 0 then none
  else some ((if pflichtverletzungen = 1 then 6 else 8) + (if unwahreAngabenEntgeltschutz then 2 else 0))

/-- Abs 1 Schlussteil Satz 1 und 4: Die Dauer des Anspruchsverlusts in Tagen: die Dauer der Weigerung, mindestens die Mindestdauer
    (in Wochen mal sieben), verlängert um die in ihr liegenden Tage des Krankengeldbezugs.
    @key art2p10/abs1/s1/satz4 -/
def verlustTage (mindestWochen weigerungsTage krankengeldTageImZeitraum : Nat) : Nat :=
  max weigerungsTage (7 * mindestWochen) + krankengeldTageImZeitraum

/-- Abs 3: Der Verlust ist in berücksichtigungswürdigen Fällen (wie bei Aufnahme einer anderen Beschäftigung) nach Anhörung des
    Regionalbeirates ganz oder teilweise nachzusehen. `nachsichtTage` ist das Ausmaß der Nachsicht (höchstens der Verlust); ob ein Fall
    berücksichtigungswürdig ist, ist die Wertung `berücksichtigungswürdig`. Bei `nein` gibt es keine Nachsicht, bei `offen` ist das Ergebnis offen.
    @key art2p10/abs3 -/
def nachsicht (verlust nachsichtTage : Nat) (beruecksichtigungswuerdig : Wertung) : Option Nat :=
  match beruecksichtigungswuerdig with
  | .ja => some (verlust - min verlust nachsichtTage)
  | .nein => some verlust
  | .offen => none

/-- Abs 4: Wer, ohne den Erfolg der Schulungsmaßnahme zu gefährden, tageweise nicht teilnimmt, verliert den Anspruch für die Tage des
    Fernbleibens, außer das Fernbleiben ist durch zwingende Gründe gerechtfertigt. Gefährdet das Fernbleiben den Erfolg, gilt nicht
    Abs 4, sondern Abs 1 Z 2 (hier: kein Verlust nach Abs 4).
    @key art2p10/abs4 -/
def fernbleibenVerlustTage (fernbleibenTage : Nat) (zwingendeGruende erfolgGefaehrdet : Bool) : Nat :=
  if zwingendeGruende || erfolgGefaehrdet then 0 else fernbleibenTage

/-! ## § 11: Beendigung des Dienstverhältnisses -/

/-- Abs 1: Wer ein Dienstverhältnis freiwillig gelöst hat oder dessen Dienstverhältnis infolge eigenen Verschuldens beendet wurde (oder
    die Erwerbstätigkeit nach § 3 so beendet hat), erhält vier Wochen, gerechnet vom Tag der Beendigung an (dieser Tag zählt mit), kein
    Arbeitslosengeld: der letzte Tag der Sperre ist der 28. Tag.
    @key art2p11/abs1/satz1, art2p11/abs1/satz2 -/
def sperrfristEnde (beendigung : Datum) : Datum := Datum.plusTage beendigung 27

/-- Ob ein Tag in die Sperre nach Abs 1 fällt (Beendigung freiwillig oder verschuldet vorausgesetzt). -/
def gesperrtNachParagraf11 (freiwilligOderVerschuldet : Bool) (beendigung tag : Datum) : Bool :=
  freiwilligOderVerschuldet && Datum.le beendigung tag && Datum.le tag (sperrfristEnde beendigung)

/-- Abs 2: Der Ausschluss ist in berücksichtigungswürdigen Fällen (etwa Aufnahme einer anderen Beschäftigung, Beendigung aus
    zwingenden gesundheitlichen Gründen, drohende Überschuldung, Saisonende) nach Anhörung des Regionalbeirates ganz oder teilweise
    nachzusehen. Ergebnis: die verbleibenden gesperrten Tage (`none`: offen, solange die Wertung offen ist).
    @key art2p11/abs2 -/
def sperrfristNachsicht (gesperrteTage nachsichtTage : Nat) (beruecksichtigungswuerdig : Wertung) : Option Nat :=
  nachsicht gesperrteTage nachsichtTage beruecksichtigungswuerdig

/-! ## § 13: Streik und Aussperrung -/

/-- Ursache der Arbeitslosigkeit, soweit § 13 sie unterscheidet. -/
inductive Ursache where
  /-- Unmittelbare Folge eines durch Streik verursachten Betriebsstillstandes. -/
  | streik
  /-- Aussperrung als Abwehrmaßnahme gegen einen Teilstreik, passive Resistenz oder sonstige die Fortführung der Arbeiten vereitelnde
      Kampfmaßnahmen. -/
  | aussperrungAlsAbwehr
  /-- Aussperrung, die keine solche Abwehrmaßnahme ist. -/
  | aussperrungSonst
  /-- Jede andere Ursache. -/
  | andere
  deriving DecidableEq, Repr

/-- § 13: Bei Streik und bei Aussperrung als Abwehrmaßnahme gebührt für die Dauer des Betriebsstillstandes kein Arbeitslosengeld
    (`some true`). Bei den übrigen Ursachen regelt § 13 nichts (`none`); das heißt nicht, dass Arbeitslosengeld gebührt.
    @key art2p13/t1 -/
def keinGeldImKampf (u : Ursache) : Option Bool :=
  match u with
  | .streik => some true
  | .aussperrungAlsAbwehr => some true
  | .aussperrungSonst => none
  | .andere => none

/-! ## Sätze -/

/-- Befund (Abs 1, beidseitig): Die Mindestdauer ist sechs Wochen, bei der zweiten Pflichtverletzung acht Wochen und bleibt dabei; die
    unwahre Angabe über den Entgeltschutz erhöht um zwei; ohne Pflichtverletzung gibt es keinen Verlust. -/
theorem mindestdauer_beispiele :
    mindestdauerWochen 0 false = none ∧ mindestdauerWochen 1 false = some 6 ∧ mindestdauerWochen 2 false = some 8 ∧
    mindestdauerWochen 5 false = some 8 ∧ mindestdauerWochen 1 true = some 8 ∧ mindestdauerWochen 2 true = some 10 := by
  decide

/-- Befund: Mit jeder weiteren Pflichtverletzung wird die Mindestdauer nie kürzer. -/
theorem mindestdauer_monoton (n m : Nat) (u : Bool) (h : n ≤ m) (hn : 1 ≤ n) :
    (mindestdauerWochen n u).getD 0 ≤ (mindestdauerWochen m u).getD 0 := by
  unfold mindestdauerWochen
  have : m ≠ 0 := by omega
  have : n ≠ 0 := by omega
  simp [*]
  split <;> split <;> omega

/-- Befund: Die Mindestdauer ist ohne die Zusatzwochen nach Abs 2 immer sechs oder acht Wochen. -/
theorem mindestdauer_sechs_oder_acht (n : Nat) (hn : 1 ≤ n) :
    mindestdauerWochen n false = some 6 ∨ mindestdauerWochen n false = some 8 := by
  unfold mindestdauerWochen
  have : n ≠ 0 := by omega
  simp [*]
  by_cases h1 : n = 1 <;> simp [h1]

/-- Befund (Schlussteil Satz 1 und 4): Die Dauer ist die der Weigerung, mindestens sechs Wochen (42 Tage), und verlängert sich um
    Krankengeldtage. -/
theorem verlust_beispiele :
    verlustTage 6 10 0 = 42 ∧ verlustTage 6 50 0 = 50 ∧ verlustTage 6 42 0 = 42 ∧ verlustTage 6 10 5 = 47 ∧
    verlustTage 8 0 0 = 56 := by
  decide

/-- Befund: Der Verlust ist nie kürzer als die Mindestdauer. -/
theorem verlust_mindestens (w t k : Nat) : 7 * w ≤ verlustTage w t k := by
  unfold verlustTage
  omega

/-- Befund (Abs 3): Die Nachsicht kürzt nie unter null, kann nicht mehr nachsehen als verloren ist; ohne Berücksichtigungswürdigkeit
    bleibt der Verlust; ist sie offen, ist auch das Ergebnis offen. -/
theorem nachsicht_beispiele :
    nachsicht 42 42 .ja = some 0 ∧ nachsicht 42 100 .ja = some 0 ∧ nachsicht 42 10 .ja = some 32 ∧
    nachsicht 42 42 .nein = some 42 ∧ nachsicht 42 42 .offen = none := by
  decide

/-- Befund: Die Nachsicht erhöht den Verlust nie. -/
theorem nachsicht_nie_mehr (v n : Nat) (w : Wertung) (h : nachsicht v n w ≠ none) : (nachsicht v n w).getD 0 ≤ v := by
  cases w <;> simp [nachsicht] at h ⊢ <;> omega

/-- Befund (Abs 4): Das Fernbleiben kostet den Anspruch für die Tage nur ohne zwingende Gründe und ohne Gefährdung des Erfolgs. -/
theorem fernbleiben_beispiele :
    fernbleibenVerlustTage 3 false false = 3 ∧ fernbleibenVerlustTage 3 true false = 0 ∧
    fernbleibenVerlustTage 3 false true = 0 ∧ fernbleibenVerlustTage 0 false false = 0 := by
  decide

/-- Befund (§ 11 Abs 1, beidseitig): Vier Wochen ab der Beendigung am 1. Jänner 2025 enden am 28. Jänner 2025; der 29. Jänner ist
    nicht mehr gesperrt, der Tag der Beendigung selbst schon; ohne freiwillige oder verschuldete Beendigung gibt es keine Sperre. -/
theorem sperrfrist_beispiele :
    sperrfristEnde ⟨2025, 1, 1⟩ = ⟨2025, 1, 28⟩ ∧
    gesperrtNachParagraf11 true ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ = true ∧
    gesperrtNachParagraf11 true ⟨2025, 1, 1⟩ ⟨2025, 1, 28⟩ = true ∧
    gesperrtNachParagraf11 true ⟨2025, 1, 1⟩ ⟨2025, 1, 29⟩ = false ∧
    gesperrtNachParagraf11 true ⟨2025, 1, 15⟩ ⟨2025, 1, 14⟩ = false ∧
    gesperrtNachParagraf11 false ⟨2025, 1, 1⟩ ⟨2025, 1, 10⟩ = false := by
  decide +kernel

/-- Befund: Die Sperre dauert genau 28 Tage (am Monatsende über den Monat hinaus). -/
theorem sperrfrist_ueber_monatsende :
    sperrfristEnde ⟨2025, 2, 10⟩ = ⟨2025, 3, 9⟩ ∧ sperrfristEnde ⟨2025, 12, 20⟩ = ⟨2026, 1, 16⟩ := by
  decide +kernel

/-- Befund (§ 11 Abs 2): Die Nachsicht kürzt die Sperre; bei offener Wertung bleibt das Ergebnis offen. -/
theorem sperre_nachsicht_beispiele :
    sperrfristNachsicht 28 28 .ja = some 0 ∧ sperrfristNachsicht 28 7 .ja = some 21 ∧
    sperrfristNachsicht 28 7 .nein = some 28 ∧ sperrfristNachsicht 28 7 .offen = none := by
  decide

/-- Befund (§ 13): Streik und Abwehraussperrung nehmen das Arbeitslosengeld; bei einer anderen Aussperrung und bei anderen Ursachen
    regelt § 13 nichts (nicht: es gebührt). -/
theorem streik_beispiele :
    keinGeldImKampf .streik = some true ∧ keinGeldImKampf .aussperrungAlsAbwehr = some true ∧
    keinGeldImKampf .aussperrungSonst = none ∧ keinGeldImKampf .andere = none := by
  decide

end AustrianLawLean.AlVG.Sanktionen
