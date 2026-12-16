import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fristsetzungsantrag, Rechtssachen mit gleichartigen Rechtsfragen und Vorabentscheidung (§§ 38 bis 38b VwGG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGG (Gesetzesnummer `10000795`): § 38 (`NOR40231907`), § 38a (`NOR40148072`), § 38b (`NOR40148073`).

Zitate:
* **§ 38 VwGG:**
  * § 38 Abs 1: „Ein Fristsetzungsantrag kann erst gestellt werden, wenn das Verwaltungsgericht die Rechtssache nicht binnen sechs Monaten, wenn aber durch Bundes- oder Landesgesetz eine kürzere oder längere Frist bestimmt ist, nicht binnen dieser entschieden hat.“
  * § 38 Abs 2 Satz 1: „In die Frist werden nicht eingerechnet:“
  * § 38 Abs 2 Z 1: „die Zeit, während deren das Verfahren bis zur rechtskräftigen Entscheidung einer Vorfrage ausgesetzt ist;“
  * § 38 Abs 2 Z 2: „die Zeit eines Verfahrens vor dem Verwaltungsgerichtshof, vor dem Verfassungsgerichtshof oder vor dem Gerichtshof der Europäischen Union;“
  * § 38 Abs 2 Z 3 Satz 1: „in Verwaltungsstrafsachen und Finanzstrafsachen“
  * § 38 Abs 2 Z 3 lit a: „die Zeit, während deren nach einer gesetzlichen Vorschrift die Verfolgung nicht eingeleitet oder fortgesetzt werden kann;“
  * § 38 Abs 2 Z 3 lit b: „die Zeit, während deren wegen der Tat gegen den Täter ein Strafverfahren bei der Staatsanwaltschaft, beim Gericht oder bei einer Behörde geführt wird.“
  * § 38 Abs 3 Satz 1: „Der Fristsetzungsantrag hat zu enthalten:“
  * § 38 Abs 3 Z 1: „die Bezeichnung des Verwaltungsgerichtes, dessen Entscheidung in der Rechtssache begehrt wird,“
  * § 38 Abs 3 Z 2: „den Sachverhalt,“
  * § 38 Abs 3 Z 3: „das Begehren, dem Verwaltungsgericht für die Entscheidung eine Frist zu setzen,“
  * § 38 Abs 3 Z 4: „die Angaben, die erforderlich sind, um glaubhaft zu machen, dass die Antragsfrist gemäß Abs. 1 abgelaufen ist.“
  * § 38 Abs 4 Satz 1: „Auf Fristsetzungsanträge sind die §§ 33 Abs. 1 und 34 Abs. 1, 2 und 3 sinngemäß anzuwenden.“
  * § 38 Abs 4 Satz 2: „In allen sonstigen Fällen ist dem Verwaltungsgericht aufzutragen, innerhalb einer Frist von bis zu drei Monaten, in Verfahren gemäß Art. 130 Abs. 1a B-VG jedoch innerhalb einer Frist von bis zu vier Wochen, das Erkenntnis oder den Beschluss zu erlassen und eine Ausfertigung, Abschrift oder Kopie desselben dem Verwaltungsgerichtshof vorzulegen oder anzugeben, warum eine Verletzung der Entscheidungspflicht nicht vorliegt.“
  * § 38 Abs 4 Satz 3: „Die Frist kann einmal verlängert werden, wenn das Verwaltungsgericht das Vorliegen von in der Sache gelegenen Gründen nachzuweisen vermag, die eine fristgerechte Erlassung des Erkenntnisses oder Beschlusses unmöglich machen.“
  * § 38 Abs 4 Satz 4: „Wird das Erkenntnis oder der Beschluss erlassen, so ist das Verfahren über den Fristsetzungsantrag einzustellen.“
* **§ 38a VwGG:**
  * § 38a Abs 1 Satz 1: „Ist beim Verwaltungsgerichtshof eine erhebliche Anzahl von Verfahren über Revisionen anhängig, in denen gleichartige Rechtsfragen zu lösen sind, oder besteht Grund zur Annahme, dass eine erhebliche Anzahl solcher Revisionen eingebracht werden wird, so kann der Verwaltungsgerichtshof dies mit Beschluss aussprechen.“
  * § 38a Abs 1 Satz 2: „Ein solcher Beschluss hat zu enthalten:“
  * § 38a Abs 1 Z 1: „die in diesen Verfahren anzuwendenden Rechtsvorschriften;“
  * § 38a Abs 1 Z 2: „die auf Grund dieser Rechtsvorschriften zu lösenden Rechtsfragen;“
  * § 38a Abs 1 Z 3: „die Angabe, welche der Revisionen der Verwaltungsgerichtshof behandeln wird.“
  * § 38a Abs 1 Schlussteil: „Die Beschlüsse werden von dem nach der Geschäftsverteilung zuständigen Senat gefasst.“
  * § 38a Abs 2: „Beschlüsse gemäß Abs. 1 verpflichten, soweit es sich bei den darin genannten Rechtsvorschriften zumindest auch um Gesetze, politische, gesetzändernde oder gesetzesergänzende Staatsverträge oder Staatsverträge, durch die die vertraglichen Grundlagen der Europäischen Union geändert werden, handelt, den Bundeskanzler oder den zuständigen Landeshauptmann, ansonsten die zuständige oberste Behörde des Bundes oder des Landes zu ihrer unverzüglichen Kundmachung.“
  * § 38a Abs 3 Satz 1: „Mit Ablauf des Tages der Kundmachung des Beschlusses gemäß Abs. 1 treten folgende Wirkungen ein:“
  * § 38a Abs 3 Z 1 Satz 1: „in Rechtssachen, in denen ein Verwaltungsgericht die im Beschluss genannten Rechtsvorschriften anzuwenden und eine darin genannte Rechtsfrage zu beurteilen hat:“
  * § 38a Abs 3 Z 1 lit a: „Es dürfen nur solche Handlungen vorgenommen oder Anordnungen und Entscheidungen getroffen werden, die durch das Erkenntnis des Verwaltungsgerichtshofes nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“
  * § 38a Abs 3 Z 1 lit b: „Die Revisionsfrist beginnt nicht zu laufen; eine laufende Revisionsfrist wird unterbrochen.“
  * § 38a Abs 3 Z 1 lit c: „Die Frist zur Stellung eines Fristsetzungsantrages sowie in den Bundes- oder Landesgesetzen vorgesehene Entscheidungsfristen werden gehemmt.“
  * § 38a Abs 3 Z 2: „in allen beim Verwaltungsgerichtshof anhängigen Verfahren gemäß Abs. 1, die im Beschluss gemäß Abs. 1 nicht genannt sind: Es dürfen nur solche Handlungen vorgenommen oder Anordnungen und Entscheidungen getroffen werden, die durch das Erkenntnis des Verwaltungsgerichtshofes nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“
  * § 38a Abs 4 Satz 1: „In seinem Erkenntnis fasst der Verwaltungsgerichtshof seine Rechtsanschauung in einem oder mehreren Rechtssätzen zusammen, die nach Maßgabe des Abs. 2 unverzüglich kundzumachen sind.“
  * § 38a Abs 4 Satz 2: „Mit Ablauf des Tages der Kundmachung beginnt eine unterbrochene Revisionsfrist neu zu laufen und enden die sonstigen Wirkungen des Abs. 3.“
* **§ 38b VwGG:**
  * § 38b Abs 1 Satz 1: „Beschlüsse des Verwaltungsgerichtshofes, dem Gerichtshof der Europäischen Union eine Frage zur Vorabentscheidung nach Art. 267 des Vertrags über die Arbeitsweise der Europäischen Union vorzulegen, sind den Parteien zuzustellen.“
  * § 38b Abs 1 Satz 2: „Hat der Verwaltungsgerichtshof einen solchen Beschluss gefasst, so darf er bis zum Einlangen der Vorabentscheidung nur solche Handlungen vornehmen und nur solche Anordnungen und Entscheidungen treffen, die durch die Vorabentscheidung nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“
  * § 38b Abs 2: „Ist die beantragte Vorabentscheidung noch nicht ergangen und hat der Verwaltungsgerichtshof die Bestimmung, die Gegenstand seines Vorabentscheidungsantrages war, nicht mehr anzuwenden, so hat er diesen unverzüglich zurückzuziehen.“Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 38, § 38a und § 38b (je 0 Treffer; 0 Treffer heißt nur, dass unter der Norm „VwGG §38“ usw. im RIS (Justiz) nichts verzeichnet ist). Nicht abgefragt: VwGH und VfGH; gerade zu § 38 gibt es dort viel Rechtsprechung, die hier fehlt. Für die Eingabengebühr bei Fristsetzungsanträgen siehe `AustrianLawLean.VwGG.Eingabengebuehr`.

## Spannungen

**Wortlautfragen, nicht entschieden:**
* **Beginn der Frist des § 38 Abs 1:** Der Text nennt Dauer („binnen sechs Monaten“ oder die gesetzlich bestimmte Frist), aber nicht den Beginn. Das Modell nimmt den Beginn als Eingang (Eingang der Beschwerde, wie bei der Entscheidungsfrist nach § 8 VwGVG) und führt ihn als Eingabe (Beginn).
* **Verschiebung des Fristendes:** Der Endtag verschiebt sich über freie Tage nach den Bausteinen der Entscheidungsfrist im VwGVG (`AustrianLawLean.VwGVG.Beschwerde.entscheidungsfristEnde`), nicht, weil § 38 es sagt, sondern wegen der Anwendung des AVG nach § 62 Abs 1 VwGG; ob das für diese Frist gilt, ist nicht entschieden.
* **Geltung des Eingangssatzes in Abs 2 Z 3:** „in Verwaltungsstrafsachen und Finanzstrafsachen“ steht vor lit a und lit b; das Modell liest, dass der Satz beide Buchstaben einschränkt (`nichtEingerechnet_z3_nur_in_strafsachen`).
* **Beginn der Auftragsfrist (§ 38 Abs 4 Satz 2):** Der Text sagt nur, die Frist betrage bis zu drei Monate (vier Wochen). Das Modell lässt sie mit der Zustellung des Auftrags an das Verwaltungsgericht beginnen (Lesart nach § 62 Abs 1 VwGG iVm den Fristbausteinen des AVG, der Ereignistag zählt nicht mit); der Beginn ist eine Eingabe.
* **Einmalige Verlängerung (§ 38 Abs 4 Satz 3):** Der Text begrenzt die Zahl der Verlängerungen, nicht ihre Dauer.
* **Nicht begonnene Revisionsfrist (§ 38a Abs 3 Z 1 lit b, Abs 4 Satz 2):** Abs 3 Z 1 lit b sagt, die Revisionsfrist beginne nicht zu laufen oder werde unterbrochen; Abs 4 Satz 2 lässt nur die „unterbrochene“ Revisionsfrist „neu“ laufen. Wann die nicht begonnene Frist beginnt, sagt der Text nicht (`revisionsfristEndeNachKundmachung` gibt dafür `none`).

## Befunde

* **Zeiten der Nichteinrechnung (`nichtEingerechnet_faelle`, `nichtEingerechnet_z3_nur_in_strafsachen`):** Z 1 und Z 2 zählen in jeder Sache, Z 3 nur in Verwaltungsstraf- und Finanzstrafsachen; beide Strafsachenarten rechnen gleich.
* **Antrag erst nach Ablauf (`fristsetzungsantragStellbar_grenzen`):** Am Endtag nicht, am Tag danach ja; entschieden verwehrt ihn; nicht eingerechnete Tage schieben den Beginn hinaus.
* **Inhalt (`inhaltFristsetzungsantrag_faelle`):** Fehlt Z 1 bis Z 3 feststehend, ist der Antrag mangelhaft, auch wenn die Glaubhaftmachung (Z 4) offen ist.
* **Auftragsfrist (`auftragsfristZulaessig_grenzen`):** Höchstens drei Monate, in Verfahren nach Art 130 Abs 1a B-VG höchstens vier Wochen; Ausnutzung bis zum Endtag zulässig, einen Tag später nicht.
* **Verlängerung (`verlaengerungMoeglich_faelle`):** Nur einmal; nach einer Verlängerung ist eine weitere ausgeschlossen, auch wenn die Gründe offen sind.
* **Einstellung des Verfahrens (`einstellungNachErkenntnis_faelle`):** Ist das Erkenntnis erlassen, ist einzustellen; wurde nur angegeben, warum keine Verletzung vorliegt, oder nichts getan, sagt Satz 4 nichts (`none`).
* **Gleichartige Rechtsfragen (`pilotbeschlussMoeglich_faelle`):** Möglich bei erheblicher Zahl anhängiger oder erwarteter Revisionen; ein feststehendes „ja“ in einem der beiden Fälle genügt, auch wenn der andere offen ist. Pflichtinhalt: Z 1 bis 3 (`beschlussInhaltVollstaendig`).
* **Kundmachung (`kundmachungsstelle_faelle`):** Bundeskanzler oder Landeshauptmann, wenn die Vorschriften zumindest auch Gesetze, politische, gesetzändernde oder gesetzesergänzende Staatsverträge oder Staatsverträge zur Änderung der Unionsgrundlagen sind; sonst die oberste Behörde des Bundes oder des Landes.
* **Wirkungen (`wirkung_faelle`, `wirkungBesteht_grenzen`, `revisionsfristEndeNachKundmachung_grenzen`):** Ab Ablauf des Kundmachungstages (also ab dem Folgetag) bis zum Ablauf des Tages der Kundmachung der Rechtssätze; Z 1 hat vier Wirkungen, Z 2 nur die Handlungsbeschränkung.
* **Handlungsbeschränkung (`handlungErlaubt_faelle`, `handlungErlaubt_feststehend_schlaegt_offen`):** Dieselbe Rechnung in § 38a Abs 3 und § 38b Abs 1 Satz 2: erlaubt ist eine Handlung, die vom Erkenntnis nicht beeinflusst werden kann, oder die die Frage nicht abschließend regelt und keinen Aufschub gestattet.
* **Zurückziehung des Vorabentscheidungsantrags (`rueckziehungspflicht_faelle`):** Nur, wenn die Entscheidung noch nicht ergangen und die Bestimmung nicht mehr anzuwenden ist.

**Annahmen:**
* Zeiträume der Nichteinrechnung überschneiden sich nicht (sonst würden Tage doppelt gezählt); ein Zeitraum zählt von seinem ersten bis zu seinem letzten Tag einschließlich.
* Die Länge der Revisionsfrist (§ 26, im Text zum ersten Teil des Gesetzes, nicht gelesen) ist eine Eingabe (Zahl der Wochen); die Revisionsfrist läuft nach den Bausteinen von `AustrianLawLean.AVG.Fristen` (Ereignistag zählt nicht mit).
* Die Wertungen (erhebliche Anzahl, Beeinflussbarkeit, Aufschub, Nachweis der Gründe, Anwendung der Bestimmung) sind Eingaben ohne Voreinstellung.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 81 Mutanten, 76 gültig, 73 getötet, 3 überlebt, 5 ungültig (Fehler in einer Definition).
* Überlebt: drei Vertauschungen von Argumenten bei `Wertung.und` oder `Wertung.oder` (äquivalent, die Verknüpfungen sind kommutativ).
* Sätze ohne brechenden Mutanten: keiner. Das Entfernen der Verschiebung des Fristendes in `auftragsfristZulaessig` bricht jetzt `auftragsfristZulaessig_wochenende_vier_wochen` und `auftragsfristZulaessig_wochenende_drei_monate`.

## Nicht modelliert

* @nicht-modelliert p38/abs2/satz1: Einleitungssatz der Aufzählung (durch Z 1 bis Z 3 in `nichtEingerechnet` abgebildet)
* @nicht-modelliert p38/abs4/satz1: Verweisnorm (§ 33 Abs 1 und § 34 Abs 1, 2, 3 sinngemäß für Fristsetzungsanträge); die Prüfungen stehen im Modul zu den §§ 33 bis 37a, eine eigene Prüfung ohne Art 133 Abs 4 B-VG ist hier nicht gebaut
* @nicht-modelliert p38a/abs1/satz2: Einleitungssatz der Pflichtbestandteile (durch Z 1 bis Z 3 in `beschlussInhaltVollstaendig` abgebildet)
* @nicht-modelliert p38a/abs1/s1: Zuständigkeit des nach der Geschäftsverteilung zuständigen Senats: Organisationsnorm ohne Zahl und ohne Frist
* @nicht-modelliert p38a/abs3/satz1: Einleitungssatz der Wirkungen (durch Z 1 und Z 2 in `wirkung` abgebildet)
* @nicht-modelliert p38a/abs3/z1/satz1: Einleitungssatz zu den Wirkungen in Rechtssachen der Verwaltungsgerichte (durch `Rechtssache.vwgAnwendung` und lit a bis c abgebildet)
* @nicht-modelliert p38a/abs4/satz1: Pflicht zur „unverzüglichen“ Kundmachung der Rechtssätze und deren Zusammenfassung im Erkenntnis: unbestimmter Zeitbegriff ohne Zahl; die Stelle der Kundmachung steht in `kundmachungsstelle` (Abs 2)
* @nicht-modelliert p38b/abs1/satz1: Zustellungspflicht für Beschlüsse über die Vorlage an den Gerichtshof der Europäischen Union ohne Frist und ohne Voraussetzung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38 bis 38b VwGG (Fristsetzungsantrag, Rechtssachen mit gleichartigen Rechtsfragen, Vorabentscheidung) | `nichtEingerechnet_faelle`, `fristsetzungsantragStellbar_grenzen`, `auftragsfristZulaessig_grenzen`, `wirkungBesteht_grenzen`, `handlungErlaubt_faelle`, `rueckziehungspflicht_faelle`

namespace AustrianLawLean.VwGG.Fristsetzungsantrag

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.VwGVG.Beschwerde (entscheidungsfristEnde saeumnisErhebbar)

/-! ## § 38 VwGG: Fristsetzungsantrag -/

/-- Ein Zeitraum von `von` bis `bis`, beide Tage eingeschlossen. -/
structure Zeitraum where
  /-- Erster Tag. -/
  von : Tag
  /-- Letzter Tag. -/
  bis : Tag
  deriving DecidableEq, Repr

/-- Zahl der Tage eines Zeitraums (0, wenn er verkehrt angegeben ist). -/
def Zeitraum.tage (z : Zeitraum) : Nat := if z.von ≤ z.bis then z.bis + 1 - z.von else 0

/-- **Satz (Grenzfälle, beidseitig):** Ein Tag zählt als ein Tag (beide Enden eingeschlossen), zwei aufeinanderfolgende Tage als zwei, zehn Tage als zehn; ein verkehrt angegebener Zeitraum zählt nicht. -/
theorem Zeitraum.tage_faelle :
    (Zeitraum.mk 5 5).tage = 1 ∧ (Zeitraum.mk 5 6).tage = 2 ∧ (Zeitraum.mk 1 10).tage = 10 ∧ (Zeitraum.mk 5 4).tage = 0 := by
  decide

/-- Die Art der Sache für § 38 Abs 2 Z 3. -/
inductive Sachenart where
  /-- Verwaltungsstrafsache. -/
  | verwaltungsstrafsache
  /-- Finanzstrafsache. -/
  | finanzstrafsache
  /-- Jede andere Sache. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Zeiträume, die nach § 38 Abs 2 nicht in die Frist eingerechnet werden. -/
structure Nichteinrechnung where
  /-- Z 1: Aussetzung des Verfahrens bis zur rechtskräftigen Entscheidung einer Vorfrage. -/
  aussetzungVorfrage : List Zeitraum
  /-- Z 2: Verfahren vor dem Verwaltungsgerichtshof, dem Verfassungsgerichtshof oder dem Gerichtshof der Europäischen Union. -/
  hoechstgerichtlicheVerfahren : List Zeitraum
  /-- Z 3 lit a: Zeit, in der nach einer gesetzlichen Vorschrift die Verfolgung nicht eingeleitet oder fortgesetzt werden kann. -/
  verfolgungGehindert : List Zeitraum
  /-- Z 3 lit b: Zeit eines Strafverfahrens wegen der Tat bei Staatsanwaltschaft, Gericht oder Behörde. -/
  strafverfahren : List Zeitraum
  deriving DecidableEq, Repr

/-- Summe der Tage einer Liste von Zeiträumen. -/
def summeTage (l : List Zeitraum) : Nat := l.foldl (fun acc z => acc + z.tage) 0

/-- § 38 Abs 2 Satz 1, Z 1, Z 2 und Z 3 lit a, lit b VwGG: Nicht in die Frist eingerechnet werden die Zeiten nach Z 1 und Z 2 und, in Verwaltungsstraf- und
    Finanzstrafsachen, die Zeiten nach Z 3 lit a und lit b.
    @key p38/abs2/z1
    @key p38/abs2/z2
    @key p38/abs2/z3/satz1
    @key p38/abs2/z3/lita
    @key p38/abs2/z3/litb -/
def nichtEingerechnet (art : Sachenart) (n : Nichteinrechnung) : Nat :=
  summeTage n.aussetzungVorfrage + summeTage n.hoechstgerichtlicheVerfahren +
    (match art with
     | .sonstige => 0
     | .verwaltungsstrafsache => summeTage n.verfolgungGehindert + summeTage n.strafverfahren
     | .finanzstrafsache => summeTage n.verfolgungGehindert + summeTage n.strafverfahren)

/-- **Satz (Beispiel):** Z 1 zehn Tage (1. bis 10. Tag), Z 2 drei Tage, Z 3 lit a vier Tage und lit b zwei Tage: in einer sonstigen Sache 13, in Straf- und
    Finanzstrafsachen 19. -/
theorem nichtEingerechnet_faelle :
    let n : Nichteinrechnung := ⟨[⟨1, 10⟩], [⟨20, 22⟩], [⟨30, 33⟩], [⟨40, 41⟩]⟩
    nichtEingerechnet .sonstige n = 13 ∧ nichtEingerechnet .verwaltungsstrafsache n = 19 ∧ nichtEingerechnet .finanzstrafsache n = 19 := by
  decide

/-- **Satz (Z 3 nur in Strafsachen):** Zeiten nach Z 3 zählen nur in Verwaltungsstraf- und Finanzstrafsachen; beide Arten rechnen gleich. -/
theorem nichtEingerechnet_z3_nur_in_strafsachen (n : Nichteinrechnung) :
    nichtEingerechnet .sonstige n = summeTage n.aussetzungVorfrage + summeTage n.hoechstgerichtlicheVerfahren ∧
    nichtEingerechnet .verwaltungsstrafsache n = nichtEingerechnet .finanzstrafsache n := by
  exact ⟨by simp [nichtEingerechnet], rfl⟩

/-- § 38 Abs 1 VwGG: Ein Fristsetzungsantrag kann erst gestellt werden, wenn das Verwaltungsgericht die Rechtssache nicht binnen sechs Monaten, bei einer
    gesetzlich kürzeren oder längeren Frist nicht binnen dieser (`monate`), entschieden hat; die Zeiten des Abs 2 werden nicht eingerechnet. `beginn`: Eingang
    (Annahme, siehe Spannungen). Wahr: der Antrag kann gestellt werden, frühestens am Tag nach dem Fristende.
    @key p38/abs1 -/
def fristsetzungsantragStellbar (k : Kalender) (beginn : Datum) (monate : Nat) (art : Sachenart) (n : Nichteinrechnung)
    (entschieden : Bool) (heute : Tag) : Bool :=
  saeumnisErhebbar k beginn monate (nichtEingerechnet art n) entschieden heute

/-- **Satz (Grenzfälle, beidseitig):** Eingang 4. 12. 2026, sechs Monate: Ende Freitag, 4. 6. 2027; am Endtag noch nicht stellbar, am Montag danach (7. 6. 2027)
    stellbar; entschieden verwehrt ihn; 30 nicht eingerechnete Tage schieben den Beginn hinaus. -/
theorem fristsetzungsantragStellbar_grenzen :
    let a : Datum := ⟨2026, 12, 4⟩
    let keine : Nichteinrechnung := ⟨[], [], [], []⟩
    let dreissig : Nichteinrechnung := ⟨[⟨1, 30⟩], [], [], []⟩
    fristsetzungsantragStellbar kalender2026 a 6 .sonstige keine false (tagNr 2027 6 4) = false ∧
    fristsetzungsantragStellbar kalender2026 a 6 .sonstige keine false (tagNr 2027 6 7) = true ∧
    fristsetzungsantragStellbar kalender2026 a 6 .sonstige keine true (tagNr 2027 6 7) = false ∧
    fristsetzungsantragStellbar kalender2026 a 6 .sonstige dreissig false (tagNr 2027 6 7) = false := by
  decide +kernel

/-- § 38 Abs 3 Z 1 bis Z 4 VwGG: Der Antrag hat zu enthalten die Bezeichnung des Verwaltungsgerichts (Z 1), den Sachverhalt (Z 2), das Begehren, dem Verwaltungsgericht
    eine Frist zu setzen (Z 3), und die Angaben, die erforderlich sind, um glaubhaft zu machen, dass die Antragsfrist abgelaufen ist (Z 4, Wertung). `ja`: der
    Inhalt entspricht; `nein`: es fehlt ein Bestandteil (Abs 3 verletzt); `offen`: es hängt an der Wertung.
    @key p38/abs3/satz1
    @key p38/abs3/z1
    @key p38/abs3/z2
    @key p38/abs3/z3
    @key p38/abs3/z4 -/
def inhaltFristsetzungsantrag (gerichtBezeichnet sachverhaltAngegeben begehrenGestellt : Bool) (angabenZurGlaubhaftmachung : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool gerichtBezeichnet)
    (Wertung.und (Wertung.ofBool sachverhaltAngegeben) (Wertung.und (Wertung.ofBool begehrenGestellt) angabenZurGlaubhaftmachung))

/-- **Satz (alle Ausgänge, feststehend schlägt offen):** Vollständig, Mangel in Z 1 bis 3 (auch bei offener Z 4), offen. -/
theorem inhaltFristsetzungsantrag_faelle :
    inhaltFristsetzungsantrag true true true .ja = .ja ∧ inhaltFristsetzungsantrag false true true .offen = .nein ∧
    inhaltFristsetzungsantrag true false true .ja = .nein ∧ inhaltFristsetzungsantrag true true false .ja = .nein ∧
    inhaltFristsetzungsantrag true true true .nein = .nein ∧ inhaltFristsetzungsantrag true true true .offen = .offen := by
  decide

/-- § 38 Abs 4 Satz 2 VwGG: Dem Verwaltungsgericht ist aufzutragen, binnen einer Frist von bis zu drei Monaten, in Verfahren nach Art 130 Abs 1a B-VG von bis zu vier
    Wochen, das Erkenntnis oder den Beschluss zu erlassen. Wahr: das gesetzte Ende (`gesetztesEnde`, Tag) liegt nicht nach dem spätesten zulässigen Ende;
    `zustellung`: der Tag der Zustellung des Auftrags an das Verwaltungsgericht (Lesart, siehe Spannungen). Das späteste Ende rückt nach § 33 Abs 2 AVG auf den
    nächsten Arbeitstag.
    @key p38/abs4/satz2 -/
def auftragsfristZulaessig (k : Kalender) (zustellung : Datum) (art130Abs1a : Bool) (gesetztesEnde : Tag) : Bool :=
  if art130Abs1a then decide (gesetztesEnde ≤ verschiebe k maxVerschiebung (zustellung.toTag + 28))
  else decide (gesetztesEnde ≤ verschiebe k maxVerschiebung (plusMonate zustellung 3).toTag)

/-- **Satz (Grenzfälle, beidseitig):** Zustellung am Montag, 7. 12. 2026: drei Monate enden Sonntag, 7. 3. 2027, verschoben auf Montag, 8. 3. 2027; vier Wochen enden Montag,
    4. 1. 2027. Am letzten Tag zulässig, einen Tag später nicht; bei Zustellung am Dienstag, 8. 12. 2026 enden vier Wochen am Dienstag, 5. 1. 2027 (ohne Verschiebung). -/
theorem auftragsfristZulaessig_grenzen :
    let b : Datum := ⟨2026, 12, 7⟩
    auftragsfristZulaessig kalender2026 b false (tagNr 2027 3 8) = true ∧ auftragsfristZulaessig kalender2026 b false (tagNr 2027 3 9) = false ∧
    auftragsfristZulaessig kalender2026 b true (tagNr 2027 1 4) = true ∧ auftragsfristZulaessig kalender2026 b true (tagNr 2027 1 5) = false ∧
    auftragsfristZulaessig kalender2026 ⟨2026, 12, 8⟩ true (tagNr 2027 1 5) = true ∧ auftragsfristZulaessig kalender2026 ⟨2026, 12, 8⟩ true (tagNr 2027 1 6) = false := by
  decide +kernel

/-- **Satz (Fristende auf einem freien Tag, vier Wochen):** Bei Zustellung am Samstag, 5. 12. 2026 fallen vier Wochen auf Samstag, 2. 1. 2027; das späteste Ende ist
    Montag, 4. 1. 2027 (Sonntag, 3. 1. ist frei). Der Montag ist noch zulässig, der Dienstag nicht; ohne die Verschiebung wäre schon der Montag zu spät. -/
theorem auftragsfristZulaessig_wochenende_vier_wochen :
    auftragsfristZulaessig kalender2026 ⟨2026, 12, 5⟩ true (tagNr 2027 1 2) = true ∧
    auftragsfristZulaessig kalender2026 ⟨2026, 12, 5⟩ true (tagNr 2027 1 4) = true ∧
    auftragsfristZulaessig kalender2026 ⟨2026, 12, 5⟩ true (tagNr 2027 1 5) = false := by
  decide +kernel

/-- **Satz (Fristende auf einem freien Tag, drei Monate):** Zustellung am Freitag, 6. 11. 2026:
    drei Monate enden Samstag, 6. 2. 2027, verschoben auf Montag, 8. 2. 2027. -/
theorem auftragsfristZulaessig_wochenende_drei_monate :
    auftragsfristZulaessig kalender2026 ⟨2026, 11, 6⟩ false (tagNr 2027 2 8) = true ∧
    auftragsfristZulaessig kalender2026 ⟨2026, 11, 6⟩ false (tagNr 2027 2 9) = false := by
  decide +kernel

/-- § 38 Abs 4 Satz 3 VwGG: Die Frist kann einmal verlängert werden, wenn das Verwaltungsgericht das Vorliegen von in der Sache gelegenen Gründen nachzuweisen
    vermag, die eine fristgerechte Erlassung unmöglich machen (`gruendeNachgewiesen`, Wertung). Nach einer Verlängerung ist eine weitere ausgeschlossen.
    @key p38/abs4/satz3 -/
def verlaengerungMoeglich (bereitsVerlaengert : Bool) (gruendeNachgewiesen : Wertung) : Wertung :=
  if bereitsVerlaengert then .nein else gruendeNachgewiesen

/-- **Satz (alle Ausgänge):** Erste Verlängerung nach der Wertung; zweite nie, auch bei offenen Gründen. -/
theorem verlaengerungMoeglich_faelle :
    verlaengerungMoeglich false .ja = .ja ∧ verlaengerungMoeglich false .nein = .nein ∧ verlaengerungMoeglich false .offen = .offen ∧
    verlaengerungMoeglich true .ja = .nein ∧ verlaengerungMoeglich true .offen = .nein := by
  decide

/-- Was das Verwaltungsgericht auf den Auftrag tut. -/
inductive Antwort where
  /-- Das Erkenntnis oder der Beschluss wird erlassen. -/
  | erkenntnisErlassen
  /-- Es wird angegeben, warum keine Verletzung der Entscheidungspflicht vorliegt. -/
  | verletzungVerneint
  /-- Nichts davon. -/
  | nichts
  deriving DecidableEq, Repr

/-- § 38 Abs 4 Satz 4 VwGG: Wird das Erkenntnis oder der Beschluss erlassen, ist das Verfahren über den Fristsetzungsantrag einzustellen. `some true`: einzustellen;
    `none`: Satz 4 sagt für die anderen Antworten nichts.
    @key p38/abs4/satz4 -/
def einstellungNachErkenntnis : Antwort → Option Bool
  | .erkenntnisErlassen => some true
  | .verletzungVerneint => none
  | .nichts => none

/-- **Satz (alle Ausgänge):** Nur die Erlassung führt zur Einstellung; die übrigen Antworten sind nicht geregelt (`none`, nicht „nicht einzustellen“). -/
theorem einstellungNachErkenntnis_faelle :
    einstellungNachErkenntnis .erkenntnisErlassen = some true ∧ einstellungNachErkenntnis .verletzungVerneint = none ∧
    einstellungNachErkenntnis .nichts = none := by
  decide

/-! ## § 38a VwGG: Rechtssachen mit gleichartigen Rechtsfragen -/

/-- § 38a Abs 1 Satz 1 VwGG: Ist beim Verwaltungsgerichtshof eine erhebliche Anzahl von Revisionsverfahren mit gleichartigen Rechtsfragen anhängig (Wertung) oder
    besteht Grund zur Annahme, dass eine erhebliche Anzahl solcher Revisionen eingebracht werden wird (Wertung), kann er dies mit Beschluss aussprechen.
    `ja`: Der Ausspruch ist zulässig; `nein`: Abs 1 Satz 1 gibt die Befugnis nicht.
    @key p38a/abs1/satz1 -/
def pilotbeschlussMoeglich (anhaengigErheblich zuErwartenErheblich : Wertung) : Wertung := Wertung.oder anhaengigErheblich zuErwartenErheblich

/-- **Satz (alle Ausgänge, feststehend schlägt offen):** Ein feststehender Fall genügt; beide verneint ist nein; sonst offen. -/
theorem pilotbeschlussMoeglich_faelle :
    pilotbeschlussMoeglich .ja .offen = .ja ∧ pilotbeschlussMoeglich .offen .ja = .ja ∧
    pilotbeschlussMoeglich .nein .nein = .nein ∧ pilotbeschlussMoeglich .nein .offen = .offen := by
  decide

/-- § 38a Abs 1 Satz 2, Z 1 bis Z 3 VwGG: Der Beschluss enthält die anzuwendenden Rechtsvorschriften (Z 1), die zu lösenden Rechtsfragen (Z 2) und die Angabe, welche
    der Revisionen der Verwaltungsgerichtshof behandeln wird (Z 3).
    @key p38a/abs1/z1
    @key p38a/abs1/z2
    @key p38a/abs1/z3 -/
def beschlussInhaltVollstaendig (rechtsvorschriften rechtsfragen behandelteRevisionen : Bool) : Bool :=
  rechtsvorschriften && rechtsfragen && behandelteRevisionen

/-- **Satz (beidseitig):** Nur mit allen drei Bestandteilen vollständig. -/
theorem beschlussInhaltVollstaendig_faelle :
    beschlussInhaltVollstaendig true true true = true ∧ beschlussInhaltVollstaendig false true true = false ∧
    beschlussInhaltVollstaendig true false true = false ∧ beschlussInhaltVollstaendig true true false = false := by
  decide

/-- Die Stelle, die den Beschluss kundzumachen hat. -/
inductive Kundmachungsstelle where
  /-- Der Bundeskanzler. -/
  | bundeskanzler
  /-- Der zuständige Landeshauptmann. -/
  | landeshauptmann
  /-- Die zuständige oberste Behörde des Bundes. -/
  | obersteBehoerdeBund
  /-- Die zuständige oberste Behörde des Landes. -/
  | obersteBehoerdeLand
  deriving DecidableEq, Repr

/-- § 38a Abs 2 VwGG: Handelt es sich bei den genannten Rechtsvorschriften zumindest auch um Gesetze oder Staatsverträge der genannten Art, ist der Bundeskanzler
    oder der zuständige Landeshauptmann zur unverzüglichen Kundmachung verpflichtet, sonst die zuständige oberste Behörde des Bundes oder des Landes.
    `bund`: Bundesrecht (sonst Landesrecht).
    @key p38a/abs2 -/
def kundmachungsstelle (zumindestAuchGesetzOderStaatsvertrag bund : Bool) : Kundmachungsstelle :=
  match zumindestAuchGesetzOderStaatsvertrag, bund with
  | true, true => .bundeskanzler
  | true, false => .landeshauptmann
  | false, true => .obersteBehoerdeBund
  | false, false => .obersteBehoerdeLand

/-- **Satz (alle Ausgänge).** -/
theorem kundmachungsstelle_faelle :
    kundmachungsstelle true true = .bundeskanzler ∧ kundmachungsstelle true false = .landeshauptmann ∧
    kundmachungsstelle false true = .obersteBehoerdeBund ∧ kundmachungsstelle false false = .obersteBehoerdeLand := by
  decide

/-- Auf welche Rechtssache sich die Wirkungen des § 38a Abs 3 beziehen. -/
inductive Rechtssache where
  /-- Z 1: Ein Verwaltungsgericht hat die genannten Vorschriften anzuwenden und eine genannte Rechtsfrage zu beurteilen. -/
  | vwgAnwendung
  /-- Z 2: Ein anderes beim Verwaltungsgerichtshof anhängiges Verfahren nach Abs 1, das im Beschluss nicht genannt ist. -/
  | vwghVerfahrenNichtGenannt
  /-- Jede andere Rechtssache. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Wirkungen, die Abs 3 anordnet. `false` heißt: Abs 3 ordnet sie nicht an (nicht: ausgeschlossen). -/
structure Wirkung where
  /-- Handlungen und Entscheidungen sind beschränkt (Z 1 lit a, Z 2). -/
  handlungenBeschraenkt : Bool
  /-- Die Revisionsfrist beginnt nicht zu laufen oder wird unterbrochen (Z 1 lit b). -/
  revisionsfristUnterbrochen : Bool
  /-- Die Frist für den Fristsetzungsantrag wird gehemmt (Z 1 lit c). -/
  fristsetzungsfristGehemmt : Bool
  /-- Gesetzliche Entscheidungsfristen werden gehemmt (Z 1 lit c). -/
  entscheidungsfristenGehemmt : Bool
  deriving DecidableEq, Repr

/-- § 38a Abs 3 Z 1 lit a bis c und Z 2 VwGG: Die Wirkungen nach der Art der Rechtssache.
    @key p38a/abs3/z1/lita
    @key p38a/abs3/z1/litb
    @key p38a/abs3/z1/litc
    @key p38a/abs3/z2 -/
def wirkung : Rechtssache → Wirkung
  | .vwgAnwendung => ⟨true, true, true, true⟩
  | .vwghVerfahrenNichtGenannt => ⟨true, false, false, false⟩
  | .sonstige => ⟨false, false, false, false⟩

/-- **Satz (alle Ausgänge):** Z 1 hat alle vier Wirkungen, Z 2 nur die Handlungsbeschränkung, andere Sachen keine. -/
theorem wirkung_faelle :
    wirkung .vwgAnwendung = ⟨true, true, true, true⟩ ∧ wirkung .vwghVerfahrenNichtGenannt = ⟨true, false, false, false⟩ ∧
    wirkung .sonstige = ⟨false, false, false, false⟩ := by
  decide

/-- § 38a Abs 3 Satz 1 und Abs 4 Satz 2 VwGG: Die Wirkungen treten mit Ablauf des Tages der Kundmachung des Beschlusses ein (`beschlussKundgemacht`) und enden mit
    Ablauf des Tages der Kundmachung der Rechtssätze (`rechtssaetzeKundgemacht`, `none`: noch nicht). Wahr am Tag `heute`, wenn `heute` nach dem ersten und nicht nach dem
    zweiten Tag liegt.
    @key p38a/abs3/satz1
    @key p38a/abs4/satz2 -/
def wirkungBesteht (beschlussKundgemacht : Tag) (rechtssaetzeKundgemacht : Option Tag) (heute : Tag) : Bool :=
  decide (beschlussKundgemacht < heute) && (match rechtssaetzeKundgemacht with
    | none => true
    | some e => decide (heute ≤ e))

/-- **Satz (Grenzfälle, beidseitig):** Am Tag der Kundmachung des Beschlusses noch nicht, am Folgetag ja; am Tag der Kundmachung der Rechtssätze noch, am Folgetag nicht mehr. -/
theorem wirkungBesteht_grenzen :
    wirkungBesteht 100 (some 200) 100 = false ∧ wirkungBesteht 100 (some 200) 101 = true ∧
    wirkungBesteht 100 (some 200) 200 = true ∧ wirkungBesteht 100 (some 200) 201 = false ∧
    wirkungBesteht 100 none 500 = true := by
  decide

/-- Lage einer Revisionsfrist bei Kundmachung des Beschlusses. -/
inductive RevisionsfristLage where
  /-- Die Frist lief und wurde unterbrochen. -/
  | unterbrochen
  /-- Die Frist hatte noch nicht begonnen. -/
  | nichtBegonnen
  deriving DecidableEq, Repr

/-- § 38a Abs 4 Satz 2 VwGG: Mit Ablauf des Tages der Kundmachung der Rechtssätze beginnt eine unterbrochene Revisionsfrist neu zu laufen. `wochen`: Länge der Revisionsfrist
    (Eingabe, § 26 im ersten Teil des Gesetzes). `none`: für die nicht begonnene Frist sagt der Satz nichts.
    @key p38a/abs4/satz2 -/
def revisionsfristEndeNachKundmachung (k : Kalender) (lage : RevisionsfristLage) (rechtssaetzeKundgemacht : Tag) (wochen : Nat) : Option Tag :=
  match lage with
  | .unterbrochen => some (fristEndeWochen k rechtssaetzeKundgemacht wochen)
  | .nichtBegonnen => none

/-- **Satz (Grenzfälle):** Rechtssätze kundgemacht am Montag, 7. 12. 2026; sechs Wochen enden Montag, 18. 1. 2027; die nicht begonnene Frist ist nicht geregelt. -/
theorem revisionsfristEndeNachKundmachung_grenzen :
    revisionsfristEndeNachKundmachung kalender2026 .unterbrochen (tagNr 2026 12 7) 6 = some (tagNr 2027 1 18) ∧
    revisionsfristEndeNachKundmachung kalender2026 .nichtBegonnen (tagNr 2026 12 7) 6 = none := by
  decide +kernel

/-! ## § 38b VwGG: Vorabentscheidungsverfahren -/

/-- § 38a Abs 3 Z 1 lit a und Z 2, § 38b Abs 1 Satz 2 VwGG: Handlungen und Entscheidungen sind nur erlaubt, wenn sie durch das Erkenntnis (die Vorabentscheidung)
    nicht beeinflusst werden können oder wenn sie die Frage nicht abschließend regeln und keinen Aufschub gestatten. Alle drei Merkmale sind Wertungen.
    @key p38b/abs1/satz2 -/
def handlungErlaubt (beeinflussbar regeltAbschliessend gestattetAufschub : Wertung) : Wertung :=
  Wertung.oder (Wertung.nicht beeinflussbar) (Wertung.und (Wertung.nicht regeltAbschliessend) (Wertung.nicht gestattetAufschub))

/-- **Satz (alle Ausgänge):** Unbeeinflussbar erlaubt; beeinflussbar und endgültig nicht; beeinflussbar, vorläufig und dringend erlaubt; sonst nein oder offen. -/
theorem handlungErlaubt_faelle :
    handlungErlaubt .nein .ja .ja = .ja ∧ handlungErlaubt .ja .ja .nein = .nein ∧
    handlungErlaubt .ja .nein .nein = .ja ∧ handlungErlaubt .ja .nein .ja = .nein ∧
    handlungErlaubt .ja .offen .nein = .offen := by
  decide

/-- **Satz (feststehend schlägt offen):** Eine feststehend unbeeinflussbare Handlung ist erlaubt, auch wenn die übrigen Merkmale offen sind; eine beeinflussbare, abschließend
    regelnde ist es nicht, auch wenn der Aufschub offen ist. -/
theorem handlungErlaubt_feststehend_schlaegt_offen :
    handlungErlaubt .nein .offen .offen = .ja ∧ handlungErlaubt .ja .ja .offen = .nein := by
  decide

/-- § 38b Abs 2 VwGG: Ist die beantragte Vorabentscheidung noch nicht ergangen und hat der Verwaltungsgerichtshof die Bestimmung, die Gegenstand seines Antrags war, nicht mehr
    anzuwenden (`bestimmungNochAnzuwenden`, Wertung), hat er den Antrag unverzüglich zurückzuziehen. `ja`: Pflicht; `nein`: keine Pflicht nach Abs 2.
    @key p38b/abs2 -/
def rueckziehungspflicht (vorabentscheidungErgangen : Bool) (bestimmungNochAnzuwenden : Wertung) : Wertung :=
  if vorabentscheidungErgangen then .nein else Wertung.nicht bestimmungNochAnzuwenden

/-- **Satz (alle Ausgänge):** Ist die Entscheidung ergangen, keine Pflicht (auch bei nicht mehr anzuwendender Bestimmung); sonst nach der Wertung. -/
theorem rueckziehungspflicht_faelle :
    rueckziehungspflicht true .nein = .nein ∧ rueckziehungspflicht false .nein = .ja ∧
    rueckziehungspflicht false .ja = .nein ∧ rueckziehungspflicht false .offen = .offen := by
  decide

end AustrianLawLean.VwGG.Fristsetzungsantrag
