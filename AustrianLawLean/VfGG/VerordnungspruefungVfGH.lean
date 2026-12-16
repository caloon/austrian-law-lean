import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VfGG.GrundbausteineVfGH

/-!
# Prüfung der Gesetzmäßigkeit von Verordnungen und Wiederverlautbarungskundmachungen (§§ 57 bis 61b VfGG, Art 139 und Art 139a B-VG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 57 (`NOR40166681`), § 57a (`NOR40254660`), § 58 (`NOR40166294`), § 59 (`NOR40147847`), § 60 (`NOR40222465`), § 61 (`NOR40147888`), § 61a (`NOR40147887`), § 61b (`NOR40166682`).

Das Modul erfasst die Abschnitte F und G des VfGG: den Antrag auf Aufhebung einer Verordnung als gesetzwidrig, gestellt von einem Gericht, von einer unmittelbar betroffenen Person
oder von einer Partei einer in erster Instanz von einem ordentlichen Gericht entschiedenen Rechtssache (Verordnungsbeschwerde, § 57a), mit Pflichtinhalt, Voraussetzungen, den Verfahren,
in denen der Parteiantrag unzulässig ist, und dem Innehalten des Gerichts (§§ 57, 57a); die Verhandlung und die Äußerung der Behörden (§ 58); das Erkenntnis und seine Kundmachung (§ 59); die
Erstreckung der Frist für das Außerkrafttreten (§ 60); die sinngemäße Anwendung auf Gerichtsanträge und amtswegige Prüfung (§ 61), den Kostenersatz (§ 61a) und die sinngemäße Anwendung
auf Wiederverlautbarungskundmachungen (§ 61b). Die Zuständigkeit regelt Art 139 B-VG; die Prüfung von Staatsverträgen steht in `VfGG.StaatsvertragspruefungVfGH`, die Gesetzesprüfung
(die dieselben Regeln mit eigenen Zahlen hat) in `VfGG.GesetzespruefungVfGH`. Gemeinsame Bausteine stehen in `VfGG.GrundbausteineVfGH`.

Zitate:
* **§ 57 VfGG:**
  * § 57 Abs 1 Satz 1: „Der Antrag, eine Verordnung als gesetzwidrig aufzuheben, muss begehren, dass entweder die Verordnung ihrem ganzen Inhalt nach oder dass bestimmte Stellen der Verordnung als gesetzwidrig aufgehoben werden.“
  * § 57 Abs 1 Satz 2: „Der Antrag hat die gegen die Gesetzmäßigkeit der Verordnung sprechenden Bedenken im Einzelnen darzulegen.“
  * § 57 Abs 1 Satz 3: „Wird ein solcher Antrag von einer Person gestellt, die unmittelbar durch die Gesetzwidrigkeit der Verordnung in ihren Rechten verletzt zu sein behauptet (Art. 139 Abs. 1 Z 3 B-VG), so ist auch darzutun, inwieweit die Verordnung ohne Fällung einer gerichtlichen Entscheidung oder ohne Erlassung eines Bescheides für sie wirksam geworden ist.“
  * § 57 Abs 2 Satz 1: „Von einem Gericht und einer Person gemäß § 57a kann der Antrag auf Aufhebung einer Verordnung oder von bestimmten Stellen einer solchen nur dann gestellt werden, wenn die Verordnung vom Gericht in der anhängigen Rechtssache unmittelbar anzuwenden bzw. wenn die Gesetzmäßigkeit der Verordnung eine Vorfrage für die Entscheidung der beim Gericht anhängigen Rechtssache ist oder nach Ansicht der Antragsteller wäre.“
  * § 57 Abs 2 Satz 2: „Der Antrag hat darzulegen, inwiefern das Gericht die Verordnung anzuwenden und welche Auswirkungen die Entscheidung des Verfassungsgerichtshofes auf die beim Gericht anhängige Rechtssache hätte.“
  * § 57 Abs 3: „Hat ein Gericht (Art. 139 Abs. 1 Z 1 B-VG) einen Antrag auf Aufhebung einer Verordnung oder von bestimmten Stellen einer solchen gestellt, so dürfen in dem bei ihm anhängigen Verfahren bis zur Verkündung bzw. Zustellung des Erkenntnisses des Verfassungsgerichtshofes nur solche Handlungen vorgenommen oder Anordnungen und Entscheidungen getroffen werden, die durch das Erkenntnis des Verfassungsgerichtshofes nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“
  * § 57 Abs 4: „Hat das Gericht (Art. 139 Abs. 1 Z 1 B-VG) die Verordnung, deren Aufhebung beantragt wurde, nicht mehr anzuwenden, so ist der Antrag unverzüglich zurückzuziehen.“
* **§ 57a VfGG:**
  * § 57a Abs 1 Satz 1: „Eine Person, die als Partei einer von einem ordentlichen Gericht in erster Instanz entschiedenen Rechtssache wegen Anwendung einer gesetzwidrigen Verordnung in ihren Rechten verletzt zu sein behauptet, kann einen Antrag stellen, die Verordnung als gesetzwidrig aufzuheben (Art. 139 Abs. 1 Z 4 B-VG).“
  * § 57a Abs 1 Satz 2: „Die Stellung eines solchen Antrages ist unzulässig:“
  * § 57a Abs 1 Z 1: „im Verfahren zur Anordnung oder Durchsetzung der Rückstellung widerrechtlich verbrachter oder zurückgehaltener Kinder (§ 111a AußStrG);“
  * § 57a Abs 1 Z 2: „im Besitzstörungsverfahren (§§ 454 bis 459 ZPO);“
  * § 57a Abs 1 Z 3: „im Beweissicherungsverfahren (§§ 384 bis 389 ZPO);“
  * § 57a Abs 1 Z 6: „im Verfahren betreffend mittlerweilige Vorkehrungen gemäß § 180 der Notariatsordnung – NO, RGBl. Nr. 75/1871;“
  * § 57a Abs 1 Z 7: „im Verfahren gemäß den Bestimmungen des Unterhaltsvorschußgesetzes 1985 – UVG, BGBl. Nr. 451/1985;“
  * § 57a Abs 1 Z 8: „im Insolvenzverfahren;“
  * § 57a Abs 1 Z 9 Satz 1: „im Exekutionsverfahren und im Verfahren betreffend einstweilige Verfügungen gemäß den Bestimmungen der Exekutionsordnung – EO, RGBl. Nr. 79/1896, einschließlich des Verfahrens über die Vollstreckbarerklärung.“
  * § 57a Abs 2: „Der gesetzliche Vertreter eines jugendlichen Beschuldigten (§ 38 des Jugendgerichtsgesetzes 1988 – JGG, BGBl. Nr. 599/1988) hat das Recht, auch gegen den Willen des Beschuldigten zu dessen Gunsten einen Antrag zu stellen, die Verordnung als gesetzwidrig aufzuheben.“
  * § 57a Abs 3 Satz 1: „Der Antrag hat über die Erfordernisse des § 57 hinaus zu enthalten:“
  * § 57a Abs 3 Z 1: „die Bezeichnung der Entscheidung und des ordentlichen Gerichtes, das sie erlassen hat;“
  * § 57a Abs 3 Z 2: „die Angaben, die erforderlich sind, um zu beurteilen, ob der Antrag rechtzeitig eingebracht ist.“
  * § 57a Abs 4: „Dem Antrag sind eine Ausfertigung, Abschrift oder Kopie der Entscheidung sowie eine Abschrift oder Kopie dieses Rechtsmittels anzuschließen.“
  * § 57a Abs 5 Satz 1: „Der Verfassungsgerichtshof hat das ordentliche Gericht erster Instanz von der Stellung eines Antrages gemäß Abs. 1 unverzüglich zu verständigen.“
  * § 57a Abs 5 Satz 2: „Dieses hat dem Verfassungsgerichtshof seine Entscheidung über die Rechtzeitigkeit und Zulässigkeit des Rechtsmittels mitzuteilen.“
  * § 57a Abs 6: „In dem beim Rechtsmittelgericht anhängigen Verfahren dürfen bis zur Verkündung bzw. Zustellung des Erkenntnisses des Verfassungsgerichtshofes nur solche Handlungen vorgenommen oder Anordnungen und Entscheidungen getroffen werden, die durch das Erkenntnis des Verfassungsgerichtshofes nicht beeinflusst werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten.“
* **§ 58 VfGG:**
  * § 58 Abs 1 Satz 1: „Der Präsident ordnet ohne Verzug die Verhandlung an.“
  * § 58 Abs 1 Satz 2: „Zu dieser sind der Antragsteller, die Verwaltungsbehörde, die die Verordnung erlassen hat, und die zuständige oberste Verwaltungsbehörde des Bundes oder des Landes, die zur Vertretung der angefochtenen Verordnung berufen ist, zu laden.“
  * § 58 Abs 1 Satz 3: „In den Fällen des Art. 139 Abs. 1 Z 1 und 4 B-VG sind auch die an der Rechtssache beteiligten Parteien zu laden.“
  * § 58 Abs 2: „Die Verwaltungsbehörde, die die Verordnung erlassen hat, und die zuständige oberste Verwaltungsbehörde des Bundes oder des Landes haben binnen zwei Wochen nach Empfang der Ladung eine schriftliche Äußerung über den Gegenstand zu erstatten.“
* **§ 59 VfGG:**
  * § 59 Abs 1: „Das Erkenntnis des Verfassungsgerichtshofes hat auszusprechen, ob der ganze Inhalt der Verordnung oder bestimmte Stellen derselben als gesetzwidrig aufgehoben werden.“
  * § 59 Abs 2 Satz 1: „Das Erkenntnis ist auch der Verwaltungsbehörde, die die Verordnung erlassen hat, und der zuständigen obersten Verwaltungsbehörde des Bundes oder des Landes zuzustellen.“
  * § 59 Abs 2 Satz 2: „Lautet es auf Aufhebung, so muss in der gemäß Art. 139 Abs. 5 B-VG zu erlassenden Kundmachung zum Ausdruck gebracht werden, dass die Verordnung oder bestimmte Stellen derselben durch das genau zu bezeichnende Erkenntnis des Verfassungsgerichtshofes aufgehoben worden ist bzw. sind.“
* **§ 60 VfGG:**
  * § 60 Satz 1: „Im Fall außergewöhnlicher Verhältnisse kann der Verfassungsgerichtshof auf Antrag der zuständigen obersten Verwaltungsbehörde des Bundes oder des Landes die in einem aufhebenden Erkenntnis für das Außerkrafttreten bestimmte Frist gemäß Art. 139 Abs. 5 B-VG erstrecken, wenn die erforderlichen rechtlichen Vorkehrungen aus rechtlichen oder tatsächlichen Gründen nicht innerhalb dieser Frist getroffen werden können.“
  * § 60 Satz 2: „Die Höchstdauer der Fristen gemäß Art. 139 Abs. 5 B-VG darf dadurch nicht überschritten werden.“
  * § 60 Satz 3: „Der Verfassungsgerichtshof entscheidet in nichtöffentlicher Sitzung durch Beschluss.“
  * § 60 Satz 4: „Ein Beschluss des Verfassungsgerichtshofes, mit dem die im aufhebenden Erkenntnis bestimmte Frist gemäß Art. 139 Abs. 5 B-VG erstreckt wird, verpflichtet die zuständige oberste Behörde des Bundes oder des Landes zur unverzüglichen Kundmachung dieses Ausspruches.“
* **§ 61 VfGG:**
  * § 61 Satz 1: „Die vorstehenden Bestimmungen dieses Abschnittes sind sinngemäß anzuwenden:“
  * § 61 Z 1: „auf Anträge eines Gerichtes (Art. 139 Abs. 1 Z 1 B-VG), die die Entscheidung begehren, dass die angefochtene Verordnung oder bestimmte Stellen einer solchen gesetzwidrig waren (Art. 89 Abs. 3 B-VG);“
  * § 61 Z 2: „wenn der Verfassungsgerichtshof über die Gesetzwidrigkeit einer Verordnung oder von bestimmten Stellen einer solchen von Amts wegen zu erkennen hat (Art. 139 Abs. 1 Z 2 B-VG).“
* **§ 61a VfGG:**
  * § 61a: „Wurde das Verordnungsprüfungsverfahren auf Antrag einer Person, die unmittelbar durch die Gesetzwidrigkeit der Verordnung in ihren Rechten verletzt zu sein behauptet (Art. 139 Abs. 1 Z 3 B-VG), eingeleitet, so sind ihr im Fall des Obsiegens die erwachsenen Prozesskosten von dem Rechtsträger zu ersetzen, für den die Behörde bei Erlassung der Verordnung gehandelt hat.“
* **§ 61b VfGG:**
  * § 61b: „Bei Prüfung der Gesetzmäßigkeit von Kundmachungen über die Wiederverlautbarung eines Gesetzes (Staatsvertrages) sind die Bestimmungen des Abschnittes F sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026 (`tools/paket_vorbereiten.py`, RIS Justiz, mit Text, erste 10 Treffer): § 57 (1 Treffer), § 57a (2 Treffer), § 58, § 59, § 60, § 61, § 61a, § 61b (je 0 Treffer). Nicht abgefragt:
VwGH und VfGH. Alle drei Rechtssätze gelesen:
* § 57, OGH **RS0126242** (`ECLI:AT:OGH0002:2010:RS0126242`, 7Ob102/10s; 4Ob159/19i; 2019-09-24): »Zufolge § 57 Abs 3 VfGG, der zu einer Verfahrensunterbrechung zwingt, ist der Rekurs gegen einen wegen einer Verordnungsprüfung nach Art 89 Abs 2 B‑VG gefassten Unterbrechungsbeschluss unzulässig. Wäre die Anfechtung eines solchen Unterbrechungsbeschlusses möglich, würde dies letztlich bedeuten, dass dem Prozessgericht vom Rekursgericht auf diese Weise aufgetragen werden könnte, die Anfechtung einer Verordnung wegen Gesetzwidrigkeit zu unterlassen oder durchzuführen. Dies würde dem Art 89 Abs 2 B-VG widersprechen, der jedem Gericht die selbständige Beurteilung überlässt, ob es Bedenken gegen die Anwendung einer Verordnung wegen Gesetzwidrigkeit hegt.«
  * Eingeordnet: Auslegung zu § 57 Abs 3 VfGG. Modelliert in `rekursGegenUnterbrechung` (`Art 89 Abs 2 B-VG`: Antrag des ordentlichen Gerichts).
* § 57a, OGH **RS0131361** (`ECLI:AT:OGH0002:2017:RS0131361`, 8ObA76/16h; 9Ob68/25b; 4Ob96/25h; 2025-09-11): »Bei vernünftiger Betrachtungsweise muss dem Gesetzgeber zugesonnen werden, dass er mit den Regelungen zur Gesetzesbeschwerde ein funktionierendes und von gegenseitigem Respekt getragenes System des Zusammenwirkens vom Verfassungsgerichtshof und den ordentlichen Gerichten schaffen wollte. Es ist daher zu unterstellen, dass normaufhebende Entscheidungen des Verfassungsgerichtshofs im gerichtlichen Ausgangsverfahren nach Tunlichkeit Berücksichtigung finden sollen. Bei vernünftiger Auslegung des Regelungswerks zur Gesetzesbeschwerde, das der Gesetzgeber auf verfassungs‑ und einfachgesetzlicher Ebene in engem zeitlichen Zusammenhang geschaffen hat, ist daher davon auszugehen, dass bei einer aus Sicht des Rechtsmittelgerichts verspäteten Mitteilung iSd § 62a Abs 5 VfGG bei Vorliegen der Voraussetzungen des § 62a Abs 6 VfGG der Oberste Gerichtshof den Ausgang eines (präjudiziellen) Verfahrens vor dem Verfassungsgerichtshof abwarten kann, um eine allenfalls normaufhebende Entscheidung des Verfassungsgerichtshofs über die Gesetzesbeschwerde bei seiner Entscheidung berücksichtigen zu können. In einem solchen Fall kann der Oberste Gerichtshof das Revisions‑ oder Revisionsrekursverfahren unterbrechen.«
  * Eingeordnet: Zu § 57a Abs 5 und 6 (Parallele zu § 62a Abs 5 und 6, dort ausdrücklich genannt). Modelliert in `abwartenZulaessig`; das „kann“ ist Ermessen des OGH.
* § 57a, OGH **RS0131360** (`ECLI:AT:OGH0002:2017:RS0131360`, 8ObA76/16h; 8ObA76/16h; 14Os39/22z; 2022-05-31): »Kann eine normaufhebende Entscheidung des Verfassungsgerichtshofs im gerichtlichen Verfahren vor dessen rechtskräftigem Abschluss noch nicht berücksichtigt werden, so begründet eine inhaltliche Entscheidung des Berufungs‑ oder Rekursgerichts über das Rechtsmittel auch bei Verstoß gegen die Innehaltungsverpflichtung des § 62a Abs 6 bzw § 57a Abs 6 VfGG weder Nichtigkeit noch einen Verfahrensmangel; ein solcher Verstoß führt damit nicht zur Aufhebung der Entscheidung des Rechtsmittelgerichts.«
  * Eingeordnet: Folge eines Verstoßes gegen § 57a Abs 6 (und § 62a Abs 6). Modelliert in `aufhebungWegenVerstoss`; die Voraussetzung (die Entscheidung kann vor dem rechtskräftigen Abschluss noch nicht berücksichtigt werden) ist eine Eingabe.
Die Rechtssätze zu § 62a, die dieselbe Innehaltungspflicht betreffen, stehen im Modul `VfGG.GesetzespruefungVfGH`.

## Spannungen

**Wortlautfragen:**
* **§ 57 Abs 2 Satz 1, „oder nach Ansicht der Antragsteller wäre“:** Die Voraussetzung (unmittelbare Anwendung oder Vorfrage) ist erfüllt, wenn die Gesetzmäßigkeit nach Ansicht der Antragsteller eine Vorfrage wäre.
  Dass die Ansicht der Antragsteller genügt, ohne dass das Gericht sie teilt, folgt aus dem Wortlaut; das Modell nimmt die Ansicht als Tatsache (Bool, `antragErlaubt`) und die beiden anderen Merkmale als Wertungen.
* **§ 57 Abs 2 Satz 1, „Von einem Gericht und einer Person gemäß § 57a“:** Die Bedingung gilt für Gericht und Parteiantrag, nicht für den Antrag einer unmittelbar betroffenen Person (Art 139 Abs 1 Z 3 B-VG); für diese
  verlangt Abs 1 Satz 3 anderes. Für sie regelt Abs 2 nichts (`offen`).
* **§ 57a Abs 1 Z 9, „einschließlich des Verfahrens über die Vollstreckbarerklärung“:** Das Modell fasst Exekutionsverfahren, einstweilige Verfügungen und Vollstreckbarerklärung zu einer Verfahrensart zusammen.
* **§ 60 Satz 2, Beginn der Höchstdauer:** Art 139 Abs 5 B-VG lässt die Aufhebung mit Ablauf des Tages der Kundmachung in Kraft treten, wenn der Gerichtshof keine Frist bestimmt; die Höchstdauer (sechs Monate, bei erforderlichen
  gesetzlichen Vorkehrungen 18 Monate) kann am Tag der Kundmachung beginnen oder mit Ablauf dieses Tages. Das Modell führt das wie in `BVG.VfGHZustaendigkeit.fristHoechstdauer`: am letzten Tag nach der ersten Lesart ist die Lage `offen`.

## Befunde

* **Der Parteiantrag ist in sieben Verfahrensarten ausgeschlossen** (`antragUnzulaessig`, `parteiantrag_beispiele`): Rückstellung entführter Kinder, Besitzstörung, Beweissicherung, mittlerweilige Vorkehrungen nach der Notariatsordnung, Unterhaltsvorschuss, Insolvenz,
  Exekution samt einstweiligen Verfügungen. Ein feststehender Ausschluss schlägt offene andere Voraussetzungen.
* **Die Antragsarten haben verschiedenen Pflichtinhalt** (`verlangt`): Der Parteiantrag verlangt über die Erfordernisse des § 57 hinaus Bezeichnung der Entscheidung und des Gerichts, Rechtzeitigkeitsangaben und zwei Beilagen.
* **Die Ladung** (`zuLaden`): In den Fällen des Art 139 Abs 1 Z 1 und Z 4 B-VG sind auch die Parteien der Rechtssache zu laden, bei Anträgen unmittelbar Betroffener nicht.
* **Die Höchstdauer der Erstreckung** hängt von den erforderlichen gesetzlichen Vorkehrungen ab (`hoechstMonate`: 6 oder 18 Monate).

**Annahmen:**
* Wertungen: die „außergewöhnlicher Verhältnisse“ des § 60 Satz 1, die Unmöglichkeit der Vorkehrungen innerhalb der Frist (§ 60 Satz 1), die Anwendung der Verordnung und Vorfrage (§ 57 Abs 2) sind Eingaben mit Voreinstellung `offen`.
* Die Höchstdauer in Monaten nimmt Art 139 Abs 5 B-VG (im RIS am 16. Dezember 2026 gelesen: sechs Monate, bei erforderlichen gesetzlichen Vorkehrungen 18 Monate) und gehört nicht zum VfGG.

## Mutationstest

`tools/mutiere.py`: 117 Mutanten, 117 gültig, 114 getötet, 3 überlebt, 0 ungültig. Alle drei Überlebenden vertauschen Argumente oder klammern um bei `Wertung.und`/`Wertung.oder` (`antragErlaubt`, `handlungInZwischenzeit`, `erstreckungZulaessig`); die Verknüpfungen sind kommutativ und assoziativ, die Mutanten sind gleichwertig. Jeder Satz bricht mindestens einen Mutanten. Die Regeln der §§ 57 bis 61b stehen nur hier und werden hier mutiert; `GesetzespruefungVfGH` verweist darauf.

## Nicht modelliert

* @nicht-modelliert p57a/abs1/z9/satz2: Anmerkung des RIS (aufgehobene Ziffer 10); keine Rechtsnorm.
* Die Rechtsfolge eines Mangels des Antrags (Verbesserung, Zurückweisung) und die Entscheidung in der Sache.
* Der Rechtsträger, der die Prozesskosten nach § 61a zu ersetzen hat (der Rechtsträger, für den die Behörde bei Erlassung der Verordnung gehandelt hat): er folgt aus dem Organisationsrecht der Behörde, nicht aus dem VfGG.
* Die Schriftform und Eingabengebühr der Anträge (§ 15, § 17a VfGG): `VfGG.Eingabengebuehr`.
* Die Kundmachung im Einzelnen (Form, Medium) nach Art 139 Abs 5 B-VG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 57 bis 61b VfGG (Verordnungsprüfung: Pflichtinhalt je Antragsteller, Antragsvoraussetzung, Parteiantrag mit acht Verfahrensarten, Innehalten, Ladung, Äußerungsfrist, Erkenntnis, Erstreckung mit Höchstdauer, sinngemäße Anwendung, Kosten), OGH RS0126242, RS0131361, RS0131360 | `verlangt_beispiele`, `antragErlaubt_beispiele`, `parteiantragMoeglich_beispiele`, `aeusserungRechtzeitig_grenzen`, `hoechstdauer_grenzen`, `erstreckung_beispiele`, `rekursGegenUnterbrechung_beispiele`

namespace AustrianLawLean.VfGG.VerordnungspruefungVfGH

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.VfGG.GrundbausteineVfGH

/-! ## Wer stellt den Antrag? -/

/-- Wer den Antrag auf Aufhebung der Verordnung stellt. Der amtswegige Fall (Art 139 Abs 1 Z 2 B-VG) ist kein Antrag und steht bei § 61. -/
inductive Antragsteller where
  /-- Ein Gericht (Art 139 Abs 1 Z 1 B-VG). -/
  | gericht
  /-- Eine Person, die unmittelbar durch die Gesetzwidrigkeit in ihren Rechten verletzt zu sein behauptet (Art 139 Abs 1 Z 3 B-VG). -/
  | personUnmittelbar
  /-- Eine Partei einer in erster Instanz von einem ordentlichen Gericht entschiedenen Rechtssache (Art 139 Abs 1 Z 4 B-VG, § 57a). -/
  | parteiErsteInstanz
  deriving DecidableEq, Repr

/-- Ein Bestandteil des Antrags. -/
inductive Antragsteil where
  /-- Das Begehren, die Verordnung ganz oder bestimmte Stellen als gesetzwidrig aufzuheben (§ 57 Abs 1 Satz 1). -/
  | begehren
  /-- Die gegen die Gesetzmäßigkeit sprechenden Bedenken im Einzelnen (§ 57 Abs 1 Satz 2). -/
  | bedenken
  /-- Die Darlegung, inwieweit die Verordnung ohne gerichtliche Entscheidung oder Bescheid für die Person wirksam geworden ist (§ 57 Abs 1 Satz 3). -/
  | unmittelbareWirksamkeit
  /-- Die Darlegung, inwiefern das Gericht die Verordnung anzuwenden hat und welche Auswirkungen die Entscheidung auf die Rechtssache hätte (§ 57 Abs 2 Satz 2). -/
  | anwendungUndAuswirkung
  /-- Die Bezeichnung der Entscheidung und des ordentlichen Gerichts (§ 57a Abs 3 Z 1). -/
  | bezeichnungEntscheidung
  /-- Die Angaben zur Rechtzeitigkeit (§ 57a Abs 3 Z 2). -/
  | angabenRechtzeitigkeit
  /-- Eine Ausfertigung, Abschrift oder Kopie der Entscheidung (§ 57a Abs 4). -/
  | beilageEntscheidung
  /-- Eine Abschrift oder Kopie des Rechtsmittels (§ 57a Abs 4). -/
  | beilageRechtsmittel
  deriving DecidableEq, Repr

/-- Was der Antrag je nach Antragsteller enthalten muss: das Begehren und die Bedenken immer; von der unmittelbar betroffenen Person dazu die Darlegung der unmittelbaren Wirksamkeit; vom Gericht
    und vom Parteiantrag dazu die Darlegung zur Anwendung; vom Parteiantrag überdies die Bezeichnung der Entscheidung, die Rechtzeitigkeitsangaben und die beiden Beilagen.
    @key p57/abs1/satz1, p57/abs1/satz2, p57/abs1/satz3, p57/abs2/satz2, p57a/abs3/satz1, p57a/abs3/z1, p57a/abs3/z2, p57a/abs4 -/
def verlangt : Antragsteller → List Antragsteil
  | .gericht => [.begehren, .bedenken, .anwendungUndAuswirkung]
  | .personUnmittelbar => [.begehren, .bedenken, .unmittelbareWirksamkeit]
  | .parteiErsteInstanz =>
      [.begehren, .bedenken, .anwendungUndAuswirkung, .bezeichnungEntscheidung, .angabenRechtzeitigkeit, .beilageEntscheidung,
        .beilageRechtsmittel]

/-- Die Zahl der Bestandteile je Antragsteller: drei, drei, sieben; die Darlegung der unmittelbaren Wirksamkeit gehört nur zum Antrag der unmittelbar betroffenen Person, die
    zur Anwendung nur zu Gericht und Parteiantrag. -/
theorem verlangt_beispiele :
    verlangt .gericht = [.begehren, .bedenken, .anwendungUndAuswirkung] ∧
    verlangt .personUnmittelbar = [.begehren, .bedenken, .unmittelbareWirksamkeit] ∧
    verlangt .parteiErsteInstanz =
      [.begehren, .bedenken, .anwendungUndAuswirkung, .bezeichnungEntscheidung, .angabenRechtzeitigkeit, .beilageEntscheidung,
        .beilageRechtsmittel] ∧
    (Antragsteil.unmittelbareWirksamkeit ∈ verlangt .personUnmittelbar ∧ Antragsteil.unmittelbareWirksamkeit ∉ verlangt .gericht ∧
      Antragsteil.unmittelbareWirksamkeit ∉ verlangt .parteiErsteInstanz) ∧
    (Antragsteil.anwendungUndAuswirkung ∈ verlangt .gericht ∧ Antragsteil.anwendungUndAuswirkung ∈ verlangt .parteiErsteInstanz ∧
      Antragsteil.anwendungUndAuswirkung ∉ verlangt .personUnmittelbar) := by
  decide

/-- Fehlt dem Antrag einer Partei die Beilage des Rechtsmittels, fehlt genau sie; ein Antrag ohne Bedenken des Gerichts: es fehlen genau die Bedenken. -/
theorem fehlt_beispiele :
    fehlend (verlangt .parteiErsteInstanz)
      [.begehren, .bedenken, .anwendungUndAuswirkung, .bezeichnungEntscheidung, .angabenRechtzeitigkeit, .beilageEntscheidung] =
      [Antragsteil.beilageRechtsmittel] ∧
    fehlend (verlangt .gericht) [.begehren, .anwendungUndAuswirkung] = [Antragsteil.bedenken] := by
  decide

/-- § 57 Abs 2 Satz 1: Von einem Gericht und einer Person nach § 57a kann der Antrag nur gestellt werden, wenn die Verordnung vom Gericht in der anhängigen Rechtssache unmittelbar anzuwenden
    ist oder die Gesetzmäßigkeit eine Vorfrage ist oder nach Ansicht der Antragsteller wäre. Für die unmittelbar betroffene Person regelt Abs 2 nichts (`offen`). Steht keine der drei Möglichkeiten
    zu, ist der Antrag nicht erlaubt (`nein`; „nur dann“); eine feststehende Möglichkeit schlägt offene andere.
    @key p57/abs2/satz1 -/
def antragErlaubt (a : Antragsteller) (anzuwenden vorfrage : Wertung) (ansichtAntragsteller : Bool) : Wertung :=
  match a with
  | .personUnmittelbar => .offen
  | _ => Wertung.oder (Wertung.oder anzuwenden vorfrage) (Wertung.ofBool ansichtAntragsteller)

/-- Alle Zweige: jede der drei Möglichkeiten allein; keine; offen; unmittelbar Betroffene. -/
theorem antragErlaubt_beispiele :
    antragErlaubt .gericht .ja .nein false = .ja ∧ antragErlaubt .gericht .nein .ja false = .ja ∧
    antragErlaubt .parteiErsteInstanz .nein .nein true = .ja ∧ antragErlaubt .gericht .nein .nein false = .nein ∧
    antragErlaubt .gericht .offen .nein false = .offen ∧ antragErlaubt .gericht .offen .nein true = .ja ∧
    antragErlaubt .personUnmittelbar .ja .ja true = .offen := by
  decide

/-- § 57 Abs 3 (und § 57a Abs 6): Bis zur Verkündung bzw. Zustellung des Erkenntnisses darf das Gericht nur Handlungen vornehmen oder Anordnungen und Entscheidungen treffen, die durch das Erkenntnis nicht beeinflusst
    werden können oder die die Frage nicht abschließend regeln und keinen Aufschub gestatten (`GrundbausteineVfGH.handlungErlaubt`); beim Parteiantrag gilt dies für das Rechtsmittelgericht. Für den Antrag der unmittelbar
    betroffenen Person regeln die Absätze nichts (`offen`).
    @key p57/abs3, p57a/abs6 -/
def handlungInZwischenzeit (a : Antragsteller) (unbeeinflussbar nichtAbschliessend keinAufschub : Wertung) : Wertung :=
  match a with
  | .personUnmittelbar => .offen
  | _ => handlungErlaubt unbeeinflussbar nichtAbschliessend keinAufschub

/-- Alle drei Antragsteller. -/
theorem handlung_beispiele :
    handlungInZwischenzeit .gericht .nein .nein .nein = .nein ∧ handlungInZwischenzeit .gericht .ja .nein .nein = .ja ∧
    handlungInZwischenzeit .parteiErsteInstanz .nein .ja .ja = .ja ∧ handlungInZwischenzeit .parteiErsteInstanz .nein .ja .nein = .nein ∧
    handlungInZwischenzeit .personUnmittelbar .nein .nein .nein = .offen := by
  decide

/-- § 57 Abs 4: Hat das Gericht die Verordnung, deren Aufhebung beantragt wurde, nicht mehr anzuwenden, so ist der Antrag unverzüglich zurückzuziehen. `ja` (Pflicht), wenn das Gericht sie nicht mehr anzuwenden hat; wendet es
    sie weiter an, folgt aus Abs 4 nichts (`offen`).
    @key p57/abs4 -/
def zurueckzuziehen (gerichtWendetVerordnungNochAn : Wertung) : Wertung :=
  match gerichtWendetVerordnungNochAn with
  | .nein => .ja
  | _ => .offen

/-- Alle drei Eingaben. -/
theorem zurueckzuziehen_beispiele :
    zurueckzuziehen .nein = .ja ∧ zurueckzuziehen .ja = .offen ∧ zurueckzuziehen .offen = .offen := by
  decide

/-- Rechtsprechung (OGH RS0126242): Der Rekurs gegen einen Unterbrechungsbeschluss, der wegen einer Verordnungsprüfung nach Art 89 Abs 2 B-VG gefasst wurde, ist unzulässig, weil § 57 Abs 3 zu einer Verfahrensunterbrechung zwingt.
    Für andere Unterbrechungsbeschlüsse sagt der Rechtssatz nichts (`offen`).
    @key p57/abs3 -/
def rekursGegenUnterbrechung (wegenVerordnungspruefungArt89Abs2 : Bool) : Wertung :=
  if wegenVerordnungspruefungArt89Abs2 then .nein else .offen

/-- Beide Seiten. -/
theorem rekursGegenUnterbrechung_beispiele :
    rekursGegenUnterbrechung true = .nein ∧ rekursGegenUnterbrechung false = .offen := by
  decide

/-! ## § 57a: Parteiantrag -/

/-- Die Verfahrensarten, in denen die Stellung des Parteiantrags unzulässig ist (§ 57a Abs 1 Satz 2), und alle anderen. -/
inductive Verfahrensart where
  /-- Rückstellung widerrechtlich verbrachter oder zurückgehaltener Kinder (Z 1, § 111a AußStrG). -/
  | rueckstellungKinder
  /-- Besitzstörungsverfahren (Z 2, §§ 454 bis 459 ZPO). -/
  | besitzstoerung
  /-- Beweissicherungsverfahren (Z 3, §§ 384 bis 389 ZPO). -/
  | beweissicherung
  /-- Mittlerweilige Vorkehrungen nach § 180 der Notariatsordnung (Z 6). -/
  | mittlerweiligeVorkehrungNotariat
  /-- Verfahren nach dem Unterhaltsvorschußgesetz 1985 (Z 7). -/
  | unterhaltsvorschuss
  /-- Insolvenzverfahren (Z 8). -/
  | insolvenz
  /-- Exekutionsverfahren und einstweilige Verfügungen nach der Exekutionsordnung samt Vollstreckbarerklärung (Z 9). -/
  | exekutionUndEinstweiligeVerfuegung
  /-- Jedes andere Verfahren. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- In welchen Verfahren ist der Parteiantrag unzulässig? In den sieben Arten der Ziffern 1, 2, 3, 6, 7, 8 und 9 (die Ziffern 4, 5 und 10 sind aufgehoben).
    @key p57a/abs1/satz2, p57a/abs1/z1, p57a/abs1/z2, p57a/abs1/z3, p57a/abs1/z6, p57a/abs1/z7, p57a/abs1/z8, p57a/abs1/z9/satz1 -/
def antragUnzulaessig : Verfahrensart → Bool
  | .sonstiges => false
  | _ => true

/-- Alle acht Verfahrensarten: sieben ausgeschlossen, die achte nicht. -/
theorem parteiantrag_beispiele :
    antragUnzulaessig .rueckstellungKinder = true ∧ antragUnzulaessig .besitzstoerung = true ∧
    antragUnzulaessig .beweissicherung = true ∧ antragUnzulaessig .mittlerweiligeVorkehrungNotariat = true ∧
    antragUnzulaessig .unterhaltsvorschuss = true ∧ antragUnzulaessig .insolvenz = true ∧
    antragUnzulaessig .exekutionUndEinstweiligeVerfuegung = true ∧ antragUnzulaessig .sonstiges = false := by
  decide

/-- § 57a Abs 1: Eine Person kann den Antrag stellen, die als Partei einer von einem ordentlichen Gericht in erster Instanz entschiedenen Rechtssache wegen Anwendung einer gesetzwidrigen Verordnung in ihren Rechten
    verletzt zu sein behauptet. In den sieben Verfahrensarten der Z 1 bis 9 ist der Antrag unzulässig (`nein`; feststehend, auch wenn die anderen Voraussetzungen offen sind); sonst `ja`, wenn die drei Voraussetzungen vorliegen,
    sonst regelt der Absatz es nicht (`offen`).
    @key p57a/abs1/satz1 -/
def parteiantragMoeglich (partei erstInstanzOrdentlichesGericht behauptetVerletzt : Bool) (v : Verfahrensart) : Wertung :=
  if antragUnzulaessig v then .nein
  else if partei && erstInstanzOrdentlichesGericht && behauptetVerletzt then .ja
  else .offen

/-- Beide Seiten: ausgeschlossene Verfahrensart mit allen Voraussetzungen `nein`; sonst Verfahren mit allen Voraussetzungen `ja`; mit einer fehlenden `offen`. -/
theorem parteiantragMoeglich_beispiele :
    parteiantragMoeglich true true true .insolvenz = .nein ∧ parteiantragMoeglich false false false .insolvenz = .nein ∧
    parteiantragMoeglich true true true .sonstiges = .ja ∧ parteiantragMoeglich false true true .sonstiges = .offen ∧
    parteiantragMoeglich true false true .sonstiges = .offen ∧ parteiantragMoeglich true true false .sonstiges = .offen := by
  decide

/-- § 57a Abs 2: Der gesetzliche Vertreter eines jugendlichen Beschuldigten hat das Recht, auch gegen den Willen des Beschuldigten zu dessen Gunsten den Antrag zu stellen. `ja`, wenn der Beschuldigte jugendlich ist und der
    Antrag zu seinen Gunsten gestellt wird; sonst regelt der Absatz es nicht (`offen`).
    @key p57a/abs2 -/
def vertreterAntragGegenWillen (jugendlicherBeschuldigter zuGunstenDesBeschuldigten : Bool) : Wertung :=
  if jugendlicherBeschuldigter && zuGunstenDesBeschuldigten then .ja else .offen

/-- Alle vier Kombinationen. -/
theorem vertreterAntrag_beispiele :
    vertreterAntragGegenWillen true true = .ja ∧ vertreterAntragGegenWillen true false = .offen ∧
    vertreterAntragGegenWillen false true = .offen ∧ vertreterAntragGegenWillen false false = .offen := by
  decide

/-- Wer hat nach § 57a Abs 5 mitzuteilen? -/
inductive Mitteilung where
  /-- Die Verständigung des ordentlichen Gerichts erster Instanz von der Antragstellung (Satz 1). -/
  | verstaendigungDesGerichts
  /-- Die Mitteilung der Entscheidung über die Rechtzeitigkeit und Zulässigkeit des Rechtsmittels (Satz 2). -/
  | entscheidungUeberRechtsmittel
  deriving DecidableEq, Repr

/-- Wer mitteilt. -/
inductive Organ where
  /-- Der Verfassungsgerichtshof. -/
  | verfassungsgerichtshof
  /-- Das ordentliche Gericht erster Instanz. -/
  | gerichtErsterInstanz
  deriving DecidableEq, Repr

/-- Den Verfassungsgerichtshof trifft die unverzügliche Verständigung des Gerichts erster Instanz, dieses die Mitteilung seiner Entscheidung über Rechtzeitigkeit und Zulässigkeit des Rechtsmittels.
    @key p57a/abs5/satz1, p57a/abs5/satz2 -/
def mitteilender : Mitteilung → Organ
  | .verstaendigungDesGerichts => .verfassungsgerichtshof
  | .entscheidungUeberRechtsmittel => .gerichtErsterInstanz

/-- Beide Mitteilungen und ihre Verpflichteten, nicht vertauscht. -/
theorem mitteilender_beispiele :
    mitteilender .verstaendigungDesGerichts = .verfassungsgerichtshof ∧
    mitteilender .entscheidungUeberRechtsmittel = .gerichtErsterInstanz ∧
    mitteilender .verstaendigungDesGerichts ≠ mitteilender .entscheidungUeberRechtsmittel := by
  decide

/-- Rechtsprechung (OGH RS0131361): Bei einer aus Sicht des Rechtsmittelgerichts verspäteten Mitteilung nach Abs 5 kann der OGH bei Vorliegen der Voraussetzungen des Abs 6 den Ausgang des Verfahrens vor dem Verfassungsgerichtshof
    abwarten und das Rechtsmittelverfahren unterbrechen. `ja`, wenn beides vorliegt; sonst regelt der Rechtssatz nichts (`offen`). Die Entscheidung bleibt Ermessen des OGH („kann“).
    @key p57a/abs5/satz2 -/
def abwartenZulaessig (mitteilungVerspaetet voraussetzungenAbs6 : Bool) : Wertung :=
  if mitteilungVerspaetet && voraussetzungenAbs6 then .ja else .offen

/-- Alle vier Kombinationen. -/
theorem abwarten_beispiele :
    abwartenZulaessig true true = .ja ∧ abwartenZulaessig true false = .offen ∧
    abwartenZulaessig false true = .offen ∧ abwartenZulaessig false false = .offen := by
  decide

/-- Rechtsprechung (OGH RS0131360, gilt für § 57a Abs 6 und § 62a Abs 6): Kann eine normaufhebende Entscheidung des Verfassungsgerichtshofs im gerichtlichen Verfahren vor dessen rechtskräftigem Abschluss noch nicht berücksichtigt werden,
    führt ein Verstoß gegen die Innehaltungsverpflichtung nicht zur Aufhebung der Entscheidung des Rechtsmittelgerichts. `nein` (keine Aufhebung wegen des Verstoßes), wenn die Voraussetzung vorliegt; sonst sagt der Rechtssatz nichts (`offen`).
    @key p57a/abs6 -/
def aufhebungWegenVerstoss (entscheidungNochNichtBeruecksichtigbar : Bool) : Wertung :=
  if entscheidungNochNichtBeruecksichtigbar then .nein else .offen

/-- Beide Seiten. -/
theorem aufhebungWegenVerstoss_beispiele :
    aufhebungWegenVerstoss true = .nein ∧ aufhebungWegenVerstoss false = .offen := by
  decide

/-! ## § 58: Verhandlung -/

/-- Wer zur Verhandlung zu laden ist. -/
inductive Adressat where
  /-- Der Antragsteller. -/
  | antragsteller
  /-- Die Verwaltungsbehörde, die die Verordnung erlassen hat. -/
  | verordnungsbehoerde
  /-- Die zuständige oberste Verwaltungsbehörde des Bundes oder des Landes, die zur Vertretung der angefochtenen Verordnung berufen ist. -/
  | obersteVerwaltungsbehoerde
  /-- Die an der Rechtssache beteiligten Parteien (nur in den Fällen des Art 139 Abs 1 Z 1 und 4 B-VG). -/
  | beteiligteParteien
  deriving DecidableEq, Repr

/-- Zur Verhandlung sind der Antragsteller, die verordnungserlassende Behörde und die zuständige oberste Behörde zu laden; in den Fällen des Art 139 Abs 1 Z 1 und 4 B-VG (Gerichtsantrag, Parteiantrag) auch die an der Rechtssache beteiligten Parteien.
    @key p58/abs1/satz2, p58/abs1/satz3 -/
def zuLaden : Antragsteller → List Adressat
  | .gericht => [.antragsteller, .verordnungsbehoerde, .obersteVerwaltungsbehoerde, .beteiligteParteien]
  | .parteiErsteInstanz => [.antragsteller, .verordnungsbehoerde, .obersteVerwaltungsbehoerde, .beteiligteParteien]
  | .personUnmittelbar => [.antragsteller, .verordnungsbehoerde, .obersteVerwaltungsbehoerde]

/-- Die Parteien der Rechtssache sind nur beim Gerichts- und beim Parteiantrag zu laden. -/
theorem zuLaden_beispiele :
    zuLaden .gericht = [.antragsteller, .verordnungsbehoerde, .obersteVerwaltungsbehoerde, .beteiligteParteien] ∧
    zuLaden .parteiErsteInstanz = [.antragsteller, .verordnungsbehoerde, .obersteVerwaltungsbehoerde, .beteiligteParteien] ∧
    zuLaden .personUnmittelbar = [.antragsteller, .verordnungsbehoerde, .obersteVerwaltungsbehoerde] := by
  decide

/-- Der Präsident ordnet ohne Verzug die Verhandlung an (Satz 1): `ja`, wenn er es tut und unverzüglich; hat ein anderes Organ angeordnet, entspricht das dem Satz nicht (`nein`).
    @key p58/abs1/satz1 -/
def verhandlungAngeordnet (durchPraesident : Bool) (ohneVerzug : Wertung) : Wertung :=
  if durchPraesident then ohneVerzug else .nein

/-- Alle Zweige. -/
theorem verhandlungAngeordnet_beispiele :
    verhandlungAngeordnet true .ja = .ja ∧ verhandlungAngeordnet true .nein = .nein ∧ verhandlungAngeordnet true .offen = .offen ∧
    verhandlungAngeordnet false .ja = .nein := by
  decide

/-- Die Verwaltungsbehörde und die oberste Verwaltungsbehörde haben binnen zwei Wochen nach Empfang der Ladung eine schriftliche Äußerung zu erstatten (Abs 2). Die Frist beginnt mit dem Empfang der Ladung; der Tag
    der Einbringung zählt nach § 35 Abs 2 VfGG (Postlauf nicht eingerechnet).
    @key p58/abs2 -/
def aeusserungRechtzeitig (k : Fristkalender) (empfang eingebracht : Tag) : Bool :=
  wochenfristGewahrt k empfang eingebracht 2

/-- Ladung am Montag, 2. November 2026 empfangen: Ende am Montag, 16. November. Ladung am Samstag, 7. November: Ende am Montag, 23. November. -/
theorem aeusserungRechtzeitig_grenzen :
    aeusserungRechtzeitig kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 16) = true ∧
    aeusserungRechtzeitig kalender2026 (tagNr 2026 11 2) (tagNr 2026 11 17) = false ∧
    aeusserungRechtzeitig kalender2026 (tagNr 2026 11 7) (tagNr 2026 11 23) = true ∧
    aeusserungRechtzeitig kalender2026 (tagNr 2026 11 7) (tagNr 2026 11 24) = false := by
  decide +kernel

/-! ## § 59: Erkenntnis -/

/-- Ein Bestandteil des Erkenntnisses oder seiner Zustellung nach § 59. -/
inductive Erkenntnisteil where
  /-- Der Ausspruch, ob der ganze Inhalt der Verordnung oder bestimmte Stellen als gesetzwidrig aufgehoben werden (Abs 1). -/
  | ausspruchUmfang
  /-- Die Zustellung an die Verwaltungsbehörde, die die Verordnung erlassen hat (Abs 2 Satz 1). -/
  | zustellungVerordnungsbehoerde
  /-- Die Zustellung an die zuständige oberste Verwaltungsbehörde (Abs 2 Satz 1). -/
  | zustellungObersteBehoerde
  /-- Die Kundmachung nennt das genau bezeichnete Erkenntnis (Abs 2 Satz 2; nur bei Aufhebung). -/
  | kundmachungNenntErkenntnis
  deriving DecidableEq, Repr

/-- Was zum Erkenntnis gehört: der Ausspruch und die beiden Zustellungen; lautet es auf Aufhebung, dazu die Kundmachung mit der genauen Bezeichnung des Erkenntnisses.
    @key p59/abs1, p59/abs2/satz1, p59/abs2/satz2 -/
def erkenntnisVerlangt (lautetAufAufhebung : Bool) : List Erkenntnisteil :=
  [.ausspruchUmfang, .zustellungVerordnungsbehoerde, .zustellungObersteBehoerde] ++
    (if lautetAufAufhebung then [.kundmachungNenntErkenntnis] else [])

/-- Die Kundmachung gehört nur zum aufhebenden Erkenntnis; ohne sie fehlt dort genau sie. -/
theorem erkenntnis_beispiele :
    erkenntnisVerlangt true = [.ausspruchUmfang, .zustellungVerordnungsbehoerde, .zustellungObersteBehoerde, .kundmachungNenntErkenntnis] ∧
    erkenntnisVerlangt false = [.ausspruchUmfang, .zustellungVerordnungsbehoerde, .zustellungObersteBehoerde] ∧
    Erkenntnisteil.kundmachungNenntErkenntnis ∈ erkenntnisVerlangt true ∧
    Erkenntnisteil.kundmachungNenntErkenntnis ∉ erkenntnisVerlangt false ∧
    fehlend (erkenntnisVerlangt true) [.ausspruchUmfang, .zustellungVerordnungsbehoerde, .zustellungObersteBehoerde] =
      [Erkenntnisteil.kundmachungNenntErkenntnis] ∧
    fehlend (erkenntnisVerlangt false) [.ausspruchUmfang, .zustellungVerordnungsbehoerde, .zustellungObersteBehoerde] = [] := by
  decide

/-! ## § 60: Erstreckung der Frist -/

/-- Die Höchstdauer der Frist für das Außerkrafttreten in Monaten: sechs, wenn aber gesetzliche Vorkehrungen erforderlich sind, 18 (Art 139 Abs 5 B-VG, Maß für § 60 Satz 2). -/
def hoechstMonate (gesetzlicheVorkehrungenErforderlich : Bool) : Nat :=
  if gesetzlicheVorkehrungenErforderlich then 18 else 6

/-- Bleibt das neue Ende der Frist innerhalb der Höchstdauer ab der Kundmachung? `ja` bei einem Ende vor dem Tag, der die Höchstdauer nach der Kundmachung liegt; am Tag selbst `offen` (Lesarten des Fristbeginns); danach `nein`.
    @key p60/t1/satz2 -/
def innerhalbHoechstdauer (gesetzlicheVorkehrungenErforderlich : Bool) (kundmachung neuesEnde : Datum) : Wertung :=
  let grenze := kundmachung.plusMonate (hoechstMonate gesetzlicheVorkehrungenErforderlich)
  if neuesEnde.lt grenze then .ja else if neuesEnde = grenze then .offen else .nein

/-- Beide Höchstdauern mit allen drei Seiten der Grenze: Kundmachung am 1. März 2027. -/
theorem hoechstdauer_grenzen :
    innerhalbHoechstdauer false ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ = .ja ∧ innerhalbHoechstdauer false ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .offen ∧
    innerhalbHoechstdauer false ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = .nein ∧
    innerhalbHoechstdauer true ⟨2027, 3, 1⟩ ⟨2028, 8, 31⟩ = .ja ∧ innerhalbHoechstdauer true ⟨2027, 3, 1⟩ ⟨2028, 9, 1⟩ = .offen ∧
    innerhalbHoechstdauer true ⟨2027, 3, 1⟩ ⟨2028, 9, 2⟩ = .nein ∧
    innerhalbHoechstdauer false ⟨2027, 3, 1⟩ ⟨2028, 8, 31⟩ = .nein := by
  decide +kernel

/-- § 60 Satz 1: Auf Antrag der zuständigen obersten Verwaltungsbehörde kann der Gerichtshof im Fall außergewöhnlicher Verhältnisse die Frist erstrecken, wenn die rechtlichen Vorkehrungen nicht innerhalb der Frist getroffen werden können.
    `ja`: Die Erstreckung ist zulässig (Ermessen: „kann“). Ohne Antrag der obersten Behörde nicht (`nein`, feststehend). Mit Antrag gilt das Kleene-Und der Wertungen und der Höchstdauer (Satz 2).
    @key p60/t1/satz1, p60/t1/satz2 -/
def erstreckungZulaessig (antragDerObersten : Bool) (aussergewoehnlich vorkehrungenNichtMoeglich innerhalbHoechstdauer : Wertung) : Wertung :=
  if antragDerObersten then Wertung.und aussergewoehnlich (Wertung.und vorkehrungenNichtMoeglich innerhalbHoechstdauer) else .nein

/-- Alle Zweige: alles `ja`; eine Voraussetzung `nein` schlägt offene; offene Voraussetzungen; ohne Antrag. -/
theorem erstreckung_beispiele :
    erstreckungZulaessig true .ja .ja .ja = .ja ∧ erstreckungZulaessig true .nein .offen .offen = .nein ∧
    erstreckungZulaessig true .ja .ja .nein = .nein ∧ erstreckungZulaessig true .ja .ja .offen = .offen ∧
    erstreckungZulaessig true .offen .ja .ja = .offen ∧ erstreckungZulaessig false .ja .ja .ja = .nein := by
  decide

/-- Eine Anforderung an die Entscheidung über die Erstreckung. -/
inductive Formerfordernis where
  /-- Entscheidung in nichtöffentlicher Sitzung. -/
  | nichtoeffentlicheSitzung
  /-- Entscheidung durch Beschluss. -/
  | beschluss
  deriving DecidableEq, Repr

/-- Der Gerichtshof entscheidet in nichtöffentlicher Sitzung durch Beschluss.
    @key p60/t1/satz3 -/
def formVerlangt : List Formerfordernis := [.nichtoeffentlicheSitzung, .beschluss]

/-- Eine öffentliche Verhandlung ohne Beschluss erfüllt keines der beiden Erfordernisse; eine nichtöffentliche Sitzung ohne Beschluss nur das erste. -/
theorem form_maengel :
    fehlend formVerlangt [] = [Formerfordernis.nichtoeffentlicheSitzung, .beschluss] ∧
    fehlend formVerlangt [.nichtoeffentlicheSitzung] = [Formerfordernis.beschluss] ∧
    fehlend formVerlangt [.nichtoeffentlicheSitzung, .beschluss] = [] := by
  decide

/-- Ein Beschluss, der die Frist erstreckt, verpflichtet die zuständige oberste Behörde zur unverzüglichen Kundmachung (Satz 4): Pflicht (`ja`), wenn der Beschluss die Frist erstreckt; sonst regelt der Satz nichts (`offen`).
    @key p60/t1/satz4 -/
def kundmachungspflichtig (beschlussErstrecktFrist : Bool) : Wertung :=
  if beschlussErstrecktFrist then .ja else .offen

/-- Beide Seiten. -/
theorem kundmachungspflichtig_beispiele : kundmachungspflichtig true = .ja ∧ kundmachungspflichtig false = .offen := by decide

/-! ## §§ 61, 61b: sinngemäße Anwendung -/

/-- Wann sind die Bestimmungen des Abschnitts F sinngemäß anzuwenden? -/
inductive Anlass where
  /-- Antrag eines Gerichts, der die Entscheidung begehrt, dass die Verordnung gesetzwidrig war (Art 139 Abs 1 Z 1 und Art 89 Abs 3 B-VG, § 61 Z 1). -/
  | gerichtsantragWarGesetzwidrig
  /-- Der Verfassungsgerichtshof erkennt von Amts wegen (Art 139 Abs 1 Z 2 B-VG, § 61 Z 2). -/
  | amtswegig
  /-- Prüfung einer Kundmachung über die Wiederverlautbarung (§ 61b). -/
  | wiederverlautbarung
  /-- Ein anderer Anlass. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Bestimmungen des Abschnitts F sind in den ersten drei Fällen sinngemäß anzuwenden (`ja`); bei einem anderen Anlass regeln §§ 61 und 61b nichts (`offen`).
    @key p61/t1/satz1, p61/z1, p61/z2, p61b/t1 -/
def abschnittFSinngemaess : Anlass → Wertung
  | .gerichtsantragWarGesetzwidrig => .ja
  | .amtswegig => .ja
  | .wiederverlautbarung => .ja
  | .sonstiger => .offen

/-- Alle vier Anlässe. -/
theorem abschnittF_beispiele :
    abschnittFSinngemaess .gerichtsantragWarGesetzwidrig = .ja ∧ abschnittFSinngemaess .amtswegig = .ja ∧
    abschnittFSinngemaess .wiederverlautbarung = .ja ∧ abschnittFSinngemaess .sonstiger = .offen := by
  decide

/-! ## § 61a: Kosten -/

/-- Wie wurde das Verordnungsprüfungsverfahren eingeleitet? -/
inductive Einleitung where
  /-- Auf Antrag einer Person, die unmittelbar in ihren Rechten verletzt zu sein behauptet (Art 139 Abs 1 Z 3 B-VG). -/
  | personUnmittelbar
  /-- Auf Antrag eines Gerichts oder einer Partei oder von Amts wegen. -/
  | andere
  deriving DecidableEq, Repr

/-- § 61a: Wurde das Verfahren auf Antrag einer unmittelbar betroffenen Person eingeleitet, sind ihr im Fall des Obsiegens die erwachsenen Prozesskosten zu ersetzen (von dem Rechtsträger, für den die Behörde bei Erlassung der Verordnung
    gehandelt hat). `ja`, wenn sie obsiegt; sonst und bei anderer Einleitung folgt aus dem Text kein Anspruch und kein Ausschluss (`offen`).
    @key p61a/t1 -/
def kostenersatzAnspruch (e : Einleitung) (obsiegt : Wertung) : Wertung :=
  match e with
  | .personUnmittelbar => anEntscheidungGeknuepft obsiegt
  | .andere => .offen

/-- Alle Zweige: Person mit Obsiegen, ohne, offen; andere Einleitung. -/
theorem kostenersatz_beispiele :
    kostenersatzAnspruch .personUnmittelbar .ja = .ja ∧ kostenersatzAnspruch .personUnmittelbar .nein = .offen ∧
    kostenersatzAnspruch .personUnmittelbar .offen = .offen ∧ kostenersatzAnspruch .andere .ja = .offen := by
  decide

end AustrianLawLean.VfGG.VerordnungspruefungVfGH
