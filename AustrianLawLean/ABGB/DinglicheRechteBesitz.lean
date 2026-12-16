import AustrianLawLean.Grundlagen.Wertung

/-!
# Dingliche Rechte und Besitz: Begriff, Inhaber und Besitzer, Besitzerwerb, Umfang, Rechtmäßigkeit (§§ 307–316 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweyter Theil, Erste Abtheilung „Von den dinglichen Rechten“, Erstes Hauptstück „Von dem Besitze“: § 307 (`NOR12018033`), § 308 (`NOR40172814`), § 309 (`NOR12018035`), § 310 (`NOR40193040`), § 311 (`NOR12018037`), § 312 (`NOR12018038`), § 313 (`NOR12018039`), § 314 (`NOR12018040`), § 315 (`NOR12018041`), § 316 (`NOR12018042`). Nicht in diesem Modul: der unechte Besitz (§§ 345, 346) in `UnechterBesitz`, die Ersitzung (§§ 1460 ff) in `ErsitzungGrundsatz`, `ErsitzungVoraussetzungen` und `ErsitzungWirkung`, die Geschäftsfähigkeit von Minderjährigen in `Geschaeftsfaehigkeit`, die Geschäfte nicht entscheidungsfähiger Volljähriger (§ 242 Abs 3) in `Erwachsenenschutz`, Eigentum (§ 354 ff) in `Eigentum`, Pfand in `Pfandrecht`, Dienstbarkeiten in `Dienstbarkeiten`.

Zitate:
* **§ 307 ABGB:** „Rechte, welche einer Person über eine Sache ohne Rücksicht auf gewisse Personen zustehen, werden dingliche Rechte genannt. Rechte, welche zu einer Sache nur gegen gewisse Personen unmittelbar aus einem Gesetze, oder aus einer verbindlichen Handlung entstehen, heißen persönliche Sachenrechte.“
* **§ 308 ABGB:** „Dingliche Sachenrechte sind das Recht des Besitzes, des Eigentums, des Pfandes und der Dienstbarkeit.“
* **§ 309 ABGB:** „Wer eine Sache in seiner Macht oder Gewahrsame hat, heißt ihr Inhaber. Hat der Inhaber einer Sache den Willen, sie als die seinige zu behalten, so ist er ihr Besitzer.“
* **§ 310 ABGB:** „Kinder unter sieben Jahren sowie nicht entscheidungsfähige Personen können – außer in den Fällen des § 170 Abs. 3, § 242 Abs. 3 und § 865 Abs. 2 – Besitz nur durch ihren gesetzlichen Vertreter erwerben. Im übrigen ist die Fähigkeit zum selbständigen Besitzerwerb gegeben.“
* **§ 311 ABGB:** „Alle körperliche und unkörperliche Sachen, welche ein Gegenstand des rechtlichen Verkehres sind, können in Besitz genommen werden.“
* **§ 312 ABGB:** „Körperliche, bewegliche Sachen werden durch physische Ergreifung, Wegführung oder Verwahrung; unbewegliche aber durch Betretung, Verrainung, Einzäunung, Bezeichnung oder Bearbeitung in Besitz genommen. In den Besitz unkörperlicher Sachen oder Rechte kommt man durch den Gebrauch derselben im eigenen Nahmen.“
* **§ 313 ABGB:** „Der Gebrauch eines Rechtes wird gemacht, wenn jemand von einem Andern etwas als eine Schuldigkeit fordert, und dieser es ihm leistet; ferner, wenn jemand die einem Andern gehörige Sache mit dessen Gestattung zu seinem Nutzen anwendet; endlich, wenn auf fremdes Verboth ein Anderer das, was er sonst zu thun befugt wäre, unterläßt.“
* **§ 314 ABGB:** „Den Besitz sowohl von Rechten, als von körperlichen Sachen erlangt man entweder unmittelbar, wenn man freystehender Rechte und Sachen; oder mittelbar, wenn man eines Rechtes, oder einer Sache, die einem Andern gehört, habhaft wird.“
* **§ 315 ABGB:** „Durch die unmittelbare und durch die mittelbare eigenmächtige Besitzergreifung erhält man nur so viel in Besitz, als wirklich ergriffen, betreten, gebraucht, bezeichnet, oder in Verwahrung gebracht worden ist; bey der mittelbaren, wenn uns der Inhaber in seinem oder eines andern Nahmen ein Recht oder eine Sache überläßt, erhält man Alles, was der vorige Inhaber gehabt und durch deutliche Zeichen übergeben hat, ohne daß es nöthig ist, jeden Theil des Ganzen besonders zu übernehmen.“
* **§ 316 ABGB:** „Der Besitz einer Sache heißt rechtmäßig, wenn er auf einem gültigen Titel, das ist, auf einem zur Erwerbung tauglichen Rechtsgrunde beruhet. Im entgegen gesetzten Falle heißt er unrechtmäßig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, mit Text: § 309 (33 Treffer), § 312 (17), § 313 (28): je die ersten zehn gelesen; § 308 (10 Treffer): alle zehn gelesen; § 307 (3), § 310 (5), § 311 (2), § 315 (2), § 316 (3): alle gelesen; § 314: 0 Treffer. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 307, OGH RS0010096** (`ECLI:AT:OGH0002:1991:RS0010096`): »Von einem absoluten Recht wird dann gesprochen, wenn der Berechtigte befugt ist, die Achtung seines Rechtes von jedermann zu verlangen und auch allen gegenüber durchzusetzen.« **RS0010094** (`ECLI:AT:OGH0002:1950:RS0010094`): Das Bestandrecht sei kein quasidingliches Recht; bei seiner Verletzung könne der Bestandnehmer nur Schadenersatz verlangen. **RS0010095** (`ECLI:AT:OGH0002:1966:RS0010095`): »Das auf Eigentumsvorbehalt gestützte Anwartschaftsrecht auf das Eigentum ist kein dingliches Recht; es ist wie jedes Forderungsrecht übertragbar.«
* **§ 308, OGH RS0009728** (`ECLI:AT:OGH0002:1980:RS0009728`): »Im Sachenrecht herrscht Typenzwang. Aus dem Gesetz ergibt sich eine geschlossene Zahl von dinglichen Rechten. Den Parteien steht es nicht frei, neue Sachenrechte zu bilden. Auch die Ausgestaltung der Sachenrechte nach Inhalt und Umfang ist abschließend im Gesetz geregelt.« **RS0010097** (`ECLI:AT:OGH0002:1980:RS0010097`): »Keine taxative Aufzählung der dinglichen Rechte im ABGB; es kann daher von einem " immerhin teilweise dinglichen Charakter des Zurückbehaltungsrechtes " ausgegangen werden.« **RS0126487** (`ECLI:AT:OGH0002:2010:RS0126487`): Ein eintragbares Veräußerungs- und Belastungsverbot sei nach überwiegender Ansicht von Lehre und Rechtsprechung nicht unter die dinglichen Rechte im Sinn des § 308 ABGB zu zählen. **RS0013471**: Die Verbücherung eines Bestandvertrags binde jeden späteren Erwerber an den Bestandvertrag. **RS0010098**: Der Besitzwille sei vermutet. Weitere (RS0110892, RS0049126, RS0010099): nicht modelliert; RS0010099 betrifft „Vollentmündigte“ (frühere Rechtslage).
* **§ 309, OGH RS0010104** (`ECLI:AT:OGH0002:1984:RS0010104`): »Gewahrsame ist nicht bloß räumlich-körperlich zu verstehen, sondern als äußere Erscheinung der Herrschaft über den Gegenstand nach Maßgabe der Verkehrsauffassung. Sie kann auch durch abhängige Gehilfen (sogenannte Besitzdiener: Familienangehörige, Hausgehilfen etc.) ausgeübt und durch Partner aus solchen Rechtsverhältnissen vermittelt werden, die eine Anerkennung der Oberherrschaft bedeuten (sogenannte Besitzmittler, Verwahrer, Entlehner, Bestandnehmer, Fruchtnießer).« **RS0010098** (`ECLI:AT:OGH0002:1965:RS0010098`, zu § 308; Normangabe im RIS § 308): »Der Besitzwille ist bei Nachweis des Besitzers zu vermuten, der Gegner hat das Nichtvorhandensein dieses Besitzwillens daher zu erweisen«. **RS0010123** (`ECLI:AT:OGH0002:1976:RS0010123`, zu § 310 und § 312): Eine Besitzergreifungshandlung trage in der Regel den Besitzwillen in sich, so dass nicht dessen Beweis nötig sei, sondern nur der Gegenbeweis seines Nichtvorhandenseins zulässig. **RS0010110** (`ECLI:AT:OGH0002:1986:RS0010110`): »Für das Zustandekommen und die Äußerung des Besitzwillens ist eine bestimmte Form nicht vorgeschrieben.« **RS0010101** (`ECLI:AT:OGH0002:1968:RS0010101`): »Voraussetzung für jede Ersitzung ist eine Besitzausübung, die die volle Zugehörigkeit der Sache zum Ausübenden so sichtbar zum Ausdruck bringt, dass sie eine Besitzausübung dritter Personen nicht zulässt.« **RS0010117**: Zur Ersitzung des Eigentums sei Sachbesitz erforderlich. Weitere (RS0010114, RS0007911, RS0010120, RS0010106, RS0010100, RS0010122): nicht modelliert.
* **§ 310, OGH RS0116524**, **RS0116525**, **RS0116526** (`ECLI:AT:OGH0002:2002:RS0116524` und weitere, 1 Ob 67/02p): Rechtssätze zur Redlichkeit eines ‚beschränkt Geschäftsfähigen‘ und zur Vermutung des Einsichtsvermögens im Ausmaß der Erwerbsfähigkeit. Der heutige Wortlaut des § 310 nennt ‚beschränkt Geschäftsfähige‘ nicht; in welcher Fassung die Entscheidungen den § 310 anwenden, ist nicht geprüft; nicht als Beleg verwendet. **RS0010099**: »Vollentmündigte können nicht durch eigene Handlungen Besitz erwerben.« (frühere Rechtslage, nicht verwendet).
* **§ 311, OGH RS0010124** (`ECLI:AT:OGH0002:1969:RS0010124`): Ein wasserrechtlich bewilligtes subjektives öffentliches Recht (Entnahme von Sand und Schotter) könne nicht Gegenstand von Rechtsbesitz im Sinne der §§ 311, 312 ABGB sein, »weil diese nur für Privatrechte gelten«. **RS0010117**: Zur Ersitzung des Eigentums sei Sachbesitz erforderlich.
* **§ 312, OGH RS0010125** (`ECLI:AT:OGH0002:1971:RS0010125`): »Der Besitz eines Rechtes wird durch den Gebrauch des Rechtes im eigenen Namen erlangt. Es muss demgemäß der Besitz dergestalt ausgeübt werden, dass die volle Zugehörigkeit der Sache zum Ausübenden sichtbar zum Ausdruck gebracht und eine Besitzausübung dritter Personen nicht zugelassen wird«. **RS0106315** (`ECLI:AT:OGH0002:1996:RS0106315`): »Für die Ersitzung des Eigentumsrechts an einem Weg ist dessen Absperrung oder entsprechende Bezeichnung erforderlich«. **RS0034276** (`ECLI:AT:OGH0002:1985:RS0034276`): Die Ersitzung einer Landfläche setze voraus, dass auf einem bestimmt umgrenzten Teilstück Handlungen gesetzt werden, »die den Eigentümer von der Ausübung seines Rechts ausschließen«. **RS0010126** (`ECLI:AT:OGH0002:1952:RS0010126`): »Die Nutzung eines Grundstückes durch Einsammeln von Streu und Bruchästen kann nicht zur Ersitzung des Eigentumsrechtes führen.« **RS0009792** (`ECLI:AT:OGH0002:1971:RS0009792`): Das Abmähen des Grases einer Wegparzelle genüge nicht für Alleinbesitz. **RS0010128**: Ersitzung von Miteigentum sei möglich, im Zweifel nach Kopfteilen. **RWZ0000236** (LG für Zivilrechtssachen Wien, `ECLI:AT:LG00003:2023:RWZ0000236`): Der Käufer einer Liegenschaft erwerbe durch die Verbücherung Eigentum, nicht aber Besitz.
* **§ 313, OGH RS0009762** (`ECLI:AT:OGH0002:1958:RS0009762`): »Zum Erwerb des Besitzes eines Rechtes an einer Liegenschaft (als Voraussetzung der Ersitzung) ist nicht nur der Wille des Besitzers, ein Recht auszuüben, sondern außerdem erforderlich, dass die Leistung oder Duldung durch den Grundeigentümer erkennbar wie die Erfüllung einer Schuldigkeit geschieht, als hätte derjenige, dem geleistet wird oder dessen Handlungen geduldet werden, ein Recht darauf.« **RS0010140** (`ECLI:AT:OGH0002:1972:RS0010140`): »bloße Entgegennahme von Leistungen an sich genügt nicht«. **RS0108666** (`ECLI:AT:OGH0002:1997:RS0108666`): Rechtsbesitz werde dadurch erworben, dass ein wirkliches oder angebliches Recht gegen jemanden gebraucht wird und dieser sich fügt. **RS0010135**: Die Besitzausübung müsse so beschaffen sein, dass der Betroffene erkennen kann, dass ein individuelles Recht ausgeübt wird. Weitere (RS0010137 Redlichkeit des Rechtsbesitzers, RS0033021, RS0033018, RS0010142, RS0010141, RS0034309): nicht modelliert.
* **§ 315, OGH RS0010145** (`ECLI:AT:OGH0002:1978:RS0010145`): »Die " Besitzergreifungshandlungen " bestimmen den Inhalt des Besitzes und damit jenen des zu ersitzenden Rechtes.« **RS0000354**: Benützungsregelungen unter Miteigentümern (Rechtsbesitz). **§ 316, OGH RS0028346** (`ECLI:AT:OGH0002:1994:RS0028346`): »Die Rechtmäßigkeit des Besitzes erfordert einen Titel, der zum Erwerb des Rechtes, das der Besitzer ausüben will, tauglich ist.« **RS0010146**: zum rechtmäßigen Besitz des Vorbehaltskäufers (nur der Gegenstand genannt). **RS0049247** (Entscheidung von 1955, Verlassenschaftskurator, frühere Rechtslage): nicht verwendet.

## Spannungen

**Wortlautfragen, die das Modell offenlässt:**
* § 307 unterscheidet dingliche und persönliche Sachenrechte danach, ob ein Recht „ohne Rücksicht auf gewisse Personen“ oder „nur gegen gewisse Personen“ zusteht; was für Rechte gilt, die sich auf beides stützen, sagt der Wortlaut nicht; das Modell lässt es offen (`art307`).
* § 309 sagt „in seiner Macht oder Gewahrsame“; die Gewahrsame kann nach RS0010104 durch Gehilfen und Besitzmittler ausgeübt werden. Das Modell führt sie als Tatsache (`gewahrsame309`). Ob der Besitzwille eine innere Tatsache oder nur nach außen Erkennbares ist, sagt der Wortlaut nicht; das Modell führt ihn als bewiesen, widerlegt oder nicht bewiesen (`Besitzwille`) und folgt der Vermutung der RS0010098 (zu § 308 angegeben).
* § 310 sagt „nicht entscheidungsfähige Personen“; die Entscheidungsfähigkeit ist eine Wertung (`kannSelbstErwerben310`). Die Fälle der Ausnahme (§ 170 Abs 3, § 242 Abs 3, § 865 Abs 2) betreffen geringfügige Alltagsgeschäfte und bloß vorteilhafte Versprechen; ob und wann ein Besitzerwerb unter sie fällt, sagt § 310 nicht; das Modell führt die Ausnahme als Wertung.
* § 311 sagt „Gegenstand des rechtlichen Verkehres“; was dazu gehört, sagt der Wortlaut nicht; RS0010124 nimmt subjektive öffentliche Rechte aus (`besitzfaehig311`).
* § 312 nennt für unbewegliche Sachen „Betretung, Verrainung, Einzäunung, Bezeichnung oder Bearbeitung“ und lässt unbeantwortet, ob jede für sich genügt oder was der Umfang ist; für die Ersitzung verlangt die Rechtsprechung eine Besitzausübung, die die volle Zugehörigkeit sichtbar macht und Dritte ausschließt (RS0010101, RS0034276, RS0106315). Das Modell führt beides getrennt (`genuegt312`, `ersitzungsbesitz312`); bloße Betretung genügt dem Wortlaut nach für den Besitzerwerb, aber nicht ohne weiteres für den Besitz, der zur Ersitzung führt.
* § 314 sagt „unmittelbar, wenn man freystehender Rechte und Sachen“ und führt den Satz nicht zu Ende („habhaft wird“ steht erst im zweiten Teil); das Modell trifft dazu keine Aussage (nur zitiert).
* § 315 sagt „durch deutliche Zeichen übergeben“ und „ohne daß es nöthig ist, jeden Theil des Ganzen besonders zu übernehmen“; was deutliche Zeichen sind, sagt der Wortlaut nicht (Eingabe in `umfang315`).

### Dingliche Rechte: die vier Rechte des § 308, ein geschlossener Kreis oder eine nicht abschließende Aufzählung?
**Art:** Höchstgericht

**Wortlaut:** § 308 „Dingliche Sachenrechte sind das Recht des Besitzes, des Eigentums, des Pfandes und der Dienstbarkeit.“ (`NOR40172814`)

**Rechtsprechung:** OGH RS0009728 (`ECLI:AT:OGH0002:1980:RS0009728`): »Im Sachenrecht herrscht Typenzwang. Aus dem Gesetz ergibt sich eine geschlossene Zahl von dinglichen Rechten.« OGH RS0010097 (`ECLI:AT:OGH0002:1980:RS0010097`): »Keine taxative Aufzählung der dinglichen Rechte im ABGB; es kann daher von einem " immerhin teilweise dinglichen Charakter des Zurückbehaltungsrechtes " ausgegangen werden.« OGH RS0126487 (`ECLI:AT:OGH0002:2010:RS0126487`): Ein eintragbares Veräußerungs- und Belastungsverbot gehöre nicht zu den dinglichen Rechten im Sinn des § 308.

**Modell:** Beide Rechtssätze stammen vom OGH (aus demselben Jahr 1980) und sagen verschiedenes: Typenzwang und geschlossene Zahl, aber keine taxative Aufzählung im ABGB. `LesartTypen308` führt beide: `geschlossen` (nur die vier Rechte des § 308 sind dinglich) und `nichtAbschliessend` (sonstige Rechte können teilweise dinglichen Charakter haben). Sie weichen nur bei Rechten ab, die nicht ausdrücklich ausgeschlossen sind (`lesarten308_weichen_ab_gdw`, `zurueckbehaltungsrecht308`); Bestandrecht, Anwartschaftsrecht und Veräußerungsverbot sind nach beiden nicht dinglich (`ausgeschlossen_beide308`).

### Besitz eines Rechts: Gebrauch nach dem Wortlaut des § 313 genügt der Rechtsprechung für die Ersitzung nicht
**Art:** Einschränkung

**Wortlaut:** § 313 „Der Gebrauch eines Rechtes wird gemacht, wenn jemand von einem Andern etwas als eine Schuldigkeit fordert, und dieser es ihm leistet; ferner, wenn jemand die einem Andern gehörige Sache mit dessen Gestattung zu seinem Nutzen anwendet; endlich, wenn auf fremdes Verboth ein Anderer das, was er sonst zu thun befugt wäre, unterläßt.“ (`NOR12018039`)

**Rechtsprechung:** OGH RS0009762 (`ECLI:AT:OGH0002:1958:RS0009762`): »Zum Erwerb des Besitzes eines Rechtes an einer Liegenschaft (als Voraussetzung der Ersitzung) ist nicht nur der Wille des Besitzers, ein Recht auszuüben, sondern außerdem erforderlich, dass die Leistung oder Duldung durch den Grundeigentümer erkennbar wie die Erfüllung einer Schuldigkeit geschieht«. OGH RS0010140 (`ECLI:AT:OGH0002:1972:RS0010140`): »bloße Entgegennahme von Leistungen an sich genügt nicht«.

**Modell:** Der Wortlaut nennt drei Arten des Gebrauchs, darunter die bloße „Gestattung“; für den Besitz eines Rechts an einer Liegenschaft als Voraussetzung der Ersitzung verlangt die Rechtsprechung zusätzlich, dass das Verhalten des Eigentümers erkennbar wie die Erfüllung einer Schuldigkeit geschieht. `LesartGebrauch313` führt beide Lesarten; sie weichen ab, wenn ein Gebrauch nach dem Wortlaut vorliegt, das Verhalten aber nicht erkennbar wie eine Schuldigkeit geschieht (`lesarten313_weichen_ab_gdw`, `gestattung_ohne_schuldigkeit313`).

## Befunde

* **§ 307: Ein Recht ist dinglich, wenn es ohne Rücksicht auf gewisse Personen wirkt, persönlich, wenn es nur gegen gewisse Personen entsteht; wirkt es auf beide Weise, trifft das Modell keine Aussage (`art307_dinglich`, `art307_persoenlich`, `art307_beides_offen`).**
* **§ 308: Dinglich sind Besitz, Eigentum, Pfand und Dienstbarkeit; Bestandrecht, Anwartschaftsrecht und Veräußerungsverbot sind es nach der Rechtsprechung nicht; bei sonstigen Rechten gehen die Lesarten auseinander (`vier_rechte_dinglich308`, `ausgeschlossen_beide308`, `lesarten308_weichen_ab_gdw`, `zurueckbehaltungsrecht308`).**
* **§ 309: Wer die Sache in seiner Macht oder Gewahrsame hat, ist Inhaber, wer sie als die seine behalten will, Besitzer; der Besitzwille wird vermutet, solange nicht bewiesen ist, dass er fehlt (`stellung309_gdw`, `vermutung_besitzwille309`, `ohne_gewahrsame_keine_innehabung309`); die Gewahrsame kann durch Besitzdiener und Besitzmittler ausgeübt werden (`gewahrsame309_gdw`).**
* **§ 310: Kinder unter sieben Jahren und nicht entscheidungsfähige Personen erwerben Besitz nur durch den gesetzlichen Vertreter, außer in den genannten Ausnahmefällen; im Übrigen können sie selbständig erwerben (`kannSelbstErwerben310_unter_sieben`, `kannSelbstErwerben310_ab_sieben`, `unter_sieben_nur_mit_ausnahme310`, `ausnahme_schlaegt_offen310`).**
* **§ 311: Besitzbar sind Gegenstände des rechtlichen Verkehrs; subjektive öffentliche Rechte nicht (`besitzfaehig311_gdw`).**
* **§ 312 und § 313: Der Wortlaut nennt für jede Art von Sachen die genügenden Handlungen (`genuegt312_beweglich`, `genuegt312_unbeweglich`, `genuegt312_unkoerperlich`); für den Besitz, der zur Ersitzung führt, kommt nach der Rechtsprechung die sichtbare, andere ausschließende Zugehörigkeit dazu (`ersitzungsbesitz312_gdw`, `betretung_allein_nicht_ersitzung312`); die Lesarten des Rechtsgebrauchs weichen nur ab, wenn die Erkennbarkeit als Schuldigkeit fehlt (`lesarten313_weichen_ab_gdw`).**
* **§ 315: Bei eigenmächtiger Besitzergreifung erhält man nur, was ergriffen wurde; bei Übergabe durch den Inhaber alles, was er hatte und durch deutliche Zeichen übergeben hat (`umfang315_eigenmaechtig`, `umfang315_uebergabe`, `umfang315_hoechstens_vorhanden`).**
* **§ 316: Rechtmäßig ist der Besitz, der auf einem gültigen, zum Erwerb des ausgeübten Rechts tauglichen Titel beruht (`rechtmaessig316_gdw`).**

**Annahmen:** (1) Alles, was Tatsache ist (Wirkung des Rechts gegen jedermann, Gewahrsame, Besitzwille, Alter, Gegenstand, Handlung, Titel), und die Wertungen (Entscheidungsfähigkeit, Ausnahmefall, sonstiges Recht) kommen als Eingabe. (2) „Nein“ oder „false“ in den Sätzen heißt: Der Tatbestand des Paragraphen führt es nicht herbei; es sagt nichts über andere Vorschriften (etwa den Besitzerwerb durch Erklärung oder Titel nach den §§ 426 ff). (3) RS0010098 und RS0010123 sind unter § 308 und § 310 und § 312 verzeichnet; dass die Vermutung des Besitzwillens im Rahmen des § 309 gilt, ist hier eine Zuordnung des Modells. (4) Die Ersitzungsvoraussetzungen der Rechtsprechung sind nur als Bedingung für den Besitz modelliert, der zur Ersitzung führt; die Ersitzung selbst (Zeit, Redlichkeit) steht in den Ersitzungsmodulen.

## Nicht modelliert

* § 314 (unmittelbare und mittelbare Erwerbsart): nur zitiert; Definitionsvorschrift; kein Rechtssatz zu § 314 abgefragt gefunden (0 Treffer).
* § 307 und § 308: die Eigenschaften der Rechte im Einzelnen (Wirkung der Verbücherung des Bestandvertrags, RS0013471; Exszindierungsklage, RS0110892; Belastungsverbot und fideikommissarische Substitution, RS0049126).
* § 309: Besitz durch Vertreter (RS0010114), Besitz im Strafrecht (RS0010122), Besitzer nach § 1319 (RS0010100), Ersitzung eines Wegerechts durch die Gemeinde (RS0010120).
* § 310: die genaue Reichweite der drei Ausnahmen (siehe die Module `Geschaeftsfaehigkeit` und `Erwachsenenschutz`), Redlichkeit beschränkt Geschäftsfähiger (RS0116524 und andere, frühere Rechtslage).
* § 312: Erwerb durch Verbücherung (RWZ0000236), Miteigentum (RS0010128), Besitz an Wegrechten (RS0010129, RS0010132), Wasserbenutzungsrechte.
* § 313: Redlichkeit des Rechtsbesitzers (RS0010137), Verlust des Rechtsbesitzes (RS0034309), Ersitzung durch Bestandnehmer (RS0010141), Dienstbarkeit statt Eigentum (RS0010142).
* § 315 und § 316: Benützungsregelungen (RS0000354), Vorbehaltskäufer (RS0010146).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 307–316 ABGB, OGH RS0009728, RS0009762, RS0009792, RS0010094, RS0010095, RS0010096, RS0010097, RS0010098, RS0010101, RS0010104, RS0010110, RS0010123, RS0010124, RS0010125, RS0010126, RS0010140, RS0010145, RS0028346, RS0034276, RS0106315, RS0108666, RS0116524, RS0126487 | `lesarten308_weichen_ab_gdw`, `stellung309_gdw`, `kannSelbstErwerben310_unter_sieben`, `genuegt312_unbeweglich`, `lesarten313_weichen_ab_gdw`, `umfang315_hoechstens_vorhanden`, `rechtmaessig316_gdw`

namespace AustrianLawLean.ABGB.DinglicheRechteBesitz

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Dingliche und persönliche Sachenrechte (§§ 307, 308 ABGB) -/

/-- Die Art eines Sachenrechts nach § 307. -/
inductive Art307 where
  | dinglich
  | persoenlich
  deriving DecidableEq, Repr

/-- § 307: Ein Recht ist dinglich, wenn es einer Person über eine Sache „ohne Rücksicht auf gewisse Personen“ zusteht, persönlich,
    wenn es zu einer Sache „nur gegen gewisse Personen unmittelbar aus einem Gesetze, oder aus einer verbindlichen Handlung“
    entsteht. Trifft beides oder keines zu, sagt der Wortlaut nichts (`none`). -/
def art307 (ohneRuecksichtAufGewissePersonen nurGegenGewissePersonen : Bool) : Option Art307 :=
  match ohneRuecksichtAufGewissePersonen, nurGegenGewissePersonen with
  | true, false => some .dinglich
  | false, true => some .persoenlich
  | _, _ => none

theorem art307_dinglich : art307 true false = some .dinglich := rfl

theorem art307_persoenlich : art307 false true = some .persoenlich := rfl

theorem art307_beides_offen : art307 true true = none := rfl

theorem art307_keines_offen : art307 false false = none := rfl

/-- Die Rechte, die für § 308 in Frage kommen. -/
inductive Rechtsart where
  /-- „das Recht des Besitzes“. -/
  | besitz
  /-- „des Eigentums“. -/
  | eigentum
  /-- „des Pfandes“. -/
  | pfand
  /-- „der Dienstbarkeit“. -/
  | dienstbarkeit
  /-- Das Bestandrecht (RS0010094: nicht quasidinglich). -/
  | bestandrecht
  /-- Das Anwartschaftsrecht aus Eigentumsvorbehalt (RS0010095: kein dingliches Recht). -/
  | anwartschaftsrecht
  /-- Ein eintragbares Veräußerungs- und Belastungsverbot (RS0126487: nicht dinglich). -/
  | veraeusserungsverbot
  /-- Das Zurückbehaltungsrecht (RS0010097: »immerhin teilweise dinglichen Charakter«). -/
  | zurueckbehaltungsrecht
  deriving DecidableEq, Repr

/-- Wie die Aufzählung des § 308 gelesen wird (siehe Spannungen). -/
inductive LesartTypen308 where
  /-- Typenzwang, geschlossene Zahl (RS0009728): nur die vier Rechte des § 308. -/
  | geschlossen
  /-- Keine taxative Aufzählung (RS0010097): sonstige Rechte können teilweise dinglich sein. -/
  | nichtAbschliessend
  deriving DecidableEq, Repr

/-- § 308 mit der Rechtsprechung: Ist das Recht ein dingliches? Die vier Rechte des Gesetzes: `ja`. Bestandrecht, Anwartschaftsrecht und
    Veräußerungsverbot: `nein` in beiden Lesarten. Das Zurückbehaltungsrecht: `nein` bei `geschlossen`, `offen` bei
    `nichtAbschliessend` („teilweise dinglich“). -/
def dinglich308 (l : LesartTypen308) (r : Rechtsart) : Wertung :=
  match r with
  | .besitz | .eigentum | .pfand | .dienstbarkeit => ja
  | .bestandrecht | .anwartschaftsrecht | .veraeusserungsverbot => nein
  | .zurueckbehaltungsrecht =>
      match l with
      | .geschlossen => nein
      | .nichtAbschliessend => offen

theorem vier_rechte_dinglich308 (l : LesartTypen308) :
    dinglich308 l .besitz = ja ∧ dinglich308 l .eigentum = ja ∧ dinglich308 l .pfand = ja ∧
    dinglich308 l .dienstbarkeit = ja := by
  cases l <;> exact ⟨rfl, rfl, rfl, rfl⟩

theorem ausgeschlossen_beide308 (l : LesartTypen308) :
    dinglich308 l .bestandrecht = nein ∧ dinglich308 l .anwartschaftsrecht = nein ∧ dinglich308 l .veraeusserungsverbot = nein := by
  cases l <;> exact ⟨rfl, rfl, rfl⟩

theorem lesarten308_weichen_ab_gdw (r : Rechtsart) :
    dinglich308 .geschlossen r ≠ dinglich308 .nichtAbschliessend r ↔ r = .zurueckbehaltungsrecht := by
  cases r <;> simp [dinglich308]

theorem zurueckbehaltungsrecht308 :
    dinglich308 .geschlossen .zurueckbehaltungsrecht = nein ∧ dinglich308 .nichtAbschliessend .zurueckbehaltungsrecht = offen := by
  decide

/-! ## Inhaber und Besitzer (§ 309 ABGB) -/

/-- Die Gewahrsame: die Sache ist in der Macht des Betroffenen selbst, oder die Macht wird durch einen abhängigen Gehilfen
    (Besitzdiener) oder einen Besitzmittler (Verwahrer, Entlehner, Bestandnehmer, Fruchtnießer) ausgeübt (RS0010104). -/
def gewahrsame309 (selbst durchBesitzdiener durchBesitzmittler : Bool) : Bool :=
  selbst || durchBesitzdiener || durchBesitzmittler

theorem gewahrsame309_gdw (a b c : Bool) : gewahrsame309 a b c = true ↔ (a = true ∨ b = true ∨ c = true) := by
  cases a <;> cases b <;> cases c <;> simp [gewahrsame309]

/-- Der Besitzwille, den die Beweislage ergibt (RS0010098). -/
inductive Besitzwille where
  /-- Bewiesen, dass der Inhaber die Sache als die seine behalten will. -/
  | bewiesen
  /-- Bewiesen, dass er es nicht will (etwa bloßer Rechtsbesitzer wie ein Bestandnehmer). -/
  | widerlegt
  /-- Nichts bewiesen. -/
  | nichtBewiesen
  deriving DecidableEq, Repr

/-- Die Stellung zur Sache nach § 309. -/
inductive Stellung where
  | keineInnehabung
  | inhaber
  | besitzer
  deriving DecidableEq, Repr

/-- § 309 mit RS0010098: Wer die Sache in seiner Macht oder Gewahrsame hat, ist Inhaber; hat der Inhaber den Willen, sie als die seinige
    zu behalten, ist er Besitzer. Der Besitzwille wird vermutet: Nur wenn bewiesen ist, dass er fehlt, ist der Inhaber nicht Besitzer. -/
def stellung309 (gewahrsame : Bool) (w : Besitzwille) : Stellung :=
  if gewahrsame then
    match w with
    | .widerlegt => .inhaber
    | _ => .besitzer
  else .keineInnehabung

theorem stellung309_gdw (g : Bool) (w : Besitzwille) :
    stellung309 g w = .besitzer ↔ (g = true ∧ w ≠ .widerlegt) := by
  cases g <;> cases w <;> simp [stellung309]

theorem ohne_gewahrsame_keine_innehabung309 (w : Besitzwille) : stellung309 false w = .keineInnehabung := by
  cases w <;> rfl

/-- RS0010098: Ist nichts bewiesen, wird der Besitzwille vermutet. -/
theorem vermutung_besitzwille309 : stellung309 true .nichtBewiesen = .besitzer := rfl

/-- Der Bestandnehmer als bloßer Rechtsbesitzer: Inhaber, nicht Besitzer der Sache. -/
theorem bestandnehmer_nur_inhaber309 : stellung309 true .widerlegt = .inhaber := rfl

/-! ## Fähigkeit zum Besitzerwerb (§ 310 ABGB) -/

/-- § 310: Kann die Person Besitz selbständig erwerben? Kinder unter sieben Jahren sowie nicht entscheidungsfähige Personen nur durch
    den gesetzlichen Vertreter, außer in den Fällen des § 170 Abs 3, § 242 Abs 3 und § 865 Abs 2 (`ausnahmefall`, Wertung); im
    Übrigen ist die Fähigkeit zum selbständigen Besitzerwerb gegeben. Ergebnis `ja`: selbständig möglich; `nein`: nur durch den
    Vertreter. -/
def kannSelbstErwerben310 (alter : Nat) (entscheidungsfaehig ausnahmefall : Wertung) : Wertung :=
  oder ausnahmefall (nicht (oder (ofBool (decide (alter < 7))) (nicht entscheidungsfaehig)))

theorem kannSelbstErwerben310_unter_sieben (a : Nat) (h : a < 7) (e x : Wertung) :
    kannSelbstErwerben310 a e x = x := by
  cases x <;> cases e <;> simp [kannSelbstErwerben310, h, oder, nicht, ofBool]

theorem kannSelbstErwerben310_ab_sieben (a : Nat) (h : 7 ≤ a) (e x : Wertung) :
    kannSelbstErwerben310 a e x = oder x e := by
  have : ¬ a < 7 := by omega
  cases x <;> cases e <;> simp [kannSelbstErwerben310, this, oder, nicht, ofBool]

/-- Ohne Ausnahmefall kann ein Kind unter sieben Jahren nie selbständig Besitz erwerben. -/
theorem unter_sieben_nur_mit_ausnahme310 (a : Nat) (h : a < 7) (e : Wertung) :
    kannSelbstErwerben310 a e nein = nein := by
  cases e <;> simp [kannSelbstErwerben310, h, oder, nicht, ofBool]

/-- Steht der Ausnahmefall fest, ist der selbständige Erwerb möglich, auch wenn die Entscheidungsfähigkeit offen ist (feststehend schlägt
    offen). -/
theorem ausnahme_schlaegt_offen310 (a : Nat) (e : Wertung) : kannSelbstErwerben310 a e ja = ja := by
  cases e <;> simp [kannSelbstErwerben310, oder]

/-- Ein entscheidungsfähiges Kind ab sieben Jahren erwirbt selbständig. -/
theorem entscheidungsfaehig_ab_sieben310 (a : Nat) (h : 7 ≤ a) (x : Wertung) :
    kannSelbstErwerben310 a ja x = ja := by
  have : ¬ a < 7 := by omega
  cases x <;> simp [kannSelbstErwerben310, this, oder, nicht, ofBool]

/-! ## Gegenstände und Arten des Besitzerwerbs (§§ 311, 312 ABGB) -/

/-- § 311: Kann der Gegenstand in Besitz genommen werden? Wenn er ein Gegenstand des rechtlichen Verkehrs ist; ein subjektives
    öffentliches Recht nicht (RS0010124: die §§ 311, 312 gelten nur für Privatrechte). `false` heißt: nicht nach § 311. -/
def besitzfaehig311 (gegenstandDesRechtlichenVerkehrs subjektivesOeffentlichesRecht : Bool) : Bool :=
  gegenstandDesRechtlichenVerkehrs && !subjektivesOeffentlichesRecht

theorem besitzfaehig311_gdw (g o : Bool) : besitzfaehig311 g o = true ↔ (g = true ∧ o = false) := by
  cases g <;> cases o <;> simp [besitzfaehig311]

/-- Die Art des Gegenstands nach § 312. -/
inductive Gegenstandsart where
  | koerperlichBeweglich
  | unbeweglich
  | unkoerperlichOderRecht
  deriving DecidableEq, Repr

/-- Die Handlungen des § 312. -/
inductive Handlung where
  | ergreifung
  | wegfuehrung
  | verwahrung
  | betretung
  | verrainung
  | einzaeunung
  | bezeichnung
  | bearbeitung
  | gebrauchImEigenenNamen
  deriving DecidableEq, Repr

/-- § 312: Körperliche, bewegliche Sachen werden durch physische Ergreifung, Wegführung oder Verwahrung, unbewegliche durch
    Betretung, Verrainung, Einzäunung, Bezeichnung oder Bearbeitung, unkörperliche Sachen oder Rechte durch den Gebrauch im eigenen
    Namen in Besitz genommen. -/
def genuegt312 (a : Gegenstandsart) (h : Handlung) : Bool :=
  match a, h with
  | .koerperlichBeweglich, .ergreifung | .koerperlichBeweglich, .wegfuehrung | .koerperlichBeweglich, .verwahrung => true
  | .unbeweglich, .betretung | .unbeweglich, .verrainung | .unbeweglich, .einzaeunung
  | .unbeweglich, .bezeichnung | .unbeweglich, .bearbeitung => true
  | .unkoerperlichOderRecht, .gebrauchImEigenenNamen => true
  | _, _ => false

theorem genuegt312_beweglich (h : Handlung) :
    genuegt312 .koerperlichBeweglich h = true ↔ (h = .ergreifung ∨ h = .wegfuehrung ∨ h = .verwahrung) := by
  cases h <;> simp [genuegt312]

theorem genuegt312_unbeweglich (h : Handlung) :
    genuegt312 .unbeweglich h = true ↔
      (h = .betretung ∨ h = .verrainung ∨ h = .einzaeunung ∨ h = .bezeichnung ∨ h = .bearbeitung) := by
  cases h <;> simp [genuegt312]

theorem genuegt312_unkoerperlich (h : Handlung) :
    genuegt312 .unkoerperlichOderRecht h = true ↔ h = .gebrauchImEigenenNamen := by
  cases h <;> simp [genuegt312]

/-- Besitz, der zur Ersitzung führen kann (RS0010101, RS0034276, RS0106315): Die Handlung muss dem § 312 entsprechen und die volle
    Zugehörigkeit der Sache zum Ausübenden so sichtbar machen, dass eine Besitzausübung Dritter nicht zugelassen wird. -/
def ersitzungsbesitz312 (a : Gegenstandsart) (h : Handlung) (zugehoerigkeitSichtbarUndDritteAusgeschlossen : Bool) : Bool :=
  genuegt312 a h && zugehoerigkeitSichtbarUndDritteAusgeschlossen

theorem ersitzungsbesitz312_gdw (a : Gegenstandsart) (h : Handlung) (s : Bool) :
    ersitzungsbesitz312 a h s = true ↔ (genuegt312 a h = true ∧ s = true) := by
  simp [ersitzungsbesitz312]

/-- Bloße Betretung eines Grundstücks genügt dem Wortlaut nach, aber nicht ohne sichtbare, Dritte ausschließende Zugehörigkeit für den
    Besitz, der zur Ersitzung führt (RS0010126 Streusammeln, RS0009792 Grasmähen). -/
theorem betretung_allein_nicht_ersitzung312 :
    genuegt312 .unbeweglich .betretung = true ∧ ersitzungsbesitz312 .unbeweglich .betretung false = false := by decide

/-! ## Gebrauch eines Rechts (§ 313 ABGB) -/

/-- Wie der Gebrauch eines Rechts gelesen wird (siehe Spannungen). -/
inductive LesartGebrauch313 where
  /-- Wortlaut des § 313: eine der drei Arten. -/
  | wortlaut
  /-- Für den Besitz eines Rechts an einer Liegenschaft als Voraussetzung der Ersitzung (RS0009762): zusätzlich muss das Verhalten des
      Eigentümers erkennbar wie die Erfüllung einer Schuldigkeit geschehen. -/
  | rechtsprechungZurErsitzung
  deriving DecidableEq, Repr

/-- Das Verhalten, das als Gebrauch eines Rechts in Frage kommt. Keine Voreinstellungen. -/
structure Verhalten313 where
  /-- Jemand fordert etwas als Schuldigkeit, und der andere leistet es. -/
  forderungUndLeistung : Bool
  /-- Jemand wendet die einem anderen gehörige Sache mit dessen Gestattung zu seinem Nutzen an. -/
  gestattungGenutzt : Bool
  /-- Auf fremdes Verbot unterlässt ein anderer, was er sonst zu tun befugt wäre. -/
  verbotBefolgt : Bool
  /-- Die Leistung oder Duldung geschieht erkennbar wie die Erfüllung einer Schuldigkeit (RS0009762). -/
  erkennbarWieSchuldigkeit : Bool
  deriving DecidableEq, Repr

/-- § 313 und RS0009762: Wird ein Recht gebraucht? -/
def gebrauch313 (l : LesartGebrauch313) (v : Verhalten313) : Bool :=
  let wortlaut := v.forderungUndLeistung || v.gestattungGenutzt || v.verbotBefolgt
  match l with
  | .wortlaut => wortlaut
  | .rechtsprechungZurErsitzung => wortlaut && v.erkennbarWieSchuldigkeit

/-- Die Rechtsprechung verlangt mehr als der Wortlaut. -/
theorem rechtsprechung_enger313 (v : Verhalten313) (h : gebrauch313 .rechtsprechungZurErsitzung v = true) :
    gebrauch313 .wortlaut v = true := by
  obtain ⟨a, b, c, d⟩ := v
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [gebrauch313]

theorem lesarten313_weichen_ab_gdw (v : Verhalten313) :
    gebrauch313 .wortlaut v ≠ gebrauch313 .rechtsprechungZurErsitzung v ↔
      ((v.forderungUndLeistung = true ∨ v.gestattungGenutzt = true ∨ v.verbotBefolgt = true) ∧
        v.erkennbarWieSchuldigkeit = false) := by
  obtain ⟨a, b, c, d⟩ := v
  cases a <;> cases b <;> cases c <;> cases d <;> simp [gebrauch313]

/-- Eine bloße Gestattung ist nach dem Wortlaut Gebrauch, aber nicht ohne weiteres Besitz für die Ersitzung. -/
theorem gestattung_ohne_schuldigkeit313 :
    gebrauch313 .wortlaut ⟨false, true, false, false⟩ = true ∧
    gebrauch313 .rechtsprechungZurErsitzung ⟨false, true, false, false⟩ = false := by decide

/-! ## Umfang und Rechtmäßigkeit (§§ 315, 316 ABGB) -/

/-- Die Erwerbsart für den Umfang (§ 315). -/
inductive Erwerbsart315 where
  /-- Unmittelbare oder mittelbare eigenmächtige Besitzergreifung. -/
  | eigenmaechtig
  /-- Mittelbarer Erwerb, wenn der Inhaber ein Recht oder eine Sache überlässt. -/
  | uebergabeDurchInhaber
  deriving DecidableEq, Repr

/-- § 315: Wie viel (in Einheiten, etwa Quadratmeter) erhält man in Besitz? Bei eigenmächtiger Besitzergreifung nur so viel, als wirklich
    ergriffen, betreten, gebraucht, bezeichnet oder in Verwahrung gebracht wurde; bei Übergabe durch den Inhaber alles, was der Inhaber
    hatte und durch deutliche Zeichen übergeben hat. -/
def umfang315 (e : Erwerbsart315) (tatsaechlichErfasst vorhandenBeimInhaber durchZeichenUebergeben : Nat) : Nat :=
  match e with
  | .eigenmaechtig => tatsaechlichErfasst
  | .uebergabeDurchInhaber => min vorhandenBeimInhaber durchZeichenUebergeben

theorem umfang315_eigenmaechtig (t v z : Nat) : umfang315 .eigenmaechtig t v z = t := rfl

theorem umfang315_uebergabe (t v z : Nat) : umfang315 .uebergabeDurchInhaber t v z = min v z := rfl

/-- Bei der Übergabe erhält man nie mehr, als der Inhaber hatte. -/
theorem umfang315_hoechstens_vorhanden (t v z : Nat) : umfang315 .uebergabeDurchInhaber t v z ≤ v :=
  Nat.min_le_left v z

/-- Bei der Übergabe erhält man nie mehr, als durch Zeichen übergeben wurde. -/
theorem umfang315_hoechstens_uebergeben (t v z : Nat) : umfang315 .uebergabeDurchInhaber t v z ≤ z :=
  Nat.min_le_right v z

theorem umfang315_beispiel :
    umfang315 .uebergabeDurchInhaber 10 500 800 = 500 ∧ umfang315 .eigenmaechtig 10 500 800 = 10 := by decide

/-- § 316: Rechtmäßig ist der Besitz, wenn er auf einem gültigen Titel beruht, „das ist, auf einem zur Erwerbung tauglichen
    Rechtsgrunde“ (nach RS0028346 tauglich zum Erwerb des Rechts, das der Besitzer ausüben will); sonst unrechtmäßig. -/
def rechtmaessig316 (titelGueltig titelTauglichFuerAusgeuebtesRecht : Bool) : Bool :=
  titelGueltig && titelTauglichFuerAusgeuebtesRecht

theorem rechtmaessig316_gdw (g t : Bool) : rechtmaessig316 g t = true ↔ (g = true ∧ t = true) := by
  cases g <;> cases t <;> simp [rechtmaessig316]

theorem ohne_titel_unrechtmaessig316 (t : Bool) : rechtmaessig316 false t = false := rfl

end AustrianLawLean.ABGB.DinglicheRechteBesitz
