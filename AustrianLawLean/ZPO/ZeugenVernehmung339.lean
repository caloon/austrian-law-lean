import AustrianLawLean.ZPO.SchriftsatzInhalt
import AustrianLawLean.ZPO.BeweisaufnahmeAkten286
import AustrianLawLean.ZPO.ZeugenLadung327

/-!
# Ablauf der Zeugenvernehmung (§§ 339 bis 344 ZPO)

Das Modul erfasst die Belehrung über die Verweigerungsrechte, die Einzelvernehmung, die Leitung der Vernehmung, das Verbot des Entfernens und die Gegenüberstellung (§ 339), die Befragung zur Person und zur Glaubwürdigkeit, die Fragen des Gerichts (§ 340), das Fragerecht der Parteien (§ 341), die Entscheidung über bestrittene oder unangemessene Fragen (§ 342), die Aufzeichnung der Aussage im Protokoll samt Pflichtvermerken (§ 343) sowie die wiederholte Vernehmung und die Versicherung unter Berufung auf den früheren Eid (§ 344). Wo der Text ein Erachten oder eine Notwendigkeit nennt (nothwendig, unzulässig, unangemessen), steht eine **Wertung** mit offenem Ausgang; wo er schweigt, antwortet das Modell `nichtGeregelt`. Pflicht erfüllt heißt `besteht`, Pflicht verfehlt `ausgeschlossen`; „kann … wenn“ ist eine Befugnis (Lesart in den Annahmen). Die Einzelheiten der Parteibeteiligung stehen in `BeweisaufnahmeAkten286` (§ 289) und werden hier nur verwendet.

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 339 (`NOR12020475`), § 340 (`NOR40105207`), § 341 (`NOR12020477`), § 342 (`NOR12020478`), § 343 (`NOR12020479`), § 344 (`NOR12020480`).

Zitate:
* **§ 339 ZPO:**
  * § 339 Abs 1 Satz 1: „Den Zeugen ist vor ihrer Vernehmung bekannt zu geben, über welche Fragen die Aussage von einem Zeugen verweigert werden darf (§.“
  * § 339 Abs 1 Satz 2: „321).“
  * § 339 Abs 2 Satz 1: „Die Zeugen sind einzeln in Abwesenheit der später abzuhörenden Zeugen zu vernehmen.“
  * § 339 Abs 2 Satz 2: „Die Reihenfolge, in welcher die Abhörung stattzufinden hat, bestimmt bei Vernehmungen vor dem erkennenden Gerichte der Vorsitzende, sonst der beauftragte oder ersuchte Richter.“
  * § 339 Abs 3: „Vor Beendigung der Vernehmung aller vorgeladenen Zeugen darf sich keiner derselben ohne richterliche Erlaubnis entfernen.“
  * § 339 Abs 4: „Zeugen, deren Aussagen von einander abweichen, können einander gegenübergestellt werden.“
* **§ 340 ZPO:**
  * § 340 Abs 1 Satz 1: „Die Vernehmung des Zeugen beginnt damit, daß der Zeuge über Namen, Tag der Geburt, Beschäftigung und Wohnort befragt wird.“
  * § 340 Abs 1 Satz 2: „Bei Vorliegen der Voraussetzungen des § 76 Abs. 2 hat eine Befragung zum Wohnort zu unterbleiben.“
  * § 340 Abs 1 Satz 3: „Erforderlichenfalls sind ihm auch Fragen über solche Umstände, welche seine Glaubwürdigkeit in der vorliegenden Sache betreffen, insbesondere über seine Beziehungen zu den Parteien, vorzulegen.“
  * § 340 Abs 1 Satz 4: „Vor seiner Beeidigung ist der Zeuge auch nach seiner Religion zu befragen.“
  * § 340 Abs 2 Satz 1: „Bei der Abhörung hat der Vorsitzende oder der die Vernehmung leitende beauftragte oder ersuchte Richter an den Zeugen über diejenigen Thatsachen, deren Beweis durch seine Aussage hergestellt werden soll, sowie zur Erforschung des Grundes, auf welchem das Wissen des Zeugen beruht, die geeigneten Fragen zu stellen.“
  * § 340 Abs 2 Satz 2: „Außer dem Vorsitzenden können, wenn die Vernehmung vor dem erkennenden Gerichte stattfindet, auch die übrigen Mitglieder des Senates an den Zeugen Fragen richten.“
* **§ 341 ZPO:**
  * § 341 Abs 1 Satz 1: „Über die Betheiligung der Parteien an der Zeugenvernehmung gelten die Bestimmungen des §.“
  * § 341 Abs 1 Satz 2: „289.“
  * § 341 Abs 2: „In Ansehung derjenigen Personen, welche infolge bestehender Anordnungen nicht verpflichtet sind, zur Abgabe einer Zeugenaussage in bürgerlichen Rechtsangelegenheiten im Gerichtshause zu erscheinen, ist das Fragerecht der Parteien durch rechtzeitige Mittheilung schriftlicher Fragen an den mit der Vernehmung beauftragten Richter auszuüben.“
* **§ 342 ZPO:**
  * § 342 Abs 1 Satz 1: „Wird die Zulässigkeit einer Frage bestritten oder erachtet der Vorsitzende eine Frage als unangemessen zurückzuweisen, so entscheidet hierüber auf Antrag der Senat.“
  * § 342 Abs 1 Satz 2: „Diese Entscheidung steht auch einem beauftragten oder ersuchten Richter zu; sie gilt jedoch in diesem Falle als eine bloß vorläufige und kann durch das erkennende Gericht abgeändert werden.“
  * § 342 Abs 2: „Findet das erkennende Gericht, dass eine bei der Vernehmung vor einem beauftragten oder ersuchten Richter gestellte Frage unzulässig war, so kann dasselbe aussprechen, dass die auf diese Frage ertheilte Antwort im weiteren Laufe des Verfahrens unberücksichtigt bleibe.“
* **§ 343 ZPO:**
  * § 343 Abs 1 Satz 1: „Die Aussage des Zeugen ist nach ihrem wesentlichen Inhalte, sofern es aber nothwendig erscheint, ihrem Wortlaute nach in dem über die Tagsatzung geführten Protokolle aufzuzeichnen.“
  * § 343 Abs 1 Satz 2: „Wurde der Zeuge in einer Verhandlungstagsatzung abgehört, so hat diese Aufzeichnung im Verhandlungsprotokolle zu geschehen.“
  * § 343 Abs 2: „Das Aufgezeichnete ist dem Zeugen und den bei der Vernehmung anwesenden Parteien zur Einsicht vorzulegen oder auf Verlangen vorzulesen.“
  * § 343 Abs 3: „In dem Protokolle ist zu bemerken, ob der Zeuge vor oder nach seiner Abhörung beeidet wurde, ob dessen Beeidigung unterblieben ist oder der Entscheidung des erkennenden Gerichtes vorbehalten wurde, ob die Parteien und welche derselben bei der Abhörung zugegen waren, endlich ob und welche Einwendungen von den Parteien oder vom Zeugen gegen das Protokoll erhoben wurden.“
* **§ 344 ZPO:**
  * § 344 Abs 1: „Das erkennende Gericht kann auf Antrag oder von amtswegen die wiederholte Vernehmung von Zeugen insbesondere anordnen, wenn es die vom beauftragten oder ersuchten Richter für gerechtfertigt erkannte Weigerung der Aussage oder der Beantwortung einzelner Fragen für unzulässig erachtet, wenn Zeugen nicht ordnungsgemäß oder nicht vollständig vernommen wurden, wenn die Aussage in Bezug auf wesentliche Punkte an Unklarheit, Unbestimmtheit oder Zweideutigkeit leidet, oder wenn die Zeugen selbst eine Ergänzung oder Berichtigung ihrer Aussagen für nothwendig erachten.“
  * § 344 Abs 2: „Bei wiederholter oder nachträglicher Vernehmung kann angeordnet werden, dass statt der nochmaligen Beeidigung der Zeuge die Richtigkeit seiner Aussage unter Berufung auf den früher abgelegten Eid zu versichern habe.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 339 (5 Treffer), § 340 (2), § 341 (2), § 342 (1), § 343 (2), § 344 (1). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 339, OLG Wien **RW0001066** (`ECLI:AT:OLG0009:2024:RW0001066`, 2R129/23i; 2024-02-29): »Der Umstand, dass ein Zeuge entgegen § 339 Abs 2 ZPO in Anwesenheit später abzuhörender Zeugen vernommen wird, verwirklicht keinen Verfahrensmangel, sondern ist im Rahmen der Beweiswürdigung zu berücksichtigen.« Einordnung: Die Vernehmung eines Zeugen entgegen § 339 Abs 2 in Anwesenheit später abzuhörender Zeugen ist kein Verfahrensmangel, sondern bei der Beweiswürdigung zu berücksichtigen; modelliert in `verstossGegenEinzelvernehmungAlsMangel`.
* § 339, OGH **RS0040529** (`ECLI:AT:OGH0002:1974:RS0040529`, 2Ob236/74; 4Ob405/79; 1Ob572/80; 6Ob88/16h; 2016-05-30): »Die Entscheidung, ob Zeugen zum Zwecke der Wahrheitsfindung gegenüberzustellen sind, oder ob die Gegenüberstellung mit Rücksicht auf Klarheit, Bestimmtheit und Unzweideutigkeit einer der beiden Aussagen unterbleiben kann, fällt ausschließlich in das Gebiet der Beweiswürdigung.« Einordnung: Ob Zeugen gegenübergestellt werden oder die Gegenüberstellung unterbleiben kann, fällt ausschließlich in das Gebiet der Beweiswürdigung; modelliert in `unterbleibenDerGegenueberstellungAlsMangel` (kein Verfahrensmangel).
* § 339, OGH **RS0108824** (`ECLI:AT:OGH0002:1997:RS0108824`, 1Ob310/97p; 6Ob252/08i; 2009-01-15): »Gründe, die eine Aussageverweigerung rechtfertigen können, sind nicht von Amts wegen wahrzunehmen. Es ist allein Sache des Zeugen, Gründe für eine Aussageverweigerung vorzubringen.« Einordnung: Gründe der Aussageverweigerung sind nicht von Amts wegen wahrzunehmen, es ist allein Sache des Zeugen, sie vorzubringen; modelliert in `ZeugnisVerweigerung320.vonAmtswegenWahrzunehmen`; die Belehrung nach § 339 Abs 1 bleibt davon unberührt (`belehrungErfolgt`).
* § 339, Landesgericht **RSP0000007** (`ECLI:AT:LG00199:2000:RSP0000007`, 36R78/00i; 2000-03-24): »Das Betreten einer an sich öffentlich zugänglichen, allerdings von der Klägerin gemieteten Rasenfläche vor ihrem Veranstaltungsgelände zu Demonstrationszwecken ist keine Besitzstörung, wenn die Beklagten nach einer Verweildauer von 3 bis 10 Minuten einer Aufforderung der Sicherheitsorgane, die Wiese zu verlassen, weil es sich um Privatgrund handle, sofort Folge leisten. Bei Vertretung zweier Beklagter durch einen Rechtsanwalt ist davon auszugehen, dass der Anwalt von beiden nach Kopfteilen entlohnt wird. Ein Kostenzuspruch an beide Beklagte mit einem Gesamtbetrag ist so auszulegen, dass jedem nur ein Kopfteil der Gesamtkostenforderung zustehen soll. Aktivzitate: MietSlg 29.021; MietSlg 30.013; REDOK 1247« Einordnung: Der Rechtssatz betrifft die Besitzstörung durch das Betreten einer Rasenfläche und die Aufteilung von Anwaltskosten auf zwei Beklagte nach Kopfteilen; ohne Bezug zur Belehrung oder Einzelvernehmung der Zeugen, der Treffer ist ein Sammelrechtssatz; nicht modelliert.
* § 339, OGH **RS0040544** (`ECLI:AT:OGH0002:1988:RS0040544`, 13Os69/88; 1988-09-22): »Selbst eine aussagewillige Partei hat das Recht des § 321 ZPO auf Verweigerung der Beantwortung einzelner Fragen (mit Ausnahme des § 380 Abs 1, zweiter Satz, ZPO), sei die Aussage beeidet oder unbeeidet. Demnach ist auch die aussagewillige Partei zwingend wie ein Zeuge über das Recht der Verweigerung nach § 321 ZPO (mit Ausnahme des Abs 1 Z 2) zu belehren.« Einordnung: Auch die aussagewillige Partei hat das Recht des § 321 auf Verweigerung der Beantwortung einzelner Fragen (mit Ausnahme des § 380 Abs 1 zweiter Satz) und ist deshalb wie ein Zeuge über das Verweigerungsrecht nach § 321 (mit Ausnahme von Abs 1 Z 2) zu belehren; modelliert in `belehrungErfolgt` (Fall `aussagewilligePartei`).
* § 340, OGH **RS0040532** (`ECLI:AT:OGH0002:1983:RS0040532`, 4Ob311/83; 1Ob28/86; 10Ob127/00z; 3Ob235/01g; 6Ob84/09k; 10Ob37/15m; 4Ob26/18d; 2018-02-20): »Durch die Vorgangsweise des Prozessgerichtes erster Instanz, welches seine Feststellungen ausschließlich auf zwei "eidesstättige Erklärungen" gestützt hat, ohne deren Verfasser in der mündlichen Streitverhandlung als Zeugen zu vernehmen, wurde das Gebot der Mündlichkeit des Zeugenbeweises missachtet und damit eines der Grundprinzipien des österreichischen Verfahrensrechtes verletzt.« Einordnung: Stützt das Gericht seine Feststellungen ausschließlich auf zwei eidesstättige Erklärungen, ohne deren Verfasser mündlich als Zeugen zu vernehmen, verletzt es das Gebot der Mündlichkeit des Zeugenbeweises; modelliert in `ZeugenLadung327.zeugenaussageZulaessig` (Aussageform schriftlich).
* § 340, OGH **RS0036711** (`ECLI:AT:OGH0002:1986:RS0036711`, 1Ob28/86; 10Ob127/00z; 3Ob235/01g; 9Ob106/03h; 10Ob37/15m; 1Ob39/15i; 2015-10-22): »Zeugen sind im Verfahren mündlich zu vernehmen; schriftliche Zeugenaussagen sind dem österreichischen Recht fremd. Schriftliche Zeugenaussagen laufen sowohl dem Grundsatz der Unmittelbarkeit als auch dem Gebot der Mündlichkeit zuwider und sind somit als Beweismittel unzulässig.« Einordnung: Zeugen sind mündlich zu vernehmen, schriftliche Zeugenaussagen sind als Beweismittel unzulässig (Unmittelbarkeit, Mündlichkeit); modelliert in `ZeugenLadung327.zeugenaussageZulaessig`, hier nicht wiederholt.
* § 341, OLG Innsbruck **RI0100196** (`ECLI:AT:OLG0819:2023:RI0100196`, 13Ra30/23v; 23Rs4/24w; 2024-02-27): »Hat es eine rechtsanwaltlich vertretene Partei unterlassen, im Zuge einer Parteieneinvernahme der Gegenpartei an diese in einer ganz bestimmten, nun in der Berufung aufgeworfenen Richtung weitergehende Detailfragen zu stellen (§§ 380 Abs 1 iVm 341 Abs 1 und 289 Abs 1 ZPO), bedeutet dies ein der berufungswerbenden Partei zuzurechnendes (§ 39 ZPO) Versäumnis: Wenn die rechtsfreundliche Vertretung der Berufungswerberin die Gelegenheit verstreichen ließ, selbst solche ergänzenden Fragen zu stellen, kann das Unterbleiben weiterer Klarstellungen weder als Verfahrensmangel noch als Mangel des Beweisverfahrens erfolgreich geltend gemacht werden.« Einordnung: Lässt eine anwaltlich vertretene Partei die Gelegenheit zu weiteren Detailfragen bei der Parteieneinvernahme verstreichen, ist das ihr zuzurechnendes Versäumnis und kein Verfahrensmangel; modelliert in `BeweisaufnahmeAkten286.unterlasseneFrageAlsMangel`, hier nicht wiederholt.
* § 341, OGH **RS0040376** (`ECLI:AT:OGH0002:1971:RS0040376`, 1Ob85/71; 1Ob102/74; 7Ob76/75; 7Ob53/75; 4Ob340/78; 1Ob520/81; 3Ob585/81; 6Ob724/83; 7Ob686/88; 3Ob111/01x; 6Ob245/07h; 1Ob116/08b; 9Ob47/08i; 6Ob216/14d; 4Ob88/18x; 2018-06-11): »Den Parteien steht auch bei einer vom Gericht angeordneten schriftlichen Begutachtung das Fragerecht zu; auch sie (und nicht nur das Gericht) können das "Verlangen" im Sinne des § 357, 2.Satz stellen (unter Heranziehung der Lehre Pollaks und Neumanns gegen jene Faschings).« Einordnung: Den Parteien steht auch bei einer vom Gericht angeordneten schriftlichen Begutachtung das Fragerecht zu; modelliert in `BeweisaufnahmeAkten286.fragerecht` (Befragter schriftlich begutachtender Sachverständiger); betrifft den Sachverständigen, nicht den Zeugen, und steht bei § 357.
* § 342, OGH **RS0040376** (`ECLI:AT:OGH0002:1971:RS0040376`, 1Ob85/71; 1Ob102/74; 7Ob76/75; 7Ob53/75; 4Ob340/78; 1Ob520/81; 3Ob585/81; 6Ob724/83; 7Ob686/88; 3Ob111/01x; 6Ob245/07h; 1Ob116/08b; 9Ob47/08i; 6Ob216/14d; 4Ob88/18x; 2018-06-11): »Den Parteien steht auch bei einer vom Gericht angeordneten schriftlichen Begutachtung das Fragerecht zu; auch sie (und nicht nur das Gericht) können das "Verlangen" im Sinne des § 357, 2.Satz stellen (unter Heranziehung der Lehre Pollaks und Neumanns gegen jene Faschings).« Einordnung: Dieselbe Entscheidung ist auch zu § 342 abgefragt; Fragerecht bei schriftlicher Begutachtung, siehe zu § 341; für die Entscheidung über bestrittene Fragen nach § 342 enthält der Rechtssatz keine eigene Regel; nicht modelliert.
* § 343, OGH **RS0037253** (`ECLI:AT:OGH0002:1956:RS0037253`, 7Ob373/56; 2Ob100/67; 1967-04-28): »Es handelt sich um eine Protokollierungserleichterung, wenn es im Verhandlungsprotokoll des Berufungsgerichtes heißt, daß Zeugen und Parteien angegeben haben "wie in ersten Instanz".« Einordnung: Der Verweis „wie in erster Instanz“ im Verhandlungsprotokoll des Berufungsgerichts ist eine Protokollierungserleichterung; Einordnung ohne eigene Rechtsfolge, nicht modelliert.
* § 343, OGH **RS0040536** (`ECLI:AT:OGH0002:1954:RS0040536`, 5Os264/54; 1954-12-10): »Die Zeugenaussage ist nach Abschluß der Protokollierung als beendet anzusehen und eine in einem späteren Zeitpunkt in einer neuerlichen Verhandlung erfolgte neuerliche Vernehmung als neue, selbständige Zeugenaussage zu werten.« Einordnung: Nach Abschluss der Protokollierung gilt die Zeugenaussage als beendet; eine spätere neuerliche Vernehmung ist eine neue, selbständige Zeugenaussage; modelliert in `neueSelbstaendigeAussage`.
* § 344, OGH **RS0040538** (`ECLI:AT:OGH0002:1954:RS0040538`, 5Os264/54; 1954-12-10): »Die Erinnerung an den abgelegten Eid hat dieselbe Wirkung wie die neuerliche Ablegung des Eides.« Einordnung: Die Erinnerung an den abgelegten Eid hat dieselbe Wirkung wie die neuerliche Ablegung des Eides; nicht modelliert: Der Rechtssatz sagt nur, dass die Wirkung gleich ist; das wäre eine Konstante (beide Formen ‚besteht‘) und keine Rechenregel. Die Anordnung der Versicherung statt des Eides steht in `versicherungStattEid`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Vorlegen oder Vorlesen (§ 343 Abs 2):** Das Aufgezeichnete ist nach dem Text „zur Einsicht vorzulegen oder auf Verlangen vorzulesen“; ob das Vorlesen auch ohne Verlangen genügt, sagt er nicht. Das Modell lässt es genügen, nach einem Verlangen aber nur das Vorlesen (`aufzeichnungZurKenntnis`).
* **Fragerecht bei Zeugen außerhalb des Gerichtshauses (§ 341 Abs 2):** Der Text sagt, wie das Fragerecht auszuüben ist („durch rechtzeitige Mittheilung schriftlicher Fragen“), nicht, was bei verspäteter oder fehlender Mitteilung gilt; das Modell lässt es offen (`fragerechtSchriftlich`).
* **„Insbesondere“ (§ 344 Abs 1):** Die vier Fälle der wiederholten Vernehmung sind Beispiele; ob andere Gründe genügen, sagt der Text nicht (das Modell kennt sie nicht und antwortet `nichtGeregelt`: `wiederholteVernehmungMoeglich`).
* **Senat und beauftragter Richter (§ 342 Abs 1 Satz 2):** Der Text nennt für die vorläufige Entscheidung den „beauftragten oder ersuchten Richter“, nicht den Einzelrichter; das Modell unterscheidet die drei Organe (`entscheidungVorlaeufig`).
* **Pflichtvermerke (§ 343 Abs 3):** Der Text zählt auf, was im Protokoll „zu bemerken“ ist; was ein Fehlen bewirkt, sagt er nicht, das Modell antwortet `ausgeschlossen` für die verfehlte Pflicht (`protokollvermerkeVollstaendig`).

## Befunde

* **Belehrung und Einzelvernehmung (`belehrung_339_beispiele`, `vernehmung_339_beispiele`):** Zeugen sind über die Verweigerungsrechte zu belehren, aussagewillige Parteien ebenso (ausgenommen die Ausnahme der Z 2); die Einzelvernehmung ist Pflicht, ihr Verstoß ist aber kein Verfahrensmangel (OLG Wien RW0001066), ebenso das Unterbleiben der Gegenüberstellung (OGH RS0040529).
* **Wohnort (`personalien_340_beispiele`):** Die Befragung zum Wohnort hat zu unterbleiben, wenn die Voraussetzungen des § 76 Abs 2 vorliegen (`SchriftsatzInhalt.absehenVonZeugenWohnort`); bleiben sie offen, bleibt die Befragung offen.
* **Fragen (`fragerecht_341_beispiele`, `fragen_342_beispiele`):** Das Fragerecht der Parteien richtet sich nach § 289 (`BeweisaufnahmeAkten286.fragerecht`); die Entscheidung des beauftragten oder ersuchten Richters über bestrittene Fragen ist vorläufig und vom erkennenden Gericht abänderbar.
* **Protokoll (`protokoll_343_beispiele`) und Wiederholung (`wiederholung_344_beispiele`):** Die Vermerke über Eid, anwesende Parteien und Einwendungen sind Pflicht; bei wiederholter oder nachträglicher Vernehmung kann die Versicherung unter Berufung auf den früheren Eid angeordnet werden (die gleiche Wirkung nach OGH RS0040538 ist nicht modelliert, siehe Rechtsprechung).

**Annahmen:**

* Die Zerlegung des RIS-Textes in „§ 339 Abs 1 Satz 1“ und „Satz 2“, „§ 341 Abs 1 Satz 1“ und „Satz 2“ beruht auf dem Abkürzungspunkt von „§.“ und zerlegt keinen eigenen Rechtssatz: Beide Teile gehören zu einem Satz und sind gemeinsam zugeordnet.
* Kodierung wie in `ZeugnisVerweigerung320` und `ZeugenAusbleiben333`: Pflicht erfüllt = `besteht`, verfehlt = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`.
* **Lesart ‚kann … wenn‘:** Das Gesetz nennt die Voraussetzung einer Befugnis neben der Grundregel. Ist sie erfüllt, besteht die Befugnis; fehlt sie, regelt der Satz nichts (‚nicht geregelt‘), kein Umkehrschluss auf ‚ausgeschlossen‘; ist sie offen, ist das Ergebnis offen (§ 342 Abs 2, Satz `lesart_kann_wenn_342`). Ausdrückliche Ausschlüsse („muss in jedem Falle“, „nur“) bleiben ‚ausgeschlossen‘.
* Die „richterliche Erlaubnis“ zum Entfernen (§ 339 Abs 3) ist als erteilt oder nicht erteilt eingegeben; wer sie erteilt, sagt der Text nicht.
* Die Religionsfrage (§ 340 Abs 1 Satz 4) setzt voraus, dass der Zeuge beeidet werden soll; ohne Beeidigung regelt der Satz nichts.

## Nicht modelliert

Nicht abgebildet sind die Beweiswürdigung, die Rechtsmittel gegen die Entscheidung über Fragen (siehe `ZeugenRechtsmittel345`), die Protokollführung im Übrigen (§§ 207 ff.) und die Vernehmung der Partei selbst (§ 380).

## Mutationstest

`tools/mutiere.py` (`-j 2`): 58 Mutanten, 53 gültig, 52 getötet, 1 überlebt, 5 ungültig. Alle überlebenden Mutanten vertauschen die Operanden von `Wertung.und` oder `Wertung.oder` oder die Argumente einer symmetrischen Funktion; sie sind gleichwertig und daher nicht zu brechen (Sätze `wertung_und_komm` und `wertung_oder_komm` in `BeweisaufnahmeAkten286`). Sätze ohne brechenden Mutanten (1 von 9): zuvor `eidwirkung_gleich`, der Satz ist mit `eidwirkung` entfallen (Review: Konstante). Ohne gültigen Mutanten des Werkzeugs: `gegenueberstellungMoeglich`, `befragungZurPerson`, `glaubwuerdigkeitsfragen`, `senatsmitgliedFragerecht`, `entscheidungVorlaeufig`. Von Hand mutiert (das Modul neu übersetzt, alle getötet): `gegenueberstellungMoeglich` mit `befugnis` bricht `belehrung_339_beispiele`; `befragungZurPerson` (Wohnort offen, Name) und `glaubwuerdigkeitsfragen` mit `befugnis` und `senatsmitgliedFragerecht` brechen `personalien_340_beispiele`; `entscheidungVorlaeufig` bricht `fragen_342_beispiele`.

Nach den Review-Fixes (17. 12. 2026; `antwortUnberuecksichtigt`, `-j 2`): 2 Mutanten, 2 gültig, 2 getötet. Von Hand mutiert (getötet): `antwortUnberuecksichtigt` mit `befugnis`-Lesart (`nein` → ausgeschlossen) bricht `fragen_342_beispiele` und `lesart_kann_wenn_342`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 339, 340, 341, 342, 343, 344 ZPO, OGH RS0040529, RS0040544, RS0040536, OLG RW0001066 | `belehrung_339_beispiele`, `vernehmung_339_beispiele`, `personalien_340_beispiele`, `protokoll_343_beispiele`, `wiederholung_344_beispiele`

namespace AustrianLawLean.ZPO.ZeugenVernehmung339

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.ZeugnisVerweigerung320 (Organ)
open AustrianLawLean.ZPO.BeweisaufnahmeAkten286 (Befragter Fragenweg fragerecht)

/-! ## Belehrung, Einzelvernehmung, Leitung (§ 339) -/

/-- Wer vernommen wird und über das Verweigerungsrecht zu belehren ist. -/
inductive Vernommener where
  /-- Ein Zeuge. -/
  | zeuge
  /-- Eine aussagewillige Partei (OGH RS0040544). -/
  | aussagewilligePartei
  deriving DecidableEq, Repr

/-- Ist über die Fragen belehrt worden, über die die Aussage verweigert werden darf (§ 321)? Pflicht erfüllt (`besteht`), wenn ja, sonst verfehlt (`ausgeschlossen`); der Zeuge ist über alle Verweigerungsrechte zu belehren, die aussagewillige Partei ebenso mit Ausnahme des Verweigerungsrechts nach § 321 Abs 1 Z 2 (OGH RS0040544), für das die Pflicht entfällt (`nichtGeregelt`).
    * @key p339/abs1/satz1
    * @key p339/abs1/satz2 -/
def belehrungErfolgt (v : Vernommener) (verweigerungsrechtNachAbs1Z2 belehrt : Bool) : Ausgang :=
  if v = .aussagewilligePartei && verweigerungsrechtNachAbs1Z2 then .nichtGeregelt
  else if belehrt then .besteht else .ausgeschlossen

/-- Sind die Zeugen einzeln in Abwesenheit der später abzuhörenden Zeugen vernommen worden? Pflicht erfüllt (`besteht`), wenn ja, sonst verfehlt (`ausgeschlossen`).
    * @key p339/abs2/satz1 -/
def einzelvernehmung (inAbwesenheitDerSpaeterenZeugen : Bool) : Ausgang :=
  if inAbwesenheitDerSpaeterenZeugen then .besteht else .ausgeschlossen

/-- Ist ein Verstoß gegen die Einzelvernehmung ein Verfahrensmangel? Nein (`ausgeschlossen`; OLG Wien RW0001066: er ist bei der Beweiswürdigung zu berücksichtigen); ohne Verstoß regelt der Rechtssatz nichts (`nichtGeregelt`). -/
def verstossGegenEinzelvernehmungAlsMangel (verstoss : Bool) : Ausgang :=
  if verstoss then .ausgeschlossen else .nichtGeregelt

/-- Wer die Vernehmung leitet. -/
inductive Leitender where
  /-- Der Vorsitzende des erkennenden Gerichts. -/
  | vorsitzender
  /-- Der die Vernehmung leitende beauftragte oder ersuchte Richter. -/
  | richterDerVernehmung
  deriving DecidableEq, Repr

/-- Wer bestimmt die Reihenfolge der Abhörung und stellt die geeigneten Fragen zu den Beweisthemen und zum Grund des Wissens des Zeugen? Bei Vernehmung vor dem erkennenden Gericht der Vorsitzende, sonst der beauftragte oder ersuchte Richter.
    * @key p339/abs2/satz2
    * @key p340/abs2/satz1 -/
def leitenderDerVernehmung : Organ → Leitender
  | .erkennendesGericht => .vorsitzender
  | .beauftragterRichter | .ersuchterRichter => .richterDerVernehmung

/-- Darf sich der Zeuge entfernen? Vor Beendigung der Vernehmung aller vorgeladenen Zeugen nur mit richterlicher Erlaubnis (`besteht` mit, `ausgeschlossen` ohne); nach der Beendigung regelt Abs 3 nichts (`nichtGeregelt`).
    * @key p339/abs3 -/
def entfernenZulaessig (alleVorgeladenenVernommen richterlicheErlaubnis : Bool) : Ausgang :=
  if alleVorgeladenenVernommen then .nichtGeregelt else if richterlicheErlaubnis then .besteht else .ausgeschlossen

/-- Können Zeugen einander gegenübergestellt werden? Ja (`besteht`), wenn ihre Aussagen voneinander abweichen (Wertung: `ja` besteht, `nein` nicht geregelt, `offen` offen); ein Muss ist es nicht (OGH RS0040529).
    * @key p339/abs4 -/
def gegenueberstellungMoeglich (aussagenWeichenAb : Wertung) : Ausgang :=
  Ausgang.ausWertung aussagenWeichenAb

/-- Ist das Unterbleiben der Gegenüberstellung ein Verfahrensmangel? Nein (`ausgeschlossen`; OGH RS0040529: ausschließlich Beweiswürdigung); sonst regelt der Rechtssatz nichts (`nichtGeregelt`). -/
def unterbleibenDerGegenueberstellungAlsMangel (unterblieben : Bool) : Ausgang :=
  if unterblieben then .ausgeschlossen else .nichtGeregelt

/-! ## Vernehmung zur Person und Fragen des Gerichts (§ 340) -/

/-- Die Angaben zur Person, nach denen der Zeuge zu Beginn der Vernehmung befragt wird. -/
inductive Personalie where
  /-- Name. -/
  | name
  /-- Tag der Geburt. -/
  | geburtstag
  /-- Beschäftigung. -/
  | beschaeftigung
  /-- Wohnort. -/
  | wohnort
  deriving DecidableEq, Repr

/-- Ist der Zeuge zu Beginn der Vernehmung nach dieser Angabe zu befragen? Ja (`besteht`) für Name, Tag der Geburt und Beschäftigung; der Wohnort hat zu unterbleiben (`ausgeschlossen`), wenn die Voraussetzungen des § 76 Abs 2 vorliegen (`SchriftsatzInhalt.absehenVonZeugenWohnort`: `besteht`); ist das offen, bleibt es offen; sonst ist auch der Wohnort zu erfragen.
    * @key p340/abs1/satz1
    * @key p340/abs1/satz2 -/
def befragungZurPerson (p : Personalie) (absehenVomWohnort : Ausgang) : Ausgang :=
  match p with
  | .wohnort => match absehenVomWohnort with
    | .besteht => .ausgeschlossen
    | .offen => .offen
    | _ => .besteht
  | _ => .besteht

/-- Sind dem Zeugen Fragen über Umstände seiner Glaubwürdigkeit in der vorliegenden Sache, insbesondere über seine Beziehungen zu den Parteien, vorzulegen? Ja (`besteht`), wenn es erforderlich ist (Wertung: `ja` besteht, `nein` nicht geregelt, `offen` offen).
    * @key p340/abs1/satz3 -/
def glaubwuerdigkeitsfragen (erforderlich : Wertung) : Ausgang :=
  Ausgang.ausWertung erforderlich

/-- Ist der Zeuge nach seiner Religion zu befragen? Ja (`besteht`) vor seiner Beeidigung; ohne Beeidigung regelt der Satz nichts (`nichtGeregelt`).
    * @key p340/abs1/satz4 -/
def religionsfrage (zeugeWirdBeeidet : Bool) : Ausgang :=
  if zeugeWirdBeeidet then .besteht else .nichtGeregelt

/-- Können auch die übrigen Mitglieder des Senats Fragen an den Zeugen richten? Ja (`besteht`), wenn die Vernehmung vor dem erkennenden Gericht stattfindet; beim beauftragten oder ersuchten Richter regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p340/abs2/satz2 -/
def senatsmitgliedFragerecht (o : Organ) : Ausgang :=
  match o with
  | .erkennendesGericht => .besteht
  | .beauftragterRichter | .ersuchterRichter => .nichtGeregelt

/-! ## Beteiligung der Parteien (§ 341) -/

/-- Können die Parteien bei der Zeugenvernehmung Fragen stellen? Nach § 289 Abs 1 (`BeweisaufnahmeAkten286.fragerecht` für den Zeugen): ja (`besteht`), wenn die Partei die Frage für dienlich erachtet und sie durch den Richter oder mit dessen Zustimmung stellt.
    * @key p341/abs1/satz1
    * @key p341/abs1/satz2 -/
def fragerechtDerParteien (w : Fragenweg) (parteiErachtetDienlich : Bool) : Ausgang :=
  fragerecht .zeuge w parteiErachtetDienlich

/-- Wie wird das Fragerecht gegenüber Personen ausgeübt, die infolge bestehender Anordnungen nicht verpflichtet sind, im Gerichtshaus zu erscheinen? Durch rechtzeitige Mitteilung schriftlicher Fragen an den beauftragten Richter: mit Mitteilung `besteht`, ohne sie offen (der Text sagt nicht, was dann gilt); für andere Zeugen regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p341/abs2 -/
def fragerechtSchriftlich (nichtVerpflichtetImGerichtshausZuErscheinen schriftlicheFragenRechtzeitigMitgeteilt : Bool) : Ausgang :=
  if !nichtVerpflichtetImGerichtshausZuErscheinen then .nichtGeregelt
  else if schriftlicheFragenRechtzeitigMitgeteilt then .besteht else .offen

/-! ## Entscheidung über Fragen (§ 342) -/

/-- Entscheidet der Senat über die Zulässigkeit einer Frage? Ja (`besteht`) auf Antrag, wenn die Zulässigkeit bestritten wird oder der Vorsitzende die Frage als unangemessen zurückweisen will; sonst regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p342/abs1/satz1 -/
def entscheidungUeberFrage (antragGestellt zulaessigkeitBestrittenOderZurueckweisung : Bool) : Ausgang :=
  if antragGestellt && zulaessigkeitBestrittenOderZurueckweisung then .besteht else .nichtGeregelt

/-- Ist die Entscheidung über eine Frage nur vorläufig? Beim beauftragten oder ersuchten Richter ja (`besteht`), das erkennende Gericht kann sie abändern; beim erkennenden Gericht selbst nicht (`nichtGeregelt`: Satz 2 betrifft nur den Richter).
    * @key p342/abs1/satz2 -/
def entscheidungVorlaeufig (o : Organ) : Ausgang :=
  match o with
  | .erkennendesGericht => .nichtGeregelt
  | .beauftragterRichter | .ersuchterRichter => .besteht

/-- Kann das erkennende Gericht aussprechen, dass die auf eine unzulässige Frage erteilte Antwort unberücksichtigt bleibt? Befugt (`besteht`), wenn die Frage bei der Vernehmung vor einem beauftragten oder ersuchten Richter gestellt wurde und unzulässig war (Wertung: `ja` besteht, `nein` nicht geregelt, `offen` offen; Lesart ‚kann … wenn‘ wie im Modulkopf); bei Vernehmung vor dem erkennenden Gericht regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p342/abs2 -/
def antwortUnberuecksichtigt (vorBeauftragtemOderErsuchtemGestellt : Bool) (frageUnzulaessig : Wertung) : Ausgang :=
  if vorBeauftragtemOderErsuchtemGestellt then Ausgang.ausWertung frageUnzulaessig else .nichtGeregelt

/-! ## Protokollierung der Aussage (§ 343) -/

/-- Wie die Aussage aufzuzeichnen ist. -/
inductive Aufzeichnung where
  /-- Nach ihrem wesentlichen Inhalt. -/
  | wesentlicherInhalt
  /-- Ihrem Wortlaut nach. -/
  | wortlaut
  deriving DecidableEq, Repr

/-- Wie ist die Aussage aufzuzeichnen? Nach dem wesentlichen Inhalt, ihrem Wortlaut nach, wenn es nothwendig erscheint (Wertung: `ja` Wortlaut, `nein` wesentlicher Inhalt, `offen` unbestimmt: `none`).
    * @key p343/abs1/satz1 -/
def aufzeichnungsart (woertlichNotwendig : Wertung) : Option Aufzeichnung :=
  match woertlichNotwendig with
  | .ja => some .wortlaut
  | .nein => some .wesentlicherInhalt
  | .offen => none

/-- Wo ist die Aussage aufzuzeichnen? Im Verhandlungsprotokoll (`besteht`), wenn der Zeuge in einer Verhandlungstagsatzung abgehört wurde; sonst regelt Satz 2 nichts (`nichtGeregelt`; Satz 1: Protokoll der Tagsatzung).
    * @key p343/abs1/satz2 -/
def aufzeichnungImVerhandlungsprotokoll (inVerhandlungstagsatzung : Bool) : Ausgang :=
  if inVerhandlungstagsatzung then .besteht else .nichtGeregelt

/-- Ist das Aufgezeichnete dem Zeugen und den anwesenden Parteien zur Kenntnis gebracht worden? Wird das Vorlesen verlangt, genügt nur das Vorlesen; sonst genügt das Vorlegen zur Einsicht oder das Vorlesen (`besteht`, sonst `ausgeschlossen`).
    * @key p343/abs2 -/
def aufzeichnungZurKenntnis (vorlesenVerlangt vorgelegt vorgelesen : Bool) : Ausgang :=
  if vorlesenVerlangt then (if vorgelesen then .besteht else .ausgeschlossen)
  else if vorgelegt || vorgelesen then .besteht else .ausgeschlossen

/-- Die Vermerke, die das Protokoll enthalten muss. -/
structure Protokollvermerke where
  /-- Ob der Zeuge vor oder nach der Abhörung beeidet wurde, die Beeidigung unterblieb oder dem erkennenden Gericht vorbehalten wurde. -/
  beeidigung : Bool
  /-- Ob und welche Parteien bei der Abhörung zugegen waren. -/
  anwesendeParteien : Bool
  /-- Ob und welche Einwendungen gegen das Protokoll erhoben wurden. -/
  einwendungen : Bool
  deriving DecidableEq, Repr

/-- Sind die vorgeschriebenen Vermerke im Protokoll? Pflicht erfüllt (`besteht`), wenn alle drei Vermerke stehen; sonst verfehlt (`ausgeschlossen`).
    * @key p343/abs3 -/
def protokollvermerkeVollstaendig (v : Protokollvermerke) : Ausgang :=
  if v.beeidigung && v.anwesendeParteien && v.einwendungen then .besteht else .ausgeschlossen

/-- Ist eine spätere neuerliche Vernehmung eine neue, selbständige Zeugenaussage? Ja (`besteht`), wenn die Protokollierung der früheren Aussage abgeschlossen war und der Zeuge später neuerlich vernommen wird (OGH RS0040536); sonst regelt der Rechtssatz nichts (`nichtGeregelt`). -/
def neueSelbstaendigeAussage (protokollierungAbgeschlossen spaetereNeuerlicheVernehmung : Bool) : Ausgang :=
  if protokollierungAbgeschlossen && spaetereNeuerlicheVernehmung then .besteht else .nichtGeregelt

/-! ## Wiederholte Vernehmung (§ 344) -/

/-- Kann das erkennende Gericht auf Antrag oder von Amts wegen die wiederholte Vernehmung anordnen? Befugt (`besteht`), wenn es die vom beauftragten oder ersuchten Richter gerechtfertigte Weigerung für unzulässig erachtet, die Zeugen nicht ordnungsgemäß oder nicht vollständig vernommen wurden, die Aussage in wesentlichen Punkten unklar, unbestimmt oder zweideutig ist oder die Zeugen selbst eine Ergänzung oder Berichtigung für nothwendig erachten; jeder Fall genügt allein (Wertungen: `ja` besteht, `nein` nicht geregelt, `offen` offen). Andere Gründe sind nicht modelliert („insbesondere“).
    * @key p344/abs1 -/
def wiederholteVernehmungMoeglich (weigerungUnzulaessigErachtet nichtOrdnungsgemaessVernommen aussageUnklar : Wertung) (zeugenErachtenErgaenzungNothwendig : Bool) : Ausgang :=
  Ausgang.ausWertung (Wertung.oder weigerungUnzulaessigErachtet (Wertung.oder nichtOrdnungsgemaessVernommen
    (Wertung.oder aussageUnklar (Wertung.ofBool zeugenErachtenErgaenzungNothwendig))))

/-- Kann angeordnet werden, dass der Zeuge statt der nochmaligen Beeidigung die Richtigkeit seiner Aussage unter Berufung auf den früher abgelegten Eid zu versichern hat? Befugt (`besteht`) bei wiederholter oder nachträglicher Vernehmung; sonst regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p344/abs2 -/
def versicherungStattEid (wiederholteOderNachtraeglicheVernehmung : Bool) : Ausgang :=
  if wiederholteOderNachtraeglicheVernehmung then .besteht else .nichtGeregelt

/-! ## Beispiele und Sätze -/

/-- § 339 Abs 1 und 4 (OGH RS0040544): Belehrung des Zeugen immer, der aussagewilligen Partei außer beim Verweigerungsrecht der Z 2; die Gegenüberstellung bei abweichenden Aussagen. -/
theorem belehrung_339_beispiele :
    belehrungErfolgt .zeuge false true = .besteht ∧ belehrungErfolgt .zeuge false false = .ausgeschlossen ∧
    belehrungErfolgt .zeuge true false = .ausgeschlossen ∧
    belehrungErfolgt .aussagewilligePartei false true = .besteht ∧ belehrungErfolgt .aussagewilligePartei false false = .ausgeschlossen ∧
    belehrungErfolgt .aussagewilligePartei true false = .nichtGeregelt ∧
    gegenueberstellungMoeglich .ja = .besteht ∧ gegenueberstellungMoeglich .nein = .nichtGeregelt ∧
    gegenueberstellungMoeglich .offen = .offen := by decide

/-- § 339 Abs 2 und 3 samt den beiden Rechtssätzen zum Unterbleiben: Einzelvernehmung, Leitung, Entfernen, kein Mangel. -/
theorem vernehmung_339_beispiele :
    einzelvernehmung true = .besteht ∧ einzelvernehmung false = .ausgeschlossen ∧
    verstossGegenEinzelvernehmungAlsMangel true = .ausgeschlossen ∧ verstossGegenEinzelvernehmungAlsMangel false = .nichtGeregelt ∧
    unterbleibenDerGegenueberstellungAlsMangel true = .ausgeschlossen ∧ unterbleibenDerGegenueberstellungAlsMangel false = .nichtGeregelt ∧
    leitenderDerVernehmung .erkennendesGericht = .vorsitzender ∧ leitenderDerVernehmung .beauftragterRichter = .richterDerVernehmung ∧
    leitenderDerVernehmung .ersuchterRichter = .richterDerVernehmung ∧
    entfernenZulaessig false false = .ausgeschlossen ∧ entfernenZulaessig false true = .besteht ∧ entfernenZulaessig true false = .nichtGeregelt := by decide

/-- § 340: Befragung zur Person (der Wohnort unterbleibt bei Geheimhaltung nach § 76 Abs 2, bleibt bei offener Geheimhaltung offen), Glaubwürdigkeit, Religion, Fragen des Senats. -/
theorem personalien_340_beispiele :
    befragungZurPerson .name .besteht = .besteht ∧ befragungZurPerson .geburtstag .besteht = .besteht ∧
    befragungZurPerson .beschaeftigung .besteht = .besteht ∧
    befragungZurPerson .wohnort .besteht = .ausgeschlossen ∧ befragungZurPerson .wohnort .offen = .offen ∧
    befragungZurPerson .wohnort .nichtGeregelt = .besteht ∧
    glaubwuerdigkeitsfragen .ja = .besteht ∧ glaubwuerdigkeitsfragen .nein = .nichtGeregelt ∧ glaubwuerdigkeitsfragen .offen = .offen ∧
    religionsfrage true = .besteht ∧ religionsfrage false = .nichtGeregelt ∧
    senatsmitgliedFragerecht .erkennendesGericht = .besteht ∧ senatsmitgliedFragerecht .ersuchterRichter = .nichtGeregelt := by decide

/-- § 341: Das Fragerecht der Parteien folgt § 289 Abs 1; bei Zeugen außerhalb des Gerichtshauses durch rechtzeitige schriftliche Fragen. -/
theorem fragerecht_341_beispiele :
    fragerechtDerParteien .durchRichter true = .besteht ∧ fragerechtDerParteien .selbstMitZustimmung true = .besteht ∧
    fragerechtDerParteien .selbstOhneZustimmung true = .nichtGeregelt ∧ fragerechtDerParteien .durchRichter false = .nichtGeregelt ∧
    fragerechtSchriftlich true true = .besteht ∧ fragerechtSchriftlich true false = .offen ∧ fragerechtSchriftlich false true = .nichtGeregelt := by decide

/-- Das Fragerecht der Parteien bei der Zeugenvernehmung ist das des § 289 für den Zeugen. -/
theorem fragerecht_341_ist_289 (w : Fragenweg) (b : Bool) :
    fragerechtDerParteien w b = fragerecht Befragter.zeuge w b := rfl

/-- § 342: Entscheidung des Senats auf Antrag, vorläufige Entscheidung des Richters, Unberücksichtigung der Antwort. -/
theorem fragen_342_beispiele :
    entscheidungUeberFrage true true = .besteht ∧ entscheidungUeberFrage false true = .nichtGeregelt ∧
    entscheidungUeberFrage true false = .nichtGeregelt ∧
    entscheidungVorlaeufig .beauftragterRichter = .besteht ∧ entscheidungVorlaeufig .ersuchterRichter = .besteht ∧
    entscheidungVorlaeufig .erkennendesGericht = .nichtGeregelt ∧
    antwortUnberuecksichtigt true .ja = .besteht ∧ antwortUnberuecksichtigt true .nein = .nichtGeregelt ∧
    antwortUnberuecksichtigt true .offen = .offen ∧ antwortUnberuecksichtigt false .ja = .nichtGeregelt := by decide

/-- Lesart ‚kann … wenn‘: Fehlt die Voraussetzung der Befugnis (die Frage war nicht unzulässig), regelt § 342 Abs 2 nichts; ‚ausgeschlossen‘ folgt daraus nicht. -/
theorem lesart_kann_wenn_342 :
    antwortUnberuecksichtigt true .nein = .nichtGeregelt ∧ antwortUnberuecksichtigt true .nein ≠ .ausgeschlossen := by decide

/-- § 343: Aufzeichnung (wesentlicher Inhalt oder Wortlaut), Verhandlungsprotokoll, Vorlegen oder Vorlesen, Pflichtvermerke, selbständige neue Aussage. -/
theorem protokoll_343_beispiele :
    aufzeichnungsart .ja = some .wortlaut ∧ aufzeichnungsart .nein = some .wesentlicherInhalt ∧ aufzeichnungsart .offen = none ∧
    aufzeichnungImVerhandlungsprotokoll true = .besteht ∧ aufzeichnungImVerhandlungsprotokoll false = .nichtGeregelt ∧
    aufzeichnungZurKenntnis false true false = .besteht ∧ aufzeichnungZurKenntnis false false true = .besteht ∧
    aufzeichnungZurKenntnis false false false = .ausgeschlossen ∧
    aufzeichnungZurKenntnis true true false = .ausgeschlossen ∧ aufzeichnungZurKenntnis true false true = .besteht ∧
    protokollvermerkeVollstaendig ⟨true, true, true⟩ = .besteht ∧ protokollvermerkeVollstaendig ⟨true, false, true⟩ = .ausgeschlossen ∧
    protokollvermerkeVollstaendig ⟨false, true, true⟩ = .ausgeschlossen ∧ protokollvermerkeVollstaendig ⟨true, true, false⟩ = .ausgeschlossen ∧
    neueSelbstaendigeAussage true true = .besteht ∧ neueSelbstaendigeAussage true false = .nichtGeregelt ∧
    neueSelbstaendigeAussage false true = .nichtGeregelt := by decide

/-- § 344: Wiederholte Vernehmung (jeder Fall allein genügt, feststehend vor offen) und Versicherung unter Berufung auf den früheren Eid. -/
theorem wiederholung_344_beispiele :
    wiederholteVernehmungMoeglich .ja .nein .nein false = .besteht ∧ wiederholteVernehmungMoeglich .nein .ja .nein false = .besteht ∧
    wiederholteVernehmungMoeglich .nein .nein .ja false = .besteht ∧ wiederholteVernehmungMoeglich .nein .nein .nein true = .besteht ∧
    wiederholteVernehmungMoeglich .nein .nein .nein false = .nichtGeregelt ∧
    wiederholteVernehmungMoeglich .offen .nein .nein false = .offen ∧ wiederholteVernehmungMoeglich .offen .ja .nein false = .besteht ∧
    versicherungStattEid true = .besteht ∧ versicherungStattEid false = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.ZeugenVernehmung339
