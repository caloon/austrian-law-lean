import AustrianLawLean.BVG.Gesetzgebung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Nationalrat: Sitz, Wahlbehörden, Gesetzgebungsperiode, Tagungen und Auflösung (Art 24 bis 29 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 24 (`NOR40045753`), Art. 25 (`NOR12002699`), Art. 26a (`NOR40188241`), Art. 27 (`NOR40087977`), Art. 28 (`NOR40105271`), Art. 29 (`NOR40045757`).

Zitate:
* **Art. 24 B-VG:**
  * Art 24: „Die Gesetzgebung des Bundes übt der Nationalrat gemeinsam mit dem Bundesrat aus.“
* **Art. 25 B-VG:**
  * Art 25 Abs 1: „Der Sitz des Nationalrates ist die Bundeshauptstadt Wien.“
  * Art 25 Abs 2: „Für die Dauer außerordentlicher Verhältnisse kann der Bundespräsident auf Antrag der Bundesregierung den Nationalrat in einen anderen Ort des Bundesgebietes berufen.“
* **Art. 26a B-VG:**
  * Art 26a Abs 1 Satz 1: „Die Durchführung und Leitung der Wahlen zum Europäischen Parlament, der Wahlen zum Nationalrat, der Wahl des Bundespräsidenten, von Volksabstimmungen und Volksbefragungen, die Mitwirkung bei der Überprüfung von Volksbegehren sowie die Mitwirkung bei der Durchführung von Europäischen Bürgerinitiativen obliegt Wahlbehörden, die vor jeder Wahl zum Nationalrat neu gebildet werden.“
  * Art 26a Abs 1 Satz 2: „Diesen haben als stimmberechtigte Beisitzer Vertreter der wahlwerbenden Parteien anzugehören, der Bundeswahlbehörde auch Richter des Dienst- oder Ruhestandes; die Zahl der Beisitzer ist in der Wahlordnung zum Nationalrat festzusetzen.“
  * Art 26a Abs 1 Satz 3: „Die nichtrichterlichen Beisitzer werden auf Grund von Vorschlägen der wahlwerbenden Parteien entsprechend ihrer bei der letzten Wahl zum Nationalrat festgestellten Stärke berufen.“
  * Art 26a Abs 1 Satz 4: „Im zuletzt gewählten Nationalrat vertretene wahlwerbende Parteien, die danach keinen Anspruch auf Berufung von Beisitzern hätten, sind jedoch berechtigt, einen Beisitzer für die Bundeswahlbehörde vorzuschlagen.“
  * Art 26a Abs 2 Satz 1: „Die Führung der Wählerevidenz und die Anlegung der entsprechenden Verzeichnisse bei einer Wahl zum Europäischen Parlament, einer Wahl zum Nationalrat, einer Wahl des Bundespräsidenten, einer Volksabstimmung und einer Volksbefragung obliegt der Gemeinde im übertragenen Wirkungsbereich.“
  * Art 26a Abs 2 Satz 2: „Die Speicherung der Daten der Wählerevidenzen erfolgt in einem zentralen Wählerregister, in dem auch Wählerevidenzen aufgrund der Landesgesetzgebung gespeichert werden können; die Länder und Gemeinden können diese Daten für solche Verzeichnisse in ihrem Zuständigkeitsbereich verwenden.“
* **Art. 27 B-VG:**
  * Art 27 Abs 1: „Die Gesetzgebungsperiode des Nationalrates dauert fünf Jahre, vom Tag seines ersten Zusammentrittes an gerechnet, jedenfalls aber bis zu dem Tag, an dem der neue Nationalrat zusammentritt.“
  * Art 27 Abs 2 Satz 1: „Der neugewählte Nationalrat ist vom Bundespräsidenten längstens innerhalb dreißig Tagen nach der Wahl einzuberufen.“
  * Art 27 Abs 2 Satz 2: „Diese ist von der Bundesregierung so anzuordnen, dass der neugewählte Nationalrat am Tag nach dem Ablauf des fünften Jahres der Gesetzgebungsperiode zusammentreten kann.“
* **Art. 28 B-VG:**
  * Art 28 Abs 1: „Der Bundespräsident beruft den Nationalrat in jedem Jahr zu einer ordentlichen Tagung ein, die nicht vor dem 15. September beginnen und nicht länger als bis zum 15. Juli des folgenden Jahres währen soll.“
  * Art 28 Abs 2 Satz 1: „Der Bundespräsident kann den Nationalrat auch zu außerordentlichen Tagungen einberufen.“
  * Art 28 Abs 2 Satz 2: „Wenn es die Bundesregierung oder mindestens ein Drittel der Mitglieder des Nationalrates oder der Bundesrat verlangt, ist der Bundespräsident verpflichtet, den Nationalrat zu einer außerordentlichen Tagung einzuberufen, und zwar so, dass der Nationalrat spätestens binnen zwei Wochen nach Eintreffen des Verlangens beim Bundespräsidenten zusammentritt; die Einberufung bedarf keiner Gegenzeichnung.“
  * Art 28 Abs 2 Satz 3: „Zur Einberufung einer außerordentlichen Tagung auf Antrag von Mitgliedern des Nationalrates oder auf Antrag des Bundesrates ist ein Vorschlag der Bundesregierung nicht erforderlich.“
  * Art 28 Abs 3: „Der Bundespräsident erklärt die Tagungen des Nationalrates auf Grund Beschlusses des Nationalrates für beendet.“
  * Art 28 Abs 4 Satz 1: „Bei Eröffnung einer neuen Tagung des Nationalrates innerhalb der gleichen Gesetzgebungsperiode werden die Arbeiten nach dem Stand fortgesetzt, in dem sie sich bei der Beendigung der letzten Tagung befunden haben.“
  * Art 28 Abs 4 Satz 2: „Bei Beendigung einer Tagung können einzelne Ausschüsse vom Nationalrat beauftragt werden, ihre Arbeiten fortzusetzen.“
  * Art 28 Abs 4 Satz 3: „Mit dem Beginn einer neuen Gesetzgebungsperiode gelten vom Nationalrat der vorangegangenen Gesetzgebungsperiode nicht erledigte Volksbegehren und an den Nationalrat gerichtete Bürgerinitiativen als Verhandlungsgegenstände des neu gewählten Nationalrates.“
  * Art 28 Abs 4 Satz 4: „Durch das Bundesgesetz über die Geschäftsordnung des Nationalrates kann dies auch für weitere Verhandlungsgegenstände des Nationalrates bestimmt werden.“
  * Art 28 Abs 5 Satz 1: „Innerhalb einer Tagung beruft der Präsident des Nationalrates die einzelnen Sitzungen ein.“
  * Art 28 Abs 5 Satz 2: „Wenn innerhalb einer Tagung die im Bundesgesetz über die Geschäftsordnung des Nationalrates festgesetzte Anzahl der Mitglieder des Nationalrates oder die Bundesregierung es verlangt, ist der Präsident verpflichtet, eine Sitzung einzuberufen.“
  * Art 28 Abs 5 Satz 3: „Nähere Bestimmungen trifft das Bundesgesetz über die Geschäftsordnung des Nationalrates, das auch eine Frist festzusetzen hat, innerhalb derer der Nationalrat zusammenzutreten hat.“
  * Art 28 Abs 6: „Für den Fall, dass die gewählten Präsidenten des Nationalrates an der Ausübung ihres Amtes verhindert oder deren Ämter erledigt sind, hat das Bundesgesetz über die Geschäftsordnung des Nationalrates Sonderbestimmungen über die Einberufung des Nationalrates zu treffen.“
* **Art. 29 B-VG:**
  * Art 29 Abs 1 Satz 1: „Der Bundespräsident kann den Nationalrat auflösen, er darf dies jedoch nur einmal aus dem gleichen Anlass verfügen.“
  * Art 29 Abs 1 Satz 2: „Die Neuwahl ist in diesem Fall von der Bundesregierung so anzuordnen, dass der neugewählte Nationalrat längstens am hundertsten Tag nach der Auflösung zusammentreten kann.“
  * Art 29 Abs 2: „Vor Ablauf der Gesetzgebungsperiode kann der Nationalrat durch einfaches Gesetz seine Auflösung beschließen.“
  * Art 29 Abs 3: „Nach einer gemäß Abs. 2 erfolgten Auflösung sowie nach Ablauf der Zeit, für die der Nationalrat gewählt ist, dauert die Gesetzgebungsperiode bis zum Tag, an dem der neugewählte Nationalrat zusammentritt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (OGH, `ris.py judikatur`, je Artikel): Art 24 ein Treffer, Art 25, 26a, 27, 28 und 29 keine. VwGH und VfGH nicht abgefragt.

* OGH RS0008831 (`ECLI:AT:OGH0002:1975:RS0008831`): »a) Gewaltentrennung: Der Oberste Gerichtshof weist es von sich, einen mangelhaften oder unbefriedigenden Gesetzestext zu korrigieren oder zu ergänzen, d.h. Aufgaben zu übernehmen, die verfassungsgemäß nicht der vollziehenden, sondern ausschließlich der gesetzgebenden Gewalt zukommen (SZ 40/154, EvBl 1972/159 = JBl 1972,538, EvBl 1973/29, RiZ 1973,15).« Eingeordnet: Der Rechtssatz stützt sich auf die Gewaltenteilung (Art 24 als Zuweisung der Gesetzgebung); er sagt nichts über Einberufung, Periode oder Auflösung und trägt das Modell nicht. Der zweite Teil des Rechtssatzes (Auslegung zum Nachteil eines Beschuldigten) betrifft das Strafrecht und ist hier nicht einschlägig.

## Spannungen

Keine belegten: Zu Art 25 bis 29 liegt im Zwischenspeicher keine Rechtsprechung vor, die vom Wortlaut abweicht.

## Befunde

* **Art 29 Abs 3 deckt die Auflösung durch den Bundespräsidenten nicht ab (`dauertBisZusammentritt`):** Abs 3 nennt die Auflösung nach Abs 2 und den Ablauf der Zeit; für Abs 1 steht dort nichts. Das Modell lässt es offen (`aufloesung_ausgaenge` und `nach_aufloesung`).
* **Der Tag des Zusammentrittes gehört nicht eindeutig zur alten Periode (`periodeLaeuft`):** „bis zum Tag“ lässt offen, ob der Tag mitzählt; am Zusammentrittstag ist das Ergebnis `offen` (`nach_zeitablauf`).
* **Zwei verschiedene Fristen bei der Einberufung (`einberufungFristgerecht`, `zusammentrittEntsprichtVorgabe`):** Die Einberufung ist binnen dreißig Tagen nach der Wahl vorzunehmen (Satz 1); der Zusammentritt soll am Tag nach dem fünften Jahr der Periode sein (Satz 2). Das Modell prüft beide getrennt.
* **Die Drittelgrenze (`mindestensDrittel`):** 61 von 183 genügen, 60 nicht (`bruchteile_grenzen`); ein Viertel (46) ist kein Drittel (`viertel_nicht_drittel`).
* **Der Bundesrat wirkt an der Selbstauflösung nicht mit (`selbstaufloesung_ohne_bundesrat`):** Art 42 Abs 5 nimmt die Auflösung des Nationalrates aus; Art 29 Abs 2 verlangt ein „einfaches Gesetz“, das Modell prüft den Beschluss nach Art 31.
* **Art 28 Abs 5 nennt nur die Pflicht (`sitzungsart`, `Einberufung.keinePflicht`):** Wo weder die Bundesregierung noch die nötige Zahl von Mitgliedern verlangt, ist die Pflicht nicht ausgelöst; ob der Präsident dann nach Ermessen einberufen darf, steht nicht im Text.

**Annahmen:** (1) Der Tag des ersten Zusammentrittes zählt für die fünf Jahre mit; die Klemmregel für den 29. Februar ist die von `Datum.plusJahre`. (2) „Folgendes Jahr“ in Art 28 Abs 1 ist das Jahr nach dem Beginnjahr der Tagung; Art 28 Abs 1 ist eine Sollvorschrift, eine Abweichung hat im Text keine Rechtsfolge. (3) Fristen sind Kalendertage ab dem Tag der Ursprungshandlung (30, 14 und 100 Tage); der Tag des Fristendes zählt noch dazu. (4) Der neue Nationalrat tritt nicht vor dem Ende der alten Periode zusammen. (5) Die Mitgliederzahl des Nationalrates (183) steht in der NRWO, nicht im B-VG.

**Mutationstest** (`tools/mutiere.py`): 85 Mutanten, 81 gültig, alle getötet, keiner überlebt. Sätze ohne brechenden Mutanten: `aufloesung_monoton`, `aufloesung_ausgaenge` und `selbstaufloesung_ohne_bundesrat` betreffen `aufloesungMoeglich`, das nur `Wertung.nicht` aufruft und keine mutierbare Stelle hat; ein von Hand eingesetzter Mutant (ohne `Wertung.nicht`) bricht die Beweise. Definitionen ohne gültigen Mutanten: `tagNachFuenftemJahr`, `einberufungFristgerecht`, `zusammentrittFristgerecht` (nur ein Aufruf von `plusJahre` bzw. `Datum.le`, ohne Literal); von Hand mutiert (`plusJahre` um ein Jahr verschoben, `le` gegen `lt`) und von `fuenf_jahre_beispiel`, `einberufung_grenze` und `verlangen_grenzen` getötet.

## Nicht modelliert

* @nicht-modelliert art24/t1: Zuweisung der Gesetzgebung des Bundes an Nationalrat und Bundesrat ohne Zahl, Frist oder Ausnahme; das Zusammenwirken beider (Hürden, Mehrheiten) steht in `Gesetzgebung.stand` und `Bundesrat.ausgang`
* @nicht-modelliert art26a/abs1/satz1: Zuständigkeitszuweisung (wer Wahlen durchführt) und Bildung der Wahlbehörden vor jeder Wahl, ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art26a/abs1/satz2: Zahl der Beisitzer steht ausdrücklich in der Wahlordnung zum Nationalrat, nicht im B-VG; das Modell kennt sie hier nicht
* @nicht-modelliert art26a/abs2/satz1: Zuständigkeitszuweisung der Wählerevidenz an die Gemeinde im übertragenen Wirkungsbereich, ohne Rechenregel
* @nicht-modelliert art26a/abs2/satz2: Ermächtigung zur Speicherung im zentralen Wählerregister und Datenverwendung durch Länder und Gemeinden, ohne prüfbare Voraussetzung
* @nicht-modelliert art28/abs3: Zusammenwirken von Beschluss des Nationalrates und Erklärung des Bundespräsidenten ohne eigenes Quorum (Art 31 gilt, siehe `Gesetzgebung.beschlussEinfach`)
* @nicht-modelliert art28/abs4/satz1: Grundsatz der Arbeitsfortsetzung nach dem Stand der letzten Tagung, ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art28/abs4/satz2: Ermächtigung des Nationalrates, einzelne Ausschüsse mit der Fortsetzung zu beauftragen (Ermessen, keine Voraussetzung)
* @nicht-modelliert art28/abs5/satz3: Verweis auf das Geschäftsordnungsgesetz für nähere Bestimmungen und die Frist; die Frist steht nicht im B-VG
* @nicht-modelliert art28/abs6: Auftrag an das Geschäftsordnungsgesetz, Sonderbestimmungen für verhinderte Präsidenten zu treffen; der Inhalt steht nicht im B-VG

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 24 bis 29 B-VG: Sitz, Wahlbehörden (Beisitzer), Gesetzgebungsperiode (fünf Jahre, offener Zusammentrittstag), Einberufung binnen 30 Tagen, Tagungen, Verlangen (Drittel, zwei Wochen), Auflösung (100 Tage), Selbstauflösung ohne Bundesrat | `bruchteile_grenzen`, `nach_zeitablauf`, `nach_aufloesung`, `verlangen_grenzen`, `neuwahl_grenze`, `selbstaufloesung_ohne_bundesrat`

namespace AustrianLawLean.BVG.Nationalrat

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton)
open Verfassungsgesetz (mitglieder)

/-! ## Bruchteile der Mitglieder (Art 28 Abs 2, Art 36 Abs 3, Art 53 Abs 1) -/

/-- „Mindestens ein Drittel“ von `m` Mitgliedern: `anzahl` Mitglieder genügen genau dann, wenn
    `3 * anzahl ≥ m` (bei 183 Mitgliedern 61). -/
def mindestensDrittel (m anzahl : Nat) : Bool := decide (m ≤ 3 * anzahl)

/-- „Mindestens ein Viertel“ von `m` Mitgliedern: `4 * anzahl ≥ m` (bei 183 Mitgliedern 46, bei 61
    Mitgliedern des Bundesrates 16). -/
def mindestensViertel (m anzahl : Nat) : Bool := decide (m ≤ 4 * anzahl)

/-- Grenzfälle beidseitig: 61 von 183 genügen für ein Drittel, 60 nicht; 46 von 183 genügen für ein
    Viertel, 45 nicht. -/
theorem bruchteile_grenzen :
    mindestensDrittel 183 61 = true ∧ mindestensDrittel 183 60 = false ∧
    mindestensViertel 183 46 = true ∧ mindestensViertel 183 45 = false := by
  decide

/-- Ein Drittel ist mehr als ein Viertel: Wer ein Drittel stellt, stellt auch ein Viertel. -/
theorem drittel_ist_viertel (m n : Nat) (h : mindestensDrittel m n = true) :
    mindestensViertel m n = true := by
  simp only [mindestensDrittel, mindestensViertel, decide_eq_true_eq] at *
  omega

/-- Ein Viertel genügt nicht für ein Drittel: bei 183 Mitgliedern sind 46 ein Viertel, aber kein
    Drittel. -/
theorem viertel_nicht_drittel : mindestensViertel 183 46 = true ∧ mindestensDrittel 183 46 = false := by
  decide

/-! ## Gesetzgebungsperiode (Art 27 Abs 1, Art 29 Abs 3) -/

/-- Art 27 Abs 1: Die Gesetzgebungsperiode dauert fünf Jahre.
    @key art27/abs1 -/
def periodeJahre : Nat := 5

/-- Art 27 Abs 1 und Abs 2 Satz 2: der Tag nach Ablauf des fünften Jahres, gerechnet vom Tag des
    ersten Zusammentrittes an. Lesart: Der Tag des ersten Zusammentrittes zählt mit; fünf Jahre ab
    dem 23. 10. 2024 enden mit Ablauf des 22. 10. 2029, der Tag danach ist der 23. 10. 2029 (Klemmregel
    des 29. Februar wie in `Datum.plusJahre`).
    @key art27/abs1
    @key art27/abs2/satz2 -/
def tagNachFuenftemJahr (ersterZusammentritt : Datum) : Datum :=
  ersterZusammentritt.plusJahre periodeJahre

/-- Beispiel: Erster Zusammentritt am 23. 10. 2024, der neue Nationalrat kann am 23. 10. 2029
    zusammentreten. -/
theorem fuenf_jahre_beispiel :
    tagNachFuenftemJahr ⟨2024, 10, 23⟩ = ⟨2029, 10, 23⟩ := by
  decide +kernel

/-- Wie die Gesetzgebungsperiode endet. -/
inductive Periodenende where
  /-- Ablauf der fünf Jahre (Art 27 Abs 1). -/
  | zeitablauf
  /-- Auflösung durch einfaches Gesetz (Art 29 Abs 2). -/
  | selbstaufloesung
  /-- Auflösung durch den Bundespräsidenten (Art 29 Abs 1). -/
  | aufloesungBundespraesident
  deriving DecidableEq, Repr

/-- Art 29 Abs 3 und Art 27 Abs 1: Dauert die Gesetzgebungsperiode nach ihrem Ende bis zum
    Zusammentritt des neugewählten Nationalrates? Abs 3 nennt nur die Auflösung nach Abs 2 und den
    Ablauf der Zeit; für die Auflösung durch den Bundespräsidenten nach Abs 1 sagt der Text nichts
    (`offen`).
    @key art29/abs3 -/
def dauertBisZusammentritt : Periodenende → Wertung
  | .zeitablauf => .ja
  | .selbstaufloesung => .ja
  | .aufloesungBundespraesident => .offen

/-- Läuft die Gesetzgebungsperiode am `tag`? `endtag` ist der erste Tag nach dem Ende (bei Zeitablauf
    der Tag nach dem fünften Jahr, sonst der Tag der Auflösung), `neuerNationalrat` der Tag, an dem
    der neugewählte Nationalrat zusammentritt. Am Tag des Zusammentrittes selbst sagt „bis zum Tag“
    nicht, ob er noch zur alten Periode gehört (`offen`). Annahme: der neue Nationalrat tritt nicht vor
    `endtag` zusammen.
    @key art27/abs1
    @key art29/abs3 -/
def periodeLaeuft (ende : Periodenende) (endtag : Datum) (neuerNationalrat : Option Datum)
    (tag : Datum) : Wertung :=
  if tag.lt endtag then .ja
  else match neuerNationalrat with
    | some n => if tag.lt n then dauertBisZusammentritt ende
                else if tag = n then .offen else .nein
    | none => dauertBisZusammentritt ende

/-- Vor dem Ende läuft die Periode, auch bei der Auflösung nach Art 29 Abs 1. -/
theorem vor_dem_ende_laeuft (e : Periodenende) (endtag : Datum) (n : Option Datum) (tag : Datum)
    (h : tag.lt endtag = true) : periodeLaeuft e endtag n tag = .ja := by
  simp [periodeLaeuft, h]

/-- Nach Zeitablauf und vor dem Zusammentritt läuft die Periode weiter („jedenfalls aber bis zu dem
    Tag“), am Tag des Zusammentrittes ist es offen, danach ist sie vorbei. -/
theorem nach_zeitablauf :
    periodeLaeuft .zeitablauf ⟨2029, 10, 23⟩ (some ⟨2029, 11, 5⟩) ⟨2029, 10, 30⟩ = .ja ∧
    periodeLaeuft .zeitablauf ⟨2029, 10, 23⟩ (some ⟨2029, 11, 5⟩) ⟨2029, 11, 5⟩ = .offen ∧
    periodeLaeuft .zeitablauf ⟨2029, 10, 23⟩ (some ⟨2029, 11, 5⟩) ⟨2029, 11, 6⟩ = .nein ∧
    periodeLaeuft .zeitablauf ⟨2029, 10, 23⟩ none ⟨2030, 1, 1⟩ = .ja ∧
    periodeLaeuft .zeitablauf ⟨2029, 10, 23⟩ (some ⟨2029, 10, 23⟩) ⟨2029, 10, 22⟩ = .ja := by
  decide +kernel

/-- Bei der Auflösung durch den Bundespräsidenten bleibt nach der Auflösung offen, ob die Periode
    bis zum Zusammentritt dauert (Abs 3 nennt diesen Fall nicht); bei der Auflösung nach Abs 2 dauert sie. -/
theorem nach_aufloesung :
    periodeLaeuft .aufloesungBundespraesident ⟨2025, 3, 1⟩ (some ⟨2025, 6, 9⟩) ⟨2025, 4, 1⟩ = .offen ∧
    periodeLaeuft .selbstaufloesung ⟨2025, 3, 1⟩ (some ⟨2025, 6, 9⟩) ⟨2025, 4, 1⟩ = .ja := by
  decide +kernel

/-- Ob die Periode nach dem Ende weiterläuft, ist genau bei der Auflösung durch den Bundespräsidenten offen
    (Art 29 Abs 3 nennt sie nicht), sonst `ja`. -/
theorem dauert_offen_gdw (e : Periodenende) :
    dauertBisZusammentritt e = .offen ↔ e = .aufloesungBundespraesident := by
  cases e <;> simp [dauertBisZusammentritt]

/-! ## Einberufung des neugewählten Nationalrates (Art 27 Abs 2) -/

/-- Art 27 Abs 2 Satz 1: spätester Tag der Einberufung, dreißig Tage nach der Wahl.
    @key art27/abs2/satz1 -/
def einberufungSpaetestens (wahltag : Datum) : Datum := wahltag.plusTage 30

/-- Art 27 Abs 2 Satz 1: Ist die Einberufung „längstens innerhalb dreißig Tagen nach der Wahl“
    erfolgt? Der dreißigste Tag zählt noch dazu.
    @key art27/abs2/satz1 -/
def einberufungFristgerecht (wahltag einberufung : Datum) : Bool :=
  einberufung.le (einberufungSpaetestens wahltag)

/-- Grenzfälle: Wahl am 29. 9. 2024; Einberufung am 29. 10. 2024 (30. Tag) ist rechtzeitig, am
    30. 10. 2024 nicht. -/
theorem einberufung_grenze :
    einberufungFristgerecht ⟨2024, 9, 29⟩ ⟨2024, 10, 29⟩ = true ∧
    einberufungFristgerecht ⟨2024, 9, 29⟩ ⟨2024, 10, 30⟩ = false := by
  decide +kernel

/-- Art 27 Abs 2 Satz 2: Die Bundesregierung ordnet die Einberufung so an, dass der neue Nationalrat am
    Tag nach Ablauf des fünften Jahres zusammentreten kann. Der geplante Zusammentritt entspricht der
    Vorgabe, wenn er auf diesen Tag fällt. Satz 1 und Satz 2 sind verschiedene Pflichten (die
    Einberufung binnen dreißig Tagen, der Zusammentritt am Tag nach der Periode).
    @key art27/abs2/satz2 -/
def zusammentrittEntsprichtVorgabe (ersterZusammentritt geplant : Datum) : Bool :=
  decide (geplant = tagNachFuenftemJahr ersterZusammentritt)

/-- Ein Zusammentritt einen Tag früher oder später entspricht der Vorgabe nicht. -/
theorem zusammentritt_vorgabe_grenze :
    zusammentrittEntsprichtVorgabe ⟨2024, 10, 23⟩ ⟨2029, 10, 23⟩ = true ∧
    zusammentrittEntsprichtVorgabe ⟨2024, 10, 23⟩ ⟨2029, 10, 22⟩ = false ∧
    zusammentrittEntsprichtVorgabe ⟨2024, 10, 23⟩ ⟨2029, 10, 24⟩ = false := by
  decide +kernel

/-! ## Tagungen (Art 28) -/

/-- Lage einer ordentlichen Tagung gegenüber dem Rahmen des Art 28 Abs 1. -/
inductive Tagungsrahmen where
  /-- Beginn nicht vor dem 15. September und Ende nicht nach dem 15. Juli des folgenden Jahres. -/
  | imRahmen
  /-- Weicht ab. Art 28 Abs 1 ist eine Sollvorschrift („währen soll“); der Text nennt keine
      Rechtsfolge einer Abweichung. -/
  | weichtAb
  deriving DecidableEq, Repr

/-- Art 28 Abs 1: Eine ordentliche Tagung soll nicht vor dem 15. September (des Beginnjahres) beginnen
    und nicht länger als bis zum 15. Juli des folgenden Jahres währen. Annahme: „folgendes Jahr“ ist das
    Jahr nach dem Beginnjahr.
    @key art28/abs1 -/
def ordentlicheTagung (beginn ende : Datum) : Tagungsrahmen :=
  if (⟨beginn.jahr, 9, 15⟩ : Datum).le beginn && ende.le ⟨beginn.jahr + 1, 7, 15⟩ then .imRahmen
  else .weichtAb

/-- Grenzfälle beidseitig: Beginn am 15. 9. ist im Rahmen, am 14. 9. nicht; Ende am 15. 7. ist im
    Rahmen, am 16. 7. nicht. -/
theorem tagung_grenzen :
    ordentlicheTagung ⟨2025, 9, 15⟩ ⟨2026, 7, 15⟩ = .imRahmen ∧
    ordentlicheTagung ⟨2025, 9, 14⟩ ⟨2026, 7, 15⟩ = .weichtAb ∧
    ordentlicheTagung ⟨2025, 9, 15⟩ ⟨2026, 7, 16⟩ = .weichtAb := by
  decide +kernel

/-- Wer eine außerordentliche Tagung verlangt (Art 28 Abs 2 Satz 2). -/
inductive Verlangender where
  /-- Die Bundesregierung. -/
  | bundesregierung
  /-- Mitglieder des Nationalrates (Zahl). -/
  | nationalratsmitglieder (anzahl : Nat)
  /-- Der Bundesrat. -/
  | bundesrat
  deriving DecidableEq, Repr

/-- Einberufung: Pflicht, Ermessen oder keine ausgelöste Pflicht. -/
inductive Einberufung where
  /-- Der Einberufende ist verpflichtet. -/
  | pflicht
  /-- Der Bundespräsident „kann“ einberufen (Art 28 Abs 2 Satz 1). -/
  | ermessen
  /-- Die Pflicht ist nicht ausgelöst; ob der Einberufende sonst nach Ermessen einberufen darf, sagt die
      Bestimmung nicht (Art 28 Abs 5, Art 36 Abs 3). -/
  | keinePflicht
  deriving DecidableEq, Repr

/-- Art 28 Abs 2 Satz 1 und 2: Die Bundesregierung, der Bundesrat oder mindestens ein Drittel der
    Mitglieder des Nationalrates (bei 183 Mitgliedern 61) verpflichten den Bundespräsidenten; bei
    weniger Mitgliedern bleibt es bei seiner Befugnis („kann“).
    @key art28/abs2/satz1
    @key art28/abs2/satz2 -/
def einberufungsart : Verlangender → Einberufung
  | .bundesregierung => .pflicht
  | .bundesrat => .pflicht
  | .nationalratsmitglieder n => if mindestensDrittel mitglieder n then .pflicht else .ermessen

/-- Art 28 Abs 2 Satz 2: spätester Tag des Zusammentrittes, zwei Wochen (14 Tage) nach Eintreffen des
    Verlangens beim Bundespräsidenten.
    @key art28/abs2/satz2 -/
def zusammentrittSpaetestens (eintreffen : Datum) : Datum := eintreffen.plusTage 14

/-- Art 28 Abs 2 Satz 2: Ist der Nationalrat „spätestens binnen zwei Wochen“ zusammengetreten?
    @key art28/abs2/satz2 -/
def zusammentrittFristgerecht (eintreffen zusammentritt : Datum) : Bool :=
  zusammentritt.le (zusammentrittSpaetestens eintreffen)

/-- Art 28 Abs 2 Satz 2 zweiter Halbsatz: Die Pflichteinberufung bedarf keiner Gegenzeichnung. Für
    die Einberufung nach Ermessen sagt Art 28 nichts (`none`). -/
def gegenzeichnungErforderlich : Einberufung → Option Bool
  | .pflicht => some false
  | .ermessen => none
  | .keinePflicht => none

/-- Art 28 Abs 2 Satz 3: Auf Antrag von Mitgliedern des Nationalrates oder des Bundesrates ist ein
    Vorschlag der Bundesregierung nicht erforderlich (`some false`); für die Bundesregierung selbst
    sagt der Satz nichts (`none`).
    @key art28/abs2/satz3 -/
def vorschlagDerBundesregierungErforderlich : Verlangender → Option Bool
  | .bundesregierung => none
  | .nationalratsmitglieder _ => some false
  | .bundesrat => some false

/-- Grenzfälle: 61 Mitglieder verpflichten den Bundespräsidenten, 60 nicht. Die Regierung und der
    Bundesrat verpflichten ihn immer. Der Zusammentritt am 14. Tag ist rechtzeitig, am 15. nicht. -/
theorem verlangen_grenzen :
    einberufungsart (.nationalratsmitglieder 61) = .pflicht ∧
    einberufungsart (.nationalratsmitglieder 60) = .ermessen ∧
    einberufungsart .bundesregierung = .pflicht ∧ einberufungsart .bundesrat = .pflicht ∧
    zusammentrittFristgerecht ⟨2026, 1, 10⟩ ⟨2026, 1, 24⟩ = true ∧
    zusammentrittFristgerecht ⟨2026, 1, 10⟩ ⟨2026, 1, 25⟩ = false ∧
    gegenzeichnungErforderlich .pflicht = some false ∧ gegenzeichnungErforderlich .ermessen = none ∧
    gegenzeichnungErforderlich .keinePflicht = none ∧
    vorschlagDerBundesregierungErforderlich .bundesrat = some false ∧
    vorschlagDerBundesregierungErforderlich .bundesregierung = none := by
  decide +kernel

/-- Auf Antrag von Nationalratsmitgliedern ist kein Vorschlag der Bundesregierung erforderlich (unabhängig von
    der Zahl der Antragsteller). -/
theorem vorschlag_nicht_erforderlich_bei_mitgliedern (n : Nat) :
    vorschlagDerBundesregierungErforderlich (.nationalratsmitglieder n) = some false := rfl

/-- Art 28 Abs 5 Satz 1 und 2: Der Präsident des Nationalrates beruft die Sitzungen ein; er ist
    verpflichtet, wenn die Bundesregierung es verlangt oder die im Geschäftsordnungsgesetz festgesetzte
    Zahl `goAnzahl` von Mitgliedern es verlangt (`verlangt` Mitglieder haben es verlangt). Die Zahl steht
    nicht im B-VG. Sonst ist die Pflicht nicht ausgelöst (`keinePflicht`); ob der Präsident dann nach
    Ermessen einberufen darf, sagt Art 28 Abs 5 nicht.
    @key art28/abs5/satz1
    @key art28/abs5/satz2 -/
def sitzungsart (goAnzahl verlangt : Nat) (regierungVerlangt : Bool) : Einberufung :=
  if regierungVerlangt || decide (goAnzahl ≤ verlangt) then .pflicht else .keinePflicht

/-- Grenzfälle der Sitzungseinberufung bei einer Zahl von 20: 20 Mitglieder verpflichten den
    Präsidenten, 19 nicht, die Bundesregierung allein schon. -/
theorem sitzung_grenzen :
    sitzungsart 20 20 false = .pflicht ∧ sitzungsart 20 19 false = .keinePflicht ∧
    sitzungsart 20 0 true = .pflicht := by
  decide

/-- Art 28 Abs 4 Satz 3 und 4: Gegenstände, die beim Beginn einer neuen Gesetzgebungsperiode
    Verhandlungsgegenstände des neuen Nationalrates sind. -/
inductive Gegenstand where
  /-- Ein Volksbegehren. -/
  | volksbegehren
  /-- Eine an den Nationalrat gerichtete Bürgerinitiative. -/
  | buergerinitiative
  /-- Ein sonstiger Verhandlungsgegenstand. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Art 28 Abs 4 Satz 3 und 4: Nicht erledigte Volksbegehren und Bürgerinitiativen gelten mit dem
    Beginn der neuen Periode als Verhandlungsgegenstände des neuen Nationalrates (`ja`). Für sonstige
    Gegenstände kann das Geschäftsordnungsgesetz dasselbe bestimmen; ob es das tut, steht nicht im B-VG
    (`offen`), ebenso was mit erledigten Gegenständen ist, die Satz 3 nicht erfasst.
    @key art28/abs4/satz3
    @key art28/abs4/satz4 -/
def bleibtVerhandlungsgegenstand (g : Gegenstand) (erledigt : Bool) : Wertung :=
  match g, erledigt with
  | .volksbegehren, false => .ja
  | .buergerinitiative, false => .ja
  | _, _ => .offen

/-- Ein nicht erledigtes Volksbegehren oder eine nicht erledigte Bürgerinitiative geht über; in allen
    anderen Fällen steht es nicht im B-VG. -/
theorem uebergang_gegenstaende :
    bleibtVerhandlungsgegenstand .volksbegehren false = .ja ∧
    bleibtVerhandlungsgegenstand .buergerinitiative false = .ja ∧
    bleibtVerhandlungsgegenstand .sonstiger false = .offen ∧
    bleibtVerhandlungsgegenstand .volksbegehren true = .offen := by
  decide

/-! ## Auflösung des Nationalrates (Art 29) -/

/-- Art 29 Abs 1 Satz 1: Der Bundespräsident kann den Nationalrat auflösen, aber nur einmal aus dem
    gleichen Anlass. Ob der Anlass derselbe ist wie bei einer früheren Auflösung, ist eine Wertung
    (`gleicherAnlass`); ist es derselbe, ist die Auflösung nicht zulässig (`nein`), ist es ein anderer,
    ist sie möglich (`ja`).
    @key art29/abs1/satz1 -/
def aufloesungMoeglich (gleicherAnlass : Wertung) : Wertung := Wertung.nicht gleicherAnlass

/-- **Satz (Monotonie):** Entscheidet man die Wertung des Anlasses, ändert sich ein entschiedenes
    Ergebnis nie. -/
theorem aufloesung_monoton : Monoton aufloesungMoeglich :=
  fun _ _ h => Wertung.nicht_mono h

/-- Alle drei Ausgänge sind erreichbar. -/
theorem aufloesung_ausgaenge :
    aufloesungMoeglich .ja = .nein ∧ aufloesungMoeglich .nein = .ja ∧
    aufloesungMoeglich .offen = .offen := by
  decide

/-- Art 29 Abs 1 Satz 2: spätester Tag des Zusammentrittes des neugewählten Nationalrates, der
    hundertste Tag nach der Auflösung.
    @key art29/abs1/satz2 -/
def neuwahlZusammentrittSpaetestens (aufloesung : Datum) : Datum := aufloesung.plusTage 100

/-- Art 29 Abs 1 Satz 2: Kann der neugewählte Nationalrat zu dem angeordneten Tag zusammentreten?
    @key art29/abs1/satz2 -/
def neuwahlFristgerecht (aufloesung zusammentritt : Datum) : Bool :=
  zusammentritt.le (neuwahlZusammentrittSpaetestens aufloesung)

/-- Grenzfälle: Auflösung am 1. 3. 2025; Zusammentritt am 9. 6. 2025 (100. Tag) ist rechtzeitig, am
    10. 6. 2025 nicht. -/
theorem neuwahl_grenze :
    neuwahlFristgerecht ⟨2025, 3, 1⟩ ⟨2025, 6, 9⟩ = true ∧
    neuwahlFristgerecht ⟨2025, 3, 1⟩ ⟨2025, 6, 10⟩ = false := by
  decide +kernel

/-- Art 29 Abs 2: Vor Ablauf der Gesetzgebungsperiode kann der Nationalrat durch einfaches Gesetz seine
    Auflösung beschließen. Der Beschluss braucht Anwesenheit eines Drittels und die Mehrheit
    (`Gesetzgebung.beschlussEinfach`, Art 31); `heute` muss vor `endtag` (erster Tag nach dem Ende der
    Periode) liegen.
    @key art29/abs2 -/
def selbstaufloesungBeschlossen (heute endtag : Datum) (anwesend ja nein : Nat) : Bool :=
  heute.lt endtag && Gesetzgebung.beschlussEinfach anwesend ja nein

/-- Die Selbstauflösung ist ein Beschluss nach Art 31, kein Verfassungsgesetz: 61 Anwesende mit 40 zu 21
    genügen. Am Tag des Periodenendes selbst oder danach geht sie nicht mehr; eine Minderheit
    beschließt sie nicht. -/
theorem selbstaufloesung_grenzen :
    selbstaufloesungBeschlossen ⟨2029, 1, 1⟩ ⟨2029, 10, 23⟩ 61 40 21 = true ∧
    selbstaufloesungBeschlossen ⟨2029, 10, 23⟩ ⟨2029, 10, 23⟩ 61 40 21 = false ∧
    selbstaufloesungBeschlossen ⟨2029, 1, 1⟩ ⟨2029, 10, 23⟩ 60 40 20 = false ∧
    selbstaufloesungBeschlossen ⟨2029, 1, 1⟩ ⟨2029, 10, 23⟩ 100 50 50 = false := by
  decide +kernel

/-- Der Bundesrat wirkt an der Selbstauflösung nicht mit: Sie steht in der Ausnahmeliste des Art 42
    Abs 5 (`Bundesrat.Ausnahme.aufloesungNationalrat`), ein Einspruch bleibt wirkungslos. -/
theorem selbstaufloesung_ohne_bundesrat (h : Bundesrat.Haltung) (b : Option Nat) :
    Bundesrat.ausgang (some .aufloesungNationalrat) h b = .keinHindernis := by
  simp [Bundesrat.ausgang, Bundesrat.einspruchsrecht]

/-! ## Sitz (Art 25) und Wahlbehörden (Art 26a) -/

/-- Ort, an dem der Nationalrat tagt. -/
inductive Ort where
  /-- Die Bundeshauptstadt Wien. -/
  | wien
  /-- Ein anderer Ort des Bundesgebietes (Art 25 Abs 2). -/
  | anderer
  deriving DecidableEq, Repr

/-- Art 25 Abs 1: Der Sitz des Nationalrates ist Wien.
    @key art25/abs1 -/
def sitz : Ort := .wien

/-- Der Sitz ist Wien. -/
theorem sitz_ist_wien : sitz = .wien := rfl

/-- Art 25 Abs 2: Für die Dauer außerordentlicher Verhältnisse kann der Bundespräsident auf Antrag der
    Bundesregierung den Nationalrat in einen anderen Ort des Bundesgebietes berufen. Ohne Antrag
    kann er es nicht (`nein`); mit Antrag hängt es an der Wertung (außerordentliche Verhältnisse als unbestimmter Begriff).
    @key art25/abs2 -/
def anderenOrtBerufen (antragBundesregierung : Bool) (aussergewoehnlich : Wertung) : Wertung :=
  if antragBundesregierung then aussergewoehnlich else .nein

/-- **Satz (Monotonie).** -/
theorem anderer_ort_monoton (antrag : Bool) :
    Monoton (fun w : Wertung => anderenOrtBerufen antrag w) := by
  intro w w' h
  cases antrag
  · simp only [anderenOrtBerufen]; exact Wertung.verfeinert_refl _
  · simp only [anderenOrtBerufen]; exact h

/-- Der Antrag ist Voraussetzung (`nein` ohne Antrag, auch wenn die Verhältnisse außerordentlich sind);
    mit Antrag entscheiden die Verhältnisse. -/
theorem anderer_ort_beispiele :
    anderenOrtBerufen false .ja = .nein ∧ anderenOrtBerufen true .ja = .ja ∧
    anderenOrtBerufen true .nein = .nein ∧ anderenOrtBerufen true .offen = .offen := by
  decide

/-- Auf welcher Grundlage eine Partei einen Beisitzer für die Bundeswahlbehörde stellt. -/
inductive Beisitzerweg where
  /-- Anspruch nach ihrer Stärke bei der letzten Wahl (Art 26a Abs 1 Satz 3). -/
  | anspruchNachStaerke
  /-- Vorschlagsrecht einer im zuletzt gewählten Nationalrat vertretenen Partei ohne Anspruch
      (Art 26a Abs 1 Satz 4). -/
  | vorschlagsrecht
  /-- Nicht im Nationalrat vertretene Partei ohne Anspruch: Das B-VG regelt es hier nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- Art 26a Abs 1 Satz 3 und 4: Eine Partei mit Anspruch (nach der Stärke bei der letzten Wahl) stellt
    Beisitzer nach Satz 3; eine im zuletzt gewählten Nationalrat vertretene Partei ohne Anspruch ist
    nach Satz 4 berechtigt, einen Beisitzer für die Bundeswahlbehörde vorzuschlagen; für andere Parteien
    ohne Anspruch sagen beide Sätze nichts (`offen`). Der Anspruch selbst folgt aus der Wahlordnung
    (nicht im B-VG).
    @key art26a/abs1/satz3
    @key art26a/abs1/satz4 -/
def beisitzerweg (anspruch imNationalratVertreten : Bool) : Beisitzerweg :=
  if anspruch then .anspruchNachStaerke
  else if imNationalratVertreten then .vorschlagsrecht else .offen

instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Beisitzerweg :=
  AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Beisitzerweg.offen

/-- Alle drei Ausgänge sind erreichbar. -/
theorem beisitzerweg_faelle :
    beisitzerweg true true = .anspruchNachStaerke ∧ beisitzerweg false true = .vorschlagsrecht ∧
    beisitzerweg false false = .offen := by
  decide

end AustrianLawLean.BVG.Nationalrat
