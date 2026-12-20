import AustrianLawLean.StPO.Beschlagnahme
import AustrianLawLean.StPO.Bankauskunft
import AustrianLawLean.StPO.Ueberwachung
import AustrianLawLean.StPO.Verfahrensgrundsaetze
import AustrianLawLean.StPO.AntragEinstellung

/-!
# Observation, verdeckte Ermittlung, Scheingeschäft und optische und akustische Überwachung (§§ 129, 130, 131, 132, 133, 136 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 129 (`NOR40050588`), § 130 (`NOR40050589`), § 131 (`NOR40050590`), § 132 (`NOR40123715`), § 133 (`NOR40181033`), § 136 (`NOR40202495`).

Das Modul rechnet, **was Observation, verdeckte Ermittlung und Scheingeschäft sind** (§ 129), **wann sie zulässig sind** (§§ 130, 131, 132), **wer sie durchführt oder anordnet, wie lange sie dauern dürfen und was nach ihrer Beendigung zu geschehen hat** (§ 133) sowie **wann optische und akustische Überwachung von Personen zulässig ist** (§ 136). Die Tatprovokation (§ 5 Abs 3) und die Verhältnismäßigkeit (§ 5) stehen in `StPO.Verfahrensgrundsaetze`, die Überwachung von Nachrichten (§§ 134, 135, 137, 138) in `StPO.Ueberwachung`.

Zitate:
* **§ 129 StPO:**
  * § 129 Satz 1: „Im Sinne dieses Gesetzes ist“
  * § 129 Z 1: „Observation … das heimliche Überwachen des Verhaltens einer Person,“
  * § 129 Z 2: „verdeckte Ermittlung … der Einsatz von kriminalpolizeilichen Organen oder anderen Personen im Auftrag der Kriminalpolizei, die ihre amtliche Stellung oder ihren Auftrag weder offen legen noch erkennen lassen,“
  * § 129 Z 3: „Scheingeschäft … der Versuch oder die scheinbare Ausführung von Straftaten, soweit diese im Erwerben, Ansichbringen, Besitzen, Ein-, Aus- oder Durchführen von Gegenständen oder Vermögenswerten bestehen, die entfremdet wurden, aus einem Verbrechen herrühren oder der Begehung eines solchen gewidmet sind oder deren Besitz absolut verboten ist.“
* **§ 130 StPO:**
  * § 130 Abs 1: „Observation ist zulässig, wenn sie zur Aufklärung einer Straftat oder zur Ausforschung des Aufenthalts des Beschuldigten erforderlich erscheint.“
  * § 130 Abs 2: „Der Einsatz technischer Mittel, die im Wege der Übertragung von Signalen eine Feststellung des räumlichen Bereichs ermöglichen, in dem sich die überwachte Person aufhält, und das Öffnen von Fahrzeugen und Behältnissen zum Zweck der Einbringung solcher technischer Mittel ist zur Unterstützung der Observation zulässig, sofern die Observation ansonsten aussichtslos oder wesentlich erschwert wäre.“
  * § 130 Abs 3 Satz 1: „Sofern die Observation“
  * § 130 Abs 3 Z 1: „durch den Einsatz technischer Mittel (Abs. 2) unterstützt wird,“
  * § 130 Abs 3 Z 2: „über einen Zeitraum von mehr als 48 Stunden oder“
  * § 130 Abs 3 Z 3: „außerhalb des Bundesgebietes durchgeführt wird oder werden soll,“
  * § 130 Abs 3 Schlussteil: „ist sie nur dann zulässig, wenn der Verdacht einer vorsätzlich begangenen Straftat besteht, die mit mehr als einjähriger Freiheitsstrafe bedroht ist, und auf Grund bestimmter Tatsachen angenommen werden kann, dass die überwachte Person die strafbare Handlung begangen habe oder mit dem Beschuldigten Kontakt herstellen werde oder dadurch der Aufenthalt eines flüchtigen oder abwesenden Beschuldigten ermittelt werden kann.“
* **§ 131 StPO:**
  * § 131 Abs 1: „Verdeckte Ermittlung ist zulässig, wenn sie zur Aufklärung einer Straftat erforderlich erscheint.“
  * § 131 Abs 2 Satz 1: „Eine systematische, über längere Zeit durchgeführte verdeckte Ermittlung ist nur dann zulässig, wenn die Aufklärung einer vorsätzlich begangenen Straftat, die mit mehr als einjähriger Freiheitsstrafe bedroht ist, oder die Verhinderung einer im Rahmen einer kriminellen oder terroristischen Vereinigung oder einer kriminellen Organisation (§§ 278 bis 278b StGB) geplanten Straftat ansonsten wesentlich erschwert wäre.“
  * § 131 Abs 2 Satz 2: „Soweit dies für die Aufklärung oder Verhinderung unerlässlich ist, ist es auch zulässig, nach Maßgabe des § 54a SPG Urkunden, die über die Identität eines Organs der Kriminalpolizei täuschen, herzustellen und sie im Rechtsverkehr zur Erfüllung des Ermittlungszwecks zu gebrauchen.“
  * § 131 Abs 3 Satz 1: „Der verdeckte Ermittler ist von der Kriminalpolizei zu führen und regelmäßig zu überwachen.“
  * § 131 Abs 3 Satz 2: „Sein Einsatz und dessen nähere Umstände sowie Auskünfte und Mitteilungen, die durch ihn erlangt werden, sind in einem Bericht oder in einem Amtsvermerk (§ 95) festzuhalten, sofern sie für die Untersuchung von Bedeutung sein können.“
  * § 131 Abs 4 Satz 1: „Wohnungen und andere vom Hausrecht geschützte Räume dürfen verdeckte Ermittler nur im Einverständnis mit dem Inhaber betreten.“
  * § 131 Abs 4 Satz 2: „Das Einverständnis darf nicht durch Täuschung über eine Zutrittsberechtigung herbeigeführt werden.“
* **§ 132 StPO:**
  * § 132 Satz 1: „Die Durchführung eines Scheingeschäfts ist zulässig, wenn die Aufklärung eines Verbrechens (§ 17 Abs. 1 StGB) oder die Sicherstellung von Gegenständen oder Vermögenswerten, die aus einem Verbrechen herrühren oder von der Konfiskation (§ 19a StGB), vom Verfall (§ 20 StGB), vom erweiterten Verfall (§ 20b Abs. 1 StGB) oder von der Einziehung (§ 26 StGB) bedroht sind, andernfalls wesentlich erschwert wäre.“
  * § 132 Satz 2: „Unter diesen Voraussetzungen ist es auch zulässig, zur Ausführung eines Scheingeschäfts durch Dritte beizutragen (§ 12 dritter Fall StGB).“
* **§ 133 StPO:**
  * § 133 Abs 1 Satz 1: „Observation nach § 130 Abs. 1 und verdeckte Ermittlung nach § 131 Abs. 1 sowie ein Scheingeschäft (§ 132), das zur Sicherstellung von Suchtmitteln und Falschgeld dient, kann die Kriminalpolizei von sich aus durchführen.“
  * § 133 Abs 1 Satz 2: „Der Abschluss eines anderen Scheingeschäfts, Observation nach § 130 Abs. 3 und verdeckte Ermittlung nach § 131 Abs. 2 sind von der Staatsanwaltschaft anzuordnen.“
  * § 133 Abs 1 Satz 3: „Eine Observation darf über den in § 130 Abs. 3 Z 2 vorgesehenen Zeitraum bis längstens vierzehn Tagen fortgesetzt werden, sofern die Kriminalpolizei der Staatsanwaltschaft unverzüglich nach der Fristüberschreitung berichtet (§ 100 Abs. 2 Z 2).“
  * § 133 Abs 2 Satz 1: „Observation nach § 130 Abs. 3 und verdeckte Ermittlung nach § 131 Abs. 2 dürfen nur für jenen Zeitraum angeordnet oder genehmigt werden, der zur Erreichung ihres Zweckes voraussichtlich erforderlich ist, längstens jedoch für drei Monate.“
  * § 133 Abs 2 Satz 2: „Eine neuerliche Anordnung ist jeweils zulässig, soweit die Voraussetzungen fortbestehen und auf Grund bestimmter Tatsachen anzunehmen ist, dass die weitere Observation oder die weitere Durchführung verdeckter Ermittlungen Erfolg haben werde; § 99 Abs. 2 ist jedoch nicht anzuwenden.“
  * § 133 Abs 2 Satz 3: „Observation und verdeckte Ermittlung sind zu beenden, wenn ihre Voraussetzungen wegfallen, wenn ihr Zweck erreicht ist oder voraussichtlich nicht mehr erreicht werden kann oder wenn die Staatsanwaltschaft die Einstellung anordnet.“
  * § 133 Abs 3 Satz 1: „Observation, verdeckte Ermittlungen und Scheingeschäft sind durch die Kriminalpolizei durchzuführen.“
  * § 133 Abs 3 Satz 2: „Die Verwendung technischer Mittel zur optischen oder akustischen Überwachung von Personen im Zuge dieser Ermittlungsmaßnahmen ist nur unter den Voraussetzungen des § 136 zulässig.“
  * § 133 Abs 4 Satz 1: „Nach Beendigung der Observation nach § 130 Abs. 3 und der verdeckten Ermittlung nach § 131 Abs. 2 und nach Abschluss des Scheingeschäfts sind dem Beschuldigten und den Betroffenen, sofern ihre Identität bekannt oder ohne besonderen Verfahrensaufwand feststellbar ist, die Anordnungen und Genehmigungen nach Abs. 1 und 2 zuzustellen.“
  * § 133 Abs 4 Satz 2: „Diese Zustellung kann jedoch aufgeschoben werden, solange durch sie der Zweck der Ermittlungen in diesem oder in einem anderen Verfahren gefährdet wäre.“
  * § 133 Abs 5 Satz 1: „Von der Verfolgung eines Beschuldigten wegen der strafbaren Handlung, zu deren Begehung er nach § 5 Abs. 3 verleitet wurde, hat die Staatsanwaltschaft abzusehen.“
  * § 133 Abs 5 Satz 2: „§ 191 Abs. 2 gilt sinngemäß.“
* **§ 136 StPO:**
  * § 136 Abs 1 Satz 1: „Die optische und akustische Überwachung von Personen ist zulässig,“
  * § 136 Abs 1 Z 1: „wenn und solange der dringende Verdacht besteht, dass eine von der Überwachung betroffene Person eine andere entführt oder sich ihrer sonst bemächtigt hat, und sich die Überwachung auf Vorgänge und Äußerungen zur Zeit und am Ort der Freiheitsentziehung beschränkt,“
  * § 136 Abs 1 Z 2: „wenn sie sich auf Vorgänge und Äußerungen beschränkt, die zur Kenntnisnahme eines verdeckten Ermittlers oder sonst einer von der Überwachung informierten Person bestimmt sind oder von dieser unmittelbar wahrgenommen werden können, und sie zur Aufklärung eines Verbrechens (§ 17 Abs. 1 StGB) erforderlich scheint oder“
  * § 136 Abs 1 Z 3 Satz 1: „wenn die Aufklärung eines mit mehr als zehn Jahren Freiheitsstrafe bedrohten Verbrechens, einer Straftat nach §§ 278a bis 278e StGB oder die Aufklärung oder Verhinderung von im Rahmen einer kriminellen Organisation oder einer terroristischen Vereinigung (§ 278a und § 278b StGB) begangenen oder geplanten Verbrechen (§ 17 Abs. 1 StGB) oder die Ermittlung des Aufenthalts des wegen einer der davor genannten Straftaten Beschuldigten ansonsten aussichtslos oder wesentlich erschwert wäre und“
  * § 136 Abs 1 Z 3 lit a: „die Person, gegen die sich die Überwachung richtet, des mit mehr als zehn Jahren Freiheitsstrafe bedrohten Verbrechens oder einer Straftat nach §§ 278a bis 278e StGB dringend verdächtig ist oder“
  * § 136 Abs 1 Z 3 lit b: „auf Grund bestimmter Tatsachen anzunehmen ist, dass ein Kontakt einer solcherart dringend verdächtigen Person mit der Person hergestellt werde, gegen die sich die Überwachung richtet.“
  * § 136 Abs 2: „Soweit dies zur Durchführung einer Überwachung nach Abs. 1 Z 3 unumgänglich ist, ist es zulässig, in eine bestimmte Wohnung oder in andere durch das Hausrecht geschützte Räume einzudringen, wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass der Beschuldigte die betroffenen Räume benützen werde.“
  * § 136 Abs 3 Satz 1: „Die optische Überwachung von Personen zur Aufklärung einer Straftat ist überdies zulässig,“
  * § 136 Abs 3 Z 1: „wenn sie sich auf Vorgänge außerhalb einer Wohnung oder anderer durch das Hausrecht geschützter Räume beschränkt und ausschließlich zu dem Zweck erfolgt, Gegenstände oder Örtlichkeiten zu beobachten, um das Verhalten von Personen zu erfassen, die mit den Gegenständen in Kontakt treten oder die Örtlichkeiten betreten, oder“
  * § 136 Abs 3 Z 2: „wenn sie ausschließlich zu dem in Z 1 erwähnten Zweck in einer Wohnung oder anderen durch das Hausrecht geschützten Räumen erfolgt, die Aufklärung einer vorsätzlich begangenen Straftat, die mit Freiheitsstrafe von mehr als einem Jahr bedroht ist, ansonsten wesentlich erschwert wäre und der Inhaber dieser Wohnung oder Räume in die Überwachung ausdrücklich einwilligt.“
  * § 136 Abs 4 Satz 1: „Eine Überwachung ist nur zulässig, soweit die Verhältnismäßigkeit (§ 5) gewahrt wird.“
  * § 136 Abs 4 Satz 2: „Eine Überwachung nach Abs. 1 Z 3 zur Verhinderung von im Rahmen einer terroristischen Vereinigung oder einer kriminellen Organisation (§§ 278a und 278b StGB) begangenen oder geplanten Verbrechen (§ 17 Abs. 1 StGB) ist überdies nur dann zulässig, wenn bestimmte Tatsachen auf eine schwere Gefahr für die öffentliche Sicherheit schließen lassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 129: 2 Treffer, § 130: 0 Treffer, § 131: 2 Treffer, § 132: 8 Treffer, § 133: 3 Treffer, § 136: 1 Treffer). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: RS0134516 (§ 129: Amtshaftung, hoheitliches Handeln einer Vertrauensperson; Zivilrecht, keine Rechenregel), RS0059250 (§ 129: Gebühren der Sachverständigen nach dem GebAG), RS0130320 (§ 131: Rettungspflicht nach dem AHG), RS0097584, RS0107370, RS0097541, RS0097513, RS0097498, RS0097502, RS0097252 und RS0097506 (§ 132: frühere Fassung der StPO, in der die §§ 132 f die körperliche Untersuchung und die Gutachten regelten; heute regelt § 132 das Scheingeschäft).

* § 131, OGH **RS0130354** (`ECLI:AT:OGH0002:2015:RS0130354`, 15Os89/15z; 14Os113/15x; 11Os40/16s; 12Os5/16a; 12Os50/16v; 15Os74/16w (15Os81/16z); 11Os102/16h; 15Os99/16x; 12Os10/17p; Bsw54648/09; 13Os44/17w; 14Os38/17w; 11Os9/17h; Bsw14212/10; 15Os119/17i; 14Os101/18m; 15Os73/18a; 12Os15/20b; 14Os13/21z; 14Os110/22s; Bsw13573/14; 11Os103/25v; Bsw40495/15 (Bsw37273/15; Bsw40913/15); 11Os13/26k; 13Os88/26d; 2026-09-23): »Unzulässige Tatprovokation unterscheidet sich von einer legitimen verdeckten Ermittlung dadurch, dass sich die beteiligten Beamten nicht auf eine im Wesentlichen passive Ermittlung strafbarer Aktivitäten beschränken, sondern einen solchen Einfluss auf die Person ausüben, dass diese zur Begehung einer Tat verleitet wird, die sie sonst nicht begangen hätte. Beurteilungskriterien hiefür sind, ob objektive Verdachtsmomente dafür bestanden haben, dass die Person an kriminellen Aktivitäten beteiligt oder der Begehung einer Straftat zugeneigt war, und ob auf sie Druck ausgeübt wurde, die Tat zu begehen. Eine im Wesentlichen passive Haltung geben die Behörden etwa dann auf, wenn die Person wiederholt kontaktiert wird, das Angebot trotz anfänglicher Weigerung wiederholt wird, die Person beharrlich aufgefordert, überredet oder unter (psychischen) Druck gesetzt wird.«
* § 133, OGH **RS0132243** (`ECLI:AT:OGH0002:2018:RS0132243`, 14Os101/18m; 2018-10-09): »Verfolgungshindernisse wirken – sofern das Gesetz nichts anderes bestimmt – nur für denjenigen Täter, bei dem sie vorliegen. Jenes des § 133 Abs 5 StPO, für das eine derartige Ausnahme nicht normiert ist, käme daher nur im Fall einer den Täter selbst betreffenden Beeinflussung durch eine Ermittlungsbehörde (zB im Wege einer Vertrauensperson oder eines verdeckten Ermittlers) – allenfalls nach Art einer (Ketten‑)Bestimmung im Sinn des § 12 zweiter Fall StGB – zugute.«
* § 133, OGH **RS0132556** (`ECLI:AT:OGH0002:2019:RS0132556`, 11Os24/19t; 2019-04-02): »Ein Beweisverbot bei unzulässiger Tatprovokation durch Strafverfolgungsbehörden sieht das Gesetz nicht vor.«
* § 133, OGH **RS0132643** (`ECLI:AT:OGH0002:2019:RS0132643`, 14Os42/19m; 13Os113/20x; 15Os32/21a; 14Os13/21z; 11Os103/25v; 2025-12-16): »Das Vorliegen des Verfolgungshindernisses der unzulässigen Tatprovokation (§ 5 Abs 3 iVm § 133 Abs 5 StPO) ist - auf Grundlage des Urteilssachverhalts oder unter Geltendmachung eines Feststellungsmangels - aus Z 9 lit b beachtlich, während die Urteilsfeststellungen selbst mit Mängel- und Tatsachenrüge (Z 5 und 5a) bekämpfbar und Anträge zum Nachweis der Tatprovokation aus Z 4 relevant sind.«
* § 136, OGH **RS0129771** (`ECLI:AT:OGH0002:2014:RS0129771`, 15Os180/13d; 11Os41/22x; 2022-06-14): »Gemäß § 137 Abs 3 erster Satz StPO darf eine Ermittlungsmaßnahme nach § 136 StPO, somit auch die im bezeichneten Beschluss bewilligte akustische Überwachung von Personen im Sinn der Definition des § 134 Z 4 StPO ‑ selbst bei Vorliegen der sonstigen Zulässigkeitskriterien des § 136 StPO ‑ nur für einen künftigen Zeitraum angeordnet werden.«

## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Erforderlich erscheint‘, ‚zulässig, wenn‘ (§ 130 Abs 1, § 131 Abs 1, § 132):** Ohne „nur“: Das Modell rechnet die Voraussetzungen als hinreichend. Sind sie nicht erfüllt, sagt der Text nicht, dass die Maßnahme unzulässig ist (nicht geregelt); bei den Absätzen mit „nur“ (§ 130 Abs 3, § 131 Abs 2 Satz 1, § 136 Abs 4, § 131 Abs 4) ist sie ausgeschlossen.
* **‚Soweit‘, ‚sofern‘ und ‚solange‘ ohne ‚nur‘ (§ 131 Abs 2 Satz 2, Abs 3 Satz 2, § 133 Abs 2 Satz 2, Abs 4, § 136 Abs 2):** Wo der Text keine Ausschließlichkeit ausdrückt, ist die Bedingung hinreichend: Fehlt sie, sagt der Satz nichts (`nichtGeregelt`), er schließt nichts aus. Das gilt auch für Sollvorschriften ohne Rechtsfolge (‚ist zu führen‘, ‚sind durchzuführen‘): Erfüllung `besteht`, Verstoß ist `nichtGeregelt`. `ausgeschlossen` ergibt sich nur bei ‚nur‘, bei Anordnungsvorbehalten (Anordnung durch die Staatsanwaltschaft nach § 133 Abs 1 Satz 2) und bei ausdrücklichen Verboten.
* **‚Über einen Zeitraum von mehr als 48 Stunden‘ (§ 130 Abs 3 Z 2):** Das Modell rechnet in vollen Stunden und die Grenze beidseitig (48 Stunden sind nicht mehr als 48, 49 sind mehr).
* **‚Mehr als einjähriger Freiheitsstrafe‘ (§ 130 Abs 3, § 131 Abs 2, § 136 Abs 3 Z 2):** Das Modell nimmt die Obergrenze der Strafdrohung in Monaten als Eingabe (`Ueberwachung.mehrAlsEinJahr`: mehr als zwölf Monate) und für ‚mehr als zehn Jahren‘ (§ 136 Abs 1 Z 3) mehr als 120 Monate.
* **‚Darf … bis längstens vierzehn Tagen fortgesetzt werden‘ (§ 133 Abs 1 Satz 3):** Das Modell liest es als Ausnahme von der Anordnungspflicht des Satzes 2 für die Observation, die nur wegen der Dauer von mehr als 48 Stunden der Anordnung bedarf (nicht wegen technischer Mittel oder Auslandsbezugs), und rechnet vierzehn Tage in Stunden. Ob die vierzehn Tage ab Beginn der Observation (336 Stunden) oder ab dem Ende der 48 Stunden (384 Stunden) zu rechnen sind, sagt der Text nicht: Das Modell führt beide als Eingabe `vierzehnTageAbBeginn` (bis 336 Stunden zulässig nach beiden Lesarten, bis 384 Stunden nur nach der zweiten; die Grenzen sind beidseitig).
* **‚Längstens jedoch für drei Monate‘ (§ 133 Abs 2 Satz 1):** Das Modell rechnet die Höchstdauer ab dem Beginn der Anordnung (`Datum.plusMonate`: fehlt der Tag im Zielmonat, gilt der letzte Tag des Monats); ob § 84 Abs 1 Z 5 sie verschiebt, sagt der Text nicht: Das Ergebnis führt beide Enden (`hoechstendeDerAnordnung`).
* **‚§ 99 Abs 2 ist jedoch nicht anzuwenden‘ (§ 133 Abs 2 Satz 2):** Das Modell rechnet die Voraussetzungen der neuerlichen Anordnung; die Nichtanwendung von § 99 Abs 2 hat keine eigene Rechenregel (siehe Nicht modelliert).
* **‚Nach Abschluss des Scheingeschäfts‘, ‚sofern ihre Identität bekannt oder ohne besonderen Verfahrensaufwand feststellbar ist‘ (§ 133 Abs 4):** Das Modell rechnet die Zustellpflicht, wenn die Maßnahme beendet ist und eine der beiden Voraussetzungen der Identität erfüllt ist; ist keine erfüllt, sagt der Satz nichts (nicht geregelt).
* **‚Zu einem künftigen Zeitraum‘ (§ 137 Abs 3 Satz 1, RS0129771):** Der Rechtssatz verlangt, dass die Anordnung einen künftigen Zeitraum betrifft; das Modell vergleicht die Tage (ein Beginn vor dem Tag der Anordnung ist ausgeschlossen, ein Beginn am selben Tag nicht ausgeschlossen, weil die Uhrzeit nicht gerechnet wird).

## Befunde

* **Begriffe (`observation_begriffe_beispiele`):** Observation, verdeckte Ermittlung und Scheingeschäft sind je an mehrere Voraussetzungen zugleich geknüpft; das Scheingeschäft nennt eine Liste von Handlungen und Gegenständen.
* **Observation (`observation_beispiele`):** Die einfache Observation braucht nur Abs 1; mit technischen Mitteln, über 48 Stunden oder außerhalb des Bundesgebietes kommt Abs 3 dazu („nur dann“), das heißt Verdacht und eine der drei Begründungen.
* **Verdeckte Ermittlung (`verdeckte_ermittlung_beispiele`):** Die systematische, länger dauernde verdeckte Ermittlung braucht zusätzlich eine der beiden Erschwernisse; die Legende ist bei Unerlässlichkeit zulässig; Betreten von Wohnungen nur im Einverständnis, nicht durch Täuschung über die Zutrittsberechtigung.
* **Scheingeschäft (`scheingeschaeft_beispiele`):** Zulässig bei wesentlich erschwerter Aufklärung eines Verbrechens oder Sicherstellung; auch der Beitrag Dritter.
* **Zuständigkeit und Dauer (`observation_zustaendigkeit_beispiele`, `observation_dauer_beispiele`):** Die Kriminalpolizei kann einfache Observation, einfache verdeckte Ermittlung und das Scheingeschäft zur Sicherstellung von Suchtmitteln und Falschgeld von sich aus durchführen; sonst ordnet die Staatsanwaltschaft an; die Observation darf bis 14 Tage fortgesetzt werden; die Anordnung gilt längstens drei Monate (Fristende nach § 84 Abs 1 Z 5 als zweites Ende).
* **Zustellung und Tatprovokation (`observation_zustellung_beispiele`, `tatprovokation_beispiele`):** Nach Beendigung sind die Anordnungen zuzustellen, kann aber aufgeschoben werden (wie nach § 116 Abs 5, Brücke `aufschub_wie_116`); von der Verfolgung ist abzusehen, wenn der Beschuldigte selbst durch einen Strafverfolgungsorgan in einer Weise verleitet wurde, die dem fairen Verfahren widerstreitet (Brücke zu `Verfahrensgrundsaetze.verleitenUnzulaessig`, RS0132243); ein Beweisverbot folgt daraus nicht (RS0132556).
* **Überwachung (`ueberwachung_beispiele`):** Die optische und akustische Überwachung ist zulässig nach einer der drei Z des Abs 1 oder den beiden Z des Abs 3 und nur bei Verhältnismäßigkeit; die Überwachung nach Abs 1 Z 3 zur Verhinderung terroristischer oder krimineller Straftaten braucht zusätzlich eine schwere Gefahr; Eindringen in Wohnungen nach Abs 2.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Der Kalender ist `Grundlagen.Fristende.argKalender` (siehe `StPO.Fristberechnung84`). Strafdrohungen sind Obergrenzen in Monaten. Die Dauer der Observation ist die tatsächliche oder voraussichtliche Dauer in vollen Stunden.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-05.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 179 Mutanten, 166 gültig, 156 getötet, 10 überlebt, 13 ungültig. Die 10 Überlebenden vertauschen oder gruppieren nur die Operanden von `Wertung.und` oder `Wertung.oder` neu (gleichwertig). Satz ohne brechenden Mutanten: `aufschub_wie_116` (Brücke in `Bankauskunft.aufschubZulaessig`, beide Definitionen ohne gültigen Mutanten).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`), außer den ausdrücklich als nicht modelliert angeführten. Nicht abgebildet sind innerhalb der Stellen:

* Zu § 133 Abs 5 Satz 2 (`einstellungDurchGericht`): Der Beschluss nach § 191 Abs 2 Satz 2 richtet sich nach § 209 Abs 2 erster Satz (Hauptverhandlung: erkennendes Gericht, sonst Vorsitzender, Geschworenengericht: Schwurgerichtshof); das Modell rechnet nur die Pflicht des Gerichts, nicht, wer den Beschluss fasst. Die Voraussetzungen des § 191 Abs 1 (Geringfügigkeit) sind hier nicht gemeint: ‚dieselben Voraussetzungen‘ verweist bei sinngemäßer Anwendung auf die des Satzes 1.
* Der Inhalt des Berichts oder Amtsvermerks nach § 95 (§ 131 Abs 3 Satz 2), die Herstellung der Urkunden nach § 54a SPG (§ 131 Abs 2 Satz 2) im Einzelnen und die Nichtanwendung von § 99 Abs 2 (§ 133 Abs 2 Satz 2).
* ‚Unverzüglich‘ (§ 133 Abs 1 Satz 3): ohne Zahl.
* Die Begriffe ‚terroristische Vereinigung‘ und ‚kriminelle Organisation‘ (§§ 278a bis 278e StGB), ‚schwere Gefahr für die öffentliche Sicherheit‘ (§ 136 Abs 4 Satz 2) und ‚bestimmte Tatsachen‘ sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 129, 130, 131, 132, 133, 136 StPO, OGH RS0130354, RS0132243, RS0132556, RS0132643, RS0129771 | `observation_begriffe_beispiele`, `observation_beispiele`, `verdeckte_ermittlung_beispiele`, `scheingeschaeft_beispiele`, `observation_zustaendigkeit_beispiele`, `observation_dauer_beispiele`, `observation_zustellung_beispiele`, `aufschub_wie_116`, `tatprovokation_beispiele`, `ueberwachung_beispiele`

namespace AustrianLawLean.StPO.ObservationVerdeckteErmittlung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.AntragEinstellung (endeMitOderOhneVerschiebung)
open AustrianLawLean.StPO.Ueberwachung (mehrAlsEinJahr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Hilfsabbildung: eine hinreichende Bedingung (`hinreichend`) und eine notwendige Bedingung („nur“, `notwendig`): Fehlt die notwendige Bedingung, ist die Maßnahme `ausgeschlossen`; sind beide erfüllt, `besteht` sie; ist nur die hinreichende erfüllt und die notwendige offen, ist das Ergebnis `offen`; fehlt die hinreichende bei erfüllter notwendiger Bedingung, sagt der Text nichts (`nichtGeregelt`). Die Verknüpfung rechnet `Beschlagnahme.verwertungErgebnis` (das Verbot schlägt die Voraussetzung). -/
def mitNotwendigerBedingung (hinreichend notwendig : Wertung) : Ausgang :=
  AustrianLawLean.StPO.Beschlagnahme.verwertungErgebnis (vonWertungHinreichend hinreichend) (vonWertungNotwendig notwendig)

/-! ## Begriffe (§ 129) -/

/-- Wer bei einer verdeckten Ermittlung eingesetzt wird. -/
inductive Einsatzperson where
  | kriminalpolizeilichesOrgan
  | andereImAuftragDerKriminalpolizei
  | andere
  deriving DecidableEq, Repr

/-- Die Handlung eines Scheingeschäfts: Erwerben, Ansichbringen, Besitzen, Ein-, Aus- oder Durchführen. -/
inductive Tathandlung where
  | erwerben
  | ansichbringen
  | besitzen
  | einfuehren
  | ausfuehren
  | durchfuehren
  | andere
  deriving DecidableEq, Repr

/-- Der Gegenstand eines Scheingeschäfts. -/
inductive Gegenstandsart where
  | entfremdet
  | ausVerbrechenHerruehrend
  | derBegehungEinesVerbrechensGewidmet
  | besitzAbsolutVerboten
  | andere
  deriving DecidableEq, Repr

/-- § 129 Satz 1 und Z 1: Observation ist das heimliche Überwachen des Verhaltens einer Person. Beides ist erforderlich.
    * @key p129/t1/satz1
    * @key p129/z1 -/
def istObservation (heimlich ueberwachtDasVerhaltenEinerPerson : Bool) : Bool := heimlich && ueberwachtDasVerhaltenEinerPerson

/-- § 129 Satz 1 und Z 2: Verdeckte Ermittlung ist der Einsatz von kriminalpolizeilichen Organen oder anderen Personen im Auftrag der Kriminalpolizei, die ihre amtliche Stellung oder ihren Auftrag weder offen legen noch erkennen lassen. Wer eingesetzt wird, ist ein Organ oder eine beauftragte Person, und weder Stellung noch Auftrag werden offen gelegt oder erkennbar.
    * @key p129/t1/satz1
    * @key p129/z2 -/
def istVerdeckteErmittlung (person : Einsatzperson) (stellungOderAuftragOffengelegtOderErkennbar : Bool) : Bool :=
  (match person with
   | .kriminalpolizeilichesOrgan => true
   | .andereImAuftragDerKriminalpolizei => true
   | .andere => false) && !stellungOderAuftragOffengelegtOderErkennbar

/-- § 129 Satz 1 und Z 3: Scheingeschäft ist der Versuch oder die scheinbare Ausführung von Straftaten, soweit diese im Erwerben, Ansichbringen, Besitzen, Ein-, Aus- oder Durchführen von Gegenständen oder Vermögenswerten bestehen, die entfremdet wurden, aus einem Verbrechen herrühren oder der Begehung eines solchen gewidmet sind oder deren Besitz absolut verboten ist.
    * @key p129/t1/satz1
    * @key p129/z3 -/
def istScheingeschaeft (versuchOderScheinbareAusfuehrungEinerStraftat : Bool) (handlung : Tathandlung) (gegenstand : Gegenstandsart) : Bool :=
  versuchOderScheinbareAusfuehrungEinerStraftat &&
  (handlung != .andere) &&
  (gegenstand != .andere)

/-- Beispiele zu den Begriffen (sie sind Voraussetzung der Zulässigkeit in § 130, § 131 und § 132, siehe die Beispiele dort): Observation braucht Heimlichkeit und Überwachung des Verhaltens; die verdeckte Ermittlung braucht einen Organ- oder Auftragseinsatz und fehlende Offenlegung; das Scheingeschäft braucht eine Handlung und einen Gegenstand der Aufzählung. -/
theorem observation_begriffe_beispiele :
    istObservation true true = true ∧ istObservation false true = false ∧ istObservation true false = false ∧
    istVerdeckteErmittlung .kriminalpolizeilichesOrgan false = true ∧ istVerdeckteErmittlung .andereImAuftragDerKriminalpolizei false = true ∧
    istVerdeckteErmittlung .andere false = false ∧ istVerdeckteErmittlung .kriminalpolizeilichesOrgan true = false ∧
    istScheingeschaeft true .erwerben .entfremdet = true ∧ istScheingeschaeft true .durchfuehren .besitzAbsolutVerboten = true ∧
    istScheingeschaeft true .andere .entfremdet = false ∧ istScheingeschaeft true .erwerben .andere = false ∧
    istScheingeschaeft false .erwerben .entfremdet = false := by
  decide

/-! ## Observation (§ 130) -/

/-- § 130 Abs 1: Observation (der Begriff des § 129 Z 1, `istObservation`, ist Voraussetzung) ist zulässig, wenn sie zur Aufklärung einer Straftat oder zur Ausforschung des Aufenthalts des Beschuldigten erforderlich erscheint. Hinreichend, kein „nur“: Ist der Begriff, der Zweck oder die Erforderlichkeit nicht gegeben, sagt der Absatz nichts.
    * @key p130/abs1 -/
def observationAbs1 (begriffObservationErfuellt dientDerAufklaerungEinerStraftatOderAufenthaltsausforschung : Bool) (erforderlichScheint : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (begriffObservationErfuellt && dientDerAufklaerungEinerStraftatOderAufenthaltsausforschung)) erforderlichScheint

/-- § 130 Abs 2: Der Einsatz technischer Mittel zur Ortung (Übertragung von Signalen) und das Öffnen von Fahrzeugen und Behältnissen zu ihrer Einbringung sind zur Unterstützung der Observation zulässig, sofern die Observation ansonsten aussichtslos oder wesentlich erschwert wäre. Die Wertung `aussichtslosOderWesentlichErschwert` ist die Eingabe (Kleene-„oder“ der beiden Fälle vorab zu bilden); hinreichend.
    * @key p130/abs2 -/
def technischeMittelZulaessig (zurUnterstuetzungDerObservation : Bool) (aussichtslosOderWesentlichErschwert : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool zurUnterstuetzungDerObservation) aussichtslosOderWesentlichErschwert)

/-- § 130 Abs 3 Satz 1 mit Z 1 bis 3: Die qualifizierte Observation liegt vor, wenn sie durch technische Mittel unterstützt wird (Z 1), über einen Zeitraum von mehr als 48 Stunden (Z 2) oder außerhalb des Bundesgebietes durchgeführt wird oder werden soll (Z 3). Die Dauer ist in vollen Stunden gerechnet; genau 48 Stunden sind nicht mehr als 48.
    * @key p130/abs3/satz1
    * @key p130/abs3/z1
    * @key p130/abs3/z2
    * @key p130/abs3/z3 -/
def qualifizierteObservation (technischeMittel : Bool) (dauerInStunden : Nat) (ausserhalbBundesgebiet : Bool) : Bool :=
  technischeMittel || decide (48 < dauerInStunden) || ausserhalbBundesgebiet

/-- § 130 Abs 3 Schlussteil: Die qualifizierte Observation ist nur dann zulässig, wenn der Verdacht einer vorsätzlich begangenen Straftat besteht, die mit mehr als einjähriger Freiheitsstrafe bedroht ist (`Ueberwachung.mehrAlsEinJahr`, Obergrenze in Monaten), und auf Grund bestimmter Tatsachen angenommen werden kann, dass die überwachte Person die Tat begangen habe oder mit dem Beschuldigten Kontakt herstellen werde oder dadurch der Aufenthalt eines flüchtigen oder abwesenden Beschuldigten ermittelt werden kann (Kleene-„oder“ der drei Alternativen).
    * @key p130/abs3/s1 -/
def qualifizierteVoraussetzung (verdachtVorsaetzlicheStraftat : Bool) (strafdrohungMonate : Nat) (tatBegangenAnzunehmen kontaktAnzunehmen aufenthaltErmittelbar : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (verdachtVorsaetzlicheStraftat && mehrAlsEinJahr strafdrohungMonate))
    (Wertung.oder tatBegangenAnzunehmen (Wertung.oder kontaktAnzunehmen aufenthaltErmittelbar))

/-- Zulässigkeit der Observation: Abs 1 ist hinreichend; ist die Observation qualifiziert, ist zusätzlich Abs 3 Schlussteil notwendig („nur dann“): Fehlt es, `ausgeschlossen`.
    * @key p130/abs1
    * @key p130/abs3/s1 -/
def observationZulaessig (qualifiziert : Bool) (abs1 abs3 : Wertung) : Ausgang :=
  if qualifiziert then mitNotwendigerBedingung abs1 abs3 else vonWertungHinreichend abs1

/-- Beispiele zur Observation: Die einfache Observation braucht nur Abs 1; die Observation mit technischen Mitteln, über 48 Stunden oder außerhalb des Bundesgebietes kommt zusätzlich unter die Voraussetzung des Abs 3; genau 12 Monate sind nicht „mehr als einjährig“. -/
theorem observation_beispiele :
    observationAbs1 (istObservation true true) true .ja = .ja ∧ observationAbs1 true false .ja = .nein ∧ observationAbs1 true true .nein = .nein ∧ observationAbs1 true true .offen = .offen ∧
    observationAbs1 (istObservation false true) true .ja = .nein ∧ observationAbs1 (istObservation true false) true .ja = .nein ∧
    technischeMittelZulaessig true .ja = .besteht ∧ technischeMittelZulaessig true .nein = .nichtGeregelt ∧ technischeMittelZulaessig false .ja = .nichtGeregelt ∧
    technischeMittelZulaessig true .offen = .offen ∧
    qualifizierteObservation false 48 false = false ∧ qualifizierteObservation false 49 false = true ∧ qualifizierteObservation true 1 false = true ∧
    qualifizierteObservation false 1 true = true ∧
    qualifizierteVoraussetzung true 13 .ja .nein .nein = .ja ∧ qualifizierteVoraussetzung true 12 .ja .nein .nein = .nein ∧
    qualifizierteVoraussetzung false 24 .ja .nein .nein = .nein ∧ qualifizierteVoraussetzung true 24 .nein .nein .nein = .nein ∧
    qualifizierteVoraussetzung true 24 .nein .ja .nein = .ja ∧ qualifizierteVoraussetzung true 24 .nein .nein .ja = .ja ∧
    qualifizierteVoraussetzung true 24 .nein .offen .nein = .offen ∧
    observationZulaessig false .ja .nein = .besteht ∧ observationZulaessig false .nein .ja = .nichtGeregelt ∧
    observationZulaessig true .ja .ja = .besteht ∧ observationZulaessig true .ja .nein = .ausgeschlossen ∧
    observationZulaessig true .nein .ja = .nichtGeregelt ∧ observationZulaessig true .ja .offen = .offen ∧
    observationZulaessig true .nein .nein = .ausgeschlossen := by
  decide

/-! ## Verdeckte Ermittlung (§ 131) -/

/-- § 131 Abs 2 Satz 1: Eine systematische, über längere Zeit durchgeführte verdeckte Ermittlung ist nur dann zulässig, wenn die Aufklärung einer vorsätzlich begangenen Straftat, die mit mehr als einjähriger Freiheitsstrafe bedroht ist, oder die Verhinderung einer im Rahmen einer kriminellen oder terroristischen Vereinigung oder einer kriminellen Organisation (§§ 278 bis 278b StGB) geplanten Straftat ansonsten wesentlich erschwert wäre. Die Erschwernis `wesentlichErschwert` gilt für beide Alternativen.
    * @key p131/abs2/satz1 -/
def systematischeVoraussetzung (vorsaetzlicheStraftatMitStrafdrohungMonate : Bool × Nat) (verhinderungGeplanterStraftatEinerVereinigungOderOrganisation : Bool) (wesentlichErschwert : Wertung) : Wertung :=
  Wertung.und
    (Wertung.ofBool ((vorsaetzlicheStraftatMitStrafdrohungMonate.1 && mehrAlsEinJahr vorsaetzlicheStraftatMitStrafdrohungMonate.2) || verhinderungGeplanterStraftatEinerVereinigungOderOrganisation))
    wesentlichErschwert

/-- § 131 Abs 1 und Abs 2 Satz 1: Verdeckte Ermittlung (der Begriff des § 129 Z 2, `istVerdeckteErmittlung`, ist Voraussetzung; sonst sagt § 131 nichts) ist zulässig, wenn sie zur Aufklärung einer Straftat erforderlich erscheint (hinreichend); ist sie systematisch und über längere Zeit durchgeführt, ist zusätzlich Abs 2 Satz 1 notwendig („nur dann“).
    * @key p131/abs1
    * @key p131/abs2/satz1 -/
def verdeckteErmittlungZulaessig (begriffVerdeckteErmittlungErfuellt systematischUeberLaengereZeit : Bool) (erforderlichScheint abs2 : Wertung) : Ausgang :=
  if !begriffVerdeckteErmittlungErfuellt then .nichtGeregelt
  else if systematischUeberLaengereZeit then mitNotwendigerBedingung erforderlichScheint abs2 else vonWertungHinreichend erforderlichScheint

/-- § 131 Abs 2 Satz 2: Soweit dies für die Aufklärung oder Verhinderung unerlässlich ist, ist es auch zulässig, nach Maßgabe des § 54a SPG Urkunden herzustellen, die über die Identität eines Organs der Kriminalpolizei täuschen, und sie im Rechtsverkehr zur Erfüllung des Ermittlungszwecks zu gebrauchen. Hinreichend; die Maßgabe des § 54a SPG ist Eingabe.
    * @key p131/abs2/satz2 -/
def legendenurkundenZulaessig (unerlaesslich : Wertung) (nachMassgabeParagraph54aSPG : Bool) : Ausgang :=
  vonWertungHinreichend (Wertung.und unerlaesslich (Wertung.ofBool nachMassgabeParagraph54aSPG))

/-- § 131 Abs 3 Satz 1: Der verdeckte Ermittler ist von der Kriminalpolizei zu führen und regelmäßig zu überwachen. Die Pflicht ist erfüllt, wenn beides geschieht.
    * @key p131/abs3/satz1 -/
def fuehrungUndUeberwachungErfuellt (gefuehrtVonKriminalpolizei regelmaessigUeberwacht : Bool) : Bool := gefuehrtVonKriminalpolizei && regelmaessigUeberwacht

/-- § 131 Abs 3 Satz 2: Sein Einsatz, dessen nähere Umstände und die erlangten Auskünfte und Mitteilungen sind in einem Bericht oder Amtsvermerk (§ 95) festzuhalten, sofern sie für die Untersuchung von Bedeutung sein können: Die Pflicht besteht, wenn sie von Bedeutung sein können (`besteht`); können sie es nicht, sagt der Satz nichts (`nichtGeregelt`, kein „nur“; nicht `ausgeschlossen`).
    * @key p131/abs3/satz2 -/
def berichtPflicht (fuerDieUntersuchungVonBedeutung : Wertung) : Ausgang := vonWertungHinreichend fuerDieUntersuchungVonBedeutung

/-- § 131 Abs 4: Wohnungen und andere vom Hausrecht geschützte Räume dürfen verdeckte Ermittler nur im Einverständnis mit dem Inhaber betreten (Satz 1: ohne Einverständnis `ausgeschlossen`); das Einverständnis darf nicht durch Täuschung über eine Zutrittsberechtigung herbeigeführt werden (Satz 2: dann `ausgeschlossen`).
    * @key p131/abs4/satz1
    * @key p131/abs4/satz2 -/
def betretenZulaessig (einverstaendnisDesInhabers einverstaendnisDurchTaeuschungUeberZutrittsberechtigung : Bool) : Ausgang :=
  if einverstaendnisDurchTaeuschungUeberZutrittsberechtigung then .ausgeschlossen
  else vonWertungNotwendig (Wertung.ofBool einverstaendnisDesInhabers)

/-- Beispiele zur verdeckten Ermittlung: Einfach reicht Abs 1; systematisch und länger braucht zusätzlich Abs 2 Satz 1 (Strafdrohung über zwölf Monate oder Verhinderung bei Vereinigung, jeweils mit wesentlicher Erschwernis); Legendenurkunden bei Unerlässlichkeit; Betreten nur mit Einverständnis, nicht durch Täuschung. -/
theorem verdeckte_ermittlung_beispiele :
    systematischeVoraussetzung (true, 13) false .ja = .ja ∧ systematischeVoraussetzung (true, 12) false .ja = .nein ∧
    systematischeVoraussetzung (false, 0) true .ja = .ja ∧ systematischeVoraussetzung (true, 24) false .nein = .nein ∧
    systematischeVoraussetzung (true, 24) false .offen = .offen ∧
    verdeckteErmittlungZulaessig (istVerdeckteErmittlung .kriminalpolizeilichesOrgan false) false .ja .nein = .besteht ∧ verdeckteErmittlungZulaessig true false .nein .ja = .nichtGeregelt ∧
    verdeckteErmittlungZulaessig true true .ja .ja = .besteht ∧ verdeckteErmittlungZulaessig true true .ja .nein = .ausgeschlossen ∧
    verdeckteErmittlungZulaessig true true .ja .offen = .offen ∧ verdeckteErmittlungZulaessig true true .nein .ja = .nichtGeregelt ∧
    verdeckteErmittlungZulaessig (istVerdeckteErmittlung .andere false) false .ja .ja = .nichtGeregelt ∧ verdeckteErmittlungZulaessig (istVerdeckteErmittlung .kriminalpolizeilichesOrgan true) true .ja .ja = .nichtGeregelt ∧
    legendenurkundenZulaessig .ja true = .besteht ∧ legendenurkundenZulaessig .ja false = .nichtGeregelt ∧ legendenurkundenZulaessig .nein true = .nichtGeregelt ∧
    legendenurkundenZulaessig .offen true = .offen ∧
    fuehrungUndUeberwachungErfuellt true true = true ∧ fuehrungUndUeberwachungErfuellt true false = false ∧ fuehrungUndUeberwachungErfuellt false true = false ∧
    berichtPflicht .ja = .besteht ∧ berichtPflicht .nein = .nichtGeregelt ∧ berichtPflicht .offen = .offen ∧
    betretenZulaessig true false = .nichtGeregelt ∧ betretenZulaessig false false = .ausgeschlossen ∧
    betretenZulaessig true true = .ausgeschlossen ∧ betretenZulaessig false true = .ausgeschlossen := by
  decide

/-! ## Scheingeschäft (§ 132) -/

/-- § 132 Satz 1: Die Durchführung eines Scheingeschäfts (der Begriff des § 129 Z 3, `istScheingeschaeft`, ist Voraussetzung) ist zulässig, wenn die Aufklärung eines Verbrechens (§ 17 Abs 1 StGB) oder die Sicherstellung von Gegenständen oder Vermögenswerten, die aus einem Verbrechen herrühren oder von der Konfiskation, vom Verfall, vom erweiterten Verfall oder von der Einziehung bedroht sind, andernfalls wesentlich erschwert wäre. Hinreichend: Der Zweck (Verbrechen oder bedrohte Gegenstände) und die Erschwernis müssen zusammen vorliegen.
    * @key p132/t1/satz1 -/
def scheingeschaeftZulaessig (begriffScheingeschaeftErfuellt dientDerAufklaerungEinesVerbrechensOderSicherstellungBedrohterGegenstaende : Bool) (wesentlichErschwert : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool (begriffScheingeschaeftErfuellt && dientDerAufklaerungEinesVerbrechensOderSicherstellungBedrohterGegenstaende)) wesentlichErschwert)

/-- § 132 Satz 2: Unter diesen Voraussetzungen ist es auch zulässig, zur Ausführung eines Scheingeschäfts durch Dritte beizutragen (§ 12 dritter Fall StGB). Der Beitrag Dritter unterliegt denselben Voraussetzungen wie das Scheingeschäft selbst; liegt kein Beitrag zur Ausführung durch Dritte vor, sagt Satz 2 nichts.
    * @key p132/t1/satz2 -/
def beitragDritterZulaessig (beitragZurAusfuehrungDurchDritte begriffScheingeschaeftErfuellt dientDerAufklaerungEinesVerbrechensOderSicherstellungBedrohterGegenstaende : Bool) (wesentlichErschwert : Wertung) : Ausgang :=
  if beitragZurAusfuehrungDurchDritte then scheingeschaeftZulaessig begriffScheingeschaeftErfuellt dientDerAufklaerungEinesVerbrechensOderSicherstellungBedrohterGegenstaende wesentlichErschwert else .nichtGeregelt

/-- Beispiele zum Scheingeschäft: Zulässig bei erfülltem Begriff (§ 129 Z 3), Verbrechen oder bedrohten Gegenständen und wesentlicher Erschwernis; fehlt eines, sagt der Satz nichts; der Beitrag Dritter nur unter denselben Voraussetzungen. -/
theorem scheingeschaeft_beispiele :
    scheingeschaeftZulaessig (istScheingeschaeft true .erwerben .entfremdet) true .ja = .besteht ∧ scheingeschaeftZulaessig true true .nein = .nichtGeregelt ∧ scheingeschaeftZulaessig true false .ja = .nichtGeregelt ∧
    scheingeschaeftZulaessig true true .offen = .offen ∧ scheingeschaeftZulaessig (istScheingeschaeft true .andere .entfremdet) true .ja = .nichtGeregelt ∧
    beitragDritterZulaessig true true true .ja = .besteht ∧ beitragDritterZulaessig true true false .ja = .nichtGeregelt ∧
    beitragDritterZulaessig false true true .ja = .nichtGeregelt ∧ beitragDritterZulaessig true true true .offen = .offen ∧ beitragDritterZulaessig true false true .ja = .nichtGeregelt := by
  decide

/-! ## Gemeinsame Bestimmungen (§ 133) -/

/-- Die Maßnahmen, auf die § 133 Abs 1 Satz 1 und 2 abstellt. -/
inductive Massnahme where
  /-- Observation nach § 130 Abs 1. -/
  | observationAbs1
  /-- Observation nach § 130 Abs 3. -/
  | observationAbs3
  /-- Verdeckte Ermittlung nach § 131 Abs 1. -/
  | verdeckteErmittlungAbs1
  /-- Verdeckte Ermittlung nach § 131 Abs 2. -/
  | verdeckteErmittlungAbs2
  /-- Scheingeschäft, das zur Sicherstellung von Suchtmitteln und Falschgeld dient. -/
  | scheingeschaeftSuchtmittelOderFalschgeld
  /-- Anderes Scheingeschäft. -/
  | scheingeschaeftAnderes
  deriving DecidableEq, Repr

/-- § 133 Abs 1 Satz 1: Observation nach § 130 Abs 1, verdeckte Ermittlung nach § 131 Abs 1 und ein Scheingeschäft zur Sicherstellung von Suchtmitteln und Falschgeld kann die Kriminalpolizei von sich aus durchführen.
    * @key p133/abs1/satz1 -/
def kriminalpolizeiVonSichAus : Massnahme → Bool
  | .observationAbs1 => true
  | .verdeckteErmittlungAbs1 => true
  | .scheingeschaeftSuchtmittelOderFalschgeld => true
  | .observationAbs3 => false
  | .verdeckteErmittlungAbs2 => false
  | .scheingeschaeftAnderes => false

/-- § 133 Abs 1 Satz 2: Der Abschluss eines anderen Scheingeschäfts, Observation nach § 130 Abs 3 und verdeckte Ermittlung nach § 131 Abs 2 sind von der Staatsanwaltschaft anzuordnen.
    * @key p133/abs1/satz2 -/
def anordnungDerStaatsanwaltschaft (m : Massnahme) : Bool := !kriminalpolizeiVonSichAus m

/-- § 133 Abs 1 Satz 3: Eine Observation darf über den in § 130 Abs 3 Z 2 vorgesehenen Zeitraum (48 Stunden) bis „längstens vierzehn Tagen“ fortgesetzt werden, sofern die Kriminalpolizei der Staatsanwaltschaft unverzüglich nach der Fristüberschreitung berichtet (§ 100 Abs 2 Z 2). Die Fortsetzung betrifft nur die Dauer, nicht die technischen Mittel oder den Auslandsbezug (Z 1 und 3). Sie ist hinreichend erfüllt (`besteht`), wenn sie in diesem Zeitraum liegt und berichtet wurde; sonst sagt der Satz nichts (`nichtGeregelt`). **Lesart (Wortlautfrage):** Die vierzehn Tage können ab Beginn der Observation gerechnet werden (336 Stunden, `vierzehnTageAbBeginn` `ja`) oder ab dem Ende der 48 Stunden (384 Stunden, `nein`); bis 336 Stunden gilt `besteht` nach beiden Lesarten, zwischen 337 und 384 Stunden entscheidet die Lesart (`offen` bleibt `offen`), darüber `nichtGeregelt`.
    * @key p133/abs1/satz3 -/
def fortsetzungOhneAnordnung (technischeMittelOderAusland : Bool) (dauerInStunden : Nat) (berichtNachFristueberschreitungErstattet : Bool) (vierzehnTageAbBeginn : Wertung) : Ausgang :=
  if !technischeMittelOderAusland && 48 < dauerInStunden && berichtNachFristueberschreitungErstattet then
    if dauerInStunden ≤ 336 then .besteht
    else if dauerInStunden ≤ 384 then vonWertungHinreichend (Wertung.nicht vierzehnTageAbBeginn)
    else .nichtGeregelt
  else .nichtGeregelt

/-- § 133 Abs 1 Satz 1 bis 3: Die Durchführung durch die Kriminalpolizei. Von sich aus darf sie die Maßnahmen des Satzes 1 durchführen (`besteht`). Die anderen sind von der Staatsanwaltschaft anzuordnen (Satz 2, Anordnungsvorbehalt: ohne Anordnung `ausgeschlossen`; mit Anordnung sagt der Satz nichts weiter, `nichtGeregelt`). Satz 3 nimmt die Fortsetzung der Observation nach § 130 Abs 3 Z 2 für bis zu vierzehn Tage von der Anordnung aus (`fortsetzungOhneAnordnung`): Gilt sie, besteht die Durchführung ohne Anordnung (`besteht`), ist die Lesart offen, ist es auch das Ergebnis.
    * @key p133/abs1/satz1
    * @key p133/abs1/satz2
    * @key p133/abs1/satz3 -/
def durchfuehrungDurchKriminalpolizei (m : Massnahme) (angeordnetDurchStaatsanwaltschaft : Bool) (technischeMittelOderAusland : Bool) (dauerInStunden : Nat)
    (berichtNachFristueberschreitungErstattet : Bool) (vierzehnTageAbBeginn : Wertung) : Ausgang :=
  if kriminalpolizeiVonSichAus m then .besteht
  else if angeordnetDurchStaatsanwaltschaft then .nichtGeregelt
  else if m = .observationAbs3 then
    match fortsetzungOhneAnordnung technischeMittelOderAusland dauerInStunden berichtNachFristueberschreitungErstattet vierzehnTageAbBeginn with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .ausgeschlossen
  else .ausgeschlossen

/-- § 133 Abs 2 Satz 1: Die Höchstdauer der Anordnung von Observation nach § 130 Abs 3 und verdeckter Ermittlung nach § 131 Abs 2 ist drei Monate: Das Ende rechnet vom Beginn der Anordnung an (`Datum.plusMonate`, bei fehlendem Tag im Zielmonat der letzte Tag des Monats). Der Text nennt die drei Monate eine Höchstdauer, nicht ausdrücklich eine Frist; ob § 84 Abs 1 Z 5 sie verschiebt, sagt er nicht: Das Ergebnis führt beide Enden (`endeMitOderOhneVerschiebung`).
    * @key p133/abs2/satz1 -/
def hoechstendeDerAnordnung (k : Fristkalender) (beginn : { d : Datum // d.gueltig = true }) : Ende :=
  endeMitOderOhneVerschiebung k (beginn.val.plusMonate 3).toTag

/-- § 133 Abs 2 Satz 1: Die Anordnung darf nur für jenen Zeitraum ergehen, der zur Erreichung des Zwecks voraussichtlich erforderlich ist, längstens für drei Monate. Beides ist notwendig: Überschreitet der Zeitraum die Höchstdauer (Ende `bis` nach dem späteren Ende) oder ist er nicht erforderlich, ist die Anordnung `ausgeschlossen`; reicht der Zeitraum nur bis zwischen die beiden Enden, ist das Ergebnis `offen`.
    * @key p133/abs2/satz1 -/
def anordnungsdauerZulaessig (k : Fristkalender) (beginn : { d : Datum // d.gueltig = true }) (bis : Tag) (voraussichtlichErforderlich : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und ((hoechstendeDerAnordnung k beginn).rechtzeitig bis) voraussichtlichErforderlich)

/-- § 133 Abs 2 Satz 2: Eine neuerliche Anordnung ist jeweils zulässig, soweit die Voraussetzungen fortbestehen und auf Grund bestimmter Tatsachen anzunehmen ist, dass die weitere Observation oder die weitere Durchführung verdeckter Ermittlungen Erfolg haben werde. Hinreichend, beide Voraussetzungen zusammen.
    * @key p133/abs2/satz2 -/
def neuerlicheAnordnungZulaessig (voraussetzungenFortbestehen erfolgAnzunehmen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und voraussetzungenFortbestehen erfolgAnzunehmen)

/-- § 133 Abs 2 Satz 3: Observation und verdeckte Ermittlung sind zu beenden, wenn ihre Voraussetzungen wegfallen, wenn ihr Zweck erreicht ist oder voraussichtlich nicht mehr erreicht werden kann oder wenn die Staatsanwaltschaft die Einstellung anordnet. Einer der vier Gründe löst die Pflicht aus (Kleene-„oder“); liegt keiner vor, sagt der Satz nichts (`nichtGeregelt`).
    * @key p133/abs2/satz3 -/
def ermittlungBeendenGeboten (voraussetzungenWegfallen zweckErreicht zweckNichtMehrErreichbar einstellungAngeordnet : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder voraussetzungenWegfallen (Wertung.oder zweckErreicht (Wertung.oder zweckNichtMehrErreichbar einstellungAngeordnet)))

/-- § 133 Abs 3 Satz 1: Observation, verdeckte Ermittlungen und Scheingeschäft sind durch die Kriminalpolizei durchzuführen. Der Satz hat kein „nur“ und nennt keine Rechtsfolge einer Durchführung durch eine andere Stelle (Sollvorschrift): Die Durchführung durch die Kriminalpolizei erfüllt ihn (`besteht`), durch eine andere Stelle sagt er nichts (`nichtGeregelt`, nicht `ausgeschlossen`).
    * @key p133/abs3/satz1 -/
def durchfuehrendeStelle (s : Stelle) : Ausgang := vonWertungHinreichend (Wertung.ofBool (decide (s = .kriminalpolizei)))

/-- § 133 Abs 3 Satz 2: Die Verwendung technischer Mittel zur optischen oder akustischen Überwachung von Personen im Zuge dieser Ermittlungsmaßnahmen ist nur unter den Voraussetzungen des § 136 zulässig. Brücke zu `ueberwachungZulaessig`: Ist die Überwachung nach § 136 `ausgeschlossen` oder nicht gedeckt (`nichtGeregelt`: § 136 sagt dann nichts), ist sie hier `ausgeschlossen`; deckt § 136 sie (`besteht`), sagt der Satz nichts weiter (`nichtGeregelt`); `offen` bleibt `offen`.
    * @key p133/abs3/satz2 -/
def technischeUeberwachungImZugeDerMassnahme (nachParagraph136 : Ausgang) : Ausgang :=
  match nachParagraph136 with
  | .besteht => .nichtGeregelt
  | .ausgeschlossen => .ausgeschlossen
  | .nichtGeregelt => .ausgeschlossen
  | .offen => .offen

/-- Ob die Zustellung nach Abs 4 Satz 1 für die Maßnahme vorgesehen ist: Observation nach § 130 Abs 3, verdeckte Ermittlung nach § 131 Abs 2 und das Scheingeschäft (nach seinem Abschluss). -/
def zustellpflichtigeMassnahme : Massnahme → Bool
  | .observationAbs3 => true
  | .verdeckteErmittlungAbs2 => true
  | .scheingeschaeftSuchtmittelOderFalschgeld => true
  | .scheingeschaeftAnderes => true
  | .observationAbs1 => false
  | .verdeckteErmittlungAbs1 => false

/-- § 133 Abs 4 Satz 1: Nach Beendigung der Observation nach § 130 Abs 3 und der verdeckten Ermittlung nach § 131 Abs 2 und nach Abschluss des Scheingeschäfts sind dem Beschuldigten und den Betroffenen, sofern ihre Identität bekannt oder ohne besonderen Verfahrensaufwand feststellbar ist, die Anordnungen und Genehmigungen nach Abs 1 und 2 zuzustellen. Die Pflicht besteht, wenn die Maßnahme beendet oder abgeschlossen ist, die Identität bekannt oder feststellbar ist und die Zustellung nicht nach Satz 2 aufgeschoben ist; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p133/abs4/satz1 -/
def zustellungspflicht (m : Massnahme) (beendetOderAbgeschlossen identitaetBekannt identitaetOhneBesondererAufwandFeststellbar aufgeschoben : Bool) : Ausgang :=
  if zustellpflichtigeMassnahme m && beendetOderAbgeschlossen && (identitaetBekannt || identitaetOhneBesondererAufwandFeststellbar) && !aufgeschoben then .besteht else .nichtGeregelt

/-- § 133 Abs 4 Satz 2: Die Zustellung kann aufgeschoben werden, solange durch sie der Zweck der Ermittlungen in diesem oder in einem anderen Verfahren gefährdet wäre: bei Gefährdung `besteht` die Möglichkeit, ohne Gefährdung sagt der Satz nichts (`nichtGeregelt`, kein „nur“).
    * @key p133/abs4/satz2 -/
def aufschubZulaessig (zweckGefaehrdet : Wertung) : Ausgang := vonWertungHinreichend zweckGefaehrdet

/-- Brücke: Der Aufschub der Zustellung nach § 133 Abs 4 Satz 2 rechnet wie der nach § 116 Abs 5 Satz 2 (`Bankauskunft.aufschubZulaessig`, gleiche Voraussetzung). -/
theorem aufschub_wie_116 :
    aufschubZulaessig .ja = AustrianLawLean.StPO.Bankauskunft.aufschubZulaessig .ja ∧ aufschubZulaessig .nein = AustrianLawLean.StPO.Bankauskunft.aufschubZulaessig .nein ∧
    aufschubZulaessig .offen = AustrianLawLean.StPO.Bankauskunft.aufschubZulaessig .offen := by
  decide

/-- § 133 Abs 5 Satz 1: Von der Verfolgung eines Beschuldigten wegen der strafbaren Handlung, zu deren Begehung er nach § 5 Abs 3 verleitet wurde, hat die Staatsanwaltschaft abzusehen. Die Pflicht besteht, wenn die Verleitung nach `Verfahrensgrundsaetze.verleitenUnzulaessig` unzulässig ist (`ausgeschlossen` dort; RS0130354: Weise, die dem fairen Verfahren widerstreitet) **und** der Beschuldigte selbst beeinflusst wurde: Das Verfolgungshindernis wirkt nur für den Täter, bei dem es vorliegt (RS0132243, `ausgeschlossen` für andere). Ein Beweisverbot folgt daraus nicht (RS0132556); das Hindernis ist in der Nichtigkeitsbeschwerde aus Z 9 lit b beachtlich (RS0132643).
    * @key p133/abs5/satz1 -/
def verfolgungAbzusehen (strafverfolgungsorgan : Bool) (widerstreitetFairemVerfahren : Wertung) (beschuldigterSelbstVerleitet : Bool) : Ausgang :=
  if !beschuldigterSelbstVerleitet then .ausgeschlossen
  else match AustrianLawLean.StPO.Verfahrensgrundsaetze.verleitenUnzulaessig strafverfolgungsorgan widerstreitetFairemVerfahren with
    | .ausgeschlossen => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-- § 133 Abs 5 Satz 2 mit § 191 Abs 2 Satz 1: § 191 Abs 2 gilt sinngemäß. Nach Einbringen der Anklage (im Verfahren vor dem Landesgericht als Geschworenen- oder Schöffengericht nach Rechtswirksamkeit der Anklageschrift) hat das Gericht unter denselben Voraussetzungen das Verfahren bis zum Schluss der Hauptverhandlung mit Beschluss einzustellen. Hier gilt „dieselben Voraussetzungen“ als die des Satzes 1 (`verfolgungAbzusehen`): Besteht die Pflicht der Staatsanwaltschaft, abzusehen, besteht nach der Anklage die Pflicht des Gerichts, einzustellen (`besteht`, solange die Hauptverhandlung nicht geschlossen ist); ist jene offen, ist es auch diese; sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p133/abs5/satz2 -/
def einstellungDurchGericht (anklageWirksamEingebracht schlussDerHauptverhandlung : Bool) (nachSatz1 : Ausgang) : Ausgang :=
  if anklageWirksamEingebracht && !schlussDerHauptverhandlung then
    match nachSatz1 with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt
  else .nichtGeregelt

/-- Beispiele zur Zuständigkeit: Die Kriminalpolizei führt einfache Observation, einfache verdeckte Ermittlung und das Scheingeschäft zur Sicherstellung von Suchtmitteln und Falschgeld von sich aus durch; die anderen braucht die Anordnung; die Observation darf mit Bericht bis 14 Tage fortgesetzt werden (336 Stunden nach beiden Lesarten, bis 384 nach der zweiten), aber nicht, wenn technische Mittel oder Ausland im Spiel sind (die Gesamtfunktion `durchfuehrungDurchKriminalpolizei` verbindet Anordnungsvorbehalt und Fortsetzung); die Sollvorschrift der Durchführung durch Kriminalpolizei; die technische Überwachung nur nach § 136. -/
theorem observation_zustaendigkeit_beispiele :
    kriminalpolizeiVonSichAus .observationAbs1 = true ∧ kriminalpolizeiVonSichAus .observationAbs3 = false ∧ kriminalpolizeiVonSichAus .verdeckteErmittlungAbs1 = true ∧
    kriminalpolizeiVonSichAus .verdeckteErmittlungAbs2 = false ∧ kriminalpolizeiVonSichAus .scheingeschaeftSuchtmittelOderFalschgeld = true ∧
    kriminalpolizeiVonSichAus .scheingeschaeftAnderes = false ∧ anordnungDerStaatsanwaltschaft .scheingeschaeftAnderes = true ∧
    anordnungDerStaatsanwaltschaft .observationAbs1 = false ∧
    durchfuehrungDurchKriminalpolizei .observationAbs1 false false 10 false .nein = .besteht ∧ durchfuehrungDurchKriminalpolizei .observationAbs3 false true 10 false .nein = .ausgeschlossen ∧
    durchfuehrungDurchKriminalpolizei .observationAbs3 true false 10 false .nein = .nichtGeregelt ∧ durchfuehrungDurchKriminalpolizei .verdeckteErmittlungAbs2 false false 100 true .ja = .ausgeschlossen ∧
    durchfuehrungDurchKriminalpolizei .observationAbs3 false false 100 true .nein = .besteht ∧ durchfuehrungDurchKriminalpolizei .observationAbs3 false false 100 false .nein = .ausgeschlossen ∧
    durchfuehrungDurchKriminalpolizei .observationAbs3 false true 100 true .nein = .ausgeschlossen ∧ durchfuehrungDurchKriminalpolizei .observationAbs3 false false 380 true .ja = .ausgeschlossen ∧
    durchfuehrungDurchKriminalpolizei .observationAbs3 false false 380 true .nein = .besteht ∧ durchfuehrungDurchKriminalpolizei .observationAbs3 false false 380 true .offen = .offen ∧
    fortsetzungOhneAnordnung false 336 true .ja = .besteht ∧ fortsetzungOhneAnordnung false 336 true .nein = .besteht ∧ fortsetzungOhneAnordnung false 49 true .ja = .besteht ∧
    fortsetzungOhneAnordnung false 337 true .ja = .nichtGeregelt ∧ fortsetzungOhneAnordnung false 337 true .nein = .besteht ∧ fortsetzungOhneAnordnung false 337 true .offen = .offen ∧
    fortsetzungOhneAnordnung false 384 true .nein = .besteht ∧ fortsetzungOhneAnordnung false 385 true .nein = .nichtGeregelt ∧
    fortsetzungOhneAnordnung false 48 true .nein = .nichtGeregelt ∧ fortsetzungOhneAnordnung false 100 false .nein = .nichtGeregelt ∧
    fortsetzungOhneAnordnung true 100 true .nein = .nichtGeregelt ∧
    durchfuehrendeStelle .kriminalpolizei = .besteht ∧ durchfuehrendeStelle .staatsanwaltschaft = .nichtGeregelt ∧
    technischeUeberwachungImZugeDerMassnahme .besteht = .nichtGeregelt ∧ technischeUeberwachungImZugeDerMassnahme .nichtGeregelt = .ausgeschlossen ∧
    technischeUeberwachungImZugeDerMassnahme .ausgeschlossen = .ausgeschlossen ∧ technischeUeberwachungImZugeDerMassnahme .offen = .offen := by
  decide

/-- Beispiele zur Dauer (Kalender `argKalender .offen`): Beginn 10. März 2026 (Dienstag), drei Monate bis 10. Juni 2026 (Mittwoch): beide Enden fallen zusammen. Beginn 31. Mai 2026: Ziel 31. August 2026 (Montag). Beginn 30. November 2026: Ziel 28. Februar 2027 (Sonntag, nach Z 5 der Montag, der 1. März 2027): offen bis dahin. Zeiträume bis zum Ende sind unbedenklich, danach `ausgeschlossen`; ein nicht erforderlicher Zeitraum ist `ausgeschlossen`. -/
theorem observation_dauer_beispiele :
    hoechstendeDerAnordnung (argKalender .offen) ⟨⟨2026, 3, 10⟩, by decide⟩ = .am (tagNr 2026 6 10) ∧
    hoechstendeDerAnordnung (argKalender .offen) ⟨⟨2026, 5, 31⟩, by decide⟩ = .am (tagNr 2026 8 31) ∧
    hoechstendeDerAnordnung (argKalender .offen) ⟨⟨2026, 11, 30⟩, by decide⟩ = .offen (tagNr 2027 2 28) (tagNr 2027 3 1) ∧
    anordnungsdauerZulaessig (argKalender .offen) ⟨⟨2026, 3, 10⟩, by decide⟩ (tagNr 2026 6 10) .ja = .nichtGeregelt ∧
    anordnungsdauerZulaessig (argKalender .offen) ⟨⟨2026, 3, 10⟩, by decide⟩ (tagNr 2026 6 11) .ja = .ausgeschlossen ∧
    anordnungsdauerZulaessig (argKalender .offen) ⟨⟨2026, 3, 10⟩, by decide⟩ (tagNr 2026 6 10) .nein = .ausgeschlossen ∧
    anordnungsdauerZulaessig (argKalender .offen) ⟨⟨2026, 11, 30⟩, by decide⟩ (tagNr 2027 3 1) .ja = .offen ∧
    anordnungsdauerZulaessig (argKalender .offen) ⟨⟨2026, 11, 30⟩, by decide⟩ (tagNr 2027 3 2) .ja = .ausgeschlossen ∧
    neuerlicheAnordnungZulaessig .ja .ja = .besteht ∧ neuerlicheAnordnungZulaessig .ja .nein = .nichtGeregelt ∧ neuerlicheAnordnungZulaessig .nein .ja = .nichtGeregelt ∧
    neuerlicheAnordnungZulaessig .ja .offen = .offen ∧
    ermittlungBeendenGeboten .nein .nein .nein .nein = .nichtGeregelt ∧ ermittlungBeendenGeboten .ja .nein .nein .nein = .besteht ∧
    ermittlungBeendenGeboten .nein .ja .nein .nein = .besteht ∧ ermittlungBeendenGeboten .nein .nein .ja .nein = .besteht ∧
    ermittlungBeendenGeboten .nein .nein .nein .ja = .besteht ∧ ermittlungBeendenGeboten .nein .nein .nein .offen = .offen := by
  decide +kernel

/-- Beispiele zur Zustellung: Die Zustellung ist nach Beendigung der Observation nach Abs 3, der verdeckten Ermittlung nach Abs 2 und des Scheingeschäfts zu verfügen, wenn die Identität bekannt oder feststellbar ist und nicht aufgeschoben wird; die einfache Observation und die einfache verdeckte Ermittlung sind davon nicht erfasst; der Aufschub gilt bei Zweckgefährdung. -/
theorem observation_zustellung_beispiele :
    zustellungspflicht .observationAbs3 true true false false = .besteht ∧ zustellungspflicht .observationAbs3 true false true false = .besteht ∧
    zustellungspflicht .observationAbs3 true false false false = .nichtGeregelt ∧ zustellungspflicht .observationAbs3 false true false false = .nichtGeregelt ∧
    zustellungspflicht .observationAbs3 true true false true = .nichtGeregelt ∧ zustellungspflicht .observationAbs1 true true false false = .nichtGeregelt ∧
    zustellungspflicht .scheingeschaeftAnderes true true false false = .besteht ∧ zustellungspflicht .scheingeschaeftSuchtmittelOderFalschgeld true true false false = .besteht ∧
    zustellungspflicht .verdeckteErmittlungAbs1 true true false false = .nichtGeregelt ∧ zustellungspflicht .verdeckteErmittlungAbs2 true true false false = .besteht ∧
    aufschubZulaessig .ja = .besteht ∧ aufschubZulaessig .nein = .nichtGeregelt ∧ aufschubZulaessig .offen = .offen := by
  decide

/-- Beispiele zur Tatprovokation (mit der Einstellung durch das Gericht nach der Anklage, § 133 Abs 5 Satz 2 mit § 191 Abs 2): Von der Verfolgung ist abzusehen, wenn ein Strafverfolgungsorgan den Beschuldigten selbst in einer dem fairen Verfahren widerstreitenden Weise verleitet hat; wurde ein anderer verleitet (RS0132243), oder verleitet kein Strafverfolgungsorgan, besteht die Pflicht nicht beziehungsweise `nichtGeregelt`; ob die Weise widerstreitet, kann offen sein. -/
theorem tatprovokation_beispiele :
    verfolgungAbzusehen true .ja true = .besteht ∧ verfolgungAbzusehen true .ja false = .ausgeschlossen ∧ verfolgungAbzusehen true .nein true = .nichtGeregelt ∧
    verfolgungAbzusehen true .offen true = .offen ∧ verfolgungAbzusehen false .ja true = .nichtGeregelt ∧
    einstellungDurchGericht true false (verfolgungAbzusehen true .ja true) = .besteht ∧ einstellungDurchGericht false false (verfolgungAbzusehen true .ja true) = .nichtGeregelt ∧
    einstellungDurchGericht true true (verfolgungAbzusehen true .ja true) = .nichtGeregelt ∧ einstellungDurchGericht true false (verfolgungAbzusehen true .ja false) = .nichtGeregelt ∧
    einstellungDurchGericht true false (verfolgungAbzusehen true .offen true) = .offen := by
  decide

/-! ## Optische und akustische Überwachung von Personen (§ 136) -/

/-- Mehr als zehn Jahre Freiheitsstrafe (Obergrenze in Monaten, mehr als 120). -/
def mehrAlsZehnJahre (strafdrohungMonate : Nat) : Bool := decide (120 < strafdrohungMonate)

/-- § 136 Abs 1 Z 1: wenn und solange der dringende Verdacht besteht, dass eine von der Überwachung betroffene Person eine andere entführt oder sich ihrer sonst bemächtigt hat, und sich die Überwachung auf Vorgänge und Äußerungen zur Zeit und am Ort der Freiheitsentziehung beschränkt. Beide Voraussetzungen zugleich.
    * @key p136/abs1/z1 -/
def ueberwachungAbs1Z1 (dringenderVerdachtEntfuehrungOderBemaechtigung : Wertung) (beschraenktAufZeitUndOrtDerFreiheitsentziehung : Bool) : Wertung :=
  Wertung.und dringenderVerdachtEntfuehrungOderBemaechtigung (Wertung.ofBool beschraenktAufZeitUndOrtDerFreiheitsentziehung)

/-- § 136 Abs 1 Z 2: wenn sie sich auf Vorgänge und Äußerungen beschränkt, die zur Kenntnisnahme eines verdeckten Ermittlers oder sonst einer von der Überwachung informierten Person bestimmt sind oder von dieser unmittelbar wahrgenommen werden können, und sie zur Aufklärung eines Verbrechens (§ 17 Abs 1 StGB) erforderlich scheint.
    * @key p136/abs1/z2 -/
def ueberwachungAbs1Z2 (beschraenktAufWahrnehmbaresFuerEingeweihte : Bool) (verbrechenAufklaerungErforderlich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool beschraenktAufWahrnehmbaresFuerEingeweihte) verbrechenAufklaerungErforderlich

/-- § 136 Abs 1 Z 3 Satz 1: Anlass der Überwachung ist die Aufklärung eines mit mehr als zehn Jahren Freiheitsstrafe bedrohten Verbrechens, einer Straftat nach §§ 278a bis 278e StGB oder die Aufklärung oder Verhinderung von im Rahmen einer kriminellen Organisation oder einer terroristischen Vereinigung begangenen oder geplanten Verbrechen oder die Ermittlung des Aufenthalts des wegen einer davor genannten Straftat Beschuldigten; eines von vier genügt. Zusammen mit der Erschwernis (ansonsten aussichtslos oder wesentlich erschwert) und lit a oder lit b (dringender Tatverdacht der Zielperson oder angenommener Kontakt einer solcherart dringend verdächtigen Person mit ihr).
    * @key p136/abs1/z3/satz1
    * @key p136/abs1/z3/lita
    * @key p136/abs1/z3/litb -/
def ueberwachungAbs1Z3 (strafdrohungMonate : Nat) (straftatNach278aBis278e verbrechenImRahmenOrganisationOderVereinigung aufenthaltsermittlungDesBeschuldigten : Bool)
    (aussichtslosOderWesentlichErschwert zielpersonDringendVerdaechtig kontaktAnzunehmen : Wertung) : Wertung :=
  Wertung.und
    (Wertung.ofBool (mehrAlsZehnJahre strafdrohungMonate || straftatNach278aBis278e || verbrechenImRahmenOrganisationOderVereinigung || aufenthaltsermittlungDesBeschuldigten))
    (Wertung.und aussichtslosOderWesentlichErschwert (Wertung.oder zielpersonDringendVerdaechtig kontaktAnzunehmen))

/-- § 136 Abs 2: Soweit dies zur Durchführung einer Überwachung nach Abs 1 Z 3 unumgänglich ist, ist es zulässig, in eine bestimmte Wohnung oder in andere durch das Hausrecht geschützte Räume einzudringen, wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass der Beschuldigte die betroffenen Räume benützen werde. Hinreichend, alle Voraussetzungen zusammen.
    * @key p136/abs2 -/
def eindringenZulaessig (ueberwachungNachAbs1Z3 : Bool) (unumgaenglich benuetzenAnzunehmen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool ueberwachungNachAbs1Z3) (Wertung.und unumgaenglich benuetzenAnzunehmen))

/-- § 136 Abs 3 Z 1: Die optische Überwachung ist zulässig, wenn sie sich auf Vorgänge außerhalb einer Wohnung oder anderer durch das Hausrecht geschützter Räume beschränkt und ausschließlich zu dem Zweck erfolgt, Gegenstände oder Örtlichkeiten zu beobachten, um das Verhalten von Personen zu erfassen, die mit den Gegenständen in Kontakt treten oder die Örtlichkeiten betreten.
    * @key p136/abs3/satz1
    * @key p136/abs3/z1 -/
def ueberwachungAbs3Z1 (nurOptisch zurAufklaerungEinerStraftat beschraenktAufVorgaengeAusserhalbVonRaeumen ausschliesslichZweckBeobachtungVonGegenstaendenOderOertlichkeiten : Bool) : Bool :=
  nurOptisch && zurAufklaerungEinerStraftat && beschraenktAufVorgaengeAusserhalbVonRaeumen && ausschliesslichZweckBeobachtungVonGegenstaendenOderOertlichkeiten

/-- § 136 Abs 3 Z 2: Die optische Überwachung ist auch zulässig, wenn sie ausschließlich zu dem in Z 1 erwähnten Zweck in einer Wohnung oder anderen durch das Hausrecht geschützten Räumen erfolgt, die Aufklärung einer vorsätzlich begangenen Straftat, die mit Freiheitsstrafe von mehr als einem Jahr bedroht ist, ansonsten wesentlich erschwert wäre und der Inhaber der Wohnung oder Räume ausdrücklich einwilligt. Alle Voraussetzungen zugleich.
    * @key p136/abs3/satz1
    * @key p136/abs3/z2 -/
def ueberwachungAbs3Z2 (nurOptisch zurAufklaerungEinerStraftat ausschliesslichZweckNachZ1 vorsaetzlicheStraftat : Bool) (strafdrohungMonate : Nat) (wesentlichErschwert : Wertung) (inhaberWilligtAusdruecklichEin : Bool) : Wertung :=
  Wertung.und
    (Wertung.ofBool (nurOptisch && zurAufklaerungEinerStraftat && ausschliesslichZweckNachZ1 && vorsaetzlicheStraftat && mehrAlsEinJahr strafdrohungMonate && inhaberWilligtAusdruecklichEin))
    wesentlichErschwert

/-- § 136 Abs 1 Satz 1, Abs 3 Satz 1, Abs 4: Die optische und akustische Überwachung ist zulässig nach einer der Z 1 bis 3 des Abs 1 oder einer der Z 1 und 2 des Abs 3 (Kleene-„oder“, hinreichend); sie ist **nur** zulässig, soweit die Verhältnismäßigkeit (§ 5, `Verfahrensgrundsaetze.verhaeltnismaessigkeit`) gewahrt wird (Abs 4 Satz 1), und eine Überwachung nach Abs 1 Z 3 zur Verhinderung von im Rahmen einer terroristischen Vereinigung oder einer kriminellen Organisation begangenen oder geplanten Verbrechen ist überdies nur dann zulässig, wenn bestimmte Tatsachen auf eine schwere Gefahr für die öffentliche Sicherheit schließen lassen (Abs 4 Satz 2). Fehlt die Verhältnismäßigkeit oder die schwere Gefahr, ist die Überwachung `ausgeschlossen`.
    * @key p136/abs1/satz1
    * @key p136/abs3/satz1
    * @key p136/abs4/satz1
    * @key p136/abs4/satz2 -/
def ueberwachungZulaessig (abs1Z1 abs1Z2 abs1Z3 abs3Z1 abs3Z2 : Wertung) (gewichtDerStraftat gradDesVerdachts angestrebterErfolg : Wertung)
    (abs1Z3ZurVerhinderungVonTerrorOderOrganisationsverbrechen : Bool) (schwereGefahrFuerOeffentlicheSicherheit : Wertung) : Ausgang :=
  let grundlage := Wertung.oder abs1Z1 (Wertung.oder abs1Z2 (Wertung.oder abs1Z3 (Wertung.oder abs3Z1 abs3Z2)))
  let nachAbs4Satz1 := mitNotwendigerBedingung grundlage (AustrianLawLean.StPO.Verfahrensgrundsaetze.verhaeltnismaessigkeit gewichtDerStraftat gradDesVerdachts angestrebterErfolg)
  if abs1Z3ZurVerhinderungVonTerrorOderOrganisationsverbrechen then
    AustrianLawLean.StPO.Beschlagnahme.verwertungErgebnis nachAbs4Satz1 (vonWertungNotwendig schwereGefahrFuerOeffentlicheSicherheit)
  else nachAbs4Satz1

/-- RS0129771 (zu § 137 Abs 3 Satz 1): Eine Ermittlungsmaßnahme nach § 136 darf – selbst bei Vorliegen der sonstigen Zulässigkeitskriterien – nur für einen künftigen Zeitraum angeordnet werden. Beginnt der Zeitraum vor dem Tag der Anordnung, ist die Anordnung `ausgeschlossen`; ein Beginn am Tag der Anordnung ist nicht ausgeschlossen (die Uhrzeit wird nicht gerechnet), der Rechtssatz sagt dann nichts weiter (`nichtGeregelt`).
    * @key p136/abs1/satz1 -/
def anordnungFuerKuenftigenZeitraum (tagDerAnordnung beginnDesZeitraums : Tag) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (decide (tagDerAnordnung ≤ beginnDesZeitraums)))

/-- Beispiele zur optischen und akustischen Überwachung: Die drei Z des Abs 1 und die beiden des Abs 3 sind alternativ; Abs 3 gilt nur für die optische Überwachung; die Verhältnismäßigkeit ist notwendig (ein offenes Maß macht `offen`, ein fehlendes `ausgeschlossen`); die schwere Gefahr ist bei der Verhinderung von Organisations- oder Terrorverbrechen zusätzlich notwendig; die Anordnung nur für einen künftigen Zeitraum. -/
theorem ueberwachung_beispiele :
    ueberwachungAbs1Z1 .ja true = .ja ∧ ueberwachungAbs1Z1 .ja false = .nein ∧ ueberwachungAbs1Z1 .offen true = .offen ∧
    ueberwachungAbs1Z2 true .ja = .ja ∧ ueberwachungAbs1Z2 false .ja = .nein ∧ ueberwachungAbs1Z2 true .nein = .nein ∧
    ueberwachungAbs1Z3 121 false false false .ja .ja .nein = .ja ∧ ueberwachungAbs1Z3 120 false false false .ja .ja .nein = .nein ∧
    ueberwachungAbs1Z3 0 true false false .ja .nein .ja = .ja ∧ ueberwachungAbs1Z3 0 false true false .ja .ja .nein = .ja ∧
    ueberwachungAbs1Z3 0 false false true .ja .ja .nein = .ja ∧ ueberwachungAbs1Z3 121 false false false .nein .ja .ja = .nein ∧
    ueberwachungAbs1Z3 121 false false false .ja .nein .nein = .nein ∧
    eindringenZulaessig true .ja .ja = .besteht ∧ eindringenZulaessig false .ja .ja = .nichtGeregelt ∧ eindringenZulaessig true .nein .ja = .nichtGeregelt ∧
    eindringenZulaessig true .offen .ja = .offen ∧
    ueberwachungAbs3Z1 true true true true = true ∧ ueberwachungAbs3Z1 false true true true = false ∧ ueberwachungAbs3Z1 true true false true = false ∧
    ueberwachungAbs3Z2 true true true true 13 .ja true = .ja ∧ ueberwachungAbs3Z2 true true true true 12 .ja true = .nein ∧
    ueberwachungAbs3Z2 true true true true 13 .ja false = .nein ∧ ueberwachungAbs3Z2 false true true true 13 .ja true = .nein ∧
    ueberwachungAbs3Z2 true true true true 13 .offen true = .offen ∧
    ueberwachungZulaessig .ja .nein .nein .nein .nein .ja .ja .ja false .nein = .besteht ∧
    ueberwachungZulaessig .nein .nein .nein .nein .nein .ja .ja .ja false .nein = .nichtGeregelt ∧
    ueberwachungZulaessig .nein .nein .ja .nein .nein .ja .ja .ja false .nein = .besteht ∧
    ueberwachungZulaessig .nein .nein .nein .ja .nein .ja .ja .ja false .nein = .besteht ∧
    ueberwachungZulaessig .nein .nein .nein .nein .ja .ja .ja .ja false .nein = .besteht ∧
    ueberwachungZulaessig .ja .nein .nein .nein .nein .nein .ja .ja false .nein = .ausgeschlossen ∧
    ueberwachungZulaessig .ja .nein .nein .nein .nein .offen .ja .ja false .nein = .offen ∧
    ueberwachungZulaessig .nein .nein .ja .nein .nein .ja .ja .ja true .ja = .besteht ∧
    ueberwachungZulaessig .nein .nein .ja .nein .nein .ja .ja .ja true .nein = .ausgeschlossen ∧
    ueberwachungZulaessig .nein .nein .ja .nein .nein .ja .ja .ja true .offen = .offen ∧
    anordnungFuerKuenftigenZeitraum (tagNr 2026 12 14) (tagNr 2026 12 14) = .nichtGeregelt ∧
    anordnungFuerKuenftigenZeitraum (tagNr 2026 12 14) (tagNr 2026 12 15) = .nichtGeregelt ∧
    anordnungFuerKuenftigenZeitraum (tagNr 2026 12 14) (tagNr 2026 12 13) = .ausgeschlossen := by
  decide +kernel

end AustrianLawLean.StPO.ObservationVerdeckteErmittlung
