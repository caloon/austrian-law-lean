import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Begriffsbestimmungen des Strafgesetzbuchs: Zeitberechnung, öffentliche und gewerbsmäßige Begehung, schädliche Neigung, ausländische Verurteilungen und andere Begriffe (§§ 68 bis 74 StGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 68 (`NOR12029611`), § 69 (`NOR12029612`), § 70 (`NOR40173609`), § 71 (`NOR12029614`), § 73 (`NOR12029616`), § 74 (`NOR40254282`). § 72 (Angehörige) steht in `StGB.Koerperverletzung`.

Zitate:
* **§ 68 StGB:** „Jahre und Monate sind nach dem Kalender zu berechnen. Zeiträume werden so berechnet, daß der Tag, auf den das Ereignis fällt, mit dem der Zeitraum beginnt, nicht mitgezählt wird. Sie enden mit dem Ablauf des letzten Tages.“
* **§ 69 StGB:** „Eine Handlung wird nur dann öffentlich begangen, wenn sie unmittelbar von einem größeren Personenkreis wahrgenommen werden kann.“
* **§ 70 StGB:** „Gewerbsmäßig begeht eine Tat, wer sie in der Absicht ausführt, sich durch ihre wiederkehrende Begehung längere Zeit hindurch ein nicht bloß geringfügiges fortlaufendes Einkommen zu verschaffen, und … unter Einsatz besonderer Fähigkeiten oder Mittel handelt, die eine wiederkehrende Begehung nahelegen, oder … zwei weitere solche Taten schon im Einzelnen geplant hat oder … bereits zwei solche Taten begangen hat oder einmal wegen einer solchen Tat verurteilt worden ist. … Ein nicht bloß geringfügiges fortlaufendes Einkommen ist ein solches, das nach einer jährlichen Durchschnittsbetrachtung monatlich den Betrag von 400 Euro übersteigt. … Eine frühere Tat oder Verurteilung bleibt außer Betracht, wenn seit ihrer Begehung oder Rechtskraft bis zur folgenden Tat mehr als ein Jahr vergangen ist. In diese Frist werden Zeiten, in denen der Täter auf behördliche Anordnung angehalten worden ist, nicht eingerechnet.“
* **§ 71 StGB:** „Auf der gleichen schädlichen Neigung beruhen mit Strafe bedrohte Handlungen, wenn sie gegen dasselbe Rechtsgut gerichtet oder auf gleichartige verwerfliche Beweggründe oder auf den gleichen Charaktermangel zurückzuführen sind.“
* **§ 73 StGB:** „Sofern das Gesetz nicht ausdrücklich auf die Verurteilung durch ein inländisches Gericht abstellt, stehen ausländische Verurteilungen inländischen gleich, wenn sie den Rechtsbrecher wegen einer Tat schuldig sprechen, die auch nach österreichischem Recht gerichtlich strafbar ist, und in einem den Grundsätzen des Art. 6 der europäischen Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958, entsprechenden Verfahren ergangen sind.“
* **§ 74 StGB:** „Im Sinn dieses Bundesgesetzes ist … unmündig: wer das vierzehnte Lebensjahr noch nicht vollendet hat; … minderjährig: wer das achtzehnte Lebensjahr noch nicht vollendet hat; … Beamter: jeder, der bestellt ist, im Namen des Bundes, eines Landes, eines Gemeindeverbandes, einer Gemeinde oder einer anderen Person des öffentlichen Rechtes, ausgenommen einer Kirche oder Religionsgesellschaft, als deren Organ allein oder gemeinsam mit einem anderen Rechtshandlungen vorzunehmen, oder sonst mit Aufgaben der Bundes-, Landes- oder Gemeindeverwaltung betraut ist; als Beamter gilt auch, wer nach einem anderen Bundesgesetz oder auf Grund einer zwischenstaatlichen Vereinbarung bei einem Einsatz im Inland einem österreichischen Beamten gleichgestellt ist; … Amtsträger: jeder, der … für den Bund, ein Land, einen Gemeindeverband, eine Gemeinde, für eine andere Person des öffentlichen Rechts, ausgenommen eine Kirche oder Religionsgesellschaft, für einen anderen Staat oder für eine internationale Organisation Aufgaben der Gesetzgebung, Verwaltung oder Justiz als deren Organ oder Dienstnehmer wahrnimmt, Unionsbeamter (Z 4b) ist oder - für die Zwecke der §§ 168g, 304, 305, 307 und 307a - der öffentliche Aufgaben im Zusammenhang mit der Verwaltung der oder Entscheidungen über die finanziellen Interessen der Europäischen Union in Mitgliedstaaten oder Drittstaaten übertragen bekommen hat und diese Aufgaben wahrnimmt, … sonst im Namen der in lit. b genannten Körperschaften befugt ist, in Vollziehung der Gesetze Amtsgeschäfte vorzunehmen, oder … als Organ oder Bediensteter eines Unternehmens tätig ist, an dem eine oder mehrere inländische oder ausländische Gebietskörperschaften unmittelbar oder mittelbar mit mindestens 50 vH des Stamm-, Grund- oder Eigenkapitals beteiligt sind, das eine solche Gebietskörperschaft allein oder gemeinsam mit anderen solchen Gebietskörperschaften betreibt oder durch finanzielle oder sonstige wirtschaftliche oder organisatorische Maßnahmen tatsächlich beherrscht, jedenfalls aber jedes Unternehmens, dessen Gebarung der Überprüfung durch den Rechnungshof, dem Rechnungshof gleichartige Einrichtungen der Länder oder einer vergleichbaren internationalen oder ausländischen Kontrolleinrichtung unterliegt. … Unionsbeamter: jeder, der Beamter oder sonstiger Bediensteter im Sinne des Statuts der Beamten der Europäischen Union oder der Beschäftigungsbedingungen für die sonstigen Bediensteten der Europäischen Union ist oder der der Europäischen Union von den Mitgliedstaaten oder von öffentlichen oder privaten Einrichtungen zur Verfügung gestellt wird und dort mit Aufgaben betraut ist, die den Aufgaben der Beamten oder sonstigen Bediensteten der Europäischen Union entsprechen; Unionsbeamte sind auch, soweit das Statut nicht gilt, die Mitglieder der Organe, Einrichtungen und sonstigen Stellen der Europäischen Union, die nach dem Vertrag über die Arbeitsweise der Europäischen Union oder dem Vertrag über die Europäische Union errichtet wurden, und die Bediensteten dieser Einrichtungen; … Schiedsrichter: jeder Entscheidungsträger eines Schiedsgerichtes im Sinne der §§ 577 ff ZPO mit Sitz im Inland oder noch nicht bestimmtem Sitz (österreichischer Schiedsrichter) oder mit Sitz im Ausland; … Kandidat für ein Amt: jeder, der sich in einem Wahlkampf, einem Bewerbungs- oder Auswahlverfahren zu einer Funktion als Amtsträger (Z 4a) oder in einer vergleichbaren Position zur Erlangung einer von ihm angestrebten Funktion als oberstes Vollzugsorgan des Bundes oder eines Bundeslandes oder als Organ zur Kontrolle der Gesetzmäßigkeit der Vollziehung befindet, sofern die Erlangung der Funktion nicht gänzlich unwahrscheinlich ist; … gefährliche Drohung: eine Drohung mit einer Verletzung an Körper, Freiheit, Ehre, Vermögen oder des höchstpersönlichen Lebensbereiches durch Zugänglichmachen, Bekanntgeben oder Veröffentlichen von Tatsachen oder Bildaufnahmen, die geeignet ist, dem Bedrohten mit Rücksicht auf die Verhältnisse und seine persönliche Beschaffenheit oder die Wichtigkeit des angedrohten Übels begründete Besorgnisse einzuflößen, ohne Unterschied, ob das angedrohte Übel gegen den Bedrohten selbst, gegen dessen Angehörige oder gegen andere unter seinen Schutz gestellte oder ihm persönlich nahestehende Personen gerichtet ist; … Entgelt: jede einer Bewertung in Geld zugängliche Gegenleistung, auch wenn sie einer anderen Person zugute kommen soll als der, der sie angeboten oder gegeben wird; … Urkunde: eine Schrift, die errichtet worden ist, um ein Recht oder ein Rechtsverhältnis zu begründen, abzuändern oder aufzuheben oder eine Tatsache von rechtlicher Bedeutung zu beweisen; … Computersystem: sowohl einzelne als auch verbundene Vorrichtungen, die der automationsunterstützten Datenverarbeitung dienen; … Prostitution: die Vornahme geschlechtlicher Handlungen oder die Duldung geschlechtlicher Handlungen am eigenen Körper gegen Entgelt durch … eine minderjährige Person oder … eine volljährige Person in der Absicht, sich oder einem Dritten durch die wiederkehrende Vornahme oder Duldung eine fortlaufende Einnahme zu verschaffen; … unbares Zahlungsmittel: nichtkörperliche oder körperliche Vorrichtungen, Gegenstände oder Aufzeichnungen oder deren Kombination, ausgenommen gesetzliche Zahlungsmittel, die vor Fälschung oder missbräuchlicher Verwendung geschützt sind und die für sich oder in Verbindung mit einem oder mehreren Verfahren dem Inhaber oder Nutzer ermöglichen, Geld oder monetäre Werte zu übertragen, auch mittels digitaler Tauschmittel; … kritische Infrastruktur: Einrichtungen, Anlagen, Systeme oder Teile davon, die eine wesentliche Bedeutung für die Aufrechterhaltung der öffentlichen Sicherheit, die Landesverteidigung oder den Schutz der Zivilbevölkerung gegen Kriegsgefahren, die Funktionsfähigkeit öffentlicher Informations- und Kommunikationstechnologie, die Verhütung oder Bekämpfung von Katastrophen, den öffentlichen Gesundheitsdienst, die öffentliche Versorgung mit Wasser, Energie sowie lebenswichtigen Gütern, das öffentliche Abfallentsorgungs- und Kanalwesen oder den öffentlichen Verkehr haben. … Im Sinne dieses Bundesgesetzes sind Daten sowohl personenbezogene und nicht personenbezogene Daten als auch Programme. … Unter leitenden Angestellten sind Angestellte eines Unternehmens, auf dessen Geschäftsführung ihnen ein maßgeblicher Einfluss zusteht, zu verstehen. Ihnen stehen Geschäftsführer, Mitglieder des Vorstands oder Aufsichtsrats und Prokuristen ohne Angestelltenverhältnis gleich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (`tools/paket_vorbereiten.py`): § 68 (3 Treffer), § 69 (7), § 70 (137, mehr als zehn: nur die ersten zehn gelesen), § 71 (53, ebenso), § 73 (4), § 74 (253, ebenso). Nicht abgefragt: VwGH und VfGH.
* **§ 68, OGH RS0091901** (`ECLI:AT:OGH0002:1995:RS0091901`, 2007-05-21): »Der Beginn einer Frist fällt (sowohl nach den materiellen und formellen Vorschriften des Strafrechts bzw Zivilrechts, vgl § 68 StGB, § 6 Abs 1 StPO; § 902 Abs 1 und 2 ABGB, § 125 Abs 1 ZPO) auf den dem fristauslösenden Ereignis nachfolgenden Tag.« Er nennt § 68 im weiteren Text »inhaltlich mit § 902 Abs 1 und 2 ABGB übereinstimmenden«; darauf stützt sich die Klemmregel im Modell (`letzterTagMonate`).
* **§ 68, OGH RS0092126** (`ECLI:AT:OGH0002:1975:RS0092126`, 1988-01-21): »Lauf der Probezeit: 1. Beginn, dh erster Tag ist der dem Rechtskrafteintritt folgende Tag; 2. Ende mit dem Ablauf des Tags, der dem dem ersten Tag des Fristenlaufs entsprechenden Monatstag vorangeht.« Satz `beispiel_probezeit_rs0092126`.
* **§ 68, OGH RS0091931** (`ECLI:AT:OGH0002:1978:RS0091931`, 2020-12-09): »Die Verjährungsfrist beginnt an dem der Beendigung der strafbaren Tätigkeit nachfolgenden Tag.« Bestätigt § 68 Satz 2.
* **§ 69, OGH RS0091902** (`ECLI:AT:OGH0002:1994:RS0091902`, 2019-07-04): »Für die öffentliche Begehung kommt es auf die konkrete Wahrnehmbarkeit durch einen größeren Personenkreis an, der erst ab (einem Richtwert von) etwa zehn Personen gegeben ist« Geht über den Wortlaut hinaus (Zahl); als Richtwert geführt (`richtwertZehnErreicht`), nicht als Definition.
* **§ 69, OGH RS0091904** (`ECLI:AT:OGH0002:1977:RS0091904`, 1977-06-14): »Zur Wahrnehmbarkeit für einen größeren Personenkreis genügt es, wenn aus einem solchen tatsächlich vorhandenen Kreis auch nur wenige Personen, jedoch unbestimmt welche, die Tat unmittelbar wahrnehmen können.«
* **§ 69, OGH RS0091903** (`ECLI:AT:OGH0002:1982:RS0091903`, 1987-10-20): »Öffentliche Begehung (hier: § 283 StGB) erfordert zwar unmittelbare, aber durchaus nicht gleichzeitige Wahrnehmbarkeit«
* **§ 69, OGH RS0091905** (`ECLI:AT:OGH0002:1988:RS0091905`, 1988-09-28): »Die Bestimmung des Begriffs der Öffentlichkeit in § 69 StGB gilt auch für andere Gesetze, soweit in ihnen der Begriff nicht anders definiert wird.«
* **§ 69:** RS0120578, RS0120580 (Vertraulichkeit im Medienrecht) und RS0067008 (Medieninhaltsdelikt) gelesen, nicht übernommen (Medienrecht, nicht § 69 selbst).
* **§ 70, OGH RS0092375** (`ECLI:AT:OGH0002:1980:RS0092375`, 2026-04-28): »Es kommt allein auf das innere Vorhaben (die "innere Tendenz") des Täters an, nicht aber darauf, ob er aus der Tat tatsächlich einen Vermögensvorteil erlangt hat.« Darum rechnet das Modell mit dem angestrebten Einkommen.
* **§ 70, OGH RS0086627** (`ECLI:AT:OGH0002:1974:RS0086627`, 2026-04-28): »Es handelt auch derjenige gewerbsmäßig, der infolge Fehlkalkulation oder aus anderen Gründen seine Absicht, ein Einkommen zu erzielen, nicht erreicht und allenfalls sogar Verlust erleidet.«
* **§ 70, OGH RS0130850** (`ECLI:AT:OGH0002:2016:RS0130850`, 2026-10-19): »Die Qualifikation des gewerbsmäßigen schweren Betrugs (§§ 146, 147 Abs 2, 148 zweiter Fall StGB) verlangt nach § 70 Abs 1 Z 2 oder 3 StGB, dass der Täter binnen Jahresfrist insgesamt drei schwere Betrugshandlungen gesetzt oder doch bereits zwei weitere schwere Betrugshandlungen schon im Einzelnen geplant hat.« Satz `z3_drei_taten_binnen_jahresfrist`.
* **§ 70, OGH RS0130965** (`ECLI:AT:OGH0002:2016:RS0130965`, 2026-10-19): »„Solche Taten“ in § 70 Abs 1 Z 3 StGB meint die Verwirklichung jenes Tatbestandes in objektiver und subjektiver Hinsicht, dessen gewerbsmäßige Begehung geprüft wird.« Das Modell zählt nur Taten, die der Aufrufer als „solche Taten“ angibt.
* **§ 70, OGH RS0131062** (`ECLI:AT:OGH0002:2016:RS0131062`, 2026-09-22): »§ 70 Abs 1 Z 1 StGB idF BGBl I 2015/112 verlangt bloß ein Handeln „unter Einsatz“ entsprechender Fähigkeiten oder Mittel, nicht aber deren persönlichen und unmittelbaren Gebrauch durch den Täter.«
* **§ 70, OGH RS0132006** (`ECLI:AT:OGH0002:2018:RS0132006`, 2026-09-22): »Fähigkeiten oder Mittel legen eine wiederkehrende Begehung nahe, wenn sie von der Professionalität des Täters zeugen.« Als Wertung `besondereFaehigkeitenOderMittel`.
* **§ 70, OGH RS0086573** (`ECLI:AT:OGH0002:1994:RS0086573`, 2026-10-20): »Gewerbsmäßigkeit setzt voraus, dass es dem Täter bei der Tatbegehung darauf ankommt, sich durch die wiederkehrende Begehung eine fortlaufende Einnahme zu verschaffen« Ebenso RS0092444 und RS0086962 (Einnahme für sich selbst); im Modell Teil der Absicht.
* **§ 70, OGH RS0107402** (`ECLI:AT:OGH0002:1997:RS0107402`, 2026-10-20): »Eine bestimmte Mindestdauer dieses "längeren Zeitraumes" wird weder vom Gesetz noch von der Judikatur verlangt« Das Modell rechnet die „längere Zeit“ nicht nach.
* **§ 71, OGH RS0092047** (`ECLI:AT:OGH0002:1982:RS0092047`, 2024-01-16): »Das Vorliegen eines der (für sich allein ausreichenden) im § 71 StGB (alternativ) umschriebenen (drei) Kriterien ist stets nach den Umständen des Einzelfalles zu beurteilen« Satz `neigung_ein_kriterium_genuegt`.
* **§ 71, OGH RS0092151** (`ECLI:AT:OGH0002:1975:RS0092151`, 2025-09-10): »Die Frage, ob strafbare Handlungen gegen dasselbe Rechtsgut gerichtet sind und demnach auf der gleichen schädlichen Neigung des Täters beruhen, kann nicht allein nach der systematischen Einordnung der in Betracht kommenden Tatbestände im StGB beurteilt werden« Darum eine Wertung, keine Tabelle der Abschnitte.
* **§ 71:** RS0091972, RS0092013, RS0092147, RS0092020, RS0091417, RS0092089, RS0092107 gelesen: Einzelfälle (Körperverletzung und Suchtgift, Vermögen und Suchtgift aus Gewinnsucht, §§ 298 und 269); nicht übernommen, weil sie Wertungen des Einzelfalls sind.
* **§ 73, OGH RS0122198** (`ECLI:AT:OGH0002:2007:RS0122198`, 2021-02-23): »Dass ein ausländisches Urteil in einem den Grundsätzen des Art 6 MRK entsprechenden Verfahren erging, ist mangels gegenteiliger Beweisergebnisse von jedem Land anzunehmen, das der Konvention beigetreten ist.« Geht über den Wortlaut hinaus (Vermutung); Satz `art6_vermutung_konventionsstaat`.
* **§ 73, OGH RS0091411** (`ECLI:AT:OGH0002:1994:RS0091411`, 1994-02-17): »Ausländische Verurteilungen sind bei der Strafbemessung unbeachtlich, wenn sie nach österreichischem Tilgungsrecht tilgbar wären.« Nicht modelliert (Tilgungsgesetz).
* **§ 73:** RS0091661, RS0091606 (Strafbemessung) gelesen, nicht übernommen.
* **§ 74 Abs 1 Z 5, OGH RS0092538** (`ECLI:AT:OGH0002:1984:RS0092538`, 2026-07-22): »Die Eignung der (Raubdrohung) Drohung, begründete Besorgnisse zu erwecken, betrifft eine Rechtsfrage« Darum ist die Eignung im Modell eine Wertung.
* **§ 74 Abs 1 Z 5, OGH RS0092255** (`ECLI:AT:OGH0002:1972:RS0092255`, 2026-04-21): »Die Eignung, gegründete Besorgnisse einzuflößen, ist unter Zugrundelegung eines objektiven Maßstabes zu beurteilen«
* **§ 74 Abs 1 Z 5, OGH RS0092343** (`ECLI:AT:OGH0002:1972:RS0092343`, 2026-07-01): »Eine Drohung kann auch in Handlungen, wie zB Erheben der geballten Faust, Zücken einer Waffe, Zugehen mit einem Messer, Abgabe von Schreckschüssen bestehen« Das Modell unterscheidet nicht zwischen Worten und Gesten.
* **§ 74 Abs 1 Z 5:** RS0092437, RS0092588, RS0112523 (Ernstlichkeit und Sinn als Tatfrage), RS0092448 (Eignung Rechtsfrage, Absicht Tatfrage) gelesen; sie bestätigen die Trennung von Tatsachen und Wertung.
* **§ 74 Abs 1 Z 4, OGH RS0091983** (`ECLI:AT:OGH0002:1986:RS0091983`, 2026-06-30) und RS0118428 (Begutachtung nach § 57a KFG; Bedeutungskenntnis) gelesen: Einzelfälle zum Beamten, nicht übernommen. RS0092912 (Nacktfotos, Ehre) betrifft nicht § 74.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 68 sagt nicht, wann eine Monatsfrist endet, deren Endmonat den Ausgangstag nicht hat (31. Jänner und ein Monat). Das Modell klemmt auf den letzten Tag des Monats wie § 902 Abs 2 ABGB, gestützt auf RS0091901 (`letzterTagMonate`, `klemmregel_beispiel`).
* § 70 Abs 1 Z 3 sagt nicht ausdrücklich, ob die zwei früheren Taten in die Jahresfrist des Abs 3 fallen müssen; Abs 3 lässt eine frühere Tat außer Betracht, wenn bis zur folgenden Tat mehr als ein Jahr vergangen ist. Das Modell prüft jede frühere Tat und Verurteilung gegen die zu beurteilende Tat (RS0130850 spricht von drei Taten binnen Jahresfrist).
* § 74 Abs 1 Z 4a lit d reiht zwei Relativsätze aneinander („an dem … mit mindestens 50 vH … beteiligt sind, das eine solche Gebietskörperschaft … betreibt oder … tatsächlich beherrscht“), ohne „oder“ oder „und“ dazwischen. Ob beide zusammen oder jeder für sich genügt, sagt der Wortlaut nicht; das Modell führt beide Lesarten (`Lesart74Z4aLitD`) und zeigt, wo sie verschieden ausgehen (`lesarten_lit_d_verschieden`). Ein Rechtssatz dazu ist nicht abgefragt.

## Befunde

* **Zeitberechnung (`ereignistag_nicht_mitgezaehlt`, `letzter_tag_mitgezaehlt`, `beispiel_probezeit_rs0092126`, `klemmregel_beispiel`):** Der Tag des Ereignisses zählt nicht, der letzte Tag zählt ganz; eine Monatsfrist ab 15. März endet am 15. April, eine ab 31. Jänner am 28. oder 29. Februar.
* **Gewerbsmäßigkeit, 400-Euro-Grenze (`einkommen_grenze_400`):** Ein angestrebtes Einkommen von 4 800 Euro im Jahr ist geringfügig (400 Euro im Monat übersteigen es nicht), 4 800,01 Euro sind es nicht.
* **Gewerbsmäßigkeit, Jahresfrist (`fruehere_tat_grenze_jahr`, `anhaltung_verlaengert_frist`):** Eine frühere Tat zählt noch, wenn die folgende Tat am letzten Tag der Jahresfrist begangen wird, nicht mehr am Tag danach; Zeiten der Anhaltung verlängern die Frist.
* **Gewerbsmäßigkeit, „feststehend schlägt offen“ (`ohne_absicht_nie_gewerbsmaessig`, `ohne_ziffer_nicht_gewerbsmaessig`):** Fehlt die Absicht oder jede der drei Ziffern, ist die Tat nicht gewerbsmäßig, auch wenn andere Wertungen offen sind.
* **Altersgrenzen (`unmuendig_grenze`, `minderjaehrig_grenze`, `unmuendig_ist_minderjaehrig`):** unmündig bis zum vierzehnten, minderjährig bis zum achtzehnten Geburtstag; jeder Unmündige ist minderjährig.
* **Gefährliche Drohung (`drohung_adressat_unerheblich`):** Ob das Übel dem Bedrohten selbst oder einer nahestehenden Person angedroht wird, ändert das Ergebnis nicht („ohne Unterschied“).
* **Entgelt (`entgelt_empfaenger_unerheblich`):** Eine Gegenleistung ist Entgelt, auch wenn sie einem Dritten zugute kommen soll.
* **Z 4b, Z 4d, Z 10, Z 11 (`unionsbeamter_gruppen`, `kandidat_grenzen`, `unbares_zahlungsmittel_grenzen`, `kritische_infrastruktur`):** Bargeld ist als gesetzliches Zahlungsmittel kein unbares Zahlungsmittel. Unbestimmte Merkmale („entsprechen“, „nicht gänzlich unwahrscheinlich“, „wesentliche Bedeutung“) sind Wertungen.
* **Amtsträger lit d (`lesarten_lit_d_verschieden`, `rechnungshof_genuegt_jedenfalls`):** Ein Unternehmen mit 60 % öffentlicher Beteiligung, das die Gebietskörperschaft weder betreibt noch beherrscht, fällt nur nach der Lesart, nach der jeder Relativsatz für sich genügt, unter lit d; Rechnungshofkontrolle genügt in beiden Lesarten.

**Annahmen:** Tatsachen sind Pflichtfelder; was nicht feststeht, ist eine Wertung mit Voreinstellung keiner (die Aufrufenden geben `offen` an) oder `Option Bool` (`none`: nicht festgestellt). Alter in vollendeten Lebensjahren (aus einem Geburtsdatum rechnet `Grundlagen.Lebensalter`). Geld in Cent.

## Nicht modelliert

* @nicht-modelliert p74/abs1/z8: Computersystem; das einzige Merkmal (die Vorrichtung dient der automationsunterstützten Datenverarbeitung) ist eine Tatsache, „einzelne als auch verbundene“ unterscheidet nichts. Ein Modell wäre die Identität; kein Modul dieses Pakets verwendet den Begriff.
* @nicht-modelliert p74/abs2: Daten; der Absatz stellt alle Arten von Daten und Programme gleich und unterscheidet nichts. Ein Modell wäre die Konstante `true`.

`unionsbeamter` (Z 4b) und `kandidat` (Z 4d) sind nicht in `amtstraeger` verdrahtet: Z 4a lit b nimmt „Unionsbeamter“ über die Eingabe `litB` entgegen, der Aufrufer kann dafür `unionsbeamter` auswerten. Den Kandidaten verwenden erst die Korruptionsdelikte, die nicht in diesem Paket stehen.

Ebenso nicht: die Tilgung ausländischer Verurteilungen (RS0091411), der Begriff „Rechtshandlungen“ und die Abgrenzung der Hoheitsverwaltung beim Beamten (RS0091983), die Ernstlichkeit der Drohung (Tatfrage, RS0092437), die Dauer der „längeren Zeit“ beim Gewerbsmäßigkeitsvorsatz (RS0107402).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 68 bis 71, 73, 74 StGB (Fristberechnung, öffentlich, gewerbsmäßig, gleiche schädliche Neigung, ausländische Verurteilungen, Begriffsbestimmungen), OGH RS0092126, RS0091902, RS0122198 | `ereignistag_nicht_mitgezaehlt`, `z3_drei_taten_binnen_jahresfrist`, `neigung_monoton`, `lesarten_lit_d_verschieden`, `drohung_adressat_unerheblich`

namespace AustrianLawLean.StGB.Begriffsbestimmungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-- Eine Tatfrage, die feststehen kann oder nicht (`none`: nicht festgestellt), als Wertung für die Verknüpfung mit
    Rechtsfragen. Die Eingabe bleibt getrennt; nur das Ergebnis wird verknüpft. -/
def ausFeststellung : Option Bool → Wertung
  | none => .offen
  | some b => Wertung.ofBool b

/-! ## § 68: Zeitberechnung -/

/-- § 68 Satz 1 und 2: Der letzte Tag eines Zeitraums von `n` Monaten, der mit dem Ereignis am Tag `e` beginnt. Der
    Ereignistag zählt nicht mit, der Zeitraum endet am Tag mit derselben Zahl `n` Monate später; fehlt dieser Tag, am
    letzten Tag des Monats (Klemmregel wie § 902 Abs 2 ABGB, RS0091901).
    @key p68/t1/satz1 -/
def letzterTagMonate (e : Datum) (n : Nat) : Datum := Datum.plusMonate e n

/-- § 68 Satz 1: Jahre nach dem Kalender, als zwölf Monate. -/
def letzterTagJahre (e : Datum) (n : Nat) : Datum := letzterTagMonate e (12 * n)

/-- § 68 Satz 2: Der letzte Tag eines Zeitraums von `n` Tagen; der Ereignistag zählt nicht mit, also `n` Tage danach.
    @key p68/t1/satz2 -/
def letzterTagTage (e : Datum) (n : Nat) : Datum := Datum.plusTage e n

/-- § 68 Satz 2 und 3: Liegt der Tag `t` in dem Zeitraum, der mit dem Ereignis am Tag `e` beginnt und mit dem Ablauf des
    Tages `ende` endet? Der Ereignistag gehört nicht dazu, der letzte Tag ganz.
    @key p68/t1/satz3 -/
def imZeitraum (e ende t : Datum) : Bool := Datum.lt e t && Datum.le t ende

/-- **Befund (§ 68 Satz 2):** Der Tag des Ereignisses gehört nie zum Zeitraum. -/
theorem ereignistag_nicht_mitgezaehlt (e ende : Datum) : imZeitraum e ende e = false := by
  simp [imZeitraum, Datum.lt]

/-- **Befund (§ 68 Satz 3):** Der letzte Tag gehört ganz zum Zeitraum (er endet mit dessen Ablauf), wenn er nach dem
    Ereignis liegt. -/
theorem letzter_tag_mitgezaehlt (e ende : Datum) (h : Datum.lt e ende = true) : imZeitraum e ende ende = true := by
  have hle : Datum.le ende ende = true := by simp [Datum.le]
  simp [imZeitraum, h, hle]

/-- **Befund (Lauf der Probezeit, Rechtssatz im Kopf):** Rechtskraft am 15. 3. 2026, Probezeit ein Jahr: erster Tag 16. 3. 2026, letzter Tag 15. 3.
    2027; der 16. 3. 2027 liegt außerhalb. Ebenso ein Monat: letzter Tag 15. 4. 2026. -/
theorem beispiel_probezeit_rs0092126 :
    letzterTagJahre ⟨2026, 3, 15⟩ 1 = ⟨2027, 3, 15⟩ ∧
    imZeitraum ⟨2026, 3, 15⟩ (letzterTagJahre ⟨2026, 3, 15⟩ 1) ⟨2026, 3, 16⟩ = true ∧
    imZeitraum ⟨2026, 3, 15⟩ (letzterTagJahre ⟨2026, 3, 15⟩ 1) ⟨2027, 3, 15⟩ = true ∧
    imZeitraum ⟨2026, 3, 15⟩ (letzterTagJahre ⟨2026, 3, 15⟩ 1) ⟨2027, 3, 16⟩ = false ∧
    letzterTagMonate ⟨2026, 3, 15⟩ 1 = ⟨2026, 4, 15⟩ := by
  decide

/-- **Befund (Klemmregel):** Ein Monat ab 31. 1. 2026 endet am 28. 2. 2026, ab 31. 1. 2028 (Schaltjahr) am 29. 2. 2028. -/
theorem klemmregel_beispiel :
    letzterTagMonate ⟨2026, 1, 31⟩ 1 = ⟨2026, 2, 28⟩ ∧ letzterTagMonate ⟨2028, 1, 31⟩ 1 = ⟨2028, 2, 29⟩ := by
  decide

/-- **Befund (§ 68 Satz 2, Tage):** Ein Zeitraum von zwei Wochen ab dem 15. 12. 2026 endet am 29. 12. 2026. -/
theorem beispiel_tage : letzterTagTage ⟨2026, 12, 15⟩ 14 = ⟨2026, 12, 29⟩ := by decide +kernel

/-! ## § 69: Öffentliche Begehung -/

/-- § 69: Eine Handlung wird nur dann öffentlich begangen, wenn sie unmittelbar (`unmittelbarWahrnehmbar`, Tatsache)
    von einem größeren Personenkreis (`groessererPersonenkreis`, Wertung) wahrgenommen werden kann. Fehlt die unmittelbare
    Wahrnehmbarkeit, ist die Handlung nicht öffentlich begangen („nur dann“).
    @key p69/t1 -/
def oeffentlich (unmittelbarWahrnehmbar : Bool) (groessererPersonenkreis : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool unmittelbarWahrnehmbar) groessererPersonenkreis

/-- Richtwert der Rechtsprechung für den „größeren Personenkreis“ (RS0091902: „etwa zehn Personen“). Nur ein Richtwert:
    die Zahl steht nicht im Gesetz und entscheidet die Wertung nicht allein. -/
def richtwertZehnErreicht (personen : Nat) : Bool := 10 ≤ personen

/-- **Befund (§ 69 „nur dann“):** Ohne unmittelbare Wahrnehmbarkeit nie öffentlich, wie groß der Kreis auch sei. -/
theorem nicht_oeffentlich_ohne_unmittelbarkeit (k : Wertung) : oeffentlich false k = .nein := by
  cases k <;> rfl

/-- **Befund (Grenzfall des Richtwerts):** neun Personen erreichen den Richtwert nicht, zehn erreichen ihn. -/
theorem richtwert_grenze : richtwertZehnErreicht 9 = false ∧ richtwertZehnErreicht 10 = true := by decide

/-- Nicht-Leerheit: öffentlich, nicht öffentlich und offen. -/
theorem beispiel_oeffentlich :
    oeffentlich true .ja = .ja ∧ oeffentlich true .nein = .nein ∧ oeffentlich true .offen = .offen := by decide

/-! ## § 70: Gewerbsmäßige Begehung -/

/-- § 70 Abs 2: Ein nicht bloß geringfügiges fortlaufendes Einkommen übersteigt nach einer jährlichen
    Durchschnittsbetrachtung monatlich 400 Euro. Eingabe: das angestrebte Einkommen im Jahr in Cent; monatlich mehr als
    400 Euro im Jahresdurchschnitt heißt Jahresbetrag geteilt durch zwölf größer als 40 000 Cent, ohne Rundung als
    Kreuzmultiplikation gerechnet.
    @key p70/abs2 -/
def nichtGeringfuegig (einkommenJahrCent : Nat) : Bool := 12 * 40000 < einkommenJahrCent

/-- § 70 Abs 3: Zählt eine frühere Tat (Tag der Begehung) oder Verurteilung (Tag der Rechtskraft) für die folgende Tat am
    Tag `tat` noch? Sie bleibt außer Betracht, wenn bis zur folgenden Tat mehr als ein Jahr vergangen ist (Satz 1); Zeiten
    der behördlichen Anhaltung (`anhaltetage`) werden in die Frist nicht eingerechnet, verlängern sie also (Satz 2). Die
    Jahresfrist rechnet § 68.
    @key p70/abs3/satz1, p70/abs3/satz2 -/
def zaehltNoch (frueher tat : Datum) (anhaltetage : Nat) : Bool :=
  Datum.le tat (Datum.plusTage (letzterTagJahre frueher 1) anhaltetage)

/-- Eingaben zur Gewerbsmäßigkeit nach § 70. -/
structure Gewerbsmaessigkeit where
  /-- Abs 1 Einleitung: Führt der Täter die Tat in der Absicht aus, sich durch ihre wiederkehrende Begehung längere Zeit
      hindurch ein fortlaufendes Einkommen zu verschaffen (innere Tatseite, Tatfrage; `none`: nicht festgestellt)? -/
  absicht : Option Bool
  /-- Abs 1 Einleitung und Abs 2: das angestrebte Einkommen im Jahresdurchschnitt, in Cent im Jahr. -/
  angestrebtesEinkommenJahrCent : Nat
  /-- Abs 1 Z 1: unter Einsatz besonderer Fähigkeiten oder Mittel, die eine wiederkehrende Begehung nahelegen (Wertung). -/
  besondereFaehigkeitenOderMittel : Wertung
  /-- Abs 1 Z 2: zwei weitere solche Taten schon im Einzelnen geplant. -/
  zweiWeitereGeplant : Bool
  /-- Abs 1 Z 3: Tage der Begehung früherer solcher Taten. -/
  fruehereTaten : List Datum
  /-- Abs 1 Z 3: Tage der Rechtskraft früherer Verurteilungen wegen einer solchen Tat. -/
  fruehereVerurteilungen : List Datum
  /-- Tag der zu beurteilenden Tat. -/
  tat : Datum
  /-- Abs 3 Satz 2: Tage behördlicher Anhaltung in der Frist. -/
  anhaltetage : Nat
  deriving Repr

/-- § 70 Abs 1 Z 3 mit Abs 3: Hat der Täter bereits zwei solche Taten begangen oder ist er einmal wegen einer solchen
    Tat verurteilt worden, jeweils nur gezählt, was nach Abs 3 nicht außer Betracht bleibt?
    @key p70/abs1/z3 -/
def ziffer3 (g : Gewerbsmaessigkeit) : Bool :=
  2 ≤ (g.fruehereTaten.filter (fun d => zaehltNoch d g.tat g.anhaltetage)).length ||
    1 ≤ (g.fruehereVerurteilungen.filter (fun d => zaehltNoch d g.tat g.anhaltetage)).length

/-- § 70 Abs 1: Begeht der Täter die Tat gewerbsmäßig? Absicht (Einleitung) mit nicht bloß geringfügigem Einkommen
    (Abs 2) und eine der Ziffern: Z 1 (Wertung), Z 2 oder Z 3 (Tatsachen).
    @key p70/abs1/satz1, p70/abs1/z1, p70/abs1/z2 -/
def gewerbsmaessig (g : Gewerbsmaessigkeit) : Wertung :=
  Wertung.und (ausFeststellung g.absicht)
    (Wertung.und (Wertung.ofBool (nichtGeringfuegig g.angestrebtesEinkommenJahrCent))
      (Wertung.oder g.besondereFaehigkeitenOderMittel (Wertung.ofBool (g.zweiWeitereGeplant || ziffer3 g))))

/-- Musterfall: Absicht festgestellt, 6 000 Euro im Jahr angestrebt, zwei frühere Taten im selben Jahr. -/
def muster : Gewerbsmaessigkeit :=
  { absicht := some true, angestrebtesEinkommenJahrCent := 600000, besondereFaehigkeitenOderMittel := .offen,
    zweiWeitereGeplant := false, fruehereTaten := [⟨2026, 3, 1⟩, ⟨2026, 6, 1⟩], fruehereVerurteilungen := [],
    tat := ⟨2026, 12, 1⟩, anhaltetage := 0 }

/-- **Befund (§ 70 Abs 2, Grenzfall):** 4 800 Euro im Jahr sind 400 Euro im Monat und übersteigen die Grenze nicht;
    4 800,01 Euro übersteigen sie. -/
theorem einkommen_grenze_400 : nichtGeringfuegig 480000 = false ∧ nichtGeringfuegig 480001 = true := by decide

/-- **Befund (§ 70 Abs 3, Grenzfall):** Eine Tat am 1. 3. 2026 zählt für eine Tat am 1. 3. 2027 noch (genau ein Jahr),
    für eine am 2. 3. 2027 nicht mehr (mehr als ein Jahr). -/
theorem fruehere_tat_grenze_jahr :
    zaehltNoch ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ 0 = true ∧ zaehltNoch ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ 0 = false := by decide

/-- **Befund (§ 70 Abs 3 Satz 2):** Mit 30 Tagen Anhaltung zählt die Tat vom 1. 3. 2026 für eine Tat am 31. 3. 2027 noch,
    am 1. 4. 2027 nicht mehr. -/
theorem anhaltung_verlaengert_frist :
    zaehltNoch ⟨2026, 3, 1⟩ ⟨2027, 3, 31⟩ 30 = true ∧ zaehltNoch ⟨2026, 3, 1⟩ ⟨2027, 4, 1⟩ 30 = false ∧
    zaehltNoch ⟨2026, 3, 1⟩ ⟨2027, 3, 31⟩ 0 = false := by decide

/-- **Befund (RS0130850, Z 3):** Zwei frühere solche Taten binnen Jahresfrist erfüllen Z 3; liegt eine mehr als ein Jahr
    zurück, nicht mehr. -/
theorem z3_drei_taten_binnen_jahresfrist :
    ziffer3 muster = true ∧ ziffer3 { muster with fruehereTaten := [⟨2025, 3, 1⟩, ⟨2026, 6, 1⟩] } = false ∧
    ziffer3 { muster with fruehereTaten := [], fruehereVerurteilungen := [⟨2026, 1, 10⟩] } = true := by decide

/-- **Befund (feststehend schlägt offen):** Steht fest, dass die Absicht fehlt, ist die Tat nicht gewerbsmäßig, auch
    wenn die Z 1 offen ist. -/
theorem ohne_absicht_nie_gewerbsmaessig (g : Gewerbsmaessigkeit) (h : g.absicht = some false) :
    gewerbsmaessig g = .nein := by
  simp [gewerbsmaessig, ausFeststellung, h, Wertung.ofBool, Wertung.und]

/-- **Befund:** Ist das angestrebte Einkommen geringfügig, ist die Tat nicht gewerbsmäßig, gleich wie die Absicht steht. -/
theorem geringfuegig_nie_gewerbsmaessig (g : Gewerbsmaessigkeit) (h : nichtGeringfuegig g.angestrebtesEinkommenJahrCent = false) :
    gewerbsmaessig g = .nein := by
  unfold gewerbsmaessig
  rw [h]
  cases ausFeststellung g.absicht <;> rfl

/-- **Befund:** Steht keine der drei Ziffern fest (Z 1 verneint, Z 2 und Z 3 nicht erfüllt), ist die Tat nicht
    gewerbsmäßig. -/
theorem ohne_ziffer_nicht_gewerbsmaessig :
    gewerbsmaessig { muster with fruehereTaten := [], besondereFaehigkeitenOderMittel := .nein } = .nein := by decide

/-- Nicht-Leerheit: gewerbsmäßig (Z 3), offen (Absicht nicht festgestellt), nicht gewerbsmäßig (Einkommen geringfügig). -/
theorem beispiel_gewerbsmaessig :
    gewerbsmaessig muster = .ja ∧ gewerbsmaessig { muster with absicht := none } = .offen ∧
    gewerbsmaessig { muster with angestrebtesEinkommenJahrCent := 480000 } = .nein ∧
    gewerbsmaessig { muster with fruehereTaten := [], zweiWeitereGeplant := true } = .ja := by decide

/-! ## § 71: Schädliche Neigung -/

/-- § 71: Mit Strafe bedrohte Handlungen beruhen auf der gleichen schädlichen Neigung, wenn sie gegen dasselbe Rechtsgut
    gerichtet oder auf gleichartige verwerfliche Beweggründe oder auf den gleichen Charaktermangel zurückzuführen sind. Jedes
    Kriterium ist eine Wertung des Einzelfalls (RS0092047, RS0092151).
    @key p71/t1 -/
def gleicheSchaedlicheNeigung (dasselbeRechtsgut gleichartigeBeweggruende gleicherCharaktermangel : Wertung) : Wertung :=
  Wertung.oder dasselbeRechtsgut (Wertung.oder gleichartigeBeweggruende gleicherCharaktermangel)

/-- **Befund (RS0092047):** Jedes der drei Kriterien genügt für sich allein. -/
theorem neigung_ein_kriterium_genuegt (a b c : Wertung) :
    gleicheSchaedlicheNeigung .ja b c = .ja ∧ gleicheSchaedlicheNeigung a .ja c = .ja ∧
    gleicheSchaedlicheNeigung a b .ja = .ja := by
  cases a <;> cases b <;> cases c <;> decide

/-- **Befund:** Keine gleiche schädliche Neigung nur, wenn alle drei Kriterien verneint sind. -/
theorem neigung_nein_gdw (a b c : Wertung) :
    gleicheSchaedlicheNeigung a b c = .nein ↔ (a = .nein ∧ b = .nein ∧ c = .nein) := by
  cases a <;> cases b <;> cases c <;> decide

/-! ## § 73: Ausländische Verurteilungen -/

/-- § 73: Steht eine ausländische Verurteilung einer inländischen gleich? Nicht, wenn das Gesetz ausdrücklich auf die
    Verurteilung durch ein inländisches Gericht abstellt; sonst, wenn die Tat auch nach österreichischem Recht gerichtlich
    strafbar ist und das Verfahren den Grundsätzen des Art 6 EMRK entsprach (Wertung).
    @key p73/t1 -/
def gleichgestellt (gesetzVerlangtInland auchInOesterreichStrafbar : Bool) (art6Entsprochen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (!gesetzVerlangtInland && auchInOesterreichStrafbar)) art6Entsprochen

/-- RS0122198: Art 6 EMRK ist bei einem Urteil eines Konventionsstaats mangels gegenteiliger Beweisergebnisse
    anzunehmen; sonst bleibt die Frage offen (das Modell erfindet kein „nein“). -/
def art6Vermutung (konventionsstaat gegenteiligeBeweisergebnisse : Bool) : Wertung :=
  if konventionsstaat && !gegenteiligeBeweisergebnisse then .ja else .offen

/-- **Befund (RS0122198):** Eine Verurteilung eines Konventionsstaats wegen einer auch in Österreich gerichtlich
    strafbaren Tat steht einer inländischen gleich, wenn nichts dagegen spricht und das Gesetz nicht ausdrücklich auf ein
    inländisches Urteil abstellt; stellt es darauf ab, nie. -/
theorem art6_vermutung_konventionsstaat :
    gleichgestellt false true (art6Vermutung true false) = .ja ∧
    gleichgestellt false true (art6Vermutung false false) = .offen ∧
    gleichgestellt false true (art6Vermutung true true) = .offen := by decide

/-- **Befund:** Stellt das Gesetz ausdrücklich auf ein inländisches Gericht ab, steht die ausländische Verurteilung nicht
    gleich, wie auch immer das Verfahren war. -/
theorem inland_verlangt_nie_gleich (s : Bool) (a : Wertung) : gleichgestellt true s a = .nein := by
  cases s <;> cases a <;> rfl

/-- **Befund:** Ist die Tat in Österreich nicht gerichtlich strafbar, steht die Verurteilung nicht gleich. -/
theorem nicht_strafbar_nie_gleich (i : Bool) (a : Wertung) : gleichgestellt i false a = .nein := by
  cases i <;> cases a <;> rfl

/-! ## § 74 Abs 1 Z 1 und Z 3: Altersgrenzen -/

/-- § 74 Abs 1 Z 1: unmündig ist, wer das vierzehnte Lebensjahr noch nicht vollendet hat (`alter`: vollendete Lebensjahre).
    @key p74/abs1/satz1, p74/abs1/z1 -/
def unmuendig (alter : Nat) : Bool := alter < 14

/-- § 74 Abs 1 Z 3: minderjährig ist, wer das achtzehnte Lebensjahr noch nicht vollendet hat.
    @key p74/abs1/z3 -/
def minderjaehrig (alter : Nat) : Bool := alter < 18

/-- **Befund (Grenzfall Z 1):** mit 13 vollendeten Jahren unmündig, ab dem vierzehnten Geburtstag nicht mehr. -/
theorem unmuendig_grenze : unmuendig 13 = true ∧ unmuendig 14 = false := by decide

/-- **Befund (Grenzfall Z 3):** mit 17 vollendeten Jahren minderjährig, ab dem achtzehnten Geburtstag nicht mehr. -/
theorem minderjaehrig_grenze : minderjaehrig 17 = true ∧ minderjaehrig 18 = false := by decide

/-- **Befund:** Jeder Unmündige ist minderjährig; Jugendliche zwischen 14 und 18 sind minderjährig, aber nicht unmündig. -/
theorem unmuendig_ist_minderjaehrig (a : Nat) (h : unmuendig a = true) : minderjaehrig a = true := by
  simp [unmuendig, minderjaehrig] at *
  omega

/-! ## § 74 Abs 1 Z 4 und Z 4a: Beamter und Amtsträger -/

/-- Rechtsträger, in dessen Namen jemand handelt (§ 74 Abs 1 Z 4 und Z 4a lit b). -/
inductive Traeger where
  /-- Bund, Land, Gemeindeverband, Gemeinde. -/
  | gebietskoerperschaft
  /-- andere Person des öffentlichen Rechts (ohne Kirchen und Religionsgesellschaften). -/
  | anderePersonOeffentlichenRechts
  /-- Kirche oder Religionsgesellschaft. -/
  | kircheOderReligionsgesellschaft
  /-- anderer Staat oder internationale Organisation (nur Z 4a lit b). -/
  | andererStaatOderInternational
  /-- keiner davon. -/
  | privat
  deriving DecidableEq, Repr

/-- § 74 Abs 1 Z 4: Beamter ist, wer bestellt ist, im Namen des Bundes, eines Landes, eines Gemeindeverbandes, einer
    Gemeinde oder einer anderen Person des öffentlichen Rechtes (ausgenommen Kirche oder Religionsgesellschaft) als deren
    Organ Rechtshandlungen vorzunehmen (`organFuerRechtshandlungen`), oder sonst mit Aufgaben der Bundes-, Landes- oder
    Gemeindeverwaltung betraut ist (`mitVerwaltungBetraut`, Wertung: die Abgrenzung der Verwaltungsaufgaben ist eine
    Rechtsfrage des Einzelfalls, RS0091983 ist nicht übernommen); als Beamter gilt auch, wer bei einem Einsatz im Inland
    einem österreichischen Beamten gleichgestellt ist (`gleichgestellt`).
    @key p74/abs1/z4 -/
def beamter (t : Traeger) (organFuerRechtshandlungen : Bool) (mitVerwaltungBetraut : Wertung) (gleichgestellt : Bool) :
    Wertung :=
  Wertung.oder
    (Wertung.ofBool (((t == .gebietskoerperschaft || t == .anderePersonOeffentlichenRechts) && organFuerRechtshandlungen) ||
      gleichgestellt))
    mitVerwaltungBetraut

/-- **Befund (Z 4 „ausgenommen einer Kirche oder Religionsgesellschaft“):** Das Organ einer Kirche ist als solches kein
    Beamter; das Organ einer Gemeinde schon, auch wenn offen ist, ob es sonst mit Verwaltungsaufgaben betraut ist. -/
theorem kirche_kein_beamter :
    beamter .kircheOderReligionsgesellschaft true .nein false = .nein ∧
    beamter .gebietskoerperschaft true .nein false = .ja ∧
    beamter .anderePersonOeffentlichenRechts true .nein false = .ja ∧
    beamter .privat true .nein false = .nein ∧ beamter .andererStaatOderInternational true .nein false = .nein ∧
    beamter .gebietskoerperschaft true .offen false = .ja ∧
    beamter .gebietskoerperschaft false .offen false = .offen := by decide

/-- Die zwei Lesarten der aneinandergereihten Relativsätze in § 74 Abs 1 Z 4a lit d (siehe „Spannungen“). -/
inductive Lesart74Z4aLitD where
  /-- Beteiligung von mindestens 50 % und Betrieb oder Beherrschung müssen zusammen vorliegen. -/
  | kumulativ
  /-- Jeder Relativsatz genügt für sich. -/
  | jederFuerSich
  deriving DecidableEq, Repr

/-- „mit mindestens 50 vH … beteiligt“: der Anteil der Gebietskörperschaften am Kapital als Bruch `anteil / kapital`
    (beliebige Einheit, etwa Cent), damit auch 49,95 vH ausdrückbar sind; mittelbare und unmittelbare Anteile
    zusammengerechnet. Ohne Kapital (`kapital = 0`) oder bei einem Anteil über dem Kapital (Fehleingabe) keine
    Beteiligung. -/
def beteiligtMindestensHaelfte (anteil kapital : Nat) : Bool :=
  0 < kapital && decide (anteil ≤ kapital) && decide (kapital ≤ 2 * anteil)

/-- § 74 Abs 1 Z 4a lit d, Unternehmen: Beteiligung der Gebietskörperschaften von mindestens 50 vH des Kapitals, Betrieb
    oder tatsächliche Beherrschung durch eine solche Gebietskörperschaft (Wertung: „tatsächlich beherrscht“ ist ein
    unbestimmter Begriff), jedenfalls aber Prüfung der Gebarung durch den Rechnungshof oder eine gleichartige
    Einrichtung (Tatsache).
    @key p74/abs1/z4a/litd -/
def unternehmenLitD (l : Lesart74Z4aLitD) (anteil kapital : Nat) (betriebenOderBeherrscht : Wertung)
    (rechnungshofkontrolle : Bool) : Wertung :=
  let beteiligt := Wertung.ofBool (beteiligtMindestensHaelfte anteil kapital)
  Wertung.oder
    (match l with
      | .kumulativ => Wertung.und beteiligt betriebenOderBeherrscht
      | .jederFuerSich => Wertung.oder beteiligt betriebenOderBeherrscht)
    (Wertung.ofBool rechnungshofkontrolle)

/-- § 74 Abs 1 Z 4a: Amtsträger ist, wer für einen Rechtsträger nach lit b Aufgaben der Gesetzgebung, Verwaltung oder
    Justiz als Organ oder Dienstnehmer wahrnimmt oder Unionsbeamter ist (`litB`), sonst im Namen dieser Körperschaften
    befugt ist, in Vollziehung der Gesetze Amtsgeschäfte vorzunehmen (`litC`), oder als Organ oder Bediensteter eines
    Unternehmens nach lit d tätig ist (`litDUnternehmen`). Die besondere Fallgruppe für die §§ 168g, 304, 305, 307, 307a
    (finanzielle Interessen der Union) steckt im Wert `litB`.
    @key p74/abs1/z4a/satz1, p74/abs1/z4a/litb, p74/abs1/z4a/litc -/
def amtstraeger (litB litC : Bool) (litDUnternehmen : Wertung) (organOderBediensteter : Bool) : Wertung :=
  Wertung.oder (Wertung.ofBool (litB || litC)) (Wertung.und litDUnternehmen (Wertung.ofBool organOderBediensteter))

/-- **Befund (Grenzfall 50 vH):** 49,95 vH Beteiligung genügen nach keiner Lesart, genau 50 vH mit Beherrschung nach
    beiden. -/
theorem lit_d_grenze :
    unternehmenLitD .jederFuerSich 4995 10000 .nein false = .nein ∧
    unternehmenLitD .kumulativ 5000 10000 .ja false = .ja ∧
    unternehmenLitD .kumulativ 4995 10000 .ja false = .nein ∧
    unternehmenLitD .jederFuerSich 5000 10000 .nein false = .ja ∧
    unternehmenLitD .jederFuerSich 0 0 .nein false = .nein ∧
    unternehmenLitD .jederFuerSich 11 10 .nein false = .nein := by decide

/-- **Befund (Lesarten):** Ein Unternehmen mit 60 % öffentlicher Beteiligung ohne Betrieb oder Beherrschung durch die
    Gebietskörperschaft fällt nur nach der Lesart `jederFuerSich` unter lit d; ist die Beherrschung offen, bleibt es nach
    der kumulativen Lesart offen. -/
theorem lesarten_lit_d_verschieden :
    unternehmenLitD .kumulativ 60 100 .nein false = .nein ∧ unternehmenLitD .jederFuerSich 60 100 .nein false = .ja ∧
    unternehmenLitD .kumulativ 60 100 .offen false = .offen ∧
    unternehmenLitD .jederFuerSich 40 100 .ja false = .ja := by
  decide

/-- **Befund („jedenfalls aber“):** Rechnungshofkontrolle genügt in beiden Lesarten, auch ohne jede Beteiligung und bei
    offener Beherrschung. -/
theorem rechnungshof_genuegt_jedenfalls (l : Lesart74Z4aLitD) (w : Wertung) : unternehmenLitD l 0 1 w true = .ja := by
  cases l <;> cases w <;> rfl

/-- Nicht-Leerheit: Amtsträger nach lit d; kein Amtsträger ohne Tätigkeit als Organ oder Bediensteter. -/
theorem beispiel_amtstraeger :
    amtstraeger false false (unternehmenLitD .kumulativ 1 1 .ja false) true = .ja ∧
    amtstraeger false false .ja false = .nein ∧ amtstraeger false false .offen true = .offen := by decide

/-! ## § 74 Abs 1 Z 4c: Schiedsrichter -/

/-- Sitz eines Schiedsgerichts nach den §§ 577 ff ZPO. -/
inductive Schiedssitz where
  | inland
  | nochNichtBestimmt
  | ausland
  deriving DecidableEq, Repr

/-- § 74 Abs 1 Z 4c: Ein Schiedsrichter ist österreichischer Schiedsrichter, wenn der Sitz des Schiedsgerichts im Inland
    liegt oder noch nicht bestimmt ist; mit Sitz im Ausland ist er (nicht österreichischer) Schiedsrichter.
    @key p74/abs1/z4c -/
def oesterreichischerSchiedsrichter : Schiedssitz → Bool
  | .inland => true
  | .nochNichtBestimmt => true
  | .ausland => false

/-- **Befund:** Auch bei noch nicht bestimmtem Sitz ist der Schiedsrichter österreichischer Schiedsrichter. -/
theorem schiedsrichter_sitz :
    oesterreichischerSchiedsrichter .nochNichtBestimmt = true ∧ oesterreichischerSchiedsrichter .ausland = false := by
  decide

/-! ## § 74 Abs 1 Z 5: Gefährliche Drohung -/

/-- Das angedrohte Übel nach § 74 Abs 1 Z 5. -/
inductive Uebel where
  | koerper
  | freiheit
  | ehre
  | vermoegen
  /-- Verletzung des höchstpersönlichen Lebensbereiches durch Zugänglichmachen, Bekanntgeben oder Veröffentlichen von
      Tatsachen oder Bildaufnahmen. -/
  | hoechstpersoenlichDurchVeroeffentlichung
  /-- Verletzung des höchstpersönlichen Lebensbereiches auf andere Weise. -/
  | hoechstpersoenlichSonst
  /-- Ein anderes Übel. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Gegen wen sich das angedrohte Übel richtet (§ 74 Abs 1 Z 5 letzter Halbsatz). -/
inductive Adressat where
  | bedrohterSelbst
  | angehoeriger
  | schutzbefohlenerOderNahestehend
  deriving DecidableEq, Repr

/-- Ist das Übel eines nach § 74 Abs 1 Z 5? -/
def uebelErfasst : Uebel → Bool
  | .koerper | .freiheit | .ehre | .vermoegen | .hoechstpersoenlichDurchVeroeffentlichung => true
  | .hoechstpersoenlichSonst | .sonstiges => false

/-- § 74 Abs 1 Z 5: gefährliche Drohung ist eine Drohung mit einem Übel nach `uebelErfasst`, die geeignet ist, dem Bedrohten
    mit Rücksicht auf die Verhältnisse und seine persönliche Beschaffenheit oder die Wichtigkeit des angedrohten Übels
    begründete Besorgnisse einzuflößen (`eignung`, Rechtsfrage nach RS0092538), ohne Unterschied, gegen wen sich das Übel
    richtet: der Adressat ist gewollt ohne Einfluss (`drohung_adressat_unerheblich`).
    @key p74/abs1/z5 -/
def gefaehrlicheDrohung (u : Uebel) (_adressat : Adressat) (eignung : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (uebelErfasst u)) eignung

/-- **Befund (Z 5 „ohne Unterschied“):** Der Adressat des Übels ändert nichts. -/
theorem drohung_adressat_unerheblich (u : Uebel) (a b : Adressat) (e : Wertung) :
    gefaehrlicheDrohung u a e = gefaehrlicheDrohung u b e := rfl

/-- **Befund:** Die Drohung, Privates auf andere Weise als durch Bekanntgeben, Zugänglichmachen oder Veröffentlichen zu
    verletzen, ist keine gefährliche Drohung nach Z 5; die Drohung, Bilder zu veröffentlichen, kann es sein. -/
theorem hoechstpersoenlich_nur_durch_veroeffentlichung (a : Adressat) :
    gefaehrlicheDrohung .hoechstpersoenlichSonst a .ja = .nein ∧
    gefaehrlicheDrohung .hoechstpersoenlichDurchVeroeffentlichung a .ja = .ja := by
  cases a <;> decide

/-! ## § 74 Abs 1 Z 6, Z 7, Z 9 und Abs 3 -/

/-- § 74 Abs 1 Z 6: Entgelt ist jede einer Bewertung in Geld zugängliche Gegenleistung, auch wenn sie einer anderen Person
    zugute kommen soll als der, der sie angeboten oder gegeben wird. Der Empfänger ist gewollt ohne Einfluss.
    @key p74/abs1/z6 -/
def entgelt (inGeldBewertbar : Bool) (_kommtDrittemZugute : Bool) : Bool := inGeldBewertbar

/-- **Befund (Z 6):** Ob die Gegenleistung einem Dritten zugute kommt, ändert nichts. -/
theorem entgelt_empfaenger_unerheblich (b : Bool) : entgelt b true = entgelt b false := rfl

/-- § 74 Abs 1 Z 7: Urkunde ist eine Schrift, die errichtet worden ist, um ein Recht oder ein Rechtsverhältnis zu
    begründen, abzuändern oder aufzuheben (`zweckRecht`) oder eine Tatsache von rechtlicher Bedeutung zu beweisen
    (`zweckBeweis`).
    @key p74/abs1/z7 -/
def urkunde (schrift zweckRecht zweckBeweis : Bool) : Bool := schrift && (zweckRecht || zweckBeweis)

/-- **Befund (Z 7):** Ohne Schrift keine Urkunde, ohne einen der Zwecke ebenso nicht. -/
theorem urkunde_beispiele :
    urkunde true false true = true ∧ urkunde false true true = false ∧ urkunde true false false = false := by decide

/-- § 74 Abs 1 Z 9: Prostitution ist die Vornahme oder Duldung geschlechtlicher Handlungen am eigenen Körper gegen Entgelt
    durch eine minderjährige Person (lit a) oder durch eine volljährige Person in der Absicht, sich oder einem Dritten
    durch die wiederkehrende Vornahme oder Duldung eine fortlaufende Einnahme zu verschaffen (lit b).
    @key p74/abs1/z9/satz1, p74/abs1/z9/lita, p74/abs1/z9/litb -/
def prostitution (geschlechtlicheHandlungGegenEntgelt : Bool) (alter : Nat) (absichtFortlaufendeEinnahme : Bool) : Bool :=
  geschlechtlicheHandlungGegenEntgelt && (minderjaehrig alter || absichtFortlaufendeEinnahme)

/-- **Befund (Z 9, Grenzfall 18 Jahre):** Bei einer Siebzehnjährigen genügt die einmalige entgeltliche Handlung, bei einer
    Achtzehnjährigen braucht es die Absicht fortlaufender Einnahme. -/
theorem prostitution_grenze :
    prostitution true 17 false = true ∧ prostitution true 18 false = false ∧ prostitution true 18 true = true := by
  decide

/-- § 74 Abs 3: Leitende Angestellte sind Angestellte, denen ein maßgeblicher Einfluss auf die Geschäftsführung zusteht
    (Satz 1, Wertung); ihnen stehen Geschäftsführer, Mitglieder des Vorstands oder Aufsichtsrats und Prokuristen ohne
    Angestelltenverhältnis gleich (Satz 2).
    @key p74/abs3/satz1, p74/abs3/satz2 -/
def leitend (angestellt : Bool) (massgeblicherEinfluss : Wertung) (organOderProkuristOhneAnstellung : Bool) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool angestellt) massgeblicherEinfluss) (Wertung.ofBool organOderProkuristOhneAnstellung)

/-- **Befund (Abs 3 Satz 2):** Ein Geschäftsführer ohne Angestelltenverhältnis steht gleich, ohne dass es auf den Einfluss
    ankommt. -/
theorem geschaeftsfuehrer_gleichgestellt (e : Wertung) : leitend false e true = .ja := by
  cases e <;> rfl

/-! ## § 74 Abs 1 Z 4b, Z 4d, Z 8, Z 10, Z 11 und Abs 2 -/

/-- § 74 Abs 1 Z 4b: Unionsbeamter ist, wer Beamter oder sonstiger Bediensteter im Sinne des Statuts oder der
    Beschäftigungsbedingungen der Europäischen Union ist (`nachStatut`, Tatsache), wer der Union von den Mitgliedstaaten
    oder von öffentlichen oder privaten Einrichtungen zur Verfügung gestellt wird (`zurVerfuegungGestellt`) und dort mit
    Aufgaben betraut ist, die den Aufgaben der Unionsbediensteten entsprechen (`aufgabenEntsprechen`, Wertung), sowie,
    soweit das Statut nicht gilt, wer Mitglied oder Bediensteter eines nach dem AEUV oder EUV errichteten Organs, einer
    Einrichtung oder sonstigen Stelle der Union ist (`organOderEinrichtungDerUnion`).
    @key p74/abs1/z4b -/
def unionsbeamter (nachStatut zurVerfuegungGestellt : Bool) (aufgabenEntsprechen : Wertung)
    (organOderEinrichtungDerUnion : Bool) : Wertung :=
  Wertung.oder (Wertung.ofBool (nachStatut || organOderEinrichtungDerUnion))
    (Wertung.und (Wertung.ofBool zurVerfuegungGestellt) aufgabenEntsprechen)

/-- **Befund (Z 4b):** Jede der drei Gruppen genügt für sich; wer zur Verfügung gestellt ist, ist es nur mit
    entsprechenden Aufgaben. -/
theorem unionsbeamter_gruppen :
    unionsbeamter true false .nein false = .ja ∧ unionsbeamter false false .ja true = .ja ∧
    unionsbeamter false true .ja false = .ja ∧ unionsbeamter false true .nein false = .nein ∧
    unionsbeamter false true .offen false = .offen ∧ unionsbeamter false false .ja false = .nein := by decide

/-- Angestrebte Funktion eines Kandidaten (§ 74 Abs 1 Z 4d). -/
inductive Funktion74 where
  /-- Funktion als Amtsträger (Z 4a). -/
  | amtstraeger
  /-- vergleichbare Position: oberstes Vollzugsorgan des Bundes oder eines Bundeslandes. -/
  | oberstesVollzugsorgan
  /-- vergleichbare Position: Organ zur Kontrolle der Gesetzmäßigkeit der Vollziehung. -/
  | kontrollorgan
  /-- eine andere Funktion. -/
  | andere
  deriving DecidableEq, Repr

/-- § 74 Abs 1 Z 4d: Kandidat für ein Amt ist, wer sich in einem Wahlkampf, Bewerbungs- oder Auswahlverfahren
    (`imVerfahren`) zu einer der genannten Funktionen befindet, sofern die Erlangung der Funktion nicht gänzlich
    unwahrscheinlich ist (Wertung).
    @key p74/abs1/z4d -/
def kandidat (imVerfahren : Bool) (f : Funktion74) (nichtGaenzlichUnwahrscheinlich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (imVerfahren && f != .andere)) nichtGaenzlichUnwahrscheinlich

/-- **Befund (Z 4d):** Ohne Verfahren oder für eine andere Funktion kein Kandidat, gleich wie wahrscheinlich die Wahl ist;
    sonst entscheidet die Wertung. -/
theorem kandidat_grenzen (w : Wertung) :
    kandidat false .amtstraeger w = .nein ∧ kandidat true .andere w = .nein ∧
    kandidat true .oberstesVollzugsorgan w = w ∧ kandidat true .kontrollorgan w = w ∧ kandidat true .amtstraeger w = w := by
  cases w <;> decide

/-- § 74 Abs 1 Z 10: Unbares Zahlungsmittel sind körperliche oder nichtkörperliche Vorrichtungen, Gegenstände oder
    Aufzeichnungen, ausgenommen gesetzliche Zahlungsmittel, die vor Fälschung oder missbräuchlicher Verwendung geschützt
    sind und dem Inhaber oder Nutzer ermöglichen, Geld oder monetäre Werte zu übertragen, auch mittels digitaler
    Tauschmittel. Körperlich oder nicht und digitale Tauschmittel sind keine eigenen Eingaben, weil der Text sie
    gleichstellt.
    @key p74/abs1/z10 -/
def unbaresZahlungsmittel (gesetzlichesZahlungsmittel geschuetzt ermoeglichtUebertragung : Bool) : Bool :=
  !gesetzlichesZahlungsmittel && geschuetzt && ermoeglichtUebertragung

/-- **Befund (Z 10):** Eine geschützte Bankkarte ist ein unbares Zahlungsmittel, Bargeld als gesetzliches Zahlungsmittel
    nicht; ohne Schutz oder ohne Übertragungsfunktion ebenso nicht. -/
theorem unbares_zahlungsmittel_grenzen :
    unbaresZahlungsmittel false true true = true ∧
    unbaresZahlungsmittel true true true = false ∧
    unbaresZahlungsmittel false false true = false ∧
    unbaresZahlungsmittel false true false = false := by decide

/-- Bereiche des § 74 Abs 1 Z 11. -/
inductive Bereich74 where
  /-- Aufrechterhaltung der öffentlichen Sicherheit. -/
  | oeffentlicheSicherheit
  /-- Landesverteidigung. -/
  | landesverteidigung
  /-- Schutz der Zivilbevölkerung gegen Kriegsgefahren. -/
  | zivilschutz
  /-- Funktionsfähigkeit öffentlicher Informations- und Kommunikationstechnologie. -/
  | informationsUndKommunikationstechnologie
  /-- Verhütung oder Bekämpfung von Katastrophen. -/
  | katastrophen
  /-- öffentlicher Gesundheitsdienst. -/
  | gesundheitsdienst
  /-- öffentliche Versorgung mit Wasser, Energie sowie lebenswichtigen Gütern. -/
  | versorgung
  /-- öffentliches Abfallentsorgungs- und Kanalwesen. -/
  | abfallUndKanal
  /-- öffentlicher Verkehr. -/
  | verkehr
  deriving DecidableEq, Repr

/-- § 74 Abs 1 Z 11: Kritische Infrastruktur sind Einrichtungen, Anlagen, Systeme oder Teile davon, die für einen der
    aufgezählten Bereiche (`bereich`, `none`: keiner davon) eine wesentliche Bedeutung haben (Wertung).
    @key p74/abs1/z11 -/
def kritischeInfrastruktur (bereich : Option Bereich74) (wesentlicheBedeutung : Wertung) : Wertung :=
  match bereich with
  | none => .nein
  | some _ => wesentlicheBedeutung

/-- **Befund (Z 11):** Ohne einen der Bereiche keine kritische Infrastruktur; sonst entscheidet die wesentliche Bedeutung. -/
theorem kritische_infrastruktur (b : Bereich74) (w : Wertung) :
    kritischeInfrastruktur none w = .nein ∧ kritischeInfrastruktur (some b) w = w := ⟨rfl, rfl⟩

/-! ## Schnittstelle für Offen-Ausgänge -/

/-- **Satz (Monotonie, § 71):** Wer ein offenes Kriterium entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem neigung_monoton :
    Monoton (fun p : Wertung × Wertung × Wertung => gleicheSchaedlicheNeigung p.1 p.2.1 p.2.2) := by
  intro ⟨a, b, c⟩ ⟨a', b', c'⟩ h
  obtain ⟨ha, hb, hc⟩ := h
  exact Wertung.oder_mono ha (Wertung.oder_mono hb hc)

/-- **Befund (Z 4, Z 4a, Z 6, Abs 3):** Jede Fallgruppe genügt für sich; Entgelt hängt nur an der Bewertbarkeit in Geld;
    ohne Anstellung zählt der Einfluss nicht. -/
theorem fallgruppen_je_fuer_sich :
    beamter .kircheOderReligionsgesellschaft false .ja false = .ja ∧
    beamter .kircheOderReligionsgesellschaft false .nein true = .ja ∧
    amtstraeger true false .nein false = .ja ∧ amtstraeger false true .nein false = .ja ∧
    amtstraeger false false .ja false = .nein ∧
    entgelt true false = true ∧ entgelt false false = false ∧
    leitend true .ja false = .ja ∧ leitend false .ja false = .nein ∧ leitend true .offen false = .offen := by decide

end AustrianLawLean.StGB.Begriffsbestimmungen
