import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Akteneinsicht und Akteninhalt für Blinde (§§ 17, 17a AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 17 (`NOR40148215`), § 17a (`NOR12067229`).

Zitate:
* **§ 17 AVG:**
  * § 17 Abs 1 Satz 1: „Soweit in den Verwaltungsvorschriften nicht anderes bestimmt ist, können die Parteien bei der Behörde in die ihre Sache betreffenden Akten Einsicht nehmen und sich von Akten oder Aktenteilen an Ort und Stelle Abschriften selbst anfertigen oder auf ihre Kosten Kopien oder Ausdrucke erstellen lassen.“
  * § 17 Abs 1 Satz 2: „Soweit die Behörde die die Sache betreffenden Akten elektronisch führt, kann der Partei auf Verlangen die Akteneinsicht in jeder technisch möglichen Form gewährt werden.“
  * § 17 Abs 2: „Allen an einem Verfahren beteiligten Parteien muß auf Verlangen die Akteneinsicht in gleichem Umfang gewährt werden.“
  * § 17 Abs 3: „Von der Akteneinsicht sind Aktenbestandteile ausgenommen, insoweit deren Einsichtnahme eine Schädigung berechtigter Interessen einer Partei oder dritter Personen oder eine Gefährdung der Aufgaben der Behörde herbeiführen oder den Zweck des Verfahrens beeinträchtigen würde.“
  * § 17 Abs 4: „Die Verweigerung der Akteneinsicht gegenüber der Partei eines anhängigen Verfahrens erfolgt durch Verfahrensanordnung.“
* **§ 17a AVG:**
  * § 17a: „Blinden oder hochgradig sehbehinderten Beteiligten, die eines Vertreters entbehren, hat die Behörde auf Verlangen den Inhalt von Akten oder Aktenteilen durch Verlesung oder nach Maßgabe der vorhandenen technischen Möglichkeiten in sonst geeigneter Weise zur Kenntnis zu bringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 17 (4 Treffer), § 17a (0 Treffer; das heißt nur: unter „AVG §17a“ ist im RIS Justiz nichts verzeichnet). VwGH: `ris.py judikatur "AVG §17" --gericht Vwgh --text` (550 Treffer,
die ersten zehn gelesen); zu § 17a beim VwGH nicht abgefragt. VfGH: nicht abgefragt.
* § 17, OGH **RS0049607** (`ECLI:AT:OGH0002:1983:RS0049607`, 1Ob5/83; 1983-06-15): »Unter Akten sind nicht nur Schriftstücke, sondern auch zeichnerische Darstellungen und dergleichen, aber auch andere Gegenstände zu verstehen, die in einem Verwaltungsverfahren in inhaltlicher Beziehung zu den behördlichen Amtshandlungen und Erledigungen stehen, wie zB als Beweismittel dienende Gegenstände.« Einordnung: zum Begriff „Akten“ (auch Gegenstände und zeichnerische Darstellungen, die in inhaltlicher Beziehung zu den Amtshandlungen stehen); das Modell fragt nur nach dem Aktenbestandteil und lässt den Begriff dem Aufrufer.
Gelesen und gestrichen: RS0049614 (nur ein Satz über Akteneinsicht in Verwaltungsakten, kein Inhalt), RS0049609 (Amtshaftung wegen Verlust einer Notiz), RS0046037 (Rechtsweg zur Erzwingung der Einsicht).
* **VwGH Ra 2023/12/0127** (12. November 2026, ECLI:AT:VWGH:2026:RA2023120127.L01, Stammrechtssatz): »§ 17 Abs. 1 AVG (hier in Verbindung mit § 1 Abs. 1 DVG) räumt das Recht zur Akteneinsicht nur den Parteien ein, die an einem bestimmten Verwaltungsverfahren beteiligt sind; ohne ein solches Verfahren kann daher niemandem ein derartiges Recht zustehen.« Im Modell der Ausgang `keinRechtNachParagraf17`; er folgt der Rechtsprechung, der Wortlaut sagt „können die Parteien“ und schweigt zu Nichtparteien.
* **VwGH Ra 2023/12/0127** (ECLI:AT:VWGH:2026:RA2023120127.L03, Stammrechtssatz): »Das Recht auf Akteneinsicht nach § 17 AVG setzt Parteistellung und damit den Bezug zu einem konkreten, schon anhängigen - oder anhängig gewesenen - Verfahren voraus« Anhängigkeit ist also nicht Voraussetzung des Rechts (`einsicht`), wohl aber der Form der Verweigerung nach Abs 4 (`verweigerungsform`).
* **VwGH Ra 2023/12/0127** (ECLI:AT:VWGH:2026:RA2023120127.L05, Stammrechtssatz): »Das Recht auf Auskunft gemäß Art. 20 Abs. 4 B-VG und den Auskunftspflichtgesetzen des Bundes und der Länder räumt keinen Anspruch auf Akteneinsicht ein« Das Auskunftsrecht ist nicht modelliert.
* **VwGH Ra 2023/12/0127** (ECLI:AT:VWGH:2026:RA2023120127.L08): Bei einer faktischen Handlung besteht »mangels Vorliegens eines mit Bescheid zu erledigenden Verfahrens kein Recht auf Akteneinsicht« Das Modell fragt nur nach Parteistellung in einem konkreten Verfahren (`konkretesVerfahren`); ob ein Verfahren vorliegt, setzt der Aufrufer.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (der Wortlaut des Abs 1 Satz 1 nennt nur die Parteien; die Rechtsprechung bestätigt die Beschränkung).

## Befunde

* **Das Recht hängt an Parteistellung in einem konkreten Verfahren (`einsicht_beispiele`):** Fehlt eines von beidem, gibt § 17 kein Recht; das Modell sagt `keinRechtNachParagraf17`, nicht „verboten“.
* **Die Ausnahmen des Abs 3 sind Wertungen (`ausnahme_beispiele`):** Schädigung berechtigter Interessen, Gefährdung der Aufgaben der Behörde oder Beeinträchtigung des Verfahrenszwecks: Jede genügt (Kleene-`oder`); steht eine fest, schlägt sie die offenen (`ausnahme_feststehend_schlaegt_offen`).
* **Gleicher Umfang (`gleicher_umfang`):** Ob jemand Partei A oder Partei B ist, ändert am Umfang der Einsicht nichts (Abs 2).
* **Form der Verweigerung (`verweigerungsform_beispiele`):** In einem anhängigen Verfahren durch Verfahrensanordnung; sonst sagt Abs 4 nichts.
* **Blinde Beteiligte (`blinde_beispiele`):** Verlesung ist immer zulässig, die sonst geeignete Weise nur nach Maßgabe der vorhandenen technischen Möglichkeiten.

**Annahmen:** Die Parteieigenschaft, abweichende Verwaltungsvorschriften und der Sachbezug („ihre Sache betreffend“) sind Tatsachen des Aufrufers. Schädigung, Gefährdung und Beeinträchtigung sind Wertungen ohne Voreinstellung. Elektronische Aktenführung und das Verlangen sind Tatsachen.

## Nicht modelliert

* Die Verfahrensanordnung selbst (Rechtsschutz dagegen, § 63 Abs 2 AVG), Kosten der Kopien (die Höhe), Akteneinsicht in anderen Verfahrensarten (Gerichtsverfahren, Auskunftspflicht).
* Der Begriff „Akten“ (RS0049607) und die Frage, wer „Partei“ ist (§ 8 AVG, `AVG.Bescheid`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AVG.Akteneinsicht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## Recht auf Akteneinsicht (§ 17 Abs 1) -/

/-- Ergebnis der Prüfung des Rechts auf Akteneinsicht in einen Aktenbestandteil. -/
inductive Einsicht where
  /-- Das Recht besteht und keine Ausnahme des Abs 3 steht entgegen. -/
  | gewaehren
  /-- Das Recht besteht, aber insoweit steht Abs 3 entgegen. -/
  | insoweitVerweigern
  /-- Kein Recht aus § 17: keine Partei oder kein konkretes Verfahren (Rechtsprechung, nicht Wortlaut). -/
  | keinRechtNachParagraf17
  /-- Die Verwaltungsvorschriften bestimmen anderes (Abs 1 Satz 1: „Soweit … nicht anderes bestimmt ist“). -/
  | nachSondervorschrift
  /-- Die Ausnahme des Abs 3 ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 3 AVG: Aktenbestandteile sind von der Einsicht ausgenommen, insoweit deren Einsichtnahme eine Schädigung berechtigter Interessen einer Partei oder dritter Personen, eine Gefährdung der Aufgaben der Behörde oder
    eine Beeinträchtigung des Zwecks des Verfahrens herbeiführen würde. Jede der drei Wertungen genügt (Kleene-`oder`).
    @key p17/abs3 -/
def ausnahme (schaedigung gefaehrdung beeintraechtigung : Wertung) : Wertung :=
  Wertung.oder schaedigung (Wertung.oder gefaehrdung beeintraechtigung)

/-- § 17 Abs 1 Satz 1 und Abs 3 AVG: Soweit die Verwaltungsvorschriften nichts anderes bestimmen (`sondervorschrift`), können die Parteien in die ihre Sache betreffenden Akten Einsicht nehmen; die Rechtsprechung
    verlangt Parteistellung (`partei`) in einem konkreten Verfahren (`konkretesVerfahren`); ausgenommen sind Aktenbestandteile, die unter Abs 3 fallen (`ausnahmeAbs3`).
    @key p17/abs1/satz1 -/
def einsicht (sondervorschrift partei konkretesVerfahren : Bool) (ausnahmeAbs3 : Wertung) : Einsicht :=
  if sondervorschrift then .nachSondervorschrift
  else if !(partei && konkretesVerfahren) then .keinRechtNachParagraf17
  else
    match ausnahmeAbs3 with
    | .ja => .insoweitVerweigern
    | .nein => .gewaehren
    | .offen => .offen

instance : Verfeinerbar Einsicht := Verfeinerbar.flach Einsicht.offen

/-- **Satz (Abs 1 Satz 1, Grenzfälle):** Partei in konkretem Verfahren ohne Ausnahme: gewähren; mit Ausnahme: insoweit verweigern; ohne Parteistellung oder ohne Verfahren: kein Recht, auch ohne Ausnahme; Sondervorschrift geht vor;
    offene Ausnahme: offen. -/
theorem einsicht_beispiele :
    einsicht false true true .nein = .gewaehren ∧ einsicht false true true .ja = .insoweitVerweigern ∧
    einsicht false false true .nein = .keinRechtNachParagraf17 ∧ einsicht false true false .nein = .keinRechtNachParagraf17 ∧
    einsicht true true true .nein = .nachSondervorschrift ∧ einsicht false true true .offen = .offen := by
  decide

/-- **Satz (feststehend schlägt offen):** Hat jemand kein Recht aus § 17, ist das Ergebnis nicht „offen“, auch wenn die Ausnahme offen ist. -/
theorem kein_recht_schlaegt_offene_ausnahme (a : Wertung) :
    einsicht false false true a = .keinRechtNachParagraf17 := by
  cases a <;> rfl

/-- **Satz (Monotonie):** Wer die Ausnahme entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem einsicht_monoton (s p k : Bool) : Monoton (einsicht s p k) := by
  intro a b h
  show einsicht s p k a = .offen ∨ einsicht s p k a = einsicht s p k b
  rcases h with rfl | rfl
  · cases s <;> cases p <;> cases k <;> simp [einsicht]
  · exact Or.inr rfl

/-- **Grenzfälle (Abs 3):** Jede der drei Wertungen allein genügt; offen, wenn keine feststeht und eine offen ist; nein nur, wenn alle drei verneint sind. -/
theorem ausnahme_beispiele :
    ausnahme .ja .nein .nein = .ja ∧ ausnahme .nein .ja .nein = .ja ∧ ausnahme .nein .nein .ja = .ja ∧
    ausnahme .nein .nein .nein = .nein ∧ ausnahme .nein .offen .nein = .offen ∧ ausnahme .offen .nein .nein = .offen := by
  decide

/-- **Satz (feststehend schlägt offen, Abs 3):** Steht eine Ausnahme fest, ändert eine offene andere Wertung nichts. -/
theorem ausnahme_feststehend_schlaegt_offen (b c : Wertung) : ausnahme .ja b c = .ja ∧ ausnahme .nein .ja c = .ja := by
  exact ⟨rfl, rfl⟩

/-! ## Weitere Regeln des § 17 -/

/-- § 17 Abs 1 Satz 1 AVG (zweiter Teil): Abschriften können an Ort und Stelle selbst angefertigt werden; Kopien oder Ausdrücke erstellt die Behörde auf Kosten der Partei. Ergebnis: Trägt die Partei die Kosten? `none`, wenn das Gesetz bei
    der Selbstanfertigung nichts sagt.
    @key p17/abs1/satz1 -/
def kostenTraegtPartei (kopieOderAusdruck : Bool) : Option Bool :=
  if kopieOderAusdruck then some true else none

/-- **Satz (Abs 1 Satz 1):** Kopien und Ausdrucke auf Kosten der Partei; zur Selbstanfertigung sagt der Satz nichts über Kosten. -/
theorem kosten_beispiele : kostenTraegtPartei true = some true ∧ kostenTraegtPartei false = none := by
  decide

/-- § 17 Abs 1 Satz 2 AVG: Führt die Behörde die Akten elektronisch (`elektronischGefuehrt`), kann der Partei auf Verlangen (`verlangt`) die Einsicht in jeder technisch möglichen Form gewährt werden; sonst sagt der Satz nichts.
    @key p17/abs1/satz2 -/
def jedeTechnischeFormMoeglich (elektronischGefuehrt verlangt : Bool) : Option Bool :=
  if elektronischGefuehrt && verlangt then some true else none

/-- **Satz (Abs 1 Satz 2, beidseitig).** -/
theorem elektronische_form_beispiele :
    jedeTechnischeFormMoeglich true true = some true ∧ jedeTechnischeFormMoeglich true false = none ∧
    jedeTechnischeFormMoeglich false true = none := by
  decide

/-- § 17 Abs 2 AVG: Allen an einem Verfahren beteiligten Parteien muss auf Verlangen die Akteneinsicht in gleichem Umfang gewährt werden. Der Umfang (hier eine Zahl, etwa die Seitenzahl der einsehbaren Akten) hängt nur vom Verfahren
    ab, nicht von der Partei (`partei` bleibt ohne Wirkung, `gleicher_umfang`).
    @key p17/abs2 -/
def umfang (aktenumfang : Nat) (_partei : Nat) : Nat := aktenumfang

/-- **Satz (Abs 2):** Jede Partei bekommt denselben Umfang. -/
theorem gleicher_umfang (n p q : Nat) : umfang n p = umfang n q := by
  rfl

/-- **Beispiel (Nicht-Leerheit):** Aktenumfang 120 Seiten für Partei 1 und Partei 2. -/
theorem umfang_beispiel : umfang 120 1 = 120 ∧ umfang 120 2 = 120 := by
  exact ⟨rfl, rfl⟩

/-- Die Form der Verweigerung. -/
inductive Verweigerungsform where
  | verfahrensanordnung
  /-- Abs 4 regelt nur den Fall eines anhängigen Verfahrens. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 17 Abs 4 AVG: Die Verweigerung der Akteneinsicht gegenüber der Partei eines anhängigen Verfahrens erfolgt durch Verfahrensanordnung; für andere Fälle (nicht mehr anhängiges Verfahren) sagt die Vorschrift nichts.
    @key p17/abs4 -/
def verweigerungsform (anhaengig : Bool) : Verweigerungsform :=
  if anhaengig then .verfahrensanordnung else .nichtGeregelt

/-- **Satz (Abs 4, beidseitig).** -/
theorem verweigerungsform_beispiele :
    verweigerungsform true = .verfahrensanordnung ∧ verweigerungsform false = .nichtGeregelt := by
  decide

/-! ## Blinde und hochgradig sehbehinderte Beteiligte (§ 17a) -/

/-- Die Weise, in der der Inhalt der Akten zur Kenntnis gebracht wird. -/
inductive Weise where
  | verlesung
  /-- „nach Maßgabe der vorhandenen technischen Möglichkeiten in sonst geeigneter Weise“. -/
  | sonstGeeignet
  deriving DecidableEq, Repr

/-- § 17a AVG: Blinden oder hochgradig sehbehinderten Beteiligten, die eines Vertreters entbehren, hat die Behörde auf Verlangen den Inhalt von Akten oder Aktenteilen durch Verlesung oder, nach Maßgabe der vorhandenen
    technischen Möglichkeiten, in sonst geeigneter Weise zur Kenntnis zu bringen. Ist die Weise zulässig? Verlesung immer, die sonst geeignete Weise nur bei vorhandenen technischen Möglichkeiten.
    @key p17a/t1 -/
def weiseZulaessig (w : Weise) (technischeMoeglichkeiten : Bool) : Bool :=
  match w with
  | .verlesung => true
  | .sonstGeeignet => technischeMoeglichkeiten

/-- § 17a AVG: Besteht die Pflicht? Nur für blinde oder hochgradig sehbehinderte Beteiligte ohne Vertreter und auf Verlangen; sonst sagt § 17a nichts.
    @key p17a/t1 -/
def pflichtBesteht (blindOderSehbehindert ohneVertreter verlangt : Bool) : Option Bool :=
  if blindOderSehbehindert && ohneVertreter && verlangt then some true else none

/-- **Satz (§ 17a, beidseitig):** Verlesung immer, sonstige Weise nur mit technischen Möglichkeiten; die Pflicht nur mit allen drei Voraussetzungen. -/
theorem blinde_beispiele :
    weiseZulaessig .verlesung false = true ∧ weiseZulaessig .sonstGeeignet true = true ∧ weiseZulaessig .sonstGeeignet false = false ∧
    pflichtBesteht true true true = some true ∧ pflichtBesteht false true true = none ∧ pflichtBesteht true false true = none ∧
    pflichtBesteht true true false = none := by
  decide

end AustrianLawLean.AVG.Akteneinsicht

