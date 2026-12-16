import AustrianLawLean.Grundlagen.Wertung

/-!
# Bürgschaftsvertrag: Begriff, Form, Fähigkeit, Gegenstand, Bestand der Hauptschuld, Umfang und Einwendungen (§§ 1346, 1348 bis 1354 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1346 (`NOR12019091`), § 1348 (`NOR12019093`), § 1349 (`NOR12019094`), § 1350 (`NOR12019095`), § 1351 (`NOR12019096`), § 1352 (`NOR12019097`), § 1353 (`NOR12019098`), § 1354 (`NOR12019099`). Die Arten des Einstehens für einen Anderen (§§ 1343 bis 1345, 1347) stehen in `ABGB.Befestigung`, die Inanspruchnahme (§§ 1355 bis 1357) in `ABGB.BuergschaftInanspruchnahme`, der Rückgriff in `ABGB.BuergschaftRueckgriff`, die Pflichten des Gläubigers in `ABGB.BuergschaftSchutz`, das Erlöschen in `ABGB.BuergschaftErloeschen`. Die Verbraucherbürgschaft (Interzession) steht in `KSchG.Interzession`.

Zitate:
* **§ 1346 ABGB (a) Als Bürge):** „(1) Wer sich zur Befriedigung des Gläubigers auf den Fall verpflichtet, daß der erste Schuldner die Verbindlichkeit nicht erfülle, wird ein Bürge, und das zwischen ihm und dem Gläubiger getroffene Uebereinkommen ein Bürgschaftsvertrag genannt. Hier bleibt der erste Schuldner noch immer der Hauptschuldner, und der Bürge kommt nur als Nachschuldner hinzu. (2) Zur Gültigkeit des Bürgschaftsvertrages ist erforderlich, daß die Verpflichtungserklärung des Bürgen schriftlich abgegeben wird.“
* **§ 1348 ABGB (Entschädigungsbürge):** „Wer dem Bürgen auf den Fall, daß derselbe durch seine Bürgschaft zu Schaden kommen sollte, Entschädigung zusagt, heißt Entschädigungsbürge.“
* **§ 1349 ABGB (Wer sich verbürgen könne):** „Fremde Verbindlichkeiten kann ohne Unterschied des Geschlechtes jedermann auf sich nehmen, dem die freye Verwaltung seines Vermögens zusteht.“
* **§ 1350 ABGB (Für welche Verbindlichkeiten):** „Eine Bürgschaft kann nicht nur über Summen und Sachen, sondern auch über erlaubte Handlungen und Unterlassungen in Beziehung auf den Vortheil oder Nachtheil, welcher aus denselben für den Sichergestellten entstehen kann, geleistet werden.“
* **§ 1351 ABGB:** „Verbindlichkeiten, welche nie zu Recht bestanden haben, oder schon aufgehoben sind, können weder übernommen, noch bekräftiget werden.“
* **§ 1352 ABGB:** „Wer sich für eine Person verbürgt, die sich vermöge ihrer persönlichen Eigenschaft nicht verbinden kann, ist, obschon ihm diese Eigenschaft unbekannt war, gleich einem ungetheilten Mitschuldner verpflichtet (§. 896).“
* **§ 1353 ABGB (Umfang der Bürgschaft):** „Die Bürgschaft kann nicht weiter ausgedehnt werden, als sich der Bürge ausdrücklich erkläret hat. Wer sich für ein zinsbares Capital verbürget, haftet nur für jene rückständigen Zinsen, welche der Gläubiger noch nicht einzutreiben berechtiget war.“
* **§ 1354 ABGB:** „Von der Einwendung, wodurch ein Schuldner nach Vorschrift der Gesetze die Beybehaltung eines Theiles seines Vermögens zu seinem Unterhalte zu fordern berechtiget ist, kann der Bürge nicht Gebrauch machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1346"` (162 Treffer), `"ABGB §1348"` (5 Treffer, alle gelesen), `"ABGB §1349"` (0 Treffer), `"ABGB §1350"` (4 Treffer, alle gelesen), `"ABGB §1351"` (8 Treffer, alle gelesen), `"ABGB §1352"` (2 Treffer, nur die Kurzfassungen gelesen), `"ABGB §1353"` (48 Treffer), `"ABGB §1354"` (1 Treffer, gelesen); bei §§ 1346 und 1353 die ersten zehn mit Text gelesen. Nicht abgefragt: die übrigen 152 Treffer zu § 1346 und 38 zu § 1353, VwGH und VfGH.
* **§ 1346, OGH RS0032169** (`ECLI:AT:OGH0002:1973:RS0032169`, 3 Ob 53/73 u. a.; zuletzt 27. 4. 2026): »Jede Bürgschaft (auch die Verpflichtung des Bürgen und Zahlers) ist gegenüber der Hauptschuld akzessorisch.« Das trägt `Buergschaft.gueltig` und `haftungCent`.
* **§ 1346 Abs 2, OGH RS0118519** (`ECLI:AT:OGH0002:2003:RS0118519`, 1 Ob 213/03k u. a.; zuletzt 4 Ob 83/25x, 27. 4. 2026): In einer Bürgschaftserklärung nach § 1346 Abs 2 müsse »das Ausmaß des Haftungsrisikos in der Urkunde - nach objektiven Kriterien - hinreichend angedeutet sein, um dem Warnzweck der Formvorschrift zu genügen«. **RS0032050** (`ECLI:AT:OGH0002:1963:RS0032050`, 7 Ob 125/63 u. a.; zuletzt 27. 4. 2026): »Die Bürgschaftserklärung muss nicht den vollen Inhalt der Bürgschaftshaftung angeben. Es genügt, wenn aus der Urkunde die wesentlichen Merkmale der Bürgschaftsverpflichtung hervorgehen.« **RS0017280** (`ECLI:AT:OGH0002:1979:RS0017280`, 4 Ob 546/79 u. a.; zuletzt 16. 12. 2025): »Auch für eine formbedürftige Willenserklärung gilt der Grundsatz, dass eine bloße Falschbezeichnung nicht schadet«; als Vertragsinhalt gelte, »was beide Parteien gewollt haben«. Siehe Spannungen.
* **§ 1346 Abs 2, OGH RS0126113** (`ECLI:AT:OGH0002:2010:RS0126113`, 4 Ob 205/09i, 6 Ob 71/24w; 26. 3. 2025): »Für den Beitritt zu einer materiell fremden Schuld besteht die Formpflicht analog zu § 1346 Abs 2 ABGB auch dann, wenn für den Interzedenten erkennbar ist, dass ein allfälliger Regressanspruch faktisch nicht durchsetzbar wäre.« **RS0126112** (`ECLI:AT:OGH0002:2010:RS0126112`): Die Gleichstellung von Schuldbeitritt, Garantie und Bürgschaft zwinge »zur analogen Anwendung des Schriftformerfordernisses auf alle Fälle der Interzession iSv § 25c KSchG, und zwar ohne Beschränkung auf Verbrauchergeschäfte«. Dagegen **RS0032220** (`ECLI:AT:OGH0002:1976:RS0032220`, zuletzt 20. 4. 2010, zu § 1347): »Der Schuldbeitritt setzt keine schriftliche Verpflichtungserklärung voraus.« Siehe Spannungen.
* **§§ 1346, 1348, OGH RS0032233** (`ECLI:AT:OGH0002:1979:RS0032233`, 4 Ob 546/79; 27. 11. 1979): »Auch für die im Gesetz nicht ausdrücklich geregelte, im Sinne der §§ 1348 und 1356 ABGB zu behandelnde Ausfallsbürgschaft gilt die Formvorschrift des § 1346 Abs 2 ABGB.« **RS0032200** (`ECLI:AT:OGH0002:1929:RS0032200`, 2 Ob 737/29, 2 Ob 985/30, 3 Ob 85/70; 16. 9. 1970): »Für die Entschädigungsbürgschaft und für das Übereinkommen über den Rückgriff zwischen mehreren Bürgen ist die Schriftform nicht notwendig.«
* **§ 1348, OGH RS0032098, RS0032139, RS0032140** (je gelesen): Der Bürge könne keine Schuldtilgung mit einer Gegenforderung des Hauptschuldners herbeiführen und habe daran kein Zurückbehaltungsrecht (RS0032098, `ECLI:AT:OGH0002:1991:RS0032098`: »Dem Bürgen steht keine Befugnis zu, eine Schuldtilgung mit einer nicht ihm, sondern dem Hauptschuldner zustehenden Gegenforderung herbeizuführen; eine solche Gegenforderung gibt dem Bürgen auch kein Zurückbehaltungsrecht.«); Wahrscheinlichkeitsprognose der Bank vor Inanspruchnahme des Ausfallsbürgen (RS0032139); Darlehen des Bürgen zur Zahlung als Schaden nach § 1348 (RS0032140). Nur RS0032098 ist modelliert (`buergeDarf`).
* **§ 1350, OGH RS0032062** (`ECLI:AT:OGH0002:1956:RS0032062`, 7 Ob 534/56 u. a.; zuletzt 27. 6. 2016): »Die Übernahme der Bürgschaft für einen in seiner Höhe ziffernmäßig noch nicht feststehenden Kredit ist grundsätzlich wirksam und entspricht den Bedürfnissen des Wirtschaftslebens.« **RS0032143** (`ECLI:AT:OGH0002:1962:RS0032143`, 6 Ob 22/62 u. a.; zuletzt 26. 5. 2004): Es könne auch für künftig entstehende und bedingte Forderungen gebürgt werden, »Allerdings muß die künftige Verbindlichkeit sachlich begrenzt sein«. **RS0032147** (`ECLI:AT:OGH0002:1969:RS0032147`): Bürgschaft eines Dienstnehmers für Sozialversicherungsschulden des Dienstgebers sei zulässig. **RS0032148** (`ECLI:AT:OGH0002:1990:RS0032148`, 3 Ob 62/90): »Die Verbürgung für eine Naturalobligation ist möglich.«
* **§ 1351, OGH RS0032149** (`ECLI:AT:OGH0002:1956:RS0032149`, zuletzt 27. 6. 2016): »Eine Verbürgung für bedingte oder künftige Forderungen ist zulässig.« **RS0032150** (`ECLI:AT:OGH0002:1992:RS0032150`, 7 Ob 578/92 u. a.; zuletzt 20. 10. 2011): »Dem Bürgen - dies gilt auch für den Bürgen und Zahler - stehen alle Einwendungen aus dem Bestand und dem Erlöschen der Hauptschuld offen, wie sich auch dem Hauptschuldner zustehen. Dazu gehört auch die dem Hauptschuldner gewährte reine Stundung.« **RS0118644** (`ECLI:AT:OGH0002:2004:RS0118644`, 7 Ob 25/04h): »Der Bürge ist zur Anfechtung des Grundgeschäftes wegen Irrtums nicht legitimiert, da nur dem Hauptschuldner ein Gestaltungsrecht (eine sog rechtsverfolgende Einrede) zusteht.« **RS0032152** (`ECLI:AT:OGH0002:1964:RS0032152`, 8 Ob 120/64): Der Bürge für den Unternehmenskaufpreis könne Zahlung nicht mit der Begründung ablehnen, dass der Vermieter künftig Rechte aus einem Untervermietungsverbot ableiten könnte, »wenn er den Bürgschaftsvertrag nicht wegen Irrtums anficht«.
* **§ 1351, OGH RS0127416, RS0032151, Handelsgericht Wien RWH0000001** (je gelesen): Gutschriften im zweipersonalen Verhältnis bei Haftung des Bürgen und Zahlers für einen Kreditsaldo (RS0127416), Pfandrecht für verjährte Forderung (RS0032151), Rückstandsausweis (RWH0000001). Nicht modelliert.
* **§ 1353, OGH RS0032164** (`ECLI:AT:OGH0002:1986:RS0032164`, 3 Ob 123/85 u. a.; zuletzt 6. 7. 2026): »Bei einer Teilbürgschaft sind Teilzahlungen eines Hauptschuldners zunächst auf den nicht verbürgten Teil anzurechnen.« Das ist `verbuergterRestCent`. **RS0032168** (`ECLI:AT:OGH0002:1974:RS0032168`, zu § 1353 und § 1357, zuletzt 4. 8. 2010): Mangels gegenteiliger Abrede hafte der Bürge, der sich für Forderungen aus einem Kreditverhältnis bis zu einem bestimmten Höchstbetrag verbürgt, »mit diesem Betrag auch dann, wenn der Gläubiger dem Hauptschuldner Kredit im weiteren Umfang gewährte«. Das ist `haftungCent`.
* **§ 1353, OGH RS0032155** (`ECLI:AT:OGH0002:1974:RS0032155`, zuletzt 27. 4. 2026): »Bürgschaften können ohne Rücksicht auf die Dauer des zu befestigenden Rechtsgeschäftes zeitlich begrenzt werden.« (zur Befristung siehe `ABGB.BuergschaftErloeschen`). **RS0018048** (`ECLI:AT:OGH0002:1993:RS0018048`, zuletzt 13. 4. 2016): § 1353 sei analog auch auf den zu Gutstehungszwecken beitretenden Mitschuldner anzuwenden; die Ausweitung des Kredits durch den Hauptschuldner erweitere grundsätzlich die Haftung des Mitschuldners nicht (die Ausnahme beim Vertreter des Hauptschuldners ist nicht modelliert). **RS0032137** siehe `ABGB.Befestigung`.
* **§ 1353, OGH RS0016906, RS0032209, RS0032229, RS0032109** (je gelesen): Klausel über Stundung oder Laufzeitverlängerung im Vertragsformblatt (RS0016906, § 879 Abs 3), Verjährung der Bürgschaftsschuld (RS0032209), Wiederaufleben der Hauptschuld nach erfolgreicher Anfechtung (RS0032229), Ausgleichsbürgschaft (RS0032109). Nicht modelliert.
* **§ 1346, OGH RS0018027, RS0016992, RS0017039, RS0016949** (je gelesen): Bankgarantie und Patronatserklärung (Sicherungen, die nicht Bürgschaft sind). Nicht modelliert.
* **§ 1354, OGH RS0032160** (`ECLI:AT:OGH0002:1934:RS0032160`, 1 Ob 423/34; 5. 9. 1934): Verbiete ein ausländischer Staat durch ein Transfermoratorium die Zahlung, könne sich der Gläubiger an den Bürgen halten: »Haftungsbeschränkungen irgendwelcher Art, die das Vermögen des Hauptschuldners dem Zugriff des Gläubigers ganz oder zum Teil entziehen, kommen dem Bürgen nicht zustatten.«
* **§ 1352, OGH RS0014678, RS0027707** (nur die Kurzfassungen im RIS gelesen: Verhältnis zwischen der Haftung des beschränkt entmündigten Kreditnehmers nach § 866 und der Haftung der Ehegattin nach § 1352; Bürgschaftserklärung für den durch einen Geisteskranken verursachten deliktischen Schaden). Wortlaut der Entscheidungen nicht gelesen, nicht modelliert.

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1353 Satz 2 sagt, der Bürge für ein zinsbares Kapital hafte „nur für jene rückständigen Zinsen, welche der Gläubiger noch nicht einzutreiben berechtiget war“. Wörtlich genommen sind rückständige Zinsen, die der Gläubiger schon einziehen durfte, nicht gedeckt, was den Sinn der Vorschrift zu verkehren scheint. Das Modell gibt den Wortlaut wörtlich wieder (`zinsenGedeckt`) und entscheidet nicht, ob der Wortlaut so gemeint ist; Rechtsprechung dazu wurde unter den gelesenen Rechtssätzen nicht gefunden.
* § 1346 Abs 2 verlangt Schriftform für den „Bürgschaftsvertrag“ und nennt die „Verpflichtungserklärung des Bürgen“; ob die Zusage an den Bürgen (§ 1348, Entschädigungsbürgschaft) darunter fällt, sagt der Wortlaut nicht. RS0032200 verneint es; das Modell folgt dem (`formpflichtig`). Die Entscheidungen dazu stammen aus den Jahren 1929 bis 1970.
* § 1349 sagt, wer „jedermann“ sich verbürgen kann; es nennt nur die freie Verwaltung des Vermögens. Das Modell liest die freie Verwaltung als Voraussetzung (Umkehrschluss, Lesart); andere Gründe der Unwirksamkeit (Geschäftsfähigkeit, Vertretung) stehen in `ABGB.Geschaeftsfaehigkeit`.
* § 1352 nennt „die sich vermöge ihrer persönlichen Eigenschaft nicht verbinden kann“ (für eine Person) und lässt offen, welche Eigenschaften das sind; das Modell nimmt es als Tatsache (Eingabe).

### § 1346 Abs 2: Inhalt der Urkunde (Andeutungstheorie)
**Art:** Ergänzung

**Wortlaut:** § 1346 Abs 2 „Zur Gültigkeit des Bürgschaftsvertrages ist erforderlich, daß die Verpflichtungserklärung des Bürgen schriftlich abgegeben wird.“ (`NOR12019091`)

**Rechtsprechung:** OGH RS0118519: In der Bürgschaftserklärung müsse »das Ausmaß des Haftungsrisikos in der Urkunde - nach objektiven Kriterien - hinreichend angedeutet sein, um dem Warnzweck der Formvorschrift zu genügen«. Ebenso RS0032050: Es genüge, »wenn aus der Urkunde die wesentlichen Merkmale der Bürgschaftsverpflichtung hervorgehen«.

**Modell:** Der Wortlaut verlangt nur die schriftliche Erklärung; die Rechtsprechung verlangt zusätzlich, dass das Haftungsrisiko in der Urkunde angedeutet ist. Beide Lesarten sind als `LesartUrkunde` geführt (`lesarten_urkunde_weichen_nur_bei_fehlender_andeutung`, `lesarten_urkunde_beispiel`). Dass die Andeutung genügt, ist eine Wertung.

### § 1346 Abs 2: Schriftform auch für den Beitritt zu einer materiell fremden Schuld
**Art:** Analogie

**Wortlaut:** § 1346 Abs 2 spricht nur vom „Bürgschaftsvertrag“; § 1347 sagt zum Beitritt als Mitschuldner nichts zur Form (`NOR12019091`, `NOR12019092`).

**Rechtsprechung:** OGH RS0126113: »Für den Beitritt zu einer materiell fremden Schuld besteht die Formpflicht analog zu § 1346 Abs 2 ABGB auch dann, wenn für den Interzedenten erkennbar ist, dass ein allfälliger Regressanspruch faktisch nicht durchsetzbar wäre.« Dagegen OGH RS0032220 (zuletzt 2010): »Der Schuldbeitritt setzt keine schriftliche Verpflichtungserklärung voraus.« und RS0108117 (zuletzt 2020): Der Schuldbeitritt unterliege »keinen besonderen Formvorschriften«. RS0126111 (2010): »Die Rechtsprechung zur Formfreiheit eines zum Zweck der Gutstehung erklärten Schuldbeitritts kann nicht aufrecht erhalten werden.«

**Modell:** Beide Lesarten sind als `LesartBeitritt` geführt (`lesarten_beitritt_weichen_nur_bei_fremder_schuld`, `lesarten_beitritt_beispiel`). Ob und wie RS0108117 (zuletzt 2020) mit RS0126112 und RS0126113 (zuletzt 2025) zusammenpasst, wurde nicht untersucht; das Modell folgt der Analogie nur als wählbarer Lesart.

## Befunde

* **§ 1346 Abs 2: Ohne Schriftform ist die Bürgschaft nie gültig, auch wenn alles Übrige offen ist (`ohne_schriftform_nichtig`); Lesarten zur Urkunde, siehe Spannungen (`lesarten_urkunde_weichen_nur_bei_fehlender_andeutung`, `lesarten_urkunde_beispiel`); Bürgschaft ohne Schriftform, aber Entschädigungsbürgschaft formfrei (`formpflichtig_beispiele`).**
* **§ 1349: Das Geschlecht ist ohne Bedeutung (`geschlecht_unerheblich`), entscheidend ist die freie Verwaltung des Vermögens (`verwaltung_entscheidet`).**
* **§ 1350: Summen und Sachen sind immer möglicher Gegenstand, Handlungen und Unterlassungen nur, wenn sie erlaubt sind (`gegenstand_nur_erlaubte`, `summe_sache_immer`).**
* **§ 1351: Eine nie bestandene oder aufgehobene Hauptschuld kann nicht verbürgt werden (`nie_bestanden_nichtig`, `aufgehoben_nichtig`), die bestehende und die Naturalobligation können es (`bestehende_hauptschuld_taugt`); die künftige und bedingte Hauptschuld nur, wenn sie sachlich begrenzt ist (`kuenftige_hauptschuld_nach_begrenzung`, RS0032143); ist das offen, bleibt die Gültigkeit offen (`kuenftig_offen_bleibt_offen`).**
* **§§ 1351, 1354: Dem Bürgen stehen die Einwendungen aus Bestand und Erlöschen der Hauptschuld einschließlich der reinen Stundung offen (`einwendungen_aus_hauptschuld`); nicht der Unterhaltseinwand des Schuldners (`kein_unterhaltseinwand`), nicht die Entziehung des Vermögens durch Haftungsbeschränkungen (`kein_haftungsbeschraenkung_des_schuldners`), nicht das Gestaltungsrecht der Anfechtung (`keine_anfechtung_des_grundgeschaefts`) und nicht die Aufrechnung mit der Gegenforderung des Hauptschuldners (`keine_fremde_aufrechnung`).**
* **§ 1352: Der Bürge für einen Verpflichtungsunfähigen haftet wie ein ungeteilter Mitschuldner, gleich ob er den Mangel kannte (`mangel_unbekannt_haftung`, `buerge_haftet_wie_mitschuldner`).**
* **§ 1353: Die Haftung geht nie über den erklärten Betrag und nie über die offene Hauptschuld (`haftung_hoechstens`, `haftung_grenze`); Teilzahlungen werden zunächst auf den nicht verbürgten Teil angerechnet (`teilzahlung_zuerst_nicht_verbuergt`, `teilzahlung_grenze`); der Wortlaut zu den Zinsen ist wörtlich geführt (`zinsen_wortlaut`).**
* **Nicht-Leerheit:** `buergschaft_beispiele` erreicht jeden Ausgang der Entscheidungsfunktionen; `deutung` der Lesarten in den Spannungen.

**Annahmen:** (1) Die Tatsachen (schriftlich, freie Verwaltung, Gegenstand, Beträge, Zeitpunkte) sind Eingaben. (2) „Hinreichend angedeutet“ (RS0118519) und „sachlich begrenzt“ (RS0032143) sind Wertungen (`ja`, `nein`, `offen`). (3) § 1349 wird als Voraussetzung gelesen (siehe Spannungen). (4) Beträge sind ganze Cent. (5) Die Haftung des Bürgen wird als niedrigerer Wert von erklärtem Betrag und offener Hauptschuld gerechnet (Satz 1 und Akzessorietät, RS0032169); die zeitliche Begrenzung (RS0032155) und das Erlöschen sind nicht gerechnet.

## Nicht modelliert

* § 1346: Garantie, Bankgarantie und Patronatserklärung als andere Sicherungen (RS0018027, RS0016992, RS0017039, RS0016949), Auslegung der Urkunde im Einzelnen (RS0017280, die Falschbezeichnung), Garantie und Interzession nach § 25c KSchG (RS0126112, `KSchG.Interzession`), Inanspruchnahme (siehe `ABGB.BuergschaftInanspruchnahme`).
* § 1348: Voraussetzungen des Ersatzes nach § 1348 (RS0032140), Wahrscheinlichkeitsprognose der Bank (RS0032139), Rückgriff unter dem Entschädigungsbürgen (siehe `ABGB.BuergschaftRueckgriff`).
* § 1349: Geschäftsfähigkeit im Einzelnen (`ABGB.Geschaeftsfaehigkeit`).
* § 1350: Bürgschaft für künftige Verbindlichkeiten im Einzelnen (Bestimmbarkeit, RS0032143), Sozialversicherungsschulden (RS0032147).
* § 1351: Bürgschaft bei Wiederaufleben der Hauptschuld (RS0032229), Gutschriften (RS0127416), Pfandrecht für verjährte Forderung (RS0032151), Wirkung von Rückstandsausweisen (RWH0000001).
* § 1352: Verhältnis zur Haftung nach § 866 (RS0014678), Bürgschaft für Deliktsschuld eines Geisteskranken (RS0027707), Rückgriff nach § 896 (`ABGB.Solidarschuld`).
* § 1353: Verjährung der Bürgschaftsschuld (RS0032209), zeitliche Begrenzung (RS0032155, `ABGB.BuergschaftErloeschen`), Vertragsformblätter (RS0016906), Ausgleichsbürgschaft (RS0032109), Kreditausweitung durch den Vertreter (RS0018048), Auslegung des Satzes 2 zu den Zinsen.
* § 1354: Verfahren des Unterhaltseinwands (hier nicht gelesen), Transfermoratorium im Einzelnen (RS0032160).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1346, 1348–1354 ABGB, OGH RS0032169, RS0118519, RS0126113, RS0032164 | `lesarten_urkunde_beispiel`, `ohne_schriftform_nichtig`, `haftung_hoechstens`, `teilzahlung_zuerst_nicht_verbuergt`

namespace AustrianLawLean.ABGB.BuergschaftVertrag

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Form der Bürgschaft (§ 1346 Abs 2, § 1348 ABGB) -/

/-- Wie die Anforderungen an die Urkunde gelesen werden. Der Wortlaut des § 1346 Abs 2 verlangt „schriftlich“; die Rechtsprechung verlangt zusätzlich, dass das Haftungsrisiko angedeutet ist (RS0118519, RS0032050). -/
inductive LesartUrkunde where
  /-- Es genügt die Schriftlichkeit der Verpflichtungserklärung (Wortlaut). -/
  | nurSchriftlichkeit
  /-- Schriftlichkeit und hinreichende Andeutung des Haftungsrisikos in der Urkunde (Rechtsprechung). -/
  | schriftlichUndAngedeutet
  deriving DecidableEq, Repr

/-- § 1346 Abs 2 mit der Lesart: Ist die Verpflichtungserklärung des Bürgen nicht schriftlich, steht fest, dass die Form fehlt (`nein`), gleich wie die Andeutung zu werten ist; ist sie schriftlich, genügt nach dem Wortlaut das, nach der Rechtsprechung kommt es auf die Andeutung an (Wertung). -/
def urkundeGenuegt (l : LesartUrkunde) (schriftlich : Bool) (angedeutet : Wertung) : Wertung :=
  if schriftlich then
    (match l with
      | .nurSchriftlichkeit => .ja
      | .schriftlichUndAngedeutet => angedeutet)
  else .nein

/-- **Befund (Lesarten zu § 1346 Abs 2):** Die Lesarten weichen nur ab, wenn die Erklärung schriftlich ist und die Andeutung nicht entschieden bejaht wird. -/
theorem lesarten_urkunde_weichen_nur_bei_fehlender_andeutung (s : Bool) (a : Wertung)
    (h : urkundeGenuegt .nurSchriftlichkeit s a ≠ urkundeGenuegt .schriftlichUndAngedeutet s a) :
    s = true ∧ a ≠ .ja := by
  cases s <;> cases a <;> simp_all [urkundeGenuegt]

/-- **Befund (Lesarten zu § 1346 Abs 2), Nicht-Leerheit:** Schriftlich, aber das Risiko nicht angedeutet: nach dem Wortlaut genügt es, nach der Rechtsprechung nicht; ist die Andeutung offen, bleibt es nach der Rechtsprechung offen; nicht schriftlich: nie. -/
theorem lesarten_urkunde_beispiel :
    urkundeGenuegt .nurSchriftlichkeit true .nein = .ja ∧ urkundeGenuegt .schriftlichUndAngedeutet true .nein = .nein ∧
    urkundeGenuegt .schriftlichUndAngedeutet true .offen = .offen ∧ urkundeGenuegt .schriftlichUndAngedeutet true .ja = .ja ∧
    urkundeGenuegt .nurSchriftlichkeit false .ja = .nein ∧ urkundeGenuegt .schriftlichUndAngedeutet false .ja = .nein := by
  decide

/-- Wie die Formpflicht beim Schuldbeitritt gelesen wird. -/
inductive LesartBeitritt where
  /-- Der Beitritt ist formfrei (§ 1347 ohne Formvorschrift; RS0032220, RS0108117). -/
  | formfrei
  /-- Beim Beitritt zu einer materiell fremden Schuld gilt § 1346 Abs 2 analog (RS0126113). -/
  | analogBeiFremderSchuld
  deriving DecidableEq, Repr

/-- Ist der Beitritt als Mitschuldner formpflichtig (Schriftform analog § 1346 Abs 2)? `materiellFremd`: Der Beitretende tritt einer materiell fremden Schuld bei (Interzession). -/
def beitrittFormpflichtig (l : LesartBeitritt) (materiellFremd : Bool) : Bool :=
  match l with
  | .formfrei => false
  | .analogBeiFremderSchuld => materiellFremd

/-- **Befund (Lesarten zum Beitritt):** Die Lesarten weichen nur ab, wenn der Beitritt eine materiell fremde Schuld betrifft. -/
theorem lesarten_beitritt_weichen_nur_bei_fremder_schuld (m : Bool)
    (h : beitrittFormpflichtig .formfrei m ≠ beitrittFormpflichtig .analogBeiFremderSchuld m) : m = true := by
  cases m <;> simp_all [beitrittFormpflichtig]

/-- **Befund (Lesarten zum Beitritt), Nicht-Leerheit:** Beitritt zu einer materiell fremden Schuld: formfrei nach der ersten, formpflichtig nach der zweiten Lesart; beim Beitritt zu einer eigenen Schuld nach beiden formfrei. -/
theorem lesarten_beitritt_beispiel :
    beitrittFormpflichtig .formfrei true = false ∧ beitrittFormpflichtig .analogBeiFremderSchuld true = true ∧
    beitrittFormpflichtig .analogBeiFremderSchuld false = false := by
  decide

/-- Vertragsart zur Frage der Schriftform. -/
inductive Vertragsart where
  /-- Bürgschaft (§ 1346 Abs 2). -/
  | buergschaft
  /-- Ausfallsbürgschaft (RS0032233). -/
  | ausfallsbuergschaft
  /-- Entschädigungsbürgschaft, die Zusage an den Bürgen (§ 1348, RS0032200). -/
  | entschaedigungsbuergschaft
  /-- Übereinkommen über den Rückgriff zwischen mehreren Bürgen (RS0032200). -/
  | rueckgriffsabrede
  deriving DecidableEq, Repr

/-- Ist Schriftform nötig? Bürgschaft (§ 1346 Abs 2) und Ausfallsbürgschaft (RS0032233) ja; Entschädigungsbürgschaft und Rückgriffsabrede nein (RS0032200). -/
def formpflichtig : Vertragsart → Bool
  | .buergschaft => true
  | .ausfallsbuergschaft => true
  | .entschaedigungsbuergschaft => false
  | .rueckgriffsabrede => false

/-- **Befund (§ 1346 Abs 2, § 1348, RS0032233, RS0032200):** Bürgschaft und Ausfallsbürgschaft brauchen die Schriftform, Entschädigungsbürgschaft und Rückgriffsabrede nicht. -/
theorem formpflichtig_beispiele :
    formpflichtig .buergschaft = true ∧ formpflichtig .ausfallsbuergschaft = true ∧
    formpflichtig .entschaedigungsbuergschaft = false ∧ formpflichtig .rueckgriffsabrede = false := by
  decide

/-! ## Wer sich verbürgen kann und wofür (§§ 1349, 1350 ABGB) -/

/-- § 1349: Fremde Verbindlichkeiten kann „ohne Unterschied des Geschlechtes jedermann auf sich nehmen, dem die freye Verwaltung seines Vermögens zusteht.“ Das Geschlecht (Eingabe, ohne Bedeutung) geht nicht in das Ergebnis ein. -/
def kannSichVerbuergen (_geschlecht : Nat) (freieVerwaltung : Bool) : Bool := freieVerwaltung

/-- **Befund (§ 1349):** Das Geschlecht ist ohne Bedeutung. -/
theorem geschlecht_unerheblich (g g' : Nat) (v : Bool) : kannSichVerbuergen g v = kannSichVerbuergen g' v := rfl

/-- **Befund (§ 1349, Grenze beidseitig):** Mit freier Verwaltung kann man sich verbürgen, ohne sie nicht (Lesart als Voraussetzung). -/
theorem verwaltung_entscheidet (g : Nat) : kannSichVerbuergen g true = true ∧ kannSichVerbuergen g false = false :=
  ⟨rfl, rfl⟩

/-- Gegenstand der Bürgschaft (§ 1350): Summen, Sachen, Handlungen und Unterlassungen. Bei den beiden letzten: erlaubt? -/
inductive Gegenstand where
  /-- Eine Summe (§ 1350). -/
  | summe
  /-- Eine Sache (§ 1350). -/
  | sache
  /-- Eine Handlung; `true`: erlaubt. -/
  | handlung (erlaubt : Bool)
  /-- Eine Unterlassung; `true`: erlaubt. -/
  | unterlassung (erlaubt : Bool)
  deriving DecidableEq, Repr

/-- § 1350: Eine Bürgschaft kann „nicht nur über Summen und Sachen, sondern auch über erlaubte Handlungen und Unterlassungen“ geleistet werden. -/
def gegenstandMoeglich : Gegenstand → Bool
  | .summe => true
  | .sache => true
  | .handlung erlaubt => erlaubt
  | .unterlassung erlaubt => erlaubt

/-- **Befund (§ 1350):** Summen und Sachen sind immer möglicher Gegenstand. -/
theorem summe_sache_immer : gegenstandMoeglich .summe = true ∧ gegenstandMoeglich .sache = true := by decide

/-- **Befund (§ 1350, Grenze beidseitig):** Handlungen und Unterlassungen nur, wenn sie erlaubt sind. -/
theorem gegenstand_nur_erlaubte :
    gegenstandMoeglich (.handlung true) = true ∧ gegenstandMoeglich (.handlung false) = false ∧
    gegenstandMoeglich (.unterlassung true) = true ∧ gegenstandMoeglich (.unterlassung false) = false := by
  decide

/-! ## Bestand der Hauptschuld (§§ 1346, 1351 ABGB) -/

/-- Zustand der Hauptschuld, für die gebürgt wird. -/
inductive Hauptschuld where
  /-- Die Hauptschuld besteht. -/
  | besteht
  /-- Eine künftige oder bedingte Forderung; Parameter: Ist sie sachlich begrenzt (RS0032143)? -/
  | kuenftigOderBedingt (sachlichBegrenzt : Wertung)
  /-- Eine Naturalobligation (RS0032148). -/
  | naturalobligation
  /-- Eine Verbindlichkeit, die nie zu Recht bestanden hat (§ 1351). -/
  | nieBestanden
  /-- Eine Verbindlichkeit, die schon aufgehoben ist (§ 1351). -/
  | aufgehoben
  deriving DecidableEq, Repr

/-- § 1351 mit RS0032148, RS0032149, RS0032143: Kann für die Hauptschuld gebürgt werden? Nie bestanden oder aufgehoben: nein; bestehend und Naturalobligation: ja; künftig oder bedingt: ja, wenn sachlich begrenzt (Wertung). -/
def hauptschuldTauglich : Hauptschuld → Wertung
  | .besteht => .ja
  | .kuenftigOderBedingt b => b
  | .naturalobligation => .ja
  | .nieBestanden => .nein
  | .aufgehoben => .nein

/-- **Befund (§ 1351):** Eine nie bestandene Verbindlichkeit kann nicht übernommen werden. -/
theorem nie_bestanden_nichtig : hauptschuldTauglich .nieBestanden = .nein := rfl

/-- **Befund (§ 1351):** Eine schon aufgehobene Verbindlichkeit kann nicht übernommen werden. -/
theorem aufgehoben_nichtig : hauptschuldTauglich .aufgehoben = .nein := rfl

/-- **Befund (§ 1351, RS0032148):** Die bestehende Hauptschuld und die Naturalobligation können verbürgt werden. -/
theorem bestehende_hauptschuld_taugt : hauptschuldTauglich .besteht = .ja ∧ hauptschuldTauglich .naturalobligation = .ja := by decide

/-- **Befund (RS0032149, RS0032143):** Die künftige oder bedingte Hauptschuld taugt genau dann, wenn sie sachlich begrenzt ist. -/
theorem kuenftige_hauptschuld_nach_begrenzung (b : Wertung) : hauptschuldTauglich (.kuenftigOderBedingt b) = b := rfl

/-- **Befund (RS0032143):** Ist die sachliche Begrenzung nicht entschieden, bleibt die Tauglichkeit offen; sie wird nicht stillschweigend bejaht. -/
theorem kuenftig_offen_bleibt_offen : hauptschuldTauglich (.kuenftigOderBedingt .offen) = .offen := rfl

/-- Eine Bürgschaft mit den Tatsachen zu Form, Fähigkeit, Gegenstand und Hauptschuld. Keine Voreinstellungen. -/
structure Buergschaft where
  /-- Die Verpflichtungserklärung des Bürgen wurde schriftlich abgegeben (§ 1346 Abs 2). -/
  schriftlich : Bool
  /-- Ob das Haftungsrisiko in der Urkunde hinreichend angedeutet ist (RS0118519). -/
  angedeutet : Wertung
  /-- Dem Bürgen steht die freie Verwaltung seines Vermögens zu (§ 1349). -/
  freieVerwaltung : Bool
  /-- Gegenstand der Bürgschaft (§ 1350). -/
  gegenstand : Gegenstand
  /-- Zustand der Hauptschuld (§ 1351). -/
  hauptschuld : Hauptschuld
  deriving DecidableEq, Repr

/-- Ist die Bürgschaft nach den §§ 1346 Abs 2, 1349, 1350 und 1351 gültig? Kleene-Verknüpfung: Fehlt eine Voraussetzung fest, ist das Ergebnis „nein“, auch wenn eine andere offen ist. -/
def Buergschaft.gueltig (l : LesartUrkunde) (b : Buergschaft) : Wertung :=
  und (urkundeGenuegt l b.schriftlich b.angedeutet)
    (und (ofBool (kannSichVerbuergen 0 b.freieVerwaltung))
      (und (ofBool (gegenstandMoeglich b.gegenstand)) (hauptschuldTauglich b.hauptschuld)))

/-- **Befund (§ 1346 Abs 2):** Ohne Schriftform ist die Bürgschaft nie gültig, auch wenn alles Übrige offen ist (feststehend schlägt offen). -/
theorem ohne_schriftform_nichtig (l : LesartUrkunde) (a : Wertung) (v : Bool) (g : Gegenstand) (h : Hauptschuld) :
    Buergschaft.gueltig l ⟨false, a, v, g, h⟩ = .nein := by
  simp [Buergschaft.gueltig, urkundeGenuegt, Wertung.und]

/-- Eine rundum gültige Bürgschaft (Beispiel): schriftlich, angedeutet, freie Verwaltung, Summe, bestehende Hauptschuld. -/
def Buergschaft.muster : Buergschaft :=
  { schriftlich := true, angedeutet := .ja, freieVerwaltung := true, gegenstand := .summe, hauptschuld := .besteht }

/-- **Befund (Nicht-Leerheit, §§ 1346 bis 1351):** Die Bürgschaft des Musters ist gültig; fehlt eine Voraussetzung, ist sie es nicht (ein Fall je Voraussetzung); ist eine Wertung offen und nichts fehlt fest, bleibt es offen. -/
theorem buergschaft_beispiele :
    Buergschaft.gueltig .schriftlichUndAngedeutet Buergschaft.muster = .ja ∧
    Buergschaft.gueltig .schriftlichUndAngedeutet { Buergschaft.muster with schriftlich := false } = .nein ∧
    Buergschaft.gueltig .schriftlichUndAngedeutet { Buergschaft.muster with freieVerwaltung := false } = .nein ∧
    Buergschaft.gueltig .schriftlichUndAngedeutet { Buergschaft.muster with gegenstand := .handlung false } = .nein ∧
    Buergschaft.gueltig .schriftlichUndAngedeutet { Buergschaft.muster with hauptschuld := .nieBestanden } = .nein ∧
    Buergschaft.gueltig .schriftlichUndAngedeutet { Buergschaft.muster with angedeutet := .offen } = .offen ∧
    Buergschaft.gueltig .nurSchriftlichkeit { Buergschaft.muster with angedeutet := .offen } = .ja ∧
    Buergschaft.gueltig .schriftlichUndAngedeutet { Buergschaft.muster with hauptschuld := .kuenftigOderBedingt .offen } = .offen ∧
    Buergschaft.gueltig .schriftlichUndAngedeutet { Buergschaft.muster with hauptschuld := .kuenftigOderBedingt .ja } = .ja := by
  decide

/-- **Befund (§ 1351 mit § 1346 Abs 2, feststehend schlägt offen):** Eine nie bestandene Hauptschuld macht die Bürgschaft nichtig, auch wenn die Andeutung der Urkunde offen ist. -/
theorem nie_bestanden_schlaegt_offen :
    Buergschaft.gueltig .schriftlichUndAngedeutet { Buergschaft.muster with angedeutet := .offen, hauptschuld := .nieBestanden } = .nein := by
  decide

/-! ## Haftung bei verpflichtungsunfähigem Hauptschuldner (§ 1352 ABGB) -/

/-- Form der Haftung des Bürgen. -/
inductive Haftungsform where
  /-- Nachschuldner (§ 1346 Abs 1). -/
  | nachschuldner
  /-- Ungeteilter Mitschuldner (§ 1352 mit § 896). -/
  | ungeteilterMitschuldner
  deriving DecidableEq, Repr

/-- § 1352: Wer sich für eine Person verbürgt, die sich „vermöge ihrer persönlichen Eigenschaft nicht verbinden kann“, ist „gleich einem ungetheilten Mitschuldner verpflichtet“, auch wenn ihm diese Eigenschaft unbekannt war. Das Wissen des Bürgen (Eingabe) geht nicht in das Ergebnis ein. -/
def haftungsform (hauptschuldnerKannSichVerbinden : Bool) (_buergeKannteMangel : Bool) : Haftungsform :=
  if hauptschuldnerKannSichVerbinden then .nachschuldner else .ungeteilterMitschuldner

/-- **Befund (§ 1352):** Kann sich der Hauptschuldner nicht verbinden, haftet der Bürge wie ein ungeteilter Mitschuldner; kann er es, als Nachschuldner. -/
theorem buerge_haftet_wie_mitschuldner (k : Bool) :
    haftungsform false k = .ungeteilterMitschuldner ∧ haftungsform true k = .nachschuldner := by
  simp [haftungsform]

/-- **Befund (§ 1352, „obschon ihm diese Eigenschaft unbekannt war“):** Ob der Bürge den Mangel kannte, ändert die Haftung nicht. -/
theorem mangel_unbekannt_haftung (h : Bool) : haftungsform h true = haftungsform h false := rfl

/-! ## Umfang der Haftung (§ 1353 ABGB) -/

/-- § 1353 Satz 1 mit RS0032168 und RS0032169: Die Bürgschaft „kann nicht weiter ausgedehnt werden, als sich der Bürge ausdrücklich erkläret hat“. Der Bürge haftet für den niedrigeren Betrag von erklärtem Höchstbetrag und offener Hauptschuld (Cent). -/
def haftungCent (hoechstbetragCent offeneHauptschuldCent : Nat) : Nat := min hoechstbetragCent offeneHauptschuldCent

/-- **Befund (§ 1353 Satz 1, RS0032169):** Die Haftung geht weder über den erklärten Betrag noch über die offene Hauptschuld. -/
theorem haftung_hoechstens (h s : Nat) : haftungCent h s ≤ h ∧ haftungCent h s ≤ s := by
  simp only [haftungCent]
  omega

/-- **Befund (§ 1353 Satz 1, RS0032168, Grenze beidseitig):** Bei Höchstbetrag 1 000 und Hauptschuld 1 500 haftet der Bürge für 1 000; bei 1 000 und 1 000 für 1 000; bei 1 000 und 999 für 999. -/
theorem haftung_grenze :
    haftungCent 1000 1500 = 1000 ∧ haftungCent 1000 1000 = 1000 ∧ haftungCent 1000 999 = 999 := by decide

/-- RS0032164: Bei einer Teilbürgschaft sind Teilzahlungen des Hauptschuldners zunächst auf den nicht verbürgten Teil anzurechnen. Wie viel vom verbürgten Teil nach der Teilzahlung noch offen ist (Cent). -/
def verbuergterRestCent (hauptschuldCent verbuergterTeilCent teilzahlungCent : Nat) : Nat :=
  verbuergterTeilCent - (teilzahlungCent - (hauptschuldCent - verbuergterTeilCent))

/-- **Befund (RS0032164):** Reicht die Teilzahlung nicht über den nicht verbürgten Teil hinaus, bleibt der verbürgte Teil unverändert. -/
theorem teilzahlung_zuerst_nicht_verbuergt (h v z : Nat) (hz : z ≤ h - v) : verbuergterRestCent h v z = v := by
  simp only [verbuergterRestCent]
  omega

/-- **Befund (RS0032164, Grenze beidseitig):** Hauptschuld 1 000, verbürgt 600 (nicht verbürgt 400): Zahlung 400 lässt 600 offen, 401 lässt 599, 1 000 lässt 0. -/
theorem teilzahlung_grenze :
    verbuergterRestCent 1000 600 400 = 600 ∧ verbuergterRestCent 1000 600 401 = 599 ∧
    verbuergterRestCent 1000 600 1000 = 0 ∧ verbuergterRestCent 1000 600 0 = 600 := by decide

/-- § 1353 Satz 2, wörtlich: Wer sich für ein zinsbares Kapital verbürgt, „haftet nur für jene rückständigen Zinsen, welche der Gläubiger noch nicht einzutreiben berechtiget war.“ Wörtliche Lesart (siehe Spannungen): Gedeckt sind rückständige Zinsen nur, wenn der Gläubiger sie noch nicht einziehen durfte. -/
def zinsenGedeckt (glaeubigerDurfteSchonEintreiben : Bool) : Bool := !glaeubigerDurfteSchonEintreiben

/-- **Befund (§ 1353 Satz 2, wörtlich):** Zinsen, die der Gläubiger noch nicht einziehen durfte, sind gedeckt; solche, die er schon einziehen durfte, nicht. -/
theorem zinsen_wortlaut : zinsenGedeckt false = true ∧ zinsenGedeckt true = false := by decide

/-! ## Einwendungen des Bürgen (§§ 1351, 1354 ABGB) -/

/-- Einwendungen, die ein Bürge erheben könnte. -/
inductive Einwendung where
  /-- Einwendung aus dem Bestand der Hauptschuld (RS0032150). -/
  | bestandHauptschuld
  /-- Einwendung aus dem Erlöschen der Hauptschuld (RS0032150). -/
  | erloschenHauptschuld
  /-- Die dem Hauptschuldner gewährte reine Stundung (RS0032150). -/
  | reineStundung
  /-- Die Beibehaltung eines Teils des Vermögens zum Unterhalt (§ 1354). -/
  | unterhaltsbeibehaltung
  /-- Haftungsbeschränkungen, die das Vermögen des Hauptschuldners dem Zugriff entziehen (RS0032160). -/
  | haftungsbeschraenkungSchuldner
  /-- Die Anfechtung des Grundgeschäftes wegen Irrtums (RS0118644). -/
  | anfechtungGrundgeschaeft
  /-- Schuldtilgung mit einer Gegenforderung des Hauptschuldners (RS0032098). -/
  | aufrechnungGegenforderungSchuldner
  deriving DecidableEq, Repr

/-- Kann der Bürge die Einwendung erheben? Ja für die Einwendungen aus Bestand und Erlöschen der Hauptschuld einschließlich der reinen Stundung (RS0032150); nein für den Unterhaltseinwand (§ 1354), die Haftungsbeschränkungen (RS0032160), die Anfechtung des Grundgeschäftes (RS0118644) und die Aufrechnung mit der Gegenforderung des Hauptschuldners (RS0032098). -/
def buergeDarf : Einwendung → Bool
  | .bestandHauptschuld => true
  | .erloschenHauptschuld => true
  | .reineStundung => true
  | .unterhaltsbeibehaltung => false
  | .haftungsbeschraenkungSchuldner => false
  | .anfechtungGrundgeschaeft => false
  | .aufrechnungGegenforderungSchuldner => false

/-- **Befund (RS0032150):** Dem Bürgen stehen die Einwendungen aus Bestand und Erlöschen der Hauptschuld und die reine Stundung offen. -/
theorem einwendungen_aus_hauptschuld :
    buergeDarf .bestandHauptschuld = true ∧ buergeDarf .erloschenHauptschuld = true ∧ buergeDarf .reineStundung = true := by decide

/-- **Befund (§ 1354):** Der Bürge kann den Unterhaltseinwand des Schuldners nicht erheben. -/
theorem kein_unterhaltseinwand : buergeDarf .unterhaltsbeibehaltung = false := rfl

/-- **Befund (RS0032160):** Haftungsbeschränkungen, die das Vermögen des Hauptschuldners dem Zugriff entziehen, kommen dem Bürgen nicht zustatten. -/
theorem kein_haftungsbeschraenkung_des_schuldners : buergeDarf .haftungsbeschraenkungSchuldner = false := rfl

/-- **Befund (RS0118644):** Der Bürge ist zur Anfechtung des Grundgeschäfts nicht legitimiert. -/
theorem keine_anfechtung_des_grundgeschaefts : buergeDarf .anfechtungGrundgeschaeft = false := rfl

/-- **Befund (RS0032098):** Der Bürge kann nicht mit der Gegenforderung des Hauptschuldners tilgen. -/
theorem keine_fremde_aufrechnung : buergeDarf .aufrechnungGegenforderungSchuldner = false := rfl

end AustrianLawLean.ABGB.BuergschaftVertrag
