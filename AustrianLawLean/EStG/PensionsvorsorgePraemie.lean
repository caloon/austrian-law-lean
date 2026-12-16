import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EStG.Bausparpraemie

/-!
# Prämienbegünstigte Pensionsvorsorge, Pensionszusatzversicherung (§§ 108a, 108b EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 108a (`NOR40263379`), § 108b (`NOR40153785`).

Wer Beiträge in eine Pensionszusatzversicherung, an eine Pensionskasse, in eine betriebliche Kollektivversicherung oder in die freiwillige Höherversicherung zahlt, bekommt auf Antrag Einkommensteuer (Lohnsteuer) pauschal erstattet:
den Satz des § 108 Abs 1 plus 2,75 Prozentpunkte, aus höchstens 1 000 Euro Beiträgen im Jahr. Der Satz des § 108 Abs 1 steht in `EStG.Bausparpraemie` (`prozentsatzBp`), die Rundung des § 108 Abs 9 ebenfalls (`rundeCent`).

Zitate:
* **§ 108a EStG 1988:**
  * § 108a Abs 1 Satz 1: „Leistet ein unbeschränkt Steuerpflichtiger (§ 1 Abs. 2) Beiträge zu einer Pensionszusatzversicherung (§ 108b Abs. 1), zu einer Pensionskasse, einer betrieblichen Kollektivversicherung im Sinne des § 93 des VAG 2016 oder für die freiwillige Höherversicherung in der gesetzlichen Pensionsversicherung (einschließlich der zusätzlichen Pensionsversicherung im Sinne des § 479 des Allgemeinen Sozialversicherungsgesetzes) oder erwirbt er Anteilscheine an einem prämienbegünstigten Investmentfonds (§ 108b Abs. 2), wird ihm auf Antrag Einkommensteuer (Lohnsteuer) erstattet.“
  * § 108a Abs 1 Satz 2: „Von der Erstattung ausgenommen sind Einmalprämien im Sinne des § 108b Abs. 2 sowie Einmalprämien in Verbindung mit § 17 BMSVG oder gleichartigen österreichischen Rechtsvorschriften.“
  * § 108a Abs 1 Satz 3: „Die Erstattung erfolgt mit einem Pauschbetrag, der sich nach einem Prozentsatz der im jeweiligen Kalenderjahr geleisteten Prämie bemißt.“
  * § 108a Abs 1 Satz 4: „Der Prozentsatz beträgt 2,75% zuzüglich des nach § 108 Abs. 1 ermittelten Prozentsatzes.“
  * § 108a Abs 2: „Die Einkommensteuer (Lohnsteuer) darf dem Steuerpflichtigen jährlich insgesamt nur für Leistungen von Beiträgen bis zu 1 000 Euro erstattet werden.“
  * § 108a Abs 3 Satz 1: „Der Steuerpflichtige hat die Erstattung auf dem amtlichen Vordruck im Wege des Versicherungsunternehmens, der Pensionskasse, des für Anteile an prämienbegünstigten Investmentfonds depotführenden Kreditinstituts oder der gesetzlichen Pensionsversicherung (zusätzlichen Pensionsversicherung) zu beantragen und dabei zu erklären, daß die in Abs. 1 und 2 angeführten Voraussetzungen vorliegen.“
  * § 108a Abs 3 Satz 2: „Diese Abgabenerklärung ist mit dem Antrag auf Abschluß einer Versicherung, eines unwiderruflichen Auszahlungsplanes gemäß § 108b Abs. 2, auf Widmung des Pensionskassenbeitrags, auf Erwerb des Anteilscheines an einem prämienbegünstigten Investmentfonds oder auf Widmung des Beitrags zur Höherversicherung in der gesetzlichen Pensionsversicherung (zusätzliche Pensionsversicherung), wofür Einkommensteuer (Lohnsteuer) erstattet werden soll, abzugeben.“
  * § 108a Abs 3 Satz 3: „In der Abgabenerklärung ist die Sozialversicherungsnummer des Antragstellers anzuführen.“
  * § 108a Abs 3 Satz 4: „Wurde eine Sozialversicherungsnummer nicht vergeben, ist das Geburtsdatum anstelle der Sozialversicherungsnummer anzuführen.“
  * § 108a Abs 4 Satz 1: „Die pauschale Erstattung erfolgt durch jenen Rechtsträger, bei dem der Antrag im Sinne des Abs. 3 abzugeben ist.“
  * § 108a Abs 4 Satz 2: „Dieser Rechtsträger fordert den zu erstattenden Steuerbetrag beim Finanzamt für Großbetriebe an.“
  * § 108a Abs 4 Satz 3: „Die Anforderung hat bis spätestens Ende Februar im Wege des Datenträgeraustausches oder der automationsunterstützten Datenübermittlung zu erfolgen und die im Antrag und der Erklärung nach Abs. 3 angegebenen Daten zu enthalten.“
  * § 108a Abs 4 Satz 4: „Das Finanzamt überweist den jeweiligen Rechtsträgern die pauschalen Erstattungsbeträge.“
  * § 108a Abs 4 Satz 5: „Der Bundesminister für Finanzen wird ermächtigt, den Inhalt der Meldung und das Verfahren des Datenträgeraustausches und der automationsunterstützten Datenübermittlung mit Verordnung festzulegen.“
  * § 108a Abs 4 Satz 6: „In der Verordnung kann vorgesehen werden, daß sich der Rechtsträger einer bestimmten geeigneten öffentlich-rechtlichen oder privatrechtlichen Übermittlungsstelle zu bedienen hat.“
  * § 108a Abs 5 Satz 1: „Zu Unrecht erstattete Einkommensteuer (Lohnsteuer) ist vom Steuerpflichtigen rückzufordern.“
  * § 108a Abs 5 Satz 2: „Als zu Unrecht erstattet gelten auch Erstattungsbeträge, wenn es bei prämienbegünstigten Beiträgen zu Pensionskassen, zu betrieblichen Kollektivversicherungen im Sinne des § 93 des VAG 2016 oder bei Pensionszusatzversicherungen (§ 108b Abs. 1) zu einer Kapitalabfindung kommt.“
  * § 108a Abs 5 Satz 3: „Weiters gelten als zu Unrecht erstattet Erstattungsbeträge, wenn der unwiderrufliche Auszahlungsplan gemäß § 108b Abs. 2 Z 2 nicht erfüllt wird, es sei denn, an die Stelle des nicht erfüllten Auszahlungsplanes tritt nachweislich ein anderer Auszahlungsplan im Sinne des § 174 Abs. 2 des Investmentfondsgesetzes 2011. Die zurückzufordernden Beträge sind durch den Rechtsträger einzubehalten.“
  * § 108a Abs 5 Satz 4: „Der Rechtsträger hat die rückzufordernden Beträge spätestens am 15. Tag nach Ablauf des Kalendermonates, in dem die Rückforderung zu erfolgen hat, an das Finanzamt für Großbetriebe abzuführen.“
  * § 108a Abs 6: „Einkommensteuer-(Lohnsteuer-)Erstattungen und Rückforderungsansprüche gelten als Abgaben im Sinne der Bundesabgabenordnung.“
  * § 108a Abs 7: „§ 108 Abs. 9 ist anzuwenden.“
* **§ 108b EStG 1988:**
  * § 108b Abs 1 Satz 1: „Für die Pensionszusatzversicherung und für Pensionsinvestmentfonds gilt folgendes: Pensionszusatzversicherungen müssen folgende Voraussetzungen erfüllen:“
  * § 108b Abs 1 Z 1 Satz 1: „Eine Pensionszusatzversicherung ist eine Rentenversicherung, die im Versicherungsvertrag als Pensionszusatzversicherung bezeichnet ist.“
  * § 108b Abs 1 Z 1 Satz 2: „Soweit sich aus den folgenden Bestimmungen nichts anderes ergibt, müssen für Pensionszusatzversicherungen die Regelungen des Versicherungsvertragsgesetzes für Rentenversicherungen gelten.“
  * § 108b Abs 1 Z 2 Satz 1: „Bei einer Pensionszusatzversicherung ist der Versicherer nach Maßgabe des Vertrages verpflichtet, Rentenleistungen im Sinne der lit. a und zusätzlich eine oder mehrere Rentenleistungen im Sinne der lit. b bis e zu erbringen.“
  * § 108b Abs 1 Z 2 Satz 2: „Rentenleistungen dieser Art sind:“
  * § 108b Abs 1 Z 2 lit a Satz 1: „Eine frühestens ab Bezug einer gesetzlichen Alterspension beginnende, an den Versicherungsnehmer auf dessen Lebensdauer zu zahlende Rente.“
  * § 108b Abs 1 Z 2 lit a Satz 2: „Die Rentenbeträge dürfen sich nicht vermindern.“
  * § 108b Abs 1 Z 2 lit b Satz 1: „Eine im Falle der Einstellung oder Einschränkung der Erwerbstätigkeit, frühestens mit Vollendung des 50. Lebensjahres beginnende und längstens bis zum Anfall der Rente gemäß lit. a zu zahlende Rente (Überbrückungsrente).“
  * § 108b Abs 1 Z 2 lit b Satz 2: „Diese Überbrückungsrente ist in gleich bleibenden Beträgen über einen Zeitraum von mindestens 36 Monaten zu zahlen.“
  * § 108b Abs 1 Z 2 lit b Satz 3: „Dieser Zeitraum vermindert sich entsprechend, wenn es vor Ablauf dieses Zeitraums zum Anfall der Rente gemäß lit. a kommt.“
  * § 108b Abs 1 Z 2 lit c: „Eine mit Eintritt der gänzlichen oder teilweisen Erwerbsunfähigkeit beginnende und längstens bis zum Anfall der Rente gemäß lit. a an den Versicherungsnehmer zu zahlende Rente.“
  * § 108b Abs 1 Z 2 lit d: „Eine mit dem Tod des Versicherungsnehmers beginnende, an den hinterbliebenen Ehegatten oder eine hinterbliebene Person, mit der der Versicherungsnehmer in einer eheähnlichen Lebensgemeinschaft gelebt hat, auf dessen Lebensdauer zu zahlende Rente.“
  * § 108b Abs 1 Z 2 lit e: „Eine mit dem Tod des Versicherungsnehmers beginnende, an hinterbliebene Waisen längstens bis zur Vollendung des 27. Lebensjahres zu zahlende Rente.“
  * § 108b Abs 1 Z 3: „Bei fondsgebundenen Lebensversicherungen müssen die versicherungstechnischen Rückstellungen mit Ausnahme der Prämienüberträge, der Rückstellung für noch nicht abgewickelte Versicherungsfälle und der zusätzlichen versicherungstechnischen Rückstellungen für garantierte Mindestleistungen mindestens zu 75% mit Anteilen an Investmentfonds im Sinne des § 3 Abs. 2 Z 30 des Investmentfondsgesetzes 2011 bedeckt werden, wobei diese Investmentfonds jeweils die Veranlagungsbestimmungen der §§ 171 und 172 des Investmentfondsgesetzes 2011 erfüllen müssen.“
  * § 108b Abs 1 Z 4 Satz 1: „Bei Pensionszusatzversicherungen sind ausgeschlossen:“
  * § 108b Abs 1 Z 4 lit a: „Der Rückkauf.“
  * § 108b Abs 1 Z 4 lit b: „Die Erbringung von Kapitalleistungen im Todesfall.“
  * § 108b Abs 1 Z 4 lit c: „Die Kapitalabfindung angefallener Renten, es sei denn, der Barwert übersteigt nicht den Betrag im Sinne des § 1 Abs. 2 Z 1 des Pensionskassengesetzes.“
  * § 108b Abs 1 Z 5 Satz 1: „Der Versicherungsnehmer kann jederzeit für den Schluß der laufenden Versicherungsperiode die Änderung der Versicherung in der Weise verlangen, daß die Prämienzahlung eingestellt, eingeschränkt oder wieder aufgenommen wird.“
  * § 108b Abs 1 Z 5 Satz 2: „Verlangt der Versicherungsnehmer eine derartige Änderung, so tritt an die Stelle des vereinbarten Rentenbetrages derjenige Betrag, der sich nach den anerkannten Regeln der Versicherungsmathematik auf Grund der Rechnungsgrundlagen der Prämienkalkulkation ergibt.“
  * § 108b Abs 1 Z 5 Satz 3: „Dieser Betrag ist für den Schluß der laufenden Versicherungsperiode unter Berücksichtigung von Prämienrückständen zu berechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 108a und § 108b (je 0 Treffer; 0 Treffer heißt nur: unter der Norm ist im RIS (Justiz) nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (keine Rechtsprechung gelesen).

**Wortlautfragen:**
* § 108a Abs 1 Satz 1 und 2 verweisen auf „prämienbegünstigten Investmentfonds (§ 108b Abs. 2)“ und „Einmalprämien im Sinne des § 108b Abs. 2“. § 108b Abs 2 ist laut RIS-Anmerkung durch BGBl. I Nr. 103/2005 aufgehoben. Was ein prämienbegünstigter Investmentfonds ist, sagt der geltende Text daher nicht:
  das Modell gibt für Anteilscheine `offen` zurück (`erstattungsfaehig`). Eine Einmalprämie nach § 108b Abs 2 lässt sich nicht bestimmen; ausgeschlossen sind modelliert nur Einmalprämien in Verbindung mit § 17 BMSVG oder gleichartigen Vorschriften (Eingabe).
* § 108a Abs 4 Satz 3: „bis spätestens Ende Februar“. Das Jahr nennt der Text nicht; das Modell verlangt es als Eingabe (Lesart: das Jahr nach dem Beitragsjahr).
* § 108a Abs 5 Satz 3 verweist auf „§ 108b Abs. 2 Z 2“ (unwiderruflicher Auszahlungsplan), der aufgehoben ist; das Modell kann den Plan nicht bestimmen und lässt Satz 3 unter „Nicht modelliert“.
* § 108a Abs 5 Satz 2: „gelten auch“ lässt andere Gründe für zu Unrecht erstattete Beträge unberührt; das Ergebnis ist `ja` oder `offen`, nie `nein` (`zuUnrechtErstattet`).
* § 108a Abs 5 Satz 4: „spätestens am 15. Tag nach Ablauf des Kalendermonates“: das Modell zählt vom ersten Tag des Folgemonats 14 Tage weiter, also der 15. Tag des Folgemonats (Lesart).
* § 108b Abs 1 Z 4 lit c: der Betrag nach „§ 1 Abs. 2 Z 1 des Pensionskassengesetzes“ ist nicht gelesen (nicht abgefragt) und Eingabe.

## Befunde

* **Der Satz ist immer mindestens 4,25 und höchstens 6,75 Prozent (`satz_grenzen`):** 2,75 Prozentpunkte über dem Satz des § 108 (1,5 bis 4 Prozent).
* **Höchstens 67,50 Euro Erstattung im Jahr (`erstattung_hoechstens`).** Gedeckelt sind die Beiträge (1 000 Euro), nicht die Erstattung.
* **Anteilscheine an einem Investmentfonds sind nicht bestimmbar (`investmentfonds_offen`).**

**Annahmen:** Beträge in Cent, Sätze in Basispunkten (Hundertstel Prozent); Rundung nach § 108 Abs 9 (`rundeCent`).

## Mutationstest

`tools/mutiere.py`, Stand 15. Dezember 2026 (nach der Korrekturrunde): 102 Mutanten, 101 gültig, 101 getötet, 0 überlebt (1 ungültig). Sätze ohne brechenden Mutanten und Definitionen ohne Killer: keine. Überlebende: keine; der frühere Überlebende bei `anforderungBis` ist durch die direkte Konstruktion des letzten Februartags und Beispiele für Jahr 2024, 2026, 2000 und 2100 getötet.

## Nicht modelliert

* @nicht-modelliert p108a/abs3/satz1: Form, Inhalt und Zeitpunkt der Abgabenerklärung (amtlicher Vordruck, Weg über den Rechtsträger): Formvorschrift ohne Zahl oder Rechenregel; die Kennung (Satz 3 und 4) ist modelliert
* @nicht-modelliert p108a/abs3/satz2: Form, Inhalt und Zeitpunkt der Abgabenerklärung (amtlicher Vordruck, Weg über den Rechtsträger): Formvorschrift ohne Zahl oder Rechenregel; die Kennung (Satz 3 und 4) ist modelliert
* @nicht-modelliert p108a/abs4/satz1: Zuständigkeit für die Auszahlung (der Rechtsträger, bei dem der Antrag abzugeben ist): Organisation, keine Rechenregel
* @nicht-modelliert p108a/abs4/satz2: Zuständigkeit für die Anforderung (Finanzamt für Großbetriebe): Organisation; die Frist steht in Satz 3 und ist modelliert
* @nicht-modelliert p108a/abs4/satz4: Überweisung der Erstattungsbeträge durch das Finanzamt (Abwicklung ohne Frist)
* @nicht-modelliert p108a/abs4/satz5: Verordnungsermächtigung
* @nicht-modelliert p108a/abs4/satz6: Ermächtigung, in der Verordnung eine Übermittlungsstelle vorzuschreiben
* @nicht-modelliert p108a/abs5/satz3: Nicht erfüllter Auszahlungsplan nach dem aufgehobenen § 108b Abs 2 Z 2 und Einbehalt durch den Rechtsträger: der Plan ist im geltenden Text nicht bestimmt (Verweis auf aufgehobene Norm), der Einbehalt ist Abwicklung
* @nicht-modelliert p108a/abs6: Gleichstellung der Erstattungen und Rückforderungsansprüche mit Abgaben im Sinne der Bundesabgabenordnung; die Folgen stehen in der BAO (nicht Teil dieses Pakets)
* @nicht-modelliert p108b/abs1/z1/satz2: Verweis auf das Versicherungsvertragsgesetz für Rentenversicherungen (Rechtsfolge liegt außerhalb des Pakets)
* @nicht-modelliert p108b/abs1/z5/satz1: Gestaltungsrecht des Versicherungsnehmers mit Wirkung zum Schluss der laufenden Versicherungsperiode: der Zeitpunkt ist Eingabe, keine Rechenregel
* @nicht-modelliert p108b/abs1/z5/satz2: Neuberechnung des Rentenbetrags nach den anerkannten Regeln der Versicherungsmathematik (Rechenregel nicht abgebildet)
* @nicht-modelliert p108b/abs1/z5/satz3: Berechnung des Betrags für den Schluss der laufenden Versicherungsperiode unter Berücksichtigung von Prämienrückständen (versicherungsmathematische Rechenregel, nicht abgebildet)
* @nicht-modelliert p108b/abs2: Aufgehoben durch BGBl. I Nr. 103/2005 (Anmerkung des RIS); keine geltende Norm

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 108a, 108b EStG 1988 | `satz_grenzen`, `erstattung_hoechstens`, `investmentfonds_offen`

namespace AustrianLawLean.EStG.PensionsvorsorgePraemie

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.EStG.Bausparpraemie (prozentsatzBp rundeCent)

/-! ## § 108a: Höhe der Erstattung -/

/-- Die Art des Beitrags (Abs 1 Satz 1). -/
inductive Beitragsart where
  /-- Pensionszusatzversicherung (§ 108b Abs 1). -/
  | pensionszusatzversicherung
  /-- Pensionskasse. -/
  | pensionskasse
  /-- Betriebliche Kollektivversicherung im Sinn des § 93 VAG 2016. -/
  | kollektivversicherung
  /-- Freiwillige Höherversicherung in der gesetzlichen Pensionsversicherung (einschließlich der zusätzlichen Pensionsversicherung nach § 479 ASVG). -/
  | hoeherversicherung
  /-- Anteilscheine an einem prämienbegünstigten Investmentfonds (§ 108b Abs 2, aufgehoben). -/
  | investmentfonds
  deriving DecidableEq, Repr

/-- § 108a Abs 1 Satz 1: Beitragsarten, für die Einkommensteuer (Lohnsteuer) auf Antrag erstattet wird; voraussetzung ist ein unbeschränkt Steuerpflichtiger (§ 1 Abs 2). Für Anteilscheine ist der Begriff des prämienbegünstigten Investmentfonds im geltenden Text nicht mehr bestimmt (`offen`).
    @key p108a/abs1/satz1 -/
def erstattungsfaehig (unbeschraenkt : Bool) : Beitragsart → Wertung
  | .investmentfonds => if unbeschraenkt then .offen else .nein
  | _ => Wertung.ofBool unbeschraenkt

/-- **Satz (Investmentfonds):** Bei unbeschränkter Steuerpflicht sind die vier Beitragsarten erstattungsfähig, Anteilscheine `offen`; sonst nie. -/
theorem investmentfonds_offen :
    erstattungsfaehig true .pensionskasse = .ja ∧ erstattungsfaehig true .hoeherversicherung = .ja ∧
    erstattungsfaehig true .investmentfonds = .offen ∧ erstattungsfaehig false .investmentfonds = .nein ∧
    erstattungsfaehig false .pensionszusatzversicherung = .nein := by decide

/-- § 108a Abs 1 Satz 2: Ausgenommen sind Einmalprämien in Verbindung mit § 17 BMSVG oder gleichartigen österreichischen Rechtsvorschriften (Einmalprämien nach § 108b Abs 2 lassen sich nicht bestimmen, siehe oben).
    @key p108a/abs1/satz2 -/
def beitragZaehlt (einmalpraemieBmsvg : Bool) (betrag : Nat) : Nat := if einmalpraemieBmsvg then 0 else betrag

/-- § 108a Abs 1 Satz 4: Der Prozentsatz beträgt 2,75 % (275 Basispunkte) zuzüglich des Satzes nach § 108 Abs 1.
    @key p108a/abs1/satz4 -/
def satzBp (durchschnittsrenditeBp : Nat) : Nat := 275 + prozentsatzBp durchschnittsrenditeBp

/-- § 108a Abs 2: Die Erstattung darf jährlich insgesamt nur für Beiträge bis zu 1 000 Euro (100 000 Cent) erfolgen.
    @key p108a/abs2 -/
def hoechstbeitrag : Nat := 100000

/-- § 108a Abs 1 Satz 3 und Abs 7: Der Pauschbetrag ist der Satz mal die im Kalenderjahr geleisteten Beiträge (höchstens 1 000 Euro), nach § 108 Abs 9 auf Cent gerundet (Abs 7: § 108 Abs 9 ist anzuwenden).
    @key p108a/abs1/satz3
    @key p108a/abs7 -/
def erstattung (durchschnittsrenditeBp beitraegeImJahr : Nat) : Nat :=
  rundeCent (min beitraegeImJahr hoechstbeitrag * satzBp durchschnittsrenditeBp) 10000

/-- **Satz (Grenzen des Satzes):** Der Satz liegt zwischen 4,25 und 6,75 Prozent. -/
theorem satz_grenzen (r : Nat) : 425 ≤ satzBp r ∧ satzBp r ≤ 675 := by
  have h := AustrianLawLean.EStG.Bausparpraemie.prozentsatz_grenzen r
  unfold satzBp
  omega

/-- **Satz (Höchsterstattung):** Die Erstattung beträgt höchstens 67,50 Euro (6 750 Cent). -/
theorem erstattung_hoechstens (r b : Nat) : erstattung r b ≤ 6750 := by
  have h := satz_grenzen r
  have h1 : min b hoechstbeitrag ≤ 100000 := Nat.min_le_right _ _
  have h2 : min b hoechstbeitrag * satzBp r ≤ 100000 * 675 := Nat.mul_le_mul h1 h.2
  unfold erstattung rundeCent
  omega

/-- **Satz (Beispiele):** Rendite 3,00 %: Satz 4,25 %, bei 1 000 Euro Beitrag 42,50 Euro, bei 2 000 Euro ebenfalls (Deckel); Einmalprämie nach BMSVG zählt nicht. -/
theorem erstattung_beispiele :
    satzBp 300 = 425 ∧ erstattung 300 100000 = 4250 ∧ erstattung 300 200000 = 4250 ∧ erstattung 300 50000 = 2125 ∧
    erstattung 300 (beitragZaehlt true 100000) = 0 ∧ erstattung 300 (beitragZaehlt false 100000) = 4250 := by decide

/-! ## § 108a Abs 4 und 5: Anforderung und Rückforderung -/

/-- § 108a Abs 4 Satz 3: Die Anforderung beim Finanzamt hat bis spätestens Ende Februar zu erfolgen: der letzte Tag des Februar des angegebenen Jahres (Jahr ist Eingabe; Schaltjahre nach dem gregorianischen Kalender: durch 4 teilbar, aber nicht durch 100, außer durch 400).
    @key p108a/abs4/satz3 -/
def anforderungBis (jahr : Nat) : Datum :=
  ⟨jahr, 2, if (jahr % 4 = 0 && jahr % 100 != 0) || jahr % 400 = 0 then 29 else 28⟩

/-- § 108a Abs 5 Satz 1 und 2: Zu Unrecht erstattete Einkommensteuer (Lohnsteuer) ist rückzufordern; als zu Unrecht erstattet gelten **auch** Erstattungsbeträge bei einer Kapitalabfindung (Pensionskassen, betriebliche Kollektivversicherungen, Pensionszusatzversicherungen).
    Das Ergebnis `ja` heißt: Satz 2 greift. `offen` heißt: Satz 2 greift nicht; ob die Erstattung aus einem anderen Grund zu Unrecht erfolgt ist, sagt der Text nicht („gelten auch“). Das gilt auch für die Höherversicherung und für Anteilscheine an Investmentfonds,
    deren Voraussetzungen im aufgehobenen § 108b Abs 2 standen (`erstattungsfaehig` ist dort ebenfalls `offen`). Satz 3 (nicht erfüllter Auszahlungsplan nach § 108b Abs 2 Z 2) ist nicht modelliert, weil der Plan nur in der aufgehobenen Bestimmung bestimmt war.
    @key p108a/abs5/satz1
    @key p108a/abs5/satz2 -/
def zuUnrechtErstattet (art : Beitragsart) (kapitalabfindung : Bool) : Wertung :=
  if (art = .pensionskasse || art = .kollektivversicherung || art = .pensionszusatzversicherung) && kapitalabfindung then .ja else .offen

/-- § 108a Abs 3 Satz 3 und 4: In der Abgabenerklärung ist die Sozialversicherungsnummer des Antragstellers anzuführen; wurde keine vergeben, das Geburtsdatum (wie `Bausparpraemie.anzugebendeKennung`).
    @key p108a/abs3/satz3
    @key p108a/abs3/satz4 -/
def anzugebendeKennung (versicherungsnummerVergeben : Bool) : Bausparpraemie.Personenkennung :=
  Bausparpraemie.anzugebendeKennung versicherungsnummerVergeben

/-- § 108a Abs 5 Satz 4: Der Rechtsträger hat die Beträge spätestens am 15. Tag nach Ablauf des Kalendermonats, in dem die Rückforderung zu erfolgen hat, abzuführen: der 15. Tag des Folgemonats (Lesart).
    @key p108a/abs5/satz4 -/
def abfuehrungBis (jahr monat : Nat) : Datum := ((Datum.mk jahr monat 1).plusMonate 1).plusTage 14

/-- **Satz (Fristen und Rückforderung):** Anforderung für 2027 bis 28. Februar 2027, für 2028 bis 29. Februar 2028; Abführung für Dezember 2026 bis 15. Jänner 2027; Kapitalabfindung bei einer Pensionskasse: Satz 2 greift, bei der Höherversicherung ist offen. -/
theorem fristen_rueckforderung :
    anforderungBis 2027 = ⟨2027, 2, 28⟩ ∧ anforderungBis 2028 = ⟨2028, 2, 29⟩ ∧ anforderungBis 2100 = ⟨2100, 2, 28⟩ ∧ anforderungBis 2024 = ⟨2024, 2, 29⟩ ∧ anforderungBis 2026 = ⟨2026, 2, 28⟩ ∧ anforderungBis 2000 = ⟨2000, 2, 29⟩ ∧ abfuehrungBis 2026 12 = ⟨2027, 1, 15⟩ ∧
    abfuehrungBis 2026 3 = ⟨2026, 4, 15⟩ ∧
    zuUnrechtErstattet .pensionskasse true = .ja ∧ zuUnrechtErstattet .hoeherversicherung true = .offen ∧
    zuUnrechtErstattet .pensionskasse false = .offen := by decide +kernel

/-! ## § 108b: Pensionszusatzversicherung -/

/-- Die Rentenleistungen des § 108b Abs 1 Z 2 lit b bis e. -/
inductive Zusatzrente where
  /-- lit b: Überbrückungsrente. -/
  | ueberbrueckung
  /-- lit c: Rente bei Erwerbsunfähigkeit. -/
  | erwerbsunfaehigkeit
  /-- lit d: Hinterbliebenenrente an Ehegatten oder Lebensgefährten. -/
  | hinterbliebene
  /-- lit e: Waisenrente. -/
  | waisen
  deriving DecidableEq, Repr

/-- § 108b Abs 1 Z 2 Satz 1 und 2: Der Versicherer muss die lebenslange Rente nach lit a und zusätzlich mindestens eine Rente nach lit b bis e erbringen.
    @key p108b/abs1/satz1
    @key p108b/abs1/z2/satz1
    @key p108b/abs1/z2/satz2 -/
def rentenangebotErfuellt (altersrente : Bool) (zusatz : List Zusatzrente) : Bool := altersrente && !zusatz.isEmpty

/-- § 108b Abs 1 Z 2 lit a: Die Rente beginnt frühestens ab Bezug einer gesetzlichen Alterspension, ist auf die Lebensdauer des Versicherungsnehmers zu zahlen und darf sich nicht vermindern.
    @key p108b/abs1/z2/lita/satz1
    @key p108b/abs1/z2/lita/satz2 -/
def altersrenteZulaessig (rentenbeginn alterspensionsbezug : Datum) (lebenslang vermindernd : Bool) : Bool :=
  alterspensionsbezug.le rentenbeginn && lebenslang && !vermindernd

/-- § 108b Abs 1 Z 2 lit b: Die Überbrückungsrente beginnt frühestens mit Vollendung des 50. Lebensjahres, endet längstens mit dem Anfall der Rente nach lit a und ist in gleich bleibenden Beträgen über mindestens 36 Monate zu zahlen; kommt es vor Ablauf zum Anfall der Rente nach lit a, vermindert sich der Zeitraum entsprechend
    (Eingabe: Monate bis zum Anfall der Altersrente, falls früher als 36).
    @key p108b/abs1/z2/litb/satz1
    @key p108b/abs1/z2/litb/satz2
    @key p108b/abs1/z2/litb/satz3 -/
def ueberbrueckungsrenteZulaessig (beginnAlter zahlmonate : Nat) (gleichbleibend endetSpaetestensMitAltersrente : Bool) (monateBisAltersrente : Option Nat) : Bool :=
  let mindest := match monateBisAltersrente with
    | none => 36
    | some k => min 36 k
  decide (50 ≤ beginnAlter) && gleichbleibend && endetSpaetestensMitAltersrente && decide (mindest ≤ zahlmonate)

/-- § 108b Abs 1 Z 2 lit c bis e: Rente bei Erwerbsunfähigkeit (längstens bis zum Anfall der Altersrente, an den Versicherungsnehmer), Hinterbliebenenrente (auf Lebensdauer des Hinterbliebenen) und Waisenrente (längstens bis zur Vollendung des 27. Lebensjahres). Für die Überbrückungsrente (lit b) gilt `ueberbrueckungsrenteZulaessig`; hier `none`.
    @key p108b/abs1/z2/litc
    @key p108b/abs1/z2/litd
    @key p108b/abs1/z2/lite -/
def zusatzrenteZulaessig : Zusatzrente → (endeAlterOderLebenslang : Option Nat) → Bool → Option Bool
  | .waisen, ende, _ => some (match ende with
    | some a => decide (a ≤ 27)
    | none => false)
  | .hinterbliebene, ende, hinterbliebenerBerechtigt => some (ende.isNone && hinterbliebenerBerechtigt)
  | .erwerbsunfaehigkeit, _, endetMitAltersrente => some endetMitAltersrente
  | .ueberbrueckung, _, _ => none

/-- **Satz (Renten):** Eine Altersrente ab Alterspension ist zulässig, davor nicht; die Überbrückungsrente verlangt 50 Jahre, 36 Monate (kürzer, wenn die Altersrente früher anfällt);
    Waisenrente bis 27, nicht bis 28; ohne Zusatzrente ist das Angebot nicht erfüllt. -/
theorem renten_beispiele :
    altersrenteZulaessig ⟨2040, 1, 1⟩ ⟨2040, 1, 1⟩ true false = true ∧ altersrenteZulaessig ⟨2039, 12, 31⟩ ⟨2040, 1, 1⟩ true false = false ∧
    altersrenteZulaessig ⟨2040, 1, 1⟩ ⟨2040, 1, 1⟩ true true = false ∧
    ueberbrueckungsrenteZulaessig 50 36 true true none = true ∧ ueberbrueckungsrenteZulaessig 49 36 true true none = false ∧
    ueberbrueckungsrenteZulaessig 55 35 true true none = false ∧ ueberbrueckungsrenteZulaessig 55 20 true true (some 20) = true ∧
    ueberbrueckungsrenteZulaessig 55 36 false true none = false ∧
    zusatzrenteZulaessig .waisen (some 27) true = some true ∧ zusatzrenteZulaessig .waisen (some 28) true = some false ∧ zusatzrenteZulaessig .ueberbrueckung none true = none ∧
    rentenangebotErfuellt true [] = false ∧ rentenangebotErfuellt true [.waisen] = true ∧ rentenangebotErfuellt false [.waisen] = false := by decide +kernel

/-- § 108b Abs 1 Z 1 Satz 1: Eine Pensionszusatzversicherung ist eine Rentenversicherung, die im Versicherungsvertrag als Pensionszusatzversicherung bezeichnet ist.
    @key p108b/abs1/z1/satz1 -/
def alsPensionszusatzversicherung (rentenversicherung bezeichnetAlsPensionszusatzversicherung : Bool) : Bool :=
  rentenversicherung && bezeichnetAlsPensionszusatzversicherung

/-- § 108b Abs 1 Z 3: Bei fondsgebundenen Lebensversicherungen müssen die versicherungstechnischen Rückstellungen (ohne die ausgenommenen Teile) zu mindestens 75 % mit Anteilen an Investmentfonds bedeckt sein, die die Veranlagungsbestimmungen der §§ 171 und 172 InvFG 2011 erfüllen.
    Die Eingabe `basis` sind die Rückstellungen ohne Prämienüberträge, ohne Rückstellung für noch nicht abgewickelte Versicherungsfälle und ohne zusätzliche Rückstellungen für garantierte Mindestleistungen; `bedeckt` der Teil, der mit solchen Fondsanteilen bedeckt ist.
    @key p108b/abs1/z3 -/
def deckungErfuellt (basis bedeckt : Nat) : Bool := decide (3 * basis ≤ 4 * bedeckt)

/-- § 108b Abs 1 Z 4: Ausgeschlossen sind der Rückkauf, die Erbringung von Kapitalleistungen im Todesfall und die Kapitalabfindung angefallener Renten, es sei denn, der Barwert übersteigt den Betrag nach § 1 Abs 2 Z 1 PKG nicht (Betrag ist Eingabe).
    @key p108b/abs1/z4/satz1
    @key p108b/abs1/z4/lita
    @key p108b/abs1/z4/litb
    @key p108b/abs1/z4/litc -/
def ausschluesseEingehalten (rueckkaufMoeglich kapitalleistungImTodesfall kapitalabfindungVorgesehen : Bool) (barwert grenzbetrag : Nat) : Bool :=
  !rueckkaufMoeglich && !kapitalleistungImTodesfall && (!kapitalabfindungVorgesehen || decide (barwert ≤ grenzbetrag))

/-- **Satz (Deckung und Ausschlüsse):** 75 % genau genügen, knapp darunter nicht; Kapitalabfindung nur bis zum Grenzbetrag; Rückkauf nie. -/
theorem deckung_ausschluesse :
    deckungErfuellt 100 75 = true ∧ deckungErfuellt 100 74 = false ∧ deckungErfuellt 0 0 = true ∧
    ausschluesseEingehalten false false false 0 0 = true ∧ ausschluesseEingehalten true false false 0 0 = false ∧
    ausschluesseEingehalten false true false 0 0 = false ∧ ausschluesseEingehalten false false true 100 100 = true ∧
    ausschluesseEingehalten false false true 101 100 = false ∧
    alsPensionszusatzversicherung true true = true ∧ alsPensionszusatzversicherung true false = false := by decide

/-- **Satz (Rundung und Einmalprämie):** 8,5 Cent runden auf 9 Cent; eine Einmalprämie zählt nicht, eine andere Prämie zählt voll. -/
theorem erstattung_rundung_einmal :
    erstattung 300 200 = 9 ∧ beitragZaehlt true 777 = 0 ∧ beitragZaehlt false 777 = 777 := by decide

/-- **Satz (zu Unrecht erstattet, je Beitragsart):** Die Kapitalabfindung löst bei Pensionskasse, Kollektivversicherung und Pensionszusatzversicherung Satz 2 aus; bei der Höherversicherung und den Anteilscheinen ist offen (nie `nein`). Die Kennung ist die Versicherungsnummer, sonst das Geburtsdatum. -/
theorem rueckforderung_je_art :
    zuUnrechtErstattet .kollektivversicherung true = .ja ∧ zuUnrechtErstattet .pensionszusatzversicherung true = .ja ∧
    zuUnrechtErstattet .pensionskasse true = .ja ∧ zuUnrechtErstattet .hoeherversicherung true = .offen ∧
    zuUnrechtErstattet .investmentfonds true = .offen ∧ zuUnrechtErstattet .investmentfonds false = .offen ∧
    anzugebendeKennung true = .versicherungsnummer ∧ anzugebendeKennung false = .geburtsdatum := by decide

/-- **Satz (Überbrückungsrente, Mindestdauer):** Fällt die Altersrente erst nach vierzig Monaten an, bleiben es 36 Monate Mindestdauer. -/
theorem ueberbrueckung_mindestdauer :
    ueberbrueckungsrenteZulaessig 55 36 true true (some 40) = true ∧ ueberbrueckungsrenteZulaessig 55 35 true true (some 40) = false ∧
    ueberbrueckungsrenteZulaessig 55 36 true true (some 36) = true ∧ ueberbrueckungsrenteZulaessig 55 35 true true (some 35) = true ∧
    ueberbrueckungsrenteZulaessig 55 34 true true (some 35) = false := by decide

/-- **Satz (Zusatzrenten, Randfälle):** Waisenrente ohne Endalter nicht, Hinterbliebenenrente nur lebenslang und an Berechtigte, Erwerbsunfähigkeitsrente nur bis zum Anfall der Altersrente. -/
theorem zusatzrenten_randfaelle :
    zusatzrenteZulaessig .waisen none true = some false ∧ zusatzrenteZulaessig .hinterbliebene none true = some true ∧
    zusatzrenteZulaessig .hinterbliebene none false = some false ∧ zusatzrenteZulaessig .hinterbliebene (some 90) true = some false ∧
    zusatzrenteZulaessig .erwerbsunfaehigkeit none true = some true ∧ zusatzrenteZulaessig .erwerbsunfaehigkeit none false = some false := by decide

end AustrianLawLean.EStG.PensionsvorsorgePraemie
