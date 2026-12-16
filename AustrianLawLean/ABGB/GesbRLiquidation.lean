import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.GesbRBeteiligung
import AustrianLawLean.ABGB.GesbRBeschluss
import AustrianLawLean.ABGB.GesbRNachfolge

/-!
# Gesellschaft bürgerlichen Rechts: Liquidation (§§ 1216a bis 1216e ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), 7. Abschnitt „Liquidation“:
§ 1216a (`NOR40233202`, „Nachwirkung des Gesellschaftsvertrages“), § 1216b (`NOR40233203`, „Bestellung der Liquidatoren“), § 1216c (`NOR40165266`, „Rechte und Pflichten der Liquidatoren“),
§ 1216d (`NOR40165267`, „Handeln der Liquidatoren“), § 1216e (`NOR40165268`, „Aufteilung und Ausgleich unter den Gesellschaftern“). Zur Auflösung selbst siehe `ABGB.GesbRAufloesung`, zur Abfindung
des Ausgeschiedenen `ABGB.GesbRNachfolge`, zum Beschluss nach Köpfen oder Anteilen `ABGB.GesbRBeschluss`.

Zitate:
* **§ 1216a ABGB:** „(1) Trotz Auflösung der Gesellschaft bestehen die gesellschaftsvertraglichen Rechte und Pflichten der Gesellschafter zueinander soweit fort, als dies für die Liquidation erforderlich ist und sich aus den folgenden Bestimmungen nichts anderes ergibt. Gesellschaftsbezogene Rechtsverhältnisse der Gesellschafter zu Dritten werden in ihrem Fortbestand durch die Auflösung und Liquidation der Gesellschaft nur dann berührt, wenn dies mit dem Dritten vereinbart wurde. (2) Die Gesellschafter können anstelle der Liquidation eine andere Art der Auseinandersetzung vereinbaren. Ist die Gesellschaft durch Kündigung nach § 339 Abs. 1 EO oder durch die Eröffnung des Konkursverfahrens über das Vermögen eines Gesellschafters aufgelöst, so kann die Liquidation nur mit Zustimmung des Verwalters oder des Masseverwalters unterbleiben.“
* **§ 1216b ABGB:** „(1) Nach der Auflösung der Gesellschaft haben, sofern der Gesellschaftsvertrag nicht anderes bestimmt, die Gesellschafter als Liquidatoren das Gesellschaftsvermögen abzuwickeln. Mehrere Erben eines Gesellschafters haben einen gemeinsamen Vertreter zu bestellen. Ist über das Vermögen eines Gesellschafters das Konkursverfahren oder das Sanierungsverfahren eröffnet und dem Gesellschafter die Eigenverwaltung entzogen, so tritt der Insolvenzverwalter an die Stelle des Gesellschafters. (2) Auf Antrag eines Beteiligten kann aus wichtigen Gründen die Ernennung von Liquidatoren durch das Gericht erfolgen, in dessen Sprengel einer der Gesellschafter seinen Wohnsitz oder Sitz hat. Das Gericht kann in einem solchen Fall Personen zu Liquidatoren ernennen, die nicht zu den Gesellschaftern gehören. Als Beteiligter gilt außer den Gesellschaftern auch der Verwalter, durch den die Kündigung der Gesellschaft erfolgt ist. (3) Die Abberufung von Liquidatoren geschieht durch einstimmigen Beschluss der Beteiligten; sie kann auf Antrag eines Beteiligten aus wichtigen Gründen auch durch das Gericht erfolgen. (4) Die Gesellschafter sind verpflichtet, die Liquidation und die Liquidatoren soweit möglich den Vertragspartnern, Gläubigern und Schuldnern mitzuteilen sowie auf ortsübliche Weise bekannt zu machen.“
* **§ 1216c ABGB:** „(1) Die Liquidatoren haben die laufenden Geschäfte zu beenden, die gesellschaftsbezogenen Forderungen einzuziehen und die Gesellschaftsgläubiger zu befriedigen. Zur Beendigung schwebender Geschäfte können die Liquidatoren auch neue Geschäfte eingehen. (2) Den Gesellschaftern sind die Gegenstände, die sie der Gesellschaft zur Benutzung überlassen haben, zurückzugeben. Für einen durch Zufall abhanden gekommenen oder verschlechterten Gegenstand gebührt ihnen gegenüber den anderen Gesellschaftern kein Ersatz.“
* **§ 1216d ABGB:** „Die Liquidatoren vertreten die Gesellschafter gerichtlich und außergerichtlich als Gesamtvertreter, sofern die Gesellschafter nicht einvernehmlich etwas anderes vereinbaren. Die Liquidatoren können einzelne von ihnen zur Vornahme bestimmter Geschäfte oder bestimmter Arten von Geschäften ermächtigen. Jeder Liquidator ist alleine befugt, gesellschaftsbezogene Erklärungen entgegenzunehmen.“
* **§ 1216e ABGB:** „(1) Das nach Berücksichtigung der Schulden verbleibende Gesellschaftsvermögen ist nach dem Verhältnis der Beteiligung der Gesellschafter unter Berücksichtigung ihrer Guthaben und Verbindlichkeiten aus dem Gesellschaftsverhältnis unter die Gesellschafter zu verteilen. (2) Das während der Liquidation entbehrliche Geld wird vorläufig verteilt. Zur Deckung noch nicht fälliger oder streitiger Verbindlichkeiten sowie zur Sicherung der den Gesellschaftern bei der Schlussverteilung zukommenden Beträge ist das Erforderliche zurückzubehalten. § 1196 Abs. 1 ist während der Liquidation nicht anzuwenden. (3) Entsteht über die Verteilung des Gesellschaftsvermögens Streit unter den Gesellschaftern, so haben die Liquidatoren die Verteilung bis zur Entscheidung des Streites auszusetzen. (4) Reicht das Gesellschaftsvermögen zur Deckung der Guthaben von Gesellschaftern aus dem Gesellschaftsverhältnis nicht aus, so sind die übrigen Gesellschafter ihnen gegenüber verpflichtet, für den Betrag im Verhältnis ihrer Verbindlichkeiten aus dem Gesellschaftsverhältnis aufzukommen. Kann von einem Gesellschafter der auf ihn entfallende Betrag nicht erlangt werden, so wird der Ausfall auf die übrigen Gesellschafter wie ein Verlust verteilt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: je ein Treffer zu den §§ 1216a bis 1216e, alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0131904** (`ECLI:AT:OGH0002:2017:RS0131904`, § 1216a Abs 2): »Eine „andere Art der Auseinandersetzung“ im Sinne des § 1216a Abs 2 ABGB liegt bei der Veräußerung des Gesamtunternehmens nur dann vor, wenn der Erlös aus der Veräußerung nicht zur Befriedigung der Gläubiger verwendet,
  sondern sogleich unter den Gesellschaftern verteilt würde.« Modelliert in `andere_art_bei_glaeubigerbefriedigung_nein`.
* **OGH RS0131902** (`ECLI:AT:OGH0002:2017:RS0131902`, § 1216b Abs 1): »Die Gesellschafter der GesbR werden mit Auflösung der Gesellschaft und Eintritt in die Liquidation automatisch Liquidatoren, ohne dass es einer besonderen Annahmeerklärung bedarf, wobei sie einander zur Übernahme des Liquidatorenamtes
  und zur Erfüllung der sich daraus ergebenden Aufgaben auch verpflichtet sind.« Nicht eigens modelliert (keine Annahmeerklärung, Pflicht zur Übernahme); die Grundregel steht in `liquidator_gesellschafter`.
* **OGH RS0062306** (`ECLI:AT:OGH0002:1984:RS0062306`, § 1216c Abs 1, im RIS auch bei HGB § 149): »Wie die Umsetzung des Vermögens in Geld stattzufinden hat, bestimmen die Liquidatoren nach pflichtgemäßem Ermessen.« Nicht modelliert (Ermessen).
* **OGH RS0131903** (`ECLI:AT:OGH0002:2017:RS0131903`, § 1216d): »Den Liquidatoren kommt sowohl im Innen- als auch im Außenverhältnis Gesamtgeschäftsführungs- und Gesamtvertretungsbefugnis zu, sodass für die Wirksamkeit sämtlicher Handlungen die Zustimmung aller erforderlich ist.
  Die Liquidatoren entscheiden nach pflichtgemäßem Ermessen, ob sie einer von einem anderen Liquidator gewünschten Handlung zustimmen. Die Zustimmung kann nur bei Vorliegen eines sachlichen Grundes verweigert oder verzögert werden.
  Bei pflichtwidriger Verweigerung der Zustimmung kann der Liquidator von den übrigen zu einem pflichtgemäßen Verhalten gezwungen werden.« Modelliert in `verweigerung_ohne_grund_pflichtwidrig`, `handeln_gesamtvertretung`.
* **OGH RS0061907** (`ECLI:AT:OGH0002:1958:RS0061907`, § 1216e Abs 3, im RIS auch bei HGB §§ 155 und 156; die Fundstelle spricht von Abwicklern, den Begriffen des HGB): »Besteht zwischen den Gesellschaftern Streit über die Höhe der ihnen zustehenden Kapitalanteile oder über die Gewinnanteile, falls diese als Verteilungsschlüssel zugrunde zu legen wären,
  dann kann eine Zuteilung durch die Abwickler nicht erfolgen. Sie müssen vielmehr die Verteilung bis zur Entscheidung des Rechtsstreites aussetzen. Die Klage ist weder gegen die Abwickler noch gegen die Gesellschaft, sondern gegen die den Anspruch bestreitenden Gesellschafter zu richten.
  Finden sich die Abwickler auch auf Grund des im Prozesse der Gesellschafter ergangenen Urteiles zur Verteilung nicht bereit, dann steht den Gesellschaftern eine Klage zu.« Modelliert in `streit_setzt_verteilung_aus`; der Prozess selbst nicht.

## Befunde

* **§ 1216a Abs 1: Die Rechte und Pflichten aus dem Vertrag bestehen soweit fort, als die Liquidation es erfordert, außer die folgenden Bestimmungen sagen anderes; Rechtsverhältnisse zu Dritten werden nur durch Vereinbarung berührt
  (`nachwirkung_erforderlich`, `nachwirkung_nicht_erforderlich`, `nachwirkung_anders_bestimmt`, `dritte_nur_bei_vereinbarung`).**
* **§ 1216a Abs 2: Eine andere Art der Auseinandersetzung ersetzt die Liquidation; bei Kündigung nach § 339 Abs 1 EO oder Konkurs eines Gesellschafters nur mit Zustimmung des Verwalters (`liquidation_entfaellt_nur_mit_vereinbarung`,
  `verwalter_zustimmung_noetig`, `ohne_verwalter_genuegt_vereinbarung`).**
* **§ 1216b Abs 1: Die Gesellschafter sind Liquidatoren, außer der Vertrag bestimmt anderes; mehrere Erben haben einen gemeinsamen Vertreter; im Insolvenzverfahren ohne Eigenverwaltung tritt der Verwalter ein
  (`liquidator_gesellschafter`, `liquidator_erben`, `liquidator_insolvenz`, `vertrag_vor_bei_normalfall`, `vertrag_bei_sonderlage_ungeregelt`).**
* **§ 1216b Abs 2 und 3: Gerichtliche Ernennung und Abberufung nur auf Antrag eines Beteiligten aus wichtigem Grund; Abberufung durch die Beteiligten einstimmig; Beteiligter ist auch der kündigende Verwalter
  (`gericht_braucht_antrag`, `gericht_braucht_wichtigen_grund`, `abberufung_einstimmig`, `verwalter_ist_beteiligter`).**
* **§ 1216c: Neue Geschäfte nur ausdrücklich zur Beendigung schwebender; für Zufall kein Ersatz bei Rückgabe überlassener Gegenstände (`neues_geschaeft_zur_beendigung`, `neues_geschaeft_sonst_offen`, `zufall_kein_ersatz`).**
* **§ 1216d: Gesamtvertretung der Liquidatoren, Einzelermächtigung möglich; jeder Liquidator allein empfangsbefugt; Verweigerung der Zustimmung ohne sachlichen Grund pflichtwidrig
  (`handeln_gesamtvertretung`, `handeln_einzelermaechtigung`, `handeln_abweichung_offen`, `empfang_allein`, `empfang_nur_liquidator`, `verweigerung_ohne_grund_pflichtwidrig`).**
* **§ 1216e: Verteilt wird nur, was nach Schulden und Rückbehalt bleibt; die Nachschüsse der übrigen gleichen den Fehlbetrag höchstens aus; bei Streit wird ausgesetzt; § 1196 Abs 1 gilt in der Liquidation nicht
  (`verteilbar_hoechstens_geld`, `verteilbar_null_wenn_abzuege_decken`, `fehlbetrag_nachschuesse_hoechstens`, `streit_setzt_verteilung_aus`, `abs1_entfaellt_in_liquidation`).**

**Annahmen:** (1) Die Pflicht zur Verteilung „nach dem Verhältnis der Beteiligung“ wird mit `ABGB.GesbRBeteiligung.anteilsbetrag` gerechnet (abgerundet, ganze Cent). (2) Wichtige Gründe und sachliche Gründe sind Wertungen (`ja`, `nein`, `offen`).
(3) „Zufall“ im Sinn des § 1216c Abs 2 Satz 2 wird wie in § 1203 Abs 1 (`ABGB.GesbRNachfolge.ersatzAusgeschlossen`) behandelt, da der Wortlaut übereinstimmt.

## Nicht modelliert

* **Wortlautfragen ohne Rechtssatz zum heutigen Text:**
  * § 1216b Abs 1 beginnt mit „sofern der Gesellschaftsvertrag nicht anderes bestimmt“; ob diese Vorbehaltsklausel auch für die Sätze 2 und 3 (Erben, Insolvenzverwalter) gilt, sagt der Wortlaut nicht. Das Modell liefert in diesen Fällen bei abweichendem Vertrag `ungeregelt`.
  * § 1216a Abs 2 Satz 2 verlangt für die Kündigung nach § 339 Abs 1 EO und den Konkurs die Zustimmung des „Verwalters oder des Masseverwalters“; ob die Zustimmung bei Eigenverwaltung des Schuldners einzuholen ist, steht nicht dort. Das Modell nimmt die Zustimmung als Tatsache.
  * § 1216e Abs 1 verteilt „nach dem Verhältnis der Beteiligung … unter Berücksichtigung ihrer Guthaben und Verbindlichkeiten“; wie Guthaben und Verbindlichkeiten in die Rechnung eingehen (vorab oder in der Quote), regelt der Wortlaut nicht. Das Modell rechnet nur den Fehlbetrag nach Abs 4 und den verteilbaren Betrag.
  * § 1216d Satz 1: Was eine „einvernehmliche“ Abweichung ist, wenn nicht alle Gesellschafter Liquidatoren sind, steht nicht im Text; das Modell liefert bei Abweichung `offen`.
* Gerichtsverfahren (Ernennung, Abberufung, Streit über die Verteilung), die Art der Bekanntmachung nach § 1216b Abs 4 („auf ortsübliche Weise“), die Umsetzung des Vermögens in Geld (Ermessen, RS0062306), Haftung der Liquidatoren, die Behandlung von Gesellschaftsgläubigern im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1216a bis 1216e ABGB, OGH RS0131904, RS0131902, RS0062306, RS0131903, RS0061907 | `verwalter_zustimmung_noetig`, `andere_art_bei_glaeubigerbefriedigung_nein`, `abberufung_einstimmig`, `handeln_gesamtvertretung`, `fehlbetrag_nachschuesse_hoechstens`

namespace AustrianLawLean.ABGB.GesbRLiquidation

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.GesbRBeteiligung (anteilsbetrag teile_zusammen_hoechstens_ganzes)
open AustrianLawLean.ABGB.GesbRBeschluss (einstimmig einstimmig_iff)

/-! ## Nachwirkung des Gesellschaftsvertrages (§ 1216a) -/

/-- § 1216a Abs 1 Satz 1: Rechte und Pflichten der Gesellschafter bestehen trotz Auflösung fort, soweit die Liquidation es erfordert, und soweit sich aus den folgenden Bestimmungen (§§ 1216b bis 1216e) nichts anderes ergibt.
`andersBestimmt`: Eine der folgenden Bestimmungen regelt die Sache anders. Ergebnis: Ergibt sich die Fortgeltung aus Abs 1? (`nein` heißt nur: nicht aus Abs 1.) -/
def nachwirkung (erforderlich : Wertung) (andersBestimmt : Bool) : Wertung :=
  if andersBestimmt then .nein else erforderlich

/-- § 1216a Abs 1 Satz 2: Gesellschaftsbezogene Rechtsverhältnisse der Gesellschafter zu Dritten werden durch Auflösung und Liquidation nur berührt, wenn das mit dem Dritten vereinbart wurde. -/
def drittBeruehrt (vereinbartMitDritten : Bool) : Bool := vereinbartMitDritten

/-- **Befund (§ 1216a Abs 1 Satz 1):** Ist die Fortgeltung für die Liquidation erforderlich und nichts anderes bestimmt, gilt sie fort. -/
theorem nachwirkung_erforderlich : nachwirkung .ja false = .ja := rfl

/-- **Befund (§ 1216a Abs 1 Satz 1):** Ist sie nicht erforderlich, gilt sie nach Abs 1 nicht fort; ist es offen, bleibt es offen. -/
theorem nachwirkung_nicht_erforderlich : nachwirkung .nein false = .nein ∧ nachwirkung .offen false = .offen := by decide

/-- **Befund (§ 1216a Abs 1 Satz 1):** Regelt eine der folgenden Bestimmungen die Sache anders, ergibt sich nichts aus Abs 1. -/
theorem nachwirkung_anders_bestimmt (e : Wertung) : nachwirkung e true = .nein := rfl

/-- **Befund (§ 1216a Abs 1 Satz 2):** Dritte werden nur durch Vereinbarung mit ihnen berührt. -/
theorem dritte_nur_bei_vereinbarung : drittBeruehrt true = true ∧ drittBeruehrt false = false := by decide

/-- § 1216a Abs 2: Entfällt die Liquidation, weil die Gesellschafter eine andere Art der Auseinandersetzung vereinbart haben? Ist die Gesellschaft durch Kündigung nach § 339 Abs 1 EO oder durch Konkurs eines Gesellschafters aufgelöst,
ist zusätzlich die Zustimmung des Verwalters oder Masseverwalters nötig. -/
def liquidationEntfaellt (andereArtVereinbart aufgeloestDurchEOKuendigungOderKonkurs verwalterStimmtZu : Bool) : Bool :=
  andereArtVereinbart && (!aufgeloestDurchEOKuendigungOderKonkurs || verwalterStimmtZu)

/-- **Befund (§ 1216a Abs 2 Satz 1):** Ohne Vereinbarung einer anderen Art der Auseinandersetzung bleibt es bei der Liquidation. -/
theorem liquidation_entfaellt_nur_mit_vereinbarung (a b : Bool) : liquidationEntfaellt false a b = false := by simp [liquidationEntfaellt]

/-- **Befund (§ 1216a Abs 2 Satz 2):** Bei Kündigung nach § 339 Abs 1 EO oder Konkurs entfällt die Liquidation nur mit Zustimmung des Verwalters. -/
theorem verwalter_zustimmung_noetig : liquidationEntfaellt true true false = false ∧ liquidationEntfaellt true true true = true := by decide

/-- **Befund (§ 1216a Abs 2 Satz 1):** Sonst genügt die Vereinbarung allein. -/
theorem ohne_verwalter_genuegt_vereinbarung (z : Bool) : liquidationEntfaellt true false z = true := by simp [liquidationEntfaellt]

/-- OGH RS0131904: Ist eine Veräußerung des Gesamtunternehmens eine „andere Art der Auseinandersetzung“? Nur dann, wenn der Erlös nicht zur Befriedigung der Gläubiger verwendet, sondern sogleich unter den Gesellschaftern verteilt würde.
Das ist eine notwendige Bedingung (`nur dann`): Ist der Erlös zur Befriedigung der Gläubiger bestimmt, ist es keine andere Art; sonst bleibt die Frage offen. -/
def andereArtBeiVeraeusserung (veraeusserungGesamtunternehmen erloesSogleichUnterGesellschaftern : Bool) : Wertung :=
  if veraeusserungGesamtunternehmen && !erloesSogleichUnterGesellschaftern then .nein else .offen

/-- **Befund (OGH RS0131904):** Dient der Erlös der Gläubigerbefriedigung, ist die Veräußerung des Gesamtunternehmens keine andere Art der Auseinandersetzung. -/
theorem andere_art_bei_glaeubigerbefriedigung_nein : andereArtBeiVeraeusserung true false = .nein := rfl

/-- **Befund (OGH RS0131904):** Wird der Erlös sogleich verteilt oder liegt keine Veräußerung des Gesamtunternehmens vor, sagt der Rechtssatz nichts; das Modell lässt es offen. -/
theorem andere_art_sonst_offen : andereArtBeiVeraeusserung true true = .offen ∧ andereArtBeiVeraeusserung false false = .offen := by decide

/-! ## Bestellung der Liquidatoren (§ 1216b) -/

/-- Lage der Gesellschafter bei der Bestellung der Liquidatoren (§ 1216b Abs 1). -/
inductive Lage where
  /-- Lebende Gesellschafter ohne Besonderheit. -/
  | normal
  /-- Ein Gesellschafter ist verstorben und hat mehrere Erben. -/
  | mehrereErben
  /-- Über das Vermögen eines Gesellschafters ist das Konkurs- oder Sanierungsverfahren eröffnet und ihm die Eigenverwaltung entzogen. -/
  | insolvenzOhneEigenverwaltung
  deriving DecidableEq, Repr

/-- Wer wirkt als Liquidator? -/
inductive Liquidator where
  /-- Der Gesellschafter selbst. -/
  | gesellschafterSelbst
  /-- Ein gemeinsamer Vertreter der mehreren Erben. -/
  | gemeinsamerVertreter
  /-- Der Insolvenzverwalter an Stelle des Gesellschafters. -/
  | insolvenzverwalter
  /-- Wer der Gesellschaftsvertrag bestimmt. -/
  | vertraglich
  /-- Der Wortlaut regelt es nicht (Vertrag weicht ab, Sonderlage). -/
  | ungeregelt
  deriving DecidableEq, Repr

/-- § 1216b Abs 1: Wer ist für den Gesellschafter Liquidator? Bestimmt der Vertrag anderes, geht das in der Normallage vor (Satz 1); in den Sonderlagen der Sätze 2 und 3 sagt der Wortlaut dazu nichts (`ungeregelt`). -/
def liquidator (vertragBestimmtAnderes : Bool) (l : Lage) : Liquidator :=
  match vertragBestimmtAnderes, l with
  | true, .normal => .vertraglich
  | true, _ => .ungeregelt
  | false, .normal => .gesellschafterSelbst
  | false, .mehrereErben => .gemeinsamerVertreter
  | false, .insolvenzOhneEigenverwaltung => .insolvenzverwalter

/-- **Befund (§ 1216b Abs 1 Satz 1):** Ohne abweichenden Vertrag sind die Gesellschafter selbst die Liquidatoren. -/
theorem liquidator_gesellschafter : liquidator false .normal = .gesellschafterSelbst := rfl

/-- **Befund (§ 1216b Abs 1 Satz 2):** Mehrere Erben haben einen gemeinsamen Vertreter. -/
theorem liquidator_erben : liquidator false .mehrereErben = .gemeinsamerVertreter := rfl

/-- **Befund (§ 1216b Abs 1 Satz 3):** Bei entzogener Eigenverwaltung tritt der Insolvenzverwalter an die Stelle des Gesellschafters. -/
theorem liquidator_insolvenz : liquidator false .insolvenzOhneEigenverwaltung = .insolvenzverwalter := rfl

/-- **Befund (§ 1216b Abs 1 Satz 1):** Der Vertrag geht in der Normallage vor. -/
theorem vertrag_vor_bei_normalfall : liquidator true .normal = .vertraglich := rfl

/-- **Befund (Wortlautfrage zu § 1216b Abs 1):** In den Sonderlagen bleibt bei abweichendem Vertrag ungeregelt, wer Liquidator ist. -/
theorem vertrag_bei_sonderlage_ungeregelt :
    liquidator true .mehrereErben = .ungeregelt ∧ liquidator true .insolvenzOhneEigenverwaltung = .ungeregelt := by decide

/-- § 1216b Abs 2 Satz 3: Beteiligter ist jeder Gesellschafter und der Verwalter, durch den die Kündigung der Gesellschaft erfolgt ist. -/
def beteiligter (istGesellschafter kuendigenderVerwalter : Bool) : Bool := istGesellschafter || kuendigenderVerwalter

/-- § 1216b Abs 2 und 3: Das Gericht ernennt Liquidatoren (Abs 2) oder beruft sie ab (Abs 3 Satz 2) auf Antrag eines Beteiligten aus wichtigen Gründen. Ergebnis: Sind diese Voraussetzungen erfüllt? -/
def gerichtMoeglich (antragEinesBeteiligten : Bool) (wichtigerGrund : Wertung) : Wertung :=
  (ofBool antragEinesBeteiligten).und wichtigerGrund

/-- § 1216b Abs 3 Satz 1: Die Beteiligten berufen Liquidatoren durch einstimmigen Beschluss ab. `stimmen`: die Stimmen der Beteiligten (`true` = Zustimmung). -/
def abberufungBeschlossen (stimmen : List Bool) : Bool := einstimmig stimmen

/-- **Befund (§ 1216b Abs 2 und 3):** Ohne Antrag eines Beteiligten kann das Gericht nicht handeln. -/
theorem gericht_braucht_antrag (w : Wertung) : gerichtMoeglich false w = .nein := by cases w <;> rfl

/-- **Befund (§ 1216b Abs 2 und 3):** Ohne wichtigen Grund kann es nicht handeln; ist der Grund offen, bleibt es offen. -/
theorem gericht_braucht_wichtigen_grund :
    gerichtMoeglich true .nein = .nein ∧ gerichtMoeglich true .offen = .offen ∧ gerichtMoeglich true .ja = .ja := by decide

/-- **Befund (§ 1216b Abs 3 Satz 1):** Die Abberufung durch die Beteiligten ist genau bei Einstimmigkeit beschlossen; eine Gegenstimme genügt zur Verhinderung. -/
theorem abberufung_einstimmig (stimmen : List Bool) : abberufungBeschlossen stimmen = true ↔ ∀ s ∈ stimmen, s = true := by
  unfold abberufungBeschlossen
  exact einstimmig_iff stimmen

/-- **Befund (§ 1216b Abs 2 Satz 3):** Der kündigende Verwalter ist Beteiligter, auch wenn er nicht Gesellschafter ist; wer weder Gesellschafter noch kündigender Verwalter ist, nicht. -/
theorem verwalter_ist_beteiligter : beteiligter false true = true ∧ beteiligter false false = false ∧ beteiligter true false = true := by decide

/-- **Beispiel (§ 1216b Abs 3):** Drei Beteiligte, eine Gegenstimme: keine Abberufung; alle dafür: Abberufung. -/
theorem abberufung_beispiele :
    abberufungBeschlossen [true, true, false] = false ∧ abberufungBeschlossen [true, true, true] = true := by decide

/-- § 1216b Abs 4: Die Gesellschafter müssen die Liquidation und die Liquidatoren soweit möglich Vertragspartnern, Gläubigern und Schuldnern mitteilen und bekannt machen. Ergebnis: Besteht die Pflicht im Einzelfall? -/
def bekanntmachungPflicht (moeglich : Bool) : Bool := moeglich

/-- **Befund (§ 1216b Abs 4):** Die Pflicht besteht nur, soweit die Mitteilung möglich ist. -/
theorem bekanntmachung_nur_soweit_moeglich : bekanntmachungPflicht false = false ∧ bekanntmachungPflicht true = true := by decide

/-! ## Rechte und Pflichten der Liquidatoren, Handeln (§§ 1216c, 1216d) -/

/-- § 1216c Abs 1 Satz 2: Dürfen die Liquidatoren ein neues Geschäft eingehen? Zur Beendigung schwebender Geschäfte ausdrücklich ja; für andere Zwecke sagt der Wortlaut nichts (`offen`). -/
def neuesGeschaeftErlaubt (dientBeendigungSchwebender : Wertung) : Wertung :=
  match dientBeendigungSchwebender with
  | .ja => .ja
  | _ => .offen

/-- **Befund (§ 1216c Abs 1 Satz 2):** Zur Beendigung schwebender Geschäfte sind neue Geschäfte erlaubt. -/
theorem neues_geschaeft_zur_beendigung : neuesGeschaeftErlaubt .ja = .ja := rfl

/-- **Befund (Wortlautfrage zu § 1216c Abs 1):** Dient das Geschäft nicht oder nicht erkennbar der Beendigung, sagt der Wortlaut nichts; es bleibt offen, nicht verboten. -/
theorem neues_geschaeft_sonst_offen : neuesGeschaeftErlaubt .nein = .offen ∧ neuesGeschaeftErlaubt .offen = .offen := by decide

/-- § 1216c Abs 2 Satz 2: Für einen durch Zufall abhanden gekommenen oder verschlechterten Gegenstand gebührt kein Ersatz; `true`: Ersatz ausgeschlossen. Wie § 1203 Abs 1 (`GesbRNachfolge.ersatzAusgeschlossen`). -/
def rueckgabeErsatzAusgeschlossen (durchZufall : Bool) : Bool := AustrianLawLean.ABGB.GesbRNachfolge.ersatzAusgeschlossen durchZufall

/-- **Befund (§ 1216c Abs 2 Satz 2):** Zufall begründet keinen Ersatz; die Regel stimmt mit § 1203 Abs 1 überein. -/
theorem zufall_kein_ersatz (z : Bool) :
    rueckgabeErsatzAusgeschlossen z = AustrianLawLean.ABGB.GesbRNachfolge.ersatzAusgeschlossen z ∧ rueckgabeErsatzAusgeschlossen true = true := ⟨rfl, rfl⟩

/-- § 1216d Satz 1 und 2 (mit OGH RS0131903): Ist die Handlung der Liquidatoren wirksam? `zustimmungen`: die Zustimmungen der Liquidatoren (`true` = zugestimmt); `einzelErmaechtigt`: der handelnde Liquidator ist zu diesem Geschäft oder dieser Art
von Geschäften ermächtigt; `einvernehmlichAnders`: Die Gesellschafter haben einvernehmlich anderes vereinbart (dann sagt § 1216d nichts mehr: `offen`). -/
def handelnWirksam (zustimmungen : List Bool) (einzelErmaechtigt einvernehmlichAnders : Bool) : Wertung :=
  if einvernehmlichAnders then .offen else ofBool (einzelErmaechtigt || einstimmig zustimmungen)

/-- **Befund (§ 1216d Satz 1, RS0131903):** Ohne Ermächtigung und ohne Abweichung braucht die Handlung die Zustimmung aller. -/
theorem handeln_gesamtvertretung : handelnWirksam [true, true, false] false false = .nein ∧ handelnWirksam [true, true, true] false false = .ja := by decide

/-- **Befund (§ 1216d Satz 2):** Mit Ermächtigung genügt das Handeln des Ermächtigten. -/
theorem handeln_einzelermaechtigung : handelnWirksam [true, false] true false = .ja := by decide

/-- **Befund (§ 1216d Satz 1):** Bei einvernehmlicher Abweichung der Gesellschafter bleibt das Ergebnis offen. -/
theorem handeln_abweichung_offen (z : List Bool) (e : Bool) : handelnWirksam z e true = .offen := rfl

/-- § 1216d Satz 3: Jeder Liquidator ist allein befugt, gesellschaftsbezogene Erklärungen entgegenzunehmen; die Zustimmung der anderen ist nicht nötig. -/
def empfangWirksam (istLiquidator : Bool) (_zustimmungDerAnderen : Bool) : Bool := istLiquidator

/-- **Befund (§ 1216d Satz 3):** Die Zustimmung der anderen Liquidatoren ist für die Entgegennahme unerheblich. -/
theorem empfang_allein (l z1 z2 : Bool) : empfangWirksam l z1 = empfangWirksam l z2 := rfl

/-- **Befund (§ 1216d Satz 3):** Entgegennehmen kann nur ein Liquidator, dieser aber allein. -/
theorem empfang_nur_liquidator (z : Bool) : empfangWirksam true z = true ∧ empfangWirksam false z = false := ⟨rfl, rfl⟩

/-- OGH RS0131903: Die Zustimmung zu einer gewünschten Handlung kann nur bei sachlichem Grund verweigert oder verzögert werden. Ergebnis: Ist die Verweigerung pflichtwidrig? -/
def verweigerungPflichtwidrig (sachlicherGrund : Wertung) : Wertung := sachlicherGrund.nicht

/-- **Befund (OGH RS0131903):** Ohne sachlichen Grund ist die Verweigerung pflichtwidrig, mit sachlichem Grund nicht; ist der Grund offen, bleibt es offen. -/
theorem verweigerung_ohne_grund_pflichtwidrig :
    verweigerungPflichtwidrig .nein = .ja ∧ verweigerungPflichtwidrig .ja = .nein ∧ verweigerungPflichtwidrig .offen = .offen := by decide

/-! ## Aufteilung und Ausgleich (§ 1216e) -/

/-- § 1216e Abs 1 und 2: Verteilbar ist das Geld (oder Vermögen) nach Abzug der Schulden und der Rückbehalte für nicht fällige oder streitige Verbindlichkeiten und zur Sicherung der Schlussverteilung (Untergrenze 0). -/
def verteilbar (geld schulden rueckbehalt : Nat) : Nat := geld - (schulden + rueckbehalt)

/-- **Befund (§ 1216e Abs 1 und 2):** Verteilt wird nie mehr, als vorhanden ist. -/
theorem verteilbar_hoechstens_geld (g s r : Nat) : verteilbar g s r ≤ g := by
  unfold verteilbar; omega

/-- **Befund (§ 1216e Abs 1 und 2):** Decken Schulden und Rückbehalte das Geld, bleibt nichts zu verteilen. -/
theorem verteilbar_null_wenn_abzuege_decken (g s r : Nat) (h : g ≤ s + r) : verteilbar g s r = 0 := by
  unfold verteilbar; omega

/-- **Befund (§ 1216e Abs 1 und 2):** Genau dann bleibt etwas, wenn das Geld die Abzüge übersteigt (Grenze beidseitig). -/
theorem verteilbar_positiv_gdw (g s r : Nat) : 0 < verteilbar g s r ↔ s + r < g := by
  unfold verteilbar; omega

/-- § 1216e Abs 4 Satz 1: Reicht das Gesellschaftsvermögen zur Deckung der Guthaben von Gesellschaftern nicht aus, kommen die übrigen Gesellschafter im Verhältnis ihrer Verbindlichkeiten für den Fehlbetrag auf. Anteil eines Gesellschafters am Fehlbetrag
(abgerundet, ganze Cent, wie `ABGB.GesbRBeteiligung.anteilsbetrag`). -/
def fehlbetragsanteil (fehlbetrag verbindlichkeit gesamtverbindlichkeiten : Nat) : Nat := anteilsbetrag fehlbetrag verbindlichkeit gesamtverbindlichkeiten

/-- **Befund (§ 1216e Abs 4 Satz 1):** Die Anteile zweier Gesellschafter am Fehlbetrag übersteigen den Fehlbetrag nicht. -/
theorem fehlbetrag_nachschuesse_hoechstens (f a b : Nat) : fehlbetragsanteil f a (a + b) + fehlbetragsanteil f b (a + b) ≤ f :=
  teile_zusammen_hoechstens_ganzes f a b

/-- **Beispiel (§ 1216e Abs 4 Satz 1):** Fehlbetrag 100, Verbindlichkeiten 30 und 70: Anteile 30 und 70. -/
theorem fehlbetrag_beispiel : fehlbetragsanteil 100 30 100 = 30 ∧ fehlbetragsanteil 100 70 100 = 70 := by decide

/-- § 1216e Abs 3: Entsteht über die Verteilung Streit unter den Gesellschaftern, setzen die Liquidatoren die Verteilung bis zur Entscheidung des Streits aus. -/
def verteilungAusgesetzt (streitUnterGesellschaftern : Bool) : Bool := streitUnterGesellschaftern

/-- **Befund (§ 1216e Abs 3, RS0061907):** Bei Streit wird ausgesetzt, ohne Streit nicht. -/
theorem streit_setzt_verteilung_aus : verteilungAusgesetzt true = true ∧ verteilungAusgesetzt false = false := by decide

/-- § 1216e Abs 2 Satz 3: Ist § 1196 Abs 1 (Beschränkungen der Auszahlung von Gewinn, siehe `ABGB.GesbRGewinn`) anwendbar? In der Liquidation nicht. -/
def abs1Anwendbar (inLiquidation : Bool) : Bool := !inLiquidation

/-- **Befund (§ 1216e Abs 2 Satz 3):** In der Liquidation ist § 1196 Abs 1 nicht anzuwenden, davor schon. -/
theorem abs1_entfaellt_in_liquidation : abs1Anwendbar true = false ∧ abs1Anwendbar false = true := by decide

end AustrianLawLean.ABGB.GesbRLiquidation
