import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KBGG.Kinderbetreuungsgeld

/-!
# Pauschales Kinderbetreuungsgeld als Konto: Anspruch, Beginn und Ende, Härtefälle (§§ 2, 2a, 3a, 4, 4a, 5c KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Kinderbetreuungsgeldgesetz (KBGG, Gesetzesnummer `20001474`):
§ 2 (`NOR40280960`, in Kraft vom 1. Juli 2026 bis 3. März 2028), § 2a (`NOR40213399`), § 3a (`NOR40254079`), § 4 (`NOR40182276`),
§ 4a (`NOR40182307`), § 5c (`NOR40182280`).

Zitate:
* **§ 2 KBGG:**
  * § 2 Abs 1 Satz 1: „Anspruch auf Kinderbetreuungsgeld hat ein Elternteil (Adoptivelternteil, Pflegeelternteil) für sein Kind (Adoptivkind, Pflegekind) bzw. eine Krisenpflegeperson für ein Krisenpflegekind, sofern“
  * § 2 Abs 1 Z 1: „für dieses Kind Anspruch auf Familienbeihilfe nach dem Familienlastenausgleichsgesetz 1967, BGBl. Nr. 376, besteht und Familienbeihilfe für dieses Kind tatsächlich bezogen wird oder für dieses Kind nur deswegen kein Anspruch besteht, weil Anspruch auf eine gleichartige Leistung aus einem Mitgliedstaat der Europäischen Union, des Europäischen Wirtschaftsraumes oder der Schweiz besteht und diese tatsächlich bezogen wird,“
  * § 2 Abs 1 Z 2: „der Elternteil mit diesem Kind im gemeinsamen Haushalt lebt,“
  * § 2 Abs 1 Z 3: „der Gesamtbetrag der maßgeblichen Einkünfte (§ 8 Abs. 1) des Elternteiles im Kalenderjahr den absoluten Grenzbetrag von 18 000 € oder den höheren individuellen Grenzbetrag nach § 8b nicht übersteigt,“
  * § 2 Abs 1 Z 4: „der Elternteil und das Kind den Mittelpunkt der Lebensinteressen im Bundesgebiet haben und“
  * § 2 Abs 1 Z 5 Satz 1: „der Elternteil und das Kind sich nach §§ 8 und 9 des Niederlassungs- und Aufenthaltsgesetzes (NAG), BGBl. I Nr. 100/2005, oder nach § 54 des Asylgesetzes 2005 (AsylG 2005), BGBl. I Nr. 100/2005 idF BGBl. I Nr. 87/2012, rechtmäßig in Österreich aufhalten, es sei denn, es handelt sich“
  * § 2 Abs 1 Z 5 lit a: „um österreichische Staatsbürger oder“
  * § 2 Abs 1 Z 5 lit b: „Personen, denen Asyl nach dem Asylgesetz 2005 (AsylG 2005), BGBl. I Nr. 100, gewährt wurde, oder“
  * § 2 Abs 1 Z 5 lit c: „Personen, denen der Status subsidiären Schutzes zuerkannt wurde, oder“
  * § 2 Abs 1 Z 5 lit d: „Personen, denen aufgrund der Vertriebenen-Verordnung (VertriebenenVO), BGBl. II Nr. 92/2022, in der Fassung der Verordnung BGBl. II Nr. 27/2023, ein vorübergehendes Aufenthaltsrecht zukommt.“
  * § 2 Abs 1 Schlussteil Satz 1: „Für nachgeborene Kinder wird das Kinderbetreuungsgeld rückwirkend gewährt.“
  * § 2 Abs 1 Schlussteil Satz 2: „Gleiches gilt für Adoptiv- und Pflegekinder, rückwirkend bis zur Begründung des Mittelpunktes der Lebensinteressen im Bundesgebiet durch den Elternteil und das Kind.“
  * § 2 Abs 1 Schlussteil Satz 3: „Als nachgeborene Kinder gelten jene Kinder, die nach dem Zeitpunkt der Erteilung des Aufenthaltstitels oder der Zuerkennung des Status des Asylberechtigten oder des subsidiär Schutzberechtigten an den zusammenführenden Fremden geboren werden.“
  * § 2 Abs 2: „Für ein Kind ist ein gleichzeitiger Bezug von Kinderbetreuungsgeld durch beide Elternteile ausgeschlossen.“
  * § 2 Abs 3: „In Zweifelsfällen hat das Vorrecht auf Kinderbetreuungsgeld derjenige Elternteil, der die Betreuung des Kindes, für das Kinderbetreuungsgeld bezogen wird, überwiegend durchführt.“
  * § 2 Abs 4: „Bei Mehrlingsgeburten gebührt Kinderbetreuungsgeld gemäß § 3a nur, wenn die Anspruchsvoraussetzungen nach diesem Bundesgesetz für jedes Mehrlingskind erfüllt sind.“
  * § 2 Abs 5 Satz 1: „Auf den Anspruch auf Kinderbetreuungsgeld kann verzichtet werden, wodurch sich der Anspruchszeitraum (§ 8) um den Zeitraum des Verzichts verkürzt.“
  * § 2 Abs 5 Satz 2: „Ein Verzicht ist nur für ganze Kalendermonate möglich.“
  * § 2 Abs 5 Satz 3: „Zeitpunkt und Dauer müssen im Vorhinein bekanntgegeben werden.“
  * § 2 Abs 5 Satz 4: „Der Verzicht kann widerrufen werden.“
  * § 2 Abs 5 Satz 5: „Ein Widerruf ist nur für ganze Kalendermonate und maximal für 182 Tage rückwirkend möglich.“
  * § 2 Abs 6 Satz 1: „Ein gemeinsamer Haushalt im Sinne dieses Gesetzes liegt nur dann vor, wenn der Elternteil und das Kind in einer dauerhaften (mindestens 91 Tage durchgehend) Wohn- und Wirtschaftsgemeinschaft an derselben Wohnadresse leben und beide an dieser Adresse auch hauptwohnsitzlich gemeldet sind.“
  * § 2 Abs 6 Satz 2: „Eine höchstens bis zu 14 Tage verspätet (§ 3 Abs. 1 MeldeG) erfolgte Hauptwohnsitzmeldung des Kindes an dieser Wohnadresse schadet nicht.“
  * § 2 Abs 6 Satz 3: „Der gemeinsame Haushalt gilt bei mehr als 91-tägiger tatsächlicher oder voraussichtlicher Dauer einer Abwesenheit des Elternteiles oder des Kindes als aufgelöst.“
  * § 2 Abs 6 Satz 4: „Bei einem 91 Tage übersteigenden Krankenhausaufenthalt des Kindes wird bei persönlicher Pflege und Betreuung des Kindes durch diesen Elternteil im Mindestausmaß von durchschnittlich zwei Stunden täglich ausnahmsweise der gemeinsame Haushalt des Kindes mit diesem Elternteil im Sinne dieses Absatzes angenommen.“
  * § 2 Abs 6 Satz 5: „Eine Krisenpflegeperson hat unabhängig davon, dass nie eine dauerhafte Wohn- und Wirtschaftsgemeinschaft mit dem Krisenpflegekind vorliegt, Anspruch auf Kinderbetreuungsgeld für dieses Krisenpflegekind, sofern sie es mindestens 91 Tage durchgehend in einer Wohn- und Wirtschaftsgemeinschaft betreut.“
  * § 2 Abs 7: „Bei getrennt lebenden Eltern muss der antragstellende Elternteil, der mit dem Kind im gemeinsamen Haushalt lebt, obsorgeberechtigt sein und die Anspruchsvoraussetzung nach Abs. 1 Z 1 in eigener Person erfüllen.“
  * § 2 Abs 8: „Als Tage im Sinne dieses Bundesgesetzes sind Kalendertage zu verstehen.“
  * § 2 Abs 9: „Auf Leistungen nach diesem Bundesgesetz ist § 26 Abs. 3 der Bundesabgabenordnung, BGBl. Nr. 194/1961, für Personen mit Dienstort im Ausland, die im Auftrag einer Gebietskörperschaft tätig werden, sowie für deren Ehegatten und Kinder anwendbar.“
* **§ 2a KBGG:**
  * § 2a Abs 1 Satz 1: „Krisenpflegepersonen im Sinne dieses Bundesgesetzes sind Personen, die im Auftrag des zuständigen Kinder- und Jugendhilfeträgers ausgebildet und von diesem mit der vorübergehenden Pflege und Erziehung eines Kindes für die Dauer der Gefährdungsabklärung betraut wurden.“
  * § 2a Abs 1 Satz 2: „Krisenpflegepersonen sind keine Pflegeeltern im Sinne dieses Gesetzes, die auf Pflegeeltern anzuwendenden Bestimmungen sind jedoch auf Krisenpflegepersonen sinngemäß anzuwenden, es sei denn, dieses Gesetz sieht abweichende Bestimmungen für Krisenpflegepersonen vor.“
  * § 2a Abs 2 Satz 1: „Krisenpflegekinder im Sinne dieses Bundesgesetzes sind Kinder, die aufgrund einer akut gefährdenden Lebenssituation kurzfristig von Krisenpflegepersonen betreut werden.“
  * § 2a Abs 2 Satz 2: „Krisenpflegekinder sind keine Pflegekinder im Sinne dieses Gesetzes, die auf Pflegekinder anzuwendenden Bestimmungen sind jedoch auf Krisenpflegekinder sinngemäß anzuwenden, es sei denn, dieses Gesetz sieht abweichende Bestimmungen für Krisenpflegekinder vor.“
* **§ 3a KBGG:**
  * § 3a Abs 1 Satz 1: „Bei Mehrlingsgeburten erhöht sich das Kinderbetreuungsgeld für das zweite und jedes weitere Kind um 50 % des Betrages gemäß § 3 Abs. 1.“
  * § 3a Abs 1 Satz 2: „Voraussetzung für den Anspruch auf den Erhöhungsbetrag ist, dass ein Anspruch auf Auszahlung des Kinderbetreuungsgeldes besteht.“
  * § 3a Abs 2: „Werden für das zweite oder weitere Mehrlingskind die in § 7 Abs. 2 vorgesehenen Eltern-Kind-Pass-Untersuchungen nicht bis zu den vorgesehenen Zeitpunkten nachgewiesen, so reduziert sich das Kinderbetreuungsgeld für jeden Elternteil um 650 Euro pro weiterem Mehrlingskind.“
* **§ 4 KBGG:**
  * § 4 Abs 1: „Das Kinderbetreuungsgeld gebührt auf Antrag, frühestens ab dem Tag der Geburt des Kindes, bei Adoptiv- und Pflegekindern frühestens ab dem Tag, ab dem das Kind in Pflege genommen wird.“
  * § 4 Abs 2: „Wird der Antrag erst später gestellt, so gebührt das Kinderbetreuungsgeld rückwirkend bis zum Höchstausmaß von 182 Tagen.“
* **§ 4a KBGG:**
  * § 4a Abs 1: „Der Anspruch auf Kinderbetreuungsgeld endet mit Ablauf des letzten Tages der beantragten Dauer, spätestens jedoch nach der in diesem Bundesgesetz festgelegten Höchstanspruchsdauer.“
  * § 4a Abs 2 Satz 1: „Der Bezug des Kinderbetreuungsgeldes kann durch Verzicht (§ 2 Abs. 5, § 24b Abs. 7) vorübergehend oder durch gesonderte Meldung vorzeitig beendet werden.“
  * § 4a Abs 2 Satz 2: „Im Fall der vorzeitigen Beendigung ist ein neuerlicher Bezug nur nach erneuter Antragstellung und nach Ablauf einer Frist von mindestens einem Kalendermonat möglich.“
  * § 4a Abs 2 Satz 3: „Der Beendigungszeitpunkt muss im Vorhinein bekanntgegeben werden.“
* **§ 5c KBGG:**
  * § 5c Abs 1 Satz 1: „Ist ein Elternteil aufgrund eines unabwendbaren und unvorhersehbaren Ereignisses, dessen Dauer den Wegfall des gemeinsamen Haushaltes mit dem Kind bewirkt, am Bezug des pauschalen Kinderbetreuungsgeldes für dieses Kind verhindert, so verlängert sich die Bezugsdauer des anderen Elternteiles im Zeitraum der Verhinderung auf Antrag um die Anzahl der Verhinderungstage, maximal aber um 91 Tage.“
  * § 5c Abs 1 Satz 2: „Ein unvorhersehbares und unabwendbares Ereignis im Sinne dieses Gesetzes liegt nur vor bei:“
  * § 5c Abs 1 Z 1: „Tod,“
  * § 5c Abs 1 Z 2: „Aufenthalt in einer Heil- und Pflegeanstalt,“
  * § 5c Abs 1 Z 3: „Gerichtlich oder behördlich festgestellter häuslicher Gewalt sowie Aufenthalt im Frauenhaus aufgrund häuslicher Gewalt,“
  * § 5c Abs 1 Z 4: „Verbüßung einer Freiheitsstrafe sowie bei einer anderweitigen auf gerichtlicher oder behördlicher Anordnung beruhenden Anhaltung.“
  * § 5c Abs 1 Schlussteil Satz 1: „Hat der verhinderte Elternteil bereits Kinderbetreuungsgeld für dieses Kind bezogen, so werden seine Bezugstage auf den Verlängerungszeitraum des anderen Elternteiles angerechnet.“
  * § 5c Abs 1 Schlussteil Satz 2: „Der andere Elternteil hat Beginn und (voraussichtliche) Dauer der Verhinderung des verhinderten Elternteiles bekannt zu geben und die anspruchsbegründenden Umstände nachzuweisen.“
  * § 5c Abs 1 Schlussteil Satz 3: „Die Verlängerung nach diesem Absatz endet bei vorzeitigem Ende der Verhinderung.“
  * § 5c Abs 1 Schlussteil Satz 4: „Der Wegfall des gemeinsamen Haushaltes mit dem Kind ist nur bei einer nicht bloß vorübergehenden Dauer des Ereignisses anzunehmen (§ 2 Abs. 6).“
  * § 5c Abs 1 Schlussteil Satz 5: „Dem Wegfall des gemeinsamen Haushaltes mit dem Kind gleichzustellen ist der Wegfall des gemeinsamen Haushaltes mit der mit diesem Kind schwangeren Frau.“
  * § 5c Abs 1 Schlussteil Satz 6: „Kein Anspruch auf Verlängerung besteht, sofern der nicht verhinderte Elternteil eine Ehe oder nicht-eheliche Lebensgemeinschaft mit einer anderen Person als der Kindesmutter oder dem Kindesvater eingeht.“
  * § 5c Abs 2 Satz 1: „Eine Verlängerung im Sinne des Abs. 1 erfolgt auch dann, wenn ein alleinstehender Elternteil (§ 11 Abs. 1) einen Antrag auf Festsetzung des Unterhaltes für das Kind, für das Kinderbetreuungsgeld bezogen wird, gestellt hat, jedoch noch kein tatsächlicher Unterhalt geleistet wird oder ein vom Gericht vorläufig zugesprochener Unterhalt 100 Euro nicht übersteigt, sofern während der letzten 121 Tage vor der Verlängerung sowie während der 91 Verlängerungstage das Einkommen des alleinstehenden Elternteiles im monatlichen Durchschnitt den Betrag von 1 400 Euro netto nicht übersteigt.“
  * § 5c Abs 2 Satz 2: „Ab einer dritten und weiteren im gemeinsamen Haushalt lebenden Person, für die aufgrund einer rechtlichen oder sittlichen Pflicht vom alleinstehenden Elternteil Unterhalt geleistet wird, erhöht sich dieser Betrag um jeweils 300 Euro monatlich.“
  * § 5c Abs 2 Satz 3: „Zum Einkommen zählen alle Einkünfte gemäß § 2 Abs. 3 EStG 1988, Leistungen aus der gesetzlichen und freiwilligen Pensionsversicherung, Leistungen aus der Arbeitslosenversicherung, dem Kinderbetreuungsgeldgesetz, die Familienbeihilfe, der Ehegattenunterhalt sowie einkommensähnliche bundes- oder landesgesetzlich geregelte Beihilfen und Zuschüsse (z. B. Mindestsicherung).“
  * § 5c Abs 2 Satz 4: „Die Einkommenssituation der letzten 121 Tage ist bereits zum Zeitpunkt der Antragstellung nachzuweisen, für den Verlängerungszeitraum ist die Glaubhaftmachung zum Zeitpunkt der Antragstellung vorläufig ausreichend.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zusammenhang mit dem älteren Modul `AustrianLawLean.KBGG.Kinderbetreuungsgeld`: Dort stehen § 2 Abs 1 Z 1 bis 3 als
`Voraussetzungen` und `pruefung` (mit Euro-Beträgen), die Tagesbeträge des Kontos und der Bezugsplan. Dieses Modul baut sie nicht um,
sondern ergänzt § 2 Abs 1 Z 4 und 5, den gemeinsamen Haushalt (§ 2 Abs 6), Vorrecht, Verzicht, Mehrlingsgeburten, Beginn und Ende
des Bezugs und die Verlängerung bei Verhinderung. Beträge rechnet dieses Modul in Cent. Die Einkünfte (§§ 8, 8b) stehen in
`AustrianLawLean.KBGG.MassgeblicheEinkuenfte`, der gleichzeitige Bezug (§ 5d) in `AustrianLawLean.KBGG.GleichzeitigerBezug`.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 2 (40 Treffer), § 2a (0 Treffer), § 3a (1 Treffer), § 4 (0 Treffer),
§ 4a (0 Treffer), § 5c (0 Treffer). Bei § 2 sind 30 Treffer nicht gelesen (mehr als zehn Treffer). Nicht abgefragt: VwGH und VfGH.
Rechtssätze im Wortlaut:
* § 2 Abs 6 Satz 2, OGH **RS0143802** (`ECLI:AT:OGH0002:2026:RS0143802`, 10ObS56/26x, 2026-08-25): »Die in § 2 Abs 6 Satz 2 KBGG normierte Toleranzfrist, der zufolge eine höchstens bis zu 14 Tage verspätet erfolgte Hauptwohnsitzmeldung des Kindes an der gemeinsamen Wohnadresse nicht schadet, ist analog auf verspätete Hauptwohnsitzmeldungen des bezugsberechtigten Elternteils an dieser Wohnadresse zu erstrecken.« Der Rechtssatz erstreckt die Toleranz auf die Meldung des Elternteils (Analogie, siehe Spannungen und `toleranzElternteil`).
* § 2 Abs 6 Satz 1, OGH **RS0132649** (`ECLI:AT:OGH0002:2016:RS0132649`, 10ObS144/15x, 2026-02-11): »kumulativ zum gemeinsamen Haushalt« Gelesen: bestätigt, dass die Hauptwohnsitzmeldung neben dem gemeinsamen Haushalt verlangt wird (`gemeinsamerHaushalt`, `meldung_fehlt_kein_haushalt`).
* § 2 Abs 6 Satz 1 und 3, OGH **RS0135415** (`ECLI:AT:OGH0002:2025:RS0135415`, 10ObS3/25a, 2025-04-24): »Betreut der Elternteil das Kind vorübergehend an einem anderen Ort als dem gemeinsamen Hauptwohnsitz, ohne dass die Ortsabwesenheit zur Änderung des Hauptwohnsitzes führt, „leben“ Elternteil und Kind (weiterhin) in einer Wohn-und Wirtschaftsgemeinschaft an der gemeinsamen Hauptwohnsitzadresse und erfüllen somit die Anspruchsvoraussetzung nach § 2 Abs 1 Z 2 und Abs 6 Satz 1 und 3 KBGG.« Gelesen: eine vorübergehende Betreuung an anderem Ort ohne Änderung des Hauptwohnsitzes lässt den Haushalt bestehen; im Modell bleibt `abwesenheitTage` auf die Abwesenheit im Sinn des Satzes 3 bezogen (`haushalt_vorgehende_betreuung_anderswo`).
* § 2 Abs 6 Satz 1, OGH **RS0132594** (`ECLI:AT:OGH0002:2019:RS0132594`, 10ObS17/19a, 2024-10-08): »Nach der systematischen Auslegung und der historischen Auslegung ist bei getrennt lebenden Elternteilen, die sich für die Inanspruchnahme der Bezugsvariante 12+2 entschieden haben, eine „dauerhafte“ Wohn- und Wirtschaftsgemeinschaft iSd § 2 Abs 6 KBGG an derselben Wohnadresse auch dann gegeben, wenn diese im Verlängerungszeitraum nur von zweimonatiger Dauer ist und das Kind anschließend wieder in d« Gelesen: bei getrennt lebenden Eltern kann eine zweimonatige Wohn- und Wirtschaftsgemeinschaft „dauerhaft“ sein; im Modell ist die Dauer als `durchgehendeTage` Eingabe, die Mindestdauer von 91 Tagen aus dem Wortlaut bleibt eine Prüfung des Wortlauts (siehe Befunde).
* § 3a, OGH **RS0119267** (`ECLI:AT:OGH0002:2004:RS0119267`, 10ObS110/04f, 2004-09-14): »Im Hinblick auf die (Nicht-)Berücksichtigung von Mehrlingsgeburten bestehen weder gegen § 2 Abs 6 KBGG idF BGBl I Nr 103/2001 noch gegen § 2 Abs 6 KBGG in Verbindung mit § 3a Abs 1 KBGG, jeweils idF BGBl I Nr58/2003, verfassungsrechtliche Bedenken.« Gelesen: betrifft die verfassungsrechtliche Zulässigkeit der Behandlung von Mehrlingsgeburten, keine Rechenregel.
Nicht übernommen, weil sie keine hier modellierte Regel betreffen: RS0008765 (Auslegung allgemein), RS0122905 und RS0122907
(Verordnung (EWG) Nr 1408/71, Familienleistung und Antikumulierung), RS0124063 (Gesamtbetrag der Einkünfte, siehe
`AustrianLawLean.KBGG.MassgeblicheEinkuenfte`), RS0132533 und RS0132596 (Meldefristen im Familienzeitbonusgesetz, nicht im KBGG).

## Spannungen

### Toleranz für verspätete Hauptwohnsitzmeldung: Wortlaut nennt nur das Kind, die Rechtsprechung erstreckt sie auf den Elternteil
**Art:** Analogie

**Wortlaut:** § 2 Abs 6 Satz 2 KBGG (NOR40280960): „Eine höchstens bis zu 14 Tage verspätet (§ 3 Abs. 1 MeldeG) erfolgte Hauptwohnsitzmeldung des Kindes an dieser Wohnadresse schadet nicht.“

**Rechtsprechung:** OGH 10ObS56/26x, 25. 8. 2026 (ECLI:AT:OGH0002:2026:RS0143802): »Die in § 2 Abs 6 Satz 2 KBGG normierte Toleranzfrist, der zufolge eine höchstens bis zu 14 Tage verspätet erfolgte Hauptwohnsitzmeldung des Kindes an der gemeinsamen Wohnadresse nicht schadet, ist analog auf verspätete Hauptwohnsitzmeldungen des bezugsberechtigten Elternteils an dieser Wohnadresse zu erstrecken.«

**Modell:** `toleranzElternteil` kennt beide Lesarten (`Auslegung.wortlaut`: keine Toleranz für den Elternteil, `Auslegung.rechtsprechung`: 14 Tage); `lesarten_verspaetung_elternteil` zeigt den Unterschied an einer Meldung, die 10 Tage zu spät war.

## Befunde

* **Gemeinsamer Haushalt (`gemeinsamerHaushalt`, `meldung_fehlt_kein_haushalt`, `haushalt_unter_91_tagen_nein`):** Feststehende Mängel
  (weniger als 91 Tage durchgehend, fehlende oder zu späte Hauptwohnsitzmeldung, aufgelöster Haushalt) schlagen die offene Wertung
  der Wirtschaftsgemeinschaft; sonst übernimmt das Ergebnis diese Wertung (`haushalt_ohne_mangel_wertung`).
* **Grenzfälle der 91 Tage (`haushalt_grenzfaelle_91`):** 91 Tage durchgehend genügen („mindestens 91“), 90 nicht; eine Abwesenheit
  von 91 Tagen löst den Haushalt nicht auf, eine von 92 Tagen schon („mehr als 91“); bei einem Krankenhausaufenthalt des Kindes
  bleibt er mit durchschnittlich 120 Minuten Pflege täglich bestehen, mit 119 nicht.
* **Zwei Lesarten der Meldetoleranz (`lesarten_verspaetung_elternteil`):** siehe Spannungen.
* **Vorrecht (`vorrecht_ueberwiegend`):** Wer die Betreuung überwiegend durchführt, hat das Vorrecht; bei gleicher Betreuung und
  ohne Zweifelsfall sagt Abs 3 nichts (`none`), nicht „erster Elternteil“.
* **Mehrlinge (`mehrlinge_erhoehung_beispiele`):** Der Erhöhungsbetrag ist 50 % des Tagesbetrags des Kontos je weiterem Kind
  (2 057 Cent bei 4 114 Cent), und er setzt den Anspruch auf Auszahlung voraus; der Abzug bei fehlendem Nachweis ist 650 Euro je
  weiterem Kind und Elternteil (`mehrlinge_abzug_beispiele`).
* **Beginn (`rueckwirkung_grenzfaelle`):** Ein Antrag am 182. Tag nach der Geburt erreicht noch den Geburtstag, einer am 183. nicht.
* **Verlängerung bei Verhinderung (`verlaengerung_gedeckelt_91`, `verlaengerung_neue_partnerschaft_keine`):** höchstens 91 Tage; eine
  neue Ehe oder Lebensgemeinschaft des nicht verhinderten Elternteils mit einer anderen Person als der Kindesmutter oder dem
  Kindesvater schließt sie aus; ein nicht in Satz 2 genanntes Ereignis begründet sie nicht.
* **Wortlautfragen ohne Rechtsprechung:** (a) Ob die rückwirkende Gewährung für nachgeborene Kinder (Schlussteil Satz 1) an die
  182 Tage des § 4 Abs 2 gebunden ist, sagt der Wortlaut nicht; `rueckwirkungsAnker` gibt nur den frühesten Tag, `fruehesterBeginn`
  die 182-Tage-Grenze des § 4 Abs 2. (b) Ob ab einer „dritten und weiteren“ Person im Haushalt (§ 5c Abs 2 Satz 2) der Elternteil
  mitzählt, sagt der Wortlaut nicht; `Zaehlweise` hält beide Zählungen auseinander (`zaehlweisen_unterscheiden_sich`). (c) Ob die
  beiden Einkommenszeiträume des § 5c Abs 2 Satz 1 jeweils für sich oder zusammen zu mitteln sind, sagt der Wortlaut nicht; das
  Modell prüft jeden Zeitraum für sich (strenger).
* **Anrechnung (`verlaengerung_anrechnung`):** Die Bezugstage des verhinderten Elternteils werden von den Verlängerungstagen
  abgezogen (so gelesen: Anrechnung auf den Verlängerungszeitraum).
* **Zum Mutationstest:** (a) Vertauscht man die Argumente einer Kleene-Verknüpfung `Wertung.und` (in `voraussetzungen` zweimal, in
  `getrenntLebenderAntrag`), ändert sich nichts, weil `und` kommutativ ist (`wertung_und_kommutativ`); diese Mutanten sind
  äquivalent und überleben zu Recht; der Satz `wertung_und_kommutativ` selbst hat keinen brechenden Mutanten, weil er eine
  Eigenschaft der Verknüpfung festhält und keine Definition dieses Moduls mutierbar ist. (b) `rueckwirkungsanker_beispiele` hat keinen brechenden Mutanten, weil `rueckwirkungsAnker`
  nur zwei Zweige hat, deren Vertauschung oder Angleichung das Beispiel selbst bricht und für die das Werkzeug keine
  typgültige Änderung erzeugt; das Beispiel prüft beide Zweige mit verschiedenen Werten und ist von Hand geprüft (Vertauschen
  und Angleichen der Zweige bricht den Satz).

**Annahmen:** (1) Tage sind Kalendertage (§ 2 Abs 8), als `Nat` gezählt; Tagesnummern sind Tage ab demselben Bezugstag. (2) „Im
Vorhinein“ (§ 2 Abs 5 Satz 3, § 4a Abs 2 Satz 3) heißt: Bekanntgabe an einem früheren Tag als der Beginn. (3) § 2 Abs 6 Satz 5
nennt keine Hauptwohnsitzmeldung; das Modell verlangt für die Krisenpflegeperson keine. (4) Der Tagesbetrag des Kontos ist der Wert
des älteren Moduls (41,14 Euro, Valorisierung 2026 bis 2028 ausgesetzt nach § 51 Abs 1). (5) Das Alter des Kindes im
Krankenhaus und ähnliche Einzelheiten sind Eingaben.

## Nicht modelliert

* @nicht-modelliert p2/abs8: Zählkonvention („Tage“ sind Kalendertage); alle Fristen und Dauern des Modells sind Kalendertage als
  natürliche Zahlen, eine eigene Prüfung gibt es dafür nicht.
* @nicht-modelliert p2/abs9: Verweis auf § 26 Abs 3 BAO (Wohnsitz und gewöhnlicher Aufenthalt bei Dienstort im Ausland); das Ergebnis
  dieser Fiktion geht als Eingabe (`Wertung`) in `Anspruchslage.lebensmittelpunktElternteil` ein, die BAO-Regel selbst steht nicht hier.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 2a, 3a, 4, 4a, 5c KBGG, OGH RS0143802, RS0132649, RS0135415, RS0132594, RS0119267 | `lesarten_verspaetung_elternteil`, `haushalt_grenzfaelle_91`, `voraussetzungen_je_mangel_nein`, `feststehend_schlaegt_offen`, `rueckwirkung_grenzfaelle`, `verlaengerung_gedeckelt_91`

namespace AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KBGG.Kinderbetreuungsgeld (kontoTagesbetrag365Cent)

/-! ## Anspruchsvoraussetzungen (§ 2 Abs 1) -/

/-- § 2 Abs 1 Z 1: Anspruch auf Familienbeihilfe besteht und sie wird tatsächlich bezogen, oder es besteht nur deswegen kein
    Anspruch, weil Anspruch auf eine gleichartige Leistung aus der EU, dem EWR oder der Schweiz besteht und diese tatsächlich
    bezogen wird.
    @key p2/abs1/z1 -/
def familienbeihilfeVoraussetzung (anspruch bezogen keinAnspruchNurWegenAuslandsleistung auslandsleistungBezogen : Bool) : Bool :=
  (anspruch && bezogen) || (keinAnspruchNurWegenAuslandsleistung && auslandsleistungBezogen)

/-- Befund (Z 1): Anspruch ohne tatsächlichen Bezug genügt nicht; die Auslandsleistung ersetzt die Familienbeihilfe nur, wenn sie
    tatsächlich bezogen wird. -/
theorem familienbeihilfe_beispiele :
    familienbeihilfeVoraussetzung true true false false = true ∧
    familienbeihilfeVoraussetzung true false false false = false ∧
    familienbeihilfeVoraussetzung false false true true = true ∧
    familienbeihilfeVoraussetzung false false true false = false ∧
    familienbeihilfeVoraussetzung false false false true = false := by decide

/-- Grenzbetrag in Cent nach § 2 Abs 1 Z 3: der absolute Grenzbetrag von 18 000 Euro (Wert im Gesetzestext). -/
def absoluterGrenzbetragCent : Nat := 1800000

/-- § 2 Abs 1 Z 3: Der Gesamtbetrag der maßgeblichen Einkünfte übersteigt im Kalenderjahr weder den absoluten Grenzbetrag noch den
    höheren individuellen Grenzbetrag nach § 8b nicht (`individuellCent`, 0 wenn keiner ermittelt ist).
    @key p2/abs1/z3 -/
def grenzbetragEingehalten (einkuenfteCent individuellCent : Nat) : Bool :=
  decide (einkuenfteCent ≤ max absoluterGrenzbetragCent individuellCent)

/-- Befund (Z 3): Grenzfälle beidseitig: 18 000 Euro genügen, 18 000,01 Euro nicht; der höhere individuelle Grenzbetrag löst ab. -/
theorem grenzbetrag_grenzfaelle :
    grenzbetragEingehalten 1800000 0 = true ∧ grenzbetragEingehalten 1800001 0 = false ∧
    grenzbetragEingehalten 1800001 1900000 = true ∧ grenzbetragEingehalten 1900001 1900000 = false ∧
    grenzbetragEingehalten 1800000 100 = true := by decide

/-- Aufenthaltsstatus von Elternteil oder Kind für § 2 Abs 1 Z 5. -/
inductive Aufenthalt where
  /-- Z 5 lit a: österreichischer Staatsbürger. @key p2/abs1/z5/lita -/
  | staatsbuerger
  /-- Z 5 lit b: Asyl nach dem Asylgesetz 2005 gewährt. @key p2/abs1/z5/litb -/
  | asylberechtigt
  /-- Z 5 lit c: Status des subsidiär Schutzberechtigten. @key p2/abs1/z5/litc -/
  | subsidiaerSchutz
  /-- Z 5 lit d: vorübergehendes Aufenthaltsrecht nach der Vertriebenen-Verordnung. @key p2/abs1/z5/litd -/
  | vertriebeneNachVO
  /-- Z 5 Satz 1: rechtmäßiger Aufenthalt nach §§ 8 und 9 NAG oder § 54 AsylG 2005. -/
  | rechtmaessigNachNAGOderAsylG
  /-- kein rechtmäßiger Aufenthalt und keiner der Ausnahmefälle. -/
  | nichtRechtmaessig
  /-- Der Status ist nicht geklärt. -/
  | unklar
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 5: rechtmäßiger Aufenthalt, es sei denn, es handelt sich um die Personen der lit a bis d (für sie ist der
    Aufenthalt nicht zu prüfen).
    @key p2/abs1/z5/satz1 -/
def aufenthaltGenuegt : Aufenthalt → Wertung
  | .staatsbuerger => .ja
  | .asylberechtigt => .ja
  | .subsidiaerSchutz => .ja
  | .vertriebeneNachVO => .ja
  | .rechtmaessigNachNAGOderAsylG => .ja
  | .nichtRechtmaessig => .nein
  | .unklar => .offen

/-- Befund (Z 5): Jeder Status hat seinen Ausgang; „unklar“ bleibt offen und ist nicht „nein“. -/
theorem aufenthalt_beispiele :
    aufenthaltGenuegt .staatsbuerger = .ja ∧ aufenthaltGenuegt .asylberechtigt = .ja ∧
    aufenthaltGenuegt .subsidiaerSchutz = .ja ∧ aufenthaltGenuegt .vertriebeneNachVO = .ja ∧
    aufenthaltGenuegt .rechtmaessigNachNAGOderAsylG = .ja ∧ aufenthaltGenuegt .nichtRechtmaessig = .nein ∧
    aufenthaltGenuegt .unklar = .offen := by decide

/-! ## Gemeinsamer Haushalt (§ 2 Abs 6) -/

/-- Welcher Lesart der Meldetoleranz wird gefolgt? -/
inductive Auslegung where
  /-- Nur der Wortlaut des Satzes 2: Toleranz nur für die Meldung des Kindes. -/
  | wortlaut
  /-- OGH RS0143802: Toleranz analog auch für die Meldung des Elternteils. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 2 Abs 6 Satz 2: Toleranz für die verspätete Hauptwohnsitzmeldung des Kindes in Tagen.
    @key p2/abs6/satz2 -/
def toleranzKind : Nat := 14

/-- Toleranz für die verspätete Hauptwohnsitzmeldung des Elternteils: nach dem Wortlaut keine, nach OGH RS0143802 14 Tage. -/
def toleranzElternteil : Auslegung → Nat
  | .wortlaut => 0
  | .rechtsprechung => 14

/-- Eine Lage zum gemeinsamen Haushalt von Elternteil und Kind. -/
structure Haushalt where
  /-- Tage, die beide durchgehend an derselben Wohnadresse leben. -/
  durchgehendeTage : Nat
  /-- Wohn- und Wirtschaftsgemeinschaft (unbestimmter Begriff, Wertung). -/
  wirtschaftsgemeinschaft : Wertung
  /-- Hauptwohnsitzmeldung des Elternteils an der Adresse: `none` nicht gemeldet, `some v` mit `v` Tagen Verspätung (0 rechtzeitig). -/
  elternteilMeldung : Option Nat
  /-- Hauptwohnsitzmeldung des Kindes (ebenso). -/
  kindMeldung : Option Nat
  /-- Dauer einer Abwesenheit von Elternteil oder Kind in Tagen (tatsächlich oder voraussichtlich). -/
  abwesenheitTage : Nat
  /-- Die Abwesenheit ist ein Krankenhausaufenthalt des Kindes. -/
  abwesenheitIstKrankenhausDesKindes : Bool
  /-- Persönliche Pflege und Betreuung des Kindes durch den Elternteil, durchschnittlich in Minuten täglich. -/
  pflegeMinutenImSchnitt : Nat
  deriving DecidableEq, Repr

/-- Genügt eine Hauptwohnsitzmeldung? Nicht gemeldet genügt nie; sonst zählt die Verspätung bis zur Toleranz. -/
def meldungGenuegt (toleranz : Nat) : Option Nat → Bool
  | none => false
  | some verspaetung => decide (verspaetung ≤ toleranz)

/-- § 2 Abs 6 Satz 3 und 4: Der Haushalt gilt bei mehr als 91 Tagen Abwesenheit als aufgelöst, außer bei einem Krankenhausaufenthalt
    des Kindes mit persönlicher Pflege von durchschnittlich mindestens zwei Stunden (120 Minuten) täglich.
    @key p2/abs6/satz3
    @key p2/abs6/satz4 -/
def haushaltAufgeloest (h : Haushalt) : Bool :=
  decide (91 < h.abwesenheitTage) &&
    !(h.abwesenheitIstKrankenhausDesKindes && decide (120 ≤ h.pflegeMinutenImSchnitt))

/-- § 2 Abs 6 Satz 1 und 2: gemeinsamer Haushalt. Feststehende Mängel (unter 91 Tage durchgehend, fehlende oder zu späte
    Hauptwohnsitzmeldung von Elternteil oder Kind, aufgelöster Haushalt) schlagen die offene Wertung der Wirtschaftsgemeinschaft.
    @key p2/abs1/z2
    @key p2/abs6/satz1 -/
def gemeinsamerHaushalt (a : Auslegung) (h : Haushalt) : Wertung :=
  if decide (h.durchgehendeTage < 91) || !meldungGenuegt toleranzKind h.kindMeldung ||
      !meldungGenuegt (toleranzElternteil a) h.elternteilMeldung || haushaltAufgeloest h then
    .nein
  else h.wirtschaftsgemeinschaft

/-- Muster: ein unauffälliger Haushalt (100 Tage, beide rechtzeitig gemeldet, keine Abwesenheit). -/
def musterHaushalt : Haushalt :=
  ⟨100, .ja, some 0, some 0, 0, false, 0⟩

/-- Muster: 92 Tage Abwesenheit wegen eines Krankenhausaufenthalts des Kindes. -/
def musterKrankenhaus : Haushalt :=
  ⟨100, .ja, some 0, some 0, 92, true, 0⟩

/-- Befund: Ohne Mangel übernimmt das Ergebnis die Wertung der Wirtschaftsgemeinschaft (ja, nein und offen bleiben erhalten). -/
theorem haushalt_ohne_mangel_wertung (a : Auslegung) :
    gemeinsamerHaushalt a musterHaushalt = .ja ∧
    gemeinsamerHaushalt a { musterHaushalt with wirtschaftsgemeinschaft := .nein } = .nein ∧
    gemeinsamerHaushalt a { musterHaushalt with wirtschaftsgemeinschaft := .offen } = .offen := by
  cases a <;> decide

/-- Befund: Weniger als 91 Tage durchgehend heißt nein, auch bei offener Wirtschaftsgemeinschaft (feststehend schlägt offen). -/
theorem haushalt_unter_91_tagen_nein (a : Auslegung) (w : Wertung) :
    gemeinsamerHaushalt a { musterHaushalt with durchgehendeTage := 90, wirtschaftsgemeinschaft := w } = .nein := by
  cases a <;> cases w <;> decide

/-- Befund: Fehlt die Hauptwohnsitzmeldung des Kindes oder des Elternteils, gibt es keinen gemeinsamen Haushalt, auch wenn die
    Wirtschaftsgemeinschaft offen ist. -/
theorem meldung_fehlt_kein_haushalt (a : Auslegung) :
    gemeinsamerHaushalt a { musterHaushalt with kindMeldung := none, wirtschaftsgemeinschaft := .offen } = .nein ∧
    gemeinsamerHaushalt a { musterHaushalt with elternteilMeldung := none, wirtschaftsgemeinschaft := .offen } = .nein := by
  cases a <;> decide

/-- Befund: Grenzfälle der 91 Tage und der Pflege im Krankenhaus. -/
theorem haushalt_grenzfaelle_91 (a : Auslegung) :
    gemeinsamerHaushalt a { musterHaushalt with durchgehendeTage := 91 } = .ja ∧
    gemeinsamerHaushalt a { musterHaushalt with durchgehendeTage := 90 } = .nein ∧
    gemeinsamerHaushalt a { musterHaushalt with abwesenheitTage := 91 } = .ja ∧
    gemeinsamerHaushalt a { musterHaushalt with abwesenheitTage := 92 } = .nein ∧
    gemeinsamerHaushalt a { musterKrankenhaus with pflegeMinutenImSchnitt := 120 } = .ja ∧
    gemeinsamerHaushalt a { musterKrankenhaus with pflegeMinutenImSchnitt := 119 } = .nein ∧
    gemeinsamerHaushalt a { musterHaushalt with abwesenheitTage := 92, pflegeMinutenImSchnitt := 300 } = .nein := by
  cases a <;> decide

/-- Befund: Die Meldung des Kindes darf 14 Tage, nicht 15 Tage zu spät sein. -/
theorem meldung_kind_toleranz (a : Auslegung) :
    gemeinsamerHaushalt a { musterHaushalt with kindMeldung := some 14 } = .ja ∧
    gemeinsamerHaushalt a { musterHaushalt with kindMeldung := some 15 } = .nein := by
  cases a <;> decide

/-- Befund (Spannung): Eine um 10 Tage verspätete Hauptwohnsitzmeldung des Elternteils schadet nach dem Wortlaut, nach OGH
    RS0143802 nicht; die Grenze der Rechtsprechung liegt bei 14 Tagen. -/
theorem lesarten_verspaetung_elternteil :
    gemeinsamerHaushalt .wortlaut { musterHaushalt with elternteilMeldung := some 10 } = .nein ∧
    gemeinsamerHaushalt .rechtsprechung { musterHaushalt with elternteilMeldung := some 10 } = .ja ∧
    gemeinsamerHaushalt .rechtsprechung { musterHaushalt with elternteilMeldung := some 14 } = .ja ∧
    gemeinsamerHaushalt .rechtsprechung { musterHaushalt with elternteilMeldung := some 15 } = .nein ∧
    gemeinsamerHaushalt .wortlaut { musterHaushalt with elternteilMeldung := some 0 } = .ja ∧
    gemeinsamerHaushalt .wortlaut { musterHaushalt with elternteilMeldung := some 1 } = .nein := by decide

/-- Befund (OGH RS0135415): Betreut der Elternteil das Kind vorübergehend anderswo, ohne dass der Hauptwohnsitz wechselt, bleibt
    es bei den Eingaben des Haushalts: Ist die Abwesenheit nicht länger als 91 Tage, löst sie den Haushalt nicht auf. -/
theorem haushalt_vorgehende_betreuung_anderswo (a : Auslegung) :
    haushaltAufgeloest { musterHaushalt with abwesenheitTage := 60 } = false ∧
    gemeinsamerHaushalt a { musterHaushalt with abwesenheitTage := 60 } = .ja := by
  cases a <;> decide

/-- § 2 Abs 6 Satz 5: Eine Krisenpflegeperson hat Anspruch für das Krisenpflegekind, wenn sie es mindestens 91 Tage durchgehend in
    Wohn- und Wirtschaftsgemeinschaft betreut, auch ohne dauerhafte Gemeinschaft. Die Hauptwohnsitzmeldung nennt Satz 5 nicht.
    @key p2/abs6/satz5 -/
def krisenpflegeHaushalt (betreuteTageDurchgehend : Nat) (wirtschaftsgemeinschaft : Wertung) : Wertung :=
  if decide (betreuteTageDurchgehend < 91) then .nein else wirtschaftsgemeinschaft

/-- Befund: 91 Tage genügen, 90 nicht; die Wertung der Wirtschaftsgemeinschaft bleibt erhalten. -/
theorem krisenpflege_grenzfaelle :
    krisenpflegeHaushalt 91 .ja = .ja ∧ krisenpflegeHaushalt 90 .ja = .nein ∧ krisenpflegeHaushalt 91 .offen = .offen ∧
    krisenpflegeHaushalt 90 .offen = .nein ∧ krisenpflegeHaushalt 91 .nein = .nein := by decide

/-! ## Gesamtprüfung der Voraussetzungen (§ 2 Abs 1) -/

/-- Die Voraussetzungen des § 2 Abs 1 für ein Kind und einen Elternteil. -/
structure Anspruchslage where
  /-- Z 1: Ergebnis von `familienbeihilfeVoraussetzung`. -/
  familienbeihilfe : Bool
  /-- Z 2: Ergebnis von `gemeinsamerHaushalt` (oder `krisenpflegeHaushalt`). -/
  haushalt : Wertung
  /-- Z 3: Gesamtbetrag der maßgeblichen Einkünfte im Kalenderjahr in Cent. -/
  einkuenfteCent : Nat
  /-- Z 3: individueller Grenzbetrag nach § 8b in Cent (0 wenn keiner ermittelt ist). -/
  individuellerGrenzbetragCent : Nat
  /-- Z 4: Mittelpunkt der Lebensinteressen des Elternteils im Bundesgebiet. -/
  lebensmittelpunktElternteil : Wertung
  /-- Z 4: Mittelpunkt der Lebensinteressen des Kindes im Bundesgebiet. -/
  lebensmittelpunktKind : Wertung
  /-- Z 5: Aufenthalt des Elternteils. -/
  aufenthaltElternteil : Aufenthalt
  /-- Z 5: Aufenthalt des Kindes. -/
  aufenthaltKind : Aufenthalt
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Satz 1 bis Z 5: Anspruch hat ein Elternteil (Adoptiv-, Pflegeelternteil) für sein Kind, bei einer Krisenpflegeperson
    für ein Krisenpflegekind, sofern alle Voraussetzungen zusammen erfüllt sind. Ein feststehendes „nein“ schlägt jede offene
    Wertung (Kleene-Verknüpfung; die Reihenfolge der Verknüpfung ist gleichgültig).
    @key p2/abs1/satz1
    @key p2/abs1/z4 -/
def voraussetzungen (l : Anspruchslage) : Wertung :=
  Wertung.und (Wertung.ofBool l.familienbeihilfe)
    (Wertung.und (Wertung.ofBool (grenzbetragEingehalten l.einkuenfteCent l.individuellerGrenzbetragCent))
      (Wertung.und l.haushalt
        (Wertung.und (Wertung.und l.lebensmittelpunktElternteil l.lebensmittelpunktKind)
          (Wertung.und (aufenthaltGenuegt l.aufenthaltElternteil) (aufenthaltGenuegt l.aufenthaltKind)))))

/-- Muster: alle Voraussetzungen erfüllt. -/
def musterLage : Anspruchslage :=
  ⟨true, .ja, 500000, 0, .ja, .ja, .staatsbuerger, .staatsbuerger⟩

/-- Befund: Die Muster-Lage erfüllt alles; jede einzelne Voraussetzung, die fehlt, macht das Ergebnis zu „nein“. -/
theorem voraussetzungen_je_mangel_nein :
    voraussetzungen musterLage = .ja ∧
    voraussetzungen { musterLage with familienbeihilfe := false } = .nein ∧
    voraussetzungen { musterLage with haushalt := .nein } = .nein ∧
    voraussetzungen { musterLage with einkuenfteCent := 1800001 } = .nein ∧
    voraussetzungen { musterLage with lebensmittelpunktElternteil := .nein } = .nein ∧
    voraussetzungen { musterLage with lebensmittelpunktKind := .nein } = .nein ∧
    voraussetzungen { musterLage with aufenthaltElternteil := .nichtRechtmaessig } = .nein ∧
    voraussetzungen { musterLage with aufenthaltKind := .nichtRechtmaessig } = .nein := by decide

/-- Befund: Eine einzelne offene Voraussetzung macht das Ergebnis offen. -/
theorem voraussetzungen_je_offen :
    voraussetzungen { musterLage with haushalt := .offen } = .offen ∧
    voraussetzungen { musterLage with lebensmittelpunktElternteil := .offen } = .offen ∧
    voraussetzungen { musterLage with lebensmittelpunktKind := .offen } = .offen ∧
    voraussetzungen { musterLage with aufenthaltElternteil := .unklar } = .offen ∧
    voraussetzungen { musterLage with aufenthaltKind := .unklar } = .offen := by decide

/-- Befund (feststehend schlägt offen): Fehlt die Familienbeihilfe, ist das Ergebnis „nein“, wie offen auch alles andere ist. -/
theorem feststehend_schlaegt_offen (l : Anspruchslage) (h : l.familienbeihilfe = false) :
    voraussetzungen l = .nein := by
  simp [voraussetzungen, h, Wertung.ofBool, Wertung.und]

/-- Befund: Ein Einkommen über der Grenze schlägt ebenfalls jede offene Wertung. -/
theorem einkommen_zu_hoch_schlaegt_offen (l : Anspruchslage) (h : grenzbetragEingehalten l.einkuenfteCent l.individuellerGrenzbetragCent = false) :
    voraussetzungen l = .nein := by
  cases hf : l.familienbeihilfe <;> simp [voraussetzungen, h, hf, Wertung.ofBool, Wertung.und]

/-! ## Gleichzeitiger Bezug und Vorrecht (§ 2 Abs 2 und 3) -/

/-- § 2 Abs 2: Ein gleichzeitiger Bezug durch beide Elternteile ist ausgeschlossen: Überschneiden sich die Bezugstage
    (`ueberschneidungTage`), ist der Bezug ausgeschlossen. Die Ausnahme des § 5d steht in `AustrianLawLean.KBGG.GleichzeitigerBezug`.
    @key p2/abs2 -/
def gleichzeitigerBezugAusgeschlossen (ueberschneidungTage : Nat) : Bool := decide (0 < ueberschneidungTage)

/-- Befund: Ein Tag Überschneidung genügt für den Ausschluss, keine Überschneidung nicht. -/
theorem gleichzeitig_grenzfall :
    gleichzeitigerBezugAusgeschlossen 0 = false ∧ gleichzeitigerBezugAusgeschlossen 1 = true := by decide

/-- Die beiden Elternteile. -/
inductive Elternteil where
  | erster
  | zweiter
  deriving DecidableEq, Repr

/-- § 2 Abs 3: In Zweifelsfällen hat das Vorrecht, wer die Betreuung überwiegend durchführt. Bei gleicher Betreuung oder ohne
    Zweifelsfall entscheidet Abs 3 nicht (`none`).
    @key p2/abs3 -/
def vorrecht (zweifelsfall : Bool) (betreuung1 betreuung2 : Nat) : Option Elternteil :=
  if !zweifelsfall then none
  else if betreuung2 < betreuung1 then some .erster
  else if betreuung1 < betreuung2 then some .zweiter
  else none

/-- Befund: Wer mehr betreut, hat das Vorrecht; Gleichstand und fehlender Zweifelsfall geben keines. -/
theorem vorrecht_ueberwiegend :
    vorrecht true 60 40 = some .erster ∧ vorrecht true 40 60 = some .zweiter ∧ vorrecht true 50 50 = none ∧
    vorrecht false 60 40 = none ∧ vorrecht true 51 50 = some .erster ∧ vorrecht true 50 51 = some .zweiter := by decide

/-! ## Rückwirkung, Verzicht, getrennt lebende Eltern (§ 2 Abs 1 Schlussteil, Abs 4, 5, 7) -/

/-- § 2 Abs 1 Schlussteil Satz 3: Nachgeboren ist ein Kind, das nach dem Zeitpunkt der Erteilung des Aufenthaltstitels oder der
    Zuerkennung des Status an den zusammenführenden Fremden geboren wird. Am selben Tag entscheidet der Wortlaut nicht (offen).
    @key p2/abs1/s1/satz3 -/
def nachgeboren (titelTag geburtTag : Nat) : Wertung :=
  if titelTag < geburtTag then .ja else if geburtTag < titelTag then .nein else .offen

/-- Befund: Geburt nach dem Titel ja, davor nein, am selben Tag offen. -/
theorem nachgeboren_grenzfaelle :
    nachgeboren 100 101 = .ja ∧ nachgeboren 100 99 = .nein ∧ nachgeboren 100 100 = .offen := by decide

/-- Art des Kindes für die rückwirkende Gewährung. -/
inductive KindArt where
  /-- nachgeborenes Kind (Schlussteil Satz 1). -/
  | nachgeboren
  /-- Adoptiv- oder Pflegekind (Schlussteil Satz 2). -/
  | adoptivOderPflege
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Schlussteil Satz 1 und 2: Frühester Tag der rückwirkenden Gewährung: bei nachgeborenen Kindern der Geburtstag, bei
    Adoptiv- und Pflegekindern der Tag, an dem der Elternteil und das Kind den Mittelpunkt der Lebensinteressen im Bundesgebiet
    begründet haben. Das Verhältnis zur Grenze von 182 Tagen (§ 4 Abs 2) sagt der Wortlaut nicht.
    @key p2/abs1/s1/satz1
    @key p2/abs1/s1/satz2 -/
def rueckwirkungsAnker (art : KindArt) (geburtTag mittelpunktBegruendetTag : Nat) : Nat :=
  match art with
  | .nachgeboren => geburtTag
  | .adoptivOderPflege => mittelpunktBegruendetTag

/-- Befund: Die beiden Arten verankern an verschiedenen Tagen. -/
theorem rueckwirkungsanker_beispiele :
    rueckwirkungsAnker .nachgeboren 10 50 = 10 ∧ rueckwirkungsAnker .adoptivOderPflege 10 50 = 50 := by decide

/-- § 2 Abs 4: Bei Mehrlingsgeburten gebührt das Kinderbetreuungsgeld nach § 3a nur, wenn die Anspruchsvoraussetzungen für jedes
    Mehrlingskind erfüllt sind (mindestens zwei Kinder).
    @key p2/abs4 -/
def mehrlingsanspruch (voraussetzungenJeKind : List Bool) : Bool :=
  decide (2 ≤ voraussetzungenJeKind.length) && voraussetzungenJeKind.all id

/-- Befund: Ein Kind ohne erfüllte Voraussetzungen sperrt den Mehrlingsanspruch; ein einzelnes Kind ist kein Mehrling. -/
theorem mehrlingsanspruch_beispiele :
    mehrlingsanspruch [true, true] = true ∧ mehrlingsanspruch [true, false] = false ∧
    mehrlingsanspruch [true, true, true] = true ∧ mehrlingsanspruch [true, true, false] = false ∧
    mehrlingsanspruch [true] = false ∧ mehrlingsanspruch [] = false := by decide

/-- § 2 Abs 5 Satz 1 und 4: Der Anspruchszeitraum verkürzt sich um den Zeitraum des Verzichts (gerechnet in Tagen). Ein Widerruf
    des Verzichts stellt die Tage wieder her; das Ergebnis ist nie größer als der Zeitraum selbst.
    @key p2/abs5/satz1 -/
def anspruchszeitraumNachVerzicht (anspruchszeitraumTage verzichtTage : Nat) : Nat := anspruchszeitraumTage - verzichtTage

/-- § 2 Abs 5 Satz 2 und 3: Ein Verzicht ist nur für ganze Kalendermonate möglich, Zeitpunkt und Dauer müssen im Vorhinein
    bekanntgegeben werden (Bekanntgabe vor dem Beginn des Verzichts).
    @key p2/abs5/satz2
    @key p2/abs5/satz3 -/
def verzichtZulaessig (ganzeKalendermonate : Bool) (bekanntgabeTag verzichtBeginnTag : Nat) : Bool :=
  ganzeKalendermonate && decide (bekanntgabeTag < verzichtBeginnTag)

/-- § 2 Abs 5 Satz 4 und 5: Der Verzicht kann widerrufen werden, nur für ganze Kalendermonate und höchstens 182 Tage rückwirkend.
    @key p2/abs5/satz4
    @key p2/abs5/satz5 -/
def widerrufZulaessig (ganzeKalendermonate : Bool) (rueckwirkendTage : Nat) : Bool :=
  ganzeKalendermonate && decide (rueckwirkendTage ≤ 182)

/-- Befund: Grenzfälle von Verzicht und Widerruf: Bekanntgabe am Beginntag ist nicht „im Vorhinein“, 182 Tage rückwirkend gehen,
    183 nicht. -/
theorem verzicht_widerruf_grenzfaelle :
    anspruchszeitraumNachVerzicht 365 90 = 275 ∧ anspruchszeitraumNachVerzicht 30 90 = 0 ∧
    verzichtZulaessig true 9 10 = true ∧ verzichtZulaessig true 10 10 = false ∧ verzichtZulaessig false 9 10 = false ∧
    widerrufZulaessig true 182 = true ∧ widerrufZulaessig true 183 = false ∧ widerrufZulaessig false 10 = false := by decide

/-- § 2 Abs 7: Bei getrennt lebenden Eltern muss der antragstellende Elternteil, der mit dem Kind im gemeinsamen Haushalt lebt,
    obsorgeberechtigt sein und die Familienbeihilfe-Voraussetzung (Abs 1 Z 1) in eigener Person erfüllen.
    @key p2/abs7 -/
def getrenntLebenderAntrag (obsorgeberechtigt familienbeihilfeInEigenerPerson : Bool) (haushalt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool obsorgeberechtigt) (Wertung.und (Wertung.ofBool familienbeihilfeInEigenerPerson) haushalt)

/-- Befund: Fehlende Obsorge oder fehlende eigene Familienbeihilfe sind ein „nein“, auch bei offenem Haushalt. -/
theorem getrennt_lebend_beispiele :
    getrenntLebenderAntrag true true .ja = .ja ∧ getrenntLebenderAntrag false true .offen = .nein ∧
    getrenntLebenderAntrag true false .offen = .nein ∧ getrenntLebenderAntrag true true .offen = .offen ∧
    getrenntLebenderAntrag true true .nein = .nein := by decide

/-! ## Krisenpflege (§ 2a) -/

/-- Rolle einer anspruchsberechtigten Person. -/
inductive Rolle where
  | elternteil
  | pflegeelternteil
  | krisenpflegeperson
  deriving DecidableEq, Repr

/-- § 2a Abs 1 Satz 1: Krisenpflegeperson ist, wer im Auftrag des Kinder- und Jugendhilfeträgers ausgebildet und von ihm mit der
    vorübergehenden Pflege und Erziehung eines Kindes für die Dauer der Gefährdungsabklärung betraut wurde.
    @key p2a/abs1/satz1 -/
def istKrisenpflegeperson (ausgebildetImAuftrag betrautFuerGefaehrdungsabklaerung : Bool) : Bool :=
  ausgebildetImAuftrag && betrautFuerGefaehrdungsabklaerung

/-- § 2a Abs 2 Satz 1: Krisenpflegekind ist ein Kind, das wegen einer akut gefährdenden Lebenssituation kurzfristig von
    Krisenpflegepersonen betreut wird.
    @key p2a/abs2/satz1 -/
def istKrisenpflegekind (akutGefaehrdendeLage kurzfristigBetreut : Bool) : Bool :=
  akutGefaehrdendeLage && kurzfristigBetreut

/-- § 2a Abs 1 Satz 2 und Abs 2 Satz 2: Krisenpflegepersonen (und -kinder) sind keine Pflegeeltern (-kinder), die Bestimmungen
    für Pflegeeltern (-kinder) gelten aber sinngemäß, außer das Gesetz weicht ab. Welche Regeln gelten (`Rolle`)?
    @key p2a/abs1/satz2
    @key p2a/abs2/satz2 -/
def massgeblicheRegeln (r : Rolle) (abweichendeBestimmung : Bool) : Rolle :=
  match r with
  | .krisenpflegeperson => if abweichendeBestimmung then .krisenpflegeperson else .pflegeelternteil
  | .pflegeelternteil => .pflegeelternteil
  | .elternteil => .elternteil

/-- Befund: Ohne abweichende Bestimmung gelten für die Krisenpflegeperson die Pflegeeltern-Regeln, mit ihr die eigene; sie ist aber
    nie selbst Pflegeelternteil (die Rolle bleibt verschieden). -/
theorem krisenpflege_sinngemaess :
    massgeblicheRegeln .krisenpflegeperson false = .pflegeelternteil ∧
    massgeblicheRegeln .krisenpflegeperson true = .krisenpflegeperson ∧
    massgeblicheRegeln .pflegeelternteil true = .pflegeelternteil ∧
    massgeblicheRegeln .elternteil false = .elternteil ∧
    Rolle.krisenpflegeperson ≠ Rolle.pflegeelternteil ∧
    istKrisenpflegeperson true true = true ∧ istKrisenpflegeperson true false = false ∧
    istKrisenpflegeperson false true = false ∧ istKrisenpflegekind true true = true ∧
    istKrisenpflegekind true false = false ∧ istKrisenpflegekind false true = false := by decide

/-! ## Mehrlingsgeburten (§ 3a) -/

/-- § 3a Abs 1 Satz 1: Erhöhungsbetrag je weiterem Mehrlingskind: 50 % des Tagesbetrags nach § 3 Abs 1 (Cent täglich).
    @key p3a/abs1/satz1 -/
def mehrlingsZuschlagTaeglichCent (basisTagesbetragCent : Nat) : Nat := basisTagesbetragCent * 50 / 100

/-- § 3a Abs 1 Satz 1 und 2: Tagesbetrag bei `anzahlKinder` Mehrlingen: Der Betrag nach § 3 Abs 1 und je weiterem Kind der
    Erhöhungsbetrag, wenn Anspruch auf Auszahlung besteht (sonst gibt es den Erhöhungsbetrag nicht).
    @key p3a/abs1/satz2 -/
def mehrlingsTagesbetragCent (basisTagesbetragCent anzahlKinder : Nat) (anspruchAufAuszahlung : Bool) : Nat :=
  basisTagesbetragCent +
    (if anspruchAufAuszahlung then (anzahlKinder - 1) * mehrlingsZuschlagTaeglichCent basisTagesbetragCent else 0)

/-- § 3a Abs 2: Werden die Eltern-Kind-Pass-Untersuchungen für das zweite oder ein weiteres Mehrlingskind nicht rechtzeitig
    nachgewiesen, verringert sich das Kinderbetreuungsgeld für jeden Elternteil um 650 Euro je weiterem Mehrlingskind (Cent;
    `nachgewiesenJeWeiteresKind` hat je weiterem Kind den Wert, ob der Nachweis erbracht ist).
    @key p3a/abs2 -/
def mehrlingAbzugCent (nachgewiesenJeWeiteresKind : List Bool) : Nat :=
  65000 * (nachgewiesenJeWeiteresKind.filter (fun b => !b)).length

/-- Befund: Bei Zwillingen und Drillingen: 4 114 plus 2 057 je weiterem Kind; ohne Anspruch auf Auszahlung kein Erhöhungsbetrag;
    ein Einzelkind bekommt keinen. -/
theorem mehrlinge_erhoehung_beispiele :
    mehrlingsZuschlagTaeglichCent kontoTagesbetrag365Cent = 2057 ∧
    mehrlingsTagesbetragCent kontoTagesbetrag365Cent 2 true = 6171 ∧
    mehrlingsTagesbetragCent kontoTagesbetrag365Cent 3 true = 8228 ∧
    mehrlingsTagesbetragCent kontoTagesbetrag365Cent 2 false = 4114 ∧
    mehrlingsTagesbetragCent kontoTagesbetrag365Cent 1 true = 4114 := by decide

/-- Befund: Der Abzug beträgt 650 Euro je weiterem Kind ohne Nachweis, nichts bei vollständigem Nachweis. -/
theorem mehrlinge_abzug_beispiele :
    mehrlingAbzugCent [true] = 0 ∧ mehrlingAbzugCent [false] = 65000 ∧ mehrlingAbzugCent [false, false] = 130000 ∧
    mehrlingAbzugCent [true, false] = 65000 ∧ mehrlingAbzugCent [] = 0 := by decide

/-! ## Beginn und Ende des Bezugs (§§ 4, 4a) -/

/-- Höchstausmaß der rückwirkenden Gewährung nach § 4 Abs 2 in Tagen. -/
def rueckwirkungHoechstTage : Nat := 182

/-- § 4 Abs 1 und 2: Frühester Beginn (Tag, gezählt ab dem Geburtstag oder dem Tag der Pflegeaufnahme als Tag 0) bei einem
    Antrag am Tag `antragTag`: höchstens 182 Tage rückwirkend, nie vor dem Tag 0.
    @key p4/abs1
    @key p4/abs2 -/
def fruehesterBeginn (antragTag : Nat) : Nat := antragTag - rueckwirkungHoechstTage

/-- Ist ein Bezugsbeginn am Tag `beginnTag` bei einem Antrag am Tag `antragTag` möglich? Weder vor dem frühesten Beginn noch
    (bei Beginn nach dem Antrag, in der Zukunft) ausgeschlossen. -/
def bezugsbeginnMoeglich (antragTag beginnTag : Nat) : Bool := decide (fruehesterBeginn antragTag ≤ beginnTag)

/-- Befund: Ein Antrag am 182. Tag erreicht den Geburtstag, einer am 183. Tag nicht. -/
theorem rueckwirkung_grenzfaelle :
    fruehesterBeginn 182 = 0 ∧ fruehesterBeginn 183 = 1 ∧ bezugsbeginnMoeglich 182 0 = true ∧
    bezugsbeginnMoeglich 183 0 = false ∧ bezugsbeginnMoeglich 183 1 = true ∧ fruehesterBeginn 0 = 0 ∧
    bezugsbeginnMoeglich 10 20 = true := by decide

/-- § 4a Abs 1: Der Anspruch endet mit Ablauf des letzten Tages der beantragten Dauer, spätestens nach der Höchstanspruchsdauer
    (beides in Tagen).
    @key p4a/abs1 -/
def anspruchsDauer (beantragteDauer hoechstdauer : Nat) : Nat := min beantragteDauer hoechstdauer

/-- Befund: Die Dauer ist nie größer als die beantragte und nie größer als die Höchstdauer. -/
theorem anspruchsdauer_begrenzt (b h : Nat) : anspruchsDauer b h ≤ b ∧ anspruchsDauer b h ≤ h := by
  unfold anspruchsDauer; omega

/-- Befund: Grenzfälle. -/
theorem anspruchsdauer_beispiele :
    anspruchsDauer 400 365 = 365 ∧ anspruchsDauer 300 365 = 300 ∧ anspruchsDauer 365 365 = 365 := by decide

/-- § 4a Abs 2 Satz 2: Nach einer vorzeitigen Beendigung ist ein neuerlicher Bezug nur nach erneuter Antragstellung und nach
    Ablauf einer Frist von mindestens einem Kalendermonat möglich (`monateSeitBeendigung`: volle Kalendermonate).
    @key p4a/abs2/satz2 -/
def neuerlicherBezugMoeglich (neuerAntrag : Bool) (monateSeitBeendigung : Nat) : Bool :=
  neuerAntrag && decide (1 ≤ monateSeitBeendigung)

/-- § 4a Abs 2 Satz 1 und 3: Die vorzeitige Beendigung geschieht durch gesonderte Meldung; der Beendigungszeitpunkt muss im
    Vorhinein bekanntgegeben werden (Bekanntgabe vor dem Beendigungstag). Die Rechtsfolge einer verspäteten Bekanntgabe nennt das
    Gesetz nicht; das Modell gibt nur an, ob die Anforderung erfüllt ist.
    @key p4a/abs2/satz1
    @key p4a/abs2/satz3 -/
def beendigungBekanntgabeImVorhinein (bekanntgabeTag beendigungTag : Nat) : Bool := decide (bekanntgabeTag < beendigungTag)

/-- Befund: Ohne neuen Antrag oder vor Ablauf eines Kalendermonats kein neuerlicher Bezug; am selben Tag ist die Bekanntgabe nicht
    „im Vorhinein“. -/
theorem vorzeitige_beendigung_beispiele :
    neuerlicherBezugMoeglich true 1 = true ∧ neuerlicherBezugMoeglich true 0 = false ∧
    neuerlicherBezugMoeglich false 5 = false ∧ beendigungBekanntgabeImVorhinein 9 10 = true ∧
    beendigungBekanntgabeImVorhinein 10 10 = false ∧ beendigungBekanntgabeImVorhinein 11 10 = false := by decide

/-! ## Verlängerung bei Verhinderung (§ 5c) -/

/-- Ereignisse, die eine Verlängerung nach § 5c Abs 1 Satz 2 begründen können („nur bei“: abschließende Aufzählung). -/
inductive Ereignis where
  /-- Z 1: Tod. @key p5c/abs1/z1 -/
  | tod
  /-- Z 2: Aufenthalt in einer Heil- und Pflegeanstalt. @key p5c/abs1/z2 -/
  | aufenthaltHeilUndPflegeanstalt
  /-- Z 3: gerichtlich oder behördlich festgestellte häusliche Gewalt. @key p5c/abs1/z3 -/
  | haeuslicheGewaltFestgestellt
  /-- Z 3: Aufenthalt im Frauenhaus aufgrund häuslicher Gewalt. -/
  | aufenthaltFrauenhaus
  /-- Z 4: Verbüßung einer Freiheitsstrafe. @key p5c/abs1/z4 -/
  | freiheitsstrafe
  /-- Z 4: anderweitige Anhaltung auf gerichtliche oder behördliche Anordnung. -/
  | anhaltungAufAnordnung
  /-- jedes andere Ereignis. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 5c Abs 1 Satz 2: Ein unvorhersehbares und unabwendbares Ereignis liegt nur bei den vier Fallgruppen vor.
    @key p5c/abs1/satz2 -/
def ereignisAnerkannt : Ereignis → Bool
  | .sonstiges => false
  | _ => true

/-- Eine Verhinderung eines Elternteils. -/
structure Verhinderung where
  /-- Das Ereignis. -/
  ereignis : Ereignis
  /-- Wegfall des gemeinsamen Haushalts mit dem Kind (nur bei nicht bloß vorübergehender Dauer; dem Wegfall des Haushalts mit
      der schwangeren Frau gleichgestellt), eine Wertung. -/
  haushaltWegfall : Wertung
  /-- Tatsächliche Dauer der Verhinderung in Tagen (bei vorzeitigem Ende nur bis dahin). -/
  verhinderungstage : Nat
  /-- Tage, die der verhinderte Elternteil schon Kinderbetreuungsgeld für dieses Kind bezogen hat. -/
  bereitsBezogeneTage : Nat
  /-- Der andere Elternteil hat die Verlängerung beantragt, Beginn und Dauer bekanntgegeben und die Umstände nachgewiesen. -/
  antragMitNachweis : Bool
  /-- Der nicht verhinderte Elternteil geht eine Ehe oder Lebensgemeinschaft mit einer anderen Person als der Kindesmutter oder
      dem Kindesvater ein. -/
  neuePartnerschaft : Bool
  deriving DecidableEq, Repr

/-- Höchstdauer der Verlängerung nach § 5c Abs 1 Satz 1 in Tagen. -/
def verlaengerungHoechstTage : Nat := 91

/-- § 5c Abs 1: Verlängerung der Bezugsdauer des anderen Elternteils um die Verhinderungstage, höchstens 91, abzüglich der
    angerechneten Bezugstage des verhinderten Elternteils; keine Verlängerung bei einem nicht genannten Ereignis, fehlendem Antrag
    mit Nachweis oder neuer Partnerschaft. `none`: offen, weil der Wegfall des Haushalts nicht entschieden ist.
    @key p5c/abs1/satz1
    @key p5c/abs1/s1/satz1
    @key p5c/abs1/s1/satz2
    @key p5c/abs1/s1/satz3
    @key p5c/abs1/s1/satz4
    @key p5c/abs1/s1/satz5
    @key p5c/abs1/s1/satz6 -/
def verlaengerungTage (v : Verhinderung) : Option Nat :=
  if !ereignisAnerkannt v.ereignis || !v.antragMitNachweis || v.neuePartnerschaft then some 0
  else match v.haushaltWegfall with
    | .nein => some 0
    | .offen => none
    | .ja => some (min v.verhinderungstage verlaengerungHoechstTage - v.bereitsBezogeneTage)

/-- Muster: ein Todesfall mit 200 Verhinderungstagen, Wegfall des Haushalts, Antrag, keine Anrechnung, keine Partnerschaft. -/
def musterVerhinderung : Verhinderung :=
  ⟨.tod, .ja, 200, 0, true, false⟩

/-- Befund (Deckel): Die Verlängerung beträgt höchstens 91 Tage; 91 Verhinderungstage geben 91, 90 geben 90, 200 geben 91. -/
theorem verlaengerung_gedeckelt_91 :
    verlaengerungTage musterVerhinderung = some 91 ∧
    verlaengerungTage { musterVerhinderung with verhinderungstage := 91 } = some 91 ∧
    verlaengerungTage { musterVerhinderung with verhinderungstage := 90 } = some 90 ∧
    verlaengerungTage { musterVerhinderung with verhinderungstage := 0 } = some 0 := by decide

/-- Befund (Anrechnung): Hat der verhinderte Elternteil schon 30 Tage bezogen, sind es 61 Verlängerungstage. -/
theorem verlaengerung_anrechnung :
    verlaengerungTage { musterVerhinderung with bereitsBezogeneTage := 30 } = some 61 ∧
    verlaengerungTage { musterVerhinderung with bereitsBezogeneTage := 91 } = some 0 ∧
    verlaengerungTage { musterVerhinderung with bereitsBezogeneTage := 200 } = some 0 := by decide

/-- Befund: Eine neue Partnerschaft des nicht verhinderten Elternteils, ein nicht genanntes Ereignis oder ein fehlender Antrag
    schließen die Verlängerung aus; Wegfall des Haushalts „nein“ ebenso, „offen“ lässt sie offen. -/
theorem verlaengerung_neue_partnerschaft_keine :
    verlaengerungTage { musterVerhinderung with neuePartnerschaft := true } = some 0 ∧
    verlaengerungTage { musterVerhinderung with ereignis := .sonstiges } = some 0 ∧
    verlaengerungTage { musterVerhinderung with antragMitNachweis := false } = some 0 ∧
    verlaengerungTage { musterVerhinderung with haushaltWegfall := .nein } = some 0 ∧
    verlaengerungTage { musterVerhinderung with haushaltWegfall := .offen } = none ∧
    verlaengerungTage { musterVerhinderung with ereignis := .sonstiges, haushaltWegfall := .offen } = some 0 := by decide

/-- Befund: Alle genannten Ereignisse sind anerkannt, jedes andere nicht. -/
theorem ereignisse_anerkannt :
    ereignisAnerkannt .tod = true ∧ ereignisAnerkannt .aufenthaltHeilUndPflegeanstalt = true ∧
    ereignisAnerkannt .haeuslicheGewaltFestgestellt = true ∧ ereignisAnerkannt .aufenthaltFrauenhaus = true ∧
    ereignisAnerkannt .freiheitsstrafe = true ∧ ereignisAnerkannt .anhaltungAufAnordnung = true ∧
    ereignisAnerkannt .sonstiges = false := by decide

/-- Bestandteile des Einkommens nach § 5c Abs 2 Satz 3 in Cent. -/
structure Einkommen where
  /-- Einkünfte gemäß § 2 Abs 3 EStG 1988. -/
  einkuenfteEStG : Nat
  /-- Leistungen aus der gesetzlichen und freiwilligen Pensionsversicherung. -/
  pensionen : Nat
  /-- Leistungen aus der Arbeitslosenversicherung. -/
  arbeitslosenversicherung : Nat
  /-- Leistungen nach dem Kinderbetreuungsgeldgesetz. -/
  kinderbetreuungsgeld : Nat
  /-- Familienbeihilfe. -/
  familienbeihilfe : Nat
  /-- Ehegattenunterhalt. -/
  ehegattenunterhalt : Nat
  /-- einkommensähnliche bundes- oder landesgesetzlich geregelte Beihilfen und Zuschüsse (z. B. Mindestsicherung). -/
  beihilfenUndZuschuesse : Nat
  deriving DecidableEq, Repr

/-- § 5c Abs 2 Satz 3: Zum Einkommen zählen alle genannten Bestandteile (Summe, Cent).
    @key p5c/abs2/satz3 -/
def Einkommen.summe (e : Einkommen) : Nat :=
  e.einkuenfteEStG + e.pensionen + e.arbeitslosenversicherung + e.kinderbetreuungsgeld + e.familienbeihilfe +
    e.ehegattenunterhalt + e.beihilfenUndZuschuesse

/-- Zählweise der „dritten und weiteren“ Person im gemeinsamen Haushalt (§ 5c Abs 2 Satz 2): Der Wortlaut sagt nicht, ob der
    alleinstehende Elternteil selbst mitzählt. -/
inductive Zaehlweise where
  /-- Der Elternteil zählt als eine der Personen im Haushalt. -/
  | elternteilZaehltMit
  /-- Der Elternteil zählt nicht; gezählt werden nur die Personen, für die Unterhalt geleistet wird. -/
  | elternteilZaehltNichtMit
  deriving DecidableEq, Repr

/-- Basis der monatlichen Einkommensgrenze: 1 400 Euro netto in Cent (§ 5c Abs 2 Satz 1). -/
def einkommensgrenzeBasisCent : Nat := 140000

/-- Zuschlag je dritter und weiterer Person: 300 Euro monatlich in Cent (§ 5c Abs 2 Satz 2). -/
def einkommensgrenzeZuschlagCent : Nat := 30000

/-- § 5c Abs 2 Satz 2: Zahl der Personen ab der dritten, für die der Elternteil Unterhalt leistet und die im Haushalt leben
    (`unterhaltsberechtigte`: Kind und weitere Personen, ohne den Elternteil).
    @key p5c/abs2/satz2 -/
def personenAbDritter (z : Zaehlweise) (unterhaltsberechtigte : Nat) : Nat :=
  match z with
  | .elternteilZaehltMit => unterhaltsberechtigte + 1 - 2
  | .elternteilZaehltNichtMit => unterhaltsberechtigte - 2

/-- Monatliche Einkommensgrenze in Cent (1 400 Euro, plus 300 Euro je dritter und weiterer Person). -/
def einkommensgrenzeCent (z : Zaehlweise) (unterhaltsberechtigte : Nat) : Nat :=
  einkommensgrenzeBasisCent + einkommensgrenzeZuschlagCent * personenAbDritter z unterhaltsberechtigte

/-- Befund: Die beiden Zählweisen geben bei drei Unterhaltsberechtigten verschiedene Grenzen; bei höchstens einer weiteren Person
    ändert sich nichts. -/
theorem zaehlweisen_unterscheiden_sich :
    einkommensgrenzeCent .elternteilZaehltMit 3 = 200000 ∧ einkommensgrenzeCent .elternteilZaehltNichtMit 3 = 170000 ∧
    einkommensgrenzeCent .elternteilZaehltMit 1 = 140000 ∧ einkommensgrenzeCent .elternteilZaehltNichtMit 2 = 140000 ∧
    einkommensgrenzeCent .elternteilZaehltMit 2 = 170000 ∧ einkommensgrenzeCent .elternteilZaehltNichtMit 1 = 140000 := by
  decide

/-- Der Unterhalt für das Kind: Antrag gestellt und noch kein tatsächlicher Unterhalt geleistet, oder ein vorläufig zugesprochener
    Unterhalt von höchstens 100 Euro (Cent). -/
def unterhaltVoraussetzung (antragGestellt : Bool) (tatsaechlicherUnterhaltCent : Nat)
    (vorlaeufigZugesprochenCent : Option Nat) : Bool :=
  antragGestellt &&
    (decide (tatsaechlicherUnterhaltCent = 0) ||
      match vorlaeufigZugesprochenCent with
      | none => false
      | some v => decide (v ≤ 10000))

/-- § 5c Abs 2 Satz 1 und 4: Verlängerung für den alleinstehenden Elternteil bei Unterhaltsantrag ohne oder mit geringem Unterhalt,
    wenn das Einkommen im monatlichen Durchschnitt in den letzten 121 Tagen und in den 91 Verlängerungstagen die Grenze nicht
    übersteigt; der Einkommensnachweis der 121 Tage liegt bei Antrag vor, für die Verlängerungstage genügt Glaubhaftmachung.
    Verlängerung um 91 Tage. Die Einkommen sind Monatsdurchschnitte in Cent (Summe des Einkommens nach `Einkommen.summe`, durch
    die Zahl der Monate geteilt), keine Summen über 121 oder 91 Tage; der Durchschnitt wird nicht hier gebildet.
    `alleinstehend` ist Eingabe: der Elternteil ist alleinstehend nach § 11 Abs 1 (Familienstand und § 13); das Modul `Beihilfe`
    ordnet die Gruppe ein (`Beihilfe.gruppe`), hier wird die Einordnung nicht wiederholt.
    @key p5c/abs2/satz1
    @key p5c/abs2/satz4 -/
def verlaengerungAlleinstehendTage (alleinstehend : Bool) (z : Zaehlweise) (unterhaltsberechtigte : Nat) (unterhaltOk : Bool)
    (einkommen121MonatsschnittCent einkommenVerlaengerungMonatsschnittCent : Nat)
    (nachweis121 glaubhaftVerlaengerung : Bool) : Nat :=
  if alleinstehend && unterhaltOk && nachweis121 && glaubhaftVerlaengerung &&
      decide (einkommen121MonatsschnittCent ≤ einkommensgrenzeCent z unterhaltsberechtigte) &&
      decide (einkommenVerlaengerungMonatsschnittCent ≤ einkommensgrenzeCent z unterhaltsberechtigte) then
    verlaengerungHoechstTage
  else 0

/-- Befund: Grenzfälle: Genau 1 400 Euro Monatsdurchschnitt genügen, ein Cent mehr nicht; ebenso 100 Euro vorläufiger Unterhalt. -/
theorem alleinstehend_grenzfaelle :
    unterhaltVoraussetzung true 0 none = true ∧ unterhaltVoraussetzung true 5000 none = false ∧
    unterhaltVoraussetzung true 5000 (some 10000) = true ∧ unterhaltVoraussetzung true 5000 (some 10001) = false ∧
    unterhaltVoraussetzung false 0 none = false ∧
    verlaengerungAlleinstehendTage true .elternteilZaehltMit 1 true 140000 140000 true true = 91 ∧
    verlaengerungAlleinstehendTage true .elternteilZaehltMit 1 true 140001 140000 true true = 0 ∧
    verlaengerungAlleinstehendTage true .elternteilZaehltMit 1 true 140000 140001 true true = 0 ∧
    verlaengerungAlleinstehendTage true .elternteilZaehltMit 1 false 100 100 true true = 0 ∧
    verlaengerungAlleinstehendTage true .elternteilZaehltMit 1 true 100 100 false true = 0 ∧
    verlaengerungAlleinstehendTage true .elternteilZaehltMit 1 true 100 100 true false = 0 ∧
    verlaengerungAlleinstehendTage false .elternteilZaehltMit 1 true 100 100 true true = 0 ∧
    verlaengerungAlleinstehendTage true .elternteilZaehltMit 3 true 200000 200000 true true = 91 ∧
    verlaengerungAlleinstehendTage true .elternteilZaehltNichtMit 3 true 200000 200000 true true = 0 := by decide

/-- Befund: Die Summe zählt alle sieben Bestandteile. -/
theorem einkommen_summe_beispiel :
    Einkommen.summe ⟨1, 10, 100, 1000, 10000, 100000, 1000000⟩ = 1111111 := by decide

/-- Befund: Bei höchstens einem Unterhaltsberechtigten (zusammen mit dem Elternteil höchstens zwei Personen) bleibt die Grenze bei
    1 400 Euro, gleich wie gezählt wird; erst ab der dritten Person steigt sie. -/
theorem grenze_bei_wenigen_personen (z : Zaehlweise) (n : Nat) (h : n ≤ 1) : einkommensgrenzeCent z n = 140000 := by
  have : n = 0 ∨ n = 1 := by omega
  rcases this with rfl | rfl <;> cases z <;> decide

/-- Befund: Die Kleene-Verknüpfung `und` ist kommutativ; Vertauschen der Argumente ändert das Ergebnis nie. -/
theorem wertung_und_kommutativ (a b : Wertung) : Wertung.und a b = Wertung.und b a := by
  cases a <;> cases b <;> rfl

end AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto
