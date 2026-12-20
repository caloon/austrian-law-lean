import AustrianLawLean.StPO.VerwertungVermoegenswerte
import AustrianLawLean.StPO.AufbereitungAuswertungDaten

/-!
# Auskunft über Bankkonten und Bankgeschäfte (§ 116 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 116 (`NOR40267184`).

Das Modul rechnet, **wann Auskunft aus dem Kontenregister und über Bankkonten und Bankgeschäfte zulässig ist** (Abs 1 und 2), **wer sie anordnet und was Anordnung und Bewilligung enthalten müssen** (Abs 3 und 4), **wann sie zuzustellen ist** (Abs 5), **was Kredit- und Finanzinstitute leisten müssen** (Abs 6) und **was bei Stattgabe eines Rechtsmittels, einer Durchsuchung und der Sicherstellung gilt** (Abs 7). Die Sicherstellung der Unterlagen selbst steht in `StPO.Sicherstellung` und `StPO.Beschlagnahme`.

Zitate:
* **§ 116 StPO:**
  * § 116 Abs 1: „Auskunft aus dem Kontenregister und Auskunft über Bankkonten und Bankgeschäfte sind zulässig, wenn sie zur Aufklärung einer vorsätzlich begangenen Straftat oder eines Vergehens, das in die Zuständigkeit des Landesgerichts fällt (§ 31 Abs. 2 bis 4) oder zur Aufklärung der Voraussetzungen einer Anordnung auf Auskunft nach Abs. 2 Z 2 in Verfahren wegen einer vorsätzlich begangenen Straftat, für die im Hauptverfahren das Landesgericht zuständig wäre (§ 31 Abs. 2 bis 4), erforderlich erscheinen.“
  * § 116 Abs 2 Satz 1: „Auskunft über Bankkonten und Bankgeschäfte ist darüber hinaus nur zulässig, wenn auf Grund bestimmter Tatsachen anzunehmen ist,“
  * § 116 Abs 2 Z 1: „dass dadurch Gegenstände, Urkunden oder andere Unterlagen über eine Geschäftsverbindung oder damit im Zusammenhang stehende Transaktionen sichergestellt werden können, soweit dies für die Aufklärung der Straftat erforderlich ist,“
  * § 116 Abs 2 Z 2: „dass Gegenstände oder andere Vermögenswerte zur Sicherung der Konfiskation (§ 19a StGB), des Verfalls (§ 20 StGB), des erweiterten Verfalls (§ 20b StGB), der Einziehung (§ 26 StGB) oder einer anderen gesetzlich vorgesehenen vermögensrechtlichen Anordnung gemäß § 109 Z 1 lit. b sichergestellt werden können, oder“
  * § 116 Abs 2 Z 3: „dass eine mit der Straftat im Zusammenhang stehende Transaktion über die Geschäftsverbindung abgewickelt werde.“
  * § 116 Abs 3: „Auskunft aus dem Kontenregister ist von der Staatsanwaltschaft anzuordnen (§ 102 Abs. 2).“
  * § 116 Abs 4 Satz 1: „Auskunft über Bankkonten und Bankgeschäfte ist durch die Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung anzuordnen.“
  * § 116 Abs 4 Satz 2: „Anordnung und Bewilligung der Auskunftserteilung haben zu enthalten:“
  * § 116 Abs 4 Z 1: „die Bezeichnung des Verfahrens und der Tat, die ihm zu Grunde liegt, sowie deren gesetzliche Bezeichnung,“
  * § 116 Abs 4 Z 2: „das Kredit- oder Finanzinstitut,“
  * § 116 Abs 4 Z 3: „die Umschreibung der sicherzustellenden Gegenstände, Urkunden (Unterlagen) oder Vermögenswerte,“
  * § 116 Abs 4 Z 4: „die Tatsachen, aus denen sich die Erforderlichkeit und Verhältnismäßigkeit (§ 5) der Anordnungen ergibt,“
  * § 116 Abs 4 Z 5: „im Fall einer Anordnung nach Abs. 2 Z 3 den von ihr umfassten Zeitraum.“
  * § 116 Abs 5 Satz 1: „Die Anordnung der Auskunft aus dem Kontenregister und die Anordnung der Auskunft über Bankkonten und Bankgeschäfte samt gerichtlicher Bewilligung sind dem Beschuldigten und den aus der Geschäftsverbindung verfügungsberechtigten Personen zuzustellen, sobald diese der Staatsanwaltschaft bekannt geworden sind.“
  * § 116 Abs 5 Satz 2: „Die Zustellung kann jedoch aufgeschoben werden, solange durch sie der Zweck dieses oder eines anderen Verfahrens gefährdet wäre.“
  * § 116 Abs 6 Satz 1: „Kredit- oder Finanzinstitute und ihre Mitarbeiter sind verpflichtet, die Auskünfte zu erteilen sowie die Urkunden und Unterlagen einsehen zu lassen und herauszugeben.“
  * § 116 Abs 6 Satz 2: „Dies hat auf einem elektronischen Datenträger in einem allgemein gebräuchlichen Dateiformat in strukturierter Form so zu erfolgen, dass die Daten elektronisch weiterverarbeitet werden können.“
  * § 116 Abs 6 Satz 3: „Die Verpflichtung nach dem ersten Satz und ihren Umfang sowie jene, mit der Anordnung und Bewilligung verbundene Tatsachen und Vorgänge gegenüber Dritten geheim zu halten, hat die Staatsanwaltschaft dem Kredit- oder Finanzinstitut mit gesonderter Anordnung aufzutragen; diese Anordnung hat die entsprechende gerichtliche Bewilligung anzuführen.“
  * § 116 Abs 6 Satz 4: „Die rechtliche Zulässigkeit der Auskunftserteilung und Mitwirkung gründet auf der gerichtlichen Bewilligung.“
  * § 116 Abs 7 Satz 1: „Wird einem Einspruch wegen Rechtsverletzung oder einer Beschwerde Folge gegeben, so gilt § 89 Abs. 4.“
  * § 116 Abs 7 Satz 2: „Eine Durchsuchung des Kredit- oder Finanzinstituts bedarf stets einer Anordnung der Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung.“
  * § 116 Abs 7 Satz 3: „§§ 110 Abs. 4 und 111 Abs. 3 sind anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 116 (12 Treffer). Nicht abgefragt: VwGH und VfGH; die beiden Rechtssätze, die über zehn hinausgehen, sind nicht abgefragt.
Gelesen und nicht übernommen: RKL0000036 (Landesgericht Klagenfurt, 2008, ältere Fassung: Lichtbilder der Überwachungskamera eines Geldausgabeautomaten unterliegen nicht dem Bankgeheimnis; keine Rechenregel des § 116), RS0097206, RS0097518, RS0097222 und RS0097227 (frühere Strafprozessordnung, Beweismittel im Allgemeinen und Augenschein, kein Bezug zur Bankauskunft).

* § 116, OLG Graz **RG0000077** (`ECLI:AT:OLG0639:2011:RG0000077`, 10Bs104/11m; 2011-05-12): »Die Erforderlichkeit der Auskunftserteilung über Bankkonten und Bankgeschäfte nach § 116 Abs 4 Z 4 StPO setzt einen durch entsprechende Tatsachen begründeten Tatverdacht voraus. Für die Durchsuchung von Orten und Gegenständen nach § 119 Abs 1 StPO bedarf es bestimmter Tatsachen, aus denen der Verdacht einer Straftat mit gutem Grund, also in vertretbarer Weise abgeleitet werden kann. Vage Mutmaßungen sind dafür nicht hinreichend.«
* § 116, OLG Graz **RG0000080** (`ECLI:AT:OLG0639:2012:RG0000080`, 8Bs158/12i; 2012-05-24): »Legt die Staatsanwaltschaft die gesetzlichen Voraussetzungen für ein Zwangsmittel (hier: Auskunft über Bankkonten und Bankgeschäfte) nicht dar, ist ihr Antrag auf gerichtliche Bewilligung desselben zurückzuweisen.«
* § 116, OLG Innsbruck **RI0100061** (`ECLI:AT:OLG0819:2018:RI0100061`, 6BS198/18w; 2018-09-14): »Die Anordnung einer Auskunft über Bankkonten und Bankgeschäfte darf nicht allein der Sicherung privatrechtlicher Ansprüche dienen.«
* § 116, OLG Linz **RL0000112** (`ECLI:AT:OLG0459:2011:RL0000112`, 8Bs34/11y; 2011-02-16; **Rechtssatz zur Fassung von 2011**, siehe Spannung): »Der Beschluss, der die Anordnung der Auskunftserteilung nach § 116 Abs 3 StPO bewilligt, hat (trotz § 116 Abs 4 Z 2 StPO) dann das betroffene Kredit- oder Finanzinstitut nicht zu enthalten, wenn er Begehren um Auskünfte über äußere Kontodaten, die sich an alle oder mehrere österreichische Kreditinstitute richten, indem sie an die Fachverbände der Bankensektoren im Sinne jenes (auch für inländische Verfahren geltenden) Konsultationsmechanismus adressiert sind, der zwischen dem Bundesministerium für Justiz und der Wirtschaftskammer Österreich im Rahmen der innerstaatlichen Umsetzung des EU-Rechtshilfeübereinkommens vom 29. Mai 2000 und des Protokolls vom 16. Oktober 2001 zu diesem Übereinkommen vereinbart wurde, zum Gegenstand hat.«
* § 116, OLG Wien **RW0000753** (`ECLI:AT:OLG0009:2013:RW0000753`, 22Bs5/13s; 2013-04-11): »Eine verfassungskonforme Auslegung des § 116 Abs 6 StPO schließt die in der angeführten Bestimmung geregelte Mitwirkungspflicht durch ein (nach dem VbVG) als Beschuldigte geführtes Kredit- oder Finanzinstitut aus. Die mögliche Anwendung von Zwang widerspricht dem Verbot eines Zwangs zur Selbstbelastung (nemo-tenetur-Prinzip).«

## Spannungen

### Wortlaut: „das Kredit- oder Finanzinstitut“ (Z 2); Rechtssatz: bei Anfragen über die Fachverbände entfällt es
**Art:** Einschränkung

**Wortlaut:** § 116 Abs 4 Z 2 „das Kredit- oder Finanzinstitut,“ (NOR40267184)

**Rechtsprechung:** OLG Linz RL0000112 (`ECLI:AT:OLG0459:2011:RL0000112`), 2011, zur damaligen Fassung des § 116: »Der Beschluss, der die Anordnung der Auskunftserteilung nach § 116 Abs 3 StPO bewilligt, hat (trotz § 116 Abs 4 Z 2 StPO) dann das betroffene Kredit- oder Finanzinstitut nicht zu enthalten, wenn er Begehren um Auskünfte über äußere Kontodaten, die sich an alle oder mehrere österreichische Kreditinstitute richten, indem sie an die Fachverbände der Bankensektoren im Sinne jenes (auch für inländische Verfahren geltenden) Konsultationsmechanismus adressiert sind, der zwischen dem Bundesministerium für Justiz und der Wirtschaftskammer Österreich im Rahmen der innerstaatlichen Umsetzung des EU-Rechtshilfeübereinkommens vom 29. Mai 2000 und des Protokolls vom 16. Oktober 2001 zu diesem Übereinkommen vereinbart wurde, zum Gegenstand hat.« Der Rechtssatz zählt nach der Fassung vom 16. Februar 2011 (abgefragt am 20. Dezember 2026, RIS, Fassung zum Datum des Rechtssatzes): Damals war § 116 Abs 3 die Anordnung der Auskunft über Bankkonten und Bankgeschäfte durch die Staatsanwaltschaft auf Grund gerichtlicher Bewilligung, § 116 Abs 4 Z 2 die Angabe des Instituts in Anordnung und Bewilligung (Wortlaut der Z 2 unverändert); ein Kontenregister gab es nicht. Heute steht die damalige Abs 3 in Abs 4 Satz 1, die damalige Abs 4 in Abs 4 Satz 2, und Abs 3 betrifft das Kontenregister. Der Rechtssatz bezieht sich daher auf `anordnungBankauskunft` und `anordnungInhaltGenuegt`; ob er auf die Auskunft aus dem Kontenregister (heute Abs 3) übertragbar ist, sagt er nicht und das Modell rechnet es nicht.

**Modell:** Beide Lesarten stehen nebeneinander: `anordnungInhaltGenuegt` hat die Eingabe angabeEntfaelltNachRechtssatz (ja, wenn die Voraussetzungen des Rechtssatzes vorliegen und man ihm folgt; nein Wortlaut; offen). Die Aufzählung der fehlenden Angaben nach dem Wortlaut allein liefert fehlendeAngaben.

### Wortlaut: „sind verpflichtet“ (Abs 6 Satz 1); Rechtssatz: nicht für ein als Beschuldigte geführtes Institut
**Art:** Einschränkung

**Wortlaut:** § 116 Abs 6 Satz 1 „Kredit- oder Finanzinstitute und ihre Mitarbeiter sind verpflichtet, die Auskünfte zu erteilen sowie die Urkunden und Unterlagen einsehen zu lassen und herauszugeben.“ (NOR40267184)

**Rechtsprechung:** OLG Wien RW0000753 (`ECLI:AT:OLG0009:2013:RW0000753`), 2013: »Eine verfassungskonforme Auslegung des § 116 Abs 6 StPO schließt die in der angeführten Bestimmung geregelte Mitwirkungspflicht durch ein (nach dem VbVG) als Beschuldigte geführtes Kredit- oder Finanzinstitut aus. Die mögliche Anwendung von Zwang widerspricht dem Verbot eines Zwangs zur Selbstbelastung (nemo-tenetur-Prinzip).«

**Modell:** Beide Lesarten stehen nebeneinander: mitwirkungspflicht hat die Eingabe rechtssatzAnwenden (ja Rechtssatz, nein Wortlaut, offen); sie wirkt nur, wenn das Institut als Beschuldigtes geführt wird (`bankauskunft_mitwirkung_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Darüber hinaus nur zulässig‘ (§ 116 Abs 2 Satz 1):** Das Modell liest es so, dass bei der Auskunft über Bankkonten und Bankgeschäfte zu den Voraussetzungen des Abs 1 eine der Z 1 bis 3 hinzukommen muss; fehlt eine der Z 1 bis 3, ist die Auskunft ausgeschlossen (‚nur‘), fehlt Abs 1, sagt der Text nicht ausdrücklich etwas (nicht geregelt). Für die Auskunft aus dem Kontenregister gilt allein Abs 1.
* **Satzbau von Abs 1:** Das Modell liest zwei Alternativen: erstens die Aufklärung einer vorsätzlich begangenen Straftat oder eines Vergehens, das in die Zuständigkeit des Landesgerichts fällt; zweitens die Aufklärung der Voraussetzungen einer Anordnung nach Abs 2 Z 2 in einem Verfahren wegen einer vorsätzlich begangenen Straftat, für die im Hauptverfahren das Landesgericht zuständig wäre. In beiden muss die Auskunft erforderlich erscheinen.
* **‚Soweit‘, ‚solange‘ und ‚kann‘ ohne ‚nur‘ (§ 116 Abs 5 Satz 2, Abs 7 Satz 3):** Wo der Text keine Ausschließlichkeit ausdrückt, ist die Bedingung hinreichend: Fehlt sie, sagt der Satz nichts (‚nicht geregelt‘), er schließt nichts aus. So ist der Aufschub der Zustellung, wenn der Zweck eines Verfahrens nicht gefährdet wäre, nicht ausgeschlossen, sondern nicht geregelt (`aufschubZulaessig`). Ausgeschlossen ist nur, was der Text mit ‚nur‘ oder als Vorbehalt der Anordnung durch eine bestimmte Stelle ausdrückt (Abs 2 Satz 1 ‚nur‘, Abs 3, Abs 4 Satz 1, Abs 7 Satz 2).
* **Rechtssätze zu früheren Fassungen:** Der Rechtssatz RL0000112 stammt aus 2011 und bezieht sich auf die damalige Absatzzählung (siehe die Spannung); RG0000077 (Abs 4 Z 4), RG0000080 und RW0000753 (Abs 6) zählen wie heute.
* **‚Sobald diese der Staatsanwaltschaft bekannt geworden sind‘ (Abs 5 Satz 1):** Das Modell rechnet die Zustellpflicht ab Bekanntwerden; die Frist ist nicht genannt (ohne Zahl).
* **‚Sinngemäß‘ in Abs 7 Satz 3:** § 110 Abs 4 und § 111 Abs 3 sind „anzuwenden“: Das Modell rechnet den Ausschluss aus Beweisgründen (`Beschlagnahme.beschlagnahmeAusBeweisgruendenUnzulaessig`) und den Kostenersatz (`VerwertungVermoegenswerte.kostenersatz`).

## Befunde

* **Zulässigkeit (`bankauskunft_zulaessigkeit_beispiele`):** Die Auskunft aus dem Kontenregister braucht nur Abs 1, die über Bankkonten zusätzlich eine der drei Z des Abs 2; dient die Anordnung allein der Sicherung privatrechtlicher Ansprüche, ist sie unzulässig (RI0100061, `bankauskunftZulaessig`); die Erforderlichkeit setzt einen durch Tatsachen begründeten Tatverdacht voraus, vage Mutmaßungen genügen nicht (RG0000077, `erforderlichkeit`).
* **Anordnung und Bewilligung (`bankauskunft_anordnung_beispiele`):** Das Kontenregister ordnet die Staatsanwaltschaft an, die Bankauskunft die Staatsanwaltschaft mit gerichtlicher Bewilligung; legt die Staatsanwaltschaft die Voraussetzungen nicht dar, ist ihr Antrag zurückzuweisen (RG0000080, `antragZurueckzuweisen`).
* **Zustellung (`bankauskunft_zustellung_beispiele`):** Die Zustellpflicht gilt ab Bekanntwerden, kann aber aufgeschoben werden, solange der Zweck eines Verfahrens gefährdet wäre.
* **Mitwirkung (`bankauskunft_mitwirkung_beispiele`):** Die Mitwirkung betrifft Kredit- und Finanzinstitute und ihre Mitarbeiter; die Lieferung hat in einem allgemein gebräuchlichen Dateiformat zu erfolgen (wie § 115h Abs 1 Satz 2, Brücke `dateiformat_wie_115h`).
* **Rechtsmittel (`rechtsmittel_vernichtung_beispiele`, `vernichtung_116_braucht_abs7`):** Wird einem Einspruch oder einer Beschwerde Folge gegeben, gilt § 89 Abs 4. Das ist nötig, weil § 89 Abs 4 selbst nur für die §§ 134 bis 143 gilt (`Beschluesse.vernichtungAnzuordnen`).

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben, ebenso die Zuständigkeitsfragen (§ 31 Abs 2 bis 4: Landesgericht). Was ‚bestimmte Tatsachen‘ sind, wertet der Aufrufer (Eingaben `ja`/`nein`/`offen`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-05.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 60 Mutanten, 60 gültig, 56 getötet, 4 überlebt, 0 ungültig. Die 4 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig). Kein Satz ohne brechenden Mutanten.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht abgebildet sind innerhalb der Stellen:

* Die Zuständigkeit des Landesgerichts nach § 31 Abs 2 bis 4 und der Begriff der vorsätzlich begangenen Straftat (Eingaben).
* Der Inhalt der Konsultation mit den Fachverbänden, auf die der Rechtssatz RL0000112 verweist.
* Die gesetzliche Bezeichnung der Tat nach Abs 4 Z 1 und die Umschreibung der Gegenstände nach Z 3 im Einzelnen (die Modellierung prüft nur, ob die Angabe enthalten ist).
* Die Strafbarkeit nach dem VbVG und das nemo-tenetur-Prinzip (Rechtssatz RW0000753) über die Eingabe hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 116 StPO, OLG Graz RG0000077, RG0000080, OLG Innsbruck RI0100061, OLG Linz RL0000112, OLG Wien RW0000753 | `bankauskunft_zulaessigkeit_beispiele`, `bankauskunft_anordnung_beispiele`, `bankauskunft_zustellung_beispiele`, `bankauskunft_mitwirkung_beispiele`, `dateiformat_wie_115h`, `rechtsmittel_vernichtung_beispiele`, `vernichtung_116_braucht_abs7`, `durchsuchung_sicherstellung_beispiele`

namespace AustrianLawLean.StPO.Bankauskunft

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Zulässigkeit (Abs 1 und 2) -/

/-- § 116 Abs 1: Die Auskunft aus dem Kontenregister und die Auskunft über Bankkonten und Bankgeschäfte sind zulässig, wenn sie erforderlich erscheinen
    (a) zur Aufklärung einer vorsätzlich begangenen Straftat oder eines Vergehens, das in die Zuständigkeit des Landesgerichts fällt, oder
    (b) zur Aufklärung der Voraussetzungen einer Anordnung nach Abs 2 Z 2 in einem Verfahren wegen einer vorsätzlich begangenen Straftat, für die im Hauptverfahren das Landesgericht zuständig wäre.
    Hinreichende Bedingung; fehlt sie, sagt Abs 1 allein nichts (`nichtGeregelt`, kein „nur“).
    * @key p116/abs1 -/
def grundVorhanden (vorsaetzlicheStraftatOderLandesgerichtsvergehen aufklaerungDerVoraussetzungenNachAbs2Z2InVorsaetzlichemLandesgerichtsverfahren : Bool) (erforderlichScheint : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (vorsaetzlicheStraftatOderLandesgerichtsvergehen || aufklaerungDerVoraussetzungenNachAbs2Z2InVorsaetzlichemLandesgerichtsverfahren)) erforderlichScheint

/-- Die Erforderlichkeit der Auskunft nach Abs 4 Z 4 setzt einen durch entsprechende Tatsachen begründeten Tatverdacht voraus; vage Mutmaßungen genügen nicht (RG0000077): Beide Wertungen müssen `ja` sein (Kleene-„und“). -/
def erforderlichkeit (erforderlichScheint tatverdachtDurchTatsachenBegruendet : Wertung) : Wertung := Wertung.und erforderlichScheint tatverdachtDurchTatsachenBegruendet

/-- § 116 Abs 2 Satz 1 mit Z 1 bis 3: Auskunft über Bankkonten und Bankgeschäfte ist darüber hinaus nur zulässig, wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass entweder (Z 1) Unterlagen über die Geschäftsverbindung oder damit zusammenhängende Transaktionen sichergestellt werden können, soweit zur Aufklärung der Straftat erforderlich, oder (Z 2) Vermögenswerte zur Sicherung der Konfiskation, des Verfalls, des erweiterten Verfalls, der Einziehung oder einer anderen gesetzlich
    vorgesehenen vermögensrechtlichen Anordnung sichergestellt werden können, oder (Z 3) eine mit der Straftat im Zusammenhang stehende Transaktion über die Geschäftsverbindung abgewickelt werde. Eines von dreien genügt (Kleene-„oder“).
    * @key p116/abs2/satz1
    * @key p116/abs2/z1
    * @key p116/abs2/z2
    * @key p116/abs2/z3 -/
def zusaetzlicheVoraussetzung (z1 z2 z3 : Wertung) : Wertung := Wertung.oder z1 (Wertung.oder z2 z3)

/-- Die Art der Auskunft. -/
inductive Auskunftsart where
  | kontenregister
  | bankkontenUndBankgeschaefte
  deriving DecidableEq, Repr

/-- Zulässigkeit der Auskunft nach Abs 1 und 2: Kontenregister allein nach Abs 1 (hinreichende Bedingung: erfüllt `besteht`, nicht erfüllt `nichtGeregelt`); Bankkonten und Bankgeschäfte zusätzlich nach Abs 2 („nur“: fehlt die zusätzliche Voraussetzung, `ausgeschlossen`). Dient die Anordnung allein der Sicherung privatrechtlicher Ansprüche, ist sie nach RI0100061 unzulässig (`ausgeschlossen`; nicht im Gesetzestext); ist das offen, bleibt auch eine sonst erfüllte Zulässigkeit `offen` (`Beschlagnahme.verwertungErgebnis`).
    * @key p116/abs1
    * @key p116/abs2/satz1 -/
def bankauskunftZulaessig (art : Auskunftsart) (grund zusaetzlich ausschliesslichPrivatrechtlicheSicherung : Wertung) : Ausgang :=
  let nachGesetz : Ausgang :=
    match art with
    | .kontenregister => vonWertungHinreichend grund
    | .bankkontenUndBankgeschaefte => if zusaetzlich = .nein then .ausgeschlossen else vonWertungHinreichend (Wertung.und grund zusaetzlich)
  AustrianLawLean.StPO.Beschlagnahme.verwertungErgebnis nachGesetz (vonWertungVerbot ausschliesslichPrivatrechtlicheSicherung)

/-- Beispiele zur Zulässigkeit: Kontenregister braucht nur Abs 1; Bankkonten brauchen zusätzlich eine der drei Z (fehlt sie, `ausgeschlossen`, auch wenn Abs 1 offen ist); privatrechtliche Sicherung allein schließt aus, ist sie offen, wird auch die erfüllte Zulässigkeit `offen`; die Erforderlichkeit setzt Tatverdacht aus Tatsachen voraus. -/
theorem bankauskunft_zulaessigkeit_beispiele :
    grundVorhanden true false .ja = .ja ∧ grundVorhanden false true .ja = .ja ∧ grundVorhanden false false .ja = .nein ∧ grundVorhanden true false .nein = .nein ∧
    grundVorhanden true false .offen = .offen ∧
    erforderlichkeit .ja .ja = .ja ∧ erforderlichkeit .ja .nein = .nein ∧ erforderlichkeit .ja .offen = .offen ∧
    zusaetzlicheVoraussetzung .nein .nein .nein = .nein ∧ zusaetzlicheVoraussetzung .nein .ja .nein = .ja ∧ zusaetzlicheVoraussetzung .nein .nein .offen = .offen ∧
    bankauskunftZulaessig .kontenregister .ja .nein .nein = .besteht ∧ bankauskunftZulaessig .kontenregister .nein .ja .nein = .nichtGeregelt ∧
    bankauskunftZulaessig .bankkontenUndBankgeschaefte .ja .ja .nein = .besteht ∧ bankauskunftZulaessig .bankkontenUndBankgeschaefte .ja .nein .nein = .ausgeschlossen ∧
    bankauskunftZulaessig .bankkontenUndBankgeschaefte .nein .ja .nein = .nichtGeregelt ∧ bankauskunftZulaessig .bankkontenUndBankgeschaefte .ja .offen .nein = .offen ∧
    bankauskunftZulaessig .kontenregister .ja .nein .ja = .ausgeschlossen ∧ bankauskunftZulaessig .bankkontenUndBankgeschaefte .ja .ja .ja = .ausgeschlossen ∧
    bankauskunftZulaessig .kontenregister .ja .ja .offen = .offen ∧ bankauskunftZulaessig .bankkontenUndBankgeschaefte .ja .ja .offen = .offen ∧
    bankauskunftZulaessig .kontenregister .nein .ja .offen = .nichtGeregelt ∧ bankauskunftZulaessig .bankkontenUndBankgeschaefte .ja .nein .offen = .ausgeschlossen ∧
    bankauskunftZulaessig .bankkontenUndBankgeschaefte .offen .ja .nein = .offen ∧ bankauskunftZulaessig .bankkontenUndBankgeschaefte .offen .nein .nein = .ausgeschlossen := by
  decide

/-! ## Anordnung und Bewilligung (Abs 3 und 4) -/

/-- § 116 Abs 3: Auskunft aus dem Kontenregister ist von der Staatsanwaltschaft anzuordnen (§ 102 Abs 2): Die Anordnung durch eine andere Stelle ist `ausgeschlossen`; durch die Staatsanwaltschaft sagt der Absatz nichts weiter (`nichtGeregelt`).
    * @key p116/abs3 -/
def anordnungKontenregister (anordnendeStelle : Stelle) : Ausgang := vonWertungNotwendig (Wertung.ofBool (decide (anordnendeStelle = .staatsanwaltschaft)))

/-- § 116 Abs 4 Satz 1: Auskunft über Bankkonten und Bankgeschäfte ist durch die Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung anzuordnen: Beides ist notwendig (`ausgeschlossen`, wenn eines fehlt; sonst `nichtGeregelt`).
    * @key p116/abs4/satz1 -/
def anordnungBankauskunft (anordnendeStelle : Stelle) (gerichtlicheBewilligung : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.und (Wertung.ofBool (decide (anordnendeStelle = .staatsanwaltschaft))) (Wertung.ofBool gerichtlicheBewilligung))

/-- Was Anordnung und Bewilligung enthalten (Abs 4 Satz 2, Z 1 bis 5). -/
structure Anordnungsinhalt where
  verfahrenUndTatMitGesetzlicherBezeichnung : Bool
  kreditOderFinanzinstitut : Bool
  umschreibungDerGegenstaende : Bool
  tatsachenFuerErforderlichkeitUndVerhaeltnismaessigkeit : Bool
  zeitraum : Bool
  deriving DecidableEq, Repr

/-- § 116 Abs 4 Satz 2 mit Z 1 bis 5: Anordnung und Bewilligung haben zu enthalten: (Z 1) die Bezeichnung des Verfahrens und der Tat samt gesetzlicher Bezeichnung, (Z 2) das Kredit- oder Finanzinstitut, (Z 3) die Umschreibung der sicherzustellenden Gegenstände, Urkunden (Unterlagen) oder Vermögenswerte, (Z 4) die Tatsachen, aus denen sich die Erforderlichkeit und Verhältnismäßigkeit (§ 5) ergibt, (Z 5) im Fall einer Anordnung nach Abs 2 Z 3 den von ihr umfassten Zeitraum. Die Liste enthält die Nummern der fehlenden Angaben nach dem Wortlaut.
    * @key p116/abs4/satz2
    * @key p116/abs4/z1
    * @key p116/abs4/z2
    * @key p116/abs4/z3
    * @key p116/abs4/z4
    * @key p116/abs4/z5 -/
def fehlendeAngaben (i : Anordnungsinhalt) (anordnungNachAbs2Z3 : Bool) : List Nat :=
  (if i.verfahrenUndTatMitGesetzlicherBezeichnung then [] else [1]) ++ (if i.kreditOderFinanzinstitut then [] else [2]) ++ (if i.umschreibungDerGegenstaende then [] else [3]) ++
  (if i.tatsachenFuerErforderlichkeitUndVerhaeltnismaessigkeit then [] else [4]) ++ (if anordnungNachAbs2Z3 && !i.zeitraum then [5] else [])

/-- Genügt der Inhalt? Nach dem Wortlaut sind alle Angaben nötig. **Lesart (Spannung):** Nach RL0000112 entfällt die Angabe des Instituts (Z 2) bei Auskünften über äußere Kontodaten, die über die Fachverbände an alle oder mehrere Institute gerichtet sind (`angabeEntfaelltNachRechtssatz` `ja`).
    * @key p116/abs4/satz2
    * @key p116/abs4/z2 -/
def anordnungInhaltGenuegt (i : Anordnungsinhalt) (anordnungNachAbs2Z3 : Bool) (angabeEntfaelltNachRechtssatz : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (fehlendeAngaben { i with kreditOderFinanzinstitut := true } anordnungNachAbs2Z3 = [])))
    (Wertung.oder (Wertung.ofBool i.kreditOderFinanzinstitut) angabeEntfaelltNachRechtssatz)

/-- Legt die Staatsanwaltschaft die gesetzlichen Voraussetzungen des Zwangsmittels nicht dar, ist ihr Antrag auf gerichtliche Bewilligung zurückzuweisen (RG0000080, nicht im Gesetzestext): Nicht dargelegt `besteht`; dargelegt sagt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p116/abs4/satz1 -/
def antragZurueckzuweisen (voraussetzungenDargelegt : Wertung) : Ausgang := vonWertungHinreichend (Wertung.nicht voraussetzungenDargelegt)

/-- Beispiele zu Anordnung und Bewilligung: Wer anordnet; vollständiger Inhalt, fehlende Angaben, das Institut bei Fachverbandsanfragen nach dem Rechtssatz, der Zeitraum nur bei Abs 2 Z 3; Zurückweisung bei fehlender Darlegung. -/
theorem bankauskunft_anordnung_beispiele :
    anordnungKontenregister .staatsanwaltschaft = .nichtGeregelt ∧ anordnungKontenregister .gericht = .ausgeschlossen ∧ anordnungKontenregister .kriminalpolizei = .ausgeschlossen ∧
    anordnungBankauskunft .staatsanwaltschaft true = .nichtGeregelt ∧ anordnungBankauskunft .staatsanwaltschaft false = .ausgeschlossen ∧ anordnungBankauskunft .gericht true = .ausgeschlossen ∧
    fehlendeAngaben ⟨true, true, true, true, false⟩ false = [] ∧ fehlendeAngaben ⟨true, true, true, true, false⟩ true = [5] ∧ fehlendeAngaben ⟨true, true, true, true, true⟩ true = [] ∧
    fehlendeAngaben ⟨false, false, false, false, false⟩ true = [1, 2, 3, 4, 5] ∧ fehlendeAngaben ⟨true, false, true, true, true⟩ false = [2] ∧
    anordnungInhaltGenuegt ⟨true, true, true, true, false⟩ false .nein = .ja ∧ anordnungInhaltGenuegt ⟨true, false, true, true, false⟩ false .nein = .nein ∧
    anordnungInhaltGenuegt ⟨true, false, true, true, false⟩ false .ja = .ja ∧ anordnungInhaltGenuegt ⟨true, false, true, true, false⟩ false .offen = .offen ∧
    anordnungInhaltGenuegt ⟨true, false, false, true, false⟩ false .ja = .nein ∧ anordnungInhaltGenuegt ⟨true, true, true, true, false⟩ true .ja = .nein ∧
    antragZurueckzuweisen .nein = .besteht ∧ antragZurueckzuweisen .ja = .nichtGeregelt ∧ antragZurueckzuweisen .offen = .offen := by
  decide

/-! ## Zustellung (Abs 5) -/

/-- § 116 Abs 5 Satz 1: Die Anordnung und die Bewilligung sind dem Beschuldigten und den aus der Geschäftsverbindung Verfügungsberechtigten zuzustellen, sobald diese der Staatsanwaltschaft bekannt geworden sind; Satz 2: Die Zustellung kann aufgeschoben werden, solange durch sie der Zweck dieses oder eines anderen Verfahrens gefährdet wäre. Die Pflicht besteht, wenn die Person bekannt ist und nicht aufgeschoben wird (`besteht`); sonst sagt § 116 Abs 5 nichts über die Pflicht (`nichtGeregelt`).
    * @key p116/abs5/satz1 -/
def zustellungspflicht (personBekanntGeworden aufgeschoben : Bool) : Ausgang := if personBekanntGeworden && !aufgeschoben then .besteht else .nichtGeregelt

/-- § 116 Abs 5 Satz 2: Der Aufschub ist zulässig, solange die Zustellung den Zweck dieses oder eines anderen Verfahrens gefährden würde (`besteht`); besteht keine Gefährdung, sagt der Satz nichts (`nichtGeregelt`, kein „nur“; ein Aufschub ohne Gefährdung ist nicht ausdrücklich ausgeschlossen); offen bleibt offen.
    * @key p116/abs5/satz2 -/
def aufschubZulaessig (zweckGefaehrdet : Wertung) : Ausgang := vonWertungHinreichend zweckGefaehrdet

/-- Beispiele zur Zustellung. -/
theorem bankauskunft_zustellung_beispiele :
    zustellungspflicht true false = .besteht ∧ zustellungspflicht true true = .nichtGeregelt ∧ zustellungspflicht false false = .nichtGeregelt ∧
    aufschubZulaessig .ja = .besteht ∧ aufschubZulaessig .nein = .nichtGeregelt ∧ aufschubZulaessig .offen = .offen := by
  decide

/-! ## Mitwirkung der Kredit- und Finanzinstitute (Abs 6) -/

/-- § 116 Abs 6 Satz 1: Kredit- oder Finanzinstitute und ihre Mitarbeiter sind verpflichtet, die Auskünfte zu erteilen sowie die Urkunden und Unterlagen einsehen zu lassen und herauszugeben (`besteht`). **Lesart (Spannung):** Nach RW0000753 gilt das nicht für ein als Beschuldigte geführtes Institut (`rechtssatzAnwenden` `ja`, `ausgeschlossen`); nach dem Wortlaut gilt es auch dort.
    * @key p116/abs6/satz1 -/
def mitwirkungspflicht (institutAlsBeschuldigteGefuehrt : Bool) (rechtssatzAnwenden : Wertung) : Ausgang :=
  if institutAlsBeschuldigteGefuehrt then vonWertungAusloesend (Wertung.nicht rechtssatzAnwenden) else .besteht

/-- Woran die Lieferung nach Abs 6 Satz 2 scheitert. -/
inductive Lieferungsmangel where
  | datentraeger
  | dateiformat
  | struktur
  | weiterverarbeitung
  deriving DecidableEq, Repr

/-- § 116 Abs 6 Satz 2: Die Lieferung hat auf einem elektronischen Datenträger in einem allgemein gebräuchlichen Dateiformat in strukturierter Form so zu erfolgen, dass die Daten elektronisch weiterverarbeitet werden können. Jede fehlende Eigenschaft ist ein Mangel (Ordnungsvorschrift, der Text nennt keine Rechtsfolge: das Modell zählt nur auf).
    * @key p116/abs6/satz2 -/
def lieferungsmaengel (aufElektronischemDatentraeger allgemeinGebraeuchlichesDateiformat strukturiert weiterverarbeitbar : Bool) : List Lieferungsmangel :=
  (if aufElektronischemDatentraeger then [] else [.datentraeger]) ++ (if allgemeinGebraeuchlichesDateiformat then [] else [.dateiformat]) ++
  (if strukturiert then [] else [.struktur]) ++ (if weiterverarbeitbar then [] else [.weiterverarbeitung])

/-- Brücke zu § 115h Abs 1 Satz 2: Die Anforderungen an das Ergebnis der Datenaufbereitung (allgemein gebräuchliches Dateiformat, strukturiert, weiterverarbeitbar) sind dieselben drei wie hier; § 116 Abs 6 Satz 2 verlangt zusätzlich einen elektronischen Datenträger. -/
theorem dateiformat_wie_115h (a : AustrianLawLean.StPO.AufbereitungAuswertungDaten.Aufbereitung) :
    lieferungsmaengel true a.ergebnisInAllgemeinGebraeuchlichemDateiformat a.ergebnisStrukturiert a.ergebnisElektronischWeiterverarbeitbar = [] ↔
      (a.ergebnisInAllgemeinGebraeuchlichemDateiformat = true ∧ a.ergebnisStrukturiert = true ∧ a.ergebnisElektronischWeiterverarbeitbar = true) := by
  cases h1 : a.ergebnisInAllgemeinGebraeuchlichemDateiformat <;> cases h2 : a.ergebnisStrukturiert <;> cases h3 : a.ergebnisElektronischWeiterverarbeitbar <;> simp [lieferungsmaengel]

/-- Woran die gesonderte Anordnung nach Abs 6 Satz 3 scheitert. -/
inductive GesonderteAnordnungMangel where
  | gesonderteAnordnungFehlt
  | bewilligungNichtAngefuehrt
  deriving DecidableEq, Repr

/-- § 116 Abs 6 Satz 3: Die Verpflichtung nach dem ersten Satz und ihren Umfang sowie die Verpflichtung, mit der Anordnung und Bewilligung verbundene Tatsachen und Vorgänge gegenüber Dritten geheim zu halten, hat die Staatsanwaltschaft dem Institut mit gesonderter Anordnung aufzutragen; diese hat die gerichtliche Bewilligung anzuführen. Fehlt die gesonderte Anordnung oder die Angabe der Bewilligung, ist das ein Mangel (Ordnungsvorschrift ohne genannte Rechtsfolge).
    * @key p116/abs6/satz3 -/
def gesonderteAnordnungMaengel (gesondertAufgetragen fuehrtBewilligungAn : Bool) : List GesonderteAnordnungMangel :=
  if gesondertAufgetragen then (if fuehrtBewilligungAn then [] else [.bewilligungNichtAngefuehrt]) else [.gesonderteAnordnungFehlt]

/-- § 116 Abs 6 Satz 4: Die rechtliche Zulässigkeit der Auskunftserteilung und Mitwirkung gründet auf der gerichtlichen Bewilligung: Liegt sie vor, ist die Auskunftserteilung rechtlich zulässig (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p116/abs6/satz4 -/
def rechtlicheZulaessigkeit (gerichtlicheBewilligungVorhanden : Bool) : Ausgang := if gerichtlicheBewilligungVorhanden then .besteht else .nichtGeregelt

/-- Beispiele zur Mitwirkung: Die Pflicht besteht; für ein als Beschuldigte geführtes Institut je nach Lesart; Lieferung; gesonderte Anordnung; Zulässigkeit. -/
theorem bankauskunft_mitwirkung_beispiele :
    mitwirkungspflicht false .nein = .besteht ∧ mitwirkungspflicht false .ja = .besteht ∧ mitwirkungspflicht true .nein = .besteht ∧ mitwirkungspflicht true .ja = .ausgeschlossen ∧
    mitwirkungspflicht true .offen = .offen ∧
    lieferungsmaengel true true true true = [] ∧ lieferungsmaengel false true true true = [.datentraeger] ∧ lieferungsmaengel true false true true = [.dateiformat] ∧
    lieferungsmaengel true true false true = [.struktur] ∧ lieferungsmaengel true true true false = [.weiterverarbeitung] ∧
    lieferungsmaengel false false false false = [.datentraeger, .dateiformat, .struktur, .weiterverarbeitung] ∧
    gesonderteAnordnungMaengel true true = [] ∧ gesonderteAnordnungMaengel true false = [.bewilligungNichtAngefuehrt] ∧ gesonderteAnordnungMaengel false true = [.gesonderteAnordnungFehlt] ∧
    rechtlicheZulaessigkeit true = .besteht ∧ rechtlicheZulaessigkeit false = .nichtGeregelt := by
  decide

/-! ## Rechtsmittel, Durchsuchung und Sicherstellung (Abs 7) -/

/-- § 116 Abs 7 Satz 1: Wird einem Einspruch wegen Rechtsverletzung oder einer Beschwerde Folge gegeben, so gilt § 89 Abs 4: Mit der Stattgabe ist zugleich anzuordnen, dass alle durch die Auskunft gewonnenen Ergebnisse zu vernichten sind (`besteht`); ohne Stattgabe sagt der Satz nichts (`nichtGeregelt`).
    * @key p116/abs7/satz1 -/
def vernichtungNachStattgabe (einspruchOderBeschwerdeStattgegeben : Bool) : Ausgang := if einspruchOderBeschwerdeStattgegeben then .besteht else .nichtGeregelt

/-- Beispiele zum Rechtsmittel: Die Vernichtung folgt der Stattgabe; die Brücke zu § 89 Abs 4 (`Beschluesse.vernichtungAnzuordnen`) zeigt, dass § 89 Abs 4 für sich § 116 nicht erfasst (§ 116 liegt nicht in den §§ 134 bis 143). -/
theorem rechtsmittel_vernichtung_beispiele :
    vernichtungNachStattgabe true = .besteht ∧ vernichtungNachStattgabe false = .nichtGeregelt := by
  decide

/-- Brücke zu § 89 Abs 4: Allein nach § 89 Abs 4 gibt es für eine Maßnahme nach § 116 keine Pflicht zur Vernichtung; sie folgt erst aus § 116 Abs 7 Satz 1. -/
theorem vernichtung_116_braucht_abs7 :
    AustrianLawLean.StPO.Beschluesse.vernichtungAnzuordnen true 116 = .nichtGeregelt ∧ vernichtungNachStattgabe true = .besteht := by
  decide

/-- § 116 Abs 7 Satz 2: Eine Durchsuchung des Kredit- oder Finanzinstituts bedarf stets einer Anordnung der Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung: Beides ist notwendig (`ausgeschlossen`, wenn eines fehlt; sonst `nichtGeregelt`); „stets“: auch bei Gefahr im Verzug.
    * @key p116/abs7/satz2 -/
def durchsuchungDesInstituts (anordnungDerStaatsanwaltschaft gerichtlicheBewilligung : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.und (Wertung.ofBool anordnungDerStaatsanwaltschaft) (Wertung.ofBool gerichtlicheBewilligung))

/-- § 116 Abs 7 Satz 3: §§ 110 Abs 4 und 111 Abs 3 sind anzuwenden: Die Sicherstellung der Unterlagen ist aus Beweisgründen unzulässig, soweit und sobald der Beweiszweck durch Kopien oder Aufnahmen erfüllt werden kann und die Originale nicht in der Hauptverhandlung in Augenschein zu nehmen sein werden (`Beschlagnahme.beschlagnahmeAusBeweisgruendenUnzulaessig`, § 110 Abs 4); die Kosten sind zu ersetzen, soweit sie angemessen und ortsüblich sind (`VerwertungVermoegenswerte.kostenersatz`, § 111 Abs 3).
    * @key p116/abs7/satz3 -/
def sicherstellungVonUnterlagen (beweiszweckDurchKopienErfuellbar originaleInAugenscheinZuNehmen : Wertung) : Ausgang :=
  AustrianLawLean.StPO.Beschlagnahme.beschlagnahmeAusBeweisgruendenUnzulaessig true beweiszweckDurchKopienErfuellbar originaleInAugenscheinZuNehmen

/-- Der Kostenersatz bei der Sicherstellung nach § 111 Abs 3: `VerwertungVermoegenswerte.kostenersatz`. -/
def kostenersatzBeiSicherstellung (angemessenUndOrtsueblich : Wertung) : Ausgang :=
  AustrianLawLean.StPO.VerwertungVermoegenswerte.kostenersatz angemessenUndOrtsueblich

/-- Beispiele zu Durchsuchung und Sicherstellung. -/
theorem durchsuchung_sicherstellung_beispiele :
    durchsuchungDesInstituts true true = .nichtGeregelt ∧ durchsuchungDesInstituts true false = .ausgeschlossen ∧ durchsuchungDesInstituts false true = .ausgeschlossen ∧
    sicherstellungVonUnterlagen .ja .nein = .ausgeschlossen ∧ sicherstellungVonUnterlagen .ja .ja = .nichtGeregelt ∧ sicherstellungVonUnterlagen .nein .nein = .nichtGeregelt ∧
    kostenersatzBeiSicherstellung .ja = .besteht ∧ kostenersatzBeiSicherstellung .nein = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.Bankauskunft
