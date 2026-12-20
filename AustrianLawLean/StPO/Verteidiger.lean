import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Der Verteidiger: Rechte, Ausschluss, Beigebung, Bestellung und Fristenlauf (§§ 57, 60, 61, 62, 63 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 57 (`NOR40050516`), § 60 (`NOR40050519`), § 61 (`NOR40267161`), § 62 (`NOR40221671`), § 63 (`NOR40050522`).
Die §§ 58 und 59 (Wahl des Verteidigers, Verteidigerkontakt bei Anhaltung) stehen in `StPO.Rechte`; die Fristen rechnet `StPO.Fristberechnung84` (§ 84).

Das Modul rechnet, **was der Verteidiger und der Beschuldigte erklären können** (§ 57), **wann ein Verteidiger auszuschließen ist** (§ 60), **in welchen Fällen die Verteidigung notwendig ist** und **wann ein Verfahrenshilfe- oder Amtsverteidiger beizugeben ist** (§ 61),
**wie er bestellt wird** (§ 62) und **wie die Frist neu zu laufen beginnt, wenn ein Verteidiger beigegeben wird, und wie sie nach dem Ende der Vollmacht weiterläuft** (§ 63).

Zitate:
* **§ 57 StPO:**
  * § 57 Abs 1 Satz 1: „Der Verteidiger steht dem Beschuldigten beratend und unterstützend zur Seite.“
  * § 57 Abs 1 Satz 2: „Er ist berechtigt und verpflichtet, jedes Verteidigungsmittel zu gebrauchen und alles, was der Verteidigung des Beschuldigten dient, unumwunden vorzubringen, soweit dies dem Gesetz, seinem Auftrag und seinem Gewissen nicht widerspricht.“
  * § 57 Abs 2 Satz 1: „Der Verteidiger übt, soweit in diesem Gesetz nichts anderes bestimmt ist, die Verfahrensrechte aus, die dem Beschuldigten zustehen.“
  * § 57 Abs 2 Satz 2: „Der Beschuldigte kann aber immer selbst Erklärungen abgeben; im Fall einander widersprechender Erklärungen gilt seine.“
  * § 57 Abs 2 Satz 3: „Ein Verzicht auf Rechtsmittel gegen das Urteil, den der Beschuldigte nicht im Beisein seines Verteidigers und nach Beratung mit diesem abgibt, ist jedoch ohne Wirkung.“
* **§ 60 StPO:**
  * § 60 Abs 1: „Von der Verteidigung ist auszuschließen, gegen wen ein Verfahren wegen Beteiligung an derselben Straftat oder wegen Begünstigung hinsichtlich dieser Straftat anhängig ist, oder wer den Verkehr mit dem angehaltenen Beschuldigten dazu missbraucht, Straftaten zu begehen oder die Sicherheit und Ordnung einer Vollzugsanstalt erheblich zu gefährden, insbesondere dadurch, dass er in gesetzwidriger Weise Gegenstände oder Nachrichten überbringt oder entgegennimmt.“
  * § 60 Abs 2 Satz 1: „Der Ausschluss von der Verteidigung ist vom Gericht mit Beschluss auszusprechen; zuvor hat es dem Verteidiger Gelegenheit zu geben, sich zu äußern.“
  * § 60 Abs 2 Satz 2: „Im Ermittlungsverfahren ist auch die Kriminalpolizei vom Ausschluss zu verständigen.“
  * § 60 Abs 2 Satz 3: „Im Übrigen ist § 236a anzuwenden; in den Fällen notwendiger Verteidigung ist nach § 61 Abs. 3 vorzugehen.“
  * § 60 Abs 3: „Der Ausschluss ist aufzuheben, sobald seine Voraussetzungen weggefallen sind.“
* **§ 61 StPO:**
  * § 61 Abs 1 Satz 1: „In folgenden Fällen muss der Beschuldigte durch einen Verteidiger vertreten sein (notwendige Verteidigung):“
  * § 61 Abs 1 Z 1: „im gesamten Verfahren, wenn und solange er in Untersuchungshaft oder gemäß § 173 Abs. 4 in Strafhaft angehalten wird,“
  * § 61 Abs 1 Z 2: „im gesamten Verfahren zur Unterbringung in einem forensisch-therapeutischen Zentrum nach § 21 StGB (§ 430 Abs. 1),“
  * § 61 Abs 1 Z 3: „in der Hauptverhandlung zur Unterbringung in einer der in den §§ 22 und 23 StGB genannten Anstalten (§ 439 Abs. 1),“
  * § 61 Abs 1 Z 4: „in der Hauptverhandlung vor dem Landesgericht als Geschworenen- oder Schöffengericht,“
  * § 61 Abs 1 Z 5: „in der Hauptverhandlung vor dem Landesgericht als Einzelrichter, wenn für die Straftat, außer in den Fällen des § 129 Abs. 2 Z 1 und 164 Abs. 4 StGB, eine drei Jahre übersteigende Freiheitsstrafe angedroht ist,“
  * § 61 Abs 1 Z 5a: „in der kontradiktorischen Vernehmung (§ 165), soweit in der Hauptverhandlung nach den Z 3 bis 5 notwendige Verteidigung bestünde,“
  * § 61 Abs 1 Z 6: „im Rechtsmittelverfahren auf Grund einer Anmeldung einer Nichtigkeitsbeschwerde oder einer Berufung gegen ein Urteil des Schöffen- oder des Geschworenengerichts,“
  * § 61 Abs 1 Z 7: „bei der Ausführung eines Antrags auf Erneuerung des Strafverfahrens und beim Gerichtstag zur öffentlichen Verhandlung über einen solchen (§§ 363a Abs. 2 und 363c).“
  * § 61 Abs 2 Satz 1: „Ist der Beschuldigte außerstande, ohne Beeinträchtigung des für ihn und seine Familie, für deren Unterhalt er zu sorgen hat, zu einer einfachen Lebensführung notwendigen Unterhaltes die gesamten Kosten der Verteidigung zu tragen, so hat das Gericht auf Antrag des Beschuldigten, in den Fällen der Z 2 auch nach Ermessen des Gerichts von Amts wegen, zu beschließen, dass diesem ein Verteidiger beigegeben wird, dessen Kosten er nicht oder nur zum Teil (§ 393 Abs. 1a) zu tragen hat, wenn und soweit dies im Interesse der Rechtspflege, vor allem im Interesse einer zweckentsprechenden Verteidigung, erforderlich ist (Verfahrenshilfeverteidiger).“
  * § 61 Abs 2 Satz 2: „Die Beigebung eines Verteidigers ist in diesem Sinn jedenfalls erforderlich:“
  * § 61 Abs 2 Z 1: „in den Fällen des Abs. 1,“
  * § 61 Abs 2 Z 2: „wenn der Beschuldigte schutzbedürftig ist, weil er“ (lit a) „blind, gehörlos, hochgradig seh-, hör- oder sprachbehindert ist oder“ (lit b) „an einer psychischen Krankheit oder einer vergleichbaren Beeinträchtigung seiner Entscheidungsfähigkeit leidet,“ (Schlussteil) „und er deshalb nicht in der Lage ist, sich selbst zu verteidigen,“
  * § 61 Abs 2 Z 3: „für das Rechtsmittelverfahren auf Grund einer Anmeldung einer Berufung,“
  * § 61 Abs 2 Z 4: „bei schwieriger Sach- oder Rechtslage.“
  * § 61 Abs 3 Satz 1: „In den Fällen des Abs. 1 sind der Beschuldigte und sein gesetzlicher Vertreter aufzufordern, einen Verteidiger zu bevollmächtigen oder die Beigebung eines Verfahrenshilfeverteidigers nach Abs. 2 zu beantragen.“
  * § 61 Abs 3 Satz 2: „Bevollmächtigt weder der Beschuldigte noch sein gesetzlicher Vertreter für ihn einen Verteidiger, so hat ihm das Gericht von Amts wegen einen Verteidiger beizugeben, dessen Kosten er zu tragen hat (Amtsverteidiger), soweit nicht die Voraussetzungen des Abs. 2 erster Satz vorliegen.“
  * § 61 Abs 4: „Die Beigebung eines Verfahrenshilfeverteidigers gilt, wenn das Gericht nicht im Einzelnen etwas anderes anordnet, für das gesamte weitere Verfahren bis zu dessen rechtskräftigem Abschluss sowie für ein allfälliges Verfahren auf Grund einer zur Wahrung des Gesetzes ergriffenen Nichtigkeitsbeschwerde oder eines Antrages auf Erneuerung des Strafverfahrens.“
* **§ 62 StPO:**
  * § 62 Abs 1 Satz 1: „Hat das Gericht die Beigebung eines Verteidigers beschlossen, so hat es den Ausschuss der nach seinem Sitz zuständigen Rechtsanwaltskammer zu benachrichtigen, damit dieser einen Rechtsanwalt zum Verteidiger bestelle.“
  * § 62 Abs 1 Satz 2: „Dabei hat der Ausschuss Wünschen des Beschuldigten zur Auswahl der Person dieses Verteidigers im Einvernehmen mit dem namhaft gemachten Rechtsanwalt nach Möglichkeit zu entsprechen.“
  * § 62 Abs 2: „In dringenden Fällen kann der Vorsteher des Gerichts auch bei Gericht tätige, zum Richteramt befähigte Personen mit ihrer Zustimmung zu Verteidigern bestellen.“
  * § 62 Abs 2a Satz 1: „Die Beigebung und Bestellung eines Verfahrenshilfeverteidigers hat unverzüglich, jedenfalls aber vor der nächstfolgenden Vernehmung des Beschuldigten, Tatrekonstruktion (§ 149 Abs. 1 Z 2, § 150) oder Gegenüberstellung (§ 163 StPO), zu der der Beschuldigte beigezogen wird, zu erfolgen.“
  * § 62 Abs 2a Satz 2: „Vor deren Durchführung ist dem Verteidiger eine angemessene Vorbereitungsfrist zu gewähren, soweit nicht besondere Umstände befürchten lassen, dass weiteres Zuwarten den Zweck der Ermittlungen gefährden würde.“
  * § 62 Abs 3: „Mehreren Beschuldigten kann ein gemeinsamer Verteidiger beigegeben und bestellt werden, es sei denn, dass ein Interessenskonflikt besteht oder einer der Beschuldigten oder der Verteidiger gesonderte Vertretung verlangt.“
  * § 62 Abs 4: „Beigebung und Bestellung eines Verteidigers erlöschen jedenfalls mit dem Einschreiten eines bevollmächtigten Verteidigers (§ 58 Abs. 2).“
* **§ 63 StPO:**
  * § 63 Abs 1: „Wird dem Beschuldigten innerhalb der für die Ausführung eines Rechtsmittels oder für eine sonstige Prozesshandlung offen stehenden Frist ein Verteidiger nach § 61 Abs. 2 oder 3 beigegeben oder hat der Beschuldigte vor Ablauf dieser Frist die Beigebung eines Verfahrenshilfeverteidigers beantragt, so beginnt die Frist ab dem Zeitpunkt neu zu laufen, ab welchem dem Verteidiger der Bescheid über seine Bestellung und das Aktenstück, das die Frist sonst in Lauf setzt, oder dem Beschuldigten der den Antrag abweisende Beschluss zugestellt wird.“
  * § 63 Abs 2 Satz 1: „Wurde durch eine Zustellung an den Verteidiger eine Frist ausgelöst, so wird deren Lauf nicht dadurch unterbrochen oder gehemmt, dass die Vollmacht des Verteidigers zurückgelegt oder gekündigt wird.“
  * § 63 Abs 2 Satz 2: „In diesem Fall hat der Verteidiger weiterhin die Interessen des Beschuldigten zu wahren und innerhalb der Frist erforderliche Prozesshandlungen nötigenfalls vorzunehmen, es sei denn, der Beschuldigte hätte ihm dies ausdrücklich untersagt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 57 (71 Treffer), § 60 (0), § 61 (26), § 62 (48), § 63 (43). Nicht abgefragt: VwGH und VfGH. Mehr als zehn Treffer: Es fehlen 61 (§ 57), 16 (§ 61), 38 (§ 62) und 33 (§ 63) Rechtssätze, die nicht abgefragt sind.
Gelesen und nicht übernommen: die Rechtssätze zu § 57, § 62 und § 63, die die **frühere Gliederung** der StPO betreffen (RS0096876, RS0090794, RS0116581, RS0096872, RS0117210, RS0096950 zur Ausscheidung des früheren § 57; RS0053539, RS0097037, RS0118700, RS0059503, RS0097052, RS0113093, RS0119759, RS0053058 zur Delegierung und Befangenheit der früheren §§ 62 und 63), RS0098131 und RS0119765 (zu § 41 Abs 2 bis 4 StPO a. F.), RS0132695 (Rechtsmittelbelehrung nach § 268, nicht zur Beigebung), RS0125078 und RS0113952 (Beschwerdelegitimation des bestellten Verteidigers, § 87), RS0097995 (Rechtsmittelerklärung durch den Verteidiger gegen den Willen des Mandanten: Satz 2 gilt nach seinem Wortlaut nur für Erklärungen des Beschuldigten selbst; der Rechtssatz sagt zu § 57 nichts Eigenes).

* **OGH RS0133227** (`ECLI:AT:OGH0002:2020:RS0133227`, Norm StPO § 57 Abs 2): »Aus dem Erfordernis der Anwesenheit eines Verteidigers und dem Gesetzeszweck (Übereilungsschutz iSd § 466 Abs 1 StPO aF in einer besonderen Belastungssituation vor Gericht) ergibt sich, dass § 57 Abs 2 letzter Satz StPO teleologisch auf unmittelbar im Anschluss an die Urteilsverkündung ohne Beisein und Beratung eines Verteidigers abgegebene Erklärungen des Beschuldigten (iSd § 48 Abs 1 Z 3 StPO: Angeklagten) zu reduzieren ist.« Das bildet `verzichtWirkung` ab; die Lesart des Wortlauts steht daneben (`verzichtWirkungWortlaut`, Unterschied in `verzicht_lesarten_unterscheiden_sich`).
* **OGH RS0134836** (`ECLI:AT:OGH0002:2024:RS0134836`, 11Os35/24t, Normen StPO § 57, § 73): »Soweit die StPO nicht anderes bestimmt, übt der Verteidiger die Verfahrensrechte aus, die dem Beschuldigten zustehen; Vertreter üben die Verfahrensrechte aus, die Vertretenen zustehen (§ 73 zweiter Satz StPO).« Das ist § 57 Abs 2 Satz 1 (`uebtVerfahrensrechteAus`); für die Vertreter siehe § 73 StPO.
* **OGH RS0134837** (`ECLI:AT:OGH0002:2024:RS0134837`, 11Os35/24t): »Der Verteidiger steht dem Beschuldigten – als Rechtsbeistand – beratend und unterstützend zur Seite; Vertreter stehen – vom Beschuldigten verschiedenen Prozessparteien, nämlich – Haftungsbeteiligten, Opfern, Privatbeteiligten und Subsidiaranklägern beratend und unterstützend zur Seite.« Er bestätigt § 57 Abs 1 Satz 1, eine Rollenbeschreibung ohne Rechenregel.
* **OGH RS0133106** (`ECLI:AT:OGH0002:2020:RS0133106`, 14Os130/19b, Normen StPO § 61): »Eine Verpflichtung des Gerichts zur amtswegigen Bestellung eines Amts‑ oder Verfahrenshilfeverteidigers (bei Unterbleiben einer Bevollmächtigung oder entsprechenden Antragstellung) sieht das Gesetz nur in den Fällen notwendiger Verteidigung vor.« Das bildet `amtswegigeBeigabeNotwendig` ab.
* **OGH RS0125706** (`ECLI:AT:OGH0002:2010:RS0125706`, 13Os150/09x, Norm StPO § 61 Abs 1 Z 4 und 5): »Der Angeklagte in Strafverfahren mit Verteidigerzwang in der Hauptverhandlung (§ 61 Abs 1 Z 4 und 5 StPO) kann, wenn das Beweisverfahren durch kontradiktorische Vernehmung im Ermittlungsverfahren gleichsam vorweggenommen wird, aus Z 4 mit Erfolg geltend machen, dass er nicht rechtzeitig, ausdrücklich und in einer für ihn verständlichen Weise auf den Wert, den ein zur kontradiktorischen Vernehmung beigezogener geschulter Rechtsbeistand darstellt, und das Recht hingewiesen wurde, […] die Beigebung eines Verfahrenshilfeverteidigers zu verlangen.« Das bildet `belehrungsmangelRuegefaehig` ab (§ 281 Abs 1 Z 4 StPO ist hier nicht modelliert).
* **OGH RS0127077** (`ECLI:AT:OGH0002:2011:RS0127077`, 11Os87/11w, Norm StPO § 61): »Verfahrenshilfe ist nur für formell beachtliche Erneuerungsanträge zu gewähren, nicht aber für von vornherein (somit offenkundig) aussichtslose und daher ohne meritorische Prüfungsmöglichkeit zurückzuweisende Rechtsbehelfe dieser Art.« Das bildet `verfahrenshilfeErneuerung` ab (notwendige Bedingungen).
* **OGH RS0126676** (`ECLI:AT:OGH0002:2011:RS0126676`, 13Os87/10h, Normen StPO § 62, § 48 Abs 1 Z 4): »Nichtigkeit nach Z 1a liegt vor, wenn der Angeklagte nicht während der ganzen Hauptverhandlung durch einen Verteidiger vertreten war, obwohl dies zwingend vorgeschrieben war.« Und: »Nur darauf, nicht auf den Akt der Bevollmächtigung oder Bestellung kommt es an.« Das bildet `nichtigkeitOhneVerteidiger` ab (Nichtigkeitsgrund selbst, § 281 Abs 1 Z 1a, nicht modelliert).
* **OGH RS0128605** (`ECLI:AT:OGH0002:2013:RS0128605`, 11Os1/13a, Normen StPO § 61, § 62, § 63): »Im bloßen Antrag auf Gewährung von Verfahrenshilfe kann keine (schlüssige) Erklärung erblickt werden, die aktuelle Verteidigervollmacht zu kündigen.« Das bildet `vollmachtGekuendigt` ab.
* **OGH RS0116182** (`ECLI:AT:OGH0002:2002:RS0116182`, 15Os179/01, Norm StPO § 63 Abs 1 [zum früheren § 43a StPO, in der Rechtsprechung bis 2026 weitergeführt]): »Hingegen tritt ein Fristenneulauf im Sinn dieser Gesetzesstelle nicht ein, wenn der Angeklagte während der gesamten ursprünglichen Frist bereits durch einen Verteidiger vertreten ist.« Der Rechtssatz nennt noch die frühere Bezeichnung (§ 43a, § 41 Abs 2 StPO); das Modell führt ihn als Lesart zu § 63 Abs 1 (`neulauf`).
* **OGH RS0133493** (`ECLI:AT:OGH0002:2021:RS0133493`, 13Os120/20a, Norm StPO § 63): »Wird im Fall des Todes des gewählten Verteidigers dem Beschuldigten innerhalb der für die Ausführung eines Rechtsmittels offen stehenden Frist ein Verteidiger nach § 61 Abs 2 oder 3 StPO beigegeben oder hat der Beschuldigte vor Ablauf dieser Frist die Beigebung eines Verfahrenshilfeverteidigers beantragt, so beginnt die Frist ab dem in § 63 Abs 1 StPO bezeichneten Zeitpunkt neu zu laufen.« Die Regelung des Abs 2 greift beim Tod des Verteidigers nicht (`vollmachtGekuendigt`: der Tod ist weder Kündigung noch Zurücklegung).
* **OGH RS0133107** (`ECLI:AT:OGH0002:2020:RS0133107`, 14Os130/19b, Norm StPO § 63 Abs 1): »Die Bestimmung des § 63 Abs 1 StPO ist auch im Erneuerungsverfahren anzuwenden.« Das Modell rechnet den Neulauf für jede Frist (`neulauf`).
* **OGH RS0125686** (`ECLI:AT:OGH0002:2010:RS0125686`, 11Os204/09y, Norm StPO § 63 Abs 2): »Gemäß § 63 Abs 2 StPO hat die Auflösung des Vollmachtsverhältnisses keinen Einfluss auf eine bereits laufende Frist des § 285 Abs 1 StPO.« Und: »Auch ein solches Verbot hätte allerdings bloß den Entfall dieser Verpflichtung des Anwalts zur Folge, aber keinen Einfluss auf den Lauf der Frist.« Das bildet `lauf_unterbrochen` und `pflichtNachVollmachtsende` ab.
* **OGH RS0134798** (`ECLI:AT:OGH0002:2024:RS0134798`, 11Os9/24v, Norm StPO § 63 Abs 2): »Die Anzeige der Auflösung des Vollmachtsverhältnisses nach dem Zugang einer Ausfertigung der gerichtlichen Erledigung in den elektronischen Verfügungsbereich des Wahlverteidigers, aber vor dem gesetzlich fingierten „Zustellungszeitpunkt“ (§ 89d Abs 2 GOG) hindert nicht den Beginn des Fristenlaufs.« Das bildet `fristbeginnTrotzAufloesung` ab; § 89d GOG selbst ist nicht abgefragt, der fingierte Zeitpunkt ist Eingabe.

## Spannungen

### Verzicht auf Rechtsmittel ohne Verteidiger: Der Wortlaut ist weiter als die Rechtsprechung
**Art:** Einschränkung

**Wortlaut:** § 57 Abs 2 Satz 3 „Ein Verzicht auf Rechtsmittel gegen das Urteil, den der Beschuldigte nicht im Beisein seines Verteidigers und nach Beratung mit diesem abgibt, ist jedoch ohne Wirkung.“ (NOR40050516)

**Rechtsprechung:** OGH RS0133227 (`ECLI:AT:OGH0002:2020:RS0133227`), 2020: »Aus dem Erfordernis der Anwesenheit eines Verteidigers und dem Gesetzeszweck (Übereilungsschutz iSd § 466 Abs 1 StPO aF in einer besonderen Belastungssituation vor Gericht) ergibt sich, dass § 57 Abs 2 letzter Satz StPO teleologisch auf unmittelbar im Anschluss an die Urteilsverkündung ohne Beisein und Beratung eines Verteidigers abgegebene Erklärungen des Beschuldigten (iSd § 48 Abs 1 Z 3 StPO: Angeklagten) zu reduzieren ist.«

**Modell:** Beide Lesarten stehen nebeneinander: `verzichtWirkungWortlaut` (jeder Verzicht ohne Beisein oder Beratung ist ohne Wirkung) und `verzichtWirkung` (nur unmittelbar nach der Urteilsverkündung; für einen späteren Verzicht sagt der Rechtssatz nichts). `verzicht_lesarten_unterscheiden_sich` zeigt den Unterschied: Ein Verzicht, den der Beschuldigte später ohne Verteidiger abgibt, ist nach dem Wortlaut ohne Wirkung, nach der Rechtsprechung ungeregelt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Soweit … nicht widerspricht‘ (§ 57 Abs 1 Satz 2):** Berechtigung und Pflicht bestehen, wenn die Verteidigungshandlung weder dem Gesetz noch dem Auftrag noch dem Gewissen widerspricht; ob sie widerspricht, ist je Merkmal eine Wertung (Eingabe).
* **‚Notwendige Verteidigung‘ und der Katalog der Z 1 bis 7 (§ 61 Abs 1):** Der Satz leitet den Katalog mit ‚In folgenden Fällen‘ ein und nennt keine Folge für andere Fälle. `notwendigeVerteidigung` ist deshalb `besteht` bei einem Fall des Katalogs und sonst ‚nicht geregelt‘; dass das Gericht außerhalb des Katalogs nicht von Amts wegen bestellt, sagt der Rechtssatz RS0133106 (`amtswegigeBeigabeNotwendig`).
* **‚Drei Jahre übersteigende Freiheitsstrafe‘ (Abs 1 Z 5):** Maßgeblich ist das angedrohte Höchstmaß der Freiheitsstrafe der Straftat: mehr als 36 Monate (genau drei Jahre genügen nicht); auf die schließlich verhängte Strafe kommt es nicht an. Das Höchstmaß ist Eingabe in Monaten.
* **‚Wenn und solange‘ (Abs 1 Z 1):** Die Verteidigung ist notwendig, solange der Beschuldigte angehalten wird; sie endet mit der Haft.
* **‚Wenn und soweit‘ (Abs 2 Satz 1):** Das Gericht beschließt die Beigebung nur im erforderlichen Ausmaß; ob und wie weit sie erforderlich ist, ist eine Wertung (Eingabe), ebenso ob der Beschuldigte außerstande ist, die Kosten zu tragen.
* **‚Erforderlich‘ und ‚jedenfalls‘ (Abs 2 Satz 2):** Die Z 1 bis 4 nennen Fälle, in denen die Beigebung jedenfalls erforderlich ist; sie schließt andere Fälle der Erforderlichkeit nicht aus (`erforderlichJedenfalls`: ohne einen dieser Fälle ‚nicht geregelt‘).
* **‚Zum Teil‘ der Kosten (Abs 2 Satz 1):** Wie viel der Beschuldigte trägt (§ 393 Abs 1a), regelt das Modell nicht.
* **Neulauf der Frist (§ 63 Abs 1):** Der Text lässt offen, wie lang die neue Frist ist; das Modell rechnet sie mit der ursprünglichen Dauer ab dem Tag der Zustellung (Lesart: der Tag der Zustellung zählt nicht, § 84 Abs 1 Z 3). Von den beiden Stücken, die dem Verteidiger zuzustellen sind (Bescheid über seine Bestellung und Aktenstück), zählt die spätere Zustellung.
* **‚Unterbrochen oder gehemmt‘ (§ 63 Abs 2 Satz 1):** Der Satz sagt, was die Kündigung nicht bewirkt; für andere Gründe der Unterbrechung oder Hemmung sagt er nichts (`lauf_unterbrochen`: ‚nicht geregelt‘).

## Befunde

* **Verteidigungspflicht (`verteidigungsmittel_beispiele`):** Der Verteidiger darf und muss jedes Verteidigungsmittel gebrauchen, solange es weder dem Gesetz noch dem Auftrag noch seinem Gewissen widerspricht; widerspricht eines von ihnen sicher, entfällt beides, auch wenn ein anderes Merkmal offen ist.
* **Erklärungen (`erklaerung_beispiele`):** Widersprechen sich die Erklärungen, gilt die des Beschuldigten; fehlt seine, gilt die des Verteidigers.
* **Verzicht (`verzicht_lesarten_unterscheiden_sich`, `rechtsmittelverzicht_beispiele`):** Ohne Beisein oder Beratung ist der Verzicht unmittelbar nach der Urteilsverkündung ohne Wirkung; mit beiden sagt der Text über die Wirkung nichts (nicht geregelt, kein Umkehrschluss).
* **Ausschluss (`verteidigerausschluss_beispiele`):** Wer wegen Beteiligung oder Begünstigung verfolgt wird, wird ausgeschlossen; wer den Verkehr mit dem angehaltenen Beschuldigten missbraucht, ebenso. Nur das Gericht schließt aus, nach Gehör des Verteidigers; die Kriminalpolizei ist im Ermittlungsverfahren zu verständigen; bei notwendiger Verteidigung gilt § 61 Abs 3.
* **Notwendige Verteidigung (`notwendig_beispiele`, `einzelrichter_grenze_drei_jahre`):** Haft, Unterbringung nach § 21 StGB, Schöffen- und Geschworenengericht, Einzelrichter bei mehr als drei Jahren Strafdrohung (36 Monate: nein, 37: ja, außer in den Ausnahmefällen des StGB), die kontradiktorische Vernehmung, soweit sie in der Hauptverhandlung notwendig wäre, das Rechtsmittelverfahren gegen Urteile der Schöffen- und Geschworenengerichte und der Antrag auf Erneuerung.
* **Beigebung (`beigebung_beispiele`, `erforderlich_beispiele`, `abs3_beispiele`):** Verfahrenshilfe setzt Unvermögen, Antrag (oder Ermessen bei der Unterbringung nach § 21 StGB) und Erforderlichkeit voraus; in den Fällen der notwendigen Verteidigung ist erst aufzufordern, dann beizugeben (Amtsverteidiger auf Kosten des Beschuldigten, soweit nicht die Voraussetzungen der Verfahrenshilfe vorliegen).
* **Bestellung (`verteidigerbestellung_beispiele`):** Die Rechtsanwaltskammer bestellt; in dringenden Fällen kann der Gerichtsvorsteher bei Gericht tätige Personen bestellen; vor der nächsten Vernehmung muss bestellt sein; ein gemeinsamer Verteidiger geht nicht bei Interessenskonflikt oder Verlangen gesonderter Vertretung.
* **Fristenlauf (`neulauf_beispiele`, `lauf_beispiele`):** Die Beigebung innerhalb der Frist oder der Antrag vor ihrem Ablauf lässt die Frist neu laufen (am Tag nach der Zustellung 14 Tage); ein Ende der Vollmacht unterbricht eine Frist nicht, der Verteidiger hat weiter zu handeln, außer der Beschuldigte hat es ihm untersagt (dann entfällt die Pflicht, nicht der Lauf).

**Annahmen:** Alle Wertungen (‚widerspricht‘, ‚außerstande‘, ‚erforderlich‘, ‚schwierige Sach- oder Rechtslage‘, ‚dringend‘, ‚unverzüglich‘, ‚Interessenskonflikt‘, ‚Missbrauch‘) sind Eingaben. § 236a und § 393 Abs 1a StPO, § 21 bis 23 StGB und § 129, § 164 StGB werden nicht gerechnet (Verweise). Der Kalender der Fristen ist `Grundlagen.Fristende.argKalender`.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-03.md`).

## Nicht modelliert

* @nicht-modelliert p57/abs1/satz1: Beschreibung der Rolle des Verteidigers (‚beratend und unterstützend‘); der Satz nennt weder Voraussetzung noch Rechtsfolge noch Zahl oder Frist; RS0134837 grenzt die Rolle vom Vertreter ab.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 57, 60, 61, 62, 63 StPO, OGH RS0133227, RS0134836, RS0133106, RS0125706, RS0127077, RS0126676, RS0128605, RS0116182, RS0133493, RS0133107, RS0125686, RS0134798 | `verzicht_lesarten_unterscheiden_sich`, `einzelrichter_grenze_drei_jahre`, `notwendig_beispiele`, `beigebung_beispiele`, `neulauf_beispiele`, `lauf_beispiele`

namespace AustrianLawLean.StPO.Verteidiger

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.PersFrBVG.Festnahme (Zeitpunkt)
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 57: Rechte des Verteidigers -/

/-- § 57 Abs 1 Satz 2: Der Verteidiger ist berechtigt und verpflichtet, jedes Verteidigungsmittel zu gebrauchen, soweit dies dem Gesetz, seinem Auftrag und seinem Gewissen nicht widerspricht. Widerspricht eines der drei
    Merkmale, entfallen Berechtigung und Pflicht (`ausgeschlossen`); widerspricht keines, bestehen sie (`besteht`); sonst `offen`. Feststehend schlägt offen.
    * @key p57/abs1/satz2 -/
def verteidigungsmittelGebrauchen (widersprichtGesetz widersprichtAuftrag widersprichtGewissen : Wertung) : Ausgang :=
  vonWertungAusloesend (Wertung.nicht (Wertung.oder widersprichtGesetz (Wertung.oder widersprichtAuftrag widersprichtGewissen)))

/-- § 57 Abs 2 Satz 1: Der Verteidiger übt die Verfahrensrechte des Beschuldigten aus, soweit in diesem Gesetz nichts anderes bestimmt ist (`anderesBestimmt`). Ist anderes bestimmt, entscheidet diese Bestimmung (`nichtGeregelt`).
    * @key p57/abs2/satz1 -/
def uebtVerfahrensrechteAus (anderesBestimmt : Wertung) : Ausgang := vonWertungHinreichend (Wertung.nicht anderesBestimmt)

/-- § 57 Abs 2 Satz 2: Der Beschuldigte kann immer selbst Erklärungen abgeben; widersprechen sich die Erklärungen, gilt seine. Gilt die des Beschuldigten, wenn er eine abgegeben hat, sonst die des Verteidigers; gibt keiner
    eine ab, gilt keine (`none`).
    * @key p57/abs2/satz2 -/
def massgeblicheErklaerung {α : Type} (beschuldigter verteidiger : Option α) : Option α :=
  match beschuldigter with
  | some b => some b
  | none => verteidiger

/-- § 57 Abs 2 Satz 3 nach dem Wortlaut: Ein Verzicht auf Rechtsmittel gegen das Urteil, den der Beschuldigte nicht im Beisein seines Verteidigers und nach Beratung mit diesem abgibt, ist ohne Wirkung (`ausgeschlossen`: die
    Wirkung des Verzichts ist ausgeschlossen). Gibt er ihn im Beisein und nach Beratung ab, sagt der Satz über die Wirkung nichts (`nichtGeregelt`; kein Umkehrschluss: die Wirksamkeit richtet sich nach den übrigen Vorschriften).
    * @key p57/abs2/satz3 -/
def verzichtWirkungWortlaut (imBeisein nachBeratung : Bool) : Ausgang :=
  if imBeisein && nachBeratung then .nichtGeregelt else .ausgeschlossen

/-- § 57 Abs 2 Satz 3 nach OGH RS0133227: Der letzte Satz ist teleologisch auf Erklärungen zu reduzieren, die unmittelbar im Anschluss an die Urteilsverkündung ohne Beisein und Beratung eines Verteidigers abgegeben werden.
    Nur dort ist der Verzicht ohne Wirkung; für einen späteren Verzicht sagt der Rechtssatz nach seiner Reichweite nichts über die Wirkung (`nichtGeregelt`).
    * @key p57/abs2/satz3 -/
def verzichtWirkung (imBeisein nachBeratung unmittelbarNachUrteilsverkuendung : Bool) : Ausgang :=
  if unmittelbarNachUrteilsverkuendung then verzichtWirkungWortlaut imBeisein nachBeratung else .nichtGeregelt

/-- Lesarten (Wortlaut gegen RS0133227): Ein Verzicht, den der Beschuldigte einen Tag nach der Urteilsverkündung ohne Verteidiger abgibt, ist nach dem Wortlaut ohne Wirkung, nach der Rechtsprechung ungeregelt; unmittelbar
    nach der Verkündung stimmen beide überein. -/
theorem verzicht_lesarten_unterscheiden_sich :
    verzichtWirkungWortlaut false false = .ausgeschlossen ∧ verzichtWirkung false false false = .nichtGeregelt ∧
    verzichtWirkung false false true = verzichtWirkungWortlaut false false ∧ verzichtWirkung false true true = .ausgeschlossen ∧
    verzichtWirkung true false true = .ausgeschlossen := by
  decide

/-- Beispiele zum Verzicht: Im Beisein und nach Beratung sagt der Satz nichts (nicht geregelt). -/
theorem rechtsmittelverzicht_beispiele :
    verzichtWirkung true true true = .nichtGeregelt ∧ verzichtWirkungWortlaut true true = .nichtGeregelt ∧ verzichtWirkungWortlaut true false = .ausgeschlossen := by
  decide

/-- Beispiele zu § 57 Abs 1 Satz 2: Sicher widersprechend (Gewissen) entfällt, auch wenn das Gesetz offen ist; nichts widersprechend besteht; offen bleibt offen, solange nichts feststeht. -/
theorem verteidigungsmittel_beispiele :
    verteidigungsmittelGebrauchen .nein .nein .nein = .besteht ∧ verteidigungsmittelGebrauchen .nein .nein .ja = .ausgeschlossen ∧
    verteidigungsmittelGebrauchen .offen .nein .ja = .ausgeschlossen ∧ verteidigungsmittelGebrauchen .offen .nein .nein = .offen ∧
    verteidigungsmittelGebrauchen .ja .nein .nein = .ausgeschlossen ∧ verteidigungsmittelGebrauchen .nein .ja .nein = .ausgeschlossen ∧
    uebtVerfahrensrechteAus .nein = .besteht ∧ uebtVerfahrensrechteAus .ja = .nichtGeregelt ∧ uebtVerfahrensrechteAus .offen = .offen := by
  decide

/-- Beispiele zu § 57 Abs 2 Satz 2: Bei Widerspruch gilt die Erklärung des Beschuldigten, ohne seine die des Verteidigers, ohne beide keine. -/
theorem erklaerung_beispiele :
    massgeblicheErklaerung (some true) (some false) = some true ∧ massgeblicheErklaerung (some false) (some true) = some false ∧
    massgeblicheErklaerung none (some true) = some true ∧ massgeblicheErklaerung (some false) none = some false ∧
    massgeblicheErklaerung (none : Option Bool) none = none := by
  decide

/-! ## § 60: Ausschluss des Verteidigers -/

/-- § 60 Abs 1: Von der Verteidigung ist auszuschließen, gegen wen ein Verfahren wegen Beteiligung an derselben Straftat oder wegen Begünstigung hinsichtlich dieser Straftat anhängig ist, oder wer den Verkehr mit dem
    angehaltenen Beschuldigten dazu missbraucht, Straftaten zu begehen oder die Sicherheit und Ordnung einer Vollzugsanstalt erheblich zu gefährden. Hinreichende Gründe; trifft keiner zu, sagt der Absatz nichts (`nichtGeregelt`).
    * @key p60/abs1 -/
def auszuschliessen (verfahrenBeteiligungAnhaengig verfahrenBeguenstigungAnhaengig beschuldigterAngehalten : Bool)
    (missbrauchFuerStraftaten missbrauchZurErheblichenGefaehrdung : Wertung) : Ausgang :=
  vonWertungHinreichend
    (Wertung.oder (Wertung.ofBool verfahrenBeteiligungAnhaengig)
      (Wertung.oder (Wertung.ofBool verfahrenBeguenstigungAnhaengig)
        (Wertung.und (Wertung.ofBool beschuldigterAngehalten) (Wertung.oder missbrauchFuerStraftaten missbrauchZurErheblichenGefaehrdung))))

/-- § 60 Abs 2 Satz 1: Der Ausschluss ist vom Gericht mit Beschluss auszusprechen, nachdem es dem Verteidiger Gelegenheit zur Äußerung gegeben hat. Das Verfahren ist eingehalten (`besteht`), wenn das Gericht es durch Beschluss
    ausspricht und der Verteidiger zuvor gehört wurde; für eine andere Stelle oder ohne Äußerung sagt der Satz nichts über die Wirksamkeit (`nichtGeregelt`).
    * @key p60/abs2/satz1 -/
def ausschlussAusspruch (stelle : Stelle) (alsBeschluss verteidigerGehoert : Bool) : Ausgang :=
  if stelle = Stelle.gericht && alsBeschluss && verteidigerGehoert then .besteht else .nichtGeregelt

/-- § 60 Abs 2 Satz 2: Im Ermittlungsverfahren ist auch die Kriminalpolizei vom Ausschluss zu verständigen; für die anderen Abschnitte sagt der Satz nichts.
    * @key p60/abs2/satz2 -/
def kriminalpolizeiVerstaendigen (abschnitt : Verfahrensabschnitt) : Ausgang :=
  if abschnitt = Verfahrensabschnitt.ermittlungsverfahren then .besteht else .nichtGeregelt

/-- Das Verfahren nach dem Ausschluss: § 236a oder, bei notwendiger Verteidigung, § 61 Abs 3. -/
inductive Weiterverfahren where
  | nachParagraph236a
  | nachParagraph61Abs3
  deriving DecidableEq, Repr

/-- § 60 Abs 2 Satz 3: Im Übrigen ist § 236a anzuwenden; in den Fällen notwendiger Verteidigung ist nach § 61 Abs 3 vorzugehen (Aufforderung zur Bevollmächtigung, dann Beigebung, siehe `beigabe`).
    * @key p60/abs2/satz3 -/
def weiterverfahren (notwendigeVerteidigung : Bool) : Weiterverfahren :=
  if notwendigeVerteidigung then .nachParagraph61Abs3 else .nachParagraph236a

/-- § 60 Abs 3: Der Ausschluss ist aufzuheben, sobald seine Voraussetzungen weggefallen sind. Sind sie weggefallen, besteht die Pflicht; bestehen sie noch, sagt der Absatz nichts (`nichtGeregelt`).
    * @key p60/abs3 -/
def ausschlussAufzuheben (voraussetzungenWeggefallen : Wertung) : Ausgang := vonWertungHinreichend voraussetzungenWeggefallen

/-- Beispiele zum Ausschluss. -/
theorem verteidigerausschluss_beispiele :
    auszuschliessen true false false .nein .nein = .besteht ∧ auszuschliessen false true false .nein .nein = .besteht ∧
    auszuschliessen false false true .ja .nein = .besteht ∧ auszuschliessen false false true .nein .ja = .besteht ∧
    auszuschliessen false false false .ja .ja = .nichtGeregelt ∧ auszuschliessen false false true .nein .nein = .nichtGeregelt ∧
    auszuschliessen false false true .offen .nein = .offen ∧ auszuschliessen true false false .offen .offen = .besteht ∧
    ausschlussAusspruch .gericht true true = .besteht ∧ ausschlussAusspruch .gericht true false = .nichtGeregelt ∧
    ausschlussAusspruch .staatsanwaltschaft true true = .nichtGeregelt ∧ ausschlussAusspruch .gericht false true = .nichtGeregelt ∧
    kriminalpolizeiVerstaendigen .ermittlungsverfahren = .besteht ∧ kriminalpolizeiVerstaendigen .hauptverfahren = .nichtGeregelt ∧
    weiterverfahren true = .nachParagraph61Abs3 ∧ weiterverfahren false = .nachParagraph236a ∧
    ausschlussAufzuheben .ja = .besteht ∧ ausschlussAufzuheben .nein = .nichtGeregelt ∧ ausschlussAufzuheben .offen = .offen := by
  decide

/-! ## § 61 Abs 1: Notwendige Verteidigung -/

/-- Ob und welche Unterbringung das Verfahren betrifft (Z 2: forensisch-therapeutisches Zentrum nach § 21 StGB, Z 3: Anstalten nach §§ 22 und 23 StGB). -/
inductive Unterbringungsverfahren where
  | keine
  | forensischTherapeutischNach21
  | anstaltNach22Oder23
  deriving DecidableEq, Repr

/-- Der Abschnitt, in dem sich das Verfahren befindet (für Z 3 bis 7). -/
inductive Verteidigerstufe where
  | ermittlungsverfahren
  | hauptverhandlung
  | kontradiktorischeVernehmung
  | rechtsmittelverfahrenGegenUrteil
  | erneuerungsantrag
  deriving DecidableEq, Repr

/-- Die Lage des Beschuldigten für die Frage der notwendigen Verteidigung (alle Felder Pflichtfelder). -/
structure Verteidigerlage where
  /-- Z 1: in Untersuchungshaft oder nach § 173 Abs 4 in Strafhaft angehalten. -/
  inHaft : Bool
  /-- Z 2, Z 3: das Verfahren betrifft eine Unterbringung. -/
  unterbringung : Unterbringungsverfahren
  /-- Der Abschnitt des Verfahrens. -/
  stufe : Verteidigerstufe
  /-- Das Gericht der Hauptverhandlung (Z 4, Z 5; bei der kontradiktorischen Vernehmung das Gericht, vor dem die Hauptverhandlung stattfände). -/
  gericht : Hauptverfahrensgericht
  /-- Z 5: das Höchstmaß der für die Straftat angedrohten Freiheitsstrafe in Monaten. -/
  hoechststrafeMonate : Nat
  /-- Z 5: ein Fall des § 129 Abs 2 Z 1 oder des § 164 Abs 4 StGB. -/
  ausnahmeStgb : Bool
  /-- Z 6: das Rechtsmittel richtet sich gegen ein Urteil des Schöffen- oder Geschworenengerichts. -/
  urteilSchoeffenOderGeschworenengericht : Bool
  deriving DecidableEq, Repr

/-- § 61 Abs 1 Z 3 bis 5: Wäre in der Hauptverhandlung Verteidigung notwendig? Bei der Unterbringung nach §§ 22 und 23 StGB (Z 3), vor dem Schöffen- oder Geschworenengericht (Z 4) und vor dem Einzelrichter des Landesgerichts, wenn die
    angedrohte Freiheitsstrafe drei Jahre (36 Monate) übersteigt und kein Fall des § 129 Abs 2 Z 1 oder § 164 Abs 4 StGB vorliegt (Z 5). Beim Bezirksgericht nicht.
    * @key p61/abs1/z3
    * @key p61/abs1/z4
    * @key p61/abs1/z5 -/
def hauptverhandlungNotwendig (l : Verteidigerlage) : Bool :=
  decide (l.unterbringung = .anstaltNach22Oder23) ||
    decide (l.gericht = .schoeffengericht) || decide (l.gericht = .geschworenengericht) ||
    (decide (l.gericht = .landesgerichtEinzelrichter) && decide (36 < l.hoechststrafeMonate) && !l.ausnahmeStgb)

/-- § 61 Abs 1: Ist die Verteidigung notwendig? `besteht`, wenn ein Fall der Z 1 bis 7 vorliegt (Z 1 und Z 2 im gesamten Verfahren; Z 3 bis 5 in der Hauptverhandlung; Z 5a bei der kontradiktorischen Vernehmung, soweit in der Hauptverhandlung
    nach Z 3 bis 5 notwendige Verteidigung bestünde; Z 6 im Rechtsmittelverfahren gegen ein Urteil des Schöffen- oder Geschworenengerichts; Z 7 beim Antrag auf Erneuerung); sonst `nichtGeregelt` (kein Umkehrschluss).
    * @key p61/abs1/satz1
    * @key p61/abs1/z1
    * @key p61/abs1/z2
    * @key p61/abs1/z5a
    * @key p61/abs1/z6
    * @key p61/abs1/z7 -/
def notwendigeVerteidigung (l : Verteidigerlage) : Ausgang :=
  if l.inHaft || decide (l.unterbringung = .forensischTherapeutischNach21) ||
      (decide (l.stufe = .hauptverhandlung) && hauptverhandlungNotwendig l) ||
      (decide (l.stufe = .kontradiktorischeVernehmung) && hauptverhandlungNotwendig l) ||
      (decide (l.stufe = .rechtsmittelverfahrenGegenUrteil) && l.urteilSchoeffenOderGeschworenengericht) ||
      decide (l.stufe = .erneuerungsantrag) then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0133106): Das Gericht ist zur amtswegigen Beigebung eines Amts- oder Verfahrenshilfeverteidigers (bei Unterbleiben einer Bevollmächtigung oder Antragstellung) nur in den Fällen notwendiger Verteidigung
    verpflichtet: Notwendig `besteht` die Pflicht, sonst ist sie ausgeschlossen.
    * Rechtsprechung zu § 61. -/
def amtswegigeBeigabeNotwendig (notwendig : Ausgang) : Ausgang :=
  match notwendig with
  | .besteht => .besteht
  | .nichtGeregelt => .ausgeschlossen
  | .ausgeschlossen => .ausgeschlossen
  | .offen => .offen

/-- Eine Lage ohne notwendige Verteidigung als Ausgangspunkt der Beispiele. -/
def ohneHaft (g : Hauptverfahrensgericht) (stufe : Verteidigerstufe) (monate : Nat) : Verteidigerlage :=
  { inHaft := false, unterbringung := .keine, stufe := stufe, gericht := g, hoechststrafeMonate := monate, ausnahmeStgb := false,
    urteilSchoeffenOderGeschworenengericht := false }

/-- Z 5, beide Grenzen: Vor dem Einzelrichter des Landesgerichts ist bei 36 Monaten Höchststrafe keine Verteidigung notwendig, bei 37 Monaten ja; bei einem Fall des § 129 Abs 2 Z 1 oder § 164 Abs 4 StGB auch bei 60 Monaten nicht; beim
    Bezirksgericht nie. -/
theorem einzelrichter_grenze_drei_jahre :
    notwendigeVerteidigung (ohneHaft .landesgerichtEinzelrichter .hauptverhandlung 36) = .nichtGeregelt ∧
    notwendigeVerteidigung (ohneHaft .landesgerichtEinzelrichter .hauptverhandlung 37) = .besteht ∧
    notwendigeVerteidigung { ohneHaft .landesgerichtEinzelrichter .hauptverhandlung 60 with ausnahmeStgb := true } = .nichtGeregelt ∧
    notwendigeVerteidigung (ohneHaft .bezirksgericht .hauptverhandlung 120) = .nichtGeregelt := by
  decide

/-- Beispiele zu Z 1 bis 7: Haft und Unterbringung nach § 21 StGB gelten im ganzen Verfahren; Schöffen- und Geschworenengericht in der Hauptverhandlung; die Unterbringung nach §§ 22 und 23 StGB nur in der Hauptverhandlung
    (Ermittlungsverfahren: nein); die kontradiktorische Vernehmung folgt der Hauptverhandlung; Rechtsmittel gegen ein Urteil des Schöffengerichts und der Antrag auf Erneuerung. -/
theorem notwendig_beispiele :
    notwendigeVerteidigung { ohneHaft .bezirksgericht .ermittlungsverfahren 0 with inHaft := true } = .besteht ∧
    notwendigeVerteidigung { ohneHaft .bezirksgericht .ermittlungsverfahren 0 with unterbringung := .forensischTherapeutischNach21 } = .besteht ∧
    notwendigeVerteidigung { ohneHaft .bezirksgericht .ermittlungsverfahren 0 with unterbringung := .anstaltNach22Oder23 } = .nichtGeregelt ∧
    notwendigeVerteidigung { ohneHaft .bezirksgericht .hauptverhandlung 0 with unterbringung := .anstaltNach22Oder23 } = .besteht ∧
    notwendigeVerteidigung (ohneHaft .schoeffengericht .hauptverhandlung 0) = .besteht ∧
    notwendigeVerteidigung (ohneHaft .geschworenengericht .hauptverhandlung 0) = .besteht ∧
    notwendigeVerteidigung (ohneHaft .schoeffengericht .ermittlungsverfahren 0) = .nichtGeregelt ∧
    notwendigeVerteidigung (ohneHaft .schoeffengericht .kontradiktorischeVernehmung 0) = .besteht ∧
    notwendigeVerteidigung (ohneHaft .bezirksgericht .kontradiktorischeVernehmung 100) = .nichtGeregelt ∧
    notwendigeVerteidigung (ohneHaft .landesgerichtEinzelrichter .kontradiktorischeVernehmung 40) = .besteht ∧
    notwendigeVerteidigung { ohneHaft .bezirksgericht .rechtsmittelverfahrenGegenUrteil 0 with urteilSchoeffenOderGeschworenengericht := true } = .besteht ∧
    notwendigeVerteidigung (ohneHaft .bezirksgericht .rechtsmittelverfahrenGegenUrteil 0) = .nichtGeregelt ∧
    notwendigeVerteidigung (ohneHaft .bezirksgericht .erneuerungsantrag 0) = .besteht ∧
    amtswegigeBeigabeNotwendig .besteht = .besteht ∧ amtswegigeBeigabeNotwendig .nichtGeregelt = .ausgeschlossen ∧
    amtswegigeBeigabeNotwendig .offen = .offen := by
  decide

/-- Rechtsprechung (RS0125706): Bei Verteidigerzwang in der Hauptverhandlung (Z 4 und 5), wenn das Beweisverfahren durch eine kontradiktorische Vernehmung vorweggenommen wird, kann der Angeklagte geltend machen, dass er nicht rechtzeitig,
    ausdrücklich und verständlich auf den Wert des Rechtsbeistands und sein Recht auf Beigebung eines Verfahrenshilfeverteidigers hingewiesen wurde. `besteht`, wenn alle drei Voraussetzungen vorliegen und der Hinweis fehlt; sonst `nichtGeregelt`.
    * Rechtsprechung zu § 61 Abs 1 Z 4 und 5. -/
def belehrungsmangelRuegefaehig (verteidigerzwangInHauptverhandlung beweisverfahrenVorweggenommen hinweisErteilt : Bool) : Ausgang :=
  if verteidigerzwangInHauptverhandlung && beweisverfahrenVorweggenommen && !hinweisErteilt then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0126676): Nichtigkeit (Z 1a) liegt vor, wenn der Angeklagte nicht während der ganzen Hauptverhandlung durch einen Verteidiger vertreten war, obwohl das zwingend vorgeschrieben war; auf Bevollmächtigung oder Bestellung
    kommt es nicht an, nur auf die Vertretung. `besteht`, wenn notwendige Verteidigung und eine Lücke in der Vertretung; sonst `nichtGeregelt`.
    * Rechtsprechung zu § 62. -/
def nichtigkeitOhneVerteidiger (verteidigungNotwendig : Bool) (verteidigerWaehrendGanzerHauptverhandlung : Bool) : Ausgang :=
  if verteidigungNotwendig && !verteidigerWaehrendGanzerHauptverhandlung then .besteht else .nichtGeregelt

/-- Beispiele zur Rechtsprechung. -/
theorem belehrung_nichtigkeit_beispiele :
    belehrungsmangelRuegefaehig true true false = .besteht ∧ belehrungsmangelRuegefaehig true true true = .nichtGeregelt ∧
    belehrungsmangelRuegefaehig true false false = .nichtGeregelt ∧ belehrungsmangelRuegefaehig false true false = .nichtGeregelt ∧
    nichtigkeitOhneVerteidiger true false = .besteht ∧ nichtigkeitOhneVerteidiger true true = .nichtGeregelt ∧
    nichtigkeitOhneVerteidiger false false = .nichtGeregelt := by
  decide

/-! ## § 61 Abs 2: Verfahrenshilfeverteidiger -/

/-- § 61 Abs 2 Satz 1: Das Gericht hat die Beigebung eines Verteidigers zu beschließen, wenn der Beschuldigte außerstande ist, die gesamten Kosten der Verteidigung ohne Beeinträchtigung des einfachen Unterhalts zu tragen (`ausserstande`),
    auf seinen Antrag (oder, in den Fällen der Z 2 des Abs 1, nach Ermessen des Gerichts von Amts wegen) und wenn und soweit die Beigebung im Interesse der Rechtspflege erforderlich ist (`erforderlich`). Sind alle erfüllt, `besteht` die Pflicht;
    fehlt eine, sagt der Satz nichts (`nichtGeregelt`, das Amtsverteidigerverfahren des Abs 3 bleibt); Feststehend schlägt offen.
    * @key p61/abs2/satz1 -/
def verfahrenshilfeBeizugeben (ausserstande : Wertung) (antragGestellt unterbringungNach21 : Bool) (ermessenVonAmtswegen erforderlich : Wertung) : Ausgang :=
  let ausloeser : Wertung := if antragGestellt then .ja else if unterbringungNach21 then ermessenVonAmtswegen else .nein
  vonWertungHinreichend (Wertung.und ausserstande (Wertung.und ausloeser erforderlich))

/-- Rechtsprechung (RS0127077): Verfahrenshilfe ist nur für formell beachtliche Erneuerungsanträge zu gewähren, nicht für von vornherein (offenkundig) aussichtslose. Notwendige Bedingungen: ohne die formelle Beachtlichkeit oder bei
    offenkundiger Aussichtslosigkeit `ausgeschlossen`; sind sie erfüllt, entscheidet allein nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 61 Abs 1 Z 7 und Abs 2. -/
def verfahrenshilfeErneuerung (formellBeachtlich : Bool) (offenkundigAussichtslos : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und (Wertung.ofBool formellBeachtlich) (Wertung.nicht offenkundigAussichtslos))

/-- § 61 Abs 2 Satz 2 Z 2: Der Beschuldigte ist schutzbedürftig, weil er blind, gehörlos, hochgradig seh-, hör- oder sprachbehindert ist (lit a) oder an einer psychischen Krankheit oder einer vergleichbaren Beeinträchtigung seiner
    Entscheidungsfähigkeit leidet (lit b), und er deshalb nicht in der Lage ist, sich selbst zu verteidigen (Schlussteil).
    * @key p61/abs2/z2/satz1
    * @key p61/abs2/z2/lita
    * @key p61/abs2/z2/litb
    * @key p61/abs2/z2/s1 -/
def schutzbeduerftigNachZ2 (sinnesbehinderung beeintraechtigteEntscheidungsfaehigkeit nichtInDerLageSichZuVerteidigen : Wertung) : Wertung :=
  Wertung.und (Wertung.oder sinnesbehinderung beeintraechtigteEntscheidungsfaehigkeit) nichtInDerLageSichZuVerteidigen

/-- § 61 Abs 2 Satz 2: Die Beigebung ist in diesem Sinn jedenfalls erforderlich: in den Fällen des Abs 1 (Z 1), bei Schutzbedürftigkeit (Z 2), für das Rechtsmittelverfahren auf Grund einer Anmeldung einer Berufung (Z 3) und bei schwieriger
    Sach- oder Rechtslage (Z 4). Hinreichende Fälle: `besteht`, wenn einer vorliegt; sonst sagt der Satz nichts (`nichtGeregelt`); die Erforderlichkeit kann sich aus anderen Gründen ergeben. Ist offen, ob ein Fall des Abs 1 vorliegt (`notwendigNachAbs1 = .offen`), ist diese
    Wertung offen (nicht „nein“).
    * @key p61/abs2/satz2
    * @key p61/abs2/z1
    * @key p61/abs2/z3
    * @key p61/abs2/z4 -/
def erforderlichJedenfalls (notwendigNachAbs1 : Ausgang) (schutzbeduerftig : Wertung) (berufungAngemeldet : Bool) (schwierigeSachOderRechtslage : Wertung) : Ausgang :=
  vonWertungHinreichend
    (Wertung.oder (match notwendigNachAbs1 with | .besteht => .ja | .offen => .offen | .nichtGeregelt | .ausgeschlossen => .nein)
      (Wertung.oder schutzbeduerftig (Wertung.oder (Wertung.ofBool berufungAngemeldet) schwierigeSachOderRechtslage)))

/-- Beispiele zu Abs 2: Alle Voraussetzungen erfüllt: Beigabe; ohne Antrag nur bei Unterbringung nach § 21 StGB nach Ermessen; offen bleibt offen, außer ein feststehendes Fehlen; die Erforderlichkeit jedenfalls bei Haft, Berufung,
    Schutzbedürftigkeit oder schwieriger Lage. -/
theorem beigebung_beispiele :
    verfahrenshilfeBeizugeben .ja true false .nein .ja = .besteht ∧ verfahrenshilfeBeizugeben .nein true false .nein .ja = .nichtGeregelt ∧
    verfahrenshilfeBeizugeben .ja false false .ja .ja = .nichtGeregelt ∧ verfahrenshilfeBeizugeben .ja false true .ja .ja = .besteht ∧
    verfahrenshilfeBeizugeben .ja false true .nein .ja = .nichtGeregelt ∧ verfahrenshilfeBeizugeben .ja true false .nein .nein = .nichtGeregelt ∧
    verfahrenshilfeBeizugeben .offen true false .nein .ja = .offen ∧ verfahrenshilfeBeizugeben .nein true false .nein .offen = .nichtGeregelt ∧
    verfahrenshilfeErneuerung true .nein = .nichtGeregelt ∧ verfahrenshilfeErneuerung false .nein = .ausgeschlossen ∧
    verfahrenshilfeErneuerung true .ja = .ausgeschlossen ∧ verfahrenshilfeErneuerung true .offen = .offen := by
  decide

/-- Beispiele zur Erforderlichkeit. -/
theorem erforderlich_beispiele :
    schutzbeduerftigNachZ2 .ja .nein .ja = .ja ∧ schutzbeduerftigNachZ2 .nein .ja .ja = .ja ∧ schutzbeduerftigNachZ2 .ja .ja .nein = .nein ∧
    schutzbeduerftigNachZ2 .nein .nein .ja = .nein ∧ schutzbeduerftigNachZ2 .ja .nein .offen = .offen ∧
    erforderlichJedenfalls .besteht .nein false .nein = .besteht ∧ erforderlichJedenfalls .nichtGeregelt .ja false .nein = .besteht ∧
    erforderlichJedenfalls .nichtGeregelt .nein true .nein = .besteht ∧ erforderlichJedenfalls .nichtGeregelt .nein false .ja = .besteht ∧
    erforderlichJedenfalls .nichtGeregelt .nein false .nein = .nichtGeregelt ∧ erforderlichJedenfalls .nichtGeregelt .offen false .nein = .offen ∧
    erforderlichJedenfalls .offen .nein false .nein = .offen ∧ erforderlichJedenfalls .offen .ja false .nein = .besteht ∧ erforderlichJedenfalls .offen .nein true .nein = .besteht ∧
    erforderlichJedenfalls .ausgeschlossen .nein false .nein = .nichtGeregelt := by
  decide

/-! ## § 61 Abs 3 und 4: Aufforderung, Amtsverteidiger, Geltung -/

/-- Der nächste Schritt nach § 61 Abs 3. -/
inductive Beigabe where
  /-- Satz 1: Beschuldigter und gesetzlicher Vertreter sind aufzufordern, einen Verteidiger zu bevollmächtigen oder die Beigebung eines Verfahrenshilfeverteidigers zu beantragen. -/
  | auffordern
  /-- Satz 2: Das Gericht gibt von Amts wegen einen Amtsverteidiger bei, dessen Kosten der Beschuldigte trägt. -/
  | amtsverteidiger
  /-- Satz 2 letzter Teil: Die Voraussetzungen des Abs 2 erster Satz liegen vor; es ist nach Abs 2 vorzugehen. -/
  | nachAbs2
  /-- Der Absatz sagt in dieser Lage nichts. -/
  | nichtGeregelt
  /-- Es hängt von der offenen Wertung zu Abs 2 ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 61 Abs 3: In den Fällen des Abs 1 (`notwendig`) sind der Beschuldigte und sein gesetzlicher Vertreter zuerst aufzufordern (Satz 1). Ist aufgefordert und bevollmächtigt weder der Beschuldigte noch sein gesetzlicher Vertreter einen
    Verteidiger, gibt das Gericht von Amts wegen einen Amtsverteidiger bei, soweit nicht die Voraussetzungen des Abs 2 erster Satz vorliegen (Satz 2; dann nach Abs 2, `voraussetzungenAbs2`). Wer bevollmächtigt hat, braucht nichts mehr.
    * @key p61/abs3/satz1
    * @key p61/abs3/satz2 -/
def beigabe (notwendig : Bool) (aufgefordert bevollmaechtigt : Bool) (voraussetzungenAbs2 : Wertung) : Beigabe :=
  if !notwendig then .nichtGeregelt
  else if !aufgefordert then .auffordern
  else if bevollmaechtigt then .nichtGeregelt
  else match voraussetzungenAbs2 with
    | .ja => .nachAbs2
    | .nein => .amtsverteidiger
    | .offen => .offen

/-- Wofür die Beigebung eines Verfahrenshilfeverteidigers (Abs 4) gilt. -/
inductive Folgeabschnitt where
  | weiteresVerfahrenBisRechtskraft
  | nichtigkeitsbeschwerdeZurWahrungDesGesetzes
  | erneuerungDesStrafverfahrens
  | andererGegenstand
  deriving DecidableEq, Repr

/-- § 61 Abs 4: Die Beigebung eines Verfahrenshilfeverteidigers gilt, wenn das Gericht nicht im Einzelnen etwas anderes anordnet (`anderesAngeordnet`), für das gesamte weitere Verfahren bis zu dessen rechtskräftigem Abschluss und für ein
    Verfahren auf Grund einer zur Wahrung des Gesetzes ergriffenen Nichtigkeitsbeschwerde oder eines Antrags auf Erneuerung; für anderes sagt der Absatz nichts.
    * @key p61/abs4 -/
def beigebungGilt (anderesAngeordnet : Wertung) (f : Folgeabschnitt) : Ausgang :=
  match f with
  | .andererGegenstand => .nichtGeregelt
  | _ => vonWertungHinreichend (Wertung.nicht anderesAngeordnet)

/-- Beispiele zu Abs 3 und 4. -/
theorem abs3_beispiele :
    beigabe true false false .nein = .auffordern ∧ beigabe true true false .nein = .amtsverteidiger ∧ beigabe true true false .ja = .nachAbs2 ∧
    beigabe true true false .offen = .offen ∧ beigabe true true true .nein = .nichtGeregelt ∧ beigabe false true false .nein = .nichtGeregelt ∧
    beigabe false false false .ja = .nichtGeregelt ∧
    beigebungGilt .nein .weiteresVerfahrenBisRechtskraft = .besteht ∧ beigebungGilt .nein .nichtigkeitsbeschwerdeZurWahrungDesGesetzes = .besteht ∧
    beigebungGilt .nein .erneuerungDesStrafverfahrens = .besteht ∧ beigebungGilt .ja .weiteresVerfahrenBisRechtskraft = .nichtGeregelt ∧
    beigebungGilt .offen .erneuerungDesStrafverfahrens = .offen ∧ beigebungGilt .nein .andererGegenstand = .nichtGeregelt := by
  decide

/-! ## § 62: Bestellung -/

/-- § 62 Abs 1 Satz 1: Hat das Gericht die Beigebung beschlossen, hat es den Ausschuss der nach seinem Sitz zuständigen Rechtsanwaltskammer zu benachrichtigen, damit dieser einen Rechtsanwalt bestelle.
    * @key p62/abs1/satz1 -/
def kammerZuBenachrichtigen (beigebungBeschlossen : Bool) : Ausgang := if beigebungBeschlossen then .besteht else .nichtGeregelt

/-- § 62 Abs 1 Satz 2: Der Ausschuss hat Wünschen des Beschuldigten zur Auswahl der Person im Einvernehmen mit dem namhaft gemachten Rechtsanwalt nach Möglichkeit zu entsprechen: Pflicht, wenn ein Wunsch vorliegt, der
    Rechtsanwalt einverstanden ist und es möglich ist; ist es nicht möglich, entfällt die Pflicht (`ausgeschlossen`); ohne Wunsch oder Einvernehmen sagt der Satz nichts.
    * @key p62/abs1/satz2 -/
def wunschZuEntsprechen (wunschGeaeussert einvernehmenMitRechtsanwalt : Bool) (moeglich : Wertung) : Ausgang :=
  if wunschGeaeussert && einvernehmenMitRechtsanwalt then vonWertungAusloesend moeglich else .nichtGeregelt

/-- § 62 Abs 2: In dringenden Fällen kann der Vorsteher des Gerichts auch bei Gericht tätige, zum Richteramt befähigte Personen mit ihrer Zustimmung zu Verteidigern bestellen. Alle Voraussetzungen sind notwendig:
    Fehlt eine, ist die Bestellung ausgeschlossen; liegen alle vor, besteht die Befugnis (kein Zwang, „kann“).
    * @key p62/abs2 -/
def gerichtsangehoerigeBestellbar (dringend : Wertung) (beiGerichtTaetig zumRichteramtBefaehigt zugestimmt : Bool) : Ausgang :=
  vonWertungAusloesend (Wertung.und dringend (Wertung.ofBool (beiGerichtTaetig && zumRichteramtBefaehigt && zugestimmt)))

/-- § 62 Abs 2a Satz 1: Beigebung und Bestellung haben unverzüglich, jedenfalls aber vor der nächstfolgenden Vernehmung des Beschuldigten, Tatrekonstruktion oder Gegenüberstellung, zu der er beigezogen wird, zu erfolgen. Erfüllt
    (`ja`), wenn die Bestellung (Zeitpunkt) vor dem Beginn der nächsten solchen Maßnahme liegt und unverzüglich war; liegt sie am oder nach dem Beginn, nicht (`nein`).
    * @key p62/abs2a/satz1 -/
def bestellungRechtzeitig (bestellt massnahmeBeginn : Zeitpunkt) (unverzueglich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (bestellt.minuten < massnahmeBeginn.minuten))) unverzueglich

/-- § 62 Abs 2a Satz 2: Vor der Durchführung ist dem Verteidiger eine angemessene Vorbereitungsfrist zu gewähren, soweit nicht besondere Umstände befürchten lassen, dass weiteres Zuwarten den Zweck der Ermittlungen gefährden würde.
    * @key p62/abs2a/satz2 -/
def vorbereitungsfristZuGewaehren (zweckGefaehrdet : Wertung) : Ausgang := vonWertungAusloesend (Wertung.nicht zweckGefaehrdet)

/-- § 62 Abs 3: Mehreren Beschuldigten kann ein gemeinsamer Verteidiger beigegeben und bestellt werden, es sei denn, dass ein Interessenskonflikt besteht oder einer der Beschuldigten oder der Verteidiger gesonderte Vertretung verlangt.
    Besteht der Konflikt oder wird gesonderte Vertretung verlangt, `ausgeschlossen` (feststehend schlägt offen); sonst besteht die Befugnis bei mehreren Beschuldigten; bei einem einzigen Beschuldigten sagt der Absatz nichts.
    * @key p62/abs3 -/
def gemeinsamerVerteidiger (mehrereBeschuldigte : Bool) (interessenskonflikt : Wertung) (gesonderteVertretungVerlangt : Bool) : Ausgang :=
  if !mehrereBeschuldigte then .nichtGeregelt
  else if gesonderteVertretungVerlangt then .ausgeschlossen
  else vonWertungAusloesend (Wertung.nicht interessenskonflikt)

/-- § 62 Abs 4: Beigebung und Bestellung erlöschen jedenfalls mit dem Einschreiten eines bevollmächtigten Verteidigers (§ 58 Abs 2). Ohne das Einschreiten sagt der Absatz nichts über ein anderes Erlöschen.
    * @key p62/abs4 -/
def erloeschen (bevollmaechtigterVerteidigerEingeschritten : Bool) : Ausgang := if bevollmaechtigterVerteidigerEingeschritten then .besteht else .nichtGeregelt

/-- Beispiele zur Bestellung. Bestellt um 9:59 Uhr, Vernehmung um 10:00 Uhr: rechtzeitig; um 10:00 Uhr selbst nicht. -/
theorem verteidigerbestellung_beispiele :
    kammerZuBenachrichtigen true = .besteht ∧ kammerZuBenachrichtigen false = .nichtGeregelt ∧
    wunschZuEntsprechen true true .ja = .besteht ∧ wunschZuEntsprechen true true .nein = .ausgeschlossen ∧ wunschZuEntsprechen true true .offen = .offen ∧
    wunschZuEntsprechen false true .ja = .nichtGeregelt ∧ wunschZuEntsprechen true false .ja = .nichtGeregelt ∧
    gerichtsangehoerigeBestellbar .ja true true true = .besteht ∧ gerichtsangehoerigeBestellbar .nein true true true = .ausgeschlossen ∧
    gerichtsangehoerigeBestellbar .ja false true true = .ausgeschlossen ∧ gerichtsangehoerigeBestellbar .ja true false true = .ausgeschlossen ∧
    gerichtsangehoerigeBestellbar .ja true true false = .ausgeschlossen ∧ gerichtsangehoerigeBestellbar .offen true true true = .offen ∧
    bestellungRechtzeitig (Zeitpunkt.um ⟨2026, 12, 14⟩ 9 59) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) .ja = .ja ∧
    bestellungRechtzeitig (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) .ja = .nein ∧
    bestellungRechtzeitig (Zeitpunkt.um ⟨2026, 12, 14⟩ 9 59) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) .offen = .offen ∧
    bestellungRechtzeitig (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 1) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) .offen = .nein ∧
    vorbereitungsfristZuGewaehren .nein = .besteht ∧ vorbereitungsfristZuGewaehren .ja = .ausgeschlossen ∧ vorbereitungsfristZuGewaehren .offen = .offen ∧
    gemeinsamerVerteidiger true .nein false = .besteht ∧ gemeinsamerVerteidiger true .ja false = .ausgeschlossen ∧
    gemeinsamerVerteidiger true .nein true = .ausgeschlossen ∧ gemeinsamerVerteidiger true .offen true = .ausgeschlossen ∧
    gemeinsamerVerteidiger true .offen false = .offen ∧ gemeinsamerVerteidiger false .nein false = .nichtGeregelt ∧
    erloeschen true = .besteht ∧ erloeschen false = .nichtGeregelt := by
  decide +kernel

/-! ## § 63: Fristenlauf -/

/-- Anlass für einen Neulauf der Frist (Abs 1): ein Verteidiger wird beigegeben (mit den Tagen der Zustellung an ihn: Bescheid über seine Bestellung und das Aktenstück, das die Frist in Lauf setzt), der Antrag auf Beigebung wird abgewiesen
    (mit dem Tag der Zustellung des Beschlusses an den Beschuldigten) oder der Antrag ist gestellt und noch unerledigt. -/
inductive Anlass where
  | keiner
  | beigegeben (beigabeTag : Tag) (zustellungBescheid zustellungAkt : Option Tag)
  | antragAbgewiesen (antragTag : Tag) (zustellungBeschluss : Option Tag)
  | antragUnerledigt (antragTag : Tag)
  deriving DecidableEq, Repr

/-- Das Ergebnis des Neulaufs. -/
inductive Neulauf where
  /-- Abs 1 ordnet in dieser Lage keinen Neulauf an. -/
  | nichtGeregelt
  /-- Kein Neulauf, weil der Angeklagte während der gesamten ursprünglichen Frist durch einen Verteidiger vertreten war (OGH RS0116182). -/
  | keinNeulauf
  /-- Die Frist beginnt, sobald die Zustellung erfolgt ist. -/
  | beginntMitZustellung
  /-- Die neue Frist endet an diesem Tag. -/
  | neuesEnde (ende : Tag)
  deriving DecidableEq, Repr

/-- § 63 Abs 1: Wird dem Beschuldigten innerhalb der offen stehenden Frist ein Verteidiger nach § 61 Abs 2 oder 3 beigegeben oder hat er vor Ablauf der Frist die Beigebung beantragt, beginnt die Frist ab dem Zeitpunkt neu zu laufen,
    ab dem dem Verteidiger der Bescheid über seine Bestellung und das Aktenstück oder dem Beschuldigten der den Antrag abweisende Beschluss zugestellt wird. Das Ende der neuen Frist ist das Ende von `tage` Tagen ab dem Tag der Zustellung
    (§ 84 Abs 1 Z 3 und 5, `Fristberechnung84.fristende`); bei zwei Zustellungen zählt die spätere. Liegt der Anlass nach dem ursprünglichen Fristende, ist er nicht „innerhalb“ der Frist (`nichtGeregelt`). War der Angeklagte während der
    gesamten ursprünglichen Frist vertreten, tritt nach RS0116182 kein Neulauf ein. Gilt für jede Frist, auch im Erneuerungsverfahren (RS0133107) und beim Tod des Verteidigers (RS0133493).
    * @key p63/abs1 -/
def neulauf (k : Fristkalender) (beginn : Tag) (tage : Nat) (vertretenWaehrendGanzerFrist : Bool) (a : Anlass) : Neulauf :=
  let ursprungsende := fristende k beginn tage
  let rechtzeitig : Tag → Bool := fun t => decide (t ≤ ursprungsende)
  if vertretenWaehrendGanzerFrist then .keinNeulauf
  else match a with
    | .keiner => .nichtGeregelt
    | .beigegeben b zb za =>
        if !rechtzeitig b then .nichtGeregelt
        else match zb, za with
          | some x, some y => .neuesEnde (fristende k (max x y) tage)
          | _, _ => .beginntMitZustellung
    | .antragAbgewiesen t z =>
        if !rechtzeitig t then .nichtGeregelt
        else match z with
          | some x => .neuesEnde (fristende k x tage)
          | none => .beginntMitZustellung
    | .antragUnerledigt t => if rechtzeitig t then .beginntMitZustellung else .nichtGeregelt

/-- Beispiele: Die Frist von 14 Tagen beginnt am Montag, dem 7. Dezember 2026 (Ende Montag, 21. Dezember). Beigabe am 18. Dezember, Zustellung von Bescheid am 22. und Akt am 23. Dezember: neues Ende 23. Dezember plus 14 Tage, 6. Jänner 2027
    (Feiertag, rückt auf Donnerstag, den 7. Jänner 2027); Antrag am 21. Dezember (letzter Tag) rechtzeitig, am 22. Dezember nicht; der Antrag, noch unerledigt, beginnt mit der Zustellung; war der Angeklagte die ganze Frist vertreten, kein Neulauf. -/
theorem neulauf_beispiele :
    neulauf (argKalender .offen) (tagNr 2026 12 7) 14 false (.beigegeben (tagNr 2026 12 18) (some (tagNr 2026 12 22)) (some (tagNr 2026 12 23))) = .neuesEnde (tagNr 2027 1 7) ∧
    neulauf (argKalender .offen) (tagNr 2026 12 7) 14 false (.beigegeben (tagNr 2026 12 18) (some (tagNr 2026 12 23)) (some (tagNr 2026 12 22))) = .neuesEnde (tagNr 2027 1 7) ∧
    neulauf (argKalender .offen) (tagNr 2026 12 7) 14 false (.beigegeben (tagNr 2026 12 18) (some (tagNr 2026 12 22)) none) = .beginntMitZustellung ∧
    neulauf (argKalender .offen) (tagNr 2026 12 7) 14 false (.antragAbgewiesen (tagNr 2026 12 21) (some (tagNr 2026 12 30))) = .neuesEnde (tagNr 2027 1 13) ∧
    neulauf (argKalender .offen) (tagNr 2026 12 7) 14 false (.antragAbgewiesen (tagNr 2026 12 22) (some (tagNr 2026 12 30))) = .nichtGeregelt ∧
    neulauf (argKalender .offen) (tagNr 2026 12 7) 14 false (.antragUnerledigt (tagNr 2026 12 21)) = .beginntMitZustellung ∧
    neulauf (argKalender .offen) (tagNr 2026 12 7) 14 false (.antragUnerledigt (tagNr 2026 12 22)) = .nichtGeregelt ∧
    neulauf (argKalender .offen) (tagNr 2026 12 7) 14 false (.beigegeben (tagNr 2026 12 22) (some (tagNr 2026 12 23)) (some (tagNr 2026 12 23))) = .nichtGeregelt ∧
    neulauf (argKalender .offen) (tagNr 2026 12 7) 14 true (.antragAbgewiesen (tagNr 2026 12 21) (some (tagNr 2026 12 30))) = .keinNeulauf ∧
    neulauf (argKalender .offen) (tagNr 2026 12 7) 14 false (.antragAbgewiesen (tagNr 2026 12 21) none) = .beginntMitZustellung ∧
    neulauf (argKalender .offen) (tagNr 2026 12 7) 14 false .keiner = .nichtGeregelt := by
  decide +kernel

/-- Ob die Vollmacht zurückgelegt oder gekündigt ist (Abs 2 Satz 1): ausdrücklich gekündigt oder zurückgelegt `besteht`; ein bloßer Antrag auf Verfahrenshilfe ist keine Kündigung (RS0128605: `ausgeschlossen`); der Tod des
    Verteidigers ist weder Kündigung noch Zurücklegung (RS0133493: `ausgeschlossen`); sonst `nichtGeregelt`.
    * Rechtsprechung zu § 63 Abs 2. -/
def vollmachtGekuendigt (ausdruecklichGekuendigtOderZurueckgelegt nurVerfahrenshilfeAntrag verteidigerGestorben : Bool) : Ausgang :=
  if ausdruecklichGekuendigtOderZurueckgelegt then .besteht
  else if nurVerfahrenshilfeAntrag || verteidigerGestorben then .ausgeschlossen
  else .nichtGeregelt

/-- § 63 Abs 2 Satz 1: Wurde durch eine Zustellung an den Verteidiger eine Frist ausgelöst, wird ihr Lauf nicht dadurch unterbrochen oder gehemmt, dass die Vollmacht zurückgelegt oder gekündigt wird: Ist die Frist ausgelöst und die
    Vollmacht gekündigt oder zurückgelegt, ist die Unterbrechung oder Hemmung `ausgeschlossen`; sonst sagt der Satz nichts (`nichtGeregelt`). Ein ausdrückliches Verbot des Beschuldigten (Satz 2) ändert daran nichts (RS0125686: »keinen Einfluss auf den Lauf der Frist«); der Parameter
    `_ausdruecklichUntersagt` wird deshalb nicht gelesen, `verbot_aendert_nur_die_pflicht` beweist die Unerheblichkeit.
    * @key p63/abs2/satz1 -/
def lauf_unterbrochen (fristDurchZustellungAnVerteidigerAusgeloest : Bool) (vollmacht : Ausgang) (_ausdruecklichUntersagt : Bool) : Ausgang :=
  if fristDurchZustellungAnVerteidigerAusgeloest && vollmacht = .besteht then .ausgeschlossen else .nichtGeregelt

/-- § 63 Abs 2 Satz 2: Der Verteidiger hat weiterhin die Interessen des Beschuldigten zu wahren und innerhalb der Frist erforderliche Prozesshandlungen nötigenfalls vorzunehmen, es sei denn, der Beschuldigte hat es ihm ausdrücklich untersagt.
    Pflicht (`besteht`), wenn die Frist durch Zustellung an den Verteidiger ausgelöst und die Vollmacht beendet ist und kein Verbot vorliegt; mit Verbot entfällt die Pflicht (`ausgeschlossen`, RS0125686: der Lauf der Frist bleibt unberührt, siehe
    `lauf_unterbrochen`); sonst `nichtGeregelt`.
    * @key p63/abs2/satz2 -/
def pflichtNachVollmachtsende (fristAusgeloest : Bool) (vollmacht : Ausgang) (ausdruecklichUntersagt : Bool) : Ausgang :=
  if fristAusgeloest && vollmacht = .besteht then (if ausdruecklichUntersagt then .ausgeschlossen else .besteht) else .nichtGeregelt

/-- Rechtsprechung (RS0134798): Die Anzeige der Auflösung des Vollmachtsverhältnisses nach dem Zugang der Ausfertigung in den elektronischen Verfügungsbereich des Wahlverteidigers, aber vor dem gesetzlich fingierten Zustellungszeitpunkt (§ 89d
    Abs 2 GOG) hindert nicht den Beginn des Fristenlaufs: `besteht` (die Frist beginnt zu laufen), wenn die Anzeige nicht vor dem Zugang und vor dem fingierten Zeitpunkt liegt; sonst `nichtGeregelt`.
    * Rechtsprechung zu § 63 Abs 2. -/
def fristbeginnTrotzAufloesung (zugang anzeige fingierteZustellung : Zeitpunkt) : Ausgang :=
  if zugang.minuten ≤ anzeige.minuten && anzeige.minuten < fingierteZustellung.minuten then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 2: Antrag auf Verfahrenshilfe kündigt nicht; Kündigung unterbricht nicht; das Verbot hebt die Pflicht auf, nicht den Lauf; der Tod des Verteidigers ist keine Kündigung; Anzeige zwischen Zugang und Fiktion hindert den
    Fristbeginn nicht. -/
theorem lauf_beispiele :
    vollmachtGekuendigt true false false = .besteht ∧ vollmachtGekuendigt false true false = .ausgeschlossen ∧ vollmachtGekuendigt false false true = .ausgeschlossen ∧
    vollmachtGekuendigt false false false = .nichtGeregelt ∧ vollmachtGekuendigt true true true = .besteht ∧
    lauf_unterbrochen true .besteht false = .ausgeschlossen ∧ lauf_unterbrochen false .besteht false = .nichtGeregelt ∧ lauf_unterbrochen true .ausgeschlossen false = .nichtGeregelt ∧
    pflichtNachVollmachtsende true .besteht false = .besteht ∧ pflichtNachVollmachtsende true .besteht true = .ausgeschlossen ∧
    pflichtNachVollmachtsende false .besteht false = .nichtGeregelt ∧ pflichtNachVollmachtsende true .ausgeschlossen false = .nichtGeregelt ∧
    fristbeginnTrotzAufloesung (Zeitpunkt.um ⟨2026, 12, 14⟩ 9 0) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 15⟩ 0 0) = .besteht ∧
    fristbeginnTrotzAufloesung (Zeitpunkt.um ⟨2026, 12, 14⟩ 9 0) (Zeitpunkt.um ⟨2026, 12, 14⟩ 9 0) (Zeitpunkt.um ⟨2026, 12, 15⟩ 0 0) = .besteht ∧
    fristbeginnTrotzAufloesung (Zeitpunkt.um ⟨2026, 12, 14⟩ 9 0) (Zeitpunkt.um ⟨2026, 12, 15⟩ 0 0) (Zeitpunkt.um ⟨2026, 12, 15⟩ 0 0) = .nichtGeregelt ∧
    fristbeginnTrotzAufloesung (Zeitpunkt.um ⟨2026, 12, 14⟩ 9 0) (Zeitpunkt.um ⟨2026, 12, 14⟩ 8 59) (Zeitpunkt.um ⟨2026, 12, 15⟩ 0 0) = .nichtGeregelt := by
  decide +kernel

/-- Befund (§ 63 Abs 2, RS0125686): Das Verbot des Beschuldigten hebt nur die Pflicht des Verteidigers auf; ob der Lauf der Frist unterbrochen wird, hängt von ihm nicht ab: Die Antwort auf die Frage nach der Unterbrechung ist für jedes
    Verbot dieselbe, die Pflicht ist es nicht. -/
theorem verbot_aendert_nur_die_pflicht (ausgeloest : Bool) (v : Ausgang) :
    lauf_unterbrochen ausgeloest v true = lauf_unterbrochen ausgeloest v false ∧
    pflichtNachVollmachtsende true .besteht true ≠ pflichtNachVollmachtsende true .besteht false := by
  refine ⟨rfl, ?_⟩
  decide

end AustrianLawLean.StPO.Verteidiger
