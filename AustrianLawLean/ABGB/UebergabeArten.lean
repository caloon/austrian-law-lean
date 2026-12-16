import AustrianLawLean.Grundlagen.Wertung

/-!
# Mittelbare Erwerbung: Titel und die Arten der Übergabe beweglicher Sachen (§§ 423, 424, 426 bis 430 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Fünftes Hauptstück „Von Erwerbung des Eigenthumes durch Uebergabe“: § 423 (`NOR12018150`), § 424 (`NOR12018151`), § 426 (`NOR12018153`), § 427 (`NOR12018154`), § 428 (`NOR12018155`), § 429 (`NOR40162130`), § 430 (`NOR12018157`). Dass der bloße Titel noch kein Eigentum gibt (§ 425) und die Einverleibung bei Liegenschaften (§§ 431, 432) stehen in `ABGB.Kauf`, die Frage, wann der Nichtberechtigte Eigentum überträgt (§§ 367, 442), in `ABGB.Eigentum`. Für Liegenschaften gehen die Folgemodule `EinverleibungUrkunde` und `Vormerkung` aus diesem Paket weiter (nur im Text erwähnt, kein `import`). Die Übergabe zum Pfandrecht (§§ 451, 452) steht in `ABGB.Pfandrecht` und im Modul `PfandErwerbArten` desselben Pakets, die Schenkung (§ 943) in `ABGB.Schenkung`.

Zitate:
* **§ 423 ABGB:** „Sachen, die schon einen Eigenthümer haben, werden mittelbar erworben, indem sie auf eine rechtliche Art von dem Eigenthümer auf einen Andern übergehen.“
* **§ 424 ABGB:** „Der Titel der mittelbaren Erwerbung liegt in einem Vertrage; in einer Verfügung auf den Todesfall; in dem richterlichen Ausspruche; oder, in der Anordnung des Gesetzes.“
* **§ 426 ABGB:** „Bewegliche Sachen können in der Regel nur durch körperliche Uebergabe von Hand zu Hand an einen Andern übertragen werden.“
* **§ 427 ABGB:** „Bey solchen beweglichen Sachen aber, welche ihrer Beschaffenheit nach keine körperliche Uebergabe zulassen, wie bey Schuldforderungen, Frachtgütern, bey einem Waarenlager oder einer andern Gesammtsache, gestattet das Gesetz die Uebergabe durch Zeichen; indem der Eigenthümer dem Uebernehmer die Urkunden, wodurch das Eigenthum dargethan wird, oder die Werkzeuge übergibt, durch die der Uebernehmer in den Stand gesetzt wird, ausschließend den Besitz der Sache zu ergreifen; oder, indem man mit der Sache ein Merkmahl verbindet, woraus jedermann deutlich erkennen kann, daß die Sache einem Andern überlassen worden ist.“
* **§ 428 ABGB:** „Durch Erklärung wird die Sache übergeben, wenn der Veräußerer auf eine erweisliche Art seinen Willen an den Tag legt, daß er die Sache künftig im Nahmen des Uebernehmers inne habe; oder, daß der Uebernehmer die Sache, welche er bisher ohne ein dingliches Recht inne hatte, künftig aus einem dinglichen Rechte besitzen solle.“
* **§ 429 ABGB:** „Wenn die Sache mit Willen des Übernehmers an einen anderen Ort als den Erfüllungsort übersendet wird, ist die Sache bereits mit ihrer Aushändigung an eine mit der Übersendung betraute Person übergeben, sofern die Art der Übersendung der getroffenen Vereinbarung, mangels einer solchen der Verkehrsübung entspricht.“
* **§ 430 ABGB:** „Hat ein Eigenthümer eben dieselbe bewegliche Sache an zwey verschiedene Personen, an Eine mit, an die Andere ohne Uebergabe veräußert; so gebührt sie derjenigen, welcher sie zuerst übergeben worden ist; doch hat der Eigenthümer dem verletzten Theile zu haften.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 423 (4 Treffer), § 424 (12 Treffer, die ersten zehn gelesen, **die übrigen 2 nicht gelesen**), § 426 (50 Treffer, die ersten zehn gelesen, **die übrigen 40 nicht gelesen**), § 427 (70 Treffer, die ersten zehn gelesen, **die übrigen 60 nicht gelesen**), § 428 (63 Treffer, die ersten zehn gelesen, **die übrigen 53 nicht gelesen**), § 429 (7 Treffer), § 430 (31 Treffer, die ersten zehn gelesen, **die übrigen 21 nicht gelesen**). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* **§ 423, OGH RS0010874** (`ECLI:AT:OGH0002:1978:RS0010874`, 4 Ob 551/78 u. a.; zuletzt 7. 7. 1992, zu §§ 367, 423, 426): »Erwerb vom Nichtberechtigten mit Zustimmung des Berechtigten ist jedenfalls wirksam und verschafft dem Erwerber ohne Rücksicht auf dessen guten Glauben Eigentum.« Die übrigen Rechtssätze zu § 423 betreffen das Liegenschaftsteilungsgesetz (RS0018221), eine Dienstbarkeit (RS0011099) und den Vermögensvertrag Österreich-BRD (RS0038647) und sind nicht modelliert.
* **§ 424, OGH RS0011107** (`ECLI:AT:OGH0002:1992:RS0011107`, 5 Ob 143/92 u. a.; zuletzt 18. 12. 2025): »Rechtsgrund ist jedes den Rechtserwerb rechtsfertigende Rechtsverhältnis«. **RS0011109** (`ECLI:AT:OGH0002:1985:RS0011109`, 1 Ob 538/85 u. a.; zuletzt 26. 8. 2008): »Die Teilungsklage ist eine Rechtsgestaltungsklage; das auf Naturalteilung lautende stattgebende Urteil bildet aber iSd § 424 ABGB bloß einen Titel zur Erwerbung des Alleineigentums.« **RS0011105** (`ECLI:AT:OGH0002:1980:RS0011105`, 1 Ob 791/79 u. a.; zuletzt 3. 8. 2006): »Die erfolgreiche Anfechtung des Titels zu einer Eigentumsübertragung wegen Willensmängeln hat zur Folge, daß der Veräußerer sein Eigentum nicht verloren hat.« **RS0038590** (`ECLI:AT:OGH0002:1986:RS0038590`, 3 Ob 594/85; 5. 3. 1986): Bei Bestimmungen wie § 77 lit a des Kärntner Gemeindestrukturverbesserungsgesetzes stelle »ein Gesetz den Titel zum Eigentumserwerb dar«, und es bedürfe »hinsichtlich der betroffenen Liegenschaft auch nicht eines besonderen Verfügungsgeschäftes oder der Vornahme einer Übergabshandlung«. Zur Sicherungsübereignung (RS0010383, RS0010378, RS0012762) siehe `ABGB.Pfandvertrag` und das Modul `PfandErwerbArten`; Titel bei Ehescheidung (RS0011101), Vertrag zugunsten Dritter (RS0012764) und Wiederkauf (RS0011103) sind nicht modelliert.
* **§ 426, OGH RS0011124** (`ECLI:AT:OGH0002:1986:RS0011124`, 3 Ob 43/86 u. a.; zuletzt 7. 9. 2021): Die Übergabe sei nur ein »Realakt«, der aber, »um das Eigentum zu übertragen, auf einer Einigung über den Eigentumsübergang beruhen muß, die man als 'dingliche Einigung' bezeichnen kann«. **RS0011141** (`ECLI:AT:OGH0002:1974:RS0011141`, 6 Ob 6/74 u. a.; zuletzt 9. 12. 2008): Es genüge, wenn die Sache »mit dem Traditionswillen des Übergebers aus seiner physischen Verfügungsmacht in die des von einem gleichen Übernahmswillen beherrschten Übernehmers übergeht, sofern der Traditionswille noch im Zeitpunkt der tatsächlichen Übernahme fortwirkt«. **RS0011148** (`ECLI:AT:OGH0002:1966:RS0011148`, 8 Ob 7/66 u. a.; zuletzt 9. 7. 2014): Zur körperlichen Übergabe bedürfe es weder des Ergreifers noch der persönlichen Gegenwart des Übernehmers, »sondern lediglich seiner Zustimmung, wenn die Sache in eine Lage gebracht wird, in der sie sich tatsächlich oder doch nach der Verkehrsauffassung in der Macht des Erwerbers befindet«. **RS0010152** (`ECLI:AT:OGH0002:1968:RS0010152`, 3 Ob 37/68 u. a.; zuletzt 20. 12. 2016): Bei Personen im gemeinsamen Haushalt, wenn die Sache gemeinsam benützt wird, sei eine besondere körperliche Übergabe nach der Verkehrsauffassung nicht zu erwarten; es genüge »die einverständliche Erklärung, dass einer der Mitinhaber (Mitbenützer) Eigentümer sein soll«. **RS0011135** (`ECLI:AT:OGH0002:1976:RS0011135`, 3 Ob 525/76 u. a.; zuletzt 20. 12. 2016): Die Ausfolgung des Typenscheines sei für den Eigentumserwerb des Käufers »weder erforderlich noch ausreichend, weil der Typenschein das Eigentum an einem Kraftfahrzeug, das nach seiner Beschaffenheit eine körperliche Übergabe zulässt, nicht verbrieft«. **RS0011137** (zu §§ 425 bis 427, 451, 452): Der Pfandgläubiger müsse die verpfändete bewegliche Sache grundsätzlich in Verwahrung nehmen (siehe `PfandErwerbArten`). Nicht modelliert: Streckengeschäft (RS0011134), Zusammenfallen von Übertragungs- und Aneignungshandlung (RS0011133, RS0010368) und weitere gelesene Rechtssätze zu Sicherungseigentum.
* **§ 427, OGH RS0011146** (`ECLI:AT:OGH0002:1950:RS0011146`, 3 Ob 632/50 u. a.; zuletzt 20. 12. 2016): »An einem Kraftwagen kann Eigentum durch Übergabe durch Zeichen - z.B. durch Übergabe des Kraftfahrzeugbriefes ( Typenschein ) - nicht erworben werden.« **RS0011186** (`ECLI:AT:OGH0002:1966:RS0011186`, 1 Ob 204/66 u. a.; zuletzt 23. 7. 2025): »Ein mit Losungswort versehenes Sparbuch wird durch Übergabe und Mitteilung des Losungswortes ins Eigentum des Übernehmers übertragen.« **RS0011143** (`ECLI:AT:OGH0002:1978:RS0011143`, 3 Ob 558/78 u. a.; zuletzt 25. 3. 2025, zu §§ 426, 427, 943): »Wirkliche Übergabe im Sinne des Gesetzes ist die körperliche Übergabe, die Übergabe durch Zeichen, die Besitzauflassung, die Besitzanweisung nicht aber die Besitzauftragung.« Die weiteren gelesenen Rechtssätze zu § 427 betreffen die Abtretung von Forderungen (RS0011165, RS0011184), die Verpfändung (RS0011156), die Sicherungsübereignung (RS0107696) und die Identifizierungspflicht beim Sparbuch (RS0122364) und sind nicht modelliert.
* **§ 428, OGH RS0011187** (`ECLI:AT:OGH0002:1955:RS0011187`, 3 Ob 135/55 u. a.; zuletzt 9. 9. 2025): »Der Besitzauftrag (Besitzkonstitut) bedarf keiner besonderen Förmlichkeit, insbesondere muß die Übergabe nicht für Dritte erkennbar sein (SZ 22/175).« **RS0011202** (`ECLI:AT:OGH0002:1980:RS0011202`, 3 Ob 27/80 u. a.; zuletzt 7. 10. 2015): »Das zur Übertragung des Eigentums (§ 428 ABGB), nicht aber zum Pfandrechtserwerb (§§ 451 f ABGB) ausreichende Besitzkonstitut ist keine taugliche Erwerbsart (modus) zur Begründung von Sicherungseigentum.« Liege die Sache in der Gewahrsame eines Dritten, sei zur Übertragung des Sicherungseigentums auch die Besitzanweisung hinreichend. **RS0128747** (`ECLI:AT:OGH0002:2012:RS0128747`, 2 Ob 188/11b; 11. 10. 2012): »Die traditio brevi manu ist als modus für den gutgläubigen Eigentumserwerb unbedenklich.« **RS0011214** (zu § 943): Bei einer Schenkung könne die Besitzauflassung (traditio brevi manu) als wirkliche Übergabe aufgefasst werden, »nicht aber das Besitzkonstitut« (siehe `ABGB.Schenkung`, nicht modelliert). Der gelesene Rechtssatz des Landesgerichts für Zivilrechtssachen Wien RWZ0000236 zu Liegenschaften (kein Höchstgericht) und die Rechtssätze zu Leasing (RS0011217), Bankkonto (RS0011213) und Sicherungseigentum im Allgemeinen (RS0010391) sind nicht modelliert.
* **§ 429, OGH RS0011197** (`ECLI:AT:OGH0002:1988:RS0011197`, 8 Ob 670/87 u. a.; zuletzt 19. 3. 2013): »Ist die Versendung der Kaufsache vereinbart und über die Versendungsart nichts Näheres bestimmt, so kann angenommen werden, dass der Käufer mit verkehrsüblicher Übersendung (insbes durch Bahn oder Post) einverstanden ist.« **RS0011191** (`ECLI:AT:OGH0002:1971:RS0011191`, 7 Ob 108/71 u. a.; 21. 7. 1971): »Vereitelt der Übersender die tatsächliche Übergabe der von ihm abgesendeten Ware an den Empfänger nach Aufabe der Sendung durch 'Abfangen' und Zurückbehalten, macht er die in der Aufgabe der Sendung gelegene Traditionswirkung selbst wiederum zunichte.« **RS0011194** (`ECLI:AT:OGH0002:1957:RS0011194`, 1 Ob 131/57 u. a.; 27. 5. 1982): Die Verpflichtung, die Sache an einen anderen Ort zu übersenden, »und auch die Tragung der Kosten macht diesen anderen Ort nicht zum Erfüllungsort«. Die übrigen gelesenen Rechtssätze zu § 429 (RS0011193 Rücksendung, RS0010531 Schneeräumung, RS0011182 Besitzvermittlung, RS0038658 Holzverkauf) sind nicht modelliert.
* **§ 430, OGH RS0011215** (`ECLI:AT:OGH0002:1958:RS0011215`, 3 Ob 544/57 u. a.; zuletzt 30. 1. 2019): »Die Verpflichtung eines Verkäufers zur Zuhaltung eines Vertrages bleibt auch dann bestehen, wenn er die Sache in Verletzung der übernommenen Pflichten weiterveräußert hat. Auf diese verschuldete Unmöglichkeit der Leistung kann er sich jedenfalls so lange nicht berufen, als die Möglichkeit der Wiederbeschaffung gegeben und zumutbar ist.« **RS0011210** (`ECLI:AT:OGH0002:1973:RS0011210`, 5 Ob 205/73 u. a.; zuletzt 16. 12. 2025): Bei Doppelveräußerung und Doppelvermietung brauche sich der in seinen Rechten verletzte Vertragspartner bei einer »relativen, lediglich gegenüber bestimmten Personen wirkenden Leistungsunmöglichkeit« nicht auf den Schadenersatzanspruch nach § 920 ABGB verweisen zu lassen, »sondern er kann weiterhin Erfüllung verlangen«. **RS0110222** (`ECLI:AT:OGH0002:1998:RS0110222`, 10 Ob 134/98y u. a.; 25. 7. 2024): § 430 sei auf die Doppelvermietung anzuwenden; »Bei mehrfacher Inbestandgabe obsiegt grundsätzlich jener Bestandnehmer, dem entsprechend § 430 ABGB das Objekt zuerst übergeben wurde. Der Bestandgeber ist aber verpflichtet, auch dem Zweitmieter den bedungenen Gebrauch zu verschaffen: Der mit ihm geschlossene Bestandvertrag ist gleichfalls gültig.« **RS0005052** (`ECLI:AT:OGH0002:1969:RS0005052`, 8 Ob 189/69 u. a.; 15. 10. 1997): »Bei Doppelveräußerung einer beweglichen Sache kann der eine Prätendent die Übergabe der veräußerten Sache an den anderen durch Erwirkung einer einstweiligen Verfügung nicht verhindern.« Die gelesenen Rechtssätze zur Doppelveräußerung von Liegenschaften (RS0061713, RS0011209), zur Untervermietung (RS0015064) und zur Unmöglichkeit gegenüber dem Vormieter (RS0011259) sind nicht modelliert.

## Spannungen

### § 428: Das Besitzkonstitut genügt nicht als Erwerbsart für Sicherungseigentum, obwohl § 428 die Übergabe „durch Erklärung“ ohne Einschränkung nennt
**Art:** Einschränkung

**Wortlaut:** § 428 „Durch Erklärung wird die Sache übergeben, wenn der Veräußerer auf eine erweisliche Art seinen Willen an den Tag legt, daß er die Sache künftig im Nahmen des Uebernehmers inne habe; […]“ (`NOR12018155`). Der Wortlaut unterscheidet nicht nach dem Zweck der Übertragung.

**Rechtsprechung:** OGH RS0011202: »Das zur Übertragung des Eigentums (§ 428 ABGB), nicht aber zum Pfandrechtserwerb (§§ 451 f ABGB) ausreichende Besitzkonstitut ist keine taugliche Erwerbsart (modus) zur Begründung von Sicherungseigentum.«

**Modell:** `uebergabeDurchErklaerung` hat zwei Lesarten (`Lesart`): `wortlaut` (das Besitzkonstitut genügt immer) und `rechtsprechung` (nicht bei Sicherungseigentum, `Zweck.sicherung`). Beispiel und Beweis des Unterschieds: `lesarten_428_weichen_ab_gdw`, `beispiel_sicherungseigentum`. Die kurze Übergabe (traditio brevi manu) nennt RS0011202 nicht; das Modell lässt sie in beiden Lesarten genügen.

### § 430: Der Zweitkäufer behält den Erfüllungsanspruch, solange die Wiederbeschaffung möglich und zumutbar ist, obwohl § 430 dem „verletzten Theile“ nur die Haftung des Eigentümers zuspricht
**Art:** Ergänzung

**Wortlaut:** § 430 „[…] so gebührt sie derjenigen, welcher sie zuerst übergeben worden ist; doch hat der Eigenthümer dem verletzten Theile zu haften.“ (`NOR12018157`). Der Wortlaut nennt als Folge für den, dem die Sache nicht gebührt, nur die Haftung.

**Rechtsprechung:** OGH RS0011215: »Die Verpflichtung eines Verkäufers zur Zuhaltung eines Vertrages bleibt auch dann bestehen, wenn er die Sache in Verletzung der übernommenen Pflichten weiterveräußert hat. Auf diese verschuldete Unmöglichkeit der Leistung kann er sich jedenfalls so lange nicht berufen, als die Möglichkeit der Wiederbeschaffung gegeben und zumutbar ist.« Ebenso RS0110222 zur Doppelvermietung: »Der mit ihm geschlossene Bestandvertrag ist gleichfalls gültig.«

**Modell:** `erfuellungsanspruch430` hat zwei Lesarten (`Lesart430`): `nurHaftung` (nach dem Wortlaut allein bleibt dem Verletzten die Haftung; ob daneben ein Erfüllungsanspruch besteht, sagt § 430 nicht, die Lesart nimmt ihn nicht an) und `rechtsprechung` (der Erfüllungsanspruch bleibt, soweit die Wiederbeschaffung möglich und zumutbar ist, eine Wertung). Wem die Sache gehört, ändert das nicht (`gebuehrt430`). Beispiel: `beispiel_zweitkaeufer`, `lesarten_430_weichen_ab_gdw`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 423 sagt „von dem Eigenthümer“. RS0010874 lässt auch den Erwerb vom Nichtberechtigten mit Zustimmung des Berechtigten genügen; das Modell nimmt die Berechtigung als Tatsache (veraeussererBerechtigt: Eigentümer oder mit dessen Zustimmung handelnd). Den gutgläubigen Erwerb vom Nichtberechtigten regeln §§ 367, 368 (`ABGB.Eigentum`).
* § 424 zählt vier Titel auf („liegt in“). Ob die Aufzählung abschließend ist, sagt der Wortlaut nicht; RS0011107 nennt als Rechtsgrund »jedes den Rechtserwerb rechtsfertigende Rechtsverhältnis«. Das Modell trägt die vier Titel als Aufzählung (`Erwerbstitel`) und prüft nur, dass ein Titel vorliegt, nicht welcher.
* § 424 zum richterlichen Ausspruch: RS0011109 sieht im Teilungsurteil nur einen Titel zur Erwerbung des Alleineigentums, nicht schon den Erwerb. Das Modell verlangt immer auch die Übergabe (`mittelbareErwerbung`). Für Liegenschaften und Gesetz als Titel sagt RS0038590 das Gegenteil für bestimmte Gesetze (keine Übergabshandlung); das ist nicht modelliert.
* § 426 sagt „in der Regel“. RS0010152 lässt bei gemeinsamer Benützung im gemeinsamen Haushalt die einverständliche Erklärung genügen; das Modell führt diese Ausnahme nicht als eigene Übergabeart (Nicht modelliert) und kennt nur die gesetzlichen Arten §§ 427 bis 429.
* § 426 „körperliche Uebergabe von Hand zu Hand“ verlangt nach RS0011124 und RS0011141 eine dingliche Einigung und den fortwirkenden Traditionswillen; RS0011148 lässt auch die Zustimmung des abwesenden Übernehmers genügen. Das Modell führt die Einigung als Tatsache (`einigung`) und zählt die Übergabe von Hand zu Hand als Tatsache (`vonHandZuHand`), die Fälle nach RS0011148 nicht gesondert.
* § 427 verlangt, dass die Sache ihrer Beschaffenheit nach keine körperliche Übergabe zulässt. Ob eine Sache „zulässt“, ist eine Wertung; das Modell führt sie als `Wertung` (`koerperlichMoeglich`). Bei einem Kraftfahrzeug steht sie nach dem Wortlaut der Rechtssätze RS0011146 und RS0011135 fest (ein Kraftfahrzeug lässt körperliche Übergabe zu), die Übergabe durch Zeichen scheidet dann aus.
* § 427 „woraus jedermann deutlich erkennen kann“: Ob ein Merkmal für jedermann erkennbar ist, ist eine Wertung (`merkmalFuerJedermannErkennbar`). Beim Besitzkonstitut verlangt RS0011187 keine Erkennbarkeit für Dritte.
* § 428 „auf eine erweisliche Art“ meint nach RS0011187 keine besondere Förmlichkeit; das Modell führt die erweisliche Erklärung als Tatsache (`erklaerungErweislich`) und lässt die Erkennbarkeit für Dritte ohne Einfluss (`dritte_erkennbarkeit_ohne_einfluss`).
* § 428 und § 429 sagen nicht, ob die Übergabe in einem Zeitpunkt oder auf einen Stichtag zurückwirkend eintritt; das Modell prüft nur das Ob.
* § 429 Satz 1 „sofern die Art der Übersendung der getroffenen Vereinbarung, mangels einer solchen der Verkehrsübung entspricht“: Ist eine Vereinbarung getroffen, kommt es nur auf sie an; die Verkehrsübung entscheidet nur, wenn keine getroffen ist (`uebersendung_vereinbarung_geht_vor`). RS0011197 nimmt bei vereinbarter Versendung ohne nähere Bestimmung der Art das Einverständnis mit verkehrsüblicher Übersendung an.
* § 430 sagt „an Eine mit, an die Andere ohne Uebergabe“. Haben beide Käufer die Sache übergeben erhalten, sagt der Wortlaut dazu nichts; das Modell folgt dem Wortlaut „zuerst übergeben“ und nimmt den früher Übernehmenden (`gebuehrt430`). Dass der Verkäufer dann nach dem ersten Erwerb nicht mehr Eigentümer ist (§ 442, `ABGB.Eigentum`), ist der Grund dafür, nicht Teil des Modells. Bei beiden ohne Übergabe gebührt nach dem Wortlaut keinem die Sache.

## Befunde

* **Mittelbare Erwerbung (`mittelbareErwerbung`, `ohne_titel_nicht_mittelbar`, `herrenlose_sache_nicht_mittelbar`, `angefochtener_titel_kein_erwerb`):** Eine Sache mit Eigentümer wird mittelbar erworben, wenn der Berechtigte sie auf Grund eines Titels (§ 424) übergibt und der Titel nicht erfolgreich angefochten ist (RS0011105).
* **Körperliche Übergabe (`koerperlich_braucht_einigung`):** Von Hand zu Hand ohne Einigung über den Eigentumsübergang reicht nicht (RS0011124).
* **Zeichen (`zeichen_nur_wenn_koerperlich_unmoeglich`, `merkmal_braucht_erkennbarkeit`, `kfz_typenschein_nicht`):** Übergabe durch Zeichen scheidet bei einer Sache aus, die körperliche Übergabe zulässt (etwa ein Kraftfahrzeug); beim Merkmal kommt es auf die Erkennbarkeit für jedermann an.
* **Erklärung (`lesarten_428_weichen_ab_gdw`, `dritte_erkennbarkeit_ohne_einfluss`, `beispiel_sicherungseigentum`):** Besitzkonstitut und kurze Übergabe genügen als Übergabe durch Erklärung, das Besitzkonstitut nach RS0011202 nicht für Sicherungseigentum; die Erkennbarkeit für Dritte spielt keine Rolle.
* **Übersendung (`uebersendung_vereinbarung_geht_vor`, `uebersendung_ohne_vereinbarung_verkehrsuebung`, `uebersendung_ohne_willen_nicht`):** Mit der Aushändigung an den Betrauten ist übergeben, wenn der Übernehmer die Übersendung an einen anderen Ort als den Erfüllungsort gewollt hat und die Art der Vereinbarung, sonst der Verkehrsübung entspricht.
* **Doppelveräußerung (`frueher_uebergeben_gebuehrt`, `ohne_uebergabe_gebuehrt_nicht`, `gebuehrt430_vertauscht`, `gleichzeitig_unbestimmt`, `lesarten_430_weichen_ab_gdw`, `beispiel_zweitkaeufer`):** Die Sache gebührt dem, dem sie zuerst übergeben wurde; der Verletzte hat Anspruch auf Haftung, nach der Rechtsprechung daneben auf Erfüllung, solange die Wiederbeschaffung möglich und zumutbar ist.

**Annahmen:** Tatsachen (Übergabe, Erklärung, Einigung, Übersendung, Zeitpunkte) sind Pflichtfelder ohne Voreinstellung. Wertungen sind `Wertung` (`koerperlichMoeglich`, `merkmalFuerJedermannErkennbar`, die Wiederbeschaffung). Die Ergebnisse der Übergabe sind dreiwertig (`ja`, `nein`, `offen`); „nein“ heißt: die genannte Art ist nicht erfüllt, nicht dass keine andere Art erfüllt wäre.

## Nicht modelliert

Die Übergabe von Liegenschaften (§§ 431 ff, `ABGB.Kauf` und `GBG.Eintragung`), die Besitzanweisung (nur von RS0011143 und RS0011202 genannt), die Besitzauftragung, die Übergabe durch einverständliche Erklärung im gemeinsamen Haushalt (RS0010152), die Übergabe von Forderungen und Sparbüchern im Einzelnen (RS0011186, RS0011184), Streckengeschäft, die Rückwirkung von Zustimmung und Genehmigung, Schadenersatz wegen Doppelveräußerung (RS0011209 für Liegenschaften), der Zeitpunkt der Übergabe und der Gefahrübergang bei Übersendung (RS0038658), die Schenkung (§ 943, `ABGB.Schenkung`) und das Wertpapier- und Handelsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 423, 424, 426 bis 430 ABGB, OGH RS0011202, RS0011215, RS0110222, RS0011107, RS0011109 | `mittelbar_gdw`, `lesarten_428_weichen_ab_gdw`, `lesarten_430_weichen_ab_gdw`, `frueher_uebergeben_gebuehrt`, `ohne_uebergabe_gebuehrt_nicht`

namespace AustrianLawLean.ABGB.UebergabeArten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 423, 424: Mittelbare Erwerbung und Titel -/

/-- Titel der mittelbaren Erwerbung (§ 424): Vertrag, Verfügung auf den Todesfall, richterlicher Ausspruch, Anordnung des Gesetzes. -/
inductive Erwerbstitel where
  | vertrag
  | verfuegungAufDenTodesfall
  | richterlicherAusspruch
  | anordnungDesGesetzes
  deriving DecidableEq, Repr

/-- § 423 mit § 424: Wird die Sache mittelbar erworben? Sie hatte schon einen Eigentümer (`hatteEigentuemer`), der Veräußerer ist der Eigentümer oder handelt mit dessen Zustimmung (`veraeussererBerechtigt`, RS0010874), es gibt einen Titel (`titel`, `none`: keinen), der Titel ist nicht erfolgreich angefochten (`titelAngefochten`, RS0011105) und die Sache ist übergeben (`uebergeben`, siehe §§ 426 bis 429). -/
def mittelbareErwerbung (hatteEigentuemer veraeussererBerechtigt : Bool) (titel : Option Erwerbstitel)
    (titelAngefochten uebergeben : Bool) : Bool :=
  hatteEigentuemer && veraeussererBerechtigt && titel.isSome && !titelAngefochten && uebergeben

/-- **Befund (§ 424):** Ohne Titel gibt es keine mittelbare Erwerbung, auch bei Übergabe durch den Eigentümer. -/
theorem ohne_titel_nicht_mittelbar (h b a u : Bool) : mittelbareErwerbung h b none a u = false := by
  simp [mittelbareErwerbung]

/-- **Befund (§ 423 „die schon einen Eigenthümer haben“):** Eine herrenlose Sache wird nicht mittelbar erworben, welcher Titel auch vorliegt. -/
theorem herrenlose_sache_nicht_mittelbar (b : Bool) (t : Option Erwerbstitel) (a u : Bool) :
    mittelbareErwerbung false b t a u = false := by
  simp [mittelbareErwerbung]

/-- **Befund (RS0011105):** Ist der Titel erfolgreich angefochten, wird die Sache nicht mittelbar erworben; der Veräußerer hat sein Eigentum nicht verloren. -/
theorem angefochtener_titel_kein_erwerb (h b : Bool) (t : Option Erwerbstitel) (u : Bool) :
    mittelbareErwerbung h b t true u = false := by
  simp [mittelbareErwerbung]

/-- **Befund (§§ 423, 424):** Die mittelbare Erwerbung liegt genau dann vor, wenn alle fünf Voraussetzungen zusammentreffen. -/
theorem mittelbar_gdw (h b : Bool) (t : Option Erwerbstitel) (a u : Bool) :
    mittelbareErwerbung h b t a u = true ↔ (h = true ∧ b = true ∧ t.isSome = true ∧ a = false ∧ u = true) := by
  cases h <;> cases b <;> cases a <;> cases u <;> simp [mittelbareErwerbung]

/-! ## § 426: Körperliche Übergabe -/

/-- § 426 mit RS0011124: Körperliche Übergabe von Hand zu Hand auf Grund der Einigung über den Eigentumsübergang. -/
def koerperlicheUebergabe (vonHandZuHand einigung : Bool) : Bool := vonHandZuHand && einigung

/-- **Befund (RS0011124):** Die bloße Handlung von Hand zu Hand ohne Einigung über den Eigentumsübergang ist keine Übergabe im Sinn des § 426. -/
theorem koerperlich_braucht_einigung (v : Bool) : koerperlicheUebergabe v false = false := by
  simp [koerperlicheUebergabe]

/-! ## § 427: Übergabe durch Zeichen -/

/-- § 427: Übergabe durch Zeichen. Nur bei Sachen, die ihrer Beschaffenheit nach keine körperliche Übergabe zulassen (`koerperlichMoeglich`, Wertung), und entweder durch Übergabe der Urkunden oder Werkzeuge (`urkundenOderWerkzeuge`) oder durch ein Merkmal (`merkmalVerbunden`), aus dem jedermann deutlich erkennen kann, dass die Sache einem Anderen überlassen worden ist (`merkmalFuerJedermannErkennbar`, Wertung). -/
def uebergabeDurchZeichen (koerperlichMoeglich : Wertung) (urkundenOderWerkzeuge merkmalVerbunden : Bool)
    (merkmalFuerJedermannErkennbar : Wertung) : Wertung :=
  und (nicht koerperlichMoeglich)
    (oder (ofBool urkundenOderWerkzeuge) (und (ofBool merkmalVerbunden) merkmalFuerJedermannErkennbar))

/-- **Befund (§ 427 Satz 1, RS0011146, RS0011135):** Lässt die Sache körperliche Übergabe zu, scheidet die Übergabe durch Zeichen aus, welche Zeichen auch gesetzt werden. -/
theorem zeichen_nur_wenn_koerperlich_unmoeglich (u m : Bool) (e : Wertung) :
    uebergabeDurchZeichen ja u m e = nein := by
  cases u <;> cases m <;> cases e <;> rfl

/-- **Befund (§ 427 Merkmal):** Bei einem Merkmal kommt es auf die Erkennbarkeit für jedermann an: Steht sie fest, entscheidet sie, ist sie offen, bleibt das Ergebnis offen. -/
theorem merkmal_braucht_erkennbarkeit :
    uebergabeDurchZeichen nein false true ja = ja ∧ uebergabeDurchZeichen nein false true nein = nein ∧
    uebergabeDurchZeichen nein false true offen = offen := ⟨rfl, rfl, rfl⟩

/-- **Befund (RS0011146):** Ein Kraftfahrzeug lässt körperliche Übergabe zu: Die Übergabe des Typenscheines allein überträgt das Eigentum nicht. -/
theorem kfz_typenschein_nicht : uebergabeDurchZeichen ja true false nein = nein := rfl

/-- **Befund (§ 427 Satz 1, Urkunden):** Bei einer Sache, die keine körperliche Übergabe zulässt (etwa eine Forderung), genügt die Übergabe der Urkunden, auch ohne Merkmal. -/
theorem urkunden_genuegen_bei_forderung (m : Bool) (e : Wertung) :
    uebergabeDurchZeichen nein true m e = ja := by
  cases m <;> cases e <;> rfl

/-! ## § 428: Übergabe durch Erklärung -/

/-- Lesart zu § 428 (siehe Spannung im Dateikopf). -/
inductive Lesart where
  /-- Wortlaut: Das Besitzkonstitut genügt immer. -/
  | wortlaut
  /-- RS0011202: Das Besitzkonstitut genügt nicht als Erwerbsart für Sicherungseigentum. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Zweck der Eigentumsübertragung. -/
inductive Zweck where
  /-- Endgültige Übertragung (etwa Kauf). -/
  | endgueltig
  /-- Sicherungseigentum. -/
  | sicherung
  deriving DecidableEq, Repr

/-- § 428: Übergabe durch Erklärung. `erklaerungErweislich`: Der Veräußerer legt seinen Willen auf erweisliche Art an den Tag; `besitzkonstitut`: dass er die Sache künftig im Namen des Übernehmers innehat; `kurzeUebergabe`: dass der Übernehmer die Sache, die er bisher ohne dingliches Recht innehatte, künftig aus einem dinglichen Recht besitzen soll; `fuerDritteErkennbar`: Die Erklärung ist für Dritte erkennbar (ohne Einfluss, RS0011187). -/
def uebergabeDurchErklaerung (l : Lesart) (z : Zweck) (erklaerungErweislich besitzkonstitut kurzeUebergabe fuerDritteErkennbar : Bool) : Bool :=
  let konstitutGenuegt :=
    match l, z with
    | .rechtsprechung, .sicherung => false
    | _, _ => besitzkonstitut
  let _ := fuerDritteErkennbar
  erklaerungErweislich && (konstitutGenuegt || kurzeUebergabe)

/-- **Befund (RS0011187):** Ob die Erklärung für Dritte erkennbar ist, ändert das Ergebnis nie. -/
theorem dritte_erkennbarkeit_ohne_einfluss (l : Lesart) (z : Zweck) (e b k : Bool) :
    uebergabeDurchErklaerung l z e b k true = uebergabeDurchErklaerung l z e b k false := by
  simp [uebergabeDurchErklaerung]

/-- **Befund (Spannung zu § 428, RS0011202):** Die beiden Lesarten weichen genau dann ab, wenn Sicherungseigentum bestellt wird, die Erklärung erweislich ist, nur ein Besitzkonstitut vorliegt und keine kurze Übergabe. -/
theorem lesarten_428_weichen_ab_gdw (z : Zweck) (e b k d : Bool) :
    uebergabeDurchErklaerung .wortlaut z e b k d ≠ uebergabeDurchErklaerung .rechtsprechung z e b k d ↔
      (z = .sicherung ∧ e = true ∧ b = true ∧ k = false) := by
  cases z <;> cases e <;> cases b <;> cases k <;> simp [uebergabeDurchErklaerung]

/-- Nicht-Leerheit: Beim Kauf (endgültig) genügt das Besitzkonstitut in beiden Lesarten; beim Sicherungseigentum nur nach dem Wortlaut; die kurze Übergabe genügt immer; ohne erweisliche Erklärung nie. -/
theorem beispiel_sicherungseigentum :
    uebergabeDurchErklaerung .rechtsprechung .endgueltig true true false false = true ∧
    uebergabeDurchErklaerung .wortlaut .sicherung true true false false = true ∧
    uebergabeDurchErklaerung .rechtsprechung .sicherung true true false false = false ∧
    uebergabeDurchErklaerung .rechtsprechung .sicherung true false true false = true ∧
    uebergabeDurchErklaerung .wortlaut .endgueltig false true true true = false := by decide

/-! ## § 429: Übersendung -/

/-- § 429: Ist die Sache durch die Aushändigung an die mit der Übersendung betraute Person übergeben? `mitWillenDesUebernehmers`: Die Übersendung geschieht mit dessen Willen; `anderenOrt`: an einen anderen Ort als den Erfüllungsort; `ausgehaendigt`: Die Sache ist der betrauten Person ausgehändigt; `vereinbarung`: `none` wenn keine Vereinbarung über die Art der Übersendung getroffen ist, sonst `some b`, mit `b` = die Art entspricht der Vereinbarung; `entsprichtVerkehrsuebung`: die Art entspricht der Verkehrsübung. -/
def uebergabeDurchUebersendung (mitWillenDesUebernehmers anderenOrt ausgehaendigt : Bool) (vereinbarung : Option Bool)
    (entsprichtVerkehrsuebung : Bool) : Bool :=
  mitWillenDesUebernehmers && anderenOrt && ausgehaendigt &&
    (match vereinbarung with
     | some entspricht => entspricht
     | none => entsprichtVerkehrsuebung)

/-- **Befund (§ 429 „der getroffenen Vereinbarung“):** Ist eine Vereinbarung getroffen, entscheidet nur sie; die Verkehrsübung ist ohne Einfluss. -/
theorem uebersendung_vereinbarung_geht_vor (w o a : Bool) (b v v' : Bool) :
    uebergabeDurchUebersendung w o a (some b) v = uebergabeDurchUebersendung w o a (some b) v' := by
  simp [uebergabeDurchUebersendung]

/-- **Befund (§ 429 „mangels einer solchen der Verkehrsübung“):** Ohne Vereinbarung entscheidet die Verkehrsübung. -/
theorem uebersendung_ohne_vereinbarung_verkehrsuebung (v : Bool) :
    uebergabeDurchUebersendung true true true none v = v := by
  simp [uebergabeDurchUebersendung]

/-- **Befund (§ 429 „mit Willen des Übernehmers“):** Ohne den Willen des Übernehmers wird die Sache mit der Aushändigung an den Betrauten nicht übergeben. -/
theorem uebersendung_ohne_willen_nicht (o a : Bool) (g : Option Bool) (v : Bool) :
    uebergabeDurchUebersendung false o a g v = false := by
  simp [uebergabeDurchUebersendung]

/-- Nicht-Leerheit: übergeben bei übereinstimmender Vereinbarung und bei Verkehrsübung ohne Vereinbarung; nicht übergeben, wenn die Art der Vereinbarung widerspricht (obwohl verkehrsüblich), wenn die Sache nicht ausgehändigt ist oder wenn sie zum Erfüllungsort gesendet wird. -/
theorem beispiel_uebersendung :
    uebergabeDurchUebersendung true true true (some true) false = true ∧
    uebergabeDurchUebersendung true true true none true = true ∧
    uebergabeDurchUebersendung true true true (some false) true = false ∧
    uebergabeDurchUebersendung true true false none true = false ∧
    uebergabeDurchUebersendung true false true none true = false := by decide

/-! ## Zusammenfassung der Übergabearten -/

/-- Die Sachverhaltsangaben zur Übergabe einer beweglichen Sache (§§ 426 bis 429). -/
structure Uebergabe where
  /-- Die Sache wurde von Hand zu Hand gegeben und genommen (§ 426). -/
  vonHandZuHand : Bool
  /-- Einigung über den Eigentumsübergang (RS0011124). -/
  einigung : Bool
  /-- Lässt die Sache nach ihrer Beschaffenheit körperliche Übergabe zu (§ 427, Wertung). -/
  koerperlichMoeglich : Wertung
  /-- Urkunden oder Werkzeuge übergeben (§ 427). -/
  urkundenOderWerkzeuge : Bool
  /-- Ein Merkmal mit der Sache verbunden (§ 427). -/
  merkmalVerbunden : Bool
  /-- Das Merkmal ist für jedermann deutlich erkennbar (§ 427, Wertung). -/
  merkmalFuerJedermannErkennbar : Wertung
  /-- Erweisliche Erklärung des Veräußerers (§ 428). -/
  erklaerungErweislich : Bool
  /-- Besitzkonstitut (§ 428, erste Alternative). -/
  besitzkonstitut : Bool
  /-- Kurze Übergabe (§ 428, zweite Alternative). -/
  kurzeUebergabe : Bool
  /-- Erkennbarkeit der Erklärung für Dritte (ohne Einfluss). -/
  fuerDritteErkennbar : Bool
  /-- Übersendung mit Willen des Übernehmers (§ 429). -/
  mitWillenDesUebernehmers : Bool
  /-- An einen anderen Ort als den Erfüllungsort (§ 429). -/
  anderenOrt : Bool
  /-- Der betrauten Person ausgehändigt (§ 429). -/
  ausgehaendigt : Bool
  /-- Vereinbarung über die Art der Übersendung (§ 429). -/
  vereinbarung : Option Bool
  /-- Art entspricht der Verkehrsübung (§ 429). -/
  entsprichtVerkehrsuebung : Bool
  /-- Zweck der Übertragung (für die Lesart zu § 428). -/
  zweck : Zweck
  deriving DecidableEq, Repr

/-- Ist die bewegliche Sache auf irgendeine der Arten der §§ 426 bis 429 übergeben? -/
def uebergeben (l : Lesart) (f : Uebergabe) : Wertung :=
  oder (ofBool (koerperlicheUebergabe f.vonHandZuHand f.einigung))
    (oder (uebergabeDurchZeichen f.koerperlichMoeglich f.urkundenOderWerkzeuge f.merkmalVerbunden f.merkmalFuerJedermannErkennbar)
      (oder (ofBool (uebergabeDurchErklaerung l f.zweck f.erklaerungErweislich f.besitzkonstitut f.kurzeUebergabe f.fuerDritteErkennbar))
        (ofBool (uebergabeDurchUebersendung f.mitWillenDesUebernehmers f.anderenOrt f.ausgehaendigt f.vereinbarung f.entsprichtVerkehrsuebung))))

/-- **Befund (§§ 426 bis 429):** Eine körperliche Übergabe mit Einigung genügt immer, welche anderen Arten offen sind. -/
theorem koerperlich_genuegt (l : Lesart) (f : Uebergabe) (h1 : f.vonHandZuHand = true) (h2 : f.einigung = true) :
    uebergeben l f = ja := by
  simp [uebergeben, koerperlicheUebergabe, h1, h2, ofBool, Wertung.oder]

/-- Nicht-Leerheit: Ein Auto, von Hand zu Hand und mit Einigung übergeben, ist übergeben; eine Forderung durch Übergabe der Urkunde; ein Kauf mit Besitzkonstitut; Sicherungseigentum mit Besitzkonstitut nach der Rechtsprechung nicht; nichts davon: nein. -/
theorem beispiel_uebergeben :
    let nichts : Uebergabe :=
      { vonHandZuHand := false, einigung := false, koerperlichMoeglich := ja, urkundenOderWerkzeuge := false,
        merkmalVerbunden := false, merkmalFuerJedermannErkennbar := nein, erklaerungErweislich := false,
        besitzkonstitut := false, kurzeUebergabe := false, fuerDritteErkennbar := false, mitWillenDesUebernehmers := false,
        anderenOrt := false, ausgehaendigt := false, vereinbarung := none, entsprichtVerkehrsuebung := false,
        zweck := .endgueltig }
    uebergeben .wortlaut nichts = nein ∧
    uebergeben .wortlaut { nichts with vonHandZuHand := true, einigung := true } = ja ∧
    uebergeben .wortlaut { nichts with koerperlichMoeglich := nein, urkundenOderWerkzeuge := true } = ja ∧
    uebergeben .rechtsprechung { nichts with erklaerungErweislich := true, besitzkonstitut := true } = ja ∧
    uebergeben .rechtsprechung { nichts with erklaerungErweislich := true, besitzkonstitut := true, zweck := .sicherung } = nein ∧
    uebergeben .wortlaut { nichts with erklaerungErweislich := true, besitzkonstitut := true, zweck := .sicherung } = ja ∧
    uebergeben .wortlaut { nichts with mitWillenDesUebernehmers := true, anderenOrt := true, ausgehaendigt := true, entsprichtVerkehrsuebung := true } = ja ∧
    uebergeben .wortlaut { nichts with mitWillenDesUebernehmers := true, anderenOrt := true, ausgehaendigt := true } = nein ∧
    uebergeben .wortlaut { nichts with mitWillenDesUebernehmers := true, anderenOrt := true, ausgehaendigt := true, vereinbarung := some false, entsprichtVerkehrsuebung := true } = nein := by
  decide

/-! ## § 430: Veräußerung derselben beweglichen Sache an zwei Personen -/

/-- Wem gebührt die Sache nach § 430? -/
inductive Gebuehrt where
  /-- Dem ersten Käufer. -/
  | erster
  /-- Dem zweiten Käufer. -/
  | zweiter
  /-- Dem Wortlaut nach keinem von beiden bestimmt (beide ohne Übergabe, oder gleichzeitig übergeben). -/
  | keinemBestimmt
  deriving DecidableEq, Repr

/-- § 430: Wem gebührt die Sache, die an zwei Personen veräußert wurde? `uebergabeErster`, `uebergabeZweiter`: Zeitpunkt der Übergabe an den ersten bzw. zweiten Käufer (`none`: nicht übergeben). Wer sie zuerst übergeben erhalten hat, dem gebührt sie. -/
def gebuehrt430 (uebergabeErster uebergabeZweiter : Option Nat) : Gebuehrt :=
  match uebergabeErster, uebergabeZweiter with
  | some x, some y => if x < y then .erster else if y < x then .zweiter else .keinemBestimmt
  | some _, none => .erster
  | none, some _ => .zweiter
  | none, none => .keinemBestimmt

/-- **Befund (§ 430):** Wer die Sache zuerst übergeben erhalten hat, dem gebührt sie: ob der andere keine Übergabe hat oder eine spätere. -/
theorem frueher_uebergeben_gebuehrt (x y : Nat) (h : x < y) :
    gebuehrt430 (some x) (some y) = .erster ∧ gebuehrt430 (some x) none = .erster ∧
    gebuehrt430 (some y) (some x) = .zweiter ∧ gebuehrt430 none (some x) = .zweiter := by
  refine ⟨?_, rfl, ?_, rfl⟩
  · simp [gebuehrt430, h]
  · simp [gebuehrt430, h, Nat.not_lt.mpr (Nat.le_of_lt h)]

/-- **Befund (§ 430 „an Eine mit, an die Andere ohne Uebergabe“):** Ohne Übergabe an irgendeinen der beiden gebührt die Sache keinem. -/
theorem ohne_uebergabe_gebuehrt_nicht : gebuehrt430 none none = .keinemBestimmt := rfl

/-- **Befund (§ 430):** Die Regel ist symmetrisch: Vertauscht man die beiden Käufer, vertauscht sich das Ergebnis. -/
theorem gebuehrt430_vertauscht (a b : Option Nat) :
    gebuehrt430 b a = match gebuehrt430 a b with
      | .erster => .zweiter
      | .zweiter => .erster
      | .keinemBestimmt => .keinemBestimmt := by
  cases a with
  | none => cases b <;> rfl
  | some x =>
    cases b with
    | none => rfl
    | some y =>
      simp only [gebuehrt430]
      by_cases h1 : x < y
      · simp [h1, Nat.not_lt.mpr (Nat.le_of_lt h1)]
      · by_cases h2 : y < x
        · simp [h1, h2]
        · simp [h1, h2]

/-- **Befund (Grenze):** Bei gleichzeitiger Übergabe gebührt die Sache nach dem Wortlaut keinem von beiden bestimmt. -/
theorem gleichzeitig_unbestimmt (x : Nat) : gebuehrt430 (some x) (some x) = .keinemBestimmt := by
  simp [gebuehrt430]

/-- Lesarten zu den Folgen für den Verletzten (siehe Spannung im Dateikopf). -/
inductive Lesart430 where
  /-- Dem Verletzten bleibt nach dem Wortlaut nur die Haftung des Eigentümers; ein Erfüllungsanspruch wird nicht angenommen. -/
  | nurHaftung
  /-- RS0011215: Der Erfüllungsanspruch bleibt, solange die Wiederbeschaffung möglich und zumutbar ist. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 430 und RS0011215: Behält der Verletzte den Anspruch auf Erfüllung? `wiederbeschaffungMoeglichUndZumutbar`: Wertung. -/
def erfuellungsanspruch430 (l : Lesart430) (wiederbeschaffungMoeglichUndZumutbar : Wertung) : Wertung :=
  match l with
  | .nurHaftung => nein
  | .rechtsprechung => wiederbeschaffungMoeglichUndZumutbar

/-- **Befund (Spannung zu § 430, RS0011215):** Die beiden Lesarten weichen genau dann ab, wenn die Wiederbeschaffung nicht feststehend unmöglich oder unzumutbar ist. -/
theorem lesarten_430_weichen_ab_gdw (w : Wertung) :
    erfuellungsanspruch430 .nurHaftung w ≠ erfuellungsanspruch430 .rechtsprechung w ↔ w ≠ nein := by
  cases w <;> simp [erfuellungsanspruch430]

/-- Nicht-Leerheit: Dem Zweitkäufer gebührt die Sache nicht (Erstkäufer hat sie erhalten), den Erfüllungsanspruch behält er nach der Rechtsprechung, wenn die Wiederbeschaffung möglich und zumutbar ist, nicht, wenn sie es feststehend nicht ist; offen, wenn das offen ist. -/
theorem beispiel_zweitkaeufer :
    gebuehrt430 (some 10) none = .erster ∧
    erfuellungsanspruch430 .rechtsprechung ja = ja ∧ erfuellungsanspruch430 .rechtsprechung nein = nein ∧
    erfuellungsanspruch430 .rechtsprechung offen = offen ∧ erfuellungsanspruch430 .nurHaftung ja = nein := ⟨rfl, rfl, rfl, rfl, rfl⟩

end AustrianLawLean.ABGB.UebergabeArten
