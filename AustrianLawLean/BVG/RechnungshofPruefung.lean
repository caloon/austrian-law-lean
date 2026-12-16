import AustrianLawLean.BVG.Kontrolle
import AustrianLawLean.BVG.Rechnungshof
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Die Prüfzuständigkeit des Rechnungshofes: Unternehmungen, Gemeinden, Länder, Berufsvertretungen, Berichte und Fristen (Art 126a bis 128 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 126a (`NOR40045832`), Art. 126b (`NOR40110998`), Art. 126c (`NOR40045875`), Art. 126d (`NOR40045834`), Art. 127 (`NOR40152543`), Art. 127a (`NOR40123315`), Art. 127b (`NOR40045837`), Art. 127c (`NOR40139690`), Art. 128 (`NOR40262609`).

Das Modul erfasst, was an Art 126a bis 128 B-VG eine Rechenregel hat: wer den Verfassungsgerichtshof bei Meinungsverschiedenheiten über die Zuständigkeit anrufen kann (Art 126a), die Schwelle von 50 vH und die tatsächliche Beherrschung bei Unternehmungen samt weiteren Stufen (Art 126b Abs 2, Art 127 Abs 3, Art 127a Abs 3), die Grenze von 10 000 Einwohnern bei Gemeinden samt Ersuchen und Beschluss für kleinere Gemeinden (Art 127a), den Prüfmaßstab je Bereich, die Berichtsfrist 31. Dezember und die gleichzeitige Mitteilung, die Dreimonatsfrist für die Stellungnahme, die Zahl der besonderen Akte und das Drittel des Landtages, die Ersetzung bei der Stadt Wien und die Ermächtigung für Landesrechnungshöfe (Art 127c). Stellung, Präsident, Vertretung und Bedienstete des Rechnungshofes (Art 121 bis 126) stehen in `Rechnungshof`. Das Kontrollrecht des Nationalrates gegenüber der Bundesregierung für Unternehmungen (Art 52 Abs 2) steht in `Kontrolle`; die Schwelle wird hier nicht zweimal gerechnet, sondern auf `Kontrolle.kontrollierbar` zurückgeführt (`pruefbar_ist_kontrollierbar`).

Zitate:
* **Art. 126a B-VG:**
  * Art 126a Satz 1: „Entstehen zwischen dem Rechnungshof und einem Rechtsträger (Art. 121 Abs. 1) Meinungsverschiedenheiten über die Auslegung der gesetzlichen Bestimmungen, die die Zuständigkeit des Rechnungshofes regeln, so entscheidet auf Antrag der Bundesregierung oder einer Landesregierung oder des Rechnungshofes der Verfassungsgerichtshof.“
  * Art 126a Satz 2: „Alle Rechtsträger sind verpflichtet, entsprechend der Rechtsanschauung des Verfassungsgerichtshofes eine Überprüfung durch den Rechnungshof zu ermöglichen.“
* **Art. 126b B-VG:**
  * Art 126b Abs 1: „Der Rechnungshof hat die gesamte Staatswirtschaft des Bundes, ferner die Gebarung von Stiftungen, Fonds und Anstalten zu überprüfen, die von Organen des Bundes oder von Personen (Personengemeinschaften) verwaltet werden, die hiezu von Organen des Bundes bestellt sind.“
  * Art 126b Abs 2 Satz 1: „Der Rechnungshof überprüft weiters die Gebarung von Unternehmungen, an denen der Bund allein oder gemeinsam mit anderen der Zuständigkeit des Rechnungshofes unterliegenden Rechtsträgern jedenfalls mit mindestens 50 vH des Stamm-, Grund- oder Eigenkapitals beteiligt ist oder die der Bund allein oder gemeinsam mit anderen solchen Rechtsträgern betreibt.“
  * Art 126b Abs 2 Satz 2: „Der Rechnungshof überprüft weiters jene Unternehmungen, die der Bund allein oder gemeinsam mit anderen der Zuständigkeit des Rechnungshofes unterliegenden Rechtsträgern durch finanzielle oder sonstige wirtschaftliche oder organisatorische Maßnahmen tatsächlich beherrscht.“
  * Art 126b Abs 2 Satz 3: „Die Zuständigkeit des Rechnungshofes erstreckt sich auch auf Unternehmungen jeder weiteren Stufe, bei denen die Voraussetzungen gemäß diesem Absatz vorliegen.“
  * Art 126b Abs 3: „Der Rechnungshof ist befugt, die Gebarung öffentlich-rechtlicher Körperschaften mit Mitteln des Bundes zu überprüfen.“
  * Art 126b Abs 4 Satz 1: „Der Rechnungshof hat auf Beschluss des Nationalrates oder auf Verlangen von Mitgliedern des Nationalrates in seinen Wirkungsbereich fallende besondere Akte der Gebarungsüberprüfung durchzuführen.“
  * Art 126b Abs 4 Satz 2: „Die nähere Regelung wird durch das Bundesgesetz über die Geschäftsordnung des Nationalrates getroffen.“
  * Art 126b Abs 4 Satz 3: „Desgleichen hat der Rechnungshof auf begründetes Ersuchen der Bundesregierung oder eines Bundesministers solche Akte durchzuführen und das Ergebnis der ersuchenden Stelle mitzuteilen.“
  * Art 126b Abs 5: „Die Überprüfung des Rechnungshofes hat sich auf die ziffernmäßige Richtigkeit, die Übereinstimmung mit den bestehenden Vorschriften, ferner auf die Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit zu erstrecken.“
* **Art. 126c B-VG:**
  * Art 126c: „Der Rechnungshof ist befugt, die Gebarung der Träger der Sozialversicherung zu überprüfen.“
* **Art. 126d B-VG:**
  * Art 126d Abs 1 Satz 1: „Der Rechnungshof erstattet dem Nationalrat über seine Tätigkeit im vorausgegangenen Jahr spätestens bis 31. Dezember jeden Jahres Bericht.“
  * Art 126d Abs 1 Satz 2: „Überdies kann der Rechnungshof über einzelne Wahrnehmungen jederzeit unter allfälliger Antragstellung an den Nationalrat berichten.“
  * Art 126d Abs 1 Satz 3: „Der Rechnungshof hat jeden Bericht gleichzeitig mit der Vorlage an den Nationalrat dem Bundeskanzler mitzuteilen.“
  * Art 126d Abs 1 Satz 4: „Die Berichte des Rechnungshofes sind nach Vorlage an den Nationalrat zu veröffentlichen.“
  * Art 126d Abs 2 Satz 1: „Für die Verhandlung der Berichte des Rechnungshofes wird im Nationalrat ein ständiger Ausschuss eingesetzt.“
  * Art 126d Abs 2 Satz 2: „Bei der Einsetzung ist der Grundsatz der Verhältniswahl einzuhalten.“
* **Art. 127 B-VG:**
  * Art 127 Abs 1 Satz 1: „Der Rechnungshof hat die in den selbständigen Wirkungsbereich der Länder fallende Gebarung sowie die Gebarung von Stiftungen, Fonds und Anstalten zu überprüfen, die von Organen eines Landes oder von Personen (Personengemeinschaften) verwaltet werden, die hiezu von Organen eines Landes bestellt sind.“
  * Art 127 Abs 1 Satz 2: „Die Überprüfung hat sich auf die ziffernmäßige Richtigkeit, die Übereinstimmung mit den bestehenden Vorschriften, ferner auf die Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit der Gebarung zu erstrecken; sie umfasst jedoch nicht die für die Gebarung maßgebenden Beschlüsse der verfassungsmäßig zuständigen Vertretungskörper.“
  * Art 127 Abs 2: „Die Landesregierungen haben alljährlich die Voranschläge und Rechnungsabschlüsse dem Rechnungshof zu übermitteln.“
  * Art 127 Abs 3 Satz 1: „Der Rechnungshof überprüft weiter die Gebarung von Unternehmungen, an denen das Land allein oder gemeinsam mit anderen der Zuständigkeit des Rechnungshofes unterliegenden Rechtsträgern mit mindestens 50 vH des Stamm-, Grund- oder Eigenkapitals beteiligt ist oder die das Land allein oder gemeinsam mit anderen solchen Rechtsträgern betreibt.“
  * Art 127 Abs 3 Satz 2: „Hinsichtlich der Prüfzuständigkeit bei einer tatsächlichen Beherrschung gilt Art. 126b Abs. 2 sinngemäß.“
  * Art 127 Abs 3 Satz 3: „Die Zuständigkeit des Rechnungshofes erstreckt sich auch auf Unternehmungen jeder weiteren Stufe, bei denen die Voraussetzungen gemäß diesem Absatz vorliegen.“
  * Art 127 Abs 4: „Der Rechnungshof ist befugt, die Gebarung öffentlich-rechtlicher Körperschaften mit Mitteln des Landes zu überprüfen.“
  * Art 127 Abs 5 Satz 1: „Das Ergebnis seiner Überprüfung gibt der Rechnungshof der betreffenden Landesregierung bekannt.“
  * Art 127 Abs 5 Satz 2: „Diese hat hiezu Stellung zu nehmen und die auf Grund des Prüfungsergebnisses getroffenen Maßnahmen innerhalb von drei Monaten dem Rechnungshof mitzuteilen.“
  * Art 127 Abs 6 Satz 1: „Der Rechnungshof erstattet dem Landtag über seine Tätigkeit im vorausgegangenen Jahr, die sich auf das betreffende Land bezieht, spätestens bis 31. Dezember jeden Jahres Bericht.“
  * Art 127 Abs 6 Satz 2: „Überdies kann der Rechnungshof über einzelne Wahrnehmungen jederzeit an den Landtag berichten.“
  * Art 127 Abs 6 Satz 3: „Der Rechnungshof hat jeden Bericht gleichzeitig mit der Vorlage an den Landtag der Landesregierung sowie der Bundesregierung mitzuteilen.“
  * Art 127 Abs 6 Satz 4: „Die Berichte des Rechnungshofes sind nach Vorlage an den Landtag zu veröffentlichen.“
  * Art 127 Abs 7 Satz 1: „Der Rechnungshof hat auf Beschluss des Landtages oder auf Verlangen einer durch Landesverfassungsgesetz zu bestimmenden Anzahl von Mitgliedern eines Landtages, die ein Drittel nicht übersteigen darf, in seinen Wirkungsbereich fallende besondere Akte der Gebarungsprüfung durchzuführen.“
  * Art 127 Abs 7 Satz 2: „Solange der Rechnungshof auf Grund eines solchen Antrages dem Landtag noch keinen Bericht erstattet hat, darf ein weiterer derartiger Antrag nicht gestellt werden.“
  * Art 127 Abs 7 Satz 3: „Desgleichen hat der Rechnungshof auf begründetes Ersuchen der Landesregierung solche Akte durchzuführen und das Ergebnis der ersuchenden Stelle mitzuteilen.“
  * Art 127 Abs 8: „Die Bestimmungen dieses Artikels gelten auch für die Überprüfung der Gebarung der Stadt Wien, wobei an die Stelle des Landtages der Gemeinderat und an die Stelle der Landesregierung der Stadtsenat tritt.“
* **Art. 127a B-VG:**
  * Art 127a Abs 1 Satz 1: „Der Kontrolle durch den Rechnungshof unterliegt die Gebarung der Gemeinden mit mindestens 10 000 Einwohnern sowie die Gebarung von Stiftungen, Fonds und Anstalten, die von Organen einer Gemeinde oder von Personen (Personengemeinschaften) verwaltet werden, die hiezu von Organen einer Gemeinde bestellt sind.“
  * Art 127a Abs 1 Satz 2: „Die Überprüfung hat sich auf die ziffernmäßige Richtigkeit, die Übereinstimmung mit den bestehenden Vorschriften, ferner auf die Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit der Gebarung zu erstrecken.“
  * Art 127a Abs 2: „Die Bürgermeister haben alljährlich die Voranschläge und Rechnungsabschlüsse dem Rechnungshof und gleichzeitig der Landesregierung zu übermitteln.“
  * Art 127a Abs 3 Satz 1: „Der Rechnungshof überprüft weiter die Gebarung von Unternehmungen, an denen eine Gemeinde mit mindestens 10 000 Einwohnern allein oder gemeinsam mit anderen der Zuständigkeit des Rechnungshofes unterliegenden Rechtsträgern mit mindestens 50 vH des Stamm-, Grund- oder Eigenkapitals beteiligt ist oder die die Gemeinde allein oder gemeinsam mit anderen solchen Rechtsträgern betreibt.“
  * Art 127a Abs 3 Satz 2: „Hinsichtlich der Prüfzuständigkeit bei einer tatsächlichen Beherrschung gilt Art. 126b Abs. 2 sinngemäß.“
  * Art 127a Abs 3 Satz 3: „Die Zuständigkeit des Rechnungshofes erstreckt sich auch auf Unternehmungen jeder weiteren Stufe, bei denen die Voraussetzungen gemäß diesem Absatz vorliegen.“
  * Art 127a Abs 4: „Der Rechnungshof ist befugt, die Gebarung öffentlich-rechtlicher Körperschaften mit Mitteln einer Gemeinde mit mindestens 10 000 Einwohnern zu überprüfen.“
  * Art 127a Abs 5 Satz 1: „Der Rechnungshof gibt das Ergebnis seiner Überprüfung dem Bürgermeister bekannt.“
  * Art 127a Abs 5 Satz 2: „Der Bürgermeister hat hiezu Stellung zu nehmen und die auf Grund des Prüfungsergebnisses getroffenen Maßnahmen innerhalb von drei Monaten dem Rechnungshof mitzuteilen.“
  * Art 127a Abs 5 Satz 3: „Der Rechnungshof hat das Ergebnis seiner Gebarungsüberprüfung samt einer allenfalls abgegebenen Äußerung des Bürgermeisters der Landesregierung und der Bundesregierung mitzuteilen.“
  * Art 127a Abs 6 Satz 1: „Der Rechnungshof erstattet dem Gemeinderat über seine Tätigkeit im vorausgegangenen Jahr, soweit sie sich auf die betreffende Gemeinde bezieht, spätestens bis 31. Dezember Bericht.“
  * Art 127a Abs 6 Satz 2: „Er hat jeden Bericht gleichzeitig mit der Vorlage an den Gemeinderat auch der Landesregierung sowie der Bundesregierung mitzuteilen.“
  * Art 127a Abs 6 Satz 3: „Die Berichte des Rechnungshofes sind nach Vorlage an den Gemeinderat zu veröffentlichen.“
  * Art 127a Abs 7 Satz 1: „Der Rechnungshof hat auf begründetes Ersuchen der Landesregierung die Gebarung bestimmter Gemeinden mit weniger als 10 000 Einwohnern zu überprüfen.“
  * Art 127a Abs 7 Satz 2: „Die Abs. 1 und 3 bis 6 sind sinngemäß anzuwenden.“
  * Art 127a Abs 7 Satz 3: „In jedem Jahr dürfen nur zwei derartige Ersuchen gestellt werden.“
  * Art 127a Abs 7 Satz 4: „Solche Ersuchen sind nur hinsichtlich jener Gemeinden zulässig, die im Vergleich mit anderen Gemeinden über eine auffällige Entwicklung bei Schulden oder Haftungen verfügen.“
  * Art 127a Abs 8 Satz 1: „Der Rechnungshof hat auf Beschluss des Landtages die Gebarung bestimmter Gemeinden mit weniger als 10 000 Einwohnern zu überprüfen.“
  * Art 127a Abs 8 Satz 2: „Die Abs. 1 und 3 bis 6 sind mit der Maßgabe sinngemäß anzuwenden, dass der Bericht des Rechnungshofes auch dem Landtag mitzuteilen ist.“
  * Art 127a Abs 8 Satz 3: „In jedem Jahr dürfen nur zwei derartige Anträge gestellt werden.“
  * Art 127a Abs 8 Satz 4: „Solche Anträge sind nur hinsichtlich jener Gemeinden zulässig, die im Vergleich mit anderen Gemeinden über eine auffällige Entwicklung bei Schulden oder Haftungen verfügen.“
  * Art 127a Abs 9: „Die für die Überprüfung der Gebarung der Gemeinden geltenden Bestimmungen sind bei der Überprüfung der Gebarung der Gemeindeverbände sinngemäß anzuwenden.“
* **Art. 127b B-VG:**
  * Art 127b Abs 1: „Der Rechnungshof ist befugt, die Gebarung der gesetzlichen beruflichen Vertretungen zu überprüfen.“
  * Art 127b Abs 2: „Die gesetzlichen beruflichen Vertretungen haben dem Rechnungshof alljährlich den Voranschlag und den Rechnungsabschluss zu übermitteln.“
  * Art 127b Abs 3: „Die Überprüfung des Rechnungshofes hat sich auf die ziffernmäßige Richtigkeit, die Übereinstimmung mit den bestehenden Vorschriften, ferner auf die Sparsamkeit und Wirtschaftlichkeit der Gebarung zu erstrecken; diese Überprüfung umfasst jedoch nicht die für die Gebarung in Wahrnehmung der Aufgaben als Interessenvertretung maßgeblichen Beschlüsse der zuständigen Organe der gesetzlichen beruflichen Vertretungen.“
  * Art 127b Abs 4 Satz 1: „Der Rechnungshof hat das Ergebnis seiner Überprüfung dem Vorsitzenden des satzungsgebenden Organs (Vertretungskörpers) der gesetzlichen beruflichen Vertretung bekanntzugeben.“
  * Art 127b Abs 4 Satz 2: „Dieser hat das Ergebnis der Überprüfung samt einer allfälligen Stellungnahme dazu dem satzungsgebenden Organ (Vertretungskörper) der gesetzlichen beruflichen Vertretung vorzulegen.“
  * Art 127b Abs 4 Satz 3: „Der Rechnungshof hat das Ergebnis der Überprüfung gleichzeitig auch der zur obersten Aufsicht über die gesetzliche berufliche Vertretung zuständigen Behörde mitzuteilen.“
  * Art 127b Abs 4 Satz 4: „Die Berichte des Rechnungshofes sind nach Vorlage an das satzungsgebende Organ (den Vertretungskörper) zu veröffentlichen.“
* **Art. 127c B-VG:**
  * Art 127c Satz 1: „Ist in einem Land ein Landesrechnungshof eingerichtet, können durch Landesverfassungsgesetz folgende Regelungen getroffen werden:“
  * Art 127c Z 1: „eine dem Art. 126a erster Satz entsprechende Bestimmung mit der Maßgabe, dass Art. 126a zweiter Satz auch in diesem Fall gilt;“
  * Art 127c Z 2: „dem Art. 127a Abs. 1 bis 6 entsprechende Bestimmungen betreffend Gemeinden mit weniger als 10 000 Einwohnern;“
  * Art 127c Z 3 Satz 1: „dem Art. 127a Abs. 7 und 8 entsprechende Bestimmungen betreffend Gemeinden mit mindestens 10 000 Einwohnern.“
* **Art. 128 B-VG:**
  * Art 128: „Die näheren Bestimmungen über die Einrichtung und Tätigkeit des Rechnungshofes, einschließlich des Schutzes personenbezogener Daten im Bereich des Rechnungshofes, werden durch Bundesgesetz getroffen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, je Artikel): Art 126a, 126b, 126c, 126d, 127, 127a, 127b, 127c und 128 ohne Treffer (0 Treffer heißt nur: unter dieser Norm ist im RIS Justiz nichts verzeichnet, nicht, dass es keine Rechtsprechung gibt). VwGH und VfGH nicht abgefragt. Es gibt nichts zu lesen und einzuordnen.

## Spannungen

Keine belegten Spannungen: Zu diesen Artikeln liegt im Zwischenspeicher keine Rechtsprechung vor, die vom Wortlaut abwiche.

## Befunde

**Wortlautfragen, die das Modell offenlässt (nicht entscheidet):**
* Ob eine unterbrochene Beteiligungskette spätere Stufen ausschließt (Art 126b Abs 2 Satz 3, Art 127 Abs 3 Satz 3, Art 127a Abs 3 Satz 3), sagt der Text nicht; das Modell rechnet beide Lesarten wie bei Art 52 Abs 2 Satz 3 (`kettePruefbar` über `Kontrolle.kettePruefen`) und liefert `offen`, wo sie verschieden ausgehen (`kette_lesarten_offen`).
* Ob die zwei Ersuchen der Landesregierung (Art 127a Abs 7) und die zwei Anträge des Landtages (Abs 8) je für sich oder zusammen gezählt werden, sagt der Text nicht; `ersuchenZulaessig` zählt nur, was der Aufrufer für den jeweiligen Weg übergibt. Ebenso offen ist, wie die Einwohnerzahl zu ermitteln ist (Stichtag) und wann eine Entwicklung „auffällig“ ist (Wertung).
* Ob die zwei Beschlüsse und das Verlangen der Mitglieder des Nationalrates (Art 126b Abs 4) eine Mindestzahl haben, überlässt der Text dem Geschäftsordnungsgesetz; `besondererAktBund` liefert bei einem Verlangen von Mitgliedern `offen`.
* Ab wann die drei Monate laufen (Art 127 Abs 5, Art 127a Abs 5) und ob der Tag der Bekanntgabe mitzählt, sagt der Text nicht; das Modell zählt von der Bekanntgabe an mit `Datum.plusMonate` (gleichnamiger Tag, Klemmregel am Monatsende) und lässt Wochenenden und Feiertage außer Acht.
* Ob die Grenze von 10 000 Einwohnern in Art 127a Abs 1 Satz 1 nur für die Gemeinden selbst gilt oder auch für ihre Stiftungen, Fonds und Anstalten („mit mindestens 10 000 Einwohnern“ steht hinter „Gemeinden“), sagt der Text nicht; das Modell liefert für kleinere Gemeinden in allen Fällen `offen` (`gemeinde_gebarung_grenzen`).
* Bei Gemeinden unter 10 000 Einwohnern wenden Art 127a Abs 7 und 8 die Abs 1 und 3 bis 6 sinngemäß auf Ersuchen und Beschlüsse an, und eine Beteiligung anderer Rechtsträger kann die Zuständigkeit begründen; deshalb liefern `gemeindeUnternehmungPruefbar` und `koerperschaftBefugt` dort `offen`, nicht `nein`.
* Wie die Einwohnerzahl eines Gemeindeverbandes zu bestimmen ist (Art 127a Abs 9 „sinngemäß“), sagt der Text nicht.

**Befunde zu den Rechenregeln:**
* **Die Schwelle von 50 vH ist dieselbe wie bei Art 52 Abs 2 (`pruefbar_ist_kontrollierbar`):** Wer prüfbar ist und unter der Kontrolle des Rechnungshofes steht, ist nach `Kontrolle.kontrollierbar` kontrollierbar; genau 50 vH genügen, 49,99 vH nicht (`schwelle_grenzen`), und das Betreiben ersetzt die Beteiligung.
* **Kleine Gemeinden sind nicht unmittelbar zuständig (`gemeinde_zugang_grenzen`), die Prüfbarkeit bleibt dort aber offen:** 10 000 Einwohner genügen, 9 999 nicht; für sie gibt es das Ersuchen der Landesregierung und den Beschluss des Landtages, zwei im Jahr, nur bei auffälliger Entwicklung (`ersuchen_grenzen`). Art 121 Abs 1 nennt Gemeinden allgemein; die Einschränkung steht erst in Art 127a.
* **Der Prüfmaßstab unterscheidet sich je Bereich (`massstab_beispiele`):** Bei den Berufsvertretungen fehlt die Zweckmäßigkeit im Text (Art 127b Abs 3), bei Bund und Land und Gemeinde steht sie; was ein fehlender Maßstab bedeutet, sagt der Text nicht, das Modell liefert `offen`. Die Beschlüsse der Vertretungskörper (Land) und die Beschlüsse der Interessenvertretung (Berufsvertretung) sind ausdrücklich ausgenommen (`beschluesse_ausgenommen`); bei Bund und Gemeinde schweigt der Text.
* **Bericht bis zum 31. Dezember (`bericht_frist_grenzen`):** am 31. Dezember rechtzeitig, am 1. Jänner des nächsten Jahres nicht; die Mitteilung an Bundeskanzler, Landesregierung und Bundesregierung geschieht gleichzeitig mit der Vorlage (`mitteilung_gleichzeitig_grenzen`).
* **Für Wien treten Gemeinderat und Stadtsenat an die Stelle von Landtag und Landesregierung (`wien_ersetzt`).**
* **Das Drittel des Landtages ist eine Obergrenze für die Landesverfassung (`verlangen_anzahl_grenzen`):** höchstens ein Drittel der Mitglieder darf verlangt werden; ein Verlangen mit der festgelegten Zahl genügt (`besonderer_akt_land_grenzen`).
* **Ohne Landesrechnungshof keine Ermächtigung nach Art 127c (`lvg_ermaechtigung_grenzen`).**

**Annahmen:** (1) Beteiligungen stehen in Basispunkten (100 Basispunkte sind 1 vH); ob die Beteiligung unmittelbar oder mittelbar gemeint ist, sagt der Text nicht, das Modell nimmt die Zahl als gegeben. (2) Beherrschung, Auffälligkeit, Verlangen und Mitteilung sind Eingaben; Beherrschung und Auffälligkeit sind `Wertung` mit Voreinstellung `offen`. (3) Die Zahl der Mitglieder des Landtages ist Parameter. (4) Fristen rechnen mit `Datum.plusMonate`; ein Aufschub bei Wochenenden oder Feiertagen ist nicht modelliert. (5) Art 127 und 127a gelten für die Stadt Wien mit den Ersetzungen des Art 127 Abs 8; sonst gibt es keine Landesunterschiede. (6) Rechnungshofkontrolle über Art 126b ff hinaus (etwa nach einfachen Gesetzen) ist nicht modelliert.

**Mutationstest** (`tools/mutiere.py`, 15. Dezember 2026, nach der Korrekturrunde): 151 Mutanten, 135 gültig, 135 getötet, 0 überlebt, 16 ungültig (Fehler in einer Definition). Satz ohne brechenden Mutanten: `mitteilung_gleichzeitig_grenzen`; der von Hand gebaute Mutant `mitteilung = vorlage` gegen `mitteilung ≠ vorlage` bricht ihn. Definitionen ohne gültigen Mutanten, mit Handmutanten geprüft (jeder bricht mindestens einen Satz): `kettePruefbar` (`stufen.reverse.map`, bricht `kette_lesarten_offen`), `berichtRechtzeitig` (`le` gegen `lt`, bricht `bericht_frist_grenzen`), `mitteilungGleichzeitig` (siehe oben), `mitteilungRechtzeitig` (`le` gegen `lt`) und `stellungnahmeFristEnde` (`plusMonate 3` gegen `plusMonate 4`, bricht `mitteilung_frist_grenzen`). Definitionen ohne Killer: keine.

## Nicht modelliert

* @nicht-modelliert art126b/abs4/satz2: Verweis auf das Geschäftsordnungsgesetz für die nähere Regelung; der Inhalt steht nicht im B-VG
* @nicht-modelliert art126d/abs1/satz2: Befugnis, jederzeit über einzelne Wahrnehmungen zu berichten, ohne Voraussetzung, Frist oder Ausnahme
* @nicht-modelliert art126d/abs2/satz1: Einsetzung eines ständigen Ausschusses im Nationalrat, Organisationsnorm ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert art126d/abs2/satz2: Grundsatz der Verhältniswahl bei der Einsetzung, Verweis auf einen Grundsatz ohne Zahl (die Verhältniswahl der Ausschüsse ist in `ParlamentOrganisation` behandelt)
* @nicht-modelliert art127/abs6/satz2: Befugnis, jederzeit über einzelne Wahrnehmungen an den Landtag zu berichten, ohne Voraussetzung, Frist oder Ausnahme
* @nicht-modelliert art127a/abs7/satz2: Verweis auf die sinngemäße Anwendung der Abs 1 und 3 bis 6; die Rechenregeln stehen in den verwiesenen Absätzen
* @nicht-modelliert art127a/abs9: Verweis auf die sinngemäße Anwendung bei Gemeindeverbänden; wie die Einwohnerzahl eines Gemeindeverbandes zu bestimmen ist, sagt der Text nicht
* @nicht-modelliert art127b/abs4/satz2: Pflicht des Vorsitzenden, das Ergebnis dem satzungsgebenden Organ vorzulegen, Organisationsnorm ohne Frist oder Ausnahme
* @nicht-modelliert art127c/z3/satz2: Anmerkung des RIS zu einer aufgehobenen Ziffer (Z 4), kein Normtext
* @nicht-modelliert art128/t1: Verweis auf das Bundesgesetz für die näheren Bestimmungen über Einrichtung, Tätigkeit und Datenschutz; der Inhalt steht nicht im B-VG

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 126a bis 128 B-VG: Zuständigkeitsstreit vor dem Verfassungsgerichtshof, Unternehmungen ab 50 vH, Gemeinden ab 10 000 Einwohnern, Prüfmaßstab, besondere Akte, Berichtsfrist 31. Dezember, Dreimonatsfrist, Wien, Landesrechnungshof | `schwelle_grenzen`, `pruefbar_ist_kontrollierbar`, `kette_lesarten_offen`, `gemeinde_zugang_grenzen`, `ersuchen_grenzen`, `bericht_frist_grenzen`, `mitteilung_frist_grenzen`, `lvg_ermaechtigung_grenzen`

namespace AustrianLawLean.BVG.RechnungshofPruefung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Meinungsverschiedenheiten über die Zuständigkeit (Art 126a, 127c Z 1) -/

/-- Wer sich an den Verfassungsgerichtshof wenden will (Art 126a Satz 1). -/
inductive Antragsteller where
  /-- Die Bundesregierung. -/
  | bundesregierung
  /-- Eine Landesregierung. -/
  | landesregierung
  /-- Der Rechnungshof. -/
  | rechnungshof
  /-- Der Rechtsträger, dessen Überprüfung strittig ist. -/
  | rechtstraeger
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 126a Satz 1: Entstehen zwischen dem Rechnungshof und einem Rechtsträger Meinungsverschiedenheiten über die
    Auslegung der gesetzlichen Bestimmungen, die die Zuständigkeit des Rechnungshofes regeln, so entscheidet auf
    Antrag der Bundesregierung oder einer Landesregierung oder des Rechnungshofes der Verfassungsgerichtshof. Der
    Antrag ist zulässig (`ja`), wenn ein Antragsberechtigter die Meinungsverschiedenheit geltend macht; der
    Rechtsträger selbst und andere Stellen sind im Text nicht genannt (`offen`, kein Umkehrschluss auf `nein`).
    @key art126a/t1/satz1 -/
def antragZulaessig (a : Antragsteller) (meinungsverschiedenheit : Wertung) : Wertung :=
  match a with
  | .bundesregierung => meinungsverschiedenheit
  | .landesregierung => meinungsverschiedenheit
  | .rechnungshof => meinungsverschiedenheit
  | _ => Wertung.und .offen meinungsverschiedenheit

/-- Beide Seiten und der Offen-Ausgang: Die drei genannten Stellen mit Meinungsverschiedenheit, ohne sie nicht; der
    Rechtsträger bleibt offen, nur eine feststehend fehlende Meinungsverschiedenheit schlägt auch dort durch. -/
theorem antrag_beispiele :
    antragZulaessig .bundesregierung .ja = .ja ∧ antragZulaessig .landesregierung .ja = .ja ∧
    antragZulaessig .rechnungshof .ja = .ja ∧ antragZulaessig .bundesregierung .nein = .nein ∧
    antragZulaessig .bundesregierung .offen = .offen ∧ antragZulaessig .rechtstraeger .ja = .offen ∧
    antragZulaessig .andere .ja = .offen ∧ antragZulaessig .rechtstraeger .nein = .nein := by
  decide

/-- Art 126a Satz 2 (und Art 127c Z 1): Alle Rechtsträger sind verpflichtet, entsprechend der Rechtsanschauung des
    Verfassungsgerichtshofes eine Überprüfung zu ermöglichen. Die Pflicht besteht (`ja`), sobald der Gerichtshof
    entschieden hat; vorher hat sie keinen Inhalt (`offen`).
    @key art126a/t1/satz2 -/
def ueberpruefungZuErmoeglichen (vfghHatEntschieden : Bool) : Wertung :=
  if vfghHatEntschieden then .ja else .offen

/-- Beide Ausgänge. -/
theorem ueberpruefung_ermoeglichen_beispiele :
    ueberpruefungZuErmoeglichen true = .ja ∧ ueberpruefungZuErmoeglichen false = .offen := by
  decide

/-! ## Unternehmungen: 50 vH, Betreiben, Beherrschung, weitere Stufen (Art 126b Abs 2, 127 Abs 3, 127a Abs 3) -/

/-- Eine Unternehmung, deren Prüfbarkeit zu beurteilen ist. -/
structure Beteiligung where
  /-- Beteiligung der Gebietskörperschaft allein oder gemeinsam mit anderen der Zuständigkeit des Rechnungshofes
      unterliegenden Rechtsträgern am Stamm-, Grund- oder Eigenkapital in Basispunkten (100 sind 1 vH). -/
  basispunkte : Nat
  /-- Betreibt die Gebietskörperschaft die Unternehmung allein oder gemeinsam mit anderen solchen Rechtsträgern? -/
  betrieben : Bool
  /-- Tatsächliche Beherrschung durch finanzielle oder sonstige wirtschaftliche oder organisatorische Maßnahmen
      (Art 126b Abs 2 Satz 2); Wertung. -/
  beherrscht : Wertung := .offen
  deriving DecidableEq, Repr

/-- Art 126b Abs 2 Satz 1 und 2 (ebenso Art 127 Abs 3 Satz 1 und 2, Art 127a Abs 3 Satz 1 und 2, die auf Art 126b Abs 2
    verweisen): Der Rechnungshof überprüft die Unternehmungen, an denen die Gebietskörperschaft jedenfalls mit
    mindestens 50 vH (5000 Basispunkte) beteiligt ist oder die sie betreibt, und jene, die sie tatsächlich beherrscht.
    Kleene-Verknüpfung: Beteiligung oder Betreiben genügt auch bei offener Beherrschung; sonst entscheidet die
    Beherrschung.
    @key art126b/abs2/satz1
    @key art126b/abs2/satz2
    @key art127/abs3/satz1
    @key art127/abs3/satz2
    @key art127a/abs3/satz2 -/
def unternehmungPruefbar (u : Beteiligung) : Wertung :=
  Wertung.oder (Wertung.ofBool (decide (5000 ≤ u.basispunkte) || u.betrieben)) u.beherrscht

/-- Grenzfälle beidseitig: genau 50 vH genügen, 49,99 vH nicht; das Betreiben ersetzt die Beteiligung; die
    Beherrschung ersetzt beides; bei offener Beherrschung und zu geringer Beteiligung bleibt es offen. -/
theorem schwelle_grenzen :
    unternehmungPruefbar ⟨5000, false, .nein⟩ = .ja ∧ unternehmungPruefbar ⟨4999, false, .nein⟩ = .nein ∧
    unternehmungPruefbar ⟨0, true, .nein⟩ = .ja ∧ unternehmungPruefbar ⟨1000, false, .ja⟩ = .ja ∧
    unternehmungPruefbar ⟨4999, false, .offen⟩ = .offen ∧ unternehmungPruefbar ⟨5000, false, .offen⟩ = .ja := by
  decide

/-- Die Beteiligung als Unternehmung im Sinn von `Kontrolle.Unternehmung`: Betreiben gilt wie die Schwelle, der
    Rechnungshof ist zuständig. -/
def zuKontrolle (u : Beteiligung) : Kontrolle.Unternehmung :=
  ⟨if u.betrieben then max u.basispunkte 5000 else u.basispunkte, u.beherrscht, true⟩

/-- **Satz:** Die Prüfbarkeit nach Art 126b Abs 2 ist die Kontrollierbarkeit nach Art 52 Abs 2 für eine Unternehmung
    unter der Kontrolle des Rechnungshofes. Die Schwelle steht nur einmal im Modell (`Kontrolle.kontrollierbar`). -/
theorem pruefbar_ist_kontrollierbar (u : Beteiligung) :
    unternehmungPruefbar u = Kontrolle.kontrollierbar (zuKontrolle u) := by
  unfold unternehmungPruefbar Kontrolle.kontrollierbar zuKontrolle
  cases hb : u.betrieben
  · cases u.beherrscht <;> by_cases h : 5000 ≤ u.basispunkte <;>
      simp [h, AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool, AustrianLawLean.Grundlagen.Wertung.Wertung.und,
        AustrianLawLean.Grundlagen.Wertung.Wertung.oder]
  · have h : 5000 ≤ max u.basispunkte 5000 := Nat.le_max_right _ _
    cases u.beherrscht <;>
      simp [h, AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool, AustrianLawLean.Grundlagen.Wertung.Wertung.und,
        AustrianLawLean.Grundlagen.Wertung.Wertung.oder]

/-- Art 126b Abs 2 Satz 3 (ebenso Art 127 Abs 3 Satz 3, Art 127a Abs 3 Satz 3): Die Zuständigkeit erstreckt sich auch
    auf Unternehmungen jeder weiteren Stufe, bei denen die Voraussetzungen vorliegen. Wie bei Art 52 Abs 2 Satz 3 lässt
    der Text offen, ob eine unterbrochene Kette spätere Stufen ausschließt; das Ergebnis steht nur fest, wenn beide
    Lesarten dasselbe ergeben (`Kontrolle.kettePruefen`).
    @key art126b/abs2/satz3
    @key art127/abs3/satz3
    @key art127a/abs3/satz3 -/
def kettePruefbar (stufen : List Beteiligung) : Wertung :=
  Kontrolle.kettePruefen (stufen.map zuKontrolle)

/-- Die Lesarten gehen verschieden aus: Die mittlere Stufe fehlt (40 vH, nicht beherrscht), die letzte erfüllt die
    Voraussetzungen für sich. Dann ist das Ergebnis offen; ohne Lücke ist es `ja`, mit Lücke am Ende `nein`. -/
theorem kette_lesarten_offen :
    kettePruefbar [⟨6000, false, .nein⟩, ⟨4000, false, .nein⟩, ⟨7000, false, .nein⟩] = .offen ∧
    kettePruefbar [⟨6000, false, .nein⟩, ⟨7000, false, .nein⟩] = .ja ∧
    kettePruefbar [⟨6000, false, .nein⟩, ⟨4000, false, .nein⟩] = .nein := by
  decide

/-- Art 127a Abs 1, 3: Gemeinden mit mindestens 10 000 Einwohnern sind unmittelbar zuständig, kleinere nicht. -/
inductive Zugang where
  /-- Unmittelbare Zuständigkeit des Rechnungshofes (Art 127a Abs 1 und 3 bis 6). -/
  | unmittelbar
  /-- Nur auf begründetes Ersuchen der Landesregierung oder auf Beschluss des Landtages (Art 127a Abs 7 und 8). -/
  | nurAufErsuchenOderBeschluss
  deriving DecidableEq, Repr

/-- Art 127a Abs 1 Satz 1: Der Kontrolle unterliegt die Gebarung der Gemeinden mit mindestens 10 000 Einwohnern; für
    Gemeinden mit weniger Einwohnern gibt es nur den Weg über Ersuchen oder Beschluss (Abs 7 und 8).
    @key art127a/abs1/satz1 -/
def gemeindeZugang (einwohner : Nat) : Zugang :=
  if 10000 ≤ einwohner then .unmittelbar else .nurAufErsuchenOderBeschluss

/-- Grenzfälle beidseitig an der Schwelle. -/
theorem gemeinde_zugang_grenzen :
    gemeindeZugang 10000 = .unmittelbar ∧ gemeindeZugang 9999 = .nurAufErsuchenOderBeschluss ∧
    gemeindeZugang 0 = .nurAufErsuchenOderBeschluss ∧ gemeindeZugang 1500000 = .unmittelbar := by
  decide

/-- Art 127a Abs 3 Satz 1: Unternehmungen, an denen eine Gemeinde mit mindestens 10 000 Einwohnern beteiligt ist, sind
    nach den Regeln des Art 126b Abs 2 unmittelbar prüfbar; bei einer kleineren Gemeinde begründet Abs 3 die
    unmittelbare Zuständigkeit nicht, sagt aber auch nichts dagegen: Ersuchen und Beschluss nach Abs 7 und 8 wenden
    Abs 3 sinngemäß an (siehe `ersuchenZulaessig`), und eine Beteiligung anderer Rechtsträger kann die Zuständigkeit
    begründen (Art 126b Abs 2, Art 127 Abs 3); das Ergebnis ist `offen`.
    @key art127a/abs3/satz1 -/
def gemeindeUnternehmungPruefbar (einwohner : Nat) (u : Beteiligung) : Wertung :=
  match gemeindeZugang einwohner with
  | .unmittelbar => unternehmungPruefbar u
  | .nurAufErsuchenOderBeschluss => .offen

/-- Beide Seiten: unter der Einwohnergrenze begründet Abs 3 nichts (`offen`), darüber entscheidet die Beteiligung. -/
theorem gemeinde_unternehmung_grenzen :
    gemeindeUnternehmungPruefbar 10000 ⟨5000, false, .nein⟩ = .ja ∧
    gemeindeUnternehmungPruefbar 10000 ⟨4999, false, .nein⟩ = .nein ∧
    gemeindeUnternehmungPruefbar 9999 ⟨5000, false, .nein⟩ = .offen := by
  decide

/-! ## Gebarung, Stiftungen, Körperschaften (Art 126b Abs 1 und 3, 126c, 127 Abs 1 und 4, 127a Abs 1 und 4) -/

/-- Art 126b Abs 1 und Art 127 Abs 1 Satz 1: Der Rechnungshof hat die Gebarung des Bundes (die gesamte Staatswirtschaft)
    beziehungsweise des Landes (selbständiger Wirkungsbereich) zu überprüfen, ferner die von Stiftungen, Fonds und
    Anstalten, die von Organen der Gebietskörperschaft oder von Personen verwaltet werden, die hiezu von deren
    Organen bestellt sind. Trifft nichts davon zu, sagt der Text nichts (`offen`).
    @key art126b/abs1
    @key art127/abs1/satz1 -/
def gebarungPruefpflicht (kerngebarung verwaltetVonOrganen verwaltetVonBestellten : Bool) : Wertung :=
  if kerngebarung || verwaltetVonOrganen || verwaltetVonBestellten then .ja else .offen

/-- Beide Ausgänge und jeder der drei Gründe einzeln. -/
theorem gebarung_pflicht_beispiele :
    gebarungPruefpflicht true false false = .ja ∧ gebarungPruefpflicht false true false = .ja ∧
    gebarungPruefpflicht false false true = .ja ∧ gebarungPruefpflicht false false false = .offen := by
  decide

/-- Art 127a Abs 1 Satz 1: Der Kontrolle unterliegt die Gebarung der Gemeinden mit mindestens 10 000 Einwohnern sowie die
    Gebarung von Stiftungen, Fonds und Anstalten, die von Organen einer Gemeinde oder von hiezu bestellten Personen
    verwaltet werden. Ab 10 000 Einwohnern gilt die allgemeine Regel `gebarungPruefpflicht`. Bei kleineren Gemeinden
    ist es `offen`: Für die Gebarung der Gemeinde selbst kommt der Weg nach Abs 7 und 8 in Betracht; ob die Grenze
    („mit mindestens 10 000 Einwohnern“) auch für die Stiftungen, Fonds und Anstalten gilt, ist Lesart und wird nicht
    entschieden (Wortlautfrage, siehe Befunde).
    @key art127a/abs1/satz1 -/
def gemeindeGebarungPruefpflicht (einwohner : Nat) (kerngebarung verwaltetVonOrganen verwaltetVonBestellten : Bool) :
    Wertung :=
  match gemeindeZugang einwohner with
  | .unmittelbar => gebarungPruefpflicht kerngebarung verwaltetVonOrganen verwaltetVonBestellten
  | .nurAufErsuchenOderBeschluss => .offen

/-- Beide Seiten der Grenze: darüber die allgemeine Regel, darunter offen (auch für Stiftungen). -/
theorem gemeinde_gebarung_grenzen :
    gemeindeGebarungPruefpflicht 10000 true false false = .ja ∧ gemeindeGebarungPruefpflicht 9999 true false false = .offen ∧
    gemeindeGebarungPruefpflicht 9999 false true false = .offen ∧
    gemeindeGebarungPruefpflicht 10000 false false false = .offen := by
  decide

/-- Art 126b Abs 3, Art 127 Abs 4, Art 127a Abs 4: Der Rechnungshof ist befugt, die Gebarung öffentlich-rechtlicher
    Körperschaften mit Mitteln des Bundes, des Landes beziehungsweise einer Gemeinde mit mindestens 10 000
    Einwohnern zu überprüfen. Mit Mitteln: `ja`; sonst sagt der Text nichts (`offen`). Bei Mitteln einer kleineren
    Gemeinde ebenfalls `offen`: Abs 7 und 8 wenden Abs 4 sinngemäß auf Ersuchen und Beschlüsse an. `einwohner` ist nur bei
    Gemeinden von Belang (`none` bei Bund und Land).
    @key art126b/abs3
    @key art127/abs4
    @key art127a/abs4 -/
def koerperschaftBefugt (einwohner : Option Nat) (mitMitteln : Bool) : Wertung :=
  match einwohner with
  | none => if mitMitteln then .ja else .offen
  | some e => if 10000 ≤ e then (if mitMitteln then .ja else .offen) else .offen

/-- Alle Zweige: Bund und Land nach den Mitteln, Gemeinde zusätzlich nach der Einwohnerschwelle. -/
theorem koerperschaft_grenzen :
    koerperschaftBefugt none true = .ja ∧ koerperschaftBefugt none false = .offen ∧
    koerperschaftBefugt (some 10000) true = .ja ∧ koerperschaftBefugt (some 9999) true = .offen ∧
    koerperschaftBefugt (some 10000) false = .offen := by
  decide

/-- Bereiche der Prüfung. -/
inductive Pruefbereich where
  /-- Bund (Art 126b). -/
  | bund
  /-- Land (Art 127). -/
  | land
  /-- Gemeinde (Art 127a). -/
  | gemeinde
  /-- Gesetzliche berufliche Vertretung (Art 127b). -/
  | berufsvertretung
  /-- Träger der Sozialversicherung (Art 126c). -/
  | sozialversicherung
  deriving DecidableEq, Repr

/-- Wie der Text die Prüfung formuliert. -/
inductive Pruefmodus where
  /-- „hat zu überprüfen“. -/
  | pflicht
  /-- „ist befugt zu überprüfen“. -/
  | befugnis
  /-- „unterliegt der Kontrolle“. -/
  | unterliegt
  deriving DecidableEq, Repr

/-- Art 126b Abs 1, Art 126c, Art 127 Abs 1, Art 127a Abs 1, Art 127b Abs 1: Bei Bund und Land hat der Rechnungshof zu
    überprüfen, die Gemeinden unterliegen der Kontrolle, bei den Berufsvertretungen und den Sozialversicherungsträgern
    ist er befugt.
    @key art126c/t1
    @key art127b/abs1 -/
def pruefmodus : Pruefbereich → Pruefmodus
  | .bund => .pflicht
  | .land => .pflicht
  | .gemeinde => .unterliegt
  | .berufsvertretung => .befugnis
  | .sozialversicherung => .befugnis

/-- Alle Bereiche. -/
theorem pruefmodus_beispiele :
    pruefmodus .bund = .pflicht ∧ pruefmodus .land = .pflicht ∧ pruefmodus .gemeinde = .unterliegt ∧
    pruefmodus .berufsvertretung = .befugnis ∧ pruefmodus .sozialversicherung = .befugnis := by
  decide

/-- Was die Überprüfung umfasst. -/
inductive Pruefmassstab where
  /-- Ziffernmäßige Richtigkeit. -/
  | ziffernmaessigeRichtigkeit
  /-- Übereinstimmung mit den bestehenden Vorschriften. -/
  | uebereinstimmung
  /-- Sparsamkeit. -/
  | sparsamkeit
  /-- Wirtschaftlichkeit. -/
  | wirtschaftlichkeit
  /-- Zweckmäßigkeit. -/
  | zweckmaessigkeit
  deriving DecidableEq, Repr

/-- Art 126b Abs 5, Art 127 Abs 1 Satz 2, Art 127a Abs 1 Satz 2, Art 127b Abs 3: Die Überprüfung erstreckt sich bei Bund,
    Land und Gemeinde auf alle fünf Maßstäbe, bei den Berufsvertretungen auf die ersten vier (die Zweckmäßigkeit
    nennt Art 127b Abs 3 nicht: `offen`, kein Ausschluss). Art 126c nennt keinen Maßstab (`offen`).
    @key art126b/abs5
    @key art127/abs1/satz2
    @key art127a/abs1/satz2
    @key art127b/abs3 -/
def massstab : Pruefbereich → Pruefmassstab → Wertung
  | .sozialversicherung, _ => .offen
  | .berufsvertretung, .zweckmaessigkeit => .offen
  | _, _ => .ja

/-- Beide Seiten: alle fünf Maßstäbe bei Bund, die Zweckmäßigkeit fehlt bei den Berufsvertretungen. -/
theorem massstab_beispiele :
    massstab .bund .zweckmaessigkeit = .ja ∧ massstab .land .sparsamkeit = .ja ∧
    massstab .gemeinde .wirtschaftlichkeit = .ja ∧ massstab .berufsvertretung .ziffernmaessigeRichtigkeit = .ja ∧
    massstab .berufsvertretung .uebereinstimmung = .ja ∧ massstab .berufsvertretung .sparsamkeit = .ja ∧
    massstab .berufsvertretung .wirtschaftlichkeit = .ja ∧ massstab .berufsvertretung .zweckmaessigkeit = .offen ∧
    massstab .sozialversicherung .sparsamkeit = .offen := by
  decide

/-- Beschlüsse, die die Überprüfung ausnehmen kann. -/
inductive Beschlussart where
  /-- Die für die Gebarung maßgebenden Beschlüsse der verfassungsmäßig zuständigen Vertretungskörper (Art 127 Abs 1
      Satz 2). -/
  | vertretungskoerper
  /-- Beschlüsse zur Wahrnehmung der Aufgaben als Interessenvertretung (Art 127b Abs 3). -/
  | interessenvertretung
  /-- Andere Beschlüsse. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 127 Abs 1 Satz 2 und Art 127b Abs 3: Die Überprüfung umfasst nicht die maßgebenden Beschlüsse der
    Vertretungskörper des Landes und nicht die Beschlüsse der Berufsvertretungen in Wahrnehmung der Aufgaben als
    Interessenvertretung (`nein`); bei Bund und Gemeinde schweigt der Text (`offen`).
    @key art127/abs1/satz2
    @key art127b/abs3 -/
def beschlussPruefbar : Pruefbereich → Beschlussart → Wertung
  | .land, .vertretungskoerper => .nein
  | .berufsvertretung, .interessenvertretung => .nein
  | _, _ => .offen

/-- Beide Seiten: die zwei Ausnahmen sind `nein`, derselbe Beschluss bei Bund und Gemeinde bleibt offen. -/
theorem beschluesse_ausgenommen :
    beschlussPruefbar .land .vertretungskoerper = .nein ∧ beschlussPruefbar .berufsvertretung .interessenvertretung = .nein ∧
    beschlussPruefbar .bund .vertretungskoerper = .offen ∧ beschlussPruefbar .gemeinde .vertretungskoerper = .offen ∧
    beschlussPruefbar .land .interessenvertretung = .offen ∧ beschlussPruefbar .land .andere = .offen := by
  decide

/-! ## Besondere Akte der Gebarungsüberprüfung (Art 126b Abs 4, 127 Abs 7) -/

/-- Art 126b Abs 4 Satz 1 und 3: Der Rechnungshof hat auf Beschluss des Nationalrates oder auf Verlangen von Mitgliedern
    des Nationalrates besondere Akte durchzuführen, ebenso auf begründetes Ersuchen der Bundesregierung oder eines
    Bundesministers. Beschluss oder Ersuchen: `ja`; kein Verlangen, kein Beschluss, kein Ersuchen: `nein`; ein Verlangen
    von Mitgliedern allein: `offen`, denn die nötige Zahl regelt das Geschäftsordnungsgesetz (Satz 2).
    @key art126b/abs4/satz1
    @key art126b/abs4/satz3 -/
def besondererAktBund (beschlussNationalrat : Bool) (verlangendeMitglieder : Nat) (begruendetesErsuchen : Bool) :
    Wertung :=
  if beschlussNationalrat || begruendetesErsuchen then .ja
  else if verlangendeMitglieder = 0 then .nein
  else .offen

/-- Alle drei Ausgänge. -/
theorem besonderer_akt_bund_beispiele :
    besondererAktBund true 0 false = .ja ∧ besondererAktBund false 0 true = .ja ∧
    besondererAktBund false 0 false = .nein ∧ besondererAktBund false 1 false = .offen ∧
    besondererAktBund false 183 false = .offen := by
  decide

/-- Art 127 Abs 7 Satz 1: Die Zahl der Mitglieder des Landtages, deren Verlangen genügt, bestimmt die
    Landesverfassung; sie darf ein Drittel nicht übersteigen (`3 * anzahl ≤ mitglieder`). -/
def verlangenAnzahlZulaessig (mitglieder anzahl : Nat) : Bool := decide (3 * anzahl ≤ mitglieder)

/-- Grenzfälle bei 36 Mitgliedern: 12 (genau ein Drittel) zulässig, 13 nicht; bei 37 Mitgliedern 12 zulässig und 13
    nicht (ein Drittel ist 12,33). -/
theorem verlangen_anzahl_grenzen :
    verlangenAnzahlZulaessig 36 12 = true ∧ verlangenAnzahlZulaessig 36 13 = false ∧
    verlangenAnzahlZulaessig 37 12 = true ∧ verlangenAnzahlZulaessig 37 13 = false := by
  decide

/-- Art 127 Abs 7 Satz 1 und 3: Der Rechnungshof hat auf Beschluss des Landtages oder auf Verlangen der durch
    Landesverfassungsgesetz bestimmten Anzahl von Mitgliedern (`festgelegteAnzahl`, die ein Drittel nicht übersteigen
    darf) besondere Akte durchzuführen, ebenso auf begründetes Ersuchen der Landesregierung. Ist keine Anzahl festgelegt
    (`0`) und liegt kein Beschluss oder Ersuchen vor, ist es `offen` (die Landesverfassung ist nicht modelliert);
    sonst entscheidet die Zahl der Verlangenden.
    @key art127/abs7/satz1
    @key art127/abs7/satz3 -/
def besondererAktLand (beschlussLandtag : Bool) (verlangendeMitglieder festgelegteAnzahl : Nat)
    (begruendetesErsuchenLandesregierung : Bool) : Wertung :=
  if beschlussLandtag || begruendetesErsuchenLandesregierung then .ja
  else if festgelegteAnzahl = 0 then .offen
  else if festgelegteAnzahl ≤ verlangendeMitglieder then .ja
  else .nein

/-- Grenzfälle beidseitig an der festgelegten Anzahl (zwölf): zwölf Verlangende genügen, elf nicht. -/
theorem besonderer_akt_land_grenzen :
    besondererAktLand false 12 12 false = .ja ∧ besondererAktLand false 11 12 false = .nein ∧
    besondererAktLand true 0 12 false = .ja ∧ besondererAktLand false 0 12 true = .ja ∧
    besondererAktLand false 12 0 false = .offen := by
  decide

/-- Art 127 Abs 7 Satz 2: Solange der Rechnungshof auf Grund eines solchen Antrages dem Landtag noch keinen Bericht
    erstattet hat, darf ein weiterer derartiger Antrag nicht gestellt werden.
    @key art127/abs7/satz2 -/
def weitererAntragZulaessig (frueherAntragOhneBericht : Bool) : Bool := !frueherAntragOhneBericht

/-- Beide Seiten. -/
theorem weiterer_antrag_grenzen :
    weitererAntragZulaessig false = true ∧ weitererAntragZulaessig true = false := by
  decide

/-! ## Gemeinden unter 10 000 Einwohnern: Ersuchen und Beschluss (Art 127a Abs 7 und 8) -/

/-- Art 127a Abs 7 Satz 1, 3 und 4 sowie Abs 8 Satz 1, 3 und 4: Auf begründetes Ersuchen der Landesregierung
    (Abs 7) beziehungsweise auf Beschluss des Landtages (Abs 8) hat der Rechnungshof die Gebarung bestimmter Gemeinden
    mit weniger als 10 000 Einwohnern zu überprüfen; in jedem Jahr dürfen nur zwei solche Ersuchen (Anträge) gestellt
    werden, und nur hinsichtlich Gemeinden mit auffälliger Entwicklung bei Schulden oder Haftungen. Bei mindestens
    10 000 Einwohnern ist der Weg nicht eröffnet (`nein`), ebenso bei schon zwei Ersuchen im Jahr; sonst entscheidet
    die Wertung der Auffälligkeit. `bereitsImJahr` zählt, was für den jeweiligen Weg schon gestellt wurde.
    @key art127a/abs7/satz1
    @key art127a/abs7/satz3
    @key art127a/abs7/satz4
    @key art127a/abs8/satz1
    @key art127a/abs8/satz3
    @key art127a/abs8/satz4 -/
def ersuchenZulaessig (einwohner bereitsImJahr : Nat) (auffaelligeEntwicklung : Wertung) : Wertung :=
  if 10000 ≤ einwohner then .nein
  else if 2 ≤ bereitsImJahr then .nein
  else auffaelligeEntwicklung

/-- Grenzfälle beidseitig: 9 999 Einwohner ja, 10 000 nein; ein Ersuchen im Jahr schon, zwei nicht mehr; die
    Auffälligkeit entscheidet, die offene bleibt offen. -/
theorem ersuchen_grenzen :
    ersuchenZulaessig 9999 0 .ja = .ja ∧ ersuchenZulaessig 10000 0 .ja = .nein ∧
    ersuchenZulaessig 9999 1 .ja = .ja ∧ ersuchenZulaessig 9999 2 .ja = .nein ∧
    ersuchenZulaessig 9999 0 .nein = .nein ∧ ersuchenZulaessig 9999 0 .offen = .offen := by
  decide

/-! ## Mitteilungen, Berichte und Fristen (Art 126d, 127 Abs 5 und 6, 127a Abs 5 und 6, 127b Abs 4) -/

/-- Stellen, an die der Rechnungshof berichtet oder mitteilt oder die ihm etwas übermitteln müssen. -/
inductive Stelle where
  /-- Der Bundeskanzler. -/
  | bundeskanzler
  /-- Die Bundesregierung. -/
  | bundesregierung
  /-- Die Landesregierung. -/
  | landesregierung
  /-- Der Landtag. -/
  | landtag
  /-- Der Gemeinderat. -/
  | gemeinderat
  /-- Der Bürgermeister. -/
  | buergermeister
  /-- Der Stadtsenat (Wien). -/
  | stadtsenat
  /-- Der Vorsitzende des satzungsgebenden Organs der beruflichen Vertretung. -/
  | vorsitzenderVertretungskoerper
  /-- Die zur obersten Aufsicht über die berufliche Vertretung zuständige Behörde. -/
  | aufsichtsbehoerde
  /-- Die gesetzliche berufliche Vertretung. -/
  | berufsvertretung
  deriving DecidableEq, Repr

/-- Vertretungskörper, dem ein Bericht vorgelegt wird. -/
inductive Berichtsadressat where
  /-- Der Nationalrat (Art 126d Abs 1). -/
  | nationalrat
  /-- Der Landtag (Art 127 Abs 6). -/
  | landtag
  /-- Der Gemeinderat (Art 127a Abs 6). -/
  | gemeinderat
  deriving DecidableEq, Repr

/-- Art 126d Abs 1 Satz 3, Art 127 Abs 6 Satz 3, Art 127a Abs 6 Satz 2 und Abs 8 Satz 2: Wem der Rechnungshof den
    Bericht gleichzeitig mit der Vorlage mitzuteilen hat: beim Nationalrat dem Bundeskanzler, beim Landtag der
    Landesregierung und der Bundesregierung, beim Gemeinderat ebenfalls Landes- und Bundesregierung, bei einer
    Überprüfung auf Beschluss des Landtages (Art 127a Abs 8) zusätzlich dem Landtag.
    @key art126d/abs1/satz3
    @key art127/abs6/satz3
    @key art127a/abs6/satz2
    @key art127a/abs8/satz2 -/
def gleichzeitigZuInformieren (a : Berichtsadressat) (aufBeschlussLandtag : Bool) : List Stelle :=
  match a with
  | .nationalrat => [.bundeskanzler]
  | .landtag => [.landesregierung, .bundesregierung]
  | .gemeinderat =>
    if aufBeschlussLandtag then [.landesregierung, .bundesregierung, .landtag]
    else [.landesregierung, .bundesregierung]

/-- Alle Zweige. -/
theorem informieren_beispiele :
    gleichzeitigZuInformieren .nationalrat false = [.bundeskanzler] ∧
    gleichzeitigZuInformieren .landtag false = [.landesregierung, .bundesregierung] ∧
    gleichzeitigZuInformieren .gemeinderat false = [.landesregierung, .bundesregierung] ∧
    gleichzeitigZuInformieren .gemeinderat true = [.landesregierung, .bundesregierung, .landtag] := by
  decide

/-- Der letzte Tag der Berichtsfrist des Jahres `jahr`: 31. Dezember. -/
def berichtsstichtag (jahr : Nat) : Datum := ⟨jahr, 12, 31⟩

/-- Der Stichtag ist für jedes Jahr ein gültiger Kalendertag. -/
theorem berichtsstichtag_gueltig (jahr : Nat) : (berichtsstichtag jahr).gueltig = true := by
  simp [berichtsstichtag, Datum.gueltig, Datum.tageImMonat]

/-- Art 126d Abs 1 Satz 1, Art 127 Abs 6 Satz 1, Art 127a Abs 6 Satz 1: Der Rechnungshof erstattet über seine
    Tätigkeit im vorausgegangenen Jahr spätestens bis 31. Dezember jeden Jahres Bericht (an den Nationalrat, den Landtag
    beziehungsweise den Gemeinderat). Rechtzeitig ist die Vorlage bis einschließlich 31. Dezember des Jahres `jahr`.
    @key art126d/abs1/satz1
    @key art127/abs6/satz1
    @key art127a/abs6/satz1 -/
def berichtRechtzeitig (jahr : Nat) (vorlage : Datum) : Bool := vorlage.le (berichtsstichtag jahr)

/-- Grenzfälle beidseitig: am 31. Dezember rechtzeitig, am 1. Jänner des Folgejahres nicht. -/
theorem bericht_frist_grenzen :
    berichtRechtzeitig 2026 ⟨2026, 12, 31⟩ = true ∧ berichtRechtzeitig 2026 ⟨2026, 12, 30⟩ = true ∧
    berichtRechtzeitig 2026 ⟨2027, 1, 1⟩ = false := by
  decide +kernel

/-- Die Mitteilung gleichzeitig mit der Vorlage: am selben Tag (die Uhrzeit kennt das Modell nicht). -/
def mitteilungGleichzeitig (vorlage mitteilung : Datum) : Bool := decide (mitteilung = vorlage)

/-- Beide Seiten: derselbe Tag ja, ein Tag früher oder später nicht. -/
theorem mitteilung_gleichzeitig_grenzen :
    mitteilungGleichzeitig ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = true ∧
    mitteilungGleichzeitig ⟨2026, 12, 31⟩ ⟨2026, 12, 30⟩ = false ∧
    mitteilungGleichzeitig ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = false := by
  decide

/-- Art 126d Abs 1 Satz 4, Art 127 Abs 6 Satz 4, Art 127a Abs 6 Satz 3, Art 127b Abs 4 Satz 4: Die Berichte sind nach
    der Vorlage zu veröffentlichen. Liegt die Veröffentlichung nach der Vorlage, `ja`; vor der Vorlage `nein`; am
    selben Tag sagt der Text nichts (`offen`).
    @key art126d/abs1/satz4
    @key art127/abs6/satz4
    @key art127a/abs6/satz3
    @key art127b/abs4/satz4 -/
def veroeffentlichungNachVorlage (vorlage veroeffentlichung : Datum) : Wertung :=
  if vorlage.lt veroeffentlichung then .ja else if vorlage = veroeffentlichung then .offen else .nein

/-- Alle drei Ausgänge. -/
theorem veroeffentlichung_beispiele :
    veroeffentlichungNachVorlage ⟨2026, 12, 31⟩ ⟨2027, 1, 2⟩ = .ja ∧
    veroeffentlichungNachVorlage ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = .offen ∧
    veroeffentlichungNachVorlage ⟨2026, 12, 31⟩ ⟨2026, 12, 30⟩ = .nein := by
  decide +kernel

/-- Art 127 Abs 5 Satz 2, Art 127a Abs 5 Satz 2: Die Landesregierung (der Bürgermeister) hat zum Prüfungsergebnis
    Stellung zu nehmen und die auf Grund des Prüfungsergebnisses getroffenen Maßnahmen innerhalb von drei Monaten dem
    Rechnungshof mitzuteilen. Das Fristende ist der gleichnamige Tag drei Monate nach der Bekanntgabe (`Datum.plusMonate`).
    @key art127/abs5/satz2
    @key art127a/abs5/satz2 -/
def stellungnahmeFristEnde (bekanntgabe : Datum) : Datum := bekanntgabe.plusMonate 3

/-- Die Mitteilung ist rechtzeitig, wenn sie spätestens am Fristende eingeht. -/
def mitteilungRechtzeitig (bekanntgabe mitteilung : Datum) : Bool :=
  mitteilung.le (stellungnahmeFristEnde bekanntgabe)

/-- Grenzfälle beidseitig: am Fristende rechtzeitig, einen Tag später nicht; bei Bekanntgabe am 30. November endet die
    Frist am letzten Tag des Februars (Klemmregel). -/
theorem mitteilung_frist_grenzen :
    mitteilungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 6, 15⟩ = true ∧ mitteilungRechtzeitig ⟨2026, 3, 15⟩ ⟨2026, 6, 16⟩ = false ∧
    stellungnahmeFristEnde ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ ∧
    mitteilungRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = true ∧ mitteilungRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = false := by
  decide +kernel

/-- Art 127 Abs 5 Satz 1, Art 127a Abs 5 Satz 1 und 3, Art 127b Abs 4 Satz 1 und 3: Wem der Rechnungshof das Ergebnis
    seiner Überprüfung bekannt gibt: beim Land der Landesregierung, bei der Gemeinde dem Bürgermeister und (mit einer
    allfälligen Äußerung) der Landesregierung und der Bundesregierung, bei den Berufsvertretungen dem Vorsitzenden des
    satzungsgebenden Organs und gleichzeitig der Aufsichtsbehörde. Für Bund und Sozialversicherung nennt der Text
    keinen Empfänger (`none`).
    @key art127/abs5/satz1
    @key art127a/abs5/satz1
    @key art127a/abs5/satz3
    @key art127b/abs4/satz1
    @key art127b/abs4/satz3 -/
def ergebnisEmpfaenger : Pruefbereich → Option (List Stelle)
  | .land => some [.landesregierung]
  | .gemeinde => some [.buergermeister, .landesregierung, .bundesregierung]
  | .berufsvertretung => some [.vorsitzenderVertretungskoerper, .aufsichtsbehoerde]
  | .bund => none
  | .sozialversicherung => none

/-- Alle Bereiche. -/
theorem ergebnis_empfaenger_beispiele :
    ergebnisEmpfaenger .land = some [.landesregierung] ∧
    ergebnisEmpfaenger .gemeinde = some [.buergermeister, .landesregierung, .bundesregierung] ∧
    ergebnisEmpfaenger .berufsvertretung = some [.vorsitzenderVertretungskoerper, .aufsichtsbehoerde] ∧
    ergebnisEmpfaenger .bund = none ∧ ergebnisEmpfaenger .sozialversicherung = none := by
  decide

/-- Art 127 Abs 2, Art 127a Abs 2, Art 127b Abs 2: Wer dem Rechnungshof alljährlich Voranschläge und
    Rechnungsabschlüsse zu übermitteln hat: beim Land die Landesregierungen, bei der Gemeinde die Bürgermeister (und
    gleichzeitig der Landesregierung), bei den Berufsvertretungen diese selbst. Für Bund und Sozialversicherung nennt
    der Text niemanden (`none`).
    @key art127/abs2
    @key art127a/abs2
    @key art127b/abs2 -/
def uebermittlungspflichtig : Pruefbereich → Option Stelle
  | .land => some .landesregierung
  | .gemeinde => some .buergermeister
  | .berufsvertretung => some .berufsvertretung
  | .bund => none
  | .sozialversicherung => none

/-- Alle Bereiche. -/
theorem uebermittlung_beispiele :
    uebermittlungspflichtig .land = some .landesregierung ∧ uebermittlungspflichtig .gemeinde = some .buergermeister ∧
    uebermittlungspflichtig .berufsvertretung = some .berufsvertretung ∧ uebermittlungspflichtig .bund = none ∧
    uebermittlungspflichtig .sozialversicherung = none := by
  decide

/-- Art 127 Abs 8: Die Bestimmungen des Artikels gelten auch für die Gebarung der Stadt Wien, wobei an die Stelle des
    Landtages der Gemeinderat und an die Stelle der Landesregierung der Stadtsenat tritt.
    @key art127/abs8 -/
def fuerWien : Stelle → Stelle
  | .landtag => .gemeinderat
  | .landesregierung => .stadtsenat
  | s => s

/-- Beide Ersetzungen, alle anderen Stellen bleiben. -/
theorem wien_ersetzt :
    fuerWien .landtag = .gemeinderat ∧ fuerWien .landesregierung = .stadtsenat ∧
    fuerWien .bundesregierung = .bundesregierung ∧ fuerWien .buergermeister = .buergermeister := by
  decide

/-! ## Landesrechnungshof (Art 127c) -/

/-- Die Regelungen des Art 127c. -/
inductive LrhRegelung where
  /-- Z 1: eine dem Art 126a erster Satz entsprechende Bestimmung. -/
  | z1
  /-- Z 2: dem Art 127a Abs 1 bis 6 entsprechende Bestimmungen betreffend Gemeinden mit weniger als 10 000 Einwohnern. -/
  | z2
  /-- Z 3: dem Art 127a Abs 7 und 8 entsprechende Bestimmungen betreffend Gemeinden mit mindestens 10 000 Einwohnern. -/
  | z3
  deriving DecidableEq, Repr

/-- Art 127c: Ist in einem Land ein Landesrechnungshof eingerichtet, können durch Landesverfassungsgesetz die Regelungen
    der Z 1 bis 3 getroffen werden; Z 2 betrifft Gemeinden unter, Z 3 Gemeinden ab 10 000 Einwohnern. `ja`: Art 127c
    ermächtigt dazu; `nein`: diese Ziffer ermächtigt nicht (ohne Landesrechnungshof, oder die Gemeinde liegt auf der
    anderen Seite der Grenze); andere Ermächtigungsgrundlagen sind nicht geprüft.
    @key art127c/t1/satz1
    @key art127c/z1
    @key art127c/z2
    @key art127c/z3/satz1 -/
def lvgErmaechtigt (landesrechnungshofEingerichtet : Bool) (r : LrhRegelung) (einwohner : Nat) : Wertung :=
  if landesrechnungshofEingerichtet then
    match r with
    | .z1 => .ja
    | .z2 => if einwohner < 10000 then .ja else .nein
    | .z3 => if 10000 ≤ einwohner then .ja else .nein
  else .nein

/-- Grenzfälle beidseitig: Z 2 gilt bis 9 999, Z 3 ab 10 000 Einwohnern; ohne Landesrechnungshof nichts. -/
theorem lvg_ermaechtigung_grenzen :
    lvgErmaechtigt true .z1 5000 = .ja ∧ lvgErmaechtigt true .z2 9999 = .ja ∧ lvgErmaechtigt true .z2 10000 = .nein ∧
    lvgErmaechtigt true .z3 10000 = .ja ∧ lvgErmaechtigt true .z3 9999 = .nein ∧
    lvgErmaechtigt false .z1 5000 = .nein ∧ lvgErmaechtigt false .z2 5000 = .nein ∧ lvgErmaechtigt false .z3 20000 = .nein := by
  decide

end AustrianLawLean.BVG.RechnungshofPruefung
