import AustrianLawLean.StGB.Bausteine

/-!
# Strafgesetzbuch — Vorbeugende Maßnahmen: Unterbringung, Vollzugsreihenfolge, Dauer, bedingte Nachsicht und Entlassung (§§ 21–25, 45, 47 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 21 (`NOR40250127`), § 22 (`NOR40250128`), § 23 (`NOR40250129`),
§ 24 (`NOR40250130`), § 25 (`NOR40250131`), § 45 (`NOR40250132`), § 47 (`NOR40250133`).

Die drei mit Freiheitsentziehung verbundenen Maßnahmen: Unterbringung in einem forensisch-therapeutischen Zentrum (§ 21), in
einer Anstalt für entwöhnungsbedürftige Rechtsbrecher (§ 22) und in einer Anstalt für gefährliche Rückfallstäter (§ 23). Die
Strafdrohung der Anlasstat wird mit `Bausteine.Strafrahmen` beschrieben (`Strafrahmen.mehrAls`, `Strafrahmen.hoechstens`).

Zitate:
* **§ 21 Abs 1 StGB:** „Wer eine Tat nach Abs. 3 unter dem maßgeblichen Einfluss einer schwerwiegenden und nachhaltigen psychischen Störung begangen hat und nur deshalb nicht bestraft werden kann, weil er im Zeitpunkt der Tat wegen dieser Störung zurechnungsunfähig (§ 11) war, ist in einem forensisch-therapeutischen Zentrum unterzubringen, wenn nach seiner Person, nach seinem Zustand und nach der Art der Tat mit hoher Wahrscheinlichkeit zu befürchten ist, dass er sonst in absehbarer Zukunft unter dem maßgeblichen Einfluss seiner psychischen Störung eine mit Strafe bedrohte Handlung mit schweren Folgen begehen werde.“
* **§ 21 Abs 2 StGB:** „Besteht eine solche Befürchtung, so ist in einem forensisch-therapeutischen Zentrum auch unterzubringen, wer, ohne zurechnungsunfähig zu sein, unter dem maßgeblichen Einfluss einer schwerwiegenden und nachhaltigen psychischen Störung eine Tat nach Abs. 3 begangen hat. In diesem Fall ist die Unterbringung zugleich mit der Verhängung der Strafe anzuordnen.“
* **§ 21 Abs 3 StGB:** „Anlass einer strafrechtlichen Unterbringung können nur Taten sein, die mit mehr als einem Jahr Freiheitsstrafe bedroht sind. Wenn die angedrohte Freiheitsstrafe dieser Tat drei Jahre nicht übersteigt, muss sich die Befürchtung nach Abs. 1 auf eine gegen Leib und Leben gerichtete mit mehr als zwei Jahren Freiheitsstrafe bedrohte Handlung oder auf eine gegen die sexuelle Integrität und Selbstbestimmung gerichtete mit mehr als einem Jahr Freiheitsstrafe bedrohte Handlung beziehen. Als Anlasstaten kommen mit Strafe bedrohte Handlungen gegen fremdes Vermögen nicht in Betracht, es sei denn, sie wurden unter Anwendung von Gewalt gegen eine Person oder unter Drohung mit einer gegenwärtigen Gefahr für Leib oder Leben (§ 89) begangen.“
* **§ 22 Abs 2 StGB:** „Von der Unterbringung ist abzusehen, wenn der Rechtsbrecher mehr als zwei Jahre in Strafhaft zu verbüßen hat, die Voraussetzungen für seine strafrechtliche Unterbringung in einem forensisch-therapeutischen Zentrum vorliegen oder der Versuch einer Entwöhnung von vornherein aussichtslos scheint.“
* **§ 23 Abs 1 StGB (Einleitung):** „Wird jemand nach Vollendung des vierundzwanzigsten Lebensjahres zu einer mindestens zweijährigen Freiheitsstrafe verurteilt, so hat das Gericht zugleich seine Unterbringung in einer Anstalt für gefährliche Rückfallstäter anzuordnen,“
* **§ 23 Abs 1 Z 2 StGB:** „wenn er bereits zweimal ausschließlich oder überwiegend wegen Handlungen der in Z 1 genannten Art zu Freiheitsstrafen in der Dauer von jeweils mehr als sechs Monaten verurteilt worden ist und deshalb vor Begehung der nunmehr abgeurteilten Handlungen, jedoch nach Vollendung des neunzehnten Lebensjahres mindestens achtzehn Monate in Strafhaft zugebracht hat und“
* **§ 23 Abs 4 StGB:** „Eine frühere Strafe bleibt außer Betracht, wenn seit ihrer Verbüßung bis zur folgenden Tat mehr als fünf Jahre vergangen sind. In diese Frist werden Zeiten, in denen der Verurteilte auf behördliche Anordnung angehalten worden ist, nicht eingerechnet. Ist die Strafe nur durch Anrechnung einer Vorhaft verbüßt worden, so beginnt die Frist erst mit Rechtskraft des Urteils.“
* **§ 24 Abs 1 StGB:** „Die Unterbringung in einem forensisch-therapeutischen Zentrum oder in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher ist vor einer Freiheitsstrafe zu vollziehen. Die Zeit der Anhaltung ist auf die Strafe anzurechnen.“
* **§ 25 Abs 1 StGB:** „Vorbeugende Maßnahmen sind auf unbestimmte Zeit anzuordnen. Sie sind so lange zu vollziehen, wie es ihr Zweck erfordert. Die Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher darf jedoch nicht länger als zwei Jahre dauern, die Unterbringung in einer Anstalt für gefährliche Rückfallstäter nicht länger als zehn Jahre.“
* **§ 45 Abs 4 StGB:** „Die bedingte Nachsicht anderer vorbeugender Maßnahmen ist unzulässig.“
* **§ 47 Abs 1 StGB:** „Aus einem forensisch-therapeutischen Zentrum sind die Eingewiesenen stets nur unter Bestimmung einer Probezeit bedingt zu entlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 21 (161 Treffer), § 22 (36 Treffer), § 23
(75 Treffer), § 24 (9 Treffer), § 25 (8 Treffer), § 45 (12 Treffer), § 47 (8 Treffer); bei mehr als zehn Treffern nur die ersten
zehn gelesen. Nicht abgefragt: VwGH und VfGH. Eingeordnet:
* § 21, OGH **RS0134881** (`ECLI:AT:OGH0002:2024:RS0134881`, 12Os37/24v, zuletzt 2026-10-19): »Der durch das MVAG 2022 (BGBl I 2022/223) neu eingefügte Begriff der Maßgeblichkeit in § 21 Abs 1 und 2 StGB erfordert keine sachverhaltsmäßige Quantifizierung des Einflusses der schwerwiegenden und nachhaltigen psychischen Störung auf die Anlasstatbegehung.« (`Lage21.stoerungMassgeblich` als Wertung)
* § 21, OGH **RS0134875** (`ECLI:AT:OGH0002:2024:RS0134875`, 14Os37/24h, zuletzt 2024-06-19): »Durch den Verweis auf "die Befürchtung nach Abs 1" in § 21 Abs 3 zweiter Satz StGB wird klargestellt, dass sich die Prognose bei einer mit drei Jahre nicht übersteigenden Freiheitsstrafe bedrohten Anlasstat auf eine bestimmte der in Abs 3 zweiter Satz genannten Handlungen mit schweren Folgen zu beziehen hat.« (`befuerchtungPasst`)
* § 21, OGH **RS0089988** (`ECLI:AT:OGH0002:1978:RS0089988`, 12Os117/78, zuletzt 2025-02-19): »Die im § 21 (§ 23 StGB) StGB genannte Befürchtung verlangt ein hohes Maß an Wahrscheinlichkeit.« (`Lage21.gefaehrlich`)
* §§ 21, 23, OGH **RS0108487** (`ECLI:AT:OGH0002:1997:RS0108487`, 14Os134/97, zuletzt 2024-06-19): »er umfasst nicht nur die tatbestandsmäßigen Folgen, sondern darüber hinaus alle konkreten Tatauswirkungen in der gesellschaftlichen Wirklichkeit« (schwere Folgen als Wertung)
* § 23, OGH **RS0089998** (`ECLI:AT:OGH0002:1977:RS0089998`, 12Os122/77, zuletzt 2006-09-13): »Folgen einer Tat sind nicht nur die unmittelbaren Tatfolgen (= der tatbildmäßige Erfolg), sondern darüber hinaus alle Auswirkungen der Tat.« (schwere Folgen als Wertung)
* § 21, OGH **RS0090083** (`ECLI:AT:OGH0002:1977:RS0090083`, 13Os33/77, zuletzt 2026-10-19): »braucht vom Gericht nicht entschieden zu werden, solange nur feststeht, daß eine solche Komponente (welche die Einweisung nach § 21 Abs 2 StGB begründet) faßbaren Einfluß auf die Tatverübung war.« (`Lage21.stoerungMassgeblich`)
* § 21, OGH **RS0129178** (`ECLI:AT:OGH0002:2013:RS0129178`, 14Os169/13d, zuletzt 2026-10-19): »Aus der Ausgestaltung der Konfiskation als Strafe folgt, dass ein solcher Ausspruch im Fall vorliegender Zurechnungsunfähigkeit (§§ 11, 21 Abs 1 StGB) des Täters, in dessen Eigentum der betreffende Gegenstand steht, unzulässig ist.« (siehe `StGB.VerfallEinziehung`)
* § 22, OGH **RS0120218** (`ECLI:AT:OGH0002:2005:RS0120218`, 13Os63/05x, zuletzt 2024-04-23): »Eine mit gerichtlicher Strafe bedrohte Handlung liegt nur dann vor, wenn sowohl der objektive als auch der subjektive Tatbestand erfüllt sind.« (`Lage21.sonstStrafbar`)
* § 22, OGH **RS0124621** (`ECLI:AT:OGH0002:2008:RS0124621`, 12Os102/08d, zuletzt 2025-04-01): »Der Gesetzesbegriff der Gewöhnung wird mit der gleichen Sinnbedeutung in § 22 Abs 1 StGB sowie in den §§ 27 Abs 5 SMG« (`Lage22.ergeben` als Wertung)
* § 22, OGH **RS0090093** (`ECLI:AT:OGH0002:1984:RS0090093`, 11Os110/84, zuletzt 2017-12-12): »Die Verhängung einer Freiheitsstrafe ist keine Voraussetzung für die Einweisung nach § 22 Abs 1 StGB; es genügt, daß überhaupt eine Verurteilung wegen der Anlaßtat ergeht.« (`entwoehnung_ohne_freiheitsstrafe`)
* § 22, OGH **RS0090112** (`ECLI:AT:OGH0002:1984:RS0090112`, 9Os3/84, zuletzt 2019-07-10): »nur in der Prüfung bestehen, ob dem Angeklagten zum Zeitpunkt der Urteilsfällung noch eine zwei Jahre übersteigende Strafhaft bevorsteht oder nicht« (`Lage22.strafhaftMonate`, `strafhaft_grenze`)
* § 24, OGH **RS0108781** (`ECLI:AT:OGH0002:1997:RS0108781`, 14Os115/97, zuletzt 1997-09-09): »Obwohl die Zeit der Anhaltung nach § 22 StGB auf die Strafe anzurechnen ist (Prinzip des Vikariierens - § 24 Abs 1 StGB)« (`restStrafeMonate`)
* § 24, OGH **RS0090557** (`ECLI:AT:OGH0002:1975:RS0090557`, 13Os55/75, zuletzt 1981-05-05): »weil die mit der Anstaltsunterbringung verbundene Freiheitsentziehung auch länger als es der Dauer der Freiheitsstrafe entspricht (im Extremfall lebenslang) andauern kann.« (`forensisch_ohne_hoechstdauer`)
* § 24, OGH **RS0090159** (`ECLI:AT:OGH0002:1980:RS0090159`, 11Os165/79, zuletzt 1984-12-11): »Entscheidend ist, daß gegenwärtig alle Voraussetzungen für einen Ausspruch nach § 23 StGB vorliegen, da einer Besserung durch den Strafvollzug ohnehin bei der Prüfung nach § 24 Abs 2 StGB Rechnung getragen werden kann.« (`nachStrafeRueckfall`)
* §§ 24, 25, OGH **RS0088478** (`ECLI:AT:OGH0002:1982:RS0088478`, 12Os166/82, zuletzt 1983-03-15): »eine Prüfung nach § 24 Abs 2 StGB - zwar nicht in jedem Fall, aber dann - erforderlich, wenn hiedurch der Zeitraum von einem Jahr seit der letzten Prüfung der Notwendigkeit einer Unterbringung überschritten wird.« (Unterbrechung, nicht modelliert)
* § 24, OGH **RS0089021** (`ECLI:AT:OGH0002:1976:RS0089021`, 12Os29/76, zuletzt 1976-05-25): »weshalb das Fehlen der Möglichkeit einer bedingten Nachsicht der Einweisung in eine Anstalt nach § 23 StGB nicht eine nach § 1 Abs 2 StGB verbotene Schlechterstellung bewirkt.« (`bedingtNachsehbar`)
* §§ 24, 45, OGH **RS0090425** (`ECLI:AT:OGH0002:1980:RS0090425`, 12Os172/79, zuletzt 1980-01-24): »Eine bedingte Nachsicht der verhängten Strafe schließt jedenfalls die Anordnung der Unterbringung in einer Anstalt für geistig abnorme Rechtsbrecher nach § 21 Abs 2 StGB aus.« (Spannung unten)
* § 25, OGH **RS0090353** (`ECLI:AT:OGH0002:1980:RS0090353`, 10Os79/80, zuletzt 1983-03-15): »Die in § 25 Abs 3 StGB normierte Jahresfrist ist jeweils von der letzten Entscheidung über die Notwendigkeit weiterer Unterbringung an zu berechnen.« (`spaetestePruefung`)
* § 25, OGH **RS0090363** (`ECLI:AT:OGH0002:1980:RS0090363`, 10Os79/80, zuletzt 1980-09-30): »§ 25 Abs 3 StGB bezweckt (lediglich) die Gewährleistung einer regelmäßigen Überprüfung, nicht aber eine Befristung der Entscheidung.« (`spaetestePruefung`)
* § 25, OGH **RS0090360** (`ECLI:AT:OGH0002:1980:RS0090360`, 10Os79/80, zuletzt 1980-09-30): »Binnen der in § 25 Abs 3 StGB genannten Frist ist die Prüfung einzuleiten, zur Entscheidung (auf Grund abgeschlossener Prüfung) darf sie auch überschritten werden.« (`spaetestePruefung`: Einleitung der Prüfung)
* § 25, OGH **RS0090356** (`ECLI:AT:OGH0002:1982:RS0090356`, 12Os166/82, zuletzt 1983-03-15): »Wird die Vollziehung der Unterbringung in der Rückfallstäterschaft durch den Vollzug einer Freiheitsstrafe unterbrochen, so entfällt für dessen Dauer die Notwendigkeit einer Prüfung nach § 25 Abs 3 StGB.« (Unterbrechung, nicht modelliert)
* § 25, OGH **RS0090350** (`ECLI:AT:OGH0002:1976:RS0090350`, 11Os124/76, zuletzt 1976-09-15): »Zeitliche Beschränkung der Anhaltezeit (hier: § 22 StGB) im Urteil unzulässig.« (`hoechstdauerMonate`: nur die gesetzliche Grenze)
* § 25, OGH **RS0090174** (`ECLI:AT:OGH0002:1977:RS0090174`, 13Os121/77, zuletzt 1977-11-22): »denn eine Verlängerung der Anhaltungshöchstdauer tritt dadurch nicht ein.« (`hoechstdauerMonate`)
* § 23, OGH **RS0090406** (`ECLI:AT:OGH0002:1986:RS0090406`, 12Os115/86, zuletzt 2017-12-06): »In allen Fällen, in welchen die gesetzlich normierten Einweisungsvoraussetzungen erfüllt sind und ein Absehen von der Einweisung im Gesetz nicht vorgesehen ist, muß die in concreto in Betracht kommenden Maßnahme angeordnet werden« (alle Anordnungen zwingend)
* § 45, OGH **RS0125410** (`ECLI:AT:OGH0002:2009:RS0125410`, 15Os144/09d, zuletzt 2023-10-03): »Gemäß § 45 Abs 2 erster Halbsatz StGB darf die Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher nur zugleich mit der Strafe bedingt nachgesehen werden.« (`bedingtNachsehbar`)
* §§ 22, 45, OGH **RS0112223** (`ECLI:AT:OGH0002:1999:RS0112223`, 13Os179/98, zuletzt 2023-10-03): »Die bedingte Nachsicht gemäß § 45 Abs 1 StGB der Maßnahme nach § 22 Abs 1 StGB ist nur bei gänzlicher bedingter Nachsicht der Strafe möglich.« (`Lesart45.ganzeStrafe`, Spannung unten)
* § 45, OGH **RS0119998** (`ECLI:AT:OGH0002:2005:RS0119998`, 12Os36/05v, zuletzt 2020-02-26): »Die bedingte Nachsicht der Unterbringung in einer Anstalt für geistig abnorme Rechtsbrecher nach § 21 Abs 2 StGB kommt nur zugleich mit gänzlich bedingter Strafnachsicht in Betracht.« (Spannung unten)
* § 45, OGH **RS0132908** (`ECLI:AT:OGH0002:2019:RS0132908`, 13Os81/19i, zuletzt 2019-12-11): »Ohne die von § 21 StGB verlangte Gefährlichkeit darf die Unterbringung überhaupt nicht, also auch nicht bedingt nachgesehen (§ 45 Abs 1 StGB), angeordnet werden.« (Spannung unten)
* § 45, OGH **RS0119302** (`ECLI:AT:OGH0002:2004:RS0119302`, 13Os78/04, zuletzt 2020-05-28): »Bleiben Zweifel an der von § 21 StGB verlangten hohen Wahrscheinlichkeit, liegt diese nicht vor und die Unterbringungsanordnung ist nicht gerechtfertigt« (`Lage21.gefaehrlich`; Spannung unten)
* § 45, OGH **RS0121151** (`ECLI:AT:OGH0002:2006:RS0121151`, 13Os73/06v, zuletzt 2026-03-25): »Denn ohne die vom Gesetz verlangte Gefährlichkeit darf die freiheitsentziehende vorbeugende Maßnahme nach dem Gesetzlichkeitsprinzip des § 1 Abs 1 StGB (Art 7 Abs 1 MRK) überhaupt nicht, also auch nicht bedingt, angeordnet werden.« (`ohne_gefaehrlichkeit_keine_unterbringung`)
* §§ 45, 47, OGH **RS0090287** (`ECLI:AT:OGH0002:1990:RS0090287`, 11Os79/90, zuletzt 1990-09-12): »Die Anordnung der Unterbringung in einer Anstalt für geistig abnorme Rechtsbrecher und die gleichzeitige bedingte Entlassung aus dieser Maßnahme sind ausgeschlossen« (`entlassung`: Gefährlichkeit ja oder nein)
* § 47, OGH **RS0131820** (`ECLI:AT:OGH0002:2017:RS0131820`, 13Os121/17v, zuletzt 2017-12-06): »Der Ausspruch der bedingten Entlassung des Rechtsbrechers aus der Anstalt für geistig abnorme Rechtsbrecher gemäß § 21 Abs 1 StGB neben der Anordnung der Fortsetzung der Anstaltsunterbringung nach § 21 Abs 2 StGB widerspricht der Regelung des § 47 Abs 2 StGB.« (`entlassung`)
* § 47, OGH **RS0134795** (`ECLI:AT:OGH0002:2024:RS0134795`, 13Os12/24z, zuletzt 2024-04-24): »Die Prüfung nach Art 6 Abs 2 MVAG 2022 BGBl I 2022/223 ist jener nach § 47 Abs 1 und 2 StGB logisch vorgelagert.« (Übergangsrecht, nicht modelliert)
* Gelesen und gestrichen (Verfahrensrecht, Übergangsrecht, anderes Gesetz oder ohne Aussage): § 21 RS0117806, RS0114233,
  RS0111482, RS0090341, RS0118581, RS0113980, RS0115054; § 22 RS0127354, RS0090075; § 23 RS0122198, RS0090487, RS0090186; § 24
  RS0101388, RS0087231, RS0087517; § 25 RS0090358; § 45 RS0091645, RS0088113; § 47 RS0113689, RS0091867, RS0090376.

## Spannungen

### Bedingte Nachsicht der Unterbringung nach § 21: aufgehobener § 45 Abs 1 und Abs 4
**Art:** Novelle

**Wortlaut:** § 45 Abs 4 StGB „Die bedingte Nachsicht anderer vorbeugender Maßnahmen ist unzulässig.“ (`NOR40250132`); Abs 1 ist
nach der Anmerkung im RIS durch BGBl. I Nr. 223/2022 aufgehoben; Abs 2 erlaubt die bedingte Nachsicht nur für die Unterbringung
in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher.

**Rechtsprechung:** OGH RS0119998 (12Os36/05v, zuletzt 2020-02-26): »Die bedingte Nachsicht der Unterbringung in einer Anstalt für geistig abnorme Rechtsbrecher nach § 21 Abs 2 StGB kommt nur zugleich mit gänzlich bedingter Strafnachsicht in Betracht.« und RS0132908 (13Os81/19i, zuletzt 2019-12-11): »also auch nicht bedingt nachgesehen (§ 45 Abs 1 StGB)« setzen eine bedingte Nachsicht der Unterbringung nach § 21 voraus; beide sind älter als die Novelle.

**Modell:** Nach geltendem Wortlaut (`bedingtNachsehbar`): nur die Entwöhnungsanstalt ist bedingt nachsehbar, für das
forensisch-therapeutische Zentrum gilt `nein` (`nur_entwoehnung_nachsehbar`). Ob eine Ersatzregelung außerhalb des StGB besteht,
wurde nicht abgefragt.

### Bedingte Nachsicht der Entwöhnungsunterbringung: nur zugleich mit der Strafe oder nur bei ganz bedingter Strafe?
**Art:** Einschränkung

**Wortlaut:** § 45 Abs 2 Satz 1 StGB verlangt, dass die Unterbringung *nur zugleich mit der Strafe* bedingt nachgesehen wird
und die bloße Androhung mit Maßnahmen nach §§ 50 bis 52 genügen werde (`NOR40250132`); dass die Strafe *ganz* bedingt
nachgesehen sein muss, steht dort nicht.

**Rechtsprechung:** RS0125410 (zu § 45 Abs 2, zuletzt 2023-10-03) wiederholt nur den Wortlaut: »darf die Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher nur zugleich mit der Strafe bedingt nachgesehen werden.« RS0112223 (zu § 45 Abs 1 alter Fassung und § 22 Abs 1, zuletzt 2023-10-03) verlangt mehr: »ist nur bei gänzlicher bedingter Nachsicht der Strafe möglich.« Beide nennen zuletzt dieselbe Entscheidung 11Os109/23y; ob RS0112223 damit für Abs 2 geltender Fassung fortgilt, ist aus den Rechtssätzen allein nicht zu erkennen (Entscheidungstext nicht abgefragt).

**Modell:** Zwei Lesarten (`Lesart45`): `wortlaut` (Standard, `lesart45Standard`; nur die Androhung muss genügen) und
`ganzeStrafe` (zusätzlich ganz bedingt nachgesehene Strafe). `lesarten45_weichen_ab` zeigt das Auseinanderfallen: Bei nicht
(ganz) bedingter Strafe und genügender Androhung gibt die erste `ja`, die zweite `nein`.

**Fragen zum Wortlaut:**
* § 23 Abs 1: Kommt es für das Alter von 24 Jahren auf die Tat oder auf die Verurteilung an? Der Wortlaut knüpft an die
  Verurteilung an („Wird jemand nach Vollendung …“); das Modell nimmt das Alter als Eingabe.

## Befunde

* **Anlasstat (`anlasstat_grenze`, `vermoegen_ohne_gewalt`):** Nur Taten mit mehr als einem Jahr Strafdrohung; Vermögensdelikte nur
  mit Gewalt oder Drohung nach § 89 (§ 21 Abs 3).
* **Kleine Anlasstat (`befuerchtung_grenzen`):** Bis drei Jahre Strafdrohung muss die befürchtete Handlung gegen Leib und Leben
  mehr als zwei Jahre oder gegen die sexuelle Integrität mehr als ein Jahr bedroht sein.
* **Vorrang des forensisch-therapeutischen Zentrums (`forensisch_vorrangig`):** Liegen die Voraussetzungen des § 21 vor, ist von
  den Unterbringungen nach §§ 22 und 23 abzusehen.
* **Fristen (`rueckfall_frist_grenzen`, `frist_ohne_anhaltung`):** Eine Vorstrafe zählt für § 23 nur, wenn bis zur folgenden Tat
  höchstens fünf Jahre vergangen sind; Anhaltezeiten zählen nicht.
* **Dauer (`hoechstdauer_grenzen`):** Entwöhnung höchstens 24 Monate, Rückfallstäter höchstens 120 Monate, das
  forensisch-therapeutische Zentrum ohne Höchstdauer.

**Annahmen:**
* Zeiten werden in ganzen Monaten gezählt; die tagesgenaue Berechnung ist nicht modelliert. Fristen, die *mehr als* eine Dauer
  verlangen (§ 23 Abs 4), sind in angefangenen Monaten einzugeben (aufgerundet); die Anhaltezeit nach § 47 Abs 1 Satz 2 in
  vollendeten Monaten (abgerundet), damit sie erst mit dem vollen 24. bzw. 120. Monat abläuft.
* Ob eine Vorstrafe zur Art des § 23 Abs 1 Z 1 oder Abs 1a Z 2 gehört, ob ausländische Verurteilungen nach Abs 5 zählen, ob die
  Taten schwere Folgen befürchten lassen und ob die Störung maßgeblich war, sind Eingaben.
* `Lage21.sonstStrafbar` fasst zusammen, dass die Tat ohne Rücksicht auf die Zurechnungsfähigkeit strafbar wäre (kein
  Rechtfertigungs- oder anderer Ausschlussgrund); auch die Unterbringung nach Abs 2 setzt eine Strafe voraus.

## Nicht modelliert

* @nicht-modelliert p45/t1/satz1: Anmerkung des RIS, dass Abs 1 aufgehoben ist; kein Normtext.
* @nicht-modelliert p25/abs2: Zuständigkeit des Gerichts für die Aufhebung; keine Rechtsfolge im Modell.
* Die Unterbrechung des Maßnahmenvollzugs durch Strafvollzug (RS0088478,
  RS0090356) und das Übergangsrecht des MVAG 2022 (RS0134795).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21–25, 45, 47 StGB (forensisch-therapeutisches Zentrum, Entwöhnung, Rückfallstäter, Vollzugsreihenfolge, Dauer, bedingte Nachsicht, Entlassung), OGH RS0134875, RS0090093, RS0090112, RS0121151; Spannung zum aufgehobenen § 45 Abs 1 | `befuerchtung_grenzen`, `strafhaft_grenze`, `rueckfall_grenzen`, `forensisch_vorrangig`, `hoechstdauer_grenzen`, `nur_entwoehnung_nachsehbar`

namespace AustrianLawLean.StGB.VorbeugendeMassnahmen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Bausteine

/-- Die drei mit Freiheitsentziehung verbundenen vorbeugenden Maßnahmen. -/
inductive Massnahme where
  /-- Forensisch-therapeutisches Zentrum (§ 21). -/
  | forensisch
  /-- Anstalt für entwöhnungsbedürftige Rechtsbrecher (§ 22). -/
  | entwoehnung
  /-- Anstalt für gefährliche Rückfallstäter (§ 23). -/
  | rueckfall
  deriving DecidableEq, Repr

/-! ## Forensisch-therapeutisches Zentrum (§ 21) -/

/-- Wogegen sich eine Handlung richtet (für § 21 Abs 3). -/
inductive Rechtsgut where
  | leibUndLeben
  | sexuelleIntegritaet
  | fremdesVermoegen
  | anderes
  deriving DecidableEq, Repr

/-- Die Anlasstat. -/
structure Anlasstat where
  /-- Angedrohte Strafe. -/
  rahmen : Strafrahmen
  gut : Rechtsgut
  /-- Bei Vermögensdelikten: Gewalt gegen eine Person oder Drohung mit gegenwärtiger Gefahr für Leib oder Leben (§ 89)? -/
  gewaltOderDrohung : Wertung := .offen
  deriving DecidableEq, Repr

/-- Die befürchtete Handlung. -/
structure BefuerchteteHandlung where
  gut : Rechtsgut
  /-- Ihre Strafdrohung. -/
  rahmen : Strafrahmen
  deriving DecidableEq, Repr

/-- § 21 Abs 3 Satz 1 und 3: Taugt die Tat als Anlasstat? Mehr als ein Jahr Strafdrohung; Vermögensdelikte nur mit Gewalt oder
    Drohung.
    @key p21/abs3/satz1, p21/abs3/satz3 -/
def anlasstatW (t : Anlasstat) : Wertung :=
  if t.rahmen.mehrAls 12 then
    if t.gut = .fremdesVermoegen then t.gewaltOderDrohung else .ja
  else .nein

/-- § 21 Abs 3 Satz 2: Passt die befürchtete Handlung zur Anlasstat? Bei einer Anlasstat bis drei Jahre muss sie gegen Leib und
    Leben mit mehr als zwei Jahren oder gegen die sexuelle Integrität mit mehr als einem Jahr bedroht sein (RS0134875).
    @key p21/abs3/satz2 -/
def befuerchtungPasst (tat : Strafrahmen) (b : BefuerchteteHandlung) : Bool :=
  if tat.mehrAls 36 then true
  else match b.gut with
    | .leibUndLeben => b.rahmen.mehrAls 24
    | .sexuelleIntegritaet => b.rahmen.mehrAls 12
    | _ => false

/-- Die Lage für § 21. -/
structure Lage21 where
  tat : Anlasstat
  befuerchtet : BefuerchteteHandlung
  /-- Begangen unter dem maßgeblichen Einfluss einer schwerwiegenden und nachhaltigen psychischen Störung (RS0134881)? -/
  stoerungMassgeblich : Wertung := .offen
  /-- War er im Zeitpunkt der Tat wegen dieser Störung zurechnungsunfähig (§ 11)? -/
  zurechnungsunfaehig : Wertung := .offen
  /-- Wäre die Tat abgesehen von der Zurechnungsfähigkeit strafbar (objektiver und subjektiver Tatbestand, RS0120218)? -/
  sonstStrafbar : Wertung := .offen
  /-- Ist mit hoher Wahrscheinlichkeit (RS0089988) eine solche Handlung mit schweren Folgen zu befürchten? -/
  gefaehrlich : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis zu § 21. -/
inductive Unterbringung21 where
  /-- Abs 1: zurechnungsunfähig, Unterbringung ohne Strafe. -/
  | ohneStrafe
  /-- Abs 2: zurechnungsfähig, Unterbringung zugleich mit der Strafe. -/
  | zugleichMitStrafe
  | keine
  | offen
  deriving DecidableEq, Repr

/-- Die gemeinsamen Voraussetzungen von Abs 1 und 2. -/
def Lage21.grundW (l : Lage21) : Wertung :=
  Wertung.und (Wertung.und (anlasstatW l.tat) (Wertung.ofBool (befuerchtungPasst l.tat.rahmen l.befuerchtet)))
    (Wertung.und l.stoerungMassgeblich l.gefaehrlich)

/-- § 21 Abs 1 und 2: Unterbringung im forensisch-therapeutischen Zentrum.
    @key p21/abs1, p21/abs2/satz1-2 -/
def unterbringung21 (l : Lage21) : Unterbringung21 :=
  match l.grundW, l.sonstStrafbar with
  | .nein, _ => .keine
  | _, .nein => .keine
  | .offen, _ => .offen
  | _, .offen => .offen
  | .ja, .ja =>
    match l.zurechnungsunfaehig with
    | .ja => .ohneStrafe
    | .nein => .zugleichMitStrafe
    | .offen => .offen

/-- Liegen die Voraussetzungen des § 21 vor (Abs 1 oder 2)? -/
def voraussetzungen21 (l : Lage21) : Wertung :=
  match unterbringung21 l with
  | .ohneStrafe | .zugleichMitStrafe => .ja
  | .keine => .nein
  | .offen => .offen

/-- **Satz (§ 21 Abs 3 Satz 1):** Grenze bei mehr als einem Jahr. -/
theorem anlasstat_grenze :
    anlasstatW ⟨Strafrahmen.bis 12, .anderes, .offen⟩ = .nein ∧
    anlasstatW ⟨Strafrahmen.bis 13, .anderes, .offen⟩ = .ja := by
  decide

/-- **Satz (§ 21 Abs 3 Satz 3):** Ein Vermögensdelikt ohne Gewalt oder Drohung ist keine Anlasstat, auch bei hoher Strafdrohung. -/
theorem vermoegen_ohne_gewalt :
    anlasstatW ⟨Strafrahmen.vonBis 12 120, .fremdesVermoegen, .nein⟩ = .nein ∧
    anlasstatW ⟨Strafrahmen.vonBis 12 120, .fremdesVermoegen, .ja⟩ = .ja := by
  decide

/-- **Satz (§ 21 Abs 3 Satz 2):** Grenzen der befürchteten Handlung bei einer Anlasstat bis drei Jahre; ab mehr als drei Jahren
    gilt die Einschränkung nicht. -/
theorem befuerchtung_grenzen :
    befuerchtungPasst (Strafrahmen.bis 36) ⟨.leibUndLeben, Strafrahmen.bis 24⟩ = false ∧
    befuerchtungPasst (Strafrahmen.bis 36) ⟨.leibUndLeben, Strafrahmen.bis 25⟩ = true ∧
    befuerchtungPasst (Strafrahmen.bis 36) ⟨.sexuelleIntegritaet, Strafrahmen.bis 12⟩ = false ∧
    befuerchtungPasst (Strafrahmen.bis 36) ⟨.sexuelleIntegritaet, Strafrahmen.bis 13⟩ = true ∧
    befuerchtungPasst (Strafrahmen.bis 36) ⟨.anderes, Strafrahmen.bis 120⟩ = false ∧
    befuerchtungPasst (Strafrahmen.bis 37) ⟨.anderes, Strafrahmen.bis 1⟩ = true := by
  decide

/-- Eine Musterlage: Anlasstat bis fünf Jahre gegen Leib und Leben, alle Wertungen bejaht. -/
def muster21 : Lage21 :=
  { tat := ⟨Strafrahmen.vonBis 6 60, .leibUndLeben, .offen⟩, befuerchtet := ⟨.leibUndLeben, Strafrahmen.vonBis 6 60⟩,
    stoerungMassgeblich := .ja, zurechnungsunfaehig := .ja, sonstStrafbar := .ja, gefaehrlich := .ja }

/-- **Beispiele (§ 21 Abs 1 und 2):** Zurechnungsunfähig ohne Strafe, zurechnungsfähig zugleich mit der Strafe; offen, solange
    die Zurechnungsfähigkeit offen ist. -/
theorem beispiele21 :
    unterbringung21 muster21 = .ohneStrafe ∧
    unterbringung21 { muster21 with zurechnungsunfaehig := .nein } = .zugleichMitStrafe ∧
    unterbringung21 { muster21 with zurechnungsunfaehig := .offen } = .offen ∧
    unterbringung21 { muster21 with sonstStrafbar := .nein } = .keine ∧
    unterbringung21 { muster21 with stoerungMassgeblich := .nein } = .keine ∧
    unterbringung21 { muster21 with stoerungMassgeblich := .offen } = .offen := by
  decide

/-- **Beispiele:** Die Voraussetzungen des § 21 als Wertung für §§ 22 und 23; das Muster liegt bei einer Anlasstat bis fünf
    Jahre gegen Leib und Leben. -/
theorem voraussetzungen21_faelle :
    voraussetzungen21 muster21 = .ja ∧ voraussetzungen21 { muster21 with zurechnungsunfaehig := .nein } = .ja ∧
    voraussetzungen21 { muster21 with sonstStrafbar := .nein } = .nein ∧
    voraussetzungen21 { muster21 with zurechnungsunfaehig := .offen } = .offen ∧
    muster21.tat = ⟨Strafrahmen.vonBis 6 60, .leibUndLeben, .offen⟩ ∧
    muster21.befuerchtet = ⟨.leibUndLeben, Strafrahmen.vonBis 6 60⟩ := by
  decide

/-- **Befund (RS0119302, RS0121151):** Ohne die verlangte Gefährlichkeit keine Unterbringung. -/
theorem ohne_gefaehrlichkeit_keine_unterbringung (l : Lage21) (h : l.gefaehrlich = .nein) :
    unterbringung21 l = .keine := by
  have : l.grundW = .nein := by
    cases h1 : anlasstatW l.tat <;> cases h2 : befuerchtungPasst l.tat.rahmen l.befuerchtet <;>
      cases h3 : l.stoerungMassgeblich <;> simp [Lage21.grundW, h, h1, h2, h3, Wertung.und, Wertung.ofBool]
  simp [unterbringung21, this]

/-! ## Anstalt für entwöhnungsbedürftige Rechtsbrecher (§ 22) -/

/-- Die Lage für § 22. -/
structure Lage22 where
  /-- Dem Missbrauch eines berauschenden Mittels oder Suchtmittels ergeben (Gewöhnung, RS0124621)? -/
  ergeben : Wertung := .offen
  /-- Verurteilt wegen einer im Rausch oder im Zusammenhang mit der Gewöhnung begangenen Tat oder nach § 287? -/
  verurteiltWegenGewoehnungstat : Wertung := .offen
  /-- Zu befürchten: eine Handlung mit schweren oder Handlungen mit nicht bloß leichten Folgen? -/
  gefaehrlich : Wertung := .offen
  /-- Im Urteilszeitpunkt noch zu verbüßende Strafhaft in Monaten (RS0090112); `some 0` ohne Freiheitsstrafe. -/
  strafhaftMonate : Option Nat
  /-- Liegen die Voraussetzungen des § 21 vor? -/
  voraussetzungen21 : Wertung := .offen
  /-- Scheint der Versuch einer Entwöhnung von vornherein aussichtslos? -/
  aussichtslos : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 22 Abs 2: Ist von der Unterbringung abzusehen?
    @key p22/abs2 -/
def absehen22 (l : Lage22) : Wertung :=
  let haft : Wertung := match l.strafhaftMonate with
    | none => .offen
    | some m => Wertung.ofBool (decide (24 < m))
  Wertung.oder (Wertung.oder haft l.voraussetzungen21) l.aussichtslos

/-- § 22 Abs 1: Einweisung in eine Anstalt für entwöhnungsbedürftige Rechtsbrecher.
    @key p22/abs1 -/
def unterbringung22 (l : Lage22) : Wertung :=
  Wertung.und (Wertung.und (Wertung.und l.ergeben l.verurteiltWegenGewoehnungstat) l.gefaehrlich)
    (Wertung.nicht (absehen22 l))

/-- Musterlage zu § 22. -/
def muster22 : Lage22 :=
  { ergeben := .ja, verurteiltWegenGewoehnungstat := .ja, gefaehrlich := .ja, strafhaftMonate := some 24,
    voraussetzungen21 := .nein, aussichtslos := .nein }

/-- **Satz (§ 22 Abs 2):** Zwei Jahre Strafhaft hindern nicht, mehr als zwei Jahre schon; ohne Angabe bleibt es offen. -/
theorem strafhaft_grenze :
    unterbringung22 muster22 = .ja ∧
    unterbringung22 { muster22 with strafhaftMonate := some 25 } = .nein ∧
    unterbringung22 { muster22 with strafhaftMonate := none } = .offen := by
  decide

/-- Das Muster liegt genau an der Grenze von zwei Jahren Strafhaft. -/
theorem muster22_grenzfall : muster22.strafhaftMonate = some 24 := rfl

/-- **Befund (RS0090093):** Eine Freiheitsstrafe ist nicht Voraussetzung. -/
theorem entwoehnung_ohne_freiheitsstrafe : unterbringung22 { muster22 with strafhaftMonate := some 0 } = .ja := by
  decide

/-- **Satz (§ 22 Abs 2):** Aussichtslose Entwöhnung schließt die Unterbringung aus. -/
theorem aussichtslos_keine_entwoehnung : unterbringung22 { muster22 with aussichtslos := .ja } = .nein := by
  decide

/-! ## Anstalt für gefährliche Rückfallstäter (§ 23) -/

/-- § 23 Abs 4 Satz 2 und 3: Die Frist von der Verbüßung bis zur folgenden Tat in Monaten, ohne Zeiten behördlicher Anhaltung;
    bei Verbüßung nur durch Anrechnung der Vorhaft ab Rechtskraft des Urteils.
    @key p23/abs4/satz2-3 -/
def fristMonate (verbuesstMonat rechtskraftMonat folgetatMonat anhalteMonate : Nat) (nurVorhaft : Bool) : Nat :=
  let beginn := if nurVorhaft then rechtskraftMonat else verbuesstMonat
  folgetatMonat - beginn - anhalteMonate

/-- Eine frühere Verurteilung. -/
structure Vorstrafe where
  /-- Dauer der verhängten Freiheitsstrafe in Monaten. -/
  monate : Nat
  /-- Ausschließlich oder überwiegend wegen Handlungen der Art des Abs 1 Z 1? -/
  artAbs1 : Bool
  /-- Wegen Handlungen der Art des Abs 1a Z 2 (§§ 278b bis 278f, §§ 75, 76 usw., gemeingefährlich)? -/
  artAbs1a : Bool
  /-- Unbedingte Freiheitsstrafe? -/
  unbedingt : Bool
  /-- Nach Vollendung des 16. Lebensjahres verurteilt? -/
  nachSechzehn : Bool
  /-- Deswegen nach Vollendung des 19. Lebensjahres in Strafhaft zugebrachte Monate. -/
  haftNachNeunzehnMonate : Nat
  /-- Angerechnete Anhaltung nach § 21 Abs 2 oder in einer Entwöhnungsanstalt (Abs 3), in Monaten. -/
  anhaltungAngerechnetMonate : Nat
  /-- Frist nach Abs 4 (siehe `fristMonate`), in angefangenen Monaten (aufgerundet; fünf Jahre und ein Tag sind 61). -/
  fristMonate : Nat
  inlaendisch : Bool
  /-- Abs 5: Ist die ausländische Verurteilung zu berücksichtigen (§ 73 und Vergleich mit einem inländischen Urteil)? -/
  auslaendischZuBeruecksichtigen : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 23 Abs 4 Satz 1: Eine frühere Strafe bleibt außer Betracht, wenn mehr als fünf Jahre vergangen sind.
    @key p23/abs4/satz1 -/
def Vorstrafe.beachtlich (v : Vorstrafe) : Bool := decide (v.fristMonate ≤ 60)

/-- § 23 Abs 5: Inländische Verurteilungen zählen, ausländische unter den Voraussetzungen des Abs 5.
    @key p23/abs5 -/
def Vorstrafe.beruecksichtigt (v : Vorstrafe) : Wertung :=
  if v.inlaendisch then .ja else v.auslaendischZuBeruecksichtigen

/-- Zählt die Vorstrafe für Abs 1 Z 2 (jeweils mehr als sechs Monate)? -/
def zaehltAbs1 (v : Vorstrafe) : Wertung :=
  Wertung.und (Wertung.ofBool (v.artAbs1 && decide (6 < v.monate) && v.beachtlich)) v.beruecksichtigt

/-- Zählt die Vorstrafe für Abs 1a Z 2 (nach dem 16. Lebensjahr, unbedingt, mehr als ein Jahr)? -/
def zaehltAbs1a (v : Vorstrafe) : Wertung :=
  Wertung.und (Wertung.ofBool (v.artAbs1a && v.nachSechzehn && v.unbedingt && decide (12 < v.monate) && v.beachtlich))
    v.beruecksichtigt

/-- Dreiwertige Auswertung einer Bedingung über die Vorstrafen: `ja`, wenn sie schon mit den sicher zählenden gilt, `nein`,
    wenn sie nicht einmal mit allen möglicherweise zählenden gilt, sonst `offen`. -/
def dreiwertig (zaehlt : Vorstrafe → Wertung) (test : (Vorstrafe → Bool) → Bool) : Wertung :=
  if test (fun v => decide (zaehlt v = .ja)) then .ja
  else if test (fun v => decide (zaehlt v ≠ .nein)) then .offen
  else .nein

/-- Prüft Abs 1 Z 2 mit einer Auswahl `z`: mindestens zwei Vorstrafen und mindestens 18 Monate Strafhaft (einschließlich
    angerechneter Anhaltung nach Abs 3). -/
def testAbs1 (vs : List Vorstrafe) (z : Vorstrafe → Bool) : Bool :=
  let gez := vs.filter z
  decide (2 ≤ gez.length) && decide (18 ≤ (gez.map (fun v => v.haftNachNeunzehnMonate + v.anhaltungAngerechnetMonate)).sum)

/-- § 23 Abs 1 Z 2 mit Abs 3.
    @key p23/abs1/z2, p23/abs3 -/
def z2Abs1 (vs : List Vorstrafe) : Wertung := dreiwertig zaehltAbs1 (testAbs1 vs)

/-- § 23 Abs 1a Z 2: bereits einmal verurteilt.
    @key p23/abs1a/z2 -/
def z2Abs1a (vs : List Vorstrafe) : Wertung := dreiwertig zaehltAbs1a (fun z => vs.any z)

/-- Die Lage für § 23. -/
structure Lage23 where
  /-- Alter bei der Verurteilung in vollendeten Jahren. -/
  alterJahre : Nat
  /-- Verhängte Freiheitsstrafe in Monaten. -/
  strafeMonate : Nat
  vorstrafen : List Vorstrafe
  /-- Abs 1 Z 1: Verurteilung ausschließlich oder überwiegend wegen der genannten vorsätzlichen Handlungen? -/
  einschlaegigAbs1 : Wertung := .offen
  /-- Abs 1 Z 3: Hang oder Lebensunterhalt, Befürchtung schwerer Folgen? -/
  hangAbs1 : Wertung := .offen
  /-- Abs 1a Z 1: Verurteilung ausschließlich oder überwiegend nach §§ 278b bis 278f? -/
  terrorAbs1a : Wertung := .offen
  /-- Abs 1a Z 3: Hang, Befürchtung schwerer Folgen? -/
  hangAbs1a : Wertung := .offen
  /-- Liegen die Voraussetzungen des § 21 vor? -/
  voraussetzungen21 : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 23 Abs 1: Alter ab 24, Strafe mindestens zwei Jahre, Z 1 bis 3.
    @key p23/abs1/satz1, p23/abs1/z1, p23/abs1/z3 -/
def Lage23.abs1W (l : Lage23) : Wertung :=
  Wertung.und (Wertung.und (Wertung.ofBool (decide (24 ≤ l.alterJahre) && decide (24 ≤ l.strafeMonate))) l.einschlaegigAbs1)
    (Wertung.und (z2Abs1 l.vorstrafen) l.hangAbs1)

/-- § 23 Abs 1a: Alter ab 18, Strafe mindestens 18 Monate, Z 1 bis 3.
    @key p23/abs1a/satz1, p23/abs1a/z1, p23/abs1a/z3 -/
def Lage23.abs1aW (l : Lage23) : Wertung :=
  Wertung.und (Wertung.und (Wertung.ofBool (decide (18 ≤ l.alterJahre) && decide (18 ≤ l.strafeMonate))) l.terrorAbs1a)
    (Wertung.und (z2Abs1a l.vorstrafen) l.hangAbs1a)

/-- § 23 Abs 2: Unterbringung in einer Anstalt für gefährliche Rückfallstäter, außer die Voraussetzungen des § 21 liegen vor.
    @key p23/abs2 -/
def unterbringung23 (l : Lage23) : Wertung :=
  Wertung.und (Wertung.oder l.abs1W l.abs1aW) (Wertung.nicht l.voraussetzungen21)

/-- Eine inländische einschlägige Vorstrafe von `m` Monaten mit `haft` Monaten Strafhaft und Frist `frist`. -/
def vorstrafe (m haft frist : Nat) : Vorstrafe :=
  { monate := m, artAbs1 := true, artAbs1a := false, unbedingt := true, nachSechzehn := true, haftNachNeunzehnMonate := haft,
    anhaltungAngerechnetMonate := 0, fristMonate := frist, inlaendisch := true }

/-- Musterlage zu § 23 Abs 1. -/
def muster23 : Lage23 :=
  { alterJahre := 24, strafeMonate := 24, vorstrafen := [vorstrafe 7 9 60, vorstrafe 7 9 0], einschlaegigAbs1 := .ja,
    hangAbs1 := .ja, terrorAbs1a := .nein, hangAbs1a := .nein, voraussetzungen21 := .nein }

/-- **Satz (§ 23 Abs 1):** Grenzen bei Alter 24, Strafe 24 Monate, Vorstrafen von mehr als sechs Monaten, 18 Monaten Haft. -/
theorem rueckfall_grenzen :
    unterbringung23 muster23 = .ja ∧
    unterbringung23 { muster23 with alterJahre := 23 } = .nein ∧
    unterbringung23 { muster23 with strafeMonate := 23 } = .nein ∧
    unterbringung23 { muster23 with vorstrafen := [vorstrafe 6 9 0, vorstrafe 7 9 0] } = .nein ∧
    unterbringung23 { muster23 with vorstrafen := [vorstrafe 7 9 0, vorstrafe 7 8 0] } = .nein ∧
    unterbringung23 { muster23 with vorstrafen := [vorstrafe 7 9 0] } = .nein := by
  decide

/-- Das Muster liegt an allen Grenzen des Abs 1: Alter 24, Strafe 24 Monate, Vorstrafen je 7 Monate mit zusammen 18 Monaten
    Haft, eine Frist genau 60 Monate; Abs 1a ist verneint. -/
theorem muster23_grenzfall :
    muster23.alterJahre = 24 ∧ muster23.strafeMonate = 24 ∧ muster23.vorstrafen = [vorstrafe 7 9 60, vorstrafe 7 9 0] ∧
    muster23.terrorAbs1a = .nein ∧ muster23.hangAbs1a = .nein ∧
    vorstrafe 7 9 0 = ⟨7, true, false, true, true, 9, 0, 0, true, .offen⟩ := by
  decide

/-- **Satz (§ 23 Abs 1 Z 2):** Eine einzige Vorstrafe genügt nicht, auch mit 18 Monaten Haft; für Abs 1a zählt eine Vorstrafe
    der Art des Abs 1 nicht. -/
theorem zwei_vorstrafen_noetig :
    unterbringung23 { muster23 with vorstrafen := [vorstrafe 7 18 0] } = .nein ∧ z2Abs1a [vorstrafe 13 0 0] = .nein := by
  decide

/-- **Satz (§ 23 Abs 4 Satz 1):** Grenze bei fünf Jahren (60 Monaten). -/
theorem rueckfall_frist_grenzen :
    unterbringung23 { muster23 with vorstrafen := [vorstrafe 7 9 61, vorstrafe 7 9 0] } = .nein := by
  decide

/-- **Satz (§ 23 Abs 4 Satz 2 und 3):** Anhaltezeiten zählen nicht in die Frist; bei Verbüßung nur durch Vorhaft läuft sie ab
    Rechtskraft. -/
theorem frist_ohne_anhaltung :
    fristMonate 0 3 70 12 false = 58 ∧ fristMonate 0 3 70 0 false = 70 ∧ fristMonate 0 3 70 0 true = 67 := by
  decide

/-- **Satz (§ 23 Abs 3):** Angerechnete Anhaltung zählt wie Strafhaft. -/
theorem anhaltung_wie_strafhaft :
    unterbringung23 { muster23 with vorstrafen := [vorstrafe 7 9 0, { vorstrafe 7 4 0 with anhaltungAngerechnetMonate := 5 }] }
      = .ja := by
  decide

/-- **Satz (§ 23 Abs 5):** Eine ausländische Vorstrafe zählt nur, wenn sie zu berücksichtigen ist; ohne Angabe bleibt es offen. -/
theorem auslaendische_vorstrafe :
    unterbringung23 { muster23 with vorstrafen := [vorstrafe 7 9 0, { vorstrafe 7 9 0 with inlaendisch := false }] } = .offen ∧
    unterbringung23 { muster23 with vorstrafen := [vorstrafe 7 9 0,
      { vorstrafe 7 9 0 with inlaendisch := false, auslaendischZuBeruecksichtigen := .nein }] } = .nein := by
  decide

/-- **Satz (§ 23 Abs 1a):** Terroristische Straftäter: ab 18 Jahren, mindestens 18 Monate, eine unbedingte Vorstrafe von mehr
    als einem Jahr. -/
theorem terror_grenzen :
    let v : Vorstrafe := { vorstrafe 13 0 0 with artAbs1 := false, artAbs1a := true }
    let l : Lage23 :=
      { muster23 with alterJahre := 18, strafeMonate := 18, vorstrafen := [v], einschlaegigAbs1 := .nein, terrorAbs1a := .ja,
                      hangAbs1a := .ja }
    unterbringung23 l = .ja ∧
    unterbringung23 { l with alterJahre := 17 } = .nein ∧
    unterbringung23 { l with strafeMonate := 17 } = .nein ∧
    unterbringung23 { l with vorstrafen := [{ v with monate := 12 }] } = .nein ∧
    unterbringung23 { l with vorstrafen := [{ v with unbedingt := false }] } = .nein := by
  decide

/-- **Befund (§§ 22 Abs 2, 23 Abs 2):** Das forensisch-therapeutische Zentrum geht den anderen Unterbringungen vor. -/
theorem forensisch_vorrangig (l22 : Lage22) (l23 : Lage23) (h22 : l22.voraussetzungen21 = .ja)
    (h23 : l23.voraussetzungen21 = .ja) : unterbringung22 l22 = .nein ∧ unterbringung23 l23 = .nein := by
  constructor
  · have hj : ∀ a : Wertung, Wertung.oder a .ja = .ja := by intro a; cases a <;> rfl
    have hl : ∀ a : Wertung, Wertung.oder .ja a = .ja := by intro a; cases a <;> rfl
    have : absehen22 l22 = .ja := by simp only [absehen22, h22, hj, hl]
    have hn : ∀ a : Wertung, Wertung.und a .nein = .nein := by intro a; cases a <;> rfl
    simp only [unterbringung22, this, Wertung.nicht, hn]
  · have hn : ∀ a : Wertung, Wertung.und a .nein = .nein := by intro a; cases a <;> rfl
    simp only [unterbringung23, h23, Wertung.nicht, hn]

/-! ## Reihenfolge des Vollzugs (§ 24) -/

/-- § 24 Abs 1 Satz 1 und Abs 2 Satz 1: Wird die Maßnahme vor der Freiheitsstrafe vollzogen?
    @key p24/abs1/satz1, p24/abs2/satz1 -/
def vorDerStrafe : Massnahme → Bool
  | .forensisch => true
  | .entwoehnung => true
  | .rueckfall => false

/-- **Satz (§ 24):** Zentrum und Entwöhnung vor der Strafe, Rückfallstäter danach. -/
theorem reihenfolge :
    vorDerStrafe .forensisch = true ∧ vorDerStrafe .entwoehnung = true ∧ vorDerStrafe .rueckfall = false := by
  decide

/-- § 24 Abs 1 Satz 2 und 3: Die Zeit der Anhaltung wird auf die Strafe angerechnet, auch wenn die Strafe nicht zugleich mit der
    Unterbringung verhängt wurde. Der Parameter `_zugleich` ist deshalb wirkungslos (`anrechnung_auch_spaeter`). Abs 1 gilt nur
    für das forensisch-therapeutische Zentrum und die Entwöhnungsanstalt; die Unterbringung als Rückfallstäter folgt der Strafe
    (Abs 2), eine Anrechnung nach Abs 1 gibt es dort nicht (`rueckfall_ohne_anrechnung`).
    @key p24/abs1/satz2-3 -/
def restStrafeMonate (m : Massnahme) (strafeMonate anhaltungMonate : Nat) (_zugleich : Bool) : Nat :=
  if vorDerStrafe m then strafeMonate - anhaltungMonate else strafeMonate

/-- **Satz (§ 24 Abs 1 Satz 3):** Ob die Strafe zugleich verhängt wurde, ist für die Anrechnung gleich. -/
theorem anrechnung_auch_spaeter (m : Massnahme) (s a : Nat) : restStrafeMonate m s a true = restStrafeMonate m s a false :=
  rfl

/-- **Satz (§ 24 Abs 2):** Bei der Unterbringung als Rückfallstäter wird nach Abs 1 nichts angerechnet. -/
theorem rueckfall_ohne_anrechnung (s a : Nat) (z : Bool) : restStrafeMonate .rueckfall s a z = s := rfl

/-- **Beispiel (§ 24 Abs 1 Satz 2):** 18 Monate Anhaltung auf 30 Monate Strafe lassen 12 Monate. -/
theorem beispiel_anrechnung :
    restStrafeMonate .entwoehnung 30 18 true = 12 ∧ restStrafeMonate .forensisch 30 18 false = 12 ∧
    restStrafeMonate .rueckfall 30 18 true = 30 := by decide

/-- Was nach Aufhebung der Unterbringung oder nach der Entlassung geschieht. -/
inductive NachAufhebung where
  | strafvollzug
  | keinStrafvollzug
  deriving DecidableEq, Repr

/-- § 24 Abs 1 Satz 4 und § 47 Abs 3: Wird die Unterbringung vor Ablauf der Strafzeit aufgehoben oder der Rechtsbrecher aus dem
    forensisch-therapeutischen Zentrum oder der Entwöhnungsanstalt entlassen, folgt der Strafvollzug, außer der Rest wird bedingt
    oder unbedingt erlassen.
    @key p24/abs1/satz4, p47/abs3 -/
def nachAufhebung (restMonate : Nat) (restErlassen : Bool) : NachAufhebung :=
  if restMonate = 0 || restErlassen then .keinStrafvollzug else .strafvollzug

/-- **Satz (§ 24 Abs 1 Satz 4):** Mit Strafrest und ohne Erlass folgt der Strafvollzug. -/
theorem nachAufhebung_faelle :
    nachAufhebung 5 false = .strafvollzug ∧ nachAufhebung 5 true = .keinStrafvollzug ∧
    nachAufhebung 0 false = .keinStrafvollzug := by
  decide

/-- Was nach der Freiheitsstrafe bei angeordneter Rückfallstäter-Unterbringung geschieht. -/
inductive NachStrafe where
  | ueberstellen
  /-- Wie eine bedingte Entlassung (§ 47 Abs 4). -/
  | wieBedingtEntlassen
  | offen
  deriving DecidableEq, Repr

/-- § 24 Abs 2 Satz 2 und § 47 Abs 4: Vor der Überstellung prüft das Gericht von Amts wegen, ob die Unterbringung noch notwendig
    ist; die Entscheidung, dass sie nicht mehr notwendig ist, steht der bedingten Entlassung gleich (RS0090159).
    @key p24/abs2/satz2, p47/abs4 -/
def nachStrafeRueckfall (nochNotwendig : Wertung) : NachStrafe :=
  match nochNotwendig with
  | .ja => .ueberstellen
  | .nein => .wieBedingtEntlassen
  | .offen => .offen

/-- **Satz (§ 47 Abs 4):** Nicht mehr notwendig heißt bedingt entlassen. -/
theorem nachStrafe_faelle :
    nachStrafeRueckfall .ja = .ueberstellen ∧ nachStrafeRueckfall .nein = .wieBedingtEntlassen ∧
    nachStrafeRueckfall .offen = .offen := by
  decide

/-! ## Dauer (§ 25) -/

/-- § 25 Abs 1: Auf unbestimmte Zeit, solange der Zweck es erfordert; Höchstdauer zwei Jahre für die Entwöhnung, zehn Jahre für
    Rückfallstäter, keine für das forensisch-therapeutische Zentrum (RS0090557, RS0090350).
    @key p25/abs1 -/
def hoechstdauerMonate : Massnahme → Option Nat
  | .forensisch => none
  | .entwoehnung => some 24
  | .rueckfall => some 120

/-- Ist eine Anhaltung von `monate` Monaten noch innerhalb der Höchstdauer? -/
def innerhalbHoechstdauer (m : Massnahme) (monate : Nat) : Bool :=
  match hoechstdauerMonate m with
  | none => true
  | some h => decide (monate ≤ h)

/-- **Satz (§ 25 Abs 1 Satz 3):** Grenzen der Höchstdauer. -/
theorem hoechstdauer_grenzen :
    innerhalbHoechstdauer .entwoehnung 24 = true ∧ innerhalbHoechstdauer .entwoehnung 25 = false ∧
    innerhalbHoechstdauer .rueckfall 120 = true ∧ innerhalbHoechstdauer .rueckfall 121 = false := by
  decide

/-- **Befund (RS0090557):** Das forensisch-therapeutische Zentrum hat keine Höchstdauer. -/
theorem forensisch_ohne_hoechstdauer (n : Nat) : innerhalbHoechstdauer .forensisch n = true := rfl

/-- § 47 Abs 1 Satz 2 mit § 25 Abs 1 Satz 3: Ist die Anhaltezeit nach `monate` Monaten Anhaltung abgelaufen? Das ist eine andere
    Frage als `innerhalbHoechstdauer`: Nach genau 24 (Entwöhnung) bzw. 120 Monaten (Rückfallstäter) ist die Anhaltung noch
    innerhalb der Höchstdauer gewesen, die Anhaltezeit aber abgelaufen. Ohne Höchstdauer läuft sie nie ab.
    @key p25/abs1/satz3 -/
def anhaltezeitAbgelaufen (m : Massnahme) (monate : Nat) : Bool :=
  match hoechstdauerMonate m with
  | none => false
  | some h => decide (h ≤ monate)

/-- **Satz (§ 47 Abs 1 Satz 2):** Grenzen des Ablaufs, beidseitig. -/
theorem abgelaufen_grenzen :
    anhaltezeitAbgelaufen .entwoehnung 23 = false ∧ anhaltezeitAbgelaufen .entwoehnung 24 = true ∧
    anhaltezeitAbgelaufen .rueckfall 119 = false ∧ anhaltezeitAbgelaufen .rueckfall 120 = true ∧
    anhaltezeitAbgelaufen .forensisch 1000 = false := by
  decide

/-- § 25 Abs 3 und 4: Höchstabstand der Prüfungen von Amts wegen in Monaten: alljährlich, bei der Entwöhnung alle sechs Monate.
    @key p25/abs3, p25/abs4 -/
def pruefungsabstandMonate : Massnahme → Nat
  | .forensisch => 12
  | .entwoehnung => 6
  | .rueckfall => 12

/-- § 25 Abs 5: Die nächste Prüfung ist spätestens einen Prüfungsabstand nach der letzten Entscheidung erster Instanz
    einzuleiten (RS0090353, RS0090360).
    @key p25/abs5 -/
def spaetestePruefung (m : Massnahme) (letzteEntscheidungMonat : Nat) : Nat :=
  letzteEntscheidungMonat + pruefungsabstandMonate m

/-- **Beispiel (§ 25 Abs 3 bis 5):** -/
theorem beispiel_pruefung :
    spaetestePruefung .forensisch 10 = 22 ∧ spaetestePruefung .entwoehnung 10 = 16 ∧ spaetestePruefung .rueckfall 0 = 12 := by
  decide

/-! ## Bedingte Nachsicht (§ 45) -/

/-- Lesarten zu § 45 Abs 2 Satz 1 (Spannung oben). -/
inductive Lesart45 where
  /-- Wortlaut und RS0125410: Die Nachsicht ergeht zugleich mit der Strafe; es genügt, dass die bloße Androhung genügen werde. -/
  | wortlaut
  /-- RS0112223 (zu Abs 1 alter Fassung): zusätzlich muss die Strafe ganz bedingt nachgesehen sein. -/
  | ganzeStrafe
  deriving DecidableEq, Repr

/-- Standard: der Wortlaut. -/
def lesart45Standard : Lesart45 := .wortlaut

/-- § 45 Abs 2 Satz 1 und Abs 4: Nur die Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher kann bedingt
    nachgesehen werden, nur zugleich mit der Strafe (das Modell betrifft die Entscheidung im Urteil) und nur wenn die bloße
    Androhung mit Maßnahmen nach §§ 50 bis 52 genügt (RS0125410); andere Maßnahmen nie (RS0089021). `strafeGanzBedingt` zählt nur
    in der Lesart `ganzeStrafe` (RS0112223).
    @key p45/abs2/satz1, p45/abs4 -/
def bedingtNachsehbar (l : Lesart45) (m : Massnahme) (strafeGanzBedingt androhungGenuegt : Wertung) : Wertung :=
  match m with
  | .entwoehnung =>
    match l with
    | .wortlaut => androhungGenuegt
    | .ganzeStrafe => Wertung.und strafeGanzBedingt androhungGenuegt
  | .forensisch => .nein
  | .rueckfall => .nein

/-- **Satz (§ 45 Abs 4):** Nur die Entwöhnung ist bedingt nachsehbar, in jeder Lesart. -/
theorem nur_entwoehnung_nachsehbar (l : Lesart45) (a b : Wertung) :
    bedingtNachsehbar l .forensisch a b = .nein ∧ bedingtNachsehbar l .rueckfall a b = .nein := ⟨rfl, rfl⟩

/-- **Spannung (§ 45 Abs 2 Satz 1):** Die Lesarten fallen auseinander, wenn die Strafe nicht ganz bedingt nachgesehen ist und
    die Androhung genügen würde; sonst stimmen sie überein. -/
theorem lesarten45_weichen_ab :
    bedingtNachsehbar .wortlaut .entwoehnung .nein .ja = .ja ∧
    bedingtNachsehbar .ganzeStrafe .entwoehnung .nein .ja = .nein ∧
    bedingtNachsehbar .wortlaut .entwoehnung .ja .ja = .ja ∧
    bedingtNachsehbar .ganzeStrafe .entwoehnung .ja .ja = .ja ∧
    bedingtNachsehbar .wortlaut .entwoehnung .ja .nein = .nein ∧
    bedingtNachsehbar .ganzeStrafe .entwoehnung .ja .nein = .nein ∧
    bedingtNachsehbar .wortlaut .entwoehnung .nein .offen = .offen ∧
    bedingtNachsehbar .ganzeStrafe .entwoehnung .offen .ja = .offen := by
  decide

/-- **Satz:** Voreingestellt ist der Wortlaut: Die ganz bedingte Strafnachsicht ist keine Voraussetzung. -/
theorem standard45_wortlaut : bedingtNachsehbar lesart45Standard .entwoehnung .nein .ja = .ja := rfl

/-- **Satz:** Genügt die Androhung nicht, ist die Nachsicht in beiden Lesarten ausgeschlossen. -/
theorem ohne_androhung_nie (l : Lesart45) (a : Wertung) : bedingtNachsehbar l .entwoehnung a .nein = .nein := by
  cases l <;> cases a <;> rfl

/-- § 45 Abs 2 Satz 2: Die Probezeit der Strafnachsicht gilt auch für die Unterbringung.
    @key p45/abs2/satz2 -/
def probezeitUnterbringung (probezeitStrafeJahre : Nat) : Nat := probezeitStrafeJahre

/-- **Satz (§ 45 Abs 2 Satz 2):** -/
theorem probezeit_wie_strafe : probezeitUnterbringung 3 = 3 ∧ probezeitUnterbringung 1 = 1 := ⟨rfl, rfl⟩

/-- § 45 Abs 3 mit § 43 Abs 2 Satz 1: Wird die Nachsicht nicht widerrufen, ist die Unterbringung endgültig nachzusehen.
    @key p45/abs3 -/
def endgueltigNachgesehen (widerrufen : Wertung) : Wertung := Wertung.nicht widerrufen

/-- **Satz (§ 45 Abs 3):** -/
theorem endgueltig_faelle :
    endgueltigNachgesehen .nein = .ja ∧ endgueltigNachgesehen .ja = .nein ∧ endgueltigNachgesehen .offen = .offen := by
  decide

/-! ## Entlassung (§ 47) -/

/-- Art der Entlassung. -/
inductive Entlassung where
  | bedingtMitProbezeit
  | unbedingt
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 47 Abs 1 und 2: Aus dem forensisch-therapeutischen Zentrum stets nur bedingt; aus den anderen Anstalten unbedingt nach
    Ablauf der Anhaltezeit (`anhaltezeitAbgelaufen`, nicht `innerhalbHoechstdauer`) oder bei aussichtsloser Fortsetzung der Entwöhnung, sonst bedingt; bedingt zu entlassen ist, wenn die
    Gefährlichkeit nicht mehr besteht (RS0090287, RS0131820).
    @key p47/abs1/satz1-2, p47/abs2 -/
def entlassung (m : Massnahme) (angehaltenMonate : Nat) (fortsetzungErfolglos gefaehrlichkeitWeg : Wertung) : Entlassung :=
  let bedingt : Entlassung := match gefaehrlichkeitWeg with
    | .ja => .bedingtMitProbezeit
    | .nein => .keine
    | .offen => .offen
  match m with
  | .forensisch => bedingt
  | .rueckfall => if anhaltezeitAbgelaufen m angehaltenMonate then .unbedingt else bedingt
  | .entwoehnung =>
    if anhaltezeitAbgelaufen m angehaltenMonate then .unbedingt
    else
      match fortsetzungErfolglos with
      | .ja => .unbedingt
      | .nein => bedingt
      | .offen => .offen

/-- **Satz (§ 47 Abs 1):** Aus dem forensisch-therapeutischen Zentrum nie unbedingt, auch nach langer Anhaltung. -/
theorem forensisch_nie_unbedingt (n : Nat) (a b : Wertung) : entlassung .forensisch n a b ≠ .unbedingt := by
  cases b <;> simp [entlassung]

/-- **Satz (§ 47 Abs 1 Satz 2):** Mit Ablauf der Anhaltezeit (genau 24 bzw. 120 Monate) unbedingt; davor bedingt bei
    weggefallener Gefährlichkeit. -/
theorem entlassung_grenzen :
    entlassung .entwoehnung 24 .nein .nein = .unbedingt ∧ entlassung .entwoehnung 23 .nein .nein = .keine ∧
    entlassung .entwoehnung 23 .ja .nein = .unbedingt ∧ entlassung .entwoehnung 12 .nein .ja = .bedingtMitProbezeit ∧
    entlassung .entwoehnung 23 .offen .ja = .offen ∧
    entlassung .rueckfall 120 .offen .nein = .unbedingt ∧ entlassung .rueckfall 119 .offen .ja = .bedingtMitProbezeit ∧
    entlassung .rueckfall 119 .offen .nein = .keine := by
  decide

end AustrianLawLean.StGB.VorbeugendeMassnahmen
