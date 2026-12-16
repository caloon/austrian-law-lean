import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorkaufsrecht (§§ 1072 bis 1079 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), im Vierundzwanzigsten Hauptstück „Von dem Kaufvertrage“: § 1072 (`NOR12018801`, Überschrift „Vorbehalt des Vorkaufsrechtes.“), § 1073 (`NOR12018802`), § 1074 (`NOR12018803`), § 1075 (`NOR12018804`), § 1076 (`NOR12018805`), § 1077 (`NOR12018806`), § 1078 (`NOR12018807`), § 1079 (`NOR12018808`). Zum Vertragsschluss siehe `ABGB.Vertragsschluss`, zum Kaufvertrag `ABGB.Kauf`, zur Fristberechnung § 902 ABGB (Annahme 4).

Zitate:
* **§ 1072 ABGB:** „Wer eine Sache mit der Bedingung verkauft, daß der Käufer, wenn er solche wieder verkaufen will, ihm die Einlösung anbiethen soll, der hat das Vorkaufsrecht.“
* **§ 1073 ABGB:** „Das Vorkaufsrecht ist in der Regel ein persönliches Recht. In Rücksicht auf unbewegliche Güter kann es durch Eintragung in die öffentlichen Bücher in ein dingliches verwandelt werden.“
* **§ 1074 ABGB:** „Auch kann das Vorkaufsrecht weder einem Dritten abgetreten, noch auf die Erben des Berechtigten übertragen werden.“
* **§ 1075 ABGB:** „Der Berechtigte muß bewegliche Sachen binnen vier und zwanzig Stunden; unbewegliche aber binnen dreyßig Tagen, nach der geschehenen Anbiethung, wirklich einlösen. Nach Verlauf dieser Zeit ist das Vorkaufsrecht erloschen.“
* **§ 1076 ABGB:** „Das Vorkaufsrecht hat im Falle einer gerichtlichen Feilbiethung der mit diesem Rechte belasteten Sachen keine andere Wirkung, als daß der den öffentlichen Büchern einverleibte Berechtigte zur Feilbiethung insbesondere vorgeladen werden muß.“
* **§ 1077 ABGB:** „Der zur Einlösung Berechtigte, muß außer dem Falle einer andern Verabredung, den vollständigen Preis, welcher von einem Dritten angebothen worden ist, entrichten. Kann er die außer dem gewöhnlichen Kaufpreise angebothenen Nebenbedingungen nicht erfüllen, und lassen sie sich auch durch einen Schätzungswerth nicht ausgleichen; so kann das Vorkaufsrecht nicht ausgeübt werden.“
* **§ 1078 ABGB:** „Das Vorkaufsrecht läßt sich auf andere Veräußerungsarten ohne eine besondere Verabredung nicht ausdehnen.“
* **§ 1079 ABGB:** „Hat der Besitzer dem Berechtigten die Einlösung nicht angebothen, so muß er ihm für allen Schaden haften. Im Falle eines dinglichen Vorkaufsrechtes kann die veräußerte Sache dem Dritten abgefordert werden, und dieser wird nach Beschaffenheit seines redlichen oder unredlichen Besitzes behandelt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz und mit Text: `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`, je Norm die ersten zehn Treffer gelesen. Trefferzahlen: § 1072: 87, § 1073: 24, § 1074: 11 (die zehn ersten), § 1075: 36, § 1076: 3 (alle), § 1077: 33, § 1078: 32, § 1079: 30. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Nicht gelesen sind daher unter anderem die Rechtssätze, die nur bei den Treffern 11 ff. stehen.
* **§ 1072, OGH RS0020193** (`ECLI:AT:OGH0002:1983:RS0020193`, 4 Entscheidungen, zuletzt 2023): Die Anbietungspflicht entstehe, wenn der Vorkaufsverpflichtete „wieder verkaufen will“; das werde von der herrschenden Rechtsprechung und Lehre dahin verstanden, »dass der Verpflichtete entweder bereits einen gültigen Kaufvertrag mit dem Dritten abgeschlossen hat oder aber ein bindendes Offert des Dritten vorliegt und der Verpflichtete verkaufen will«. **RS0020275** (`ECLI:AT:OGH0002:1934:RS0020275`, 8 Entscheidungen, zuletzt 2023): Das Anbot sei nur wirksam, wenn ein bindender Antrag eines Dritten vorliegt; das habe der Anbotsverpflichtete zu erweisen. **RS0020327** (`ECLI:AT:OGH0002:1981:RS0020327`, 11 Entscheidungen, zuletzt 2023): Der Vorkaufsfall trete so lange nicht ein, als der Vertrag zwischen dem Verpflichteten und dem Dritten wegen einer notwendigen Genehmigung (zum Beispiel nach einem Grundverkehrsgesetz) in Schwebe ist. **RS0017494** (`ECLI:AT:OGH0002:1985:RS0017494`, 13 Entscheidungen, zuletzt 2023, bei § 1075 gelesen): Ein aufschiebend bedingtes Rechtsgeschäft wirke auch als Vorkaufsfall aufschiebend bedingt, die Pflicht zum Einlösungsangebot und die Einlösungsbefugnis bestünden erst mit Bedingungseintritt. **RS0020416** (`ECLI:AT:OGH0002:1978:RS0020416`, 2 Entscheidungen, zuletzt 2013, bei § 1079 gelesen): Bei auflösenden Bedingungen sei das Rechtsgeschäft zunächst voll wirksam und der Vorkaufsfall zu bejahen.
* **§ 1072, OGH RS0020438** (`ECLI:AT:OGH0002:1959:RS0020438`, 20 Entscheidungen, zuletzt 2024): Die Vereinbarung eines Vorkaufsrechtes sei »nicht nur im Falle des § 1072 ABGB zulässig; es kann auch selbständig durch Vertrag begründet werden«; § 1074 finde jedenfalls Anwendung. **RS0020289** (`ECLI:AT:OGH0002:1986:RS0020289`, 5 Entscheidungen, zuletzt 2023): Ein Vorkaufsrecht könne auch zugunsten einer juristischen Person eingeräumt werden und erlösche mit deren Untergang. **RS0101995** (`ECLI:AT:OGH0002:1996:RS0101995`, 6 Entscheidungen, zuletzt 2025): Ein Umgehungsgeschäft sei wie eine Bedingungsvereitlung zu beurteilen. **RS0008938** (`ECLI:AT:OGH0002:1965:RS0008938`, 9 Entscheidungen, zuletzt 2024): Das Vorpachtrecht sei analog dem Vorkaufsrecht zu beurteilen. **RS0020353** (`ECLI:AT:OGH0002:1986:RS0020353`, 10 Entscheidungen, zuletzt 2024): Das Einlösungsanbot müsse dem Berechtigten die Information bieten, die er braucht, um sein Einlösungsrecht auszuüben. **RS0020169** (`ECLI:AT:OGH0002:1982:RS0020169`, 8 Entscheidungen, zuletzt 2023): Dissens, Geschäftsunfähigkeit, Irrtum, Nichteintreten einer Bedingung oder Wegfall der Geschäftsgrundlage im Verhältnis zum Dritten führten dazu, dass der Vorkaufsfall nicht eingetreten ist. Nicht modelliert.
* **§ 1073, OGH RS0021839** (`ECLI:AT:OGH0002:1925:RS0021839`, 21 Entscheidungen, zuletzt 2026) und **RS0020157** (`ECLI:AT:OGH0002:1950:RS0020157`, 16 Entscheidungen, zuletzt 2026): Die Einverleibung des Eigentums an einer Liegenschaft mit einverleibtem Vorkaufsrecht setze den Nachweis des Angebots an den Berechtigten (oder seiner Zustimmung) voraus. **RS0020146** (`ECLI:AT:OGH0002:1951:RS0020146`, 3 Entscheidungen, zuletzt 2010): Auch ein ohne Zusammenhang mit einem Kaufvertrag vereinbartes Vorkaufsrecht könne verbüchert werden. **RS0113329** (`ECLI:AT:OGH0002:2000:RS0113329`, 1 Entscheidung, 2000): Ein Vorkaufsrecht sei im Zweifel von allen Berechtigten gemeinsam auszuüben. **RS0128886** (`ECLI:AT:OGH0002:2013:RS0128886`, 1 Entscheidung, 2013): Wird das Vorkaufsrecht nicht fristgerecht ausgeübt, könne der Verpflichtete auf Einwilligung in die Löschung des verbücherten Vorkaufsrechts klagen. Das Grundbuchsverfahren ist nicht modelliert.
* **§ 1074, OGH RS0020171** (`ECLI:AT:OGH0002:1986:RS0020171`, 3 Entscheidungen, zuletzt 2020): Die Unvererblichkeit solle »der im Vorkaufsrecht enthaltenen Beschränkung des freien Verkehrs eine zeitliche Grenze zu setzen«. **RS0133206** (`ECLI:AT:OGH0002:2020:RS0133206`, 3 Entscheidungen, zuletzt 2025): Ein Vorkaufsrecht der Kommanditgesellschaft gehe durch den Übergang des Gesellschaftsvermögens auf den verbleibenden Gesellschafter nach § 142 UGB nicht unter, sondern im Weg der Gesamtrechtsnachfolge auf diesen über. **RS0134059** (`ECLI:AT:OGH0002:2022:RS0134059`, 1 Entscheidung, 2022): Bei der Verschmelzung durch Aufnahme gehe ein Vorkaufsrecht der übertragenden Genossenschaft im Weg der Gesamtrechtsnachfolge auf die übernehmende über. **RS0115958** (`ECLI:AT:OGH0002:2001:RS0115958`, 2 Entscheidungen, zuletzt 2003): Die Erstreckung auf mehrere Vorkaufsfälle könne wirksam vereinbart werden. **RS0109948** (`ECLI:AT:OGH0002:1998:RS0109948`, 2 Entscheidungen, zuletzt 2001): Zugunsten der jeweiligen Eigentümer einer Liegenschaft könne ein Vorkaufsrecht nicht begründet werden.
* **§ 1075, OGH RS0020180** (`ECLI:AT:OGH0002:1983:RS0020180`, 16 Entscheidungen, zuletzt 2026): »Die Frist zur Einlösung beginnt in jenem Zeitpunkt zu laufen, in dem der Verpflichtete dem Berechtigten die Kenntnis aller Tatsachen verschafft hat, welche dieser kennen muss, wenn er sich über die Ausübung des Vorkaufsrechtes schlüssig werden soll, wie Gegenstand, Preis, Zahlungsmodalitäten, Bedingungen, Nebenrechte und Nebenpflichten.« **RS0024918** (`ECLI:AT:OGH0002:1951:RS0024918`, 8 Entscheidungen, zuletzt 2024): Die Anbietung habe unter Angabe des vollständigen Vertragsinhalts mit allen Nebenbedingungen zu erfolgen, »widrigenfalls die Frist für die Einlösung nicht zu laufen beginnt«. **RS0020189** (`ECLI:AT:OGH0002:1949:RS0020189`, 7 Entscheidungen, zuletzt 2019): »Die fristgerechte Erklärung, das Vorkaufsrecht auszuüben, genügt.« **RS0119205** (`ECLI:AT:OGH0002:2004:RS0119205`, 7 Entscheidungen, zuletzt 2021): § 1075 nötige den Berechtigten, im Rahmen der „wirklichen Einlösung“ »auch die geschuldete Nebenleistung oder ihre Sicherstellung anzubieten«; unterbleibe dies während der Einlösungsfrist, erlösche das Vorkaufsrecht. **RS0123235** (`ECLI:AT:OGH0002:2008:RS0123235`, 2 Entscheidungen, zuletzt 2022): Eine abrufbare Bankgarantie über den vom Drittkäufer insgesamt zu entrichtenden Betrag bilde »ein reales Zahlungsanbot als Voraussetzung einer wirklichen Einlösung«. **RS0021984** (`ECLI:AT:OGH0002:1926:RS0021984`, 31 Entscheidungen, zuletzt 2023): Der Rechtssatz lautet nur: »Zur Frage der "wirklichen Einlösung" im Sinne des § 1075 ABGB.« **RS0024878** (`ECLI:AT:OGH0002:1957:RS0024878`, 4 Entscheidungen, zuletzt 2026): Ungenützter Fristablauf könne schon im Grundbuchsgesuch nachgewiesen werden. Siehe Spannungen.
* **§ 1076, OGH RS0120967** (`ECLI:AT:OGH0002:2006:RS0120967`, 2 Entscheidungen, zuletzt 2022): Die freihändige Veräußerung im Konkurs durch den Masseverwalter bewirke keinen Vorkaufsfall. **RS0015656** (`ECLI:AT:OGH0002:1953:RS0015656`, 2 Entscheidungen, zuletzt 2018): Das Vorkaufsrecht des einen Hälfteeigentümers stehe der Aufhebung der Gemeinschaft durch gerichtliche Feilbietung nicht entgegen. **RS0012386** (`ECLI:AT:OGH0002:1993:RS0012386`, 1 Entscheidung, 1993): Ein Vorkaufsberechtigter sei vor der Anberaumung des Versteigerungstermins dem Zwangsversteigerungsverfahren nicht beizuziehen. Letzteres betrifft die Zwangsversteigerung und ist nicht modelliert.
* **§ 1077, OGH RS0020216** (`ECLI:AT:OGH0002:1991:RS0020216`, 10 Entscheidungen, zuletzt 2026): Unter „Nebenbedingungen“ seien außer den zugesicherten Nebenleistungen »auch die übrigen Vertragsbestimmungen (wie etwa die Zahlungskonditionen, die Gefahrtragung, die Gewährleistung und die Kosten der Vertragserrichtung) zu verstehen«. **RS0020190** (`ECLI:AT:OGH0002:1953:RS0020190`, 11 Entscheidungen, zuletzt 2026): »Unwesentliche Nebenleistungen müssen nur dann nicht vom Vorkaufsberechtigten übernommen werden, wenn anzunehmen ist, dass der Verpflichtete den Kaufvertrag mit dem dritten Käufer auch ohne diese Nebenleistungen abgeschlossen hatte.« **RS0132673** (`ECLI:AT:OGH0002:2019:RS0132673`, 2 Entscheidungen, zuletzt 2020): Nebenleistungen, die für den Berechtigten nicht erfüllbar oder unangemessen sind, müsse er im Fall eines entsprechenden Einwands nicht übernehmen, wenn angenommen werden darf, dass der Verpflichtete den Vertrag auch ohne diese Bedingung abgeschlossen hätte. **RS0020188** (`ECLI:AT:OGH0002:1991:RS0020188`, 7 Entscheidungen, zuletzt 2026): Eine Klausel, die wegen drohender Ausübung des Vorkaufsrechts in den Drittvertrag aufgenommen wurde und sich deshalb außerhalb des Synallagmas bewegt, müsse der Berechtigte als „Fremdkörper“ nicht übernehmen. **RS0132672** (`ECLI:AT:OGH0002:2019:RS0132672`, 4 Entscheidungen, zuletzt 2023): Der Berechtigte sei grundsätzlich auch an die Fälligkeit der Kaufpreisforderung nach dem Drittvertrag gebunden. **RS0020174** (`ECLI:AT:OGH0002:1991:RS0020174`, 8 Entscheidungen, zuletzt 2020): Mit der Ausübung entstehe zwischen Berechtigtem und Verpflichtetem ein Kaufvertrag, der inhaltlich mit dem Drittvertrag übereinstimmt.
* **§ 1078, OGH RS0109624** (`ECLI:AT:OGH0002:1998:RS0109624`, 12 Entscheidungen, zuletzt 2024): »Ist eine Sache mit einem Vorkaufsrecht im Sinne des § 1072 ABGB belastet, bildet nur der Abschluss eines Kaufvertrages den Vorkaufsfall; die Ausdehnung des Vorkaufsrechts auf „andere Veräußerungsarten“ im Sinne des § 1078 ABGB bedarf hingegen stets einer besonderen Vereinbarung.« **RS0020203** (`ECLI:AT:OGH0002:1988:RS0020203`, 8 Entscheidungen, zuletzt 2022): Mangels abweichender Vereinbarung löse nur der Verkauf den Vorkaufsfall aus; bei einer Schenkung als „anderer Veräußerungsart“ könne das Vorkaufsrecht nicht ausgeübt werden. **RS0107637** (`ECLI:AT:OGH0002:1997:RS0107637`, 10 Entscheidungen, zuletzt 2024): Zu „anderen Veräußerungsarten“ zählten alle Geschäfte, die das endgültige Ausscheiden einer Sache aus dem Vermögen des einen und ihre Übertragung auf einen anderen bezwecken oder bewirken. **RS0134734** (`ECLI:AT:OGH0002:2024:RS0134734`, 1 Entscheidung, 2024): Bei einem vereinbarten „erweiterten Vorkaufsrecht“ ohne Einschränkung auf bestimmte Veräußerungsarten bilde die testamentarische Erbfolge einen Vorkaufsfall. **RS0020199** (`ECLI:AT:OGH0002:1990:RS0020199`, 9 Entscheidungen, zuletzt 2018): Unter „anderen Vertragsarten“ seien Vertragstypen zu verstehen, bei denen die typischen Vertragszwecke aus der Sicht des Verpflichteten in besonderem Maße an der Person des Partners oder an seiner individuellen Gegenleistung orientiert sind. **RS0014294** (`ECLI:AT:OGH0002:1994:RS0014294`, 7 Entscheidungen, zuletzt 2024): Wechsle eine mit einem verbücherten Vorkaufsrecht belastete Liegenschaft den Eigentümer, ohne den Vorkaufsfall auszulösen, bleibe das Vorkaufsrecht bestehen.
* **§ 1079, OGH RS0020226** (`ECLI:AT:OGH0002:1950:RS0020226`, 13 Entscheidungen, zuletzt 2013): Der aus einem nicht verbücherten Vorkaufsrecht Berechtigte könne vom Verpflichteten, der die Sache ohne Anbot weiterveräußert hat, »einen Schadenersatz, nicht aber Erfüllung begehren«. **RS0020258** (`ECLI:AT:OGH0002:1960:RS0020258`, 8 Entscheidungen, zuletzt 2013): Grundsätzlich kein Herausgabeanspruch des übergangenen Berechtigten gegen den Käufer einer Liegenschaft, wenn das Vorkaufsrecht nicht verbüchert war. **RS0020221** (`ECLI:AT:OGH0002:1980:RS0020221`, 3 Entscheidungen, zuletzt 2002): »Nur bei Verletzung eines dinglichen Vorkaufsrechtes besteht gegen den aus Vorkaufsrecht Verpflichteten auch ein Anspruch auf Naturalersatz.« **RS0020211** (`ECLI:AT:OGH0002:1991:RS0020211`, 4 Entscheidungen, zuletzt 2016): Dem dinglich Berechtigten stehe neben dem Abforderungsanspruch wahlweise auch die Löschungsklage zu. **RS0018155** (`ECLI:AT:OGH0002:1978:RS0018155`, 3 Entscheidungen, zuletzt 2016): Der Berechtigte müsse den tatsächlichen Inhalt des abgeschlossenen Vertrages gegen sich gelten lassen. **RS0020168** (`ECLI:AT:OGH0002:1976:RS0020168`, 4 Entscheidungen, zuletzt 2003): nennt die herrschende Rechtsprechung (nur Schadenersatz, kein Anbietungsanspruch) und beachtliche Argumente der Rechtslehre dagegen. **RS0024788** (`ECLI:AT:OGH0002:1964:RS0024788`, 3 Entscheidungen, zuletzt 2018), **RS0020254**, **RS0130745**: Grundbuchsverfahren, nicht modelliert.

## Spannungen

### § 1075: Die Frist beginnt erst, wenn der Berechtigte die Kenntnis aller Tatsachen hat
**Art:** Einschränkung

**Wortlaut:** § 1075 „Der Berechtigte muß bewegliche Sachen binnen vier und zwanzig Stunden; unbewegliche aber binnen dreyßig Tagen, nach der geschehenen Anbiethung, wirklich einlösen.“ (`NOR12018804`)

**Rechtsprechung:** OGH RS0020180: »Die Frist zur Einlösung beginnt in jenem Zeitpunkt zu laufen, in dem der Verpflichtete dem Berechtigten die Kenntnis aller Tatsachen verschafft hat, welche dieser kennen muss, wenn er sich über die Ausübung des Vorkaufsrechtes schlüssig werden soll«. OGH RS0024918: Die Anbietung habe unter Angabe des vollständigen Vertragsinhalts mit allen Nebenbedingungen zu erfolgen, »widrigenfalls die Frist für die Einlösung nicht zu laufen beginnt«.

**Modell:** Zwei Lesarten des Fristbeginns (`LesartFristbeginn`): nach dem Wortlaut der Tag der Anbietung, nach der Rechtsprechung der Tag, an dem die Kenntnis aller Tatsachen verschafft ist; ohne vollständige Anbietung beginnt die Frist nicht (`fristbeginn1075`). Sie weichen nur ab, wenn die Anbietung unvollständig war oder die Kenntnis erst später verschafft wurde (`lesarten_fristbeginn_gleich_bei_vollstaendiger_anbietung`, `lesarten_fristbeginn_weichen_ab`).

### § 1075: Wann ist „wirklich“ eingelöst?
**Art:** Höchstgericht

**Wortlaut:** § 1075 „Der Berechtigte muß […] binnen dreyßig Tagen, nach der geschehenen Anbiethung, wirklich einlösen.“ (`NOR12018804`)

**Rechtsprechung:** OGH RS0020189: »Die fristgerechte Erklärung, das Vorkaufsrecht auszuüben, genügt.« OGH RS0119205: Der Berechtigte müsse im Rahmen der „wirklichen Einlösung“ »auch die geschuldete Nebenleistung oder ihre Sicherstellung anzubieten«; unterbleibe dies während der Einlösungsfrist, erlösche das Vorkaufsrecht. OGH RS0123235: Eine abrufbare Bankgarantie bilde »ein reales Zahlungsanbot als Voraussetzung einer wirklichen Einlösung«.

**Modell:** Zwei Lesarten (`LesartEinloesung`): bloße fristgerechte Erklärung (RS0020189) oder Erklärung samt Zahlungsanbot und Anbot der Nebenleistung (RS0123235, RS0119205). Das Modell entscheidet nicht, welche gilt; sie weichen nur ab, wenn erklärt, aber nicht beides angeboten wurde (`eingeloest1075`, `lesarten_einloesung_weichen_nur_ab`).

### § 1074: Gesamtrechtsnachfolge trotz Unübertragbarkeit
**Art:** Ergänzung

**Wortlaut:** § 1074 „Auch kann das Vorkaufsrecht weder einem Dritten abgetreten, noch auf die Erben des Berechtigten übertragen werden.“ (`NOR12018803`)

**Rechtsprechung:** OGH RS0133206: Ein Vorkaufsrecht der Kommanditgesellschaft gehe durch den Übergang des Gesellschaftsvermögens auf den verbleibenden Gesellschafter nach § 142 UGB nicht unter, sondern »im Weg der Gesamtrechtsnachfolge auf diesen über«. OGH RS0134059 (Verschmelzung von Genossenschaften) ebenso.

**Modell:** Der Wortlaut nennt Abtretung und Erben; die Gesamtrechtsnachfolge nennt er nicht. `wirkung1074` schließt Abtretung und Erbfolge aus und lässt die Gesamtrechtsnachfolge ungeregelt; die Rechtssätze sagen, dass das Recht dabei übergeht (`gesamtrechtsnachfolge_nicht_ausgeschlossen`).

### § 1077: Nebenleistungen, die der Wortlaut nicht ausnimmt
**Art:** Ergänzung

**Wortlaut:** § 1077 „Kann er die außer dem gewöhnlichen Kaufpreise angebothenen Nebenbedingungen nicht erfüllen, und lassen sie sich auch durch einen Schätzungswerth nicht ausgleichen; so kann das Vorkaufsrecht nicht ausgeübt werden.“ (`NOR12018806`)

**Rechtsprechung:** OGH RS0020190: »Unwesentliche Nebenleistungen müssen nur dann nicht vom Vorkaufsberechtigten übernommen werden, wenn anzunehmen ist, dass der Verpflichtete den Kaufvertrag mit dem dritten Käufer auch ohne diese Nebenleistungen abgeschlossen hatte.« OGH RS0132673: Nebenleistungen, die für den Berechtigten nicht erfüllbar oder unangemessen sind, müsse er im Fall eines entsprechenden Einwands nicht übernehmen, wenn angenommen werden darf, dass der Verpflichtete den Kaufvertrag auch ohne diese Bedingung abgeschlossen hätte.

**Modell:** Nach dem Wortlaut scheitert die Ausübung nur, wenn die Nebenbedingung weder erfüllbar noch durch einen Schätzwert ausgleichbar ist. Die Rechtsprechung nimmt zusätzlich Nebenleistungen aus, ohne die der Drittvertrag abgeschlossen worden wäre (`LesartNebenbedingung`, `ausuebbar1077`). Die Lesarten weichen nur ab, wenn Erfüllbarkeit und Ausgleich fehlen, der Abschluss ohne die Nebenleistung aber feststeht (`lesarten_nebenbedingung_weichen_nur_ab`).

### § 1072: „wieder verkaufen will“ und Vorkaufsfall
**Art:** Einschränkung

**Wortlaut:** § 1072 „… daß der Käufer, wenn er solche wieder verkaufen will, ihm die Einlösung anbiethen soll …“ (`NOR12018801`)

**Rechtsprechung:** OGH RS0020193: Das werde »dahin verstanden, dass der Verpflichtete entweder bereits einen gültigen Kaufvertrag mit dem Dritten abgeschlossen hat oder aber ein bindendes Offert des Dritten vorliegt und der Verpflichtete verkaufen will«. OGH RS0020327: Der Vorkaufsfall trete nicht ein, solange der Drittvertrag wegen einer notwendigen Genehmigung in Schwebe ist.

**Modell:** Zwei Lesarten (`LesartVorkaufsfall`): Nach dem Wortlaut genügt der Verkaufswille; nach der Rechtsprechung braucht es einen gültigen Kaufvertrag oder ein bindendes Offert des Dritten (mit Verkaufswille), und der Drittvertrag darf nicht in Schwebe sein (`vorkaufsfall1072`, `lesarten_vorkaufsfall_weichen_ab`).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 1075 gibt die Fristen „binnen vier und zwanzig Stunden“ für bewegliche und „binnen dreyßig Tagen“ für unbewegliche Sachen. Das Modell zählt die 24 Stunden vom Zeitpunkt der Anbietung (Stundenzählung als Eingabe) und die dreißig Tage nach § 902 Abs 1 ABGB ab dem Tag nach der Anbietung (Annahme 4); wie ein Fristablauf an einem Samstag, Sonntag oder Feiertag zu behandeln ist, ist nicht modelliert (siehe `Grundlagen.Fristende`).
* § 1077 Satz 2 sagt nicht, wie ein „Schätzungswerth“ ausgleicht. Das Modell addiert den Schätzwert zum Preis (`gesamtleistung1077`, Annahme 5); ob der Ausgleich so zu rechnen ist, sagt weder der Wortlaut noch ein gelesener Rechtssatz.
* § 1079 nennt als Pflichtigen den „Besitzer“, § 1072 den „Käufer“. Das Modell nimmt den Pflichtigen als gegeben (Eingabe); die Frage, wer „Besitzer“ ist, ist nicht modelliert.
* § 1073 Satz 2 spricht von „unbewegliche Güter“; das Modell nimmt die Sachart als Eingabe und erfasst durch die Eintragung nur die unbeweglichen.

## Befunde

* **§ 1073: Verdinglicht wird das Vorkaufsrecht nur bei unbeweglichen Sachen und nur durch Eintragung in die öffentlichen Bücher; sonst bleibt es persönlich (`eintragung_verdinglicht`, `beweglich_bleibt_persoenlich`, `ohne_eintragung_persoenlich`).**
* **§ 1074: Abtretung an einen Dritten und Übergang auf die Erben sind ausgeschlossen, die Gesamtrechtsnachfolge ist im Wortlaut nicht erfasst (`abtretung_ausgeschlossen`, `erbfolge_ausgeschlossen`, `gesamtrechtsnachfolge_nicht_ausgeschlossen`).**
* **§ 1075: Bei beweglichen Sachen ist die Einlösung noch in der vierundzwanzigsten Stunde, bei unbeweglichen am dreißigsten Tag nach der Anbietung rechtzeitig, danach erlischt das Vorkaufsrecht (`beweglich_am_ende`, `beweglich_zu_spaet`, `unbeweglich_am_letzten_tag`, `unbeweglich_zu_spaet`, `ohne_einloesung_nach_frist`, `fristen1075_beispiele`).**
* **§ 1076: Bei gerichtlicher Feilbietung hat das Vorkaufsrecht keine andere Wirkung als die Vorladung des einverleibten Berechtigten; ein Einlösungsrecht entsteht nicht (`feilbietung_nur_vorladung`, `feilbietung_nicht_einverleibt`, `keine_feilbietung_nicht_erfasst`).**
* **§ 1077: Der Berechtigte zahlt den vollständigen Preis des Dritten, außer es ist anderes verabredet; sind die Nebenbedingungen weder erfüllbar noch ausgleichbar, kann er nicht einlösen (`preis_des_dritten`, `preis_abweichend_vereinbart`, `nebenbedingung_unerfuellbar_nicht_ausuebbar`, `nebenbedingung_erfuellbar_ausuebbar`).**
* **§ 1078: Nur der Verkauf löst den Vorkaufsfall aus; jede andere Veräußerungsart nur bei besonderer Verabredung (`nur_kauf_ohne_verabredung`, `andere_art_mit_verabredung`).**
* **§ 1079: Ohne Anbot haftet der Besitzer für allen Schaden; nur beim dinglichen Vorkaufsrecht kann die Sache dem Dritten abgefordert werden (`ohne_anbot_schadenersatz`, `abforderung_nur_dinglich`, `mit_anbot_keine_folge`).**
* **Spannungen:** `lesarten_vorkaufsfall_weichen_ab`, `lesarten_fristbeginn_weichen_ab`, `lesarten_einloesung_weichen_nur_ab`, `lesarten_nebenbedingung_weichen_nur_ab`.

**Annahmen:** (1) Ob ein gültiger Kaufvertrag, ein bindendes Offert, ein schwebender Drittvertrag oder die Erfüllbarkeit und Ausgleichbarkeit von Nebenbedingungen vorliegt, sind Tatsachen oder Wertungen und Eingaben; Wertungen sind `ja`, `nein`, `offen`. (2) Ob das Vorkaufsrecht eingetragen ist und ob die Anbietung erfolgt ist, sind Tatsachen und Eingaben. (3) Beträge sind ganze Cent. (4) Die Frist von dreißig Tagen läuft nach § 902 Abs 1 ABGB ab dem Tag nach der Anbietung; der letzte Tag gehört noch zur Frist (§ 1075: „binnen“ und „Nach Verlauf dieser Zeit“). Die vierundzwanzig Stunden zählt das Modell in ganzen Stunden ab dem Zeitpunkt der Anbietung; die Stundenzahl der Anbietung und der Einlösung sind Eingaben auf derselben Zeitachse. (5) Der Schätzwert ausgleichbarer Nebenbedingungen wird zum Preis addiert. (6) `nein` einer Wertungsfunktion zu einem Satz heißt nur, dass die Vorschrift die Rechtsfolge nicht anordnet, nicht, dass das Gegenteil gilt.

## Nicht modelliert

* § 1072: Die Begründung des Vorkaufsrechts selbst (Vorbehalt beim Verkauf; selbständige Vereinbarung nach RS0020438), das Vorpachtrecht (RS0008938), Umgehungsgeschäfte (RS0101995), der Inhalt des Einlösungsanbots (RS0020353), Fälle, in denen der Drittvertrag unwirksam ist (RS0020169), Vorkaufsrecht juristischer Personen (RS0020289).
* § 1073: Das Grundbuchsverfahren (RS0021839, RS0020157, RS0128886, RS0020146), die gemeinsame Ausübung durch mehrere Berechtigte (RS0113329).
* § 1074: Die Übertragung auf einen Rechtsnachfolger des Verpflichteten und die Erstreckung auf mehrere Vorkaufsfälle (RS0115958), das Vorkaufsrecht zugunsten jeweiliger Eigentümer (RS0109948).
* § 1075: Der Begriff der „wirklichen Einlösung“ im Einzelnen und der Inhalt des Anbots (siehe Spannungen), die Wirkungen der Ausübung (Kaufvertrag nach RS0020189).
* § 1076: Die Zwangsversteigerung (RS0012386), die freihändige Veräußerung im Konkurs (RS0120967), die Aufhebung einer Miteigentumsgemeinschaft (RS0015656).
* § 1077: Die Einzelheiten der Nebenbedingungen (RS0020216, RS0020188, RS0132672), die Gleichheit des Kaufvertrags mit dem Drittvertrag (RS0020174).
* § 1078: Die Abgrenzung der „anderen Veräußerungsarten“ im Einzelnen (RS0107637, RS0020199), das erweiterte Vorkaufsrecht und die Erbfolge (RS0134734).
* § 1079: Die Höhe des Schadens, die Behandlung des Dritten nach redlichem oder unredlichem Besitz, Löschungsklage und Streitanmerkung (RS0020211, RS0024788).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1072 bis 1079 ABGB, OGH RS0020189, RS0123235, RS0119205 | `lesarten_vorkaufsfall_weichen_ab`, `eintragung_verdinglicht`, `beweglich_bleibt_persoenlich`, `ohne_eintragung_persoenlich`, `abtretung_ausgeschlossen`

namespace AustrianLawLean.ABGB.Vorkaufsrecht

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Anbietungspflicht und Vorkaufsfall (§ 1072) -/

/-- Lesart zu § 1072 „wieder verkaufen will“: nach dem Wortlaut genügt der Verkaufswille; nach RS0020193 braucht es einen gültigen Kaufvertrag oder ein bindendes Offert des Dritten (mit Verkaufswille), und nach RS0020327 darf der Drittvertrag nicht wegen einer Genehmigung in Schwebe sein. -/
inductive LesartVorkaufsfall where
  /-- Der Verkaufswille des Verpflichteten genügt. -/
  | wortlaut
  /-- Gültiger Kaufvertrag oder bindendes Offert des Dritten, nicht in Schwebe. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 1072: Ist der Vorkaufsfall eingetreten, muss der Käufer dem Berechtigten die Einlösung anbieten? Eingaben: Verkaufswille, gültiger Kaufvertrag mit dem Dritten, bindendes Offert des Dritten, Drittvertrag in Schwebe (etwa wegen einer Genehmigung). -/
def vorkaufsfall1072 (l : LesartVorkaufsfall) (verkaufswille kaufvertrag offert schwebt : Bool) : Bool :=
  match l with
  | .wortlaut => verkaufswille
  | .rechtsprechung => (kaufvertrag || (offert && verkaufswille)) && !schwebt

/-- **Befund (Lesarten zu § 1072):** Die beiden Lesarten weichen genau dann ab, wenn der Verkaufswille besteht, aber weder Kaufvertrag noch Offert vorliegen oder der Drittvertrag schwebt, oder wenn ein Kaufvertrag ohne Verkaufswille vorliegt und nicht schwebt. -/
theorem lesarten_vorkaufsfall_weichen_ab (a k o s : Bool) :
    vorkaufsfall1072 .wortlaut a k o s ≠ vorkaufsfall1072 .rechtsprechung a k o s ↔
      (a = true ∧ ((k = false ∧ o = false) ∨ s = true)) ∨ (a = false ∧ k = true ∧ s = false) := by
  cases a <;> cases k <;> cases o <;> cases s <;> decide

/-- **Befund (§ 1072):** Liegen Verkaufswille, Kaufvertrag und kein Schwebezustand vor, ist der Vorkaufsfall in beiden Lesarten eingetreten; schwebt der Drittvertrag, nach der Rechtsprechung nicht. -/
theorem vorkaufsfall_beispiele :
    vorkaufsfall1072 .wortlaut true true false false = true ∧ vorkaufsfall1072 .rechtsprechung true true false false = true ∧
    vorkaufsfall1072 .rechtsprechung true true false true = false ∧ vorkaufsfall1072 .wortlaut true true false true = true := by
  decide

/-! ## Persönliches und dingliches Recht (§ 1073) -/

/-- Art der Sache. -/
inductive Sachart where
  /-- Bewegliche Sache. -/
  | beweglich
  /-- Unbewegliche Sache (Liegenschaft). -/
  | unbeweglich
  deriving DecidableEq, Repr

/-- Rechtsnatur des Vorkaufsrechts. -/
inductive Rechtsnatur where
  /-- Persönliches Recht (die Regel). -/
  | persoenlich
  /-- Dingliches Recht (durch Eintragung in die öffentlichen Bücher). -/
  | dinglich
  deriving DecidableEq, Repr

/-- § 1073: Das Vorkaufsrecht ist in der Regel ein persönliches Recht; bei unbeweglichen Sachen kann es durch Eintragung in die öffentlichen Bücher dinglich werden. -/
def rechtsnatur1073 (s : Sachart) (eingetragen : Bool) : Rechtsnatur :=
  match s, eingetragen with
  | .unbeweglich, true => .dinglich
  | _, _ => .persoenlich

/-- **Befund (§ 1073 Satz 2):** Bei einer unbeweglichen Sache wird das Vorkaufsrecht durch die Eintragung dinglich. -/
theorem eintragung_verdinglicht : rechtsnatur1073 .unbeweglich true = .dinglich := by decide

/-- **Befund (§ 1073 Satz 1):** Bei beweglichen Sachen bleibt das Vorkaufsrecht persönlich, auch wenn von einer „Eintragung“ die Rede wäre. -/
theorem beweglich_bleibt_persoenlich (e : Bool) : rechtsnatur1073 .beweglich e = .persoenlich := by
  cases e <;> decide

/-- **Befund (§ 1073 Satz 1):** Ohne Eintragung ist das Vorkaufsrecht auch bei einer unbeweglichen Sache persönlich. -/
theorem ohne_eintragung_persoenlich (s : Sachart) : rechtsnatur1073 s false = .persoenlich := by
  cases s <;> decide

/-! ## Keine Übertragung (§ 1074) -/

/-- Wie das Vorkaufsrecht auf einen anderen übergehen soll. -/
inductive Uebergang where
  /-- Abtretung an einen Dritten. -/
  | abtretung
  /-- Übergang auf die Erben des Berechtigten. -/
  | erbfolge
  /-- Gesamtrechtsnachfolge, etwa bei Verschmelzung (RS0133206, RS0134059). -/
  | gesamtrechtsnachfolge
  deriving DecidableEq, Repr

/-- Aussage des § 1074 zu einem Übergang. -/
inductive Wirkung1074 where
  /-- Der Übergang ist ausgeschlossen. -/
  | ausgeschlossen
  /-- § 1074 sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 1074: Das Vorkaufsrecht kann weder einem Dritten abgetreten noch auf die Erben übertragen werden; zur Gesamtrechtsnachfolge sagt der Wortlaut nichts. -/
def wirkung1074 (u : Uebergang) : Wirkung1074 :=
  match u with
  | .abtretung => .ausgeschlossen
  | .erbfolge => .ausgeschlossen
  | .gesamtrechtsnachfolge => .nichtGeregelt

/-- **Befund (§ 1074):** Die Abtretung an einen Dritten ist ausgeschlossen. -/
theorem abtretung_ausgeschlossen : wirkung1074 .abtretung = .ausgeschlossen := by decide

/-- **Befund (§ 1074):** Der Übergang auf die Erben ist ausgeschlossen. -/
theorem erbfolge_ausgeschlossen : wirkung1074 .erbfolge = .ausgeschlossen := by decide

/-- **Befund (Spannung zu § 1074):** Die Gesamtrechtsnachfolge schließt der Wortlaut nicht aus; RS0133206 und RS0134059 lassen das Recht dabei übergehen. -/
theorem gesamtrechtsnachfolge_nicht_ausgeschlossen : wirkung1074 .gesamtrechtsnachfolge ≠ .ausgeschlossen := by decide

/-! ## Frist zur Einlösung (§ 1075) -/

/-- Stand des Vorkaufsrechts nach § 1075. -/
inductive Stand where
  /-- Rechtzeitig eingelöst. -/
  | eingeloest
  /-- Die Frist läuft noch. -/
  | frist
  /-- Das Vorkaufsrecht ist erloschen. -/
  | erloschen
  deriving DecidableEq, Repr

/-- Bewegliche Sachen: Letzte Stunde der Frist, vierundzwanzig Stunden nach der Anbietung (Stundenzählung als Eingabe). -/
def fristendeStunde1075 (angebot : Nat) : Nat := angebot + 24

/-- Unbewegliche Sachen: Letzter Tag der Frist, dreißig Tage nach der Anbietung (§ 902 Abs 1 ABGB: Der Tag der Anbietung wird nicht mitgezählt). -/
def fristendeTag1075 (angebotAm : Datum) : Datum := Datum.plusTage angebotAm 30

/-- § 1075 bei beweglichen Sachen: Einlösung binnen vierundzwanzig Stunden nach der Anbietung; danach ist das Vorkaufsrecht erloschen. Die Stunde der Einlösung ist nur dann Eingabe, wenn eingelöst wurde; Stichtag: die Stunde der Betrachtung. -/
def stand1075Beweglich (angebot stichtag : Nat) (eingeloestIn : Option Nat) : Stand :=
  match eingeloestIn with
  | some e => if e ≤ fristendeStunde1075 angebot then .eingeloest else .erloschen
  | none => if stichtag ≤ fristendeStunde1075 angebot then .frist else .erloschen

/-- § 1075 bei unbeweglichen Sachen: Einlösung binnen dreißig Tagen nach der Anbietung; der letzte Tag gehört noch zur Frist (Annahme 4). -/
def stand1075Unbeweglich (angebotAm stichtag : Datum) (eingeloestAm : Option Datum) : Stand :=
  match eingeloestAm with
  | some e => if Datum.le e (fristendeTag1075 angebotAm) then .eingeloest else .erloschen
  | none => if Datum.le stichtag (fristendeTag1075 angebotAm) then .frist else .erloschen

/-- **Befund (§ 1075, bewegliche Sachen):** Wird in der vierundzwanzigsten Stunde nach der Anbietung eingelöst, ist rechtzeitig eingelöst. -/
theorem beweglich_am_ende (a s : Nat) : stand1075Beweglich a s (some (a + 24)) = .eingeloest := by
  simp [stand1075Beweglich, fristendeStunde1075]

/-- **Befund (§ 1075, bewegliche Sachen):** Wird erst nach der vierundzwanzigsten Stunde eingelöst, ist das Vorkaufsrecht erloschen. -/
theorem beweglich_zu_spaet (a s e : Nat) (h : a + 24 < e) : stand1075Beweglich a s (some e) = .erloschen := by
  have h' : ¬ e ≤ a + 24 := by omega
  simp [stand1075Beweglich, fristendeStunde1075, h']

/-- **Befund (§ 1075, unbewegliche Sachen):** Wird am dreißigsten Tag nach der Anbietung eingelöst, ist rechtzeitig eingelöst. -/
theorem unbeweglich_am_letzten_tag (a s : Datum) : stand1075Unbeweglich a s (some (fristendeTag1075 a)) = .eingeloest := by
  have h : Datum.le (fristendeTag1075 a) (fristendeTag1075 a) = true := by simp [Datum.le]
  simp [stand1075Unbeweglich, h]

/-- **Befund (§ 1075, unbewegliche Sachen):** Wird erst nach dem dreißigsten Tag eingelöst, ist das Vorkaufsrecht erloschen. -/
theorem unbeweglich_zu_spaet (a s e : Datum) (h : Datum.lt (fristendeTag1075 a) e = true) :
    stand1075Unbeweglich a s (some e) = .erloschen := by
  have h' : Datum.le e (fristendeTag1075 a) = false := Datum.le_eq_false_of_lt e _ h
  simp [stand1075Unbeweglich, h']

/-- **Befund (§ 1075):** Ohne Einlösung ist das Vorkaufsrecht nach Ablauf der Frist erloschen (unbewegliche Sachen: nach dem dreißigsten Tag; bewegliche: nach der vierundzwanzigsten Stunde). -/
theorem ohne_einloesung_nach_frist (a s : Datum) (h : Datum.lt (fristendeTag1075 a) s = true) (n s' : Nat) (h2 : n + 24 < s') :
    stand1075Unbeweglich a s none = .erloschen ∧ stand1075Beweglich n s' none = .erloschen := by
  have h' : Datum.le s (fristendeTag1075 a) = false := Datum.le_eq_false_of_lt s _ h
  have h2' : ¬ s' ≤ n + 24 := by omega
  simp [stand1075Unbeweglich, stand1075Beweglich, fristendeStunde1075, h', h2']

/-- Beispiele (Grenzen): Anbietung in Stunde 100: Einlösung in Stunde 124 rechtzeitig, in Stunde 125 erloschen; Anbietung am 1. 3. 2027: Einlösung am 31. 3. 2027 rechtzeitig, am 1. 4. 2027 erloschen; ohne Einlösung am 31. 3. noch Frist, am 1. 4. erloschen; Anbietung am 2. 1. 2027: Ende am 1. 2. 2027. -/
theorem fristen1075_beispiele :
    stand1075Beweglich 100 110 (some 124) = .eingeloest ∧ stand1075Beweglich 100 110 (some 125) = .erloschen ∧
    stand1075Beweglich 100 124 none = .frist ∧ stand1075Beweglich 100 125 none = .erloschen ∧
    stand1075Unbeweglich ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ (some ⟨2027, 3, 31⟩) = .eingeloest ∧
    stand1075Unbeweglich ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ (some ⟨2027, 4, 1⟩) = .erloschen ∧
    stand1075Unbeweglich ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ none = .frist ∧ stand1075Unbeweglich ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ none = .erloschen ∧
    fristendeTag1075 ⟨2027, 1, 2⟩ = ⟨2027, 2, 1⟩ := by
  decide +kernel

/-- Lesart zum Fristbeginn nach § 1075: Tag der Anbietung (Wortlaut) oder Tag, an dem die Kenntnis aller Tatsachen verschafft ist (RS0020180, RS0024918). -/
inductive LesartFristbeginn where
  /-- „nach der geschehenen Anbiethung“: Tag der Anbietung. -/
  | wortlaut
  /-- Tag, an dem der Berechtigte alle Tatsachen kennt; ohne vollständige Anbietung beginnt die Frist nicht. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Fristbeginn nach § 1075: `angebotAm` ist der Tag der (ersten) Anbietung, `kenntnisAm` der Tag, an dem dem Berechtigten die Kenntnis aller Tatsachen verschafft war (falls überhaupt). `none` heißt: Die Frist hat nicht begonnen. -/
def fristbeginn1075 (l : LesartFristbeginn) (angebotAm : Datum) (kenntnisAm : Option Datum) : Option Datum :=
  match l with
  | .wortlaut => some angebotAm
  | .rechtsprechung => kenntnisAm

/-- **Befund (Spannung zu § 1075):** War die Anbietung vollständig, beginnt die Frist in beiden Lesarten am selben Tag. -/
theorem lesarten_fristbeginn_gleich_bei_vollstaendiger_anbietung (a : Datum) :
    fristbeginn1075 .wortlaut a (some a) = fristbeginn1075 .rechtsprechung a (some a) := by
  rfl

/-- **Befund (Spannung zu § 1075):** Wurde die Anbietung nie vollständig, beginnt die Frist nach der Rechtsprechung nicht, nach dem Wortlaut am Tag der Anbietung; wurde die Kenntnis erst später verschafft, beginnt sie nach der Rechtsprechung später. -/
theorem lesarten_fristbeginn_weichen_ab :
    fristbeginn1075 .wortlaut ⟨2027, 3, 1⟩ none ≠ fristbeginn1075 .rechtsprechung ⟨2027, 3, 1⟩ none ∧
    fristbeginn1075 .wortlaut ⟨2027, 3, 1⟩ (some ⟨2027, 3, 10⟩) ≠ fristbeginn1075 .rechtsprechung ⟨2027, 3, 1⟩ (some ⟨2027, 3, 10⟩) := by
  decide

/-- Lesart zur „wirklichen“ Einlösung nach § 1075: fristgerechte Erklärung (RS0020189) oder Erklärung samt Zahlungsanbot und Anbot der Nebenleistung (RS0123235, RS0119205). -/
inductive LesartEinloesung where
  /-- Die fristgerechte Erklärung genügt. -/
  | erklaerung
  /-- Erklärung, Zahlungsanbot und Anbot der Nebenleistung (oder ihrer Sicherstellung). -/
  | zahlungsanbot
  deriving DecidableEq, Repr

/-- § 1075 „wirklich einlösen“: Wurde innerhalb der Frist eingelöst? Eingaben: fristgerechte Erklärung, fristgerechtes Zahlungsanbot, fristgerechtes Anbot der Nebenleistung (oder ihrer Sicherstellung). -/
def eingeloest1075 (l : LesartEinloesung) (erklaert zahlungsanbot nebenleistungsanbot : Bool) : Bool :=
  match l with
  | .erklaerung => erklaert
  | .zahlungsanbot => erklaert && zahlungsanbot && nebenleistungsanbot

/-- **Befund (Spannung zu § 1075):** Die Lesarten weichen nur ab, wenn erklärt wurde, aber nicht zugleich Zahlung und Nebenleistung angeboten wurden; die zweite Lesart ist nie weiter als die erste. -/
theorem lesarten_einloesung_weichen_nur_ab (e z n : Bool)
    (h : eingeloest1075 .erklaerung e z n ≠ eingeloest1075 .zahlungsanbot e z n) :
    e = true ∧ (z = false ∨ n = false) := by
  cases e <;> cases z <;> cases n <;> simp_all [eingeloest1075]

/-- **Befund (§ 1075):** Wer erklärt, zahlt und die Nebenleistung anbietet, hat in beiden Lesarten eingelöst; wer nur erklärt, nur nach der ersten. -/
theorem einloesung_beispiele :
    eingeloest1075 .erklaerung true true true = true ∧ eingeloest1075 .zahlungsanbot true true true = true ∧
    eingeloest1075 .erklaerung true false false = true ∧ eingeloest1075 .zahlungsanbot true false false = false := by
  decide

/-! ## Gerichtliche Feilbietung (§ 1076) -/

/-- Wirkung des Vorkaufsrechts bei gerichtlicher Feilbietung. -/
structure Wirkung1076 where
  /-- Entsteht ein Einlösungsrecht? -/
  einloesungsrecht : Bool
  /-- Muss der Berechtigte zur Feilbietung vorgeladen werden? -/
  vorladung : Bool
  deriving DecidableEq, Repr

/-- § 1076: Bei einer gerichtlichen Feilbietung hat das Vorkaufsrecht keine andere Wirkung, als dass der einverleibte Berechtigte vorgeladen werden muss. `none`: keine gerichtliche Feilbietung, § 1076 greift nicht ein. -/
def wirkung1076 (feilbietung einverleibt : Bool) : Option Wirkung1076 :=
  if feilbietung then some ⟨false, einverleibt⟩ else none

/-- **Befund (§ 1076):** Bei gerichtlicher Feilbietung wird der einverleibte Berechtigte vorgeladen und hat kein Einlösungsrecht. -/
theorem feilbietung_nur_vorladung : wirkung1076 true true = some ⟨false, true⟩ := by decide

/-- **Befund (§ 1076):** Ist der Berechtigte nicht einverleibt, gibt es bei der Feilbietung weder Einlösungsrecht noch Vorladung nach § 1076. -/
theorem feilbietung_nicht_einverleibt : wirkung1076 true false = some ⟨false, false⟩ := by decide

/-- **Befund (§ 1076):** Ohne gerichtliche Feilbietung trifft § 1076 keine Aussage. -/
theorem keine_feilbietung_nicht_erfasst (e : Bool) : wirkung1076 false e = none := by
  cases e <;> decide

/-! ## Preis und Nebenbedingungen (§ 1077) -/

/-- § 1077 Satz 1: Der Berechtigte entrichtet den vollständigen Preis des Dritten, außer es ist etwas anderes verabredet (abweichend: der verabredete Preis). Beträge in Cent. -/
def preis1077 (dritterPreis : Nat) (abweichend : Option Nat) : Nat :=
  match abweichend with
  | some p => p
  | none => dritterPreis

/-- **Befund (§ 1077 Satz 1):** Ohne andere Verabredung ist der volle Preis des Dritten zu entrichten. -/
theorem preis_des_dritten (p : Nat) : preis1077 p none = p := rfl

/-- **Befund (§ 1077 Satz 1):** Bei anderer Verabredung gilt der verabredete Preis, nicht der des Dritten. -/
theorem preis_abweichend_vereinbart (p q : Nat) : preis1077 p (some q) = q := rfl

/-- Lesart zu § 1077 Satz 2: nach dem Wortlaut scheitert die Ausübung nur, wenn die Nebenbedingung weder erfüllbar noch ausgleichbar ist; nach RS0020190 und RS0132673 kommen Nebenleistungen hinzu, ohne die der Drittvertrag abgeschlossen worden wäre. -/
inductive LesartNebenbedingung where
  /-- Nur Erfüllbarkeit oder Ausgleich durch einen Schätzwert. -/
  | wortlaut
  /-- Zusätzlich: Der Drittvertrag wäre auch ohne die Nebenleistung abgeschlossen worden. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 1077 Satz 2: Kann das Vorkaufsrecht trotz der Nebenbedingungen ausgeübt werden? `ja`: ausübbar; `nein`: § 1077 schließt die Ausübung aus; `offen`: nicht entschieden. Eingaben: erfüllbar, durch Schätzwert ausgleichbar, Drittvertrag wäre ohne die Nebenleistung abgeschlossen worden. -/
def ausuebbar1077 (l : LesartNebenbedingung) (erfuellbar ausgleichbar ohneNebenleistung : Wertung) : Wertung :=
  match l with
  | .wortlaut => erfuellbar.oder ausgleichbar
  | .rechtsprechung => (erfuellbar.oder ausgleichbar).oder ohneNebenleistung

/-- **Befund (§ 1077 Satz 2):** Sind die Nebenbedingungen weder erfüllbar noch ausgleichbar, kann das Vorkaufsrecht nach dem Wortlaut nicht ausgeübt werden. -/
theorem nebenbedingung_unerfuellbar_nicht_ausuebbar (o : Wertung) :
    ausuebbar1077 .wortlaut .nein .nein o = .nein := by
  cases o <;> decide

/-- **Befund (§ 1077 Satz 2):** Sind die Nebenbedingungen erfüllbar, kann das Vorkaufsrecht in beiden Lesarten ausgeübt werden; ebenso, wenn der Schätzwert sie ausgleicht. -/
theorem nebenbedingung_erfuellbar_ausuebbar (l : LesartNebenbedingung) (a o : Wertung) :
    ausuebbar1077 l .ja a o = .ja ∧ ausuebbar1077 l a .ja o = .ja := by
  cases l <;> cases a <;> cases o <;> decide

/-- **Befund (Spannung zu § 1077):** Die Lesarten weichen nur ab, wenn die Nebenbedingung weder erfüllbar noch ausgleichbar ist und der Abschluss ohne sie feststeht oder offen ist. -/
theorem lesarten_nebenbedingung_weichen_nur_ab (e a o : Wertung)
    (h : ausuebbar1077 .wortlaut e a o ≠ ausuebbar1077 .rechtsprechung e a o) :
    e ≠ .ja ∧ a ≠ .ja ∧ o ≠ .nein := by
  cases e <;> cases a <;> cases o <;> simp_all [ausuebbar1077, Wertung.oder]

/-- Beispiel (Spannung zu § 1077): Weder erfüllbar noch ausgleichbar: nach dem Wortlaut nicht ausübbar, nach der Rechtsprechung ausübbar, wenn der Drittvertrag auch ohne die Nebenleistung abgeschlossen worden wäre. -/
theorem nebenbedingung_beispiel :
    ausuebbar1077 .wortlaut .nein .nein .ja = .nein ∧ ausuebbar1077 .rechtsprechung .nein .nein .ja = .ja := by
  decide

/-- § 1077 Satz 2 (Annahme 5): Der Berechtigte leistet den Preis und den Schätzwert der nicht erfüllbaren Nebenbedingungen (Cent). -/
def gesamtleistung1077 (preis schaetzwert : Nat) : Nat := preis + schaetzwert

/-- **Befund (Annahme 5 zu § 1077):** Ohne Schätzwert ist die Gesamtleistung der Preis; der Schätzwert erhöht sie um genau seinen Betrag. -/
theorem gesamtleistung_beispiele :
    gesamtleistung1077 30000000 0 = 30000000 ∧ gesamtleistung1077 30000000 250000 = 30250000 := by
  decide

/-! ## Andere Veräußerungsarten (§ 1078) -/

/-- Art der Veräußerung durch den Verpflichteten. -/
inductive Veraeusserung where
  /-- Kauf. -/
  | kauf
  /-- Schenkung (RS0020203). -/
  | schenkung
  /-- Eine andere Veräußerungsart. -/
  | andere
  deriving DecidableEq, Repr

/-- § 1078: Das Vorkaufsrecht gilt für den Kauf; auf andere Veräußerungsarten lässt es sich ohne besondere Verabredung nicht ausdehnen (`verabredet`: besondere Verabredung der Ausdehnung). -/
def vorkaufsfall1078 (v : Veraeusserung) (verabredet : Bool) : Bool :=
  match v with
  | .kauf => true
  | _ => verabredet

/-- **Befund (§ 1078):** Ohne besondere Verabredung löst nur der Kauf den Vorkaufsfall aus, nicht Schenkung oder eine andere Veräußerungsart. -/
theorem nur_kauf_ohne_verabredung :
    vorkaufsfall1078 .kauf false = true ∧ vorkaufsfall1078 .schenkung false = false ∧ vorkaufsfall1078 .andere false = false := by
  decide

/-- **Befund (§ 1078):** Mit besonderer Verabredung kann auch eine andere Veräußerungsart den Vorkaufsfall auslösen. -/
theorem andere_art_mit_verabredung :
    vorkaufsfall1078 .schenkung true = true ∧ vorkaufsfall1078 .andere true = true := by
  decide

/-! ## Folgen des unterlassenen Anbots (§ 1079) -/

/-- Folgen der Verletzung der Anbietungspflicht. -/
structure Folge1079 where
  /-- Haftung für allen Schaden (Satz 1). -/
  schadenersatz : Bool
  /-- Die Sache kann dem Dritten abgefordert werden (Satz 2, nur beim dinglichen Vorkaufsrecht). -/
  abforderung : Bool
  deriving DecidableEq, Repr

/-- § 1079: Hat der Besitzer die Einlösung nicht angeboten, haftet er für allen Schaden; beim dinglichen Vorkaufsrecht kann die veräußerte Sache dem Dritten abgefordert werden. -/
def folge1079 (angeboten : Bool) (n : Rechtsnatur) : Folge1079 :=
  ⟨!angeboten, !angeboten && n == .dinglich⟩

/-- **Befund (§ 1079 Satz 1):** Ohne Anbot besteht der Schadenersatzanspruch, bei persönlichem wie bei dinglichem Vorkaufsrecht. -/
theorem ohne_anbot_schadenersatz (n : Rechtsnatur) : (folge1079 false n).schadenersatz = true := by
  cases n <;> decide

/-- **Befund (§ 1079 Satz 2):** Abgefordert werden kann die Sache nur beim dinglichen Vorkaufsrecht. -/
theorem abforderung_nur_dinglich :
    (folge1079 false .dinglich).abforderung = true ∧ (folge1079 false .persoenlich).abforderung = false := by
  decide

/-- **Befund (§ 1079):** Wurde die Einlösung angeboten, treten die Folgen des § 1079 nicht ein. -/
theorem mit_anbot_keine_folge (n : Rechtsnatur) : folge1079 true n = ⟨false, false⟩ := by
  cases n <;> decide

/-! ## Ein durchgerechneter Fall -/

/-- Beispiel (Nicht-Leerheit): Eine Liegenschaft mit eingetragenem Vorkaufsrecht wird verkauft. Das Recht ist dinglich; wird nicht angeboten, haftet der Besitzer und die Sache kann abgefordert werden; wird am 1. 3. 2027 angeboten, ist die Einlösung am 31. 3. 2027 rechtzeitig und kostet den Preis des Dritten. -/
theorem durchgerechneter_fall :
    rechtsnatur1073 .unbeweglich true = .dinglich ∧
    folge1079 false (rechtsnatur1073 .unbeweglich true) = ⟨true, true⟩ ∧
    stand1075Unbeweglich ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ (some ⟨2027, 3, 31⟩) = .eingeloest ∧
    preis1077 30000000 none = 30000000 := by
  decide +kernel

end AustrianLawLean.ABGB.Vorkaufsrecht
