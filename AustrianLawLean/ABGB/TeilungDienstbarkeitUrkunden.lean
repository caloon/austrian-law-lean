import AustrianLawLean.Grundlagen.Wertung

/-!
# Teilung des gemeinschaftlichen Gutes: Servituten, Urkunden, Grenzzeichen, Rechte Dritter (§§ 842, 844 bis 849 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 842 (`NOR12018565`), § 844 (`NOR12018567`), § 845 (`NOR12018568`), § 846 (`NOR12018569`), § 847 (`NOR12018570`), § 848 (`NOR12018571`), § 848a (`NOR12018572`), § 849 (`NOR12018573`). Die Aufhebung der Gemeinschaft und die Teilung selbst (§§ 830, 841, 843) stehen in `ABGB.Miteigentum`, die Dienstbarkeiten im Allgemeinen (§§ 472 ff) in `ABGB.Dienstbarkeiten`, die Einverleibung der Urkunde (§ 436) in `ABGB.EinverleibungUrkunde`, die Gesamthandforderung (§§ 889, 890, 892) in `ABGB.Teilschuld` und `ABGB.Solidarschuld`. Das Verfahren der Grenzerneuerung (§§ 850 bis 853a) behandelt das Modul `GrenzverfahrenGrenzzeichen`, die Scheidewände (§§ 854 bis 858) das Modul `ScheidewandGrenzeinrichtung` desselben Pakets (nur im Text erwähnt, kein `import`).

Zitate:
* **§ 842 ABGB:** „Ein Schiedsmann oder der Richter entscheidet auch, ob bey der Theilung liegender Gründe oder Gebäude ein Theilgenosse, zur Benützung seines Antheiles, einer Servitut bedürfe, und unter welcher Bedingung sie ihm zu verwilligen sey.“
* **§ 844 ABGB:** „Servituten, Grenzzeichen und die zum gemeinschaftlichen Gebrauche nötigen Urkunden sind keiner Teilung fähig. Die Urkunden werden, wenn sonst nichts im Wege steht, bei dem ältesten Teilhaber niedergelegt. Die übrigen erhalten auf ihre Kosten beglaubigte Abschriften. Die Grunddienstbarkeiten bestehen mangels Vereinbarung zugunsten aller Teile fort; jedoch darf die Dienstbarkeit dadurch nicht erweitert oder für das dienstbare Gut beschwerlicher werden. Kommt die Ausübung der Dienstbarkeit nur einzelnen Teilen zugute, so erlischt das Recht hinsichtlich der übrigen Teile.“
* **§ 845 ABGB:** „Bei Teilungen der Grundstücke sind die gegenseitigen Grenzen durch entsprechende Grenzzeichen auf eine deutliche und unwandelbare Art zu bezeichnen.“
* **§ 846 ABGB:** „Ueber die gemachte Theilung sind Urkunden zu errichten. Ein Theilhaber einer unbeweglichen Sache erhält auch erst dadurch ein dingliches Recht auf seinen Antheil, daß die darüber errichtete Urkunde den öffentlichen Büchern einverleibt wird. (§. 436)“
* **§ 847 ABGB:** „Die bloße Teilung was immer für eines gemeinschaftlichen Gutes kann einem Dritten nicht zum Nachteile gereichen; alle ihm zustehenden Pfand-, Servituts- und anderen dinglichen Rechte werden nach wie vor der Teilung ausgeübt. Trifft jedoch die Ausübung einer Grunddienstbarkeit nur ein Teilstück, so erlischt das Recht hinsichtlich der übrigen Teile.“
* **§ 848 ABGB:** „Auch persönliche Rechte, die einem Dritten gegen eine Gemeinschaft zustehen, haben ungeachtet des erfolgten Austrittes ihre vorige Kraft. Ebenso kann derjenige, welcher an eine Gemeinschaft schuldig ist, die Zahlung nicht an einzelne Teilnehmer entrichten. Solche Schulden müssen an die ganze Gemeinschaft oder an jenen, der sie ordentlich vorstellt, abgetragen werden.“
* **§ 848a ABGB:** „Gewährt eine Dienstbarkeit oder eine andere dingliche Last einen Anspruch auf Nutzungen, so kann bei Teilung des herrschenden Grundstückes jeder Berechtigte und bei Teilung des belasteten Grundstückes jeder Belastete eine gerichtliche Regelung der Ausübung begehren. Die Ausübung ist mit Rücksicht auf die Natur und Zweckbestimmung des Rechtes sowie auf das Größenverhältnis und die wirtschaftliche Besonderheit der einzelnen Liegenschaftsteile ohne Erschwerung der Last so zu regeln, wie es allen Interessen billigerweise entspricht.“
* **§ 849 ABGB:** „Was bisher von der Gemeinschaft überhaupt bestimmt worden ist, läßt sich auch auf die einer Familie, als einer Gemeinschaft, zustehenden Rechte und Sachen, z. B. Stiftungen, Fideicommisse u. dgl. anwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 842 (0 Treffer), § 844 (26 Treffer, die ersten zehn gelesen, **16 nicht gelesen**), § 845 (1 Treffer, gelesen), § 846 (0 Treffer), § 847 (21 Treffer, die ersten zehn gelesen, **11 nicht gelesen**), § 848 (10 Treffer, alle gelesen), § 848a (4 Treffer, alle gelesen), § 849 (1 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut (nur Aussagen, die in ihnen stehen):
* **§ 844, OGH RS0011815** (`ECLI:AT:OGH0002:1983:RS0011815`, 1 Ob 555/83 u. a.; zuletzt 1 Ob 30/21z, 23. 3. 2021): »Eine Mehrbelastung des dienenden Grundstückes bei Teilung des herrschenden ist dann zulässig, wenn bei der Bestellung der Dienstbarkeit an eine durch Teilung des herrschenden Grundstückes künftig entstehende Mehrbelastung gedacht wurde oder daran nach den Umständen zu denken war.« **RS0011660** (`ECLI:AT:OGH0002:1976:RS0011660`, 7 Ob 642/76 u. a.; 23. 3. 2021): »Bei der Teilung des herrschenden Gutes darf die Last des dienenden nicht erweitert oder beschwerlicher gemacht werden, wenn die Parteien bei Bestellung der Dienstbarkeit an eine solche Erweiterung nicht denken konnten. Nur unbedeutende Veränderungen des Ausmasses der Servitut müssen in Kauf genommen werden.« **RS0013870** (`ECLI:AT:OGH0002:1962:RS0013870`, 6 Ob 42/62 u. a.; 22. 6. 2023): »Im Falle einer Teilung von Liegenschaften erlöschen Grunddienstbarkeiten, deren Ausübung nur einzelnen Teilen zugute kommt, hinsichtlich der übrigen Teile. Das ist der Fall, wenn die Dienstbarkeit nur für einen Teil der herrschenden Grundstückes bestimmt war oder nur von einem solchen aus tatsächlich ausgeübt werden konnte.« **RS0013871** (`ECLI:AT:OGH0002:1960:RS0013871`, 4 Ob 531/60 u. a.; 22. 6. 2023): »Die Dienstbarkeit steht auch dann den Eigentümern der Teile des geteilten herrschenden Grundstückes zu, wenn keine bücherliche Übertragung stattgefunden hat.« **RS0011662** (`ECLI:AT:OGH0002:1952:RS0011662`, 3 Ob 459/52 u. a.; 20. 3. 2019): »Als "Teilung" iS des § 844 ABGB ist jede Abschreibung einzelner Bestandteile eines Grundbuchskörpers anzusehen, ohne Rücksicht darauf, welches Schicksal die abgeschriebene Parzelle dann erleidet«. **RS0011665** (`ECLI:AT:OGH0002:1972:RS0011665`, 6 Ob 109/72 u. a.; 22. 6. 2023): Durch die Teilung des herrschenden Grundstückes sei im Sinne der herrschenden Lehre das Entstehen einer Mehrheit selbständiger Dienstbarkeiten anzunehmen, »so dass die Regeln über die Gemeinschaft auf die Rechtsbeziehungen zwischen den Eigentümern der herrschenden Grundstücke nicht angewendet werden können«. Weitere gelesene Rechtssätze (RS0011726 zur Übertragung auf einen neuen Grundbuchskörper, RS0013867 zur Bezeichnung der räumlichen Grenzen, RS0113071 zur Ersitzung) sind nicht modelliert.
* **§ 844 und § 845, OGH RS0013873** (`ECLI:AT:OGH0002:1980:RS0013873`, 1 Ob 7/80; zuletzt 1 Ob 130/25m, 11. 11. 2025): »Grenzsteine sind ein eindeutiger Hinweis auf eine Eigentumsgrenze.« (zu §§ 844, 845 und 1500; nicht modelliert).
* **§ 847, OGH RS0013866** (`ECLI:AT:OGH0002:1962:RS0013866`, 1 Ob 126/61 u. a.; 16. 10. 2007): »§ 847 ABGB ist sinngemäß auch auf örtlich beschränkte Dienstbarkeiten und Reallasten anzuwenden (Wohnungsrecht).« **RS0011719** (`ECLI:AT:OGH0002:1977:RS0011719`, 7 Ob 563/77 u. a.; 8. 4. 2021): »§ 847 zweiter Satz ABGB ist analog zwar auf Reallasten anwendbar (Klang II 630 f EvBl 1962/89), aber nicht auf persönliche Dienstbarkeiten (entgegen EvBl 1962/89 = 1 Ob 126/61; wie Klang II 1139, JBl 1967, 627 ua).« **RS0018224** (`ECLI:AT:OGH0002:1966:RS0018224`, 5 Ob 302/66 u. a.; 26. 8. 2008): »Das Wohnungsrecht belastet stets den ganzen Grundbuchskörper; im Falle einer Teilung der belasteten Liegenschaft haften alle Teilstücke für das Wohnungsrecht.« **RS0018222** (`ECLI:AT:OGH0002:1980:RS0018222`, 5 Ob 14/80 u. a.; 5. 12. 2023): »Eine lastenfreie Abschreibung ohne Zustimmung des Dienstbarkeitsberechtigten ist nur zulässig, wenn feststeht, dass sich die Dienstbarkeit nicht länger auch auf das abzuschreibende Trennstück erstreckt.« **RS0013869** (`ECLI:AT:OGH0002:1984:RS0013869`): Die Grundsätze des § 847 gälten sinngemäß auch, wenn eine im Alleineigentum stehende Liegenschaft geteilt werde (nicht modelliert).
* **§ 848, OGH RS0013874** (`ECLI:AT:OGH0002:1976:RS0013874`, 7 Ob 631/76 u. a.; 22. 4. 2021): »Forderungen einer Gemeinschaft sind in Verbindung mit § 848 ABGB Gesamthandforderungen iS § 890 ABGB (SZ 36/100). Eine Gesamtforderung iS § 892 ABGB ist nur bei ausdrücklicher Vereinbarung anzunehmen.« **RS0013876** (`ECLI:AT:OGH0002:1986:RS0013876`, 3 Ob 521/86; 30. 4. 1986): »§ 848 ABGB sagt nichts darüber aus, ob die Rechte des Dritten gegenüber der Gemeinschaft Teilforderungen oder Solidarforderungen sind.« **RS0029355** (`ECLI:AT:OGH0002:1994:RS0029355`, 4 Ob 568/94; 6. 12. 1994): Leistungen, die ihrer Natur nach alle Mitgläubiger befriedigen (Räumung, Unterlassung, Wiederherstellung des früheren Zustandes oder Abgabe von Erklärungen), könne jeder einzelne Mitgläubiger auch ohne Sicherstellung nach Art des § 890 ABGB geltend machen (Wortlaut: »Leistungen, die ihrer Natur nach alle Mitgläubiger befriedigen (Räumung, Unterlassung, Wiederherstellung des früheren Zustandes oder Abgabe von Erklärungen) kann jeder einzelne Mitgläubiger (Miteigentümer) auch ohne Sicherstellung nach Art des § 890 ABGB geltend machen.«). **RS0013423** (`ECLI:AT:OGH0002:1979:RS0013423`, 7 Ob 727/79; 4. 10. 1979) zur Bankgarantie, RS0013213 (Mängelbehebungskosten als Gesamthandforderung) und die übrigen gelesenen Rechtssätze sind nicht modelliert.
* **§ 848a, OGH RS0116389** (`ECLI:AT:OGH0002:2002:RS0116389`, 6 Ob 66/02b; 18. 4. 2002): »§848a ABGB regelt Streitigkeiten von Berechtigten oder Belasteten jeweils untereinander, nicht aber den Fall eines Streits zwischen Belasteten und Berechtigten. Dem von der Teilung nicht betroffenen Eigentümer des herrschenden oder dienenden Grundstücks steht kein Antragsrecht nach §848a ABGB zu.« **RS0011717** (`ECLI:AT:OGH0002:1971:RS0011717`, 5 Ob 132/71; 7. 7. 1971): »Die Teilung des herrschenden Gutes darf die Dienstbarkeit für den Belasteten keinesfalls beschwerlicher machen.« **RS0015846** (`ECLI:AT:OGH0002:1963:RS0015846`, 8 Ob 76/63; 26. 3. 1963): »Eine Verlegung einer Servitut kann nicht auf § 848 a ABGB gegründet werden, wenn Anlaß zur Verlegung nicht die Teilung des dienenden oder herrschenden Grundstückes, sondern die geänderte Projektierung des öffentlichen Straßennetzes ist.«
* **§ 849:** Der einzige Rechtssatz (RS0102629, `ECLI:AT:OGH0002:1996:RS0102629`) lautet »Informationen zu § 849 ABGB Siehe Bundes-Stiftungs- und FondsG BGBl 1975/11« und enthält keine Rechtsaussage. Zu §§ 842 und 846 sind keine Rechtssätze gefunden.

## Spannungen

### Eine Mehrbelastung des dienenden Grundstücks bei Teilung des herrschenden ist nach der Rechtsprechung zulässig, wenn sie vorhersehbar oder unbedeutend ist, obwohl § 844 Satz 4 sie ausnahmslos verbietet
**Art:** Einschränkung

**Wortlaut:** § 844 Satz 4 ABGB: „Die Grunddienstbarkeiten bestehen mangels Vereinbarung zugunsten aller Teile fort; jedoch darf die Dienstbarkeit dadurch nicht erweitert oder für das dienstbare Gut beschwerlicher werden.“ (`NOR12018567`).

**Rechtsprechung:** OGH RS0011815 (zuletzt 1 Ob 30/21z, 23. 3. 2021): »Eine Mehrbelastung des dienenden Grundstückes bei Teilung des herrschenden ist dann zulässig, wenn bei der Bestellung der Dienstbarkeit an eine durch Teilung des herrschenden Grundstückes künftig entstehende Mehrbelastung gedacht wurde oder daran nach den Umständen zu denken war.« Dazu RS0011660: »Nur unbedeutende Veränderungen des Ausmasses der Servitut müssen in Kauf genommen werden.«

**Modell:** `mehrbelastungZulaessig` hat zwei Lesarten (`Lesart`): `wortlaut` (nie zulässig: `nein`) und `rechtsprechung` (zulässig, wenn an die Mehrbelastung gedacht wurde oder zu denken war, oder wenn die Veränderung unbedeutend ist; beides sind Wertungen, verbunden als Kleene-`oder`). Sind beide Wertungen verneint, bleibt es auch in der Rechtsprechungslesart beim `nein`, bei offener Wertung beim `offen`. Der ältere Rechtssatz RS0011717 (zu § 848a, 5 Ob 132/71: »Die Teilung des herrschenden Gutes darf die Dienstbarkeit für den Belasteten keinesfalls beschwerlicher machen.«) spricht ohne Ausnahme; wie er sich zu RS0011815 verhält, sagen die Rechtssätze nicht. Beispiel: `beispiel_mehrbelastung`, Unterschied: `lesarten_844_weichen_ab_gdw`.

### Das Antragsrecht nach § 848a hat nur, wer von der Teilung betroffen ist; § 848a nennt nur den Berechtigten bei Teilung des herrschenden und den Belasteten bei Teilung des belasteten Grundstücks
**Art:** Ergänzung

**Wortlaut:** § 848a Satz 1 ABGB: „… so kann bei Teilung des herrschenden Grundstückes jeder Berechtigte und bei Teilung des belasteten Grundstückes jeder Belastete eine gerichtliche Regelung der Ausübung begehren.“ (`NOR12018572`).

**Rechtsprechung:** OGH RS0116389 (6 Ob 66/02b, 18. 4. 2002): »Dem von der Teilung nicht betroffenen Eigentümer des herrschenden oder dienenden Grundstücks steht kein Antragsrecht nach §848a ABGB zu.«

**Modell:** `kannRegelungBegehren` liefert für den genannten Fall `some true`. Für die nicht genannten Fälle (bei Teilung des herrschenden Grundstücks der Belastete, bei Teilung des belasteten der Berechtigte) sagt der Wortlaut nichts (`none`, Lesart `wortlaut`); die Rechtsprechung sagt, es stehe kein Antragsrecht zu (`some false`, Lesart `rechtsprechung`). Beispiel: `beispiel_antragsrecht`, Unterschied: `lesarten_848a_weichen_ab_gdw`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 842 „liegender Gründe oder Gebäude“: Für bewegliche Sachen sagt der Satz nichts (`Teilungsgegenstand.andere`). Der Wortlaut sagt nicht, wann der Schiedsmann und wann der Richter entscheidet (siehe § 841 in `ABGB.Miteigentum`: Los, Schiedsmann, sonst Richter); das Modell führt beide als mögliche Entscheider. „Unter welcher Bedingung sie ihm zu verwilligen sey“ ist der Inhalt der Entscheidung und nicht modelliert.
* § 844 Satz 1 „sind keiner Teilung fähig“ nennt nur drei Arten von Gegenständen (Servituten, Grenzzeichen, Urkunden zum gemeinschaftlichen Gebrauch); für andere Gegenstände sagt der Satz nichts (`none`). Dass jede Dienstbarkeit nach der Teilung des herrschenden Grundstücks nach herrschender Lehre zu einer Mehrheit selbständiger Dienstbarkeiten wird (RS0011665), steht nicht im Wortlaut und ist nicht modelliert.
* § 844 Satz 2 „bei dem ältesten Teilhaber“: Der Wortlaut sagt nicht, ob das Alter der Person gemeint ist (etwa bei juristischen Personen) und was bei gleich alten Teilhabern gilt; das Modell zählt das Alter in Jahren und nennt bei gleichem höchsten Alter keine Aussage (`none`). „Wenn sonst nichts im Wege steht“ ist als Tatsache nichtsImWege geführt.
* § 844 Satz 3 „Die übrigen erhalten auf ihre Kosten beglaubigte Abschriften“: Das Modell sagt nur, dass die übrigen Teilhaber die Abschrift auf eigene Kosten erhalten; für den Teilhaber, bei dem die Urkunden liegen, sagt der Satz nichts.
* § 844 Satz 4 „mangels Vereinbarung“: Gibt es eine Vereinbarung, sagt der Satz nicht, was gilt (`none`). RS0013871 lässt die Dienstbarkeit den Eigentümern der Teile auch ohne bücherliche Übertragung zustehen; das Modell führt die bücherliche Übertragung nicht.
* § 844 Satz 5 „nur einzelnen Teilen zugute“: RS0013870 nennt als Fälle, dass die Dienstbarkeit nur für einen Teil bestimmt war oder nur von einem aus tatsächlich ausgeübt werden konnte; das Modell nimmt als Tatsache, ob die Ausübung nur einzelnen Teilen zugute kommt. „Teilung“ ist nach RS0011662 jede Abschreibung eines Bestandteils des Grundbuchskörpers; das Modell nimmt die Teilung als gegeben.
* § 845 „entsprechende“, „deutliche“ und „unwandelbare“ sind unbestimmte Begriffe und `Wertung`en. Welches Grenzzeichen genügt (Grenzsteine, RS0013873: ein eindeutiger Hinweis auf eine Eigentumsgrenze), sagt der Wortlaut nicht; das Modell verknüpft die drei Wertungen als Kleene-`und`. Die Rechtsfolge einer unterlassenen oder mangelhaften Bezeichnung nennt § 845 nicht.
* § 846 Satz 2 „erhält auch erst dadurch ein dingliches Recht“: Der Wortlaut sagt „erst“, also dass es vorher nicht besteht (`some false`, wenn nicht einverleibt). Dass es mit der Einverleibung der errichteten Urkunde besteht, liest das Modell aus „dadurch“ (Auslegung, nicht „genau dann“; Annahme: das Modell gibt dann `some true`, stärker als der Wortlaut). Für bewegliche Sachen sagt der Satz nichts. Zu Satz 1 („Urkunden zu errichten“) sagt der Wortlaut nichts über die Form oder die Folgen der Unterlassung.
* § 847 Satz 1 „Dritten“ und „nach wie vor der Teilung ausgeübt“: Das Modell führt nur, dass Pfand-, Servituts- und andere dingliche Rechte eines Dritten bei bloßer Teilung nach wie vor ausgeübt werden. Über persönliche Rechte sagt § 847 nichts (dazu § 848); das Modell nennt dort keine Aussage. RS0013866 (»sinngemäß auch auf örtlich beschränkte Dienstbarkeiten und Reallasten«) und RS0011719 (»aber nicht auf persönliche Dienstbarkeiten«, entgegen EvBl 1962/89 = 1 Ob 126/61) sprechen über die Reichweite von Satz 2 verschieden; das Modell folgt dem Wortlaut (nur Grunddienstbarkeiten) und führt keine Erweiterung.
* § 847 Satz 2 „nur ein Teilstück“ und § 844 Satz 5 „nur einzelnen Teilen zugute“ regeln dieselbe Rechtsfolge für die Teilung des herrschenden beziehungsweise des gemeinschaftlichen Gutes; das Modell führt beide mit derselben Funktion (`erlischtHinsichtlichUebriger`).
* § 848 Satz 1 „ungeachtet des erfolgten Austrittes“: Das Modell prüft nur, ob ein persönliches Recht gegen die Gemeinschaft besteht und ein Austritt erfolgt ist. § 848 sagt nach RS0013876 nichts darüber, ob die Rechte des Dritten Teil- oder Solidarforderungen sind; RS0013874 behandelt Forderungen einer Gemeinschaft in Verbindung mit § 848 als Gesamthandforderungen; das Modell führt keine Forderungsart.
* § 848 Satz 2 und 3 „jenen, der sie ordentlich vorstellt“: „ordentlich“ ist eine Wertung (Vertretungsbefugnis); das Modell führt sie als `Wertung` (`Empfaenger.vorsteller`). Der Wortlaut sagt „kann … nicht entrichten“ für den einzelnen Teilnehmer und „müssen … abgetragen werden“ für die Gemeinschaft oder den ordentlichen Vorsteller; das Modell führt für den einzelnen Teilnehmer `some false`, für Gemeinschaft und feststehend ordentlichen Vorsteller `some true` und sagt für einen Vorsteller, der nicht (feststehend) ordentlich vorstellt, nichts (`none`; „müssen … abgetragen werden“ nennt nur die zulässigen Empfänger). Die Aussage betrifft, wer als Empfänger zulässig ist (`zahlungZulaessig`), nicht die Befreiung des Schuldners.
* § 848a Satz 1 „Anspruch auf Nutzungen“ ist Voraussetzung; fehlt der Nutzungsanspruch, sagt der Satz nichts (`none`). Satz 2 verlangt „ohne Erschwerung der Last“ und eine Regelung, „wie es allen Interessen billigerweise entspricht“; „billigerweise“ ist eine Wertung. Die Gesichtspunkte (Natur und Zweckbestimmung des Rechtes, Größenverhältnis, wirtschaftliche Besonderheit) sind nicht einzeln modelliert. RS0015846 verneint die Anwendung bei Verlegung aus anderem Anlass als der Teilung (nicht modelliert).
* § 849 „läßt sich auch … anwenden“ ist eine Verweisung (kann-Bestimmung) auf die Regeln der Gemeinschaft für Familien; das Modell sagt nur, dass sie auf die Rechte und Sachen einer Familie als Gemeinschaft angewendet werden können (`some true`), nicht, in welchem Umfang.

## Befunde

* **Zuständigkeit (`liegende_gruende_entscheiden_schiedsmann_oder_richter`, `gebaeude_ebenso`, `bewegliche_keine_aussage`):** Bei der Teilung liegender Gründe oder Gebäude entscheiden über den Bedarf an einer Servitut Schiedsmann oder Richter.
* **Nicht teilbar (`servitut_nicht_teilbar`, `andere_gegenstaende_keine_aussage`):** Servituten, Grenzzeichen und gemeinsame Urkunden sind keiner Teilung fähig.
* **Urkunden (`aeltester_allein`, `gleich_alt_keine_aussage`, `nichts_im_wege_noetig`, `uebrige_erhalten_abschrift`):** Die Urkunden liegen beim ältesten Teilhaber, wenn nichts im Wege steht; die übrigen erhalten Abschriften auf ihre Kosten.
* **Dienstbarkeiten (`ohne_vereinbarung_fortbestand`, `vereinbarung_keine_aussage`, `uebrige_erloeschen`, `begunstigte_keine_aussage`, `wortlaut_nie_mehrbelastung`, `rechtsprechung_vorhersehbar_zulaessig`, `lesarten_844_weichen_ab_gdw`):** Grunddienstbarkeiten bestehen ohne Vereinbarung zugunsten aller Teile fort, die Last darf nach dem Wortlaut nie größer werden; nach der Rechtsprechung ist eine vorhersehbare oder unbedeutende Mehrbelastung zulässig.
* **Grenzzeichen (`grenzzeichen_genuegen_nur_wenn_alle`, `ein_mangel_schlaegt_offen`, `ohne_teilung_keine_aussage`):** Sind die Grenzzeichen nicht feststehend entsprechend, deutlich und unwandelbar, ist die Bezeichnungspflicht nicht erfüllt; ein feststehender Mangel schlägt eine offene Wertung.
* **Urkunde und Buch (`ohne_einverleibung_kein_dingliches_recht`, `mit_einverleibung_dingliches_recht`, `einverleibt_ohne_urkunde_keine_aussage`, `bewegliche_sache_keine_aussage`):** An einer unbeweglichen Sache entsteht das dingliche Recht des Teilhabers erst mit der Einverleibung der Teilungsurkunde.
* **Rechte Dritter (`dingliche_rechte_bleiben`, `keine_blosse_teilung_keine_aussage`, `persoenliches_recht_nicht_von_847`, `persoenliches_recht_bleibt`, `kein_austritt_keine_aussage`, `einzelner_teilnehmer_nicht`, `gemeinschaft_und_vorsteller`):** Dingliche Rechte Dritter werden nach der bloßen Teilung nach wie vor ausgeübt, persönliche Rechte gegen die Gemeinschaft bleiben trotz Austritts bestehen; an einen einzelnen Teilnehmer kann nicht gezahlt werden.
* **Regelung der Ausübung (`antragsrecht_genannte_faelle`, `lesarten_848a_weichen_ab_gdw`, `erschwerung_schlaegt_billigkeit`, `ohne_nutzungsanspruch_keine_aussage`):** Bei Teilung kann der Berechtigte oder der Belastete des geteilten Grundstücks eine gerichtliche Regelung begehren; sie darf die Last nicht erschweren.

**Weitere Sätze:** `liegende_gruende_entscheiden_schiedsmann_oder_richter` und die übrigen Sätze zu § 842, `urkunden_sind_zu_errichten` (§ 846 Satz 1), `ohne_schuld_keine_aussage` (§ 848), `ohne_erschwerung_entscheidet_billigkeit` (§ 848a Satz 2), `familie_gemeinschaftsregeln` (§ 849) und die Nicht-Leerheits-Beispiele (`beispiel_…`).

**Annahmen:** (1) Tatsachen (Teilung, Gegenstand, Alter der Teilhaber, Vereinbarung, Einverleibung, Austritt, Nutzungsanspruch) sind Pflichtfelder ohne Voreinstellung; Wertungen („entsprechend“, „deutlich“, „unwandelbar“, „gedacht oder zu denken“, „unbedeutend“, „ordentlich“, „billigerweise“) sind `Wertung` ohne Voreinstellung. (2) Das Alter eines Teilhabers wird in Jahren geführt. (3) Bei einer `Wertung` als Ergebnis heißt `offen`: Das Modell trifft keine Aussage.

## Nicht modelliert

Die Entscheidung über Bedarf und Bedingung einer Servitut bei der Teilung (§ 842), der Inhalt der Urkunden und die Beglaubigung der Abschriften (§ 844), die Kosten im Einzelnen, die Übertragung der Grunddienstbarkeit auf einen neuen Grundbuchskörper (RS0011726), die räumliche Bezeichnung (RS0013867), die Ersitzung (RS0113071), die lastenfreie Abschreibung (RS0018222; Liegenschaftsteilungsgesetz), die Form der Teilungsurkunde (§ 846 Satz 1), die Einverleibung selbst (§ 436, `ABGB.EinverleibungUrkunde`), die Anwendung von § 847 auf Reallasten und persönliche Dienstbarkeiten (RS0013866, RS0011719, RS0018224), die Gesamthandforderung und die Art der Forderung des Dritten (§§ 889, 890, 892; RS0013874, RS0013876, RS0029355, RS0013423, RS0013213), die Aufteilung der Ausübung im Einzelnen (§ 848a Satz 2) und die Anwendung der Gemeinschaftsregeln auf Familiengemeinschaften im Umfang (§ 849, Bundes-Stiftungs- und Fondsgesetz). Nicht gelesen sind die 16 übrigen Rechtssätze zu § 844 und die 11 übrigen zu § 847.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 842, 844 bis 849 (mit 848a) ABGB, OGH RS0011815, RS0011660, RS0013870, RS0116389 | `servitut_nicht_teilbar`, `aeltester_allein`, `uebrige_erloeschen`, `lesarten_844_weichen_ab_gdw`, `grenzzeichen_genuegen_nur_wenn_alle`, `ohne_einverleibung_kein_dingliches_recht`, `lesarten_848a_weichen_ab_gdw`, `erschwerung_schlaegt_billigkeit`

namespace AustrianLawLean.ABGB.TeilungDienstbarkeitUrkunden

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 842: Servitut bei der Teilung -/

/-- Was geteilt wird (§ 842: „liegender Gründe oder Gebäude“). -/
inductive Teilungsgegenstand where
  /-- Liegende Gründe. -/
  | liegendeGruende
  /-- Gebäude. -/
  | gebaeude
  /-- Etwas anderes (zum Beispiel eine bewegliche Sache): § 842 sagt dazu nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- Wer entscheiden kann (§ 842: „Ein Schiedsmann oder der Richter“). -/
inductive Entscheider where
  | schiedsmann
  | richter
  deriving DecidableEq, Repr

/-- § 842: Wer entscheidet, ob bei der Teilung ein Teilgenosse zur Benützung seines Anteils einer Servitut bedarf und unter welcher Bedingung sie ihm zu bewilligen ist? Bei liegenden Gründen und Gebäuden ein Schiedsmann oder der Richter; für anderes sagt der Paragraph nichts (`none`). -/
def entscheider (g : Teilungsgegenstand) : Option (List Entscheider) :=
  match g with
  | .liegendeGruende => some [.schiedsmann, .richter]
  | .gebaeude => some [.schiedsmann, .richter]
  | .andere => none

/-- **Befund (§ 842):** Bei der Teilung liegender Gründe entscheiden Schiedsmann oder Richter. -/
theorem liegende_gruende_entscheiden_schiedsmann_oder_richter : entscheider .liegendeGruende = some [.schiedsmann, .richter] := rfl

/-- **Befund (§ 842):** Bei der Teilung von Gebäuden ebenso. -/
theorem gebaeude_ebenso : entscheider .gebaeude = some [.schiedsmann, .richter] := rfl

/-- **Befund (§ 842, Annahme):** Für andere Gegenstände sagt der Paragraph nichts. -/
theorem bewegliche_keine_aussage : entscheider .andere = none := rfl

/-! ## § 844: Servituten, Urkunden, Fortbestand der Grunddienstbarkeiten -/

/-- Gegenstände, deren Teilbarkeit § 844 Satz 1 regelt. -/
inductive Gegenstand where
  /-- Servituten. -/
  | servitut
  /-- Grenzzeichen. -/
  | grenzzeichen
  /-- Die zum gemeinschaftlichen Gebrauch nötigen Urkunden. -/
  | gemeinsameUrkunde
  /-- Ein anderer Gegenstand: § 844 Satz 1 sagt nichts. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 844 Satz 1: Ist der Gegenstand teilungsfähig? Servituten, Grenzzeichen und gemeinsame Urkunden „sind keiner Teilung fähig“ (`some false`); über andere Gegenstände sagt der Satz nichts (`none`, kein Umkehrschluss: teilbar). -/
def teilungsfaehig (g : Gegenstand) : Option Bool :=
  match g with
  | .anderer => none
  | _ => some false

/-- **Befund (§ 844 Satz 1):** Servituten, Grenzzeichen und gemeinsame Urkunden sind nie teilungsfähig. -/
theorem servitut_nicht_teilbar :
    teilungsfaehig .servitut = some false ∧ teilungsfaehig .grenzzeichen = some false ∧ teilungsfaehig .gemeinsameUrkunde = some false := ⟨rfl, rfl, rfl⟩

/-- **Befund (§ 844 Satz 1, Annahme):** Über andere Gegenstände sagt der Satz nichts. -/
theorem andere_gegenstaende_keine_aussage : teilungsfaehig .anderer = none := rfl

/-- Ein Teilhaber mit Nummer und Alter in Jahren (§ 844 Satz 2: „bei dem ältesten Teilhaber“). -/
structure Teilhaber where
  /-- Nummer des Teilhabers. -/
  nr : Nat
  /-- Alter in Jahren. -/
  alter : Nat
  deriving DecidableEq, Repr

/-- Das höchste Alter unter den Teilhabern (0 bei der leeren Liste). -/
def hoechstesAlter (l : List Teilhaber) : Nat := (l.map (·.alter)).foldr max 0

/-- § 844 Satz 2: Der älteste Teilhaber, wenn es genau einen gibt (`none` bei gleich alten Teilhabern und bei keinem; der Wortlaut sagt dazu nichts). -/
def aeltesterTeilhaber (l : List Teilhaber) : Option Nat :=
  match l.filter (fun t => t.alter == hoechstesAlter l) with
  | [t] => some t.nr
  | _ => none

/-- § 844 Satz 2: Bei wem werden die Urkunden niedergelegt? „Wenn sonst nichts im Wege steht“ (`nichtsImWege`): beim ältesten Teilhaber; steht etwas im Wege, sagt der Satz nichts (`none`). -/
def niederlegung (nichtsImWege : Bool) (l : List Teilhaber) : Option Nat :=
  if nichtsImWege then aeltesterTeilhaber l else none

/-- **Befund (§ 844 Satz 2):** Der älteste Teilhaber verwahrt die Urkunden, wenn nichts im Wege steht. -/
theorem aeltester_allein : niederlegung true [⟨1, 40⟩, ⟨2, 70⟩, ⟨3, 55⟩] = some 2 := by decide

/-- **Befund (§ 844 Satz 2, Annahme):** Bei gleich alten ältesten Teilhabern sagt der Satz nichts. -/
theorem gleich_alt_keine_aussage : niederlegung true [⟨1, 70⟩, ⟨2, 70⟩, ⟨3, 55⟩] = none := by decide

/-- **Befund (§ 844 Satz 2):** Steht etwas im Wege, sagt der Satz nichts. -/
theorem nichts_im_wege_noetig (l : List Teilhaber) : niederlegung false l = none := rfl

/-- § 844 Satz 3: Erhält der Teilhaber beglaubigte Abschriften auf seine Kosten? Die „übrigen“ Teilhaber (nicht der, bei dem die Urkunden liegen: `aufbewahrer`) ja (`some true`); für den Aufbewahrer sagt der Satz nichts (`none`). -/
def erhaeltAbschriftAufEigeneKosten (aufbewahrer : Bool) : Option Bool :=
  if aufbewahrer then none else some true

/-- **Befund (§ 844 Satz 3):** Die übrigen Teilhaber erhalten beglaubigte Abschriften auf ihre Kosten. -/
theorem uebrige_erhalten_abschrift : erhaeltAbschriftAufEigeneKosten false = some true ∧ erhaeltAbschriftAufEigeneKosten true = none := ⟨rfl, rfl⟩

/-- § 844 Satz 4: Bestehen die Grunddienstbarkeiten zugunsten aller Teile fort? Für eine Grunddienstbarkeit (`grunddienstbarkeit`) „mangels Vereinbarung“: `some true`; gibt es eine Vereinbarung (`vereinbart`) oder ist das Recht keine Grunddienstbarkeit, sagt der Satz nichts (`none`). -/
def bestehtZugunstenAllerTeileFort (grunddienstbarkeit vereinbart : Bool) : Option Bool :=
  if grunddienstbarkeit && !vereinbart then some true else none

/-- **Befund (§ 844 Satz 4):** Ohne Vereinbarung bestehen die Grunddienstbarkeiten zugunsten aller Teile fort. -/
theorem ohne_vereinbarung_fortbestand : bestehtZugunstenAllerTeileFort true false = some true := rfl

/-- **Befund (§ 844 Satz 4, Annahme):** Mit einer Vereinbarung oder für ein Recht, das keine Grunddienstbarkeit ist, sagt der Satz nichts. -/
theorem vereinbarung_keine_aussage (g : Bool) : bestehtZugunstenAllerTeileFort g true = none ∧ bestehtZugunstenAllerTeileFort false false = none := by
  cases g <;> exact ⟨rfl, rfl⟩

/-- § 844 Satz 5 und § 847 Satz 2: Erlischt die Grunddienstbarkeit (`grunddienstbarkeit`: das Recht ist eine Grunddienstbarkeit; sonst `none`) hinsichtlich eines Teils? `nurEinzelnenTeilenZugute`: Die Ausübung kommt nur einzelnen Teilen zugute (§ 844 Satz 5), beziehungsweise trifft nur ein Teilstück (§ 847 Satz 2); `teilKommtZugute`: Dieser Teil ist einer der Teile, denen die Ausübung zugute kommt. Für die „übrigen“ Teile (denen sie nicht zugute kommt) erlischt das Recht (`some true`); für die begünstigten Teile und wenn sie allen Teilen zugute kommt, sagt der Satz nichts (`none`). -/
def erlischtHinsichtlichUebriger (grunddienstbarkeit nurEinzelnenTeilenZugute teilKommtZugute : Bool) : Option Bool :=
  if grunddienstbarkeit && nurEinzelnenTeilenZugute && !teilKommtZugute then some true else none

/-- **Befund (§ 844 Satz 5, § 847 Satz 2):** Die Dienstbarkeit erlischt hinsichtlich der Teile, denen die Ausübung nicht zugute kommt. -/
theorem uebrige_erloeschen : erlischtHinsichtlichUebriger true true false = some true := rfl

/-- **Befund (§ 844 Satz 5, § 847 Satz 2, Annahme):** Für die begünstigten Teile, wenn die Ausübung allen Teilen zugute kommt und für Rechte, die keine Grunddienstbarkeit sind, sagt der Satz nichts. -/
theorem begunstigte_keine_aussage (t : Bool) :
    erlischtHinsichtlichUebriger true true true = none ∧ erlischtHinsichtlichUebriger true false t = none ∧ erlischtHinsichtlichUebriger false true false = none := by
  simp [erlischtHinsichtlichUebriger]

/-- Die Lesarten zu § 844 Satz 4 (siehe Spannung im Dateikopf). -/
inductive Lesart where
  /-- Wortlaut: Die Dienstbarkeit darf durch die Teilung nie erweitert oder beschwerlicher werden. -/
  | wortlaut
  /-- RS0011815, RS0011660: Zulässig, wenn an die Mehrbelastung gedacht wurde oder zu denken war oder wenn die Veränderung unbedeutend ist. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 844 Satz 4: Ist eine Mehrbelastung des dienenden Grundstücks durch die Teilung des herrschenden zulässig? `gedacht`: Bei der Bestellung wurde an eine Mehrbelastung durch Teilung gedacht oder war nach den Umständen daran zu denken (Wertung); `unbedeutend`: Die Veränderung des Ausmaßes ist unbedeutend (Wertung). Wortlaut: nie (`nein`). Rechtsprechung: wenn eines von beiden zutrifft. -/
def mehrbelastungZulaessig (l : Lesart) (gedacht unbedeutend : Wertung) : Wertung :=
  match l with
  | .wortlaut => nein
  | .rechtsprechung => oder gedacht unbedeutend

/-- **Befund (§ 844 Satz 4, Wortlaut):** Im Wortlaut ist eine Mehrbelastung nie zulässig. -/
theorem wortlaut_nie_mehrbelastung (g u : Wertung) : mehrbelastungZulaessig .wortlaut g u = nein := rfl

/-- **Befund (Spannung zu § 844, RS0011815, RS0011660):** In der Rechtsprechungslesart ist die Mehrbelastung zulässig, wenn an sie gedacht wurde oder zu denken war, oder wenn die Veränderung unbedeutend ist. -/
theorem rechtsprechung_vorhersehbar_zulaessig (g u : Wertung) (h : g = ja ∨ u = ja) : mehrbelastungZulaessig .rechtsprechung g u = ja := by
  rcases h with h | h
  · subst h; cases u <;> rfl
  · subst h; cases g <;> rfl

/-- **Befund (Spannung zu § 844):** Die Lesarten weichen genau dann ab, wenn die Rechtsprechungslesart nicht feststehend verneint. -/
theorem lesarten_844_weichen_ab_gdw (g u : Wertung) :
    mehrbelastungZulaessig .wortlaut g u ≠ mehrbelastungZulaessig .rechtsprechung g u ↔ oder g u ≠ nein := by
  cases g <;> cases u <;> decide

/-- Nicht-Leerheit: Alle Ausgänge der Rechtsprechungslesart: zulässig bei Vorhersehbarkeit oder Geringfügigkeit, unzulässig, wenn beides verneint ist, offen sonst. -/
theorem beispiel_mehrbelastung :
    mehrbelastungZulaessig .rechtsprechung ja nein = ja ∧ mehrbelastungZulaessig .rechtsprechung nein ja = ja ∧
    mehrbelastungZulaessig .rechtsprechung nein nein = nein ∧ mehrbelastungZulaessig .rechtsprechung offen nein = offen ∧
    mehrbelastungZulaessig .rechtsprechung offen ja = ja ∧ mehrbelastungZulaessig .wortlaut ja ja = nein := by
  decide

/-! ## § 845: Grenzzeichen bei Teilungen -/

/-- § 845: Ist die Pflicht erfüllt, bei Teilungen der Grundstücke die gegenseitigen Grenzen „durch entsprechende Grenzzeichen auf eine deutliche und unwandelbare Art“ zu bezeichnen? `teilung`: Die Grundstücke werden geteilt (sonst `none`). Die drei Wertungen `entsprechend`, `deutlich`, `unwandelbar` müssen alle zutreffen (Kleene-`und`). -/
def grenzzeichenGenuegen (teilung : Bool) (entsprechend deutlich unwandelbar : Wertung) : Option Wertung :=
  if teilung then some (und (und entsprechend deutlich) unwandelbar) else none

/-- **Befund (§ 845):** Die Pflicht ist nur erfüllt, wenn die Grenzzeichen feststehend entsprechend, deutlich und unwandelbar sind. -/
theorem grenzzeichen_genuegen_nur_wenn_alle (e d u : Wertung) :
    grenzzeichenGenuegen true e d u = some ja ↔ (e = ja ∧ d = ja ∧ u = ja) := by
  cases e <;> cases d <;> cases u <;> simp [grenzzeichenGenuegen, und]

/-- **Befund (§ 845, Wertungsregel):** Ein feststehender Mangel schlägt eine offene Wertung: Ist ein Grenzzeichen nicht deutlich, ist die Pflicht nicht erfüllt, auch wenn die anderen Wertungen offen sind. -/
theorem ein_mangel_schlaegt_offen (e u : Wertung) : grenzzeichenGenuegen true e nein u = some nein := by
  cases e <;> cases u <;> rfl

/-- **Befund (§ 845, Annahme):** Ohne Teilung der Grundstücke sagt der Paragraph nichts. -/
theorem ohne_teilung_keine_aussage (e d u : Wertung) : grenzzeichenGenuegen false e d u = none := rfl

/-- Nicht-Leerheit: Alle Ausgänge von § 845: erfüllt, nicht erfüllt, offen und keine Teilung. -/
theorem beispiel_grenzzeichen :
    grenzzeichenGenuegen true ja ja ja = some ja ∧ grenzzeichenGenuegen true ja nein ja = some nein ∧
    grenzzeichenGenuegen true ja offen ja = some offen ∧ grenzzeichenGenuegen false ja ja ja = none := by
  decide

/-! ## § 846: Urkunden über die Teilung und das dingliche Recht -/

/-- § 846 Satz 1: Sind über die gemachte Teilung Urkunden zu errichten? `teilungGemacht`: Es wurde geteilt (`some true`: ja); sonst keine Aussage (`none`). -/
def urkundenZuErrichten (teilungGemacht : Bool) : Option Bool :=
  if teilungGemacht then some true else none

/-- **Befund (§ 846 Satz 1):** Über die gemachte Teilung sind Urkunden zu errichten. -/
theorem urkunden_sind_zu_errichten : urkundenZuErrichten true = some true ∧ urkundenZuErrichten false = none := ⟨rfl, rfl⟩

/-- § 846 Satz 2: Hat der Teilhaber einer unbeweglichen Sache (`unbeweglich`) ein dingliches Recht auf seinen Anteil? Erst mit der Einverleibung der darüber errichteten Urkunde in die öffentlichen Bücher: nicht einverleibt `some false`; Urkunde errichtet und einverleibt `some true`; sonst (bewegliche Sache oder einverleibt ohne errichtete Urkunde) `none`. -/
def dinglichesRecht (unbeweglich urkundeErrichtet einverleibt : Bool) : Option Bool :=
  if unbeweglich then
    (if einverleibt then (if urkundeErrichtet then some true else none) else some false)
  else none

/-- **Befund (§ 846 Satz 2, „erst dadurch“):** Ohne Einverleibung der Urkunde hat der Teilhaber einer unbeweglichen Sache kein dingliches Recht auf seinen Anteil. -/
theorem ohne_einverleibung_kein_dingliches_recht (u : Bool) : dinglichesRecht true u false = some false := by
  simp [dinglichesRecht]

/-- **Befund (§ 846 Satz 2):** Mit der Einverleibung der errichteten Urkunde erhält er es. -/
theorem mit_einverleibung_dingliches_recht : dinglichesRecht true true true = some true := rfl

/-- **Befund (§ 846 Satz 2, Annahme):** Ist die Urkunde einverleibt, aber nicht errichtet, sagt der Satz nichts. -/
theorem einverleibt_ohne_urkunde_keine_aussage : dinglichesRecht true false true = none := rfl

/-- **Befund (§ 846 Satz 2, Annahme):** Für bewegliche Sachen sagt der Satz nichts. -/
theorem bewegliche_sache_keine_aussage (u e : Bool) : dinglichesRecht false u e = none := rfl

/-! ## § 847: Rechte Dritter bei bloßer Teilung -/

/-- Arten von Rechten eines Dritten (§ 847 Satz 1). -/
inductive RechtDritter where
  /-- Ein Pfandrecht. -/
  | pfand
  /-- Eine Servitut. -/
  | servitut
  /-- Ein anderes dingliches Recht. -/
  | andereDingliche
  /-- Ein persönliches Recht: § 847 sagt dazu nichts (siehe § 848). -/
  | persoenlich
  deriving DecidableEq, Repr

/-- § 847 Satz 1: Wird das Recht des Dritten nach der bloßen Teilung nach wie vor ausgeübt? `blosseTeilung`: Es geschieht nur eine Teilung des gemeinschaftlichen Gutes; Pfand-, Servituts- und andere dingliche Rechte: `some true`; sonst `none`. -/
def wirdNachWieVorAusgeuebt (blosseTeilung : Bool) (r : RechtDritter) : Option Bool :=
  if blosseTeilung then
    (match r with
     | .persoenlich => none
     | _ => some true)
  else none

/-- **Befund (§ 847 Satz 1):** Dingliche Rechte des Dritten werden nach wie vor ausgeübt. -/
theorem dingliche_rechte_bleiben :
    wirdNachWieVorAusgeuebt true .pfand = some true ∧ wirdNachWieVorAusgeuebt true .servitut = some true ∧
    wirdNachWieVorAusgeuebt true .andereDingliche = some true := ⟨rfl, rfl, rfl⟩

/-- **Befund (§ 847 Satz 1, Annahme):** Ohne bloße Teilung (zum Beispiel bei Veräußerung) sagt Satz 1 nichts. -/
theorem keine_blosse_teilung_keine_aussage (r : RechtDritter) : wirdNachWieVorAusgeuebt false r = none := by
  cases r <;> rfl

/-- **Befund (§ 847 Satz 1, Annahme):** Über persönliche Rechte sagt § 847 nichts. -/
theorem persoenliches_recht_nicht_von_847 : wirdNachWieVorAusgeuebt true .persoenlich = none := rfl

/-! ## § 848: Rechte und Schulden gegenüber der Gemeinschaft -/

/-- § 848 Satz 1: Haben persönliche Rechte, die einem Dritten gegen eine Gemeinschaft zustehen, ungeachtet eines erfolgten Austrittes ihre Kraft? `rechtGegenGemeinschaft`: Das Recht besteht gegen die Gemeinschaft; `austrittErfolgt`: ein Teilhaber ist ausgetreten. `some true`: ja; `none`: keine Aussage. -/
def persoenlichesRechtBleibt (rechtGegenGemeinschaft austrittErfolgt : Bool) : Option Bool :=
  if rechtGegenGemeinschaft && austrittErfolgt then some true else none

/-- **Befund (§ 848 Satz 1):** Ein persönliches Recht gegen die Gemeinschaft bleibt trotz erfolgten Austritts bestehen. -/
theorem persoenliches_recht_bleibt : persoenlichesRechtBleibt true true = some true := rfl

/-- **Befund (§ 848 Satz 1, Annahme):** Ohne Austritt oder ohne Recht gegen die Gemeinschaft sagt der Satz nichts. -/
theorem kein_austritt_keine_aussage (r : Bool) : persoenlichesRechtBleibt r false = none ∧ persoenlichesRechtBleibt false true = none := by
  simp [persoenlichesRechtBleibt]

/-- Wer die Zahlung an die Gemeinschaft empfängt (§ 848 Satz 2 und 3). -/
inductive Empfaenger where
  /-- Ein einzelner Teilnehmer der Gemeinschaft. -/
  | einzelnerTeilnehmer
  /-- Die ganze Gemeinschaft. -/
  | ganzeGemeinschaft
  /-- Jener, der die Gemeinschaft „ordentlich vorstellt“; `ordentlich`: ob er sie ordentlich vorstellt (Wertung). -/
  | vorsteller (ordentlich : Wertung)
  deriving DecidableEq, Repr

/-- § 848 Satz 2 und 3: Ist der Empfänger zulässig für Schulden an die Gemeinschaft? `schuldetGemeinschaft`: Der Schuldner ist der Gemeinschaft schuldig (sonst `none`). Ein einzelner Teilnehmer: nein („kann … nicht … entrichten“, `some false`); die ganze Gemeinschaft: ja (`some true`); der Vorsteller: ja, wenn er die Gemeinschaft feststehend ordentlich vorstellt; sonst sagt der Satz nichts (`none`, kein Umkehrschluss: Zahlung unzulässig). -/
def zahlungZulaessig (schuldetGemeinschaft : Bool) (e : Empfaenger) : Option Bool :=
  if schuldetGemeinschaft then
    (match e with
     | .einzelnerTeilnehmer => some false
     | .ganzeGemeinschaft => some true
     | .vorsteller o => (match o with
                         | ja => some true
                         | _ => none))
  else none

/-- **Befund (§ 848 Satz 2):** Die Zahlung an einzelne Teilnehmer ist nicht zulässig. -/
theorem einzelner_teilnehmer_nicht : zahlungZulaessig true .einzelnerTeilnehmer = some false := rfl

/-- **Befund (§ 848 Satz 3):** An die ganze Gemeinschaft oder an den, der sie ordentlich vorstellt, wird abgetragen. -/
theorem gemeinschaft_und_vorsteller :
    zahlungZulaessig true .ganzeGemeinschaft = some true ∧ zahlungZulaessig true (.vorsteller ja) = some true ∧
    zahlungZulaessig true (.vorsteller nein) = none ∧ zahlungZulaessig true (.vorsteller offen) = none := ⟨rfl, rfl, rfl, rfl⟩

/-- **Befund (§ 848, Annahme):** Schuldet der Zahlende der Gemeinschaft nichts, sagt der Satz nichts. -/
theorem ohne_schuld_keine_aussage (e : Empfaenger) : zahlungZulaessig false e = none := rfl

/-! ## § 848a: Regelung der Ausübung bei Teilung -/

/-- Die Lesarten zum Antragsrecht nach § 848a (siehe Spannung im Dateikopf). -/
inductive Lesart848a where
  /-- Wortlaut: Genannt sind der Berechtigte bei Teilung des herrschenden und der Belastete bei Teilung des belasteten Grundstücks. -/
  | wortlaut
  /-- RS0116389: Dem von der Teilung nicht betroffenen Eigentümer steht kein Antragsrecht zu. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Welches Grundstück geteilt wird. -/
inductive Geteilt where
  /-- Das herrschende Grundstück. -/
  | herrschendes
  /-- Das belastete Grundstück. -/
  | belastetes
  deriving DecidableEq, Repr

/-- Wer den Antrag stellen will. -/
inductive Beteiligter where
  /-- Ein Berechtigter. -/
  | berechtigter
  /-- Ein Belasteter. -/
  | belasteter
  deriving DecidableEq, Repr

/-- § 848a Satz 1: Kann der Beteiligte eine gerichtliche Regelung der Ausübung begehren? `nutzungsanspruch`: Die Dienstbarkeit oder andere dingliche Last gewährt einen Anspruch auf Nutzungen (sonst `none`). Genannt: bei Teilung des herrschenden Grundstücks jeder Berechtigte, bei Teilung des belasteten jeder Belastete (`some true`). Die nicht genannten Fälle: im Wortlaut `none`, nach der Rechtsprechung `some false`. -/
def kannRegelungBegehren (l : Lesart848a) (nutzungsanspruch : Bool) (geteilt : Geteilt) (wer : Beteiligter) : Option Bool :=
  if nutzungsanspruch then
    (match geteilt, wer with
     | .herrschendes, .berechtigter => some true
     | .belastetes, .belasteter => some true
     | _, _ =>
       match l with
       | .wortlaut => none
       | .rechtsprechung => some false)
  else none

/-- **Befund (§ 848a Satz 1):** Bei Teilung des herrschenden Grundstücks kann jeder Berechtigte, bei Teilung des belasteten jeder Belastete die Regelung begehren (in beiden Lesarten). -/
theorem antragsrecht_genannte_faelle (l : Lesart848a) :
    kannRegelungBegehren l true .herrschendes .berechtigter = some true ∧ kannRegelungBegehren l true .belastetes .belasteter = some true := by
  cases l <;> exact ⟨rfl, rfl⟩

/-- **Befund (Spannung zu § 848a, RS0116389):** Die Lesarten weichen genau dann ab, wenn die Dienstbarkeit einen Nutzungsanspruch gewährt und der Beteiligte nicht zu den genannten gehört (der von der Teilung nicht betroffene Eigentümer). -/
theorem lesarten_848a_weichen_ab_gdw (n : Bool) (g : Geteilt) (w : Beteiligter) :
    kannRegelungBegehren .wortlaut n g w ≠ kannRegelungBegehren .rechtsprechung n g w ↔
      (n = true ∧ ((g = .herrschendes ∧ w = .belasteter) ∨ (g = .belastetes ∧ w = .berechtigter))) := by
  cases n <;> cases g <;> cases w <;> simp [kannRegelungBegehren]

/-- **Befund (§ 848a Satz 1, Annahme):** Ohne Anspruch auf Nutzungen sagt der Satz nichts. -/
theorem ohne_nutzungsanspruch_keine_aussage (l : Lesart848a) (g : Geteilt) (w : Beteiligter) : kannRegelungBegehren l false g w = none := by
  cases l <;> rfl

/-- Nicht-Leerheit: Die Lesarten beim nicht betroffenen Eigentümer, in den genannten Fällen und ohne Nutzungsanspruch. -/
theorem beispiel_antragsrecht :
    kannRegelungBegehren .wortlaut true .herrschendes .belasteter = none ∧
    kannRegelungBegehren .rechtsprechung true .herrschendes .belasteter = some false ∧
    kannRegelungBegehren .rechtsprechung true .belastetes .berechtigter = some false ∧
    kannRegelungBegehren .rechtsprechung true .herrschendes .berechtigter = some true ∧
    kannRegelungBegehren .rechtsprechung false .herrschendes .berechtigter = none := by
  decide

/-- § 848a Satz 2: Ist eine Regelung der Ausübung zulässig? `erschwertLast`: Die Regelung erschwert die Last (dann nicht: „ohne Erschwerung der Last“); `billigerweiseAllenInteressen`: Sie entspricht allen Interessen billigerweise (Wertung). -/
def regelungZulaessig (erschwertLast : Bool) (billigerweiseAllenInteressen : Wertung) : Wertung :=
  if erschwertLast then nein else billigerweiseAllenInteressen

/-- **Befund (§ 848a Satz 2, Wertungsregel):** Erschwert die Regelung die Last, ist sie nicht zulässig, auch wenn die Billigkeit offen oder bejaht ist. -/
theorem erschwerung_schlaegt_billigkeit (b : Wertung) : regelungZulaessig true b = nein := rfl

/-- **Befund (§ 848a Satz 2):** Ohne Erschwerung entscheidet die Billigkeit gegenüber allen Interessen. -/
theorem ohne_erschwerung_entscheidet_billigkeit (b : Wertung) : regelungZulaessig false b = b := rfl

/-! ## § 849: Familien als Gemeinschaft -/

/-- § 849: Lassen sich die Regeln der Gemeinschaft auch anwenden? `familieAlsGemeinschaft`: Es geht um die einer Familie als Gemeinschaft zustehenden Rechte und Sachen (zum Beispiel Stiftungen, Fideikommisse). `some true`: Anwendbar; sonst keine Aussage (`none`). -/
def gemeinschaftsregelnAnwendbar (familieAlsGemeinschaft : Bool) : Option Bool :=
  if familieAlsGemeinschaft then some true else none

/-- **Befund (§ 849):** Auf die einer Familie als Gemeinschaft zustehenden Rechte und Sachen lassen sich die Regeln der Gemeinschaft anwenden. -/
theorem familie_gemeinschaftsregeln : gemeinschaftsregelnAnwendbar true = some true ∧ gemeinschaftsregelnAnwendbar false = none := ⟨rfl, rfl⟩

end AustrianLawLean.ABGB.TeilungDienstbarkeitUrkunden
