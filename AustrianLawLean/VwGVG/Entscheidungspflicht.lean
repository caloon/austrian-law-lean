import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Entscheidungspflicht des Verwaltungsgerichts und Außerkrafttreten des Straferkenntnisses (§§ 34, 37, 43, 51 VwGVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGVG (Gesetzesnummer `20008255`): § 34 (`NOR40254644`), § 37 (`NOR40147950`), § 43 (`NOR40147956`), § 51 (`NOR40147964`).

Zitate:
* **§ 34 VwGVG:**
  * § 34 Abs 1 Satz 1: „Soweit durch Bundes- oder Landesgesetz nicht anderes bestimmt ist, ist das Verwaltungsgericht verpflichtet, über verfahrenseinleitende Anträge von Parteien und Beschwerden ohne unnötigen Aufschub, spätestens aber sechs Monate nach deren Einlangen zu entscheiden.“
  * § 34 Abs 1 Satz 2: „Im Verfahren über Beschwerden gemäß Art. 130 Abs. 1 B-VG beginnt die Entscheidungsfrist mit dem Einlangen der vorgelegten Beschwerde und in den Fällen des § 28 Abs. 7 mit Ablauf der vom Verwaltungsgericht gesetzten Frist.“
  * § 34 Abs 1 Satz 3: „Soweit sich in verbundenen Verfahren (§ 39 Abs. 2b AVG) aus den anzuwendenden Rechtsvorschriften unterschiedliche Entscheidungsfristen ergeben, ist die zuletzt ablaufende maßgeblich.“
  * § 34 Abs 2 Satz 1: „In die Frist werden nicht eingerechnet:“
  * § 34 Abs 2 Z 1: „die Zeit, während deren das Verfahren bis zur rechtskräftigen Entscheidung einer Vorfrage ausgesetzt ist;“
  * § 34 Abs 2 Z 2: „die Zeit eines Verfahrens vor dem Verwaltungsgerichtshof, vor dem Verfassungsgerichtshof oder vor dem Gerichtshof der Europäischen Union.“
  * § 34 Abs 3 Satz 1: „Das Verwaltungsgericht kann ein Verfahren über eine Beschwerde gemäß Art. 130 Abs. 1 Z 1 B-VG mit Beschluss aussetzen, wenn“
  * § 34 Abs 3 Z 1: „vom Verwaltungsgericht in einer erheblichen Anzahl von anhängigen oder in naher Zukunft zu erwartenden Verfahren eine Rechtsfrage zu lösen ist und gleichzeitig beim Verwaltungsgerichtshof ein Verfahren über eine Revision gegen ein Erkenntnis oder einen Beschluss eines Verwaltungsgerichtes anhängig ist, in welchem dieselbe Rechtsfrage zu lösen ist, und“
  * § 34 Abs 3 Z 2: „eine Rechtsprechung des Verwaltungsgerichtshofes zur Lösung dieser Rechtsfrage fehlt oder die zu lösende Rechtsfrage in der bisherigen Rechtsprechung des Verwaltungsgerichtshofes nicht einheitlich beantwortet wird.“
  * § 34 Abs 3 Schlussteil Satz 1: „Gleichzeitig hat das Verwaltungsgericht dem Verwaltungsgerichtshof das Aussetzen des Verfahrens unter Bezeichnung des beim Verwaltungsgerichtshof anhängigen Verfahrens mitzuteilen.“
  * § 34 Abs 3 Schlussteil Satz 2: „Eine solche Mitteilung hat zu entfallen, wenn das Verwaltungsgericht in der Mitteilung ein Verfahren vor dem Verwaltungsgerichtshof zu bezeichnen hätte, das es in einer früheren Mitteilung schon einmal bezeichnet hat.“
  * § 34 Abs 3 Schlussteil Satz 3: „Mit der Zustellung des Erkenntnisses oder Beschlusses des Verwaltungsgerichtshofes an das Verwaltungsgericht gemäß § 44 Abs. 2 des Verwaltungsgerichtshofgesetzes 1985 – VwGG, BGBl. Nr. 10/1985, ist das Verfahren fortzusetzen.“
  * § 34 Abs 3 Schlussteil Satz 4: „Das Verwaltungsgericht hat den Parteien die Fortsetzung des Verfahrens mitzuteilen.“
* **§ 37 VwGVG:**
  * § 37 Satz 1: „In die Frist zur Erhebung einer Säumnisbeschwerde werden auch nicht eingerechnet:“
  * § 37 Z 1: „die Zeit, während deren nach einer gesetzlichen Vorschrift die Verfolgung einer Verwaltungsübertretung nicht eingeleitet oder fortgesetzt werden kann;“
  * § 37 Z 2: „die Zeit, während deren wegen der Tat gegen den Täter ein Strafverfahren bei der Staatsanwaltschaft oder bei einem Gericht geführt wird.“
* **§ 43 VwGVG:**
  * § 43 Abs 1: „Sind seit dem Einlangen einer rechtzeitig eingebrachten und zulässigen Beschwerde des Beschuldigten gegen ein Straferkenntnis bei der Behörde 15 Monate vergangen, tritt es von Gesetzes wegen außer Kraft; das Verfahren ist einzustellen.“
  * § 43 Abs 2: „In die Frist gemäß Abs. 1 werden die Zeiten gemäß § 34 Abs. 2 und § 51 nicht eingerechnet.“
* **§ 51 VwGVG:**
  * § 51 Satz 1: „In die Frist gemäß § 34 Abs. 1 werden auch nicht eingerechnet:“
  * § 51 Z 1: „die Zeit, während deren nach einer gesetzlichen Vorschrift die Verfolgung nicht eingeleitet oder fortgesetzt werden kann;“
  * § 51 Z 2: „die Zeit, während deren wegen der Tat gegen den Täter ein Strafverfahren bei der Staatsanwaltschaft, bei einem Gericht oder bei einer Verwaltungsbehörde geführt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: Justiz am 15. Dezember 2026 (`ris.py judikatur "VwGVG §34"`, `"VwGVG §37"`, `"VwGVG §43"`, `"VwGVG §51"`, je 0 Treffer; das heißt
nur, dass unter diesen Normen nichts verzeichnet ist). VwGH am 15. Dezember 2026 (`ris.py judikatur "VwGVG §34" --gericht Vwgh --text`,
183 Treffer, und `"VwGVG §43"`, 75 Treffer, je die ersten zehn gelesen; zu § 37 und § 51 VwGVG nicht abgefragt). VfGH nicht abgefragt.
* **VwGH Fr 2026/02/0002 (ECLI:AT:VWGH:2026:FR2026020002.F01):** »Die Verjährungsfrist des § 43 Abs. 1 VwGVG 2014 ist als lex specialis zur Entscheidungsfrist des § 34 Abs. 1 VwGVG 2014 anzusehen« und, wird die Beschwerde vom Beschuldigten erhoben, hat das Verwaltungsgericht innerhalb von 15 Monaten zu entscheiden; die Frist werde mit dem Einlangen der Beschwerde bei der Verwaltungsbehörde ausgelöst, »die sechsmonatige Frist des § 34 VwGVG 2014 wird für diesen Fall verdrängt« (`monate_beispiele`, `beginn_beispiele`).
* **VwGH Fr 2014/01/0048 (ECLI:AT:VWGH:2014:FR2014010048.F04), zu § 34 Abs 1:** »Die sechsmonatige Entscheidungsfrist des § 34 Abs. 1 VwGVG gilt im verwaltungsgerichtlichen Strafverfahren nur in jenen Fällen, in denen nicht vom Beschuldigten Beschwerde erhoben wird, zB. im Falle der Erhebung einer Amtsbeschwerde zu Lasten des Beschuldigten sowie in einem Wiedereinsetzungs- oder Wiederaufnahmeverfahren.« (`monate_beispiele`)
* **VwGH Ra 2023/02/0159 (ECLI:AT:VWGH:2025:RA2023020159.L01):** »Für den Beginn des Fristenlaufs wird auf das Einlangen der Beschwerde bei der Behörde abgestellt« (zu § 43 Abs 1).
* **VwGH Ra 2023/12/0069 (ECLI:AT:VWGH:2024:RA2023120069.L01):** § 43 Abs 1 sei dahin auszulegen, dass ein verwaltungsbehördliches Straferkenntnis »außer Kraft tritt, wenn seit Einlangen der rechtzeitig und zulässig eingebrachten Beschwerde 15 Monate vergangen sind«; entscheidet das Verwaltungsgericht über ein danach als aufgehoben geltendes Straferkenntnis, belastet es sein Erkenntnis mit Rechtswidrigkeit des Inhaltes (`straferkenntnis43_beispiele`).
* **VwGH Ra 2023/12/0071 (ECLI:AT:VWGH:2024:RA2023120071.L01):** Der Hemmungstatbestand des § 43 Abs 2 mit dem Verweis auf § 34 Abs 2 »bezieht sich auf - vom VwG abzuwartende - (Zwischen-)verfahren vor dem VwGH, wie etwa solche nach § 38a VwGG«.
* **VwGH Ra 2022/11/0147 (ECLI:AT:VWGH:2024:RA2022110147.L01):** Die Entscheidungsfrist des § 43 »beginnt bei Aufhebung einer Entscheidung des Verwaltungsgerichtes durch den Verwaltungsgerichtshof neuerlich zu laufen«. Der Rechtssatz nennt den Tag des neuen Beginns nicht; das Modell rechnet nur den Lauf ab einem vom Aufrufer genannten Tag.
* **VwGH Ra 2025/02/0176 (ECLI:AT:VWGH:2025:RA2025020176.L04):** »Mit der Bewilligung der Wiedereinsetzung tritt der Zurückweisungsbeschluss des VwG außer Kraft und es beginnt die Frist des § 43 VwGVG neuerlich zu laufen«. Auch hier fehlt der Tag des neuen Beginns im Rechtssatz.
* **VwGH Fr 2026/04/0011 (ECLI:AT:VWGH:2026:FR2026040011.F02):** »Die Entscheidungspflicht des VwG wird (erst) mit dem Einlangen der Beschwerde ausgelöst.« Maßgeblich sei das tatsächliche Einlangen beim Verwaltungsgericht (zu § 34 Abs 1 Satz 2, `beginn_beispiele`).
* **VwGH Fr 2026/04/0011 (ECLI:AT:VWGH:2026:FR2026040011.F03):** Der Wortlaut des § 34 Abs 1 stehe einer Sichtweise nicht entgegen, dass in verfassungskonformer Interpretation ausnahmsweise »auch die Vorlage der Beschwerde durch jemand anderen als die Verwaltungsbehörde die Entscheidungsfrist des VwG auslösen kann«. Das Modell nimmt das Einlangen beim Verwaltungsgericht als Eingabe, wer vorgelegt hat, ist offen.
* **VwGH Fr 2026/04/0011 (ECLI:AT:VWGH:2026:FR2026040011.F01):** »Gemäß § 38 Abs. 1 VwGG kann ein Fristsetzungsantrag erst gestellt werden, wenn das VwG die Rechtssache nicht binnen sechs Monaten entschieden hat.« Der Fristsetzungsantrag selbst ist nicht modelliert.
* Gelesen und nicht übernommen: Fr 2024/02/0006 (zwei Rechtssätze; Wiederholung des Stammrechtssatzes zum Neubeginn nach Aufhebung durch den VwGH und Pflicht zur Beachtung der Entscheidungspflicht auch gegenüber der belangten Behörde), Ra 2026/09/0034 (L07: Vorlage durch die Behörde in angemessener Zeit), Ra 2024/12/0096 (maßgebliche Sach- und Rechtslage bei Verletzung der Entscheidungspflicht) und Ra 2022/04/0026 (verspäteter Fortsetzungsantrag nach landesrechtlicher Vorschrift): keine Rechenregel, die das Modell nicht schon trägt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 37 Z 2 rechnet die Zeit eines Strafverfahrens „bei der Staatsanwaltschaft oder bei einem Gericht“ nicht in die Säumnisfrist ein; § 51 Z 2 nennt für die Entscheidungsfrist des Verwaltungsgerichts zusätzlich das Strafverfahren „bei einer Verwaltungsbehörde“. Ob der Unterschied gewollt ist, sagt der Text nicht; das Modell führt beide Tatbestände getrennt (`Hemmzeiten`, `tageSaeumnisStrafsachen`, `tageStrafsachen`).
* § 34 Abs 1 Satz 2 lässt die Frist des Verwaltungsgerichts mit dem Einlangen der vorgelegten Beschwerde (beim Verwaltungsgericht) beginnen; § 43 Abs 1 rechnet die 15 Monate seit dem Einlangen der Beschwerde bei der Behörde. Der Beginn liegt im Strafverfahren des Beschuldigten also früher; das Modell führt beide Beginne (`beginn`, `beginn43`).
* Die Verschiebung des Endes auf den nächsten Werktag nach § 33 Abs 2 AVG (über § 17 VwGVG) wendet das Modell auch auf die 15 Monate des § 43 an (`abgelaufen43`, Beispiel: 1. 5. 2027 wird 3. 5. 2027). Die Rechtsprechung dazu (VwGH Fr 2025/20/0024, siehe `VwGVG/Beschwerde.lean`) trägt das für die Entscheidungsfrist nach § 34; für das Außerkrafttreten nach § 43 ist es eine Analogie (Lesart), die den letzten Tag der Frist ändert. Eine Rechtsprechungsstelle zu § 43 selbst wurde nicht gelesen.
* § 34 Abs 2 spricht von der Zeit, „während deren das Verfahren bis zur rechtskräftigen Entscheidung einer Vorfrage ausgesetzt ist“ und von der Zeit eines Verfahrens vor den Gerichtshöfen. Ob die Aussetzung nach Abs 3 (Revision beim Verwaltungsgerichtshof über dieselbe Rechtsfrage) hemmt, sagt der Text nicht; der Rechtssatz Ra 2023/12/0071 (L01) nennt Verfahren nach § 38a VwGG als Zwischenverfahren des Verwaltungsgerichtshofs, das nicht eingerechnet wird. Das Modell nimmt die Tage der Hemmung als Eingabe.
* Überschneiden sich Hemmzeiten (etwa Aussetzung und Strafverfahren), zählt der Text sie nicht doppelt; das Modell addiert die Tage der Eingabe und setzt voraus, dass der Aufrufer sie überschneidungsfrei angibt.
* Die Fristrechnung (Tag des Einlangens nicht mitgerechnet, Verschiebung bei freiem Endtag nach § 33 Abs 2 AVG über § 17 VwGVG) folgt `VwGVG/Beschwerde.lean` (`entscheidungsfristEnde`) und `AVG/Entscheidungsfrist.lean`.
* § 34 Abs 1 Satz 3 verweist für verbundene Verfahren auf § 39 Abs 2b AVG; das Modell nimmt die Fristenden der Verfahren als Eingabe (`massgeblicheFrist`).
* § 34 Abs 3 Schlussteil Satz 3 lässt das Verfahren „mit der Zustellung“ des Erkenntnisses des Verwaltungsgerichtshofs fortsetzen; das Modell liest den Tag der Zustellung als ersten Tag der Fortsetzung (`verfahrenAusgesetzt_grenzen`).

## Befunde

* **Sechs Monate, bei Strafsachen des Beschuldigten fünfzehn (`monate_beispiele`):** Regelfrist § 34 Abs 1: sechs Monate, soweit nicht anderes bestimmt ist; die 15 Monate des § 43 gelten für die Beschwerde des Beschuldigten gegen ein Straferkenntnis und verdrängen die sechs (VwGH Fr 2026/02/0002).
* **Hemmung (`tage_strafsachen_beispiele`, `saeumnis_nie_mehr_als_entscheidung`):** In Verwaltungsstrafsachen zählen zusätzlich die Zeiten nach § 51 (Verfolgung nicht möglich, Strafverfahren) nicht mit; für die Säumnisfrist der Behörde nach § 37 gilt Z 2 enger (ohne Strafverfahren vor der Verwaltungsbehörde).
* **Fristende (`ende_beispiele`, `ende_nie_vor_rechnerischem_ende`):** Das Ende ist der rechnerische Tag plus nicht eingerechnete Tage, bei freiem Endtag nach § 33 Abs 2 AVG verschoben; nie früher als rechnerisch.
* **Beginn (`beginn_beispiele`):** Bei einer Beschwerde mit dem Einlangen beim Verwaltungsgericht, nach einer Fristsetzung nach § 28 Abs 7 mit Ablauf dieser Frist; bei einem Antrag mit dem Einlangen.
* **Verbundene Verfahren (`massgeblich_ist_die_letzte`):** Die zuletzt ablaufende Frist ist maßgeblich.
* **Außer Kraft treten (`straferkenntnis43_beispiele`, `straferkenntnis43_mono`):** Das Straferkenntnis tritt außer Kraft, wenn das Verwaltungsgericht die rechtzeitig und zulässig erhobene Beschwerde des Beschuldigten nicht binnen 15 Monaten seit Einlangen bei der Behörde (ohne die nicht eingerechneten Zeiten) erledigt; eine Erledigung am letzten Tag der Frist genügt, am Tag danach nicht. Ist die Zulässigkeit offen, bleibt es offen.
* **Aussetzung (`aussetzung_beispiele`, `aussetzung_mono`):** Nur bei Beschwerden gegen Bescheide; alle vier Merkmale (erhebliche Anzahl, dieselbe Rechtsfrage beim VwGH, Rechtsprechung fehlt oder uneinheitlich) müssen zusammentreffen, ein feststehend fehlendes schlägt offene. Für andere Beschwerdearten sagt § 34 Abs 3 nichts (`offen`).

**Annahmen:**
* Alle Zeiten sind ganze Tage (`AVG.Fristen`); der Kalender (`kalender2026`) ist der Beispielkalender dieses Projekts, in der Anwendung Parameter des Aufrufers.
* Wer die Beschwerde vorgelegt hat und ob sie rechtzeitig und zulässig ist, ist Eingabe des Aufrufers (`Beschwerde.zulaessigkeit`, Wertung); der Beginn des Laufs nach Aufhebung durch den Verwaltungsgerichtshof oder Wiedereinsetzung wird als neuer Beginn von außen gegeben.
* Eine Fristüberschreitung heißt hier „säumig“ (Tag nach dem Ende); die Rechtsfolgen (Fristsetzungsantrag an den Verwaltungsgerichtshof nach § 38 VwGG, Art 133 Abs 7 B-VG) sind nicht modelliert.

## Nicht modelliert

* @nicht-modelliert p34/abs3/s1/satz1: Pflicht des Verwaltungsgerichts, dem Verwaltungsgerichtshof das Aussetzen mitzuteilen; Inhalt ist die Bezeichnung des beim Verwaltungsgerichtshof anhängigen Verfahrens, nur der Entfall nach Satz 2 ist prüfbar (`mitteilungErforderlich`).
* @nicht-modelliert p34/abs3/s1/satz4: Pflicht, den Parteien die Fortsetzung mitzuteilen; der Text nennt weder Frist noch Rechtsfolge einer Versäumnis.
* Fristsetzungsantrag (§ 38 VwGG, Art 133 Abs 7 B-VG), Entscheidungspflicht bei Anträgen außerhalb der Beschwerde im Einzelnen, Beginn der Frist nach Aufhebung durch den Verwaltungsgerichtshof oder nach Wiedereinsetzung (die Rechtssätze nennen den Tag nicht).

## Mutationstest

Lauf mit `tools/mutiere.py` (`-j 4`): 56 Mutanten, 45 gültig, 45 getötet, 0 überlebt, 11 ungültig.
* Sätze ohne brechenden Mutanten: `le_foldl_max`, `mem_le_foldl_max` und `foldl_max_mem` sind Hilfssätze über `List.foldl max` (Beweisbausteine für `massgeblich_ist_die_letzte`) und keine Aussagen über eine Definition mit Mutanten; `beginn_beispiele` hat im Lauf keinen brechenden Mutanten, weil die Definition `beginn` keinen gültigen Mutanten hat (siehe nächste Zeile); die Beispiele prüfen sie trotzdem an beiden Konstruktoren.
* Definitionen ohne gültigen Mutanten: `beginn` und `beginn43` sind einzeilige Fallunterscheidungen, deren Mutanten (andere Konstruktoren, Vertauschungen) nicht übersetzen oder gleich sind; die Beispiele in `beginn_beispiele` und `monate_beispiele` prüfen die Werte unmittelbar.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34, 37, 43, 51 VwGVG | `tage_strafsachen_beispiele`, `saeumnis_nie_mehr_als_entscheidung`, `monate_beispiele`, `beginn_beispiele`

namespace AustrianLawLean.VwGVG.Entscheidungspflicht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VwGVG.Beschwerde (Art Zulaessigkeit entscheidungsfristEnde)

/-! ## Hemmzeiten: § 34 Abs 2, § 37, § 51 VwGVG -/

/-- Die Tage, die nicht in die Frist eingerechnet werden, nach ihren Gründen getrennt (Tage, nicht Zeiträume; der Aufrufer gibt sie
    überschneidungsfrei an). Quellen: § 34 Abs 2 Z 1 und Z 2, § 51 Z 1 und Z 2, § 37 Z 1 und Z 2 VwGVG. -/
structure Hemmzeiten where
  /-- Die Zeit, während deren das Verfahren bis zur rechtskräftigen Entscheidung einer Vorfrage ausgesetzt ist. -/
  vorfrage : Nat
  /-- Die Zeit eines Verfahrens vor dem Verwaltungsgerichtshof, vor dem Verfassungsgerichtshof oder vor dem Gerichtshof der Europäischen
      Union. -/
  hoechstgerichte : Nat
  /-- Die Zeit, während deren nach einer gesetzlichen Vorschrift die Verfolgung nicht eingeleitet oder fortgesetzt werden kann. -/
  verfolgungGesperrt : Nat
  /-- Die Zeit, während deren wegen der Tat gegen den Täter ein Strafverfahren bei der Staatsanwaltschaft oder bei einem Gericht geführt
      wird. -/
  strafverfahrenStaatsanwaltschaftGericht : Nat
  /-- Die Zeit, während deren wegen der Tat gegen den Täter ein Strafverfahren bei einer Verwaltungsbehörde geführt wird (nur § 51 Z 2). -/
  strafverfahrenVerwaltungsbehoerde : Nat
  deriving DecidableEq, Repr

/-- § 34 Abs 2 Satz 1, Z 1 und Z 2 VwGVG: In die Frist werden nicht eingerechnet die Aussetzung wegen einer Vorfrage und die Zeit eines
    Verfahrens vor den Gerichtshöfen.
    @key p34/abs2/satz1
    @key p34/abs2/z1
    @key p34/abs2/z2 -/
def tageAllgemein (h : Hemmzeiten) : Nat := h.vorfrage + h.hoechstgerichte

/-- § 51 Satz 1, Z 1 und Z 2 VwGVG: In Verwaltungsstrafsachen werden in die Frist nach § 34 Abs 1 auch nicht eingerechnet die Zeit der
    gesperrten Verfolgung und die Zeit eines Strafverfahrens bei der Staatsanwaltschaft, bei einem Gericht oder bei einer
    Verwaltungsbehörde. Dieselbe Hemmung gilt nach § 43 Abs 2 für die Frist des Außerkrafttretens.
    @key p51/t1/satz1
    @key p51/z1
    @key p51/z2 -/
def tageStrafsachen (h : Hemmzeiten) : Nat :=
  tageAllgemein h + h.verfolgungGesperrt + h.strafverfahrenStaatsanwaltschaftGericht + h.strafverfahrenVerwaltungsbehoerde

/-- § 37 Satz 1, Z 1 und Z 2 VwGVG: In die Frist zur Erhebung einer Säumnisbeschwerde werden in Verwaltungsstrafsachen (zusätzlich zu § 8
    Abs 2) auch nicht eingerechnet die Zeit der gesperrten Verfolgung und die Zeit eines Strafverfahrens bei der Staatsanwaltschaft oder bei
    einem Gericht (nicht: bei einer Verwaltungsbehörde).
    @key p37/t1/satz1
    @key p37/z1
    @key p37/z2 -/
def tageSaeumnisStrafsachen (h : Hemmzeiten) : Nat :=
  tageAllgemein h + h.verfolgungGesperrt + h.strafverfahrenStaatsanwaltschaftGericht

/-- **Satz (beidseitig):** Jede Hemmzeit zählt (Allgemeinfall, Strafsache, Säumnisfrist); das Strafverfahren vor der Verwaltungsbehörde zählt
    nur bei § 51, nicht bei § 37. -/
theorem tage_strafsachen_beispiele :
    tageAllgemein ⟨3, 5, 7, 11, 13⟩ = 8 ∧ tageStrafsachen ⟨3, 5, 7, 11, 13⟩ = 39 ∧ tageSaeumnisStrafsachen ⟨3, 5, 7, 11, 13⟩ = 26 ∧
    tageStrafsachen ⟨0, 0, 0, 0, 1⟩ = 1 ∧ tageSaeumnisStrafsachen ⟨0, 0, 0, 0, 1⟩ = 0 ∧
    tageStrafsachen ⟨0, 0, 0, 1, 0⟩ = 1 ∧ tageSaeumnisStrafsachen ⟨0, 0, 0, 1, 0⟩ = 1 ∧
    tageStrafsachen ⟨0, 0, 1, 0, 0⟩ = 1 ∧ tageSaeumnisStrafsachen ⟨0, 0, 1, 0, 0⟩ = 1 ∧
    tageStrafsachen ⟨0, 1, 0, 0, 0⟩ = 1 ∧ tageStrafsachen ⟨1, 0, 0, 0, 0⟩ = 1 ∧
    tageSaeumnisStrafsachen ⟨0, 1, 0, 0, 0⟩ = 1 ∧ tageSaeumnisStrafsachen ⟨1, 0, 0, 0, 0⟩ = 1 := by
  decide

/-- **Satz:** Die Säumnisfrist der Behörde hemmt nie mehr Tage als die Entscheidungsfrist des Verwaltungsgerichts; der Unterschied ist genau
    das Strafverfahren vor der Verwaltungsbehörde. -/
theorem saeumnis_nie_mehr_als_entscheidung (h : Hemmzeiten) :
    tageSaeumnisStrafsachen h ≤ tageStrafsachen h ∧ tageStrafsachen h = tageSaeumnisStrafsachen h + h.strafverfahrenVerwaltungsbehoerde ∧
    tageAllgemein h ≤ tageSaeumnisStrafsachen h := by
  unfold tageStrafsachen tageSaeumnisStrafsachen
  omega

/-! ## § 34 Abs 1 VwGVG: Frist und Beginn -/

/-- § 34 Abs 1 Satz 1 VwGVG: Die Frist beträgt sechs Monate, soweit durch Bundes- oder Landesgesetz nicht anderes bestimmt ist
    (`abweichend`). Gilt § 43 (Beschwerde des Beschuldigten gegen ein Straferkenntnis), beträgt sie 15 Monate und verdrängt die
    sechsmonatige (VwGH Fr 2026/02/0002).
    @key p34/abs1/satz1
    @key p43/abs1 -/
def monate (vomBeschuldigtenGegenStraferkenntnis : Bool) (abweichend : Option Nat) : Nat :=
  if vomBeschuldigtenGegenStraferkenntnis then 15 else abweichend.getD 6

/-- **Satz (Beispiele, beidseitig; VwGH Fr 2026/02/0002):** Regelfrist sechs Monate; eine gesetzlich andere Frist geht vor (zwölf, vier);
    für die Beschwerde des Beschuldigten gegen ein Straferkenntnis gilt 15, auch gegen eine abweichende Frist. -/
theorem monate_beispiele :
    monate false none = 6 ∧ monate false (some 12) = 12 ∧ monate false (some 4) = 4 ∧
    monate true none = 15 ∧ monate true (some 12) = 15 := by
  decide

/-- Was die Entscheidungsfrist auslöst. -/
inductive Gegenstand where
  /-- Eine Beschwerde nach Art 130 Abs 1 B-VG (Satz 2: Einlangen der vorgelegten Beschwerde). -/
  | beschwerde
  /-- Ein verfahrenseinleitender Antrag einer Partei (Satz 1: Einlangen). -/
  | antrag
  deriving DecidableEq, Repr

/-- § 34 Abs 1 Satz 1 und 2 VwGVG: Beginn der Entscheidungsfrist. Bei Beschwerden: das Einlangen der vorgelegten Beschwerde beim
    Verwaltungsgericht, in den Fällen des § 28 Abs 7 der Ablauf der vom Verwaltungsgericht gesetzten Frist (`ablauf28Abs7`); bei
    verfahrenseinleitenden Anträgen: das Einlangen.
    @key p34/abs1/satz2 -/
def beginn (g : Gegenstand) (einlangenVerwaltungsgericht : Datum) (ablauf28Abs7 : Option Datum) : Datum :=
  match g, ablauf28Abs7 with
  | .beschwerde, some a => a
  | _, _ => einlangenVerwaltungsgericht

/-- § 43 Abs 1 VwGVG: Die 15 Monate laufen seit dem Einlangen der Beschwerde bei der Behörde (VwGH Ra 2023/02/0159, Fr 2026/02/0002). -/
def beginn43 (einlangenBehoerde : Datum) : Datum := einlangenBehoerde

/-- **Satz (Beispiele, alle Fälle):** Die Beschwerde langt am 1. 2. 2026 bei der Behörde, am 20. 2. 2026 vorgelegt beim Verwaltungsgericht ein;
    der Lauf nach § 34 beginnt am 20. 2., der nach § 43 am 1. 2.; ein Antrag zählt ab Einlangen; hat das Verwaltungsgericht nach § 28 Abs 7
    eine Frist gesetzt, die am 10. 3. 2026 abläuft, beginnt der Lauf der Beschwerde dann (der Antrag kennt diesen Fall nicht). -/
theorem beginn_beispiele :
    beginn .beschwerde ⟨2026, 2, 20⟩ none = ⟨2026, 2, 20⟩ ∧ beginn43 ⟨2026, 2, 1⟩ = ⟨2026, 2, 1⟩ ∧
    beginn .antrag ⟨2026, 2, 20⟩ none = ⟨2026, 2, 20⟩ ∧
    beginn .beschwerde ⟨2026, 2, 20⟩ (some ⟨2026, 3, 10⟩) = ⟨2026, 3, 10⟩ ∧
    beginn .antrag ⟨2026, 2, 20⟩ (some ⟨2026, 3, 10⟩) = ⟨2026, 2, 20⟩ := by
  decide

/-- Ende der Entscheidungsfrist des Verwaltungsgerichts nach § 34 Abs 1, mit den nicht eingerechneten Tagen (§ 34 Abs 2, in
    Strafsachen zusätzlich § 51) und der Verschiebung nach § 33 Abs 2 AVG (Analogie zu VwGH Fr 2025/20/0024, siehe
    `VwGVG/Beschwerde.lean`).
    @key p34/abs1/satz1 -/
def fristEnde (k : Kalender) (anfang : Datum) (monate : Nat) (nichtEingerechnet : Nat) : Tag :=
  entscheidungsfristEnde k anfang monate nichtEingerechnet

/-- **Satz (Beispiele, beidseitig):** Einlangen am 4. 12. 2026, sechs Monate: Freitag, 4. 6. 2027, ein Werktag, ohne Verschiebung;
    30 nicht eingerechnete Tage ergeben rechnerisch Sonntag, 4. 7. 2027, also Montag, 5. 7. 2027 (Verschiebung nach § 33 Abs 2 AVG);
    15 Monate ab 1. 2. 2026 ergeben Samstag, 1. 5. 2027 (zugleich Staatsfeiertag), also Montag, 3. 5. 2027; sechs Monate ab 1. 2. 2026
    ergeben Samstag, 1. 8. 2026, also Montag, 3. 8. 2026. -/
theorem ende_beispiele :
    fristEnde kalender2026 ⟨2026, 12, 4⟩ 6 0 = tagNr 2027 6 4 ∧
    fristEnde kalender2026 ⟨2026, 12, 4⟩ 6 30 = tagNr 2027 7 5 ∧
    fristEnde kalender2026 ⟨2026, 2, 1⟩ 15 0 = tagNr 2027 5 3 ∧
    fristEnde kalender2026 ⟨2026, 2, 1⟩ 6 0 = tagNr 2026 8 3 := by
  decide

/-- **Satz:** Das Ende liegt nie vor dem rechnerischen Ende plus den nicht eingerechneten Tagen. -/
theorem ende_nie_vor_rechnerischem_ende (k : Kalender) (anfang : Datum) (m n : Nat) :
    (plusMonate anfang m).toTag + n ≤ fristEnde k anfang m n := by
  unfold fristEnde entscheidungsfristEnde
  exact verschiebe_nie_frueher k maxVerschiebung _

/-- Das Verwaltungsgericht ist säumig, wenn es am Tag `heute` nach dem Ende der Frist noch nicht entschieden hat. -/
def saeumig (ende heute : Tag) (entschieden : Bool) : Bool := !entschieden && decide (ende < heute)

/-- **Satz (Grenzfälle, beidseitig):** Am Endtag ist es noch nicht säumig, am Tag danach schon; hat es entschieden, nie. -/
theorem saeumig_grenzen :
    saeumig (tagNr 2027 6 4) (tagNr 2027 6 4) false = false ∧ saeumig (tagNr 2027 6 4) (tagNr 2027 6 5) false = true ∧
    saeumig (tagNr 2027 6 4) (tagNr 2027 6 5) true = false := by
  decide

/-- § 34 Abs 1 Satz 3 VwGVG: Ergeben sich in verbundenen Verfahren aus den anzuwendenden Rechtsvorschriften unterschiedliche
    Entscheidungsfristen, ist die zuletzt ablaufende maßgeblich. `none`, wenn es kein Verfahren gibt.
    @key p34/abs1/satz3 -/
def massgeblicheFrist : List Tag → Option Tag
  | [] => none
  | e :: r => some (r.foldl max e)

/-- Hilfssatz: Der Anfangswert ist höchstens das Ergebnis des Maximums über die Liste. -/
theorem le_foldl_max (r : List Tag) (a : Tag) : a ≤ r.foldl max a := by
  induction r generalizing a with
  | nil => exact Nat.le_refl a
  | cons x r ih => exact Nat.le_trans (Nat.le_max_left a x) (ih (max a x))

/-- Hilfssatz: Jedes Element der Liste ist höchstens das Ergebnis des Maximums über die Liste. -/
theorem mem_le_foldl_max (r : List Tag) (a x : Tag) (hx : x ∈ r) : x ≤ r.foldl max a := by
  induction r generalizing a with
  | nil => cases hx
  | cons y r ih =>
    cases hx with
    | head => exact Nat.le_trans (Nat.le_max_right a x) (le_foldl_max r (max a x))
    | tail _ h => exact ih (max a y) h

/-- Hilfssatz: Das Maximum über die Liste ist der Anfangswert oder ein Element der Liste. -/
theorem foldl_max_mem (r : List Tag) (a : Tag) : r.foldl max a = a ∨ r.foldl max a ∈ r := by
  induction r generalizing a with
  | nil => exact Or.inl rfl
  | cons y r ih =>
    simp only [List.foldl_cons, List.mem_cons]
    rcases ih (max a y) with h | h
    · rw [h]
      by_cases hay : a ≤ y
      · rw [Nat.max_eq_right hay]
        exact Or.inr (Or.inl rfl)
      · rw [Nat.max_eq_left (Nat.le_of_not_le hay)]
        exact Or.inl rfl
    · exact Or.inr (Or.inr h)

/-- **Satz (die zuletzt ablaufende Frist ist maßgeblich):** Jede Frist eines verbundenen Verfahrens endet höchstens zum maßgeblichen Ende, und
    das maßgebliche Ende ist das Ende einer der Fristen. -/
theorem massgeblich_ist_die_letzte (enden : List Tag) (m : Tag) (h : massgeblicheFrist enden = some m) :
    (∀ e ∈ enden, e ≤ m) ∧ m ∈ enden := by
  cases enden with
  | nil => simp [massgeblicheFrist] at h
  | cons e r =>
    simp only [massgeblicheFrist, Option.some.injEq] at h
    subst h
    refine ⟨fun x hx => ?_, ?_⟩
    · cases hx with
      | head => exact le_foldl_max r _
      | tail _ h' => exact mem_le_foldl_max r e x h'
    · rcases foldl_max_mem r e with h1 | h1
      · rw [h1]
        exact List.mem_cons_self
      · exact List.mem_cons_of_mem _ h1

/-- **Satz (Beispiele, beidseitig):** Die Fristenden 3, 9 und 5 ergeben 9 (nicht das erste, nicht das letzte); ein einziges Verfahren ergibt
    sein Ende; kein Verfahren ergibt nichts. -/
theorem massgeblich_beispiele :
    massgeblicheFrist [3, 9, 5] = some 9 ∧ massgeblicheFrist [9, 3, 5] = some 9 ∧ massgeblicheFrist [3, 5, 9] = some 9 ∧
    massgeblicheFrist [7] = some 7 ∧ massgeblicheFrist [] = none := by
  decide

/-! ## § 34 Abs 3 VwGVG: Aussetzen wegen einer Rechtsfrage vor dem Verwaltungsgerichtshof -/

/-- § 34 Abs 3 Satz 1 und Z 1 und Z 2 VwGVG: Das Verwaltungsgericht kann ein Verfahren über eine Beschwerde gegen einen Bescheid
    (Art 130 Abs 1 Z 1 B-VG) aussetzen, wenn Z 1 in einer erheblichen Anzahl von Verfahren dieselbe Rechtsfrage zu lösen ist und beim
    Verwaltungsgerichtshof ein Revisionsverfahren zu derselben Rechtsfrage anhängig ist und Z 2 Rechtsprechung des Verwaltungsgerichtshofs
    fehlt oder die Frage nicht einheitlich beantwortet wird. Für andere Beschwerdearten sagt Abs 3 nichts (`offen`). Alle Merkmale sind
    Wertungen des Aufrufers; das Ergebnis sagt, ob das Aussetzen möglich ist (Ermessen: „kann“).
    @key p34/abs3/satz1
    @key p34/abs3/z1
    @key p34/abs3/z2 -/
def aussetzungMoeglich (art : Art) (erheblicheAnzahl revisionMitDerselbenRechtsfrage rechtsprechungFehlt
    rechtsprechungUneinheitlich : Wertung) : Wertung :=
  match art with
  | .bescheid =>
      Wertung.und (Wertung.und erheblicheAnzahl revisionMitDerselbenRechtsfrage)
        (Wertung.oder rechtsprechungFehlt rechtsprechungUneinheitlich)
  | .verhalten => .offen
  | .zwangsgewalt => .offen

/-- **Satz (Beispiele, alle Ausgänge):** Bei einer Bescheidbeschwerde müssen die Anzahl, die Revision und eine der beiden Rechtsprechungslagen
    zusammentreffen; jedes feststehend fehlende Merkmal schlägt offene andere; für die anderen Beschwerdearten bleibt es offen. -/
theorem aussetzung_beispiele :
    aussetzungMoeglich .bescheid .ja .ja .ja .nein = .ja ∧ aussetzungMoeglich .bescheid .ja .ja .nein .ja = .ja ∧
    aussetzungMoeglich .bescheid .ja .ja .nein .nein = .nein ∧ aussetzungMoeglich .bescheid .nein .offen .offen .offen = .nein ∧
    aussetzungMoeglich .bescheid .ja .nein .offen .offen = .nein ∧ aussetzungMoeglich .bescheid .ja .ja .offen .nein = .offen ∧
    aussetzungMoeglich .bescheid .offen .ja .ja .ja = .offen ∧ aussetzungMoeglich .verhalten .ja .ja .ja .ja = .offen ∧
    aussetzungMoeglich .zwangsgewalt .ja .ja .ja .ja = .offen := by
  decide

/-- **Satz (Monotonie):** Entscheidet man ein Merkmal, verfeinert sich das Ergebnis. -/
theorem aussetzung_mono (art : Art) {a a' b b' c c' d d' : Wertung} (ha : Wertung.Verfeinert a a')
    (hb : Wertung.Verfeinert b b') (hc : Wertung.Verfeinert c c') (hd : Wertung.Verfeinert d d') :
    Wertung.Verfeinert (aussetzungMoeglich art a b c d) (aussetzungMoeglich art a' b' c' d') := by
  cases art
  · exact Wertung.und_mono (Wertung.und_mono ha hb) (Wertung.oder_mono hc hd)
  · exact Wertung.verfeinert_refl _
  · exact Wertung.verfeinert_refl _

/-- § 34 Abs 3 Schlussteil Satz 1 und 2 VwGVG: Gleichzeitig mit dem Aussetzen hat das Verwaltungsgericht dem Verwaltungsgerichtshof das
    Aussetzen unter Bezeichnung des anhängigen Verfahrens mitzuteilen; die Mitteilung entfällt, wenn das Verfahren schon in einer früheren
    Mitteilung bezeichnet wurde.
    @key p34/abs3/s1/satz2 -/
def mitteilungErforderlich (verfahrenSchonBezeichnet : Bool) : Bool := !verfahrenSchonBezeichnet

/-- **Satz (beidseitig):** Die erste Mitteilung ist erforderlich, die Wiederholung zum selben Verfahren entfällt. -/
theorem mitteilung_beispiele : mitteilungErforderlich false = true ∧ mitteilungErforderlich true = false := by
  decide

/-- § 34 Abs 3 Schlussteil Satz 3 VwGVG: Mit der Zustellung des Erkenntnisses oder Beschlusses des Verwaltungsgerichtshofs an das
    Verwaltungsgericht ist das Verfahren fortzusetzen. Das Verfahren ist am Tag `heute` noch ausgesetzt, wenn es ausgesetzt wurde und die
    Zustellung (`zustellung`) noch nicht erfolgt ist; am Tag der Zustellung selbst läuft es.
    @key p34/abs3/s1/satz3 -/
def verfahrenAusgesetzt (ausgesetzt : Bool) (zustellung : Option Tag) (heute : Tag) : Bool :=
  ausgesetzt && (match zustellung with | none => true | some z => decide (heute < z))

/-- **Satz (Grenzfälle, beidseitig):** Am Tag vor der Zustellung ist das Verfahren noch ausgesetzt, am Tag der Zustellung nicht mehr; ohne
    Zustellung bleibt es ausgesetzt; ein nicht ausgesetztes Verfahren ist es nie. -/
theorem verfahrenAusgesetzt_grenzen :
    verfahrenAusgesetzt true (some 10) 9 = true ∧ verfahrenAusgesetzt true (some 10) 10 = false ∧
    verfahrenAusgesetzt true none 1000 = true ∧ verfahrenAusgesetzt false none 5 = false ∧
    verfahrenAusgesetzt false (some 10) 9 = false := by
  decide

/-! ## § 43 VwGVG: Außerkrafttreten des Straferkenntnisses -/

/-- Wirkung der Beschwerde des Beschuldigten auf das Straferkenntnis nach § 43 Abs 1. -/
inductive Wirkung43 where
  /-- Das Straferkenntnis ist von Gesetzes wegen außer Kraft getreten; das Verfahren ist einzustellen. -/
  | ausserKraft
  /-- Es tritt nach § 43 nicht außer Kraft (die Frist läuft noch, das Verwaltungsgericht hat rechtzeitig erledigt, oder § 43 ist nicht
      anwendbar). -/
  | bleibtBestehen
  /-- Offen: hängt von einer offenen Zulässigkeitsfrage ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 43 Abs 1 und 2 VwGVG, erster Schritt: Sind seit dem Einlangen einer rechtzeitig eingebrachten und zulässigen Beschwerde des
    Beschuldigten gegen ein Straferkenntnis bei der Behörde 15 Monate vergangen, ist die Frist abgelaufen; sie ist um die Zeiten nach
    § 34 Abs 2 und § 51 zu verlängern (Abs 2, `tageStrafsachen`). Erledigt das Verwaltungsgericht bis zum letzten Tag der Frist
    (`erledigtAm`), ist sie nicht abgelaufen (an die Stelle des Straferkenntnisses tritt das Erkenntnis). Ist die Beschwerde nicht
    rechtzeitig oder nicht vom Beschuldigten, gilt § 43 nicht.
    @key p43/abs1
    @key p43/abs2 -/
def abgelaufen43 (k : Kalender) (vomBeschuldigten : Bool) (z : Zulaessigkeit) (einlangenBehoerde : Datum) (h : Hemmzeiten)
    (erledigtAm : Option Tag) (heute : Tag) : Bool :=
  let ende := fristEnde k (beginn43 einlangenBehoerde) 15 (tageStrafsachen h)
  vomBeschuldigten && decide (z = .zulaessig) && decide (ende < heute) &&
    (match erledigtAm with | none => true | some e => decide (ende < e))

/-- § 43 Abs 1 und 2 VwGVG, zweiter Schritt: Ist die Frist abgelaufen (`abgelaufen43`), tritt das Straferkenntnis außer Kraft, wenn die
    Beschwerde auch im Übrigen zulässig ist (Wertung); sonst bleibt es bestehen. -/
def straferkenntnis43 (k : Kalender) (vomBeschuldigten : Bool) (z : Zulaessigkeit) (sonstigZulaessig : Wertung)
    (einlangenBehoerde : Datum) (h : Hemmzeiten) (erledigtAm : Option Tag) (heute : Tag) : Wirkung43 :=
  if abgelaufen43 k vomBeschuldigten z einlangenBehoerde h erledigtAm heute then
    match sonstigZulaessig with
    | .ja => .ausserKraft
    | .nein => .bleibtBestehen
    | .offen => .offen
  else .bleibtBestehen

/-- **Satz (Grenzfälle, beidseitig; VwGH Ra 2023/12/0069):** Einlangen bei der Behörde am 1. 2. 2026: das Ende der 15 Monate ist Montag,
    3. 5. 2027 (Verschiebung). Am Endtag ist nichts passiert, am Tag danach tritt das Straferkenntnis außer Kraft, es sei denn, das
    Verwaltungsgericht hat am Endtag erledigt; eine Erledigung am Tag danach kommt zu spät. 20 Tage Hemmung verschieben das Ende auf Freitag,
    21. 5. 2027. Bei Verspätung, bei Beschwerde eines Dritten oder bei verneinter sonstiger Zulässigkeit gilt § 43 nicht; ist die
    sonstige Zulässigkeit offen, bleibt es offen. -/
theorem straferkenntnis43_beispiele :
    let e : Datum := ⟨2026, 2, 1⟩
    let ohneHemmung : Hemmzeiten := ⟨0, 0, 0, 0, 0⟩
    straferkenntnis43 kalender2026 true .zulaessig .ja e ohneHemmung none (tagNr 2027 5 3) = .bleibtBestehen ∧
    straferkenntnis43 kalender2026 true .zulaessig .ja e ohneHemmung none (tagNr 2027 5 4) = .ausserKraft ∧
    straferkenntnis43 kalender2026 true .zulaessig .ja e ohneHemmung (some (tagNr 2027 5 3)) (tagNr 2027 5 4) = .bleibtBestehen ∧
    straferkenntnis43 kalender2026 true .zulaessig .ja e ohneHemmung (some (tagNr 2027 5 4)) (tagNr 2027 5 5) = .ausserKraft ∧
    straferkenntnis43 kalender2026 true .zulaessig .ja e ⟨20, 0, 0, 0, 0⟩ none (tagNr 2027 5 4) = .bleibtBestehen ∧
    straferkenntnis43 kalender2026 true .zulaessig .ja e ⟨20, 0, 0, 0, 0⟩ none (tagNr 2027 5 21) = .bleibtBestehen ∧
    straferkenntnis43 kalender2026 true .zulaessig .ja e ⟨20, 0, 0, 0, 0⟩ none (tagNr 2027 5 22) = .ausserKraft ∧
    straferkenntnis43 kalender2026 true .zulaessig .ja e ⟨0, 0, 0, 0, 20⟩ none (tagNr 2027 5 21) = .bleibtBestehen ∧
    straferkenntnis43 kalender2026 true .zulaessig .ja e ⟨0, 0, 0, 0, 20⟩ none (tagNr 2027 5 22) = .ausserKraft ∧
    straferkenntnis43 kalender2026 true .verspaetet .ja e ohneHemmung none (tagNr 2028 1 1) = .bleibtBestehen ∧
    straferkenntnis43 kalender2026 false .zulaessig .ja e ohneHemmung none (tagNr 2028 1 1) = .bleibtBestehen ∧
    straferkenntnis43 kalender2026 true .zulaessig .nein e ohneHemmung none (tagNr 2028 1 1) = .bleibtBestehen ∧
    straferkenntnis43 kalender2026 true .zulaessig .offen e ohneHemmung none (tagNr 2028 1 1) = .offen ∧
    straferkenntnis43 kalender2026 true .zulaessig .offen e ohneHemmung none (tagNr 2027 5 3) = .bleibtBestehen := by
  decide +kernel

/-- Der Ergebnistyp von § 43 als flacher Ergebnistyp mit dem Offen-Ausgang `Wirkung43.offen`. -/
instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Wirkung43 :=
  AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Wirkung43.offen

/-- **Satz (Monotonie):** Entscheidet man die offene sonstige Zulässigkeit, verfeinert sich die Wirkung. -/
theorem straferkenntnis43_mono (k : Kalender) (b : Bool) (z : Zulaessigkeit) (e : Datum) (h : Hemmzeiten) (er : Option Tag) (heute : Tag) :
    AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton
      (fun w : Wertung => straferkenntnis43 k b z w e h er heute) := by
  intro a a' hab
  rcases hab with h1 | h1
  · subst h1
    show _ = _ ∨ _ = _
    by_cases hc : abgelaufen43 k b z e h er heute = true
    · exact Or.inl (by simp [straferkenntnis43, hc])
    · exact Or.inr (by simp [straferkenntnis43, hc])
  · subst h1
    exact Or.inr rfl

end AustrianLawLean.VwGVG.Entscheidungspflicht
