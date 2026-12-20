import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.GmbHG.Kapitalherabsetzung54
import AustrianLawLean.GmbHG.Haftung25
import AustrianLawLean.Pruefungen.Gesellschaftsvertrag

/-!
# Geschäftsanteile: Umfang, Übertragung, Ersetzung der Zustimmung und Legitimation (§§ 75 bis 78 GmbHG)

Das Modul erfasst den Geschäftsanteil: seinen Umfang nach der übernommenen Stammeinlage, den einen Anteil je Gesellschafter und seine Erhöhung, das Verbot von Indossament, Inhaberurkunden und Dividendenscheinen (§ 75); Übertragbarkeit, Vererblichkeit und den Notariatsakt als notwendige Bedingung der Übertragung und der Verpflichtung zur künftigen Abtretung, die vertraglichen Voraussetzungen (Vinkulierung) und die Verpfändung (§ 76); die Gestattung der Übertragung durch das Gericht, die Anhörung der Geschäftsführer und die Abwendung durch die Gesellschaft binnen eines Monats (§ 77); die Legitimation gegenüber der Gesellschaft durch das Firmenbuch, die Haftung des Erwerbers für rückständige Leistungen und das Erlöschen der Ansprüche gegen den Rechtsvorgänger nach fünf Jahren (§ 78). Wo der Wortlaut und die Rechtsprechung auseinandergehen, rechnet das Modell beide Sichten.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 75 (`NOR12023074`), § 76 (`NOR40233217`), § 77 (`NOR12023076`), § 78 (`NOR12023077`).

Zitate:
* **§ 75 GmbHG:**
  * § 75 Abs 1: „Der Geschäftsanteil jedes Gesellschafters bestimmt sich mangels anderweitiger Festsetzung im Gesellschaftsvertrage nach der Höhe der von ihm übernommenen Stammeinlage.“
  * § 75 Abs 2 Satz 1: „Jedem Gesellschafter steht nur ein Geschäftsanteil zu.“
  * § 75 Abs 2 Satz 2: „Übernimmt ein Gesellschafter nach Errichtung der Gesellschaft eine weitere Stammeinlage, so wird sein bisheriger Geschäftsanteil in dem der erhöhten Stammeinlage entsprechenden Verhältnisse erhöht.“
  * § 75 Abs 3 Satz 1: „Wenn den Gesellschaftern über ihre Beteiligung Urkunden ausgestellt werden, so ist die Übertragung einer solchen Urkunde durch Indossament wirkungslos.“
  * § 75 Abs 3 Satz 2: „Auch dürfen solche Urkunden nicht auf Inhaber lauten.“
  * § 75 Abs 4: „Die Ausstellung von Dividendenscheinen, von deren Einlieferung die Auszahlung des jährlichen Gewinnes abhängig gemacht wird, ist verboten und wirkungslos.“
* **§ 76 GmbHG:**
  * § 76 Abs 1: „Die Geschäftsanteile sind übertragbar und vererblich.“
  * § 76 Abs 2 Satz 1: „Zur Übertragung von Geschäftsanteilen mittels Rechtsgeschäftes unter Lebenden bedarf es eines Notariatsaktes.“
  * § 76 Abs 2 Satz 2: „Der gleichen Form bedürfen Vereinbarungen über die Verpflichtung eines Gesellschafters zur künftigen Abtretung eines Geschäftsanteiles.“
  * § 76 Abs 2 Satz 3: „Im Gesellschaftsvertrag kann die Übertragung von weiteren Voraussetzungen, insbesondere von der Zustimmung der Gesellschaft abhängig gemacht werden.“
  * § 76 Abs 3 Satz 1: „Die Übertragungsbefugnis schließt auch die Befugnis zur vertragsmäßigen Verpfändung in sich.“
  * § 76 Abs 3 Satz 2: „Zu letzterer ist ein Notariatsakt nicht erforderlich.“
* **§ 77 GmbHG:**
  * § 77 Satz 1: „Wenn der Gesellschaftsvertrag bestimmt, daß die Zustimmung der Gesellschaft zur Übertragung des Geschäftsanteiles notwendig ist, so kann, falls diese Zustimmung versagt wird, dem betreffenden Gesellschafter, wenn er die Stammeinlage vollständig eingezahlt hat, von dem Handelsgerichte des Sitzes der Gesellschaft die Übertragung des Geschäftsanteiles gestattet werden, wenn ausreichende Gründe für die Verweigerung der Zustimmung nicht vorliegen und wenn die Übertragung ohne Schädigung der Gesellschaft, der übrigen Gesellschafter und der Gläubiger erfolgen kann.“
  * § 77 Satz 2: „Das Gericht hat vor der Entscheidung die Geschäftsführer zu hören.“
  * § 77 Satz 3: „Auch wenn das Gericht die Zustimmung zur Übertragung erteilt hat, kann diese Übertragung dennoch nicht wirksam stattfinden, wenn die Gesellschaft innerhalb eine Monats nach Rechtskraft der Entscheidung dem betreffenden Gesellschafter mittels rekommandierten Schreibens mitteilt, daß sie die Übertragung des betreffenden Geschäftsanteiles zu den gleichen Bedingungen an einen anderen von ihr bezeichneten Erwerber gestatte.“
* **§ 78 GmbHG:**
  * § 78 Abs 1: „Im Verhältnis zur Gesellschaft gilt nur derjenige als Gesellschafter, der im Firmenbuch als solcher aufscheint.“
  * § 78 Abs 2: „Für die zur Zeit der Anmeldung des Überganges eines Geschäftsanteiles auf diesen rückständigen Leistungen ist der Erwerber zur ungeteilten Hand mit dem Rechtvorgänger verhaftet.“
  * § 78 Abs 3: „Die Ansprüche der Gesellschaft wider den Rechtsvorgänger erlöschen binnen fünf Jahren vom Tage der Anmeldung des Erwerbers.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 75 (7 Treffer), § 76 (119 Treffer), § 77 (4 Treffer), § 78 (17 Treffer). Bei § 75 und § 77 sind alle Treffer gelesen. Bei § 76 sind nur die ersten zehn von 119 Treffern gelesen, die übrigen 109 sind nicht gelesen; bei § 78 nur die ersten zehn von 17, die übrigen 7 sind nicht gelesen. RS0059827 ist Treffer zu § 76 und zu § 78 und steht nur einmal (unter § 76). RI0100166 ist der Rechtssatz eines Oberlandesgerichts (zweite Instanz), nicht des OGH. VwGH und VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 75, OGH **RS0004168** (`ECLI:AT:OGH0002:1984:RS0004168`, 3Ob151/83; 1Ob533/90; 1Ob524/92; 3Ob108/95; 3Ob249/00i; 3Ob238/02z; 3Ob255/02z; 9Ob138/06v; 3Ob83/08i; 6Ob244/12v; 6Ob180/25a; 2026-06-30): »Der Geschäftsanteil des Gesellschafters einer Gesellschaft mit beschränkter Haftung ist der "Inbegriff der Rechte und Pflichten" oder die "Gesamtheit der Rechte", die dem GmbH-Gesellschafter zukommen. Zwischen dem "Geschäftsanteil" dem "Gesellschaftsanteil" oder den "Ansprüchen ...... als Gesellschafter" besteht daher kein Unterschied.« Einordnung: Begriff des Geschäftsanteils (Inbegriff der Rechte und Pflichten); keine Rechenregel, Quelle; das Modell rechnet nur den Umfang nach Abs 1 (`umfang75`).
* § 75, OGH **RS0059883** (`ECLI:AT:OGH0002:1992:RS0059883`, 4Ob550/92; 6Ob180/25a; 2026-06-30): »Zwischen dem Geschäftsanteil als Summe der Anteilsrechte eines Gesellschafters und der Stammeinlage, die einerseits ein bestimmter Bruchteil des Stammkapitals, also eine rein rechnerische Größe, andererseits die diesem Bruchteil entsprechende Vermögensleistung des Gesellschafters ist, muß streng unterschieden werden. Der Wert des Geschäftsanteils bestimmt sich daher nicht nach der Summe der Stammeinlage, sondern nach dem bei einer Übertragung bzw einem exekutiven Verkauf erzielbaren Preis.« Einordnung: Unterscheidet Geschäftsanteil und Stammeinlage; der Wert des Anteils bestimmt sich nach dem erzielbaren Preis. Das geht über den Wortlaut hinaus (Wert, nicht Umfang) und ist nicht gerechnet; `umfang75` rechnet nur den Umfang.
* § 75, OGH **RS0060059** (`ECLI:AT:OGH0002:1979:RS0060059`, 5Ob764/78; 1Ob2085/96s; 6Ob143/16x; 6Ob55/18h; 2019-01-24): »Der Grundsatz der Gleichbehandlung der Gesellschafter ist zwar im Gesetz nicht ausdrücklich ausgesprochen, verlangt aber, dasss in gleicher Rechtsposition befindliche Gesellschafter gleich behandelt werden, dh Anspruch auf gleiche Rechte und Pflichten haben, doch ist darin keineswegs das Gebot einer schematischen Gleichbehandlung aller Gesellschafter, sondern das Verbot ihrer willkürlichen Ungleichbehandlung zu sehen, die bei einer redlichen und vernünftigen Beurteilung nicht gerechtfertigt erscheint.« Einordnung: Gleichbehandlungsgrundsatz; nicht modelliert.
* § 75, OGH **RS0126313** (`ECLI:AT:OGH0002:2010:RS0126313`, 3Ob86/10h; 2010-10-13): »Sind bei Erhöhung des Stammkapitals einer GmbH aus Gesellschaftsmitteln (nominelle Kapitalerhöhung) die in der Bilanz ausgewiesenen, in Stammkapital umgewandelten Rücklagen nicht ausreichend werthaltig, besteht für die Gesellschafter gegenüber der GmbH dennoch keine Einlagenverpflichtung (zur realen Kapitalaufbringung) durch Zahlung des Fehlbetrags analog den Sacheinlagevorschriften (§§ 6a, 10, 10a GmbHG).« Einordnung: Nominelle Kapitalerhöhung, keine Einlagepflicht für den Fehlbetrag; betrifft §§ 6a, 10 und 10a, nicht modelliert.
* § 75, OGH **RS0059732** (`ECLI:AT:OGH0002:1974:RS0059732`, 4Ob596/73; 1974-02-05): »Zulässig ist ein Austritt eines Gesellschafters unter Zurücklassung der Stammeinlage und des damit verbundenen (§ 75 GmbHG) Geschäftsanteiles oder unter Übertragung des Geschäftsanteiles an andere Personen.« Einordnung: Austritt unter Zurücklassung oder Übertragung des Anteils; der Austritt ist kein Gegenstand der §§ 75 bis 78, nicht modelliert.
* § 75, OGH **RS0103264** (`ECLI:AT:AUSL000:1956:RS0103264`, IIZB11/56; 1956-10-09): »Ist eine GmbH von zwei für einen und denselben Dritten handelnden Mittelspersonen gegründet, aber ins Handelsregister eingetragen worden, so kann sie nicht von Amts wegen gelöscht werden, gleichviel, ob es sich um eine Scheingründung oder um die eine Gründung durch Personen handelt, die für Rechnung eines und desselben Dritten tätig geworden sind (sogenannte Strohmänner).« Einordnung: Ausländische Entscheidung (ECLI mit Kennung AUSL) zur Gründung durch Strohmänner; nicht modelliert.
* § 75, OGH **RS0009269** (`ECLI:AT:OGH0002:1954:RS0009269`, 2Ob429/54; 1954-06-09): »Der Anteil an einer ausländischen GesmbHG, die eine Forderung gegen einen inländischen Schuldner hat, ist kein inländisches Vermögen des einzelnen Gesellschafters i. S. des § 99 JN ( unter Ablehnung der Entscheidung ZBl 1932,150 )« Einordnung: Inländisches Vermögen nach § 99 JN; Zuständigkeit, nicht modelliert.
* § 76, OGH **RS0048140** (`ECLI:AT:OGH0002:1992:RS0048140`, 3Ob522/92; 9Ob2039/96k; 7Ob2412/96y; 1Ob2410/96k; 2Ob218/99v; 6Ob78/13h; 9Ob63/25t; 8Ob36/26s; 2026-09-24): »Die Annahme einer mit Belastungen verbundenen Schenkung wird im allgemeinen nur dann dem Kindeswohl entsprechen, wenn der Wert der geschenkten Sache die Belastungen eindeutig übersteigt. Dies ist aber bei der Schenkung von GmbH - Anteilen auch dann nicht der Fall, wenn der Geschenkgeber die Haftung für die noch ausstehenden Stammeinlagen übernimmt, da - abgesehen vom Risiko der Einbringlichkeit - der Geschenknehmer allenfalls auch zu Aufbringung der von einem anderen Gesellschafter nicht voll eingezahlten Stammeinlage herangezogen werden könnte.« Einordnung: Schenkung von Anteilen an Minderjährige und Kindeswohl; Pflegschaftsrecht, nicht modelliert.
* § 76, OGH **RS0123221** (`ECLI:AT:OGH0002:2008:RS0123221`, 6Ob7/08k; 6Ob224/23v; 6Ob135/24g; 2025-09-16): »Die konkludente Genehmigung der Abtretung vinkulierter Geschäftsanteile ist zulässig (so schon 3 Ob 601/90 = ecolex 1991, 394). Für die Zustimmung der Generalversammlung zu den Abtretungsverträgen genügt einfache Mehrheit, wenn nichts anderes im Gesellschaftsvertrag der Beklagten bestimmt ist. Bei Einigkeit aller Gesellschafter sind jedoch weder eine Gesellschafterversammlung noch ein schriftliches Beschlussverfahren erforderlich.« Einordnung: Zustimmung zur Abtretung vinkulierter Anteile: konkludent zulässig, einfache Mehrheit mangels anderer Regel im Vertrag, bei Einigkeit aller ohne Versammlung. Geht über den Wortlaut des Abs 2 Satz 3 hinaus (der Text sagt nicht, wer zustimmt); gerechnet in `zustimmungDurchBeschluss76` (ohne die konkludente Genehmigung).
* § 76, OGH **RS0060234** (`ECLI:AT:OGH0002:1990:RS0060234`, 1Ob519/90; 6Ob542/90; 9Ob165/02h; 6Ob112/06y; 6Ob150/08i; 6Ob1/10f; 6Ob63/10y; 6Ob180/17i; 6Ob63/20p; 6Ob198/20s; 6Ob94/25d; 2025-07-03): »Zweck des Formgebotes ist nicht bloß die Immobilisierung der Geschäftsanteile, sondern auch die Nötigung des Interessenten zur reiflichen Überlegung und die möglichst weitgehende Evidenzhaltung der Gesellschafter. Die Einräumung der Gesellschafterstellung als tatsächliche Ausführung des Verpflichtungsgeschäftes darf sich nicht auf eine bloße Leerfloskel beschränken, soll das Formgebot seines Sinngehaltes nicht gänzlich beraubt werden. Die tatsächliche Ausführung des Verpflichtungsgeschäftes setzt vor allem voraus, dass der Käufer die Mitgliedschaftsrechte bereits tatsächlich längere Zeit ausgeübt hat.« Einordnung: Zweck des Formgebots; die tatsächliche Ausführung eines Verpflichtungsgeschäfts setzt vor allem längere Ausübung der Mitgliedschaftsrechte voraus. Siehe Spannung zur Heilung; `formerfordernis76` (Sicht der Rechtsprechung).
* § 76, OGH **RS0060244** (`ECLI:AT:OGH0002:1976:RS0060244`, 1Ob530/76 (1Ob531/76); 4Ob517/80; 5Ob690/81; 7Ob598/82; 8Ob624/84 (8Ob625/84); 8Ob663/86; 8Ob565/87; 1Ob519/90; 4Ob99/99h; 5Ob41/01t; 7Ob287/03m; 7Ob110/04h; 6Ob121/05w; 6Ob150/08i; 6Ob1/10f; 6Ob63/10y; 6Ob214/16p; 6Ob180/17i; 6Ob198/20s; 6Ob66/23h; 6Ob94/25d; 2025-07-03): »Das Formerfordernis beruht darauf, dass die Geschäftsanteile nicht zum Gegenstand des Handelsverkehrs werden sollen; insbesondere sollen sie nicht in den Börsenverkehr geraten und nicht zum Gegenstand der Agiotage werden; das Formerfordernis dient außerdem der Beweissicherung.« Einordnung: Zweck des Formerfordernisses (kein Handelsverkehr, Beweissicherung); keine Rechenregel, Quelle.
* § 76, OGH **RS0059827** (`ECLI:AT:OGH0002:1956:RS0059827`, 7Ob305/56; 2Ob341/58; 4Ob511/76 (4Ob512/76); 6Ob812/77 (6Ob813/77); 4Ob536/79; 6Ob36/85; 5Ob541/87; 1Ob533/90; 6Ob1013/92; 6Ob199/09x; 6Ob167/17b; 15Os58/21z; 6Ob224/23v; 2024-11-06): »Nach Lehre und Rechtsprechung wirkt die Eintragung im Anteilbuch deklarativ und bezieht sich nur auf das Verhältnis zwischen Gesellschafter und Gesellschaft. Ihr gegenüber ist nur der zur Ausübung der Gesellschafterrechte legitimiert, der im Anteilbuch eingetragen ist. Außerhalb der Gesellschaft vollzieht sich die Übertragung der Gesellschafterrechte, die mit dem Geschäftsanteil verbunden sind, bei Einhaltung der Formvorschrift des § 76 durchaus rechtswirksam unabhängig von der Eintragung im Anteilbuch (vgl auch 1 Ob 752/54).« Einordnung: Ergangen zum früheren Anteilbuch (der geltende § 78 Abs 1 nennt das Firmenbuch); die Übertragung ist außerhalb der Gesellschaft unabhängig von der Eintragung wirksam. Im Modell rechnet `uebertragung76` ohne Eintragung, `gesellschafterGegenueberGesellschaft78` nur das Verhältnis zur Gesellschaft; die Übertragung auf das Firmenbuch ist eine **Analogie**. Auch zu § 78 verzeichnet.
* § 76, OGH **RS0115336** (`ECLI:AT:OGH0002:2001:RS0115336`, 5Ob41/01t; 7Ob203/06p; 2Ob134/07f; 6Ob1/10f; 10Ob22/13b; 12Os60/18t; 6Ob59/20z; 6Ob240/20t; 6Ob66/23h; 2024-02-21): »Nach ständiger Rechtsprechung gilt das Formgebot des Notariatsaktes gemäß § 76 Abs 2 GmbHG sowohl für das Verpflichtungsgeschäft als auch für das Verfügungsgeschäft (6 Ob 241/99f, 6 Ob 241/98d, 7 Ob 2350/96f, 6 Ob 640/91 uva).« Einordnung: Formgebot für Verpflichtungs- und Verfügungsgeschäft; bestätigt `formerfordernis76` für Übertragung (Satz 1) und Verpflichtung zur künftigen Abtretung (Satz 2), Quelle.
* § 76, OGH **RS0134718** (`ECLI:AT:OGH0002:2024:RS0134718`, 6Ob66/23h; 2024-02-21): »Bei treuhändig gehaltenen GmbH-Geschäftsanteilen unterliegt die Übertragung der Treugeberstellung der Formpflicht des § 76 Abs 2 GmbHG.« Einordnung: Die Übertragung der Treugeberstellung ist formpflichtig; der Wortlaut nennt sie nicht. Siehe Spannung zur Treugeberstellung; `formerfordernis76`.
* § 76, OGH **RS0010442** (`ECLI:AT:OGH0002:1988:RS0010442`, 8Ob565/87; 2Ob597/88; 6Ob100/97t; 6Ob241/99f; 10Ob78/00v; 8Ob259/02z; 7Ob287/03m; 7Ob203/06p; 9Ob138/06v; 6Ob1/10f; 2Ob67/14p; 6Ob63/14d; 14Os116/21x; 6Ob66/23h; 2024-02-21): »Das Formgebot des § 76 Abs 2 GmbHG findet auf den Treuhandvertrag und die dem Treuhänder und dem Treugeber daraus typischerweise erwachsenden Verpflichtungen - so etwa für die im Regelfall auch ohne besondere Abrede im Treuhandvertrag aus § 1009 ABGB folgende Rückübertragungsverpflichtung des Treuhänders - keine Anwendung (unter Bezugnahme auf Lessiak "Formgebundenheit der Übertragung von GmbH-Anteilen im Treuhandverhältnis?" in GesRZ 1988, Heft 4).« Einordnung: Der Treuhandvertrag selbst ist nicht formpflichtig; der Wortlaut ebenso (kein Fall des Abs 2): `formerfordernis76` gibt in beiden Sichten ‚nicht geregelt‘ (`form76_beispiele`).
* § 76, OGH **RS0060256** (`ECLI:AT:OGH0002:1956:RS0060256`, Rkv8/56; 4Ob517/80; 5Ob690/81; 8Ob663/86; 8Ob565/87; 6Ob640/91; 1Ob510/95; 4Ob52/95; 6Ob241/98d; 4Ob99/99h; 6Ob23/99x; 4Ob255/99z; 6Ob18/00s; 7Ob182/01t; 7Ob287/03m; 7Ob110/04h; 6Ob121/05w; 2Ob134/07f; 6Ob150/08i; 6Ob63/10y; 6Ob180/17i; 6Ob198/20s; 6Ob186/20a; 6Ob122/21s; 2Ob242/22k; 6Ob66/23h; 2024-02-21): »Nicht nur die Übertragung eines Geschäftsanteiles an einer GmbH durch Rechtsgeschäfte unter Lebenden, sondern auch eine Vereinbarung oder Verpflichtung, einen solchen Geschäftsanteil (künftig) zu übertragen, bedarf zu ihrer Gültigkeit der Form eines Notariatsaktes. Ohne Notariatsform ist ein derartiges Rechtsgeschäft nicht rechtswirksam, ja gar nicht vorhanden und es kann auch durch einen derartigen Vorgang ein klagbarer Anspruch nicht erworben werden.« Einordnung: Ohne Notariatsform ist das Geschäft nicht vorhanden; bestätigt die notwendige Bedingung (`formerfordernis76` `ausgeschlossen`), wie `Gesellschafter.wirkung` (`form76_wie_gesellschafter`).
* § 76, OLG (zweite Instanz, Kennung RI…; nicht OGH) **RI0100166** (`ECLI:AT:OLG0819:2023:RI0100166`, 3R44/23d; 2023-06-27): »Die Begründung einer Verpflichtung zur zukünftigen Anteilsübertragung in Form von Optionsrechten oder Abtretungsanboten ist zulässig, jedoch ebenso vom Formgebot des § 76 Abs 2 GmbHG erfasst. Ob der Geschäftsanteil bereits existiert und/oder bereits im Eigentum des Verpflichteten steht, ist irrelevant. Der Ausdruck „Gesellschafter“ in § 76 GmbHG ist nicht im formellen, sondern im materiellen Sinn als „Berechtigter“ zu verstehen. Ein Optionsrecht oder Abtretungsanbot kann daher rechtswirksam auch hinsichtlich der Übertragung eines erst künftig entstehenden oder zu erwerbenden Geschäftsanteils vereinbart werden.« Einordnung: Rechtssatz eines Oberlandesgerichts: Optionsrechte und Abtretungsanbote fallen unter das Formgebot, auch für künftige Anteile. Bestätigt Abs 2 Satz 2 (Verpflichtung zur künftigen Abtretung); der Begriff ‚Gesellschafter‘ im materiellen Sinn ist nicht eigens gerechnet.
* § 77, OGH **RS0060284** (`ECLI:AT:OGH0002:1974:RS0060284`, 5Ob288/74; 1974-12-04): »Die Pflicht des Gerichtes, nach § 77 2.Satz GmbHG, vor der Entscheidung die Geschäftsführer zu hören, besagt nicht, daß vorerst der Vorstand über die Zulässigkeit der Übertragung der Geschäftsanteile an gesellschaftsfremde Personen zu befinden habe.« Einordnung: Die Anhörung der Geschäftsführer verlangt keine vorgelagerte Entscheidung der Geschäftsführung; bestätigt `anhoerung77` als Pflicht ohne weitere Folge, Quelle.
* § 77, OGH **RS0060288** (`ECLI:AT:OGH0002:1974:RS0060288`, 5Ob288/74; 1974-12-04): »§ 77 GmbHG gilt nur für Übertragung, nicht aber auch für Teilung von Gesellschaftsanteilen.« Einordnung: § 77 gilt nicht für die Teilung. Siehe Spannung zur Teilabtretung; `gestattung77`.
* § 77, OGH **RS0060291** (`ECLI:AT:OGH0002:1965:RS0060291`, 2Ob281/65; 1965-09-09): »Die Entscheidung des Handelsgerichtes nach dem ersten Satze des § 77 GmbHG ist nicht darauf abzustellen, ob die Gesellschaft die vom Gerichte erteilte Zustimmung nach der Regelung des letzten Satzes des § 77 des bezogenen Gesetzes abwenden könnte.« Einordnung: Die Entscheidung nach Satz 1 hängt nicht davon ab, ob die Gesellschaft nach Satz 3 abwenden könnte; `gestattung77` liest Satz 3 nicht (Unerheblichkeit im Docstring).
* § 77, OGH **RS0059929** (`ECLI:AT:OGH0002:1923:RS0059929`, 3Ob631/23; 1923-09-13): »Die von der GmbH verweigerte Zustimmung zur Übertragung von Teilen von Geschäftsanteilen kann durch richterlichen Ausspruch nach § 77 GmbHG nicht ersetzt werden.« Einordnung: Die verweigerte Zustimmung zur Übertragung von Teilen kann nach § 77 nicht ersetzt werden (Entscheidung von 1923). Siehe Spannung zur Teilabtretung; `gestattung77`.
* § 78, OGH **RS0060058** (`ECLI:AT:OGH0002:1954:RS0060058`, 1Ob752/54; 4Ob511/76 (4Ob512/76); 4Ob536/79; 7Ob564/81 (7Ob565/81); 5Ob541/87; 7Ob614/93; 2Ob46/97x; 8ObA44/01f; 6Ob199/09x; 6Ob167/17b; 6Ob224/23v; 2024-11-06): »Es handelt sich bei der Bestimmung des § 78 Abs 1 GmbHG (Eintragung in das Anteilsbuch) um eine Schutzvorschrift zu Gunsten der Gesellschaft, die eines äußeren Merkmales bedarf, um sicher zu wissen, wer ihr gegenüber als Gesellschafter und als zur Ausübung der damit verbundenen Rechte Berechtigter gilt. Gegenüber der Gesellschaft ist nur der legitimiert, die Rechte des Gesellschafters auszuüben, der sich auf seine Eintragung im Anteilsbuch berufen kann. Auch der Nichteingetragene, der sich auf einen rechtmäßigen Erwerb beruft, kann nicht berücksichtigt werden und hat auch kein Recht, unter Berufung auf die Nichtigkeit eines Übertragungsaktes die Gesellschaft auf Eintragung zu klagen. Auch beim Übergang im Erbwege ist zur Ausübung der Gesellschafterrechte die Verzeichnung der Erben im Anteilsbuch notwendig. (Vgl auch 7 Ob 305/56)« Einordnung: Ergangen zum früheren Anteilsbuch (Abs 1 nennt heute das Firmenbuch): Schutzvorschrift zugunsten der Gesellschaft; der Nichteingetragene kann nicht berücksichtigt werden. Bestätigt die notwendige Bedingung; die Übertragung auf das Firmenbuch ist eine **Analogie**; `gesellschafterGegenueberGesellschaft78`.
* § 78, OGH **RS0059812** (`ECLI:AT:OGH0002:1959:RS0059812`, 5Ob381/59; 6Ob15/61; 6Ob812/77 (6Ob813/77); 6Ob36/85; 2Ob138/08w; 6Ob167/17b; 6Ob224/23v; 2024-11-06): »Der Anspruch auf Eintragung im Anteilbuch besteht nur gegenüber der Gesellschaft, nicht gegenüber dem Geschäftsführer, der nur ein Organ der Gesellschaft ist.« Einordnung: Anspruch auf Eintragung im Anteilbuch nur gegen die Gesellschaft; frühere Rechtslage, nicht modelliert.
* § 78, OGH **RS0112377** (`ECLI:AT:OGH0002:1999:RS0112377`, 2Ob46/97x; 1Ob8/00h; 8ObA44/01f; 6Ob205/04x; 10Ob132/05t; 6Ob1/10f; 3Ob165/13f; 6Ob167/17b; 8Ob18/21m; 15Os58/21z; 2021-10-20): »Der Erwerber eines Geschäftsanteiles erhält diesen und damit alle Rechte des Vormannes aus dem Gesellschaftsverhältnis bereits durch formgerechte Verpflichtung und Verfügung, wobei jedoch die in Anbot und Annahme zerlegte Geschäftsanteilsübertragung nicht bereits mit der Errichtung der notariellen Annahmeerklärung, sondern erst mit dem Zugehen des Notariatsaktes über die Annahme beim Anbotsteller zustandekommt. Es steht mit dem Sinn des § 78 Abs 1 GmbHG durchaus im Einklang, wenn die Gesellschaft, noch bevor der neue Gesellschafter ins Firmenbuch eingetragen ist, nach der tatsächlichen Rechtslage handelt und dem neuen Gesellschafter sein Stimmrecht in der Generalversammlung gewährt.« Einordnung: Erwerb schon durch formgerechte Verpflichtung und Verfügung; die Gesellschaft darf vor der Eintragung nach der tatsächlichen Rechtslage handeln. Siehe Spannung zum Firmenbuch; `gesellschafterGegenueberGesellschaft78`. Das Zustandekommen bei Anbot und Annahme ist nicht gerechnet.
* § 78, OGH **RS0060117** (`ECLI:AT:OGH0002:1976:RS0060117`, 4Ob511/76 (4Ob512/76); 1Ob573/85; 6Ob88/13d; 6Ob90/19g; 6Ob148/20p; 2021-02-18): »Das Gesetz gibt jedem Gesellschafter das Recht, einen Gesellschafterbeschluss, der auch nur aus formellen Gründen - insbesondere wegen Mitwirkung einer nicht stimmberechtigten Person - dem GmbHG oder dem Gesellschaftsvertrag zuwider zustande gekommen ist, unter den Voraussetzungen des § 41 GmbHG mit Klage anzufechten.« Einordnung: Anfechtung eines Beschlusses bei Mitwirkung einer nicht stimmberechtigten Person (§ 41); nicht modelliert (siehe `GmbHG.Beschlussanfechtung41`).
* § 78, OGH **RS0014295** (`ECLI:AT:OGH0002:1994:RS0014295`, 6Ob16/93; 6Ob1023/95; 1Ob2014/96z; 6Ob39/97x; 6Ob27/99k; 6Ob226/09t; 6Ob154/18t; 2018-08-31): »Für die Übergangszeit bis zur Umstellung des Firmenbuches muss ein die Sonderprüfung nach § 45 GmbHG beantragender, nicht (mehr) in der Urkundensammlung des Firmenbuches (Gesellschafterliste) aufscheinender Gesellschafter nicht nur die Unwirksamkeit der Kaduzierung und seine aufrechte Gesellschafterstellung behaupten, sondern dies auch gegenüber dem Firmenbuchgericht (regelmäßig wohl durch Urkunden) glaubhaft machen, ehe die formelle und materielle, jetzt sich aus dem Untersuchungsgrundsatz des § 15 FBG iVm § 2 Abs 2 Z 5 AußStrG ergebende Prüfungspflicht des Firmenbuchgerichtes einzugreifen hat.« Einordnung: Übergangszeit bis zur Umstellung des Firmenbuchs, Glaubhaftmachung im Verfahren über die Sonderprüfung; frühere Rechtslage, nicht modelliert.
* § 78, OGH **RS0131956** (`ECLI:AT:OGH0002:2018:RS0131956`, 6Ob167/17b; 2018-02-28): »Eine GmbH ist grundsätzlich durch § 78 Abs 1 GmbHG ausreichend geschützt, sodass diese in der Regel kein rechtliches Interesse an einer Feststellung hat, ob eine bestimmte Person ihr Gesellschafter ist oder nicht. Nur in Ausnahmefällen kann der Gesellschaft ein rechtliches Interesse zukommen.« Einordnung: Kein rechtliches Interesse der Gesellschaft an der Feststellung der Gesellschafterstellung; Verfahren, nicht modelliert.
* § 78, OGH **RS0117624** (`ECLI:AT:OGH0002:2003:RS0117624`, 4Ob71/03z; 1Ob165/03a; 2Ob138/08w; 6Ob199/09x; 2009-10-16): »Ausgeschiedene Gesellschafter sind bis zu ihrer Löschung im Firmenbuch (§ 78 Abs 1 GmbHG) befugt, bei der Generalversammlung mitzustimmen und die dort gefassten Beschlüsse gemäß § 41 GmbHG anzufechten. Auch ihre Beschwer ist im Hinblick auf ihre Gewährleistungspflicht gegenüber den Erwerbern ihrer Geschäftsanteile auch dann zu bejahen, wenn sie bei Schluss der mündlichen Verhandlung erster Instanz nicht mehr Gesellschafter waren.« Einordnung: Ausgeschiedene Gesellschafter sind bis zur Löschung im Firmenbuch befugt mitzustimmen und anzufechten. Siehe Spannung zum Firmenbuch; `gesellschafterGegenueberGesellschaft78`.
* § 78, OGH **RS0059677** (`ECLI:AT:OGH0002:1961:RS0059677`, 6Ob15/61; 6Ob64/06i; 2Ob138/08w; 2008-08-14): »Die rechtsgültig vorgenommene Abtretung des Geschäftsanteiles erzeugt nur gegenüber der Gesellschaft, nicht aber gegenüber dem abtretenden Gesellschafter das Recht auf Eintragung des Überganges im Anteilsbuch.« Einordnung: Das Recht auf Eintragung im Anteilsbuch besteht nur gegenüber der Gesellschaft; frühere Rechtslage, nicht modelliert.
* § 78, OGH **RS0060118** (`ECLI:AT:OGH0002:1978:RS0060118`, 6Ob812/77 (6Ob813/77); 4Ob536/79; 3Ob604/82; 1Ob509/96; 2Ob138/08w; 2008-08-14): »Die Anfechtung eines Gesellschafterbeschlusses gehört zu den Gesellschafterrechten, zu deren Ausübung der Gesellschaft gegenüber nur eine Person legitimiert sein kann, die im Anteilbuch eingetragen ist. Zur Einbringung der Nichtigkeitsklage im Sinne des § 41 Abs 1 GmbHG ist daher nur berechtigt, wer als Gesellschafter im Anteilbuch eingetragen ist.« Einordnung: Ergangen zum früheren Anteilbuch: Zur Anfechtung ist nur der Eingetragene berechtigt. Bestätigt die notwendige Bedingung des Abs 1 (**Analogie** zum Firmenbuch); `gesellschafterGegenueberGesellschaft78`.

## Spannungen

### Heilung der formlosen Verpflichtung zur Abtretung durch tatsächliche Ausführung
**Art:** Ergänzung

**Wortlaut:** § 76 Abs 2 Satz 2 GmbHG: „Der gleichen Form bedürfen Vereinbarungen über die Verpflichtung eines Gesellschafters zur künftigen Abtretung eines Geschäftsanteiles.“ (`NOR40233217`)

**Rechtsprechung:** OGH RS0060234, Entscheidung von 1990: »Die tatsächliche Ausführung des Verpflichtungsgeschäftes setzt vor allem voraus, dass der Käufer die Mitgliedschaftsrechte bereits tatsächlich längere Zeit ausgeübt hat.«

**Modell:** `formerfordernis76` rechnet beide Sichten: Nach dem Wortlaut ist die Verpflichtung ohne Notariatsakt `ausgeschlossen`; nach der Rechtsprechung genügt statt des Notariatsakts die tatsächliche Ausführung (eine Wertung), dann ‚nicht geregelt‘. `heilung76_wortlaut_und_rechtsprechung` zeigt den Unterschied, `form76_abweichung_gesellschafter` die Abweichung von `GmbHG.Gesellschafter`.

### Die Übertragung der Treugeberstellung braucht den Notariatsakt
**Art:** Ergänzung

**Wortlaut:** § 76 Abs 2 Satz 1 GmbHG: „Zur Übertragung von Geschäftsanteilen mittels Rechtsgeschäftes unter Lebenden bedarf es eines Notariatsaktes.“ (`NOR40233217`)

**Rechtsprechung:** OGH RS0134718, Entscheidung von 2024: »Bei treuhändig gehaltenen GmbH-Geschäftsanteilen unterliegt die Übertragung der Treugeberstellung der Formpflicht des § 76 Abs 2 GmbHG.«

**Modell:** Der Treugeber ist nicht Inhaber des Anteils; nach dem Wortlaut regelt Abs 2 seine Stellung nicht (‚nicht geregelt‘), nach der Rechtsprechung ist sie ohne Notariatsakt `ausgeschlossen` (`formerfordernis76`, `form76_beispiele`). Der Treuhandvertrag selbst bleibt in beiden Sichten formfrei (RS0010442).

### Zustimmung zur Abtretung durch Beschluss mit einfacher Mehrheit
**Art:** Ergänzung

**Wortlaut:** § 76 Abs 2 Satz 3 GmbHG: „Im Gesellschaftsvertrag kann die Übertragung von weiteren Voraussetzungen, insbesondere von der Zustimmung der Gesellschaft abhängig gemacht werden.“ (`NOR40233217`)

**Rechtsprechung:** OGH RS0123221, Entscheidung von 2008: »Für die Zustimmung der Generalversammlung zu den Abtretungsverträgen genügt einfache Mehrheit, wenn nichts anderes im Gesellschaftsvertrag der Beklagten bestimmt ist.«

**Modell:** Der Text sagt nicht, wer für die Gesellschaft zustimmt und mit welcher Mehrheit; er gibt keine Regel, die zu rechnen wäre. `zustimmungDurchBeschluss76` rechnet nur die Sicht des Rechtssatzes mit den Mehrheiten von `GmbHG.Gesellschafter` (`zustimmung76_wie_gesellschafter`, `zustimmung76_beispiele`); das Ergebnis geht als Zustimmung in `uebertragung76` ein.

### Keine gerichtliche Ersetzung der Zustimmung zur Abtretung eines Teils
**Art:** Einschränkung

**Wortlaut:** § 77 Satz 1 GmbHG: „Wenn der Gesellschaftsvertrag bestimmt, daß die Zustimmung der Gesellschaft zur Übertragung des Geschäftsanteiles notwendig ist, so kann, falls diese Zustimmung versagt wird, dem betreffenden Gesellschafter, wenn er die Stammeinlage vollständig eingezahlt hat, von dem Handelsgerichte des Sitzes der Gesellschaft die Übertragung des Geschäftsanteiles gestattet werden, wenn ausreichende Gründe für die Verweigerung der Zustimmung nicht vorliegen und wenn die Übertragung ohne Schädigung der Gesellschaft, der übrigen Gesellschafter und der Gläubiger erfolgen kann.“ (`NOR12023076`)

**Rechtsprechung:** OGH RS0060288, Entscheidung von 1974: »§ 77 GmbHG gilt nur für Übertragung, nicht aber auch für Teilung von Gesellschaftsanteilen.« OGH RS0059929, Entscheidung von 1923: »Die von der GmbH verweigerte Zustimmung zur Übertragung von Teilen von Geschäftsanteilen kann durch richterlichen Ausspruch nach § 77 GmbHG nicht ersetzt werden.«

**Modell:** Der Wortlaut spricht von der Übertragung ‚des Geschäftsanteiles‘ und gibt für einen Teil keine Befugnis (‚nicht geregelt‘); die Rechtsprechung schließt die Ersetzung aus (`ausgeschlossen`). `gestattung77` rechnet beide Sichten, `teil77_wortlaut_und_rechtsprechung` zeigt den Unterschied.

### Legitimation gegenüber der Gesellschaft vor der Eintragung und bis zur Löschung
**Art:** Einschränkung

**Wortlaut:** § 78 Abs 1 GmbHG: „Im Verhältnis zur Gesellschaft gilt nur derjenige als Gesellschafter, der im Firmenbuch als solcher aufscheint.“ (`NOR12023077`)

**Rechtsprechung:** OGH RS0112377, Entscheidung von 1999: »Es steht mit dem Sinn des § 78 Abs 1 GmbHG durchaus im Einklang, wenn die Gesellschaft, noch bevor der neue Gesellschafter ins Firmenbuch eingetragen ist, nach der tatsächlichen Rechtslage handelt und dem neuen Gesellschafter sein Stimmrecht in der Generalversammlung gewährt.« OGH RS0117624, Entscheidung von 2003: »Ausgeschiedene Gesellschafter sind bis zu ihrer Löschung im Firmenbuch (§ 78 Abs 1 GmbHG) befugt, bei der Generalversammlung mitzustimmen und die dort gefassten Beschlüsse gemäß § 41 GmbHG anzufechten.«

**Modell:** Nach dem Wortlaut ist die Eintragung eine notwendige Bedingung (‚nur‘): ohne sie `ausgeschlossen`, mit ihr ‚nicht geregelt‘. Nach der Rechtsprechung gilt der Eingetragene als Gesellschafter (`besteht`), und die Gesellschaft darf den formgerechten Erwerber schon vor der Eintragung als Gesellschafter behandeln (`besteht`). `gesellschafterGegenueberGesellschaft78` rechnet beide Sichten, `firmenbuch78_wortlaut_und_rechtsprechung` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Rahmen der Monatsfrist (§ 77 Satz 3):** Ob ein Ende am Samstag bleibt (§ 903 Satz 3 ABGB) oder auf den Montag rückt (Art 5 EuFrÜb), sagt der Text nicht; `monatsfristEnde77` rechnet beide Rahmen und gibt dazwischen `offen` (`monatsfrist77_samstag`). Sonntage und Feiertage verschieben beide (`monatsfrist77_feiertag`). ‚innerhalb eine Monats‘ steht so im RIS (Schreibfehler für ‚eines‘).
* **Rahmen der Erlöschensfrist (§ 78 Abs 3):** ‚erlöschen binnen fünf Jahren‘ ist keine Verjährung; ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht. `erloeschensEnde78` rechnet zwischen keiner Verschiebung (`Regel.keine`) und Art 5 EuFrÜb (`Regel.art5`), dazwischen `offen` (`erloeschen78_feiertag`); `Haftung25.fuenfJahreAb25` verschiebt bei der Verjährung nach § 903 Satz 3 ABGB (`erloeschen78_und_25`).
* **‚Anmeldung‘ (§ 78 Abs 2 und 3):** Wo und von wem der Übergang anzumelden ist, sagt § 78 nicht; das Modell nimmt den Tag der Anmeldung als Eingabe. Fällig oder geleistet am Tag der Anmeldung selbst hängt an der Uhrzeit: `offen` (`rueckstand78_grenze`).
* **Verpfändung und Vinkulierung (§ 76 Abs 3 Satz 1):** ‚schließt … in sich‘ liest das Modell so, dass die Verpfändung den vertraglichen Voraussetzungen der Übertragung folgt (`verpfaendung76`), nicht aber dem Notariatsakt (Satz 2).
* **Inhaberurkunde (§ 75 Abs 3 Satz 2):** ‚dürfen … nicht‘ ist ein Verbot; welche Wirkung eine dennoch ausgestellte Inhaberurkunde hat, sagt der Text nicht (anders als Satz 1 und Abs 4: ‚wirkungslos‘). `urkunde75` gibt `ausgeschlossen` für das Ausstellen.
* **‚mittels rekommandierten Schreibens‘ (§ 77 Satz 3):** Das Modell liest die Form als Tatbestand; eine Mitteilung in anderer Form erfüllt ihn nicht (‚nicht geregelt‘, `wirksamkeit77`).
* **Mehr als vollständig eingezahlt (§ 77 Satz 1):** Eine Einzahlung über die Stammeinlage hinaus ist keine Einzahlung auf die Stammeinlage; das Modell gibt `none`.

## Befunde

Das Modul `Geschaeftsanteile75` bildet §§ 75 bis 78 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Umfang und Erhöhung (`erhoeht75_wie_abs1`, `anteil75_beispiele`):** Für alle Beträge ergibt die Erhöhung nach § 75 Abs 2 Satz 2 mangels anderer Festsetzung genau die Summe der Stammeinlagen, also den einen Anteil nach Abs 2 Satz 1. Zwei Gesellschafter mit 5 000 und 2 500 Euro: Quoten 2/3 und 1/3.
* **Abgleich mit `GmbHG.Gesellschafter` beim Gewinn (`anteil75_und_gewinn82`):** Gleiche Quote nach der übernommenen Stammeinlage, aber ungleicher Gewinn nach den eingezahlten Beträgen (`Gesellschafter.anteil`); zwei Bezugsgrößen, kein Widerspruch.
* **Urkunden (`urkunde75_beispiele`):** Indossament, Inhaberurkunde und Dividendenschein mit Einlieferungsbedingung `ausgeschlossen`, Namensurkunde ‚nicht geregelt‘.
* **Übertragung (`uebertragung76_beispiele`, `form76_beispiele`):** Mit Notariatsakt und ohne vertragliche Voraussetzungen `besteht`; schriftlich oder mit Anwaltsurkunde `ausgeschlossen`; versagte Zustimmung bei Vinkulierung `ausgeschlossen`, offene `offen`.
* **Abgleich mit `GmbHG.Gesellschafter` bei der Form (`form76_wie_gesellschafter`, `form76_abweichung_gesellschafter`):** Für alle Formen ist die Übertragung (und die Verpflichtung zur Abtretung) nach dem Wortlaut genau dann `ausgeschlossen`, wenn `Gesellschafter.wirkung` ‚kein Geschäft‘ ergibt. Abweichungen: Die mündliche Verpfändung ist dort wirksam, hier ‚nicht geregelt‘ (Abs 3 Satz 2 sagt nur, dass kein Notariatsakt nötig ist); die schriftliche, tatsächlich ausgeführte Verpflichtung ist dort ‚kein Geschäft‘, nach der Rechtsprechung hier ‚nicht geregelt‘.
* **Abgleich mit `Pruefungen.Gesellschaftsvertrag` (`form76_wie_pruefung`):** Für alle anderen Formen als den Notariatsakt ist die Übertragung `ausgeschlossen`, die Prüfung gibt der Abtretungsklausel ohne Notariatsakt keine rechtliche Wirkung. Kein Widerspruch.
* **Abgleich mit `GmbHG.Gesellschaftsvertrag4` (`form76_wie_4`, `vinkulierung8_und_76`):** Für alle Formen rechnet die Verpflichtung zur künftigen Abtretung wie `Gesellschaftsvertrag4.formErfordernis4` (auch nach RS0059756 für die Vereinbarung über die künftige Abtretung). Setzt der Vertrag die Zustimmung fest, ist § 8 Abs 2 erfüllt und die Übertragung ohne Zustimmung `ausgeschlossen`.
* **Abgleich mit `FlexKapGG.Anteile` (`flexkapg76_abweichung`):** Was bei der GmbH genügt, genügt bei der FlexKapG; Abweichung: Die Anwaltsurkunde genügt nur bei der FlexKapG.
* **Zustimmung durch Beschluss (`zustimmung76_wie_gesellschafter`, `zustimmung76_beispiele`):** Ohne Regel im Vertrag ist die Zustimmung für alle Stimmen genau dann erteilt, wenn der Beschluss nach `Gesellschafter.angenommen` mit einfacher Mehrheit angenommen ist; 51 gegen 49 genügt, 50 gegen 50 nicht.
* **Verpfändung (`verpfaendung76_beispiele`):** Ohne Vinkulierung befugt, mit versagter Zustimmung ausgeschlossen.
* **Gestattung durch das Gericht (`gestattung77_beispiele`, `teil77_wortlaut_und_rechtsprechung`, `anhoerung77_beispiele`):** Voll eingezahlt (5 000 Euro): Befugnis; ein Cent weniger: ‚nicht geregelt‘. Eine feststehende Schädigung schlägt eine offene. Für einen Teil: Wortlaut ‚nicht geregelt‘, Rechtsprechung `ausgeschlossen`.
* **Monatsfrist (`monatsfrist77_feiertag`, `monatsfrist77_samstag`):** Rechtskraft am 8. 11. 2026: Der Monat endet am Feiertag 8. 12. und rückt in beiden Rahmen auf den 9. 12.; die Mitteilung am 9. 12. wendet die Übertragung ab, am 10. 12. nicht mehr; am Tag der Rechtskraft rechtzeitig, davor `none`. Rechtskraft am 5. 11.: Ende am Samstag, 5. 12.; Mitteilung am Montag, 7. 12., `offen`.
* **Ersetzung und Übertragung (`ersetzung77_und_76`):** Ohne Abwendung ist die Zustimmung ersetzt und die Übertragung `besteht`; bei rechtzeitiger Abwendung `ausgeschlossen`.
* **Firmenbuch (`firmenbuch78_allgemein`, `firmenbuch78_wortlaut_und_rechtsprechung`):** Für alle Eingaben ist der Eingetragene in keiner Sicht ausgeschlossen, der Nichteingetragene nach dem Wortlaut immer.
* **Rückstand und Haftung (`rueckstand78_grenze`, `haftungsbetrag78_beispiele`):** Anmeldung am 10. 12. 2026: fällig am 9. 12. rückständig, am 11. 12. nicht, am 10. 12. `offen`; die Haftsumme als Spanne von mindestens 100 bis höchstens 300 Euro.
* **Erlöschen (`erloeschen78_feiertag`, `erloeschen78_und_25`):** Anmeldung am 8. 12. 2021: Am 8. 12. 2026 (Feiertag) besteht der Anspruch, am 9. 12. ist er `offen`, am 10. 12. erloschen. Abweichung von `GmbHG.Haftung25`: Die Verjährung des § 25 Abs 6 rückt fest auf den 9. 12.

**Annahmen:**

* Kodierung: Pflicht, Befugnis oder Rechtsfolge gegeben = `besteht`, ausdrücklich ausgeschlossen (‚verboten‘, ‚wirkungslos‘, ‚nur‘, ‚bedarf‘ nicht erfüllt) = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘. ‚nur‘, ‚bedarf‘ und ‚abhängig gemacht‘ sind notwendige Bedingungen (`notwendigeBedingung`). Die Anhörung (§ 77 Satz 2) ist eine Pflicht ohne genannte Folge und schließt nichts aus.
* Beträge stehen in Cent. Tage sind `KalenderTag` (gültige Daten), gerechnet über die Tagnummer. Der Monat des § 77 Satz 3 rechnet mit `Datum.plusMonate` ab dem Tag der Rechtskraft (Klemmregel am Monatsende: vom 31. auf den letzten Tag des kürzeren Monats), die fünf Jahre des § 78 Abs 3 mit `Datum.plusJahre` ab dem Tag der Anmeldung (vom 29. Februar auf den 28. Februar). Der Fristkalender (`Fristkalender`) ist eine Eingabe.
* Die Rechtsprechung zum früheren Anteilbuch (RS0059827, RS0060058, RS0060118) überträgt das Modell auf das Firmenbuch (Analogie).
* Die Wertungen (ausreichende Gründe, Schädigung, gleiche Bedingungen, tatsächliche Ausführung) sind Eingaben ohne Voreinstellung.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, ohne `musterAntrag77` und `musterMitteilung77`, Verzeichnis `~/scratch/mut/gmbhg/Geschaeftsanteile75`): 140 Mutanten, 100 gültig, 94 getötet, 6 überlebt, 40 ungültig (Fehler in einer Definition).

* **Überlebende (6), alle gleichwertig:** In `formerfordernis76` sind die Argumente von `Wertung.oder` vertauscht, in `gestattung77` und `rueckstaendig78` die von `Wertung.und`; beide sind kommutativ (`Grundlagen.Wertung`). In `uebertragung76` liest der Zweig für die Übertragung unter Lebenden weder die Sicht noch die Wertung der tatsächlichen Ausführung (zwei Mutanten: `.offen` statt `.nein`, Sicht der Rechtsprechung statt des Wortlauts), und `uebertragbar76` gibt für Vererbung und Übertragung dasselbe (`besteht`).
* **Sätze ohne brechenden Werkzeug-Mutanten (5) und Definitionen ohne gültigen Werkzeug-Mutanten (3):** sechs Handmutanten (Kopien unter `~/scratch/gmbhg/tmp-Geschaeftsanteile75/hand`), alle getötet: `formerfordernis76` ohne notwendige Bedingung bei der Übertragung (bricht `uebertragung76_beispiele`, `form76_beispiele`, `form76_wie_gesellschafter`, `form76_wie_pruefung`, `flexkapg76_abweichung`), ohne sie bei der Verpflichtung nach dem Wortlaut (bricht `form76_beispiele`, `heilung76_wortlaut_und_rechtsprechung`, `form76_wie_gesellschafter`, `form76_wie_4`), mit Formpflicht des Treuhandvertrags (bricht `form76_beispiele`); `form4Von76` mit der Anwaltsurkunde als Notariatsakt (bricht `form76_wie_4`); `uebertragbar76` ohne Vererblichkeit (bricht `uebertragung76_beispiele`); `haftungErwerber78` mit `ausschlussWenn` statt `folgeWenn` (bricht `rueckstand78_grenze`).
* **Definitionen ohne Killer:** keine.

## Nicht modelliert

Nicht abgebildet sind der Wert des Geschäftsanteils (RS0059883), der Gleichbehandlungsgrundsatz (RS0060059), der Austritt (RS0059732), die konkludente Genehmigung der Abtretung (RS0123221, erster Satz), das Zustandekommen der Übertragung durch Anbot und Annahme (RS0112377, erster Satz), die Anfechtung nach § 41 (RS0060117), Verfahrensfragen (RS0009269, RS0131956) und das Gründungsstadium.

* @nicht-modelliert p76/abs3/satz3: Anmerkung des RIS (Abs. 4 aufgehoben durch Art. 10 Z 1, BGBl. I Nr. 86/2021), keine geltende Regel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 75 bis 78 GmbHG, OGH RS0060234, RS0134718, RS0123221, RS0060288, RS0059929, RS0112377, RS0117624 | `form76_wie_gesellschafter`, `heilung76_wortlaut_und_rechtsprechung`, `teil77_wortlaut_und_rechtsprechung`, `monatsfrist77_feiertag`, `firmenbuch78_wortlaut_und_rechtsprechung`, `erloeschen78_und_25`

namespace AustrianLawLean.GmbHG.Geschaeftsanteile75

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung kombiniere)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Der Geschäftsanteil (§ 75 Abs 1 und 2) -/

/-- **§ 75 Abs 1:** Der Umfang des Geschäftsanteils eines Gesellschafters (als Gewicht im Verhältnis zu den anderen Anteilen, in Cent der Stammeinlage gemessen): mangels anderweitiger Festsetzung im Gesellschaftsvertrag die Höhe der von ihm übernommenen Stammeinlage, sonst die Festsetzung. Eine übernommene Stammeinlage von null oder eine Festsetzung von null ist unmöglich: `none`. Der Wert des Anteils (der erzielbare Preis, OGH RS0059883) ist etwas anderes und nicht gerechnet.
    * @key p75/abs1 -/
def umfang75 (festsetzungImVertrag : Option Nat) (uebernommeneStammeinlage : Nat) : Option Nat :=
  if uebernommeneStammeinlage = 0 then none
  else match festsetzungImVertrag with
    | some f => if f = 0 then none else some f
    | none => some uebernommeneStammeinlage

/-- **§ 75 Abs 1 (Quote):** Der Anteil des Gesellschafters Nummer `i` (ab null gezählt) an der Gesellschaft: sein Umfang im Verhältnis zur Summe aller Umfänge (Zähler, Nenner). Keine Gesellschafter, ein Umfang von null oder eine Nummer außerhalb der Liste: `none`.
    * @key p75/abs1 -/
def quote75 (umfaenge : List Nat) (i : Nat) : Option (Nat × Nat) :=
  if umfaenge.any (· = 0) then none
  else match umfaenge[i]? with
    | some u => some (u, umfaenge.foldr (· + ·) 0)
    | none => none

/-- **§ 75 Abs 2 Satz 1 mit Abs 1:** Jedem Gesellschafter steht ‚nur ein Geschäftsanteil‘ zu: Übernimmt er mehrere Stammeinlagen (bei der Errichtung und danach), bestimmt sich sein einziger Anteil mangels anderer Festsetzung nach ihrer Summe. Keine Stammeinlage oder eine von null: `none`.
    * @key p75/abs2/satz1 -/
def einAnteil75 (stammeinlagen : List Nat) : Option Nat :=
  if stammeinlagen.isEmpty || stammeinlagen.any (· = 0) then none
  else some (stammeinlagen.foldr (· + ·) 0)

/-- **§ 75 Abs 2 Satz 2:** Übernimmt ein Gesellschafter nach Errichtung eine weitere Stammeinlage, wird sein bisheriger Geschäftsanteil ‚in dem der erhöhten Stammeinlage entsprechenden Verhältnisse erhöht‘: der bisherige Umfang mal (bisherige plus weitere Stammeinlage) durch die bisherige Stammeinlage, als Bruch (Zähler, Nenner) ohne Rundung. Eine bisherige oder weitere Stammeinlage von null ist unmöglich: `none`.
    * @key p75/abs2/satz2 -/
def erhoehterUmfang75 (umfang bisherigeStammeinlage weitereStammeinlage : Nat) : Option (Nat × Nat) :=
  if bisherigeStammeinlage = 0 ∨ weitereStammeinlage = 0 then none
  else some (umfang * (bisherigeStammeinlage + weitereStammeinlage), bisherigeStammeinlage)

/-! ## Urkunden und Dividendenscheine (§ 75 Abs 3 und 4) -/

/-- Was mit einer Urkunde über die Beteiligung oder mit einem Dividendenschein geschieht (§ 75 Abs 3 und 4). -/
inductive Urkundenvorgang75 where
  /-- Abs 3 Satz 1: Übertragung einer ausgestellten Urkunde durch Indossament. -/
  | uebertragungDurchIndossament
  /-- Abs 3 Satz 2: Die Urkunde lautet auf Inhaber. -/
  | urkundeAufInhaber
  /-- Eine Urkunde auf Namen (Abs 3 nennt sie nicht als verboten). -/
  | urkundeAufNamen
  /-- Abs 4: Ausstellung von Dividendenscheinen; `einlieferungBedingung`: Die Auszahlung des jährlichen Gewinnes hängt von ihrer Einlieferung ab. -/
  | dividendenschein (einlieferungBedingung : Bool)
  deriving DecidableEq, Repr

/-- **§ 75 Abs 3 und 4:** Die Übertragung einer Urkunde durch Indossament ist ‚wirkungslos‘, eine Urkunde ‚darf‘ nicht auf Inhaber lauten, die Ausstellung von Dividendenscheinen, von deren Einlieferung die Auszahlung des Gewinnes abhängt, ist ‚verboten und wirkungslos‘: je `ausgeschlossen`. Eine Urkunde auf Namen und ein Dividendenschein ohne diese Bedingung: ‚nicht geregelt‘. Welche Wirkung eine Inhaberurkunde entgegen Satz 2 hat, sagt der Text nicht.
    * @key p75/abs3/satz1
    * @key p75/abs3/satz2
    * @key p75/abs4 -/
def urkunde75 : Urkundenvorgang75 → Ausgang
  | .uebertragungDurchIndossament => .ausgeschlossen
  | .urkundeAufInhaber => .ausgeschlossen
  | .urkundeAufNamen => .nichtGeregelt
  | .dividendenschein b => if b then .ausgeschlossen else .nichtGeregelt

/-! ## Übertragbarkeit und Form (§ 76) -/

/-- Ein Vorgang, der einen Geschäftsanteil betrifft (§ 76 und die Rechtsprechung dazu). -/
inductive Vorgang76 where
  /-- Abs 2 Satz 1: Übertragung mittels Rechtsgeschäftes unter Lebenden. -/
  | uebertragungUnterLebenden
  /-- Abs 1: Vererbung. -/
  | vererbung
  /-- Abs 2 Satz 2: Vereinbarung über die Verpflichtung zur künftigen Abtretung. -/
  | verpflichtungZurKuenftigenAbtretung
  /-- Abs 3: vertragsmäßige Verpfändung. -/
  | verpfaendung
  /-- Übertragung der Stellung als Treugeber (OGH RS0134718). -/
  | uebertragungDerTreugeberstellung
  /-- Der Treuhandvertrag selbst (OGH RS0010442). -/
  | treuhandvertrag
  deriving DecidableEq, Repr

/-- Welche Sicht gerechnet wird (keine Voreinstellung). -/
inductive Sicht76 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 76 Abs 1:** Die Geschäftsanteile sind übertragbar und vererblich: für Übertragung und Vererbung `besteht`; für die übrigen Vorgänge sagt Abs 1 nichts (‚nicht geregelt‘). Weitere Voraussetzungen stehen in Abs 2 (`uebertragung76`).
    * @key p76/abs1 -/
def uebertragbar76 : Vorgang76 → Ausgang
  | .uebertragungUnterLebenden => .besteht
  | .vererbung => .besteht
  | _ => .nichtGeregelt

/-- **§ 76 Abs 2 Satz 1 und 2, Abs 3 Satz 2:** Zur Übertragung unter Lebenden ‚bedarf es eines Notariatsaktes‘, ebenso zur Verpflichtung zur künftigen Abtretung: notwendige Bedingung (ohne Notariatsakt `ausgeschlossen`, mit ihm ‚nicht geregelt‘; nach OGH RS0060256 ist das Geschäft ohne Notariatsform ‚gar nicht vorhanden‘). Zur Verpfändung ist ein Notariatsakt nicht erforderlich, für die Vererbung (kein Rechtsgeschäft unter Lebenden) und den Treuhandvertrag (OGH RS0010442) sagt Abs 2 nichts: ‚nicht geregelt‘. Sicht der Rechtsprechung: Die Übertragung der Treugeberstellung braucht den Notariatsakt (OGH RS0134718); eine formlose Verpflichtung ist geheilt, wenn sie tatsächlich ausgeführt ist, was vor allem voraussetzt, dass der Käufer die Mitgliedschaftsrechte längere Zeit ausgeübt hat (OGH RS0060234, Wertung `tatsaechlichAusgefuehrt`; nur dort gelesen). Andere Formen als der Notariatsakt (auch die Anwaltsurkunde der FlexKapG) genügen nicht.
    * @key p76/abs2/satz1
    * @key p76/abs2/satz2
    * @key p76/abs3/satz2 -/
def formerfordernis76 (s : Sicht76) (v : Vorgang76) (f : Gruendung.Form) (tatsaechlichAusgefuehrt : Wertung) : Ausgang :=
  let notariatsakt := Wertung.ofBool (decide (f = .notariatsakt))
  match v, s with
  | .uebertragungUnterLebenden, _ => notwendigeBedingung notariatsakt
  | .verpflichtungZurKuenftigenAbtretung, .wortlaut => notwendigeBedingung notariatsakt
  | .verpflichtungZurKuenftigenAbtretung, .rechtsprechung => notwendigeBedingung (Wertung.oder notariatsakt tatsaechlichAusgefuehrt)
  | .uebertragungDerTreugeberstellung, .rechtsprechung => notwendigeBedingung notariatsakt
  | _, _ => .nichtGeregelt

/-- **§ 76 Abs 2 Satz 3:** Die weiteren Voraussetzungen, von denen der Gesellschaftsvertrag die Übertragung abhängig macht: die Zustimmung der Gesellschaft (nur gelesen, wenn der Vertrag sie vorsieht) und andere (eine Wertung, `ja` auch, wenn der Vertrag keine weiteren vorsieht). ‚Abhängig gemacht‘ ist eine notwendige Bedingung je Voraussetzung, zusammengeführt mit `kombiniere`.
    * @key p76/abs2/satz3 -/
def vertraglicheVoraussetzungen76 (zustimmungImVertragVorgesehen : Bool) (zustimmung weitereVoraussetzungen : Wertung) : Ausgang :=
  kombiniere (if zustimmungImVertragVorgesehen then notwendigeBedingung zustimmung else .nichtGeregelt)
    (notwendigeBedingung weitereVoraussetzungen)

/-- **§ 76 Abs 1 und 2:** Kann der Geschäftsanteil unter Lebenden übertragen werden? Form (Abs 2 Satz 1, `formerfordernis76`) und vertragliche Voraussetzungen (Satz 3, `vertraglicheVoraussetzungen76`) als notwendige Bedingungen; sind alle erfüllt, gibt Abs 1 die Übertragbarkeit (`besteht`). Eine versagte Zustimmung kann das Gericht nach § 77 ersetzen (`zustimmungErsetzt77`).
    * @key p76/abs1
    * @key p76/abs2/satz1
    * @key p76/abs2/satz3 -/
def uebertragung76 (f : Gruendung.Form) (zustimmungImVertragVorgesehen : Bool) (zustimmung weitereVoraussetzungen : Wertung) : Ausgang :=
  match kombiniere (formerfordernis76 .wortlaut .uebertragungUnterLebenden f .nein)
      (vertraglicheVoraussetzungen76 zustimmungImVertragVorgesehen zustimmung weitereVoraussetzungen) with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => .offen
  | _ => uebertragbar76 .uebertragungUnterLebenden

/-- **OGH RS0123221 zu § 76 Abs 2 Satz 3:** Ist die Zustimmung zur Abtretung vinkulierter Anteile durch die Gesellschafter erteilt? »Für die Zustimmung der Generalversammlung zu den Abtretungsverträgen genügt einfache Mehrheit, wenn nichts anderes im Gesellschaftsvertrag der Beklagten bestimmt ist.« (`Gesellschafter.angenommen`, die Mehrheit nach dem Vertrag oder `Gesellschafter.Mehrheit.einfach`); bei Einigkeit aller Gesellschafter `ja` ohne Versammlung. Der Text des § 76 sagt nicht, wer zustimmt und mit welcher Mehrheit; das rechnet nur der Rechtssatz. Die konkludente Genehmigung ist nicht gerechnet.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 76 Abs 2 Satz 3. -/
def zustimmungDurchBeschluss76 (alleGesellschafterEinig : Bool) (mehrheitNachVertrag : Option Gesellschafter.Mehrheit) (ja nein : Nat) : Wertung :=
  if alleGesellschafterEinig then .ja
  else Wertung.ofBool (Gesellschafter.angenommen (mehrheitNachVertrag.getD .einfach) ja nein)

/-- **§ 76 Abs 3 Satz 1 (Lesart):** Die Übertragungsbefugnis schließt die Befugnis zur vertragsmäßigen Verpfändung in sich: Befugnis `besteht`, soweit die vertraglichen Voraussetzungen der Übertragung (Abs 2 Satz 3) erfüllt sind, `ausgeschlossen`, wo eine fehlt, `offen` dazwischen. Dass die Vinkulierung auch die Verpfändung erfasst, ist die Lesart von ‚schließt … in sich‘ (siehe Wortlautfragen); die Form gilt nicht (Satz 2, `formerfordernis76`).
    * @key p76/abs3/satz1 -/
def verpfaendung76 (zustimmungImVertragVorgesehen : Bool) (zustimmung weitereVoraussetzungen : Wertung) : Ausgang :=
  match vertraglicheVoraussetzungen76 zustimmungImVertragVorgesehen zustimmung weitereVoraussetzungen with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => .offen
  | _ => .besteht

/-- Die Form des Moduls `Gruendung` als Form des § 4 Abs 3 (`Gesellschaftsvertrag4.Form4`): der Notariatsakt bleibt, alles andere ist ‚andere Form‘.
    * Keine Stelle des Gesetzes; Baustein für den Abgleich. -/
def form4Von76 : Gruendung.Form → Gesellschaftsvertrag4.Form4
  | .notariatsakt => .notariatsakt
  | _ => .andereForm

/-! ## Gerichtliche Ersetzung der Zustimmung (§ 77) -/

/-- Welche Sicht gerechnet wird (keine Voreinstellung). -/
inductive Sicht77 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Der Antrag eines Gesellschafters nach § 77 Satz 1 (Tatsachen und Wertungen ohne Voreinstellung, Beträge in Cent). -/
structure Antrag77 where
  /-- Der Gesellschaftsvertrag bestimmt, dass die Zustimmung der Gesellschaft zur Übertragung notwendig ist. -/
  zustimmungImVertragNotwendig : Bool
  /-- Die Zustimmung ist versagt. -/
  zustimmungVersagt : Bool
  /-- Übertragen werden soll nur ein Teil des Geschäftsanteils (OGH RS0060288, RS0059929). -/
  teilEinesGeschaeftsanteils : Bool
  /-- Die Stammeinlage des Gesellschafters. -/
  stammeinlage : Nat
  /-- Darauf eingezahlt. -/
  eingezahlt : Nat
  /-- Wertung: Ausreichende Gründe für die Verweigerung liegen vor. -/
  ausreichendeGruendeFuerDieVerweigerung : Wertung
  /-- Wertung: Die Übertragung schädigt die Gesellschaft. -/
  schaedigungDerGesellschaft : Wertung
  /-- Wertung: Die Übertragung schädigt die übrigen Gesellschafter. -/
  schaedigungDerUebrigenGesellschafter : Wertung
  /-- Wertung: Die Übertragung schädigt die Gläubiger. -/
  schaedigungDerGlaeubiger : Wertung
  deriving DecidableEq, Repr

/-- **§ 77 Satz 1:** Kann das Gericht die Übertragung gestatten? Befugnis (‚kann‘) `besteht`, wenn der Vertrag die Zustimmung verlangt, sie versagt ist, die Stammeinlage vollständig eingezahlt ist, ausreichende Gründe für die Verweigerung nicht vorliegen und die Übertragung ohne Schädigung der Gesellschaft, der übrigen Gesellschafter und der Gläubiger erfolgen kann (je eine Wertung, Kleene-‚und‘: eine feststehend fehlende schlägt eine offene). Fehlt eine Tatsache, gibt Satz 1 keine Befugnis (‚nicht geregelt‘, kein Umkehrschluss). Für einen Teil des Anteils: nach dem Wortlaut (‚die Übertragung des Geschäftsanteiles‘) ‚nicht geregelt‘, nach OGH RS0060288 und RS0059929 `ausgeschlossen` (siehe Spannungen). Ob die Gesellschaft die Gestattung nach Satz 3 abwenden könnte, ist unerheblich (OGH RS0060291) und daher keine Eingabe. Keine Stammeinlage oder mehr eingezahlt als sie: `none`.
    * @key p77/t1/satz1 -/
def gestattung77 (s : Sicht77) (a : Antrag77) : Option Ausgang :=
  if a.stammeinlage = 0 ∨ a.stammeinlage < a.eingezahlt then none
  else if !a.zustimmungImVertragNotwendig || !a.zustimmungVersagt then some .nichtGeregelt
  else if a.teilEinesGeschaeftsanteils then
    some (if s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt)
  else if a.eingezahlt < a.stammeinlage then some .nichtGeregelt
  else some (folgeWenn (Wertung.und (Wertung.nicht a.ausreichendeGruendeFuerDieVerweigerung)
    (Wertung.und (Wertung.nicht a.schaedigungDerGesellschaft)
      (Wertung.und (Wertung.nicht a.schaedigungDerUebrigenGesellschafter) (Wertung.nicht a.schaedigungDerGlaeubiger)))))

/-- **§ 77 Satz 2:** Das Gericht hat vor der Entscheidung die Geschäftsführer zu hören: Pflicht `besteht`, sobald über eine Gestattung zu entscheiden ist, sonst ‚nicht geregelt‘. Eine Folge der unterlassenen Anhörung nennt der Satz nicht; eine vorgelagerte Entscheidung der Geschäftsführer verlangt er nicht (OGH RS0060284), `gestattung77` liest daher keine.
    * @key p77/t1/satz2 -/
def anhoerung77 (ueberGestattungZuEntscheiden : Bool) : Ausgang :=
  if ueberGestattungZuEntscheiden then .besteht else .nichtGeregelt

/-- Die Mitteilung der Gesellschaft nach § 77 Satz 3 (Tatsachen und eine Wertung ohne Voreinstellung). -/
structure Mitteilung77 where
  /-- Der Tag der Mitteilung. -/
  tag : KalenderTag
  /-- Mittels rekommandierten Schreibens. -/
  rekommandiert : Bool
  /-- Ein anderer, von der Gesellschaft bezeichneter Erwerber ist genannt. -/
  andererErwerberBezeichnet : Bool
  /-- Wertung: Die Übertragung an ihn wird zu den gleichen Bedingungen gestattet. -/
  gleicheBedingungen : Wertung
  deriving DecidableEq, Repr

/-- **§ 77 Satz 3 (Monatsfrist):** ‚innerhalb eine Monats nach Rechtskraft der Entscheidung‘: ein Monat ab dem Tag der Rechtskraft (`Datum.plusMonate`, Klemmregel am Monatsende). Die Mitteilung ist eine Handlung der Gesellschaft bei einer materiellrechtlichen Frist: Sonntag und Feiertag verschieben (`Regel.abgb903`), ob auch der Samstag (`Regel.art5`), sagen weder Text noch Rechtsprechung; offener Rahmen (`Kapitalherabsetzung54.rahmenOffen54`).
    * @key p77/t1/satz3 -/
def monatsfristEnde77 (k : Fristkalender) (rechtskraft : KalenderTag) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .abgb903 .art5 k (Datum.plusMonate rechtskraft.val 1).toTag

/-- **§ 77 Satz 3:** Ist die Mitteilung am Tag `mitteilung` innerhalb der Frist? `ja` bis zum frühesten Ende, `nein` nach dem spätesten, `offen` dazwischen; am Tag der Rechtskraft rechtzeitig. Vor der Rechtskraft beginnt die Frist nicht; dazu sagt der Text nichts: `none`.
    * @key p77/t1/satz3 -/
def mitteilungRechtzeitig77 (k : Fristkalender) (rechtskraft mitteilung : KalenderTag) : Option Wertung :=
  if mitteilung.val.toTag < rechtskraft.val.toTag then none
  else some ((monatsfristEnde77 k rechtskraft).rechtzeitig mitteilung.val.toTag)

/-- **§ 77 Satz 3:** Kann die vom Gericht gestattete Übertragung dennoch nicht wirksam stattfinden? `ausgeschlossen`, wenn die Gesellschaft rechtzeitig mittels rekommandierten Schreibens mitteilt, dass sie die Übertragung zu den gleichen Bedingungen an einen anderen von ihr bezeichneten Erwerber gestatte; `offen` bei offener Frist oder offenen gleichen Bedingungen; ohne Gestattung des Gerichts, ohne Mitteilung, ohne rekommandiertes Schreiben oder ohne bezeichneten Erwerber ‚nicht geregelt‘ (der Tatbestand ist nicht erfüllt). Eine Mitteilung vor der Rechtskraft: `none`.
    * @key p77/t1/satz3 -/
def wirksamkeit77 (k : Fristkalender) (gerichtlichGestattet : Bool) (rechtskraft : KalenderTag) (m : Option Mitteilung77) : Option Ausgang :=
  match m with
  | none => some .nichtGeregelt
  | some m => (mitteilungRechtzeitig77 k rechtskraft m.tag).map fun r =>
      if !gerichtlichGestattet || !m.rekommandiert || !m.andererErwerberBezeichnet then .nichtGeregelt
      else ausschlussWenn (Wertung.und r m.gleicheBedingungen)

/-- **§ 77 Satz 1 und 3 mit § 76 Abs 2 Satz 3:** Ist die versagte Zustimmung durch das Gericht ersetzt? `ja`, wenn das Gericht die Übertragung gestattet hat und die Gesellschaft sie nach Satz 3 nicht abgewendet hat (`wirksamkeit77` nicht `ausgeschlossen`); `offen`, wenn das offen ist; ohne Gestattung oder bei Abwendung `nein`. Geht als Zustimmung in `uebertragung76` ein.
    * @key p77/t1/satz1
    * @key p77/t1/satz3 -/
def zustimmungErsetzt77 (gerichtlichGestattet : Bool) (wirksamkeit : Ausgang) : Wertung :=
  if !gerichtlichGestattet then .nein
  else match wirksamkeit with
    | .ausgeschlossen => .nein
    | .offen => .offen
    | _ => .ja

/-! ## Gesellschafter im Verhältnis zur Gesellschaft, Haftung und Erlöschen (§ 78) -/

/-- Welche Sicht gerechnet wird (keine Voreinstellung). -/
inductive Sicht78 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 78 Abs 1:** Gilt eine Person im Verhältnis zur Gesellschaft als Gesellschafter (darf die Gesellschaft sie so behandeln)? Wortlaut: ‚nur derjenige …, der im Firmenbuch als solcher aufscheint‘ ist eine notwendige Bedingung (ohne Eintragung `ausgeschlossen`, mit ihr ‚nicht geregelt‘). Sicht der Rechtsprechung: Wer eingetragen ist, ist es, auch ein ausgeschiedener Gesellschafter bis zu seiner Löschung (OGH RS0117624, `besteht`); wer nicht eingetragen ist, kann nicht berücksichtigt werden (OGH RS0060058, zum früheren Anteilbuch), außer die Gesellschaft handelt nach der tatsächlichen Rechtslage, nachdem er formgerecht erworben hat (OGH RS0112377, `besteht`). Die beiden Tatsachen der Rechtsprechung liest nur deren Sicht.
    * @key p78/abs1 -/
def gesellschafterGegenueberGesellschaft78 (s : Sicht78) (imFirmenbuch formgerechtErworben gesellschaftHandeltNachTatsaechlicherLage : Bool) : Ausgang :=
  match s with
  | .wortlaut => notwendigeBedingung (Wertung.ofBool imFirmenbuch)
  | .rechtsprechung =>
      if imFirmenbuch || (formgerechtErworben && gesellschaftHandeltNachTatsaechlicherLage) then .besteht else .ausgeschlossen

/-- Eine Leistung auf den Geschäftsanteil (§ 78 Abs 2; Tatsachen ohne Voreinstellung, Betrag in Cent). -/
structure Leistung78 where
  /-- Der Betrag. -/
  betrag : Nat
  /-- Der Tag der Fälligkeit. -/
  faelligAm : KalenderTag
  /-- Der Tag der Leistung, `none`: nicht geleistet. -/
  geleistetAm : Option KalenderTag
  deriving DecidableEq, Repr

/-- **§ 78 Abs 2:** Ist die Leistung ‚zur Zeit der Anmeldung des Überganges‘ rückständig? Fällig vor dem Tag der Anmeldung und bis dahin nicht geleistet: `ja`; fällig erst danach oder vorher geleistet: `nein`; Fälligkeit oder Leistung am Tag der Anmeldung selbst: `offen` (Uhrzeit). Ein Betrag von null ist keine Leistung: `none`.
    * @key p78/abs2 -/
def rueckstaendig78 (l : Leistung78) (anmeldung : KalenderTag) : Option Wertung :=
  if l.betrag = 0 then none
  else
    let a := anmeldung.val.toTag
    let f := l.faelligAm.val.toTag
    let faellig : Wertung := if f < a then .ja else if a < f then .nein else .offen
    let nichtGeleistet : Wertung :=
      match l.geleistetAm with
      | none => .ja
      | some g => if g.val.toTag < a then .nein else if a < g.val.toTag then .ja else .offen
    some (Wertung.und faellig nichtGeleistet)

/-- **§ 78 Abs 2:** Haftet der Erwerber für die Leistung zur ungeteilten Hand mit dem Rechtsvorgänger? `besteht`, wenn sie zur Zeit der Anmeldung rückständig ist; sonst ‚nicht geregelt‘; offen bleibt offen.
    * @key p78/abs2 -/
def haftungErwerber78 (l : Leistung78) (anmeldung : KalenderTag) : Option Ausgang :=
  (rueckstaendig78 l anmeldung).map folgeWenn

/-- **§ 78 Abs 2:** Die Summe, für die der Erwerber haftet, als (mindestens, höchstens): mindestens die sicher rückständigen Leistungen, höchstens dazu die offenen. Eine Leistung von null: `none`.
    * @key p78/abs2 -/
def haftungsbetrag78 (ls : List Leistung78) (anmeldung : KalenderTag) : Option (Nat × Nat) :=
  ls.foldr (fun l acc =>
    match acc, rueckstaendig78 l anmeldung with
    | some (lo, hi), some .ja => some (lo + l.betrag, hi + l.betrag)
    | some (lo, hi), some .offen => some (lo, hi + l.betrag)
    | some p, some .nein => some p
    | _, _ => none) (some (0, 0))

/-- **§ 78 Abs 2 (‚zur ungeteilten Hand‘):** Was die Gesellschaft vom Erwerber oder vom Rechtsvorgänger noch verlangen kann: der Betrag abzüglich dessen, was beide zusammen geleistet haben (wie § 10 Abs 4: `Anmeldung9.restschuld10`); mehr geleistet ist eine Rückforderung, die Abs 2 nicht regelt (`none`). Beide sind Schuldner; mehr als zwei Leistende sind unmöglich (`none`).
    * @key p78/abs2 -/
def restschuld78 (betrag : Nat) (geleistet : List Nat) : Option Nat :=
  if 2 < geleistet.length then none else Anmeldung9.restschuld10 betrag geleistet

/-- **§ 78 Abs 3 (Ende, offener Rahmen):** Die Ansprüche gegen den Rechtsvorgänger ‚erlöschen binnen fünf Jahren vom Tage der Anmeldung des Erwerbers‘: fünf Jahre ab diesem Tag (`Datum.plusJahre`, vom 29. Februar auf den 28. Februar). Ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht; eine Erlöschensfrist ist keine Verjährungsfrist, für die OGH RS0017550 § 903 Satz 3 ABGB ausdehnend anwendet (gelesen in `GmbHG.Haftung25`). Daher zwischen keiner Verschiebung (`Regel.keine`) und Art 5 EuFrÜb (`Regel.art5`), `offen` dazwischen (anders als `Haftung25.fuenfJahreAb25`: `erloeschen78_und_25`).
    * @key p78/abs3 -/
def erloeschensEnde78 (k : Fristkalender) (anmeldungDesErwerbers : KalenderTag) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .keine .art5 k (Datum.plusJahre anmeldungDesErwerbers.val 5).toTag

/-- **§ 78 Abs 3:** Besteht der Anspruch gegen den Rechtsvorgänger am Tag `tag` noch (ist er nicht erloschen)? `ja` bis zum frühesten Ende, `nein` nach dem spätesten, `offen` dazwischen; am Tag der Anmeldung `ja`. Für die Zeit vor der Anmeldung sagt Abs 3 nichts: `none`. Ob eine Klage vor dem Ende das Erlöschen hindert, sagt der Text nicht (nicht gerechnet).
    * @key p78/abs3 -/
def anspruchGegenRechtsvorgaenger78 (k : Fristkalender) (anmeldungDesErwerbers tag : KalenderTag) : Option Wertung :=
  if tag.val.toTag < anmeldungDesErwerbers.val.toTag then none
  else some ((erloeschensEnde78 k anmeldungDesErwerbers).rechtzeitig tag.val.toTag)

/-! ## Sätze: § 75 -/

/-- **Satz (§ 75 Abs 2 Satz 2 mit Abs 1, für alle Beträge):** Mangels anderer Festsetzung ergibt die Erhöhung im Verhältnis der erhöhten Stammeinlage genau den Umfang der Summe der Stammeinlagen (der Bruch ist gleich `b + w`), also dasselbe wie der einzige Anteil nach Abs 2 Satz 1 (`einAnteil75`). -/
theorem erhoeht75_wie_abs1 (b w : Nat) (hb : 0 < b) (hw : 0 < w) :
    ∃ z n, erhoehterUmfang75 b b w = some (z, n) ∧ z = (b + w) * n ∧
      umfang75 none (b + w) = some (b + w) ∧ einAnteil75 [b, w] = some (b + w) := by
  refine ⟨b * (b + w), b, ?_, ?_, ?_, ?_⟩
  · have h1 : ¬ (b = 0 ∨ w = 0) := by omega
    simp [erhoehterUmfang75, h1]
  · exact Nat.mul_comm b (b + w)
  · have h2 : ¬ b + w = 0 := by omega
    unfold umfang75
    simp only [h2, ↓reduceIte]
  · have h3 : ¬ b = 0 := by omega
    have h4 : ¬ w = 0 := by omega
    simp [einAnteil75, h3, h4]

/-- § 75 Abs 1 und 2: Stammeinlage 5 000 Euro, keine Festsetzung: Umfang 5 000 Euro; Festsetzung 6 000 Euro: 6 000 Euro; null unmöglich. Weitere Stammeinlage 2 500 Euro bei einem festgesetzten Umfang von 6 000 Euro: 9 000 Euro (Bruch 6 000 · 7 500 / 5 000). Zwei Gesellschafter mit 5 000 und 2 500 Euro: Quoten 2/3 und 1/3. -/
theorem anteil75_beispiele :
    umfang75 none 500000 = some 500000 ∧ umfang75 (some 600000) 500000 = some 600000 ∧
    umfang75 (some 0) 500000 = none ∧ umfang75 none 0 = none ∧
    erhoehterUmfang75 600000 500000 250000 = some (600000 * 750000, 500000) ∧
    600000 * 750000 = 900000 * 500000 ∧
    erhoehterUmfang75 600000 0 250000 = none ∧ erhoehterUmfang75 600000 500000 0 = none ∧
    quote75 [500000, 250000] 0 = some (500000, 750000) ∧ quote75 [500000, 250000] 1 = some (250000, 750000) ∧
    quote75 [500000, 250000] 2 = none ∧ quote75 [500000, 0] 0 = none ∧
    einAnteil75 [500000, 250000] = some 750000 ∧ einAnteil75 [] = none ∧ einAnteil75 [500000, 0] = none := by decide

/-- **Abweichung von `GmbHG.Gesellschafter` (§ 75 Abs 1 und § 82 Abs 2):** Der Geschäftsanteil bestimmt sich nach der übernommenen Stammeinlage, die Verteilung des Bilanzgewinns nach den eingezahlten (`Gesellschafter.anteil`). Zwei Gesellschafter mit je 5 000 Euro übernommener Stammeinlage, eingezahlt 5 000 und 1 250 Euro: gleiche Quote von 1/2, aber vom Bilanzgewinn von 10 000 Euro 8 000 und 2 000 Euro. Kein Widerspruch: zwei Bezugsgrößen. -/
theorem anteil75_und_gewinn82 :
    quote75 [500000, 500000] 0 = some (500000, 1000000) ∧ quote75 [500000, 500000] 1 = some (500000, 1000000) ∧
    Gesellschafter.anteil 1000000 500000 625000 = 800000 ∧ Gesellschafter.anteil 1000000 125000 625000 = 200000 := by decide

/-- § 75 Abs 3 und 4: Indossament wirkungslos, Inhaberurkunde verboten, Dividendenschein mit Einlieferung verboten und wirkungslos; Namensurkunde und Dividendenschein ohne Einlieferungsbedingung ‚nicht geregelt‘. -/
theorem urkunde75_beispiele :
    urkunde75 .uebertragungDurchIndossament = .ausgeschlossen ∧ urkunde75 .urkundeAufInhaber = .ausgeschlossen ∧
    urkunde75 .urkundeAufNamen = .nichtGeregelt ∧ urkunde75 (.dividendenschein true) = .ausgeschlossen ∧
    urkunde75 (.dividendenschein false) = .nichtGeregelt := by decide

/-! ## Sätze: § 76 -/

/-- § 76 Abs 1 und 2: Übertragung und Vererbung sind übertragbar bzw. vererblich; Übertragung mit Notariatsakt und ohne vertragliche Voraussetzungen `besteht`, schriftlich oder mit Anwaltsurkunde `ausgeschlossen`; versagte Zustimmung bei vinkulierten Anteilen `ausgeschlossen`, offene `offen`; ohne Vinkulierung ist die Zustimmung unerheblich; offene weitere Voraussetzung `offen`. -/
theorem uebertragung76_beispiele :
    uebertragbar76 .uebertragungUnterLebenden = .besteht ∧ uebertragbar76 .vererbung = .besteht ∧
    uebertragbar76 .verpfaendung = .nichtGeregelt ∧
    uebertragung76 .notariatsakt false .nein .ja = .besteht ∧
    uebertragung76 .schriftlich false .nein .ja = .ausgeschlossen ∧
    uebertragung76 .anwaltsurkunde false .nein .ja = .ausgeschlossen ∧
    uebertragung76 .notariatsakt true .nein .ja = .ausgeschlossen ∧
    uebertragung76 .notariatsakt true .offen .ja = .offen ∧
    uebertragung76 .notariatsakt true .ja .ja = .besteht ∧
    uebertragung76 .notariatsakt false .offen .ja = .besteht ∧
    uebertragung76 .notariatsakt false .ja .offen = .offen ∧
    uebertragung76 .notariatsakt false .ja .nein = .ausgeschlossen ∧
    uebertragung76 .schriftlich true .offen .offen = .ausgeschlossen := by decide

/-- § 76 Abs 2 und 3: Die Verpflichtung zur künftigen Abtretung braucht den Notariatsakt; Vererbung, Verpfändung und Treuhandvertrag nicht (‚nicht geregelt‘ in beiden Sichten, für den Treuhandvertrag OGH RS0010442). Die Übertragung der Treugeberstellung: Wortlaut ‚nicht geregelt‘, Rechtsprechung (RS0134718) wie die Übertragung. -/
theorem form76_beispiele :
    formerfordernis76 .wortlaut .verpflichtungZurKuenftigenAbtretung .notariatsakt .nein = .nichtGeregelt ∧
    formerfordernis76 .wortlaut .verpflichtungZurKuenftigenAbtretung .schriftlich .ja = .ausgeschlossen ∧
    formerfordernis76 .wortlaut .vererbung .muendlich .nein = .nichtGeregelt ∧
    formerfordernis76 .rechtsprechung .vererbung .muendlich .nein = .nichtGeregelt ∧
    formerfordernis76 .wortlaut .verpfaendung .muendlich .nein = .nichtGeregelt ∧
    formerfordernis76 .rechtsprechung .verpfaendung .schriftlich .nein = .nichtGeregelt ∧
    formerfordernis76 .wortlaut .treuhandvertrag .muendlich .nein = .nichtGeregelt ∧
    formerfordernis76 .rechtsprechung .treuhandvertrag .muendlich .nein = .nichtGeregelt ∧
    formerfordernis76 .wortlaut .uebertragungDerTreugeberstellung .schriftlich .nein = .nichtGeregelt ∧
    formerfordernis76 .rechtsprechung .uebertragungDerTreugeberstellung .schriftlich .nein = .ausgeschlossen ∧
    formerfordernis76 .rechtsprechung .uebertragungDerTreugeberstellung .notariatsakt .nein = .nichtGeregelt ∧
    formerfordernis76 .rechtsprechung .uebertragungUnterLebenden .schriftlich .ja = .ausgeschlossen := by decide

/-- **§ 76 Abs 2 Satz 2 und Heilung (Spannung, RS0060234):** Eine schriftliche Verpflichtung zur künftigen Abtretung, die tatsächlich ausgeführt ist (der Käufer hat die Mitgliedschaftsrechte längere Zeit ausgeübt): nach dem Wortlaut `ausgeschlossen`, nach der Rechtsprechung ‚nicht geregelt‘; nicht ausgeführt in beiden `ausgeschlossen`, offen nach der Rechtsprechung `offen`. -/
theorem heilung76_wortlaut_und_rechtsprechung :
    formerfordernis76 .wortlaut .verpflichtungZurKuenftigenAbtretung .schriftlich .ja = .ausgeschlossen ∧
    formerfordernis76 .rechtsprechung .verpflichtungZurKuenftigenAbtretung .schriftlich .ja = .nichtGeregelt ∧
    formerfordernis76 .rechtsprechung .verpflichtungZurKuenftigenAbtretung .schriftlich .nein = .ausgeschlossen ∧
    formerfordernis76 .rechtsprechung .verpflichtungZurKuenftigenAbtretung .schriftlich .offen = .offen ∧
    formerfordernis76 .rechtsprechung .verpflichtungZurKuenftigenAbtretung .notariatsakt .nein = .nichtGeregelt := by decide

/-- **Abgleich mit `GmbHG.Gesellschafter` (§ 76 Abs 2 und 3, für alle Formen und Wertungen):** Nach dem Wortlaut ist die Übertragung genau dann `ausgeschlossen`, wenn `Gesellschafter.wirkung` für die Abtretung ‚kein Geschäft‘ ergibt; ebenso die Verpflichtung zur künftigen Abtretung und `Gesellschafter.Geschaeft.abtretungsverpflichtung`; die Verpfändung ist in keiner Sicht und keiner Form ausgeschlossen, und `Gesellschafter.formgerecht` lässt jede Form zu. -/
theorem form76_wie_gesellschafter (s : Sicht76) (f : Gruendung.Form) (w : Wertung) :
    (formerfordernis76 .wortlaut .uebertragungUnterLebenden f w = .ausgeschlossen ↔
      Gesellschafter.wirkung .abtretung f = .keinGeschaeft) ∧
    (formerfordernis76 .wortlaut .verpflichtungZurKuenftigenAbtretung f w = .ausgeschlossen ↔
      Gesellschafter.wirkung .abtretungsverpflichtung f = .keinGeschaeft) ∧
    formerfordernis76 s .verpfaendung f w ≠ .ausgeschlossen ∧ Gesellschafter.formgerecht .verpfaendung f = true := by
  cases s <;> cases f <;> cases w <;> decide

/-- **Abweichungen von `GmbHG.Gesellschafter` (§ 76 Abs 3 Satz 2 und Heilung):** Eine mündliche Verpfändung ist dort `Gesellschafter.Wirkung.wirksam`; hier sagt Abs 3 Satz 2 nur, dass kein Notariatsakt nötig ist (‚nicht geregelt‘: ob sie wirksam ist, hängt an anderen Vorschriften). Eine schriftliche, tatsächlich ausgeführte Verpflichtung zur Abtretung ist dort ‚kein Geschäft‘, nach der Rechtsprechung hier (RS0060234) ‚nicht geregelt‘. -/
theorem form76_abweichung_gesellschafter :
    Gesellschafter.wirkung .verpfaendung .muendlich = .wirksam ∧
    formerfordernis76 .wortlaut .verpfaendung .muendlich .nein = .nichtGeregelt ∧
    Gesellschafter.wirkung .abtretungsverpflichtung .schriftlich = .keinGeschaeft ∧
    formerfordernis76 .rechtsprechung .verpflichtungZurKuenftigenAbtretung .schriftlich .ja = .nichtGeregelt := by decide

/-- **Abgleich mit `Pruefungen.Gesellschaftsvertrag` (§ 76 Abs 2, für alle anderen Formen):** Die Prüfung gibt einer Abtretungsklausel ohne Notariatsakt ‚keine rechtliche Wirkung‘; hier ist die Übertragung in jeder anderen Form als dem Notariatsakt `ausgeschlossen`. Kein Widerspruch. -/
theorem form76_wie_pruefung (f : Gruendung.Form) (w : Wertung) (h : f ≠ .notariatsakt) :
    Pruefungen.Gesellschaftsvertrag.Klausel.folge .abtretungOhneNotariatsakt = .ohneRechtlicheWirkung ∧
    formerfordernis76 .wortlaut .uebertragungUnterLebenden f w = .ausgeschlossen := by
  cases f <;> cases w <;> first | exact absurd rfl h | decide

/-- **Abgleich mit `GmbHG.Gesellschaftsvertrag4` (§ 76 Abs 2 Satz 2 und § 4 Abs 3 Satz 1, für alle Formen):** Die Verpflichtung zur künftigen Abtretung rechnet nach dem Wortlaut genau wie `Gesellschaftsvertrag4.formErfordernis4` für den Gesellschaftsvertrag (notwendige Bedingung des Notariatsakts); OGH RS0059756 nennt dort auch die ‚Vereinbarung über die künftige Abtretung‘. -/
theorem form76_wie_4 (f : Gruendung.Form) (w : Wertung) :
    formerfordernis76 .wortlaut .verpflichtungZurKuenftigenAbtretung f w =
      Gesellschaftsvertrag4.formErfordernis4 .wortlaut .gesellschaftsvertrag (form4Von76 f) ∧
    formerfordernis76 .wortlaut .verpflichtungZurKuenftigenAbtretung f w =
      Gesellschaftsvertrag4.formErfordernis4 .rechtssatzRS0059756 .vorvertrag (form4Von76 f) := by
  cases f <;> cases w <;> decide

/-- **Abgleich mit `FlexKapGG.Anteile` (§ 76 Abs 2 und § 12 FlexKapGG, für alle Formen):** Was bei der GmbH als Form der Übertragung genügt, genügt auch bei der FlexKapG (`FlexKapGG.Anteile.formgerechtFlex`). Abweichung: Die Anwaltsurkunde genügt bei der FlexKapG, bei der GmbH ist die Übertragung so `ausgeschlossen`. -/
theorem flexkapg76_abweichung (f : Gruendung.Form) (w : Wertung) :
    (formerfordernis76 .wortlaut .uebertragungUnterLebenden f w ≠ .ausgeschlossen →
      FlexKapGG.Anteile.formgerechtFlex .geschaeftsanteil f = true) ∧
    FlexKapGG.Anteile.formgerechtFlex .geschaeftsanteil .anwaltsurkunde = true ∧
    formerfordernis76 .wortlaut .uebertragungUnterLebenden .anwaltsurkunde w = .ausgeschlossen := by
  cases f <;> cases w <;> decide

/-- **Abgleich mit `GmbHG.Gesellschaftsvertrag4` (§ 8 Abs 2 und § 76 Abs 2 Satz 3, für alle Nebenleistungen):** Setzt der Vertrag die Zustimmung der Gesellschaft fest, ist die Anforderung des § 8 Abs 2 erfüllt (`Gesellschaftsvertrag4.vinkulierung8` ‚nicht geregelt‘), und ohne Zustimmung ist die Übertragung nach § 76 Abs 2 Satz 3 `ausgeschlossen`, mit ihr `besteht`. -/
theorem vinkulierung8_und_76 (n : Gesellschaftsvertrag4.Nebenleistung8) (h : n.zustimmungserfordernisFestgesetzt = true) :
    Gesellschaftsvertrag4.vinkulierung8 n = .nichtGeregelt ∧
    uebertragung76 .notariatsakt n.zustimmungserfordernisFestgesetzt .nein .ja = .ausgeschlossen ∧
    uebertragung76 .notariatsakt n.zustimmungserfordernisFestgesetzt .ja .ja = .besteht := by
  unfold Gesellschaftsvertrag4.vinkulierung8 Gesellschaftsvertrag4.anforderungBeiTatbestand8
  rw [h]
  cases Gesellschaftsvertrag4.nebenleistungspflicht8 n <;> decide

/-- **Satz (RS0123221 und `GmbHG.Gesellschafter`, für alle Stimmen):** Ohne Einigkeit aller und ohne Regel im Vertrag ist die Zustimmung genau dann erteilt, wenn der Beschluss nach `Gesellschafter.angenommen` mit einfacher Mehrheit angenommen ist; bei Einigkeit aller immer. -/
theorem zustimmung76_wie_gesellschafter (ja nein : Nat) (m : Option Gesellschafter.Mehrheit) :
    (zustimmungDurchBeschluss76 false none ja nein = .ja ↔ Gesellschafter.angenommen .einfach ja nein = true) ∧
    zustimmungDurchBeschluss76 true m ja nein = .ja := by
  constructor
  · cases h : Gesellschafter.angenommen .einfach ja nein <;> simp [zustimmungDurchBeschluss76, h, Wertung.ofBool]
  · simp [zustimmungDurchBeschluss76]

/-- RS0123221: 51 gegen 49 Stimmen genügt mit einfacher Mehrheit, 50 gegen 50 nicht; verlangt der Vertrag drei Viertel, genügen 75 gegen 25, 74 gegen 26 nicht. -/
theorem zustimmung76_beispiele :
    zustimmungDurchBeschluss76 false none 51 49 = .ja ∧ zustimmungDurchBeschluss76 false none 50 50 = .nein ∧
    zustimmungDurchBeschluss76 false (some .dreiViertel) 75 25 = .ja ∧
    zustimmungDurchBeschluss76 false (some .dreiViertel) 74 26 = .nein ∧
    zustimmungDurchBeschluss76 true (some .einstimmig) 0 5 = .ja := by decide

/-- § 76 Abs 3: Die Verpfändung folgt den vertraglichen Voraussetzungen der Übertragung (Lesart), nicht der Form: ohne Vinkulierung befugt, mit versagter Zustimmung ausgeschlossen, offen offen; in jeder Form ohne Notariatsakt. -/
theorem verpfaendung76_beispiele :
    verpfaendung76 false .nein .ja = .besteht ∧ verpfaendung76 true .nein .ja = .ausgeschlossen ∧
    verpfaendung76 true .offen .ja = .offen ∧ verpfaendung76 true .ja .ja = .besteht ∧
    verpfaendung76 false .ja .nein = .ausgeschlossen ∧ verpfaendung76 false .ja .offen = .offen := by decide

/-! ## Sätze: § 77 -/

/-- Ein Antrag nach § 77 mit allen Voraussetzungen.
    * Beispieldaten, keine Stelle des Gesetzes. -/
def musterAntrag77 : Antrag77 :=
  { zustimmungImVertragNotwendig := true, zustimmungVersagt := true, teilEinesGeschaeftsanteils := false,
    stammeinlage := 500000, eingezahlt := 500000, ausreichendeGruendeFuerDieVerweigerung := .nein,
    schaedigungDerGesellschaft := .nein, schaedigungDerUebrigenGesellschafter := .nein, schaedigungDerGlaeubiger := .nein }

/-- **Grenze (§ 77 Satz 1):** Voll eingezahlt (5 000 Euro): Befugnis; ein Cent weniger: ‚nicht geregelt‘; mehr eingezahlt als die Stammeinlage: `none`. Ausreichende Gründe oder eine Schädigung schließen die Befugnis aus der Gestattung aus (‚nicht geregelt‘), offene Wertungen `offen`, eine feststehende Schädigung schlägt eine offene. Ohne Vinkulierung oder ohne Versagung ‚nicht geregelt‘. -/
theorem gestattung77_beispiele :
    gestattung77 .wortlaut musterAntrag77 = some .besteht ∧
    gestattung77 .wortlaut { musterAntrag77 with eingezahlt := 499999 } = some .nichtGeregelt ∧
    gestattung77 .wortlaut { musterAntrag77 with eingezahlt := 500001 } = none ∧
    gestattung77 .wortlaut { musterAntrag77 with stammeinlage := 0, eingezahlt := 0 } = none ∧
    gestattung77 .wortlaut { musterAntrag77 with ausreichendeGruendeFuerDieVerweigerung := .ja } = some .nichtGeregelt ∧
    gestattung77 .wortlaut { musterAntrag77 with schaedigungDerGesellschaft := .ja } = some .nichtGeregelt ∧
    gestattung77 .wortlaut { musterAntrag77 with schaedigungDerUebrigenGesellschafter := .ja } = some .nichtGeregelt ∧
    gestattung77 .wortlaut { musterAntrag77 with schaedigungDerGlaeubiger := .ja } = some .nichtGeregelt ∧
    gestattung77 .wortlaut { musterAntrag77 with schaedigungDerGlaeubiger := .offen } = some .offen ∧
    gestattung77 .wortlaut { musterAntrag77 with schaedigungDerGlaeubiger := .offen, schaedigungDerGesellschaft := .ja } = some .nichtGeregelt ∧
    gestattung77 .wortlaut { musterAntrag77 with zustimmungImVertragNotwendig := false } = some .nichtGeregelt ∧
    gestattung77 .wortlaut { musterAntrag77 with zustimmungVersagt := false } = some .nichtGeregelt ∧
    gestattung77 .rechtsprechung musterAntrag77 = some .besteht := by decide

/-- **§ 77 und Teilabtretung (Spannung, RS0060288 und RS0059929):** Soll nur ein Teil übertragen werden, gibt der Wortlaut keine Befugnis (‚nicht geregelt‘), die Rechtsprechung schließt die Ersetzung aus. -/
theorem teil77_wortlaut_und_rechtsprechung :
    gestattung77 .wortlaut { musterAntrag77 with teilEinesGeschaeftsanteils := true } = some .nichtGeregelt ∧
    gestattung77 .rechtsprechung { musterAntrag77 with teilEinesGeschaeftsanteils := true } = some .ausgeschlossen := by decide

/-- § 77 Satz 2: Anhörung, sobald über eine Gestattung zu entscheiden ist. -/
theorem anhoerung77_beispiele : anhoerung77 true = .besteht ∧ anhoerung77 false = .nichtGeregelt := by decide

/-- Eine Mitteilung mit allen Merkmalen am Tag `t`.
    * Beispieldaten, keine Stelle des Gesetzes. -/
def musterMitteilung77 (t : KalenderTag) : Mitteilung77 :=
  { tag := t, rekommandiert := true, andererErwerberBezeichnet := true, gleicheBedingungen := .ja }

/-- **§ 77 Satz 3, Fristende auf einem Feiertag:** Rechtskraft am Sonntag, 8. 11. 2026: Der Monat endet rechnerisch am Feiertag, Dienstag, 8. 12. 2026; beide Rahmen verschieben auf Mittwoch, 9. 12. Mitteilung am 9. 12.: die Übertragung kann nicht wirksam stattfinden; am 10. 12.: ‚nicht geregelt‘ (zu spät); am Tag der Rechtskraft rechtzeitig, davor `none`. Ohne rekommandiertes Schreiben, ohne bezeichneten Erwerber, ohne Gestattung oder ohne Mitteilung ‚nicht geregelt‘; offene gleiche Bedingungen `offen`. -/
theorem monatsfrist77_feiertag :
    monatsfristEnde77 (argKalender .offen) (kt 2026 11 8) = .am (tagNr 2026 12 9) ∧
    mitteilungRechtzeitig77 (argKalender .offen) (kt 2026 11 8) (kt 2026 12 9) = some .ja ∧
    mitteilungRechtzeitig77 (argKalender .offen) (kt 2026 11 8) (kt 2026 12 10) = some .nein ∧
    mitteilungRechtzeitig77 (argKalender .offen) (kt 2026 11 8) (kt 2026 11 8) = some .ja ∧
    mitteilungRechtzeitig77 (argKalender .offen) (kt 2026 11 8) (kt 2026 11 7) = none ∧
    wirksamkeit77 (argKalender .offen) true (kt 2026 11 8) (some (musterMitteilung77 (kt 2026 12 9))) = some .ausgeschlossen ∧
    wirksamkeit77 (argKalender .offen) true (kt 2026 11 8) (some (musterMitteilung77 (kt 2026 12 10))) = some .nichtGeregelt ∧
    wirksamkeit77 (argKalender .offen) true (kt 2026 11 8) (some (musterMitteilung77 (kt 2026 11 7))) = none ∧
    wirksamkeit77 (argKalender .offen) true (kt 2026 11 8) (some { musterMitteilung77 (kt 2026 12 1) with rekommandiert := false }) = some .nichtGeregelt ∧
    wirksamkeit77 (argKalender .offen) true (kt 2026 11 8) (some { musterMitteilung77 (kt 2026 12 1) with andererErwerberBezeichnet := false }) = some .nichtGeregelt ∧
    wirksamkeit77 (argKalender .offen) true (kt 2026 11 8) (some { musterMitteilung77 (kt 2026 12 1) with gleicheBedingungen := .offen }) = some .offen ∧
    wirksamkeit77 (argKalender .offen) false (kt 2026 11 8) (some (musterMitteilung77 (kt 2026 12 1))) = some .nichtGeregelt ∧
    wirksamkeit77 (argKalender .offen) true (kt 2026 11 8) none = some .nichtGeregelt := by decide +kernel

/-- **§ 77 Satz 3, Samstag (offener Rahmen):** Rechtskraft am 5. 11. 2026: Ende rechnerisch am Samstag, 5. 12. 2026; nach § 903 Satz 3 ABGB dort, nach Art 5 EuFrÜb am Montag, 7. 12. Mitteilung am Samstag wirkt, am Montag `offen`, am Dienstag ‚nicht geregelt‘. -/
theorem monatsfrist77_samstag :
    monatsfristEnde77 (argKalender .offen) (kt 2026 11 5) = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    wirksamkeit77 (argKalender .offen) true (kt 2026 11 5) (some (musterMitteilung77 (kt 2026 12 5))) = some .ausgeschlossen ∧
    wirksamkeit77 (argKalender .offen) true (kt 2026 11 5) (some (musterMitteilung77 (kt 2026 12 7))) = some .offen ∧
    wirksamkeit77 (argKalender .offen) true (kt 2026 11 5) (some (musterMitteilung77 (kt 2026 12 8))) = some .nichtGeregelt := by decide +kernel

/-- **§§ 76 und 77 zusammen:** Vinkulierter Anteil, Zustimmung versagt, das Gericht gestattet: Ohne Abwendung durch die Gesellschaft ist die Zustimmung ersetzt und die Übertragung mit Notariatsakt `besteht`; wendet die Gesellschaft rechtzeitig ab, ist sie `ausgeschlossen`; ist die Abwendung offen, `offen`; ohne Gestattung `ausgeschlossen`. -/
theorem ersetzung77_und_76 :
    uebertragung76 .notariatsakt true (zustimmungErsetzt77 true .nichtGeregelt) .ja = .besteht ∧
    uebertragung76 .notariatsakt true (zustimmungErsetzt77 true .ausgeschlossen) .ja = .ausgeschlossen ∧
    uebertragung76 .notariatsakt true (zustimmungErsetzt77 true .offen) .ja = .offen ∧
    uebertragung76 .notariatsakt true (zustimmungErsetzt77 false .nichtGeregelt) .ja = .ausgeschlossen ∧
    zustimmungErsetzt77 true .besteht = .ja := by decide

/-! ## Sätze: § 78 -/

/-- **§ 78 Abs 1 (Spannung, RS0112377 und RS0117624):** Eingetragen: nach dem Wortlaut ‚nicht geregelt‘ (die notwendige Bedingung ist erfüllt), nach der Rechtsprechung `besteht`. Nicht eingetragen, aber formgerecht erworben, und die Gesellschaft handelt danach: nach dem Wortlaut `ausgeschlossen`, nach der Rechtsprechung `besteht`; ohne formgerechten Erwerb oder ohne dieses Handeln in beiden `ausgeschlossen`. -/
theorem firmenbuch78_wortlaut_und_rechtsprechung :
    gesellschafterGegenueberGesellschaft78 .wortlaut true false false = .nichtGeregelt ∧
    gesellschafterGegenueberGesellschaft78 .rechtsprechung true false false = .besteht ∧
    gesellschafterGegenueberGesellschaft78 .wortlaut false true true = .ausgeschlossen ∧
    gesellschafterGegenueberGesellschaft78 .rechtsprechung false true true = .besteht ∧
    gesellschafterGegenueberGesellschaft78 .rechtsprechung false true false = .ausgeschlossen ∧
    gesellschafterGegenueberGesellschaft78 .rechtsprechung false false true = .ausgeschlossen := by decide

/-- **Satz (§ 78 Abs 1, für alle Eingaben):** Wer im Firmenbuch steht, ist in keiner Sicht ausgeschlossen; wer nicht dort steht, nach dem Wortlaut immer. -/
theorem firmenbuch78_allgemein (s : Sicht78) (e h : Bool) :
    gesellschafterGegenueberGesellschaft78 s true e h ≠ .ausgeschlossen ∧
    gesellschafterGegenueberGesellschaft78 .wortlaut false e h = .ausgeschlossen := by
  cases s <;> cases e <;> cases h <;> decide

/-- **Grenze (§ 78 Abs 2):** Anmeldung am 10. 12. 2026. Fällig am 9. 12., nicht geleistet: rückständig, der Erwerber haftet; fällig am 11. 12.: nicht rückständig; fällig am 10. 12.: `offen`; fällig am 1. 12., geleistet am 9. 12.: nicht rückständig, geleistet am 11. 12.: rückständig, am 10. 12.: `offen`; ein Betrag von null `none`. -/
theorem rueckstand78_grenze :
    rueckstaendig78 ⟨10000, kt 2026 12 9, none⟩ (kt 2026 12 10) = some .ja ∧
    rueckstaendig78 ⟨10000, kt 2026 12 11, none⟩ (kt 2026 12 10) = some .nein ∧
    rueckstaendig78 ⟨10000, kt 2026 12 10, none⟩ (kt 2026 12 10) = some .offen ∧
    rueckstaendig78 ⟨10000, kt 2026 12 1, some (kt 2026 12 9)⟩ (kt 2026 12 10) = some .nein ∧
    rueckstaendig78 ⟨10000, kt 2026 12 1, some (kt 2026 12 11)⟩ (kt 2026 12 10) = some .ja ∧
    rueckstaendig78 ⟨10000, kt 2026 12 1, some (kt 2026 12 10)⟩ (kt 2026 12 10) = some .offen ∧
    rueckstaendig78 ⟨0, kt 2026 12 1, none⟩ (kt 2026 12 10) = none ∧
    haftungErwerber78 ⟨10000, kt 2026 12 9, none⟩ (kt 2026 12 10) = some .besteht ∧
    haftungErwerber78 ⟨10000, kt 2026 12 11, none⟩ (kt 2026 12 10) = some .nichtGeregelt := by decide

/-- § 78 Abs 2: Drei Leistungen zu 100, 200 und 300 Euro, fällig am 9., 10. und 11. 12. 2026, Anmeldung am 10. 12.: mindestens 100, höchstens 300 Euro. Zur ungeteilten Hand: 300 Euro, geleistet 100 und 150 Euro, offen 50 Euro; zu viel geleistet oder drei Leistende `none`. -/
theorem haftungsbetrag78_beispiele :
    haftungsbetrag78 [⟨10000, kt 2026 12 9, none⟩, ⟨20000, kt 2026 12 10, none⟩, ⟨30000, kt 2026 12 11, none⟩] (kt 2026 12 10) = some (10000, 30000) ∧
    haftungsbetrag78 [⟨10000, kt 2026 12 9, none⟩, ⟨0, kt 2026 12 9, none⟩] (kt 2026 12 10) = none ∧
    haftungsbetrag78 [] (kt 2026 12 10) = some (0, 0) ∧
    restschuld78 30000 [10000, 15000] = some 5000 ∧ restschuld78 30000 [30000, 1] = none ∧
    restschuld78 30000 [100, 100, 100] = none := by decide

/-- **§ 78 Abs 3, Fristende auf einem Feiertag:** Anmeldung des Erwerbers am 8. 12. 2021: Die fünf Jahre enden rechnerisch am Feiertag, Dienstag, 8. 12. 2026; ohne Verschiebung dort, nach Art 5 EuFrÜb am 9. 12. Am 8. 12. besteht der Anspruch noch, am 9. 12. `offen`, am 10. 12. ist er erloschen; am Tag der Anmeldung besteht er, davor `none`. -/
theorem erloeschen78_feiertag :
    erloeschensEnde78 (argKalender .offen) (kt 2021 12 8) = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    anspruchGegenRechtsvorgaenger78 (argKalender .offen) (kt 2021 12 8) (kt 2026 12 8) = some .ja ∧
    anspruchGegenRechtsvorgaenger78 (argKalender .offen) (kt 2021 12 8) (kt 2026 12 9) = some .offen ∧
    anspruchGegenRechtsvorgaenger78 (argKalender .offen) (kt 2021 12 8) (kt 2026 12 10) = some .nein ∧
    anspruchGegenRechtsvorgaenger78 (argKalender .offen) (kt 2021 12 8) (kt 2021 12 8) = some .ja ∧
    anspruchGegenRechtsvorgaenger78 (argKalender .offen) (kt 2021 12 8) (kt 2021 12 7) = none := by decide +kernel

/-- **Abweichung von `GmbHG.Haftung25` (§ 78 Abs 3 und § 25 Abs 6):** Bei einem Ende am Feiertag 8. 12. 2026 rücken die fünf Jahre des § 25 Abs 6 (Verjährung, § 903 Satz 3 ABGB wie in `GmbHG.Haftung25`) fest auf den 9. 12.; das Erlöschen nach § 78 Abs 3 ist am 9. 12. `offen`. Am Samstag, 5. 12. 2026, sind beide zwischen Samstag und Montag offen. -/
theorem erloeschen78_und_25 :
    Haftung25.fuenfJahreAb25 (argKalender .offen) ⟨2021, 12, 8⟩ = .am (tagNr 2026 12 9) ∧
    erloeschensEnde78 (argKalender .offen) (kt 2021 12 8) = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    Haftung25.fuenfJahreAb25 (argKalender .offen) ⟨2021, 12, 5⟩ = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    erloeschensEnde78 (argKalender .offen) (kt 2021 12 5) = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) := by decide +kernel

end AustrianLawLean.GmbHG.Geschaeftsanteile75
