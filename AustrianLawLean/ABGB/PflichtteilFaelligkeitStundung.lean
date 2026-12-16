import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Anfall und Fälligkeit des Pflichtteilsanspruchs, Stundung, Sicherstellung (§§ 765 bis 768 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Vierzehntes Hauptstück „Vom Pflichtteil“: § 765 (`NOR40172978`, „5. Anfall und Fälligkeit“), § 766 (`NOR40172979`, „Stundung“), § 767 (`NOR40172980`), § 768 (`NOR40172981`, „Sicherstellung des Pflichtteilsanspruchs und Anpassung einer Stundungsregelung“). Den Pflichtteil dem Grunde und der Höhe nach enthält `ABGB.Erbrecht`, Deckung und Schuldner `ABGB.PflichtteilErfuellungDeckung`.

Zitate:
* **§ 765 Abs 1 ABGB:** „Der Pflichtteilsberechtigte erwirbt den Anspruch für sich und seine Nachfolger mit dem Tod des Verstorbenen.“ **Abs 2:** „Den Geldpflichtteil kann der Pflichtteilsberechtigte erst ein Jahr nach dem Tod des Verstorbenen fordern.“
* **§ 766 Abs 1 ABGB:** „Der letztwillig Verfügende kann die Stundung des Pflichtteilsanspruchs auf höchstens fünf Jahre nach seinem Tod oder die Zahlung in Teilbeträgen innerhalb dieses Zeitraums anordnen. Ebenso kann er die Deckung des Pflichtteils durch eine Zuwendung ganz oder zum Teil auf diesen Zeitraum erstrecken.“ **Abs 2:** „In den Fällen des Abs. 1 kann der Pflichtteilsberechtigte den gesamten oder restlichen Geldpflichtteil erst mit Ende dieses Zeitraums fordern, es sei denn, dass ihn dies unter Berücksichtigung aller Umstände unbillig hart träfe. Die Interessen und die Vermögenslage des Pflichtteilsschuldners sind angemessen zu berücksichtigen.“ **Abs 3:** „In besonders berücksichtigungswürdigen Fällen kann der in Abs. 1 genannte Zeitraum auf insgesamt höchstens zehn Jahre durch das Gericht verlängert werden.“
* **§ 767 Abs 1 ABGB:** „Der Pflichtteilsanspruch ist auf Verlangen eines Pflichtteilsschuldners auch gerichtlich zu stunden, soweit diesen die Erfüllung unter Berücksichtigung aller Umstände unbillig hart träfe. Dies kann insbesondere der Fall sein, wenn er mangels ausreichenden anderen Vermögens die Wohnung, die ihm zur Befriedigung seines dringenden Wohnbedürfnisses dient, oder ein Unternehmen, das seine wirtschaftliche Lebensgrundlage darstellt, veräußern müsste. Ebenso ist der Geldpflichtteilsanspruch auf Verlangen eines Pflichtteilsschuldners zu stunden, wenn dessen sofortige Entrichtung den Fortbestand eines Unternehmens erheblich gefährdet. Die Interessen des Pflichtteilsberechtigten sind angemessen zu berücksichtigen.“ **Abs 2:** „Das Gericht kann den Pflichtteilsanspruch auf höchstens fünf Jahre nach dem Tod des Verstorbenen stunden oder die Zahlung in Teilbeträgen innerhalb dieses Zeitraums bewilligen.“ **Abs 3:** „In besonders berücksichtigungswürdigen Fällen kann der in Abs. 2 genannte Zeitraum auf insgesamt höchstens zehn Jahre durch das Gericht verlängert werden.“
* **§ 768 ABGB:** „Das Gericht kann auf Antrag die Sicherstellung des Pflichtteilsanspruchs anordnen und bei einer erheblichen Änderung der Umstände eine Stundungsregelung ändern oder aufheben. Der Pflichtteilsschuldner und der Pflichtteilsberechtigte haben einander über eine wesentliche Änderung der Umstände unverzüglich zu informieren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 765 (7 Treffer, alle gelesen), § 766 (1 Treffer, gelesen), § 767 (13 Treffer, die ersten zehn gelesen, drei nicht abgefragt), § 768 (24 Treffer, die ersten zehn gelesen, 14 nicht abgefragt). Nicht abgefragt: VwGH und VfGH. Die Rechtssätze unter §§ 767 und 768 stammen aus der Zeit vor dem ErbRÄG 2015 und betreffen die damaligen Paragraphen gleicher Nummer (Pflichtteilsverzicht, Ausschließungs- und Enterbungsgründe, jetzt §§ 769 bis 773); sie sind hier nicht übertragen.
* **§ 765 Abs 2, OGH RS0132817** (`ECLI:AT:OGH0002:2019:RS0132817`, 2Ob49/19y, 19. 9. 2019): »§ 765 Abs 2 ABGB ist dahin auszulegen, dass damit nur die Geldzahlungspflicht des Erben auf ein Jahr nach dem Tod des Erblassers aufgeschoben werden soll, nicht aber die Einleitung eines Pflichtteilsprozesses.« Das Modell führt beide Lesarten (`Lesart`, `hindertFrist765`), siehe Spannungen.
* **§ 765 Abs 2, OGH RS0133859** (`ECLI:AT:OGH0002:2021:RS0133859`, 2Ob117/21a, 25. 11. 2021, zuletzt 2Ob214/22t): »Die kurze Verjährungsfrist des § 1487a ABGB beginnt für Pflichtteilsansprüche frühestens ein Jahr nach dem Tod des Erblassers zu laufen.« Das Modell führt es als Datum (`fruehesterVerjaehrungsbeginn`). **RS0134222** (`ECLI:AT:OGH0002:2022:RS0134222`, 2Ob223/22s, 13. 12. 2022): »Die Verjährungsbestimmungen der § 685 Satz 2 ABGB und § 765 Abs 2 ABGB stimmen inhaltlich überein. Die kurzen Verjährungsfristen des § 1487a ABGB beginnen im Anwendungsbereich dieser Normen frühestens ein Jahr nach dem Tod des Erblassers zu laufen.« Das Modell führt nur § 765.
* **§ 765 Abs 2, OGH RS0134241** (`ECLI:AT:OGH0002:2023:RS0134241`, 2Ob214/22t, 17. 1. 2023): »§ 765 Abs 2 ABGB weist damit eine planwidrige Lücke auf, die durch analoge Anwendung dieser Bestimmung auf den Anspruch nach § 789 ABGB zu schließen ist.« Nicht modelliert (Anspruch gegen den Geschenknehmer, siehe `ABGB.Schenkungsanrechnung`).
* **§§ 762 bis 766, OGH RS0120694** (`ECLI:AT:OGH0002:2006:RS0120694`, 3Ob315/05b, 29. 3. 2006, zuletzt 7Ob180/14t): Teileinklagung und Nachforderung des Pflichtteils innerhalb der Verjährungsfrist seien zulässig. Nicht modelliert (Klagsführung und Verjährung).
* **§ 765, OGH RS0049170, RS0015370** (je gelesen): Interessenwiderstreit bei der Vertretung eines Minderjährigen und Berücksichtigung des Ehegattenerbteils bei der Pflichtteilsberechnung nach altem Recht. Nicht modelliert.
* **§ 766:** keine Rechtssätze zum Stundungsrecht selbst. **§ 767:** die gelesenen Rechtssätze RS0012833, RS0106573, RS0012323, RS0014979, RS0012832, RS0012263, RS0049170, RS0012836, RS0012470, RS0012831 betreffen Pflichtteilsverzicht und Entziehung nach altem Recht, nicht die Stundung. **§ 768:** die gelesenen Rechtssätze RS0106221, RS0015375, RS0012849, RS0012839, RS0037146, RS0115480, RS0012850, RS0108736, RS0008004, RS0037145 betreffen die Enterbungsgründe des alten § 768 (jetzt § 770 ff). Nicht übertragen.

## Spannungen

### § 765 Abs 2: Wirkt die Jahresfrist auch gegen die Einleitung des Prozesses?
**Art:** Einschränkung

**Wortlaut:** § 765 Abs 2 „Den Geldpflichtteil kann der Pflichtteilsberechtigte erst ein Jahr nach dem Tod des Verstorbenen fordern“ (`NOR40172978`)

**Rechtsprechung:** OGH RS0132817 (2Ob49/19y, 19. 9. 2019): § 765 Abs 2 sei dahin auszulegen, dass damit ‚nur die Geldzahlungspflicht des Erben auf ein Jahr nach dem Tod des Erblassers aufgeschoben werden soll, nicht aber die Einleitung eines Pflichtteilsprozesses‘.

**Modell:** Der Wortlaut „fordern“ nennt weder Zahlungsverlangen noch Klage; `Lesart.wortlaut` lässt die Klage vor Ablauf des Jahres daher offen, das Zahlungsverlangen schließt die Frist aus. `Lesart.rechtsprechung` lässt die Klage zu, das Zahlungsverlangen bleibt ausgeschlossen. Die Lesarten gehen genau bei der Klage vor Ablauf des Jahres auseinander (`lesarten_weichen_ab`).

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 765 Abs 2 sagt „erst ein Jahr nach dem Tod“; ob der Jahrestag selbst schon zählt, sagt der Wortlaut nicht. Das Modell lässt den Jahrestag offen, vorher hindert die Frist, nachher nicht (`hindertFrist765_grenze`).
* § 766 Abs 2 sagt „erst mit Ende dieses Zeitraums“; ob der letzte Tag des Zeitraums schon zählt, sagt der Wortlaut nicht. Das Modell lässt ihn offen (`hindertStundung766_grenze`).
* § 766 Abs 1 und § 767 Abs 2 sagen „auf höchstens fünf Jahre nach seinem Tod“; der Wortlaut sagt nicht, ob der fünfte Jahrestag selbst noch dazugehört. Das Modell rechnet den Tag mit (`innerhalbFuenfJahren_grenze`); eine Fristüberschreitung um einen Tag ist unzulässig.
* § 767 Abs 1 Satz 2 sagt „kann insbesondere der Fall sein“; die beiden Regelbeispiele sind keine Tatbestände mit zwingender Rechtsfolge. Das Modell nimmt „unbillig hart“ als Eingabe, die Regelbeispiele fließen dort ein.
* § 768 sagt „auf Antrag“; ob der Antrag nur die Sicherstellung oder auch die Änderung der Stundungsregelung betrifft, sagt der Wortlaut nicht. Das Modell verlangt den Antrag für beides (`aenderung768_antrag`), ohne Antrag bleibt die Frage offen.

## Befunde

* **§ 765 Abs 2: Vor dem ersten Jahrestag des Todes hindert die Frist das Zahlungsverlangen, am Jahrestag bleibt es offen, danach hindert sie nicht (`hindertFrist765_grenze`); die Verjährung beginnt frühestens am Jahrestag (`fruehesterVerjaehrungsbeginn_grenze`).**
* **§ 766 Abs 1 und § 767 Abs 2: Eine Anordnung oder Bewilligung ist nur zulässig, wenn alle Zahlungstermine höchstens fünf Jahre nach dem Tod liegen, einen Tag später nicht (`innerhalbFuenfJahren_grenze`); die Verlängerung auf zehn Jahre ebenso (`verlaengerung_grenze`).**
* **§ 766 Abs 2: Vor Ende des Stundungszeitraums hindert die Anordnung die Forderung, es sei denn, die Härte ist gegeben; die Härte beseitigt das Hindernis (`hindertStundung766_haerte`).**
* **§ 767 Abs 1: Die gerichtliche Stundung setzt das Verlangen voraus; ohne Verlangen keine Aussage; Satz 3 gilt nur für den Geldpflichtteil; fehlen beide Voraussetzungen feststehend, besteht der Anspruch nicht (`stundung767_tabelle`).**
* **§ 768: Sicherstellung und Änderung nur auf Antrag, ohne Antrag keine Aussage (`sicherstellung768_antrag`, `aenderung768_antrag`).**
* **Nicht-Leerheit:** `beispiele_765`, `beispiele_766`, `beispiele_767`, `beispiele_768` erreichen jeden Ausgang.

**Annahmen:** (1) Die Zeiträume werden mit `Grundlagen.Datum.plusJahre` gerechnet (gleicher Kalendertag, 29. Februar wird 28. Februar), ohne Verschiebung bei Wochenende und Feiertag. (2) Ob ein Fall „unbillig hart“, „besonders berücksichtigungswürdig“, „erheblich“ oder „wesentlich“ ist, sind Wertungen und Eingaben. (3) Das Modell sagt nur, ob die jeweilige Norm eine Forderung hindert oder eine Maßnahme zulässt; andere Hindernisse und Rechte (etwa Verjährung) prüft es nicht. (4) Die Gerichtszuständigkeit (Außerstreitverfahren oder Prozess) ist nicht modelliert.

## Nicht modelliert

* § 765 Abs 1: der Erwerb „für sich und seine Nachfolger“ (Vererblichkeit); modelliert ist nur der Zeitpunkt (`anfall765`).
* § 765 Abs 2: Wirkung auf Zinsen und Verjährung im Einzelnen; die Verjährungsfrist selbst (§ 1487a) steht nicht in diesem Modul.
* § 766 Abs 1 Satz 2: Erstreckung der Deckung durch eine Zuwendung; die zeitliche Grenze ist dieselbe wie bei der Stundung (`innerhalbFuenfJahren`), die Bewertung der gestreckten Deckung nicht.
* § 766 Abs 2 Satz 2 und § 767 Abs 1 Satz 4: die angemessene Berücksichtigung der Interessen und der Vermögenslage des Schuldners beziehungsweise des Berechtigten; sie fließt in die Wertungen „unbillig hart“ und Ermessen ein.
* § 766 Abs 1: ob eine Anordnung über fünf Jahre bis zur Fünfjahresgrenze wirksam bleibt (Teilwirksamkeit); das Modell sagt nur, dass sie als Ganzes nach Abs 1 nicht zulässig ist.
* § 767 Abs 1: der Umfang „soweit“ (teilweise Stundung), die Regelbeispiele Satz 2 im Einzelnen, die Verfahrensart.
* § 768 Satz 1: die Voraussetzungen der Sicherstellung (der Wortlaut nennt keine) und Art und Höhe der Sicherheit; Satz 2: die Informationspflicht (Inhalt, „unverzüglich“, Folgen der Verletzung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 765 bis 768 ABGB (Fälligkeit, Stundung, Sicherstellung des Pflichtteils), OGH RS0132817, RS0133859 | `hindertFrist765_grenze`, `lesarten_weichen_ab`, `innerhalbFuenfJahren_grenze`, `verlaengerung_grenze`, `hindertStundung766_grenze`, `stundung767_tabelle`

namespace AustrianLawLean.ABGB.PflichtteilFaelligkeitStundung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 765: Anfall und Fälligkeit -/

/-- § 765 Abs 1: Der Pflichtteilsberechtigte erwirbt den Anspruch mit dem Tod des Verstorbenen. Ist der Todestag erreicht, ist der Anspruch erworben (`some true`); vorher trifft § 765 keine Aussage (`none`). -/
def anfall765 (tod heute : Datum) : Option Bool :=
  if Datum.le tod heute then some true else none

/-- Lesarten von § 765 Abs 2: Wortlaut oder Rechtsprechung (RS0132817). -/
inductive Lesart where
  /-- Der Wortlaut „fordern“. -/
  | wortlaut
  /-- Die Rechtsprechung RS0132817. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Art der Geltendmachung. -/
inductive Handlung where
  /-- Verlangen der Zahlung. -/
  | zahlungVerlangen
  /-- Einleitung eines Pflichtteilsprozesses. -/
  | klageEinleiten
  deriving DecidableEq, Repr

/-- § 765 Abs 2: Hindert die Jahresfrist die Geltendmachung des Geldpflichtteils? Das Zahlungsverlangen vor dem Jahrestag: ja; am Jahrestag: offen; danach: nein. Die Klage: nach der Rechtsprechung nie; nach dem Wortlaut vor dem Jahrestag und am Jahrestag offen, danach nein. -/
def hindertFrist765 (l : Lesart) (h : Handlung) (tod heute : Datum) : Wertung :=
  match l, h with
  | .rechtsprechung, .klageEinleiten => nein
  | _, _ =>
    if Datum.lt heute (Datum.plusJahre tod 1) then
      (match h with
       | .zahlungVerlangen => ja
       | .klageEinleiten => offen)
    else if heute = Datum.plusJahre tod 1 then offen
    else nein

/-- Frühester Beginn der Verjährung nach § 1487a ABGB für Pflichtteilsansprüche (RS0133859): ein Jahr nach dem Tod. -/
def fruehesterVerjaehrungsbeginn (tod : Datum) : Datum := Datum.plusJahre tod 1

/-- **Befund (§ 765 Abs 2, Grenze beidseitig):** Einen Tag vor dem Jahrestag hindert die Frist das Zahlungsverlangen, am Jahrestag bleibt es offen, einen Tag danach hindert sie nicht (Tod am 15. 3. 2025). -/
theorem hindertFrist765_grenze :
    hindertFrist765 .wortlaut .zahlungVerlangen ⟨2025, 3, 15⟩ ⟨2026, 3, 14⟩ = ja ∧
    hindertFrist765 .wortlaut .zahlungVerlangen ⟨2025, 3, 15⟩ ⟨2026, 3, 15⟩ = offen ∧
    hindertFrist765 .wortlaut .zahlungVerlangen ⟨2025, 3, 15⟩ ⟨2026, 3, 16⟩ = nein := by
  decide +kernel

/-- **Befund (RS0132817, Spannung):** Die Lesarten gehen genau bei der Klage vor dem Jahrestag und am Jahrestag auseinander; beim Zahlungsverlangen stimmen sie überein. -/
theorem lesarten_weichen_ab :
    hindertFrist765 .wortlaut .klageEinleiten ⟨2025, 3, 15⟩ ⟨2026, 3, 14⟩ = offen ∧
    hindertFrist765 .rechtsprechung .klageEinleiten ⟨2025, 3, 15⟩ ⟨2026, 3, 14⟩ = nein ∧
    hindertFrist765 .wortlaut .klageEinleiten ⟨2025, 3, 15⟩ ⟨2026, 3, 16⟩ =
      hindertFrist765 .rechtsprechung .klageEinleiten ⟨2025, 3, 15⟩ ⟨2026, 3, 16⟩ ∧
    hindertFrist765 .wortlaut .zahlungVerlangen ⟨2025, 3, 15⟩ ⟨2026, 3, 14⟩ =
      hindertFrist765 .rechtsprechung .zahlungVerlangen ⟨2025, 3, 15⟩ ⟨2026, 3, 14⟩ := by
  decide +kernel

/-- **Befund (RS0133859):** Die kurze Verjährung beginnt frühestens ein Jahr nach dem Tod; beim Tod am 29. 2. 2024 am 28. 2. 2025 (Klemmregel). -/
theorem fruehesterVerjaehrungsbeginn_grenze :
    fruehesterVerjaehrungsbeginn ⟨2025, 3, 15⟩ = ⟨2026, 3, 15⟩ ∧
    fruehesterVerjaehrungsbeginn ⟨2024, 2, 29⟩ = ⟨2025, 2, 28⟩ := by
  decide +kernel

/-- **Befund (§ 765 Abs 1, Grenze beidseitig):** Am Vortag des Todes keine Aussage, am Todestag und danach erworben. -/
theorem anfall765_grenze :
    anfall765 ⟨2025, 3, 15⟩ ⟨2025, 3, 14⟩ = none ∧ anfall765 ⟨2025, 3, 15⟩ ⟨2025, 3, 15⟩ = some true ∧
    anfall765 ⟨2025, 3, 15⟩ ⟨2025, 3, 16⟩ = some true := by
  decide +kernel

/-- **Beispiele (§ 765, jeder Ausgang):** Tod am 15. 3. 2025. -/
theorem beispiele_765 :
    anfall765 ⟨2025, 3, 15⟩ ⟨2025, 1, 1⟩ = none ∧ anfall765 ⟨2025, 3, 15⟩ ⟨2025, 3, 15⟩ = some true ∧
    hindertFrist765 .rechtsprechung .zahlungVerlangen ⟨2025, 3, 15⟩ ⟨2025, 12, 1⟩ = ja ∧
    hindertFrist765 .rechtsprechung .zahlungVerlangen ⟨2025, 3, 15⟩ ⟨2026, 3, 15⟩ = offen ∧
    hindertFrist765 .rechtsprechung .zahlungVerlangen ⟨2025, 3, 15⟩ ⟨2027, 1, 1⟩ = nein := by
  decide +kernel

/-! ## §§ 766, 767: Stundung -/

/-- §§ 766 Abs 1, 767 Abs 2: Liegen alle Zahlungstermine (bei bloßer Stundung der eine Endtermin) höchstens fünf Jahre nach dem Tod? Ohne Termin trifft die Norm keine Aussage (`none`); überschreitet ein Termin die Frist, ist die Anordnung beziehungsweise Bewilligung nach diesen Absätzen unzulässig (`some false`). -/
def innerhalbFuenfJahren (tod : Datum) (termine : List Datum) : Option Bool :=
  if termine.isEmpty then none
  else some (termine.all fun t => Datum.le t (Datum.plusJahre tod 5))

/-- §§ 766 Abs 3, 767 Abs 3: Verlängerung auf insgesamt höchstens zehn Jahre nach dem Tod durch das Gericht in besonders berücksichtigungswürdigen Fällen. Überschreitet ein Termin zehn Jahre: nein; sonst die Wertung „besonders berücksichtigungswürdig“; ohne Termin offen. -/
def verlaengerung (tod : Datum) (termine : List Datum) (besonders : Wertung) : Wertung :=
  if termine.isEmpty then offen
  else if termine.all (fun t => Datum.le t (Datum.plusJahre tod 10)) then besonders
  else nein

/-- § 766 Abs 2 Satz 1: Hindert die Anordnung nach Abs 1 die Forderung des restlichen Geldpflichtteils? Vor dem Ende des Zeitraums: ja, es sei denn, die Erfüllung träfe den Berechtigten unbillig hart (`unbilligHart`), dann nein; am Ende offen; danach nein. -/
def hindertStundung766 (ende heute : Datum) (unbilligHart : Wertung) : Wertung :=
  if Datum.lt heute ende then nicht unbilligHart
  else if heute = ende then offen
  else nein

/-- **Befund (§§ 766 Abs 1, 767 Abs 2, Grenze beidseitig):** Ein Termin genau fünf Jahre nach dem Tod ist zulässig, einen Tag später nicht; ein einziger zu später Teilbetrag macht die Anordnung unzulässig; ohne Termin keine Aussage. -/
theorem innerhalbFuenfJahren_grenze :
    innerhalbFuenfJahren ⟨2025, 3, 15⟩ [⟨2030, 3, 15⟩] = some true ∧
    innerhalbFuenfJahren ⟨2025, 3, 15⟩ [⟨2030, 3, 16⟩] = some false ∧
    innerhalbFuenfJahren ⟨2025, 3, 15⟩ [⟨2026, 1, 1⟩, ⟨2030, 3, 15⟩] = some true ∧
    innerhalbFuenfJahren ⟨2025, 3, 15⟩ [⟨2026, 1, 1⟩, ⟨2030, 3, 16⟩] = some false ∧
    innerhalbFuenfJahren ⟨2025, 3, 15⟩ [] = none := by
  decide +kernel

/-- **Befund (§§ 766 Abs 3, 767 Abs 3, Grenze beidseitig):** Zehn Jahre nach dem Tod gilt die Wertung, einen Tag später nein. -/
theorem verlaengerung_grenze :
    verlaengerung ⟨2025, 3, 15⟩ [⟨2035, 3, 15⟩] ja = ja ∧
    verlaengerung ⟨2025, 3, 15⟩ [⟨2035, 3, 15⟩] nein = nein ∧
    verlaengerung ⟨2025, 3, 15⟩ [⟨2035, 3, 15⟩] offen = offen ∧
    verlaengerung ⟨2025, 3, 15⟩ [⟨2035, 3, 16⟩] ja = nein ∧
    verlaengerung ⟨2025, 3, 15⟩ [] ja = offen := by
  decide +kernel

/-- **Befund (§ 766 Abs 2):** Vor dem Ende hindert die Anordnung, die Härte beseitigt das Hindernis, ohne Wertung der Härte bleibt es offen; am Ende offen; danach nicht. -/
theorem hindertStundung766_haerte :
    hindertStundung766 ⟨2030, 3, 15⟩ ⟨2028, 1, 1⟩ nein = ja ∧
    hindertStundung766 ⟨2030, 3, 15⟩ ⟨2028, 1, 1⟩ ja = nein ∧
    hindertStundung766 ⟨2030, 3, 15⟩ ⟨2028, 1, 1⟩ offen = offen := by
  decide +kernel

/-- **Befund (§ 766 Abs 2, Grenze beidseitig):** Einen Tag vor dem Ende hindert die Anordnung, am Ende bleibt es offen, einen Tag danach hindert sie nicht (ohne Härte). -/
theorem hindertStundung766_grenze :
    hindertStundung766 ⟨2030, 3, 15⟩ ⟨2030, 3, 14⟩ nein = ja ∧
    hindertStundung766 ⟨2030, 3, 15⟩ ⟨2030, 3, 15⟩ nein = offen ∧
    hindertStundung766 ⟨2030, 3, 15⟩ ⟨2030, 3, 16⟩ nein = nein := by
  decide +kernel

/-- § 767 Abs 1: Hat der Pflichtteilsschuldner auf gerichtliche Stundung des Pflichtteilsanspruchs Anspruch? Nur auf Verlangen; Satz 1: soweit die Erfüllung unbillig hart träfe (`unbilligHart`); Satz 3: der Geldpflichtteilsanspruch, wenn die sofortige Entrichtung den Fortbestand eines Unternehmens erheblich gefährdet (`unternehmenGefaehrdet`). Ergibt eine der beiden Voraussetzungen ja, ist zu stunden; stehen beide fest nicht (`nein`), besteht der Anspruch nach § 767 nicht („soweit“, „wenn“); Satz 3 gilt nur beim Geldpflichtteil. Ohne Verlangen sagt die Norm nichts (`offen`). -/
def stundung767 (verlangt istGeldpflichtteil : Bool) (unbilligHart unternehmenGefaehrdet : Wertung) : Wertung :=
  if verlangt then
    oder unbilligHart (if istGeldpflichtteil then unternehmenGefaehrdet else nein)
  else offen

/-- **Befund (§ 767 Abs 1):** Ohne Verlangen keine Aussage; Satz 1 und Satz 3 begründen je für sich den Anspruch; Satz 3 nur beim Geldpflichtteil; fehlen beide Voraussetzungen feststehend, nein. -/
theorem stundung767_tabelle :
    stundung767 false true ja ja = offen ∧
    stundung767 true true ja nein = ja ∧
    stundung767 true true nein ja = ja ∧
    stundung767 true false nein ja = nein ∧
    stundung767 true false ja nein = ja ∧
    stundung767 true true nein nein = nein ∧
    stundung767 true true offen offen = offen := by
  decide

/-- **Beispiele (§ 766, jeder Ausgang):** Tod am 15. 3. 2025, Stundung bis 15. 3. 2030, Verlängerung auf 15. 3. 2035. -/
theorem beispiele_766 :
    innerhalbFuenfJahren ⟨2025, 3, 15⟩ [⟨2030, 3, 15⟩] = some true ∧ innerhalbFuenfJahren ⟨2025, 3, 15⟩ [⟨2031, 3, 15⟩] = some false ∧
    innerhalbFuenfJahren ⟨2025, 3, 15⟩ [] = none ∧ verlaengerung ⟨2025, 3, 15⟩ [⟨2035, 3, 15⟩] ja = ja ∧
    verlaengerung ⟨2025, 3, 15⟩ [⟨2036, 3, 15⟩] ja = nein ∧ verlaengerung ⟨2025, 3, 15⟩ [] ja = offen ∧
    hindertStundung766 ⟨2030, 3, 15⟩ ⟨2028, 1, 1⟩ nein = ja ∧ hindertStundung766 ⟨2030, 3, 15⟩ ⟨2028, 1, 1⟩ ja = nein ∧
    hindertStundung766 ⟨2030, 3, 15⟩ ⟨2030, 3, 15⟩ nein = offen := by
  decide +kernel

/-- **Beispiele (§ 767, jeder Ausgang):** Verlangen mit Härte: Anspruch; ohne Verlangen: keine Aussage; Unternehmensgefährdung beim Geldpflichtteil: Anspruch; Verlängerung am Zehnjahresende. -/
theorem beispiele_767 :
    stundung767 true true ja nein = ja ∧ stundung767 false true ja ja = offen ∧
    stundung767 true true nein ja = ja ∧ stundung767 true false nein nein = nein ∧
    innerhalbFuenfJahren ⟨2025, 3, 15⟩ [⟨2028, 3, 15⟩, ⟨2030, 3, 15⟩] = some true ∧
    verlaengerung ⟨2025, 3, 15⟩ [⟨2035, 3, 15⟩] ja = ja := by
  decide +kernel

/-! ## § 768: Sicherstellung und Anpassung -/

/-- § 768 Satz 1: Das Gericht kann auf Antrag die Sicherstellung des Pflichtteilsanspruchs anordnen (`some true`); ohne Antrag trifft die Norm keine Aussage (`none`). -/
def sicherstellung768 (antrag : Bool) : Option Bool :=
  if antrag then some true else none

/-- § 768 Satz 1: Das Gericht kann auf Antrag bei einer erheblichen Änderung der Umstände eine Stundungsregelung ändern oder aufheben: die Wertung „erhebliche Änderung“ entscheidet; ohne Antrag offen. -/
def aenderung768 (antrag : Bool) (erheblicheAenderung : Wertung) : Wertung :=
  if antrag then erheblicheAenderung else offen

/-- **Befund (§ 768 Satz 1):** Die Sicherstellung ist auf Antrag möglich, ohne Antrag keine Aussage. -/
theorem sicherstellung768_antrag : sicherstellung768 true = some true ∧ sicherstellung768 false = none := by
  decide

/-- **Befund (§ 768 Satz 1):** Die Änderung folgt auf Antrag der Wertung der Änderung der Umstände, ohne Antrag bleibt sie offen, auch bei erheblicher Änderung. -/
theorem aenderung768_antrag :
    aenderung768 true ja = ja ∧ aenderung768 true nein = nein ∧ aenderung768 true offen = offen ∧
    aenderung768 false ja = offen ∧ aenderung768 false nein = offen := by
  decide

/-- **Beispiele (§ 768, jeder Ausgang):** Sicherstellung mit und ohne Antrag; Änderung mit Antrag und erheblicher Änderung, ohne erhebliche Änderung, ohne Antrag. -/
theorem beispiele_768 :
    sicherstellung768 true = some true ∧ sicherstellung768 false = none ∧
    aenderung768 true ja = ja ∧ aenderung768 true nein = nein ∧ aenderung768 false ja = offen := by
  decide

end AustrianLawLean.ABGB.PflichtteilFaelligkeitStundung
