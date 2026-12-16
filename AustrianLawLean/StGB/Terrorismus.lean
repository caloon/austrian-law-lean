import AustrianLawLean.StGB.Ehre

/-!
# Terrorismus: terroristische Vereinigung, Straftaten, Finanzierung, Ausbildung, Anleitung, Reisen und Aufforderung (§§ 278b bis 278g, 282a StGB)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (abgerufen am 15. 12. 2026), CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 278b (`NOR40208391`), § 278c (`NOR40252088`), § 278d (`NOR40208393`), § 278e (`NOR40123665`), § 278f (`NOR40132534`), § 278g (`NOR40208394`), § 282a (`NOR40132535`).
Die kriminelle Vereinigung (§ 278 Abs 3 und 4) steht in `StGB.KriminelleVereinigung`; ihre Beteiligung als Mitglied wird hier als Wertung geführt. Strafrahmen und Ergebnistyp sind bewusst schmal und lokal gehalten (der Strafrahmen kommt aus `StGB.Ehre`); die allgemeinen Bausteine anderer Pakete werden nur im Text genannt.

Zitate:
* **§ 278b StGB:** „Wer eine terroristische Vereinigung (Abs. 3) anführt, ist mit Freiheitsstrafe von fünf bis zu fünfzehn Jahren zu bestrafen.“ […] „Wer sich als Mitglied (§ 278 Abs. 3) an einer terroristischen Vereinigung beteiligt, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“ […] „Eine terroristische Vereinigung ist ein auf längere Zeit angelegter Zusammenschluss von mehr als zwei Personen, der darauf ausgerichtet ist, dass von einem oder mehreren Mitgliedern dieser Vereinigung eine oder mehrere terroristische Straftaten (§ 278c) ausgeführt werden oder Terrorismusfinanzierung (§ 278d) betrieben wird.“
* **§ 278c StGB:** „Terroristische Straftaten sind“ […] „Mord (§ 75),“ […] „Körperverletzungen nach den §§ 83 bis 87,“ […] „erpresserische Entführung (§ 102),“ […] „schwere Nötigung (§ 106),“ […] „schwere Sachbeschädigung (§ 126), Datenbeschädigung (§ 126a) und Störung der Funktionsfähigkeit eines Computersystems (§ 126b), wenn dadurch eine Gefahr für das Leben eines anderen oder für fremdes Eigentum in großem Ausmaß entstehen kann oder viele Computersysteme (§§ 126a Abs. 3, 126b Abs. 3) oder wesentliche Bestandteile der kritischen Infrastruktur (§§ 126a Abs. 4 Z 2, 126b Abs. 4 Z 2) beeinträchtigt werden,“ […] „vorsätzliche Gemeingefährdungsdelikte (§§ 169, 171, 173, 175, 176, 177a, 177b, 178) oder vorsätzliche Beeinträchtigung der Umwelt (§ 180),“ […] „Luftpiraterie (§ 185),“ […] „vorsätzliche Gefährdung der Sicherheit der Luftfahrt (§ 186),“ […] „Aufforderung zu terroristischen Straftaten und Gutheißung terroristischer Straftaten (§ 282a) oder“ […] „eine nach § 50 des Waffengesetzes 1996, § 43 des Sprengmittelgesetzes 2010 oder § 7 des Kriegsmaterialgesetzes vorsätzliche strafbare Handlung, wenn die Tat geeignet ist, eine schwere oder längere Zeit anhaltende Störung des öffentlichen Lebens oder eine schwere Schädigung des Wirtschaftslebens herbeizuführen, und mit dem Vorsatz begangen wird, die Bevölkerung auf schwerwiegende Weise einzuschüchtern, öffentliche Stellen oder eine internationale Organisation zu einer Handlung, Duldung oder Unterlassung zu nötigen oder die politischen, verfassungsrechtlichen, wirtschaftlichen oder sozialen Grundstrukturen eines Staates oder einer internationalen Organisation ernsthaft zu erschüttern oder zu zerstören.“ […] „Wer eine terroristische Straftat im Sinne des Abs. 1 begeht, ist nach dem auf die dort genannte Tat anwendbaren Gesetz zu bestrafen, wobei das Höchstmaß der jeweils angedrohten Strafe um die Hälfte, höchstens jedoch auf zwanzig Jahre, hinaufgesetzt wird.“ […] „Wer mit einer der in Abs. 1 Z 1 bis 10 bezeichneten Straftaten droht, ist, wenn er diese Drohung mit der in Abs. 1 genannten terroristischen Eignung und dem dort bezeichneten Vorsatz begeht, mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen.“ […] „Eine Tat nach Abs. 1 oder Abs. 2a gilt nicht als terroristische Straftat, wenn sie auf die Herstellung oder Wiederherstellung demokratischer und rechtsstaatlicher Verhältnisse oder die Ausübung oder Wahrung von Menschenrechten ausgerichtet ist.“
* **§ 278d StGB:** „Wer Vermögenswerte mit dem Vorsatz bereitstellt oder sammelt, dass sie, wenn auch nur zum Teil, zur Ausführung“ […] „einer Luftpiraterie (§ 185) oder einer vorsätzlichen Gefährdung der Sicherheit der Luftfahrt (§ 186),“ […] „einer erpresserischen Entführung (§ 102) oder einer Drohung damit,“ […] „eines Angriffs auf Leib, Leben oder Freiheit einer völkerrechtlich geschützten Person oder eines gewaltsamen Angriffs auf eine Wohnung, einen Dienstraum oder ein Beförderungsmittel einer solchen Person, der geeignet ist, Leib, Leben oder Freiheit dieser Person zu gefährden, oder einer Drohung damit,“ […] „einer vorsätzlichen Gefährdung durch Kernenergie oder ionisierende Strahlen (§ 171), einer Drohung damit, eines unerlaubten Umgangs mit Kernmaterial oder radioaktiven Stoffen (§ 177b), einer sonstigen strafbaren Handlung zur Erlangung von Kernmaterial oder radioaktiven Stoffen oder einer Drohung mit der Begehung eines Diebstahls oder Raubes von Kernmaterial oder radioaktiven Stoffen, um einen anderen zu einer Handlung, Duldung oder Unterlassung zu nötigen,“ […] „eines erheblichen Angriffs auf Leib oder Leben eines anderen auf einem Flughafen, der der internationalen Zivilluftfahrt dient, einer Zerstörung oder erheblichen Beschädigung eines solchen Flughafens oder eines darauf befindlichen Luftfahrzeugs oder einer Unterbrechung der Dienste des Flughafens, sofern die Tat unter Verwendung einer Waffe oder sonstigen Vorrichtung begangen wird und geeignet ist, die Sicherheit auf dem Flughafen zu gefährden,“ […] „einer strafbaren Handlung, die auf eine in den §§ 185 oder 186 geschilderte Weise gegen ein Schiff oder eine feste Plattform, gegen eine Person, die sich an Bord eines Schiffes oder auf einer festen Plattform befindet, gegen die Ladung eines Schiffes oder eine Schifffahrtseinrichtung begangen wird,“ […] „der Beförderung eines Sprengsatzes oder einer anderen tödlichen Vorrichtung an einen öffentlichen Ort, zu einer staatlichen oder öffentlichen Einrichtung, einem öffentlichen Verkehrssystem oder einer Versorgungseinrichtung oder des Einsatzes solcher Mittel mit dem Ziel, den Tod oder eine schwere Körperverletzung eines anderen oder eine weitgehende Zerstörung des Ortes, der Einrichtung oder des Systems zu verursachen, sofern die Zerstörung geeignet ist, einen erheblichen wirtschaftlichen Schaden herbeizuführen,“ […] „einer strafbaren Handlung, die den Tod oder eine schwere Körperverletzung einer Zivilperson oder einer anderen Person, die in einem bewaffneten Konflikt nicht aktiv an den Feindseligkeiten teilnimmt, herbeiführen soll, wenn diese Handlung auf Grund ihres Wesens oder der Umstände darauf abzielt, eine Bevölkerungsgruppe einzuschüchtern oder eine Regierung oder eine internationale Organisation zu einem Tun oder Unterlassen zu nötigen,“ […] „einer sonstigen strafbaren Handlung nach § 278c Abs. 1, einer strafbaren Handlung nach den §§ 278e, 278f oder 278g oder der Anwerbung eines anderen zur Begehung einer terroristischen Straftat nach § 278c Abs. 1 Z 1 bis 9 oder 10, verwendet werden, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“ […] „Ebenso ist zu bestrafen, wer Vermögenswerte für“ […] „eine andere Person, von der er weiß, dass sie Handlungen nach Abs. 1 begeht, oder“ […] „ein Mitglied einer terroristischen Vereinigung, von der er weiß, dass sie darauf ausgerichtet ist, Handlungen nach Abs. 1 zu begehen, bereitstellt oder sammelt.“ […] „Der Täter ist nach Abs. 1 oder Abs. 1a nicht zu bestrafen, wenn die Tat nach einer anderen Bestimmung mit strengerer Strafe bedroht ist.“
* **§ 278e StGB:** „Wer eine andere Person in der Herstellung oder im Gebrauch von Sprengstoff, Schuss- oder sonstigen Waffen oder schädlichen oder gefährlichen Stoffen oder in einer anderen ebenso schädlichen oder gefährlichen spezifisch zur Begehung einer terroristischen Straftat nach § 278c Abs. 1 Z 1 bis 9 oder 10 geeigneten Methode oder einem solchen Verfahren zum Zweck der Begehung einer solchen terroristischen Straftat unterweist, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen, wenn er weiß, dass die vermittelten Fähigkeiten für diesen Zweck eingesetzt werden sollen.“ […] „Wer sich in der Herstellung oder im Gebrauch von Sprengstoff, Schuss- oder sonstigen Waffen oder schädlichen oder gefährlichen Stoffen oder in einer anderen ebenso schädlichen oder gefährlichen spezifisch zur Begehung einer terroristischen Straftat nach § 278c Abs. 1 Z 1 bis 9 oder 10 geeigneten Methode oder einem solchen Verfahren unterweisen lässt, um eine solche terroristische Straftat unter Einsatz der erworbenen Fähigkeiten zu begehen, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. Die Strafe darf jedoch nach Art und Maß nicht strenger sein, als sie das Gesetz für die beabsichtigte Tat androht.“
* **§ 278f StGB:** „Wer ein Medienwerk, das nach seinem Inhalt dazu bestimmt ist, zur Begehung einer terroristischen Straftat (§ 278c Abs. 1 Z 1 bis 9 oder 10) mit den im § 278e genannten Mitteln anzuleiten, oder solche Informationen im Internet in einer Art anbietet oder einer anderen Person zugänglich macht, um zur Begehung einer terroristischen Straftat aufzureizen, ist mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“ […] „Ebenso ist zu bestrafen, wer sich ein Medienwerk im Sinne des Abs. 1 oder solche Informationen aus dem Internet verschafft, um eine terroristische Straftat (§ 278c Abs. 1 Z 1 bis 9 oder 10) zu begehen.“
* **§ 278g StGB:** „Wer in einen anderen Staat reist, um eine strafbare Handlung nach den §§ 278b, 278c, 278e oder 278f zu begehen, ist mit Freiheitsstrafe von sechs Monaten bis zu fünf Jahren zu bestrafen. Die Strafe darf jedoch nach Art und Maß nicht strenger sein, als sie das Gesetz für die beabsichtigte Tat androht.“
* **§ 282a StGB:** „Wer in einem Druckwerk, im Rundfunk oder in einem anderen Medium oder sonst öffentlich auf eine Weise, dass es vielen Menschen zugänglich wird, zur Begehung einer terroristischen Straftat (§ 278c Abs. 1 Z 1 bis 9 oder 10) auffordert, ist, wenn er nicht als an dieser Handlung Beteiligter (§ 12) mit strengerer Strafe bedroht ist, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“ […] „Ebenso ist zu bestrafen, wer auf die im Abs. 1 bezeichnete Weise eine terroristische Straftat (§ 278c Abs. 1 Z 1 bis 9 oder 10) in einer Art gutheißt, die geeignet ist, die Gefahr der Begehung einer oder mehrerer solcher Straftaten herbeizuführen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 278b (16 Treffer, mehr als zehn: nur die ersten zehn gelesen), § 278c (4), § 278d (3), § 278e (1), § 278f (0), § 278g (0), § 282a (1). Nicht abgefragt: VwGH und VfGH. Gelesen und nicht übernommen: RS0130193 (Doppelverwertungsverbot bei der Strafzumessung), RS0125243 (Nichtigkeitsgrund der Strafbefugnis, Verfahrensrecht), RS0124166 (tatbestandliche Handlungseinheit, Konkurrenzfrage), RS0129800 (Einzelfall der Beteiligung durch Zusage), RS0130391, RS0135441 und RS0131651 (Idealkonkurrenzen, nicht modelliert), RS0131306 (inländische Gerichtsbarkeit nach § 64, nicht Gegenstand).
* **§ 278b, OGH RS0153218** (`ECLI:AT:OGH0002:2026:RS0153218`, 2026-09-03): »In Bezug auf § 278b Abs 1 StGB entspricht bereits eine Weisungskompetenz in einem maßgebenden Teilbereich des Gesamtgefüges der Vereinigung oder eine maßgebliche Mitwirkung an deren Führung im Sinn einer selbst unterhalb der ersten Führungsebene ausgeübten Kompetenz, deren Aktivitäten verbindlich festzulegen bzw selbständig im Rahmen der Vereinigung zur Erreichung ihrer Zielsetzungen disponieren zu können, dem Begriff des "Anführens".« Im Modell die Wertung `anfuehren`.
* **§ 278b, OGH RS0132439** (`ECLI:AT:OGH0002:2019:RS0132439`, 2026-07-02): »Ob die Vereinigung die sonstige Förderungsaktivität erfolgreich nutzt, ist für die Subsumtion ohne Bedeutung (schlichtes Tätigkeitsdelikt; vgl 14 Os 160/09z).« Das Modell verlangt keinen Erfolg der Förderung.
* **§ 278b, OGH RS0153185** (`ECLI:AT:OGH0002:2026:RS0153185`, 2026-07-02): »Die strafbaren Handlungen der kriminellen Organisation (§ 278a StGB) und der terroristischen Vereinigung (§ 278b StGB) verlangen in der Variante der Beteiligung als deren Mitglied (§ 278a zweiter Fall und § 278b Abs 2 jeweils iVm § 278 Abs 3 StGB) als sogenannte Beihilfedelikte in objektiver Hinsicht ein Verhalten, das sich zwar nicht konkret fördernd auswirken, das aber doch - sei es in Form eines physischen oder eines psychischen Beitrags - zumindest potentiell fördernden Charakter haben muss.« Im Modell die Wertung `mitgliedschaft`.
* **§ 278b, OGH RS0130634** (`ECLI:AT:OGH0002:2016:RS0130634`, 2025-04-02): »Für die Beurteilung einer Organisation als terroristische Vereinigung nach § 278b StGB ist es ohne Bedeutung, ob sie in der sogenannten Terrorliste der Vereinten Nationen (UNO) genannt ist.« Das Modell kennt kein Merkmal der Listung.
* **§ 278c, OGH RS0131458** (`ECLI:AT:OGH0002:2017:RS0131458`, 2017-05-24): »Ob eine terroristische Vereinigung neben ihrer vereinigungsspezifischen Zweckausrichtung auch legale Ziele verfolgt, ist für die Strafbarkeit nach § 278b StGB ohne Bedeutung.« Im Modell kein Merkmal dafür.
* **§ 278c, OGH RS0131432** (`ECLI:AT:OGH0002:2017:RS0131432`, 2017-05-18): »Der Tatbestandsausschlussgrund des § 278c Abs 3 StGB ist nicht (analog) auf § 278b Abs 2 StGB anzuwenden.« Im Modell wirkt Abs 3 nur auf die Einstufung nach Abs 1 und die Drohung nach Abs 2a, nie auf die Vereinigung (`abs3_nicht_auf_mitglied`).
* **§ 278c, OGH RS0134387** (`ECLI:AT:OGH0002:2023:RS0134387`, 2023-05-31): »§ 278c Abs 2 letzter Satzteil deckelt im Sinn des § 18 Abs 2 StGB die Anhebung der zeitlichen Höchststrafe, bewirkt aber keineswegs den Entfall einer für das Grunddelikt allenfalls angedrohten lebenslangen Freiheitsstrafe.« Im Modell `Hoechstmass.angehobenZulaessig`.
* **§ 278d, OGH RS0132765** (`ECLI:AT:OGH0002:2019:RS0132765`, 2020-09-29): »Vermögenswerte iSd § 278d StGB sind mit Blick auf Art 1 Z 1 des Terrorismusfinanzierungs-Übk BGBL III 2002/102 („finanzielle Mittel“) alle Arten von Vermögenswerten, und zwar unabhängig davon, wem sie gehören und ob sie legalen oder illegalen Ursprungs sind.« Im Modell kein Merkmal des Vermögenswerts außer dem Bereitstellen oder Sammeln.
* **§ 282a, OGH RS0131683** (`ECLI:AT:OGH0002:2017:RS0131683`, 2017-10-03): »Bloße Sympathiebekundungen für eine terroristische Vereinigung erfüllen nicht die Voraussetzungen des Gutheißens zumindest einer konkreten terroristischen Straftat im Sinn des § 278c Abs 1 Z 1 bis 9 oder 10 StGB.« Im Modell die Wertung `konkreteStraftat`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 278b verweist nicht auf § 278 Abs 4; einen Rücktritt kennt das Modell für die terroristische Vereinigung nicht. Ob ein Rücktritt in Betracht kommt, sagt der Text nicht.
* § 278c Abs 1 Z 5 ist aufgehoben (BGBl I 40/2023); das Modell erfasst sie nicht. Die Verweise der §§ 278e, 278f, 278g und 282a lauten „Z 1 bis 9 oder 10“ und schließen damit nach dem Wortlaut Z 9a (§ 282a) aus; Abs 2a des § 278c dagegen nennt „Z 1 bis 10“ und erfasst Z 9a. Das Modell folgt dem Wortlaut (`ziffer_katalog_beidseitig`).
* § 278c Abs 2: „um die Hälfte“ lässt die Rundung offen; das Modell prüft ohne Rundung (`2 · m ≤ 3 · g`).
* § 278e Abs 2 Satz 2 und § 278g Satz 2: „nach Art und Maß nicht strenger“; das Modell prüft nur das Maß der Freiheitsstrafe.
* § 278d Abs 1 verlangt den „Vorsatz“, dass die Vermögenswerte zur Ausführung verwendet werden; Abs 1a verlangt dagegen „weiß“ bei der anderen Person oder dem Mitglied.

## Befunde

* **Terroristische Vereinigung (`vereinigung_rahmen_grenzen`, `vereinigung_anfuehren_vor_mitglied`):** Anführen fünf bis fünfzehn, Mitglied ein bis zehn Jahre; mehr als zwei Personen sind nötig (`vereinigung_drei_personen`).
* **Einstufung der Straftat (`ziffer_katalog_beidseitig`, `einstufung_nach_katalog`, `abs3_ausnahme`):** Katalog, Eignung und Vorsatz; die Ausnahme des Abs 3 (Herstellung demokratischer Verhältnisse, Menschenrechte) lässt die Straftat nicht als terroristisch gelten, aber nicht für die Mitgliedschaft in einer terroristischen Vereinigung (RS0131432).
* **Hinaufsetzung (`hoechstmass_angehoben`):** Das Höchstmaß wird um die Hälfte angehoben, höchstens auf zwanzig Jahre (240 Monate); lebenslang bleibt lebenslang (RS0134387). Die Grenzen sind beidseitig geprüft.
* **Drohung (`drohung_rahmen_grenzen`):** Abs 2a: sechs Monate bis fünf Jahre.
* **Finanzierung (`finanzierung_rahmen_grenzen`, `finanzierung_verdraengt`):** Ein bis zehn Jahre; bei strengerer Strafdrohung nach anderer Bestimmung gilt Abs 2.
* **Ausbildung, Anleitung, Reisen (`ausbildung_rahmen_grenzen`, `deckel_nicht_strenger`, `deckel_im_ergebnis`):** Die Strafe darf nicht strenger sein als für die beabsichtigte Tat (§ 278e Abs 2, § 278g).
* **Aufforderung und Gutheißung (`aufforderung_sympathie`):** Sympathiebekundungen genügen nicht (RS0131683).

**Annahmen:**
* Alle Tatbestandsmerkmale sind Wertungen mit der Voreinstellung offen; die Entscheidung nennt der Aufrufer dort, wo der Leser das Ergebnis liest.
* Die Zahl der Personen der Vereinigung ist eine Tatsache; die Dauer ist eine Wertung ohne Schwelle.
* Ein feststehender Verdrängungsgrund oder Deckel wirkt nur, wenn der Tatbestand nicht ausgeschlossen ist.

## Nicht modelliert

* Die Tatbestände der in § 278c Abs 1 genannten Straftaten im Einzelnen, die Begriffe „Waffengesetz“, „Sprengmittelgesetz“ und „Kriegsmaterialgesetz“, die kritische Infrastruktur und die Computersysteme (Wertung).
* Die inländische Gerichtsbarkeit (§ 64), Beteiligung, Versuch, Konkurrenzen, Strafzumessung und Tagessatzhöhe.
* Das Verhältnis der terroristischen Vereinigung zur kriminellen Organisation (§ 278a).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 278b bis 278g und 282a StGB (terroristische Vereinigung, Straftaten, Finanzierung, Ausbildung, Reise, Aufforderung); angehobenes Höchstmaß mit Deckel 240 Monate, Ausnahme nach Abs 3 | `hoechstmass_angehoben`, `abs3_ausnahme`, `finanzierung_varianten`, `deckel_nicht_strenger`

namespace AustrianLawLean.StGB.Terrorismus

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (Strafrahmen)

/-- Ergebnis der Prüfung eines Tatbestands dieses Moduls. „Tatbestand nicht erfüllt“ ist nie „straflos“: Rechtswidrigkeit, Schuld und Strafzumessung sind nicht geprüft. -/
inductive Ergebnis where
  /-- Der Tatbestand ist nicht erfüllt (feststehend). -/
  | keinTatbestand
  /-- Der Tatbestand ist erfüllt; die Strafdrohung ist dieser Rahmen. -/
  | tatbestandErfuellt (rahmen : Strafrahmen)
  /-- Der Tatbestand ist erfüllt, aber welcher Rahmen gilt, steht nicht fest. -/
  | tatbestandRahmenOffen
  /-- Eine strengere Bestimmung geht vor (§ 278d Abs 2, § 282a). -/
  | verdraengt
  /-- Nicht entschieden: mindestens eine Wertung ist offen. Weder strafbar noch straflos. -/
  | offen
  deriving DecidableEq, Repr

/-- Tatbestand erfüllt, `ja` / `nein` / `offen` auf das Ergebnis abgebildet. -/
def ausTatbestand (tb : Wertung) (r : Strafrahmen) : Ergebnis :=
  match tb with
  | .ja => .tatbestandErfuellt r
  | .nein => .keinTatbestand
  | .offen => .offen

/-- Tatbestand erfüllt, aber der Rahmen steht nicht fest, weil die Strafdrohung der beabsichtigten Tat fehlt. -/
def rahmenOffen (tb : Wertung) : Ergebnis :=
  match tb with
  | .ja => .tatbestandRahmenOffen
  | .nein => .keinTatbestand
  | .offen => .offen

/-- Verdrängung durch eine strengere Bestimmung (Wertung `v`): ein nicht erfüllter Tatbestand bleibt es; sonst `ja` verdrängt, `nein` lässt das Ergebnis, `offen` bleibt offen. -/
def Ergebnis.verdraengtDurch (v : Wertung) (e : Ergebnis) : Ergebnis :=
  match e, v with
  | .keinTatbestand, _ => .keinTatbestand
  | _, .ja => .verdraengt
  | e, .nein => e
  | _, .offen => .offen

/-- Die Ziffern des § 278c Abs 1. Z 5 ist aufgehoben und steht unter `andere`; Z 9a (Aufforderung und Gutheißung nach § 282a) steht zwischen Z 9 und Z 10.
    @key p278c/abs1 -/
inductive Ziffer where
  | z1
  | z2
  | z3
  | z4
  | z6
  | z7
  | z8
  | z9
  | z9a
  | z10
  /-- Jede andere (auch die aufgehobene Z 5): nicht im Katalog. -/
  | andere
  deriving DecidableEq, Repr

/-- Ist die Ziffer im Katalog des Abs 1 und damit in „Abs. 1 Z 1 bis 10“ (§ 278c Abs 2a)? -/
def Ziffer.imKatalog : Ziffer → Bool
  | .andere => false
  | _ => true

/-- „Z 1 bis 9 oder 10“ (§§ 278e, 278f, 278g, 282a): schließt Z 9a nach dem Wortlaut aus. -/
def Ziffer.ohne9a : Ziffer → Bool
  | .andere => false
  | .z9a => false
  | _ => true

/-- **Satz (Katalog, beidseitig):** Z 9a ist im Katalog des Abs 1, aber nicht in „Z 1 bis 9 oder 10“; die aufgehobene Z 5 ist in keinem. -/
theorem ziffer_katalog_beidseitig :
    Ziffer.z1.imKatalog = true ∧ Ziffer.z10.imKatalog = true ∧ Ziffer.z9a.imKatalog = true ∧ Ziffer.andere.imKatalog = false ∧
    Ziffer.z1.ohne9a = true ∧ Ziffer.z10.ohne9a = true ∧ Ziffer.z9a.ohne9a = false ∧ Ziffer.andere.ohne9a = false := by
  decide

/-! ### § 278b: Terroristische Vereinigung -/

/-- § 278b Abs 1: fünf bis zu fünfzehn Jahren. -/
def rahmen278bAbs1 : Strafrahmen := ⟨60, 180, none⟩

/-- § 278b Abs 2: ein bis zu zehn Jahren. -/
def rahmen278bAbs2 : Strafrahmen := ⟨12, 120, none⟩

/-- Die terroristische Vereinigung.
    @key p278b/abs1, p278b/abs2, p278b/abs3 -/
structure TerroristischeVereinigung where
  /-- Zahl der Personen des Zusammenschlusses (Tatsache). -/
  personen : Nat
  /-- Auf längere Zeit angelegt? -/
  laengereZeit : Wertung := .offen
  /-- Ausgerichtet darauf, dass terroristische Straftaten (§ 278c) ausgeführt werden oder Terrorismusfinanzierung (§ 278d) betrieben wird (legale Nebenziele und die Listung sind unerheblich, RS0131458, RS0130634)? -/
  ausgerichtetAufTerror : Wertung := .offen
  /-- Abs 1: Führt der Täter die Vereinigung an (Weisungskompetenz in einem maßgebenden Teilbereich genügt, RS0153218)? -/
  anfuehren : Wertung := .offen
  /-- Abs 2: Beteiligt er sich als Mitglied (§ 278 Abs 3; potentiell fördernder Beitrag genügt, RS0153185)? -/
  mitgliedschaft : Wertung := .offen

/-- Liegt eine terroristische Vereinigung nach Abs 3 vor? Mehr als zwei Personen, auf längere Zeit, mit der Ausrichtung.
    @key p278b/abs3 -/
def TerroristischeVereinigung.vorliegt (v : TerroristischeVereinigung) : Wertung :=
  und (ofBool (decide (2 < v.personen))) (und v.laengereZeit v.ausgerichtetAufTerror)

/-- Prüfung des § 278b: Anführen (Abs 1) geht vor Mitgliedschaft (Abs 2).
    @key p278b/abs1, p278b/abs2 -/
def TerroristischeVereinigung.beurteile (v : TerroristischeVereinigung) : Ergebnis :=
  match v.vorliegt, v.anfuehren, v.mitgliedschaft with
  | .nein, _, _ => .keinTatbestand
  | .ja, .ja, _ => .tatbestandErfuellt rahmen278bAbs1
  | .ja, .nein, .ja => .tatbestandErfuellt rahmen278bAbs2
  | _, .nein, .nein => .keinTatbestand
  | .ja, .offen, .ja => .tatbestandRahmenOffen
  | _, _, _ => .offen

/-- Beispiel: Vereinigung mit `n` Personen, Anführer, nicht Mitglied. -/
def musterVereinigung (n : Nat) : TerroristischeVereinigung :=
  { personen := n, laengereZeit := .ja, ausgerichtetAufTerror := .ja, anfuehren := .ja, mitgliedschaft := .nein }

/-- **Satz (Rahmen beidseitig):** Abs 1: 60 bis 180 Monate; Abs 2: zwölf bis 120 Monate. -/
theorem vereinigung_rahmen_grenzen :
    rahmen278bAbs1.zulaessig 60 = true ∧ rahmen278bAbs1.zulaessig 59 = false ∧
    rahmen278bAbs1.zulaessig 180 = true ∧ rahmen278bAbs1.zulaessig 181 = false ∧
    rahmen278bAbs2.zulaessig 12 = true ∧ rahmen278bAbs2.zulaessig 11 = false ∧
    rahmen278bAbs2.zulaessig 120 = true ∧ rahmen278bAbs2.zulaessig 121 = false ∧
    rahmen278bAbs1.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (mehr als zwei Personen):** Drei Personen genügen, zwei nicht. -/
theorem vereinigung_drei_personen :
    (musterVereinigung 3).beurteile = .tatbestandErfuellt rahmen278bAbs1 ∧ (musterVereinigung 2).beurteile = .keinTatbestand := by
  decide

/-- **Satz (Anführen vor Mitglied):** Wer anführt, wird nach Abs 1 beurteilt, auch wenn er Mitglied ist; ein bloßes Mitglied nach Abs 2; wer weder anführt noch Mitglied ist, erfüllt nichts, auch wenn die Vereinigung offen ist; bleibt das Anführen offen, steht der Rahmen nicht fest. -/
theorem vereinigung_anfuehren_vor_mitglied :
    { musterVereinigung 3 with mitgliedschaft := .ja }.beurteile = .tatbestandErfuellt rahmen278bAbs1 ∧
    { musterVereinigung 3 with anfuehren := .nein, mitgliedschaft := .ja }.beurteile = .tatbestandErfuellt rahmen278bAbs2 ∧
    { musterVereinigung 3 with anfuehren := .nein, mitgliedschaft := .nein }.beurteile = .keinTatbestand ∧
    { musterVereinigung 3 with anfuehren := .nein, mitgliedschaft := .nein, laengereZeit := .offen }.beurteile = .keinTatbestand ∧
    { musterVereinigung 3 with anfuehren := .offen, mitgliedschaft := .ja }.beurteile = .tatbestandRahmenOffen := by
  decide

/-- **Satz (offen ist nicht straflos):** Ohne Angaben bleibt das Ergebnis offen. -/
theorem vereinigung_offen_nie_straflos :
    ({ personen := 3 } : TerroristischeVereinigung).beurteile = .offen := by
  decide

/-! ### § 278c: Terroristische Straftaten -/

/-- Das Höchstmaß einer Strafdrohung: Monate oder lebenslang. -/
inductive Hoechstmass where
  | monate (n : Nat)
  | lebenslang
  deriving DecidableEq, Repr

/-- Ist eine zeitliche Freiheitsstrafe von `m` Monaten nach Abs 2 zulässig? Das Höchstmaß wird um die Hälfte hinaufgesetzt (ohne Rundung: `2 · m ≤ 3 · g`), höchstens auf zwanzig Jahre (240 Monate); ist das Höchstmaß lebenslang, bleibt es bei der Grenze von zwanzig Jahren für zeitliche Freiheitsstrafen (§ 18, auf den RS0134387 verweist).
    @key p278c/abs2 -/
def Hoechstmass.angehobenZulaessig (g : Hoechstmass) (m : Nat) : Bool :=
  match g with
  | .lebenslang => decide (m ≤ 240)
  | .monate n => decide (2 * m ≤ 3 * n ∧ m ≤ 240)

/-- Die Einstufung nach Abs 1 und Abs 3. -/
inductive Einstufung where
  /-- Eine terroristische Straftat. -/
  | terroristischeStraftat
  /-- Keine terroristische Straftat (Katalog nicht erfüllt, Eignung oder Vorsatz fehlt, oder Ausnahme des Abs 3). -/
  | keineTerroristischeStraftat
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Eine Straftat, die als terroristisch einzustufen sein kann.
    @key p278c/abs1, p278c/abs3 -/
structure Straftat where
  /-- Die Ziffer des Katalogs (Tatsache). -/
  ziffer : Ziffer
  /-- Nur Z 6: Kann dadurch eine Gefahr für das Leben eines anderen oder für fremdes Eigentum in großem Ausmaß entstehen, oder werden viele Computersysteme oder wesentliche Bestandteile der kritischen Infrastruktur beeinträchtigt? -/
  z6Gefahr : Wertung := .offen
  /-- Schlussteil: Ist die Tat geeignet, eine schwere oder längere Zeit anhaltende Störung des öffentlichen Lebens oder eine schwere Schädigung des Wirtschaftslebens herbeizuführen? -/
  eignung : Wertung := .offen
  /-- Schlussteil: Vorsatz, die Bevölkerung auf schwerwiegende Weise einzuschüchtern, öffentliche Stellen oder eine internationale Organisation zu nötigen oder die Grundstrukturen eines Staates ernsthaft zu erschüttern oder zu zerstören? -/
  vorsatzEinschuechternNoetigen : Wertung := .offen
  /-- Abs 3: Ist die Tat auf die Herstellung oder Wiederherstellung demokratischer und rechtsstaatlicher Verhältnisse oder die Ausübung oder Wahrung von Menschenrechten ausgerichtet? -/
  ausgerichtetAufDemokratieOderMenschenrechte : Wertung := .offen

/-- Der Katalogteil samt der Voraussetzung der Z 6.
    @key p278c/abs1 -/
def Straftat.katalogErfuellt (s : Straftat) : Wertung :=
  und (ofBool s.ziffer.imKatalog) (match s.ziffer with | .z6 => s.z6Gefahr | _ => .ja)

/-- Einstufung: Katalog, Eignung und Vorsatz; die Ausnahme des Abs 3 lässt die Tat nicht als terroristisch gelten (feststehend schlägt offen).
    @key p278c/abs1, p278c/abs3 -/
def Straftat.einstufen (s : Straftat) : Einstufung :=
  let tb := und s.katalogErfuellt (und s.eignung s.vorsatzEinschuechternNoetigen)
  match tb, s.ausgerichtetAufDemokratieOderMenschenrechte with
  | .nein, _ => .keineTerroristischeStraftat
  | _, .ja => .keineTerroristischeStraftat
  | .ja, .nein => .terroristischeStraftat
  | _, _ => .offen

/-- Beispiel: Mord mit Eignung und Vorsatz, ohne Ausnahme. -/
def musterStraftat : Straftat :=
  { ziffer := .z1, eignung := .ja, vorsatzEinschuechternNoetigen := .ja, ausgerichtetAufDemokratieOderMenschenrechte := .nein }

/-- **Satz (Einstufung nach Katalog, Eignung und Vorsatz):** Alle drei Teile sind nötig; Z 6 braucht ihre besondere Voraussetzung; die aufgehobene Z 5 genügt nie. -/
theorem einstufung_nach_katalog :
    musterStraftat.einstufen = .terroristischeStraftat ∧
    { musterStraftat with eignung := .nein }.einstufen = .keineTerroristischeStraftat ∧
    { musterStraftat with vorsatzEinschuechternNoetigen := .nein }.einstufen = .keineTerroristischeStraftat ∧
    { musterStraftat with ziffer := .andere }.einstufen = .keineTerroristischeStraftat ∧
    { musterStraftat with ziffer := .z6, z6Gefahr := .ja }.einstufen = .terroristischeStraftat ∧
    { musterStraftat with ziffer := .z6, z6Gefahr := .nein }.einstufen = .keineTerroristischeStraftat ∧
    { musterStraftat with ziffer := .z6 }.einstufen = .offen := by
  decide

/-- **Satz (Ausnahme des Abs 3):** Eine Tat, die auf die Herstellung demokratischer Verhältnisse oder die Wahrung von Menschenrechten ausgerichtet ist, gilt nicht als terroristisch, auch wenn die Eignung noch offen ist; ist die Ausrichtung offen, bleibt es offen. -/
theorem abs3_ausnahme :
    { musterStraftat with ausgerichtetAufDemokratieOderMenschenrechte := .ja }.einstufen = .keineTerroristischeStraftat ∧
    { musterStraftat with ausgerichtetAufDemokratieOderMenschenrechte := .ja, eignung := .offen }.einstufen = .keineTerroristischeStraftat ∧
    { musterStraftat with ausgerichtetAufDemokratieOderMenschenrechte := .offen }.einstufen = .offen := by
  decide

/-- **Satz (Abs 3 nicht für die Mitgliedschaft, RS0131432):** Die Ausnahme steht in der Straftat, nicht in der Vereinigung: Ein Mitglied einer terroristischen Vereinigung ist nach `TerroristischeVereinigung.beurteile` zu beurteilen, auch wenn die Straftat-Einstufung die Ausnahme bejaht. -/
theorem abs3_nicht_auf_mitglied :
    { musterStraftat with ausgerichtetAufDemokratieOderMenschenrechte := .ja }.einstufen = .keineTerroristischeStraftat ∧
    { musterVereinigung 3 with anfuehren := .nein, mitgliedschaft := .ja }.beurteile = .tatbestandErfuellt rahmen278bAbs2 := by
  decide

/-- **Satz (Hinaufsetzung, beidseitig):** Drei Jahre (36 Monate) werden auf 54 Monate hinaufgesetzt, 55 nicht; zwölf auf 18, 19 nicht; 160 Monate wären 240, 241 nicht (Deckel); 180 Monate hätten 270, gedeckelt auf 240; lebenslang bleibt. -/
theorem hoechstmass_angehoben :
    (Hoechstmass.monate 36).angehobenZulaessig 54 = true ∧ (Hoechstmass.monate 36).angehobenZulaessig 55 = false ∧
    (Hoechstmass.monate 12).angehobenZulaessig 18 = true ∧ (Hoechstmass.monate 12).angehobenZulaessig 19 = false ∧
    (Hoechstmass.monate 160).angehobenZulaessig 240 = true ∧ (Hoechstmass.monate 160).angehobenZulaessig 241 = false ∧
    (Hoechstmass.monate 180).angehobenZulaessig 240 = true ∧ (Hoechstmass.monate 180).angehobenZulaessig 241 = false ∧
    (Hoechstmass.monate 240).angehobenZulaessig 240 = true ∧ (Hoechstmass.monate 240).angehobenZulaessig 241 = false ∧
    Hoechstmass.lebenslang.angehobenZulaessig 240 = true ∧ Hoechstmass.lebenslang.angehobenZulaessig 241 = false := by
  decide

/-- § 278c Abs 2a: sechs Monate bis zu fünf Jahren. -/
def rahmen278cAbs2a : Strafrahmen := ⟨6, 60, none⟩

/-- Die Drohung mit einer terroristischen Straftat.
    @key p278c/abs2a, p278c/abs3 -/
structure Drohung where
  /-- Die Ziffer der angedrohten Straftat (Abs 1 Z 1 bis 10; Tatsache). -/
  ziffer : Ziffer
  /-- Droht der Täter mit der Straftat? -/
  droht : Wertung := .offen
  /-- Mit der terroristischen Eignung? -/
  eignung : Wertung := .offen
  /-- Mit dem dort bezeichneten Vorsatz? -/
  vorsatz : Wertung := .offen
  /-- Nur Z 6: Kann durch die angedrohte Tat eine Gefahr für das Leben eines anderen oder für fremdes Eigentum in großem Ausmaß entstehen, oder würden viele Computersysteme oder wesentliche Bestandteile der kritischen Infrastruktur beeinträchtigt? -/
  z6Gefahr : Wertung := .offen
  /-- Abs 3: Ausrichtung auf demokratische Verhältnisse oder Menschenrechte. -/
  ausgerichtetAufDemokratieOderMenschenrechte : Wertung := .offen

/-- Prüfung des Abs 2a samt Ausnahme des Abs 3 (die Tat gilt dann nicht als terroristische Straftat).
    @key p278c/abs2a, p278c/abs3 -/
def Drohung.beurteile (d : Drohung) : Ergebnis :=
  let tb := und (und (ofBool d.ziffer.imKatalog) (match d.ziffer with | .z6 => d.z6Gefahr | _ => .ja)) (und d.droht (und d.eignung d.vorsatz))
  match tb, d.ausgerichtetAufDemokratieOderMenschenrechte with
  | .nein, _ => .keinTatbestand
  | _, .ja => .keinTatbestand
  | .ja, .nein => .tatbestandErfuellt rahmen278cAbs2a
  | _, _ => .offen

/-- **Satz (Drohung):** Rahmen sechs bis 60 Monate beidseitig; Z 9a ist erfasst („Z 1 bis 10“); bei Z 6 gehört die Gefahrvoraussetzung dazu; die Ausnahme des Abs 3 gilt auch hier. -/
theorem drohung_rahmen_grenzen :
    rahmen278cAbs2a.zulaessig 6 = true ∧ rahmen278cAbs2a.zulaessig 5 = false ∧
    rahmen278cAbs2a.zulaessig 60 = true ∧ rahmen278cAbs2a.zulaessig 61 = false ∧
    ({ ziffer := .z9a, droht := .ja, eignung := .ja, vorsatz := .ja, ausgerichtetAufDemokratieOderMenschenrechte := .nein } : Drohung).beurteile
      = .tatbestandErfuellt rahmen278cAbs2a ∧
    ({ ziffer := .z1, droht := .ja, eignung := .ja, vorsatz := .ja, ausgerichtetAufDemokratieOderMenschenrechte := .ja } : Drohung).beurteile
      = .keinTatbestand ∧
    ({ ziffer := .andere, droht := .ja, eignung := .ja, vorsatz := .ja } : Drohung).beurteile = .keinTatbestand ∧
    ({ ziffer := .z6, droht := .ja, eignung := .ja, vorsatz := .ja, z6Gefahr := .ja, ausgerichtetAufDemokratieOderMenschenrechte := .nein } : Drohung).beurteile
      = .tatbestandErfuellt rahmen278cAbs2a ∧
    ({ ziffer := .z6, droht := .ja, eignung := .ja, vorsatz := .ja, z6Gefahr := .nein } : Drohung).beurteile = .keinTatbestand ∧
    ({ ziffer := .z6, droht := .ja, eignung := .ja, vorsatz := .ja } : Drohung).beurteile = .offen ∧
    ({ ziffer := .z1 } : Drohung).beurteile = .offen := by
  decide

/-! ### § 278d: Terrorismusfinanzierung -/

/-- § 278d Abs 1 und 1a: ein bis zu zehn Jahren. -/
def rahmen278d : Strafrahmen := ⟨12, 120, none⟩

/-- Die Zwecke des Abs 1 (Z 1 bis Z 9): Alle neun sind erfasst; `andere` ist jeder nicht genannte Zweck. -/
inductive Zweck where
  /-- Z 1: Luftpiraterie oder Gefährdung der Sicherheit der Luftfahrt. -/
  | z1
  /-- Z 2: erpresserische Entführung oder Drohung damit. -/
  | z2
  /-- Z 3: Angriff auf eine völkerrechtlich geschützte Person oder Drohung damit. -/
  | z3
  /-- Z 4: Gefährdung durch Kernenergie, Kernmaterial, radioaktive Stoffe und Drohungen damit. -/
  | z4
  /-- Z 5: Angriff auf einem Flughafen der internationalen Zivilluftfahrt. -/
  | z5
  /-- Z 6: Straftat gegen ein Schiff oder eine feste Plattform. -/
  | z6
  /-- Z 7: Beförderung oder Einsatz eines Sprengsatzes oder einer tödlichen Vorrichtung. -/
  | z7
  /-- Z 8: Tötung oder schwere Verletzung einer Zivilperson mit Einschüchterungsziel. -/
  | z8
  /-- Z 9: sonstige terroristische Straftat nach § 278c Abs 1, §§ 278e bis 278g oder Anwerbung. -/
  | z9
  /-- Jeder andere Zweck. -/
  | andere
  deriving DecidableEq, Repr

/-- Ist der Zweck im Katalog des Abs 1?
    @key p278d/abs1 -/
def Zweck.erfasst : Zweck → Bool
  | .andere => false
  | _ => true

/-- Abs 1 oder Abs 1a. -/
inductive Variante where
  /-- Abs 1: mit dem Vorsatz, dass die Vermögenswerte zur Ausführung der Zwecke verwendet werden. -/
  | abs1
  /-- Abs 1a: für eine Person oder ein Mitglied, von der oder dem er weiß, dass sie Handlungen nach Abs 1 begeht oder darauf ausgerichtet ist. -/
  | abs1a
  deriving DecidableEq, Repr

/-- Die Terrorismusfinanzierung (Vermögenswerte: alle Arten, gleich wem sie gehören und ob legal oder illegal, RS0132765).
    @key p278d/abs1, p278d/abs1a, p278d/abs2 -/
structure Finanzierung where
  /-- Abs 1 oder Abs 1a. -/
  variante : Variante
  /-- Der Zweck (Tatsache; nur bei Abs 1 maßgeblich). -/
  zweck : Zweck
  /-- Stellt der Täter Vermögenswerte bereit oder sammelt er sie? -/
  bereitstellenOderSammeln : Wertung := .offen
  /-- Abs 1: Vorsatz, dass sie, wenn auch nur zum Teil, zur Ausführung des Zwecks verwendet werden. -/
  vorsatzVerwendung : Wertung := .offen
  /-- Abs 1a: Weiß der Täter, dass die andere Person Handlungen nach Abs 1 begeht oder das Mitglied einer Vereinigung angehört, die darauf ausgerichtet ist? -/
  weissUmHandlungen : Wertung := .offen
  /-- Abs 2: Ist die Tat nach einer anderen Bestimmung mit strengerer Strafe bedroht? -/
  strengerBedroht : Wertung := .offen

/-- Der Tatbestand: Bereitstellen oder Sammeln und je nach Variante Zweck mit Vorsatz oder Wissen.
    @key p278d/abs1, p278d/abs1a -/
def Finanzierung.tatbestand (f : Finanzierung) : Wertung :=
  und f.bereitstellenOderSammeln
    (match f.variante with
     | .abs1 => und (ofBool f.zweck.erfasst) f.vorsatzVerwendung
     | .abs1a => f.weissUmHandlungen)

/-- Prüfung des § 278d samt Abs 2 (Subsidiarität).
    @key p278d/abs1, p278d/abs1a, p278d/abs2 -/
def Finanzierung.beurteile (f : Finanzierung) : Ergebnis :=
  (ausTatbestand f.tatbestand rahmen278d).verdraengtDurch f.strengerBedroht

/-- Beispiel: Abs 1 mit Zweck Z 2, alles bejaht, Subsidiarität verneint. -/
def musterFinanzierung : Finanzierung :=
  { variante := .abs1, zweck := .z2, bereitstellenOderSammeln := .ja, vorsatzVerwendung := .ja, weissUmHandlungen := .nein,
    strengerBedroht := .nein }

/-- **Satz (Rahmen beidseitig):** Zwölf bis 120 Monate, keine Geldstrafe. -/
theorem finanzierung_rahmen_grenzen :
    rahmen278d.zulaessig 12 = true ∧ rahmen278d.zulaessig 11 = false ∧
    rahmen278d.zulaessig 120 = true ∧ rahmen278d.zulaessig 121 = false ∧ rahmen278d.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Varianten):** Abs 1 braucht Zweck und Vorsatz; Abs 1a das Wissen und keinen Zweck aus dem Katalog; beide brauchen das Bereitstellen oder Sammeln. -/
theorem finanzierung_varianten :
    musterFinanzierung.beurteile = .tatbestandErfuellt rahmen278d ∧
    { musterFinanzierung with zweck := .andere }.beurteile = .keinTatbestand ∧
    { musterFinanzierung with vorsatzVerwendung := .nein }.beurteile = .keinTatbestand ∧
    { musterFinanzierung with variante := .abs1a, weissUmHandlungen := .ja, zweck := .andere }.beurteile = .tatbestandErfuellt rahmen278d ∧
    { musterFinanzierung with variante := .abs1a, weissUmHandlungen := .nein }.beurteile = .keinTatbestand ∧
    { musterFinanzierung with bereitstellenOderSammeln := .nein }.beurteile = .keinTatbestand := by
  decide

/-- **Satz (Abs 2, Subsidiarität):** Ist die Tat nach einer anderen Bestimmung strenger bedroht, gilt § 278d nicht; ein nicht erfüllter Tatbestand bleibt es; ist die Frage offen, bleibt das Ergebnis offen. -/
theorem finanzierung_verdraengt :
    { musterFinanzierung with strengerBedroht := .ja }.beurteile = .verdraengt ∧
    { musterFinanzierung with strengerBedroht := .ja, bereitstellenOderSammeln := .nein }.beurteile = .keinTatbestand ∧
    { musterFinanzierung with strengerBedroht := .offen }.beurteile = .offen := by
  decide

/-! ### §§ 278e bis 278g: Ausbildung, Anleitung, Reisen -/

/-- Der Rahmen `r`, gedeckelt durch die Strafdrohung der beabsichtigten Tat (nicht strenger als diese, § 278e Abs 2 Satz 2, § 278g Satz 2): Beide Grenzen höchstens das Höchstmaß der Tat; bei lebenslanger Drohung bleibt der Rahmen. Eine Geldstrafe sieht keiner dieser Rahmen vor.
    @key p278e/abs2/satz2, p278g/t1/satz2 -/
def gedeckelt (r : Strafrahmen) : Hoechstmass → Strafrahmen
  | .lebenslang => r
  | .monate n => ⟨min r.vonMonaten n, min r.bisMonaten n, none⟩

/-- § 278e Abs 1: ein bis zu zehn Jahren. -/
def rahmen278eAbs1 : Strafrahmen := ⟨12, 120, none⟩

/-- § 278e Abs 2 und § 278g: sechs Monate bis zu fünf Jahren. -/
def rahmen278eAbs2 : Strafrahmen := ⟨6, 60, none⟩

/-- § 278f: bis zu zwei Jahren. -/
def rahmen278f : Strafrahmen := ⟨0, 24, none⟩

/-- Abs 1 (unterweisen) oder Abs 2 (unterweisen lassen). -/
inductive Seite where
  | unterweisen
  | unterweisenLassen
  deriving DecidableEq, Repr

/-- Die Ausbildung für terroristische Zwecke.
    @key p278e/abs1, p278e/abs2/satz1 -/
structure Ausbildung where
  /-- Unterweisen oder unterweisen lassen. -/
  seite : Seite
  /-- Die beabsichtigte terroristische Straftat (Z 1 bis 9 oder 10; Tatsache). -/
  ziffer : Ziffer
  /-- Unterweisung in der Herstellung oder im Gebrauch von Sprengstoff, Waffen oder schädlichen Stoffen oder einer spezifisch geeigneten Methode? -/
  unterweisung : Wertung := .offen
  /-- Zum Zweck (beim Unterweisenden) beziehungsweise um (beim Unterwiesenen) die terroristische Straftat zu begehen? -/
  zweck : Wertung := .offen
  /-- Abs 1: Weiß der Unterweisende, dass die vermittelten Fähigkeiten für diesen Zweck eingesetzt werden sollen? -/
  weissUmEinsatz : Wertung := .offen
  /-- Abs 2 Satz 2: Das Höchstmaß der Strafdrohung für die beabsichtigte Tat (Tatsache); `none`, solange es nicht feststeht. Nur beim Unterweisenlassen nötig. -/
  beabsichtigteTat : Option Hoechstmass := none

/-- Der Tatbestand: Ziffer im Wortlaut, Unterweisung, Zweck, und beim Unterweisenden das Wissen.
    @key p278e/abs1, p278e/abs2/satz1 -/
def Ausbildung.tatbestand (a : Ausbildung) : Wertung :=
  und (ofBool a.ziffer.ohne9a)
    (und a.unterweisung
      (und a.zweck (match a.seite with | .unterweisen => a.weissUmEinsatz | .unterweisenLassen => .ja)))

/-- Prüfung des § 278e: Abs 1 ein bis zehn Jahre, Abs 2 sechs Monate bis fünf Jahre, bei Abs 2 gedeckelt durch die beabsichtigte Tat.
    @key p278e/abs1, p278e/abs2/satz1, p278e/abs2/satz2 -/
def Ausbildung.beurteile (a : Ausbildung) : Ergebnis :=
  match a.seite, a.beabsichtigteTat with
  | .unterweisen, _ => ausTatbestand a.tatbestand rahmen278eAbs1
  | .unterweisenLassen, some t => ausTatbestand a.tatbestand (gedeckelt rahmen278eAbs2 t)
  | .unterweisenLassen, none => rahmenOffen a.tatbestand

/-- Die Anleitung zur Begehung einer terroristischen Straftat.
    @key p278f/abs1, p278f/abs2 -/
structure Anleitung where
  /-- Die terroristische Straftat (Z 1 bis 9 oder 10; Tatsache). -/
  ziffer : Ziffer
  /-- Abs 1: Medienwerk, das nach seinem Inhalt zur Anleitung bestimmt ist, oder solche Informationen im Internet anbieten oder zugänglich machen, um zur Begehung aufzureizen? -/
  anbieten : Wertung := .offen
  /-- Abs 2: Sich ein solches Medienwerk oder solche Informationen verschaffen, um die Tat zu begehen? -/
  verschaffen : Wertung := .offen

/-- Prüfung des § 278f: Abs 1 oder Abs 2, beide bis zu zwei Jahren („Ebenso“).
    @key p278f/abs1, p278f/abs2 -/
def Anleitung.beurteile (a : Anleitung) : Ergebnis :=
  ausTatbestand (und (ofBool a.ziffer.ohne9a) (oder a.anbieten a.verschaffen)) rahmen278f

/-- Das Reisen für terroristische Zwecke.
    @key p278g/t1/satz1, p278g/t1/satz2 -/
structure Reise where
  /-- Reist der Täter in einen anderen Staat? -/
  reist : Wertung := .offen
  /-- Um eine strafbare Handlung nach §§ 278b, 278c, 278e oder 278f zu begehen? -/
  umStraftatZuBegehen : Wertung := .offen
  /-- Satz 2: Das Höchstmaß der Strafdrohung für die beabsichtigte Tat (Tatsache); `none`, solange es nicht feststeht. -/
  beabsichtigteTat : Option Hoechstmass := none

/-- Prüfung des § 278g samt dem Deckel des Satzes 2 im Rahmen.
    @key p278g/t1/satz1, p278g/t1/satz2 -/
def Reise.beurteile (r : Reise) : Ergebnis :=
  match r.beabsichtigteTat with
  | some t => ausTatbestand (und r.reist r.umStraftatZuBegehen) (gedeckelt rahmen278eAbs2 t)
  | none => rahmenOffen (und r.reist r.umStraftatZuBegehen)

/-- **Satz (Rahmen beidseitig):** § 278e Abs 1: zwölf bis 120 Monate; Abs 2 und § 278g: sechs bis 60; § 278f: bis 24. -/
theorem ausbildung_rahmen_grenzen :
    rahmen278eAbs1.zulaessig 12 = true ∧ rahmen278eAbs1.zulaessig 11 = false ∧
    rahmen278eAbs1.zulaessig 120 = true ∧ rahmen278eAbs1.zulaessig 121 = false ∧
    rahmen278eAbs2.zulaessig 6 = true ∧ rahmen278eAbs2.zulaessig 5 = false ∧
    rahmen278eAbs2.zulaessig 60 = true ∧ rahmen278eAbs2.zulaessig 61 = false ∧
    rahmen278f.zulaessig 24 = true ∧ rahmen278f.zulaessig 25 = false := by
  decide

/-- **Satz (Deckel, beidseitig):** Die Strafe darf nicht strenger sein als die der beabsichtigten Tat: genau gleich ist zulässig, ein Monat mehr nicht; bei lebenslanger Drohung ist jede zeitliche Strafe zulässig. -/
theorem deckel_nicht_strenger :
    (gedeckelt rahmen278eAbs2 (.monate 36)).zulaessig 36 = true ∧ (gedeckelt rahmen278eAbs2 (.monate 36)).zulaessig 37 = false ∧
    (gedeckelt rahmen278eAbs2 .lebenslang).zulaessig 60 = true ∧ (gedeckelt rahmen278eAbs2 .lebenslang).zulaessig 61 = false := by
  decide

/-- **Satz (Deckel im Ergebnis, § 278e Abs 2 und § 278g):** Das Ergebnis ist durch die Strafdrohung der beabsichtigten Tat gedeckelt: bei 36 Monaten bis 36, bei drei Monaten (unter der Untergrenze) auf drei, bei lebenslanger Drohung bleibt der Rahmen; fehlt die Angabe, steht der Rahmen nicht fest. Abs 1 ist nicht gedeckelt. -/
theorem deckel_im_ergebnis :
    ({ seite := .unterweisenLassen, ziffer := .z1, unterweisung := .ja, zweck := .ja, beabsichtigteTat := some (.monate 36) } : Ausbildung).beurteile
      = .tatbestandErfuellt ⟨6, 36, none⟩ ∧
    ({ seite := .unterweisenLassen, ziffer := .z1, unterweisung := .ja, zweck := .ja, beabsichtigteTat := some (.monate 3) } : Ausbildung).beurteile
      = .tatbestandErfuellt ⟨3, 3, none⟩ ∧
    ({ seite := .unterweisenLassen, ziffer := .z1, unterweisung := .ja, zweck := .ja, beabsichtigteTat := some .lebenslang } : Ausbildung).beurteile
      = .tatbestandErfuellt rahmen278eAbs2 ∧
    ({ seite := .unterweisenLassen, ziffer := .z1, unterweisung := .ja, zweck := .ja } : Ausbildung).beurteile = .tatbestandRahmenOffen ∧
    ({ seite := .unterweisenLassen, ziffer := .z1, unterweisung := .nein, zweck := .ja } : Ausbildung).beurteile = .keinTatbestand ∧
    ({ seite := .unterweisen, ziffer := .z1, unterweisung := .ja, zweck := .ja, weissUmEinsatz := .ja, beabsichtigteTat := some (.monate 36) } : Ausbildung).beurteile
      = .tatbestandErfuellt rahmen278eAbs1 ∧
    ({ reist := .ja, umStraftatZuBegehen := .ja, beabsichtigteTat := some (.monate 36) } : Reise).beurteile = .tatbestandErfuellt ⟨6, 36, none⟩ ∧
    ({ reist := .ja, umStraftatZuBegehen := .ja } : Reise).beurteile = .tatbestandRahmenOffen ∧
    ({ reist := .nein, umStraftatZuBegehen := .ja, beabsichtigteTat := some (.monate 36) } : Reise).beurteile = .keinTatbestand ∧
    ({ reist := .ja, umStraftatZuBegehen := .nein, beabsichtigteTat := some (.monate 36) } : Reise).beurteile = .keinTatbestand ∧
    ({ reist := .nein, umStraftatZuBegehen := .ja } : Reise).beurteile = .keinTatbestand := by
  decide

/-- **Satz (Ausbildung):** Der Unterweisende braucht das Wissen, der Unterwiesene nicht; Z 9a ist nach dem Wortlaut ausgenommen. -/
theorem ausbildung_seiten :
    ({ seite := .unterweisen, ziffer := .z1, unterweisung := .ja, zweck := .ja, weissUmEinsatz := .ja } : Ausbildung).beurteile
      = .tatbestandErfuellt rahmen278eAbs1 ∧
    ({ seite := .unterweisen, ziffer := .z1, unterweisung := .ja, zweck := .ja, weissUmEinsatz := .nein } : Ausbildung).beurteile
      = .keinTatbestand ∧
    ({ seite := .unterweisenLassen, ziffer := .z1, unterweisung := .ja, zweck := .ja, beabsichtigteTat := some (.monate 120) } : Ausbildung).beurteile
      = .tatbestandErfuellt rahmen278eAbs2 ∧
    ({ seite := .unterweisenLassen, ziffer := .z9a, unterweisung := .ja, zweck := .ja } : Ausbildung).beurteile = .keinTatbestand ∧
    ({ seite := .unterweisen, ziffer := .z1 } : Ausbildung).beurteile = .offen := by
  decide

/-- **Satz (Anleitung und Reise):** Anbieten oder Verschaffen genügt; ohne beides (Nein) nicht; die Reise braucht den Zweck. -/
theorem anleitung_und_reise :
    ({ ziffer := .z1, anbieten := .ja } : Anleitung).beurteile = .tatbestandErfuellt rahmen278f ∧
    ({ ziffer := .z1, verschaffen := .ja } : Anleitung).beurteile = .tatbestandErfuellt rahmen278f ∧
    ({ ziffer := .z1, anbieten := .nein, verschaffen := .nein } : Anleitung).beurteile = .keinTatbestand ∧
    ({ reist := .ja, umStraftatZuBegehen := .ja, beabsichtigteTat := some (.monate 120) } : Reise).beurteile = .tatbestandErfuellt rahmen278eAbs2 ∧
    ({ reist := .ja, umStraftatZuBegehen := .nein } : Reise).beurteile = .keinTatbestand ∧
    ({} : Reise).beurteile = .offen := by
  decide

/-! ### § 282a: Aufforderung zu terroristischen Straftaten und Gutheißung -/

/-- § 282a Abs 1 und 2: bis zu zwei Jahren. -/
def rahmen282a : Strafrahmen := ⟨0, 24, none⟩

/-- Aufforderung (Abs 1) oder Gutheißung (Abs 2). -/
inductive Handlung where
  | auffordern
  | gutheissen
  deriving DecidableEq, Repr

/-- Die Aufforderung zu terroristischen Straftaten und ihre Gutheißung.
    @key p282a/abs1, p282a/abs2 -/
structure Aufforderung where
  /-- Aufforderung oder Gutheißung. -/
  handlung : Handlung
  /-- Die terroristische Straftat (Z 1 bis 9 oder 10; Tatsache). -/
  ziffer : Ziffer
  /-- Geschieht es in einem Druckwerk, im Rundfunk oder einem anderen Medium oder sonst öffentlich auf eine Weise, dass es vielen Menschen zugänglich wird? -/
  vielenZugaenglich : Wertung := .offen
  /-- Wird zu einer konkreten terroristischen Straftat aufgefordert beziehungsweise eine konkrete Straftat gutgeheißen (bloße Sympathiebekundung für eine Vereinigung genügt nicht, RS0131683)? -/
  konkreteStraftat : Wertung := .offen
  /-- Abs 2: Ist die Art der Gutheißung geeignet, die Gefahr der Begehung einer oder mehrerer solcher Straftaten herbeizuführen? -/
  geeignetGefahr : Wertung := .offen
  /-- Ist der Täter als an der Handlung Beteiligter (§ 12) mit strengerer Strafe bedroht (Abs 1)? -/
  alsBeteiligterStrenger : Wertung := .offen

/-- Prüfung des § 282a; die Eignung zur Gefahr verlangt nur Abs 2, die Verdrängung durch strengere Beteiligungsstrafbarkeit nennt Abs 1 und gilt für „ebenso“ auch Abs 2.
    @key p282a/abs1, p282a/abs2 -/
def Aufforderung.beurteile (a : Aufforderung) : Ergebnis :=
  (ausTatbestand
    (und (ofBool a.ziffer.ohne9a) (und a.vielenZugaenglich
      (und a.konkreteStraftat (match a.handlung with | .auffordern => .ja | .gutheissen => a.geeignetGefahr))))
    rahmen282a).verdraengtDurch a.alsBeteiligterStrenger

/-- Beispiel: Aufforderung mit allen Merkmalen, ohne strengere Strafbarkeit als Beteiligter. -/
def musterAufforderung : Aufforderung :=
  { handlung := .auffordern, ziffer := .z1, vielenZugaenglich := .ja, konkreteStraftat := .ja, geeignetGefahr := .nein,
    alsBeteiligterStrenger := .nein }

/-- **Satz (Rahmen beidseitig):** Zwei Jahre liegen im Rahmen, ein Monat mehr nicht. -/
theorem aufforderung_rahmen_grenzen :
    rahmen282a.zulaessig 24 = true ∧ rahmen282a.zulaessig 25 = false ∧ rahmen282a.geldstrafeZulaessig 1 = false := by
  decide

/-- **Satz (Sympathie genügt nicht, RS0131683):** Ohne konkrete Straftat (Nein) ist der Tatbestand nicht erfüllt; die Gutheißung braucht zusätzlich die Eignung zur Gefahr, die Aufforderung nicht. -/
theorem aufforderung_sympathie :
    musterAufforderung.beurteile = .tatbestandErfuellt rahmen282a ∧
    { musterAufforderung with konkreteStraftat := .nein }.beurteile = .keinTatbestand ∧
    { musterAufforderung with handlung := .gutheissen, geeignetGefahr := .nein }.beurteile = .keinTatbestand ∧
    { musterAufforderung with handlung := .gutheissen, geeignetGefahr := .ja }.beurteile = .tatbestandErfuellt rahmen282a ∧
    { musterAufforderung with ziffer := .z9a }.beurteile = .keinTatbestand := by
  decide

/-- **Satz (Verdrängung):** Ist der Täter als Beteiligter strenger bedroht, wird § 282a verdrängt; offen bleibt offen; nicht erfüllt bleibt nicht erfüllt. -/
theorem aufforderung_verdraengt :
    { musterAufforderung with alsBeteiligterStrenger := .ja }.beurteile = .verdraengt ∧
    { musterAufforderung with alsBeteiligterStrenger := .offen }.beurteile = .offen ∧
    { musterAufforderung with alsBeteiligterStrenger := .ja, konkreteStraftat := .nein }.beurteile = .keinTatbestand ∧
    ({ handlung := .auffordern, ziffer := .z1 } : Aufforderung).beurteile = .offen := by
  decide

/-- **Satz (weitere Fälle):** Jedes Merkmal der terroristischen Vereinigung und der Drohung ist nötig; ein verneintes Merkmal (Nein) genügt für „kein Tatbestand“. -/
theorem terrorismus_weitere_faelle :
    { musterVereinigung 3 with laengereZeit := .nein }.beurteile = .keinTatbestand ∧
    ({ ziffer := .z1, droht := .nein, eignung := .ja, vorsatz := .ja } : Drohung).beurteile = .keinTatbestand ∧
    ({ ziffer := .z1, droht := .ja, eignung := .nein, vorsatz := .ja } : Drohung).beurteile = .keinTatbestand ∧
    ({ ziffer := .z1, droht := .ja, eignung := .ja, vorsatz := .nein } : Drohung).beurteile = .keinTatbestand := by
  decide

/-- **Satz (Untergrenzen):** Die Untergrenze jedes Rahmens dieses Moduls gehört zum Rahmen; liegt sie über null, fällt der Monat darunter heraus. -/
theorem terrorismus_untergrenzen :
    rahmen278bAbs1.zulaessig 60 = true ∧
    rahmen278bAbs1.zulaessig 59 = false ∧
    rahmen278bAbs2.zulaessig 12 = true ∧
    rahmen278bAbs2.zulaessig 11 = false ∧
    rahmen278cAbs2a.zulaessig 6 = true ∧
    rahmen278cAbs2a.zulaessig 5 = false ∧
    rahmen278d.zulaessig 12 = true ∧
    rahmen278d.zulaessig 11 = false ∧
    rahmen278eAbs1.zulaessig 12 = true ∧
    rahmen278eAbs1.zulaessig 11 = false ∧
    rahmen278eAbs2.zulaessig 6 = true ∧
    rahmen278eAbs2.zulaessig 5 = false ∧
    rahmen278f.zulaessig 0 = true ∧
    rahmen282a.zulaessig 0 = true := by
  decide

end AustrianLawLean.StGB.Terrorismus
