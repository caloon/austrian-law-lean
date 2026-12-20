import AustrianLawLean.StPO.Rechtsmittelgerichte
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft

/-!
# Örtliche Zuständigkeit, Zusammenhang, Kompetenzkonflikt und Delegierung (§§ 36 bis 39 StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 36 (`NOR40267155`), § 37 (`NOR40267156`), § 38 (`NOR40105974`), § 39 (`NOR40189433`).

Das Modul rechnet, **welches Gericht örtlich zuständig ist**: im Ermittlungsverfahren das Landesgericht am Sitz der führenden Staatsanwaltschaft (§ 36 Abs 1), im Hauptverfahren das Gericht des Ausführungsorts, nachrangig des Erfolgsorts, des Wohnsitzes oder Aufenthalts des Beschuldigten, des Betretungsorts und zuletzt des Sitzes der anklagenden Staatsanwaltschaft (§ 36 Abs 3), samt Ausscheidung (Abs 4) und der Untersuchungshaft beim Bezirksgericht (Abs 5); **welches Gericht bei Zusammenhang das Hauptverfahren führt** (§ 37: höhere Ordnung, Sonderzuständigkeit, frühere Straftat, Sprengel der ermittelnden Staatsanwaltschaft), **wie ein Gericht seine Unzuständigkeit behandelt** (§ 38: Überweisung, Gefahr im Verzug, Entscheidung des gemeinsam übergeordneten Gerichts) und **wann und von wem eine Delegierung möglich ist** (§ 39). Die Brücken zu Paket 1 stehen bei § 25 Abs 5 Satz 1 (`hauptverfahren_wie_ermittlungsverfahren`) und § 28 Abs 1 Satz 5 (`delegierungsantragFormgerecht`).

Zitate:
* **§ 36 StPO:**
  * § 36 Abs 1: „Im Ermittlungsverfahren obliegen gerichtliche Entscheidungen und Beweisaufnahmen dem Landesgericht, an dessen Sitz sich die Staatsanwaltschaft befindet, die das Verfahren führt.“
  * § 36 Abs 2: „Im Fall der Abtretung eines Verfahrens hat über offene Anträge, Einsprüche und Beschwerden das vor der Abtretung zuständige Gericht zu entscheiden.“
  * § 36 Abs 2a: „Für Anträge auf Anordnungen nach § 135 Abs. 1a oder Abs. 2 Z 2 zur Ausforschung des Beschuldigten auf Verlangen des Opfers (§ 71 Abs. 1 zweiter Satz) ist das Gericht zuständig, an dessen Sitz sich der Wohnsitz oder Aufenthalt des Opfers befindet, das den Antrag einbringt.“
  * § 36 Abs 3 Satz 1: „Für das Hauptverfahren ist das Gericht zuständig, in dessen Sprengel die Straftat ausgeführt wurde oder ausgeführt werden sollte.“
  * § 36 Abs 3 Satz 2: „Liegt dieser Ort im Ausland oder kann er nicht festgestellt werden, so ist der Ort maßgebend, an dem der Erfolg eingetreten ist oder eintreten hätte sollen, fehlt es an einem solchen, der Ort, an dem der Beschuldigte seinen Wohnsitz oder Aufenthalt hat oder zuletzt hatte, in Ermangelung eines solchen der Ort, an dem er betreten wurde.“
  * § 36 Abs 3 Satz 3: „Kann auch dadurch eine örtliche Zuständigkeit nicht bestimmt werden, so ist das Gericht zuständig, an dessen Sitz sich die Staatsanwaltschaft befindet, die Anklage einbringt.“
  * § 36 Abs 3 Satz 4: „Sonderzuständigkeiten bleiben unberührt.“
  * § 36 Abs 4: „Ein Gericht bleibt auch dann für das Hauptverfahren örtlich zuständig, wenn es ein Verfahren gegen einen Angeklagten oder wegen einer Straftat ausscheidet, es sei denn, dass ein Gericht mit Sonderzuständigkeit ein Verfahren wegen einer allgemeinen strafbaren Handlung oder ein Landesgericht eine Strafsache ausscheidet, für deren Verhandlung und Entscheidung das Bezirksgericht zuständig ist.“
  * § 36 Abs 5 Satz 1: „Wenn sich zum Zeitpunkt der Einbringung der Anklage ein Angeklagter in Untersuchungshaft befindet und die Verhandlung und Entscheidung der Strafsache dem Bezirksgericht zusteht, ist das Bezirksgericht örtlich zuständig, an dessen Sitz sich die Staatsanwaltschaft befindet, die nach den §§ 25 bis 28 für das Ermittlungsverfahren zuständig war.“
  * § 36 Abs 5 Satz 2: „Wird der Angeklagte nach diesem Zeitpunkt freigelassen, so ändert dies die Zuständigkeit nicht.“
* **§ 37 StPO:**
  * § 37 Abs 1 Satz 1: „Im Falle gleichzeitiger Anklage mehrerer beteiligter Personen (§ 12 StGB) oder einer Person wegen mehrerer Straftaten ist das Hauptverfahren vom selben Gericht gemeinsam zu führen.“
  * § 37 Abs 1 Satz 2: „Gleiches gilt, wenn mehrere Personen der Begehung strafbarer Handlungen verdächtig sind, die sonst in einem engen sachlichen Zusammenhang stehen.“
  * § 37 Abs 2 Satz 1: „Dabei ist unter Gerichten verschiedener Ordnung das höhere, unter Gerichten gleicher Ordnung jenes mit Sonderzuständigkeit für alle Verfahren zuständig, wobei das Gericht, das für einen unmittelbaren Täter zuständig ist, das Verfahren gegen Beteiligte (§ 12 StGB) an sich zieht.“
  * § 37 Abs 2 Satz 2: „Im Übrigen kommt das Verfahren im Falle mehrerer Straftaten dem Gericht zu, in dessen Zuständigkeit die frühere Straftat fällt.“
  * § 37 Abs 2 Satz 3: „Wenn jedoch für das Ermittlungsverfahren eine Staatsanwaltschaft bei einem Gericht zuständig war, in dessen Sprengel auch nur eine der angeklagten strafbaren Handlungen begangen worden sein soll, so ist dieses Gericht zuständig.“
  * § 37 Abs 2 Satz 4: „Im Fall eines vorläufigen Rücktritts von der Verfolgung ist Abs. 1 nicht anzuwenden.“
  * § 37 Abs 3: „Sofern zu dem Zeitpunkt, zu dem die Anklage rechtswirksam wird, ein Hauptverfahren gegen den Angeklagten oder an derselben strafbaren Handlung beteiligte Personen (§ 12 StGB) anhängig ist, sind die Verfahren zu verbinden; die Zuständigkeit des Gerichts bestimmt sich auch in diesem Fall nach den vorstehenden Absätzen mit der Maßgabe, dass das Verfahren im Fall des Abs. 2 zweiter Satz dem Gericht zukommt, bei dem die Anklage zuerst rechtswirksam geworden ist.“
  * § 37 Abs 4: „Das Gericht kann auf Antrag der Staatsanwaltschaft oder eines Angeklagten oder von Amts wegen unter den Voraussetzungen des § 27 StPO eine getrennte Führung der Verfahren anordnen; § 36 Abs. 4 gilt.“
* **§ 38 StPO:**
  * § 38 Satz 1: „Ein Gericht, das sich für unzuständig hält, hat bei ihm eingebrachte Anträge, Einsprüche und Beschwerden dem zuständigen zu überweisen; § 213 Abs. 6 bleibt unberührt.“
  * § 38 Satz 2: „Bei Gefahr im Verzug hat jedes Gericht innerhalb seiner sachlichen Zuständigkeit vor der Überweisung unaufschiebbare Entscheidungen zu treffen und unaufschiebbare Beweisaufnahmen durchzuführen.“
  * § 38 Satz 3: „Sofern auch das Gericht, dem überwiesen wird, seine Zuständigkeit bezweifelt, hat es die Entscheidung des gemeinsam übergeordneten Gerichts zu erwirken, gegen die ein Rechtsmittel nicht zusteht.“
* **§ 39 StPO:**
  * § 39 Abs 1 Satz 1: „Im Haupt- und Rechtsmittelverfahren kann das Oberlandesgericht von Amts wegen oder auf Antrag aus Gründen der öffentlichen Sicherheit oder aus anderen wichtigen Gründen eine Strafsache dem zuständigen Gericht abnehmen und innerhalb seines Sprengels einem anderen Gericht gleicher Ordnung delegieren.“
  * § 39 Abs 1 Satz 2: „Ein solcher wichtiger Grund liegt auch dann vor, wenn das Verfahren erster Instanz gegen einen Richter desselben oder eines unterstellten Gerichts oder gegen einen Staatsanwalt einer Staatsanwaltschaft oder gegen ein Organ der Sicherheitsbehörde oder Sicherheitsdienststelle, in deren Sprengel oder örtlichem Zuständigkeitsbereich sich das zuständige Gericht befindet, zu führen ist.“
  * § 39 Abs 1 Satz 3: „Über Delegierung an ein anderes Oberlandesgericht oder an ein Gericht im Sprengel eines anderen Oberlandesgerichts entscheidet der Oberste Gerichtshof.“
  * § 39 Abs 1a Satz 1: „Ein wichtiger Grund im Sinne des Abs. 1 liegt auch in Verfahren vor, die von der WKStA auf Grund der Bestimmungen der §§ 20a und 20b geführt werden, wenn die Führung des Hauptverfahrens vor den nach § 32a Gerichtsorganisationsgesetz eingerichteten besonderen Gerichtsabteilungen des Landesgerichts für Strafsachen Wien im Hinblick auf den Umfang des Verfahrens, den Haftort der Beschuldigten, den Aufenthalt von Zeugen, Sachverständigen und anderen Beweismitteln oder zur Vermeidung von Verzögerungen oder Verringerung von Kosten einer wirksamen und zügigen Führung des Hauptverfahrens in Wirtschafts- und Korruptionsstrafsachen zweckmäßig wäre.“
  * § 39 Abs 1a Satz 2: „In diesem Fall hat der Oberste Gerichtshof oder das Oberlandesgericht Wien auf Antrag des Angeklagten oder der WKStA das Verfahren dem zuständigen Gericht abzunehmen und seine Führung den erwähnten besonderen Gerichtsabteilungen des Landesgerichts für Strafsachen Wien zu übertragen, soweit deren Zuständigkeit nicht ohnedies nach § 36 Abs. 3 vorletzter Satz begründet wäre.“
  * § 39 Abs 2 Satz 1: „Ein Antrag auf Delegierung steht der Staatsanwaltschaft und dem Beschuldigten zu; das Gericht kann sie anregen.“
  * § 39 Abs 2 Satz 2: „Der Antrag ist bei dem Gericht einzubringen, das für das Verfahren zuständig ist, und hat eine Begründung zu enthalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 36: 17 Treffer, § 37: 36, § 38: 26, § 39: 36; die ersten zehn je Paragraph gelesen). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: § 36 RS0130479 (Eintritt des Vermögensschadens bei Überweisung: Auslegung des Betrugs, nicht der Zuständigkeit); § 37 RS0096876 (zu § 56 StPO in der früheren Fassung), RS0131309 (Bezugspunkt der Zuständigkeitsprüfung ist der Prozessgegenstand der Anklage: Eingabe `Anklagetat`, keine Rechenregel), RS0132460 (Beendigung eines von zwei konnexen Verfahren, Rechtsfolge auf die Zuständigkeit des verbleibenden Verfahrens; hier nicht gerechnet), RS0131445 (Subsumtionseinheiten, Bezugspunkt je Tatort), RS0133476 (Begehungsort bei § 37 Abs 2 dritter Satz; die Rechenregel ist die Eingabe `Kandidat.ermittlungsstaatsanwaltschaftImSprengel`); § 38 RS0125311 (Einzelrichter des Landesgerichts, § 485: nur mittelbar ein Kompetenzkonflikt), RS0133892 und RS0131974 (Strafvollzugsgesetz), RS0097073 (Tod des Angeklagten), RS0097172 (Zuständigkeitsstreit nach der alten Zählung des § 64); § 39 RS0053539, RS0097037, RS0059503 (alte Zählung §§ 62, 63, 72 bis 74a; heute §§ 39, 43 ff), RS0131757 (Zeugenwohnsitz im Sprengel steht einer Delegierung entgegen: nur für die Delegierung wegen der Zeugenvernehmung, keine allgemeine Rechenregel).

* **OGH RS0127231** (`ECLI:AT:OGH0002:2011:RS0127231`): »Für das Hauptverfahren ist gemäß § 36 Abs 3 erster Satz StPO primär jenes Gericht zuständig, in dessen Sprengel die Straftat ausgeführt wurde oder ausgeführt werden sollte. Der (geplante) Erfolgseintritt ist demgegenüber subsidiär.«
* **OGH RS0127317** (`ECLI:AT:OGH0002:2011:RS0127317`): »Ob zur Begründung der örtlichen Zuständigkeit die im zweiten Satz des § 36 Abs 3 StPO vorgesehene Erfolgsanknüpfung in Betracht kommt, hängt davon ab, ob die in Rede stehende strafbare Handlung ein Erfolgsdelikt ist, also den Eintritt einer von der Tathandlung zumindest gedanklich abtrennbaren Wirkung in der Außenwelt voraussetzt.«
* **OGH RS0130478** (`ECLI:AT:OGH0002:2015:RS0130478`): »Wenn sowohl der Ort, an dem die Straftat ausgeführt wurde oder ausgeführt werden sollte, als auch der Ort, an dem der Erfolg eingetreten ist oder eintreten hätte sollen, im Ausland liegen oder nicht festgestellt werden können, ist für die örtliche Zuständigkeit im Hauptverfahren der Ort maßgebend, an dem der Beschuldigte seinen Wohnsitz oder Aufenthalt zum Zeitpunkt der Einbringung der Anklage hat oder zuletzt hatte.«
* **OGH RS0130107** (`ECLI:AT:OGH0002:2015:RS0130107`): »Erstreckt sich die den gesetzlichen Tatbestand erfüllende Verhaltensweise über mehrere Orte, gibt jener den Ausschlag, an dem die die deliktische Handlung beendende Tätigkeit, also idR die letzte Ausführungshandlung, stattgefunden hat.«
* **OGH RS0142705** (`ECLI:AT:OGH0002:2025:RS0142705`): »Die Ausnahmebestimmung des § 36 Abs 4 zweiter Satzteil StPO, die bei einer Verfahrensausscheidung unter bestimmten Voraussetzungen die Zuständigkeitsverschiebung von einem höheren Gericht zu einem Bezirksgericht explizit vorsieht, bringt zum Ausdruck, dass eine aus der Verfahrensausscheidung resultierende Änderung der sachlichen Zuständigkeit rechtlich zulässig und vom Gesetzgeber (auch aus prozessökonomischen Überlegungen) intendiert ist. Mangels sachlicher Differenzierbarkeit kann - dem Telos der genannten Bestimmung folgend - nichts anderes für die Beurteilung, welcher Spruchkörper des örtlich zuständigen Gerichts einzuschreiten hat, gelten.«
* **OGH RS0127579** (`ECLI:AT:OGH0002:2012:RS0127579`): »Ein enger sachlicher Zusammenhang mehrerer Taten iSd § 37 Abs 1 StPO ist ua dann gegeben, wenn es in mehreren Verfahren auf dieselben Beweismittel, insbesonders auf die Aussagen derselben Zeugen oder jeweils des einen Angeklagten im Verfahren gegen den anderen ankommt. In diesem Sinn kann auch die falsche Beweisaussage einer Person in einer bestimmten Sache als konnex zu dieser Sache selbst anzusehen sein.«
* **OGH RS0127578** (`ECLI:AT:OGH0002:2012:RS0127578`): »Nicht gemäß § 37 Abs 1 StPO konnexe, jedoch dennoch gleichzeitig (iSv einmalig) angeklagte Taten mehrerer Personen haben nicht Gegenstand eines gemeinsam geführten Hauptverfahrens zu sein, vielmehr sind die Verfahren diesfalls zu trennen. Die örtliche Zuständigkeit richtet sich dann für jedes dieser Verfahren nach § 36 Abs 3 StPO, ohne dass die – eine Ausscheidung aus einem gesetzmäßig (§ 37 Abs 1 StPO) gemeinsam geführten Verfahren voraussetzende – Zuständigkeitsnorm des § 36 Abs 4 StPO greift.«
* **OGH RS0124935** (`ECLI:AT:OGH0002:2009:RS0124935`): »Aufbauend auf den Grundsätzen der Verfahrenskonzentration und des Vorrangs des Gerichts höherer Ordnung regelt § 37 Abs 2 StPO im zweiten und dritten Satz den Fall, dass für die gemeinsame Verfahrensführung mehrere untereinander gleichrangige Gerichte „höherer Ordnung“ in Frage kommen, und zwar dergestalt, dass das Verfahren dem Gericht zukommt, in dessen Zuständigkeit die frühere Straftat fällt (§ 37 Abs 2 zweiter Satz StPO). Von dieser Anknüpfung an die zeitliche Abfolge der Taten besteht eine der Verfahrensökonomie dienende Ausnahme für den Fall, dass für das Ermittlungsverfahren eine Staatsanwaltschaft bei einem Landesgericht zuständig war, in dessen Sprengel eine der angeklagten strafbaren Handlungen begangen worden sein soll (§ 37 Abs 2 dritter Satz StPO). Diese Bestimmung ändert nichts am Grundsatz des Vorrangs des Gerichts höherer Ordnung. § 37 Abs 2 dritter Satz StPO betrifft maW nur den zweiten, nicht aber den ersten Satz des § 37 Abs 2 StPO.«
* **OGH RS0133394** (`ECLI:AT:OGH0002:2020:RS0133394`): »Richtet sich die Zuständigkeit infolge Konnexität (§ 37 Abs 1 StPO) nach der höheren Ordnung eines Gerichts (§ 37 Abs 2 erster Satz StPO), sind für die Frage der örtlichen Zuständigkeitsbegründung nur jene strafbaren Handlungen in den Blick zu nehmen, die sachlich in die Zuständigkeit des höherrangigen Gerichts ressortieren.«
* **OGH RS0131997** (`ECLI:AT:OGH0002:2018:RS0131997`): »Bei der Beurteilung, welche die frühere Straftat ist, orientiert sich das Gericht ‑ ohne Bindung an Zeitangaben in der Anklage ‑ an der Aktenlage.«
* **OGH RS0128876** (`ECLI:AT:OGH0002:2013:RS0128876`): »Sofern zu dem Zeitpunkt, in dem die (zu einem weiteren Hauptverfahren führende) Anklage rechtswirksam wird, bereits ein Hauptverfahren gegen den Angeklagten anhängig ist, ist die Verbindung der Verfahren gemäß § 37 Abs 3 erster Teilsatz StPO zwingend. Allerdings darf zur Vermeidung von Verzögerungen eine Trennung der Verfahren verfügt werden, wobei dadurch die einmal durch Verbindung gesetzlich begründete Zuständigkeit unverändert bleibt. Allfälligen prozess- und gerichtsökonomischen Gesichtspunkten kann nur auf gesetzliche Weise durch den Personalsenat (Art 87 Abs 3 B-VG) Rechnung getragen werden.«
* **OGH RS0132157** (`ECLI:AT:OGH0002:2018:RS0132157`): »1. Die Verbindung zweier Hauptverfahren gemäß § 37 Abs 3 StPO setzt – auch im Verfahren vor dem Einzelrichter des Landesgerichts oder dem Bezirksgericht – die Rechtswirksamkeit (§ 4 Abs 2 StPO) beider Anklagen voraus. Im Fall des § 37 Abs 3 zweiter Halbsatz iVm Abs 2 zweiter Satz StPO zuständigkeitsbegründend zuvorgekommen ist jenes Gericht, bei dem die Anklage zuerst rechtswirksam wurde. 2. Im einzelrichterlichen Verfahren tritt die Rechtswirksamkeit der Anklage mit dem positiven Abschluss einer amtswegigen Vorprüfung des Strafantrags ein. Sie findet dort jedoch – anders als im kollegialgerichtlichen Verfahren – keinen beschlussförmigen Ausdruck, sondern zeigt sich erst im darauf folgenden Akt der Einleitung des Hauptverfahrens. 3. Die Einleitung des Hauptverfahrens (§ 4 Abs 2 StPO) geschieht im einzelrichterlichen Verfahren durch die Anordnung der Hauptverhandlung (§ 450 und § 485 Abs 1 Z 4 StPO). Unter dieser Anordnung wird (keineswegs nur das "Ausschreiben" einer Hauptverhandlung, sondern) jedes Verhalten des Gerichts verstanden, das die Bejahung der Prozessvoraussetzungen (den positiven Ausgang der amtswegigen Vorprüfung) unmissverständlich erkennen lässt. Dies trifft auf jede Entscheidung zu, deren Ergebnis keines nach (im landesgerichtlichen Verfahren:) § 485 Abs 1 Z 1 bis Z 3 StPO oder (im bezirksgerichtlichen Verfahren:) § 450 erster Satz StPO (beschlussförmiger Ausspruch sachlicher Unzuständigkeit), § 451 Abs 2 StPO (beschlussförmige Verfahrenseinstellung) oder § 38 StPO (Wahrnehmung eigener Unzuständigkeit nach § 36 Abs 3, Abs 5; § 37 Abs 1, Abs 2 StPO) ist, also jeder contrarius actus dazu. 4. Bei der amtswegigen Vorprüfung des Strafantrags (noch) außer Betracht zu bleiben hat die Anhängigkeit eines im Sinn des § 37 Abs 3 StPO konnexen Hauptverfahrens bei (irgend-)einem Gericht. Vielmehr hat sich die Vorprüfung – isoliert – auf jenes (Haupt-)Verfahren zu beziehen, das durch die Einbringung dieses (einen) Strafantrags begonnen hat.«
* **OGH RS0123444** (`ECLI:AT:OGH0002:2008:RS0123444`): »Eine Verbindung mehrerer Verfahren bei Gericht und eine zu diesem Zweck vorgenommene Abtretung sind gemäß § 37 Abs 3 StPO nur zulässig, wenn in allen hievon betroffenen Verfahren bereits eine rechtswirksame Anklage vorliegt. Die Abtretung eines Verfahrens zur Verbindung mit einem anderen bereits im Stadium der Hauptverhandlung befindlichen kann daher nur durch den zur Führung der Hauptverhandlung berufenen Richter, niemals aber durch die das Ermittlungsverfahren leitende Staatsanwaltschaft (vgl §§ 20 Abs 1, 25 Abs 1 und Abs 3, 36 Abs 1 StPO) erfolgen.«
* **OGH RS0123445** (`ECLI:AT:OGH0002:2008:RS0123445`): »Nur wenn beide Verfahren sich entweder im Stadium des Ermittlungs- oder des Hauptverfahrens befinden, kommt eine Abtretung des einen zur Verbindung mit dem anderen in Frage. Im Falle eines Zuständigkeitskonflikts ist in ersterem Fall (wenn die betreffenden Staatsanwaltschaften verschiedenen Oberstaatsanwaltschaften unterstehen) die Generalprokuratur zur Entscheidung berufen (§ 28 StPO), nur in letzterem hingegen gemäß § 38 letzter Satz StPO das gemeinsam übergeordnete Gericht, liegen die beteiligten Gerichte in verschiedenen Oberlandesgerichtssprengeln also der Oberste Gerichtshof.«
* **OGH RS0129801** (`ECLI:AT:OGH0002:2014:RS0129801`): »Bezweifelt der Einzelrichter des Bezirksgerichts seine örtliche Zuständigkeit, so hat er mangels einer § 485 Abs 1 Z 1 StPO vergleichbaren Vorschrift seine Zuständigkeit nicht mittels anfechtbarem Beschluss abzulehnen, sondern das Verfahren in jeder Lage an das seiner Ansicht nach örtlich zuständige Gericht zu überweisen.«
* **OGH RS0134063** (`ECLI:AT:OGH0002:2022:RS0134063`): »In einem Antrag auf Delegierung oder einer solchen Anregung (§ 39 Abs 2 erster Satz StPO) ist das Gericht zu nennen, an das delegiert werden soll.«
* **OGH RS0143700** (`ECLI:AT:OGH0002:2026:RS0143700`): »Die gesetzliche Anordnung, einen Antrag auf Delegierung zu begründen (§ 39 Abs 2 zweiter Satz StPO), schließt das Erfordernis ein, das Gericht zu nennen, an das delegiert werden soll.«
* **OGH RS0128937** (`ECLI:AT:OGH0002:2013:RS0128937`): »§ 39 Abs 1 StPO erlaubt Delegierung nur im Stadium des Haupt‑ oder Rechtsmittelverfahrens, nicht aber des Verfahrens über einen Antrag auf Wiederaufnahme.«
* **OGH RS0129146** (`ECLI:AT:OGH0002:2013:RS0129146`): »Der Wohnsitzwechsel der Angeklagten allein stellt keinen Delegierungsgrund dar (vgl 12 Ns 60/13i; 15 Ns 22/13y; 13 Ns 49/13d).«
* **OGH RS0127777** (`ECLI:AT:OGH0002:2012:RS0127777`): »Die Vermeidung „reisebedingter Unkosten“ und „reisebedingter Zeitversäumnis“ für den Angeklagten stellen keine hinreichend wichtigen Gründe im Sinn des § 39 Abs 1 StPO dar.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sonderzuständigkeiten bleiben unberührt‘ (§ 36 Abs 3 Satz 4):** Der Text sagt nicht, dass die Sonderzuständigkeit der Zuständigkeit nach Satz 1 bis 3 vorgeht; das Modell liest ‚unberührt‘ so, dass eine bestehende Sonderzuständigkeit gilt (`istOertlichZustaendig`).
* **‚es sei denn‘ (§ 36 Abs 4):** Das Modell liest die Ausnahme als Ausschluss: Scheidet ein Gericht mit Sonderzuständigkeit eine allgemeine Strafsache aus oder ein Landesgericht eine Bezirksgerichtssache, bleibt es nicht zuständig (`gerichtBleibtNachAusscheidung`).
* **Reihenfolge der Kriterien (§ 37 Abs 2 und 3):** Der Text nennt höhere Ordnung, Sonderzuständigkeit, unmittelbaren Täter, die ermittelnde Staatsanwaltschaft und die frühere Straftat in dieser Reihenfolge; das Modell liest sie als Rangfolge (`fuehrendeGerichte`; RS0124935 bestätigt, dass Satz 2 und 3 nur gleichrangige Gerichte höherer Ordnung betreffen).
* **‚Einer Person wegen mehrerer Straftaten‘ (§ 37 Abs 1 Satz 1):** Die mehreren Straftaten einer Person verbinden nur deren eigenes Verfahren, nicht die Verfahren anderer Personen ohne Zusammenhang; der Text sagt es mit ‚einer Person‘, und RS0127578 trennt nicht konnexe Taten mehrerer Personen. Das Modell führt die Fälle getrennt (`Verbindungsfall`: mehrere Straftaten einer Person, mehrere Beteiligte, mehrere Personen ohne Beteiligung; `gemeinsamesHauptverfahren`).
* **‚gleiche Ordnung‘ (§ 39 Abs 1):** Der Text nennt ‚Gericht gleicher Ordnung‘ ohne Definition; das Modell vergleicht die Stufe (Bezirksgericht, Landesgericht) und verlangt dasselbe Oberlandesgericht für die Delegierung durch das Oberlandesgericht (`delegierungMoeglich`).
* **‚vorletzter Satz‘ (§ 39 Abs 1a Satz 2):** Gemeint ist nach der Zählung des § 36 Abs 3 der dritte Satz (Sitz der anklagenden Staatsanwaltschaft; der vierte Satz ‚Sonderzuständigkeiten bleiben unberührt‘ ist der letzte).

## Befunde

* **Hauptverfahren (`ort_beispiele`, `ausfuehrungsort_primaer`):** Der Ausführungsort geht vor; ohne Ort im Inland gilt der Erfolgsort (nur bei Erfolgsdelikten), dann Wohnsitz oder Aufenthalt, dann Betretungsort, zuletzt der Sitz der anklagenden Staatsanwaltschaft.
* **Brücke zu § 25 (`hauptverfahren_wie_ermittlungsverfahren`):** Die Anknüpfung stimmt mit der der Staatsanwaltschaft im Ermittlungsverfahren überein; dort und hier führt derselbe Ort zur selben Nummer.
* **Zusammenhang (`fuehrende_gerichte_beispiele`, `fuehrendes_gericht_hoechste_ordnung`):** Die höhere Ordnung geht vor, dann die Sonderzuständigkeit, der unmittelbare Täter, die ermittelnde Staatsanwaltschaft und die frühere Straftat (bei Verbindung nach Abs 3 die zuerst rechtswirksame Anklage).
* **Delegierung (`delegierung_beispiele`, `delegierung_entscheider_beispiele`):** Der Oberste Gerichtshof entscheidet nur bei Delegierung in den Sprengel eines anderen Oberlandesgerichts, sonst das Oberlandesgericht; wichtige Gründe sind enger als bloße Bequemlichkeit (RS0129146, RS0127777).
* **Brücke zu § 32a (`abteilung_wien_nur_nach_uebertragung`):** Die Zuständigkeit der Wiener Gerichtsabteilung durch Übertragung besteht nur bei Antrag, Grund, einer in § 20a genannten Straftat und wenn nicht schon § 36 Abs 3 Satz 3 die Zuständigkeit begründet.

**Annahmen:** Gerichte sind durch Nummern ihres Sprengels gekennzeichnet (dieselbe Nummer für das Gericht und die Staatsanwaltschaft an seinem Sitz); Zeitpunkte sind Tageszahlen. Wo ein Gericht ‚zuständig sein kann‘, ist die Rechtsfolge ‚nicht geregelt‘, wenn nur eine Voraussetzung erfüllt ist (`vonWertungNotwendig`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-19-stpo-paket-02.md`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36 bis 39 StPO, OGH RS0127231, RS0130478, RS0124935, RS0128876, RS0123445, RS0129146 | `ort_beispiele`, `hauptverfahren_wie_ermittlungsverfahren`, `fuehrende_gerichte_beispiele`, `delegierung_beispiele`, `abteilung_wien_nur_nach_uebertragung`

namespace AustrianLawLean.StPO.OertlicheZustaendigkeit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.SachlicheZustaendigkeit
open AustrianLawLean.StPO.Rechtsmittelgerichte
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Die Nummern der Gerichte stimmen überein? (Wertung, damit der Ausgang `besteht` oder `ausgeschlossen` ist.) -/
def gleichesGericht (a b : Nat) : Wertung := Wertung.ofBool (decide (a = b))

/-! ## § 36 Abs 1, 2, 2a: Ermittlungsverfahren -/

/-- § 36 Abs 1: Im Ermittlungsverfahren obliegen gerichtliche Entscheidungen und Beweisaufnahmen dem Landesgericht, an dessen Sitz sich die Staatsanwaltschaft befindet, die das Verfahren führt;
    jedes andere Landesgericht ist es nicht.
    * @key p36/abs1 -/
def zustaendigImErmittlungsverfahren (landesgericht sitzFuehrendeStaatsanwaltschaft : Nat) : Ausgang :=
  vonWertungAusloesend (gleichesGericht landesgericht sitzFuehrendeStaatsanwaltschaft)

/-- § 36 Abs 2: Im Fall der Abtretung hat über offene Anträge, Einsprüche und Beschwerden das vor der Abtretung zuständige Gericht zu entscheiden (alle anderen sind es nicht). Für die anderen
    Arten des Wechsels gilt `gerichtBleibtFuerOffeneAntraege` aus Paket 1 (Konfliktentscheidung analog, Delegierung nicht).
    * @key p36/abs2 -/
def gerichtFuerOffeneAntraege (w : Wechsel) (altes gericht : Nat) : Ausgang :=
  match gerichtBleibtFuerOffeneAntraege w with
  | .besteht => vonWertungAusloesend (gleichesGericht gericht altes)
  | z => z

/-- § 36 Abs 2a: Für Anträge auf Anordnungen zur Ausforschung des Beschuldigten auf Verlangen des Opfers ist das Gericht zuständig, an dessen Sitz sich der Wohnsitz oder Aufenthalt des Opfers befindet
    (`orteDesOpfers`: die Gerichte, an deren Sitz Wohnsitz oder Aufenthalt liegen); ohne bekannten Ort sagt der Text nichts.
    * @key p36/abs2a -/
def ausforschungsgericht (orteDesOpfers : List Nat) (gericht : Nat) : Ausgang :=
  if orteDesOpfers.isEmpty then .nichtGeregelt else vonWertungAusloesend (Wertung.ofBool (decide (gericht ∈ orteDesOpfers)))

/-- Beispiele zu Abs 1, 2 und 2a: Abs 2a verdrängt Abs 1 (das Gericht am Sitz der Staatsanwaltschaft ist für die Ausforschungsanträge nicht zuständig, wenn das Opfer anderswo wohnt); bei der
    Abtretung bleibt das alte Gericht zuständig, bei der Delegierung nicht. -/
theorem ermittlungsgericht_beispiele :
    zustaendigImErmittlungsverfahren 3 3 = .besteht ∧ zustaendigImErmittlungsverfahren 4 3 = .ausgeschlossen ∧
    ausforschungsgericht [5] 5 = .besteht ∧ ausforschungsgericht [5] 3 = .ausgeschlossen ∧ ausforschungsgericht [] 3 = .nichtGeregelt ∧
    ausforschungsgericht [5, 6] 6 = .besteht ∧
    gerichtFuerOffeneAntraege .abtretung25a 1 1 = .besteht ∧ gerichtFuerOffeneAntraege .abtretung25a 1 2 = .ausgeschlossen ∧
    gerichtFuerOffeneAntraege .konfliktentscheidung28 1 1 = .besteht ∧ gerichtFuerOffeneAntraege .delegierung28 1 1 = .ausgeschlossen := by
  decide

/-! ## § 36 Abs 3 bis 5: Hauptverfahren -/

/-- Das örtlich zuständige Gericht im Hauptverfahren (Nummer) und der Anknüpfungsgrund (`none`: der Sitz der anklagenden Staatsanwaltschaft, Satz 3). -/
structure Hauptverfahrensort where
  gericht : Nat
  grund : Option Grund
  deriving DecidableEq, Repr

/-- RS0127317: Die Erfolgsanknüpfung kommt nur bei Erfolgsdelikten in Betracht; bei anderen Delikten gibt es keinen Erfolgsort. -/
def anknuepfungDerTat (erfolgsdelikt : Bool) (a : Anknuepfung) : Anknuepfung :=
  if erfolgsdelikt then a else { a with erfolgsort := .nichtFeststellbar }

/-- § 36 Abs 3 Satz 1 bis 3: Zuständig ist das Gericht, in dessen Sprengel die Straftat ausgeführt wurde oder werden sollte; liegt der Ort im Ausland oder ist er nicht feststellbar, der Ort des
    Erfolgs, dann Wohnsitz oder Aufenthalt des Beschuldigten (auch der letzte), dann der Betretungsort; kann auch dadurch keine Zuständigkeit bestimmt werden, das Gericht am Sitz der Staatsanwaltschaft,
    die Anklage einbringt. Die Ortsfolge ist dieselbe wie in § 25 Abs 1 und 2 (`ortNachAbs1`, `ortNachAbs2`). Für Wohnsitz oder Aufenthalt gilt der Zeitpunkt der Anklage (RS0130478).
    * @key p36/abs3/satz1
    * @key p36/abs3/satz2
    * @key p36/abs3/satz3 -/
def ortHauptverfahren (erfolgsdelikt : Bool) (a : Anknuepfung) (sitzAnklagendeStaatsanwaltschaft : Nat) : Hauptverfahrensort :=
  let a' := anknuepfungDerTat erfolgsdelikt a
  match ortNachAbs1 a' with
  | some (s, g) => ⟨s, some g⟩
  | none =>
    match ortNachAbs2 a' with
    | some (s, g) => ⟨s, some g⟩
    | none => ⟨sitzAnklagendeStaatsanwaltschaft, none⟩

/-- § 36 Abs 3 Satz 4: Sonderzuständigkeiten bleiben unberührt: Besteht eine (`sonderzustaendig`), ist dieses Gericht zuständig, sonst das nach Satz 1 bis 3 bestimmte. Jedes andere Gericht ist es nicht.
    * @key p36/abs3/satz4 -/
def istOertlichZustaendig (gericht : Nat) (o : Hauptverfahrensort) (sonderzustaendig : Option Nat) : Ausgang :=
  match sonderzustaendig with
  | some s => vonWertungAusloesend (gleichesGericht gericht s)
  | none => vonWertungAusloesend (gleichesGericht gericht o.gericht)

/-- Beispiele zu Abs 3 (Orte als Gerichtsnummern): Der Ausführungsort geht vor; im Ausland: der Erfolgsort (nur bei Erfolgsdelikten), dann Wohnsitz, dann Betretungsort, zuletzt der Sitz der
    anklagenden Staatsanwaltschaft; eine Sonderzuständigkeit geht vor. -/
theorem ort_beispiele :
    ortHauptverfahren true ⟨.imSprengel 1, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ 9 = ⟨1, some .ausfuehrungsort⟩ ∧
    ortHauptverfahren true ⟨.imAusland, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ 9 = ⟨2, some .erfolgsort⟩ ∧
    ortHauptverfahren false ⟨.imAusland, .imSprengel 2, .imSprengel 3, .imSprengel 4⟩ 9 = ⟨3, some .wohnsitzOderAufenthalt⟩ ∧
    ortHauptverfahren true ⟨.nichtFeststellbar, .imAusland, .nichtFeststellbar, .imSprengel 4⟩ 9 = ⟨4, some .betretungsort⟩ ∧
    ortHauptverfahren true ⟨.imAusland, .imAusland, .imAusland, .nichtFeststellbar⟩ 9 = ⟨9, none⟩ ∧
    istOertlichZustaendig 1 ⟨1, some .ausfuehrungsort⟩ none = .besteht ∧ istOertlichZustaendig 2 ⟨1, some .ausfuehrungsort⟩ none = .ausgeschlossen ∧
    istOertlichZustaendig 1 ⟨1, some .ausfuehrungsort⟩ (some 7) = .ausgeschlossen ∧ istOertlichZustaendig 7 ⟨1, some .ausfuehrungsort⟩ (some 7) = .besteht := by
  decide

/-- **RS0127231:** Der Ausführungsort geht jedem anderen Anknüpfungsort vor, gleich ob Erfolgsdelikt und wie die übrigen Orte liegen. -/
theorem ausfuehrungsort_primaer (e : Bool) (a : Anknuepfung) (s sitz : Nat) (h : a.ausfuehrungsort = .imSprengel s) :
    ortHauptverfahren e a sitz = ⟨s, some .ausfuehrungsort⟩ := by
  cases e <;> simp [ortHauptverfahren, anknuepfungDerTat, ortNachAbs1, h]

/-- **Brücke zu § 25 Abs 5 Satz 1:** Die Zuständigkeit der Staatsanwaltschaft für das Hauptverfahren richtet sich nach der des Gerichts: Wo die Anknüpfung nach § 36 Abs 3 Satz 1 und 2 einen Ort
    ergibt, bestimmt dieselbe Anknüpfung nach § 25 Abs 1 und 2 die Staatsanwaltschaft im Ermittlungsverfahren: gleiche Nummer, gleicher Grund (bei Erfolgsdelikten; Nummer des Gerichts = Nummer des
    Sprengels der Staatsanwaltschaft an seinem Sitz).
    * @key p25/abs5/satz1 -/
theorem hauptverfahren_wie_ermittlungsverfahren (a : Anknuepfung) (sitz : Nat) (inland : Bool) (h : (ortNachAbs1 a).isSome ∨ (ortNachAbs2 a).isSome) :
    (ermittlungszustaendigkeit a inland none).staatsanwaltschaft = some (ortHauptverfahren true a sitz).gericht ∧
    some (ermittlungszustaendigkeit a inland none).grund = (ortHauptverfahren true a sitz).grund := by
  simp only [ermittlungszustaendigkeit, ortHauptverfahren, anknuepfungDerTat, ite_true]
  rcases h1 : ortNachAbs1 a with _ | ⟨s, g⟩
  · rcases h2 : ortNachAbs2 a with _ | ⟨s, g⟩
    · simp [h1, h2] at h
    · simp
  · simp

/-- § 36 Abs 4: Ein Gericht bleibt auch dann für das Hauptverfahren örtlich zuständig, wenn es ein Verfahren gegen einen Angeklagten oder wegen einer Straftat ausscheidet, es sei denn, ein Gericht mit
    Sonderzuständigkeit scheidet ein Verfahren wegen einer allgemeinen strafbaren Handlung aus oder ein Landesgericht eine Strafsache, für die das Bezirksgericht zuständig ist. RS0142705: Die Ausscheidung
    kann auch die sachliche Zuständigkeit ändern; welcher Spruchkörper entscheidet, folgt dann aus dem ausgeschiedenen Verfahren (`SachlicheZustaendigkeit.zustaendigkeit`).
    * @key p36/abs4 -/
def gerichtBleibtNachAusscheidung (gerichtMitSonderzustaendigkeitScheidetAllgemeineStrafsacheAus : Bool) (gerichtIstLandesgericht : Bool)
    (ausgeschiedeneSacheGehoertZumBezirksgericht : Wertung) : Ausgang :=
  vonWertungAusloesend (Wertung.nicht (Wertung.oder (Wertung.ofBool gerichtMitSonderzustaendigkeitScheidetAllgemeineStrafsacheAus)
    (Wertung.und (Wertung.ofBool gerichtIstLandesgericht) ausgeschiedeneSacheGehoertZumBezirksgericht)))

/-- Der Ausgang als Wertung (für Eingaben, die selbst Ergebnis einer Zuständigkeitsprüfung sind): `besteht` ist ja, `offen` offen, alles andere nein. -/
def ausgangWertung (z : Ausgang) : Wertung :=
  match z with
  | .besteht => .ja
  | .offen => .offen
  | _ => .nein

/-- § 36 Abs 5 Satz 1: Befindet sich zum Zeitpunkt der Einbringung der Anklage ein Angeklagter in Untersuchungshaft und steht die Verhandlung dem Bezirksgericht zu (`bezirksgerichtssache`: Ergebnis
    von `SachlicheZustaendigkeit.zustaendigkeit .bezirksgericht`), ist das Bezirksgericht örtlich zuständig, an dessen Sitz sich die Staatsanwaltschaft befindet, die nach §§ 25 bis 28 für das
    Ermittlungsverfahren zuständig war; sonst gilt Abs 3. Satz 2 (spätere Freilassung ändert nichts) ist ohne Parameter: Maßgeblich ist allein der Zeitpunkt der Anklage.
    * @key p36/abs5/satz1
    * @key p36/abs5/satz2 -/
def bezirksgerichtBeiUntersuchungshaft (haftBeiAnklage : Bool) (bezirksgerichtssache : Ausgang) (bezirksgericht sitzFruehereStaatsanwaltschaft : Nat) : Ausgang :=
  match Wertung.und (Wertung.ofBool haftBeiAnklage) (ausgangWertung bezirksgerichtssache) with
  | .ja => vonWertungAusloesend (gleichesGericht bezirksgericht sitzFruehereStaatsanwaltschaft)
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Beispiele zu Abs 4 und 5: Ein Landesgericht, das eine Bezirksgerichtssache ausscheidet, bleibt nicht zuständig; ein Bezirksgericht schon; in Untersuchungshaft ist das Bezirksgericht am Sitz der früheren
    Staatsanwaltschaft zuständig, ohne Haft gilt Abs 3 (nicht geregelt hier); ist die Bezirksgerichtssache offen, ist es auch das Ergebnis. -/
theorem ausscheidung_haft_beispiele :
    gerichtBleibtNachAusscheidung false true .ja = .ausgeschlossen ∧ gerichtBleibtNachAusscheidung false false .ja = .besteht ∧
    gerichtBleibtNachAusscheidung true false .nein = .ausgeschlossen ∧ gerichtBleibtNachAusscheidung false true .nein = .besteht ∧
    gerichtBleibtNachAusscheidung false true .offen = .offen ∧
    bezirksgerichtBeiUntersuchungshaft true .besteht 3 3 = .besteht ∧ bezirksgerichtBeiUntersuchungshaft true .besteht 4 3 = .ausgeschlossen ∧
    bezirksgerichtBeiUntersuchungshaft false .besteht 3 3 = .nichtGeregelt ∧ bezirksgerichtBeiUntersuchungshaft true .ausgeschlossen 3 3 = .nichtGeregelt ∧
    bezirksgerichtBeiUntersuchungshaft true .offen 3 3 = .offen := by
  decide

/-- Brücke zu `SachlicheZustaendigkeit`: Eine Tat mit einem Jahr Höchstmaß ist eine Bezirksgerichtssache; mit Untersuchungshaft bei der Anklage ist das Bezirksgericht am Sitz der früheren
    Staatsanwaltschaft zuständig. -/
theorem bruecke_haft_bezirksgericht :
    bezirksgerichtBeiUntersuchungshaft true (zustaendigkeit .bezirksgericht (muster (.freiheitsstrafeMonate 0 12))) 3 3 = .besteht ∧
    bezirksgerichtBeiUntersuchungshaft true (zustaendigkeit .bezirksgericht (muster (.freiheitsstrafeMonate 0 13))) 3 3 = .nichtGeregelt := by
  decide

/-! ## § 37: Zusammenhang -/

/-- RS0127579: Ein enger sachlicher Zusammenhang liegt unter anderem dann vor, wenn es in mehreren Verfahren auf dieselben Beweismittel ankommt; sonst offen (der Rechtssatz sagt ‚unter anderem‘). -/
def engerZusammenhang (gleicheBeweismittel : Bool) : Wertung := if gleicheBeweismittel then .ja else .offen

/-- Welche Verfahren gemeinsam geführt werden sollen (§ 37 Abs 1): Die Fälle des Satzes 1 betreffen entweder mehrere beteiligte Personen oder die mehreren Straftaten *einer* Person; Satz 2 betrifft mehrere Personen,
    die nicht als Beteiligte angeklagt sind. Die Fälle sind getrennt, damit die Straftaten einer Person nicht die Verbindung mit anderen Personen herbeiführen, deren Taten nicht zusammenhängen. -/
inductive Verbindungsfall where
  /-- Satz 1, zweiter Fall: Eine Person ist wegen mehrerer Straftaten angeklagt (nur deren Verfahren). -/
  | mehrereStraftatenEinerPerson
  /-- Satz 1, erster Fall: Mehrere beteiligte Personen (§ 12 StGB) sind angeklagt. -/
  | mehrereBeteiligte
  /-- Satz 2: Mehrere Personen sind verdächtig, die nicht als Beteiligte gelten; sie kommen nur bei engem sachlichem Zusammenhang gemeinsam vor Gericht. -/
  | mehrerePersonenOhneBeteiligung
  deriving DecidableEq, Repr

/-- § 37 Abs 1 und Abs 2 Satz 4: Bei gleichzeitiger Anklage mehrerer beteiligter Personen oder einer Person wegen mehrerer Straftaten ist das Hauptverfahren gemeinsam zu führen (`Verbindungsfall`: Satz 1), ebenso
    bei mehreren Personen mit engem sachlichem Zusammenhang (Satz 2); sind die Taten mehrerer Personen nicht konnex, ist zu trennen (ausgeschlossen, RS0127578); bei vorläufigem Rücktritt von der Verfolgung gilt
    Abs 1 nicht. Die mehreren Straftaten einer Person verbinden nicht mit den Verfahren anderer Personen; für diese gilt `mehrerePersonenOhneBeteiligung`.
    * @key p37/abs1/satz1
    * @key p37/abs1/satz2
    * @key p37/abs2/satz4 -/
def gemeinsamesHauptverfahren (gleichzeitigAngeklagt : Bool) (fall : Verbindungsfall) (engerSachlicherZusammenhang : Wertung) (vorlaeufigerRuecktritt : Bool) : Ausgang :=
  if vorlaeufigerRuecktritt || !gleichzeitigAngeklagt then .nichtGeregelt
  else
    match fall with
    | .mehrereStraftatenEinerPerson | .mehrereBeteiligte => .besteht
    | .mehrerePersonenOhneBeteiligung => vonWertungAusloesend engerSachlicherZusammenhang

/-- Ein Gericht, das für die gemeinsame Führung in Frage kommt, mit den Angaben, die § 37 Abs 2 und 3 verwenden. -/
structure Kandidat where
  /-- Nummer des Gerichts. -/
  gericht : Nat
  /-- Ordnung des Gerichts (höher ist höher; Bezirksgericht niedriger als Landesgericht). -/
  ordnung : Nat
  /-- Hat das Gericht Sonderzuständigkeit für das Verfahren? -/
  sonderzustaendig : Bool
  /-- Ist das Gericht für den unmittelbaren Täter zuständig? -/
  fuerUnmittelbarenTaeter : Bool
  /-- War für das Ermittlungsverfahren eine Staatsanwaltschaft bei diesem Gericht zuständig, in dessen Sprengel auch nur eine der angeklagten Straftaten begangen worden sein soll (Satz 3)? -/
  ermittlungsstaatsanwaltschaftImSprengel : Bool
  /-- Zeitpunkt (Tageszahl) der frühesten Straftat, die sachlich in die Zuständigkeit dieses Gerichts fällt (RS0133394; nach der Aktenlage, RS0131997). -/
  fruehesteStraftat : Nat
  /-- Zeitpunkt (Tageszahl), zu dem die Anklage bei diesem Gericht rechtswirksam wurde (Abs 3). -/
  anklageRechtswirksam : Nat
  deriving DecidableEq, Repr

/-- Die Gerichte mit der höchsten Ordnung. -/
def hoechsteOrdnung (ks : List Kandidat) : List Kandidat :=
  ks.filter (fun k => ks.all (fun j => decide (j.ordnung ≤ k.ordnung)))

/-- Bevorzugt die, die die Bedingung erfüllen; erfüllt keiner sie, bleibt es bei allen. -/
def bevorzuge (p : Kandidat → Bool) (ks : List Kandidat) : List Kandidat :=
  if ks.any p then ks.filter p else ks

/-- Die mit dem kleinsten Schlüssel (frühester Zeitpunkt). -/
def fruehesteNach (schluessel : Kandidat → Nat) (ks : List Kandidat) : List Kandidat :=
  ks.filter (fun k => ks.all (fun j => decide (schluessel k ≤ schluessel j)))

/-- § 37 Abs 2 Satz 1 bis 3, Abs 3: Welche Gerichte kommen für die gemeinsame Führung in Betracht? Zuerst das Gericht höherer Ordnung, unter gleicher Ordnung jenes mit Sonderzuständigkeit, bei Beteiligten das
    für den unmittelbaren Täter zuständige; im Übrigen entscheidet die Staatsanwaltschaft bei einem Gericht, in dessen Sprengel eine der Straftaten begangen worden sein soll (Satz 3), und zuletzt die
    frühere Straftat (Satz 2), bei Verbindung nach Abs 3 stattdessen die zuerst rechtswirksame Anklage. Bleibt mehr als ein Gericht übrig, ist die Entscheidung offen.
    * @key p37/abs2/satz1
    * @key p37/abs2/satz2
    * @key p37/abs2/satz3 -/
def fuehrendeGerichte (beteiligte verbindungNachAbs3 : Bool) (ks : List Kandidat) : List Nat :=
  let k1 := hoechsteOrdnung ks
  let k2 := bevorzuge (fun k => k.sonderzustaendig) k1
  let k3 := if beteiligte then bevorzuge (fun k => k.fuerUnmittelbarenTaeter) k2 else k2
  let k4 := bevorzuge (fun k => k.ermittlungsstaatsanwaltschaftImSprengel) k3
  let k5 := fruehesteNach (if verbindungNachAbs3 then (fun k : Kandidat => k.anklageRechtswirksam) else (fun k : Kandidat => k.fruehesteStraftat)) k4
  k5.map (fun k => k.gericht)

/-- Führt dieses Gericht das gemeinsame Hauptverfahren? Ja, wenn es das einzige in Betracht kommende ist; offen, wenn es zu mehreren gehört; sonst ausgeschlossen. -/
def fuehrtGemeinsamesVerfahren (gericht : Nat) (beteiligte verbindungNachAbs3 : Bool) (ks : List Kandidat) : Ausgang :=
  let r := fuehrendeGerichte beteiligte verbindungNachAbs3 ks
  if gericht ∈ r then (if r.length = 1 then .besteht else .offen) else .ausgeschlossen

/-- Beispiele zu Abs 2 und 3: höhere Ordnung vor Sonderzuständigkeit; gleiche Ordnung: Sonderzuständigkeit, dann Staatsanwaltschaft im Sprengel, dann die frühere Straftat; bei Verbindung nach Abs 3 die
    zuerst rechtswirksame Anklage. -/
theorem fuehrende_gerichte_beispiele :
    let bg : Kandidat := ⟨1, 0, true, false, false, 5, 5⟩
    let lg1 : Kandidat := ⟨2, 1, false, false, false, 7, 9⟩
    let lg2 : Kandidat := ⟨3, 1, false, false, false, 4, 8⟩
    let lg3 : Kandidat := ⟨4, 1, true, false, false, 9, 3⟩
    let lg4 : Kandidat := ⟨5, 1, false, false, true, 9, 3⟩
    fuehrendeGerichte false false [bg, lg1] = [2] ∧
    fuehrendeGerichte false false [lg1, lg2] = [3] ∧ fuehrendeGerichte false true [lg1, lg2] = [3] ∧
    fuehrendeGerichte false false [lg1, lg3] = [4] ∧ fuehrendeGerichte false false [lg2, lg4] = [5] ∧
    fuehrendeGerichte false false [{ lg1 with fruehesteStraftat := 4 }, lg2] = [2, 3] ∧
    fuehrendeGerichte false true [lg1, { lg2 with anklageRechtswirksam := 10 }] = [2] ∧
    fuehrtGemeinsamesVerfahren 3 false false [lg1, lg2] = .besteht ∧ fuehrtGemeinsamesVerfahren 2 false false [lg1, lg2] = .ausgeschlossen ∧
    fuehrtGemeinsamesVerfahren 2 false false [{ lg1 with fruehesteStraftat := 4 }, lg2] = .offen := by
  decide

/-- Ein bevorzugtes Gericht stammt aus der Liste. -/
theorem bevorzuge_mem (p : Kandidat → Bool) (ks : List Kandidat) (k : Kandidat) (h : k ∈ bevorzuge p ks) : k ∈ ks := by
  unfold bevorzuge at h
  split at h <;> simp_all [List.mem_filter]

/-- Ein Gericht mit frühestem Schlüssel stammt aus der Liste. -/
theorem fruehesteNach_mem (f : Kandidat → Nat) (ks : List Kandidat) (k : Kandidat) (h : k ∈ fruehesteNach f ks) : k ∈ ks := by
  unfold fruehesteNach at h
  simp [List.mem_filter] at h
  exact h.1

/-- **Satz (höchste Ordnung geht vor):** Jedes in Betracht kommende Gericht gehört zur höchsten Ordnung unter den Kandidaten: Kein Kandidat hat eine höhere Ordnung. -/
theorem fuehrendes_gericht_hoechste_ordnung (beteiligte v : Bool) (ks : List Kandidat) (g : Nat) (h : g ∈ fuehrendeGerichte beteiligte v ks) :
    ∃ k ∈ ks, k.gericht = g ∧ ∀ j ∈ ks, j.ordnung ≤ k.ordnung := by
  unfold fuehrendeGerichte at h
  simp only [List.mem_map] at h
  obtain ⟨k, hk, rfl⟩ := h
  have h5 := fruehesteNach_mem _ _ _ hk
  have h4 : k ∈ bevorzuge (fun k => k.ermittlungsstaatsanwaltschaftImSprengel) (if beteiligte then bevorzuge (fun k => k.fuerUnmittelbarenTaeter) (bevorzuge (fun k => k.sonderzustaendig) (hoechsteOrdnung ks)) else bevorzuge (fun k => k.sonderzustaendig) (hoechsteOrdnung ks)) := h5
  have h3 := bevorzuge_mem _ _ _ h4
  have h2 : k ∈ bevorzuge (fun k => k.sonderzustaendig) (hoechsteOrdnung ks) := by
    split at h3
    · exact bevorzuge_mem _ _ _ h3
    · exact h3
  have h1 := bevorzuge_mem _ _ _ h2
  refine ⟨k, ?_, rfl, ?_⟩
  · unfold hoechsteOrdnung at h1
    exact (List.mem_filter.mp h1).1
  · intro j hj
    unfold hoechsteOrdnung at h1
    have := (List.mem_filter.mp h1).2
    simp only [List.all_eq_true, decide_eq_true_eq] at this
    exact this j hj

/-- § 37 Abs 3: Ist zum Zeitpunkt, zu dem die Anklage rechtswirksam wird, ein Hauptverfahren gegen den Angeklagten oder an derselben Tat Beteiligte anhängig, sind die Verfahren zu verbinden (zwingend,
    RS0128876). Voraussetzung ist, dass in allen betroffenen Verfahren schon eine rechtswirksame Anklage vorliegt (RS0123444, RS0132157); sonst ist die Verbindung ausgeschlossen.
    * @key p37/abs3 -/
def verbindungNachAbs3 (hauptverfahrenAnhaengig beideAnklagenRechtswirksam : Bool) : Ausgang :=
  if !beideAnklagenRechtswirksam then .ausgeschlossen else vonWertungHinreichend (Wertung.ofBool hauptverfahrenAnhaengig)

/-- Wer eine Anregung oder einen Antrag stellen kann. -/
inductive Antragsteller where
  | staatsanwaltschaft
  | beschuldigter
  | gericht
  | andere
  deriving DecidableEq, Repr

/-- § 37 Abs 4: Das Gericht kann auf Antrag der Staatsanwaltschaft oder eines Angeklagten oder von Amts wegen unter den Voraussetzungen des § 27 eine getrennte Führung anordnen; § 36 Abs 4 gilt (die
    Zuständigkeit bleibt, `gerichtBleibtNachAusscheidung`). Von anderen Personen angeregt kann das Gericht es nach dem Text nicht (nicht geregelt).
    * @key p37/abs4 -/
def trennungHauptverfahren (anlass : Antragsteller) : Ausgang :=
  match anlass with
  | .staatsanwaltschaft | .beschuldigter | .gericht => .besteht
  | .andere => .nichtGeregelt

/-- Beispiele zu den Verbindungs- und Trennungsregeln: Beteiligte werden gemeinsam geführt, nicht konnexe Taten mehrerer Personen getrennt; Verbindung ohne rechtswirksame Anklage ausgeschlossen; Trennung
    durch das Gericht, wo die Staatsanwaltschaft sie im Ermittlungsverfahren hat (`trennungAnordnen`). -/
theorem verbindung_trennung_beispiele :
    gemeinsamesHauptverfahren true .mehrereBeteiligte .nein false = .besteht ∧ gemeinsamesHauptverfahren true .mehrereStraftatenEinerPerson .nein false = .besteht ∧
    gemeinsamesHauptverfahren true .mehrerePersonenOhneBeteiligung .ja false = .besteht ∧ gemeinsamesHauptverfahren true .mehrerePersonenOhneBeteiligung .nein false = .ausgeschlossen ∧
    gemeinsamesHauptverfahren true .mehrerePersonenOhneBeteiligung .offen false = .offen ∧ gemeinsamesHauptverfahren true .mehrereBeteiligte .nein true = .nichtGeregelt ∧
    gemeinsamesHauptverfahren false .mehrereBeteiligte .nein false = .nichtGeregelt ∧ engerZusammenhang true = .ja ∧ engerZusammenhang false = .offen ∧
    verbindungNachAbs3 true true = .besteht ∧ verbindungNachAbs3 true false = .ausgeschlossen ∧ verbindungNachAbs3 false true = .nichtGeregelt ∧
    trennungHauptverfahren .staatsanwaltschaft = .besteht ∧ trennungHauptverfahren .gericht = .besteht ∧ trennungHauptverfahren .andere = .nichtGeregelt ∧
    trennungAnordnen .gericht = .nichtGeregelt := by
  decide

/-! ## § 38: Überweisung und Kompetenzkonflikt -/

/-- § 38 Satz 1: Ein Gericht, das sich für unzuständig hält, hat bei ihm eingebrachte Anträge, Einsprüche und Beschwerden dem zuständigen zu überweisen (`§ 213 Abs 6` bleibt unberührt: Verweis auf das
    Hauptverfahren, späteres Paket).
    * @key p38/t1/satz1 -/
def ueberweisungspflicht (haeltSichFuerUnzustaendig : Bool) : Ausgang := hinreichend haeltSichFuerUnzustaendig

/-- RS0129801: Mangels einer § 485 Abs 1 Z 1 vergleichbaren Vorschrift darf der Einzelrichter des Bezirksgerichts seine örtliche Zuständigkeit nicht mittels anfechtbarem Beschluss ablehnen (ausgeschlossen);
    gibt es eine solche Vorschrift, sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 38 Satz 1. -/
def ablehnungDurchBeschluss (vergleichbareVorschriftWie485 : Bool) : Ausgang := vonWertungNotwendig (Wertung.ofBool vergleichbareVorschriftWie485)

/-- § 38 Satz 2: Bei Gefahr im Verzug hat jedes Gericht innerhalb seiner sachlichen Zuständigkeit vor der Überweisung unaufschiebbare Entscheidungen zu treffen und unaufschiebbare Beweisaufnahmen
    durchzuführen.
    * @key p38/t1/satz2 -/
def unaufschiebbarVorUeberweisung (gefahrImVerzug innerhalbSachlicherZustaendigkeit : Bool) : Ausgang := hinreichend (gefahrImVerzug && innerhalbSachlicherZustaendigkeit)

/-- § 38 Satz 3: Bezweifelt auch das Gericht, dem überwiesen wird, seine Zuständigkeit, hat es die Entscheidung des gemeinsam übergeordneten Gerichts zu erwirken (`gemeinsamUebergeordnet`: Landesgericht,
    Oberlandesgericht oder Oberster Gerichtshof). `none`: kein Kompetenzkonflikt.
    * @key p38/t1/satz3 -/
def kompetenzkonflikt (ueberweisungsgerichtBezweifelt : Bool) (ueberweisendes ueberweisungsziel : Gerichtssitz) : Option Gerichtsstufe :=
  if ueberweisungsgerichtBezweifelt then some (gemeinsamUebergeordnet ueberweisendes ueberweisungsziel) else none

/-- § 38 Satz 3 letzter Teil: Gegen die Entscheidung des gemeinsam übergeordneten Gerichts steht ein Rechtsmittel nicht zu; für andere Entscheidungen sagt der Text nichts. -/
def rechtsmittelGegenKonfliktentscheidung (istEntscheidungDesGemeinsamUebergeordnetenGerichts : Bool) : Ausgang :=
  if istEntscheidungDesGemeinsamUebergeordnetenGerichts then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 38: Die Überweisung ist Pflicht bei Unzuständigkeit; bei Gefahr im Verzug sind unaufschiebbare Maßnahmen zu treffen, aber nur innerhalb der sachlichen Zuständigkeit; der Konflikt zweier
    Gerichte desselben Oberlandesgerichts geht an das Oberlandesgericht, verschiedener an den Obersten Gerichtshof; ein Rechtsmittel ist ausgeschlossen. -/
theorem ueberweisung_beispiele :
    ueberweisungspflicht true = .besteht ∧ ueberweisungspflicht false = .nichtGeregelt ∧
    ablehnungDurchBeschluss false = .ausgeschlossen ∧ ablehnungDurchBeschluss true = .nichtGeregelt ∧
    unaufschiebbarVorUeberweisung true true = .besteht ∧ unaufschiebbarVorUeberweisung true false = .nichtGeregelt ∧
    kompetenzkonflikt true ⟨.landesgericht, 1, .wien⟩ ⟨.landesgericht, 2, .wien⟩ = some .oberlandesgericht ∧
    kompetenzkonflikt true ⟨.landesgericht, 1, .wien⟩ ⟨.landesgericht, 5, .graz⟩ = some .obersterGerichtshof ∧
    kompetenzkonflikt false ⟨.landesgericht, 1, .wien⟩ ⟨.landesgericht, 5, .graz⟩ = none ∧
    rechtsmittelGegenKonfliktentscheidung true = .ausgeschlossen ∧ rechtsmittelGegenKonfliktentscheidung false = .nichtGeregelt := by
  decide

/-! ## § 39: Delegierung -/

/-- Der Grund, aus dem ein Antrag auf Delegierung gestützt wird. -/
inductive Delegierungsgrund where
  /-- Gründe der öffentlichen Sicherheit (Abs 1 Satz 1). -/
  | oeffentlicheSicherheit
  /-- Das Verfahren erster Instanz ist zu führen gegen einen Richter desselben oder eines unterstellten Gerichts, einen Staatsanwalt der Staatsanwaltschaft oder ein Organ der Sicherheitsbehörde, in deren Sprengel
      das zuständige Gericht liegt (Abs 1 Satz 2; die Bedingung ist hier erfüllt, wenn die Angabe `zutreffend` ist). -/
  | verfahrenGegenRichterStaatsanwaltOrgan (zutreffend : Bool)
  /-- Verfahren der WKStA nach §§ 20a und 20b, bei denen die Führung vor den Wiener Gerichtsabteilungen zweckmäßig wäre (Abs 1a Satz 1). -/
  | wirtschaftsstrafsacheWien (wkstaVerfahren : Bool) (zweckmaessig : Wertung)
  /-- Der Wohnsitzwechsel des Angeklagten allein (RS0129146). -/
  | wohnsitzwechselAllein
  /-- Die Vermeidung reisebedingter Kosten und Zeitversäumnis des Angeklagten (RS0127777). -/
  | reisebedingteNachteile
  /-- Ein anderer Grund; ob er wichtig ist, ist die Wertung. -/
  | sonstiger (wichtig : Wertung)

/-- Ist der Grund ein wichtiger Grund im Sinn des § 39 Abs 1? Gründe der öffentlichen Sicherheit und die Fälle des Satzes 2 sind es (‚liegt auch dann vor‘ ist hinreichend); Abs 1a Satz 1 ebenfalls, wenn
    die Voraussetzungen vorliegen; ein Wohnsitzwechsel allein und reisebedingte Nachteile sind es nicht (RS0129146, RS0127777); bei sonstigen Gründen entscheidet die Wertung.
    * @key p39/abs1/satz2
    * @key p39/abs1a/satz1 -/
def Delegierungsgrund.wichtig : Delegierungsgrund → Wertung
  | .oeffentlicheSicherheit => .ja
  | .verfahrenGegenRichterStaatsanwaltOrgan z => Wertung.ofBool z
  | .wirtschaftsstrafsacheWien w z => Wertung.und (Wertung.ofBool w) z
  | .wohnsitzwechselAllein => .nein
  | .reisebedingteNachteile => .nein
  | .sonstiger w => w

/-- § 39 Abs 1 Satz 1: Im Haupt- und Rechtsmittelverfahren (nicht im Verfahren über einen Wiederaufnahmeantrag, RS0128937) kann das Oberlandesgericht von Amts wegen oder auf Antrag aus Gründen der
    öffentlichen Sicherheit oder aus anderen wichtigen Gründen eine Strafsache dem zuständigen Gericht abnehmen und einem anderen Gericht gleicher Ordnung delegieren. Es sind notwendige Bedingungen (‚kann‘:
    das Gericht hat Ermessen, `nichtGeregelt`, wenn alle erfüllt sind): Abschnitt, wichtiger Grund, gleiche Ordnung, anderes Gericht.
    * @key p39/abs1/satz1 -/
def delegierungMoeglich (ab : Verfahrensabschnitt) (wiederaufnahmeverfahren : Bool) (grund : Delegierungsgrund) (von nach : Gerichtssitz) : Ausgang :=
  vonWertungNotwendig
    (Wertung.und (Wertung.ofBool (decide (ab ≠ .ermittlungsverfahren) && !wiederaufnahmeverfahren))
      (Wertung.und (Wertung.ofBool (decide (von.stufe = nach.stufe && von ≠ nach))) grund.wichtig))

/-- § 39 Abs 1 Satz 1 und 3: Über die Delegierung innerhalb des Sprengels entscheidet das Oberlandesgericht; über Delegierung an ein anderes Oberlandesgericht oder an ein Gericht im Sprengel eines anderen
    Oberlandesgerichts der Oberste Gerichtshof (RS0124938).
    * @key p39/abs1/satz3 -/
def delegierungEntscheider (von nach : Gerichtssitz) : Gerichtsstufe :=
  if von.oberlandesgericht = nach.oberlandesgericht then .oberlandesgericht else .obersterGerichtshof

/-- Beispiele zur Delegierung: im Hauptverfahren aus wichtigem Grund möglich (Ermessen), im Ermittlungsverfahren und im Wiederaufnahmeverfahren nicht; Wohnsitzwechsel und Reisekosten sind keine
    wichtigen Gründe; der Oberste Gerichtshof entscheidet bei Delegierung in einen anderen Oberlandesgerichtssprengel. -/
theorem delegierung_beispiele :
    delegierungMoeglich .hauptverfahren false .oeffentlicheSicherheit ⟨.landesgericht, 1, .wien⟩ ⟨.landesgericht, 2, .wien⟩ = .nichtGeregelt ∧
    delegierungMoeglich .ermittlungsverfahren false .oeffentlicheSicherheit ⟨.landesgericht, 1, .wien⟩ ⟨.landesgericht, 2, .wien⟩ = .ausgeschlossen ∧
    delegierungMoeglich .rechtsmittelverfahren true .oeffentlicheSicherheit ⟨.landesgericht, 1, .wien⟩ ⟨.landesgericht, 2, .wien⟩ = .ausgeschlossen ∧
    delegierungMoeglich .hauptverfahren false .wohnsitzwechselAllein ⟨.landesgericht, 1, .wien⟩ ⟨.landesgericht, 2, .wien⟩ = .ausgeschlossen ∧
    delegierungMoeglich .hauptverfahren false .reisebedingteNachteile ⟨.landesgericht, 1, .wien⟩ ⟨.landesgericht, 2, .wien⟩ = .ausgeschlossen ∧
    delegierungMoeglich .hauptverfahren false .oeffentlicheSicherheit ⟨.landesgericht, 1, .wien⟩ ⟨.bezirksgericht, 2, .wien⟩ = .ausgeschlossen ∧
    delegierungMoeglich .hauptverfahren false .oeffentlicheSicherheit ⟨.landesgericht, 1, .wien⟩ ⟨.landesgericht, 1, .wien⟩ = .ausgeschlossen ∧
    delegierungMoeglich .hauptverfahren false (.sonstiger .offen) ⟨.landesgericht, 1, .wien⟩ ⟨.landesgericht, 2, .wien⟩ = .offen ∧
    delegierungMoeglich .hauptverfahren false (.verfahrenGegenRichterStaatsanwaltOrgan true) ⟨.bezirksgericht, 1, .wien⟩ ⟨.bezirksgericht, 2, .wien⟩ = .nichtGeregelt ∧
    delegierungEntscheider ⟨.landesgericht, 1, .wien⟩ ⟨.landesgericht, 2, .wien⟩ = .oberlandesgericht ∧
    delegierungEntscheider ⟨.landesgericht, 1, .wien⟩ ⟨.landesgericht, 5, .graz⟩ = .obersterGerichtshof := by
  decide

/-- § 39 Abs 1a Satz 2: Auf Antrag des Angeklagten oder der WKStA hat der Oberste Gerichtshof oder das Oberlandesgericht Wien das Verfahren dem zuständigen Gericht abzunehmen und den besonderen
    Gerichtsabteilungen des Landesgerichts für Strafsachen Wien zu übertragen, soweit deren Zuständigkeit nicht ohnedies nach § 36 Abs 3 vorletzter Satz (Sitz der anklagenden Staatsanwaltschaft) begründet
    wäre; dann entfällt die Übertragung (ausgeschlossen). `grund`: ob die Voraussetzungen des Satzes 1 vorliegen (`Delegierungsgrund.wichtig`).
    * @key p39/abs1a/satz2 -/
def uebertragungAnWienerAbteilung (antragVonAngeklagtemOderWksta : Bool) (grund : Wertung) (zustaendigkeitSchonNachAbs3Satz3 : Bool) : Ausgang :=
  if zustaendigkeitSchonNachAbs3Satz3 then .ausgeschlossen
  else vonWertungHinreichend (Wertung.und (Wertung.ofBool antragVonAngeklagtemOderWksta) grund)

/-- Wer über die Übertragung an die Wiener Abteilung entscheidet: das Oberlandesgericht Wien, wenn das zuständige Gericht in dessen Sprengel liegt, sonst der Oberste Gerichtshof. -/
def uebertragungEntscheider (zustaendigesGericht : Gerichtssitz) : Gerichtsstufe :=
  if zustaendigesGericht.oberlandesgericht = .wien then .oberlandesgericht else .obersterGerichtshof

/-- **Brücke zu § 32a Abs 1:** Die Zuständigkeit der besonderen Gerichtsabteilung für die in § 20a genannten Straftaten durch Übertragung nach § 39 Abs 1a Satz 2: Die Übertragung (`uebertragungAnWienerAbteilung`) ist die
    Delegierung, von der § 32a Abs 1 spricht (`SachlicheZustaendigkeit.gerichtsabteilungWien`); das Ergebnis ist `ausgeschlossen`, wenn nicht übertragen wird, `offen`, wenn die Übertragung offen ist (Delegierungsgrund offen) und die Abteilung sonst zuständig wäre, und sonst das der Straftatenfrage des § 20a. -/
def abteilungWienDurchUebertragung (antragVonAngeklagtemOderWksta : Bool) (grund : Wertung) (zustaendigkeitSchonNachAbs3Satz3 : Bool) (genannt20a : Ausgang) : Ausgang :=
  match uebertragungAnWienerAbteilung antragVonAngeklagtemOderWksta grund zustaendigkeitSchonNachAbs3Satz3 with
  | .besteht => gerichtsabteilungWien genannt20a true
  | .offen =>
    match gerichtsabteilungWien genannt20a true with
    | .besteht | .offen => .offen
    | a => a
  | _ => gerichtsabteilungWien genannt20a false

/-- Die Zuständigkeit der Wiener Gerichtsabteilung durch Übertragung besteht nur, wenn ein Antrag des Angeklagten oder der WKStA vorliegt, der Delegierungsgrund feststeht, die Zuständigkeit nicht ohnehin nach
    § 36 Abs 3 Satz 3 begründet wäre und die Straftat in § 20a genannt ist. Notwendige Bedingungen (Implikation, keine Äquivalenz: die Abteilung kann auch aus anderen Gründen zuständig sein). -/
theorem abteilung_wien_nur_nach_uebertragung (antrag : Bool) (grund : Wertung) (schon : Bool) (genannt20a : Ausgang) :
    abteilungWienDurchUebertragung antrag grund schon genannt20a = .besteht → antrag = true ∧ grund = .ja ∧ schon = false ∧ genannt20a = .besteht := by
  cases antrag <;> cases grund <;> cases schon <;> cases genannt20a <;>
    simp [abteilungWienDurchUebertragung, gerichtsabteilungWien, uebertragungAnWienerAbteilung, vonWertungHinreichend, Wertung.und, Wertung.ofBool]

/-- Beispiele zu Abs 1a: Antrag und Grund genügen, ist die Zuständigkeit nach Satz 3 ohnehin begründet, entfällt die Übertragung; das Oberlandesgericht Wien entscheidet nur für Gerichte seines Sprengels. -/
theorem uebertragung_beispiele :
    uebertragungAnWienerAbteilung true .ja false = .besteht ∧ uebertragungAnWienerAbteilung true .ja true = .ausgeschlossen ∧
    uebertragungAnWienerAbteilung false .ja false = .nichtGeregelt ∧ uebertragungAnWienerAbteilung true .offen false = .offen ∧
    uebertragungEntscheider ⟨.landesgericht, 1, .wien⟩ = .oberlandesgericht ∧ uebertragungEntscheider ⟨.landesgericht, 5, .graz⟩ = .obersterGerichtshof ∧
    gerichtsabteilungWien .besteht true = .besteht ∧
    abteilungWienDurchUebertragung true .ja false .besteht = .besteht ∧ abteilungWienDurchUebertragung false .ja false .besteht = .ausgeschlossen ∧
    abteilungWienDurchUebertragung true .ja true .besteht = .ausgeschlossen ∧ abteilungWienDurchUebertragung true .nein false .besteht = .ausgeschlossen ∧
    abteilungWienDurchUebertragung true .ja false .nichtGeregelt = .nichtGeregelt ∧ abteilungWienDurchUebertragung true .offen false .besteht = .offen ∧
    abteilungWienDurchUebertragung true .offen false .nichtGeregelt = .nichtGeregelt := by
  decide

/-- § 39 Abs 2 Satz 1: Ein Antrag auf Delegierung steht der Staatsanwaltschaft und dem Beschuldigten zu; andere Personen: nicht geregelt. -/
def antragsberechtigt (a : Antragsteller) : Ausgang :=
  match a with
  | .staatsanwaltschaft | .beschuldigter => .besteht
  | _ => .nichtGeregelt

/-- § 39 Abs 2 Satz 1 letzter Teil: Das Gericht kann die Delegierung anregen; für andere Personen sagt der Text hier nichts (ihr Antragsrecht ist `antragsberechtigt`).
    * @key p39/abs2/satz1 -/
def anregungsberechtigt (a : Antragsteller) : Ausgang :=
  match a with
  | .gericht => .besteht
  | _ => .nichtGeregelt

/-- § 39 Abs 2 Satz 2: Der Antrag ist bei dem Gericht einzubringen, das für das Verfahren zuständig ist, und hat eine Begründung zu enthalten, die das Gericht nennt, an das delegiert werden soll
    (RS0134063, RS0143700: Gericht nennen). Alle drei sind notwendige Bedingungen. Gilt sinngemäß für die Delegierung durch die Oberstaatsanwaltschaft nach § 28 Abs 1 (dort
    `beimVerfahrenszustaendigen`: bei der zuständigen Staatsanwaltschaft).
    * @key p39/abs2/satz2
    * @key p28/abs1/satz5 -/
def delegierungsantragFormgerecht (beimVerfahrenszustaendigen begruendet zielgerichtGenannt : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (beimVerfahrenszustaendigen && begruendet && zielgerichtGenannt))

/-- Beispiele zu Abs 2: Antrag Staatsanwaltschaft und Beschuldigter, Anregung das Gericht; Antrag nur formgerecht mit Begründung und genanntem Zielgericht beim zuständigen Gericht. -/
theorem antrag_beispiele :
    antragsberechtigt .staatsanwaltschaft = .besteht ∧ antragsberechtigt .beschuldigter = .besteht ∧ antragsberechtigt .gericht = .nichtGeregelt ∧
    anregungsberechtigt .gericht = .besteht ∧ anregungsberechtigt .beschuldigter = .nichtGeregelt ∧
    delegierungsantragFormgerecht true true true = .nichtGeregelt ∧ delegierungsantragFormgerecht true true false = .ausgeschlossen ∧
    delegierungsantragFormgerecht false true true = .ausgeschlossen ∧ delegierungsantragFormgerecht true false true = .ausgeschlossen := by
  decide

/-- Proben zum gemeinsamen Verfahren (die Rolle als Beteiligte) und zu den Delegierungsgründen der Wirtschaftsstrafsachen (beide Bedingungen sind notwendig). -/
theorem fuehrung_und_grund_proben :
    let lg1 : Kandidat := ⟨2, 1, false, true, false, 7, 9⟩
    let lg2 : Kandidat := ⟨3, 1, false, false, false, 4, 8⟩
    fuehrendeGerichte true false [lg1, lg2] = [2] ∧ fuehrendeGerichte false false [lg1, lg2] = [3] ∧
    fuehrtGemeinsamesVerfahren 2 true false [lg1, lg2] = .besteht ∧ fuehrtGemeinsamesVerfahren 3 true false [lg1, lg2] = .ausgeschlossen ∧
    fuehrtGemeinsamesVerfahren 3 false false [lg1, lg2] = .besteht ∧
    Delegierungsgrund.wichtig (.wirtschaftsstrafsacheWien true .ja) = .ja ∧ Delegierungsgrund.wichtig (.wirtschaftsstrafsacheWien false .ja) = .nein ∧
    Delegierungsgrund.wichtig (.wirtschaftsstrafsacheWien true .nein) = .nein ∧ Delegierungsgrund.wichtig (.wirtschaftsstrafsacheWien true .offen) = .offen ∧
    Delegierungsgrund.wichtig (.wirtschaftsstrafsacheWien false .offen) = .nein ∧
    uebertragungAnWienerAbteilung true .ja false = .besteht ∧ uebertragungAnWienerAbteilung false .ja false = .nichtGeregelt ∧
    uebertragungAnWienerAbteilung true .nein false = .nichtGeregelt ∧ uebertragungAnWienerAbteilung true .ja true = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.OertlicheZustaendigkeit
