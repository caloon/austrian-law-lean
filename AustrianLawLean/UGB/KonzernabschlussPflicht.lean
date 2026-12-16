import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.OGAufloesung
import AustrianLawLean.UGB.JahresabschlussGliederung

/-!
# Pflicht zum Konzernabschluss, befreiende Konzernabschlüsse, Größenbefreiung und Einbeziehung (§§ 244 bis 249 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 244 (`NOR40275564`), § 245 (`NOR40275565`), § 245a (`NOR40275566`), § 246 (`NOR40167681`), § 247 (`NOR40061607`), § 249 (`NOR40167682`).

Zitate:
* **§ 244 UGB:**
  * § 244 Abs 1 Satz 1: „Stehen Unternehmen unter der einheitlichen Leitung einer Kapitalgesellschaft (Mutterunternehmen) mit Sitz im Inland, so haben die gesetzlichen Vertreter des Mutterunternehmens einen Konzernabschluss, einen Konzernlagebericht sowie gegebenenfalls einen konsolidierten Corporate Governance-Bericht aufzustellen sowie dem Aufsichtsrat und der Hauptversammlung (Generalversammlung) des Mutterunternehmens innerhalb der für die Vorlage des Jahresabschlusses geltenden Fristen vorzulegen.“
  * § 244 Abs 1 Satz 2: „§ 222 Abs. 1 zweiter und dritter Satz sind anzuwenden; die Unterlagen sind der Haupt- oder Generalversammlung zusammen mit dem Jahresabschluss des Mutterunternehmens vorzulegen.“
  * § 244 Abs 1 Satz 3: „Soweit in den folgenden Bestimmungen der Konzernlagebericht erwähnt wird, erfasst dieser Begriff gegebenenfalls auch den konsolidierten Corporate Governance-Bericht.“
  * § 244 Abs 2 Satz 1: „Eine Kapitalgesellschaft mit Sitz im Inland ist stets zur Aufstellung eines Konzernabschlusses und eines Konzernlageberichtes verpflichtet (Mutterunternehmen), wenn ihr bei einem Unternehmen (Tochterunternehmen)“
  * § 244 Abs 2 Z 1: „die Mehrheit der Stimmrechte der Gesellschafter zusteht,“
  * § 244 Abs 2 Z 2: „das Recht zusteht, die Mehrheit der Mitglieder des Verwaltungs-, Leitungs- oder Aufsichtsorgans zu bestellen oder abzuberufen, und sie gleichzeitig Gesellschafter ist oder“
  * § 244 Abs 2 Z 3: „das Recht zusteht, einen beherrschenden Einfluß auszuüben, oder“
  * § 244 Abs 2 Z 4: „auf Grund eines Vertrages mit einem oder mehreren Gesellschaftern des Tochterunternehmens das Recht zur Entscheidung zusteht, wie Stimmrechte der Gesellschafter, soweit sie mit ihren eigenen Stimmrechten zur Erreichung der Mehrheit aller Stimmen erforderlich sind, bei Bestellung oder Abberufung der Mehrheit der Mitglieder des Leitungs- oder eines Aufsichtsorgans auszuüben sind.“
  * § 244 Abs 3: „Eine Personengesellschaft im Sinn des § 189 Abs. 1 Z 2 unterliegt hinsichtlich der in den §§ 244 bis 267b geregelten Tatbestände den der Rechtsform ihres unbeschränkt haftenden Gesellschafters entsprechenden Rechtsvorschriften; ist dieser keine Kapitalgesellschaft, so gelten die Vorschriften für Gesellschaften mit beschränkter Haftung.“
  * § 244 Abs 4 Satz 1: „Als Rechte, die einem Mutterunternehmen zustehen, gelten auch die Rechte eines anderen Tochterunternehmens oder von Personen, die für Rechnung des Mutterunternehmens oder eines anderen Tochterunternehmens handeln.“
  * § 244 Abs 4 Satz 2: „Abzuziehen sind die Rechte, die mit Anteilen verbunden sind, die“
  * § 244 Abs 4 Z 1: „vom Mutterunternehmen oder einem Tochterunternehmen für Rechnung einer anderen Person gehalten werden oder“
  * § 244 Abs 4 Z 2: „als Sicherheit gehalten werden, sofern diese Rechte nach Weisung des Sicherungsgebers oder, wenn ein Kreditinstitut die Anteile als Sicherheit für eine Kreditgewährung hält, im Interesse des Sicherungsgebers ausgeübt werden.“
  * § 244 Abs 5 Satz 1: „Bei Ermittlung der Mehrheit der Stimmrechte sind von der Zahl aller Stimmrechte die Stimmrechte aus eigenen Anteilen abzuziehen, die dem Tochterunternehmen selbst, einem seiner Tochterunternehmen oder einer anderen Person für Rechnung dieser Unternehmen gehören.“
  * § 244 Abs 7 Satz 1: „Bei Meinungsverschiedenheiten über das Vorliegen einer Verpflichtung zur Aufstellung des Konzernabschlusses, des Konzernlageberichts und des konsolidierten Berichts über Zahlungen an staatliche Stellen entscheidet der für den Sitz des Unternehmens zuständige, zur Ausübung der Gerichtsbarkeit in Handelssachen berufene Gerichtshof erster Instanz im Verfahren außer Streitsachen.“
  * § 244 Abs 7 Satz 2: „Vom Mutter- als auch vom Tochterunternehmen sind antragsberechtigt: jedes Vorstands- und Aufsichtsratsmitglied, der Abschlußprüfer und eine Minderheit, deren Anteile den zwanzigsten Teil des Nennkapitals oder den anteiligen Betrag von 700 000 Euro erreichen.“
  * § 244 Abs 7 Satz 3: „Diese Regelung gilt sinngemäß für Personengesellschaften im Sinn des § 189 Abs. 1 Z 2.“
* **§ 245 UGB:**
  * § 245 Abs 1 Satz 1: „Ein Mutterunternehmen (§ 189a Z 6), das österreichischem Recht unterliegt, braucht bei Erfüllung der Voraussetzungen des Abs. 2 keinen Teilkonzernabschluss samt Konzernlagebericht aufzustellen (befreites Unternehmen), wenn es in den Konzernabschluss eines übergeordneten Mutterunternehmens (befreiender Konzernabschluss) einbezogen ist und“
  * § 245 Abs 1 Z 1 Satz 1: „das übergeordnete Mutterunternehmen dem Recht eines Mitgliedstaats der Europäischen Union oder eines Vertragsstaats des Abkommens über den Europäischen Wirtschaftsraum unterliegt und entweder“
  * § 245 Abs 1 Z 1 lit a: „sämtliche Anteile am befreiten Unternehmen besitzt oder“
  * § 245 Abs 1 Z 1 lit b: „mindestens 90% der Anteile am befreiten Unternehmen besitzt und die anderen Anteilsinhaber der Befreiung zugestimmt haben oder“
  * § 245 Abs 1 Z 1 lit c: „weder der Aufsichtsrat noch eine qualifizierte Minderheit, deren Anteile 10% des Nennkapitals oder den anteiligen Betrag von 1 400 000 Euro erreichen, spätestens sechs Monate vor dem Ablauf des Konzerngeschäftsjahrs die Aufstellung des Teilkonzernabschlusses verlangen oder“
  * § 245 Abs 1 Z 2: „das übergeordnete Mutterunternehmen nicht dem Recht eines Mitgliedstaats der Europäischen Union oder eines Vertragsstaats des Abkommens über den Europäischen Wirtschaftsraum unterliegt und weder der Aufsichtsrat noch eine qualifizierte Minderheit, deren Anteile 5% des Nennkapitals oder den anteiligen Betrag von 700 000 Euro erreichen, spätestens sechs Monate vor dem Ablauf des Konzerngeschäftsjahres die Aufstellung des Teilkonzernabschlusses verlangen.“
  * § 245 Abs 2 Satz 1: „Der Konzernabschluss und der Konzernlagebericht des übergeordneten Mutterunternehmens haben nur befreiende Wirkung nach Abs. 1, wenn alle nachstehenden Voraussetzungen erfüllt sind:“
  * § 245 Abs 2 Z 1: „das befreite Unternehmen sowie alle seine Tochterunternehmen sind unbeschadet des § 249 in den befreienden Konzernabschluss einbezogen;“
  * § 245 Abs 2 Z 2: „Konzernabschluss und Konzernlagebericht wurden nach dem für das übergeordnete Mutterunternehmen maßgeblichen Recht im Einklang mit der Bilanz-Richtlinie, ausgenommen die in Art. 29a festgelegten Anforderungen, oder nach den gemäß der Verordnung (EG) Nr. 1606/2002 angenommenen internationalen Rechnungslegungsstandards aufgestellt; im Fall des Abs. 1 Z 2 reicht es aus, wenn Konzernabschluss und Konzernlagebericht den nach der Bilanz-Richtlinie, ausgenommen den in Art. 29a festgelegten Anforderungen, erstellten Unterlagen oder internationalen Rechnungslegungsstandards, die gemäß der Verordnung (EG) Nr. 1569/2007 der Kommission über die Einrichtung eines Mechanismus zur Festlegung der Gleichwertigkeit der von Drittstaatemittenten angewandten Rechnungslegungsgrundsätze gemäß den Richtlinien 2003/71/EG und 2004/109/EG, ABl. Nr. L 340 vom 22.12.2007 S. 66, festgelegt wurden, gleichwertig sind;“
  * § 245 Abs 2 Z 3: „der befreiende Konzernabschluss eines übergeordneten Mutterunternehmens nach Abs. 1 Z 2 wurde von einem nach dem anzuwendenden Recht zugelassenen Abschlussprüfer geprüft;“
  * § 245 Abs 2 Z 4: „der Anhang des Jahresabschlusses des befreiten Unternehmens enthält Angaben über den Namen und den Sitz des übergeordneten Mutterunternehmens, das den befreienden Konzernabschluss aufstellt, sowie einen Hinweis auf die Befreiung von der Verpflichtung, einen Konzernabschluss und einen Konzernlagebericht aufzustellen;“
  * § 245 Abs 2 Z 5: „der befreiende Konzernabschluss und der Konzernlagebericht des übergeordneten Mutterunternehmens werden unverzüglich in deutscher Sprache oder in einer in internationalen Finanzkreisen gebräuchlichen Sprache beim Firmenbuchgericht offengelegt (§ 280 Abs. 2) und dem Aufsichtsrat sowie der nächsten ordentlichen Hauptversammlung (Generalversammlung) vorgelegt.“
  * § 245 Abs 3: „Die Befreiung nach Abs. 1 darf nicht in Anspruch genommen werden, wenn das befreite Unternehmen eine Gesellschaft im Sinn des § 189a Z 1 lit. a ist.“
* **§ 245a UGB:**
  * § 245a Abs 1: „Ein Mutterunternehmen, das nach Art. 4 der Verordnung (EG) Nr. 1606/2002 betreffend die Anwendung internationaler Rechnungslegungsstandards dazu verpflichtet ist, den Konzernabschluss nach den internationalen Rechnungslegungsstandards aufzustellen, die nach Art. 3 der Verordnung übernommen wurden, hat dabei § 193 Abs. 4 zweiter Halbsatz und § 194 sowie von den Vorschriften des zweiten bis neunten Titels § 247 Abs. 3, § 265 Abs. 2 bis 4, § 267, § 267a und § 267b anzuwenden; der Konzernanhang ist außerdem um die Angaben nach § 237 Abs. 1 Z 6 in Verbindung mit § 266 Z 4, § 237 Abs. 1 Z 3 und § 239 Abs. 1 Z 4 in Verbindung mit § 266 Z 2 sowie § 238 Abs. 1 Z 10 und Z 18 zu ergänzen.“
  * § 245a Abs 2: „Ein Mutterunternehmen, das nicht unter Abs. 1 fällt, kann den Konzernabschluss nach den Rechnungslegungsvorschriften in Abs. 1 aufstellen.“
  * § 245a Abs 3: „Ein Mutterunternehmen, das einen Konzernabschluss nach den in Abs. 1 bezeichneten Rechnungslegungsstandards aufstellt, hat bei der Offenlegung ausdrücklich darauf hinzuweisen, dass es sich um einen nach den in Abs. 1 bezeichneten Rechnungslegungsstandards aufgestellten Konzernabschluss handelt.“
* **§ 246 UGB:**
  * § 246 Abs 1 Satz 1: „Ein Mutterunternehmen ist von der Pflicht, einen Konzernabschluß und einen Konzernlagebericht aufzustellen, befreit, wenn“
  * § 246 Abs 1 Z 1 Satz 1: „am Abschlußstichtag seines Jahresabschlusses und am vorhergehenden Abschlußstichtag mindestens zwei der drei nachstehenden Merkmale zutreffen:“
  * § 246 Abs 1 Z 1 lit a: „Die Bilanzsummen in den Bilanzen des Mutterunternehmens und der Tochterunternehmen, die in den Konzernabschluß einzubeziehen wären, übersteigen insgesamt nicht 24 Millionen Euro … .“
  * § 246 Abs 1 Z 1 lit b: „Die Umsatzerlöse des Mutterunternehmens und der Tochterunternehmen, die in den Konzernabschluß einzubeziehen wären, übersteigen in den zwölf Monaten vor dem Abschlußstichtag insgesamt nicht 48 Millionen Euro … .“
  * § 246 Abs 1 Z 1 lit c: „Das Mutterunternehmen und die Tochterunternehmen, die in den Konzernabschluß einzubeziehen wären, haben in den zwölf Monaten vor dem Abschlußstichtag im Jahresdurchschnitt nicht mehr als 250 Arbeitnehmer beschäftigt; oder“
  * § 246 Abs 1 Z 2 Satz 1: „am Abschlußstichtag eines von ihm aufzustellenden Konzernabschlusses und am vorhergehenden Abschlußstichtag mindestens zwei der drei nachstehenden Merkmale zutreffen:“
  * § 246 Abs 1 Z 2 lit a: „Die Bilanzsumme übersteigt nicht 20 Millionen Euro … .“
  * § 246 Abs 1 Z 2 lit b: „Die Umsatzerlöse in den zwölf Monaten vor dem Abschlußstichtag übersteigen nicht 40 Millionen Euro … .“
  * § 246 Abs 1 Z 2 lit c: „Das Mutterunternehmen und die in den Konzernabschluß einbezogenen Tochterunternehmen haben in den zwölf Monaten vor dem Abschlußstichtag im Jahresdurchschnitt nicht mehr als 250 Arbeitnehmer beschäftigt.“
  * § 246 Abs 2: „Die Rechtsfolgen der Merkmale gemäß Abs. 1 Z 1 und 2 treten, wenn diese Merkmale an den Abschlußstichtagen von zwei aufeinanderfolgenden Geschäftsjahren zutreffen, ab dem folgenden Geschäftsjahr ein.“
  * § 246 Abs 3: „Abs. 1 ist nicht anzuwenden, wenn eines der verbundenen Unternehmen ein Unternehmen von öffentlichem Interesse (§ 189a Z 1) ist.“
  * § 246 Abs 4 Satz 1: „§ 221 Abs. 7 gilt sinngemäß für die in Abs. 1 Z 1 und 2 angeführten Merkmale.“
  * § 246 Abs 4 Satz 2: „(___________________ Anm. 1: gemäß BGBl. II Nr. 318/2024 ab 2024: 30 Millionen Euro Anm. 2: gemäß BGBl. II Nr. 318/2024 ab 2024: 60 Millionen Euro Anm. 3: gemäß BGBl. II Nr. 318/2024 ab 2024: 25 Millionen Euro Anm. 4: gemäß BGBl. II Nr. 318/2024 ab 2024: 50 Millionen Euro)“
* **§ 247 UGB:**
  * § 247 Abs 1: „In den Konzernabschluß sind das Mutterunternehmen und alle Tochterunternehmen ohne Rücksicht auf den Sitz der Tochterunternehmen einzubeziehen, sofern die Einbeziehung nicht gemäß § 249 unterbleibt.“
  * § 247 Abs 2 Satz 1: „Hat sich die Zusammensetzung der in den Konzernabschluß einbezogenen Unternehmen im Laufe des Geschäftsjahrs wesentlich geändert, so sind in den Konzernabschluß Angaben aufzunehmen, die es ermöglichen, die aufeinanderfolgenden Konzernabschlüsse sinnvoll zu vergleichen.“
  * § 247 Abs 2 Satz 2: „Dieser Verpflichtung kann auch dadurch entsprochen werden, daß die entsprechenden Beträge des vorhergehenden Konzernabschlusses an die Änderung angepaßt werden.“
  * § 247 Abs 3 Satz 1: „Die Tochterunternehmen haben dem Mutterunternehmen ihre Jahresabschlüsse, Lageberichte, Konzernabschlüsse, Konzernlageberichte und, wenn eine Prüfung des Jahresabschlusses oder des Konzernabschlusses stattgefunden hat, die Prüfungsberichte sowie, wenn ein Zwischenabschluß aufzustellen ist, einen auf den Stichtag des Konzernabschlusses aufgestellten Abschluß unverzüglich einzureichen.“
  * § 247 Abs 3 Satz 2: „Das Mutterunternehmen kann von jedem Tochterunternehmen alle Aufklärungen und Nachweise verlangen, welche die Aufstellung des Konzernabschlusses und des Konzernlageberichts erfordert.“
* **§ 249 UGB:**
  * § 249 Abs 1 Satz 1: „Ein Tochterunternehmen braucht in den Konzernabschluss nicht einbezogen zu werden, wenn“
  * § 249 Abs 1 Z 1: „die für die Aufstellung des Konzernabschlusses erforderlichen Angaben nicht ohne unverhältnismäßige Verzögerungen oder ohne unverhältnismäßig hohe Kosten zu erhalten sind, wobei auf die Größe des Unternehmens Bedacht zu nehmen ist; oder“
  * § 249 Abs 1 Z 2: „die Anteile an dem Tochterunternehmen ausschließlich zum Zwecke ihrer Weiterveräußerung gehalten werden; oder“
  * § 249 Abs 1 Z 3: „erhebliche und andauernde Beschränkungen die Ausübung der Rechte des Mutterunternehmens in Bezug auf das Vermögen oder die Geschäftsführung dieses Unternehmens nachhaltig beeinträchtigen.“
  * § 249 Abs 2 Satz 1: „Wenn die Einbeziehung eines Tochterunternehmens nicht wesentlich ist, braucht es nicht in den Konzernabschluss einbezogen zu werden.“
  * § 249 Abs 2 Satz 2: „Trifft dies auf mehrere Tochterunternehmen zu, so sind sie dann in den Konzernabschluss einzubeziehen, wenn sie zusammen wesentlich sind.“
  * § 249 Abs 2 Satz 3: „Für ein Mutterunternehmen, das ausschließlich Tochterunternehmen hat, deren Einbeziehung entweder für sich und zusammengenommen nicht wesentlich ist oder die aufgrund von Abs. 1 nicht einbezogen zu werden brauchen, entfällt die Pflicht zur Aufstellung eines Konzernabschlusses und eines Konzernlageberichts.“
  * § 249 Abs 3: „Der Ausschluss der in Abs. 1 bezeichneten Unternehmen ist im Konzernanhang, falls kein Konzernabschluss aufzustellen ist, im Anhang des Jahresabschlusses der Muttergesellschaft anzugeben und zu begründen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 244 (2 Treffer), § 245 (0 Treffer), § 245a (0 Treffer), § 246 (1 Treffer), § 247 (1 Treffer), § 249 (1 Treffer); 0 Treffer heißt nur, dass unter „UGB §…“ nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

* § 244, OLG **RI0100175** (`ECLI:AT:OLG0819:2023:RI0100175`, 3R58/23p; 2023-06-27): »Bei einer Privatstiftung können bei Meinungsverschiedenheiten über das Vorliegen einer Verpflichtung zur Aufstellung des Konzernabschlusses, des Konzernlageberichts und des konsolidierten Berichts über Zahlungen an staatliche Stellen in analoger Anwendung des § 18 PSG iVm § 244 Abs 7 UGB – je nach konkreter Ausgestaltung des Stiftungsbeirats – ein aufsichtsratsähnlicher Stiftungsbeirat und dessen Mitglieder zur Einleitung des gerichtlichen Verfahrens nach § 244 Abs 7 UGB antragsberechtigt sein.«
  Eine Entscheidung eines Oberlandesgerichts (Gericht laut ECLI: OLG), kein Rechtssatz des OGH. Das Modell setzt sie als eigene Lesart neben den Wortlaut (`antragsberechtigtMitRechtsprechung`), siehe Spannungen.
* § 244, OGH **RS0124997** (`ECLI:AT:OGH0002:2009:RS0124997`, 6Ob239/08b; 2009-04-16): »Bei Vorliegen der Voraussetzungen des § 244 UGB ist die Privatstiftung zur Aufstellung eines Konzernabschlusses und eines Konzernlageberichts verpflichtet.« Der Rechtssatz sagt ferner: »Der Konzernabschluss einer Privatstiftung ist zu prüfen.« Das Modell setzt die Pflicht um (`pflichtMitRechtsprechung`); die Prüfung durch den Stiftungsprüfer ist nicht modelliert (Prüfung gehört nicht zum Paket).
* § 246, OGH **RS0125598** (`ECLI:AT:OGH0002:2009:RS0125598`, 6Ob134/09p; 2009-12-18): »Zwischen Absatz 1 und 2 des § 246 UGB besteht nur ein scheinbarer Widerspruch.« Er liest § 246 Abs 2 so: »dass die Rechtsfolgen der Überschreitung beziehungsweise Unterschreitung der Merkmale gemäß Absatz 1 Z 1 und 2 unter der Voraussetzung, dass diese Merkmale an den Abschlussstichtagen der zwei vorangehenden Geschäftsjahre nicht überschritten beziehungsweise unterschritten wurden, erst ab dem folgenden Geschäftsjahr eintreten«. Das Modell bildet das als Stufe ab (`wirksamBefreit`).
* § 247, OGH **RS0123947** (`ECLI:AT:OGH0002:2008:RS0123947`, 6Ob157/08v; 2008-08-07): »Der Konsolidierungskreis erfasst neben dem Mutterunternehmen grundsätzlich sämtliche Tochterunternehmen weltweit.« Ferner: »weshalb nach herrschender Auffassung auch bei dessen Abgrenzung der Grundsatz der Stetigkeit zu beachten ist.« Der zweite Satz gibt die herrschende Auffassung wieder; das Modell nimmt sie als Ergänzung (`aenderungKonsolidierungskreis`), nicht als Wortlaut.
* § 249, OGH **RS0123948** (`ECLI:AT:OGH0002:2008:RS0123948`, 6Ob157/08v; 6Ob134/09p; 4Ob95/14w; 2014-06-24): »§ 249 Abs 1 Z 2 UGB ist restriktiv auszulegen.« Ferner: »Sie darf sich auch nicht auf einen bloßen Verweis auf die gesetzliche Vorschrift beschränken.« Das Modell setzt die Anforderung an die Begründung um (`begruendungGenuegt`); die restriktive Auslegung bleibt bei den Wertungen des Aufrufers.

## Spannungen

### Privatstiftung als Mutterunternehmen, obwohl § 244 Abs 1 und 2 eine Kapitalgesellschaft verlangt
**Art:** Ergänzung

**Wortlaut:** § 244 Abs 1 Satz 1: „Stehen Unternehmen unter der einheitlichen Leitung einer Kapitalgesellschaft (Mutterunternehmen) mit Sitz im Inland, so haben die gesetzlichen Vertreter des Mutterunternehmens einen Konzernabschluss […] aufzustellen“ (`NOR40275564`)

**Rechtsprechung:** OGH 6Ob239/08b, 16. 4. 2009 (RS0124997): »Bei Vorliegen der Voraussetzungen des § 244 UGB ist die Privatstiftung zur Aufstellung eines Konzernabschlusses und eines Konzernlageberichts verpflichtet.«

**Modell:** `pflichtWortlaut` kennt die Privatstiftung nicht (`Regelungslage.nichtGeregelt`), `pflichtMitRechtsprechung` bejaht die Pflicht, wenn die Voraussetzungen vorliegen. Beide stehen nebeneinander.

### Antragsberechtigung des Stiftungsbeirats, obwohl § 244 Abs 7 Satz 2 ihn nicht nennt
**Art:** Ergänzung

**Wortlaut:** § 244 Abs 7 Satz 2: „Vom Mutter- als auch vom Tochterunternehmen sind antragsberechtigt: jedes Vorstands- und Aufsichtsratsmitglied, der Abschlußprüfer und eine Minderheit, deren Anteile den zwanzigsten Teil des Nennkapitals oder den anteiligen Betrag von 700 000 Euro erreichen.“ (`NOR40275564`)

**Rechtsprechung:** OLG 3R58/23p, 27. 6. 2023 (RI0100175): »ein aufsichtsratsähnlicher Stiftungsbeirat und dessen Mitglieder« können »zur Einleitung des gerichtlichen Verfahrens nach § 244 Abs 7 UGB antragsberechtigt sein«.

**Modell:** `antragsberechtigtWortlaut` kennt den Stiftungsbeirat nicht; `antragsberechtigtMitRechtsprechung` macht ihn von der Wertung „aufsichtsratsähnlich“ abhängig (`besteht`, `nichtGeregelt` oder `offen`).

## Befunde

* **Pflicht, Befreiung und Verzicht als `Regelungslage`:** Wo die Voraussetzung fehlt, sagt die Stelle nichts (`Regelungslage.nichtGeregelt`); nur wo der Text ausdrücklich ausnimmt (§ 245 Abs 3, § 246 Abs 3, § 247 Abs 1), steht `Regelungslage.ausgeschlossen`.
* **Befreiung nach § 245 (`befreiung`):** Abs 1 sagt „braucht … wenn“, Abs 2 „nur befreiende Wirkung nach Abs. 1, wenn alle nachstehenden Voraussetzungen erfüllt sind“, Abs 3 verbietet die Inanspruchnahme für kapitalmarktorientierte Gesellschaften. Das Modell lässt die Befreiung nur zu, wenn Abs 1 und Abs 2 vollständig erfüllt sind; fehlt eine Voraussetzung des Abs 2, ist sie ausgeschlossen.
* **Zurückgerechnete Frist (§ 245 Abs 1 Z 1 lit c, Z 2):** „spätestens sechs Monate vor dem Ablauf“ rechnet das Modell wie § 132 Abs 1 (`OGAufloesung.kuendigungRechtzeitig`), mit den zwei Lesarten der Monatsrechnung und der möglichen Verschiebung eines freien Tages (Art 5 EuFrÜb); `ja`, `nein` oder `offen`.
* **Schwellen nach Jahr (§ 246 Abs 1, Abs 4):** Die Anmerkungen 1 bis 4 geben ab 2024 höhere Schwellen (30, 60, 25 und 50 Millionen Euro) an. Das Modell hat vier Schwellensätze (`bruttoBis2023`, `nettoBis2023`, `bruttoAb2024`, `nettoAb2024`) und schaltet nicht nach dem Jahr um; welcher gilt, wählt der Aufrufer (`schwellenFuerJahr`). Ab welchem Geschäftsjahr oder Stichtag die höheren Schwellen gelten, sagen die Anmerkungen nicht erkennbar; das Modell lässt es unentschieden. Wie die Schwellensätze auf die Befreiung wirken, zeigt `befreitNachKennzahlen` (`konzernpflicht_schwellen_wirkung`); die zeitliche Wirkung (ab dem folgenden Geschäftsjahr) kommt erst mit `wirksamBefreit` und `groessenbefreiung`. Die Verordnungsermächtigung des § 221 Abs 7, die Abs 4 sinngemäß nennt, setzt das Modell nicht um.
* **§ 246 Abs 1 und Abs 2 (RS0125598):** Nach dem Wortlaut genügt Abs 1 das Zutreffen an zwei Stichtagen; Abs 2 verschiebt die Rechtsfolge auf das folgende Geschäftsjahr. Der Oberste Gerichtshof sieht keinen Widerspruch. Das Modell hat dazu eine Stufe (`wirksamBefreit`): Der Stand wechselt nur, wenn die Merkmale an zwei Stichtagen übereinstimmend zutreffen oder nicht zutreffen.
* **Abs 5 Satz 2 des § 244 (Anm.: Abs. 6 aufgehoben):** kein geltender Text.

**Annahmen:** Beträge in Cent, Anteile in Promille, wo „vom Hundert“ steht (§ 245 Abs 1 Z 1 lit b: 90 % sind 900 Promille). „Einheitliche Leitung“, „beherrschender Einfluss“, „wesentlich“, „unverhältnismäßig“ und die Gleichwertigkeit sind Wertungen des Aufrufers. Der Bestand einer Beteiligung als Tatsache (Stimmrechte) geht als `Stimmrechte` ein.

## Nicht modelliert

* Die Prüfung des Konzernabschlusses einer Privatstiftung durch den Stiftungsprüfer (RS0124997): nicht Teil des Pakets.
* Die Anwendung des § 222 Abs 1 zweiter und dritter Satz auf den Konzern (§ 244 Abs 1 Satz 2) im Einzelnen und die Verweisungen des § 245a Abs 1 auf andere Paragraphen (§ 193 Abs 4, § 194, § 247 Abs 3, §§ 265 bis 267b): kein Inhalt dieses Pakets.

@nicht-modelliert 10001702/p244/abs7/satz3: Satz 3 sagt, „diese Regelung“, also der ganze Abs 7 (Zuständigkeit des Gerichtshofs und Antragsberechtigung), gelte sinngemäß für Personengesellschaften im Sinn des § 189 Abs 1 Z 2 UGB. Das ist keine Rechenregel, sondern eine Anordnung sinngemäßer Geltung; was „sinngemäß“ für Vorstand, Aufsichtsrat und Nennkapital einer Personengesellschaft heißt, gibt der Wortlaut nicht vor. Die vorhandenen Funktionen (`zustaendigkeitGerichtshof`, `antragsberechtigtWortlaut`) sind rechtsformunabhängig in ihren Eingaben und dürfen vom Aufrufer sinngemäß angewandt werden; das Modell trifft darüber keine Aussage.
@nicht-modelliert 10001702/p244/abs5/satz2: Anmerkung zur Aufhebung des Abs. 6 durch BGBl. I Nr. 22/2015: kein geltender Rechtstext, nur ein Vermerk.

## Mutationstest

Überlebende Mutanten, die nur die Argumente von `Wertung.und` oder `Wertung.oder` vertauschen oder bei einer rein assoziativen Verknüpfung umstellen (`beherrschung`, `voraussetzungenAbs2`, `verzichtNachAbs1`) und das Vertauschen der Kennzahlen von Abschlussstichtag und Vorjahr in `befreitNachKennzahlen` (`&&` ist kommutativ), sind gleichwertig: die Kleene-Verknüpfungen sind kommutativ und assoziativ. Die übrigen Überlebenden tötet jetzt `konzernpflicht_beherrschung` (Verknüpfungen von `beherrschung`), `konzernpflicht_minderheit_knapp` (Faktoren 20 und 10), `konzernpflicht_voraussetzungen_je` (Verknüpfung in `voraussetzungenAbs2`) und `konzernpflicht_schwellen_grenzen` (die Zahlen der vier Schwellensätze). `konzernpflicht_monoton` ist eine Aussage für alle Eingaben und bricht keinen Mutanten.

Für Definitionen ohne gültigen Werkzeugmutanten wurde je ein Mutant von Hand gebildet und geprüft, dass ein Satz bricht: `istKapitalgesellschaft` (umgekehrt), `massgeblicheRechtsform` (Andere als Aktiengesellschaft), `antragsberechtigtMitRechtsprechung` (Stiftungsbeirat immer berechtigt), `aenderungKonsolidierungskreis` (ohne `nurWenn`), `vergleichbarkeitsangaben`, `auskunftVerlangen` und `pflichtEntfaellt` (Wertung verneint).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 244, 245, 245a, 246, 247, 249 UGB (Pflicht zum Konzernabschluss, Befreiungen, Konsolidierungskreis), OLG RI0100175, OGH RS0124997, RS0125598, RS0123947, RS0123948 | `konzernpflicht_mehrheit`, `konzernpflicht_pflicht`, `konzernpflicht_antrag`, `konzernpflicht_befreiung`, `konzernpflicht_schwellen`, `konzernpflicht_groessenbefreiung`, `konzernpflicht_schwellen_wirkung`, `konzernpflicht_einbeziehung`


namespace AustrianLawLean.UGB.KonzernabschlussPflicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.JahresabschlussGliederung (Regelungslage Rechtsform wennDann nurWenn)

/-! ## § 244: Pflicht zur Aufstellung -/

/-- Die Stimmrechte am Tochterunternehmen, in Stück oder Stimmen. -/
structure Stimmrechte where
  /-- Die Stimmrechte, die dem Mutterunternehmen unmittelbar zustehen. -/
  eigene : Nat
  /-- Abs 4 Satz 1: die Rechte eines anderen Tochterunternehmens oder von Personen, die für Rechnung des Mutterunternehmens oder eines anderen Tochterunternehmens handeln. -/
  zugerechnet : Nat
  /-- Abs 4 Z 1: Rechte aus Anteilen, die für Rechnung einer anderen Person gehalten werden (abzuziehen). -/
  fuerRechnungAnderer : Nat
  /-- Abs 4 Z 2: Rechte aus Anteilen, die als Sicherheit gehalten werden, sofern die Rechte nach Weisung des Sicherungsgebers ausgeübt werden (abzuziehen). -/
  alsSicherheit : Nat
  /-- Alle Stimmrechte der Gesellschafter. -/
  gesamt : Nat
  /-- Abs 5 Satz 1: Stimmrechte aus eigenen Anteilen, die dem Tochterunternehmen selbst, einem seiner Tochterunternehmen oder einer anderen Person für deren Rechnung gehören (von der Gesamtzahl abzuziehen). -/
  ausEigenenAnteilen : Nat
  deriving DecidableEq, Repr

/-- Abs 2 Z 1 mit Abs 4 und 5 Satz 1: Dem Mutterunternehmen steht die Mehrheit der Stimmrechte zu: Die ihm zustehenden (eigene und zugerechnete) Rechte, vermindert um die abzuziehenden, sind mehr als die Hälfte der um die Stimmrechte aus eigenen Anteilen verminderten Gesamtzahl.
    @key 10001702/p244/abs2/z1, 10001702/p244/abs4/satz1, 10001702/p244/abs4/satz2, 10001702/p244/abs4/z1, 10001702/p244/abs4/z2, 10001702/p244/abs5/satz1 -/
def Stimmrechte.mehrheit (s : Stimmrechte) : Bool :=
  decide (((s.gesamt : Int) - s.ausEigenenAnteilen) < 2 * ((s.eigene : Int) + s.zugerechnet - s.fuerRechnungAnderer - s.alsSicherheit))

/-- Abs 2 Satz 1 mit Z 1 bis 4: Beherrschung: Die Mehrheit der Stimmrechte (Z 1, Tatsache), das Recht, die Mehrheit der Organmitglieder zu bestellen oder abzuberufen, und die Gesellschafterstellung (Z 2), das Recht zur Ausübung eines beherrschenden Einflusses (Z 3) oder die Entscheidung über die Stimmrechte aufgrund eines Vertrags (Z 4): eine Wertung der
    Z 2 bis 4 durch den Aufrufer.
    @key 10001702/p244/abs2/z2, 10001702/p244/abs2/z3, 10001702/p244/abs2/z4 -/
def beherrschung (stimmrechte : Stimmrechte) (z2 z3 z4 : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool stimmrechte.mehrheit) (Wertung.oder z2 (Wertung.oder z3 z4))

/-- Ob eine Rechtsform eine Kapitalgesellschaft ist (Aktiengesellschaft oder Gesellschaft mit beschränkter Haftung). -/
def istKapitalgesellschaft (r : Rechtsform) : Bool := decide (r ≠ .andere)

/-- Abs 1 Satz 1 und Abs 2 Satz 1, nach dem Wortlaut: Eine Kapitalgesellschaft mit Sitz im Inland ist zur Aufstellung verpflichtet, wenn Unternehmen unter ihrer einheitlichen Leitung stehen (Abs 1) oder wenn ihr bei einem Tochterunternehmen eines der Rechte der Z 1 bis 4 zusteht (Abs 2, „stets“). Ist die Gesellschaft keine inländische Kapitalgesellschaft, sagt die Stelle nichts.
    @key 10001702/p244/abs1/satz1, 10001702/p244/abs2/satz1 -/
def pflichtWortlaut (r : Rechtsform) (sitzImInland : Bool) (einheitlicheLeitung beherrscht : Wertung) : Regelungslage :=
  if istKapitalgesellschaft r && sitzImInland then wennDann (Wertung.oder einheitlicheLeitung beherrscht) else .nichtGeregelt

/-- Abs 1 Satz 1 mit RS0124997: Auch die Privatstiftung ist bei Vorliegen der Voraussetzungen des § 244 zur Aufstellung eines Konzernabschlusses und eines Konzernlageberichts verpflichtet. Für alle anderen Rechtsträger gilt der Wortlaut (`pflichtWortlaut`).
    @key 10001702/p244/abs1/satz1 -/
def pflichtMitRechtsprechung (r : Rechtsform) (privatstiftung sitzImInland : Bool) (einheitlicheLeitung beherrscht : Wertung) : Regelungslage :=
  if privatstiftung && sitzImInland then wennDann (Wertung.oder einheitlicheLeitung beherrscht) else pflichtWortlaut r sitzImInland einheitlicheLeitung beherrscht

/-- Abs 1 Satz 2 und 3: Die Unterlagen sind mit dem Jahresabschluss des Mutterunternehmens vorzulegen; „Konzernlagebericht“ erfasst gegebenenfalls auch den konsolidierten Corporate Governance-Bericht. Das Modell führt die Vorlage als Eingabe (`vorgelegtMitJahresabschluss`).
    @key 10001702/p244/abs1/satz2, 10001702/p244/abs1/satz3 -/
def vorlageGenuegt (vorgelegtMitJahresabschluss : Bool) : Regelungslage := if vorgelegtMitJahresabschluss then .besteht else .nichtGeregelt

/-- Abs 3: Eine Personengesellschaft im Sinn des § 189 Abs 1 Z 2 unterliegt den Vorschriften der Rechtsform ihres unbeschränkt haftenden Gesellschafters; ist dieser keine Kapitalgesellschaft, gelten die Vorschriften für Gesellschaften mit beschränkter Haftung.
    @key 10001702/p244/abs3 -/
def massgeblicheRechtsform (unbeschraenktHaftender : Rechtsform) : Rechtsform :=
  match unbeschraenktHaftender with
  | .ag => .ag
  | .gmbh => .gmbh
  | .andere => .gmbh

/-- Die Antragsteller des Verfahrens nach Abs 7. -/
inductive Antragsteller where
  | vorstandsmitglied
  | aufsichtsratsmitglied
  | abschlusspruefer
  /-- Eine Minderheit mit Anteilen in Cent und dem Nennkapital in Cent. -/
  | minderheit (anteil nennkapital : Nat)
  /-- RI0100175: der aufsichtsratsähnliche Stiftungsbeirat einer Privatstiftung. -/
  | stiftungsbeirat
  deriving DecidableEq, Repr

/-- Die Schwelle des Abs 7 Satz 2 für die Minderheit: der anteilige Betrag von 700 000 Euro, in Cent. -/
def minderheitBetragCent : Nat := 70000000

/-- Abs 7 Satz 2 und 3, nach dem Wortlaut: Antragsberechtigt sind jedes Vorstands- und Aufsichtsratsmitglied, der Abschlussprüfer und eine Minderheit, deren Anteile den zwanzigsten Teil des Nennkapitals oder den anteiligen Betrag von 700 000 Euro erreichen; für andere Personen sagt der Satz nichts. Antragsberechtigt sind sie „vom Mutter- als auch vom Tochterunternehmen“: Das Modell fragt nur nach der Person und dem Nennkapital der Gesellschaft, bei der sie
    antragsberechtigt sein soll (Mutter oder Tochter, `Antragsteller.minderheit`); die Unterscheidung selbst trifft der Aufrufer. Satz 3 (sinngemäß für Personengesellschaften) ist nicht modelliert, siehe Kopf.
    @key 10001702/p244/abs7/satz2 -/
def antragsberechtigtWortlaut : Antragsteller → Regelungslage
  | .vorstandsmitglied => .besteht
  | .aufsichtsratsmitglied => .besteht
  | .abschlusspruefer => .besteht
  | .minderheit anteil nennkapital => if nennkapital ≤ 20 * anteil ∨ minderheitBetragCent ≤ anteil then .besteht else .nichtGeregelt
  | .stiftungsbeirat => .nichtGeregelt

/-- Abs 7 Satz 2 mit RI0100175: Bei einer Privatstiftung kann je nach konkreter Ausgestaltung ein aufsichtsratsähnlicher Stiftungsbeirat in analoger Anwendung des § 18 PSG antragsberechtigt sein; ob er aufsichtsratsähnlich ist, liefert der Aufrufer als Wertung.
    @key 10001702/p244/abs7/satz2 -/
def antragsberechtigtMitRechtsprechung (aufsichtsratsaehnlich : Wertung) : Antragsteller → Regelungslage
  | .stiftungsbeirat => wennDann aufsichtsratsaehnlich
  | a => antragsberechtigtWortlaut a

/-- Abs 7 Satz 1: Für Meinungsverschiedenheiten über das Vorliegen der Verpflichtung entscheidet der für den Sitz zuständige Gerichtshof erster Instanz im Außerstreitverfahren: Das Modell sagt nur, dass es eine Zuständigkeit gibt; der Gerichtssprengel ist Eingabe.
    @key 10001702/p244/abs7/satz1 -/
def zustaendigkeitGerichtshof (meinungsverschiedenheitUeberPflicht : Bool) : Regelungslage := if meinungsverschiedenheitUeberPflicht then .besteht else .nichtGeregelt

/-! ## § 245: Befreiende Konzernabschlüsse -/

/-- Der Sitz des übergeordneten Mutterunternehmens. -/
inductive Sitz where
  | euOderEwr
  | drittland
  deriving DecidableEq, Repr

/-- Die Schwelle der qualifizierten Minderheit: Z 1 lit c: 10 vom Hundert des Nennkapitals oder 1 400 000 Euro, Z 2: 5 vom Hundert oder 700 000 Euro; in Cent. -/
def qualifizierteMinderheit (sitz : Sitz) (anteil nennkapital : Nat) : Bool :=
  match sitz with
  | .euOderEwr => decide (nennkapital ≤ 10 * anteil ∨ 140000000 ≤ anteil)
  | .drittland => decide (nennkapital ≤ 20 * anteil ∨ 70000000 ≤ anteil)

/-- Z 1 lit c und Z 2: Ob das Verlangen auf Aufstellung des Teilkonzernabschlusses spätestens sechs Monate vor Ablauf des Konzerngeschäftsjahrs gestellt wurde: Die Rückrechnung ist die des § 132 Abs 1 (`OGAufloesung.kuendigungRechtzeitig`); `ja` bis zum rechnerischen Ende, `nein` nach dem verschobenen, dazwischen `offen`. Nach Z 1 lit c (und Z 2) kommt es auf das Verlangen des Aufsichtsrats oder einer qualifizierten Minderheit (`qualifizierteMinderheit`) an: Wer verlangt hat, prüft diese Funktion nicht; der Aufrufer verbindet beides
    und setzt das Ergebnis als `rechtzeitigVerlangt` in `voraussetzungAbs1` ein.
    @key 10001702/p245/abs1/z1/litc, 10001702/p245/abs1/z2 -/
def verlangenRechtzeitig (verlangtAm ablaufKonzerngeschaeftsjahr : Datum) : Wertung :=
  AustrianLawLean.UGB.OGAufloesung.kuendigungRechtzeitig verlangtAm ablaufKonzerngeschaeftsjahr

/-- Die Voraussetzung des Abs 1 für die Befreiung: Das Mutterunternehmen ist in den Konzernabschluss eines übergeordneten Mutterunternehmens einbezogen und, bei Sitz in der EU oder im EWR (Z 1), besitzt das übergeordnete Mutterunternehmen alle Anteile (lit a) oder mindestens 90 % und die anderen Anteilsinhaber haben zugestimmt (lit b) oder niemand hat rechtzeitig die Aufstellung verlangt (lit c); bei Sitz im Drittland (Z 2) hat niemand rechtzeitig verlangt.
    @key 10001702/p245/abs1/satz1, 10001702/p245/abs1/z1/satz1, 10001702/p245/abs1/z1/lita, 10001702/p245/abs1/z1/litb -/
def voraussetzungAbs1 (einbezogen : Bool) (sitz : Sitz) (anteilPromille : Nat) (andereHabenZugestimmt : Bool) (rechtzeitigVerlangt : Wertung) : Wertung :=
  if einbezogen = false then .nein
  else match sitz with
    | .euOderEwr => Wertung.oder (Wertung.ofBool (anteilPromille = 1000)) (Wertung.oder (Wertung.ofBool (900 ≤ anteilPromille ∧ andereHabenZugestimmt = true)) (Wertung.nicht rechtzeitigVerlangt))
    | .drittland => Wertung.nicht rechtzeitigVerlangt

/-- Abs 2 Z 1 bis 5: Die Voraussetzungen der befreienden Wirkung sind alle erforderlich.
    @key 10001702/p245/abs2/satz1, 10001702/p245/abs2/z1, 10001702/p245/abs2/z2, 10001702/p245/abs2/z3, 10001702/p245/abs2/z4, 10001702/p245/abs2/z5 -/
def voraussetzungenAbs2 (z1 z2 z3 z4 z5 : Wertung) : Wertung := Wertung.und z1 (Wertung.und z2 (Wertung.und z3 (Wertung.und z4 z5)))

/-- Abs 1 bis 3: Die Befreiung besteht, wenn die Voraussetzungen des Abs 1 und des Abs 2 erfüllt sind; sie darf nach Abs 3 nicht in Anspruch genommen werden, wenn das befreite Unternehmen eine Gesellschaft im Sinn des § 189a Z 1 lit a ist (`ausgeschlossen`); fehlt eine Voraussetzung des Abs 2, hat der übergeordnete Abschluss
    keine befreiende Wirkung (`ausgeschlossen`); fehlt eine des Abs 1, sagt das Gesetz nichts (`nichtGeregelt`).
    @key 10001702/p245/abs3 -/
def befreiung (kapitalmarktorientiert : Bool) (abs1 abs2 : Wertung) : Regelungslage :=
  if kapitalmarktorientiert then .ausgeschlossen
  else if abs2 = .nein then .ausgeschlossen
  else match abs1, abs2 with
    | .ja, .ja => .besteht
    | .nein, _ => .nichtGeregelt
    | _, _ => .offen

/-! ## § 245a: Konzernabschlüsse nach international anerkannten Rechnungslegungsgrundsätzen -/

/-- Abs 1: Ein Mutterunternehmen, das nach Art 4 der Verordnung (EG) Nr. 1606/2002 zur Aufstellung nach den internationalen Rechnungslegungsstandards verpflichtet ist, hat die genannten Vorschriften anzuwenden und den Konzernanhang zu ergänzen; für andere Mutterunternehmen sagt Abs 1 nichts.
    @key 10001702/p245a/abs1 -/
def internationaleStandardsPflicht (verpflichtetNachArt4 : Bool) : Regelungslage := if verpflichtetNachArt4 then .besteht else .nichtGeregelt

/-- Abs 2: Ein Mutterunternehmen, das nicht unter Abs 1 fällt, kann den Konzernabschluss nach diesen Vorschriften aufstellen (Befugnis).
    @key 10001702/p245a/abs2 -/
def internationaleStandardsWahlrecht (verpflichtetNachArt4 : Bool) : Regelungslage := if verpflichtetNachArt4 then .nichtGeregelt else .besteht

/-- Abs 3: Wer einen Konzernabschluss nach diesen Standards aufstellt, hat bei der Offenlegung ausdrücklich darauf hinzuweisen.
    @key 10001702/p245a/abs3 -/
def hinweisBeiOffenlegung (nachInternationalenStandards : Bool) : Regelungslage := if nachInternationalenStandards then .besteht else .nichtGeregelt

/-! ## § 246: Größenabhängige Befreiungen -/

/-- Die Schwellen einer Größenbefreiung, in Cent (Bilanzsumme, Umsatzerlöse) und Köpfen (Arbeitnehmer im Jahresdurchschnitt). -/
structure Schwellen where
  bilanzsumme : Nat
  umsatz : Nat
  arbeitnehmer : Nat
  deriving DecidableEq, Repr

/-- Z 1: Die Schwellen für die Summe aus Mutter- und einzubeziehenden Tochterunternehmen (Bruttomethode) bis einschließlich 2023: 24 Millionen Euro, 48 Millionen Euro, 250 Arbeitnehmer. -/
def bruttoBis2023 : Schwellen := ⟨2400000000, 4800000000, 250⟩

/-- Z 2: Die Schwellen für den Konzernabschluss (Nettomethode) bis einschließlich 2023: 20 Millionen Euro, 40 Millionen Euro, 250 Arbeitnehmer. -/
def nettoBis2023 : Schwellen := ⟨2000000000, 4000000000, 250⟩

/-- Z 1: Die Schwellen für die Bruttomethode ab 2024 (Anm. 1 und 2 gemäß BGBl. II Nr. 318/2024): 30 Millionen Euro, 60 Millionen Euro, 250 Arbeitnehmer. -/
def bruttoAb2024 : Schwellen := ⟨3000000000, 6000000000, 250⟩

/-- Z 2: Die Schwellen für die Nettomethode ab 2024 (Anm. 3 und 4 gemäß BGBl. II Nr. 318/2024): 25 Millionen Euro, 50 Millionen Euro, 250 Arbeitnehmer. -/
def nettoAb2024 : Schwellen := ⟨2500000000, 5000000000, 250⟩

/-- Z 1 und 2: Ein Merkmal „trifft zu“, wenn es nicht überschritten wird (jeweils lit a bis c); mindestens zwei der drei müssen an einem Stichtag zutreffen.
    @key 10001702/p246/abs1/z1/lita, 10001702/p246/abs1/z1/litb, 10001702/p246/abs1/z1/litc, 10001702/p246/abs1/z2/lita, 10001702/p246/abs1/z2/litb, 10001702/p246/abs1/z2/litc -/
def merkmaleZutreffen (s : Schwellen) (bilanzsumme umsatz arbeitnehmer : Nat) : Bool :=
  decide (2 ≤ (if bilanzsumme ≤ s.bilanzsumme then 1 else 0) + (if umsatz ≤ s.umsatz then 1 else 0) + (if arbeitnehmer ≤ s.arbeitnehmer then 1 else 0))

/-- Abs 1 Z 1 und 2: Am Abschlussstichtag und am vorhergehenden Abschlussstichtag müssen die Merkmale zutreffen (beide Stichtage, Bruttomethode oder Nettomethode).
    @key 10001702/p246/abs1/satz1, 10001702/p246/abs1/z1/satz1, 10001702/p246/abs1/z2/satz1 -/
def befreitNachMerkmalen (bruttoAktuell bruttoVorjahr nettoAktuell nettoVorjahr : Bool) : Bool := (bruttoAktuell && bruttoVorjahr) || (nettoAktuell && nettoVorjahr)

/-- Abs 2 mit RS0125598: Der Stand der Befreiung ab dem folgenden Geschäftsjahr (die Rechtsfolgen treten nach Abs 2 erst dann ein, nicht schon im Geschäftsjahr des zweiten Stichtags): Er ändert sich nur, wenn die Merkmale an zwei aufeinanderfolgenden Stichtagen übereinstimmend zutreffen oder nicht zutreffen (dann ab dem folgenden Geschäftsjahr); sonst bleibt der bisherige Stand. `bisher` ist der Stand im Vorjahr, `zVorjahr` und `zJahr` sagen, ob die Merkmale am vorhergehenden und am
    aktuellen Stichtag zutreffen.
    @key 10001702/p246/abs2 -/
def wirksamBefreit (bisher zVorjahr zJahr : Bool) : Bool := if zVorjahr = zJahr then zJahr else bisher

/-- Abs 3: Abs 1 ist nicht anzuwenden, wenn eines der verbundenen Unternehmen ein Unternehmen von öffentlichem Interesse ist (`ausgeschlossen`); sonst besteht die Befreiung, wenn die Merkmale (Abs 1) zutreffen, und sonst sagt die Stelle nichts.
    @key 10001702/p246/abs3 -/
def groessenbefreiung (verbundenesUnternehmenVonOeffentlichemInteresse befreitNachAbs1 : Bool) : Regelungslage :=
  if verbundenesUnternehmenVonOeffentlichemInteresse then .ausgeschlossen else if befreitNachAbs1 then .besteht else .nichtGeregelt

/-- Abs 4 Satz 1: § 221 Abs 7 gilt sinngemäß für die Merkmale: Die Anpassung der Schwellenwerte durch Verordnung. Ab welchem Geschäftsjahr oder Stichtag die höheren Schwellen gelten, sagen die Anmerkungen nicht erkennbar;
    das Modell entscheidet das nicht, sondern der Aufrufer wählt den Schwellensatz (`nachVerordnung`). Die Auswirkung auf die Befreiung zeigt `befreitNachKennzahlen`.
    @key 10001702/p246/abs4/satz1, 10001702/p246/abs4/satz2 -/
def schwellenFuerJahr (nachVerordnung : Bool) (bisher neu : Schwellen) : Schwellen := if nachVerordnung then neu else bisher

/-- Die Kennzahlen eines Stichtags, in Cent (Bilanzsumme, Umsatzerlöse) und Köpfen (Arbeitnehmer im Jahresdurchschnitt). -/
structure Kennzahlen where
  bilanzsumme : Nat
  umsatz : Nat
  arbeitnehmer : Nat
  deriving DecidableEq, Repr

/-- Abs 1 Z 1 und 2 mit den Schwellen für ein Jahr (Abs 4): Die Kennzahlen am Abschlussstichtag und am vorhergehenden Abschlussstichtag, nach der Bruttomethode (Summe) und der Nettomethode (Konzern), gegen die
    gewählten Schwellensätze. Verbindet `merkmaleZutreffen` und `befreitNachMerkmalen`. Das Ergebnis sagt nur, ob die Merkmale an den beiden Stichtagen zutreffen; es trägt keine Jahresangabe. Die zeitliche Wirkung nach Abs 2 kommt erst durch
    `wirksamBefreit` (das Ergebnis ist dort als `zJahr`, das des Vorjahrs als `zVorjahr` einzusetzen; die Rechtsfolge gilt ab dem folgenden Geschäftsjahr) und danach `groessenbefreiung` (Abs 3, `befreitNachAbs1`). Das Modell behandelt die beiden Stichtage
    des Abs 1 und die zwei aufeinanderfolgenden Geschäftsjahre des Abs 2 als dieselbe Folge von Stichtagen; einen Beleg dafür gibt es nicht.
    @key 10001702/p246/abs1/satz1, 10001702/p246/abs1/z1/satz1, 10001702/p246/abs1/z2/satz1 -/
def befreitNachKennzahlen (brutto netto : Schwellen) (bruttoAktuell bruttoVorjahr nettoAktuell nettoVorjahr : Kennzahlen) : Bool :=
  befreitNachMerkmalen (merkmaleZutreffen brutto bruttoAktuell.bilanzsumme bruttoAktuell.umsatz bruttoAktuell.arbeitnehmer) (merkmaleZutreffen brutto bruttoVorjahr.bilanzsumme bruttoVorjahr.umsatz bruttoVorjahr.arbeitnehmer)
    (merkmaleZutreffen netto nettoAktuell.bilanzsumme nettoAktuell.umsatz nettoAktuell.arbeitnehmer) (merkmaleZutreffen netto nettoVorjahr.bilanzsumme nettoVorjahr.umsatz nettoVorjahr.arbeitnehmer)

/-! ## § 247: Einzubeziehende Unternehmen -/

/-- Abs 1: In den Konzernabschluss sind das Mutterunternehmen und alle Tochterunternehmen ohne Rücksicht auf den Sitz einzubeziehen, sofern die Einbeziehung nicht gemäß § 249 unterbleibt; unterbleibt sie, ist die Einbeziehung nicht geboten (`ausgeschlossen`).
    @key 10001702/p247/abs1 -/
def einbeziehung (unterbleibtNachParagraph249 : Bool) : Regelungslage := if unterbleibtNachParagraph249 then .ausgeschlossen else .besteht

/-- RS0123947: Der Konsolidierungskreis ist stetig zu halten (nach herrschender Auffassung, wie der Oberste Gerichtshof ausführt): Eine Änderung des Kreises ist nicht zulässig, wenn ein sachlicher Grund fehlt (`nein`); mit sachlichem Grund folgt aus dem Grundsatz allein nichts (`offen`).
    @key 10001702/p247/abs1 -/
def aenderungKonsolidierungskreis (sachlicherGrund : Wertung) : Wertung := nurWenn sachlicherGrund

/-- Abs 2 Satz 1 und 2: Hat sich die Zusammensetzung der einbezogenen Unternehmen im Laufe des Geschäftsjahrs wesentlich geändert, sind Angaben aufzunehmen, die einen sinnvollen Vergleich ermöglichen; das kann auch durch Anpassung der Vorjahresbeträge geschehen (Befugnis, `anpassungVorjahr`).
    @key 10001702/p247/abs2/satz1, 10001702/p247/abs2/satz2 -/
def vergleichbarkeitsangaben (wesentlicheAenderung : Wertung) : Regelungslage := wennDann wesentlicheAenderung

/-- Abs 3 Satz 1 und 2: Die Tochterunternehmen haben dem Mutterunternehmen ihre Unterlagen unverzüglich einzureichen; das Mutterunternehmen kann alle Aufklärungen und Nachweise verlangen, die die Aufstellung erfordert.
    @key 10001702/p247/abs3/satz1, 10001702/p247/abs3/satz2 -/
def auskunftVerlangen (erfordertAufstellung : Wertung) : Regelungslage := wennDann erfordertAufstellung

/-! ## § 249: Verzicht auf die Einbeziehung -/

/-- Abs 1 Z 1 bis 3: Ein Tochterunternehmen braucht nicht einbezogen zu werden, wenn eine der drei Voraussetzungen vorliegt; RS0123948 verlangt, Z 2 restriktiv auszulegen (das Modell nimmt die Wertungen als Eingabe).
    @key 10001702/p249/abs1/satz1, 10001702/p249/abs1/z1, 10001702/p249/abs1/z2, 10001702/p249/abs1/z3 -/
def verzichtNachAbs1 (z1 z2 z3 : Wertung) : Regelungslage := wennDann (Wertung.oder z1 (Wertung.oder z2 z3))

/-- Abs 2 Satz 1 und 2: Ist die Einbeziehung nicht wesentlich, braucht das Tochterunternehmen nicht einbezogen zu werden; mehrere unwesentliche sind einzubeziehen, wenn sie zusammen wesentlich sind (`ausgeschlossen`). Das Wahlrecht ist nach RS0123948 restriktiv anzuwenden.
    @key 10001702/p249/abs2/satz1, 10001702/p249/abs2/satz2 -/
def verzichtNachAbs2 (einzelnWesentlich : Wertung) (zusammenWesentlich : Wertung) : Regelungslage :=
  if zusammenWesentlich = .ja then .ausgeschlossen else wennDann (Wertung.nicht einzelnWesentlich)

/-- Abs 2 Satz 3: Für ein Mutterunternehmen, das ausschließlich Tochterunternehmen hat, deren Einbeziehung nicht wesentlich ist oder nach Abs 1 unterbleiben darf, entfällt die Pflicht zur Aufstellung.
    @key 10001702/p249/abs2/satz3 -/
def pflichtEntfaellt (alleTochterNichtEinzubeziehen : Wertung) : Regelungslage := wennDann alleTochterNichtEinzubeziehen

/-- Abs 3 mit RS0123948: Der Ausschluss ist anzugeben und zu begründen; die Begründung darf sich nicht auf einen bloßen Verweis auf die gesetzliche Vorschrift beschränken, sondern muss zum Ausdruck bringen, warum die Voraussetzungen als gegeben angesehen werden: Ein bloßer Verweis genügt nicht (`nein`); sonst ist das Zum-Ausdruck-Bringen notwendig, aber nicht hinreichend.
    @key 10001702/p249/abs3 -/
def begruendungGenuegt (nurVerweisAufGesetz : Bool) (zeigtWarumVoraussetzungenGegeben : Wertung) : Wertung :=
  if nurVerweisAufGesetz then .nein else nurWenn zeigtWarumVoraussetzungenGegeben

/-- Abs 3: Der Ort der Angabe: im Konzernanhang oder, falls kein Konzernabschluss aufzustellen ist, im Anhang des Jahresabschlusses der Muttergesellschaft. -/
inductive Ort where
  | konzernanhang
  | anhangJahresabschlussMutter
  deriving DecidableEq, Repr

/-- Abs 3: Wo der Ausschluss anzugeben ist.
    @key 10001702/p249/abs3 -/
def angabeort (konzernabschlussAufzustellen : Bool) : Ort := if konzernabschlussAufzustellen then .konzernanhang else .anhangJahresabschlussMutter

/-! ## Sätze -/

/-- § 244 Abs 2 Z 1 mit Abs 4 und 5: Die Mehrheit beidseitig: 51 von 100 Stimmen ist Mehrheit, 50 nicht; eigene Anteile des Tochterunternehmens (10) verkleinern die Gesamtzahl, sodass 46 von 90 Mehrheit sind; abzuziehende Rechte (für Rechnung Anderer, Sicherheit) vermindern, zugerechnete erhöhen. -/
theorem konzernpflicht_mehrheit :
    (Stimmrechte.mk 51 0 0 0 100 0).mehrheit = true ∧ (Stimmrechte.mk 50 0 0 0 100 0).mehrheit = false ∧
    (Stimmrechte.mk 46 0 0 0 100 10).mehrheit = true ∧ (Stimmrechte.mk 45 0 0 0 100 10).mehrheit = false ∧
    (Stimmrechte.mk 30 21 0 0 100 0).mehrheit = true ∧ (Stimmrechte.mk 30 21 2 0 100 0).mehrheit = false ∧
    (Stimmrechte.mk 51 0 0 2 100 0).mehrheit = false ∧ (Stimmrechte.mk 0 0 0 0 0 0).mehrheit = false := by decide

/-- § 244 Abs 1 und 2: Pflicht nach dem Wortlaut und mit der Rechtsprechung (Privatstiftung, RS0124997): Nur die Privatstiftung unterscheidet sich. -/
theorem konzernpflicht_pflicht :
    pflichtWortlaut .ag true .ja .nein = .besteht ∧ pflichtWortlaut .gmbh true .nein .ja = .besteht ∧ pflichtWortlaut .gmbh true .nein .nein = .nichtGeregelt ∧
    pflichtWortlaut .gmbh false .ja .ja = .nichtGeregelt ∧ pflichtWortlaut .andere true .ja .ja = .nichtGeregelt ∧ pflichtWortlaut .ag true .offen .nein = .offen ∧
    pflichtMitRechtsprechung .andere true true .ja .nein = .besteht ∧ pflichtMitRechtsprechung .andere false true .ja .nein = .nichtGeregelt ∧
    pflichtMitRechtsprechung .ag false true .ja .nein = pflichtWortlaut .ag true .ja .nein ∧ pflichtMitRechtsprechung .andere true true .nein .nein = .nichtGeregelt ∧
    vorlageGenuegt true = .besteht ∧ vorlageGenuegt false = .nichtGeregelt ∧
    massgeblicheRechtsform .ag = .ag ∧ massgeblicheRechtsform .gmbh = .gmbh ∧ massgeblicheRechtsform .andere = .gmbh := by decide

/-- § 244 Abs 7: Antragsberechtigung nach dem Wortlaut und mit der Rechtsprechung (Stiftungsbeirat, RI0100175); die Minderheit beidseitig an der Grenze: ein Zwanzigstel des Nennkapitals oder 700 000 Euro (70 000 000 Cent). -/
theorem konzernpflicht_antrag :
    antragsberechtigtWortlaut .vorstandsmitglied = .besteht ∧ antragsberechtigtWortlaut .aufsichtsratsmitglied = .besteht ∧ antragsberechtigtWortlaut .abschlusspruefer = .besteht ∧
    antragsberechtigtWortlaut (.minderheit 5 100) = .besteht ∧ antragsberechtigtWortlaut (.minderheit 4 100) = .nichtGeregelt ∧
    antragsberechtigtWortlaut (.minderheit 70000000 10000000000000) = .besteht ∧ antragsberechtigtWortlaut (.minderheit 69999999 10000000000000) = .nichtGeregelt ∧
    antragsberechtigtWortlaut .stiftungsbeirat = .nichtGeregelt ∧
    antragsberechtigtMitRechtsprechung .ja .stiftungsbeirat = .besteht ∧ antragsberechtigtMitRechtsprechung .nein .stiftungsbeirat = .nichtGeregelt ∧
    antragsberechtigtMitRechtsprechung .offen .stiftungsbeirat = .offen ∧ antragsberechtigtMitRechtsprechung .ja .vorstandsmitglied = .besteht ∧
    zustaendigkeitGerichtshof true = .besteht ∧ zustaendigkeitGerichtshof false = .nichtGeregelt := by decide

/-- § 245: Die Schwelle der qualifizierten Minderheit beidseitig (EU: 10 % oder 1 400 000 Euro; Drittland: 5 % oder 700 000 Euro) und die Voraussetzungen des Abs 1. -/
theorem konzernpflicht_befreiung_voraussetzungen :
    qualifizierteMinderheit .euOderEwr 10 100 = true ∧ qualifizierteMinderheit .euOderEwr 9 100 = false ∧ qualifizierteMinderheit .euOderEwr 140000000 100000000000 = true ∧
    qualifizierteMinderheit .euOderEwr 139999999 100000000000 = false ∧ qualifizierteMinderheit .drittland 5 100 = true ∧ qualifizierteMinderheit .drittland 4 100 = false ∧
    qualifizierteMinderheit .drittland 70000000 100000000000 = true ∧ qualifizierteMinderheit .drittland 69999999 100000000000 = false ∧
    voraussetzungAbs1 true .euOderEwr 1000 false .ja = .ja ∧ voraussetzungAbs1 true .euOderEwr 900 true .ja = .ja ∧ voraussetzungAbs1 true .euOderEwr 900 false .ja = .nein ∧
    voraussetzungAbs1 true .euOderEwr 899 true .ja = .nein ∧ voraussetzungAbs1 true .euOderEwr 500 false .nein = .ja ∧ voraussetzungAbs1 true .drittland 1000 false .ja = .nein ∧
    voraussetzungAbs1 true .drittland 1000 false .nein = .ja ∧ voraussetzungAbs1 false .euOderEwr 1000 false .nein = .nein ∧ voraussetzungAbs1 true .drittland 0 false .offen = .offen := by decide

/-- § 245 Abs 1 Z 1 lit c und Z 2: Das Verlangen „spätestens sechs Monate vor dem Ablauf“ des Konzerngeschäftsjahrs 31. 12. 2026: am 30. 6. 2026 und früher rechtzeitig (`ja`), am 2. 7. 2026 nicht mehr (`nein`); dazwischen entscheidet die Lesart der Monatsrechnung. -/
theorem konzernpflicht_verlangen :
    verlangenRechtzeitig ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ = .ja ∧ verlangenRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 12, 31⟩ = .ja ∧ verlangenRechtzeitig ⟨2026, 7, 2⟩ ⟨2026, 12, 31⟩ = .nein := by decide +kernel

/-- § 245 Abs 2 und 3: Alle fünf Voraussetzungen sind nötig; die Befreiung besteht nur bei Abs 1 und Abs 2 vollständig; kapitalmarktorientiert ausgeschlossen. -/
theorem konzernpflicht_befreiung :
    voraussetzungenAbs2 .ja .ja .ja .ja .ja = .ja ∧ voraussetzungenAbs2 .ja .ja .nein .ja .ja = .nein ∧ voraussetzungenAbs2 .ja .offen .ja .ja .ja = .offen ∧
    befreiung false .ja .ja = .besteht ∧ befreiung true .ja .ja = .ausgeschlossen ∧ befreiung false .ja .nein = .ausgeschlossen ∧ befreiung false .nein .ja = .nichtGeregelt ∧
    befreiung false .offen .ja = .offen ∧ befreiung false .ja .offen = .offen ∧ befreiung false .nein .nein = .ausgeschlossen := by decide

/-- § 245a: Pflicht, Wahlrecht und Hinweis. -/
theorem konzernpflicht_standards :
    internationaleStandardsPflicht true = .besteht ∧ internationaleStandardsPflicht false = .nichtGeregelt ∧
    internationaleStandardsWahlrecht false = .besteht ∧ internationaleStandardsWahlrecht true = .nichtGeregelt ∧
    hinweisBeiOffenlegung true = .besteht ∧ hinweisBeiOffenlegung false = .nichtGeregelt := by decide

/-- § 246 Abs 1: Die Schwellen beidseitig, mit zwei von drei Merkmalen: Bilanzsumme und Umsatz im Rahmen reichen auch bei zu vielen Arbeitnehmern; ein Merkmal allein genügt nicht. Die Werte ab 2024 sind höher. -/
theorem konzernpflicht_schwellen :
    merkmaleZutreffen bruttoBis2023 2400000000 4800000000 251 = true ∧ merkmaleZutreffen bruttoBis2023 2400000001 4800000000 250 = true ∧
    merkmaleZutreffen bruttoBis2023 2400000001 4800000001 250 = false ∧ merkmaleZutreffen bruttoBis2023 2400000001 4800000000 251 = false ∧
    merkmaleZutreffen bruttoBis2023 2400000000 4800000001 251 = false ∧ merkmaleZutreffen nettoBis2023 2000000000 4000000000 251 = true ∧
    merkmaleZutreffen nettoBis2023 2000000001 4000000001 250 = false ∧ merkmaleZutreffen bruttoAb2024 3000000000 6000000000 251 = true ∧
    merkmaleZutreffen bruttoBis2023 3000000000 6000000000 251 = false ∧ merkmaleZutreffen nettoAb2024 2500000000 5000000000 251 = true ∧
    merkmaleZutreffen nettoBis2023 2500000000 5000000000 251 = false := by decide

/-- § 246 Abs 1 bis 4: Befreiung beidseitig, Stufe nach RS0125598 (nur ein Wechsel bei zwei übereinstimmenden Stichtagen), Ausschluss bei Unternehmen von öffentlichem Interesse im Verbund. -/
theorem konzernpflicht_groessenbefreiung :
    befreitNachMerkmalen true true false false = true ∧ befreitNachMerkmalen true false false false = false ∧ befreitNachMerkmalen false false true true = true ∧
    befreitNachMerkmalen true false false true = false ∧
    wirksamBefreit false true true = true ∧ wirksamBefreit false false true = false ∧ wirksamBefreit true true false = true ∧ wirksamBefreit true false false = false ∧
    wirksamBefreit true false true = true ∧ wirksamBefreit false true false = false ∧
    groessenbefreiung false true = .besteht ∧ groessenbefreiung true true = .ausgeschlossen ∧ groessenbefreiung false false = .nichtGeregelt ∧
    schwellenFuerJahr true bruttoBis2023 bruttoAb2024 = bruttoAb2024 ∧ schwellenFuerJahr false bruttoBis2023 bruttoAb2024 = bruttoBis2023 := by decide

/-- § 246 Abs 1 mit Abs 4: Dieselben Kennzahlen (Bilanzsumme 28 Millionen Euro, Umsatz 55 Millionen Euro, 100 Arbeitnehmer an beiden Stichtagen) erfüllen die Merkmale nach den Schwellen ab 2024, nicht nach denen bis 2023 (die
    Nettokennzahlen liegen weit darüber); zwei überschrittene Merkmale an einem Stichtag verhindern die Befreiung. Welche Schwellen für ein Geschäftsjahr gelten, bleibt Eingabe. -/
theorem konzernpflicht_schwellen_wirkung :
    befreitNachKennzahlen bruttoBis2023 nettoBis2023 ⟨2800000000, 5500000000, 100⟩ ⟨2800000000, 5500000000, 100⟩ ⟨9000000000, 9000000000, 999⟩ ⟨9000000000, 9000000000, 999⟩ = false ∧
    befreitNachKennzahlen bruttoAb2024 nettoAb2024 ⟨2800000000, 5500000000, 100⟩ ⟨2800000000, 5500000000, 100⟩ ⟨9000000000, 9000000000, 999⟩ ⟨9000000000, 9000000000, 999⟩ = true ∧
    befreitNachKennzahlen bruttoAb2024 nettoAb2024 ⟨2800000000, 5500000000, 100⟩ ⟨3100000000, 6100000000, 100⟩ ⟨9000000000, 9000000000, 999⟩ ⟨9000000000, 9000000000, 999⟩ = false ∧
    befreitNachKennzahlen bruttoAb2024 nettoAb2024 ⟨9000000000, 9000000000, 999⟩ ⟨9000000000, 9000000000, 999⟩ ⟨2400000000, 4900000000, 100⟩ ⟨2400000000, 4900000000, 100⟩ = true ∧
    befreitNachKennzahlen bruttoBis2023 nettoBis2023 ⟨9000000000, 9000000000, 999⟩ ⟨9000000000, 9000000000, 999⟩ ⟨2400000000, 4900000000, 100⟩ ⟨2400000000, 4900000000, 100⟩ = false ∧
    befreitNachKennzahlen bruttoAb2024 nettoAb2024 ⟨9000000000, 9000000000, 999⟩ ⟨9000000000, 9000000000, 999⟩ ⟨9000000000, 4900000000, 100⟩ ⟨9000000000, 4900000000, 100⟩ = true := by decide

/-- § 247 und § 249: Einbeziehung, Konsolidierungskreis, Verzicht. -/
theorem konzernpflicht_einbeziehung :
    einbeziehung false = .besteht ∧ einbeziehung true = .ausgeschlossen ∧
    aenderungKonsolidierungskreis .nein = .nein ∧ aenderungKonsolidierungskreis .ja = .offen ∧ aenderungKonsolidierungskreis .offen = .offen ∧
    vergleichbarkeitsangaben .ja = .besteht ∧ vergleichbarkeitsangaben .nein = .nichtGeregelt ∧ auskunftVerlangen .ja = .besteht ∧ auskunftVerlangen .nein = .nichtGeregelt ∧
    verzichtNachAbs1 .nein .ja .nein = .besteht ∧ verzichtNachAbs1 .nein .nein .nein = .nichtGeregelt ∧ verzichtNachAbs1 .offen .nein .nein = .offen ∧
    verzichtNachAbs2 .nein .nein = .besteht ∧ verzichtNachAbs2 .nein .ja = .ausgeschlossen ∧ verzichtNachAbs2 .ja .nein = .nichtGeregelt ∧ verzichtNachAbs2 .offen .nein = .offen ∧
    pflichtEntfaellt .ja = .besteht ∧ pflichtEntfaellt .nein = .nichtGeregelt ∧
    begruendungGenuegt true .ja = .nein ∧ begruendungGenuegt false .ja = .offen ∧ begruendungGenuegt false .nein = .nein ∧ begruendungGenuegt false .offen = .offen ∧
    angabeort true = .konzernanhang ∧ angabeort false = .anhangJahresabschlussMutter := by decide

/-- Die Ergebnisse, die von einer Wertung abhängen, sind monoton. -/
theorem konzernpflicht_monoton :
    Monoton (aenderungKonsolidierungskreis) ∧ Monoton (antragsberechtigtMitRechtsprechung · .stiftungsbeirat) ∧ Monoton pflichtEntfaellt ∧ Monoton vergleichbarkeitsangaben := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro a a' h <;> rcases (h : Wertung.Verfeinert a a') with h | h <;> subst h <;> first | exact Or.inl rfl | exact Or.inr rfl

/-- § 244 Abs 2 Z 1 bis 4: Die Beherrschung folgt aus jedem einzelnen der vier Merkmale (Mehrheit der Stimmrechte, Z 2, Z 3, Z 4) und fehlt, wenn keines vorliegt; offen, wenn nur eine Wertung offen bleibt. -/
theorem konzernpflicht_beherrschung :
    beherrschung ⟨51, 0, 0, 0, 100, 0⟩ .nein .nein .nein = .ja ∧ beherrschung ⟨10, 0, 0, 0, 100, 0⟩ .ja .nein .nein = .ja ∧ beherrschung ⟨10, 0, 0, 0, 100, 0⟩ .nein .ja .nein = .ja ∧
    beherrschung ⟨10, 0, 0, 0, 100, 0⟩ .nein .nein .ja = .ja ∧ beherrschung ⟨10, 0, 0, 0, 100, 0⟩ .nein .nein .nein = .nein ∧ beherrschung ⟨10, 0, 0, 0, 100, 0⟩ .offen .nein .nein = .offen ∧
    beherrschung ⟨10, 0, 0, 0, 100, 0⟩ .nein .nein .offen = .offen ∧ beherrschung ⟨10, 0, 0, 0, 100, 0⟩ .ja .nein .offen = .ja ∧ beherrschung ⟨51, 0, 0, 0, 100, 0⟩ .offen .offen .offen = .ja := by decide

/-- § 244 Abs 7, § 245: Die Minderheitsgrenzen auch knapp daneben: Anteil 5 bei Nennkapital 101 (weniger als ein Zwanzigstel), Anteil 10 bei Nennkapital 101 (weniger als zehn Prozent), Anteil 5 bei Nennkapital 101 im Drittland. -/
theorem konzernpflicht_minderheit_knapp :
    antragsberechtigtWortlaut (.minderheit 5 101) = .nichtGeregelt ∧ qualifizierteMinderheit .euOderEwr 10 101 = false ∧ qualifizierteMinderheit .drittland 5 101 = false ∧
    qualifizierteMinderheit .euOderEwr 10 100 = true ∧ qualifizierteMinderheit .drittland 5 100 = true := by decide

/-- § 245 Abs 2: Jede der fünf Voraussetzungen zählt für sich (z. B. Z 4 nein bei Z 5 ja ist nein). -/
theorem konzernpflicht_voraussetzungen_je :
    voraussetzungenAbs2 .ja .ja .ja .nein .ja = .nein ∧ voraussetzungenAbs2 .ja .ja .ja .ja .nein = .nein ∧ voraussetzungenAbs2 .nein .ja .ja .ja .ja = .nein ∧
    voraussetzungenAbs2 .ja .nein .ja .ja .ja = .nein ∧ voraussetzungenAbs2 .ja .ja .nein .ja .ja = .nein := by decide

/-- § 246 Abs 1: Die vier Schwellensätze mit den Werten des Gesetzes und der Anmerkungen (Cent): je Merkmal an der Grenze (eben noch zutreffend) und einen Cent beziehungsweise Arbeitnehmer darüber; die beiden anderen Merkmale sind jeweils überschritten, sodass nur das geprüfte den Ausschlag gibt. -/
theorem konzernpflicht_schwellen_grenzen :
    merkmaleZutreffen bruttoBis2023 2400000000 4800000001 251 = false ∧ merkmaleZutreffen bruttoBis2023 2400000000 4800000000 251 = true ∧
    merkmaleZutreffen bruttoBis2023 2400000001 4800000000 251 = false ∧ merkmaleZutreffen bruttoBis2023 2400000001 4800000001 250 = false ∧
    merkmaleZutreffen bruttoBis2023 2400000001 4800000000 250 = true ∧ merkmaleZutreffen bruttoBis2023 2400000000 4800000001 250 = true ∧
    merkmaleZutreffen nettoBis2023 2000000000 4000000001 251 = false ∧ merkmaleZutreffen nettoBis2023 2000000000 4000000000 251 = true ∧
    merkmaleZutreffen nettoBis2023 2000000001 4000000000 251 = false ∧ merkmaleZutreffen nettoBis2023 2000000001 4000000001 250 = false ∧
    merkmaleZutreffen nettoBis2023 2000000001 4000000000 250 = true ∧ merkmaleZutreffen nettoBis2023 2000000000 4000000001 250 = true ∧
    merkmaleZutreffen bruttoAb2024 3000000000 6000000001 251 = false ∧ merkmaleZutreffen bruttoAb2024 3000000000 6000000000 251 = true ∧
    merkmaleZutreffen bruttoAb2024 3000000001 6000000000 251 = false ∧ merkmaleZutreffen bruttoAb2024 3000000001 6000000001 250 = false ∧
    merkmaleZutreffen bruttoAb2024 3000000001 6000000000 250 = true ∧ merkmaleZutreffen bruttoAb2024 3000000000 6000000001 250 = true ∧
    merkmaleZutreffen nettoAb2024 2500000000 5000000001 251 = false ∧ merkmaleZutreffen nettoAb2024 2500000000 5000000000 251 = true ∧
    merkmaleZutreffen nettoAb2024 2500000001 5000000000 251 = false ∧ merkmaleZutreffen nettoAb2024 2500000001 5000000001 250 = false ∧
    merkmaleZutreffen nettoAb2024 2500000001 5000000000 250 = true ∧ merkmaleZutreffen nettoAb2024 2500000000 5000000001 250 = true := by decide

end AustrianLawLean.UGB.KonzernabschlussPflicht
