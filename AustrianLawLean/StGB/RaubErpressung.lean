import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.Vermoegensrahmen
import AustrianLawLean.StGB.Delikte

/-!
# Schwerer Raub und Erpressung (§§ 143, 144, 145 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 143 (`NOR40177263`), § 144 (`NOR12029688`), § 145 (`NOR12029689`).

Das Modul prüft den Tatbestand und nennt die Strafdrohung (`Vermoegensrahmen.Ergebnis`). „Tatbestand nicht erfüllt“ ist ein eigener
Ausgang und nie „straflos“; fehlt eine Wertung (etwa die Gewaltanwendung beim Raub oder die Sittenwidrigkeit des Mittels), ist der
Ausgang `offen`. Der Grundtatbestand des Raubes (§ 142) liegt in `StGB.Delikte` (`Delikte.strafrahmenRaub`) und wird hier nur als
Wertung `raub` übernommen. Beteiligung (§ 12), Versuch (§ 15) und Schuld prüft der Aufrufer getrennt.

* **§ 143 (`schwererRaub`):** Qualifikation durch Waffe oder kriminelle Vereinigung (Abs 1) oder durch die Folge der Gewalt
  (Abs 2: schwere Verletzung, schwere Dauerfolgen, Tod).
* **§ 144 (`erpressung`, `rechtswidrigkeit144`):** Nötigung zu einer vermögensschädigenden Handlung mit Bereicherungsvorsatz; die
  Rechtswidrigkeit nach Abs 2 ist von der Tatbestandsprüfung getrennt.
* **§ 145 (`schwereErpressung`):** Qualifikationen in Abs 1 (besondere Drohung, qualvoller Zustand), Abs 2 (Gewerbsmäßigkeit,
  Fortsetzung) und Abs 3 (Selbstmord als Folge).

Zitate:
* **§ 143 StGB Abs 1:** „Wer einen Raub als Mitglied einer kriminellen Vereinigung unter Mitwirkung (§ 12) eines anderen Mitglieds dieser Vereinigung begeht oder wer einen Raub unter Verwendung einer Waffe verübt, ist mit Freiheitsstrafe von einem bis zu fünfzehn Jahren zu bestrafen.“
* **§ 143 StGB Abs 2:** „Wird durch die ausgeübte Gewalt jemand schwer verletzt (§ 84 Abs. 1), so ist der Täter mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren zu bestrafen. […] Hat die Gewaltanwendung jedoch eine Körperverletzung mit schweren Dauerfolgen (§ 85 Abs. 1) zur Folge, so ist der Täter mit Freiheitsstrafe von zehn bis zu zwanzig Jahren, hat sie aber den Tod eines Menschen zur Folge, mit Freiheitsstrafe von zehn bis zu zwanzig Jahren oder mit lebenslanger Freiheitsstrafe zu bestrafen.“
* **§ 144 StGB Abs 1:** „Wer jemanden mit Gewalt oder durch gefährliche Drohung zu einer Handlung, Duldung oder Unterlassung nötigt, die diesen oder einen anderen am Vermögen schädigt, ist, wenn er mit dem Vorsatz gehandelt hat, durch das Verhalten des Genötigten sich oder einen Dritten unrechtmäßig zu bereichern, mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“
* **§ 144 StGB Abs 2:** „Die Tat ist nicht rechtswidrig, wenn die Anwendung der Gewalt oder Drohung als Mittel zu dem angestrebten Zweck nicht den guten Sitten widerstreitet.“
* **§ 145 StGB Abs 1:** „Wer eine Erpressung begeht, indem er […] mit dem Tod, mit einer erheblichen Verstümmelung oder einer auffallenden Verunstaltung, mit einer Entführung, mit einer Brandstiftung, mit einer Gefährdung durch Kernenergie, ionisierende Strahlen oder Sprengmittel oder mit der Vernichtung der wirtschaftlichen Existenz oder gesellschaftlichen Stellung droht oder […] den Genötigten oder einen anderen, gegen den sich die Gewalt oder gefährliche Drohung richtet, durch diese Mittel längere Zeit hindurch in einen qualvollen Zustand versetzt, […] ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“
* **§ 145 StGB Abs 2:** „Ebenso ist zu bestrafen, wer eine Erpressung […] gewerbsmäßig begeht oder […] gegen dieselbe Person längere Zeit hindurch fortsetzt.“
* **§ 145 StGB Abs 3:** „Ebenso ist der Täter zu bestrafen, wenn die Tat einen Selbstmord oder Selbstmordversuch des Genötigten oder eines anderen zur Folge hat, gegen den sich die Gewalt oder gefährliche Drohung richtet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 143 (127 Treffer), § 144 (92 Treffer), § 145 (31 Treffer);
alle zehn je Paragraph gelesen, mehr als zehn Treffer, die übrigen nicht gelesen. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* **Waffe (§ 143 Abs 1), funktionaler Waffenbegriff:** OGH RS0093928: »Waffen im Sinne des § 143 StGB sind nicht nur Waffen im technischen Sinn, sondern auch andere Mittel, die zur Verwendung als Waffe derart spezifisch geeignet sind, dass sie bezüglich Form und Wirkungsweise, sowie Anwendbarkeit in einem Kampf, Waffen im Sinne des Waffengesetzes gleichwertig sind (Maurerhammer).« Ob ein Gegenstand eine Waffe ist, bleibt die Wertung `waffeVerwendet`; RS0081899: »Eine zum Verfeuern von Platzpatronen eingerichtete Schreckschusspistole ist eine Waffe nach § 1 lit a WaffG; ihre Verwendung bei einem Raub nach § 143 StGB strafbar.«
* **Verwendung der Waffe (§ 143 Abs 1):** OGH RS0093914: »Verwendet wird die Waffe, wenn sie bei der Ausführung des Raubes zum Einsatz gelangt.« Der bloße (auch konkludente) Hinweis auf die Möglichkeit des Waffeneinsatzes genügt. Zur Waffe selbst, OGH RS0094191: »Für die Waffe ist die beim Raub tatsächlich mögliche Verwendung maßgeblich, nicht bloß ihre vermeintliche Verwendungsmöglichkeit aus der Sicht des Opfers.« Beides sind Auslegung der Wertung `waffeVerwendet`; das Modell entscheidet sie nicht.
* **Beteiligter ohne Waffe (Abs 1, zweiter Fall):** OGH RS0094036: »Der Tatbeteiligte, der selbst keine Waffe verwendet, verantwortet die Qualifikation des zweiten Anwendungsfalles des § 143 StGB, wenn der Waffeneinsatz seitens der anderen von seinem (bedingten) Vorsatz umfaßt war.« Zurechnung nach § 12; nicht modelliert.
* **Konkurrenz erfolgsqualifizierter Taten:** OGH RS0128224: »Ein- und derselbe Erfolg begründet auch im Verhältnis ungleichartiger Realkonkurrenz erfolgsqualifizierter strafbarer Handlungen (nicht nur im Verhältnis der strafbaren Handlungen des Zehnten Abschnitts des Strafgesetzbuchs, sondern in dessen Anwendungsbereich insgesamt) die darauf bezogene Qualifikation nur bei einer der zusammentreffenden Taten (materielle Subsidiarität); begründet wird diejenige mit dem strengsten Strafsatz.« Konkurrenz ist nicht Teil dieses Moduls.
* **Strafzumessung:** OGH RS0090945 (besondere Brutalität und Doppelverwertungsverbot) betrifft die Strafzumessung; nicht modelliert.
* **Erpressung, Vermögensbegriff:** OGH RS0131845: »Der Vermögensbegriff ist unter dem Aspekt gefährlicher Drohung weit auszulegen.« und RS0134209: »Der staatliche Strafanspruch und damit eine im Verwaltungsstrafverfahren über den Angeklagten verhängte Geldstrafe unterliegt nicht dem Vermögensbegriff des § 144 Abs 1 StGB« Das sind Auslegungen des Merkmals „am Vermögen schädigt“ (`vermoegensschaedigung`, Wertung des Aufrufers).
* **Drohung, Eignung statt Wirkung:** OGH RS0093967: »Erpressung durch gefährliche Drohung setzt nicht voraus, dass das Tatopfer tatsächlich in Furcht und Unruhe versetzt wird.« Es genügt die objektive Eignung (RS0093967: »auf den tatsächlichen Eintritt einer nachhaltigen Beunruhigung des Tatopfers kommt es nicht an«); das Feld `noetigung` ist deshalb eine Wertung über die Eignung. RS0092687: »Imminenz des angedrohten Übels nicht erforderlich.«
* **Kausalität zwischen Nötigung und Erfolg:** OGH RS0121420: »Wenn ein Opfer auch ohne erpresserische Nötigung zur verlangten Leistung bereit ist, fehlt es an der Kausalität zwischen Täterverhalten und Taterfolg, weshalb von einer im Versuchsstadium gebliebenen Tat auszugehen ist.« Das Modell prüft nur den vollendeten Tatbestand; Versuch ist nicht modelliert.
* **Wertträger:** OGH RS0093750: »Bankomatkarten sind auch dann keine Wertträger, wenn dem Täter der persönliche Code bekannt ist, können daher weder Gegenstand eines Diebstahles noch eines Betruges noch eines Raubes und somit auch keiner Erpressung sein.« Einordnung in die Vermögensschädigung; nicht eigens modelliert.
* **Qualifikation Existenz oder Stellung (§ 145 Abs 1 Z 1):** OGH RS0092959: »Beim Qualifikationstatbestand einer Drohung mit der Vernichtung der gesellschaftlichen Stellung handelt es sich - gleichwie bei jenem der durch die Drohung mit der Vernichtung der wirtschaftlichen Existenz begründet wird - um eine weit gefaßte Generalklausel, deren Heranziehung im Einzelfall konkrete Tatsachenfeststellungen in objektiver und subjektiver Beziehung voraussetzt.« Die Androhung einer Strafanzeige erfülle die Qualifikation nicht schlechthin. Ähnlich OGH RS0094007 für die wirtschaftliche Existenz. Deshalb ist die Frage, ob die Drohung die Qualifikation trägt, bei diesen beiden Drohungsarten eine eigene Wertung (`generalklausel`).
* **Weitere Auslegung zu Z 1:** OGH RS0094015: »Mit der Vernichtung der wirtschaftlichen Existenz droht, wer dem Opfer ankündigt, ihm seine Erwerbsgrundlagen zu entziehen, ohne daß es Aussicht auf alsbaldige neue, etwa gleichwertige Erwerbsmöglichkeiten hat.« OGH RS0094047: »Vernichtung der gesellschaftlichen Stellung nicht schon dann, wenn die Minderung der Wertschätzung des Opfers auf den (engsten) Familienkreis beschränkt bleibt.« OGH RS0093980: »Auch ein mit einer inhaltlich falschen Strafanzeige Bedrohter kann - objektiv gesehen - eine strafgerichtliche Verfolgung sowie deren allenfalls in Aussicht gestellten existenzbedrohenden Auswirkungen befürchten.« OGH RS0092559 (Todesdrohung verlangt den Vorsatz, Furcht vor einem Anschlag auf das Leben hervorzurufen).
* **„Längere Zeit“ (Abs 1 Z 2, Abs 2 Z 2):** OGH RS0131761: »Der Begriff der „längeren Zeit“ in § 145 Abs 1 Z 2 StGB stellt keine feste Größe dar, sondern hängt von der nicht in Zahlen messbaren Intensität der Qual ab.« Und OGH RS0094068 zu Abs 2 Z 2: »Abstrakte zeitliche Grenzziehungen lassen sich dafür nicht nennen; entscheidend ist vielmehr die Auswertung der konkreten Umstände.« Deshalb sind `qualvoll` und `fortgesetzt` Wertungen ohne Zahlengrenze. OGH RS0094062 (einheitlicher erpresserischer Vorsatz über einen längeren Zeitraum) ergänzt Abs 2 Z 2.
* Gelesen und gestrichen: RS0132158 (Behauptung der Verschuldung ist keine Verletzung der Ehre; Einzelfall zur Vermögensschädigung), RS0092385 (Einzelfall Preisgestaltung), RS0092969 (Drohung mit Verletzung am Körper, betrifft § 74 Z 5), RS0090976 (Konsumtion der Freiheitsentziehung), RS0092888 (Einzelfall Aktfotos).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* § 143 Abs 2 sagt nicht ausdrücklich, dass er den Raub voraussetzt; das Modell verlangt den Raub (`SchwererRaub.raub`), weil Abs 2 „die ausgeübte Gewalt“ nennt.
* § 144 Abs 2 regelt nur die Entlastung („nicht rechtswidrig, wenn …“). Wann die Tat rechtswidrig ist, sagt der Text nicht; das Modell gibt dann `offen` aus (`rechtswidrigkeit144_nie_ja`).

## Befunde

* **Schwerer Raub ist immer ein Verbrechen (`schwererRaub_immer_verbrechen`):** Jede Strafdrohung von § 143 übersteigt drei Jahre.
* **Die Folge hebt den Rahmen (`rahmen143_folge_monoton`):** Je schwerer die Folge der Gewalt, desto höher die Obergrenze.
* **Ohne Waffe, Vereinigung und Folge kein § 143 (`schwererRaub_ohne_qualifikation`):** Bleibt es beim Raub, ist § 143 nicht erfüllt (das ist
  „Tatbestand nicht erfüllt“, nicht „straflos“: § 142 gilt weiter).
* **Offene Generalklausel bleibt offen (`schwereErpressung_existenz_offen`):** Droht der Täter mit der Vernichtung der wirtschaftlichen
  Existenz und ist die Generalklausel nicht entschieden, ist die Qualifikation offen, nicht erfüllt.
* **Todesdrohung braucht keine Generalklausel (`z1_tod_ja`).**

**Annahmen:**
* Der Raub (§ 142), die Gewerbsmäßigkeit (§ 70), die kriminelle Vereinigung (§ 278) und die Folgen der Gewalt (Kausalität) sind
  Eingaben des Aufrufers; die Wertgrenzen der Vermögensdelikte spielen hier keine Rolle.
* Geldstrafe ist in diesen Paragraphen nicht angedroht.

## Nicht modelliert

* Versuch (§ 15), Beteiligung (§ 12), Konkurrenz und Strafzumessung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 143, 144, 145 StGB, OGH RS0093928, RS0081899, RS0093914, RS0094191, RS0094036, RS0128224, RS0090945, RS0131845 | `schwererRaub_immer_verbrechen`, `rahmen143_folge_monoton`, `schwererRaub_ohne_qualifikation`, `schwererRaub_waffe`

namespace AustrianLawLean.StGB.RaubErpressung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Vermoegensrahmen (Rahmen Ergebnis Obergrenze aus)

/-! ## Schwerer Raub (§ 143) -/

/-- Folge der beim Raub ausgeübten Gewalt (§ 143 Abs 2), von leicht nach schwer geordnet. -/
inductive Folge where
  /-- Keine der in Abs 2 genannten Folgen. -/
  | keine
  /-- Jemand wird durch die Gewalt schwer verletzt (§ 84 Abs 1). -/
  | schwereVerletzung
  /-- Körperverletzung mit schweren Dauerfolgen (§ 85 Abs 1). -/
  | schwereDauerfolgen
  /-- Tod eines Menschen. -/
  | tod
  deriving DecidableEq, Repr

/-- Sachverhalt eines Raubes für § 143 StGB. -/
structure SchwererRaub where
  /-- Der Raub nach § 142 ist erfüllt (Wertung des Aufrufers, siehe `StGB.Delikte`). -/
  raub : Wertung
  /-- Raub als Mitglied einer kriminellen Vereinigung unter Mitwirkung (§ 12) eines anderen Mitglieds. -/
  vereinigungMitwirkung : Bool
  /-- Raub unter Verwendung einer Waffe (OGH RS0093928, RS0093914). -/
  waffeVerwendet : Wertung
  /-- Folge der ausgeübten Gewalt. -/
  folge : Folge

/-- § 143 StGB: Strafrahmen.
    @key p143/abs1 p143/abs2/satz1 p143/abs2/satz2
    Abs 1: ein bis fünfzehn Jahre; Abs 2 Satz 1: fünf bis fünfzehn Jahre; Abs 2 Satz 2: zehn bis zwanzig Jahre bei schweren
    Dauerfolgen, bei Tod zehn bis zwanzig Jahre oder lebenslang. -/
def rahmen143 (t : SchwererRaub) : Rahmen :=
  match t.folge with
  | .tod => ⟨120, .lebenslang, none⟩
  | .schwereDauerfolgen => Rahmen.vonBis 120 240
  | .schwereVerletzung => Rahmen.vonBis 60 180
  | .keine => Rahmen.vonBis 12 180

/-- Qualifikation nach § 143: Waffe, Vereinigung (Abs 1) oder eine Folge (Abs 2). -/
def qualifiziert143 (t : SchwererRaub) : Wertung :=
  Wertung.oder (Wertung.ofBool (decide (t.folge ≠ .keine)))
    (Wertung.oder (Wertung.ofBool t.vereinigungMitwirkung) t.waffeVerwendet)

/-- Tatbestand des schweren Raubes: Raub und eine Qualifikation. -/
def tatbestand143 (t : SchwererRaub) : Wertung := Wertung.und t.raub (qualifiziert143 t)

/-- § 143 StGB: Prüfausgang. Fehlt die Qualifikation, bleibt es beim Raub (§ 142): `nichtErfuellt` für § 143. -/
def schwererRaub (t : SchwererRaub) : Ergebnis := aus (tatbestand143 t) (rahmen143 t)

/-- **Befund:** Jede Strafdrohung des § 143 übersteigt drei Jahre (§ 17 Abs 1: Verbrechen). -/
theorem schwererRaub_immer_verbrechen (t : SchwererRaub) : (rahmen143 t).mehrAls 36 = true := by
  cases h : t.folge <;> simp [rahmen143, h, Rahmen.mehrAls, Rahmen.vonBis]

/-- Rang der Folge als Zahl. -/
def Folge.rang : Folge → Nat
  | .keine => 0 | .schwereVerletzung => 1 | .schwereDauerfolgen => 2 | .tod => 3

/-- **Satz:** Eine schwerere Folge hebt die Obergrenze des Rahmens nicht. -/
theorem rahmen143_folge_monoton (t : SchwererRaub) (f : Folge) (h : t.folge.rang ≤ f.rang) :
    (rahmen143 t).bis.zahl ≤ (rahmen143 { t with folge := f }).bis.zahl := by
  rcases t with ⟨r, v, w, g⟩
  cases g <;> cases f <;> simp_all [Folge.rang, rahmen143, Rahmen.vonBis, Obergrenze.zahl]

/-- **Satz:** Ohne Waffe, ohne Vereinigung und ohne Folge ist § 143 nicht erfüllt (es bleibt beim Raub des § 142). -/
theorem schwererRaub_ohne_qualifikation (t : SchwererRaub) (hr : t.raub = .ja)
    (hv : t.vereinigungMitwirkung = false) (hw : t.waffeVerwendet = .nein) (hf : t.folge = .keine) :
    schwererRaub t = .nichtErfuellt := by
  simp [schwererRaub, tatbestand143, qualifiziert143, hr, hv, hw, hf, aus, Wertung.und, Wertung.oder, Wertung.ofBool]

/-- **Satz (Waffe):** Mit feststehender Waffenverwendung und feststehendem Raub gilt § 143 Abs 1 mit dem Rahmen von einem bis
    zu fünfzehn Jahren, wenn keine Folge eintritt. -/
theorem schwererRaub_waffe (t : SchwererRaub) (hr : t.raub = .ja) (hw : t.waffeVerwendet = .ja)
    (hf : t.folge = .keine) : schwererRaub t = .strafbar (Rahmen.vonBis 12 180) := by
  cases hv : t.vereinigungMitwirkung <;>
    simp [schwererRaub, tatbestand143, qualifiziert143, rahmen143, hr, hw, hf, hv, aus, Wertung.und, Wertung.oder, Wertung.ofBool]

/-- **Satz (Tod):** Hat die Gewalt den Tod zur Folge, droht zehn bis zwanzig Jahre oder lebenslang (Abs 2 Satz 2). -/
theorem schwererRaub_tod (t : SchwererRaub) (hr : t.raub = .ja) (hf : t.folge = .tod) :
    schwererRaub t = .strafbar ⟨120, .lebenslang, none⟩ := by
  simp [schwererRaub, tatbestand143, qualifiziert143, rahmen143, hr, hf, aus, Wertung.und, Wertung.oder, Wertung.ofBool]

/-- **Satz (offene Waffe):** Ist die Waffenverwendung offen und liegt sonst keine Qualifikation vor, ist der Ausgang offen. -/
theorem schwererRaub_waffe_offen (t : SchwererRaub) (hr : t.raub = .ja) (hv : t.vereinigungMitwirkung = false)
    (hw : t.waffeVerwendet = .offen) (hf : t.folge = .keine) : schwererRaub t = .offen := by
  simp [schwererRaub, tatbestand143, qualifiziert143, hr, hv, hw, hf, aus, Wertung.und, Wertung.oder, Wertung.ofBool]

/-- Beispiel: Raub mit Schreckschusspistole, keine Folge (nicht leer: § 143 Abs 1 wird erreicht). -/
def beispielWaffe : SchwererRaub :=
  { raub := .ja, vereinigungMitwirkung := false, waffeVerwendet := .ja, folge := .keine }

example : schwererRaub beispielWaffe = .strafbar (Rahmen.vonBis 12 180) := by decide
example : schwererRaub { beispielWaffe with folge := .schwereVerletzung } = .strafbar (Rahmen.vonBis 60 180) := by decide
example : schwererRaub { beispielWaffe with folge := .schwereDauerfolgen } = .strafbar (Rahmen.vonBis 120 240) := by decide
example : schwererRaub { beispielWaffe with raub := .nein } = .nichtErfuellt := by decide
example : schwererRaub { beispielWaffe with raub := .offen } = .offen := by decide

/-! ## Erpressung (§ 144) -/

/-- Sachverhalt einer Erpressung (§ 144 Abs 1). -/
structure Erpressung where
  /-- Gewalt oder gefährliche Drohung (Eignung genügt, OGH RS0093967). -/
  noetigung : Wertung
  /-- Die abgenötigte Handlung, Duldung oder Unterlassung schädigt am Vermögen (weiter Vermögensbegriff, OGH RS0131845). -/
  vermoegensschaedigung : Wertung
  /-- Vorsatz, durch das Verhalten des Genötigten sich oder einen Dritten unrechtmäßig zu bereichern. -/
  bereicherungsvorsatz : Wertung
  /-- Abs 2: Die Anwendung der Gewalt oder Drohung als Mittel zu dem angestrebten Zweck widerstreitet nicht den guten Sitten
      (`ja`: widerstreitet nicht, die Tat ist nicht rechtswidrig). -/
  mittelNichtSittenwidrig : Wertung

/-- § 144 Abs 1: Tatbestand.
    @key p144/abs1 -/
def tatbestand144 (e : Erpressung) : Wertung :=
  Wertung.und e.noetigung (Wertung.und e.vermoegensschaedigung e.bereicherungsvorsatz)

/-- § 144 Abs 1: sechs Monate bis zu fünf Jahren Freiheitsstrafe. -/
def rahmen144 : Rahmen := Rahmen.vonBis 6 60

/-- § 144 Abs 1: Prüfausgang des Tatbestands (Rechtswidrigkeit getrennt in `rechtswidrigkeit144`). -/
def erpressung (e : Erpressung) : Ergebnis := aus (tatbestand144 e) rahmen144

/-- § 144 Abs 2: Rechtswidrigkeit. `nein`, wenn das Mittel nicht sittenwidrig ist („Die Tat ist nicht rechtswidrig, wenn …“); sonst
    `offen`, denn der Text sagt nicht, dass die Tat sonst rechtswidrig ist (andere Rechtfertigungsgründe bleiben möglich).
    @key p144/abs2 -/
def rechtswidrigkeit144 (e : Erpressung) : Wertung :=
  match e.mittelNichtSittenwidrig with
  | .ja => .nein
  | _ => .offen

/-- **Satz:** Aus § 144 Abs 2 folgt nie „rechtswidrig“: Der Absatz regelt nur die Entlastung. -/
theorem rechtswidrigkeit144_nie_ja (e : Erpressung) : rechtswidrigkeit144 e ≠ .ja := by
  unfold rechtswidrigkeit144; cases e.mittelNichtSittenwidrig <;> decide

/-- Beispiel: Drohung mit einer Strafanzeige, um eine Zahlung zu erlangen (nicht leer: Tatbestand erfüllt, Rahmen 6 bis 60 Monate). -/
def beispielErpressung : Erpressung :=
  { noetigung := .ja, vermoegensschaedigung := .ja, bereicherungsvorsatz := .ja, mittelNichtSittenwidrig := .offen }

example : erpressung beispielErpressung = .strafbar (Rahmen.vonBis 6 60) := by decide
example : erpressung { beispielErpressung with bereicherungsvorsatz := .nein } = .nichtErfuellt := by decide
example : erpressung { beispielErpressung with noetigung := .offen } = .offen := by decide
example : erpressung { beispielErpressung with noetigung := .offen, vermoegensschaedigung := .nein } = .nichtErfuellt := by decide
example : rechtswidrigkeit144 { beispielErpressung with mittelNichtSittenwidrig := .ja } = .nein := by decide

/-! ## Schwere Erpressung (§ 145) -/

/-- Gegenstand der Drohung nach § 145 Abs 1 Z 1. -/
inductive Drohungsart where
  | tod
  | verstuemmelungOderVerunstaltung
  | entfuehrung
  | brandstiftung
  | kernenergieStrahlenSprengmittel
  /-- Vernichtung der wirtschaftlichen Existenz (weite Generalklausel, OGH RS0094007). -/
  | wirtschaftlicheExistenz
  /-- Vernichtung der gesellschaftlichen Stellung (weite Generalklausel, OGH RS0092959). -/
  | gesellschaftlicheStellung
  deriving DecidableEq, Repr

/-- Sachverhalt einer schweren Erpressung. -/
structure SchwereErpressung where
  /-- Die Erpressung nach § 144 ist erfüllt (Prüfwertung `tatbestand144`). -/
  erpressung : Wertung
  /-- Gegenstand der Drohung (`none`: keine Drohung der Z 1). -/
  drohungsart : Option Drohungsart
  /-- Nur für die Arten wirtschaftliche Existenz und gesellschaftliche Stellung: Die Feststellungen tragen die Qualifikation
      (OGH RS0092959, RS0094007: individuelle Prüfung). -/
  generalklausel : Wertung
  /-- Abs 1 Z 2: längere Zeit hindurch in einen qualvollen Zustand versetzt (OGH RS0131761). -/
  qualvoll : Wertung
  /-- Abs 2 Z 1: gewerbsmäßig (§ 70). -/
  gewerbsmaessig : Wertung
  /-- Abs 2 Z 2: gegen dieselbe Person längere Zeit hindurch fortgesetzt (OGH RS0094068). -/
  fortgesetzt : Wertung
  /-- Abs 3: Selbstmord oder Selbstmordversuch als Folge der Tat. -/
  selbstmordFolge : Bool

/-- § 145 Abs 1 Z 1: Drohung mit Tod, Verstümmelung, Entführung, Brandstiftung, Kernenergie, Strahlen oder Sprengmitteln, mit der
    Vernichtung der wirtschaftlichen Existenz oder gesellschaftlichen Stellung.
    @key p145/abs1/z1 -/
def z1 (e : SchwereErpressung) : Wertung :=
  match e.drohungsart with
  | none => .nein
  | some .wirtschaftlicheExistenz => e.generalklausel
  | some .gesellschaftlicheStellung => e.generalklausel
  | some _ => .ja

/-- § 145 Abs 1 Z 2, Abs 2 Z 1 und 2 und Abs 3: die übrigen Qualifikationen.
    @key p145/abs1/z2 p145/abs2/z1 p145/abs2/z2 p145/abs3 -/
def uebrigeQualifikation (e : SchwereErpressung) : Wertung :=
  Wertung.oder e.qualvoll (Wertung.oder e.gewerbsmaessig (Wertung.oder e.fortgesetzt (Wertung.ofBool e.selbstmordFolge)))

/-- § 145: Tatbestand, wenn die Erpressung („Wer eine Erpressung begeht“) und eine Qualifikation erfüllt sind.
    @key p145/abs1/satz1 p145/abs2/satz1 -/
def tatbestand145 (e : SchwereErpressung) : Wertung :=
  Wertung.und e.erpressung (Wertung.oder (z1 e) (uebrigeQualifikation e))

/-- § 145 Abs 1 (und Abs 2, 3 „ebenso“): ein bis zu zehn Jahre Freiheitsstrafe.
    @key p145/abs1/s1 -/
def rahmen145 : Rahmen := Rahmen.vonBis 12 120

/-- § 145: Prüfausgang. -/
def schwereErpressung (e : SchwereErpressung) : Ergebnis := aus (tatbestand145 e) rahmen145

/-- Beispiel: Erpressung mit Todesdrohung. -/
def beispielTod : SchwereErpressung :=
  { erpressung := .ja, drohungsart := some .tod, generalklausel := .offen, qualvoll := .nein, gewerbsmaessig := .nein,
    fortgesetzt := .nein, selbstmordFolge := false }

/-- **Satz:** Die Todesdrohung braucht keine Generalklausel. -/
theorem z1_tod_ja (e : SchwereErpressung) (h : e.drohungsart = some .tod) : z1 e = .ja := by
  simp [z1, h]

/-- **Satz (offene Generalklausel):** Droht der Täter mit der Vernichtung der wirtschaftlichen Existenz, ist die Generalklausel offen
    und liegt sonst keine Qualifikation vor, ist der Ausgang offen (nicht `nichtErfuellt`, nicht `strafbar`). -/
theorem schwereErpressung_existenz_offen (e : SchwereErpressung) (he : e.erpressung = .ja)
    (hd : e.drohungsart = some .wirtschaftlicheExistenz) (hg : e.generalklausel = .offen)
    (hq : e.qualvoll = .nein) (hw : e.gewerbsmaessig = .nein) (hf : e.fortgesetzt = .nein) (hs : e.selbstmordFolge = false) :
    schwereErpressung e = .offen := by
  simp [schwereErpressung, tatbestand145, z1, uebrigeQualifikation, he, hd, hg, hq, hw, hf, hs, aus, Wertung.und,
    Wertung.oder, Wertung.ofBool]

/-- **Satz (Selbstmord als Folge, Abs 3):** Führt die Tat zum Selbstmord oder Selbstmordversuch, gilt der Rahmen des Abs 1. -/
theorem schwereErpressung_selbstmord (e : SchwereErpressung) (he : e.erpressung = .ja) (hs : e.selbstmordFolge = true) :
    schwereErpressung e = .strafbar rahmen145 := by
  cases hz : z1 e <;> cases hq : e.qualvoll <;> cases hg : e.gewerbsmaessig <;> cases hf : e.fortgesetzt <;>
    simp [schwereErpressung, tatbestand145, uebrigeQualifikation, he, hs, hz, hq, hg, hf, aus, Wertung.und, Wertung.oder,
      Wertung.ofBool]

/-- **Satz:** Ohne Erpressung nach § 144 ist auch § 145 nicht erfüllt (feststehend schlägt offen). -/
theorem schwereErpressung_ohne_grund (e : SchwereErpressung) (h : e.erpressung = .nein) :
    schwereErpressung e = .nichtErfuellt := by
  simp [schwereErpressung, tatbestand145, h, aus, Wertung.und]

example : schwereErpressung beispielTod = .strafbar (Rahmen.vonBis 12 120) := by decide
example : schwereErpressung { beispielTod with drohungsart := none } = .nichtErfuellt := by decide
example : schwereErpressung { beispielTod with drohungsart := some .gesellschaftlicheStellung } = .offen := by decide
example : schwereErpressung { beispielTod with drohungsart := some .gesellschaftlicheStellung, generalklausel := .ja } =
    .strafbar (Rahmen.vonBis 12 120) := by decide
example : schwereErpressung { beispielTod with drohungsart := none, gewerbsmaessig := .ja } = .strafbar (Rahmen.vonBis 12 120) := by decide

/-- **Satz (Rang der Folgen):** Die Folgen sind nach Schwere geordnet: keine, schwere Verletzung, schwere Dauerfolgen, Tod. -/
theorem folge_rang_ordnung :
    Folge.keine.rang < Folge.schwereVerletzung.rang ∧ Folge.schwereVerletzung.rang < Folge.schwereDauerfolgen.rang ∧
    Folge.schwereDauerfolgen.rang < Folge.tod.rang := by decide

end AustrianLawLean.StGB.RaubErpressung
