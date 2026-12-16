import AustrianLawLean.Grundlagen.Wertung

/-!
# Beweise: Grundsätze, Beweismittel und Urkunden (§§ 45, 46, 47 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 45 (`NOR12063033`), § 46 (`NOR12063034`), § 47 (`NOR12064998`).
Das Parteiengehör bei der mündlichen Verhandlung steht in `AVG.MuendlicheVerhandlung`; Zeugen in `AVG.Zeugen`, Sachverständige in `AVG.Sachverstaendige`.

Zitate:
* **§ 45 AVG:**
  * § 45 Abs 1: „Tatsachen, die bei der Behörde offenkundig sind, und solche, für deren Vorhandensein das Gesetz eine Vermutung aufstellt, bedürfen keines Beweises.“
  * § 45 Abs 2: „Im übrigen hat die Behörde unter sorgfältiger Berücksichtigung der Ergebnisse des Ermittlungsverfahrens nach freier Überzeugung zu beurteilen, ob eine Tatsache als erwiesen anzunehmen ist oder nicht.“
  * § 45 Abs 3: „Den Parteien ist Gelegenheit zu geben, vom Ergebnis der Beweisaufnahme Kenntnis und dazu Stellung zu nehmen.“
* **§ 46 AVG:**
  * § 46: „Als Beweismittel kommt alles in Betracht, was zur Feststellung des maßgebenden Sachverhaltes geeignet und nach Lage des einzelnen Falles zweckdienlich ist.“
* **§ 47 AVG:**
  * § 47 Satz 1: „Die Beweiskraft von öffentlichen Urkunden und Privaturkunden ist von der Behörde nach den §§ 292 bis 294, 296, 310 und 311 ZPO zu beurteilen.“
  * § 47 Satz 2: „Dabei gilt § 292 Abs. 1 erster Satz ZPO jedoch mit der Maßgabe, daß inländische öffentliche Urkunden den Beweis auch über jene Tatsachen und Rechtsverhältnisse liefern, die die Voraussetzung für ihre Ausstellung bildeten und in der Urkunde ausdrücklich genannt sind; wenn die Behörde im Hinblick auf die besonderen Umstände des Einzelfalles dagegen Bedenken hat, daß die Urkunde diesen Beweis liefert, so kann sie der Partei auftragen, den Beweis auf andere Weise zu führen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer je Paragraph: § 45 (3 Treffer), § 46 (0), § 47 (0). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur, dass unter „AVG §46“ und „AVG §47“ im RIS (Justiz) nichts verzeichnet ist.
* **§ 45 Abs 3, Rechtsprechungssatz:** RS0049652 (OGH Bkv3/83, 18. 7. 1983): »Mangelhaftigkeit des Verfahrens wegen Verletzung des rechtlichen Gehörs (§ 45 Abs 3 in Verbindung mit § 37 AVG), wenn dem Eintragungswerber, dessen Vertrauenswürdigkeit der Kammerausschuß gemäß § 5 Abs 2 RAO zu prüfen hatte, das Ergebnis nachträglicher Beweisaufnahmen nicht zur Kenntnis gebracht wurde.« Das Modell setzt das als Anforderung um, dass auch die Ergebnisse nachträglicher Beweisaufnahmen bekannt gegeben werden (`gehoer_nachtraegliche_beweisaufnahme`); der Rechtssatz betrifft ein Verfahren nach der Rechtsanwaltsordnung.
* **§ 45 Abs 2, Rechtsprechungssatz zur Beweislast:** RS0049778 (OGH 4Ob91/78, 24. 10. 1978): »Den Antragsteller vor dem Einigungsamt trifft trotz des im Verwaltungsverfahren allgemein geltenden Grundsatzes der Amtswegigkeit des Verfahrens und der Erforschung der materiellen Wahrheit die Beweislast für die Richtigkeit der Behauptung, daß seine Rechte durch die Handlungsweise des Antragsgegners verletzt worden seien (hier: Verletzung der Geheimhaltungspflicht nach § 115 Abs 4 ArbVG).« Das betrifft ein Verfahren vor dem Einigungsamt nach dem ArbVG; für das AVG nicht verallgemeinert und nicht modelliert (siehe auch RS0049771 in `AVG.ZweckGangErmittlungsverfahrens`: Beweislast der Behörde, vorbehaltlich gegenteiliger Sonderregelungen).
* **§ 45 Abs 3, nicht verwertet:** RW0000946 (OLG, 132Bs418/18t, 28. 3. 2019): »Parteiengehör ist von Amts wegen, ausdrücklich, in förmlicher Weise, unter Einräumung einer angemessenen Frist und unter Beachtung des § 13a AVG einzuräumen.« Der Rechtssatz stammt aus einem Beschwerdeverfahren eines Oberlandesgerichts; ob und wie er auf das Verwaltungsverfahren der Behörde zu übertragen ist, geht aus dem Rechtssatz nicht hervor. Nicht modelliert.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung: Die Rechtssätze zu § 45 betreffen Verfahren nach anderen Gesetzen (RAO, ArbVG) oder ein Beschwerdeverfahren.

## Befunde

* **Beweisbedürftigkeit (`beweis_entbehrlich`):** Offenkundige Tatsachen und gesetzlich vermutete Tatsachen bedürfen keines Beweises; ob eine Tatsache offenkundig ist, ist eine Wertung der Behörde.
* **Gehör (`gehoer_nachtraegliche_beweisaufnahme`, `gehoer_beide_noetig`):** Die Partei muss vom Ergebnis der Beweisaufnahme Kenntnis erhalten und dazu Stellung nehmen können; die Kenntnis betrifft auch nachträgliche Beweisaufnahmen (RS0049652).
* **Beweismittel (`beweismittel_beide_merkmale`):** Beweismittel ist, was geeignet und zweckdienlich ist; fehlt eines von beiden feststehend, kommt es nicht in Betracht, auch wenn das andere offen ist.
* **Urkunden (`urkunde_liefert_beweis`):** Inländische öffentliche Urkunden beweisen auch die ausdrücklich genannten Voraussetzungen ihrer Ausstellung; fehlt ein Merkmal, gibt das Modell `offen`.

**Wortlautfragen, die das Modell nicht entscheidet:**
* Ob die Aufzählung des § 45 Abs 1 („bei der Behörde offenkundig“ und gesetzliche Vermutung) auch notorische Tatsachen ohne Offenkundigkeit bei der Behörde meint, sagt der Text nicht; das Modell folgt dem Wortlaut („bei der Behörde offenkundig“).
* Ob § 47 Satz 2 die Rechtsfolge auch für ausländische öffentliche Urkunden ausschließt oder nur nicht regelt, sagt der Text nicht; das Modell gibt dort kein Ergebnis über die Maßgabe hinaus (`offen`), ebenso wenn die Voraussetzung der Ausstellung nicht ausdrücklich genannt ist.
* Der Auftrag an die Partei, den Beweis anders zu führen, hängt nach dem Wortlaut allein an den Bedenken der Behörde („im Hinblick auf die besonderen Umstände des Einzelfalles“); das Modell fügt keine weitere Bedingung hinzu und rechnet den Auftrag nicht (nur Ermessen, siehe unten).

**Annahmen:**
* Offenkundigkeit, Eignung und Zweckdienlichkeit sind Wertungen mit der Voreinstellung offen; die Eigenschaften der Urkunde (inländisch, öffentlich, ausdrücklich genannt) sind Tatsachen.

## Nicht modelliert

* @nicht-modelliert p45/abs2: Die freie Beweiswürdigung ist selbst die Wertung der Behörde; ein Rechenschritt wäre nur eine Wiederholung dieser Wertung.
* @nicht-modelliert p47/t1/satz1: Verweis auf die Beweiskraft nach §§ 292 bis 294, 296, 310 und 311 ZPO; die ZPO-Vorschriften sind hier nicht modelliert.
* Die Beweislast, die Beweiswürdigung im Einzelnen, ausländische Urkunden und die Rechtsmittel gegen die Beweiswürdigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45, 46, 47 AVG (Beweisbedürftigkeit, Gehör zum Beweisergebnis, Beweismittel, Urkunden), OGH RS0049652 | `beweis_entbehrlich`, `gehoer_nachtraegliche_beweisaufnahme`, `beweismittel_beide_merkmale`, `urkunde_liefert_beweis`

namespace AustrianLawLean.AVG.Beweise

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 45 Abs 1: Tatsachen, die bei der Behörde offenkundig sind, und solche, für die das Gesetz eine Vermutung aufstellt,
    bedürfen keines Beweises. `ja`: kein Beweis nötig; `nein`: nach dieser Vorschrift nicht beweisfrei (die Behörde würdigt dann
    nach Abs 2 frei); `offen`: Ob die Tatsache offenkundig ist, steht nicht fest.
    @key p45/abs1 -/
def beweisEntbehrlich (offenkundigBeiBehoerde : Wertung) (gesetzlicheVermutung : Bool) : Wertung :=
  oder offenkundigBeiBehoerde (ofBool gesetzlicheVermutung)

/-- § 45 Abs 3: Den Parteien ist Gelegenheit zu geben, vom Ergebnis der Beweisaufnahme Kenntnis zu nehmen und dazu Stellung zu
    nehmen. `ergebnisseAllerBeweisaufnahmenBekannt` umfasst auch nachträgliche Beweisaufnahmen (RS0049652).
    @key p45/abs3 -/
def gehoerGewahrt (ergebnisseAllerBeweisaufnahmenBekannt stellungnahmeMoeglich : Bool) : Bool :=
  ergebnisseAllerBeweisaufnahmenBekannt && stellungnahmeMoeglich

/-- § 46: Als Beweismittel kommt in Betracht, was zur Feststellung des maßgebenden Sachverhaltes geeignet und nach Lage des
    Falles zweckdienlich ist.
    @key p46/t1 -/
def beweismittelInBetracht (geeignet zweckdienlich : Wertung) : Wertung := und geeignet zweckdienlich

/-- § 47 Satz 2: Eine inländische öffentliche Urkunde liefert den Beweis auch über die Tatsachen und Rechtsverhältnisse, die
    Voraussetzung ihrer Ausstellung waren und in der Urkunde ausdrücklich genannt sind. `ja`, wenn alle drei Merkmale vorliegen;
    sonst sagt die Maßgabe nichts und das Modell gibt `offen` (auch für ausländische oder nicht öffentliche Urkunden, und wenn die
    Voraussetzung nicht ausdrücklich genannt ist). Der zweite Teil des Satzes (Bedenken der Behörde, Auftrag an die Partei, den
    Beweis anders zu führen) ist ein Ermessen auf Grund einer reinen Wertung und nicht modelliert.
    @key p47/t1/satz2 -/
def urkundeLiefertBeweisUeberAusstellung (inlaendisch oeffentlich ausdruecklichGenannt : Bool) : Wertung :=
  if inlaendisch && oeffentlich && ausdruecklichGenannt then ja else offen

theorem beweis_entbehrlich :
    beweisEntbehrlich .ja false = ja ∧ beweisEntbehrlich .nein true = ja ∧ beweisEntbehrlich .nein false = nein ∧
    beweisEntbehrlich .offen false = offen ∧ beweisEntbehrlich .offen true = ja := by decide

theorem gehoer_beide_noetig :
    gehoerGewahrt true true = true ∧ gehoerGewahrt true false = false ∧ gehoerGewahrt false true = false := by decide

/-- RS0049652: Wird das Ergebnis nachträglicher Beweisaufnahmen nicht bekannt gegeben, ist das Gehör nicht gewahrt, auch wenn eine
    Stellungnahme zum früheren Ergebnis möglich war. -/
theorem gehoer_nachtraegliche_beweisaufnahme :
    gehoerGewahrt false true = false ∧ gehoerGewahrt true true = true := by decide

theorem beweismittel_beide_merkmale :
    beweismittelInBetracht .ja .ja = ja ∧ beweismittelInBetracht .ja .nein = nein ∧
    beweismittelInBetracht .nein .offen = nein ∧ beweismittelInBetracht .ja .offen = offen := by decide

/-- Die Maßgabe liefert nur für inländische öffentliche Urkunden mit ausdrücklich genannter Voraussetzung ein `ja`; sonst schweigt sie. -/
theorem urkunde_liefert_beweis :
    urkundeLiefertBeweisUeberAusstellung true true true = ja ∧ urkundeLiefertBeweisUeberAusstellung true true false = offen ∧
    urkundeLiefertBeweisUeberAusstellung false true true = offen ∧ urkundeLiefertBeweisUeberAusstellung true false true = offen := by
  decide

end AustrianLawLean.AVG.Beweise
