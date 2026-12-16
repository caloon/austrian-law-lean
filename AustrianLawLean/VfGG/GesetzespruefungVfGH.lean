import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VfGG.GrundbausteineVfGH
import AustrianLawLean.VfGG.KompetenzfeststellungVfGH
import AustrianLawLean.VfGG.VereinbarungsfeststellungVfGH
import AustrianLawLean.VfGG.VerordnungspruefungVfGH

/-!
# Prüfung der Verfassungsmäßigkeit von Gesetzen (§§ 62 bis 65a VfGG, Art 140 B-VG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 62 (`NOR40166683`), § 62a (`NOR40254661`), § 63 (`NOR40166296`), § 64 (`NOR40147891`), § 64a (`NOR40222466`), § 65 (`NOR40147892`), § 65a (`NOR40148333`).

Das Modul erfasst den Abschnitt H des VfGG: den Antrag auf Aufhebung eines Gesetzes als verfassungswidrig, gestellt von einem Gericht, einer unmittelbar betroffenen Person oder einer Partei einer in erster Instanz
von einem ordentlichen Gericht entschiedenen Rechtssache (Gesetzesbeschwerde, § 62a), mit Pflichtinhalt, Voraussetzungen, ausgeschlossenen Verfahren und dem Innehalten des Gerichts (§§ 62, 62a); die Verhandlung mit
der Ladung der Regierung, die das Gesetz zu vertreten hat (§ 63); das Erkenntnis (§ 64); die Erstreckung der Frist für das Außerkrafttreten (§ 64a); die sinngemäße Anwendung auf Gerichtsanträge und die amtswegige Prüfung
(§ 65) und den Kostenersatz (§ 65a). Die Regeln entsprechen denen der Verordnungsprüfung (`VfGG.VerordnungspruefungVfGH`) mit eigenen Zahlen und Organen; wo der Text dieselbe Rechenregel hat, ruft das Modul diese auf und
zeigt in einem Satz die Gleichheit. Die Rechtsprechung des OGH zur Gesetzesbeschwerde (Innehaltungspflicht des Rechtsmittelgerichts nach § 62a Abs 6) ist hier eingeordnet. Die Zuständigkeit regelt Art 140 B-VG
(`BVG.Individualantrag` zum Individualantrag).

Zitate:
* **§ 62 VfGG:**
  * § 62 Abs 1 Satz 1: „Der Antrag, ein Gesetz als verfassungswidrig aufzuheben, muss begehren, dass entweder das Gesetz seinem ganzen Inhalt nach oder dass bestimmte Stellen des Gesetzes als verfassungswidrig aufgehoben werden.“
  * § 62 Abs 1 Satz 2: „Der Antrag hat die gegen die Verfassungsmäßigkeit des Gesetzes sprechenden Bedenken im Einzelnen darzulegen.“
  * § 62 Abs 1 Satz 3: „Wird ein solcher Antrag von einer Person gestellt, die unmittelbar durch die Verfassungswidrigkeit des Gesetzes in ihren Rechten verletzt zu sein behauptet (Art. 140 Abs. 1 Z 1 lit. c B-VG), so ist auch darzutun, inwieweit das Gesetz ohne Fällung einer gerichtlichen Entscheidung oder ohne Erlassung eines Bescheides für sie wirksam geworden ist.“
  * § 62 Abs 2 Satz 1: „Von einem Gericht oder einer Person gemäß § 62a kann der Antrag auf Aufhebung eines Gesetzes oder von bestimmten Stellen eines solchen nur dann gestellt werden, wenn das Gesetz vom Gericht in der anhängigen Rechtssache unmittelbar anzuwenden bzw. wenn die Verfassungsmäßigkeit des Gesetzes eine Vorfrage für die Entscheidung der beim Gericht anhängigen Rechtssache ist oder nach Ansicht der Antragsteller wäre.“
  * § 62 Abs 2 Satz 2: „Der Antrag hat darzulegen, inwiefern das Gericht das Gesetz anzuwenden und welche Auswirkungen die Entscheidung des Verfassungsgerichtshofes auf die beim Gericht anhängige Rechtssache hätte.“
  * § 62 Abs 3: „Hat ein Gericht (Art. 140 Abs. 1 Z 1 lit. a B-VG) einen Antrag auf Aufhebung eines Gesetzes oder von bestimmten Stellen eines solchen gestellt, so dürfen in dem bei ihm anhängigen Verfahren bis zur Verkündung bzw. Zustellung des Erkenntnisses des Verfassungsgerichtshofes nur solche Handlungen vorgenommen oder Anordnungen und Entscheidungen getroffen werden, die durch das Erkenntnis des Verfassungsgerichtshofes nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“
  * § 62 Abs 4: „Hat das Gericht (Art. 140 Abs. 1 Z 1 lit. a B-VG) das Gesetz, dessen Aufhebung beantragt wurde, nicht mehr anzuwenden, so ist der Antrag unverzüglich zurückzuziehen.“
* **§ 62a VfGG:**
  * § 62a Abs 1 Satz 1: „Eine Person, die als Partei einer von einem ordentlichen Gericht in erster Instanz entschiedenen Rechtssache wegen Anwendung eines verfassungswidrigen Gesetzes in ihren Rechten verletzt zu sein behauptet, kann einen Antrag stellen, das Gesetz als verfassungswidrig aufzuheben (Art. 140 Abs. 1 Z 1 lit. d B-VG).“
  * § 62a Abs 1 Satz 2: „Die Stellung eines solchen Antrages ist unzulässig:“
  * § 62a Abs 1 Z 1: „im Verfahren zur Anordnung oder Durchsetzung der Rückstellung widerrechtlich verbrachter oder zurückgehaltener Kinder (§ 111a AußStrG);“
  * § 62a Abs 1 Z 2: „im Besitzstörungsverfahren (§§ 454 bis 459 ZPO);“
  * § 62a Abs 1 Z 3: „im Beweissicherungsverfahren (§§ 384 bis 389 ZPO);“
  * § 62a Abs 1 Z 6: „im Verfahren betreffend mittlerweilige Vorkehrungen gemäß § 180 NO;“
  * § 62a Abs 1 Z 7: „im Verfahren gemäß den Bestimmungen des UVG;“
  * § 62a Abs 1 Z 8: „im Insolvenzverfahren;“
  * § 62a Abs 1 Z 9 Satz 1: „im Exekutionsverfahren und im Verfahren betreffend einstweilige Verfügungen gemäß den Bestimmungen der EO, einschließlich des Verfahrens über die Vollstreckbarerklärung.“
  * § 62a Abs 2: „Der gesetzliche Vertreter eines jugendlichen Beschuldigten (§ 38 JGG) hat das Recht, auch gegen den Willen des Beschuldigten zu dessen Gunsten einen Antrag zu stellen, das Gesetz als verfassungswidrig aufzuheben.“
  * § 62a Abs 3 Satz 1: „Der Antrag hat über die Erfordernisse des § 62 hinaus zu enthalten:“
  * § 62a Abs 3 Z 1: „die Bezeichnung der Entscheidung und des ordentlichen Gerichtes, das sie erlassen hat;“
  * § 62a Abs 3 Z 2: „die Angaben, die erforderlich sind, um zu beurteilen, ob der Antrag rechtzeitig eingebracht ist.“
  * § 62a Abs 4: „Dem Antrag sind eine Ausfertigung, Abschrift oder Kopie der Entscheidung sowie eine Abschrift oder Kopie dieses Rechtsmittels anzuschließen.“
  * § 62a Abs 5 Satz 1: „Der Verfassungsgerichtshof hat das ordentliche Gericht erster Instanz von der Stellung eines Antrages gemäß Abs. 1 unverzüglich zu verständigen.“
  * § 62a Abs 5 Satz 2: „Dieses hat dem Verfassungsgerichtshof seine Entscheidung über die Rechtzeitigkeit und Zulässigkeit des Rechtsmittels mitzuteilen.“
  * § 62a Abs 6: „In dem beim Rechtsmittelgericht anhängigen Verfahren dürfen bis zur Verkündung bzw. Zustellung des Erkenntnisses des Verfassungsgerichtshofes nur solche Handlungen vorgenommen oder Anordnungen und Entscheidungen getroffen werden, die durch das Erkenntnis des Verfassungsgerichtshofes nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“
* **§ 63 VfGG:**
  * § 63 Abs 1 Satz 1: „Der Präsident ordnet ohne Verzug die Verhandlung an.“
  * § 63 Abs 1 Satz 2: „Zu dieser sind der Antragsteller und die zur Vertretung des angefochtenen Gesetzes berufene Regierung zu laden.“
  * § 63 Abs 1 Satz 3: „Zur Vertretung eines angefochtenen Bundesgesetzes ist die Bundesregierung, eines angefochtenen Landesgesetzes die Landesregierung berufen.“
  * § 63 Abs 1 Satz 4: „In den Fällen des Art. 140 Abs. 1 Z 1 lit. a und d B-VG sind auch die an der Rechtssache beteiligten Parteien zu laden.“
  * § 63 Abs 2 Satz 1: „Zugleich mit der Anberaumung der Verhandlung wird die berufene Regierung aufgefordert, eine schriftliche Äußerung über den Gegenstand dem Verfassungsgerichtshof so rechtzeitig vorzulegen, dass die Äußerung spätestens eine Woche vor der Verhandlung dem Gerichtshof vorliegt.“
* **§ 64 VfGG:**
  * § 64 Abs 1: „Das Erkenntnis des Verfassungsgerichtshofes hat auszusprechen, ob der ganze Inhalt des Gesetzes oder bestimmte Stellen desselben als verfassungswidrig aufgehoben werden.“
  * § 64 Abs 2 Satz 1: „Das Erkenntnis ist auch dem Bundeskanzler oder dem zuständigen Landeshauptmann zuzustellen.“
  * § 64 Abs 2 Satz 2: „Lautet es auf Aufhebung, so muss in der gemäß Art. 140 Abs. 5 B-VG zu erlassenden Kundmachung zum Ausdruck gebracht werden, dass das Gesetz oder bestimmte Stellen desselben durch das genau zu bezeichnende Erkenntnis des Verfassungsgerichtshofes aufgehoben worden ist bzw. sind.“
* **§ 64a VfGG:**
  * § 64a Satz 1: „Im Fall außergewöhnlicher Verhältnisse kann der Verfassungsgerichtshof auf Antrag der Bundesregierung oder der Landesregierung die in einem aufhebenden Erkenntnis für das Außerkrafttreten bestimmte Frist gemäß Art. 140 Abs. 5 B-VG erstrecken, wenn die erforderlichen gesetzlichen Vorkehrungen aus rechtlichen oder tatsächlichen Gründen nicht innerhalb dieser Frist getroffen werden können.“
  * § 64a Satz 2: „Die Höchstdauer der Frist gemäß Art. 140 Abs. 5 B-VG darf dadurch nicht überschritten werden.“
  * § 64a Satz 3: „Der Verfassungsgerichtshof entscheidet in nichtöffentlicher Sitzung durch Beschluss.“
  * § 64a Satz 4: „Ein Beschluss des Verfassungsgerichtshofes, mit dem die im aufhebenden Erkenntnis für das Außerkrafttreten bestimmte Frist gemäß Art. 140 Abs. 5 B-VG erstreckt wird, verpflichtet den Bundeskanzler oder den zuständigen Landeshauptmann zur unverzüglichen Kundmachung dieses Ausspruches.“
* **§ 65 VfGG:**
  * § 65 Satz 1: „Die vorstehenden Bestimmungen dieses Abschnittes sind sinngemäß anzuwenden:“
  * § 65 Z 1: „auf Anträge eines Gerichtes (Art. 140 Abs. 1 Z 1 lit. a B-VG), die die Entscheidung begehren, dass das angefochtene Gesetz oder bestimmte Stellen eines solchen verfassungswidrig waren (Art. 89 Abs. 3 B-VG);“
  * § 65 Z 2: „wenn der Verfassungsgerichtshof über die Verfassungswidrigkeit eines Gesetzes oder von bestimmten Stellen eines solchen von Amts wegen zu erkennen hat (Art. 140 Abs. 1 Z 1 lit. b B-VG).“
* **§ 65a VfGG:**
  * § 65a: „Wurde das Gesetzesprüfungsverfahren auf Antrag einer Person, die unmittelbar durch die Verfassungswidrigkeit des Gesetzes in ihren Rechten verletzt zu sein behauptet (Art. 140 Abs. 1 Z 1 lit. c B-VG), eingeleitet, so sind ihr im Fall des Obsiegens die erwachsenen Prozesskosten im Fall eines Bundesgesetzes vom Bund, im Fall eines Landesgesetzes vom betreffenden Land zu ersetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (`tools/paket_vorbereiten.py`, RIS Justiz, mit Text, erste 10 Treffer): § 62a (8 Treffer, alle gespeichert), § 62, § 63, § 64, § 64a, § 65, § 65a je 0 Treffer. Nicht abgefragt: VwGH und
VfGH. Alle Rechtssätze zu § 62a gelesen und eingeordnet:
* § 62a, OGH **RS0130647** (`ECLI:AT:OGH0002:2016:RS0130647`, 10ObS153/15w; 9ObA132/16a; 8ObA76/16h; 9Ob68/25b; 4Ob96/25h; 9Ob68/25b; 4Ob96/25h; 2025-11-25): »Ein Verstoß gegen die Einschränkung der gerichtlichen Entscheidungsbefugnisse bei einem Parteiantrag auf Normenkontrolle bleibt - abgesehen von einer Unanfechtbarkeit der Entscheidung des Rechtsmittelgerichts - jedenfalls dann ohne Folgen für diese Entscheidung, wenn der Antrag erfolglos geblieben ist und bei Zustellung der Entscheidung des Verfassungsgerichtshofs der Oberste Gerichtshof das gegen die Entscheidung des Gerichts zweiter Instanz erhobene Rechtsmittel noch nicht erledigt hat.«
  * Eingeordnet: Folge eines Verstoßes gegen die Innehaltungspflicht (§ 62a Abs 6). Modelliert in `folgenloserVerstoss`.
* § 62a, OGH **RS0131467** (`ECLI:AT:OGH0002:2017:RS0131467`, 15Os33/17t; 15Os109/23b; 2024-03-11): »Die Entscheidung des Beschwerdegerichts mit der dieses ‑ in Kenntnis der Verständigung des Verfassungsgerichtshof über die unter einem erfolgte Normanfechtung (hier: des § 393a Abs 1 StPO) und vor dessen Entscheidung darüber ‑ der Beschwerde (hier: des Freigesprochenen) gegen den erstinstanzlichen Beschluss (hier: über die Festsetzung des Pauschalbeitrags zu den Kosten des Verteidigers) nicht Folge gab, verletzt § 62a Abs 6 VfGG.«
  * Eingeordnet: Feststellung, wann ein Verstoß gegen § 62a Abs 6 vorliegt. Modelliert in `verstossGegenInnehaltung`.
* § 62a, OGH **RS0131479** (`ECLI:AT:OGH0002:2017:RS0131479`, 15Os54/17f; 2017-06-28): »Für eine analoge Anwendung des § 62a Abs 6 VfGG auf das nach einer Urteilskassation beim Gericht erster Instanz (neuerlich) anhängige Hauptverfahren besteht mangels Vorhandenseins einer planwidrigen Lücke keine Veranlassung.«
  * Eingeordnet: Grenze der Innehaltungspflicht (keine Analogie). Modelliert in `innehaltenGilt` (`neuesHauptverfahrenNachKassation`).
* § 62a, OGH **RS0131162** (`ECLI:AT:OGH0002:2016:RS0131162`, 6Ob105/16h; 2016-10-24): »Ein in der Hauptsache eingebrachter Antrag nach Art 140 Abs 1 Z 1 lit d B‑VG führt nicht dazu, dass die Gerichte im Verfahren zur Erlassung einer einstweiligen Verfügung im Sinne des § 62a Abs 6 VerfGG innezuhalten hätten, weil die Dringlichkeit einstweiliger Verfügungen keinen Aufschub gestattet und die Entscheidungen ohnehin keine abschließenden Regelungen darstellen.«
  * Eingeordnet: Grenze der Innehaltungspflicht bei einstweiligen Verfügungen (Dringlichkeit). Modelliert in `innehaltenGilt` (`einstweiligeVerfuegung`).
* § 62a, OGH **RS0131020** (`ECLI:AT:OGH0002:2016:RS0131020`, 6Ob150/16a; 1Ob169/18m; 2018-12-20): »Wird ein Antrag an den Verfassungsgerichtshof erst gleichzeitig mit einem Rechtsmittel gegen eine Entscheidung eines ordentlichen Gerichts zweiter Instanz gestellt, dann liegt gar kein Anwendungsfall des § 62a VfGG vor. Aus diesem Grund ist der OGH auch nicht verpflichtet, mit dem bei ihm anhängigen Rechtsmittelverfahren innezuhalten.«
  * Eingeordnet: Kein Anwendungsfall des § 62a bei gleichzeitigem Antrag mit dem Rechtsmittel gegen die zweitinstanzliche Entscheidung. Modelliert in `innehaltenGilt` (`antragGleichzeitigMitRechtsmittel`).
* § 62a, OGH **RS0130219** (`ECLI:AT:OGH0002:2015:RS0130219`, 3Ob130/15m; 2015-07-15): »Wird ein Rechtsmittel, aus dessen Anlass die Gesetzesbeschwerde erhoben wurde, als verspätet oder unzulässig zurückgewiesen, kommt eine Unterbrechung des damit beendeten Rekursverfahrens nicht mehr in Betracht.«
  * Eingeordnet: Grenze der Unterbrechung bei beendetem Rechtsmittelverfahren. Modelliert in `innehaltenGilt` (`rechtsmittelBeendet`).
Die beiden weiteren Rechtssätze, die unter § 62a erscheinen (RS0131361 zum Abwarten des OGH und RS0131360 zur Folge eines Verstoßes), sind im Modul `VfGG.VerordnungspruefungVfGH` bei § 57a Abs 5 und 6 eingeordnet (`abwartenZulaessig`, `aufhebungWegenVerstoss`);
beide nennen § 62a Abs 5 bzw. Abs 6 ausdrücklich, und dort steht ihr Wortlaut.

## Spannungen

**Wortlautfragen:**
* **§ 64a Satz 1, „auf Antrag der Bundesregierung oder der Landesregierung“:** Der Text sagt nicht, welche Regierung bei welchem Gesetz antragsberechtigt ist. Nahe liegt: die Bundesregierung bei einem Bundesgesetz, die Landesregierung bei einem
  Landesgesetz. Das Modell verlangt nur, dass der Antrag von einer Regierung kommt (`erstreckungZulaessig`), und nennt die Zuordnung nicht.
* **§ 62 Abs 2 Satz 1, „Von einem Gericht oder einer Person gemäß § 62a“:** Die Voraussetzung (unmittelbare Anwendung oder Vorfrage) gilt wie bei § 57 für Gericht und Parteiantrag, nicht für den Antrag einer unmittelbar betroffenen Person; für diese regelt
  Abs 2 nichts (`offen`).
* **§ 63 Abs 1 Satz 4:** Die Parteien der Rechtssache sind in den Fällen des Art 140 Abs 1 Z 1 lit a und d B-VG zu laden (Gerichtsantrag und Parteiantrag), nicht bei der unmittelbar betroffenen Person.
* **§ 64a Satz 2, Beginn der Höchstdauer von 18 Monaten:** Wie bei § 60: am Tag der Kundmachung oder mit Ablauf des Tages; das Modell führt es als `offen` am Tag selbst (`innerhalbHoechstdauer64a`).

## Befunde

* **Dieselben Rechenregeln wie bei der Verordnung** (`verlangt62_wie_verordnung`, `antragErlaubt62_wie_verordnung`): Pflichtinhalt, Antragsvoraussetzung, Innehalten, Rückzug, Verfahrensarten des Parteiantrags und Mitteilungen stimmen überein; der Unterschied liegt in Ladung,
  Zustellung (Bundeskanzler oder Landeshauptmann), Höchstdauer (18 Monate, nicht sechs) und Kostenschuldner.
* **Die Regierung, die das Gesetz vertritt** (`vertretung`): bei einem Bundesgesetz die Bundesregierung, bei einem Landesgesetz die Landesregierung des Landes.
* **Der Innehaltungspflicht sind in der Rechtsprechung des OGH Grenzen gesetzt** (`innehaltenGilt`): Nur der Regelfall (Antrag gestellt, Rechtsmittel anhängig) bindet; der gleichzeitig mit dem Rechtsmittel gestellte Antrag, das neue Hauptverfahren
  nach Kassation, die einstweilige Verfügung und das beendete Rechtsmittelverfahren lösen sie nicht aus.
* **Kostenersatz** (`schuldner65a`): Der Bund bei einem Bundesgesetz, das Land bei einem Landesgesetz.

**Annahmen:**
* Wertungen: Prognose, Dringlichkeit, „außergewöhnlicher Verhältnisse“ und die Unmöglichkeit der Vorkehrungen sind Eingaben mit `offen` als offenem Ausgang.
* Die Höchstdauer von 18 Monaten (Art 140 Abs 5 B-VG, im RIS am 16. Dezember 2026 gelesen) gehört zum B-VG, nicht zum VfGG.

## Mutationstest

`tools/mutiere.py`: 52 Mutanten, 51 gültig, 50 getötet, 1 überlebt, 1 ungültig. Der Überlebende (`erstreckungZulaessig`) klammert `Wertung.und` um und ist gleichwertig (assoziativ). Zwölf Sätze brechen keinen Mutanten des Werkzeugs: Acht betreffen Aliasse (`verlangt62`, `antragErlaubt62`, `handlungInZwischenzeit62`, `zurueckzuziehen62`, `antragUnzulaessig62a`, `parteiantragMoeglich62`, `vertreterAntragGegenWillen62`, `mitteilender62`), die nur die Definition in `VerordnungspruefungVfGH` übernehmen; ein Mutant der Regel ist dort möglich und wird dort getötet (117 Mutanten), hier gäbe es keinen gültigen Mutanten. Der Text von § 57/§ 57a und § 62/§ 62a stimmt bis auf Gesetz/Verordnung und Artikelverweise überein. `vertretung`, `zustellungOrgan` und `schuldner65a` sind echte Zuordnungen ohne gültigen Mutanten des Werkzeugs; Handmutanten (`.land .tirol` bzw. `.landeshauptmann .wien` für jedes Land) brechen `vertretung_land`, `zustellungOrgan_land` und `schuldner65a_land` (allquantifiziert über alle Länder; Lean-Fehler beim Übersetzen).

## Nicht modelliert

* @nicht-modelliert p63/abs2/satz2: Anmerkung des RIS (Absatz 3 aufgehoben); keine Rechtsnorm.
* @nicht-modelliert p62a/abs1/z9/satz2: Anmerkung des RIS (aufgehobene Ziffer 10); keine Rechtsnorm.
* Die Entscheidung über die Verfassungswidrigkeit in der Sache, die Prüfungsmaßstäbe und die Wirkung der Aufhebung (Art 140 Abs 5 bis 7 B-VG).
* Die Rechtsfolge eines Mangels des Antrags (Verbesserung, Zurückweisung).
* Die Schriftform und Eingabengebühr (§ 15, § 17a VfGG): `VfGG.Eingabengebuehr`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62 bis 65a VfGG (Gesetzesprüfung: dieselben Regeln mit Ladung der berufenen Regierung, Zustellung an Bundeskanzler oder Landeshauptmann, Höchstdauer 18 Monate, Kostenschuldner), OGH RS0130647, RS0131467, RS0131479, RS0131162, RS0131020, RS0130219 | `verlangt62_wie_verordnung`, `zuLaden63_beispiele`, `innehaltenGilt_beispiele`, `hoechstdauer64a_grenzen`, `schuldner65a_beispiele`, `folgenloserVerstoss_beispiele`

namespace AustrianLawLean.VfGG.GesetzespruefungVfGH

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.VfGG.GrundbausteineVfGH
open AustrianLawLean.VfGG.KompetenzfeststellungVfGH (Regierung)
open AustrianLawLean.VfGG.VereinbarungsfeststellungVfGH (Rechtstraeger)
open AustrianLawLean.VfGG.VerordnungspruefungVfGH (Antragsteller Antragsteil Verfahrensart Mitteilung)

/-- Ein Gesetz: ein Bundesgesetz oder das Gesetz eines Landes. -/
inductive Gesetzesart where
  /-- Ein Bundesgesetz. -/
  | bundesgesetz
  /-- Ein Landesgesetz des Landes `l`. -/
  | landesgesetz (l : Bundesland)
  deriving DecidableEq, Repr

/-! ## § 62: Antrag -/

/-- Was der Antrag je nach Antragsteller enthalten muss (§ 62 Abs 1 Satz 1 bis 3, Abs 2 Satz 2, § 62a Abs 3 und 4): dieselbe Liste wie bei der Verordnung (Gericht: Begehren, Bedenken, Darlegung zur Anwendung; unmittelbar betroffene Person: Begehren, Bedenken,
    unmittelbare Wirksamkeit; Parteiantrag: dazu Bezeichnung der Entscheidung, Rechtzeitigkeit, zwei Beilagen).
    @key p62/abs1/satz1, p62/abs1/satz2, p62/abs1/satz3, p62/abs2/satz2, p62a/abs3/satz1, p62a/abs3/z1, p62a/abs3/z2, p62a/abs4 -/
def verlangt62 : Antragsteller → List Antragsteil := VerordnungspruefungVfGH.verlangt

/-- Gleiche Liste wie bei der Verordnung; Beispiel für die Verfassungswidrigkeitsbehauptung: der Gerichtsantrag verlangt drei Bestandteile, der Parteiantrag sieben. -/
theorem verlangt62_wie_verordnung (a : Antragsteller) : verlangt62 a = VerordnungspruefungVfGH.verlangt a := rfl

/-- Die Zahlen: drei, drei, sieben. -/
theorem verlangt62_laengen :
    (verlangt62 .gericht).length = 3 ∧ (verlangt62 .personUnmittelbar).length = 3 ∧ (verlangt62 .parteiErsteInstanz).length = 7 := by
  decide

/-- § 62 Abs 2 Satz 1: Von einem Gericht oder einer Person gemäß § 62a kann der Antrag nur gestellt werden, wenn das Gesetz vom Gericht unmittelbar anzuwenden ist oder die Verfassungsmäßigkeit eine Vorfrage ist oder nach Ansicht der Antragsteller wäre.
    @key p62/abs2/satz1 -/
def antragErlaubt62 : Antragsteller → Wertung → Wertung → Bool → Wertung := VerordnungspruefungVfGH.antragErlaubt

/-- Dieselbe Regel wie bei der Verordnung, am Beispiel: keine der drei Möglichkeiten `nein`, die Ansicht der Antragsteller genügt, die unmittelbar betroffene Person ist nicht erfasst. -/
theorem antragErlaubt62_wie_verordnung :
    antragErlaubt62 .gericht .nein .nein false = .nein ∧ antragErlaubt62 .parteiErsteInstanz .nein .nein true = .ja ∧
    antragErlaubt62 .gericht .offen .nein false = .offen ∧ antragErlaubt62 .personUnmittelbar .ja .ja true = .offen := by
  decide

/-- § 62 Abs 3 und § 62a Abs 6: Innehalten des Gerichts (beim Parteiantrag des Rechtsmittelgerichts) bis zur Verkündung bzw. Zustellung des Erkenntnisses (`GrundbausteineVfGH.handlungErlaubt`).
    @key p62/abs3, p62a/abs6 -/
def handlungInZwischenzeit62 : Antragsteller → Wertung → Wertung → Wertung → Wertung := VerordnungspruefungVfGH.handlungInZwischenzeit

/-- Am Beispiel: verboten, wenn weder unbeeinflussbar noch (nicht abschließend und ohne Aufschub); erlaubt bei Unbeeinflussbarkeit; die unmittelbar betroffene Person ist nicht erfasst. -/
theorem handlung62_beispiele :
    handlungInZwischenzeit62 .gericht .nein .nein .nein = .nein ∧ handlungInZwischenzeit62 .gericht .ja .nein .nein = .ja ∧
    handlungInZwischenzeit62 .parteiErsteInstanz .nein .ja .ja = .ja ∧ handlungInZwischenzeit62 .personUnmittelbar .nein .nein .nein = .offen := by
  decide

/-- § 62 Abs 4: Hat das Gericht das Gesetz, dessen Aufhebung beantragt wurde, nicht mehr anzuwenden, ist der Antrag unverzüglich zurückzuziehen.
    @key p62/abs4 -/
def zurueckzuziehen62 : Wertung → Wertung := VerordnungspruefungVfGH.zurueckzuziehen

/-- Nicht mehr anzuwenden: Pflicht; weiter anzuwenden oder offen: nichts folgt. -/
theorem zurueckzuziehen62_beispiele :
    zurueckzuziehen62 .nein = .ja ∧ zurueckzuziehen62 .ja = .offen ∧ zurueckzuziehen62 .offen = .offen := by
  decide

/-! ## § 62a: Gesetzesbeschwerde -/

/-- Die Verfahrensarten, in denen der Parteiantrag unzulässig ist (§ 62a Abs 1 Satz 2, Z 1 bis 9; Z 4, 5 und 10 sind aufgehoben): dieselben wie bei § 57a.
    @key p62a/abs1/satz2, p62a/abs1/z1, p62a/abs1/z2, p62a/abs1/z3, p62a/abs1/z6, p62a/abs1/z7, p62a/abs1/z8, p62a/abs1/z9/satz1 -/
def antragUnzulaessig62a : Verfahrensart → Bool := VerordnungspruefungVfGH.antragUnzulaessig

/-- Sieben ausgeschlossene Arten und die achte: Insolvenz, Exekution, Besitzstörung, Kinderrückstellung ausgeschlossen, sonstige nicht. -/
theorem antragUnzulaessig62a_beispiele :
    antragUnzulaessig62a .insolvenz = true ∧ antragUnzulaessig62a .exekutionUndEinstweiligeVerfuegung = true ∧
    antragUnzulaessig62a .besitzstoerung = true ∧ antragUnzulaessig62a .rueckstellungKinder = true ∧
    antragUnzulaessig62a .sonstiges = false := by
  decide

/-- § 62a Abs 1 Satz 1: Eine Partei einer in erster Instanz von einem ordentlichen Gericht entschiedenen Rechtssache, die wegen Anwendung eines verfassungswidrigen Gesetzes in ihren Rechten verletzt zu sein behauptet, kann den Antrag stellen; in den
    Verfahrensarten des Satzes 2 nicht (`nein`, feststehend vor den anderen Voraussetzungen).
    @key p62a/abs1/satz1 -/
def parteiantragMoeglich62 : Bool → Bool → Bool → Verfahrensart → Wertung := VerordnungspruefungVfGH.parteiantragMoeglich

/-- Ausgeschlossene Art schlägt offene Voraussetzungen; sonst alle drei ja gibt ja, eine fehlende offen. -/
theorem parteiantragMoeglich62_beispiele :
    parteiantragMoeglich62 false false false .insolvenz = .nein ∧ parteiantragMoeglich62 true true true .sonstiges = .ja ∧
    parteiantragMoeglich62 true false true .sonstiges = .offen := by
  decide

/-- § 62a Abs 2: Der gesetzliche Vertreter eines jugendlichen Beschuldigten kann auch gegen dessen Willen zu dessen Gunsten den Antrag stellen.
    @key p62a/abs2 -/
def vertreterAntragGegenWillen62 : Bool → Bool → Wertung := VerordnungspruefungVfGH.vertreterAntragGegenWillen

/-- Nur jugendlich und zu Gunsten `ja`, sonst `offen`. -/
theorem vertreterAntrag62_beispiele :
    vertreterAntragGegenWillen62 true true = .ja ∧ vertreterAntragGegenWillen62 true false = .offen ∧
    vertreterAntragGegenWillen62 false true = .offen := by
  decide

/-- § 62a Abs 5: Der Verfassungsgerichtshof verständigt das Gericht erster Instanz unverzüglich; dieses teilt seine Entscheidung über Rechtzeitigkeit und Zulässigkeit des Rechtsmittels mit.
    @key p62a/abs5/satz1, p62a/abs5/satz2 -/
def mitteilender62 : Mitteilung → VerordnungspruefungVfGH.Organ := VerordnungspruefungVfGH.mitteilender

/-- Beide Mitteilungen mit verschiedenen Verpflichteten. -/
theorem mitteilender62_beispiele :
    mitteilender62 .verstaendigungDesGerichts = .verfassungsgerichtshof ∧
    mitteilender62 .entscheidungUeberRechtsmittel = .gerichtErsterInstanz := by
  decide

/-- Die Konstellation, in der die Innehaltungspflicht des § 62a Abs 6 zu beurteilen ist (OGH). -/
inductive Konstellation where
  /-- Der Antrag ist gestellt, das Rechtsmittel anhängig. -/
  | regulaer
  /-- Der Antrag wird erst gleichzeitig mit dem Rechtsmittel gegen die Entscheidung zweiter Instanz gestellt (RS0131020). -/
  | antragGleichzeitigMitRechtsmittel
  /-- Das Hauptverfahren ist nach einer Urteilskassation beim Gericht erster Instanz neuerlich anhängig (RS0131479). -/
  | neuesHauptverfahrenNachKassation
  /-- Das Verfahren zur Erlassung einer einstweiligen Verfügung (RS0131162). -/
  | einstweiligeVerfuegung
  /-- Das Rechtsmittel, aus dessen Anlass der Antrag gestellt wurde, ist als verspätet oder unzulässig zurückgewiesen worden (RS0130219). -/
  | rechtsmittelBeendet
  deriving DecidableEq, Repr

/-- Gilt die Innehaltungspflicht des § 62a Abs 6? Im Regelfall ja; in den vier Fällen der Rechtsprechung (RS0131020: kein Anwendungsfall des § 62a; RS0131479: keine analoge Anwendung; RS0131162: einstweilige Verfügungen gestatten keinen Aufschub;
    RS0130219: keine Unterbrechung des beendeten Rekursverfahrens mehr) nein.
    @key p62a/abs6 -/
def innehaltenGilt : Konstellation → Wertung
  | .regulaer => .ja
  | _ => .nein

/-- Der Regelfall und die vier Ausnahmen. -/
theorem innehaltenGilt_beispiele :
    innehaltenGilt .regulaer = .ja ∧ innehaltenGilt .antragGleichzeitigMitRechtsmittel = .nein ∧
    innehaltenGilt .neuesHauptverfahrenNachKassation = .nein ∧ innehaltenGilt .einstweiligeVerfuegung = .nein ∧
    innehaltenGilt .rechtsmittelBeendet = .nein := by
  decide

/-- Rechtsprechung (OGH RS0130647): Ein Verstoß gegen die Einschränkung der gerichtlichen Entscheidungsbefugnisse bleibt jedenfalls dann ohne Folgen, wenn der Antrag erfolglos geblieben ist und bei Zustellung der Entscheidung des Verfassungsgerichtshofs der OGH das
    Rechtsmittel noch nicht erledigt hat (abgesehen von einer Unanfechtbarkeit der Entscheidung des Rechtsmittelgerichts). `nein` (keine Folgen), wenn beide Voraussetzungen vorliegen; sonst sagt der Rechtssatz nichts (`offen`).
    @key p62a/abs6 -/
def folgenloserVerstoss (antragErfolglos oghNochNichtErledigt : Bool) : Wertung :=
  if antragErfolglos && oghNochNichtErledigt then .nein else .offen

/-- Alle vier Kombinationen. -/
theorem folgenloserVerstoss_beispiele :
    folgenloserVerstoss true true = .nein ∧ folgenloserVerstoss true false = .offen ∧
    folgenloserVerstoss false true = .offen ∧ folgenloserVerstoss false false = .offen := by
  decide

/-- Rechtsprechung (OGH RS0131467): Die Entscheidung des Beschwerdegerichts, die in Kenntnis der Verständigung des Verfassungsgerichtshofs über die Normanfechtung und vor dessen Entscheidung der Beschwerde nicht Folge gibt, verletzt § 62a Abs 6.
    `ja` bei allen drei Merkmalen; sonst `offen`.
    @key p62a/abs6 -/
def verstossGegenInnehaltung (inKenntnisDerVerstaendigung vorEntscheidungVfGH inhaltlicheEntscheidung : Bool) : Wertung :=
  if inKenntnisDerVerstaendigung && vorEntscheidungVfGH && inhaltlicheEntscheidung then .ja else .offen

/-- Alle drei Merkmale nötig: jeweils ohne eines `offen`. -/
theorem verstoss_beispiele :
    verstossGegenInnehaltung true true true = .ja ∧ verstossGegenInnehaltung false true true = .offen ∧
    verstossGegenInnehaltung true false true = .offen ∧ verstossGegenInnehaltung true true false = .offen := by
  decide

/-! ## § 63: Verhandlung -/

/-- Die Regierung, die zur Vertretung des angefochtenen Gesetzes berufen ist: bei einem Bundesgesetz die Bundesregierung, bei einem Landesgesetz die Landesregierung.
    @key p63/abs1/satz3 -/
def vertretung : Gesetzesart → Regierung
  | .bundesgesetz => .bund
  | .landesgesetz l => .land l

/-- Das Bundesgesetz wird von der Bundesregierung, das Landesgesetz eines Landes von dessen Landesregierung vertreten, nicht von der eines anderen Landes. -/
theorem vertretung_beispiele :
    vertretung .bundesgesetz = Regierung.bund ∧ vertretung (.landesgesetz .tirol) = Regierung.land .tirol ∧
    vertretung (.landesgesetz .tirol) ≠ Regierung.land .wien ∧ vertretung (.landesgesetz .tirol) ≠ Regierung.bund := by
  decide

/-- Für jedes Land vertritt dessen eigene Landesregierung. -/
theorem vertretung_land (l : Bundesland) : vertretung (.landesgesetz l) = Regierung.land l := rfl

/-- Zu wem wird geladen? -/
inductive Ladung where
  /-- Der Antragsteller. -/
  | antragsteller
  /-- Die zur Vertretung des Gesetzes berufene Regierung. -/
  | regierung (r : Regierung)
  /-- Die an der Rechtssache beteiligten Parteien. -/
  | beteiligteParteien
  deriving DecidableEq, Repr

/-- Zur Verhandlung sind der Antragsteller und die Regierung zu laden, die das Gesetz zu vertreten hat; in den Fällen des Art 140 Abs 1 Z 1 lit a und d B-VG (Gerichtsantrag, Parteiantrag) auch die beteiligten Parteien.
    @key p63/abs1/satz1, p63/abs1/satz2, p63/abs1/satz4 -/
def zuLaden63 (a : Antragsteller) (g : Gesetzesart) : List Ladung :=
  [.antragsteller, .regierung (vertretung g)] ++ (if a = .personUnmittelbar then [] else [.beteiligteParteien])

/-- Die Parteien der Rechtssache nur bei Gerichts- und Parteiantrag; die Regierung je nach Gesetz. -/
theorem zuLaden63_beispiele :
    zuLaden63 .gericht .bundesgesetz = [.antragsteller, .regierung .bund, .beteiligteParteien] ∧
    zuLaden63 .parteiErsteInstanz (.landesgesetz .wien) = [.antragsteller, .regierung (.land .wien), .beteiligteParteien] ∧
    zuLaden63 .personUnmittelbar (.landesgesetz .tirol) = [.antragsteller, .regierung (.land .tirol)] := by
  decide

/-- Die Äußerung der berufenen Regierung muss dem Gerichtshof spätestens eine Woche vor der Verhandlung vorliegen (§ 63 Abs 2 Satz 1).
    @key p63/abs2/satz1 -/
def aeusserungRechtzeitig (verhandlung vorgelegt : Tag) : Bool := aeusserungVorgelegt verhandlung vorgelegt

/-- Grenzfälle beidseitig. -/
theorem aeusserungRechtzeitig_grenzen :
    aeusserungRechtzeitig 300 293 = true ∧ aeusserungRechtzeitig 300 294 = false := by
  decide

/-- Der Präsident ordnet ohne Verzug die Verhandlung an (Abs 1 Satz 1): `ja`, wenn er es tut und unverzüglich; sonst entspricht es dem Satz nicht (`nein`).
    @key p63/abs1/satz1 -/
def verhandlungAngeordnet (durchPraesident : Bool) (ohneVerzug : Wertung) : Wertung :=
  if durchPraesident then ohneVerzug else .nein

/-- Alle Zweige. -/
theorem verhandlungAngeordnet_beispiele :
    verhandlungAngeordnet true .ja = .ja ∧ verhandlungAngeordnet true .offen = .offen ∧ verhandlungAngeordnet false .ja = .nein := by
  decide

/-! ## § 64: Erkenntnis -/

/-- Wer das Erkenntnis erhält und das Gesetz kundmacht: der Bundeskanzler bei einem Bundesgesetz, der zuständige Landeshauptmann bei einem Landesgesetz. -/
inductive Organ where
  /-- Der Bundeskanzler. -/
  | bundeskanzler
  /-- Der zuständige Landeshauptmann des Landes `l`. -/
  | landeshauptmann (l : Bundesland)
  deriving DecidableEq, Repr

/-- Das Organ, dem das Erkenntnis auch zuzustellen ist (§ 64 Abs 2 Satz 1) und das die Aufhebung kundzumachen hat (Art 140 Abs 5 B-VG): bei einem Bundesgesetz der Bundeskanzler, bei einem Landesgesetz der Landeshauptmann.
    @key p64/abs2/satz1 -/
def zustellungOrgan : Gesetzesart → Organ
  | .bundesgesetz => .bundeskanzler
  | .landesgesetz l => .landeshauptmann l

/-- Bund und Länder, mit verschiedenen Organen. -/
theorem zustellungOrgan_beispiele :
    zustellungOrgan .bundesgesetz = .bundeskanzler ∧ zustellungOrgan (.landesgesetz .wien) = .landeshauptmann .wien ∧
    zustellungOrgan (.landesgesetz .wien) ≠ .landeshauptmann .tirol ∧ zustellungOrgan (.landesgesetz .wien) ≠ .bundeskanzler := by
  decide

/-- Für jedes Land ist der Landeshauptmann dieses Landes das Organ, für den Bund nie ein Landeshauptmann. -/
theorem zustellungOrgan_land (l : Bundesland) :
    zustellungOrgan (.landesgesetz l) = .landeshauptmann l ∧ ∀ m, zustellungOrgan .bundesgesetz ≠ .landeshauptmann m := by
  refine ⟨rfl, fun m h => ?_⟩
  cases h

/-- Ein Bestandteil des Erkenntnisses oder seiner Zustellung nach § 64. -/
inductive Erkenntnisteil where
  /-- Der Ausspruch, ob der ganze Inhalt des Gesetzes oder bestimmte Stellen als verfassungswidrig aufgehoben werden (Abs 1). -/
  | ausspruchUmfang
  /-- Die Zustellung auch an den Bundeskanzler oder den zuständigen Landeshauptmann (Abs 2 Satz 1). -/
  | zustellungAnOrgan
  /-- Die Kundmachung nennt das genau bezeichnete Erkenntnis (Abs 2 Satz 2; nur bei Aufhebung). -/
  | kundmachungNenntErkenntnis
  deriving DecidableEq, Repr

/-- Was zum Erkenntnis gehört: der Ausspruch und die Zustellung; lautet es auf Aufhebung, dazu die Kundmachung mit der genauen Bezeichnung des Erkenntnisses.
    @key p64/abs1, p64/abs2/satz2 -/
def erkenntnisVerlangt (lautetAufAufhebung : Bool) : List Erkenntnisteil :=
  [.ausspruchUmfang, .zustellungAnOrgan] ++ (if lautetAufAufhebung then [.kundmachungNenntErkenntnis] else [])

/-- Die Kundmachung gehört nur zum aufhebenden Erkenntnis. -/
theorem erkenntnis_beispiele :
    erkenntnisVerlangt true = [.ausspruchUmfang, .zustellungAnOrgan, .kundmachungNenntErkenntnis] ∧
    erkenntnisVerlangt false = [.ausspruchUmfang, .zustellungAnOrgan] ∧
    fehlend (erkenntnisVerlangt true) [.ausspruchUmfang, .zustellungAnOrgan] = [Erkenntnisteil.kundmachungNenntErkenntnis] ∧
    fehlend (erkenntnisVerlangt false) [.ausspruchUmfang, .zustellungAnOrgan] = [] := by
  decide

/-! ## § 64a: Erstreckung -/

/-- Die Höchstdauer der Frist für das Außerkrafttreten in Monaten: 18 (Art 140 Abs 5 B-VG, Maß für § 64a Satz 2). -/
def hoechstMonate64a : Nat := 18

/-- Bleibt das neue Ende innerhalb der Höchstdauer ab der Kundmachung? Vor der Grenze `ja`, am Tag selbst `offen` (Lesarten des Fristbeginns), danach `nein`.
    @key p64a/t1/satz2 -/
def innerhalbHoechstdauer64a (kundmachung neuesEnde : Datum) : Wertung :=
  let grenze := kundmachung.plusMonate hoechstMonate64a
  if neuesEnde.lt grenze then .ja else if neuesEnde = grenze then .offen else .nein

/-- Kundmachung am 1. März 2027: Ende am 31. August 2028 ja, am 1. September 2028 offen, am 2. September 2028 nein. -/
theorem hoechstdauer64a_grenzen :
    innerhalbHoechstdauer64a ⟨2027, 3, 1⟩ ⟨2028, 8, 31⟩ = .ja ∧ innerhalbHoechstdauer64a ⟨2027, 3, 1⟩ ⟨2028, 9, 1⟩ = .offen ∧
    innerhalbHoechstdauer64a ⟨2027, 3, 1⟩ ⟨2028, 9, 2⟩ = .nein := by
  decide +kernel

/-- § 64a Satz 1: Auf Antrag der Bundesregierung oder der Landesregierung kann der Gerichtshof im Fall außergewöhnlicher Verhältnisse die Frist erstrecken, wenn die gesetzlichen Vorkehrungen nicht innerhalb der Frist getroffen werden können.
    `ja`: zulässig (Ermessen). Ohne Antrag einer Regierung nicht (`nein`, feststehend). Sonst Kleene-Und der Wertungen und der Höchstdauer (Satz 2).
    @key p64a/t1/satz1, p64a/t1/satz2 -/
def erstreckungZulaessig (antragEinerRegierung : Bool) (aussergewoehnlich vorkehrungenNichtMoeglich innerhalbHoechstdauer : Wertung) : Wertung :=
  if antragEinerRegierung then Wertung.und aussergewoehnlich (Wertung.und vorkehrungenNichtMoeglich innerhalbHoechstdauer) else .nein

/-- Alle Zweige. -/
theorem erstreckung_beispiele :
    erstreckungZulaessig true .ja .ja .ja = .ja ∧ erstreckungZulaessig true .nein .offen .offen = .nein ∧
    erstreckungZulaessig true .ja .ja .nein = .nein ∧ erstreckungZulaessig true .ja .offen .ja = .offen ∧
    erstreckungZulaessig false .ja .ja .ja = .nein := by
  decide

/-- Der Gerichtshof entscheidet in nichtöffentlicher Sitzung durch Beschluss: die zwei Formerfordernisse.
    @key p64a/t1/satz3 -/
def formVerlangt : List VerordnungspruefungVfGH.Formerfordernis := [.nichtoeffentlicheSitzung, .beschluss]

/-- Wie bei der Verordnung: ohne beides fehlen beide, mit beidem nichts. -/
theorem form_maengel :
    fehlend formVerlangt [] = [VerordnungspruefungVfGH.Formerfordernis.nichtoeffentlicheSitzung, .beschluss] ∧
    fehlend formVerlangt [.nichtoeffentlicheSitzung, .beschluss] = [] := by
  decide

/-- Ein erstreckender Beschluss verpflichtet den Bundeskanzler oder den zuständigen Landeshauptmann zur unverzüglichen Kundmachung (Satz 4): Pflicht, wenn der Beschluss die Frist erstreckt, sonst `offen`.
    @key p64a/t1/satz4 -/
def kundmachungspflichtig (beschlussErstrecktFrist : Bool) : Wertung :=
  if beschlussErstrecktFrist then .ja else .offen

/-- Beide Seiten. -/
theorem kundmachungspflichtig_beispiele : kundmachungspflichtig true = .ja ∧ kundmachungspflichtig false = .offen := by decide

/-! ## § 65: sinngemäße Anwendung -/

/-- Anlass der sinngemäßen Anwendung des Abschnitts H. -/
inductive Anlass where
  /-- Antrag eines Gerichts, der die Entscheidung begehrt, dass das Gesetz verfassungswidrig war (Art 140 Abs 1 Z 1 lit a und Art 89 Abs 3 B-VG, § 65 Z 1). -/
  | gerichtsantragWarVerfassungswidrig
  /-- Der Verfassungsgerichtshof erkennt von Amts wegen (Art 140 Abs 1 Z 1 lit b B-VG, § 65 Z 2). -/
  | amtswegig
  /-- Ein anderer Anlass. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Bestimmungen des Abschnitts sind bei den beiden Anlässen sinngemäß anzuwenden (`ja`); sonst regelt § 65 nichts (`offen`).
    @key p65/t1/satz1, p65/z1, p65/z2 -/
def abschnittHSinngemaess : Anlass → Wertung
  | .gerichtsantragWarVerfassungswidrig => .ja
  | .amtswegig => .ja
  | .sonstiger => .offen

/-- Alle drei Anlässe. -/
theorem abschnittH_beispiele :
    abschnittHSinngemaess .gerichtsantragWarVerfassungswidrig = .ja ∧ abschnittHSinngemaess .amtswegig = .ja ∧
    abschnittHSinngemaess .sonstiger = .offen := by
  decide

/-! ## § 65a: Kosten -/

/-- Wer ersetzt die Prozesskosten? Bei einem Bundesgesetz der Bund, bei einem Landesgesetz das betreffende Land.
    @key p65a/t1 -/
def schuldner65a : Gesetzesart → Rechtstraeger
  | .bundesgesetz => .bund
  | .landesgesetz l => .land l

/-- Der Bund, das Land des Gesetzes, nicht ein anderes Land. -/
theorem schuldner65a_beispiele :
    schuldner65a .bundesgesetz = Rechtstraeger.bund ∧ schuldner65a (.landesgesetz .tirol) = Rechtstraeger.land .tirol ∧
    schuldner65a (.landesgesetz .tirol) ≠ Rechtstraeger.land .wien := by
  decide

/-- Für jedes Land ist der Kostenschuldner genau dieses Land, für den Bund nie ein Land. -/
theorem schuldner65a_land (l : Bundesland) :
    schuldner65a (.landesgesetz l) = Rechtstraeger.land l ∧ ∀ m, schuldner65a .bundesgesetz ≠ Rechtstraeger.land m := by
  refine ⟨rfl, fun m h => ?_⟩
  cases h

/-- Wie wurde das Gesetzesprüfungsverfahren eingeleitet? -/
inductive Einleitung where
  /-- Auf Antrag einer Person, die unmittelbar in ihren Rechten verletzt zu sein behauptet (Art 140 Abs 1 Z 1 lit c B-VG). -/
  | personUnmittelbar
  /-- Anders (Gericht, Partei, Amts wegen). -/
  | andere
  deriving DecidableEq, Repr

/-- § 65a: Wurde das Verfahren auf Antrag einer unmittelbar betroffenen Person eingeleitet, sind ihr im Fall des Obsiegens die Prozesskosten zu ersetzen: `ja` bei Obsiegen; sonst und bei anderer Einleitung `offen`.
    @key p65a/t1 -/
def kostenersatzAnspruch65a (e : Einleitung) (obsiegt : Wertung) : Wertung :=
  match e with
  | .personUnmittelbar => anEntscheidungGeknuepft obsiegt
  | .andere => .offen

/-- Alle Zweige. -/
theorem kostenersatz65a_beispiele :
    kostenersatzAnspruch65a .personUnmittelbar .ja = .ja ∧ kostenersatzAnspruch65a .personUnmittelbar .nein = .offen ∧
    kostenersatzAnspruch65a .personUnmittelbar .offen = .offen ∧ kostenersatzAnspruch65a .andere .ja = .offen := by
  decide

end AustrianLawLean.VfGG.GesetzespruefungVfGH
