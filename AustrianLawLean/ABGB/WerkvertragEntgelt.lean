import AustrianLawLean.KSchG.Werkleistungen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Werkvertrag: Mitwirkung, Gefahr, Fälligkeit, Kostenvoranschlag und Sicherstellung (§§ 1168 Abs 2, 1168a, 1170, 1170a, 1170b ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1168 (`NOR12018908`, Überschrift „Vereitlung der Ausführung“), § 1168a (`NOR12018909`), § 1170 (`NOR12018911`, Überschrift „Entrichtung des Entgelts“), § 1170a (`NOR12018912`) und § 1170b (`NOR40070129`, Überschrift „Sicherstellung bei Bauverträgen“), im Sechsundzwanzigsten Hauptstück, Abschnitt „2. Werkvertrag.“. Abs 1 des § 1168 (Entgelt bei Vereitlung durch Umstände auf Seiten des Bestellers) ist in `KSchG.Werkleistungen` modelliert und wird hier nur zitiert und verwendet; die Ausführung, die Fürsorgepflicht, den Tod und den Verlagsvertrag (§§ 1165 bis 1167, 1169, 1171, 1172) regelt `ABGB.Werkvertrag`.

Zitate:
* **§ 1168 Abs 1 ABGB (nur zitiert, siehe `KSchG.Werkleistungen`):** „Unterbleibt die Ausführung des Werkes, so gebührt dem Unternehmer gleichwohl das vereinbarte Entgelt, wenn er zur Leistung bereit war und durch Umstände, die auf Seite des Bestellers liegen daran verhindert worden ist; er muß sich jedoch anrechnen, was er infolge Unterbleibens der Arbeit erspart oder durch anderweitige Verwendung erworben oder zu erwerben absichtlich versäumt hat. Wurde er infolge solcher Umstände durch Zeitverlust bei der Ausführung des Werkes verkürzt, so gebührt ihm angemessene Entschädigung.“
* **§ 1168 Abs 2 ABGB:** „Unterbleibt eine zur Ausführung des Werkes erforderliche Mitwirkung des Bestellers, so ist der Unternehmer auch berechtigt, ihm zu Nachholung eine angemessenen Frist zu setzen mit der Erklärung, daß nach fruchtlosem Verstreichen der Frist der Vertrag als aufgehoben gelte.“
* **§ 1168a ABGB:** „Geht das Werk vor seiner Übernahme durch einen bloßen Zufall zugrunde, so kann der Unternehmer kein Entgelt verlangen. Der Verlust des Stoffes trifft denjenigen Teil, der ihn beigestellt hat. Mißlingt aber das Werk infolge offenbarer Untauglichkeit des vom Besteller gegebenen Stoffes oder offenbar unrichtiger Anweisungen des Bestellers, so ist der Unternehmer für den Schaden verantwortlich, wenn er den Besteller nicht gewarnt hat.“
* **§ 1170 ABGB:** „In der Regel ist das Entgelt nach vollendetem Werk zu entrichten. Wird aber das Werk in gewissen Abteilungen verrichtet oder sind Auslagen damit verbunden, die der Unternehmer nicht auf sich genommen hat, so ist dieser befugt, einen verhältnismäßigen Teil des Entgelts und den Ersatz der gemachten Auslagen schon vorher zu fordern.“
* **§ 1170a Abs 1 ABGB:** „Ist dem Vertrage ein Kostenvoranschlag unter ausdrücklicher Gewährleistung für seine Richtigkeit zugrunde gelegt, so kann der Unternehmer auch bei unvorhergesehener Größe oder Kostspieligkeit der veranschlagten Arbeiten keine Erhöhung des Entgelts fordern.“
* **§ 1170a Abs 2 ABGB:** „Ist ein Voranschlag ohne Gewährleistung zugrunde gelegt und erweist sich eine beträchtliche Überschreitung als unvermeidlich, so kann der Besteller unter angemessener Vergütung der vom Unternehmer geleisteten Arbeit vom Vertrage zurücktreten. Sobald sich eine solche Überschreitung als unvermeidlich herausstellt, hat der Unternehmer dies dem Besteller unverzüglich anzuzeigen, widrigenfalls er jeden Anspruch wegen der Mehrarbeiten verliert.“
* **§ 1170b Abs 1 ABGB:** „Der Unternehmer eines Bauwerks, einer Außenanlage zu einem Bauwerk oder eines Teils hievon kann vom Besteller ab Vertragsabschluss für das noch ausstehende Entgelt eine Sicherstellung bis zur Höhe eines Fünftels des vereinbarten Entgelts, bei Verträgen, die innerhalb von drei Monaten zu erfüllen sind, aber bis zur Höhe von zwei Fünfteln des vereinbarten Entgelts, verlangen. Dieses Recht kann nicht abbedungen werden. Als Sicherstellung können Bargeld, Bareinlagen, Sparbücher, Bankgarantien oder Versicherungen dienen. Die Kosten der Sicherstellung hat der Sicherungsnehmer zu tragen, soweit sie pro Jahr zwei von Hundert der Sicherungssumme nicht übersteigen. Die Kostentragungspflicht entfällt, wenn die Sicherheit nur mehr wegen Einwendungen des Bestellers gegen den Entgeltanspruch aufrechterhalten werden muss und die Einwendungen sich als unbegründet erweisen.“
* **§ 1170b Abs 2 ABGB:** „Sicherstellungen nach Abs. 1 sind binnen angemessener, vom Unternehmer festzusetzender Frist zu leisten. Kommt der Besteller dem Verlangen des Unternehmers auf Leistung einer Sicherstellung nicht, nicht ausreichend oder nicht rechtzeitig nach, so kann der Unternehmer seine Leistung verweigern und unter Setzung einer angemessenen Nachfrist die Vertragsaufhebung erklären (§ 1168 Abs. 2).“
* **§ 1170b Abs 3 ABGB:** „Abs. 1 und 2 gelten nicht, wenn der Werkbesteller eine juristische Person des öffentlichen Rechts oder ein Verbraucher im Sinne des § 1 Abs. 1 Z 2 und Abs. 3 KSchG ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1168 (103 Treffer), § 1168a (127 Treffer), § 1170 (167 Treffer) und § 1170a (49 Treffer): jeweils die ersten zehn Treffer gelesen, die übrigen nicht abgefragt; § 1170b: 9 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **§ 1168, OGH RS0021809** (`ECLI:AT:OGH0002:1976:RS0021809`): »Der Unternehmer hat keinen Anspruch auf Ausführung oder Vollendung des Werkes, ein Recht auf Beschäftigung steht ihm nicht zu.« (Anfang des Rechtssatzes.) **RS0021782** (`ECLI:AT:OGH0002:1955:RS0021782`): Der beschränkte Entgeltanspruch stehe dem Unternehmer nur zu, wenn die Verhinderung in Umständen ihren Grund hat, die auf Seite des Bestellers liegen (Wortlaut gekürzt). **RS0134216** (`ECLI:AT:OGH0002:2022:RS0134216`): Für die erfolgreiche Geltendmachung von Mehrkostenforderungen nach § 1168 Abs 1 Satz 2 seien die Behauptung und der Beweis von konkret entstandenen Mehrkosten erforderlich (Wortlaut gekürzt). Zu Abs 1 siehe `KSchG.Werkleistungen`; zu Abs 2 habe ich in den ersten zehn Treffern keinen Rechtssatz gesehen.
* **§ 1168a, OGH RS0021906** (`ECLI:AT:OGH0002:1968:RS0021906`, zuletzt 2026): »Die Warnpflicht des Unternehmers nach § 1168a ABGB besteht grundsätzlich auch gegenüber einem sachkundigen Besteller (so auch schon SZ 35/73).« **RS0022124** (`ECLI:AT:OGH0002:1972:RS0022124`, zuletzt 2026): »Unterlässt der Unternehmer die Warnung des Bestellers, so verliert er nicht nur den Anspruch auf Entgelt, sondern hat auch den weitergehenden Schaden zu ersetzen.« **RS0116075** (`ECLI:AT:OGH0002:2002:RS0116075`, zuletzt 2026): Ist die Unmöglichkeit der Werkausführung dem Unternehmer zuzurechnen (Verletzung der Warnpflicht) und trifft den Besteller ein Mitverschulden, sei der Entgeltanspruch entsprechend der Mitverschuldensquote zu mindern (Wortlaut gekürzt). **RS0021930** (`ECLI:AT:OGH0002:1973:RS0021930`): Auch bei sachkundiger Beratung des Bestellers sei der Unternehmer bei Untauglichkeit eines beigestellten Stoffes oder mangelhafter Vorarbeit nicht von der Warnpflicht befreit (Wortlaut gekürzt).
* **§ 1170, OGH RS0021821** (`ECLI:AT:OGH0002:1965:RS0021821`): »Wurde der Werklohn nicht im Vorhinein fix vereinbart, so wird er nicht mit der Vollendung des Werkes, sondern erst mit der Rechnungszumittlung fällig, was allerdings innerhalb verkehrsüblicher Frist geschehen muss. Mit der Fälligkeit beginnt sodann der Lauf der Verjährungsfrist.« **RS0021979** (`ECLI:AT:OGH0002:1976:RS0021979`): »Ob ein Werk in gewissen Abteilungen verrichtet wird, entscheidet in erster Linie die Vereinbarung.« (Anfang des Rechtssatzes; im Übrigen nach äußeren Merkmalen, ob der Teil nach der Verkehrsauffassung den Charakter einer selbständigen Leistung hat.) **RS0019929** (`ECLI:AT:OGH0002:1983:RS0019929`): Die Fälligkeit des Werklohns könne nur so lange hinausgeschoben werden, als ein Verbesserungsanspruch besteht und die Verbesserung im Interesse des Bestellers liegt (Wortlaut gekürzt).
* **§ 1170a, OGH RS0021954** (`ECLI:AT:OGH0002:1985:RS0021954`): »Sowohl beim "Kostenvoranschlag unter ausdrücklicher Gewährleistung" als auch beim "Kostenvoranschlag ohne Gewährleistung" ist die unverzügliche Anzeige einer unvermeidlichen beträchtlichen Überschreitung zur Wahrung des Anspruches auf die Mehrkosten entbehrlich, wenn die Mehrkosten auf Umstände in der Bestellersphäre zurückzuführen sind.« **RS0022089** (`ECLI:AT:OGH0002:1988:RS0022089`, zuletzt 2024): Liegen die Umstände, die zu Mehraufwendungen führen, tatsächlich in der Sphäre des Bestellers, sei die unverzügliche Rüge einer unvermeidlichen beträchtlichen Überschreitung entbehrlich (Wortlaut gekürzt). **RS0028222** (`ECLI:AT:OGH0002:1985:RS0028222`, zuletzt 2024): Höhere Werklohnforderungen wegen Mehraufwendungen, die auf Umstände in der Bestellersphäre zurückzuführen sind, seien auch bei einem „Kostenvoranschlag unter ausdrücklicher Gewährleistung“ nicht ausgeschlossen; dem Besteller stehe in diesem Fall weder bei Gewährleistung noch ohne sie ein Rücktrittsrecht zu (Wortlaut gekürzt). **RS0022103** (`ECLI:AT:OGH0002:1982:RS0022103`): »Bei einem Kostenvoranschlag ohne Gewähr muß der Besteller geringfügige Überschreitungen jedenfalls hinnehmen.« **RS0022059** (`ECLI:AT:OGH0002:1968:RS0022059`): Bei einem Werkvertrag mit Pauschalpreisvereinbarung dürfe der Unternehmer keine Preiserhöhung fordern, auch wenn das Werk mehr Arbeit oder größere Auslagen erfordert als vorhergesehen (Wortlaut gekürzt). **RS0021945** (`ECLI:AT:OGH0002:1963:RS0021945`): Bei der Anzeigepflicht komme es weniger auf die Überschreitung in einzelnen Posten als auf die Überschreitung der Endsumme an (Wortlaut gekürzt).
* **§ 1170b, OGH RS0131658** (`ECLI:AT:OGH0002:2017:RS0131658`): »Maßgebend ist stets (sowohl für die prozentuelle Berechnung als auch für die Beschränkung durch das noch ausstehende Entgelt) das vereinbarte Gesamtentgelt.« (Anfang des Rechtssatzes.) **RS0133404** (`ECLI:AT:OGH0002:2020:RS0133404`): »Für die Beurteilung, ob ein Vertrag innerhalb von drei Monaten zu erfüllen ist, kommt es nicht auf die Zeit zwischen Vertragsabschluss und (geplantem) Termin für die Beendigung der Arbeiten an, sondern nur auf die veranschlagte Dauer der Arbeiten selbst, unabhängig davon, wie lange nach Vertragsabschluss sie begonnen werden.« **RS0132039** (`ECLI:AT:OGH0002:2018:RS0132039`): Die Sicherstellung könne grundsätzlich ab Vertragsabschluss gefordert werden, ohne dass der Unternehmer bereits eine Vorleistung erbracht haben müsste (Wortlaut gekürzt). **RS0133336** (`ECLI:AT:OGH0002:2020:RS0133336`, zuletzt 2026): Die Sicherheit sei bei Einwendungen des Bestellers gegen den Entgeltanspruch »selbst dann aufrecht zu erhalten, wenn die Einwendungen sich als unbegründet erweisen«; die Pflicht zum Ersatz weiterer Kosten solle erst enden, wenn die Sicherstellung nur noch wegen nicht gerechtfertigter Einwendungen aufrechterhalten werden müsse (Wortlaut gekürzt). **RS0134304** (`ECLI:AT:OGH0002:2023:RS0134304`): Eine in Abs 1 Satz 3 nicht angeführte Sicherheit müsse dem Unternehmer zumindest eine vergleichbare Rechtsposition verschaffen. **RS0133403** (`ECLI:AT:OGH0002:2020:RS0133403`, zuletzt 2024): Eine Bankgarantie mit Effektivklausel sei nicht jedenfalls ungeeignet, wohl aber, wenn ihre Inanspruchnahme ungebührlich erschwert oder unmöglich gemacht wird (Wortlaut gekürzt). **RS0131056** (`ECLI:AT:OGH0002:2016:RS0131056`, zuletzt 2021): Dem Unternehmer gebühre nach der Aufhebung wegen § 1170b Abs 2 ein entsprechend § 1168 Abs 1 verminderter Entgeltanspruch (Wortlaut gekürzt). **RS0132374** und **RS0132375** (2018): Das Verlangen und die Aufhebungserklärung seien formfreie einseitige empfangsbedürftige Willenserklärungen; die Rechtsprechung zur Nachfristsetzung nach § 918 sei auf beide Fristen des § 1170b anwendbar (Wortlaut gekürzt).

## Spannungen

### Keine Anzeigepflicht und kein Erhöhungsverbot bei Mehrkosten aus der Sphäre des Bestellers
**Art:** Einschränkung

**Wortlaut:** § 1170a Abs 1 „Ist dem Vertrage ein Kostenvoranschlag unter ausdrücklicher Gewährleistung für seine Richtigkeit zugrunde gelegt, so kann der Unternehmer auch bei unvorhergesehener Größe oder Kostspieligkeit der veranschlagten Arbeiten keine Erhöhung des Entgelts fordern.“ Abs 2 „… hat der Unternehmer dies dem Besteller unverzüglich anzuzeigen, widrigenfalls er jeden Anspruch wegen der Mehrarbeiten verliert.“ (`NOR12018912`)

**Rechtsprechung:** OGH RS0021954 (1985): Die unverzügliche Anzeige einer unvermeidlichen beträchtlichen Überschreitung zur Wahrung des Anspruches auf die Mehrkosten sei bei beiden Arten des Kostenvoranschlags »entbehrlich, wenn die Mehrkosten auf Umstände in der Bestellersphäre zurückzuführen sind«. RS0028222 (1985, zuletzt 2024): Höhere Werklohnforderungen wegen Mehraufwendungen aus der Bestellersphäre seien auch bei einem Kostenvoranschlag unter ausdrücklicher Gewährleistung nicht ausgeschlossen; dem Besteller stehe kein Rücktrittsrecht zu.

**Modell:** `folgeWortlaut` gibt den Text wieder (Abs 1: kein Mehrentgelt und kein Rücktritt; Abs 2: Mehrentgelt nur bei Anzeige, Rücktritt bei beträchtlicher Überschreitung), `folgeRspr` nimmt die Mehrkosten aus der Bestellersphäre aus; `lesarten_1170a_weichen_ab` beweist den Unterschied am Fall ‚Gewährleistung, Mehrkosten aus der Bestellersphäre‘ (Wortlaut: kein Mehrentgelt; Rechtsprechung: Mehrentgelt nicht ausgeschlossen, kein Rücktritt).

### Fälligkeit des Werklohns bei nicht vorab fix vereinbartem Entgelt erst mit der Rechnung
**Art:** Ergänzung

**Wortlaut:** § 1170 „In der Regel ist das Entgelt nach vollendetem Werk zu entrichten.“ (`NOR12018911`; von einer Rechnung sagt der Text nichts)

**Rechtsprechung:** OGH RS0021821 (1965): »Wurde der Werklohn nicht im Vorhinein fix vereinbart, so wird er nicht mit der Vollendung des Werkes, sondern erst mit der Rechnungszumittlung fällig, was allerdings innerhalb verkehrsüblicher Frist geschehen muss.«

**Modell:** `faellig1170Wortlaut` knüpft nur an die Vollendung, `faellig1170Rspr` verlangt bei nicht fixem Entgelt die Rechnungszumittlung; `lesarten_1170_weichen_ab` zeigt: Werk vollendet, Entgelt nicht fix, keine Rechnung: Wortlaut fällig, Rechtsprechung nicht.

### Dreimonatsvertrag nach der Dauer der Arbeiten, nicht nach der Zeit seit Vertragsabschluss
**Art:** Höchstgericht

**Wortlaut:** § 1170b Abs 1 „… bei Verträgen, die innerhalb von drei Monaten zu erfüllen sind, aber bis zur Höhe von zwei Fünfteln des vereinbarten Entgelts, verlangen.“ (`NOR40070129`; der Text sagt nicht, ab wann die drei Monate laufen)

**Rechtsprechung:** OGH RS0133404 (2020): »Für die Beurteilung, ob ein Vertrag innerhalb von drei Monaten zu erfüllen ist, kommt es nicht auf die Zeit zwischen Vertragsabschluss und (geplantem) Termin für die Beendigung der Arbeiten an, sondern nur auf die veranschlagte Dauer der Arbeiten selbst, unabhängig davon, wie lange nach Vertragsabschluss sie begonnen werden.«

**Modell:** folgt der Rechtsprechung (`dreiMonatsvertrag` mit dem Beginn der Arbeiten); die Lesart nach dem Vertragsabschluss steht als `dreiMonatsvertragAbVertragsabschluss` daneben; `lesarten_dreimonatsvertrag_weichen_ab` zeigt den Unterschied (Vertragsabschluss 1. 1. 2027, Arbeiten vom 1. 4. bis 30. 6. 2027: nach der Rechtsprechung ein Dreimonatsvertrag, ab Vertragsabschluss nicht).

**Wortlautfragen ohne Rechtssatz, die das Modell offenlässt oder nach dem Wortlaut entscheidet** (nicht als Spannung geführt):
* § 1168 Abs 2 „angemessene Frist“: Wann die Frist angemessen ist, sagt der Text nicht; das Modell nimmt sie als Wertung (zu § 1170b: RS0132375 stellt auf die objektiv angemessene Frist ab, das Modell führt das nicht eigens).
* § 1168a Satz 3 sagt, der Unternehmer sei „für den Schaden verantwortlich“; RS0022124 ergänzt den Verlust des Entgeltanspruchs. Das Modell führt beides (`folgeWarnungWortlaut`, `folgeWarnungRspr`); der Wortlaut gibt zum Entgeltanspruch nichts an (`none`).
* § 1168a Satz 1 knüpft an das Zugrundegehen „durch einen bloßen Zufall“ und an die „Übernahme“; was bloßer Zufall ist und wann das Werk übernommen ist, sagt der Text nicht. Das Modell nimmt das Zugrundegehen durch bloßen Zufall vor der Übernahme als Eingabe.
* § 1168a Satz 3 verlangt „offenbare“ Untauglichkeit beziehungsweise „offenbar“ unrichtige Anweisungen; RS0021906 nennt die Warnpflicht auch gegenüber einem sachkundigen Besteller. Das Modell ist von der Sachkunde unabhängig (`warnpflicht_unabhaengig_von_sachkunde`).
* § 1170a Abs 2 spricht von „beträchtlicher“ Überschreitung; RS0022103 sagt, geringfügige Überschreitungen müsse der Besteller hinnehmen. Das Modell nimmt „beträchtlich“ als Wertung.
* § 1170a Abs 1 spricht vom „Kostenvoranschlag unter ausdrücklicher Gewährleistung“; RS0022059 nennt für die Pauschalpreisvereinbarung ein gleiches Ergebnis. Das Modell nimmt nur den Kostenvoranschlag und führt den Pauschalpreis nicht.
* § 1170b Abs 1 Satz 4 sagt nicht, wer die Kosten trägt, soweit sie zwei von Hundert der Sicherungssumme pro Jahr übersteigen. Das Modell lässt den Rest offen (`Kosten1170b.restCent`); „Sicherungsnehmer“ ist der Unternehmer, für den die Sicherheit bestellt wird (Annahme). RS0133336 nennt als Beispiel die ‚Pflicht zum Ersatz weiterer Kosten‘, ohne zu sagen, wen sie trifft.

## Befunde

* **§ 1168 Abs 2: Unterbleibt die Mitwirkung, kann der Unternehmer eine angemessene Nachfrist mit der Erklärung setzen, dass nach fruchtlosem Verstreichen der Vertrag als aufgehoben gilt; ohne Nachfrist, ohne Erklärung oder bei Mitwirkung gilt er nicht als aufgehoben (`aufhebung_1168_abs2`, `aufhebung_ohne_voraussetzung`).**
* **§ 1168a: Geht das Werk durch bloßen Zufall vor der Übernahme zugrunde, gibt es kein Entgelt; der Stoffverlust trifft den Beistellenden; bei Verletzung der Warnpflicht verantwortet der Unternehmer den Schaden (`zufall_kein_entgelt`, `stoffverlust_beistellender`, `warnung_unterlassen_verantwortlich`, `warnpflicht_unabhaengig_von_sachkunde`).**
* **§ 1170: Das Entgelt ist nach vollendetem Werk zu entrichten; Abteilungen und Auslagen berechtigen zur früheren Forderung (`faellig_nach_vollendung`, `teil_vorher_bei_abteilungen`, `teil_nie_ueber_entgelt`, `lesarten_1170_weichen_ab`).**
* **§ 1170a: Mit Gewährleistung keine Erhöhung; ohne Gewährleistung Rücktritt bei beträchtlicher Überschreitung und Verlust des Anspruchs auf Mehrarbeiten bei unterlassener Anzeige; die Rechtsprechung nimmt Mehrkosten aus der Bestellersphäre aus (`gewaehrleistung_keine_erhoehung`, `ohne_gewaehrleistung_anzeige`, `lesarten_1170a_weichen_ab`).**
* **§ 1170b: Die Sicherstellung beträgt höchstens ein Fünftel, bei Verträgen bis drei Monate zwei Fünftel des vereinbarten Gesamtentgelts und höchstens das noch ausstehende Entgelt; sie gilt nicht gegenüber Verbrauchern und juristischen Personen des öffentlichen Rechts; bei Nichtleistung kann der Unternehmer verweigern und nach Nachfrist die Aufhebung erklären; die Kosten trägt der Unternehmer bis zwei Prozent pro Jahr (`sicherstellung_grenzen`, `nie_ueber_zwei_fuenftel`, `drei_monate_erweitert`, `abs3_ausschluss`, `kosten_summe`, `kosten_cap`, `rechte_bei_nichtleistung`, `entgelt_nach_aufhebung_nie_ueber_entgelt`).**

**Annahmen:** (1) Alle Tatsachen (Zufall, Übernahme, Anzeige, Rechnung, Sicherheit, Tage, Beträge in Cent) sind Eingaben. (2) „Angemessen“, „offenbar“, „beträchtlich“, „unverzüglich“, „Abteilungen“ und die Mitwirkung sind Wertungen (`ja`, `nein`, `offen`; Kleene-Verknüpfung). (3) Die drei Monate des § 1170b werden mit `Datum.plusMonate` gerechnet (§ 902 Abs 2); der letzte Tag gehört noch zur Frist. (4) Die Obergrenze von zwei Prozent der Sicherungssumme wird auf ganze Cent abgerundet. (5) „Sicherungsnehmer“ in § 1170b Abs 1 Satz 4 ist der Unternehmer. (6) Bei Werkvertrag über ein Bauwerk gilt § 1170b nur, wenn der Besteller weder Verbraucher noch juristische Person des öffentlichen Rechts ist; die Bauwerkseigenschaft ist Eingabe.

## Nicht modelliert

* § 1168: Abs 1 steht in `KSchG.Werkleistungen` (Entgelt bei Vereitlung, Anrechnung, Entschädigung, RS0021782, RS0134216); das Recht auf Beschäftigung (RS0021809), die ÖNORM B 2110 (RS0142777, RS0134215) und der Zeitverlust sind nicht modelliert.
* § 1168a: Höhe des Schadens (RS0102085: Vertrauensschaden), Mitverschuldensquote (RS0116075), Sowieso-Kosten (RS0115105), Warnpflicht gegenüber sachkundigem Besteller im Einzelnen (RS0021930) und die Zusammenarbeit mehrerer Unternehmer (RS0021880).
* § 1170: die Verjährung mit der Fälligkeit (RS0021821), die Einrede des nicht erfüllten Vertrags und das Leistungsverweigerungsrecht bei Mängeln (RS0020161, RS0021872, RS0021730, RS0019929), der Haftrücklass (RS0018098) und die Frage, wann ein Werk in Abteilungen verrichtet wird (RS0021979: Vereinbarung, sonst äußere Merkmale; das Modell nimmt es als Wertung).
* § 1170a: die Anwendung auf Schätzungen ohne Kostenvoranschlag (RS0022003), den Pauschalpreis (RS0022059, RS0021993), die Endsumme statt der Einzelposten (RS0021945), das Einverständnis des Bestellers (RS0014171), die ÖNORM (RS0021964) und § 5 KSchG (siehe `KSchG.Geltungsbereich`).
* § 1170b: Eignung einzelner Sicherungsmittel (RS0133403, RS0134304), Form und Frist des Verlangens (RS0132374, RS0132375), die Aufrechterhaltung der Sicherheit bei Einwendungen (RS0133336), die Zahlungsfristen und Teilentgelte bei Abschnitten (RS0131658) und die Unabdingbarkeit („Dieses Recht kann nicht abbedungen werden“; sie ist im Modell nicht abgebildet).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1168 Abs 2, 1168a, 1170–1170b ABGB, OGH RS0021906, RS0022124, RS0021821, RS0021954, RS0028222, RS0133404, RS0131658 | `aufhebung_1168_abs2`, `lesarten_1170_weichen_ab`, `lesarten_1170a_weichen_ab`, `nie_ueber_zwei_fuenftel`, `lesarten_dreimonatsvertrag_weichen_ab`

namespace AustrianLawLean.ABGB.WerkvertragEntgelt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Mitwirkung des Bestellers und Aufhebung (§ 1168 Abs 2) -/

/-- § 1168 Abs 2: Unterbleibt die erforderliche Mitwirkung des Bestellers und hat der Unternehmer eine angemessene Nachfrist mit der Erklärung gesetzt, dass nach fruchtlosem Verstreichen der Vertrag als aufgehoben gelte, so gilt der Vertrag nach fruchtlosem Verstreichen als aufgehoben. -/
def aufhebung1168Abs2 (mitwirkungUnterbleibt nachfristMitErklaerungGesetzt fruchtlosVerstrichen : Bool) (nachfristAngemessen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (mitwirkungUnterbleibt && nachfristMitErklaerungGesetzt && fruchtlosVerstrichen)) nachfristAngemessen

/-- **Befund (§ 1168 Abs 2):** Sind alle Voraussetzungen erfüllt und die Frist angemessen, gilt der Vertrag als aufgehoben; ist die Angemessenheit offen, bleibt es offen. -/
theorem aufhebung_1168_abs2 :
    aufhebung1168Abs2 true true true .ja = .ja ∧ aufhebung1168Abs2 true true true .offen = .offen ∧
    aufhebung1168Abs2 true true true .nein = .nein := by
  decide

/-- **Befund (§ 1168 Abs 2):** Fehlt eine Voraussetzung (Mitwirkung unterbleibt nicht, keine Nachfrist samt Erklärung, nicht fruchtlos verstrichen), gilt der Vertrag nicht als aufgehoben, gleich wie die Angemessenheit zu beurteilen ist. -/
theorem aufhebung_ohne_voraussetzung (a : Wertung) :
    aufhebung1168Abs2 false true true a = .nein ∧ aufhebung1168Abs2 true false true a = .nein ∧
    aufhebung1168Abs2 true true false a = .nein := by
  cases a <;> decide

/-! ## Gefahr und Warnpflicht (§ 1168a) -/

/-- Wer den Stoff beigestellt hat. -/
inductive Beistellender where
  | unternehmer
  | besteller
  deriving DecidableEq, Repr

/-- § 1168a Satz 1: Geht das Werk vor der Übernahme durch bloßen Zufall zugrunde, kann der Unternehmer kein Entgelt verlangen; sonst bleibt das Entgelt unberührt (Cent). -/
def entgelt1168a (zufallsUntergangVorUebernahme : Bool) (entgeltCent : Nat) : Nat :=
  if zufallsUntergangVorUebernahme then 0 else entgeltCent

/-- § 1168a Satz 2: Der Verlust des Stoffes trifft denjenigen Teil, der ihn beigestellt hat. -/
def stoffverlustTraegt (beigestellt : Beistellender) : Beistellender := beigestellt

/-- Rechtsfolgen der unterlassenen Warnung nach § 1168a Satz 3. -/
structure FolgeWarnung where
  /-- Der Unternehmer ist für den Schaden verantwortlich. -/
  verantwortlichFuerSchaden : Wertung
  /-- Der Unternehmer verliert den Anspruch auf Entgelt; `none`: der Wortlaut sagt dazu nichts. -/
  entgeltVerloren : Option Wertung
  deriving DecidableEq, Repr

/-- § 1168a Satz 3 (Wortlaut): Mißlingt das Werk infolge offenbarer Untauglichkeit des Stoffes oder offenbar unrichtiger Anweisungen und hat der Unternehmer nicht gewarnt, ist er für den Schaden verantwortlich; zum Entgelt sagt der Text nichts. -/
def folgeWarnungWortlaut (misslingtInfolgeOffenbarerUntauglichkeit : Wertung) (gewarnt : Bool) : FolgeWarnung :=
  ⟨Wertung.und misslingtInfolgeOffenbarerUntauglichkeit (Wertung.ofBool (!gewarnt)), none⟩

/-- § 1168a Satz 3 (Rechtsprechung, RS0022124): Unterlässt der Unternehmer die Warnung, verliert er den Anspruch auf Entgelt und hat auch den weitergehenden Schaden zu ersetzen. -/
def folgeWarnungRspr (misslingtInfolgeOffenbarerUntauglichkeit : Wertung) (gewarnt : Bool) : FolgeWarnung :=
  let v := Wertung.und misslingtInfolgeOffenbarerUntauglichkeit (Wertung.ofBool (!gewarnt))
  ⟨v, some v⟩

/-- Die Warnpflicht ist von der Sachkunde des Bestellers unabhängig (RS0021906). -/
def warnpflicht1168a (offenbar : Wertung) (_sachkundigerBesteller : Bool) : Wertung := offenbar

/-- **Befund (§ 1168a Satz 1):** Zufallsuntergang vor der Übernahme: kein Entgelt; sonst bleibt das vereinbarte Entgelt. -/
theorem zufall_kein_entgelt (e : Nat) : entgelt1168a true e = 0 ∧ entgelt1168a false e = e := by
  simp [entgelt1168a]

/-- **Befund (§ 1168a Satz 2):** Den Stoffverlust trägt, wer den Stoff beigestellt hat. -/
theorem stoffverlust_beistellender (b : Beistellender) : stoffverlustTraegt b = b := rfl

/-- **Befund (§ 1168a Satz 3):** Misslingt das Werk infolge offenbarer Untauglichkeit und wurde nicht gewarnt, ist der Unternehmer verantwortlich; hat er gewarnt, nicht. -/
theorem warnung_unterlassen_verantwortlich :
    (folgeWarnungWortlaut .ja false).verantwortlichFuerSchaden = .ja ∧
    (folgeWarnungWortlaut .ja true).verantwortlichFuerSchaden = .nein ∧
    (folgeWarnungWortlaut .nein false).verantwortlichFuerSchaden = .nein ∧
    (folgeWarnungRspr .ja false).entgeltVerloren = some .ja ∧ (folgeWarnungWortlaut .ja false).entgeltVerloren = none := by
  decide

/-- **Lesarten (§ 1168a Satz 3, Ergänzung durch RS0022124):** Der Wortlaut sagt zum Entgeltverlust nichts, die Rechtsprechung ordnet ihn bei unterlassener Warnung an. -/
theorem lesarten_1168a_entgelt : folgeWarnungWortlaut .ja false ≠ folgeWarnungRspr .ja false := by
  decide

/-- **Befund (§ 1168a Satz 3, RS0021906):** Die Warnpflicht besteht unabhängig von der Sachkunde des Bestellers. -/
theorem warnpflicht_unabhaengig_von_sachkunde (o : Wertung) : warnpflicht1168a o true = warnpflicht1168a o false := rfl

/-! ## Fälligkeit des Entgelts (§ 1170) -/

/-- § 1170 (Wortlaut): In der Regel ist das Entgelt nach vollendetem Werk zu entrichten. -/
def faellig1170Wortlaut (werkVollendet : Bool) : Bool := werkVollendet

/-- § 1170 (Rechtsprechung, RS0021821): Bei nicht im Vorhinein fix vereinbartem Werklohn wird er erst mit der Rechnungszumittlung fällig. -/
def faellig1170Rspr (werkVollendet fixVereinbart rechnungZugemittelt : Bool) : Bool :=
  werkVollendet && (fixVereinbart || rechnungZugemittelt)

/-- § 1170 Satz 2: Wird das Werk in gewissen Abteilungen verrichtet oder sind Auslagen damit verbunden, die der Unternehmer nicht auf sich genommen hat, so kann er einen verhältnismäßigen Teil des Entgelts und den Ersatz der gemachten Auslagen schon vorher fordern. -/
def vorherForderbar1170 (inAbteilungen : Wertung) (auslagenNichtUebernommen : Bool) : Wertung :=
  Wertung.oder inAbteilungen (Wertung.ofBool auslagenNichtUebernommen)

/-- § 1170 Satz 2: Der verhältnismäßige Teil des Entgelts entspricht dem Verhältnis der verrichteten Abteilung zum ganzen Werk (Cent, abgerundet). -/
def verhaeltnismaessigerTeilCent (entgeltCent teilWert gesamtWert : Nat) : Nat := entgeltCent * teilWert / gesamtWert

/-- **Befund (§ 1170 Satz 1):** Fällig nach vollendetem Werk, nicht vorher. -/
theorem faellig_nach_vollendung : faellig1170Wortlaut true = true ∧ faellig1170Wortlaut false = false := by
  decide

/-- **Befund (§ 1170 Satz 2):** Bei Abteilungen oder nicht übernommenen Auslagen kann der Unternehmer schon vorher fordern; ohne beides nicht. -/
theorem teil_vorher_bei_abteilungen :
    vorherForderbar1170 .ja false = .ja ∧ vorherForderbar1170 .nein true = .ja ∧
    vorherForderbar1170 .nein false = .nein ∧ vorherForderbar1170 .offen false = .offen := by
  decide

/-- **Befund (§ 1170 Satz 2):** Der verhältnismäßige Teil überschreitet das Entgelt nie, solange der Teilwert den Gesamtwert nicht übersteigt. -/
theorem teil_nie_ueber_entgelt (e t g : Nat) (h : t ≤ g) : verhaeltnismaessigerTeilCent e t g ≤ e := by
  unfold verhaeltnismaessigerTeilCent
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm g e]
  exact Nat.mul_le_mul_left e h

/-- **Lesarten (§ 1170, Spannung zu RS0021821):** Werk vollendet, Entgelt nicht fix vereinbart, keine Rechnung: nach dem Wortlaut fällig, nach der Rechtsprechung nicht; mit Rechnung oder fixem Entgelt stimmen sie überein. -/
theorem lesarten_1170_weichen_ab :
    faellig1170Wortlaut true = true ∧ faellig1170Rspr true false false = false ∧
    faellig1170Rspr true false true = true ∧ faellig1170Rspr true true false = true := by
  decide

/-! ## Kostenvoranschlag (§ 1170a) -/

/-- Folge einer Überschreitung des Kostenvoranschlags nach § 1170a. -/
structure Folge1170a where
  /-- Der Unternehmer kann eine Erhöhung des Entgelts (Mehrarbeiten) fordern. -/
  mehrentgelt : Wertung
  /-- Der Besteller kann vom Vertrag zurücktreten. -/
  ruecktritt : Wertung
  deriving DecidableEq, Repr

/-- § 1170a (Wortlaut): Mit ausdrücklicher Gewährleistung keine Erhöhung (Abs 1); ohne Gewährleistung kann der Besteller bei beträchtlicher unvermeidlicher Überschreitung zurücktreten, und der Unternehmer verliert bei unterlassener unverzüglicher Anzeige jeden Anspruch wegen der Mehrarbeiten (Abs 2). -/
def folgeWortlaut (mitGewaehrleistung : Bool) (beraechtlicheUeberschreitungUnvermeidlich unverzueglichAngezeigt : Wertung) : Folge1170a :=
  if mitGewaehrleistung then ⟨.nein, .nein⟩
  else ⟨unverzueglichAngezeigt, beraechtlicheUeberschreitungUnvermeidlich⟩

/-- § 1170a (Rechtsprechung, RS0021954, RS0028222): Mehrkosten aus der Sphäre des Bestellers: Anzeige entbehrlich, Erhöhung auch bei Gewährleistung nicht ausgeschlossen, kein Rücktrittsrecht des Bestellers. -/
def folgeRspr (mitGewaehrleistung : Bool) (beraechtlicheUeberschreitungUnvermeidlich unverzueglichAngezeigt bestellersphaere : Wertung) : Folge1170a :=
  let w := folgeWortlaut mitGewaehrleistung beraechtlicheUeberschreitungUnvermeidlich unverzueglichAngezeigt
  ⟨Wertung.oder bestellersphaere w.mehrentgelt, Wertung.und (Wertung.nicht bestellersphaere) w.ruecktritt⟩

/-- **Befund (§ 1170a Abs 1):** Mit ausdrücklicher Gewährleistung kann der Unternehmer keine Erhöhung fordern, auch nicht bei unvorhergesehener Größe oder Kostspieligkeit; der Besteller kann nicht nach Abs 2 zurücktreten. -/
theorem gewaehrleistung_keine_erhoehung (b a : Wertung) : folgeWortlaut true b a = ⟨.nein, .nein⟩ := rfl

/-- **Befund (§ 1170a Abs 2):** Ohne Gewährleistung: Hat der Unternehmer unverzüglich angezeigt, behält er den Anspruch; fehlt die Anzeige, verliert er ihn; bei beträchtlicher unvermeidlicher Überschreitung kann der Besteller zurücktreten. -/
theorem ohne_gewaehrleistung_anzeige :
    (folgeWortlaut false .ja .ja).mehrentgelt = .ja ∧ (folgeWortlaut false .ja .nein).mehrentgelt = .nein ∧
    (folgeWortlaut false .ja .ja).ruecktritt = .ja ∧ (folgeWortlaut false .nein .ja).ruecktritt = .nein := by
  decide

/-- **Lesarten (§ 1170a, Spannung zu RS0021954, RS0028222):** Mit Gewährleistung und Mehrkosten aus der Sphäre des Bestellers: nach dem Wortlaut keine Erhöhung, nach der Rechtsprechung nicht ausgeschlossen und kein Rücktritt; ohne Gewährleistung und ohne Anzeige: Wortlaut Anspruchsverlust, Rechtsprechung Anspruch erhalten. -/
theorem lesarten_1170a_weichen_ab :
    folgeWortlaut true .ja .ja = ⟨.nein, .nein⟩ ∧ folgeRspr true .ja .ja .ja = ⟨.ja, .nein⟩ ∧
    folgeWortlaut false .ja .nein = ⟨.nein, .ja⟩ ∧ folgeRspr false .ja .nein .ja = ⟨.ja, .nein⟩ ∧
    folgeWortlaut true .ja .ja ≠ folgeRspr true .ja .ja .ja := by
  decide

/-! ## Sicherstellung bei Bauverträgen (§ 1170b) -/

/-- § 1170b Abs 1: Die Sicherstellung ist zulässig bis zu einem Fünftel des vereinbarten Gesamtentgelts, bei Verträgen, die innerhalb von drei Monaten zu erfüllen sind, bis zu zwei Fünfteln, und höchstens bis zum noch ausstehenden Entgelt (RS0131658: maßgebend ist stets das vereinbarte Gesamtentgelt). Beträge in Cent; die Prozentsätze werden durch Kreuzmultiplikation geprüft. -/
def zulaessig1170b (verlangtCent gesamtentgeltCent ausstehendCent : Nat) (dreiMonatsvertrag : Bool) : Bool :=
  decide (5 * verlangtCent ≤ (if dreiMonatsvertrag then 2 else 1) * gesamtentgeltCent) && decide (verlangtCent ≤ ausstehendCent)

/-- § 1170b Abs 1 (Rechtsprechung, RS0133404): Ein Vertrag ist innerhalb von drei Monaten zu erfüllen, wenn die veranschlagte Dauer der Arbeiten (vom Beginn bis zum Ende) drei Monate nicht übersteigt, unabhängig vom Zeitpunkt des Vertragsabschlusses. -/
def dreiMonatsvertrag (arbeitsbeginn arbeitsende : Datum) : Bool :=
  !(Datum.lt (Datum.plusMonate arbeitsbeginn 3) arbeitsende)

/-- § 1170b Abs 1 (Lesart nach dem Wortlaut): Die drei Monate laufen ab Vertragsabschluss bis zum Ende der Arbeiten. -/
def dreiMonatsvertragAbVertragsabschluss (vertragsabschluss arbeitsende : Datum) : Bool :=
  !(Datum.lt (Datum.plusMonate vertragsabschluss 3) arbeitsende)

/-- § 1170b Abs 3: Abs 1 und 2 gelten nur für Bauverträge, nicht gegenüber einer juristischen Person des öffentlichen Rechts oder einem Verbraucher. -/
def anwendbar1170b (bauvertrag juristischePersonOeR verbraucher : Bool) : Bool :=
  bauvertrag && !juristischePersonOeR && !verbraucher

/-- Kosten der Sicherstellung nach § 1170b Abs 1 Satz 4 und 5 (Cent pro Jahr). -/
structure Kosten1170b where
  /-- Vom Unternehmer (Sicherungsnehmer) zu tragender Teil. -/
  unternehmerCent : Nat
  /-- Rest über zwei von Hundert der Sicherungssumme; Kostenträger vom Text nicht bestimmt. -/
  restCent : Nat
  deriving DecidableEq, Repr

/-- § 1170b Abs 1 Satz 4 und 5: Der Unternehmer trägt die Kosten, soweit sie pro Jahr zwei von Hundert der Sicherungssumme nicht übersteigen; die Pflicht entfällt, wenn die Sicherheit nur mehr wegen Einwendungen des Bestellers aufrechterhalten werden muss und die Einwendungen sich als unbegründet erweisen. -/
def kosten1170b (kostenProJahrCent sicherungssummeCent : Nat) (nurMehrWegenUnbegruendeterEinwendungen : Bool) : Kosten1170b :=
  if nurMehrWegenUnbegruendeterEinwendungen then ⟨0, kostenProJahrCent⟩
  else ⟨min kostenProJahrCent (sicherungssummeCent * 2 / 100), kostenProJahrCent - min kostenProJahrCent (sicherungssummeCent * 2 / 100)⟩

/-- Rechte des Unternehmers bei Nichtleistung der Sicherstellung nach § 1170b Abs 2. -/
structure Rechte1170b where
  /-- Der Unternehmer kann seine Leistung verweigern. -/
  leistungVerweigern : Bool
  /-- Der Unternehmer kann nach angemessener Nachfrist die Vertragsaufhebung erklären (§ 1168 Abs 2). -/
  aufhebungErklaeren : Bool
  deriving DecidableEq, Repr

/-- § 1170b Abs 2: Kommt der Besteller dem Verlangen nicht, nicht ausreichend oder nicht rechtzeitig nach, kann der Unternehmer verweigern und unter Setzung einer angemessenen Nachfrist die Aufhebung erklären. -/
def rechte1170b (sicherstellungGeleistet : Bool) (nachfristGesetzt : Bool) : Rechte1170b :=
  ⟨!sicherstellungGeleistet, !sicherstellungGeleistet && nachfristGesetzt⟩

/-- § 1170b Abs 2 mit RS0131056: Nach der Aufhebung gebührt dem Unternehmer ein entsprechend § 1168 Abs 1 verminderter Entgeltanspruch. -/
def entgeltNachAufhebung1170b (entgeltCent ersparnisCent anderweitigCent : Nat) : Nat :=
  KSchG.Werkleistungen.anspruchCent entgeltCent ersparnisCent anderweitigCent

/-- **Befund (§ 1170b Abs 1, Grenzen):** Gesamtentgelt 1 000 Euro (100 000 Cent): ein Fünftel sind 20 000 Cent (20 001 nicht); bei Verträgen bis drei Monate zwei Fünftel, 40 000 Cent (40 001 nicht); höchstens das noch ausstehende Entgelt (ausstehend 15 000: 15 000 ja, 15 001 nein). -/
theorem sicherstellung_grenzen :
    zulaessig1170b 20000 100000 100000 false = true ∧ zulaessig1170b 20001 100000 100000 false = false ∧
    zulaessig1170b 40000 100000 100000 true = true ∧ zulaessig1170b 40001 100000 100000 true = false ∧
    zulaessig1170b 15000 100000 15000 false = true ∧ zulaessig1170b 15001 100000 15000 false = false := by
  decide

/-- **Befund (§ 1170b Abs 1):** Zulässig ist nie mehr als zwei Fünftel des vereinbarten Gesamtentgelts und nie mehr als das noch ausstehende Entgelt. -/
theorem nie_ueber_zwei_fuenftel (v g a : Nat) (b : Bool) (h : zulaessig1170b v g a b = true) :
    5 * v ≤ 2 * g ∧ v ≤ a := by
  cases b <;> simp [zulaessig1170b] at h <;> omega

/-- **Befund (§ 1170b Abs 1):** Was bei einem Vertrag über drei Monate hinaus zulässig ist, ist bei einem Dreimonatsvertrag erst recht zulässig. -/
theorem drei_monate_erweitert (v g a : Nat) (h : zulaessig1170b v g a false = true) : zulaessig1170b v g a true = true := by
  simp [zulaessig1170b] at h ⊢
  omega

/-- **Befund (§ 1170b Abs 1, RS0133404, Grenze):** Arbeitsbeginn 1. 4. 2027: Ende am 1. 7. 2027 ist noch ein Dreimonatsvertrag, am 2. 7. nicht; Arbeitsbeginn 30. 11. 2027: Ende am 28. 2. 2028 (Schaltjahr: 29. 2.) ja, am 1. 3. 2028 nein. -/
theorem dreimonats_grenzen :
    dreiMonatsvertrag ⟨2027, 4, 1⟩ ⟨2027, 7, 1⟩ = true ∧ dreiMonatsvertrag ⟨2027, 4, 1⟩ ⟨2027, 7, 2⟩ = false ∧
    dreiMonatsvertrag ⟨2027, 11, 30⟩ ⟨2028, 2, 29⟩ = true ∧ dreiMonatsvertrag ⟨2027, 11, 30⟩ ⟨2028, 3, 1⟩ = false := by
  decide +kernel

/-- **Lesarten (§ 1170b Abs 1, Spannung zu RS0133404):** Vertragsabschluss 1. 1. 2027, Arbeiten vom 1. 4. bis 30. 6. 2027: nach der Rechtsprechung (Dauer der Arbeiten) ein Dreimonatsvertrag, ab Vertragsabschluss gerechnet nicht. -/
theorem lesarten_dreimonatsvertrag_weichen_ab :
    dreiMonatsvertrag ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩ = true ∧
    dreiMonatsvertragAbVertragsabschluss ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ = false := by
  decide +kernel

/-- **Befund (§ 1170b Abs 3):** Gegenüber Verbrauchern und juristischen Personen des öffentlichen Rechts gilt § 1170b nicht; sonst bei Bauverträgen schon. -/
theorem abs3_ausschluss :
    anwendbar1170b true false false = true ∧ anwendbar1170b true true false = false ∧
    anwendbar1170b true false true = false ∧ anwendbar1170b false false false = false := by
  decide

/-- **Befund (§ 1170b Abs 1 Satz 4):** Unternehmer- und Restkosten ergeben zusammen die Kosten pro Jahr. -/
theorem kosten_summe (k s : Nat) (b : Bool) :
    (kosten1170b k s b).unternehmerCent + (kosten1170b k s b).restCent = k := by
  cases b <;> simp [kosten1170b] <;> omega

/-- **Befund (§ 1170b Abs 1 Satz 4):** Der Unternehmer trägt nie mehr als zwei von Hundert der Sicherungssumme pro Jahr (100 mal Anteil höchstens 2 mal Summe); Beispiel: Sicherungssumme 20 000 Euro (2 000 000 Cent), Kosten 500 Euro (50 000 Cent): Unternehmer 400 Euro (40 000 Cent), Rest 100 Euro (10 000 Cent). -/
theorem kosten_cap (k s : Nat) :
    100 * (kosten1170b k s false).unternehmerCent ≤ 2 * s ∧
    kosten1170b 50000 2000000 false = ⟨40000, 10000⟩ := by
  constructor
  · simp [kosten1170b]
    omega
  · decide

/-- **Befund (§ 1170b Abs 1 Satz 5):** Erweisen sich die Einwendungen als unbegründet und wird die Sicherheit nur mehr deswegen aufrechterhalten, trägt der Unternehmer keine Kosten mehr. -/
theorem kosten_entfallen (k s : Nat) : (kosten1170b k s true).unternehmerCent = 0 := rfl

/-- **Befund (§ 1170b Abs 2):** Wurde die Sicherstellung nicht (ausreichend, rechtzeitig) geleistet, kann der Unternehmer die Leistung verweigern; die Aufhebung kann er nur nach gesetzter Nachfrist erklären; bei erfüllter Sicherstellung hat er keines der Rechte. -/
theorem rechte_bei_nichtleistung :
    rechte1170b false true = ⟨true, true⟩ ∧ rechte1170b false false = ⟨true, false⟩ ∧
    rechte1170b true true = ⟨false, false⟩ := by
  decide

/-- **Befund (§ 1170b Abs 2, RS0131056):** Der Entgeltanspruch nach der Aufhebung liegt nie über dem vereinbarten Entgelt. -/
theorem entgelt_nach_aufhebung_nie_ueber_entgelt (e s a : Nat) : entgeltNachAufhebung1170b e s a ≤ e :=
  KSchG.Werkleistungen.anspruch_nie_ueber_entgelt e s a

end AustrianLawLean.ABGB.WerkvertragEntgelt
