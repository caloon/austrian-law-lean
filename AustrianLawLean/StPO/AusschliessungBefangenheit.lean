import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StGB.Koerperverletzung

/-!
# Ausschließung und Befangenheit (§§ 43 bis 47 StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 43 (`NOR40105976`), § 44 (`NOR40050503`), § 45 (`NOR40105151`), § 46 (`NOR40050505`), § 47 (`NOR40105152`).

Das Modul rechnet, **wann ein Richter vom Verfahren ausgeschlossen ist** (§ 43: Angehörige und Rollen im Verfahren, Zeugenstellung, Zweifel an der Unparteilichkeit, Vorbefassung im Ermittlungsverfahren oder in einer anderen Instanz, Wiederaufnahme), **wie er vorzugehen hat** (§ 44: Enthaltung, unaufschiebbare Handlungen, Anzeige und Ablehnungsantrag), **wer über Ausschließung und Ablehnung entscheidet** (§ 45) und **wie das für Geschworene, Schöffen und Protokollführer sowie für Organe der Kriminalpolizei und der Staatsanwaltschaft gilt** (§§ 46, 47). Die Angehörigen sind die des § 72 StGB (`StGB.Koerperverletzung.istAngehoeriger72`).

Zitate:
* **§ 43 StPO:**
  * § 43 Abs 1 Satz 1: „Ein Richter ist vom gesamten Verfahren ausgeschlossen, wenn“
  * § 43 Abs 1 Z 1: „er selbst oder einer seiner Angehörigen (§ 72 StGB) im Verfahren Staatsanwalt, Privatankläger, Privatbeteiligter, Beschuldigter, Verteidiger oder Vertreter ist oder war oder durch die Straftat geschädigt worden sein könnte, wobei die durch Ehe begründete Eigenschaft einer Person als Angehörige auch dann aufrecht bleibt, wenn die Ehe nicht mehr besteht,“
  * § 43 Abs 1 Z 2: „er außerhalb seiner Dienstverrichtungen Zeuge der in Frage stehenden Handlung gewesen oder in der Sache als Zeuge oder Sachverständiger vernommen worden ist oder vernommen werden soll oder“
  * § 43 Abs 1 Z 3: „andere Gründe vorliegen, die geeignet sind, seine volle Unvoreingenommenheit und Unparteilichkeit in Zweifel zu ziehen.“
  * § 43 Abs 2: „Ein Richter ist außerdem vom Hauptverfahren ausgeschlossen, wenn er im Ermittlungsverfahren Beweise aufgenommen hat (§ 104), ein gegen den Beschuldigten gerichtetes Zwangsmittel bewilligt, über einen von ihm erhobenen Einspruch oder einen Antrag auf Einstellung entschieden oder an einer Entscheidung über die Fortführung des Verfahrens oder an einem Urteil mitgewirkt hat, das infolge eines Rechtsmittels oder Rechtsbehelfs aufgehoben wurde.“
  * § 43 Abs 3: „Ein Richter eines Rechtsmittelgerichts ist überdies ausgeschlossen, wenn er selbst oder einer seiner Angehörigen im Verfahren als Richter der ersten Instanz, ein Richter der ersten Instanz, wenn er selbst oder sein Angehöriger als Richter eines übergeordneten Gerichts tätig gewesen ist.“
  * § 43 Abs 4: „Ein Richter ist ebenso von der Entscheidung über einen Antrag auf Wiederaufnahme oder einen Antrag auf Erneuerung des Strafverfahrens (§ 363a) und von der Mitwirkung und Entscheidung im erneuerten Verfahren ausgeschlossen, wenn er im Verfahren bereits als Richter tätig gewesen ist.“
* **§ 44 StPO:**
  * § 44 Abs 1 Satz 1: „Bei Vorliegen eines Ausschließungsgrundes hat sich ein Richter im Verfahren bei sonstiger Nichtigkeit aller Handlungen zu enthalten.“
  * § 44 Abs 1 Satz 2: „Unaufschiebbare Handlungen hat er jedoch vorzunehmen, es sei denn, dass er gegen einen Angehörigen einzuschreiten hätte; in diesem Fall hat er das Verfahren unverzüglich abzutreten.“
  * § 44 Abs 2: „Ein Richter, dem ein Ausschließungsgrund bekannt wird, hat diesen sogleich dem Vorsteher oder Präsidenten des Gerichts, dem er angehört, der Vorsteher eines Bezirksgerichts und der Präsident eines Landesgerichts oder Oberlandesgerichts dem Präsidenten des jeweils übergeordneten Gerichts, der Präsident des Obersten Gerichtshofs dem Vizepräsidenten des Obersten Gerichtshofs (§ 3 Abs. 5 des Bundesgesetzes vom 19. Juni 1968 über den Obersten Gerichtshof) anzuzeigen.“
  * § 44 Abs 3 Satz 1: „Allen Beteiligten des Verfahrens steht der Antrag auf Ablehnung eines Richters wegen Ausschließung zu.“
  * § 44 Abs 3 Satz 2: „Er ist bei dem Richter einzubringen, dem die Ausschließung gemäß Abs. 2 anzuzeigen wäre.“
* **§ 45 StPO:**
  * § 45 Abs 1 Satz 1: „Über die Ausschließung hat der Richter zu entscheiden, dem sie nach § 44 Abs. 2 anzuzeigen ist, über die Ausschließung des Präsidenten, des Vizepräsidenten oder eines Mitglieds des Obersten Gerichtshofs jedoch der Oberste Gerichtshof in einem Dreiersenat.“
  * § 45 Abs 1 Satz 2: „Über einen während einer Verhandlung im Haupt- oder Rechtsmittelverfahren gestellten Antrag auf Ablehnung eines Richters hat das erkennende Gericht zu entscheiden.“
  * § 45 Abs 1 Satz 3: „Gleiches gilt, wenn der Antrag unmittelbar vor der Verhandlung gestellt wurde und eine rechtzeitige Entscheidung durch den Vorsteher oder Präsidenten nicht ohne ungebührliche Verzögerung der Verhandlung möglich ist.“
  * § 45 Abs 1 Satz 4: „Eine Entscheidung in der Verhandlung kann längstens bis vor Beginn der Schlussvorträge aufgeschoben werden.“
  * § 45 Abs 2 Satz 1: „Der Antrag ist als unzulässig zurückzuweisen, wenn er von einer Person eingebracht wurde, der er nicht zusteht.“
  * § 45 Abs 2 Satz 2: „Im Übrigen ist in der Sache zu entscheiden.“
  * § 45 Abs 2 Satz 3: „Wird auf Ausschließung erkannt, so ist der Richter oder das Gericht zu bezeichnen, dem die Sache übertragen wird; der ausgeschlossene Richter hat sich von diesem Zeitpunkt an bei sonstiger Nichtigkeit der Ausübung seines Amtes zu enthalten.“
  * § 45 Abs 3: „Gegen einen Beschluss nach Abs. 2 steht ein selbstständiges Rechtsmittel nicht zu.“
* **§ 46 StPO:**
  * § 46 Satz 1: „Für die Ausschließung und Ablehnung von Geschworenen und Schöffen sind die Bestimmungen über Richter sinngemäß mit der Maßgabe anzuwenden, dass über die Ablehnung der Vorsitzende des Geschworenen- oder Schöffengerichts zu entscheiden hat.“
  * § 46 Satz 2: „Für Protokollführer gelten die Ausschließungsgründe des § 43 Abs. 1; über ihre Ablehnung entscheidet der Richter oder der Vorsitzende des jeweiligen Senates.“
* **§ 47 StPO:**
  * § 47 Abs 1 Satz 1: „Jedes Organ der Kriminalpolizei und der Staatsanwaltschaft hat sich der Ausübung seines Amtes zu enthalten und seine Vertretung zu veranlassen,“
  * § 47 Abs 1 Z 1: „in Verfahren, in denen es selbst oder einer seiner Angehörigen (§ 72 StGB) als Beschuldigter, als Privatankläger, als Privatbeteiligter oder als deren Vertreter am Verfahren beteiligt ist oder war oder durch die Straftat geschädigt worden sein könnte, wobei die durch Ehe begründete Eigenschaft einer Person als Angehörige auch dann aufrecht bleibt, wenn die Ehe nicht mehr besteht,“
  * § 47 Abs 1 Z 2: „in Verfahren, in denen es als Organ der Kriminalpolizei zuvor Richter oder Staatsanwalt, als Staatsanwalt zuvor Richter oder Organ der Kriminalpolizei gewesen ist,“
  * § 47 Abs 1 Z 3: „wenn andere Gründe vorliegen, die geeignet sind, seine volle Unvoreingenommenheit und Unparteilichkeit in Zweifel zu ziehen.“
  * § 47 Abs 2: „Bei Gefahr im Verzug hat, wenn die Vertretung durch ein anderes Organ nicht sogleich bewirkt werden kann, auch das befangene Organ unaufschiebbare Amtshandlungen vorzunehmen, soweit es nicht gegen sich selbst oder gegen einen Angehörigen einzuschreiten hätte.“
  * § 47 Abs 3: „Über die Befangenheit hat der Leiter der Behörde, der das Organ angehört, im Fall der Befangenheit des Leiters dieser Behörde der Leiter der übergeordneten Behörde im Dienstaufsichtsweg zu entscheiden und das Erforderliche zu veranlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 43: 76 Treffer, § 44: 33, § 45: 44, § 46: 57, § 47: 77; die ersten zehn je Paragraph gelesen). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: § 43 RS0097037 (alte Zählung §§ 72 bis 74a; heute §§ 43 ff; Befangenheitsüberlegungen und Delegierung: siehe `StPO.OertlicheZustaendigkeit`), RS0045935 (zivilgerichtliche Entscheidung; Beispiele privater Beziehungen als Anwendung von RS0096914), RS0097075 (inhaltsgleich mit RS0097219 für § 73 alt); § 44 RS0096636, RS0088683, RS0097995, RS0097859, RS0096647, RS0096679, RS0111615 (Verteidiger und Rechtsmittel nach der früheren Zählung); § 45 RS0124803 (Anfechtung der Entscheidung des erkennenden Gerichts mit der Nichtigkeitsbeschwerde: späteres Paket), RS0071142 (Einsicht in Akten des Obersten Gerichtshofs, siehe `StPO.Akteneinsicht`), RS0096773 (Beratungsprotokoll, siehe `StPO.Akteneinsicht`); § 46 RS0097009, RS0097026, RS0096412, RS0096038, RS0096222, RS0096916, RS0096229, RS0097080, RS0120889, RS0097033 (alle zur Privatanklage nach der früheren Zählung); § 47 RS0050048, RS0096826, RS0096819 (Privatbeteiligter).

* **OGH RS0096914** (`ECLI:AT:OGH0002:1992:RS0096914`): »Befangenheit liegt vor, wenn ein Richter an eine Rechtssache nicht mit voller Unvoreingenommenheit und Unparteilichkeit herantritt, somit eine Hemmung zu unparteiischer Entscheidung durch sachfremde psychologische Motive gegeben ist. Es kommt nicht nur darauf an, ob sich der Richter befangen fühlt oder nicht, es genügt grundsätzlich schon der Anschein einer Befangenheit, wofür freilich zureichende Anhaltspunkte gegeben sein müssen, die geeignet sind, bei einem verständig würdigenden objektiven Beurteiler die volle Unbefangenheit in Zweifel zu ziehen.«
* **OGH RS0097054** (`ECLI:AT:OGH0002:1994:RS0097054`): »Zwar genügt zur Annahme einer Befangenheit - ohne dass es auf deren bloß subjektive Besorgnis entscheidend ankäme - bereits der äußere Anschein. Dieser muss indes so beschaffen sein, dass er bei einem unbeteiligten Beurteiler Anlass zu nicht bloß entfernt denkbaren, sondern vielmehr naheliegenden Zweifeln an der vollen Unbefangenheit des Richters bietet.«
* **OGH RS0096733** (`ECLI:AT:OGH0002:1967:RS0096733`): »Ein Berufsrichter oder Laienrichter ist nicht schon dann befangen, wenn er sich schon vor der Hauptverhandlung eine Meinung über den Fall gebildet hat, sondern nur dann, wenn eindeutig zu erkennen ist, dass er seine Meinung auch angesichts allfälliger gegenteiliger und seine Meinung widerlegender Verfahrensergebnisse zu ändern nicht gewillt sein werde. Keine Ablehnung einer Schöffin, weil sie Mitglied der SPÖ sei, die dem Südtiroler Freiheitskampf ablehnend gegenüberstehe.«
* **OGH RS0133886** (`ECLI:AT:OGH0002:2022:RS0133886`): »Dass ein Richter ein gegen Beteiligte anhängig gewesenes Strafverfahren erledigt hat, ist nicht per se geeignet, seine Unvoreingenommenheit und Unparteilichkeit in Zweifel zu setzen.«
* **OGH RS0118445** (`ECLI:AT:OGH0002:2003:RS0118445`): »Eine verfahrensrelevante Befangenheit des Vorsitzenden des Schwurgerichtshofes kann sich nur dadurch äußern, dass er das Verfahren in einer Weise leitet, die seine Unparteilichkeit und Unvoreingenommenheit in Frage stellt. Die Abweisung von Beweisanträgen ist nicht Sache des Vorsitzenden, sondern eine Entscheidung des Schwurgerichtshofes, also der drei Berufsrichter gemeinsam. Der darüber ergangene Beschluss ist mit Nichtigkeitsbeschwerde anfechtbar und stellt daher keinen Grund für eine Ablehnung dar.«
* **OGH RS0097082** (`ECLI:AT:OGH0002:1996:RS0097082`): »Die Ablehnung von Richtern muss auf Gründe gestützt werden, die geeignet sind, die volle Unbefangenheit der Abgelehnten in Zweifel zu ziehen. Diese Gründe müssen daher genau angegeben und nach Möglichkeit bescheinigt werden. Auf unsubstantiierte Pauschalvorwürfe ohne individuellen Gehalt ist daher nicht einzugehen.«
* **OGH RS0125375** (`ECLI:AT:OGH0002:2009:RS0125375`): »§ 43 Abs 2 StPO lässt keinen interpretativen Spielraum für eine Differenzierung zwischen Formal- und Sachurteilen (arg: „an einem Urteil mitgewirkt“), sodass beide gleichermaßen erfasst sind.«
* **OGH RS0124109** (`ECLI:AT:OGH0002:2008:RS0124109`): »Derjenige Hofrat des Obersten Gerichtshofs, der als Senatsmitglied des Oberlandesgerichts an der mit Nichtigkeitsbeschwerde zur Wahrung des Gesetzes angefochtenen Entscheidung beteiligt war, ist im Verfahren über diese Nichtigkeitsbeschwerde ausgeschlossen.«
* **OGH RS0097219** (`ECLI:AT:OGH0002:1986:RS0097219`): »Voraussetzung für die Ausschließung oder Ablehnung eines Richters (bzw Gerichtes) ist die konkret-aktuelle Kompetenz zur Entscheidung in dieser Sache.«
* **OGH RS0132907** (`ECLI:AT:OGH0002:2020:RS0132907`): »Voraussetzung für die Zulässigkeit eines Antrags auf Ablehnung eines Richters wegen Ausschließung ist dessen konkret-aktuelle Kompetenz zur Entscheidung in einer (anhängigen und noch nicht rechtskräftig beendeten) Sache des Ablehnungswerbers.«
* **OGH RS0126457** (`ECLI:AT:OGH0002:2010:RS0126457`): »„Ein Richter, dem ein Ausschließungsgrund bekannt wird, hat diesen sogleich“ der von § 44 Abs 2 StPO benannten Person anzuzeigen. Das gilt bei Bekanntwerden eines allein ein Senatsmitglied betreffenden Ausschließungsgrundes auch für die anderen Mitglieder des Senats.«
* **OGH RS0125766** (`ECLI:AT:OGH0002:2010:RS0125766`): »Der abweisenden Entscheidung über einen Ablehnungsantrag durch das nach §§ 45 Abs 1, 44 Abs 2 StPO dazu berufene Organ kommt für die Prüfung des Beschwerdevorbringens keine bindende Wirkung zu (WK-StPO § 281 Rz 131; WK-StPO § 45 Rz 13).«
* **OGH RS0124709** (`ECLI:AT:OGH0002:2009:RS0124709`): »Über die Ausschließung des Präsidenten des Oberlandesgerichts hat nach wie vor der Präsident/die Präsidentin des Obersten Gerichtshofs zu entscheiden, weil § 45 Abs 1 Satz 1 StPO in der seit 1. Juni 2009 geltenden Fassung diesen Fall nicht erfasst und nur die Entscheidung über die Ausschließung des Präsidenten, des Vizepräsidenten und eines Mitglieds des Obersten Gerichtshofs einem Dreiersenat überträgt.«
* **OGH RS0143733** (`ECLI:AT:OGH0002:2026:RS0143733`): »Über die Ablehnung des Präsidenten eines Oberlandesgerichts sowie aller Richter dieses Oberlandesgerichts entscheidet der Präsident des Obersten Gerichtshofs. Dies gilt jedenfalls dann, wenn es sich um einen gegen alle Richterinnen und Richter vorgebrachten identen ("strukturellen") Ablehnungsgrund handelt, der nur einheitlich beurteilt werden kann und bei dem eine individuelle Prüfung gerade nicht vorzunehmen ist.«
* **OGH RS0143708** (`ECLI:AT:OGH0002:2026:RS0143708`): »Der in § 45 Abs 3 StPO statuierte Rechtsmittelausschluss bringt zwangsläufig mit sich, dass die Entscheidung eines Präsidenten eines Oberlandesgerichts keiner weiteren Überprüfung im Instanzenweg zugänglich ist.«
* **OGH RS0125943** (`ECLI:AT:OGH0002:2010:RS0125943`): »Kann zufolge Ausschöpfung aller möglichen Vertreter des betroffenen Gerichts dessen Vorsteher oder Präsident seine Entscheidungskompetenz nicht wahrnehmen, hat das übergeordnete Gericht jenes Gericht zu bezeichnen, dem die Sache übertragen wird. Bei diesem wiederum ergeben sich die konkret zur Entscheidung berufenen Richter aufgrund dessen Geschäftsverteilung.«
* **OGH RS0127031** (`ECLI:AT:OGH0002:2011:RS0127031`): »Die behauptete Befangenheit eines Organs der Staatsanwaltschaft ist nicht vom Gericht zu beurteilen und tangiert dessen Sachentscheidung in der vom Staatsanwalt vertretenen Sache nicht.«
* **OGH RS0130055** (`ECLI:AT:OGH0002:2015:RS0130055`): »Allein aus dem Umstand, dass ein Sachverständiger bereits im Ermittlungsverfahren von der Staatsanwaltschaft beigezogen wurde, folgt nicht der generelle Ausschluss dieses Sachverständigen für die Bestellung in der Hauptverhandlung. Vielmehr ist auch bei dieser Verfahrenskonstellation im Rahmen einer Einzelfallprüfung eine allfällige Befangenheit anhand der Regelung des § 47 Abs 1 Z 3 StPO iVm § 126 Abs 4 erster Satz StPO zu beurteilen. Ein Antrag, einen im Ermittlungsverfahren über Auftrag der Staatsanwaltschaft tätig gewesenen Sachverständigen nicht auch für die Hauptverhandlung zu bestellen, muss demnach Anhaltspunkte aufzeigen, die im Zusammenhang mit der konkreten Tätigkeit dieses Sachverständigen im Ermittlungsverfahren gegen dessen völlige Neutralität sprechen.«
* **OGH RS0129955** (`ECLI:AT:OGH0002:2015:RS0129955`): »Die Behauptung von Befangenheit des Sachverständigen im Hauptverfahren aufgrund seiner Tätigkeit im Auftrag der Staatsanwaltschaft im Ermittlungsverfahren macht den Grund des § 47 Abs 1 Z 3 (iVm § 126 Abs 4 erster Satz) StPO, nicht aber jenen der Z 2 geltend, steht doch keine vormalige Tätigkeit des Sachverständigen als Organ der Kriminalpolizei, als Staatsanwalt oder als Richter in Rede.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚ausgeschlossen, wenn‘ (§ 43 Abs 1, 2, 3, 4):** Die Gründe sind hinreichend: Liegt einer vor, ist der Richter ausgeschlossen; liegt keiner vor, sagt der Text nichts (nicht geregelt, `richterAusgeschlossen`).
* **Ehe (§ 43 Abs 1 Z 1, § 47 Abs 1 Z 1):** Die durch Ehe begründete Eigenschaft als Angehöriger bleibt auch nach Auflösung der Ehe aufrecht. Das Modell hat dafür die Eingabe `Person.nachAufloesungDerEhe` (die Ehe besteht nicht mehr, `beziehung` ist die, welche die Ehe begründet hat): sie zählt als Angehöriger, wenn die Beziehung durch Ehe begründet sein kann (Ehegatte, Verwandte und Verschwägerte, Geschwister, sonstige Angehörige), nicht bei eingetragenem Partner, Lebensgefährten und Fremden. Ob die Eigenschaft tatsächlich durch Ehe begründet war, ist Eingabe. Die Klausel steht im Gesetz nur in Z 1 der §§ 43 und 47; `ausschlussAbs3` benutzt dieselbe `Person`, ohne dass der Text dort die Klausel nennt (Lesart: § 72 StGB als Ganzes, wie in Z 1).
* **‚Sein könnte‘ (§ 43 Abs 1 Z 1, § 47 Abs 1 Z 1):** Ob jemand durch die Straftat geschädigt worden sein könnte, ist eine Wertung (offen, solange sie offen ist).
* **Die Rolle des Staatsanwalts (§ 47 Abs 1 Z 1):** Anders als § 43 Abs 1 Z 1 nennt Z 1 hier Staatsanwalt und Verteidiger nicht, sondern Beschuldigter, Privatankläger, Privatbeteiligter und Vertreter; das Modell folgt dem Text.
* **‚Sinngemäß‘ (§ 46 Satz 1):** Für Geschworene und Schöffen gelten die Bestimmungen über Richter sinngemäß; das Modell nimmt alle vier Absätze des § 43 als anwendbar an, ohne den Rechtsmittelrichter des Abs 3 auf Laien zu übertragen (`gruendeAnwendbar`).

## Befunde

* **Ausschlussgründe (`ausschluss_beispiele`, `richter_ausgeschlossen_beispiele`):** Angehörige und Rollen, Zeugenstellung, Zweifel (Anschein genügt, aber nur bei zureichenden, naheliegenden Anhaltspunkten), Vorbefassung (Abs 2 auch bei Formalurteil, RS0125375), Instanzidentität (Abs 3), Wiederaufnahme (Abs 4).
* **Anzeige und Entscheidung (`befangenheit_anzeige_beispiele`, `entscheider_beispiele`):** Richter zeigen dem Vorsteher oder Präsidenten an; Vorsteher und Präsidenten dem Präsidenten des übergeordneten Gerichts; der Präsident des Obersten Gerichtshofs dem Vizepräsidenten; über Mitglieder des Obersten Gerichtshofs entscheidet ein Dreiersenat, über einen Antrag in der Verhandlung das erkennende Gericht.
* **Ehe (`ehe_aufgeloest_bleibt_angehoerig`, `ehe_aufgeloest_beispiele`, `organ_ehe_beispiele`):** Die durch Ehe begründete Eigenschaft als Angehöriger bleibt nach Auflösung der Ehe aufrecht: ein früherer Ehegatte als Beschuldigter schließt den Richter aus (§ 43 Abs 1 Z 1) und verpflichtet Organe zur Enthaltung (§ 47 Abs 1 Z 1); Lebensgefährte und eingetragener Partner nach Ende der Beziehung nicht.
* **Geschworene, Schöffen, Protokollführer, Organe (`laien_protokollfuehrer_beispiele`, `organ_beispiele`):** Die Gründe des § 43 gelten sinngemäß; für Protokollführer nur Abs 1.

**Annahmen:** Der Präsident des Obersten Gerichtshofs wird durch Stufe `obersterGerichtshof` und `leitung := true` ausgedrückt; Vorsteher eines Bezirksgerichts durch Stufe `bezirksgericht` und `leitung := true`.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-19-stpo-paket-02.md`).

## Nicht modelliert

Keine; alle Sätze der §§ 43 bis 47 sind gerechnet (§ 47 Abs 1 Satz 1: Enthaltung `organMussSichEnthalten` und Veranlassung der Vertretung `organMussVertretungVeranlassen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43 bis 47 StPO, OGH RS0096914, RS0097054, RS0125375, RS0124709, RS0126457, RS0127031 | `ausschluss_beispiele`, `richter_ausgeschlossen_beispiele`, `befangenheit_anzeige_beispiele`, `entscheider_beispiele`, `organ_beispiele`

namespace AustrianLawLean.StPO.AusschliessungBefangenheit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.StGB.Koerperverletzung (Beziehung istAngehoeriger72)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 43: Gründe der Ausschließung -/

/-- Wer im Verfahren eine Rolle hat: der Richter selbst oder einer seiner Angehörigen (§ 72 StGB). -/
inductive Person where
  | selbst
  /-- Ein Angehöriger nach § 72 StGB (Beziehung, wie sie jetzt besteht). -/
  | angehoeriger (beziehung : Beziehung)
  /-- Eine Person, deren Eigenschaft als Angehörige durch Ehe begründet wurde und deren Ehe nicht mehr besteht (aufgelöst, geschieden, für nichtig erklärt). `beziehung` ist die Beziehung, die die Ehe begründet hat
      (Ehegatte, Verschwägerter, Schwager und dergleichen); eingetragener Partner, Lebensgefährte und Fremde sind nicht durch Ehe begründet. -/
  | nachAufloesungDerEhe (beziehung : Beziehung)
  deriving DecidableEq, Repr

/-- Zählt die Person als der Richter selbst oder als dessen Angehöriger nach § 72 StGB? Nach § 43 Abs 1 Z 1 und § 47 Abs 1 Z 1 bleibt die durch Ehe begründete Eigenschaft auch aufrecht, wenn die Ehe nicht mehr besteht
    (`Person.nachAufloesungDerEhe`). -/
def Person.zaehlt : Person → Bool
  | .selbst => true
  | .angehoeriger b => istAngehoeriger72 b
  | .nachAufloesungDerEhe b =>
    match b with
    | .fremd | .eingetragenerPartner | .lebensgefaehrte => false
    | .geradeLinie | .ehegatte | .geschwister | .sonstigerAngehoeriger => true

/-- § 43 Abs 1 Z 1: Der Richter ist ausgeschlossen, wenn er selbst oder einer seiner Angehörigen im Verfahren Staatsanwalt, Privatankläger, Privatbeteiligter, Beschuldigter, Verteidiger oder Vertreter ist oder
    war (`istOderWarBeteiligt`: eine dieser Rollen) oder durch die Straftat geschädigt worden sein könnte (`geschaedigtWordenSeinKoennte`, Wertung). Die durch Ehe begründete Eigenschaft als Angehöriger bleibt auch dann
    aufrecht, wenn die Ehe nicht mehr besteht (`Person.nachAufloesungDerEhe`, `Person.zaehlt`).
    * @key p43/abs1/satz1
    * @key p43/abs1/z1 -/
def ausschlussZ1 (p : Person) (istOderWarBeteiligt : Bool) (geschaedigtWordenSeinKoennte : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool p.zaehlt) (Wertung.oder (Wertung.ofBool istOderWarBeteiligt) geschaedigtWordenSeinKoennte)

/-- § 43 Abs 1 Z 2: Der Richter ist ausgeschlossen, wenn er außerhalb seiner Dienstverrichtungen Zeuge der in Frage stehenden Handlung gewesen oder in der Sache als Zeuge oder Sachverständiger vernommen worden
    ist oder vernommen werden soll.
    * @key p43/abs1/z2 -/
def ausschlussZ2 (zeugeDerHandlungAusserDienst vernommenOderZuVernehmen : Bool) : Wertung := Wertung.ofBool (zeugeDerHandlungAusserDienst || vernommenOderZuVernehmen)

/-- Ein Anlass, der Zweifel an der vollen Unvoreingenommenheit und Unparteilichkeit des Richters begründen soll. -/
inductive Anlass where
  /-- Ein Umstand mit zureichenden Anhaltspunkten, der bei einem verständig würdigenden Beurteiler naheliegende Zweifel weckt (RS0096914, RS0097054); die Wertung gibt an, ob er so beschaffen ist. -/
  | anhaltspunkte (naheliegend : Wertung)
  /-- Der Richter hat sich vor der Hauptverhandlung eine Meinung gebildet: nur befangen, wenn eindeutig ist, dass er sie auch gegenteiligen Verfahrensergebnissen nicht anpassen wird (RS0096733). -/
  | meinungVorHauptverhandlung (nichtGewilltZuAendern : Wertung)
  /-- Der Richter hat ein gegen Beteiligte anhängig gewesenes Strafverfahren erledigt: allein nicht (RS0133886). -/
  | erledigungVerfahrenGegenBeteiligte
  /-- Die Abweisung von Beweisanträgen durch das Gericht: kein Grund für eine Ablehnung des Vorsitzenden (RS0118445). -/
  | abweisungVonBeweisantraegen
  /-- Unsubstantiierte Pauschalvorwürfe ohne individuellen Gehalt (RS0097082). -/
  | pauschalvorwurf
  deriving DecidableEq, Repr

/-- Wertung des Anlasses: Hat er Gewicht für Z 3? Anhaltspunkte und Meinungsbildung nach ihrer Wertung, die übrigen Anlässe allein nicht. -/
def Anlass.gewicht : Anlass → Wertung
  | .anhaltspunkte w => w
  | .meinungVorHauptverhandlung w => w
  | .erledigungVerfahrenGegenBeteiligte => .nein
  | .abweisungVonBeweisantraegen => .nein
  | .pauschalvorwurf => .nein

/-- § 43 Abs 1 Z 3: Der Richter ist ausgeschlossen, wenn andere Gründe vorliegen, die geeignet sind, seine volle Unvoreingenommenheit und Unparteilichkeit in Zweifel zu ziehen. Es genügt schon der Anschein
    (RS0096914); die Gründe müssen so beschaffen sein, dass sie naheliegende, nicht bloß entfernt denkbare Zweifel wecken (RS0097054).
    * @key p43/abs1/z3 -/
def ausschlussZ3 (a : Anlass) : Wertung := a.gewicht

/-- Eine Tätigkeit im Ermittlungsverfahren oder in einer früheren Entscheidung, die den Richter vom Hauptverfahren ausschließt (§ 43 Abs 2). -/
inductive Vortaetigkeit where
  /-- Beweise aufgenommen (§ 104). -/
  | beweisaufnahme
  /-- Ein gegen den Beschuldigten gerichtetes Zwangsmittel bewilligt. -/
  | zwangsmittelBewilligt
  /-- Über einen von ihm erhobenen Einspruch oder einen Antrag auf Einstellung entschieden. -/
  | einspruchOderEinstellungsantragEntschieden
  /-- An einer Entscheidung über die Fortführung des Verfahrens mitgewirkt. -/
  | fortfuehrungMitgewirkt
  /-- An einem Urteil mitgewirkt, das infolge eines Rechtsmittels oder Rechtsbehelfs aufgehoben wurde (auch ein Formalurteil, RS0125375). -/
  | urteilMitgewirkt (aufgehoben : Bool)
  deriving DecidableEq, Repr

/-- Schließt die Vortätigkeit vom Hauptverfahren aus? Das Urteil nur, wenn es infolge eines Rechtsmittels oder Rechtsbehelfs aufgehoben wurde. -/
def Vortaetigkeit.schliesstAus : Vortaetigkeit → Bool
  | .urteilMitgewirkt aufgehoben => aufgehoben
  | _ => true

/-- § 43 Abs 2: Ein Richter ist außerdem vom Hauptverfahren ausgeschlossen, wenn eine der Vortätigkeiten vorliegt (nicht vom Ermittlungsverfahren und Rechtsmittelverfahren; das Modell rechnet nur das Hauptverfahren).
    * @key p43/abs2 -/
def ausschlussAbs2 (vortaetigkeiten : List Vortaetigkeit) : Wertung := Wertung.ofBool (vortaetigkeiten.any Vortaetigkeit.schliesstAus)

/-- In welcher Instanz entscheidet der Richter? -/
inductive Instanz where
  | ersteInstanz
  | rechtsmittelgericht
  deriving DecidableEq, Repr

/-- § 43 Abs 3: Ein Richter eines Rechtsmittelgerichts ist überdies ausgeschlossen, wenn er selbst oder einer seiner Angehörigen im Verfahren als Richter der ersten Instanz, ein Richter der ersten Instanz, wenn er selbst
    oder sein Angehöriger als Richter eines übergeordneten Gerichts tätig gewesen ist.
    * @key p43/abs3 -/
def ausschlussAbs3 (eigeneInstanz : Instanz) (p : Person) (taetigInErsterInstanz taetigImUebergeordnetenGericht : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool p.zaehlt)
    (Wertung.ofBool (match eigeneInstanz with
      | .rechtsmittelgericht => taetigInErsterInstanz
      | .ersteInstanz => taetigImUebergeordnetenGericht))

/-- § 43 Abs 4: Ein Richter ist ebenso von der Entscheidung über einen Antrag auf Wiederaufnahme oder auf Erneuerung des Strafverfahrens (§ 363a) und von der Mitwirkung und Entscheidung im erneuerten Verfahren
    ausgeschlossen, wenn er im Verfahren bereits als Richter tätig gewesen ist.
    * @key p43/abs4 -/
def ausschlussAbs4 (bereitsAlsRichterImVerfahrenTaetig : Bool) : Wertung := Wertung.ofBool bereitsAlsRichterImVerfahrenTaetig

/-- Ist der Richter ausgeschlossen? Ja, wenn einer der Gründe vorliegt (hinreichend); sonst sagt der Text nichts. -/
def richterAusgeschlossen (gruende : List Wertung) : Ausgang :=
  vonWertungHinreichend (gruende.foldl Wertung.oder .nein)

/-- Beispiele zu § 43: Ein Angehöriger als Beschuldigter schließt aus; eine Meinung vor der Hauptverhandlung allein nicht; Pauschalvorwürfe nicht; ein aufgehobenes Urteil schließt aus; ein Richter der ersten
    Instanz mit einem Angehörigen im übergeordneten Gericht ist ausgeschlossen. -/
theorem ausschluss_beispiele :
    ausschlussZ1 (.angehoeriger .ehegatte) true .nein = .ja ∧ ausschlussZ1 (.angehoeriger .fremd) true .nein = .nein ∧ ausschlussZ1 .selbst false .offen = .offen ∧
    ausschlussZ1 .selbst false .ja = .ja ∧ ausschlussZ2 true false = .ja ∧ ausschlussZ2 false false = .nein ∧
    ausschlussZ3 (.anhaltspunkte .ja) = .ja ∧ ausschlussZ3 (.anhaltspunkte .offen) = .offen ∧ ausschlussZ3 (.anhaltspunkte .nein) = .nein ∧
    ausschlussZ3 (.meinungVorHauptverhandlung .ja) = .ja ∧ ausschlussZ3 (.meinungVorHauptverhandlung .offen) = .offen ∧ ausschlussZ3 (.meinungVorHauptverhandlung .nein) = .nein ∧
    ausschlussZ3 .pauschalvorwurf = .nein ∧
    ausschlussZ3 .erledigungVerfahrenGegenBeteiligte = .nein ∧ ausschlussZ3 .abweisungVonBeweisantraegen = .nein ∧
    ausschlussAbs2 [.beweisaufnahme] = .ja ∧ ausschlussAbs2 [.urteilMitgewirkt true] = .ja ∧ ausschlussAbs2 [.urteilMitgewirkt false] = .nein ∧ ausschlussAbs2 [] = .nein ∧
    ausschlussAbs3 .rechtsmittelgericht .selbst true false = .ja ∧ ausschlussAbs3 .ersteInstanz (.angehoeriger .geschwister) false true = .ja ∧
    ausschlussAbs3 .rechtsmittelgericht .selbst false true = .nein ∧ ausschlussAbs4 true = .ja := by
  decide

/-- § 43 Abs 1 Z 1 und § 47 Abs 1 Z 1, Satzteil „wobei die durch Ehe begründete Eigenschaft einer Person als Angehörige auch dann aufrecht bleibt, wenn die Ehe nicht mehr besteht“: Ein früherer Ehegatte oder
    Verschwägerter, dessen Ehe nicht mehr besteht, zählt weiter als Angehöriger (Z 1 ist erfüllt, wenn er im Verfahren Beschuldigter war); ohne die Klausel (`Beziehung.fremd`, die Lage nach der Scheidung) wäre er es nicht.
    Eine nicht durch Ehe begründete Beziehung (Lebensgefährte, eingetragener Partner) bleibt nicht auf Grund dieser Klausel aufrecht. Gilt für den Richter (§ 43) und über `organAusschlussZ1` ebenso für Organe der Kriminalpolizei und der
    Staatsanwaltschaft (§ 47; `organ_ehe_beispiele`). Allsatz über die durch Ehe begründbaren Beziehungen und über die Rollen. -/
theorem ehe_aufgeloest_bleibt_angehoerig (b : Beziehung) (hb : b ≠ .fremd ∧ b ≠ .eingetragenerPartner ∧ b ≠ .lebensgefaehrte)
    (rolle : Bool) (w : Wertung) :
    ausschlussZ1 (.nachAufloesungDerEhe b) rolle w = ausschlussZ1 (.angehoeriger .ehegatte) rolle w := by
  obtain ⟨h1, h2, h3⟩ := hb
  cases b <;> simp_all [ausschlussZ1, Person.zaehlt, istAngehoeriger72]

/-- Beispiele zur Ehe: Der Ehegatte nach aufgelöster Ehe als Beschuldigter schließt aus (Z 1), als Fremder gerechnet (ohne die Klausel) nicht; der Lebensgefährte nach Ende der Beziehung nicht; -/
theorem ehe_aufgeloest_beispiele :
    ausschlussZ1 (.nachAufloesungDerEhe .ehegatte) true .nein = .ja ∧ ausschlussZ1 (.angehoeriger .fremd) true .nein = .nein ∧
    ausschlussZ1 (.nachAufloesungDerEhe .sonstigerAngehoeriger) true .nein = .ja ∧
    ausschlussZ1 (.nachAufloesungDerEhe .lebensgefaehrte) true .nein = .nein ∧ ausschlussZ1 (.nachAufloesungDerEhe .eingetragenerPartner) true .nein = .nein ∧
    ausschlussZ1 (.nachAufloesungDerEhe .fremd) true .nein = .nein ∧ ausschlussZ1 (.nachAufloesungDerEhe .ehegatte) false .offen = .offen ∧
    ausschlussZ1 (.nachAufloesungDerEhe .ehegatte) false .ja = .ja ∧
    ausschlussAbs3 .rechtsmittelgericht (.nachAufloesungDerEhe .ehegatte) true false = .ja := by
  decide

/-- Beispiele zu den Folgen: Liegt ein Grund vor, ist der Richter ausgeschlossen (`besteht`), sonst nicht geregelt; ist ein Grund offen und keiner sicher, bleibt es offen. -/
theorem richter_ausgeschlossen_beispiele :
    richterAusgeschlossen [.nein, .ja] = .besteht ∧ richterAusgeschlossen [.nein, .nein] = .nichtGeregelt ∧ richterAusgeschlossen [.nein, .offen] = .offen ∧
    richterAusgeschlossen [] = .nichtGeregelt := by
  decide

/-! ## § 44: Enthaltung, Anzeige, Ablehnungsantrag -/

/-- Die Funktion des Gerichtsorgans, das etwas anzuzeigen hat oder dem etwas anzuzeigen ist. -/
inductive Funktion where
  | vorsteher
  | praesident
  | vizepraesident
  deriving DecidableEq, Repr

/-- Der Adressat einer Anzeige: die Funktion und die Stufe des Gerichts. -/
structure Adressat where
  stufe : Gerichtsstufe
  funktion : Funktion
  deriving DecidableEq, Repr

/-- § 44 Abs 2: Ein Richter, dem ein Ausschließungsgrund bekannt wird, hat diesen sogleich dem Vorsteher oder Präsidenten des Gerichts, dem er angehört, anzuzeigen; der Vorsteher eines Bezirksgerichts und der
    Präsident eines Landesgerichts oder Oberlandesgerichts dem Präsidenten des jeweils übergeordneten Gerichts, der Präsident des Obersten Gerichtshofs dem Vizepräsidenten. Der Richter am Bezirksgericht zeigt dem
    Vorsteher an, die Richter der anderen Gerichte dem Präsidenten.
    * @key p44/abs2 -/
def anzeigeAn (stufe : Gerichtsstufe) (leitung : Bool) : Adressat :=
  match stufe, leitung with
  | .bezirksgericht, false => ⟨.bezirksgericht, .vorsteher⟩
  | .bezirksgericht, true => ⟨.landesgericht, .praesident⟩
  | .landesgericht, false => ⟨.landesgericht, .praesident⟩
  | .landesgericht, true => ⟨.oberlandesgericht, .praesident⟩
  | .oberlandesgericht, false => ⟨.oberlandesgericht, .praesident⟩
  | .oberlandesgericht, true => ⟨.obersterGerichtshof, .praesident⟩
  | .obersterGerichtshof, false => ⟨.obersterGerichtshof, .praesident⟩
  | .obersterGerichtshof, true => ⟨.obersterGerichtshof, .vizepraesident⟩

/-- Die Anzeige ist Pflicht, sobald der Ausschließungsgrund bekannt ist; das gilt nach RS0126457 auch für die anderen Mitglieder eines Senats, wenn der Grund allein ein Senatsmitglied betrifft (daher kein
    Parameter dafür).
    * Rechtsprechung zu § 44 Abs 2. -/
def anzeigepflicht (grundBekannt : Bool) : Ausgang := hinreichend grundBekannt

/-- § 44 Abs 1 Satz 1: Bei Vorliegen eines Ausschließungsgrundes hat sich ein Richter im Verfahren bei sonstiger Nichtigkeit aller Handlungen zu enthalten.
    * @key p44/abs1/satz1 -/
def richterMussSichEnthalten (ausschliessungsgrund : Bool) : Ausgang := hinreichend ausschliessungsgrund

/-- § 44 Abs 1 Satz 2: Unaufschiebbare Handlungen hat er jedoch vorzunehmen, es sei denn, er hätte gegen einen Angehörigen einzuschreiten; dann hat er das Verfahren unverzüglich abzutreten (ausgeschlossen: keine Handlung,
    stattdessen Abtretung).
    * @key p44/abs1/satz2 -/
def unaufschiebbareHandlung (unaufschiebbar gegenAngehoerigenEinzuschreiten : Bool) : Ausgang :=
  if !unaufschiebbar then .nichtGeregelt else if gegenAngehoerigenEinzuschreiten then .ausgeschlossen else .besteht

/-- § 44 Abs 3 Satz 1: Allen Beteiligten des Verfahrens steht der Antrag auf Ablehnung eines Richters wegen Ausschließung zu; er ist nur zulässig, wenn der Richter in der anhängigen, nicht rechtskräftig beendeten
    Sache konkret-aktuell zur Entscheidung berufen ist (RS0097219, RS0132907) und die Gründe genau angegeben sind (RS0097082); alle drei sind notwendige Bedingungen.
    * @key p44/abs3/satz1 -/
def ablehnungsantragZulaessig (beteiligter konkretAktuelleKompetenz grundeSubstantiiert : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (beteiligter && konkretAktuelleKompetenz && grundeSubstantiiert))

/-- § 44 Abs 3 Satz 2: Der Antrag ist bei dem Richter einzubringen, dem die Ausschließung gemäß Abs 2 anzuzeigen wäre (derselbe Adressat wie die Anzeige).
    * @key p44/abs3/satz2 -/
def antragEinzubringenBei (stufe : Gerichtsstufe) (leitung : Bool) : Adressat := anzeigeAn stufe leitung

/-- Beispiele zu § 44: Wer anzeigt und wem; die Enthaltung ist Pflicht, unaufschiebbare Handlungen nicht gegen Angehörige; ein Ablehnungsantrag braucht Beteiligten, aktuelle Kompetenz und Substanz. -/
theorem befangenheit_anzeige_beispiele :
    anzeigeAn .bezirksgericht false = ⟨.bezirksgericht, .vorsteher⟩ ∧ anzeigeAn .bezirksgericht true = ⟨.landesgericht, .praesident⟩ ∧
    anzeigeAn .landesgericht false = ⟨.landesgericht, .praesident⟩ ∧ anzeigeAn .landesgericht true = ⟨.oberlandesgericht, .praesident⟩ ∧
    anzeigeAn .oberlandesgericht true = ⟨.obersterGerichtshof, .praesident⟩ ∧ anzeigeAn .obersterGerichtshof true = ⟨.obersterGerichtshof, .vizepraesident⟩ ∧
    antragEinzubringenBei .landesgericht false = ⟨.landesgericht, .praesident⟩ ∧
    anzeigepflicht true = .besteht ∧ anzeigepflicht false = .nichtGeregelt ∧ richterMussSichEnthalten true = .besteht ∧
    unaufschiebbareHandlung true false = .besteht ∧ unaufschiebbareHandlung true true = .ausgeschlossen ∧ unaufschiebbareHandlung false false = .nichtGeregelt ∧
    ablehnungsantragZulaessig true true true = .nichtGeregelt ∧ ablehnungsantragZulaessig false true true = .ausgeschlossen ∧
    ablehnungsantragZulaessig true false true = .ausgeschlossen ∧ ablehnungsantragZulaessig true true false = .ausgeschlossen := by
  decide

/-! ## § 45: Entscheidung über Ausschließung und Ablehnung -/

/-- Wer über die Ausschließung oder Ablehnung entscheidet. -/
inductive Entscheider where
  /-- Der Richter (Vorsteher, Präsident), dem sie nach § 44 Abs 2 anzuzeigen ist. -/
  | adressat (a : Adressat)
  /-- Der Oberste Gerichtshof in einem Dreiersenat. -/
  | dreiersenatOberster
  /-- Das erkennende Gericht (§ 45 Abs 1 Satz 2, 3). -/
  | erkennendesGericht
  deriving DecidableEq, Repr

/-- § 45 Abs 1 Satz 1 bis 3: Über die Ausschließung entscheidet der Richter, dem sie nach § 44 Abs 2 anzuzeigen ist, über die Ausschließung des Präsidenten, des Vizepräsidenten oder eines Mitglieds des Obersten
    Gerichtshofs jedoch der Oberste Gerichtshof in einem Dreiersenat (nicht über den Präsidenten eines Oberlandesgerichts: dort entscheidet der Präsident des Obersten Gerichtshofs, RS0124709, RS0143733). Über
    einen während einer Verhandlung im Haupt- oder Rechtsmittelverfahren gestellten Antrag entscheidet das erkennende Gericht, ebenso bei einem Antrag unmittelbar vor der Verhandlung, wenn eine rechtzeitige
    Entscheidung des Vorstehers oder Präsidenten nicht ohne ungebührliche Verzögerung möglich ist.
    * @key p45/abs1/satz1
    * @key p45/abs1/satz2
    * @key p45/abs1/satz3 -/
def entscheiderUeberAusschliessung (stufe : Gerichtsstufe) (leitung : Bool) (antragWaehrendVerhandlung antragUnmittelbarVorVerhandlungOhneRechtzeitigeEntscheidung : Bool) : Entscheider :=
  if antragWaehrendVerhandlung || antragUnmittelbarVorVerhandlungOhneRechtzeitigeEntscheidung then .erkennendesGericht
  else if stufe = .obersterGerichtshof then .dreiersenatOberster
  else .adressat (anzeigeAn stufe leitung)

/-- § 45 Abs 1 Satz 4: Eine Entscheidung in der Verhandlung kann längstens bis vor Beginn der Schlussvorträge aufgeschoben werden; nach deren Beginn ist ein Aufschub ausgeschlossen.
    * @key p45/abs1/satz4 -/
def aufschubZulaessig (schlussvortraegeBegonnen : Bool) : Ausgang := vonWertungNotwendig (Wertung.ofBool !schlussvortraegeBegonnen)

/-- Wie der Antrag erledigt wird. -/
inductive Erledigung where
  | zurueckweisungAlsUnzulaessig
  | entscheidungInDerSache
  deriving DecidableEq, Repr

/-- § 45 Abs 2 Satz 1 und 2: Der Antrag ist als unzulässig zurückzuweisen, wenn er von einer Person eingebracht wurde, der er nicht zusteht; im Übrigen ist in der Sache zu entscheiden. -/
def erledigungDesAntrags (antragsteller : Bool) : Erledigung :=
  if antragsteller then .entscheidungInDerSache else .zurueckweisungAlsUnzulaessig

/-- § 45 Abs 2 Satz 3: Wird auf Ausschließung erkannt, ist der Richter oder das Gericht zu bezeichnen, dem die Sache übertragen wird; der ausgeschlossene Richter hat sich von diesem Zeitpunkt an bei sonstiger Nichtigkeit
    der Ausübung seines Amtes zu enthalten. Kann der Vorsteher oder Präsident die Entscheidung mangels Vertreter nicht wahrnehmen, bezeichnet das übergeordnete Gericht das Gericht (RS0125943).
    * @key p45/abs2/satz1
    * @key p45/abs2/satz2
    * @key p45/abs2/satz3 -/
def uebertragungBezeichnen (aufAusschliessungErkannt : Bool) : Ausgang := hinreichend aufAusschliessungErkannt

/-- § 45 Abs 3: Gegen einen Beschluss nach Abs 2 steht ein selbstständiges Rechtsmittel nicht zu; für andere Beschlüsse sagt der Absatz nichts. Die abweisende Entscheidung des nach §§ 45 Abs 1, 44 Abs 2
    zuständigen Organs bindet bei der Prüfung einer Beschwerde nicht (RS0125766).
    * @key p45/abs3 -/
def selbststaendigesRechtsmittel (istBeschlussNachAbs2 : Bool) : Ausgang := if istBeschlussNachAbs2 then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 45: Der Präsident des Obersten Gerichtshofs wie ein Mitglied: Dreiersenat; der Präsident eines Oberlandesgerichts: der Präsident des Obersten Gerichtshofs; Antrag in der Verhandlung: das
    erkennende Gericht; Antrag von Unberechtigten: Zurückweisung; ohne Rechtsmittel; kein Aufschub nach den Schlussvorträgen. -/
theorem entscheider_beispiele :
    entscheiderUeberAusschliessung .obersterGerichtshof true false false = .dreiersenatOberster ∧
    entscheiderUeberAusschliessung .obersterGerichtshof false false false = .dreiersenatOberster ∧
    entscheiderUeberAusschliessung .oberlandesgericht true false false = .adressat ⟨.obersterGerichtshof, .praesident⟩ ∧
    entscheiderUeberAusschliessung .landesgericht false false false = .adressat ⟨.landesgericht, .praesident⟩ ∧
    entscheiderUeberAusschliessung .landesgericht false true false = .erkennendesGericht ∧ entscheiderUeberAusschliessung .landesgericht false false true = .erkennendesGericht ∧
    aufschubZulaessig false = .nichtGeregelt ∧ aufschubZulaessig true = .ausgeschlossen ∧
    erledigungDesAntrags false = .zurueckweisungAlsUnzulaessig ∧ erledigungDesAntrags true = .entscheidungInDerSache ∧
    uebertragungBezeichnen true = .besteht ∧ selbststaendigesRechtsmittel true = .ausgeschlossen ∧ selbststaendigesRechtsmittel false = .nichtGeregelt := by
  decide

/-! ## §§ 46, 47: Geschworene, Schöffen, Protokollführer, Organe -/

/-- Wer außer dem Richter ausgeschlossen oder abgelehnt werden kann. -/
inductive Betroffener where
  | richter
  | geschworenerOderSchoeffe
  | protokollfuehrer
  deriving DecidableEq, Repr

/-- § 46: Für Geschworene und Schöffen gelten die Bestimmungen über Richter sinngemäß; für Protokollführer die Ausschließungsgründe des § 43 Abs 1 (für die anderen Absätze sagt der Text nichts). `absatz` ist der Absatz
    des § 43.
    * @key p46/t1/satz1
    * @key p46/t1/satz2 -/
def gruendeAnwendbar (b : Betroffener) (absatzDes43 : Nat) : Ausgang :=
  match b with
  | .richter | .geschworenerOderSchoeffe => if 1 ≤ absatzDes43 ∧ absatzDes43 ≤ 4 then .besteht else .nichtGeregelt
  | .protokollfuehrer => if absatzDes43 = 1 then .besteht else .nichtGeregelt

/-- Wer über die Ablehnung entscheidet. -/
inductive Ablehnungsentscheider where
  /-- Nach § 45 (Vorsteher oder Präsident, Dreiersenat, erkennendes Gericht). -/
  | nachParagraph45
  /-- Der Vorsitzende des Geschworenen- oder Schöffengerichts. -/
  | vorsitzenderDesGerichts
  /-- Der Richter oder der Vorsitzende des jeweiligen Senates. -/
  | richterOderVorsitzenderDesSenates
  deriving DecidableEq, Repr

/-- § 46: Über die Ablehnung von Geschworenen und Schöffen entscheidet der Vorsitzende des Geschworenen- oder Schöffengerichts; über die von Protokollführern der Richter oder der Vorsitzende des jeweiligen Senates. -/
def entscheiderAblehnung (b : Betroffener) : Ablehnungsentscheider :=
  match b with
  | .richter => .nachParagraph45
  | .geschworenerOderSchoeffe => .vorsitzenderDesGerichts
  | .protokollfuehrer => .richterOderVorsitzenderDesSenates

/-- Beispiele zu § 46. -/
theorem laien_protokollfuehrer_beispiele :
    gruendeAnwendbar .geschworenerOderSchoeffe 3 = .besteht ∧ gruendeAnwendbar .protokollfuehrer 1 = .besteht ∧ gruendeAnwendbar .protokollfuehrer 2 = .nichtGeregelt ∧
    gruendeAnwendbar .richter 5 = .nichtGeregelt ∧
    entscheiderAblehnung .geschworenerOderSchoeffe = .vorsitzenderDesGerichts ∧ entscheiderAblehnung .protokollfuehrer = .richterOderVorsitzenderDesSenates ∧
    entscheiderAblehnung .richter = .nachParagraph45 := by
  decide

/-- Das Organ, das sich nach § 47 zu enthalten hat. -/
inductive Organ where
  | kriminalpolizei
  | staatsanwalt
  deriving DecidableEq, Repr

/-- § 47 Abs 1 Z 1: In Verfahren, in denen es selbst oder einer seiner Angehörigen als Beschuldigter, Privatankläger, Privatbeteiligter oder Vertreter am Verfahren beteiligt ist oder war oder durch die Straftat
    geschädigt worden sein könnte.
    * @key p47/abs1/z1 -/
def organAusschlussZ1 (p : Person) (istOderWarBeteiligt : Bool) (geschaedigtWordenSeinKoennte : Wertung) : Wertung := ausschlussZ1 p istOderWarBeteiligt geschaedigtWordenSeinKoennte

/-- § 47 Abs 1 Z 2: Ein Organ der Kriminalpolizei war zuvor Richter oder Staatsanwalt; ein Staatsanwalt war zuvor Richter oder Organ der Kriminalpolizei.
    * @key p47/abs1/z2 -/
def organAusschlussZ2 (o : Organ) (zuvorRichter zuvorStaatsanwalt zuvorKriminalpolizei : Bool) : Wertung :=
  match o with
  | .kriminalpolizei => Wertung.ofBool (zuvorRichter || zuvorStaatsanwalt)
  | .staatsanwalt => Wertung.ofBool (zuvorRichter || zuvorKriminalpolizei)

/-- § 47 Abs 1 Z 3: Andere Gründe, die geeignet sind, die volle Unvoreingenommenheit und Unparteilichkeit in Zweifel zu ziehen (wie bei § 43 Abs 1 Z 3; RS0124799: Anschein genügt auch beim Sachverständigen nach § 126 Abs 4).
    * @key p47/abs1/z3 -/
def organAusschlussZ3 (a : Anlass) : Wertung := a.gewicht

/-- § 47 Abs 1 Satz 1, erster Teil: Jedes Organ hat sich der Ausübung seines Amtes zu enthalten, wenn ein Grund der Z 1 bis 3 vorliegt (hinreichend; liegt keiner vor, sagt der Text nichts).
    * @key p47/abs1/satz1 -/
def organMussSichEnthalten (gruende : List Wertung) : Ausgang := vonWertungHinreichend (gruende.foldl Wertung.oder .nein)

/-- § 47 Abs 1 Satz 1, zweiter Teil: Das Organ hat auch seine Vertretung zu veranlassen, unter derselben Voraussetzung (ein Grund der Z 1 bis 3). Die Vertretung selbst und der Fall, dass sie nicht sogleich bewirkt werden
    kann, regelt Abs 2 (`befangenesOrganHandelt`).
    * @key p47/abs1/satz1 -/
def organMussVertretungVeranlassen (gruende : List Wertung) : Ausgang := vonWertungHinreichend (gruende.foldl Wertung.oder .nein)

/-- § 47 Abs 1 Satz 1: Enthaltung und Veranlassung der Vertretung treffen das Organ unter derselben Voraussetzung; sie sind aber zwei eigene Pflichten (Satz entfaltet beide Definitionen, dieselbe Voraussetzung ist der Inhalt
    des Gesetzestextes: „und“). Ein Grund (`ja`) löst beide aus, kein Grund keine. -/
theorem enthaltung_und_vertretung_gleiche_voraussetzung (gruende : List Wertung) :
    organMussSichEnthalten gruende = organMussVertretungVeranlassen gruende ∧
    (gruende.foldl Wertung.oder .nein = .ja → organMussVertretungVeranlassen gruende = .besteht) ∧
    (gruende.foldl Wertung.oder .nein = .nein → organMussVertretungVeranlassen gruende = .nichtGeregelt) := by
  refine ⟨rfl, ?_, ?_⟩ <;> intro h <;> simp [organMussVertretungVeranlassen, vonWertungHinreichend, h]

/-- § 47 Abs 2: Bei Gefahr im Verzug hat, wenn die Vertretung durch ein anderes Organ nicht sogleich bewirkt werden kann, auch das befangene Organ unaufschiebbare Amtshandlungen vorzunehmen, soweit es nicht gegen
    sich selbst oder gegen einen Angehörigen einzuschreiten hätte.
    * @key p47/abs2 -/
def befangenesOrganHandelt (gefahrImVerzug vertretungSogleichMoeglich gegenSichOderAngehoerigen : Bool) : Ausgang :=
  if gefahrImVerzug && !vertretungSogleichMoeglich then (if gegenSichOderAngehoerigen then .ausgeschlossen else .besteht) else .nichtGeregelt

/-- Wer über die Befangenheit eines Organs entscheidet. -/
inductive Behoerdenleiter where
  /-- Der Leiter der Behörde, der das Organ angehört. -/
  | eigene
  /-- Der Leiter der übergeordneten Behörde im Dienstaufsichtsweg. -/
  | uebergeordnete
  deriving DecidableEq, Repr

/-- § 47 Abs 3: Über die Befangenheit entscheidet der Leiter der Behörde, der das Organ angehört, im Fall der Befangenheit des Leiters der Leiter der übergeordneten Behörde im Dienstaufsichtsweg.
    * @key p47/abs3 -/
def entscheiderBefangenheitOrgan (leiterSelbstBefangen : Bool) : Behoerdenleiter := if leiterSelbstBefangen then .uebergeordnete else .eigene

/-- RS0127031: Die behauptete Befangenheit eines Organs der Staatsanwaltschaft ist nicht vom Gericht zu beurteilen; für Organe der Kriminalpolizei sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 47. -/
def gerichtBeurteiltBefangenheit (o : Organ) : Ausgang :=
  match o with
  | .staatsanwalt => .ausgeschlossen
  | .kriminalpolizei => .nichtGeregelt

/-- Beispiele zu § 47. -/
theorem organ_beispiele :
    organAusschlussZ2 .kriminalpolizei true false false = .ja ∧ organAusschlussZ2 .kriminalpolizei false false true = .nein ∧
    organAusschlussZ2 .staatsanwalt false false true = .ja ∧ organAusschlussZ2 .staatsanwalt false true false = .nein ∧
    organAusschlussZ1 .selbst true .nein = .ja ∧ organAusschlussZ3 .pauschalvorwurf = .nein ∧
    organMussSichEnthalten [.nein, .ja] = .besteht ∧ organMussSichEnthalten [.nein] = .nichtGeregelt ∧ organMussSichEnthalten [.nein, .offen] = .offen ∧
    organMussVertretungVeranlassen [.nein, .ja] = .besteht ∧ organMussVertretungVeranlassen [.nein] = .nichtGeregelt ∧ organMussVertretungVeranlassen [.nein, .offen] = .offen ∧
    befangenesOrganHandelt true false false = .besteht ∧ befangenesOrganHandelt true false true = .ausgeschlossen ∧
    befangenesOrganHandelt true true false = .nichtGeregelt ∧ befangenesOrganHandelt false false false = .nichtGeregelt ∧
    entscheiderBefangenheitOrgan true = .uebergeordnete ∧ entscheiderBefangenheitOrgan false = .eigene ∧
    gerichtBeurteiltBefangenheit .staatsanwalt = .ausgeschlossen ∧ gerichtBeurteiltBefangenheit .kriminalpolizei = .nichtGeregelt := by
  decide

/-- Beispiele zu § 47 Abs 1 Z 1: Auch bei Organen bleibt die durch Ehe begründete Eigenschaft als Angehöriger nach Auflösung der Ehe aufrecht. -/
theorem organ_ehe_beispiele :
    organAusschlussZ1 (.nachAufloesungDerEhe .ehegatte) true .nein = .ja ∧ organAusschlussZ1 (.angehoeriger .fremd) true .nein = .nein ∧
    organAusschlussZ1 (.nachAufloesungDerEhe .lebensgefaehrte) true .nein = .nein := by
  decide

/-- Grenzproben: wem die Anzeige der Richter jeder Stufe gilt, und für welche Absätze des § 43 die Gründe bei Richtern, Laien und Protokollführern gelten (Absätze 0 und 5 gibt es nicht). -/
theorem anzeige_und_absatz_proben :
    anzeigeAn .oberlandesgericht false = ⟨.oberlandesgericht, .praesident⟩ ∧ anzeigeAn .obersterGerichtshof false = ⟨.obersterGerichtshof, .praesident⟩ ∧
    entscheiderUeberAusschliessung .oberlandesgericht false false false = .adressat ⟨.oberlandesgericht, .praesident⟩ ∧
    gruendeAnwendbar .richter 0 = .nichtGeregelt ∧ gruendeAnwendbar .richter 1 = .besteht ∧ gruendeAnwendbar .richter 4 = .besteht ∧ gruendeAnwendbar .richter 5 = .nichtGeregelt ∧
    gruendeAnwendbar .geschworenerOderSchoeffe 0 = .nichtGeregelt ∧ gruendeAnwendbar .geschworenerOderSchoeffe 1 = .besteht ∧
    gruendeAnwendbar .geschworenerOderSchoeffe 4 = .besteht ∧ gruendeAnwendbar .geschworenerOderSchoeffe 5 = .nichtGeregelt ∧
    gruendeAnwendbar .protokollfuehrer 0 = .nichtGeregelt ∧ gruendeAnwendbar .protokollfuehrer 1 = .besteht ∧ gruendeAnwendbar .protokollfuehrer 4 = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.AusschliessungBefangenheit
