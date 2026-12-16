import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Erledigungen und vollständig automatisierte schriftliche Erledigungen (§§ 18, 18a AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 18 (`NOR40280798`), § 18a (`NOR40280804`).

Zitate:
* **§ 18 AVG:**
  * § 18 Abs 1: „Die Behörde hat die Sache möglichst zweckmäßig, rasch, einfach und kostensparend zu erledigen und den wesentlichen Inhalt der Amtshandlung erforderlichenfalls in einer Niederschrift oder einem Aktenvermerk festzuhalten.“
  * § 18 Abs 2: „Erledigungen haben jedenfalls schriftlich zu ergehen, wenn dies in den Verwaltungsvorschriften ausdrücklich angeordnet ist oder von der Partei verlangt wird.“
  * § 18 Abs 3: „Schriftliche Erledigungen sind vom Genehmigungsberechtigten mit seiner Unterschrift zu genehmigen; wurde die Erledigung elektronisch erstellt, kann an die Stelle dieser Unterschrift ein Verfahren zum Nachweis der Identität (§ 2 Z 1 E-GovG) des Genehmigenden und der Authentizität (§ 2 Z 5 E-GovG) der Erledigung treten.“
  * § 18 Abs 4 Satz 1: „Jede schriftliche Ausfertigung hat die Bezeichnung der Behörde und das Datum der Genehmigung zu enthalten.“
  * § 18 Abs 4 Satz 2: „Ausfertigungen in Form von elektronischen Dokumenten müssen mit einer Amtssignatur (§ 19 E-GovG) versehen sein; Ausfertigungen in Form von Ausdrucken von mit einer Amtssignatur versehenen elektronischen Dokumenten oder von Kopien solcher Ausdrucke brauchen keine weiteren Voraussetzungen zu erfüllen.“
  * § 18 Abs 4 Satz 3: „Sonstige Ausfertigungen haben den Namen und die Unterschrift des Genehmigenden zu enthalten; an die Stelle dieser Unterschrift kann die Beglaubigung der Kanzlei treten, dass die Ausfertigung mit der Erledigung übereinstimmt und die Erledigung gemäß Abs. 3 genehmigt worden ist.“
  * § 18 Abs 4 Satz 4: „Das Nähere über die Beglaubigung wird durch Verordnung geregelt.“
  * § 18 Abs 5 Satz 1: „Für Bescheide gilt der III.“
  * § 18 Abs 5 Satz 2: „Teil, für Ladungsbescheide überdies § 19.“
* **§ 18a AVG:**
  * § 18a Abs 1 Satz 1: „Soweit in den Verwaltungsvorschriften nicht anderes bestimmt ist, kann die sachlich in Betracht kommende oberste Behörde durch Verordnung Sachen bestimmen, in denen vollständig automatisierte schriftliche Erledigungen zulässig sind.“
  * § 18a Abs 1 Satz 2: „Soweit eine solche Verordnung nicht besteht und in den Verwaltungsvorschriften nicht anderes bestimmt ist, kann die Behörde durch Verordnung Sachen nach dem ersten Satz bestimmen.“
  * § 18a Abs 1 Satz 3: „Vollständig automatisierte schriftliche Erledigungen gemäß dem IV.“
  * § 18a Abs 1 Satz 4: „Teil sind von der bestimmten Sache nicht erfasst.“
  * § 18a Abs 2 Satz 1: „Die Sache muss im Hinblick auf den maßgeblichen Sachverhalt, die zu lösenden Rechtsfragen und den Stand der Technik für eine vollständig automatisierte schriftliche Erledigung geeignet sein.“
  * § 18a Abs 2 Satz 2: „In einer Sache, deren Erledigung auf besonderen Kategorien personenbezogener Daten gemäß Art. 9 Abs. 1 der Verordnung (EU) 2016/679 zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten, zum freien Datenverkehr und zur Aufhebung der Richtlinie 95/46/EG (Datenschutz-Grundverordnung – DSGVO), ABl. Nr. L 119 vom 04.05.2016 S. 1, in der Fassung der Berichtigung ABl. Nr. L 74 vom 04.03.2021 S. 35, beruht, muss die Verarbeitung dieser Daten gemäß Art. 9 Abs. 2 lit. a oder g DSGVO zulässig sein.“
  * § 18a Abs 3 Satz 1: „Vollständig automatisierte schriftliche Erledigungen gemäß Abs. 1 bedürfen keiner Genehmigung (§ 18 Abs. 3).“
  * § 18a Abs 3 Satz 2: „Jede schriftliche Ausfertigung hat eine Amtssignatur (§ 19 E-GovG) zu enthalten.“
  * § 18a Abs 3 Satz 3: „Darüber hinaus hat die Ausfertigung die Bezeichnung der Behörde, das Datum der Erledigung und den Hinweis zu enthalten, dass es sich um eine vollständig automatisierte Erledigung handelt.“
  * § 18a Abs 4 Satz 1: „Eine vollständig automatisierte schriftliche Erledigung ist nur zulässig, wenn durch technische und organisatorische Maßnahmen sichergestellt ist, dass der Behörde ein bestimmender Einfluss auf den Vorgang der vollständig automatisierten schriftlichen Erledigung zukommt.“
  * § 18a Abs 4 Satz 2: „Jedenfalls erforderlich sind“
  * § 18a Abs 4 Z 1: „die hinreichende technische Nachvollziehbarkeit des eingesetzten Systems,“
  * § 18a Abs 4 Z 2: „eine von einer sachlich zuständigen Behörde oder einer sachlich in Betracht kommenden Oberbehörde vor dem Einsatz des Systems durchgeführte und dokumentierte Testphase,“
  * § 18a Abs 4 Z 3: „die Möglichkeit der Behörde, in den Vorgang der vollständig automatisierten schriftlichen Erledigung einzugreifen, und“
  * § 18a Abs 4 Z 4 Satz 1: „laufende Kontrollen, die“
  * § 18a Abs 4 Z 4 lit a: „die Rechtmäßigkeit der vollständig automatisierten schriftlichen Erledigungen gewährleisten und“
  * § 18a Abs 4 Z 4 lit b: „eine effektive Anwendung des § 68 Abs. 2a ermöglichen.“
  * § 18a Abs 5 Satz 1: „Die Behörde hat jene Sachen gemäß Abs. 1, die sie in ihrem Wirkungsbereich vollständig automatisiert schriftlich erledigt, und die in Art. 13 Abs. 2 lit. f DSGVO genannten Informationen über das Bestehen einer automatisierten Entscheidungsfindung im Internet unter der Adresse der Behörde bekanntzumachen.“
  * § 18a Abs 5 Satz 2: „Eine vollständig automatisierte schriftliche Erledigung ist nur in Verfahren zulässig, die nach der Bekanntmachung gemäß dem ersten Satz eingeleitet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 18 (3 Treffer), § 18a (0 Treffer; das heißt nur: unter „AVG §18a“ ist im RIS Justiz nichts verzeichnet). VwGH: `ris.py judikatur "AVG §18" --gericht Vwgh --text`
(1238 Treffer, die ersten zehn gelesen); zu § 18a beim VwGH nicht abgefragt. VfGH: nicht abgefragt.
* § 18, OGH **RS0089192** (`ECLI:AT:OGH0002:1995:RS0089192`, 10ObS160/95; 1995-09-12): »Den Erfordernissen des § 18 Abs 4 AVG (idF BGBl 1990/357) zur Herstellung der Bescheidqualität einer Erledigung ist Genüge getan, wenn die Erledigung selbst, nämlich die Urschrift, die Unterschrift des Genehmigenden oder die Ausfertigung die Unterschrift des die Ausfertigung Beglaubigenden enthält. Die Fotokopie eines Bescheides ist seine vervielfältigte Ausfertigung der Erledigung, die keiner Unterschrift bedarf und deren Zustellung die Wirkung der Zustellung des Bescheides hat.« Einordnung: zu § 18 Abs 4 in der Fassung BGBl 1990/357 (heute geändert: Satz 2 und 3 unterscheiden elektronische Dokumente, Ausdrucke und sonstige Ausfertigungen). Die Aussage, dass eine Fotokopie als vervielfältigte Ausfertigung keiner Unterschrift bedarf, gilt nach dem Gesetz heute für Ausdrucke und Kopien von Ausdrucken mit Amtssignatur (Satz 2 zweiter Halbsatz); für sonstige Kopien sagt die heutige Fassung dazu nichts. Nicht modelliert.
* § 18, OGH **RS0049616** (`ECLI:AT:OGH0002:1991:RS0049616`, 10ObS386/90; 10ObS160/95; 1995-09-12): »Ein schriftlicher Bescheid setzt die Zustellung einer gemäß § 18 Abs 4 AVG unterschriebenen oder beglaubigten Ausfertigung voraus.« Einordnung: zu § 18 Abs 4 (damals): Ein schriftlicher Bescheid setzt die Zustellung einer unterschriebenen oder beglaubigten Ausfertigung voraus. Im Modell nur als Prüfung der Ausfertigung (`ausfertigung`); die Rechtsfolge für den Bescheid steht im Modul `AVG.Bescheid`.
Gelesen und gestrichen: RS0036913 (paritätische Kommission, kein Bescheid).
* **VwGH Ra 2026/15/0056** (19. Oktober 2026, ECLI:AT:VWGH:2026:RA2026150056.L01, Stammrechtssatz), zu § 18 Abs 3: »Eine Unterschrift im Sinn des § 18 Abs. 3 AVG ist ein Gebilde aus Buchstaben einer üblichen Schrift, aus der ein Dritter, der den Namen des Unterzeichneten kennt, diesen Namen aus dem Schriftbild noch herauslesen kann« Ob eine Unterschrift vorliegt, setzt im Modell der Aufrufer (`unterschrift`).
* **VwGH Ra 2026/15/0134** (29. September 2026, ECLI:AT:VWGH:2026:RA2026150134.L01, Stammrechtssatz): »Zur (behördeninternen) Genehmigung einer Erledigung ist derjenige Organwalter der zuständigen Behörde berufen, der nach den Organisationsvorschriften den behördlichen Willen zu bilden hat.« Wer genehmigungsberechtigt ist, ist nicht modelliert.
* **VwGH Ra 2026/15/0134** (ECLI:AT:VWGH:2026:RA2026150134.L03, Stammrechtssatz): »§ 18 Abs. 3 zweiter Halbsatz AVG sieht AN STELLE der Unterschrift die Möglichkeit eines Verfahrens zum Nachweis der Identität des Genehmigenden und der Authentizität des Inhalts der Erledigung vor, wenn die Erledigung elektronisch erstellt wurde.« Das ist `genehmigt` mit `elektronischErstellt` und `nachweisverfahren`.
* **VwGH Ra 2026/15/0063** (16. November 2026, ECLI:AT:VWGH:2026:RA2026150063.L01, Stammrechtssatz): »Für die Wirksamkeit einer Amtssignatur kommt es nicht darauf an, ob den Bescheiden auch die Beweiskraft einer öffentlichen Urkunde gemäß § 20 E-GovG zukommt« Im Modell genügt für Satz 2 das Feld `amtssignatur`; die Voraussetzungen der Amtssignatur nach dem E-GovG sind nicht modelliert.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung. Eine Wortlautfrage, die das Modell nicht entscheidet:

**Wortlautfragen, die das Modell offen lässt:**
* § 18 Abs 4 Satz 2 sagt, Ausdrucke mit Amtssignatur und Kopien solcher Ausdrucke „brauchen keine weiteren Voraussetzungen zu erfüllen“; ob damit auch die Angaben nach Satz 1 (Bezeichnung der Behörde, Datum der Genehmigung) entfallen, sagt der Text nicht. Das Modell verlangt sie auch bei Ausdrucken (Satz 1 gilt für „jede schriftliche Ausfertigung“); dazu habe ich keine Rechtsprechung gelesen.

## Befunde

* **Genehmigung (`genehmigt_beispiele`):** Unterschrift genügt; bei elektronischer Erstellung auch das Nachweisverfahren, aber nicht bei Papier.
* **Ausfertigung (`ausfertigung_beispiele`):** Je nach Art der Ausfertigung andere Voraussetzungen: Amtssignatur beim elektronischen Dokument, Name und Unterschrift oder Beglaubigung der Kanzlei bei der sonstigen Ausfertigung.
* **Vollständig automatisierte Erledigung (`automatisiert_beispiele`):** Jeder der feststehenden Hinderungsgründe (keine Verordnung, Teil IV, Art 9 DSGVO ohne Rechtfertigung, kein bestimmender Einfluss, keine Bekanntmachung, Verfahren vor der Bekanntmachung) macht sie unzulässig, auch wenn die Eignung der Sache offen ist (`hindernis_schlaegt_offene_eignung`). Fehlt kein Hindernis, entscheidet allein die Eignung der Sache (`ohne_hindernis_eignung_entscheidet`).
* **Keine Genehmigung bei Automatisierung (`genehmigung_nur_ohne_automatisierung`):** § 18a Abs 3 Satz 1 nimmt die automatisierte Erledigung von der Genehmigung nach § 18 Abs 3 aus; die Amtssignatur und die Angaben des Abs 3 Satz 3 bleiben verlangt (`automatisierte_ausfertigung_beispiele`).

**Annahmen:** Das Ergebnis „zulässig“ (`.ja`) von `zulaessigkeit` heißt nur: § 18a steht nicht entgegen, weil Abs 2, 4 und 5 notwendige, keine hinreichenden Bedingungen nennen. „Soweit in den Verwaltungsvorschriften nicht anderes bestimmt ist“ (§ 18a Abs 1) setzt der Aufrufer voraus; das Modell fragt nur nach der Verordnung. Die Eignung der Sache (§ 18a Abs 2 Satz 1) ist eine Wertung ohne Voreinstellung. Die Z 1 bis 4 des § 18a Abs 4 sind Tatsachen; „bestimmender Einfluss“ ist im Modell genau dann sichergestellt, wenn alle fünf Teilmerkmale (Z 1, Z 2, Z 3, Z 4 lit a, Z 4 lit b) vorliegen.

## Nicht modelliert

* Die Verordnung selbst, die Beglaubigung im Einzelnen (Abs 4 Satz 4: Verordnung), die Amtssignatur nach dem E-GovG, das Verfahren zur Berichtigung nach § 68 Abs 2a, und die DSGVO-Voraussetzungen im Einzelnen.
* Das Verhältnis zu § 58 AVG (Inhalt des Bescheids, `AVG.Bescheid`) und zur Zustellung (`AustrianLawLean.AVG.Zustellung`).
* @nicht-modelliert p18/abs1: Programmsatz („zweckmäßig, rasch, einfach und kostensparend“) ohne Rechenschritt; das Festhalten in Niederschrift oder Aktenvermerk steht in `AustrianLawLean.AVG.Niederschrift`.
* @nicht-modelliert p18/abs4/satz4: Verordnungsermächtigung („Das Nähere über die Beglaubigung wird durch Verordnung geregelt“), keine Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 18a AVG (Genehmigung, Ausfertigung, vollständig automatisierte Erledigung) | `genehmigt_beispiele`, `hindernis_schlaegt_offene_eignung`, `genehmigung_nur_ohne_automatisierung`, `zulaessigkeit_monoton`

namespace AustrianLawLean.AVG.Erledigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## Erledigungen (§ 18 Abs 2 bis 5) -/

/-- § 18 Abs 2 AVG: Erledigungen haben jedenfalls schriftlich zu ergehen, wenn dies in den Verwaltungsvorschriften ausdrücklich angeordnet ist oder von der Partei verlangt wird. `some true`: Schriftform ist
    nötig; `none`: Das Gesetz sagt nichts über eine Form.
    @key p18/abs2 -/
def schriftlichNoetig (angeordnet verlangtVonPartei : Bool) : Option Bool :=
  if angeordnet || verlangtVonPartei then some true else none

/-- **Satz (Abs 2, beidseitig):** Jeder der beiden Gründe genügt; ohne einen bleibt die Form ungeregelt, nicht „formfrei“ und nicht „unzulässig“. -/
theorem schriftlich_beispiele :
    schriftlichNoetig true false = some true ∧ schriftlichNoetig false true = some true ∧ schriftlichNoetig false false = none := by
  decide

/-- § 18 Abs 3 AVG: Schriftliche Erledigungen sind vom Genehmigungsberechtigten mit seiner Unterschrift zu genehmigen; wurde die Erledigung elektronisch erstellt, kann an die Stelle der Unterschrift ein Verfahren
    zum Nachweis der Identität des Genehmigenden und der Authentizität der Erledigung treten.
    @key p18/abs3 -/
def genehmigt (unterschrift elektronischErstellt nachweisverfahren : Bool) : Bool :=
  unterschrift || (elektronischErstellt && nachweisverfahren)

/-- **Satz (Abs 3, beidseitig):** Unterschrift genügt; das Nachweisverfahren nur bei elektronischer Erstellung. -/
theorem genehmigt_beispiele :
    genehmigt true false false = true ∧ genehmigt false true true = true ∧ genehmigt false false true = false ∧
    genehmigt false true false = false := by
  decide

/-- Die Art der schriftlichen Ausfertigung (Abs 4 Satz 2 und 3). -/
inductive Ausfertigungsart where
  /-- Ausfertigung in Form eines elektronischen Dokuments. -/
  | elektronischesDokument
  /-- Ausdruck eines mit Amtssignatur versehenen elektronischen Dokuments oder Kopie eines solchen Ausdrucks. -/
  | ausdruckOderKopieMitAmtssignatur
  /-- Sonstige Ausfertigung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Tatsachen zu einer Ausfertigung. Keine Voreinstellung. -/
structure Ausfertigung where
  art : Ausfertigungsart
  /-- Die Ausfertigung enthält die Bezeichnung der Behörde. -/
  behoerdeBezeichnet : Bool
  /-- Sie enthält das Datum der Genehmigung. -/
  datumDerGenehmigung : Bool
  /-- Das elektronische Dokument trägt eine Amtssignatur. -/
  amtssignatur : Bool
  /-- Sie enthält den Namen des Genehmigenden. -/
  nameDesGenehmigenden : Bool
  /-- Sie trägt dessen Unterschrift. -/
  unterschriftDesGenehmigenden : Bool
  /-- Die Kanzlei hat die Übereinstimmung mit der Erledigung und deren Genehmigung beglaubigt. -/
  beglaubigungDerKanzlei : Bool

/-- Das Ergebnis der Prüfung einer Ausfertigung. -/
inductive Pruefung where
  | genuegt
  /-- Eine Voraussetzung des Abs 4 fehlt (die Rechtsfolge für den Bescheid regelt Abs 4 nicht). -/
  | voraussetzungenNichtErfuellt
  deriving DecidableEq, Repr

/-- § 18 Abs 4 Satz 1 bis 3 AVG: Jede schriftliche Ausfertigung hat die Bezeichnung der Behörde und das Datum der Genehmigung zu enthalten; elektronische Dokumente müssen eine Amtssignatur tragen; Ausdrucke solcher Dokumente
    und Kopien davon brauchen keine weiteren Voraussetzungen; sonstige Ausfertigungen brauchen Namen und Unterschrift des Genehmigenden, wobei die Beglaubigung der Kanzlei an die Stelle der Unterschrift treten kann.
    @key p18/abs4/satz1
    @key p18/abs4/satz2
    @key p18/abs4/satz3 -/
def ausfertigung (a : Ausfertigung) : Pruefung :=
  let rest : Bool :=
    match a.art with
    | .elektronischesDokument => a.amtssignatur
    | .ausdruckOderKopieMitAmtssignatur => true
    | .sonstige => a.nameDesGenehmigenden && (a.unterschriftDesGenehmigenden || a.beglaubigungDerKanzlei)
  if a.behoerdeBezeichnet && a.datumDerGenehmigung && rest then .genuegt else .voraussetzungenNichtErfuellt

/-- Eine Ausfertigung mit Behörde und Datum, sonst nichts. -/
def ausfertigungBasis (art : Ausfertigungsart) : Ausfertigung :=
  { art := art, behoerdeBezeichnet := true, datumDerGenehmigung := true, amtssignatur := false, nameDesGenehmigenden := false,
    unterschriftDesGenehmigenden := false, beglaubigungDerKanzlei := false }

/-- **Satz (Abs 4, beidseitig):** Elektronisch nur mit Amtssignatur; der Ausdruck ohne weitere Voraussetzung; sonstige mit Name und Unterschrift oder Name und Beglaubigung, nicht mit Unterschrift allein ohne Namen;
    ohne Behörde oder Datum nie. -/
theorem ausfertigung_beispiele :
    ausfertigung { ausfertigungBasis .elektronischesDokument with amtssignatur := true } = .genuegt ∧
    ausfertigung (ausfertigungBasis .elektronischesDokument) = .voraussetzungenNichtErfuellt ∧
    ausfertigung (ausfertigungBasis .ausdruckOderKopieMitAmtssignatur) = .genuegt ∧
    ausfertigung { ausfertigungBasis .ausdruckOderKopieMitAmtssignatur with behoerdeBezeichnet := false } = .voraussetzungenNichtErfuellt ∧
    ausfertigung { ausfertigungBasis .ausdruckOderKopieMitAmtssignatur with datumDerGenehmigung := false } = .voraussetzungenNichtErfuellt ∧
    ausfertigung { ausfertigungBasis .sonstige with nameDesGenehmigenden := true, unterschriftDesGenehmigenden := true } = .genuegt ∧
    ausfertigung { ausfertigungBasis .sonstige with nameDesGenehmigenden := true, beglaubigungDerKanzlei := true } = .genuegt ∧
    ausfertigung { ausfertigungBasis .sonstige with nameDesGenehmigenden := true } = .voraussetzungenNichtErfuellt ∧
    ausfertigung { ausfertigungBasis .sonstige with unterschriftDesGenehmigenden := true } = .voraussetzungenNichtErfuellt := by
  decide

/-- Die Erledigungsarten für Abs 5. -/
inductive Erledigungsart where
  | bescheid
  | ladungsbescheid
  | sonstige
  deriving DecidableEq, Repr

/-- Was das AVG darüber hinaus anordnet. -/
inductive Anwendbar where
  /-- Für Bescheide gilt der III. Teil. -/
  | teilIII
  /-- Für Ladungsbescheide überdies § 19. -/
  | teilIIIUndParagraf19
  /-- Abs 5 sagt für andere Erledigungen nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 18 Abs 5 AVG: Für Bescheide gilt der III. Teil, für Ladungsbescheide überdies § 19.
    @key p18/abs5/satz1
    @key p18/abs5/satz2 -/
def anzuwenden (e : Erledigungsart) : Anwendbar :=
  match e with
  | .bescheid => .teilIII
  | .ladungsbescheid => .teilIIIUndParagraf19
  | .sonstige => .nichtGeregelt

/-- **Satz (Abs 5, alle Ausgänge).** -/
theorem anzuwenden_beispiele :
    anzuwenden .bescheid = .teilIII ∧ anzuwenden .ladungsbescheid = .teilIIIUndParagraf19 ∧ anzuwenden .sonstige = .nichtGeregelt := by
  decide

/-! ## Vollständig automatisierte schriftliche Erledigungen (§ 18a) -/

/-- Die Tatsachen und Wertungen zu § 18a. Keine Voreinstellung. -/
structure Automatisierung where
  /-- Abs 1 Satz 1: Die sachlich in Betracht kommende oberste Behörde hat die Sache durch Verordnung bestimmt. -/
  verordnungObersteBehoerde : Bool
  /-- Abs 1 Satz 2: Eine solche Verordnung besteht nicht, die Behörde hat die Sache durch Verordnung bestimmt. -/
  verordnungBehoerde : Bool
  /-- Abs 1 Satz 3 und 4: Es handelt sich um eine Erledigung nach dem IV. Teil (Verfahren vor den Verwaltungsbehörden; Vollstreckung). -/
  erledigungNachTeilIV : Bool
  /-- Abs 2 Satz 1: Die Sache ist im Hinblick auf Sachverhalt, Rechtsfragen und Stand der Technik geeignet (Wertung). -/
  sacheGeeignet : Wertung
  /-- Abs 2 Satz 2: Die Erledigung beruht auf besonderen Kategorien personenbezogener Daten (Art 9 Abs 1 DSGVO). -/
  besondereKategorien : Bool
  /-- Abs 2 Satz 2: Die Verarbeitung ist nach Art 9 Abs 2 lit a oder g DSGVO zulässig. -/
  art9Zulaessig : Bool
  /-- Abs 4 Z 1: hinreichende technische Nachvollziehbarkeit. -/
  nachvollziehbar : Bool
  /-- Abs 4 Z 2: eine von einer sachlich zuständigen Behörde oder Oberbehörde durchgeführte und dokumentierte Testphase. -/
  testphase : Bool
  /-- Abs 4 Z 3: die Möglichkeit der Behörde, einzugreifen. -/
  eingriffsmoeglichkeit : Bool
  /-- Abs 4 Z 4 lit a: laufende Kontrollen, die die Rechtmäßigkeit gewährleisten. -/
  kontrolleRechtmaessigkeit : Bool
  /-- Abs 4 Z 4 lit b: laufende Kontrollen, die eine effektive Anwendung des § 68 Abs 2a ermöglichen. -/
  kontrolleParagraf68 : Bool
  /-- Abs 5 Satz 1: Die Behörde hat die Sachen und die Informationen nach Art 13 Abs 2 lit f DSGVO im Internet bekanntgemacht. -/
  bekanntgemacht : Bool
  /-- Abs 5 Satz 2: Das Verfahren wurde nach der Bekanntmachung eingeleitet. -/
  verfahrenNachBekanntmachung : Bool

/-- Die feststehenden Hinderungsgründe. -/
inductive Hindernis where
  | keineVerordnung
  | teilIV
  | art9NichtZulaessig
  | keinBestimmenderEinfluss
  | nichtBekanntgemacht
  | verfahrenVorBekanntmachung
  deriving DecidableEq, Repr

/-- Die feststehenden Hinderungsgründe nach § 18a Abs 1 bis 5, in der Reihenfolge der Absätze.
    @key p18a/abs1/satz1
    @key p18a/abs1/satz2
    @key p18a/abs1/satz3
    @key p18a/abs1/satz4
    @key p18a/abs2/satz2
    @key p18a/abs4/satz1
    @key p18a/abs4/satz2
    @key p18a/abs4/z1
    @key p18a/abs4/z2
    @key p18a/abs4/z3
    @key p18a/abs4/z4
    @key p18a/abs5/satz1
    @key p18a/abs5/satz2 -/
def hindernisse (a : Automatisierung) : List Hindernis :=
  (if a.verordnungObersteBehoerde || a.verordnungBehoerde then [] else [.keineVerordnung]) ++
  (if a.erledigungNachTeilIV then [.teilIV] else []) ++
  (if a.besondereKategorien && !a.art9Zulaessig then [.art9NichtZulaessig] else []) ++
  (if a.nachvollziehbar && a.testphase && a.eingriffsmoeglichkeit && a.kontrolleRechtmaessigkeit && a.kontrolleParagraf68 then []
   else [.keinBestimmenderEinfluss]) ++
  (if a.bekanntgemacht then [] else [.nichtBekanntgemacht]) ++
  (if a.verfahrenNachBekanntmachung then [] else [.verfahrenVorBekanntmachung])

/-- § 18a AVG: Die Bedingungen der Abs 2, 4 und 5 sind „nur zulässig, wenn“-Voraussetzungen, also notwendig. Das Ergebnis `.ja` heißt deshalb nur: § 18a steht der vollständig automatisierten schriftlichen Erledigung nicht entgegen (kein Hindernis steht fest und die Sache ist geeignet, Abs 2 Satz 1, Wertung); `.nein`: ein Hindernis steht fest oder die Sache ist nicht geeignet. Ein feststehendes Hindernis schlägt die offene Eignung.
    @key p18a/abs2/satz1 -/
def zulaessigkeit (a : Automatisierung) : Wertung :=
  if (hindernisse a).isEmpty then a.sacheGeeignet else .nein

/-- Eine Automatisierung, bei der nichts fehlt und die Eignung `ja` ist. -/
def automatisierungBasis : Automatisierung :=
  { verordnungObersteBehoerde := true, verordnungBehoerde := false, erledigungNachTeilIV := false, sacheGeeignet := .ja,
    besondereKategorien := false, art9Zulaessig := false, nachvollziehbar := true, testphase := true, eingriffsmoeglichkeit := true,
    kontrolleRechtmaessigkeit := true, kontrolleParagraf68 := true, bekanntgemacht := true, verfahrenNachBekanntmachung := true }

/-- **Satz (§ 18a, beidseitig und je Hindernis):** Ohne Hindernis und bei geeigneter Sache zulässig; jedes Hindernis allein macht sie unzulässig (und tritt als einziges in der Liste auf); die Verordnung der Behörde ersetzt die
    der obersten Behörde. -/
theorem automatisiert_beispiele :
    zulaessigkeit automatisierungBasis = .ja ∧ hindernisse automatisierungBasis = [] ∧
    hindernisse { automatisierungBasis with verordnungObersteBehoerde := false } = [.keineVerordnung] ∧
    hindernisse { automatisierungBasis with verordnungObersteBehoerde := false, verordnungBehoerde := true } = [] ∧
    hindernisse { automatisierungBasis with erledigungNachTeilIV := true } = [.teilIV] ∧
    hindernisse { automatisierungBasis with besondereKategorien := true } = [.art9NichtZulaessig] ∧
    hindernisse { automatisierungBasis with besondereKategorien := true, art9Zulaessig := true } = [] ∧
    hindernisse { automatisierungBasis with nachvollziehbar := false } = [.keinBestimmenderEinfluss] ∧
    hindernisse { automatisierungBasis with testphase := false } = [.keinBestimmenderEinfluss] ∧
    hindernisse { automatisierungBasis with eingriffsmoeglichkeit := false } = [.keinBestimmenderEinfluss] ∧
    hindernisse { automatisierungBasis with kontrolleRechtmaessigkeit := false } = [.keinBestimmenderEinfluss] ∧
    hindernisse { automatisierungBasis with kontrolleParagraf68 := false } = [.keinBestimmenderEinfluss] ∧
    hindernisse { automatisierungBasis with bekanntgemacht := false } = [.nichtBekanntgemacht] ∧
    hindernisse { automatisierungBasis with verfahrenNachBekanntmachung := false } = [.verfahrenVorBekanntmachung] ∧
    zulaessigkeit { automatisierungBasis with sacheGeeignet := .nein } = .nein ∧
    zulaessigkeit { automatisierungBasis with sacheGeeignet := .offen } = .offen := by
  decide

/-- **Satz (feststehend schlägt offen):** Steht ein Hindernis fest, ist die Erledigung unzulässig, auch wenn die Eignung der Sache offen ist. -/
theorem hindernis_schlaegt_offene_eignung (a : Automatisierung) (h : (hindernisse a).isEmpty = false) : zulaessigkeit a = .nein := by
  simp [zulaessigkeit, h]

/-- **Satz (kein Hindernis):** Ohne Hindernis entscheidet allein die Eignung der Sache (auch `offen`). -/
theorem ohne_hindernis_eignung_entscheidet (a : Automatisierung) (h : (hindernisse a).isEmpty = true) :
    zulaessigkeit a = a.sacheGeeignet := by
  simp [zulaessigkeit, h]

/-- **Satz (Monotonie):** Wer die Eignung entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem zulaessigkeit_monoton (a : Automatisierung) : Monoton (fun w => zulaessigkeit { a with sacheGeeignet := w }) := by
  intro w w' h
  have e : ∀ v, hindernisse { a with sacheGeeignet := v } = hindernisse a := fun _ => rfl
  show Wertung.Verfeinert (zulaessigkeit { a with sacheGeeignet := w }) (zulaessigkeit { a with sacheGeeignet := w' })
  by_cases hh : (hindernisse a).isEmpty = true
  · simp only [zulaessigkeit, e w, e w', hh, ↓reduceIte]
    exact h
  · simp only [zulaessigkeit, e w, e w', hh]
    exact Wertung.verfeinert_refl _

/-- § 18a Abs 3 Satz 1 AVG: Vollständig automatisierte schriftliche Erledigungen bedürfen keiner Genehmigung nach § 18 Abs 3; andere schriftliche Erledigungen schon.
    @key p18a/abs3/satz1 -/
def genehmigungErforderlich (vollstaendigAutomatisiert : Bool) : Bool := !vollstaendigAutomatisiert

/-- **Satz (Abs 3 Satz 1):** Genehmigung nur ohne Automatisierung. -/
theorem genehmigung_nur_ohne_automatisierung :
    genehmigungErforderlich true = false ∧ genehmigungErforderlich false = true := by
  decide

/-- § 18a Abs 3 Satz 2 und 3 AVG: Jede schriftliche Ausfertigung hat eine Amtssignatur zu enthalten und darüber hinaus die Bezeichnung der Behörde, das Datum der Erledigung und den Hinweis, dass es sich um eine
    vollständig automatisierte Erledigung handelt.
    @key p18a/abs3/satz2
    @key p18a/abs3/satz3 -/
def automatisierteAusfertigungErfuellt (amtssignatur behoerde datum hinweis : Bool) : Bool :=
  amtssignatur && behoerde && datum && hinweis

/-- **Satz (Abs 3 Satz 2 und 3, beidseitig):** Alle vier Bestandteile sind nötig. -/
theorem automatisierte_ausfertigung_beispiele :
    automatisierteAusfertigungErfuellt true true true true = true ∧ automatisierteAusfertigungErfuellt false true true true = false ∧
    automatisierteAusfertigungErfuellt true false true true = false ∧ automatisierteAusfertigungErfuellt true true false true = false ∧
    automatisierteAusfertigungErfuellt true true true false = false := by
  decide

end AustrianLawLean.AVG.Erledigung

