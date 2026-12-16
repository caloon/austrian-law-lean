import AustrianLawLean.Grundlagen.Wertung

/-!
# Pfandvertrag: Einräumung, Wirkung, Pfandschein, unerlaubte Bedingungen und Art der Sicherstellung (§§ 1368 bis 1373 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1368 (`NOR12019113`), § 1369 (`NOR12019114`), § 1370 (`NOR12019115`), § 1371 (`NOR12019116`), § 1372 (`NOR12019117`), § 1373 (`NOR12019118`). Das Pfandrecht selbst (§§ 447 ff.) steht in `ABGB.Pfandrecht`. § 1374 (taugliche Bürgen) ist nicht Teil dieses Moduls und nur im Text von § 1373 erwähnt.

Zitate:
* **§ 1368 ABGB (II.) Durch Pfandvertrag):** „Pfandvertrag heißt derjenige Vertrag, wodurch der Schuldner, oder ein Anderer anstatt seiner auf eine Sache dem Gläubiger das Pfandrecht wirklich einräumet, folglich ihm das bewegliche Pfandstück übergibt, oder das unbewegliche durch die Pfandbücher verschreibt. Der Vertrag, ein Pfand übergeben zu wollen, ist noch kein Pfandvertrag.“
* **§ 1369 ABGB (Wirkung des Pfandvertrages):** „Was bey Verträgen überhaupt Rechtens ist, gilt auch bey dem Pfandvertrage; er ist zweyseitig verbindlich. Der Pfandnehmer muß das Handpfand wohl verwahren und es dem Verpfänder, so bald dieser die Befriedigung leistet, zurück geben. Betrifft es eine Hypothek; so muß der befriedigte Gläubiger den Verpfänder in den Stand setzen, die Löschung der Verbindlichkeit aus den Hypotheken-Büchern bewirken zu können. Die mit dem Pfandbesitze verknüpften Rechte und Verbindlichkeiten des Pfandgebers und Pfandnehmers sind im sechsten Hauptstücke des zweyten Theiles bestimmt worden.“
* **§ 1370 ABGB:** „Der Handpfandnehmer ist verbunden, dem Pfandgeber einen Pfandschein auszustellen, und darin die unterscheidenden Kennzeichen des Pfandes zu beschreiben. Auch können die wesentlichen Bedingungen des Pfandvertrages in dem Pfandscheine angeführet werden.“
* **§ 1371 ABGB (Unerlaubte Bedingungen):** „Alle der Natur des Pfand- und Darleihensvertrages entgegen stehende Bedingungen und Nebenverträge sind ungültig. Dahin gehören die Verabredungen: daß nach der Verfallzeit der Schuldforderung das Pfandstück dem Gläubiger zufalle; daß er es nach Willkühr, oder in einem schon im voraus bestimmten Preise veräußern, oder für sich behalten könne; daß der Schuldner das Pfand niemahls einlösen, oder ein liegendes Gut keinem Andern verschreiben, oder daß der Gläubiger nach der Verfallzeit die Veräußerung des Pfandes nicht verlangen dürfe.“
* **§ 1372 ABGB:** „Der Nebenvertrag, daß dem Gläubiger die Fruchtnießung der verpfändeten Sache zustehen solle, ist ohne rechtliche Wirkung. Ist dem Gläubiger der bloße Gebrauch eines beweglichen Pfandstückes eingeräumt worden (§. 459), so muß diese Benützung auf eine dem Schuldner unschädliche Art geschehen.“
* **§ 1373 ABGB (Auf welche Art in der Regel Sicherstellung zu leisten ist):** „Wer verbunden ist, eine Sicherstellung zu leisten, muß diese Verbindlichkeit durch ein Handpfand, oder durch eine Hypothek erfüllen. Nur in dem Falle, daß er ein Pfand zu geben außer Stande ist, werden taugliche Bürgen angenommen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1368"` (32 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1369"` (23 Treffer, die ersten zehn gelesen), `"ABGB §1370"` (6 Treffer, alle gelesen), `"ABGB §1371"` (23 Treffer, die ersten zehn gelesen), `"ABGB §1372"` (7 Treffer, alle gelesen), `"ABGB §1373"` (6 Treffer, alle gelesen). Nicht abgefragt: die übrigen Treffer zu §§ 1368, 1369 und 1371 (22, 13 und 13), VwGH und VfGH.
* **§ 1368, OGH RS0032359** (`ECLI:AT:OGH0002:1973:RS0032359`, 1 Ob 88/73 u. a.; zuletzt 20. 10. 2026): »Für den Abschluß eines Verpfändungsvertrages besteht keine Formvorschrift, auch nicht, wenn er verbücherte Liegenschaften betrifft.« **RS0011353** (`ECLI:AT:OGH0002:1977:RS0011353`, 6 Ob 608/77 u. a.; zuletzt 20. 10. 2026): »Der Titel besteht beim rechtsgeschäftlichen Pfandrechtserwerb im sogenannten Pfandbestellungsvertrag, die Erwerbsart bei unbeweglichen Sachen in der bücherlichen Einverleibung.« **RS0011356** (`ECLI:AT:OGH0002:1984:RS0011356`, 3 Ob 629/83 u. a.; zuletzt 20. 10. 2026): Der Pfandbestellungsvertrag habe zum Inhalt, dass der Pfandgeber erkläre, zur Sicherung einer Forderung ein Pfand bestellen zu wollen, und der Pfandnehmer erkläre, dieses als Sicherheit annehmen zu wollen; die gesicherte Forderung müsse eindeutig bestimmt sein. Siehe Spannungen.
* **§ 1368, OGH RS0011375, RS0015148, RS0113188, RS0026805, RS0026779, RS0026765, RS0038501** (je gelesen): Pfandrecht für bedingte und künftige Forderungen, sofern ausreichend bestimmbar (RS0011375); Gültigkeit des Pfandvertrags hängt vom Bestand der Forderung ab, nicht von der Grundlage zwischen Pfandbesteller und Schuldner (RS0015148); schuldrechtlicher Anspruch auf neuerliche Pfandbestellung nach erfolgreicher Anfechtung der Zahlung (RS0113188); Warn- und Aufklärungspflicht der Bank (RS0026805, RS0026779, RS0026765); Gestaltungsrechte des Darlehensvertrags (RS0038501). Nicht modelliert.
* **§ 1369, OGH RS0032244** (`ECLI:AT:OGH0002:1979:RS0032244`, 3 Ob 611/78 u. a.; zuletzt 19. 2. 2025): »Gemäß § 1369 ABGB hat der Pfandgläubiger nach Tilgung der sichergestellten Forderung das Pfand zurückzustellen bzw bei Hypotheken eine Löschungsurkunde zur Bewirkung der Einverleibung der Löschung des Pfandrechtes auszustellen.« **RS0032250** (`ECLI:AT:OGH0002:1953:RS0032250`, 3 Ob 143/53 u. a.; zuletzt 7. 10. 2003): »Das Begehren, das Pfand Zug um Zug gegen Erstattung der gesicherten Forderung zu übergeben, ersetzt die vom Gesetze geforderte Befriedigung des Pfandgläubigers nicht.« **RS0010919** (`ECLI:AT:OGH0002:1960:RS0010919`, 5 Ob 586/59 u. a.; zuletzt 7. 10. 2003): Gegen die Eigentumsklage des Pfandgebers stehe dem Pfandnehmer die Einrede aus dem Recht zum Besitz zu; der Verpfänder müsse sich mindestens zur Befriedigung erbieten.
* **§ 1369, OGH RS0011292** (`ECLI:AT:OGH0002:1987:RS0011292`, 3 Ob 624/86 u. a.; zuletzt 21. 3. 2023): »Zur Zurückstellung der Kaution ist der Kautionsempfänger in der Regel erst verpflichtet, wenn klargestellt ist, daß eine Forderung, für welche die Kaution haften sollte, nicht mehr besteht oder nicht mehr entstehen kann.« Das ist `kautionRueckzustellen`.
* **§ 1369, OGH RS0131373, RS0011282, RS0103128, RS0002782, RS0117276** (je gelesen): Auslegung des Pfandvertrags nach allgemeinem Vertragsrecht (RS0131373), Kompensation bei Barkaution (RS0011282), Pfandrecht an der Sicherheit (RS0103128), Hypothekenlöschung nach Zuschlag (RS0002782), AGB-Klausel zu Gemeinschaftskonten (RS0117276). Nicht modelliert.
* **§ 1370, OGH RS0032361** (`ECLI:AT:OGH0002:1960:RS0032361`, 5 Ob 586/59 u. a.; 15. 9. 1977): »Der Pfandvertrag kann mündlich oder schriftlich und auch nur stillschweigend abgeschlossen werden. Der Pfandschein ist nur Beweisurkunde und Legitimationspapier.« **RS0003891** (`ECLI:AT:OGH0002:1978:RS0003891`, 3 Ob 68/78 u. a.; zuletzt 7. 11. 2007): »Pfandscheine sind Legitimationspapiere«; der Schuldner könne sich durch Leistung an den Inhaber befreien, wenn er den Mangel von dessen Ermächtigung nicht kannte. **RS0127384, RS0032389, RS0038652, RS0003533** (je gelesen; RS0127384 betrifft die Obsorge und steht nur der Norm nach hier): Pfandscheine einer Pfandleihanstalt (RS0032389), Postsparbuch (RS0038652), Pfändung des Herausgabeanspruchs (RS0003533). Nicht modelliert.
* **§ 1371, OGH RS0131098** (`ECLI:AT:OGH0002:2016:RS0131098`, 3 Ob 208/16h; 23. 11. 2016): »Die Verbotsnorm des § 1371 ABGB betrifft ihrem Zweck nach nur Vereinbarungen, die vor Fälligkeit der Forderung getroffen wurden, während sie die Gültigkeit von nach dem Fälligkeitszeitpunkt getroffenen Vereinbarungen nicht berührt.« **RS0075186** (`ECLI:AT:OGH0002:1995:RS0075186`, 4 Ob 584/95 u. a.; zuletzt 23. 11. 2016): Das Verbot gelte auch dann, wenn im Einzelfall der Wert des Pfandes nicht höher ist als die Schuld; nach Fälligkeit getroffene Vereinbarungen seien gültig; das Verbot der Verfallsklausel sei auf eine entsprechende Vereinbarung mit einem nicht dinglich gesicherten Gläubiger analog anzuwenden.
* **§ 1371, OGH RS0032402** (`ECLI:AT:OGH0002:1950:RS0032402`, 1 Ob 112/50 u. a.; zuletzt 28. 6. 2011): »Eine Vereinbarung, die dem Pfandgläubiger die bestmögliche Veräußerung des Pfandes gestattet, ist ungültig, anders wenn vereinbart wurde, dass zum Schätzpreis verkauft werden soll.« **RS0032409** (`ECLI:AT:OGH0002:1954:RS0032409`, 3 Ob 807/53 u. a.; zuletzt 3. 11. 2005): »Die Vereinbarung einer Verfallsklausel im Sinne des § 1371 ABGB ist bei der Sicherungsübereignung unzulässig.« **RS0010383**: Bei der Sicherungsübereignung seien nur Vereinbarungen verboten, die eine Umgehung des Verbots der Verfallsklausel enthalten, nicht die Vereinbarung der Veräußerungsberechtigung. **RS0075157**: Die Anwendbarkeit setze nicht voraus, dass der Gläubiger schon Verfügungsmacht über den Gegenstand hat; das Verbot gelte auch für Hypotheken.
* **§ 1371, OGH RS0032396, RS0075180, RS0116128, RS0011445** (je gelesen): Übernahme einer Liegenschaft zu einem im Voraus bestimmten Preis; die Ungültigkeit sei nicht mehr geltend zu machen, wenn der Pfandschuldner nach der Verfallszeit zugestimmt hat (RS0032396); Zweck der Verbotsnorm (RS0075180); umfassende Vollmacht an die Bank zum privaten Verkauf als Hinweis auf Umgehung (RS0116128); außergerichtliche Pfandverwertung widerspreche grundsätzlich nicht den §§ 461, 1371 (RS0011445). Nicht modelliert.
* **§ 1372, OGH RS0032430** (`ECLI:AT:OGH0002:1981:RS0032430`, 5 Ob 674/81 u. a.; zuletzt 27. 2. 2023): Durch § 1372 Satz 1 solle der Gefahr begegnet werden, dass der Schuldner über den Umweg des Fruchtgenusses wucherische Zinsen zahlen muss; der Normzweck gebiete, die Teilunwirksamkeit »bloß auf die Vereinbarung des Fruchtgenusses zugunsten des Gläubigers zu beschränken und die Gültigkeit des Pfandbestellungsvertrages unberührt zu lassen«. **RS0010409** (`ECLI:AT:OGH0002:1964:RS0010409`, 7 Ob 135/64; 3. 6. 1964): »§ 1372 ABGB gilt auch für die Sicherungsübereignung.«
* **§ 1372, OGH RS0134293, RS0032416, RS0002727, RS0032419, RS0032426** (je gelesen): keine Verzinsungspflicht der Safe-Schlüsselkaution aus § 1372 (RS0134293), Anfechtung nur durch den Bewucherten (RS0032416), nur der Verpflichtete, nicht der Ersteher, kann sich auf die Nichtigkeit der Fruchtnießung berufen (RS0002727), Gebrauchsüberlassung bei einem Kraftwagen (RS0032419), Fortgeltung des Hofdekrets zum pactum antichreticum (RS0032426). Nicht modelliert.
* **§ 1373, OGH RS0106749** (`ECLI:AT:OGH0002:1996:RS0106749`, 1 Ob 2138/96k; 26. 11. 1996): »Auf welche Weise Sicherstellung zu leisten ist, bestimmen die §§ 1373 f ABGB. Die Auswahl der Sicherungsmittel ist dem Schuldner vorbehalten; im übrigen sind diese Bestimmungen auch nur anzuwenden, wenn nicht etwas anderes vereinbart wurde.« **RS0032282** (`ECLI:AT:OGH0002:1961:RS0032282`, 2 Ob 212/61, 5 Ob 535/77; 19. 4. 1977): »Diese Bestimmungen über die Art der Sicherheitsleistung kommen nur in Betracht, wenn nichts anderes vereinbart oder vorgeschrieben ist.« **RS0012662** (`ECLI:AT:OGH0002:1977:RS0012662`; zuletzt 18. 11. 2009): Die Sicherstellung nach § 692 habe nach §§ 1373 f zu erfolgen, es sei denn, etwas anderes wurde vereinbart. **RS0015050, RS0004374, RS0015239** (je gelesen): Sicherheitsleistung nach § 520 (RS0015050), Exekution zur Leistung einer Sicherstellung (RS0004374), Abwendung des Zurückbehaltungsrechts nur durch reale Leistung (RS0015239). Nicht modelliert.

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1368 sagt, der Pfandvertrag räume „das Pfandrecht wirklich“ ein; der Vertrag, ein Pfand übergeben zu wollen, sei „noch kein Pfandvertrag“. Die Zeitpunkte der Einräumung bei besonderen Sachen (Forderungen, Rechte) stehen nicht im Text; das Modell kennt nur die Vorgänge des Textes (Übergabe, Verschreibung, bloßes Versprechen).
* § 1369 sagt, der Pfandnehmer müsse zurückgeben, „so bald dieser die Befriedigung leistet“; was „Befriedigung“ ist, sagt der Wortlaut nicht. RS0032250 sagt: das Angebot Zug um Zug ersetzt sie nicht. Das Modell nimmt die Befriedigung als Tatsache (Eingabe).
* § 1370 sagt „Handpfandnehmer“; für die Hypothek ist keine Pflicht zum Pfandschein genannt. Das Modell führt sie nur für das Handpfand.
* § 1372 Satz 2 sagt „auf eine dem Schuldner unschädliche Art“; was unschädlich ist, sagt der Wortlaut nicht; das Modell nimmt es als Wertung (`ja`, `nein`, `offen`).
* § 1373 sagt, in dem Falle, dass er „ein Pfand zu geben außer Stande ist“, würden „taugliche Bürgen“ angenommen; wann ein Bürge tauglich ist, steht in § 1374 und ist hier Wertung.

### § 1368: Pfandbestellungsvertrag und Einräumung
**Art:** Ergänzung

**Wortlaut:** § 1368 „Pfandvertrag heißt derjenige Vertrag, wodurch der Schuldner, oder ein Anderer anstatt seiner auf eine Sache dem Gläubiger das Pfandrecht wirklich einräumet“ (`NOR12019113`)

**Rechtsprechung:** OGH RS0011353: »Der Titel besteht beim rechtsgeschäftlichen Pfandrechtserwerb im sogenannten Pfandbestellungsvertrag, die Erwerbsart bei unbeweglichen Sachen in der bücherlichen Einverleibung.« RS0011356: Der Pfandbestellungsvertrag habe zum Inhalt, dass der Pfandgeber ein Pfand bestellen will und der Pfandnehmer es als Sicherheit annehmen will.

**Modell:** Nach dem Wortlaut liegt der Pfandvertrag erst mit der wirklichen Einräumung vor; die Rechtsprechung führt zusätzlich den Pfandbestellungsvertrag als Titel (die bloße Einigung). Beide Lesarten sind als `LesartPfandvertrag` geführt (`lesarten_pfandvertrag_weichen_nur_bei_einigung_ohne_einraeumung_ab`, `lesarten_pfandvertrag_beispiel`); das Pfandrecht entsteht nach beiden erst mit Einigung und Einräumung (`pfandrecht_braucht_einigung_und_einraeumung`).

### § 1371: Verfallsklausel nur vor Fälligkeit verboten
**Art:** Einschränkung

**Wortlaut:** § 1371 „Alle der Natur des Pfand- und Darleihensvertrages entgegen stehende Bedingungen und Nebenverträge sind ungültig.“ (`NOR12019116`)

**Rechtsprechung:** OGH RS0131098: Die Verbotsnorm betreffe ihrem Zweck nach nur Vereinbarungen, die vor Fälligkeit der Forderung getroffen wurden; nach Fälligkeit getroffene Vereinbarungen seien gültig (RS0075186).

**Modell:** Der Wortlaut nennt keinen Zeitpunkt; die Rechtsprechung schränkt auf Vereinbarungen vor Fälligkeit ein. Beide Lesarten sind als `LesartZeitpunkt` geführt (`lesarten_zeitpunkt_weichen_nur_nach_faelligkeit_ab`, `lesarten_zeitpunkt_beispiel`).

### § 1371: Verfallsklausel bei Sicherungsübereignung und bei ungesichertem Gläubiger
**Art:** Analogie

**Wortlaut:** § 1371 nennt „Pfand- und Darleihensvertrages“; Sicherungsübereignung und ungesicherter Gläubiger kommen im Wortlaut nicht vor (`NOR12019116`).

**Rechtsprechung:** OGH RS0032409: »Die Vereinbarung einer Verfallsklausel im Sinne des § 1371 ABGB ist bei der Sicherungsübereignung unzulässig.« RS0075186: Das Verbot der Verfallsklausel sei auf eine entsprechende Vereinbarung mit einem nicht dinglich gesicherten Gläubiger analog anzuwenden.

**Modell:** Beide Lesarten sind als `LesartKreis` geführt (`lesarten_kreis_weichen_nur_bei_analogien_ab`, `lesarten_kreis_beispiel`).

### § 1373: Nachgiebigkeit der Art der Sicherstellung
**Art:** Einschränkung

**Wortlaut:** § 1373 „Wer verbunden ist, eine Sicherstellung zu leisten, muß diese Verbindlichkeit durch ein Handpfand, oder durch eine Hypothek erfüllen.“ (`NOR12019118`)

**Rechtsprechung:** OGH RS0032282: »Diese Bestimmungen über die Art der Sicherheitsleistung kommen nur in Betracht, wenn nichts anderes vereinbart oder vorgeschrieben ist.« RS0106749: Die Auswahl der Sicherungsmittel sei dem Schuldner vorbehalten.

**Modell:** Der Wortlaut ist zwingend gefasst; die Rechtsprechung macht die Regel nachgiebig. Beide Lesarten sind als `LesartSicherstellung` geführt (`lesarten_sicherstellung_weichen_nur_bei_vereinbarung_ab`, `lesarten_sicherstellung_beispiel`).

## Befunde

* **§ 1368: Ein bloßes Versprechen ist kein Pfandvertrag, die Übergabe und die Verschreibung sind es (`versprechen_ist_kein_pfandvertrag`, `uebergabe_und_verschreibung_raeumen_ein`); das Pfandrecht entsteht erst mit Einigung und Einräumung (`pfandrecht_braucht_einigung_und_einraeumung`); der Vertrag ist formfrei (`pfandvertrag_formfrei`) und wirksam mit Einigung und Einräumung (`pfandvertrag_wirksam_braucht_beides`); Lesarten, siehe Spannungen.**
* **§ 1369: Nach der Befriedigung ist das Handpfand zurückzugeben, bei der Hypothek eine Löschungsurkunde auszustellen (`rueckgabe_nach_befriedigung`); ohne Befriedigung besteht keine Pflicht, auch nicht bei Angebot Zug um Zug (`ohne_befriedigung_keine_pflicht`); die Kaution ist erst zurückzustellen, wenn die Forderung nicht mehr bestehen kann (`kaution_rueckstellung`, `kaution_offen_bleibt_offen`).**
* **§ 1370: Das Handpfand verlangt einen Pfandschein, die Hypothek nicht (`pfandschein_nur_beim_handpfand`); der Pfandschein ist keine Voraussetzung der Wirksamkeit (`pfandschein_keine_voraussetzung`).**
* **§ 1371: Jede der ausdrücklich genannten Klauseln und die bestmögliche Veräußerung sind vor Fälligkeit ungültig, der Verkauf zum Schätzpreis nicht (`verfallsklauseln_ungueltig_vor_faelligkeit`, `genannte_verabredungen_ungueltig`, `schaetzpreis_nicht_verboten`); Lesarten zum Zeitpunkt und zum Kreis, siehe Spannungen.**
* **§ 1372: Die Vereinbarung der Fruchtnießung ist ohne Wirkung, der Pfandbestellungsvertrag bleibt gültig (`fruchtnie_ohne_wirkung_pfand_bleibt`); der bloße Gebrauch beweglicher Pfandstücke ist nur unschädlich zulässig (`gebrauch_nur_unschaedlich`, `gebrauch_offen_bleibt_offen`).**
* **§ 1373: Handpfand und Hypothek genügen immer, Bürgen nur bei Unvermögen zur Pfandbestellung und tauglicher Bürge (`pfand_und_hypothek_genuegen`, `buerge_nur_bei_unvermoegen`); Lesarten zur Nachgiebigkeit, siehe Spannungen.**
* **Nicht-Leerheit:** `pfandvertrag_beispiele` erreicht jeden Ausgang der Entscheidungsfunktionen.

**Annahmen:** (1) Die Tatsachen (Einigung, Einräumung, Befriedigung, Fälligkeit, Vereinbarung einer anderen Art der Sicherstellung) sind Eingaben. (2) „Unschädlich“, das Unvermögen, ein Pfand zu geben und „tauglicher Bürge“ sind Wertungen (`ja`, `nein`, `offen`). (3) Die Klauseln sind die im Text genannten sieben Verabredungen, dazu die bestmögliche Veräußerung (RS0032402, ungültig) und der Verkauf zum Schätzpreis (RS0032402, nicht ungültig). (4) Hat der Gläubiger nur ein Versprechen erhalten, bleibt ein Anspruch auf Bestellung, der hier nicht modelliert ist. (5) Ist eine andere Art der Sicherstellung vereinbart, trifft § 1373 nach RS0032282 nicht zu; das Ergebnis ist dann offen.

## Nicht modelliert

* § 1368: Bestimmtheit der gesicherten Forderung (RS0011356), bedingte und künftige Forderungen (RS0011375), Bestand der Forderung (RS0015148), Anfechtung (RS0113188, RS0038501), Warn- und Aufklärungspflichten der Bank (RS0026805, RS0026779, RS0026765), Pfandrecht an Forderungen und Rechten, die übrigen 22 nicht abgefragten Treffer.
* § 1369: Verwahrung des Handpfands im Einzelnen, Rechte und Pflichten aus dem Pfandbesitz (verwiesen auf das sechste Hauptstück), Barkaution und Kompensation (RS0011282), Pfandrecht an der Sicherheit (RS0103128), Auslegung (RS0131373), Eigentumsklage und Besitzrecht (RS0010919), die übrigen 13 nicht abgefragten Treffer.
* § 1370: Pfandscheine als Legitimationspapiere im Einzelnen (RS0003891, RS0032389), Pfändung und Verpfändung besonderer Papiere (RS0003533, RS0038652).
* § 1371: Außergerichtliche Verwertung (RS0011445), Umgehung durch Vollmacht (RS0116128), spätere Zustimmung (RS0032396), Zweck (RS0075180), Sicherungsübereignung im Einzelnen (RS0010383), die übrigen 13 nicht abgefragten Treffer.
* § 1372: Anfechtung und Berufung auf die Nichtigkeit (RS0032416, RS0002727), Safe-Schlüsselkaution (RS0134293), Kraftwagen (RS0032419), Hofdekret (RS0032426), Sicherungsübereignung (RS0010409).
* § 1373: Sicherstellung nach §§ 692, 520 (RS0012662, RS0015050), Exekution (RS0004374), Zurückbehaltungsrecht (RS0015239), Wahlrecht des Schuldners (RS0106749, nur im Text der Rechtsprechung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1368–1373 ABGB, OGH RS0011353, RS0131098, RS0032402, RS0032282 | `pfandrecht_braucht_einigung_und_einraeumung`, `ohne_befriedigung_keine_pflicht`, `lesarten_zeitpunkt_beispiel`, `fruchtnie_ohne_wirkung_pfand_bleibt`

namespace AustrianLawLean.ABGB.Pfandvertrag

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Der Pfandvertrag (§ 1368 ABGB) -/

/-- Was die Parteien getan haben. -/
inductive Vorgang where
  /-- Der Vertrag, ein Pfand übergeben zu wollen (bloßes Versprechen). -/
  | blossesVersprechen
  /-- Das bewegliche Pfandstück wird übergeben. -/
  | uebergabeBeweglich
  /-- Das unbewegliche Pfandstück wird durch die Pfandbücher verschrieben. -/
  | verschreibungUnbeweglich
  deriving DecidableEq, Repr

/-- § 1368: Das Pfandrecht ist „wirklich“ eingeräumt, wenn das bewegliche Pfandstück übergeben oder das unbewegliche durch die Pfandbücher verschrieben wird; der Vertrag, ein Pfand übergeben zu wollen, ist es nicht. -/
def einraeumungWirklich : Vorgang → Bool
  | .blossesVersprechen => false
  | .uebergabeBeweglich => true
  | .verschreibungUnbeweglich => true

/-- **Befund (§ 1368 Satz 2):** Ein bloßes Versprechen ist kein Pfandvertrag. -/
theorem versprechen_ist_kein_pfandvertrag : einraeumungWirklich .blossesVersprechen = false := rfl

/-- **Befund (§ 1368 Satz 1):** Übergabe des beweglichen und Verschreibung des unbeweglichen Pfandstücks räumen das Pfandrecht ein. -/
theorem uebergabe_und_verschreibung_raeumen_ein :
    einraeumungWirklich .uebergabeBeweglich = true ∧ einraeumungWirklich .verschreibungUnbeweglich = true := by decide

/-- Wie der Pfandvertrag gelesen wird. -/
inductive LesartPfandvertrag where
  /-- Nur der Wortlaut: Pfandvertrag ist der Vertrag mit wirklicher Einräumung. -/
  | nurWortlaut
  /-- Auch der Pfandbestellungsvertrag als Titel (RS0011353, RS0011356). -/
  | mitPfandbestellungsvertrag
  deriving DecidableEq, Repr

/-- Liegt ein Pfandvertrag vor? `einigung`: Pfandgeber und Pfandnehmer sind über die Bestellung einig; `einraeumung`: das Pfandrecht ist wirklich eingeräumt. -/
def pfandvertragLiegtVor (l : LesartPfandvertrag) (einigung einraeumung : Bool) : Bool :=
  match l with
  | .nurWortlaut => einigung && einraeumung
  | .mitPfandbestellungsvertrag => einigung

/-- **Befund (Lesarten zu § 1368):** Die Lesarten weichen nur ab, wenn Einigung besteht, aber das Pfandrecht noch nicht eingeräumt ist. -/
theorem lesarten_pfandvertrag_weichen_nur_bei_einigung_ohne_einraeumung_ab (e r : Bool)
    (h : pfandvertragLiegtVor .nurWortlaut e r ≠ pfandvertragLiegtVor .mitPfandbestellungsvertrag e r) :
    e = true ∧ r = false := by
  cases e <;> cases r <;> simp_all [pfandvertragLiegtVor]

/-- **Befund (Lesarten zu § 1368), Nicht-Leerheit:** Bei Einigung ohne Einräumung liegt nach der ersten Lesart kein, nach der zweiten ein Pfandvertrag vor; mit Einräumung nach beiden; ohne Einigung nach keiner. -/
theorem lesarten_pfandvertrag_beispiel :
    pfandvertragLiegtVor .nurWortlaut true false = false ∧ pfandvertragLiegtVor .mitPfandbestellungsvertrag true false = true ∧
    pfandvertragLiegtVor .nurWortlaut true true = true ∧ pfandvertragLiegtVor .mitPfandbestellungsvertrag false false = false := by
  decide

/-- Entsteht das Pfandrecht? Es braucht den Titel (Einigung) und die Erwerbsart (Einräumung: Übergabe oder Einverleibung, RS0011353). -/
def pfandrechtEntstanden (einigung einraeumung : Bool) : Bool := einigung && einraeumung

/-- **Befund (§ 1368, RS0011353):** Das Pfandrecht entsteht erst mit Einigung und Einräumung, nicht mit einer allein. -/
theorem pfandrecht_braucht_einigung_und_einraeumung :
    pfandrechtEntstanden true true = true ∧ pfandrechtEntstanden true false = false ∧ pfandrechtEntstanden false true = false := by decide

/-- RS0032359: Für den Abschluss eines Verpfändungsvertrages besteht keine Formvorschrift, auch nicht bei verbücherten Liegenschaften. -/
def formvorschrift (_liegenschaftVerbuechert : Bool) : Bool := false

/-- **Befund (RS0032359):** Der Verpfändungsvertrag ist formfrei, gleich ob die Liegenschaft verbüchert ist. -/
theorem pfandvertrag_formfrei (v : Bool) : formvorschrift v = false := rfl

/-! ## Wirkung des Pfandvertrages (§ 1369 ABGB) -/

/-- Art des Pfandes. -/
inductive Pfandgut where
  /-- Bewegliches Handpfand. -/
  | handpfand
  /-- Hypothek. -/
  | hypothek
  deriving DecidableEq, Repr

/-- Was der Gläubiger schuldet. -/
inductive Pflicht where
  /-- Noch keine Pflicht zur Rückgabe oder Löschung. -/
  | keine
  /-- Das Handpfand zurückgeben. -/
  | rueckgabe
  /-- Den Verpfänder in den Stand setzen, die Löschung zu bewirken (Löschungsurkunde, RS0032244). -/
  | loeschungsurkunde
  deriving DecidableEq, Repr

/-- § 1369: Sobald der Verpfänder die Befriedigung leistet, muss der Pfandnehmer das Handpfand zurückgeben, bei der Hypothek den Verpfänder in den Stand setzen, die Löschung zu bewirken. Davor besteht diese Pflicht nicht (RS0032250: das Angebot Zug um Zug ersetzt die Befriedigung nicht). -/
def pflichtNachBefriedigung (g : Pfandgut) (befriedigt : Bool) : Pflicht :=
  if befriedigt then
    match g with
    | .handpfand => .rueckgabe
    | .hypothek => .loeschungsurkunde
  else .keine

/-- **Befund (§ 1369, RS0032244):** Nach der Befriedigung ist das Handpfand zurückzugeben, bei der Hypothek eine Löschungsurkunde auszustellen. -/
theorem rueckgabe_nach_befriedigung :
    pflichtNachBefriedigung .handpfand true = .rueckgabe ∧ pflichtNachBefriedigung .hypothek true = .loeschungsurkunde := by decide

/-- **Befund (§ 1369, RS0032250):** Ohne Befriedigung besteht keine Pflicht, auch wenn der Verpfänder nur Zug um Zug anbietet. -/
theorem ohne_befriedigung_keine_pflicht (g : Pfandgut) : pflichtNachBefriedigung g false = .keine := by
  cases g <;> rfl

/-- RS0011292: Die Kaution ist in der Regel erst zurückzustellen, wenn klargestellt ist, dass eine Forderung, für die sie haften sollte, nicht mehr besteht oder nicht mehr entstehen kann. `forderungKannNochBestehen`: Wertung. -/
def kautionRueckzustellen (forderungKannNochBestehen : Wertung) : Wertung := nicht forderungKannNochBestehen

/-- **Befund (RS0011292):** Kann keine Forderung mehr bestehen, ist die Kaution zurückzustellen; kann noch eine bestehen, nicht. -/
theorem kaution_rueckstellung : kautionRueckzustellen .nein = .ja ∧ kautionRueckzustellen .ja = .nein := by decide

/-- **Befund (RS0011292, offene Wertung):** Ist nicht klargestellt, ob eine Forderung noch bestehen kann, bleibt die Rückstellung offen. -/
theorem kaution_offen_bleibt_offen : kautionRueckzustellen .offen = .offen := rfl

/-! ## Der Pfandschein (§ 1370 ABGB) -/

/-- § 1370: „Der Handpfandnehmer ist verbunden, dem Pfandgeber einen Pfandschein auszustellen“; für die Hypothek ist das nicht genannt. -/
def pfandscheinPflicht : Pfandgut → Bool
  | .handpfand => true
  | .hypothek => false

/-- **Befund (§ 1370):** Nur der Handpfandnehmer muss einen Pfandschein ausstellen. -/
theorem pfandschein_nur_beim_handpfand : pfandscheinPflicht .handpfand = true ∧ pfandscheinPflicht .hypothek = false := by decide

/-- RS0032361: Der Pfandschein ist nur Beweisurkunde und Legitimationspapier; der Pfandvertrag kann auch stillschweigend abgeschlossen werden. Der Vertrag ist also wirksam, wenn Einigung und Einräumung vorliegen, gleich ob ein Pfandschein ausgestellt wurde. -/
def pfandvertragWirksam (einigung einraeumung : Bool) (_pfandscheinAusgestellt : Bool) : Bool := einigung && einraeumung

/-- **Befund (RS0032361):** Der Pfandschein ist keine Voraussetzung der Wirksamkeit des Pfandvertrags. -/
theorem pfandschein_keine_voraussetzung (e r p p' : Bool) : pfandvertragWirksam e r p = pfandvertragWirksam e r p' := rfl

/-- **Befund (§ 1368, RS0032361):** Der Pfandvertrag ist wirksam genau mit Einigung und Einräumung, mit oder ohne Pfandschein. -/
theorem pfandvertrag_wirksam_braucht_beides (p : Bool) :
    pfandvertragWirksam true true p = true ∧ pfandvertragWirksam true false p = false ∧ pfandvertragWirksam false true p = false := by
  cases p <;> decide

/-! ## Unerlaubte Bedingungen (§ 1371 ABGB) -/

/-- Vereinbarungen im Pfandvertrag, nach dem Text von § 1371 und der Rechtsprechung. -/
inductive Klausel where
  /-- Das Pfandstück falle nach der Verfallzeit dem Gläubiger zu. -/
  | pfandFaelltAnGlaeubiger
  /-- Der Gläubiger könne das Pfand nach Willkür veräußern. -/
  | veraeusserungNachWillkuer
  /-- Der Gläubiger könne das Pfand zu einem im Voraus bestimmten Preis veräußern. -/
  | veraeusserungZuVorherBestimmtemPreis
  /-- Der Gläubiger könne das Pfand für sich behalten. -/
  | glaeubigerBehaeltPfand
  /-- Der Schuldner könne das Pfand niemals einlösen. -/
  | schuldnerLoestNieEin
  /-- Der Schuldner dürfe ein liegendes Gut keinem anderen verschreiben. -/
  | liegendesGutKeinemAndernVerschreiben
  /-- Der Gläubiger dürfe nach der Verfallzeit die Veräußerung nicht verlangen. -/
  | glaeubigerDarfNichtVeraeussernLassen
  /-- Dem Gläubiger sei die bestmögliche Veräußerung gestattet (RS0032402: ungültig). -/
  | bestmoeglicheVeraeusserung
  /-- Das Pfand solle zum Schätzpreis verkauft werden (RS0032402: nicht ungültig). -/
  | verkaufZumSchaetzpreis
  deriving DecidableEq, Repr

/-- Ist die Klausel ihrem Inhalt nach verboten? Die sieben Verabredungen des Textes und die bestmögliche Veräußerung ja, der Verkauf zum Schätzpreis nein. -/
def inhaltlichVerboten : Klausel → Bool
  | .pfandFaelltAnGlaeubiger => true
  | .veraeusserungNachWillkuer => true
  | .veraeusserungZuVorherBestimmtemPreis => true
  | .glaeubigerBehaeltPfand => true
  | .schuldnerLoestNieEin => true
  | .liegendesGutKeinemAndernVerschreiben => true
  | .glaeubigerDarfNichtVeraeussernLassen => true
  | .bestmoeglicheVeraeusserung => true
  | .verkaufZumSchaetzpreis => false

/-- Zu welchem Zeitpunkt das Verbot gilt. -/
inductive LesartZeitpunkt where
  /-- Nur der Wortlaut: ungültig, zu jedem Zeitpunkt. -/
  | nurWortlaut
  /-- Nur für Vereinbarungen vor Fälligkeit (RS0131098, RS0075186). -/
  | nurVorFaelligkeit
  deriving DecidableEq, Repr

/-- Ist die Klausel ungültig? `vorFaelligkeit`: Die Vereinbarung wurde vor Fälligkeit der Forderung getroffen. -/
def klauselUngueltig (l : LesartZeitpunkt) (k : Klausel) (vorFaelligkeit : Bool) : Bool :=
  inhaltlichVerboten k && (match l with
    | .nurWortlaut => true
    | .nurVorFaelligkeit => vorFaelligkeit)

/-- **Befund (§ 1371, RS0131098):** Jede der verbotenen Klauseln ist vor Fälligkeit nach beiden Lesarten ungültig. -/
theorem verfallsklauseln_ungueltig_vor_faelligkeit (l : LesartZeitpunkt) (k : Klausel) (h : inhaltlichVerboten k = true) :
    klauselUngueltig l k true = true := by
  cases l <;> simp [klauselUngueltig, h]

/-- **Befund (§ 1371):** Jede der sieben im Text genannten Verabredungen ist vor Fälligkeit ungültig, nach beiden Lesarten. -/
theorem genannte_verabredungen_ungueltig (l : LesartZeitpunkt) :
    klauselUngueltig l .pfandFaelltAnGlaeubiger true = true ∧ klauselUngueltig l .veraeusserungNachWillkuer true = true ∧
    klauselUngueltig l .veraeusserungZuVorherBestimmtemPreis true = true ∧ klauselUngueltig l .glaeubigerBehaeltPfand true = true ∧
    klauselUngueltig l .schuldnerLoestNieEin true = true ∧ klauselUngueltig l .liegendesGutKeinemAndernVerschreiben true = true ∧
    klauselUngueltig l .glaeubigerDarfNichtVeraeussernLassen true = true := by
  cases l <;> decide

/-- **Befund (RS0032402):** Der Verkauf zum Schätzpreis ist nicht ungültig, auch vor Fälligkeit. -/
theorem schaetzpreis_nicht_verboten (l : LesartZeitpunkt) :
    klauselUngueltig l .verkaufZumSchaetzpreis true = false ∧ klauselUngueltig l .bestmoeglicheVeraeusserung true = true := by
  cases l <;> decide

/-- **Befund (Lesarten zu § 1371):** Die Lesarten weichen nur ab, wenn die Klausel inhaltlich verboten ist und nach Fälligkeit vereinbart wurde. -/
theorem lesarten_zeitpunkt_weichen_nur_nach_faelligkeit_ab (k : Klausel) (v : Bool)
    (h : klauselUngueltig .nurWortlaut k v ≠ klauselUngueltig .nurVorFaelligkeit k v) :
    inhaltlichVerboten k = true ∧ v = false := by
  cases k <;> cases v <;> simp_all [klauselUngueltig, inhaltlichVerboten]

/-- **Befund (Lesarten zu § 1371), Nicht-Leerheit:** Dieselbe Verfallsklausel nach Fälligkeit ist nach der ersten Lesart ungültig, nach der zweiten gültig; vor Fälligkeit nach beiden ungültig. -/
theorem lesarten_zeitpunkt_beispiel :
    klauselUngueltig .nurWortlaut .pfandFaelltAnGlaeubiger false = true ∧ klauselUngueltig .nurVorFaelligkeit .pfandFaelltAnGlaeubiger false = false ∧
    klauselUngueltig .nurVorFaelligkeit .pfandFaelltAnGlaeubiger true = true := by
  decide

/-- Sicherungen, auf die das Verbot angewandt wird. -/
inductive Sicherung where
  /-- Handpfand. -/
  | handpfand
  /-- Hypothek (RS0075157). -/
  | hypothek
  /-- Sicherungsübereignung (RS0032409). -/
  | sicherungsuebereignung
  /-- Gläubiger ohne dingliche Sicherung (RS0075186, analog). -/
  | ungesicherterGlaeubiger
  deriving DecidableEq, Repr

/-- Wie weit das Verbot reicht. -/
inductive LesartKreis where
  /-- Nur Pfand (Handpfand und Hypothek). -/
  | nurPfand
  /-- Auch Sicherungsübereignung und ungesicherter Gläubiger (Analogie). -/
  | mitAnalogien
  deriving DecidableEq, Repr

/-- Gilt das Verbot der Verfallsklausel für diese Sicherung? -/
def verbotAnwendbar (l : LesartKreis) (s : Sicherung) : Bool :=
  match s with
  | .handpfand => true
  | .hypothek => true
  | .sicherungsuebereignung => l == .mitAnalogien
  | .ungesicherterGlaeubiger => l == .mitAnalogien

/-- **Befund (Lesarten zu § 1371):** Die Lesarten weichen genau bei Sicherungsübereignung und ungesichertem Gläubiger ab. -/
theorem lesarten_kreis_weichen_nur_bei_analogien_ab (s : Sicherung) :
    verbotAnwendbar .nurPfand s ≠ verbotAnwendbar .mitAnalogien s ↔
      (s = .sicherungsuebereignung ∨ s = .ungesicherterGlaeubiger) := by
  cases s <;> simp [verbotAnwendbar]

/-- **Befund (Lesarten zu § 1371), Nicht-Leerheit:** Handpfand und Hypothek nach beiden Lesarten; die Sicherungsübereignung nur nach der zweiten. -/
theorem lesarten_kreis_beispiel :
    verbotAnwendbar .nurPfand .handpfand = true ∧ verbotAnwendbar .nurPfand .hypothek = true ∧
    verbotAnwendbar .nurPfand .sicherungsuebereignung = false ∧ verbotAnwendbar .mitAnalogien .sicherungsuebereignung = true ∧
    verbotAnwendbar .mitAnalogien .ungesicherterGlaeubiger = true := by
  decide

/-! ## Fruchtnießung und Gebrauch (§ 1372 ABGB) -/

/-- Was dem Gläubiger am Pfand eingeräumt wird. -/
inductive Nutzung where
  /-- Die Fruchtnießung der verpfändeten Sache. -/
  | fruchtniessung
  /-- Der bloße Gebrauch eines beweglichen Pfandstückes. -/
  | gebrauchBeweglich
  deriving DecidableEq, Repr

/-- § 1372: Der Nebenvertrag über die Fruchtnießung ist „ohne rechtliche Wirkung“; der bloße Gebrauch eines beweglichen Pfandstücks muss auf eine dem Schuldner unschädliche Art geschehen. -/
def nutzungZulaessig (n : Nutzung) (unschaedlichFuerSchuldner : Wertung) : Wertung :=
  match n with
  | .fruchtniessung => .nein
  | .gebrauchBeweglich => unschaedlichFuerSchuldner

/-- Teile des Geschäfts. -/
inductive Teil where
  /-- Die Vereinbarung der Fruchtnießung zugunsten des Gläubigers. -/
  | fruchtniessungsvereinbarung
  /-- Der Pfandbestellungsvertrag. -/
  | pfandbestellung
  deriving DecidableEq, Repr

/-- RS0032430: Die Teilunwirksamkeit ist auf die Vereinbarung der Fruchtnießung beschränkt, die Gültigkeit des Pfandbestellungsvertrages bleibt unberührt. -/
def teilWirksam : Teil → Bool
  | .fruchtniessungsvereinbarung => false
  | .pfandbestellung => true

/-- **Befund (§ 1372, RS0032430):** Die Fruchtnießung ist ohne Wirkung, der Pfandbestellungsvertrag bleibt gültig. -/
theorem fruchtnie_ohne_wirkung_pfand_bleibt :
    nutzungZulaessig .fruchtniessung .ja = .nein ∧ teilWirksam .fruchtniessungsvereinbarung = false ∧ teilWirksam .pfandbestellung = true := by decide

/-- **Befund (§ 1372 Satz 2):** Der bloße Gebrauch ist zulässig, wenn er dem Schuldner unschädlich ist, sonst nicht. -/
theorem gebrauch_nur_unschaedlich :
    nutzungZulaessig .gebrauchBeweglich .ja = .ja ∧ nutzungZulaessig .gebrauchBeweglich .nein = .nein := by decide

/-- **Befund (§ 1372, offene Wertung):** Ist die Unschädlichkeit nicht entschieden, bleibt die Zulässigkeit offen. -/
theorem gebrauch_offen_bleibt_offen : nutzungZulaessig .gebrauchBeweglich .offen = .offen := rfl

/-! ## Art der Sicherstellung (§ 1373 ABGB) -/

/-- Mittel der Sicherstellung. -/
inductive Mittel where
  /-- Handpfand. -/
  | handpfand
  /-- Hypothek. -/
  | hypothek
  /-- Tauglicher Bürge. -/
  | buerge
  deriving DecidableEq, Repr

/-- Ob die Regel zwingend oder nachgiebig ist. -/
inductive LesartSicherstellung where
  /-- Nur der Wortlaut: Die Regel gilt zwingend. -/
  | zwingend
  /-- Die Regel gilt nur, wenn nichts anderes vereinbart ist (RS0032282, RS0106749). -/
  | nachgiebig
  deriving DecidableEq, Repr

/-- § 1373: Sicherstellung durch Handpfand oder Hypothek; „nur in dem Falle, daß er ein Pfand zu geben außer Stande ist“, werden taugliche Bürgen angenommen. Ist nach der nachgiebigen Lesart etwas anderes vereinbart, trifft die Regel nicht zu (offen). -/
def sicherstellungErlaubt (l : LesartSicherstellung) (m : Mittel) (anderesVereinbart : Bool)
    (ausserStandePfandZuGeben buergeTauglich : Wertung) : Wertung :=
  if l == .nachgiebig && anderesVereinbart then .offen
  else
    match m with
    | .handpfand => .ja
    | .hypothek => .ja
    | .buerge => und ausserStandePfandZuGeben buergeTauglich

/-- **Befund (§ 1373 Satz 1):** Handpfand und Hypothek genügen immer, wenn nichts anderes vereinbart ist. -/
theorem pfand_und_hypothek_genuegen (l : LesartSicherstellung) (a b : Wertung) :
    sicherstellungErlaubt l .handpfand false a b = .ja ∧ sicherstellungErlaubt l .hypothek false a b = .ja := by
  cases l <;> simp [sicherstellungErlaubt]

/-- **Befund (§ 1373 Satz 2, Grenzen):** Ein Bürge genügt nur, wenn der Schuldner außerstande ist, ein Pfand zu geben, und der Bürge tauglich ist. -/
theorem buerge_nur_bei_unvermoegen :
    sicherstellungErlaubt .zwingend .buerge false .ja .ja = .ja ∧ sicherstellungErlaubt .zwingend .buerge false .nein .ja = .nein ∧
    sicherstellungErlaubt .zwingend .buerge false .ja .nein = .nein ∧ sicherstellungErlaubt .zwingend .buerge false .offen .ja = .offen := by
  decide

/-- **Befund (Lesarten zu § 1373):** Die Lesarten weichen nur ab, wenn eine andere Art der Sicherstellung vereinbart ist. -/
theorem lesarten_sicherstellung_weichen_nur_bei_vereinbarung_ab (m : Mittel) (v : Bool) (a b : Wertung)
    (h : sicherstellungErlaubt .zwingend m v a b ≠ sicherstellungErlaubt .nachgiebig m v a b) : v = true := by
  cases v <;> simp_all [sicherstellungErlaubt]

/-- **Befund (Lesarten zu § 1373), Nicht-Leerheit:** Bei vereinbarter anderer Art der Sicherstellung ist das Ergebnis nach der zwingenden Lesart „ja“ für das Handpfand, nach der nachgiebigen offen; ohne Vereinbarung gleich. -/
theorem lesarten_sicherstellung_beispiel :
    sicherstellungErlaubt .zwingend .handpfand true .nein .nein = .ja ∧ sicherstellungErlaubt .nachgiebig .handpfand true .nein .nein = .offen ∧
    sicherstellungErlaubt .nachgiebig .handpfand false .nein .nein = .ja := by
  decide

/-- **Befund (Nicht-Leerheit):** Jeder Ausgang jeder Entscheidungsfunktion kommt vor. -/
theorem pfandvertrag_beispiele :
    einraeumungWirklich .blossesVersprechen = false ∧ einraeumungWirklich .uebergabeBeweglich = true ∧
    pfandrechtEntstanden true true = true ∧ pfandrechtEntstanden true false = false ∧
    pflichtNachBefriedigung .handpfand true = .rueckgabe ∧ pflichtNachBefriedigung .hypothek true = .loeschungsurkunde ∧ pflichtNachBefriedigung .handpfand false = .keine ∧
    kautionRueckzustellen .ja = .nein ∧ kautionRueckzustellen .nein = .ja ∧ kautionRueckzustellen .offen = .offen ∧
    pfandscheinPflicht .handpfand = true ∧ pfandscheinPflicht .hypothek = false ∧
    klauselUngueltig .nurVorFaelligkeit .pfandFaelltAnGlaeubiger true = true ∧ klauselUngueltig .nurVorFaelligkeit .pfandFaelltAnGlaeubiger false = false ∧
    nutzungZulaessig .fruchtniessung .ja = .nein ∧ nutzungZulaessig .gebrauchBeweglich .ja = .ja ∧ nutzungZulaessig .gebrauchBeweglich .offen = .offen ∧
    sicherstellungErlaubt .zwingend .buerge false .ja .ja = .ja ∧ sicherstellungErlaubt .zwingend .buerge false .nein .ja = .nein ∧
    sicherstellungErlaubt .zwingend .buerge false .offen .ja = .offen := by
  decide

end AustrianLawLean.ABGB.Pfandvertrag
