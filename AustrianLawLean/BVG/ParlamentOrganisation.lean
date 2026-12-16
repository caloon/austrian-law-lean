import AustrianLawLean.BVG.Nationalrat
import AustrianLawLean.BVG.EUBeschluesse

/-!
# Parlamentsorgane: Geschäftsordnung, Informationsordnung, Öffentlichkeit, Berichte, Bundesratsmitglieder und Unterausschüsse (Art 30 bis 35 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 30 (`NOR40260253`), Art. 30a (`NOR40262607`), Art. 30b (`NOR40262608`), Art. 32 (`NOR12012624`), Art. 33 (`NOR12002707`), Art. 35 (`NOR40045759`).

Zitate:
* **Art. 30 B-VG:**
  * Art 30 Abs 1: „Der Nationalrat wählt aus seiner Mitte den Präsidenten, den zweiten und dritten Präsidenten.“
  * Art 30 Abs 2 Satz 1: „Die Geschäfte des Nationalrates werden auf Grund eines besonderen Bundesgesetzes geführt.“
  * Art 30 Abs 2 Satz 2: „Das Bundesgesetz über die Geschäftsordnung des Nationalrates kann nur bei Anwesenheit von mindestens der Hälfte der Mitglieder und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen beschlossen werden.“
  * Art 30 Abs 3 Satz 1: „Zur Unterstützung der parlamentarischen Aufgaben und zur Besorgung der Verwaltungsangelegenheiten im Bereich der Organe der Gesetzgebung des Bundes sowie gleichartiger Aufgaben und Verwaltungsangelegenheiten, die die in Österreich gewählten Mitglieder des Europäischen Parlaments betreffen, ist die Parlamentsdirektion berufen, die dem Präsidenten des Nationalrates untersteht.“
  * Art 30 Abs 3 Satz 2: „Für den Bereich des Bundesrates ist die innere Organisation der Parlamentsdirektion im Einvernehmen mit dem Vorsitzenden des Bundesrates zu regeln, dem bei Besorgung der auf Grund dieses Gesetzes dem Bundesrat übertragenen Aufgaben auch das Weisungsrecht zukommt.“
  * Art 30 Abs 4: „Dem Präsidenten des Nationalrates stehen insbesondere auch die Ernennung der Bediensteten der Parlamentsdirektion und alle übrigen Befugnisse in Personalangelegenheiten dieser Bediensteten zu.“
  * Art 30 Abs 5: „Der Präsident des Nationalrates kann den parlamentarischen Klubs zur Erfüllung parlamentarischer Aufgaben Bedienstete der Parlamentsdirektion zur Dienstleistung zuweisen.“
  * Art 30 Abs 6 Satz 1: „Bei der Vollziehung der nach diesem Artikel dem Präsidenten des Nationalrates zustehenden Verwaltungsangelegenheiten ist dieser oberstes Verwaltungsorgan und übt diese Befugnisse allein aus.“
  * Art 30 Abs 6 Satz 2: „Die Erlassung von Verordnungen steht dem Präsidenten des Nationalrates insoweit zu, als diese ausschließlich in diesem Artikel geregelte Verwaltungsangelegenheiten betreffen.“
  * Art 30 Abs 7 Satz 1: „Der Nationalrat und der Bundesrat haben Informationen von allgemeinem Interesse in einer für jedermann zugänglichen Art und Weise zu veröffentlichen, soweit und solange diese nicht nach Maßgabe des Art. 22a Abs. 2 zweiter Satz geheim zu halten sind.“
  * Art 30 Abs 7 Satz 2: „Nähere Bestimmungen treffen das Bundesgesetz über die Geschäftsordnung des Nationalrates und die Geschäftsordnung des Bundesrates.“
* **Art. 30a B-VG:**
  * Art 30a Satz 1: „Der besondere Schutz und die Geheimhaltung von Informationen und der Schutz personenbezogener Daten im Bereich des Nationalrates und des Bundesrates werden auf Grund eines besonderen Bundesgesetzes geregelt.“
  * Art 30a Satz 2: „Das Bundesgesetz über die Informationsordnung des Nationalrates und des Bundesrates kann vom Nationalrat nur in Anwesenheit von mindestens der Hälfte der Mitglieder und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen beschlossen werden.“
  * Art 30a Satz 3: „Es bedarf überdies der in Anwesenheit von mindestens der Hälfte der Mitglieder und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen zu erteilenden Zustimmung des Bundesrates.“
* **Art. 30b B-VG:**
  * Art 30b Abs 1: „Zur Erlassung von Disziplinarerkenntnissen und zur Entscheidung über Suspendierungen hinsichtlich der Beamten der Parlamentsdirektion, des Rechnungshofes, der Volksanwaltschaft und des Parlamentarischen Datenschutzkomitees wird bei der Parlamentsdirektion eine Disziplinarkommission eingerichtet.“
  * Art 30b Abs 2: „Die Mitglieder der Disziplinarkommission und die Disziplinaranwälte sind vom Präsidenten des Nationalrates, vom Präsidenten des Rechnungshofes und vom Vorsitzenden der Volksanwaltschaft zu bestellen.“
  * Art 30b Abs 3: „Die näheren Bestimmungen über die Organisation und das Verfahren der Disziplinarkommission sowie die Stellung und Bestellung der Disziplinaranwälte werden durch Bundesgesetz getroffen.“
* **Art. 32 B-VG:**
  * Art 32 Abs 1: „Die Sitzungen des Nationalrates sind öffentlich.“
  * Art 32 Abs 2: „Die Öffentlichkeit wird ausgeschlossen, wenn es vom Vorsitzenden oder von der im Bundesgesetz über die Geschäftsordnung des Nationalrates festgesetzten Anzahl der Mitglieder verlangt und vom Nationalrat nach Entfernung der Zuhörer beschlossen wird.“
* **Art. 33 B-VG:**
  * Art 33: „Wahrheitsgetreue Berichte über die Verhandlungen in den öffentlichen Sitzungen des Nationalrates und seiner Ausschüsse bleiben von jeder Verantwortung frei.“
* **Art. 35 B-VG:**
  * Art 35 Abs 1 Satz 1: „Die Mitglieder des Bundesrates und ihre Ersatzmitglieder werden von den Landtagen für die Dauer ihrer Gesetzgebungsperiode nach dem Grundsatz der Verhältniswahl gewählt, jedoch muss wenigstens ein Mandat der Partei zufallen, die die zweithöchste Anzahl von Sitzen im Landtag oder, wenn mehrere Parteien die gleiche Anzahl von Sitzen haben, die zweithöchste Zahl von Wählerstimmen bei der letzten Landtagswahl aufweist.“
  * Art 35 Abs 1 Satz 2: „Bei gleichen Ansprüchen mehrerer Parteien entscheidet das Los.“
  * Art 35 Abs 2: „Die Mitglieder des Bundesrates müssen nicht dem Landtag angehören, der sie entsendet; sie müssen jedoch zu diesem Landtag wählbar sein.“
  * Art 35 Abs 3: „Nach Ablauf der Gesetzgebungsperiode eines Landtages oder nach seiner Auflösung bleiben die von ihm entsendeten Mitglieder des Bundesrates so lange in Funktion, bis der neue Landtag die Wahl in den Bundesrat vorgenommen hat.“
  * Art 35 Abs 4: „Die Bestimmungen der Art. 34 und 35 können nur abgeändert werden, wenn im Bundesrat - abgesehen von der für seine Beschlussfassung überhaupt erforderlichen Stimmenmehrheit - die Mehrheit der Vertreter von wenigstens vier Ländern die Änderung angenommen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (OGH, `ris.py judikatur`, je Artikel): Art 30 ein Treffer, Art 33 sieben, Art 30a, 30b, 32 und 35 keine. VwGH und VfGH nicht abgefragt. Alle acht Rechtssätze gelesen:

* OGH RS0053607 (`ECLI:AT:OGH0002:1991:RS0053607`): »Der Stenographendienst ist ein parlamentarischer Hilfsdienst (Art 30 Abs 3 B-VG) der Organe der Gesetzgebung des Bundes.« Der Rechtssatz folgert daraus, dass die Parlamentsdirektion zur Aushilfe nach Art 22 B-VG nicht verhalten ist. Das betrifft die Aufgabenabgrenzung der Parlamentsdirektion (Art 30 Abs 3, nicht modelliert) und trägt das Modell nicht.
* OGH RS0113402 (`ECLI:AT:OGH0002:2000:RS0113402`): »Wenn ein Abgeordneter zum Nationalrat die im Plenum gemachten ehrverletzenden Äußerungen auf einer Pressekonferenz wiederholt, besteht weder der Schutz der beruflichen Immunität nach Art 57 B-VG noch der sachlichen Immunität nach Art 33 B-VG.« Im Modell: `Berichtsfall.wiederholungDurchAbgeordneten` ergibt `nein` (Art 33 greift nicht). Rechtsprechungssatz, der über den Wortlaut hinausgeht (Einschränkung).
* OGH RS0053366 (`ECLI:AT:OGH0002:1959:RS0053366`): »Die Ansicht, daß nicht nur die Wiedergabe des Verlaufes solcher Verhandlungen, sondern auch die Erörterung von dort gemachten Äußerungen oder Erwiderungen darauf sachliche Immunität genießen, steht mit dem Wortlaut dieser gesetzlichen Bestimmungen nicht im Einklang und kann auch nicht im Wege der Auslegung aus ihnen abgeleitet werden«. Im Modell: `Berichtsfall.eroerterung` ergibt `nein`. Der Rechtssatz bezieht sich auf diese gesetzlichen Bestimmungen (PresseG und B-VG); die Übertragung auf Art 33 B-VG ist eine Lesart.
* OGH RS0125193 (`ECLI:AT:OGH0002:2009:RS0125193`): »Die Freiheit wahrheitsgemäßer Berichterstattung über die Verhandlungen in den öffentlichen Sitzungen des Nationalrates und seiner Ausschüsse ist in Art 33 B-VG garantiert und wird in § 30 MedienG auf die Sitzungen und Ausschüsse des Bundesrates, der Bundesversammlung oder eines Landtages erweitert.« Im Modell: Für einen Landtag ist das Ergebnis `offen`, weil die Erweiterung im MedienG steht, nicht im B-VG (`geltungsgrund`). Dass Art 37 Abs 3 Satz 3 und Art 39 Abs 3 Art 33 selbst erstrecken, steht im Wortlaut.
* OGH RS0053375 (`ECLI:AT:OGH0002:1977:RS0053375`) und RS0113403 (`ECLI:AT:OGH0002:2000:RS0113403`): Begründung für die Grenze der sachlichen Immunität beim Abgeordneten selbst; sie stützen `wiederholungDurchAbgeordneten` und werden hier nicht zitiert (Wortlaut siehe Zwischenspeicher).
* OGH RS0053370 (`ECLI:AT:OGH0002:1977:RS0053370`): Die sachliche Immunität gilt auch für wahrheitsgemäße Berichte über Landtage; Begründung aus der persönlichen Immunität. Das betrifft Landesverfassungsrecht und bleibt `offen` (siehe `geltungsgrund`).
* OGH RS0053360 (`ECLI:AT:OGH0002:1959:RS0053360`): betrifft den Entgegnungszwang nach dem PresseG, nicht Art 33; nicht einschlägig, gestrichen.

## Spannungen

### Art 33 B-VG deckt nach der Rechtsprechung nur den Bericht über den Verlauf, nicht die Wiederholung durch den Abgeordneten
**Art:** Einschränkung

**Wortlaut:** Art 33 B-VG „Wahrheitsgetreue Berichte über die Verhandlungen in den öffentlichen Sitzungen des Nationalrates und seiner Ausschüsse bleiben von jeder Verantwortung frei.“ (`NOR12002707`)

**Rechtsprechung:** OGH 6Ob79/00m, RS0113402: »Wenn ein Abgeordneter zum Nationalrat die im Plenum gemachten ehrverletzenden Äußerungen auf einer Pressekonferenz wiederholt, besteht weder der Schutz der beruflichen Immunität nach Art 57 B-VG noch der sachlichen Immunität nach Art 33 B-VG.«

**Modell:** `berichtFrei` ergibt für `Berichtsfall.wiederholungDurchAbgeordneten` stets `offen`, auch bei öffentlicher Sitzung und wahrheitsgetreuer Wiedergabe (`bericht_beispiele`): Art 33 ist eine Freistellung und sagt nicht, wann eine Verantwortung besteht; dass der Schutz entfällt, sagt der Rechtssatz, nicht der Wortlaut. Das Modell übernimmt den Rechtssatz nicht als `nein`.

## Befunde

* **Das Quorum Hälfte anwesend, zwei Drittel der Stimmen steht fünfmal im B-VG (`quorumBeiderKammern`):** Art 30 Abs 2 Satz 2 (Geschäftsordnung des Nationalrates), Art 30a Satz 2 und 3 (Informationsordnung mit Zustimmung des Bundesrates), Art 37 Abs 2 Satz 2 (Geschäftsordnung des Bundesrates), Art 50 Abs 4 Satz 2 (Staatsverträge über die Grundlagen der Union) und Art 55 Abs 5 Satz 2 (Hauptausschuss); die Regel selbst ist `Verfassungsgesetz.beschlossen` (Nationalrat) bzw. `Bundesrat.zweidrittelBeschluss` (Bundesrat mit Mitgliederzahl als Parameter). Der Baustein für zwei Kammern ist `quorumBeiderKammern`; jede Kammer ist notwendig (`quorum_braucht_nationalrat`, `quorum_braucht_bundesrat`).
* **Die Geschäftsordnung des Nationalrates braucht dasselbe Quorum wie ein Verfassungsgesetz (`geschaeftsordnung_quorum`), ist also strenger als ein einfacher Beschluss (`geschaeftsordnung_strenger_als_einfach`).**
* **Art 32 kennt zwei Voraussetzungen für den Ausschluss der Öffentlichkeit (`zugang`):** das Verlangen und den Beschluss; ohne Beschluss bleibt es bei der Öffentlichkeit (`ohne_beschluss_oeffentlich`).
* **Art 33 gilt über Verweise auch für Bundesrat und Bundesversammlung (`geltungsgrund`, `bericht_beispiele`).**
* **Der Wortlaut von Art 35 Abs 1 lässt die zweite Stelle offen, wenn zwei Parteien die höchste Stärke teilen (`zweitstaerkste`):** Das Modell nimmt die Rangfolge nach Sitzen, dann Wählerstimmen und lässt es offen, wenn es keine zweite Stelle gibt (`zweitstaerkste_beispiele`); bei gleichen Ansprüchen entscheidet das Los (`los_nur_bei_mehreren`).
* **Die Änderung von Art 34 und 35 verlangt Mehrheiten in vier Ländern, nicht die Mehrheit der Länder (`aenderung_grenzen`):** vier Länder mit Mehrheit genügen, drei nicht; die Hälfte der Vertreter eines Landes ist keine Mehrheit.
* **Vier Artikel verlangen in jedem ständigen Unterausschuss mindestens ein Mitglied jeder im Hauptausschuss vertretenen Partei (`jedeParteiVertreten`):** Art 50d Abs 3, Art 52a Abs 1, Art 52b Abs 1 und Art 55 Abs 3; dieser Baustein steht hier, damit die Module `Staatsvertraege`, `Bundeshaushalt` und `Kontrolle` ihn teilen. Bei Auflösung des Nationalrates durch den Bundespräsidenten (Art 29 Abs 1) obliegt die Mitwirkung den Unterausschüssen (`mitwirkungNachPeriodenende`); für die Selbstauflösung und den Zeitablauf sagen die Artikel nichts (`offen`).

**Annahmen:** (1) Das Quorum rechnet mit der Mitgliederzahl 183 des Nationalrates aus der NRWO (`Verfassungsgesetz.mitglieder`); die Zahl der Bundesratsmitglieder ist Parameter; mindestens eine Ja-Stimme ist Modellannahme. (2) „Abgegebene Stimmen“ sind Ja plus Nein. (3) Die Zahl der Mitglieder, die den Ausschluss der Öffentlichkeit verlangen, steht im Geschäftsordnungsgesetz und ist Parameter; der Beschluss des Art 32 Abs 2 folgt Art 31. (4) Die Stärke einer Partei bemisst sich nach Sitzen, bei gleich vielen nach Wählerstimmen (Lesart des Wortlauts von Art 35 Abs 1). (5) Das Stimmenverhältnis in Art 35 Abs 4 wird als Zahl der Ja-Stimmen und Zahl der Vertreter je Land übergeben.

**Mutationstest** (`tools/mutiere.py`): 92 Mutanten, 77 gültig, 76 getötet, 1 überlebt. Der Überlebende ist das Vertauschen der Argumente von `Wertung.und` in `bundesratswahlEntspricht`; `Wertung.und` ist die Kleene-Konjunktion und vertauschbar, der Mutant ist gleichwertig. Sätze ohne brechenden Mutanten: `quorum_braucht_bundesrat` (`quorumBeiderKammern` ist eine Abkürzung für `EUBeschluesse.beschlussMitQuorum`; Mutationen des Rumpfes liegen dort), `angehoerigkeit_unerheblich` und `entsendung_beispiele` (`kannEntsandtWerden` gibt nur die Wertung zurück; von Hand mutiert zu `offen`: von `entsendung_beispiele` getötet), `unterausschuss_beispiele` (`jedeParteiVertreten`; von Hand `all` gegen `any`: getötet). Definitionen ohne gültigen Mutanten: `gleicheStaerke` (von Hand `=` gegen `≤` bei den Stimmen: getötet), `ausAnspruchsliste` (von Hand `[i]` gegen `offen`: getötet), `kannEntsandtWerden`, `jedeParteiVertreten` (siehe oben).

## Nicht modelliert

* @nicht-modelliert art30/abs1: Wahl der drei Präsidenten ohne eigene Mehrheits-, Frist- oder Ausnahmeregel (Mehrheit nach Art 31)
* @nicht-modelliert art30/abs2/satz1: Verweis auf ein besonderes Bundesgesetz (Geschäftsordnungsgesetz); der Inhalt steht nicht im B-VG
* @nicht-modelliert art30/abs3/satz1: Einrichtung der Parlamentsdirektion und Unterstellung unter den Präsidenten, Organisationsnorm ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art30/abs4: Personalbefugnisse des Präsidenten des Nationalrates, Zuständigkeitszuweisung ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art30/abs5: Ermächtigung zur Zuweisung von Bediensteten an Klubs im Ermessen des Präsidenten, ohne prüfbare Voraussetzung
* @nicht-modelliert art30/abs6/satz1: Stellung des Präsidenten als oberstes Verwaltungsorgan, Organisationsnorm ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art30/abs7/satz2: Verweis auf Geschäftsordnungsgesetz und Geschäftsordnung des Bundesrates; der Inhalt steht nicht im B-VG
* @nicht-modelliert art30a/t1/satz1: Verweis auf ein besonderes Bundesgesetz (Informationsordnung); der Inhalt steht nicht im B-VG
* @nicht-modelliert art30b/abs1: Einrichtung der Disziplinarkommission bei der Parlamentsdirektion, Organisationsnorm ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art30b/abs2: Bestellung der Mitglieder durch drei Organe, ohne Angabe, welches Organ wen bestellt; keine prüfbare Voraussetzung
* @nicht-modelliert art30b/abs3: Verweis auf ein Bundesgesetz für Organisation und Verfahren; der Inhalt steht nicht im B-VG

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 30 bis 35 B-VG, Bausteine für Art 50d, 51d, 52a, 52b, 55: Quorum „Hälfte anwesend, zwei Drittel“ für Geschäfts- und Informationsordnung (`quorumBeiderKammern`), Öffentlichkeit, sachliche Immunität der Berichte (OGH RS0113402, RS0053366, RS0125193), Wahl der Bundesratsmitglieder (zweitstärkste Partei, Los), Änderung von Art 34 und 35 (vier Länder), Veröffentlichungspflicht, Unterausschüsse | `quorum_braucht_nationalrat`, `quorum_braucht_bundesrat`, `geschaeftsordnung_strenger_als_einfach`, `bericht_beispiele`, `zweitstaerkste_beispiele`, `aenderung_grenzen`, `unterausschuss_beispiele`

namespace AustrianLawLean.BVG.ParlamentOrganisation

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton)
open Verfassungsgesetz (mitglieder)

/-! ## Das Quorum Hälfte anwesend, zwei Drittel der abgegebenen Stimmen (Art 30 Abs 2, Art 30a) -/

/-- Art 30 Abs 2 Satz 2: Das Bundesgesetz über die Geschäftsordnung des Nationalrates kann nur bei
    Anwesenheit von mindestens der Hälfte der Mitglieder und mit einer Mehrheit von zwei Dritteln der
    abgegebenen Stimmen beschlossen werden. Das ist dieselbe Regel wie für Verfassungsgesetze
    (`Verfassungsgesetz.beschlossen`, 183 Mitglieder, mindestens eine Ja-Stimme als Modellannahme).
    @key art30/abs2/satz2 -/
def geschaeftsordnungNationalratBeschlossen (anwesend ja nein : Nat) : Bool :=
  decide (Verfassungsgesetz.beschlossen anwesend ja nein)

/-- Das Quorum der Geschäftsordnung ist das der Verfassungsgesetze (Art 44 Abs 1): Was als
    Geschäftsordnung beschlossen ist, hat auch die Anwesenheit von 92 und eine Zweidrittelmehrheit; 92
    Anwesende mit 62 zu 30 genügen, 91 Anwesende oder 61 zu 31 nicht. -/
theorem geschaeftsordnung_quorum :
    geschaeftsordnungNationalratBeschlossen 92 62 30 = true ∧
    geschaeftsordnungNationalratBeschlossen 91 91 0 = false ∧
    geschaeftsordnungNationalratBeschlossen 92 61 31 = false ∧
    geschaeftsordnungNationalratBeschlossen 92 0 0 = false := by
  decide

/-- Die Geschäftsordnung ist strenger als ein einfacher Beschluss nach Art 31: Was nach Art 30 Abs 2
    beschlossen ist, erfüllt auch Art 31 (`Gesetzgebung.beschlussEinfach`). -/
theorem geschaeftsordnung_strenger_als_einfach (a j n : Nat)
    (h : geschaeftsordnungNationalratBeschlossen a j n = true) :
    Gesetzgebung.beschlussEinfach a j n = true := by
  have h' := of_decide_eq_true h
  have hv : Gesetzgebung.beschlussVerfassung a j n = true := by
    unfold Gesetzgebung.beschlussVerfassung
    exact decide_eq_true ⟨h', h'.2.1⟩
  exact Gesetzgebung.verfassung_strenger a j n hv

/-- Die Beschlüsse zweier Kammern mit dem Quorum Hälfte der Mitglieder anwesend, Mehrheit von zwei Dritteln
    der abgegebenen Stimmen: Nationalrat (183 Mitglieder, `nr` = anwesend, ja, nein) und Bundesrat (`m`
    Mitglieder, `br`); `none`: nicht abgestimmt. Das ist kein eigener Rumpf, sondern eine Abkürzung für
    `EUBeschluesse.beschlussMitQuorum` (die einzige Definition dieser Regel; sie besteht aus
    `Verfassungsgesetz.beschlossen` und `Bundesrat.zustimmungErteilt`), hier für Art 30a Satz 2 und 3.
    @key art30a/t1/satz2
    @key art30a/t1/satz3 -/
abbrev quorumBeiderKammern (m : Nat) (nr br : Option (Nat × Nat × Nat)) : Bool :=
  EUBeschluesse.beschlussMitQuorum m nr br

/-- Art 30a Satz 2 und 3: Das Bundesgesetz über die Informationsordnung braucht den Beschluss des
    Nationalrates und die Zustimmung des Bundesrates, beide mit dem Quorum. -/
def informationsordnungBeschlossen (m : Nat) (nr br : Option (Nat × Nat × Nat)) : Bool :=
  quorumBeiderKammern m nr br

/-- Jede Kammer ist notwendig: Ohne Beschluss des Nationalrates gibt es keinen Beschluss, auch bei
    Zustimmung des Bundesrates. -/
theorem quorum_braucht_nationalrat (m : Nat) (br : Option (Nat × Nat × Nat)) :
    quorumBeiderKammern m none br = false := by
  simp [quorumBeiderKammern, EUBeschluesse.beschlussMitQuorum]

/-- Ohne Zustimmung des Bundesrates gibt es keinen Beschluss, auch bei Beschluss des Nationalrates. -/
theorem quorum_braucht_bundesrat (m : Nat) (nr : Option (Nat × Nat × Nat)) :
    quorumBeiderKammern m nr none = false := by
  simp [quorumBeiderKammern, EUBeschluesse.beschlussMitQuorum, Bundesrat.zustimmungErteilt]

/-- Grenzfälle beidseitig bei 50 Mitgliedern des Bundesrates: Nationalrat 92 von 183 (62 zu 30) und
    Bundesrat 25 von 50 (20 zu 5) genügen; 91 im Nationalrat oder 24 im Bundesrat nicht; eine
    Mehrheit von nur 61 zu 31 im Nationalrat nicht. -/
theorem quorum_grenzen :
    informationsordnungBeschlossen 50 (some (92, 62, 30)) (some (25, 20, 5)) = true ∧
    informationsordnungBeschlossen 50 (some (91, 91, 0)) (some (25, 20, 5)) = false ∧
    informationsordnungBeschlossen 50 (some (92, 62, 30)) (some (24, 24, 0)) = false ∧
    informationsordnungBeschlossen 50 (some (92, 61, 31)) (some (25, 20, 5)) = false := by
  decide

/-! ## Parlamentsdirektion und Verordnungen des Präsidenten (Art 30 Abs 3 und 6) -/

/-- Art 30 Abs 3 Satz 2: Für den Bereich des Bundesrates ist die innere Organisation der Parlamentsdirektion im
    Einvernehmen mit dem Vorsitzenden des Bundesrates zu regeln. Fehlt das Einvernehmen, ist die Regelung
    nicht rechtmäßig (`nein`).
    @key art30/abs3/satz2 -/
def organisationBundesratsbereichRechtmaessig (einvernehmenMitVorsitzendem : Bool) : Wertung :=
  Wertung.ofBool einvernehmenMitVorsitzendem

/-- Art 30 Abs 3 Satz 2 zweiter Teil: Bei der Besorgung der dem Bundesrat auf Grund des B-VG übertragenen
    Aufgaben kommt dem Vorsitzenden des Bundesrates auch das Weisungsrecht zu (`ja`); für andere Aufgaben
    sagt der Satz nichts (`offen`).
    @key art30/abs3/satz2 -/
def weisungsrechtBundesratsvorsitz (aufgabeDemBundesratUebertragen : Bool) : Wertung :=
  if aufgabeDemBundesratUebertragen then .ja else .offen

/-- Art 30 Abs 6 Satz 2: Die Erlassung von Verordnungen steht dem Präsidenten des Nationalrates insoweit zu,
    als diese ausschließlich in Art 30 geregelte Verwaltungsangelegenheiten betreffen (`ja`); sonst sagt der
    Satz nichts (`offen`).
    @key art30/abs6/satz2 -/
def verordnungsbefugnisPraesident (betrifftAusschliesslichArt30 : Bool) : Wertung :=
  if betrifftAusschliesslichArt30 then .ja else .offen

/-- Alle Ausgänge. -/
theorem parlamentsdirektion_beispiele :
    organisationBundesratsbereichRechtmaessig true = .ja ∧ organisationBundesratsbereichRechtmaessig false = .nein ∧
    weisungsrechtBundesratsvorsitz true = .ja ∧ weisungsrechtBundesratsvorsitz false = .offen ∧
    verordnungsbefugnisPraesident true = .ja ∧ verordnungsbefugnisPraesident false = .offen := by
  decide

/-- Gemeinsamer Baustein für die Einberufung außerhalb der Tagungen des Nationalrates, wenn sich die
    Notwendigkeit ergibt (Art 51d Abs 1 Satz 3, Art 52a Abs 3, Art 55 Abs 2). Die Notwendigkeit ist eine
    Wertung (Eingabe). Außerhalb der Tagungen gilt sie unmittelbar; innerhalb der Tagungen sagt der Satz
    nichts (`offen`).
    Tritt nur über die Module `Bundeshaushalt` und `Kontrolle` in Erscheinung. -/
def einberufungAusserhalbTagung (ausserhalbDerTagung : Bool) (notwendigkeit : Wertung) : Wertung :=
  if ausserhalbDerTagung then notwendigkeit else .offen

/-- **Satz (Monotonie).** -/
theorem einberufung_monoton (a : Bool) : Monoton (fun w : Wertung => einberufungAusserhalbTagung a w) := by
  intro w w' h
  cases a
  · exact Wertung.verfeinert_refl _
  · exact h

/-- Beide Fälle. -/
theorem einberufung_beispiele :
    einberufungAusserhalbTagung true .ja = .ja ∧ einberufungAusserhalbTagung true .nein = .nein ∧
    einberufungAusserhalbTagung false .ja = .offen := by
  decide

/-! ## Öffentlichkeit der Sitzungen (Art 32) -/

/-- Zugang der Öffentlichkeit zu einer Sitzung des Nationalrates. -/
inductive Zugang where
  /-- Die Sitzung ist öffentlich (Art 32 Abs 1). -/
  | oeffentlich
  /-- Die Öffentlichkeit wird ausgeschlossen (Art 32 Abs 2). -/
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- Art 32 Abs 1 und 2: Die Sitzungen sind öffentlich; die Öffentlichkeit wird ausgeschlossen, wenn es
    der Vorsitzende oder die im Geschäftsordnungsgesetz festgesetzte Anzahl `goAnzahl` von Mitgliedern
    (`verlangende` haben es verlangt) verlangt und der Nationalrat nach Entfernung der Zuhörer den
    Ausschluss beschließt. Der Beschluss braucht die Anwesenheit eines Drittels und die Mehrheit der
    Stimmen (Art 31, `Gesetzgebung.beschlussEinfach`; Art 32 nennt kein eigenes Quorum). Fehlt das
    Verlangen oder der Beschluss, bleibt es bei Abs 1.
    @key art32/abs1
    @key art32/abs2 -/
def zugang (vorsitzenderVerlangt : Bool) (goAnzahl verlangende : Nat) (anwesend ja nein : Nat) : Zugang :=
  if (vorsitzenderVerlangt || decide (goAnzahl ≤ verlangende)) && Gesetzgebung.beschlussEinfach anwesend ja nein
  then .ausgeschlossen else .oeffentlich

/-- Beide Ausgänge sind erreichbar; Grenzfälle: bei einer Zahl von 20 verlangen 20 Mitglieder den
    Ausschluss, 19 nicht; ein Beschluss ohne Mehrheit (50 zu 50) schließt nicht aus; der Vorsitzende
    allein kann verlangen. -/
theorem zugang_grenzen :
    zugang false 20 20 100 60 30 = .ausgeschlossen ∧ zugang false 20 19 100 60 30 = .oeffentlich ∧
    zugang true 20 0 100 60 30 = .ausgeschlossen ∧ zugang true 20 0 100 50 50 = .oeffentlich ∧
    zugang true 20 0 60 40 20 = .oeffentlich := by
  decide

/-- Ohne Beschluss des Nationalrates bleibt die Sitzung öffentlich, wer auch immer verlangt. -/
theorem ohne_beschluss_oeffentlich (v : Bool) (g l a j n : Nat)
    (h : Gesetzgebung.beschlussEinfach a j n = false) : zugang v g l a j n = .oeffentlich := by
  simp [zugang, h]

/-! ## Berichte über Sitzungen (Art 33) -/

/-- Die Organe, deren öffentliche Sitzungen Art 33 oder die Verweise der Art 37 Abs 3 und Art 39 Abs 3
    erfassen, und ein Landtag, für den das B-VG nichts regelt. -/
inductive Organ where
  /-- Der Nationalrat (Art 33). -/
  | nationalrat
  /-- Ein Ausschuss des Nationalrates (Art 33). -/
  | nationalratsAusschuss
  /-- Der Bundesrat (Art 37 Abs 3 Satz 3). -/
  | bundesrat
  /-- Ein Ausschuss des Bundesrates (Art 37 Abs 3 Satz 3). -/
  | bundesratsAusschuss
  /-- Die Bundesversammlung (Art 39 Abs 3). -/
  | bundesversammlung
  /-- Ein Landtag: im B-VG nicht geregelt. -/
  | landtag
  deriving DecidableEq, Repr

/-- Was gesagt oder getan wird. -/
inductive Berichtsfall where
  /-- Bericht über die Verhandlungen in einer Sitzung. -/
  | verlaufDerVerhandlung
  /-- Erörterung dort gemachter Äußerungen oder Erwiderungen darauf (OGH RS0053366). -/
  | eroerterung
  /-- Der Abgeordnete wiederholt seine Äußerungen außerhalb (OGH RS0113402). -/
  | wiederholungDurchAbgeordneten
  deriving DecidableEq, Repr

/-- Gilt Art 33 für das Organ nach dem B-VG? Für Nationalrat und Ausschüsse unmittelbar, für Bundesrat,
    Bundesratsausschüsse und Bundesversammlung nach Art 37 Abs 3 Satz 3 und Art 39 Abs 3; für einen
    Landtag steht im B-VG nichts (`offen`; das MedienG erweitert die Freistellung, OGH RS0125193). -/
def geltungsgrund : Organ → Wertung
  | .landtag => .offen
  | _ => .ja

/-- Art 33: Wahrheitsgetreue Berichte über die Verhandlungen in den öffentlichen Sitzungen bleiben von
    jeder Verantwortung frei (`ja`). Art 33 ist nur eine Freistellung: Er sagt nicht, dass jeder andere
    Bericht verantwortlich macht. Ist der Bericht über den Verlauf nicht öffentlich oder nicht
    wahrheitsgetreu oder betrifft er die Erörterung der Äußerungen oder die Wiederholung durch den
    Abgeordneten selbst außerhalb der Sitzung, trägt Art 33 die Freiheit nicht, und das Ergebnis bleibt
    `offen`, nie `nein` (zur Rechtsprechung siehe die Spannung zu RS0113402).
    @key art33/t1 -/
def berichtFrei (o : Organ) (f : Berichtsfall) (oeffentlich : Bool) (wahrheitsgetreu : Wertung) : Wertung :=
  match f with
  | .verlaufDerVerhandlung =>
      Wertung.und (geltungsgrund o)
        (Wertung.und (if oeffentlich then Wertung.ja else Wertung.offen) (Wertung.oder wahrheitsgetreu .offen))
  | .eroerterung => .offen
  | .wiederholungDurchAbgeordneten => .offen

/-- **Satz (Monotonie):** Entscheidet man die Wahrheitstreue, ändert sich ein entschiedenes Ergebnis
    nie. -/
theorem bericht_monoton (o : Organ) (f : Berichtsfall) (oe : Bool) :
    Monoton (fun w : Wertung => berichtFrei o f oe w) := by
  intro w w' h
  cases f
  · simp only [berichtFrei]
    exact Wertung.und_mono (Wertung.verfeinert_refl _)
      (Wertung.und_mono (Wertung.verfeinert_refl _) (Wertung.oder_mono h (Wertung.verfeinert_refl _)))
  · exact Wertung.verfeinert_refl _
  · exact Wertung.verfeinert_refl _

/-- Ein wahrheitsgetreuer Bericht über eine öffentliche Sitzung ist frei, auch bei Bundesrat und
    Bundesversammlung; in allen anderen Fällen (nicht öffentlich, nicht wahrheitsgetreu, Erörterung,
    Wiederholung durch den Abgeordneten, Landtag) bleibt es `offen`: Art 33 sagt dazu nichts. -/
theorem bericht_beispiele :
    berichtFrei .nationalrat .verlaufDerVerhandlung true .ja = .ja ∧
    berichtFrei .bundesratsAusschuss .verlaufDerVerhandlung true .ja = .ja ∧
    berichtFrei .bundesversammlung .verlaufDerVerhandlung true .ja = .ja ∧
    berichtFrei .nationalrat .verlaufDerVerhandlung false .ja = .offen ∧
    berichtFrei .nationalrat .verlaufDerVerhandlung true .nein = .offen ∧
    berichtFrei .nationalrat .verlaufDerVerhandlung true .offen = .offen ∧
    berichtFrei .nationalrat .verlaufDerVerhandlung false .offen = .offen ∧
    berichtFrei .nationalrat .eroerterung true .ja = .offen ∧
    berichtFrei .nationalrat .wiederholungDurchAbgeordneten true .ja = .offen ∧
    berichtFrei .landtag .verlaufDerVerhandlung true .ja = .offen := by
  decide

/-! ## Mitglieder des Bundesrates: Wahl und Amtsdauer (Art 35) -/

/-- Eine Partei im Landtag: Kennung, Sitze und Wählerstimmen bei der letzten Landtagswahl. -/
structure Partei where
  /-- Kennung der Partei. -/
  id : Nat
  /-- Zahl der Sitze im Landtag. -/
  sitze : Nat
  /-- Zahl der Wählerstimmen bei der letzten Landtagswahl. -/
  stimmen : Nat
  deriving DecidableEq, Repr

/-- `a` ist stärker als `b`: mehr Sitze, bei gleich vielen Sitzen mehr Wählerstimmen. -/
def staerker (a b : Partei) : Bool :=
  decide (b.sitze < a.sitze ∨ (a.sitze = b.sitze ∧ b.stimmen < a.stimmen))

/-- Gleiche Ansprüche: gleich viele Sitze und gleich viele Wählerstimmen. -/
def gleicheStaerke (a b : Partei) : Bool :=
  decide (a.sitze = b.sitze ∧ a.stimmen = b.stimmen)

/-- Die Partei mit der höchsten Stärke (bei gleichen Ansprüchen irgendeine davon). -/
def staerkste (ps : List Partei) : Option Partei :=
  ps.foldl (fun acc p => match acc with
    | none => some p
    | some q => if staerker p q then some p else some q) none

/-- Die Partei an zweiter Stelle der Rangfolge nach Stärke (Sitze, dann Wählerstimmen). Haben mehrere
    die Stärke der Spitze, gibt es keine zweite Stelle. -/
def zweiteStelle (ps : List Partei) : Option Partei :=
  match staerkste ps with
  | none => none
  | some top => staerkste (ps.filter (fun p => staerker top p))

/-- Wer nach Art 35 Abs 1 Anspruch auf ein Mandat hat. -/
inductive Parteianspruch where
  /-- Genau eine Partei (ihre Kennung). -/
  | eindeutig (id : Nat)
  /-- Gleiche Ansprüche mehrerer Parteien (ihre Kennungen): das Los entscheidet (Satz 2). -/
  | los (ids : List Nat)
  /-- Es gibt keine zweite Stelle (weniger als zwei verschiedene Ansprüche): der Wortlaut sagt nicht,
      wer gemeint ist. -/
  | offen
  deriving DecidableEq, Repr

/-- Aus der Liste der Parteien mit gleichem Anspruch: keine (offen), eine (eindeutig) oder mehrere (Los). -/
def ausAnspruchsliste : List Nat → Parteianspruch
  | [] => .offen
  | [i] => .eindeutig i
  | i :: j :: t => .los (i :: j :: t)

/-- Art 35 Abs 1: Die Partei, die die zweithöchste Anzahl von Sitzen oder, wenn mehrere Parteien die
    gleiche Anzahl von Sitzen haben, die zweithöchste Zahl von Wählerstimmen aufweist (Lesart: zweite
    Stelle der Rangfolge nach Sitzen, dann Stimmen); bei gleichen Ansprüchen entscheidet das Los.
    @key art35/abs1/satz2 -/
def zweitstaerkste (ps : List Partei) : Parteianspruch :=
  match zweiteStelle ps with
  | none => .offen
  | some v => ausAnspruchsliste ((ps.filter (gleicheStaerke v)).map (·.id))

instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Parteianspruch :=
  AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Parteianspruch.offen

/-- Ein Los ergibt sich nur bei mindestens zwei Parteien mit gleichen Ansprüchen. -/
theorem los_nur_bei_mehreren (ps : List Partei) (l : List Nat) (h : zweitstaerkste ps = .los l) :
    2 ≤ l.length := by
  unfold zweitstaerkste at h
  split at h
  · cases h
  · generalize (ps.filter (gleicheStaerke _)).map (·.id) = m at h
    match m, h with
    | [], h => cases h
    | [_], h => cases h
    | i :: j :: t, h =>
      simp only [ausAnspruchsliste, Parteianspruch.los.injEq] at h
      subst h
      simp

/-- Die Reihenfolge der Parteien in der Liste ändert nichts: Eine spätere stärkere Partei wird erkannt. -/
theorem zweitstaerkste_reihenfolge :
    zweitstaerkste [⟨3, 12, 280⟩, ⟨2, 12, 300⟩, ⟨4, 3, 90⟩, ⟨1, 20, 500⟩] = .eindeutig 2 ∧
    zweitstaerkste [⟨4, 3, 90⟩, ⟨3, 12, 280⟩, ⟨1, 20, 500⟩, ⟨2, 12, 300⟩] = .eindeutig 2 ∧
    zweitstaerkste [⟨2, 12, 300⟩, ⟨1, 20, 500⟩] = .eindeutig 2 ∧
    staerkste [⟨2, 12, 300⟩, ⟨1, 20, 500⟩] = some ⟨1, 20, 500⟩ := by
  decide

/-- Landtag mit 4 Parteien: A hat 20 Sitze, B 12, C 12 (weniger Stimmen), D 3: B hat die
    zweithöchste Stärke. Bei gleichen Sitzen und Stimmen von B und C entscheidet das Los; eine einzige
    Partei hat keine zweite Stelle. -/
theorem zweitstaerkste_beispiele :
    zweitstaerkste [⟨1, 20, 500⟩, ⟨2, 12, 300⟩, ⟨3, 12, 280⟩, ⟨4, 3, 90⟩] = .eindeutig 2 ∧
    zweitstaerkste [⟨1, 20, 500⟩, ⟨2, 12, 300⟩, ⟨3, 12, 300⟩, ⟨4, 3, 90⟩] = .los [2, 3] ∧
    zweitstaerkste [⟨1, 20, 500⟩, ⟨2, 12, 300⟩] = .eindeutig 2 ∧
    zweitstaerkste [⟨1, 20, 500⟩] = .offen ∧ zweitstaerkste [] = .offen ∧
    zweitstaerkste [⟨1, 20, 500⟩, ⟨2, 20, 500⟩] = .offen ∧
    zweitstaerkste [⟨1, 20, 500⟩, ⟨2, 20, 400⟩, ⟨3, 5, 100⟩] = .eindeutig 2 := by
  decide

/-- Art 35 Abs 1 Satz 1: Dem Bundesrat muss wenigstens ein Mandat der Partei zufallen, die nach
    `zweitstaerkste` Anspruch hat; `mandate` gibt die Zahl der Mandate je Partei (Kennung) im
    Bundesrat an. Bei einem Los hängt es an dessen Ausgang: haben alle Kandidaten ein Mandat, ist es
    erfüllt, hat keiner eines, ist es verletzt, sonst offen.
    -/
def mandatGarantiert (z : Parteianspruch) (mandate : Nat → Nat) : Wertung :=
  match z with
  | .eindeutig i => Wertung.ofBool (decide (1 ≤ mandate i))
  | .los ids =>
      if ids.all (fun i => decide (1 ≤ mandate i)) then .ja
      else if ids.all (fun i => decide (mandate i = 0)) then .nein else .offen
  | .offen => .offen

/-- Art 35 Abs 1 Satz 1 im Ganzen: Die Mitglieder des Bundesrates werden von den Landtagen nach dem Grundsatz
    der Verhältniswahl gewählt, jedoch muss wenigstens ein Mandat der zweitstärksten Partei zufallen. Ob die
    Verteilung der Mandate dem Grundsatz der Verhältniswahl entspricht (`verhaeltniswahl`), regelt das
    Landesrecht und ist Eingabe (Wertung); die Garantie rechnet `mandatGarantiert`.
    @key art35/abs1/satz1 -/
def bundesratswahlEntspricht (verhaeltniswahl : Wertung) (z : Parteianspruch) (mandate : Nat → Nat) : Wertung :=
  Wertung.und verhaeltniswahl (mandatGarantiert z mandate)

/-- Beide Teile sind nötig: Ohne Mandat der zweitstärksten Partei ist die Wahl auch bei Verhältniswahl nicht
    richtig, bei offener Verhältniswahl bleibt es offen. -/
theorem bundesratswahl_beispiele :
    bundesratswahlEntspricht .ja (.eindeutig 2) (fun i => if i = 2 then 1 else 0) = .ja ∧
    bundesratswahlEntspricht .ja (.eindeutig 2) (fun _ => 0) = .nein ∧
    bundesratswahlEntspricht .offen (.eindeutig 2) (fun i => if i = 2 then 1 else 0) = .offen ∧
    bundesratswahlEntspricht .nein (.eindeutig 2) (fun i => if i = 2 then 1 else 0) = .nein := by
  decide

/-- Die Garantie ist bei eindeutiger Partei erfüllt oder verletzt, beim Los davon abhängig, ohne zweite
    Stelle offen. -/
theorem mandatGarantiert_beispiele :
    mandatGarantiert (.eindeutig 2) (fun i => if i = 2 then 1 else 0) = .ja ∧
    mandatGarantiert (.eindeutig 2) (fun _ => 0) = .nein ∧
    mandatGarantiert (.los [2, 3]) (fun i => if i = 2 then 1 else 0) = .offen ∧
    mandatGarantiert (.los [2, 3]) (fun _ => 1) = .ja ∧
    mandatGarantiert (.los [2, 3]) (fun _ => 0) = .nein ∧
    mandatGarantiert .offen (fun _ => 1) = .offen := by
  decide

/-- Art 35 Abs 2: Die Mitglieder des Bundesrates müssen nicht dem Landtag angehören, der sie
    entsendet; sie müssen jedoch zu diesem Landtag wählbar sein. Ob jemand wählbar ist, regelt das
    Landesrecht (Wertung). Die Zugehörigkeit zum Landtag ändert nichts (`angehoerigkeit_unerheblich`).
    @key art35/abs2 -/
def kannEntsandtWerden (_angehoertDemLandtag : Bool) (waehlbar : Wertung) : Wertung := waehlbar

/-- Die Zugehörigkeit zum Landtag ist für die Entsendung unerheblich. -/
theorem angehoerigkeit_unerheblich (w : Wertung) :
    kannEntsandtWerden true w = kannEntsandtWerden false w := rfl

/-- Wählbarkeit entscheidet: wählbar `ja`, nicht wählbar `nein`, offen `offen`. -/
theorem entsendung_beispiele :
    kannEntsandtWerden false .ja = .ja ∧ kannEntsandtWerden true .nein = .nein ∧
    kannEntsandtWerden false .offen = .offen := by
  decide

/-- Art 35 Abs 3: Nach Ablauf der Gesetzgebungsperiode eines Landtages oder nach seiner Auflösung bleiben
    die von ihm entsendeten Mitglieder so lange in Funktion, bis der neue Landtag die Wahl in den
    Bundesrat vorgenommen hat. Davor (Abs 1) sind sie es für die Dauer der Gesetzgebungsperiode.
    @key art35/abs3 -/
def imAmt (landtagsperiodeLaeuft neuerLandtagHatGewaehlt : Bool) : Bool :=
  landtagsperiodeLaeuft || !neuerLandtagHatGewaehlt

/-- Nach Ablauf der Periode bleibt das Mitglied im Amt, bis der neue Landtag gewählt hat. -/
theorem amt_nach_periodenende :
    imAmt false false = true ∧ imAmt false true = false ∧ imAmt true false = true := by
  decide

/-- Art 35 Abs 4: Die Zahl der Länder, in denen die Mehrheit der Vertreter im Bundesrat zugestimmt
    hat. `stimmen` enthält je Land (Zahl der Ja-Stimmen, Zahl der Vertreter). -/
def laenderMitMehrheit (stimmen : List (Nat × Nat)) : Nat :=
  (stimmen.filter (fun p => decide (p.2 < 2 * p.1))).length

/-- Art 35 Abs 4: Art 34 und 35 können nur abgeändert werden, wenn im Bundesrat, abgesehen von der für
    seine Beschlussfassung überhaupt erforderlichen Stimmenmehrheit (`beschlussMehrheit`), die Mehrheit
    der Vertreter von wenigstens vier Ländern zugestimmt hat.
    @key art35/abs4 -/
def aenderungArt34Art35Angenommen (beschlussMehrheit : Bool) (stimmen : List (Nat × Nat)) : Bool :=
  beschlussMehrheit && decide (4 ≤ laenderMitMehrheit stimmen)

/-- Grenzfälle beidseitig: Vier Länder mit Mehrheit genügen, drei nicht; die Hälfte der Vertreter ist
    keine Mehrheit; ohne die Beschlussmehrheit genügt auch die Zustimmung von vier Ländern nicht. -/
theorem aenderung_grenzen :
    aenderungArt34Art35Angenommen true [(3, 5), (3, 5), (2, 3), (3, 6), (1, 4), (0, 3)] = false ∧
    aenderungArt34Art35Angenommen true [(3, 5), (3, 5), (2, 3), (3, 6), (3, 6), (0, 3)] = false ∧
    aenderungArt34Art35Angenommen true [(3, 5), (3, 5), (2, 3), (4, 5), (1, 4), (0, 3)] = true ∧
    aenderungArt34Art35Angenommen false [(3, 5), (3, 5), (2, 3), (4, 5), (1, 4), (0, 3)] = false := by
  decide

/-! ## Informationen von allgemeinem Interesse (Art 30 Abs 7) -/

/-- Art 30 Abs 7 Satz 1: Nationalrat und Bundesrat haben Informationen von allgemeinem Interesse zu
    veröffentlichen, soweit und solange diese nicht nach Art 22a Abs 2 zweiter Satz geheim zu halten
    sind. Beide Merkmale sind Wertungen; eine feststehende Geheimhaltung schließt die Pflicht aus.
    @key art30/abs7/satz1 -/
def veroeffentlichungspflicht (allgemeinesInteresse geheimZuHalten : Wertung) : Wertung :=
  Wertung.und allgemeinesInteresse (Wertung.nicht geheimZuHalten)

/-- **Satz (Monotonie).** -/
theorem veroeffentlichung_monoton :
    Monoton (fun p : Wertung × Wertung => veroeffentlichungspflicht p.1 p.2) := by
  intro p p' h
  exact Wertung.und_mono h.1 (Wertung.nicht_mono h.2)

/-- Grenzfälle: allgemeines Interesse und keine Geheimhaltung: Pflicht; feststehende Geheimhaltung
    schlägt offenes Interesse; offene Geheimhaltung macht die Pflicht offen. -/
theorem veroeffentlichung_beispiele :
    veroeffentlichungspflicht .ja .nein = .ja ∧ veroeffentlichungspflicht .offen .ja = .nein ∧
    veroeffentlichungspflicht .ja .offen = .offen ∧ veroeffentlichungspflicht .nein .nein = .nein := by
  decide

/-! ## Ständige Unterausschüsse (Art 50d, 51d, 52a, 52b, 55) -/

/-- Art 50d Abs 3 Satz 2, Art 52a Abs 1 Satz 2, Art 52b Abs 1 Satz 2 und Art 55 Abs 3 Satz 2: Dem
    Unterausschuss muss mindestens ein Mitglied jeder im Hauptausschuss des Nationalrates vertretenen Partei
    angehören. `hauptausschuss` sind die Kennungen der dort vertretenen Parteien, `unterausschuss` die
    Parteien seiner Mitglieder. Ob eine Partei vertreten ist, nicht wie stark, ist die Frage.
    @key art50d/abs3/satz2
    @key art52a/abs1/satz2
    @key art52b/abs1/satz2
    @key art55/abs3/satz2 -/
def jedeParteiVertreten (hauptausschuss unterausschuss : List Nat) : Bool :=
  hauptausschuss.all (fun p => unterausschuss.contains p)

/-- Grenzfälle: Fehlt eine Partei, ist die Regel verletzt; ein Unterausschuss mit zusätzlichen Parteien
    ist in Ordnung (es kommt nur auf die Parteien des Hauptausschusses an). -/
theorem unterausschuss_beispiele :
    jedeParteiVertreten [1, 2, 3] [3, 1, 2] = true ∧ jedeParteiVertreten [1, 2, 3] [1, 2] = false ∧
    jedeParteiVertreten [1, 2] [1, 2, 7] = true ∧ jedeParteiVertreten [] [] = true := by
  decide

/-- Wer nach einer Auflösung des Nationalrates mitwirkt. -/
inductive Mitwirkung where
  /-- Der ständige Unterausschuss (Art 50d Abs 3 Satz 5, Art 51d Abs 1 Satz 2, Art 55 Abs 3 Satz 4). -/
  | staendigerUnterausschuss
  /-- Der Text bestimmt es nicht. -/
  | offen
  deriving DecidableEq, Repr

instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Mitwirkung :=
  AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Mitwirkung.offen

/-- Wird der Nationalrat nach Art 29 Abs 1 vom Bundespräsidenten aufgelöst, obliegt die Mitwirkung an der
    Vollziehung (ESM, Haushaltsführung, Hauptausschuss-Befugnisse) den ständigen Unterausschüssen. Für die
    Auflösung durch Gesetz (Art 29 Abs 2) und den Zeitablauf sagen diese Artikel nichts (`offen`).
    @key art50d/abs3/satz5
    @key art51d/abs1/satz2
    @key art55/abs3/satz4 -/
def mitwirkungNachPeriodenende : Nationalrat.Periodenende → Mitwirkung
  | .aufloesungBundespraesident => .staendigerUnterausschuss
  | .selbstaufloesung => .offen
  | .zeitablauf => .offen

/-- Nur die Auflösung nach Art 29 Abs 1 bestimmt den Unterausschuss. -/
theorem mitwirkung_nur_bei_abs1 :
    mitwirkungNachPeriodenende .aufloesungBundespraesident = .staendigerUnterausschuss ∧
    mitwirkungNachPeriodenende .selbstaufloesung = .offen ∧
    mitwirkungNachPeriodenende .zeitablauf = .offen := by
  decide

end AustrianLawLean.BVG.ParlamentOrganisation
