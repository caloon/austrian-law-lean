import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Verbandsklage: Unterlassungsanspruch und Klageberechtigung (§§ 28, 28a, 29, 30 KSchG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`): § 28 (`NOR40045313`), § 28a (`NOR40279533`), § 29 (`NOR40263850`), § 30 (`NOR12039284`).

Zitate:
* **§ 28 KSchG:**
  * § 28 Abs 1 Satz 1: „Wer im geschäftlichen Verkehr in Allgemeinen Geschäftsbedingungen, die er von ihm geschlossenen Verträgen zugrunde legt, oder in hiebei verwendeten Formblättern für Verträge Bedingungen vorsieht, die gegen ein gesetzliches Verbot oder gegen die guten Sitten verstoßen, oder wer solche Bedingungen für den geschäftlichen Verkehr empfiehlt, kann auf Unterlassung geklagt werden.“
  * § 28 Abs 1 Satz 2: „Dieses Verbot schließt auch das Verbot ein, sich auf eine solche Bedingung zu berufen, soweit sie unzulässigerweise vereinbart worden ist.“
  * § 28 Abs 2: „Die Gefahr einer Verwendung und Empfehlung derartiger Bedingungen besteht nicht mehr, wenn der Unternehmer nach Abmahnung durch eine gemäß § 29 klageberechtigte Einrichtung binnen angemessener Frist eine mit angemessener Konventionalstrafe (§ 1336 ABGB) besicherte Unterlassungserklärung abgibt.“
  * § 28 Abs 3: „Wer Allgemeine Geschäftsbedingungen oder Formblätter für Verträge verwendet oder empfiehlt, hat diese einer nach § 29 klagebefugten Einrichtung auf deren Verlangen binnen vier Wochen auszufolgen, sofern die Einrichtung glaubhaft macht, dass die Kenntnis der Geschäftsbedingungen oder Formblätter zur Wahrnehmung der Interessen der Verbraucher erforderlich ist.“
* **§ 28a KSchG:**
  * § 28a Abs 1: „Wer im geschäftlichen Verkehr mit Verbrauchern im Zusammenhang mit Haustürgeschäften, außerhalb von Geschäftsräumen geschlossenen Verträgen, den allgemeinen Informationspflichten des Unternehmers (§ 5a), Verbraucherkreditverhältnissen, Pauschalreiseverträgen und Verträgen über die Vermittlung verbundener Reiseleistungen, Teilzeitnutzungsrechtsverhältnissen, Abschlüssen im Fernabsatz, der Vereinbarung von missbräuchlichen Vertragsklauseln, der Gewährleistung oder Garantie beim Kauf oder bei der Herstellung beweglicher körperlicher Sachen sowie bei der Bereitstellung digitaler Leistungen, der Forderung von Telefonkosten (§ 6b) oder zusätzlichen Zahlungen (§ 6c), der Leistungsfrist (§ 7a), dem Gefahrenübergang (§ 7b) oder dem Verzug (§§ 7c und 7d), im Zusammenhang mit Diensten der Informationsgesellschaft im elektronischen Geschäftsverkehr, Wertpapierdienstleistungen, Dienstleistungen der Vermögensverwaltung, Zahlungsdiensten, Schwarmfinanzierungsdienstleistungen, der Herstellung und dem Vertrieb eines Paneuropäischen Privaten Pensionsproduktes (PEPP), der Ausgabe von E-Geld oder Verbraucherzahlungskonten gegen ein gesetzliches Gebot oder Verbot verstößt, im Zusammenhang mit der alternativen Streitbeilegung (§ 19 AStG) oder der Offenlegung von Nachhaltigkeitsinformationen nach der Verordnung (EU) Nr. 2019/2088 Informationspflichten verletzt oder gegen ein gesetzliches Gebot oder Verbot auf Grund der Richtlinie 2006/123/EG über Dienstleistungen im Binnenmarkt, ABl. Nr. L 376 vom 27. 12. 2006, S. 36, bei der Erbringung von Dienstleistungen im Binnenmarkt verstößt und dadurch jeweils die allgemeinen Interessen der Verbraucher beeinträchtigt, kann unbeschadet des § 28 Abs. 1 auf Unterlassung geklagt werden.“
  * § 28a Abs 1a: „Abs. 1 ist auch anzuwenden, wenn ein Unternehmer im geschäftlichen Verkehr mit Verbrauchern im Zusammenhang mit Heimverträgen gegen ein gesetzliches Gebot oder Verbot verstößt und dadurch die allgemeinen Interessen der Verbraucher beeinträchtigt.“
  * § 28a Abs 2: „§ 28 Abs. 2 ist anzuwenden.“
* **§ 29 KSchG:**
  * § 29 Abs 1: „Der Anspruch kann von der Wirtschaftskammer Österreich, der Bundesarbeitskammer, dem Österreichischen Landarbeiterkammertag, der Präsidentenkonferenz der Landwirtschaftskammern Österreichs, dem Österreichischen Gewerkschaftsbund, dem Verein für Konsumenteninformation und dem Österreichischen Seniorenrat geltend gemacht werden.“
  * § 29 Abs 2: „Liegt der Ursprung des Verstoßes (§§ 28 Abs. 1 und 28a Abs. 1) in Österreich, so kann der Anspruch auch von den von der Kommission gemäß Art. 5 der Richtlinie 2020/1828/EU über Verbandsklagen zum Schutz der Kollektivinteressen der Verbraucher und zur Aufhebung der Richtlinie 2009/22/EG, ABl. Nr. L 409 vom 4. Dezember 2020 S. 1, veröffentlichten Stellen und Organisationen eines anderen Mitgliedstaates der Europäischen Union geltend gemacht werden, sofern deren Satzungszweck die Klagsführung rechtfertigt und die von dieser Einrichtung geschützten Interessen in diesem Mitgliedstaat beeinträchtigt werden.“
  * § 29 Abs 3: „Die Veröffentlichung ist bei Klagseinbringung nachzuweisen.“
* **§ 30 KSchG:**
  * § 30 Abs 1: „Die §§ 24, 25 Abs. 3 bis 7 und 26 des Bundesgesetzes gegen den unlauteren Wettbewerb 1984 gelten sinngemäß.“
  * § 30 Abs 2: „Der § 7 Abs. 2 erster Satz und der § 8 Abs. 2 JN sind nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modul bildet den Anspruch auf Unterlassung als Prüfung mit ehrlichen Ausgängen ab (`Wertung`: ja, nein, offen): den Tatbestand des § 28 Abs 1, den Wegfall
der Gefahr nach § 28 Abs 2 (auch für § 28a, dessen Abs 2 darauf verweist), die Pflicht zur Ausfolgung der Geschäftsbedingungen nach § 28 Abs 3, den
Katalog des § 28a und die Klageberechtigung nach § 29. Ob eine Klausel gesetz- oder sittenwidrig ist, ist Eingabe: die Klauselkontrolle selbst steht in
`KSchG.Klauseln`, die Heimverträge in `KSchG.Heimvertrag`, die Information nach § 5a in `KSchG.Informationspflichten`.

## Rechtsprechung

Abfragen am 15. 12. 2026 (`tools/paket_vorbereiten.py`, RIS Justiz, mit Text, je Paragraph die ersten zehn Treffer): § 28 (86 Treffer), § 28a (17), § 29 (13), § 30 (10).
VwGH und VfGH: nicht abgefragt. Jeder Rechtssatz der Abfragen wurde gelesen.

**Im Modell abgebildet:**
* **OGH RS0111637** (`ECLI:AT:OGH0002:1999:RS0111637`): »Nur durch vollständige Unterwerfung unter den Anspruch einer gemäß § 29 KSchG klageberechtigten Einrichtung kann die Wiederholungsgefahr beseitigt werden.«
  Das Modell führt das als `vollstaendigeUnterwerfung`; fehlt sie feststehend, besteht die Gefahr fort (`nicht_vollstaendig_besteht_fort`).
* **OGH RS0128187** (`ECLI:AT:OGH0002:2012:RS0128187`): »liegt auch dann keine vollständige Unterwerfung unter den Anspruch einer gemäß § 29 KSchG klageberechtigten Einrichtung vor, die die Wiederholungsgefahr beseitigt«
  (wenn der Unterlassungserklärung Ersatzklauseln beigefügt sind, die nicht sinngleich sind). Das Modell: `ersatzklauseln_nicht_sinngleich`.
* **OGH RS0124304** (`ECLI:AT:OGH0002:2008:RS0124304`): »Eine bloße Änderung der Geschäftsbedingungen, die zudem keine Gewähr dafür bietet, dass sich das Unternehmen nicht für bereits bestehende Verträge auf eine frühere Fassung beruft, reicht keinesfalls aus, um die Wiederholungsgefahr zu beseitigen.«
  Das Modell: `aenderung_ohne_erklaerung`.
* **OGH RS0037660** (`ECLI:AT:OGH0002:1994:RS0037660`): »Der Unterlassungsanspruch wird durch zwei Elemente konkretisiert: Eine Unterlassungspflicht und die Gefahr, dass dieser Unterlassungspflicht zuwidergehandelt wird.«
  Das Modell verlangt beides (`anspruch_braucht_gefahr`).
* **OGH RS0121943** (`ECLI:AT:OGH0002:2007:RS0121943`): »Der Einwand, eine gesetzwidrige Klausel werde in der Praxis anders gehandhabt, ist im Verbandsprozess unerheblich.«
  Das Modell: `praxis_unerheblich`.
* **OGH RS0123499** (`ECLI:AT:OGH0002:2008:RS0123499`): »eine Orientierung an § 305 BGB (ehemals § 1 AGBG) für angezeigt erachtet«; ferner »eine Differenzierung zwischen diesen und Allgemeinen Geschäftsbedingungen ist auch entbehrlich«.
  Das Modell führt Geschäftsbedingungen und Formblätter in einem Merkmal (`agbOderFormblatt`).
* **OGH RS0016590** (`ECLI:AT:OGH0002:1994:RS0016590`): »und danach ist zu prüfen, ob ein Verstoß gegen ein gesetzliches Verbot oder gegen die guten Sitten vorliegt«, nachdem die Klausel im kundenfeindlichsten Sinn ausgelegt wurde.
  Die Auslegung steht vor dem Modell: `verstossGegenVerbotOderSitten` ist das Ergebnis dieser Prüfung (Eingabe).
* **OGH RS0131383** (`ECLI:AT:OGH0002:2017:RS0131383`): »in den einzelnen in dieser Bestimmung taxativ aufgezählten Schutzbereichen«. Das Modell: `Bereich.ausserhalbKatalog` ergibt nein (`ausserhalb_katalog_nein`).
* **OGH RS0121961** (`ECLI:AT:OGH0002:2007:RS0121961`): »Die beanstandete Verhaltensweise muss für eine Vielzahl von Verträgen oder außervertraglichen Rechtsverhältnissen von Bedeutung sein«.
  Das ist der Maßstab der Wertung `beeintraechtigtAllgemeineInteressen`.
* **OGH RS0134538** (`ECLI:AT:OGH0002:2023:RS0134538`): »Dafür ist nicht erforderlich, dass ein Abschluss eines Verbrauchervertrags bereits erfolgt ist«. Das Modell hat kein Merkmal „Vertrag geschlossen“.
* **OGH RS0127686** (`ECLI:AT:OGH0002:2012:RS0127686`): »wie bei den in § 29 Abs 2 KSchG angeführten Verbänden anderer Mitgliedstaaten durch den (statutarischen) Zweck des Klägers bedarf es nicht.«
  Das Modell: `inland_immer_klageberechtigt`.

**Gelesen, im Modell nicht abgebildet (Einordnung):**
* **OGH RS0127687** (`ECLI:AT:OGH0002:2012:RS0127687`): »Der Unterlassungsanspruch nach § 28 KSchG steht jedem Verband als eigener materiell-rechtlicher Anspruch zu.« Prozessuale Einordnung des Anspruchs; das Modell prüft die Klageberechtigung je Einrichtung.
* **OGH RS0110990** (`ECLI:AT:OGH0002:1998:RS0110990`): »Die §§ 28, 29 KSchG begründen einen materiellrechtlichen Anspruch auf Unterlassung der Verwendung von gesetzwidrigen oder sittenwidrigen Bestimmungen«. Bestätigt den Wortlaut.
* **OGH RS0126158** (`ECLI:AT:OGH0002:2010:RS0126158`): »auf das Verständnis des für die jeweilige Vertragsart typischen Durchschnittskunden abzustellen«. Maßstab der Klauselauslegung, vor dem Modell.
* **OGH RS0131601** (`ECLI:AT:OGH0002:2017:RS0131601`): »Dient ein Satz bloß der Aufklärung des Verbrauchers, ist er grundsätzlich unbedenklich.« Maßstab der Klauselkontrolle, vor dem Modell.
* **OGH RS0129713** (`ECLI:AT:OGH0002:2014:RS0129713`): »Eine über Unterlassungsklage nach § 28a KSchG zu verbietende systematisch gehandhabte Geschäftspraxis liegt vor«, wenn Verbraucher durch vorgeschobene Rechtsgründe zur Zahlung von Beträgen aus einer unzulässigen Klausel veranlasst werden. Beispiel für die Wertung `beeintraechtigtAllgemeineInteressen`.
* **OGH RS0121963** (`ECLI:AT:OGH0002:2007:RS0121963`): »An diesen Zwecken gemessen ist die begehrte Veröffentlichung der zu unterlassenden Klauseln zweckmäßig und angemessen.« Zu § 30 Abs 1 (Urteilsveröffentlichung nach § 25 UWG), nicht modelliert.
* **OGH RS0123550** (`ECLI:AT:OGH0002:2008:RS0123550`): »so ist ein Unterlassungsurteil im Regelfall nicht nur dort zu veröffentlichen«. Zu § 30 Abs 1, nicht modelliert.

**Gelesen und gestrichen** (trägt zu den Stellen dieses Moduls nichts bei): RS0121516 (Revisionszulässigkeit bei Klauselauslegung), RS0037607 (Fassung des Unterlassungsbegehrens, Nachahmung von Stofftieren),
RS0121187 (eigenständige Klausel nach § 6 KSchG, gehört zur Klauselkontrolle), RS0012061 und RS0010479 (vorbeugende Unterlassungsklage allgemein), RS0133358 (Vorlagebeschluss an den EuGH zur DSGVO),
RS0133278 (Fixing von Devisenkursen einer Bank, Einzelfall), RS0122125 (Verbands-Musterklagen nach § 502 Abs 5 Z 3 ZPO, abtretbare Ansprüche), RS0056159 (doppelrelevante Tatsachen),
RS0127688 (Parallelprozesse mehrerer Verbände; keine Rechtsfolge im Modell), RS0079511, RS0079624, RS0079820, RS0042967, RS0116975, RS0079764, RS0128866 und RW0000915
(allgemeine Rechtsprechung zur Urteilsveröffentlichung nach dem UWG, nicht KSchG-spezifisch). Bei § 28 (86 Treffer) und § 29 (13) sind nicht alle Rechtssätze abgerufen; mehr als zehn Treffer wurden nicht gelesen.

## Spannungen

### Die Gefahr entfällt nur durch vollständige Unterwerfung, nicht schon bei erfüllten Merkmalen des § 28 Abs 2
**Art:** Einschränkung

**Wortlaut:** § 28 Abs 2 (`NOR40045313`): „Die Gefahr einer Verwendung und Empfehlung derartiger Bedingungen besteht nicht mehr, wenn der Unternehmer nach Abmahnung durch eine gemäß § 29 klageberechtigte Einrichtung binnen angemessener Frist eine mit angemessener Konventionalstrafe (§ 1336 ABGB) besicherte Unterlassungserklärung abgibt.“ (Nach dem Wortlaut sind Abmahnung, angemessene Frist und angemessen besicherte Unterlassungserklärung hinreichend.) § 28a Abs 2 (`NOR40279533`): „§ 28 Abs. 2 ist anzuwenden.“

**Rechtsprechung:** OGH RS0111637 (`ECLI:AT:OGH0002:1999:RS0111637`): »Nur durch vollständige Unterwerfung unter den Anspruch einer gemäß § 29 KSchG klageberechtigten Einrichtung kann die Wiederholungsgefahr beseitigt werden.« OGH RS0128187 (`ECLI:AT:OGH0002:2012:RS0128187`): Mit nicht sinngleichen Ersatzklauseln liegt keine vollständige Unterwerfung vor, »die die Wiederholungsgefahr beseitigt«. OGH RS0124304 (`ECLI:AT:OGH0002:2008:RS0124304`): Eine bloße Änderung der Geschäftsbedingungen reicht »keinesfalls« aus.

**Modell:** Die Rechtsprechung fügt dem Wortlaut ein weiteres Merkmal hinzu (die vollständige Unterwerfung, `vollstaendigeUnterwerfung`) und macht es notwendig („nur durch“). Fehlt die Unterlassungserklärung oder ist die Unterwerfung feststehend nicht vollständig, besteht die Gefahr fort (`nein`; `aenderung_ohne_erklaerung`, `nicht_vollstaendig_besteht_fort`), auch wenn die drei Merkmale des Wortlauts erfüllt wären (`wortlaut_allein_haette_entfallen`). Sind alle vier Merkmale erfüllt, ist die Gefahr entfallen (`ja`).
Fehlt ein anderes Merkmal des Abs 2 (Abmahnung, Frist, Besicherung) bei nicht feststehend unvollständiger Unterwerfung, bleibt der Ausgang `offen`: Der Wortlaut nennt diese Merkmale als hinreichend, die Rechtsprechung (RS0111637) nur die Unterwerfung als notwendig; ob die übrigen notwendig sind, sagt keiner der beiden Texte.

**Wortlautfragen** (nicht als Spannung geführt):
* § 28 Abs 3 nennt „binnen vier Wochen“, ohne den Beginn zu nennen. Das Modell lässt die Frist mit dem Tag des Verlangens beginnen (Tag des Verlangens nicht mitgezählt, wie § 902 Abs 1 ABGB), Annahme. Fällt der letzte Tag auf einen Samstag, Sonntag oder Feiertag,
  rückt er nach `Grundlagen.Fristende` (`Regel.zivilrecht`, Art 5 EuFrÜb, Voreinstellung des Zivilrechts) auf den nächsten Werktag (Annahme 2; Karfreitag offen, Issue #832).
* § 28a Abs 1 verbindet die Bereiche mit „gegen ein gesetzliches Gebot oder Verbot verstößt“. Bei der alternativen Streitbeilegung und der Offenlegung von Nachhaltigkeitsinformationen steht stattdessen „Informationspflichten verletzt“,
  beim Dienstleistungsbinnenmarkt „gegen ein gesetzliches Gebot oder Verbot auf Grund der Richtlinie 2006/123/EG“. Ob in einem Bereich auch die jeweils andere Verhaltensart genügt, sagt der Wortlaut nicht; das Modell
  führt das als `Bereich.erfasst` mit offenem Ausgang für die nicht genannte Verhaltensart.
* § 29 Abs 3 spricht von „Die Veröffentlichung“. Gemeint ist erkennbar die Veröffentlichung durch die Kommission in Abs 2; das Modell verlangt den Nachweis nur für Einrichtungen nach Abs 2. Welche Folge ein fehlender Nachweis bei
  Klagseinbringung hat, sagt der Text nicht; das Modell lässt den Ausgang offen (`ohne_nachweis_nie_ja`).

## Befunde

* **Gefahr (§ 28 Abs 2): ohne Erklärung besteht sie fort, mit vollständiger Unterwerfung und allen Merkmalen des Abs 2 entfällt sie (`aenderung_ohne_erklaerung`, `nicht_vollstaendig_besteht_fort`, `abs2_erfuellt_entfallen`).**
  Ohne Abmahnung ist Abs 2 nicht erfüllt, die Gefahr kann dann nie als entfallen gelten (`ohne_abmahnung_nie_entfallen`).
* **Anspruch (§ 28 Abs 1): Er braucht Tatbestand und Gefahr (`anspruch_braucht_gefahr`); fehlt eines der Tatbestandsmerkmale, ist er nein (`ohne_geschaeftlichen_verkehr_nein`); ein Einwand abweichender Praxis ändert nichts (`praxis_unerheblich`).**
  Das Verbot, sich auf die Bedingung zu berufen (Satz 2), setzt den Anspruch voraus (`berufung_braucht_anspruch`).
* **Ausfolgung (§ 28 Abs 3): Frist vier Wochen (28 Tage) ab Verlangen, beidseitig geprüft (`ausfolgefrist_grenzfall`).** Die Pflicht besteht nur bei glaubhaft gemachter Erforderlichkeit (`ohne_glaubhaftmachung_keine_pflicht`). Fällt das Ende auf einen freien Tag, gilt der nächste Werktag (`ausfolgefrist_ende_samstag`).
* **Katalog (§ 28a): Außerhalb des Katalogs gibt es keinen Anspruch nach § 28a (`ausserhalb_katalog_nein`); § 28 Abs 1 bleibt unberührt („unbeschadet“), das Modell prüft ihn getrennt.**
  Heimverträge (Abs 1a) sind ein eigener Bereich (`heimvertrag_im_katalog`).
* **Klageberechtigung (§ 29): Die sieben Einrichtungen des Abs 1 sind immer klageberechtigt (`inland_immer_klageberechtigt`); ausländische Einrichtungen nur bei Ursprung in Österreich und Veröffentlichung durch die Kommission (`auslaendisch_ohne_ursprung_nein`, `auslaendisch_ohne_veroeffentlichung_nein`).**
* **Nicht-Leerheit:** `beispiele_gefahr` erreicht alle drei Ausgänge des Wegfalls, `beispiele_klageberechtigung` alle drei der Klageberechtigung.

**Annahmen:** (1) Ob eine Klausel gegen ein Verbot oder die guten Sitten verstößt (§ 28 Abs 1), ob die Interessen der Verbraucher beeinträchtigt sind (§ 28a Abs 1), ob Frist und
Konventionalstrafe angemessen sind und ob die Unterwerfung vollständig ist, sind Wertungen (Eingaben, Voreinstellung gibt es nicht). (2) Die Frist des § 28 Abs 3 wird in Kalendertagen
(28) ab dem Tag nach dem Verlangen gerechnet; ein Ende auf einem freien Tag rückt auf den nächsten Werktag (Daten ab dem Jahr 2000). (3) Die „Abmahnung durch eine gemäß § 29 klageberechtigte Einrichtung“ ist als Tatsache `abgemahnt` Eingabe; ob die abmahnende Einrichtung klageberechtigt
war, prüft `klageberechtigt`.

## Nicht modelliert

* @nicht-modelliert p30/abs1: Verfahrensrecht außerhalb des Modells: Die sinngemäße Geltung der §§ 24, 25 Abs 3 bis 7 und 26 UWG (einstweilige Verfügung, Urteilsveröffentlichung, Verfahren) hat Rechtsfolgen, ist aber Prozessrecht; die Zielnormen sind noch nicht bearbeitet (`UWG.Ansprueche` enthält §§ 24 bis 26 nicht). Sie gehören in ein künftiges Paket zum UWG.
* @nicht-modelliert p30/abs2: Verfahrensrecht außerhalb des Modells: Der Ausschluss von § 7 Abs 2 erster Satz und § 8 Abs 2 JN (Zuständigkeit) hat Rechtsfolgen für die Gerichtszuständigkeit, ist aber Prozessrecht; die Zielnorm (JN) ist noch nicht bearbeitet (`JN.Zustaendigkeit` enthält nur § 49 und § 54). Sie gehört in ein künftiges Paket zur JN.
* Die Zuständigkeit, das Verfahren und die Urteilsveröffentlichung der Verbandsklage; die Klauselkontrolle (§ 6 KSchG, § 879 ABGB) selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28, 28a, 29, 30 KSchG (Unterlassungsanspruch, Wegfall der Gefahr, Ausfolgung der Bedingungen, Katalog, Klageberechtigung), OGH RS0111637, RS0128187, RS0124304, RS0037660, RS0121943, RS0131383, RS0127686 | `nicht_vollstaendig_besteht_fort`, `ersatzklauseln_nicht_sinngleich`, `ohne_abmahnung_nie_entfallen`, `praxis_unerheblich`, `ausfolgefrist_grenzfall`, `ausserhalb_katalog_nein`, `ohne_nachweis_nie_ja`

namespace AustrianLawLean.KSchG.Verbandsklage

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Hilfssatz: Ein `nein` rechts macht jedes „und“ zu `nein` (Kleene). Er hat keine Konstante, die eine Mutation ändern könnte; die Sätze, die ihn verwenden, werden von Mutanten gebrochen. -/
theorem und_nein_rechts (a : Wertung) : und a .nein = .nein := by cases a <;> rfl

/-! ## Wegfall der Gefahr (§ 28 Abs 2, § 28a Abs 2) -/

/-- @key p28/abs2, p28a/abs2

    Eine Unterlassungserklärung nach Abmahnung (§ 28 Abs 2; § 28a Abs 2 verweist darauf). Alle Felder sind Pflichtfelder. Ob Frist und Konventionalstrafe „angemessen“ sind und
    ob die Unterwerfung vollständig ist (RS0111637), sind Wertungen. -/
structure Unterlassungserklaerung where
  /-- Der Unternehmer hat nach Abmahnung durch eine gemäß § 29 klageberechtigte Einrichtung gehandelt. -/
  abgemahnt : Bool
  /-- Die Erklärung kam „binnen angemessener Frist“. -/
  binnenAngemessenerFrist : Wertung
  /-- Die Erklärung ist mit einer „mit angemessener Konventionalstrafe (§ 1336 ABGB)“ besichert. -/
  konventionalstrafeAngemessen : Wertung
  /-- Die Erklärung unterwirft sich dem Anspruch der Einrichtung, abgesehen von beigefügten Ersatzklauseln (RS0111637). -/
  unterwerfungImUebrigen : Wertung
  /-- Beigefügte Ersatzklauseln: `none` keine; `some w`: sie sind (nicht) „sinngleich“ zu den beanstandeten (RS0128187). -/
  ersatzklauselnSinngleich : Option Wertung

/-- RS0111637 und RS0128187: Die Unterwerfung ist vollständig, wenn die Erklärung sich dem Anspruch unterwirft und beigefügte Ersatzklauseln sinngleich sind. -/
def vollstaendigeUnterwerfung (e : Unterlassungserklaerung) : Wertung :=
  match e.ersatzklauselnSinngleich with
  | none => e.unterwerfungImUebrigen
  | some s => und e.unterwerfungImUebrigen s

/-- § 28 Abs 2: Alle Merkmale der Bestimmung: Abmahnung, angemessene Frist, angemessene Konventionalstrafe und (nach RS0111637) vollständige Unterwerfung. -/
def abs2Erfuellt (e : Unterlassungserklaerung) : Wertung :=
  und (und (ofBool e.abgemahnt) e.binnenAngemessenerFrist) (und e.konventionalstrafeAngemessen (vollstaendigeUnterwerfung e))

/-- @key p28/abs2, p28a/abs2

    Ist die Gefahr der Verwendung oder Empfehlung entfallen? `ja`: alle Merkmale des § 28 Abs 2 sind erfüllt. `nein`: es gibt keine Erklärung (RS0124304: eine bloße Änderung der Bedingungen genügt nicht)
    oder die Unterwerfung ist feststehend nicht vollständig (RS0111637: ‚nur durch vollständige Unterwerfung‘). Sonst `offen`: Der Wortlaut nennt die übrigen Merkmale (Abmahnung, Frist, Besicherung) als hinreichend, die Rechtsprechung die
    Unterwerfung als notwendig; ob ein fehlendes übriges Merkmal die Gefahr fortbestehen lässt, sagt keiner der beiden Texte (Spannung im Kopf). -/
def gefahrEntfallen : Option Unterlassungserklaerung → Wertung
  | none => .nein
  | some e =>
    match vollstaendigeUnterwerfung e with
    | .nein => .nein
    | _ =>
      match abs2Erfuellt e with
      | .ja => .ja
      | _ => .offen

/-- Spannung (§ 28 Abs 2): Nach dem Wortlaut allein (Abmahnung, angemessene Frist, angemessen besicherte Erklärung) wäre die Gefahr entfallen; nach der Rechtsprechung (RS0111637) nicht, wenn die Unterwerfung feststehend nicht vollständig ist.
    Der Wortlaut ohne die vollständige Unterwerfung ist `ja`, das Modell `nein`. -/
theorem wortlaut_allein_haette_entfallen :
    let e : Unterlassungserklaerung := ⟨true, .ja, .ja, .nein, none⟩
    und (und (ofBool e.abgemahnt) e.binnenAngemessenerFrist) e.konventionalstrafeAngemessen = .ja ∧ gefahrEntfallen (some e) = .nein := by
  decide

/-- Rechtsprechungssatz (RS0124304): Ohne Unterlassungserklärung, bloß durch Änderung der Geschäftsbedingungen, ist die Gefahr nicht beseitigt. -/
theorem aenderung_ohne_erklaerung : gefahrEntfallen none = .nein := rfl

/-- Rechtsprechungssatz (RS0111637): Ist die Unterwerfung feststehend nicht vollständig, besteht die Gefahr fort, was sonst erfüllt ist. -/
theorem nicht_vollstaendig_besteht_fort (e : Unterlassungserklaerung) (h : vollstaendigeUnterwerfung e = .nein) :
    gefahrEntfallen (some e) = .nein := by
  simp [gefahrEntfallen, h]

/-- Rechtsprechungssatz (RS0128187): Ersatzklauseln, die nicht sinngleich sind, machen die Unterwerfung unvollständig; die Gefahr besteht fort. -/
theorem ersatzklauseln_nicht_sinngleich (e : Unterlassungserklaerung) (h : e.ersatzklauselnSinngleich = some .nein) :
    gefahrEntfallen (some e) = .nein := by
  apply nicht_vollstaendig_besteht_fort
  simp [vollstaendigeUnterwerfung, h, und_nein_rechts]

/-- Befund (§ 28 Abs 2): Sind alle Merkmale erfüllt, ist die Gefahr entfallen. -/
theorem abs2_erfuellt_entfallen (e : Unterlassungserklaerung) (h : abs2Erfuellt e = .ja) :
    gefahrEntfallen (some e) = .ja := by
  simp only [gefahrEntfallen, h]
  cases hw : vollstaendigeUnterwerfung e <;> simp_all [abs2Erfuellt, und_nein_rechts]

/-- Hilfssatz zu `ohne_abmahnung_nie_entfallen`: Ohne Abmahnung sind nicht alle Merkmale des § 28 Abs 2 erfüllt. -/
theorem abs2_ohne_abmahnung (e : Unterlassungserklaerung) (h : e.abgemahnt = false) : abs2Erfuellt e ≠ .ja := by
  unfold abs2Erfuellt
  rw [h]
  cases e.binnenAngemessenerFrist <;> cases e.konventionalstrafeAngemessen <;> cases vollstaendigeUnterwerfung e <;> simp [und, ofBool]

/-- Befund (§ 28 Abs 2): Ohne Abmahnung ist die Gefahr nie als entfallen festgestellt. -/
theorem ohne_abmahnung_nie_entfallen (e : Unterlassungserklaerung) (h : e.abgemahnt = false) :
    gefahrEntfallen (some e) ≠ .ja := by
  have h2 := abs2_ohne_abmahnung e h
  simp only [gefahrEntfallen]
  cases hv : vollstaendigeUnterwerfung e <;> cases hq : abs2Erfuellt e <;> simp_all

/-- Beispiele (alle Ausgänge): Alles erfüllt: entfallen. Ohne Abmahnung: offen. Ohne Erklärung: fortbestehend. Unterwerfung nicht vollständig: fortbestehend. -/
theorem beispiele_gefahr :
    gefahrEntfallen (some ⟨true, .ja, .ja, .ja, none⟩) = .ja ∧
    gefahrEntfallen (some ⟨false, .ja, .ja, .ja, none⟩) = .offen ∧
    gefahrEntfallen none = .nein ∧
    gefahrEntfallen (some ⟨true, .ja, .ja, .nein, none⟩) = .nein ∧
    gefahrEntfallen (some ⟨true, .offen, .ja, .ja, none⟩) = .offen := by
  decide

/-! ## Unterlassungsanspruch (§ 28 Abs 1) -/

/-- @key p28/abs1/satz1

    Die Verwendung oder Empfehlung von Bedingungen (§ 28 Abs 1 Satz 1). Alle Felder sind Pflichtfelder. -/
structure Verwendung where
  /-- Im geschäftlichen Verkehr. -/
  imGeschaeftlichenVerkehr : Bool
  /-- Der Unternehmer legt die Bedingungen von ihm geschlossenen Verträgen zugrunde, sieht sie in Formblättern vor oder empfiehlt sie für den geschäftlichen Verkehr. -/
  verwendetOderEmpfohlen : Bool
  /-- Allgemeine Geschäftsbedingungen oder Vertragsformblätter (RS0123499 führt beide gleich). -/
  agbOderFormblatt : Bool
  /-- Die Bedingung verstößt gegen ein gesetzliches Verbot oder die guten Sitten (Ergebnis der Prüfung im kundenfeindlichsten Sinn, RS0016590). -/
  verstossGegenVerbotOderSitten : Wertung
  /-- Die gesetzwidrige Klausel wird in der Praxis anders gehandhabt (RS0121943: unerheblich). -/
  inPraxisAndersGehandhabt : Bool

/-- § 28 Abs 1 Satz 1: Der Tatbestand: im geschäftlichen Verkehr verwendet oder empfohlen, Geschäftsbedingungen oder Formblätter, Verstoß. Fehlt ein Tatsachenmerkmal feststehend, ist er nein. -/
def tatbestandAbs1 (v : Verwendung) : Wertung :=
  und (ofBool (v.imGeschaeftlichenVerkehr && v.verwendetOderEmpfohlen && v.agbOderFormblatt)) v.verstossGegenVerbotOderSitten

/-- @key p28/abs1/satz1

    Der Anspruch auf Unterlassung (§ 28 Abs 1 Satz 1): Tatbestand und Gefahr (RS0037660), die Gefahr nach § 28 Abs 2 (`gefahrEntfallen`). -/
def unterlassungsanspruch (v : Verwendung) (e : Option Unterlassungserklaerung) : Wertung :=
  und (tatbestandAbs1 v) (nicht (gefahrEntfallen e))

/-- @key p28/abs1/satz2

    § 28 Abs 1 Satz 2: Das Verbot schließt das Verbot ein, sich auf die Bedingung zu berufen, soweit sie unzulässigerweise vereinbart worden ist. -/
def berufungVerboten (v : Verwendung) (e : Option Unterlassungserklaerung) (unzulaessigVereinbart : Wertung) : Wertung :=
  und (unterlassungsanspruch v e) unzulaessigVereinbart

/-- Befund (§ 28 Abs 1): Im geschäftlichen Verkehr ist Voraussetzung; sonst kein Anspruch. -/
theorem ohne_geschaeftlichen_verkehr_nein (v : Verwendung) (e : Option Unterlassungserklaerung) (h : v.imGeschaeftlichenVerkehr = false) :
    unterlassungsanspruch v e = .nein := by
  simp [unterlassungsanspruch, tatbestandAbs1, h, und, ofBool]

/-- Rechtsprechungssatz (RS0037660): Der Anspruch braucht die Gefahr: Ist die Gefahr entfallen, besteht kein Anspruch. -/
theorem anspruch_braucht_gefahr (v : Verwendung) (e : Option Unterlassungserklaerung) (h : gefahrEntfallen e = .ja) :
    unterlassungsanspruch v e = .nein := by
  simp [unterlassungsanspruch, h, nicht, und_nein_rechts]

/-- Rechtsprechungssatz (RS0121943): Ob die Klausel in der Praxis anders gehandhabt wird, ist unerheblich. Das ist eine **Dokumentation der Rechtsprechung, kein Test**: Das Feld `inPraxisAndersGehandhabt` kommt im Code
    nicht vor, der Satz gilt per Konstruktion (`rfl`) und kann von keiner Mutation gebrochen werden. -/
theorem praxis_unerheblich (v : Verwendung) (e : Option Unterlassungserklaerung) :
    unterlassungsanspruch { v with inPraxisAndersGehandhabt := true } e = unterlassungsanspruch { v with inPraxisAndersGehandhabt := false } e := rfl

/-- Befund (§ 28 Abs 1 Satz 2): Ohne den Anspruch gibt es kein Verbot, sich auf die Bedingung zu berufen. -/
theorem berufung_braucht_anspruch (v : Verwendung) (e : Option Unterlassungserklaerung) (u : Wertung)
    (h : unterlassungsanspruch v e = .nein) : berufungVerboten v e u = .nein := by
  simp [berufungVerboten, h, und]

/-! ## Ausfolgung der Geschäftsbedingungen (§ 28 Abs 3) -/

/-- @key p28/abs3

    Das Verlangen einer Einrichtung (§ 28 Abs 3). Alle Felder sind Pflichtfelder. -/
structure Verlangen where
  /-- Tag des Verlangens. -/
  verlangtAm : Datum
  /-- Der Verpflichtete verwendet oder empfiehlt Geschäftsbedingungen oder Formblätter. -/
  verwenderOderEmpfehler : Bool
  /-- Die Einrichtung ist nach § 29 klagebefugt (`klageberechtigt`). -/
  einrichtungKlagebefugt : Wertung
  /-- Die Einrichtung macht glaubhaft, dass die Kenntnis zur Wahrnehmung der Interessen der Verbraucher erforderlich ist. -/
  erforderlichGlaubhaft : Wertung

/-- @key p28/abs3

    § 28 Abs 3: Besteht die Pflicht zur Ausfolgung? -/
def ausfolgepflicht (v : Verlangen) : Wertung :=
  und (ofBool v.verwenderOderEmpfehler) (und v.einrichtungKlagebefugt v.erforderlichGlaubhaft)

/-- § 28 Abs 3: Letzter Tag der Frist von vier Wochen (28 Tage; der Tag des Verlangens zählt nicht mit, Annahme 2). -/
def ausfolgefrist (verlangtAm : Datum) : Datum := Datum.plusTage verlangtAm 28

open AustrianLawLean.Grundlagen.Fristende (Regel argKalender Ende) in
/-- § 28 Abs 3: Das Fristende nach der Verschiebung auf den nächsten Werktag, wenn der letzte Tag auf einen Samstag, Sonntag oder Feiertag fällt (`Grundlagen.Fristende`, `Regel.zivilrecht`; Annahme 2). `karfreitag` ist die Wertung, ob der
    notifizierte Karfreitag noch wie ein Feiertag behandelt wird (Issue #832). -/
def ausfolgefristEnde (verlangtAm : Datum) (karfreitag : Wertung := .offen) : Ende :=
  Regel.zivilrecht.ende (argKalender karfreitag) (Datum.toTag (ausfolgefrist verlangtAm))

/-- § 28 Abs 3: Rechtzeitig ist die Ausfolgung bis einschließlich zum letzten Tag der Frist (bei einem freien Tag am Ende: bis zum nächsten Werktag). `offen`, wenn das Ergebnis nur an der Notifikation des Karfreitags hängt. -/
def ausfolgungRechtzeitig (verlangtAm tag : Datum) (karfreitag : Wertung := .offen) : Wertung :=
  (ausfolgefristEnde verlangtAm karfreitag).rechtzeitig (Datum.toTag tag)

/-- Befund (§ 28 Abs 3): Wird nicht glaubhaft gemacht, dass die Kenntnis erforderlich ist, besteht keine Pflicht. -/
theorem ohne_glaubhaftmachung_keine_pflicht (v : Verlangen) (h : v.erforderlichGlaubhaft = .nein) : ausfolgepflicht v = .nein := by
  simp [ausfolgepflicht, h, und]
  cases v.einrichtungKlagebefugt <;> cases v.verwenderOderEmpfehler <;> rfl

/-- Grenzfall (§ 28 Abs 3, beidseitig): Verlangt am 1. 12. 2026 (Dienstag): am 29. 12. 2026 (28. Tag, Dienstag) rechtzeitig, am 30. 12. 2026 nicht. -/
theorem ausfolgefrist_grenzfall :
    ausfolgungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 29⟩ = .ja ∧ ausfolgungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 30⟩ = .nein := by
  decide +kernel

/-- Grenzfall (§ 28 Abs 3, Fristende an einem freien Tag): Verlangt am Samstag, 5. 12. 2026: Die Frist endet rechnerisch am Samstag, 2. 1. 2027, und schließt den Montag, 4. 1. 2027 ein (Sonntag, 3. 1. ist frei).
    Am 2. 1. und am 4. 1. rechtzeitig, am 5. 1. nicht. -/
theorem ausfolgefrist_ende_samstag :
    ausfolgungRechtzeitig ⟨2026, 12, 5⟩ ⟨2027, 1, 2⟩ = .ja ∧ ausfolgungRechtzeitig ⟨2026, 12, 5⟩ ⟨2027, 1, 4⟩ = .ja ∧
    ausfolgungRechtzeitig ⟨2026, 12, 5⟩ ⟨2027, 1, 5⟩ = .nein := by
  decide +kernel

/-- Grenzfall (§ 28 Abs 3, Karfreitag): Verlangt am Freitag, 6. 3. 2026: Die Frist endet rechnerisch am Karfreitag, 3. 4. 2026. Am 3. 4. rechtzeitig; am Dienstag, 7. 4. (nach Ostermontag) bei offener Notifikation `offen`,
    gilt der Karfreitag als notifiziert `ja`, sonst `nein`. -/
theorem ausfolgefrist_karfreitag :
    ausfolgungRechtzeitig ⟨2026, 3, 6⟩ ⟨2026, 4, 3⟩ = .ja ∧ ausfolgungRechtzeitig ⟨2026, 3, 6⟩ ⟨2026, 4, 7⟩ = .offen ∧
    ausfolgungRechtzeitig ⟨2026, 3, 6⟩ ⟨2026, 4, 7⟩ .ja = .ja ∧ ausfolgungRechtzeitig ⟨2026, 3, 6⟩ ⟨2026, 4, 7⟩ .nein = .nein ∧
    ausfolgefristEnde ⟨2026, 3, 6⟩ = .offen (Datum.toTag ⟨2026, 4, 3⟩) (Datum.toTag ⟨2026, 4, 7⟩) := by
  decide +kernel

/-! ## Katalog der Bereiche (§ 28a Abs 1 und 1a) -/

/-- @key p28a/abs1, p28a/abs1a

    Die Bereiche, in denen ein Verstoß nach § 28a Abs 1 und 1a zur Unterlassungsklage berechtigt. Der Katalog ist nach RS0131383 taxativ; `ausserhalbKatalog` steht für alles andere. -/
inductive Bereich where
  | haustuergeschaeft
  | auswaertigerVertrag
  | informationspflichtenParagraph5a
  | verbraucherkredit
  | pauschalreiseUndVerbundeneReiseleistungen
  | teilzeitnutzung
  | fernabsatz
  | missbraeuchlicheVertragsklauseln
  | gewaehrleistungGarantieDigitaleLeistungen
  | telefonkostenParagraph6b
  | zusaetzlicheZahlungenParagraph6c
  | leistungsfristParagraph7a
  | gefahruebergangParagraph7b
  | verzugParagraph7cUnd7d
  | elektronischerGeschaeftsverkehr
  | wertpapierdienstleistungen
  | vermoegensverwaltung
  | zahlungsdienste
  | schwarmfinanzierung
  | pepp
  | eGeldUndVerbraucherzahlungskonten
  | alternativeStreitbeilegung
  | nachhaltigkeitsOffenlegung
  | dienstleistungenBinnenmarkt
  /-- § 28a Abs 1a: Heimverträge. -/
  | heimvertrag
  /-- Jeder Bereich, den § 28a nicht nennt. -/
  | ausserhalbKatalog
  deriving DecidableEq, Repr

/-- Die Art des Verhaltens, das der Katalog verlangt (Wortlaut des § 28a Abs 1). -/
inductive Verhalten where
  /-- „gegen ein gesetzliches Gebot oder Verbot verstößt“. -/
  | verstossGegenGebotOderVerbot
  /-- „Informationspflichten verletzt“ (alternative Streitbeilegung, Nachhaltigkeitsinformationen). -/
  | informationspflichtenVerletzt
  deriving DecidableEq, Repr

/-- § 28a Abs 1 und 1a: Ist das Verhalten im Bereich vom Wortlaut erfasst? Außerhalb des Katalogs `nein` (taxativ, RS0131383). Bei der alternativen Streitbeilegung und den
    Nachhaltigkeitsinformationen nennt der Wortlaut die Informationspflichtverletzung, bei den übrigen Bereichen den Verstoß gegen Gebot oder Verbot. Die jeweils andere Verhaltensart lässt der
    Wortlaut offen. Beim Dienstleistungsbinnenmarkt gilt der Verstoß gegen ein Gebot oder Verbot auf Grund der Richtlinie 2006/123/EG. -/
def Bereich.erfasst : Bereich → Verhalten → Wertung
  | .ausserhalbKatalog, _ => .nein
  | .alternativeStreitbeilegung, .informationspflichtenVerletzt => .ja
  | .nachhaltigkeitsOffenlegung, .informationspflichtenVerletzt => .ja
  | .alternativeStreitbeilegung, .verstossGegenGebotOderVerbot => .offen
  | .nachhaltigkeitsOffenlegung, .verstossGegenGebotOderVerbot => .offen
  | _, .verstossGegenGebotOderVerbot => .ja
  | _, .informationspflichtenVerletzt => .offen

/-- @key p28a/abs1, p28a/abs1a

    Sachverhalt der Unterlassungsklage nach § 28a. Alle Felder sind Pflichtfelder. -/
structure Lage28a where
  /-- Der Bereich. -/
  bereich : Bereich
  /-- Die Art des Verhaltens, die geltend gemacht wird. -/
  verhalten : Verhalten
  /-- Im geschäftlichen Verkehr mit Verbrauchern (bei Abs 1a: ein Unternehmer im geschäftlichen Verkehr mit Verbrauchern). -/
  imGeschaeftlichenVerkehrMitVerbrauchern : Bool
  /-- Das Verhalten liegt vor: Verstoß gegen das Gebot oder Verbot, Verletzung der Informationspflicht (Eingabe). -/
  verhaltenLiegtVor : Wertung
  /-- Die allgemeinen Interessen der Verbraucher sind beeinträchtigt: Die Verhaltensweise ist für eine Vielzahl von Verträgen oder Rechtsverhältnissen von Bedeutung (RS0121961). -/
  beeintraechtigtAllgemeineInteressen : Wertung

/-- @key p28a/abs1, p28a/abs1a, p28a/abs2

    § 28a Abs 1, 1a und 2: Der Anspruch auf Unterlassung: Bereich und Verhalten laut Katalog, Verhalten liegt vor, Beeinträchtigung der allgemeinen Interessen und, nach Abs 2 mit § 28 Abs 2, die Gefahr
    (`gefahrEntfallen`). Der Anspruch besteht „unbeschadet des § 28 Abs. 1“; er ersetzt ihn nicht (`unterlassungsanspruch`). -/
def anspruch28a (l : Lage28a) (e : Option Unterlassungserklaerung) : Wertung :=
  und (Bereich.erfasst l.bereich l.verhalten)
    (und (ofBool l.imGeschaeftlichenVerkehrMitVerbrauchern) (und l.verhaltenLiegtVor (und l.beeintraechtigtAllgemeineInteressen (nicht (gefahrEntfallen e)))))

/-- Rechtsprechungssatz (RS0131383): Außerhalb des Katalogs gibt es keinen Anspruch nach § 28a. -/
theorem ausserhalb_katalog_nein (l : Lage28a) (e : Option Unterlassungserklaerung) (h : l.bereich = .ausserhalbKatalog) :
    anspruch28a l e = .nein := by
  simp [anspruch28a, h, Bereich.erfasst, und]

/-- Befund (§ 28a Abs 1a): Heimverträge gehören zum Katalog, ein Verstoß gegen Gebot oder Verbot ist erfasst. -/
theorem heimvertrag_im_katalog : Bereich.erfasst .heimvertrag .verstossGegenGebotOderVerbot = .ja := rfl

/-- Befund (§ 28a Abs 1): Bei den Nachhaltigkeitsinformationen gilt dasselbe wie bei der alternativen Streitbeilegung; bei einem Bereich mit Verstoß gegen Gebot oder Verbot ist die Informationspflichtverletzung als Verhaltensart offen. -/
theorem nachhaltigkeit_und_uebrige_bereiche :
    Bereich.erfasst .nachhaltigkeitsOffenlegung .informationspflichtenVerletzt = .ja ∧
    Bereich.erfasst .nachhaltigkeitsOffenlegung .verstossGegenGebotOderVerbot = .offen ∧
    Bereich.erfasst .fernabsatz .informationspflichtenVerletzt = .offen ∧ Bereich.erfasst .fernabsatz .verstossGegenGebotOderVerbot = .ja ∧
    Bereich.erfasst .dienstleistungenBinnenmarkt .verstossGegenGebotOderVerbot = .ja := by
  decide

/-- Befund (§ 28a Abs 1): Bei der alternativen Streitbeilegung nennt der Wortlaut nur die Informationspflichtverletzung; der Verstoß gegen ein Gebot ist offen, nicht nein. -/
theorem streitbeilegung_nur_information :
    Bereich.erfasst .alternativeStreitbeilegung .informationspflichtenVerletzt = .ja ∧
    Bereich.erfasst .alternativeStreitbeilegung .verstossGegenGebotOderVerbot = .offen := ⟨rfl, rfl⟩

/-- Befund (§ 28a Abs 2): Ist die Gefahr entfallen, besteht kein Anspruch nach § 28a. -/
theorem gefahr_entfallen_kein_anspruch28a (l : Lage28a) (e : Option Unterlassungserklaerung) (h : gefahrEntfallen e = .ja) :
    anspruch28a l e = .nein := by
  simp [anspruch28a, h, nicht, und_nein_rechts]

/-! ## Klageberechtigung (§ 29) -/

/-- @key p29/abs1, p29/abs2, p29/abs3

    Die Einrichtungen, die den Anspruch geltend machen können: die sieben des Abs 1 und die von der Kommission veröffentlichten Einrichtungen anderer Mitgliedstaaten (Abs 2). -/
inductive Einrichtung where
  /-- Wirtschaftskammer Österreich. -/
  | wirtschaftskammer
  /-- Bundesarbeitskammer. -/
  | bundesarbeitskammer
  /-- Österreichischer Landarbeiterkammertag. -/
  | landarbeiterkammertag
  /-- Präsidentenkonferenz der Landwirtschaftskammern Österreichs. -/
  | praesidentenkonferenzLandwirtschaftskammern
  /-- Österreichischer Gewerkschaftsbund. -/
  | gewerkschaftsbund
  /-- Verein für Konsumenteninformation. -/
  | vereinFuerKonsumenteninformation
  /-- Österreichischer Seniorenrat. -/
  | seniorenrat
  /-- Eine Einrichtung eines anderen Mitgliedstaats (Abs 2): Ursprung des Verstoßes in Österreich, von der Kommission veröffentlicht, Satzungszweck rechtfertigt die Klagsführung,
      geschützte Interessen in diesem Mitgliedstaat beeinträchtigt, Veröffentlichung bei Klagseinbringung nachgewiesen (Abs 3). -/
  | auslaendisch (ursprungInOesterreich : Bool) (kommissionVeroeffentlicht : Bool) (satzungszweckRechtfertigt : Wertung)
      (interessenBeeintraechtigt : Wertung) (veroeffentlichungNachgewiesen : Bool)

/-- § 29 Abs 1 bis 3: Ist die Einrichtung klageberechtigt? Die inländischen Einrichtungen immer (RS0127686); die ausländischen nur bei Ursprung in Österreich und Veröffentlichung durch die Kommission, wenn der
    Satzungszweck die Klagsführung rechtfertigt und die geschützten Interessen beeinträchtigt sind. Fehlt der Nachweis der Veröffentlichung (Abs 3), sagt der Text keine Folge: `offen`. -/
def klageberechtigt : Einrichtung → Wertung
  | .auslaendisch u k s i n =>
    if u && k then und (und s i) (if n then .ja else .offen) else .nein
  | _ => .ja

/-- Rechtsprechungssatz (RS0127686): Die Einrichtungen des Abs 1 sind zu jeder Verbandsklage nach §§ 28, 28a aktiv legitimiert, ohne Rechtfertigung der Klagsführung. -/
theorem inland_immer_klageberechtigt :
    klageberechtigt .wirtschaftskammer = .ja ∧ klageberechtigt .bundesarbeitskammer = .ja ∧ klageberechtigt .landarbeiterkammertag = .ja ∧
    klageberechtigt .praesidentenkonferenzLandwirtschaftskammern = .ja ∧ klageberechtigt .gewerkschaftsbund = .ja ∧
    klageberechtigt .vereinFuerKonsumenteninformation = .ja ∧ klageberechtigt .seniorenrat = .ja := by
  decide

/-- Befund (§ 29 Abs 2): Liegt der Ursprung des Verstoßes nicht in Österreich, ist die ausländische Einrichtung nicht klageberechtigt, was sonst vorliegt. -/
theorem auslaendisch_ohne_ursprung_nein (k : Bool) (s i : Wertung) (n : Bool) :
    klageberechtigt (.auslaendisch false k s i n) = .nein := by
  simp [klageberechtigt]

/-- Befund (§ 29 Abs 3): Ohne Nachweis der Veröffentlichung ist die ausländische Einrichtung nie sicher klageberechtigt. -/
theorem ohne_nachweis_nie_ja (u k : Bool) (s i : Wertung) : klageberechtigt (.auslaendisch u k s i false) ≠ .ja := by
  simp only [klageberechtigt]
  cases u <;> cases k <;> cases s <;> cases i <;> simp [und]

/-- Befund (§ 29 Abs 2): Ohne Veröffentlichung durch die Kommission ist die ausländische Einrichtung nicht klageberechtigt, auch wenn der Ursprung des Verstoßes in Österreich liegt und alles Übrige vorliegt. -/
theorem auslaendisch_ohne_veroeffentlichung_nein (s i : Wertung) (n : Bool) :
    klageberechtigt (.auslaendisch true false s i n) = .nein := by
  simp [klageberechtigt]

/-- Beispiele (alle Ausgänge): Inländische Einrichtung: ja. Ausländische mit allen Merkmalen und Nachweis: ja. Ohne Ursprung in Österreich: nein. Ursprung in Österreich, aber ohne Veröffentlichung durch die Kommission: nein.
    Ohne Nachweis: offen. -/
theorem beispiele_klageberechtigung :
    klageberechtigt .seniorenrat = .ja ∧ klageberechtigt (.auslaendisch true true .ja .ja true) = .ja ∧
    klageberechtigt (.auslaendisch false true .ja .ja true) = .nein ∧ klageberechtigt (.auslaendisch true false .ja .ja true) = .nein ∧
    klageberechtigt (.auslaendisch true true .ja .ja false) = .offen := by
  decide

end AustrianLawLean.KSchG.Verbandsklage
