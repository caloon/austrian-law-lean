import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Beendigung
import AustrianLawLean.StPO.Wirtschaftsstaatsanwaltschaft

/-!
# Gerichte und sachliche Zuständigkeit im Hauptverfahren (§§ 29, 30, 31, 32, 32a StPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 29 (`NOR40105970`), § 30 (`NOR40256408`), § 31 (`NOR40279849`), § 32 (`NOR40279850`), § 32a (`NOR40123706`). Die §§ 31 und 32 gehören nicht zur Paketliste (sie waren über andere Module schon als Dokument erfasst, aber nie Stelle für Stelle gerechnet); sie sind hier mitgenommen, weil § 11 Abs 1 und die §§ 32a, 33 und 38 auf sie verweisen.

Das Modul rechnet, **welches Gericht** (`Gerichtsstufe`) in welchem Abschnitt tätig ist (§ 29 Abs 1), **welcher Spruchkörper** im Hauptverfahren sachlich zuständig ist (Bezirksgericht, Einzelrichter des Landesgerichts, Schöffengericht, Geschworenengericht; §§ 30, 31 Abs 2 bis 4, mit der Strafdrohung nach § 29 Abs 2), **wie er besetzt ist** (§ 32) und wie sich die besonderen Gerichtsabteilungen für Wirtschaftsstrafsachen in Wien einfügen (§ 32a). Die Zuständigkeiten des Landesgerichts im Ermittlungsverfahren (§ 31 Abs 1), für Beschwerden (Abs 5) und als Rechtsmittelsenat (Abs 6) stehen als Aufzählung der Aufgaben (`Landesgerichtsaufgabe`).

Zitate:
* **§ 29 StPO:**
  * § 29 Abs 1 Satz 1: „Als Gerichte sind im Strafverfahren tätig:“
  * § 29 Abs 1 Z 1: „Bezirksgerichte im Hauptverfahren,“
  * § 29 Abs 1 Z 2: „Landesgerichte im Ermittlungsverfahren, im Hauptverfahren und im Rechtsmittelverfahren,“
  * § 29 Abs 1 Z 3: „Oberlandesgerichte und der Oberste Gerichtshof im Rechtsmittelverfahren sowie auf Grund besonderer Bestimmungen.“
  * § 29 Abs 2: „Soweit sich die Zuständigkeit der Gerichte nach der Höhe der angedrohten Freiheitsstrafe richtet, sind die Beschränkung der Strafbemessung durch § 287 Abs. 1 letzter Satz StGB und die Möglichkeit einer Überschreitung des Höchstmaßes der Strafe nach § 313 StGB bei der Bestimmung der sachlichen Zuständigkeit zu berücksichtigen.“
* **§ 30 StPO:**
  * § 30 Abs 1 Satz 1: „Dem Bezirksgericht obliegt das Hauptverfahren wegen Straftaten, die nur mit einer Geldstrafe oder mit einer Geldstrafe und einer ein Jahr nicht übersteigenden Freiheitsstrafe oder nur mit einer solchen Freiheitsstrafe bedroht sind, mit Ausnahme“
  * § 30 Abs 1 Z 1: „des Vergehens der Nötigung (§ 105 StGB),“
  * § 30 Abs 1 Z 2: „des Vergehens der gefährlichen Drohung (§ 107 StGB),“
  * § 30 Abs 1 Z 3: „des Vergehens der beharrlichen Verfolgung (§ 107a StGB),“
  * § 30 Abs 1 Z 3a: „des Vergehens der fortdauernden Belästigung im Wege einer Telekommunikation oder eines Computersystems (§ 107c StGB),“
  * § 30 Abs 1 Z 3b: „des Vergehens der Geschenkannahme durch Machthaber (§ 153a StGB),“
  * § 30 Abs 1 Z 3c: „des Vergehens des Vorenthaltens von Dienstnehmerbeiträgen zur Sozialversicherung (§ 153c StGB),“
  * § 30 Abs 1 Z 4: „des Vergehens der grob fahrlässigen Beeinträchtigung von Gläubigerinteressen (§ 159 StGB),“
  * § 30 Abs 1 Z 5: „des Vergehens des fahrlässigen unerlaubten Umganges mit Kernmaterial, radioaktiven Stoffen oder Strahleneinrichtungen (§ 177c StGB),“
  * § 30 Abs 1 Z 5a: „des Vergehens des vorsätzlichen unerlaubten Umgangs mit Stoffen, die zum Abbau der Ozonschicht beitragen (§ 177d StGB),“
  * § 30 Abs 1 Z 5b: „des Vergehens des grob fahrlässigen unerlaubten Umgangs mit Stoffen, die zum Abbau der Ozonschicht beitragen (§ 177e StGB),“
  * § 30 Abs 1 Z 6: „des Vergehens der fahrlässigen Beeinträchtigung der Umwelt (§ 181 StGB),“
  * § 30 Abs 1 Z 6a: „des Vergehens des vorsätzlichen umweltgefährdenden Behandelns und Verbringens von Abfällen (§ 181b Abs. 3 StGB),“
  * § 30 Abs 1 Z 7: „des Vergehens des fahrlässigen umweltgefährdenden Behandelns von Abfällen (§ 181c StGB),“
  * § 30 Abs 1 Z 8: „des Vergehens des grob fahrlässigen umweltgefährdenden Betreibens von Anlagen (§ 181e StGB),“
  * § 30 Abs 1 Z 8a: „des Vergehens der grob fahrlässigen Schädigung des Tier- oder Pflanzenbestandes (§ 181g StGB),“
  * § 30 Abs 1 Z 8b: „des Vergehens der grob fahrlässigen Schädigung von Lebensräumen in geschützten Gebieten (§ 181i StGB)“
  * § 30 Abs 1 Z 9a: „des Vergehens der staatsfeindlichen Bewegung (§ 247a Abs. 2 StGB),“
  * § 30 Abs 1 Z 9b: „des Vergehens der Verhetzung (§ 283 Abs. 4),“
  * § 30 Abs 1 Z 9c: „des Vergehens der religiös motivierten extremistischen Verbindung (§ 247b Abs. 2 StGB) und“
  * § 30 Abs 1 Z 10: „der Vergehen, für die auf Grund besonderer Bestimmungen das Landesgericht zuständig ist.“
  * § 30 Abs 2: „Das Bezirksgericht entscheidet durch Einzelrichter.“
* **§ 31 StPO:**
  * § 31 Abs 1 Satz 1: „Dem Einzelrichter des Landesgerichts obliegt im Ermittlungsverfahren“
  * § 31 Abs 1 Z 1: „die Aufnahme von Beweisen gemäß § 104,“
  * § 31 Abs 1 Z 2: „das Verfahren zur Entscheidung über Anträge auf Beschlagnahme, Verwertung sichergestellter oder beschlagnahmter Vermögenswerte und auf Verhängung und Fortsetzung der Untersuchungshaft sowie über Anträge auf Bewilligung anderer Zwangsmittel (§ 105),“
  * § 31 Abs 1 Z 3: „die Entscheidung über Einsprüche wegen behaupteter Verletzung eines subjektiven Rechts durch die Staatsanwaltschaft oder die Kriminalpolizei (§§ 106 und 107),“
  * § 31 Abs 1 Z 4: „die Entscheidung über Anträge auf Einstellung des Ermittlungsverfahrens (§ 108),“
  * § 31 Abs 1 Z 6: „das Verfahren zur Entscheidung über Anträge auf Anordnungen zur Ausforschung des Beschuldigten (§ 71 Abs. 1 zweiter Satz),“
  * § 31 Abs 1 Z 7: „die Bestimmung des Beitrages zu den Kosten der Verteidigung im Ermittlungsverfahren (§ 196a).“
  * § 31 Abs 2 Satz 1: „Dem Landesgericht als Geschworenengericht obliegt das Hauptverfahren wegen“
  * § 31 Abs 2 Z 1: „Straftaten, die mit lebenslanger oder einer Freiheitsstrafe bedroht sind, deren Untergrenze mehr als fünf Jahre und deren Obergrenze mehr als zehn Jahre beträgt,“
  * § 31 Abs 2 Z 2: „des Verbrechens der Überlieferung an eine ausländische Macht (§ 103 StGB),“
  * § 31 Abs 2 Z 3: „der Verbrechen des Hochverrats (§ 242 StGB) und der Vorbereitung des Hochverrats (§ 244 StGB),“
  * § 31 Abs 2 Z 4: „des Verbrechens oder Vergehens staatsfeindlicher Verbindungen (§ 246 StGB),“
  * § 31 Abs 2 Z 5: „des Vergehens der Herabwürdigung des Staates und seiner Symbole (§ 248 StGB),“
  * § 31 Abs 2 Z 6: „der Verbrechen des Angriffs auf oberste Staatsorgane (§§ 249 bis 251 StGB),“
  * § 31 Abs 2 Z 7: „der Verbrechen und Vergehen des Landesverrats (§§ 252 bis 258 StGB),“
  * § 31 Abs 2 Z 8: „des Vergehens bewaffneter Verbindungen (§ 279 StGB),“
  * § 31 Abs 2 Z 9: „des Vergehens des Ansammelns von Kampfmitteln (§ 280 StGB),“
  * § 31 Abs 2 Z 10: „der Verbrechen und Vergehen der Störung der Beziehungen zum Ausland (§§ 316 bis 320 StGB),“
  * § 31 Abs 2 Z 10a: „des Verbrechens der Aggression (§ 321k StGB),“
  * § 31 Abs 2 Z 11: „des Vergehens der Aufforderung zu mit Strafe bedrohten Handlungen und der Gutheißung mit Strafe bedrohter Handlungen (§ 282 StGB) sowie des Vergehens der Unterlassung der Verhinderung einer mit Strafe bedrohten Handlung (§ 286 StGB), wenn die Tat mit Beziehung auf eine der unter Z 2 bis 10a angeführten strafbaren Handlungen begangen worden ist, und“
  * § 31 Abs 2 Z 12: „strafbarer Handlungen, für die es auf Grund besonderer Bestimmungen zuständig ist.“
  * § 31 Abs 3 Satz 1: „Dem Landesgericht als Schöffengericht obliegt, soweit es nicht als Geschworenengericht zuständig ist, das Hauptverfahren wegen“
  * § 31 Abs 3 Z 1: „Straftaten, die mit einer fünf Jahre übersteigenden Freiheitsstrafe bedroht sind,“
  * § 31 Abs 3 Z 2: „der Verbrechen der Tötung auf Verlangen (§ 77 StGB), der Mitwirkung am Selbstmord (§ 78 StGB) und der Tötung eines Kindes bei der Geburt (§ 79 StGB),“
  * § 31 Abs 3 Z 3: „der Verbrechen des räuberischen Diebstahls (§ 131 StGB), der Gewaltanwendung eines Wilderers (§ 140 StGB) und des minderschweren Raubes (§ 142 Abs. 2 StGB),“
  * § 31 Abs 3 Z 4: „der Verbrechen der geschlechtlichen Nötigung (§ 202 StGB), des sexuellen Missbrauchs einer wehrlosen Person (§ 205 StGB) und des sexuellen Missbrauchs von Unmündigen (§ 207 StGB),“
  * § 31 Abs 3 Z 5: „des Vergehens der schweren gemeinschaftlichen Gewalt und des Verbrechens oder Vergehens des Landzwangs (§§ 274 und 275 StGB),“
  * § 31 Abs 3 Z 6: „des Verbrechens des Missbrauchs der Amtsgewalt (§ 302 StGB),“
  * § 31 Abs 3 Z 6a: „des Vergehens des schweren Diebstahls (§ 128 Abs. 1 Z 5 StGB), des Verbrechens des gewerbsmäßig schweren Diebstahls (§ 130 Abs. 2 erster Fall StGB), der Vergehen der Entziehung von Energie (§ 132 Abs. 2 erster Fall StGB), der Veruntreuung (§ 133 Abs. 2 erster Fall StGB), des schweren Betrugs (§ 147 Abs. 2 StGB), des betrügerischen Datenverarbeitungsmißbrauchs (§ 148a Abs. 2 zweiter Fall StGB), der Untreue (§ 153 Abs. 3 erster Fall StGB), der Verbrechen der betrügerischen Krida (§ 156 Abs. 1 StGB) und der Schädigung fremder Gläubiger (§ 157 StGB), wenn der durch die Tat herbeigeführte Schaden 100 000 Euro übersteigt oder die Tat in Bezug auf einen 100 000 Euro übersteigenden Wert des Vorteils begangen wurde oder sich jeweils der Vorsatz darauf erstreckt,“
  * § 31 Abs 3 Z 7: „strafbarer Handlungen, für die es auf Grund besonderer Bestimmungen zuständig ist.“
  * § 31 Abs 4 Satz 1: „Dem Einzelrichter des Landesgerichts obliegt, soweit nicht das Landesgericht als Geschworenen- oder Schöffengericht zuständig ist, das Hauptverfahren wegen“
  * § 31 Abs 4 Z 1: „Straftaten, die mit einer ein Jahr übersteigenden Freiheitsstrafe bedroht sind,“
  * § 31 Abs 4 Z 2: „der im § 30 Abs. 1 Z 1 bis 9c angeführten Vergehen,“
  * § 31 Abs 4 Z 3: „Straftaten, für die der Einzelrichter des Landesgerichts auf Grund besonderer Bestimmungen zuständig ist.“
  * § 31 Abs 5 Satz 1: „Dem Einzelrichter des Landesgerichts obliegt das Verfahren über Beschwerden gegen Entscheidungen“
  * § 31 Abs 5 Z 1: „über die Kosten des Strafverfahrens nach dem 18. Hauptstück und“
  * § 31 Abs 5 Z 2: „über die Bestimmung der Gebühren der Sachverständigen und Dolmetscher nach dem Gebührenanspruchsgesetz, BGBl. Nr. 136/1975.“
  * § 31 Abs 6 Satz 1: „Dem Landesgericht als Senat von drei Richtern obliegt“
  * § 31 Abs 6 Z 1: „das Verfahren über Rechtsmittel und Rechtsbehelfe gegen Urteile und gegen andere als in Abs. 5 angeführte Beschlüsse des Bezirksgerichts und über einen Kompetenzkonflikt untergeordneter Bezirksgerichte (§ 38),“
  * § 31 Abs 6 Z 2: „die Entscheidung über einen Antrag auf Wiederaufnahme nach § 357, soweit nicht das Bezirksgericht (§ 480) oder der Einzelrichter (§ 490) zuständig ist, und über Beschlüsse nach § 495 in den Fällen, in denen nach § 494a Abs. 2 eine Zuständigkeit des Einzelrichters ausgeschlossen wäre, und“
  * § 31 Abs 6 Z 3: „die Entscheidung über Anträge auf Fortführung (§§ 195 und 209a Abs. 6) und Anträge auf Verfolgung (§ 197c).“
* **§ 32 StPO:**
  * § 32 Abs 1 Satz 1: „Das Landesgericht als Geschworenengericht setzt sich aus dem Schwurgerichtshof und der Geschworenenbank zusammen.“
  * § 32 Abs 1 Satz 2: „Der Schwurgerichtshof besteht aus drei Richtern, die Geschworenenbank ist mit acht Geschworenen besetzt.“
  * § 32 Abs 1 Satz 3: „Das Landesgericht als Schöffengericht besteht – ausgenommen den Fall des Abs. 1a – aus einem Richter und zwei Schöffen.“
  * § 32 Abs 1a Satz 1: „Das Landesgericht als Schöffengericht besteht aus zwei Richtern und zwei Schöffen im Hauptverfahren wegen folgender Straftaten:“
  * § 32 Abs 1a Z 1: „Totschlag (§ 76 StGB);“
  * § 32 Abs 1a Z 2: „Schwerer Raub (§ 143 StGB) und andere strafbare Handlungen gegen fremdes Vermögen, soweit die Höhe der Strafdrohung von dem ziffernmäßig bestimmten Wert der Sache, gegen die sich die Handlung richtet, oder von der ziffernmäßig bestimmten Höhe des Schadens abhängt, den die Handlung verursacht oder auf den sich der Vorsatz erstreckt, sofern die Werte oder Schadensbeträge 1 000 000 Euro übersteigen;“
  * § 32 Abs 1a Z 3: „Brandstiftung (§ 169 StGB), vorsätzliche Gefährdung durch Kernenergie oder ionisierende Strahlen (§ 171 StGB), vorsätzliche Gefährdung durch Sprengmittel (§ 173 StGB), vorsätzliche Gemeingefährdung (§ 176 StGB) und Herstellung und Verbreitung von Massenvernichtungswaffen (§ 177a StGB);“
  * § 32 Abs 1a Z 4: „Vergewaltigung (§ 201 StGB), Schwerer sexueller Missbrauch von Unmündigen (§ 206 StGB) und die in § 31 Abs. 3 Z 4 genannten Verbrechen;“
  * § 32 Abs 1a Z 5: „Missbrauch der Amtsgewalt gemäß § 302 Abs. 2 zweiter Satz StGB und Straftaten nach den §§ 304 und 307 StGB, soweit dem Angeklagten die Herbeiführung eines 100 000 Euro übersteigenden Schadens oder die Begehung der Tat in Bezug auf einen 100 000 Euro übersteigenden Vorteil zur Last gelegt wird oder sich jeweils der Vorsatz darauf erstreckt;“
  * § 32 Abs 1a Z 6: „Finanzvergehen, soweit der angelastete strafbestimmende Wertbetrag 1 000 000 Euro übersteigt oder sich der Vorsatz darauf erstreckt;“
  * § 32 Abs 1a Z 7: „Terroristische Vereinigung (§ 278b StGB);“
  * § 32 Abs 1a Z 8: „die in die Zuständigkeit des Landesgerichts als Schöffengericht fallenden Verbrechen nach dem 25. Abschnitt des Strafgesetzbuchs.“
  * § 32 Abs 1b Satz 1: „Ein Besetzungsmangel nach Abs. 1a kann nur geltend gemacht werden, wenn die Staatsanwaltschaft in der Anklageschrift oder der Angeklagte innerhalb der Einspruchsfrist (§ 213 Abs. 2) eine solche Besetzung verlangt hat.“
  * § 32 Abs 1b Satz 2: „Wurde ein solches Verlangen rechtzeitig gestellt, so ist das Landesgericht als Schöffengericht unabhängig von den Voraussetzungen des Abs. 1a mit zwei Richtern und zwei Schöffen zu besetzen.“
  * § 32 Abs 2: „Liegt dem Angeklagten die Begehung einer strafbaren Handlung nach den §§ 201 bis 207 StGB zur Last, so müssen dem Geschworenengericht mindestens zwei Geschworene, dem Schöffengericht mindestens ein Richter oder Schöffe des Geschlechtes des Angeklagten sowie dem Geschworenengericht mindestens zwei Geschworene, dem Schöffengericht mindestens ein Richter oder Schöffe des Geschlechtes jener Person angehören, die durch die Straftat in ihrer Geschlechtssphäre verletzt worden sein könnte.“
  * § 32 Abs 3: „Soweit in diesem Gesetz nichts anderes bestimmt wird, entscheidet außerhalb der Hauptverhandlung der Vorsitzende allein.“
  * § 32 Abs 4 Satz 1: „Die Geschworenen werden in dem vom Gesetz (15. Hauptstück) vorgesehenen Umfang tätig; die Schöffen üben in der Hauptverhandlung das Richteramt im vollen Umfang aus.“
  * § 32 Abs 4 Satz 2: „Soweit im Einzelnen nichts anderes bestimmt wird, sind die für Richter geltenden Vorschriften auch auf Geschworene und Schöffen anzuwenden.“
  * § 32 Abs 4 Satz 3: „Die Voraussetzungen und das Verfahren zur Berufung von Geschworenen und Schöffen sind im Geschworenen- und Schöffengesetz 1990, BGBl. Nr. 256, geregelt.“
* **§ 32a StPO:**
  * § 32a Abs 1: „Den beim Landesgericht für Strafsachen Wien eingerichteten besonderen Gerichtsabteilungen (§ 32a GOG) obliegt für das gesamte Bundesgebiet die Führung des Hauptverfahrens auf Grund von Anklagen wegen der in § 20a genannten Straftaten, soweit eine Delegierung gemäß § 39 Abs. 1a erfolgt ist.“
  * § 32a Abs 2 Satz 1: „Nach den Bestimmungen der §§ 31 und 32 entscheidet das Landesgericht durch Einzelrichter oder als Geschworenen- und Schöffengericht.“
  * § 32a Abs 2 Satz 2: „§ 213 Abs. 6 zweiter und dritter Satz sind nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 29: 4 Treffer, § 30: 1, § 32a: 0; alle gelesen). **§§ 31 und 32: nicht abgefragt** (nicht Teil der Paketliste). Nicht abgefragt: VwGH und VfGH. Zu § 32a ist im RIS nichts verzeichnet; das heißt nicht, dass es keine Rechtsprechung gibt.
Gelesen und nicht übernommen: § 29 RS0096412 und RS0096487 (Beschwerderecht des Staatsanwalts, kein Bezug zur Zuständigkeit), RI0000011 (Richteramtsanwärter als Sitzungsvertreter, Rechtssatz des Oberlandesgerichts Innsbruck ohne Bezug zu den Gerichten des § 29); § 30 RS0096415 (der Rechtssatz betrifft den Zuständigkeitsstreit zwischen Staatsanwaltschaften nach der alten Fassung des § 30, die es heute als § 28 gibt).

* **OGH RS0127776** (`ECLI:AT:OGH0002:2012:RS0127776`): »Die Möglichkeit einer Überschreitung des Höchstmaßes der Strafe nach § 39 StGB ist bei der Bestimmung der sachlichen Zuständigkeit bereits seit dem am 17. Juni 2009 kundgemachten Budgetbegleitgesetz 2009, BGBl I 2009/52, nicht mehr zu berücksichtigen.« Das Modell rechnet deshalb nur mit der Möglichkeit nach dem Paragraphen 313 StGB (so nennt es § 29 Abs 2 im geltenden Wortlaut); die Erhöhung wegen Rückfalls kommt nicht vor (die Anklagetat hat kein Feld dafür).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Tätig sind‘ (§ 29 Abs 1):** Der Text zählt die Gerichte je Abschnitt auf, sagt aber nicht ausdrücklich ‚nur‘. Das Modell liest die Aufzählung als Zuweisung und gibt für andere Paarungen (etwa Bezirksgericht im Ermittlungsverfahren) ‚nicht geregelt‘, nicht ‚ausgeschlossen‘ (`taetigImAbschnitt`).
* **Zusammenrechnung der Strafdrohung (§ 29 Abs 2):** Die Möglichkeit der Überschreitung nach § 313 StGB hängt an einer Wertung (Ausnützung der Amtsstellung); das Modell rechnet beide Ausgänge und gibt ‚offen‘, wenn sie auseinandergehen (`drohungUeber`). Dass sich die Strafdrohung bei der Hälfte auf Monate rundet, sagt der Text nicht; die Schwellen (12, 60, 120 Monate) liegen so, dass die Rundung nichts ändert (Rechnung mit der doppelten Zahl, `ueber_halbmonate`).
* **‚Einzelrichter‘ und ‚Vergehen‘ in Abs 4 Z 2 (§ 31):** Z 2 nennt die Vergehen des § 30 Abs 1 Z 1 bis 9c; ob die Tat ein Vergehen ist, folgt aus der Strafdrohung (§ 17 StGB), die das Modell nicht noch einmal prüft: Eine Tat mit höherer Strafdrohung fällt ohnehin unter Z 1.
* **Katalogstraftaten mit Einschränkung (§ 31 Abs 3 Z 6a, § 32 Abs 1a Z 2, Z 5, Z 6):** Die Beträge (100 000 und 1 000 000 Euro) sind Eingaben in Cent; ‚übersteigt‘ ist echt größer (`betrag_grenze_beispiele`). Ob eine strafbare Handlung gegen fremdes Vermögen eine wertabhängige Strafdrohung hat (Z 2), ist eine Wertung.
* **Schwerer Raub (§ 32 Abs 1a Z 2):** ‚sofern die Werte oder Schadensbeträge 1 000 000 Euro übersteigen‘ bezieht sich nach dem Wortlaut auf die Werte der ‚anderen strafbaren Handlungen‘, deren Strafdrohung vom Wert abhängt; der schwere Raub hat keinen solchen Wert und gehört ohne Betragsgrenze dazu (`besetzung_beispiele`). Die andere Lesart (Betragsgrenze auch beim Raub) ändert nur Raubfälle unter einer Million Euro.
* **‚§§ 201 bis 207‘ (§ 32 Abs 2):** Der Text nennt die Paragraphen 201 bis 207; § 207a (und weitere mit Buchstabenzusatz) liegen nach dem Wortlaut nicht dazwischen; das Modell nimmt nur die Paragraphen ohne Buchstabenzusatz (`geschlechterregelErfuellt`).
* **Das Geschlecht (§ 32 Abs 2):** Der Text nennt das Geschlecht des Angeklagten und der verletzten Person, ohne es aufzuzählen; das Modell vergleicht nur auf Gleichheit (Typparameter).
* **Reihenfolge der Spruchkörper (§ 31 Abs 3 und 4):** ‚soweit es nicht als Geschworenengericht zuständig ist‘ und ‚soweit nicht … als Geschworenen- oder Schöffengericht zuständig ist‘ ordnen die Spruchkörper stufenweise; das Bezirksgericht kommt zuletzt (§ 30 Abs 1 mit den Ausnahmen Z 1 bis 10).

## Befunde

* **Spruchkörper (`zustaendigkeit_genau_einer`, `zustaendigkeit_beispiele`):** Ohne offene Eingaben ist genau ein Spruchkörper zuständig; die Grenzen liegen bei einem Jahr (Einzelrichter ab 13 Monaten Höchstmaß), bei fünf Jahren (Schöffengericht ab 61 Monaten) und beim Geschworenengericht bei einer Untergrenze über fünf und einer Obergrenze über zehn Jahren.
* **Brücke zu `StPO.Beendigung` (`bruecke_spruchkoerper_landesgericht`):** Für Taten ohne Katalog- und Sonderzuständigkeit stimmt die Zuständigkeit mit `Beendigung.spruchkoerperLandesgericht` überein.
* **Besetzung (`besetzung_beispiele`, `besetzungsmangel_nur_bei_verlangen`):** Das Schöffengericht besteht aus einem Richter und zwei Schöffen, bei den Katalogtaten des Abs 1a oder auf rechtzeitiges Verlangen aus zwei Richtern und zwei Schöffen; ein Besetzungsmangel nach Abs 1a kann nur bei rechtzeitigem Verlangen geltend gemacht werden.
* **Brücke zu § 11 Abs 1 (`laienrichter_wirken_wo_besetzt`):** Geschworene und Schöffen wirken genau in den Spruchkörpern mit, in deren Besetzung sie vorgesehen sind.

**Annahmen:** Die Tat ist eine einzelne Anklagetat (mehrere Taten werden einzeln beurteilt; § 37 rechnet den Zusammenhang). Die Paragraphen des StGB sind durch Nummer und Buchstabenzusatz (0 keiner, 1 = a, 2 = b …) angegeben; die Katalogzeilen der §§ 30 bis 32 stehen als Daten. Das 25. Abschnitt des StGB (§§ 321 bis 321k, § 32 Abs 1a Z 8) ist nach der Gliederung des StGB so angenommen (§ 321k ist im RIS gelesen). Besondere Bestimmungen (§ 30 Abs 1 Z 10, § 31 Abs 2 Z 12, Abs 3 Z 7, Abs 4 Z 3) sind Eingabe, nicht aufgezählt.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-19-stpo-paket-02.md`).

## Nicht modelliert

* @nicht-modelliert p32a/abs2/satz2: Der Ausschluss von § 213 Abs 6 zweiter und dritter Satz wirkt nur dort (Hauptverfahren, späteres Paket); hier gibt es keinen Satz, den er ausnehmen könnte.
* @nicht-modelliert p32/abs4/satz3: Verweis auf das Geschworenen- und Schöffengesetz 1990 (anderes Gesetz); das Modell nimmt die Geschworenen und Schöffen als berufen an.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 30, 31, 32, 32a StPO, OGH RS0127776 | `zustaendigkeit_genau_einer`, `zustaendigkeit_beispiele`, `bruecke_spruchkoerper_landesgericht`, `besetzung_beispiele`, `besetzungsmangel_nur_bei_verlangen`

namespace AustrianLawLean.StPO.SachlicheZustaendigkeit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.StGB.AllgemeinerTeil (Strafdrohung)

/-! ## § 29 Abs 1: Gerichte im Strafverfahren -/

/-- Ist ein Gericht dieser Stufe im Abschnitt tätig? Bezirksgerichte im Hauptverfahren, Landesgerichte in allen drei Abschnitten, Oberlandesgerichte und
    der Oberste Gerichtshof im Rechtsmittelverfahren, und diese beiden außerdem auf Grund besonderer Bestimmungen (`besonderBestimmt`). Für alle anderen
    Paarungen sagt der Text nichts (nicht geregelt, kein Umkehrschluss; siehe Spannungen).
    * @key p29/abs1/satz1
    * @key p29/abs1/z1
    * @key p29/abs1/z2
    * @key p29/abs1/z3 -/
def taetigImAbschnitt (g : Gerichtsstufe) (a : Verfahrensabschnitt) (besonderBestimmt : Bool) : Ausgang :=
  match g, a with
  | .bezirksgericht, .hauptverfahren => .besteht
  | .landesgericht, _ => .besteht
  | .oberlandesgericht, .rechtsmittelverfahren => .besteht
  | .obersterGerichtshof, .rechtsmittelverfahren => .besteht
  | .oberlandesgericht, _ => if besonderBestimmt then .besteht else .nichtGeregelt
  | .obersterGerichtshof, _ => if besonderBestimmt then .besteht else .nichtGeregelt
  | _, _ => .nichtGeregelt

/-- Beispiele zu § 29 Abs 1: Bezirksgericht nur im Hauptverfahren (sonst nicht geregelt), Landesgericht überall, Oberlandesgericht und Oberster Gerichtshof im
    Rechtsmittelverfahren und sonst nur bei besonderer Bestimmung. -/
theorem taetig_beispiele :
    taetigImAbschnitt .bezirksgericht .hauptverfahren false = .besteht ∧ taetigImAbschnitt .bezirksgericht .ermittlungsverfahren false = .nichtGeregelt ∧
    taetigImAbschnitt .landesgericht .ermittlungsverfahren false = .besteht ∧ taetigImAbschnitt .landesgericht .rechtsmittelverfahren false = .besteht ∧
    taetigImAbschnitt .oberlandesgericht .rechtsmittelverfahren false = .besteht ∧ taetigImAbschnitt .oberlandesgericht .hauptverfahren false = .nichtGeregelt ∧
    taetigImAbschnitt .oberlandesgericht .hauptverfahren true = .besteht ∧ taetigImAbschnitt .obersterGerichtshof .ermittlungsverfahren true = .besteht := by
  decide

/-- Die besondere Bestimmung ändert die Tätigkeit der Bezirks- und Landesgerichte nicht (für sie nennt § 29 Abs 1 keine solche Ausnahme). -/
theorem besondere_bestimmung_nur_fuer_hoehere (a : Verfahrensabschnitt) (b : Bool) :
    taetigImAbschnitt .bezirksgericht a b = taetigImAbschnitt .bezirksgericht a true ∧
    taetigImAbschnitt .landesgericht a b = taetigImAbschnitt .landesgericht a true := by
  cases a <;> cases b <;> simp [taetigImAbschnitt]

/-! ## § 29 Abs 2: Strafdrohung für die sachliche Zuständigkeit -/

/-- Übersteigt die Strafdrohung die Grenze (in Monaten) bei der Obergrenze? Bei einer lebenslangen immer, bei reiner Geldstrafe und Straflosigkeit nie. Mit
    `nach313` gilt das um die Hälfte erhöhte Höchstmaß, doch nie über 20 Jahre (§ 313 StGB); gerechnet wird mit der doppelten Zahl, damit die halbe Zahl nicht
    rundet (`ueber_halbmonate`).
    * @key p29/abs2 -/
def obergrenzeUeber (d : Strafdrohung) (grenzeMonate : Nat) (nach313 : Bool) : Bool :=
  match d with
  | .straflos => false
  | .nurGeldstrafe => false
  | .lebenslang => true
  | .freiheitsstrafeMonate _ mx => if nach313 then decide (2 * grenzeMonate < min (3 * mx) 480) else decide (grenzeMonate < mx)

/-- Übersteigt die Untergrenze der Freiheitsstrafe die Grenze (in Monaten)? Eine lebenslange Strafe hat keine Untergrenze (Z 1 nennt sie gesondert). -/
def untergrenzeUeber (d : Strafdrohung) (grenzeMonate : Nat) : Bool :=
  match d with
  | .freiheitsstrafeMonate mn _ => decide (grenzeMonate < mn)
  | _ => false

/-- Die Rechnung mit der doppelten Zahl: Bei zwölf Monaten Höchstmaß ergibt die Überschreitung um die Hälfte 18 Monate (über der Grenze von zwölf), bei acht Monaten
    genau zwölf (nicht darüber), bei neun Monaten 13,5 (darüber); das Höchstmaß von 20 Jahren bleibt gedeckelt. -/
theorem ueber_halbmonate :
    obergrenzeUeber (.freiheitsstrafeMonate 0 8) 12 true = false ∧ obergrenzeUeber (.freiheitsstrafeMonate 0 9) 12 true = true ∧
    obergrenzeUeber (.freiheitsstrafeMonate 0 12) 12 false = false ∧ obergrenzeUeber (.freiheitsstrafeMonate 0 13) 12 false = true ∧
    obergrenzeUeber (.freiheitsstrafeMonate 0 200) 240 true = false ∧ obergrenzeUeber (.freiheitsstrafeMonate 0 160) 239 true = true := by
  decide

/-- Eine Wertung, von der ein Ergebnis abhängt, entscheidet zwischen zwei Rechnungen: ‚ja‘ nimmt die erste, ‚nein‘ die zweite, bei ‚offen‘ gilt das Ergebnis
    nur, wenn beide gleich ausgehen. -/
def nachWertung (w : Wertung) (beiJa beiNein : Bool) : Wertung :=
  match w with
  | .ja => Wertung.ofBool beiJa
  | .nein => Wertung.ofBool beiNein
  | .offen => if beiJa = beiNein then Wertung.ofBool beiJa else .offen

/-- § 29 Abs 2: Soweit sich die Zuständigkeit nach der Höhe der angedrohten Freiheitsstrafe richtet, sind die Beschränkung der Strafbemessung durch § 287 Abs 1
    letzter Satz StGB und die Möglichkeit einer Überschreitung des Höchstmaßes nach § 313 StGB zu berücksichtigen. Die Obergrenze über der Grenze, wenn sie es mit oder
    ohne die Überschreitung ist (`ausnuetzungAmtsstellung`: Wertung, ob die Überschreitung möglich ist, weil ein Beamter die Gelegenheit seiner Amtstätigkeit ausnützt).
    Die Beschränkung nach § 287 gibt `strafdrohungVollrausch` (die Strafdrohung der Rauschtat ist dann die Eingabe `drohung` der Zuständigkeitsprüfung). Die Erhöhung
    wegen Rückfalls (§ 39 StGB) bleibt außer Betracht (RS0127776).
    * @key p29/abs2 -/
def drohungUeber (d : Strafdrohung) (grenzeMonate : Nat) (ausnuetzungAmtsstellung : Wertung) : Wertung :=
  nachWertung ausnuetzungAmtsstellung (obergrenzeUeber d grenzeMonate true) (obergrenzeUeber d grenzeMonate false)

/-- § 287 Abs 1 StGB, auf den § 29 Abs 2 verweist: Wer im Vollrausch eine Handlung begeht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen, doch darf die Strafe
    nach Art und Maß nicht strenger sein als die für die Rauschtat angedrohte. Die Strafdrohung für die Zuständigkeit ist das Mindeste aus drei Jahren (36 Monate) und
    dem Höchstmaß der Rauschtat (eine Geldstrafe bleibt Geldstrafe). Für Rauschtaten ohne Strafdrohung (straflos) sagt der Text nichts: sie bleiben straflos.
    * @key p29/abs2 -/
def strafdrohungVollrausch (rauschtat : Strafdrohung) : Strafdrohung :=
  match rauschtat with
  | .straflos => .straflos
  | .nurGeldstrafe => .nurGeldstrafe
  | .lebenslang => .freiheitsstrafeMonate 0 36
  | .freiheitsstrafeMonate _ mx => .freiheitsstrafeMonate 0 (min 36 mx)

/-- Beispiele zu § 287 Abs 1 StGB: Rauschtat mit drei Jahren oder mehr: Vollrausch bis drei Jahre; mit milderer Strafdrohung: nicht strenger als die Rauschtat; bei lebenslanger
    Strafdrohung der Rauschtat bleibt es bei drei Jahren; ob dadurch das Bezirksgericht zuständig wird (Grenze zwölf Monate), zeigt `zustaendigkeit_vollrausch`. -/
theorem vollrausch_beispiele :
    strafdrohungVollrausch (.freiheitsstrafeMonate 6 120) = .freiheitsstrafeMonate 0 36 ∧ strafdrohungVollrausch (.freiheitsstrafeMonate 0 12) = .freiheitsstrafeMonate 0 12 ∧
    strafdrohungVollrausch .lebenslang = .freiheitsstrafeMonate 0 36 ∧ strafdrohungVollrausch .nurGeldstrafe = .nurGeldstrafe := by
  decide

/-! ## §§ 30, 31: Katalogtaten -/

/-- Eine Straftat des StGB nach Paragraph, Buchstabenzusatz (0 keiner, 1 = a, 2 = b …), Absatz, Ziffer und Fall. -/
structure Straftatbestand where
  paragraph : Nat
  zusatz : Nat
  absatz : Option Nat
  ziffer : Option Nat
  fall : Option Nat
  deriving DecidableEq, Repr

/-- Eine Zeile eines Straftatenkatalogs (`von` bis `bis` Paragraph; bei einem einzelnen Paragraphen mit Zusatz und gegebenenfalls Absatz, Ziffer und Fall). -/
structure Katalogzeile where
  von : Nat
  bis : Nat
  zusatz : Nat
  absatz : Option Nat
  ziffer : Option Nat
  fall : Option Nat
  deriving DecidableEq, Repr

/-- Ein einzelner Paragraph (mit Buchstabenzusatz), ganz oder nur ein Absatz, eine Ziffer oder ein Fall. -/
def par (nr : Nat) (zusatz : Nat := 0) (absatz : Option Nat := none) (ziffer : Option Nat := none) (fall : Option Nat := none) : Katalogzeile :=
  ⟨nr, nr, zusatz, absatz, ziffer, fall⟩

/-- Alle Paragraphen von `von` bis `bis` (ohne Buchstabenzusatz). -/
def bereich (von bis : Nat) : Katalogzeile := ⟨von, bis, 0, none, none, none⟩

/-- Trifft eine Angabe der Katalogzeile (Absatz, Ziffer, Fall) die Angabe der Tat? Ohne Angabe in der Zeile: ja; mit Angabe in der Zeile, aber ohne Angabe der Tat: offen. -/
def angabeTrifft (zeile tat : Option Nat) : Wertung :=
  match zeile, tat with
  | none, _ => .ja
  | some z, some t => Wertung.ofBool (z == t)
  | some _, none => .offen

/-- Trifft die Katalogzeile die Tat? -/
def Katalogzeile.trifft (z : Katalogzeile) (t : Straftatbestand) : Wertung :=
  if t.paragraph < z.von || z.bis < t.paragraph then .nein
  else if z.von < z.bis then Wertung.ofBool (t.zusatz == 0)
  else if t.zusatz != z.zusatz then .nein
  else Wertung.und (angabeTrifft z.absatz t.absatz) (Wertung.und (angabeTrifft z.ziffer t.ziffer) (angabeTrifft z.fall t.fall))

/-- Trifft eine Zeile des Katalogs die Tat? ‚ja‘, wenn eine sie trifft; ‚offen‘, wenn keine sie sicher trifft, aber eine offen bleibt. -/
def katalogTrifft (k : List Katalogzeile) (t : Straftatbestand) : Wertung :=
  k.foldl (fun w z => Wertung.oder w (z.trifft t)) .nein

/-- § 30 Abs 1 Z 1 bis 9c: Die Vergehen, die trotz geringer Strafdrohung vor das Landesgericht (Einzelrichter) gehören. -/
def katalogBezirksgerichtAusnahmen : List Katalogzeile :=
  [par 105, par 107, par 107 1, par 107 3, par 153 1, par 153 3, par 159, par 177 3, par 177 4, par 177 5, par 181, par 181 2 (some 3), par 181 3, par 181 5,
   par 181 7, par 181 9, par 247 1 (some 2), par 283 0 (some 4), par 247 2 (some 2)]

/-- § 31 Abs 2 Z 2 bis 10a: Die Katalogtaten des Geschworenengerichts (Z 11 steht gesondert, sie hängt an einem Bezug). -/
def katalogGeschworenengericht : List Katalogzeile :=
  [par 103, par 242, par 244, par 246, par 248, bereich 249 251, bereich 252 258, par 279, par 280, bereich 316 320, par 321 11]

/-- § 31 Abs 3 Z 2 bis 6: Die Katalogtaten des Schöffengerichts ohne Betragsgrenze. -/
def katalogSchoeffengericht : List Katalogzeile :=
  [par 77, par 78, par 79, par 131, par 140, par 142 0 (some 2), par 202, par 205, par 207, par 274, par 275, par 302]

/-- § 31 Abs 3 Z 6a: Die Katalogtaten des Schöffengerichts mit der Betragsgrenze von 100 000 Euro (Ziffer, Absatz und Fall wie im Text). -/
def katalogSchoeffengerichtBetrag : List Katalogzeile :=
  [par 128 0 (some 1) (some 5), par 130 0 (some 2) none (some 1), par 132 0 (some 2) none (some 1), par 133 0 (some 2) none (some 1), par 147 0 (some 2),
   par 148 1 (some 2) none (some 2), par 153 0 (some 3) none (some 1), par 156 0 (some 1), par 157]

/-- Beispiele zu den Katalogen: Nötigung (§ 105) und Verhetzung nach § 283 Abs 4 trifft die Ausnahmeliste; § 283 Abs 3 nicht; ohne Angabe des Absatzes bleibt es offen. -/
theorem katalog_beispiele :
    katalogTrifft katalogBezirksgerichtAusnahmen ⟨105, 0, none, none, none⟩ = .ja ∧
    katalogTrifft katalogBezirksgerichtAusnahmen ⟨283, 0, some 4, none, none⟩ = .ja ∧
    katalogTrifft katalogBezirksgerichtAusnahmen ⟨283, 0, some 3, none, none⟩ = .nein ∧
    katalogTrifft katalogBezirksgerichtAusnahmen ⟨283, 0, none, none, none⟩ = .offen ∧
    katalogTrifft katalogBezirksgerichtAusnahmen ⟨107, 1, none, none, none⟩ = .ja ∧ katalogTrifft katalogBezirksgerichtAusnahmen ⟨106, 0, none, none, none⟩ = .nein ∧
    katalogTrifft katalogGeschworenengericht ⟨250, 0, none, none, none⟩ = .ja ∧ katalogTrifft katalogGeschworenengericht ⟨259, 0, none, none, none⟩ = .nein ∧
    katalogTrifft katalogGeschworenengericht ⟨321, 11, none, none, none⟩ = .ja ∧ katalogTrifft katalogGeschworenengericht ⟨321, 1, none, none, none⟩ = .nein := by
  decide

/-! ## § 31: Spruchkörper im Hauptverfahren -/

/-- Der Spruchkörper, der im Hauptverfahren entscheidet. -/
inductive Hauptverfahrensgericht where
  /-- Das Bezirksgericht (stets Einzelrichter, § 30 Abs 2). -/
  | bezirksgericht
  /-- Der Einzelrichter des Landesgerichts (§ 31 Abs 4). -/
  | landesgerichtEinzelrichter
  /-- Das Landesgericht als Schöffengericht (§ 31 Abs 3). -/
  | schoeffengericht
  /-- Das Landesgericht als Geschworenengericht (§ 31 Abs 2). -/
  | geschworenengericht
  deriving DecidableEq, Repr

/-- Die Anklagetat, wie sie die Zuständigkeit bestimmt. Beträge in Cent. -/
structure Anklagetat where
  /-- Strafdrohung der Tat (siehe § 29 Abs 2: bei einem Vollrausch `strafdrohungVollrausch`). -/
  drohung : Strafdrohung
  tatbestand : Straftatbestand
  /-- Wertung: Ist die Überschreitung des Höchstmaßes nach § 313 StGB möglich? -/
  ausnuetzungAmtsstellung : Wertung
  /-- Schaden, Wert der Sache, Wert des Vorteils oder strafbestimmender Wertbetrag in Cent. -/
  betragCent : Nat
  /-- Betrag in Cent, auf den sich der Vorsatz erstreckt. -/
  vorsatzBetragCent : Nat
  /-- Wertung: Ist die Tat nach § 282 oder § 286 StGB mit Beziehung auf eine Katalogtat der Z 2 bis 10a begangen (§ 31 Abs 2 Z 11)? -/
  bezugAufStaatsschutz : Wertung
  /-- Weist eine besondere Bestimmung die Tat einem Spruchkörper zu (§ 30 Abs 1 Z 10, § 31 Abs 2 Z 12, Abs 3 Z 7, Abs 4 Z 3)? -/
  besondereBestimmung : Option Hauptverfahrensgericht
  /-- Ein Finanzvergehen (§ 32 Abs 1a Z 6). -/
  finanzvergehen : Bool
  /-- Wertung: Eine strafbare Handlung gegen fremdes Vermögen, deren Strafdrohung vom ziffernmäßig bestimmten Wert abhängt (§ 32 Abs 1a Z 2). -/
  wertabhaengigesVermoegensdelikt : Wertung

/-- Der maßgebliche Betrag: der größere aus dem Betrag der Tat und dem Betrag, auf den sich der Vorsatz erstreckt (‚oder sich der Vorsatz darauf erstreckt‘). -/
def massgebenderBetrag (t : Anklagetat) : Nat := max t.betragCent t.vorsatzBetragCent

/-- ‚Übersteigt‘: der Betrag ist echt größer als die Grenze. -/
def betragUeber (t : Anklagetat) (grenzeCent : Nat) : Bool := decide (grenzeCent < massgebenderBetrag t)

/-- 100 000 Euro in Cent. -/
def hunderttausendEuro : Nat := 10000000

/-- Eine Million Euro in Cent. -/
def eineMillionEuro : Nat := 100000000

/-- Die Grenze ist ‚übersteigt‘, nicht ‚erreicht‘: genau 100 000 Euro genügen nicht, ein Cent mehr genügt; der Betrag, auf den sich der Vorsatz erstreckt, zählt auch. -/
theorem betrag_grenze_beispiele (t : Anklagetat) :
    betragUeber { t with betragCent := hunderttausendEuro, vorsatzBetragCent := 0 } hunderttausendEuro = false ∧
    betragUeber { t with betragCent := hunderttausendEuro + 1, vorsatzBetragCent := 0 } hunderttausendEuro = true ∧
    betragUeber { t with betragCent := 0, vorsatzBetragCent := hunderttausendEuro + 1 } hunderttausendEuro = true := by
  simp [betragUeber, massgebenderBetrag, hunderttausendEuro]

/-- § 31 Abs 2 Z 1: Straftaten, die mit lebenslanger oder einer Freiheitsstrafe bedroht sind, deren Untergrenze mehr als fünf Jahre und deren Obergrenze mehr als zehn Jahre
    beträgt (Obergrenze nach § 29 Abs 2). Eine lebenslange Strafe genügt allein. -/
def geschworenenDrohung (t : Anklagetat) : Wertung :=
  match t.drohung with
  | .lebenslang => .ja
  | d => if untergrenzeUeber d 60 then drohungUeber d 120 t.ausnuetzungAmtsstellung else .nein

/-- § 31 Abs 2: Das Geschworenengericht ist zuständig bei Z 1 (Strafdrohung), bei den Katalogtaten der Z 2 bis 10a, bei den Taten nach §§ 282 und 286 StGB mit Beziehung auf
    diese (Z 11) und bei besonderer Bestimmung (Z 12).
    * @key p31/abs2/satz1
    * @key p31/abs2/z1
    * @key p31/abs2/z2
    * @key p31/abs2/z3
    * @key p31/abs2/z4
    * @key p31/abs2/z5
    * @key p31/abs2/z6
    * @key p31/abs2/z7
    * @key p31/abs2/z8
    * @key p31/abs2/z9
    * @key p31/abs2/z10
    * @key p31/abs2/z10a
    * @key p31/abs2/z11
    * @key p31/abs2/z12 -/
def geschworenenKriterium (t : Anklagetat) : Wertung :=
  Wertung.oder (geschworenenDrohung t)
    (Wertung.oder (katalogTrifft katalogGeschworenengericht t.tatbestand)
      (Wertung.oder (Wertung.und (katalogTrifft [par 282, par 286] t.tatbestand) t.bezugAufStaatsschutz)
        (Wertung.ofBool (decide (t.besondereBestimmung = some .geschworenengericht)))))

/-- § 31 Abs 3: Das Schöffengericht ist zuständig bei Z 1 (Höchstmaß über fünf Jahre, nach § 29 Abs 2), bei den Katalogtaten der Z 2 bis 6, bei den Taten der Z 6a mit einem Schaden
    oder Vorteil über 100 000 Euro (oder entsprechendem Vorsatz) und bei besonderer Bestimmung (Z 7), soweit nicht das Geschworenengericht zuständig ist.
    * @key p31/abs3/satz1
    * @key p31/abs3/z1
    * @key p31/abs3/z2
    * @key p31/abs3/z3
    * @key p31/abs3/z4
    * @key p31/abs3/z5
    * @key p31/abs3/z6
    * @key p31/abs3/z6a
    * @key p31/abs3/z7 -/
def schoeffenKriterium (t : Anklagetat) : Wertung :=
  Wertung.oder (drohungUeber t.drohung 60 t.ausnuetzungAmtsstellung)
    (Wertung.oder (katalogTrifft katalogSchoeffengericht t.tatbestand)
      (Wertung.oder (Wertung.und (katalogTrifft katalogSchoeffengerichtBetrag t.tatbestand) (Wertung.ofBool (betragUeber t hunderttausendEuro)))
        (Wertung.ofBool (decide (t.besondereBestimmung = some .schoeffengericht)))))

/-- § 31 Abs 4: Der Einzelrichter des Landesgerichts ist zuständig bei Z 1 (Höchstmaß über ein Jahr, nach § 29 Abs 2), bei den Vergehen des § 30 Abs 1 Z 1 bis 9c (Z 2) und bei
    besonderer Bestimmung (Z 3), soweit nicht das Geschworenen- oder Schöffengericht zuständig ist. Dieselben Vergehen und besonderen Bestimmungen sind die Ausnahmen in
    § 30 Abs 1 (Z 1 bis 10).
    * @key p31/abs4/satz1
    * @key p31/abs4/z1
    * @key p31/abs4/z2
    * @key p31/abs4/z3
    * @key p30/abs1/satz1
    * @key p30/abs1/z1
    * @key p30/abs1/z2
    * @key p30/abs1/z3
    * @key p30/abs1/z3a
    * @key p30/abs1/z3b
    * @key p30/abs1/z3c
    * @key p30/abs1/z4
    * @key p30/abs1/z5
    * @key p30/abs1/z5a
    * @key p30/abs1/z5b
    * @key p30/abs1/z6
    * @key p30/abs1/z6a
    * @key p30/abs1/z7
    * @key p30/abs1/z8
    * @key p30/abs1/z8a
    * @key p30/abs1/z8b
    * @key p30/abs1/z9a
    * @key p30/abs1/z9b
    * @key p30/abs1/z9c
    * @key p30/abs1/z10 -/
def einzelrichterKriterium (t : Anklagetat) : Wertung :=
  Wertung.oder (drohungUeber t.drohung 12 t.ausnuetzungAmtsstellung)
    (Wertung.oder (katalogTrifft katalogBezirksgerichtAusnahmen t.tatbestand)
      (Wertung.ofBool (decide (t.besondereBestimmung = some .landesgerichtEinzelrichter))))

/-- Ist dieser Spruchkörper im Hauptverfahren zuständig? Stufenweise: Geschworenengericht (§ 31 Abs 2), sonst Schöffengericht (Abs 3), sonst Einzelrichter des Landesgerichts
    (Abs 4), sonst das Bezirksgericht (§ 30 Abs 1: Geldstrafe oder höchstens ein Jahr Freiheitsstrafe, ohne die Ausnahmen). Eine Tat ohne gerichtliche Strafdrohung (`straflos`)
    ist keine Straftat im Sinn der StPO: nicht geregelt. Das Bezirksgericht entscheidet durch Einzelrichter (§ 30 Abs 2, siehe `besetzungVon`). -/
def zustaendigkeit (s : Hauptverfahrensgericht) (t : Anklagetat) : Ausgang :=
  match t.drohung with
  | .straflos => .nichtGeregelt
  | _ =>
    match s with
    | .geschworenengericht => vonWertungAusloesend (geschworenenKriterium t)
    | .schoeffengericht => vonWertungAusloesend (Wertung.und (Wertung.nicht (geschworenenKriterium t)) (schoeffenKriterium t))
    | .landesgerichtEinzelrichter =>
      vonWertungAusloesend (Wertung.und (Wertung.nicht (geschworenenKriterium t)) (Wertung.und (Wertung.nicht (schoeffenKriterium t)) (einzelrichterKriterium t)))
    | .bezirksgericht =>
      vonWertungAusloesend (Wertung.und (Wertung.nicht (geschworenenKriterium t)) (Wertung.und (Wertung.nicht (schoeffenKriterium t)) (Wertung.nicht (einzelrichterKriterium t))))

/-- Eine neutrale Tat für Beispiele: Paragraph 999 (kein Katalogeintrag), keine Amtsstellung, keine Beträge, keine besondere Bestimmung. -/
def muster (d : Strafdrohung) : Anklagetat :=
  { drohung := d, tatbestand := ⟨999, 0, none, none, none⟩, ausnuetzungAmtsstellung := .nein, betragCent := 0, vorsatzBetragCent := 0,
    bezugAufStaatsschutz := .nein, besondereBestimmung := none, finanzvergehen := false, wertabhaengigesVermoegensdelikt := .nein }

/-- Alle vier Spruchkörper für eine Tat. -/
def alleSpruchkoerper : List Hauptverfahrensgericht :=
  [.bezirksgericht, .landesgerichtEinzelrichter, .schoeffengericht, .geschworenengericht]

/-- **Satz (genau ein Spruchkörper):** Sind die drei Kriterien entschieden und hat die Tat eine Strafdrohung, ist genau ein Spruchkörper zuständig (`besteht`), die anderen sind
    ausgeschlossen. Sind sie nicht alle entschieden, kann auch ‚offen‘ vorkommen (`zustaendigkeit_beispiele`). -/
theorem zustaendigkeit_genau_einer (t : Anklagetat) (h : t.drohung ≠ .straflos)
    (hg : geschworenenKriterium t ≠ .offen) (hs : schoeffenKriterium t ≠ .offen) (he : einzelrichterKriterium t ≠ .offen) :
    (alleSpruchkoerper.filter (fun s => zustaendigkeit s t = .besteht)).length = 1 ∧
    (∀ s, zustaendigkeit s t = .besteht ∨ zustaendigkeit s t = .ausgeschlossen) := by
  have hz : ∀ s, zustaendigkeit s t = match s with
      | .geschworenengericht => vonWertungAusloesend (geschworenenKriterium t)
      | .schoeffengericht => vonWertungAusloesend (Wertung.und (Wertung.nicht (geschworenenKriterium t)) (schoeffenKriterium t))
      | .landesgerichtEinzelrichter =>
        vonWertungAusloesend (Wertung.und (Wertung.nicht (geschworenenKriterium t)) (Wertung.und (Wertung.nicht (schoeffenKriterium t)) (einzelrichterKriterium t)))
      | .bezirksgericht =>
        vonWertungAusloesend (Wertung.und (Wertung.nicht (geschworenenKriterium t))
          (Wertung.und (Wertung.nicht (schoeffenKriterium t)) (Wertung.nicht (einzelrichterKriterium t)))) := by
    intro s
    unfold zustaendigkeit
    cases hd : t.drohung <;> simp_all
  simp only [hz]
  generalize geschworenenKriterium t = a at *
  generalize schoeffenKriterium t = b at *
  generalize einzelrichterKriterium t = c at *
  cases a <;> cases b <;> cases c <;> simp_all [alleSpruchkoerper, vonWertungAusloesend, Wertung.und, Wertung.nicht] <;> intro s <;> cases s <;> simp

/-- Beispiele zur Zuständigkeit allein nach der Strafdrohung (`muster`: Tat ohne Katalogbezug, ohne Beträge, ohne Amtsstellung, ohne besondere Bestimmung): die Grenzen bei einem Jahr,
    fünf Jahren und zehn Jahren, die Überschreitung nach § 313 StGB samt offener Wertung und die Katalogtat mit geringer Strafdrohung. -/
theorem zustaendigkeit_beispiele :
    -- ein Jahr: Bezirksgericht; 13 Monate: Einzelrichter des Landesgerichts
    zustaendigkeit .bezirksgericht (muster (.freiheitsstrafeMonate 0 12)) = .besteht ∧
    zustaendigkeit .landesgerichtEinzelrichter (muster (.freiheitsstrafeMonate 0 13)) = .besteht ∧
    -- fünf Jahre: Einzelrichter; 61 Monate: Schöffengericht
    zustaendigkeit .landesgerichtEinzelrichter (muster (.freiheitsstrafeMonate 0 60)) = .besteht ∧
    zustaendigkeit .schoeffengericht (muster (.freiheitsstrafeMonate 0 61)) = .besteht ∧
    -- Geschworenengericht: Untergrenze über fünf Jahre und Obergrenze über zehn Jahre, oder lebenslang
    zustaendigkeit .schoeffengericht (muster (.freiheitsstrafeMonate 60 121)) = .besteht ∧
    zustaendigkeit .geschworenengericht (muster (.freiheitsstrafeMonate 61 121)) = .besteht ∧
    zustaendigkeit .schoeffengericht (muster (.freiheitsstrafeMonate 61 120)) = .besteht ∧
    zustaendigkeit .geschworenengericht (muster .lebenslang) = .besteht ∧
    -- Geldstrafe: Bezirksgericht; straflos: nicht geregelt
    zustaendigkeit .bezirksgericht (muster .nurGeldstrafe) = .besteht ∧
    zustaendigkeit .bezirksgericht (muster .straflos) = .nichtGeregelt ∧
    -- ein Beamter, der die Amtsstellung ausnützt: 9 Monate Höchstmaß werden 13,5 (über ein Jahr); ob das gilt, ist offen, solange die Wertung offen ist
    zustaendigkeit .landesgerichtEinzelrichter { muster (.freiheitsstrafeMonate 0 9) with ausnuetzungAmtsstellung := .ja } = .besteht ∧
    zustaendigkeit .bezirksgericht { muster (.freiheitsstrafeMonate 0 9) with ausnuetzungAmtsstellung := .nein } = .besteht ∧
    zustaendigkeit .bezirksgericht { muster (.freiheitsstrafeMonate 0 9) with ausnuetzungAmtsstellung := .offen } = .offen ∧
    -- Katalogtat trotz geringer Strafdrohung: Nötigung (§ 105) beim Einzelrichter des Landesgerichts
    zustaendigkeit .landesgerichtEinzelrichter { muster (.freiheitsstrafeMonate 0 12) with tatbestand := ⟨105, 0, none, none, none⟩ } = .besteht ∧
    zustaendigkeit .bezirksgericht { muster (.freiheitsstrafeMonate 0 12) with tatbestand := ⟨105, 0, none, none, none⟩ } = .ausgeschlossen := by
  decide

/-- Vollrausch (§ 287 StGB) bei § 29 Abs 2: Wird die Strafe des Vollrauschs durch die Rauschtat begrenzt, entscheidet diese Strafdrohung: Rauschtat mit einem Jahr Höchstmaß ergibt
    das Bezirksgericht, Rauschtat mit zehn Jahren Höchstmaß dagegen die drei Jahre des § 287 Abs 1, also den Einzelrichter des Landesgerichts. -/
theorem zustaendigkeit_vollrausch :
    zustaendigkeit .bezirksgericht (muster (strafdrohungVollrausch (.freiheitsstrafeMonate 0 12))) = .besteht ∧
    zustaendigkeit .landesgerichtEinzelrichter (muster (strafdrohungVollrausch (.freiheitsstrafeMonate 0 120))) = .besteht ∧
    zustaendigkeit .landesgerichtEinzelrichter (muster (strafdrohungVollrausch .lebenslang)) = .besteht := by
  decide

/-- **Brücke zu `StPO.Beendigung.spruchkoerperLandesgericht`:** Für eine Tat ohne Katalog- und Sonderzuständigkeit und ohne Betrag stimmt die Zuständigkeit dieses Moduls mit der
    Rechnung allein nach der Strafdrohung überein: Höchstmaß über fünf Jahre ergibt Schöffen- oder Geschworenengericht (`landesgerichtKollegial`), über ein Jahr den Einzelrichter,
    sonst das Bezirksgericht (`none`). -/
theorem bruecke_spruchkoerper_landesgericht (d : Strafdrohung) (hd : d ≠ .straflos) :
    (Beendigung.spruchkoerperLandesgericht d = some .landesgerichtKollegial ↔
      (zustaendigkeit .schoeffengericht (muster d) = .besteht ∨ zustaendigkeit .geschworenengericht (muster d) = .besteht)) ∧
    (Beendigung.spruchkoerperLandesgericht d = some .landesgerichtEinzelrichter ↔ zustaendigkeit .landesgerichtEinzelrichter (muster d) = .besteht) ∧
    (Beendigung.spruchkoerperLandesgericht d = none ↔ zustaendigkeit .bezirksgericht (muster d) = .besteht) := by
  cases d with
  | straflos => exact absurd rfl hd
  | nurGeldstrafe => decide
  | lebenslang => decide
  | freiheitsstrafeMonate mn mx =>
    have k1 : katalogTrifft katalogGeschworenengericht ⟨999, 0, none, none, none⟩ = .nein := by decide
    have k2 : katalogTrifft [par 282, par 286] ⟨999, 0, none, none, none⟩ = .nein := by decide
    have k3 : katalogTrifft katalogSchoeffengericht ⟨999, 0, none, none, none⟩ = .nein := by decide
    have k4 : katalogTrifft katalogSchoeffengerichtBetrag ⟨999, 0, none, none, none⟩ = .nein := by decide
    have k5 : katalogTrifft katalogBezirksgerichtAusnahmen ⟨999, 0, none, none, none⟩ = .nein := by decide
    simp only [Beendigung.spruchkoerperLandesgericht, Diversion.hoechstmassUeber, zustaendigkeit, muster, geschworenenKriterium, schoeffenKriterium,
      einzelrichterKriterium, geschworenenDrohung, drohungUeber, nachWertung, obergrenzeUeber, untergrenzeUeber, k1, k2, k3, k4, k5, betragUeber,
      massgebenderBetrag, hunderttausendEuro]
    by_cases h1 : 60 < mn <;> by_cases h2 : 60 < mx <;> by_cases h3 : 12 < mx <;> by_cases h4 : 120 < mx <;>
      simp [h1, h2, h3, h4, vonWertungAusloesend, Wertung.und, Wertung.oder, Wertung.nicht, Wertung.ofBool] <;> omega

/-! ## § 31 Abs 1, 5, 6: weitere Aufgaben des Landesgerichts -/

/-- Wer beim Landesgericht über eine Aufgabe nach § 31 Abs 1, 5 und 6 entscheidet. -/
inductive Aufgabenbesetzung where
  /-- Der Einzelrichter des Landesgerichts (Abs 1 und 5). -/
  | einzelrichter
  /-- Das Landesgericht als Senat von drei Richtern (Abs 6). -/
  | senatDreiRichter
  deriving DecidableEq, Repr

/-- Die Aufgaben des Landesgerichts außerhalb des Hauptverfahrens: im Ermittlungsverfahren (Abs 1), Beschwerden über Kosten und Gebühren (Abs 5) und als Senat (Abs 6). -/
inductive Landesgerichtsaufgabe where
  /-- Abs 1 Z 1: Aufnahme von Beweisen gemäß § 104. Wann sie zu bewilligen ist, regelt § 104 (nicht Teil des Pakets); hier steht nur, wer sie aufnimmt: der Einzelrichter. -/
  | beweisaufnahme
  /-- Abs 1 Z 2: Anträge auf Beschlagnahme, Verwertung sichergestellter oder beschlagnahmter Vermögenswerte, Untersuchungshaft und andere Zwangsmittel (§ 105). -/
  | zwangsmittelantraege
  /-- Abs 1 Z 3: Einsprüche wegen Verletzung eines subjektiven Rechts durch Staatsanwaltschaft oder Kriminalpolizei (§§ 106, 107). -/
  | einspruchSubjektivesRecht
  /-- Abs 1 Z 4: Anträge auf Einstellung des Ermittlungsverfahrens (§ 108). -/
  | einstellungsantrag
  /-- Abs 1 Z 6: Anträge auf Anordnungen zur Ausforschung des Beschuldigten (§ 71 Abs 1 zweiter Satz). -/
  | ausforschungBeschuldigter
  /-- Abs 1 Z 7: Bestimmung des Beitrags zu den Kosten der Verteidigung im Ermittlungsverfahren (§ 196a). -/
  | verteidigungskostenbeitrag
  /-- Abs 5 Z 1: Beschwerden gegen Entscheidungen über die Kosten des Strafverfahrens (18. Hauptstück). -/
  | beschwerdeKosten
  /-- Abs 5 Z 2: Beschwerden gegen die Bestimmung der Gebühren der Sachverständigen und Dolmetscher. -/
  | beschwerdeGebuehren
  /-- Abs 6 Z 1: Rechtsmittel und Rechtsbehelfe gegen Urteile und andere Beschlüsse des Bezirksgerichts sowie Kompetenzkonflikt untergeordneter Bezirksgerichte (§ 38). -/
  | rechtsmittelGegenBezirksgericht
  /-- Abs 6 Z 2: Anträge auf Wiederaufnahme nach § 357 (soweit nicht Bezirksgericht oder Einzelrichter zuständig sind) und Beschlüsse nach § 495. -/
  | wiederaufnahme
  /-- Abs 6 Z 3: Anträge auf Fortführung (§§ 195, 209a Abs 6) und auf Verfolgung (§ 197c). -/
  | fortfuehrungUndVerfolgung
  deriving DecidableEq, Repr

/-- § 31 Abs 1, 5, 6: Der Einzelrichter des Landesgerichts entscheidet im Ermittlungsverfahren (Abs 1) und über Beschwerden zu Kosten und Gebühren (Abs 5); der Senat von drei
    Richtern entscheidet über Rechtsmittel gegen das Bezirksgericht, Wiederaufnahme sowie Fortführung und Verfolgung (Abs 6).
    * @key p31/abs1/satz1
    * @key p31/abs1/z1
    * @key p31/abs1/z2
    * @key p31/abs1/z3
    * @key p31/abs1/z4
    * @key p31/abs1/z6
    * @key p31/abs1/z7
    * @key p31/abs5
    * @key p31/abs5/satz1
    * @key p31/abs5/z1
    * @key p31/abs5/z2
    * @key p31/abs6
    * @key p31/abs6/satz1
    * @key p31/abs6/z1
    * @key p31/abs6/z2
    * @key p31/abs6/z3 -/
def Landesgerichtsaufgabe.besetzung : Landesgerichtsaufgabe → Aufgabenbesetzung
  | .beweisaufnahme | .zwangsmittelantraege | .einspruchSubjektivesRecht | .einstellungsantrag | .ausforschungBeschuldigter | .verteidigungskostenbeitrag => .einzelrichter
  | .beschwerdeKosten | .beschwerdeGebuehren => .einzelrichter
  | .rechtsmittelGegenBezirksgericht | .wiederaufnahme | .fortfuehrungUndVerfolgung => .senatDreiRichter

/-- Die Aufgaben des Ermittlungsverfahrens nach Abs 1. -/
def ermittlungsaufgaben : List Landesgerichtsaufgabe :=
  [.beweisaufnahme, .zwangsmittelantraege, .einspruchSubjektivesRecht, .einstellungsantrag, .ausforschungBeschuldigter, .verteidigungskostenbeitrag]

/-- Alle Aufgaben des Abs 1 (Ermittlungsverfahren) und des Abs 5 (Beschwerden über Kosten und Gebühren) gehören dem Einzelrichter, alle des Abs 6 dem Senat von drei Richtern. -/
theorem landesgerichtsaufgaben_besetzung :
    (∀ a ∈ ermittlungsaufgaben, a.besetzung = .einzelrichter) ∧
    Landesgerichtsaufgabe.beschwerdeKosten.besetzung = .einzelrichter ∧ Landesgerichtsaufgabe.beschwerdeGebuehren.besetzung = .einzelrichter ∧
    Landesgerichtsaufgabe.rechtsmittelGegenBezirksgericht.besetzung = .senatDreiRichter ∧ Landesgerichtsaufgabe.wiederaufnahme.besetzung = .senatDreiRichter ∧
    Landesgerichtsaufgabe.fortfuehrungUndVerfolgung.besetzung = .senatDreiRichter := by
  decide

/-! ## § 32: Besetzung des Landesgerichts im Hauptverfahren -/

/-- Wie ein Gericht im Hauptverfahren besetzt ist. -/
inductive Gerichtsbesetzung where
  /-- Ein Richter allein (Bezirksgericht, Einzelrichter des Landesgerichts). -/
  | einzelrichter
  /-- Schöffengericht: ein Richter und zwei Schöffen (Abs 1 Satz 3). -/
  | schoeffenEinRichter
  /-- Schöffengericht: zwei Richter und zwei Schöffen (Abs 1a, 1b). -/
  | schoeffenZweiRichter
  /-- Geschworenengericht: Schwurgerichtshof aus drei Richtern und Geschworenenbank mit acht Geschworenen (Abs 1 Satz 1, 2). -/
  | schwurgericht
  deriving DecidableEq, Repr

/-- Zahl der Richter in dieser Besetzung. -/
def Gerichtsbesetzung.richter : Gerichtsbesetzung → Nat
  | .einzelrichter => 1
  | .schoeffenEinRichter => 1
  | .schoeffenZweiRichter => 2
  | .schwurgericht => 3

/-- Zahl der Laien (Schöffen oder Geschworene) in dieser Besetzung. -/
def Gerichtsbesetzung.laien : Gerichtsbesetzung → Nat
  | .einzelrichter => 0
  | .schoeffenEinRichter => 2
  | .schoeffenZweiRichter => 2
  | .schwurgericht => 8

/-- Gehört die Tat zu den Verbrechen des 25. Abschnitts des StGB (§§ 321 bis 321k)? -/
def abschnitt25 (t : Straftatbestand) : Bool := decide (t.paragraph = 321)

/-- Ist das Schöffengericht für die Tat zuständig (Abs 3: nicht das Geschworenengericht, aber das Schöffengericht)? -/
def schoeffengerichtZustaendig (t : Anklagetat) : Wertung :=
  Wertung.und (Wertung.nicht (geschworenenKriterium t)) (schoeffenKriterium t)

/-- § 32 Abs 1a Z 1 bis 8: Straftaten, für die das Schöffengericht mit zwei Richtern besetzt wird. Z 2: schwerer Raub (ohne Betragsgrenze, siehe Spannungen) und andere Vermögensdelikte
    mit wertabhängiger Strafdrohung über 1 000 000 Euro; Z 5: Missbrauch der Amtsgewalt nach § 302 Abs 2 zweiter Satz (hier als Fall 2) und §§ 304, 307 bei Schaden oder Vorteil über
    100 000 Euro (oder entsprechendem Vorsatz); Z 6: Finanzvergehen mit strafbestimmendem Wertbetrag über 1 000 000 Euro; Z 8: Verbrechen des 25. Abschnitts, soweit das Schöffengericht
    zuständig ist.
    * @key p32/abs1a
    * @key p32/abs1a/satz1
    * @key p32/abs1a/z1
    * @key p32/abs1a/z2
    * @key p32/abs1a/z3
    * @key p32/abs1a/z4
    * @key p32/abs1a/z5
    * @key p32/abs1a/z6
    * @key p32/abs1a/z7
    * @key p32/abs1a/z8 -/
def zweiRichterKatalog (t : Anklagetat) : Wertung :=
  Wertung.oder (katalogTrifft [par 76] t.tatbestand)
    (Wertung.oder (Wertung.oder (katalogTrifft [par 143] t.tatbestand)
        (Wertung.und (t.wertabhaengigesVermoegensdelikt) (Wertung.ofBool (betragUeber t eineMillionEuro))))
      (Wertung.oder (katalogTrifft [par 169, par 171, par 173, par 176, par 177 1] t.tatbestand)
        (Wertung.oder (katalogTrifft [par 201, par 206, par 202, par 205, par 207] t.tatbestand)
          (Wertung.oder (Wertung.und (katalogTrifft [par 302 0 (some 2) none (some 2), par 304, par 307] t.tatbestand) (Wertung.ofBool (betragUeber t hunderttausendEuro)))
            (Wertung.oder (Wertung.ofBool (t.finanzvergehen && betragUeber t eineMillionEuro))
              (Wertung.oder (katalogTrifft [par 278 2] t.tatbestand)
                (Wertung.und (Wertung.ofBool (abschnitt25 t.tatbestand)) (schoeffengerichtZustaendig t))))))))

/-- § 32 Abs 1b: Das Verlangen nach zwei Richtern ist rechtzeitig, wenn die Staatsanwaltschaft es in der Anklageschrift oder der Angeklagte es innerhalb der Einspruchsfrist
    (§ 213 Abs 2) stellt.
    * @key p32/abs1b -/
def verlangenRechtzeitig (staatsanwaltschaftInAnklageschrift angeklagterVerlangt innerhalbEinspruchsfrist : Bool) : Bool :=
  staatsanwaltschaftInAnklageschrift || (angeklagterVerlangt && innerhalbEinspruchsfrist)

/-- Ist das Schöffengericht mit zwei Richtern zu besetzen? Bei den Katalogtaten des Abs 1a, und bei rechtzeitigem Verlangen unabhängig von den Voraussetzungen des Abs 1a (Abs 1b Satz 2).
    * @key p32/abs1b/satz2 -/
def zweiRichterKriterium (t : Anklagetat) (verlangtRechtzeitig : Bool) : Wertung :=
  Wertung.oder (Wertung.ofBool verlangtRechtzeitig) (zweiRichterKatalog t)

/-- § 32 Abs 1: Wie ist der Spruchkörper besetzt? Bezirksgericht und Einzelrichter des Landesgerichts: ein Richter (Satz 1 und 2 betreffen nur das Geschworenengericht, Satz 3 das
    Schöffengericht); Geschworenengericht: Schwurgerichtshof (drei Richter) und acht Geschworene; Schöffengericht: ein Richter und zwei Schöffen, nach Abs 1a/1b zwei Richter und zwei Schöffen.
    Jede andere Paarung von Spruchkörper und Besetzung ist ausgeschlossen.
    * @key p32/abs1
    * @key p32/abs1/satz1
    * @key p32/abs1/satz2
    * @key p32/abs1/satz3
    * @key p30/abs2 -/
def besetzungVon (b : Gerichtsbesetzung) (s : Hauptverfahrensgericht) (t : Anklagetat) (verlangtRechtzeitig : Bool) : Ausgang :=
  match s, b with
  | .bezirksgericht, .einzelrichter => .besteht
  | .landesgerichtEinzelrichter, .einzelrichter => .besteht
  | .geschworenengericht, .schwurgericht => .besteht
  | .schoeffengericht, .schoeffenZweiRichter => vonWertungAusloesend (zweiRichterKriterium t verlangtRechtzeitig)
  | .schoeffengericht, .schoeffenEinRichter => vonWertungAusloesend (Wertung.nicht (zweiRichterKriterium t verlangtRechtzeitig))
  | _, _ => .ausgeschlossen

/-- Beispiele zu § 32: Das Geschworenengericht hat drei Richter und acht Geschworene, das Schöffengericht regelmäßig einen Richter und zwei Schöffen, bei Totschlag (§ 76) oder auf
    rechtzeitiges Verlangen zwei Richter; der schwere Raub (§ 143) braucht keine Betragsgrenze, ein Finanzvergehen genau bei einer Million nicht, einen Cent darüber schon. -/
theorem besetzung_beispiele :
    Gerichtsbesetzung.richter .schwurgericht = 3 ∧ Gerichtsbesetzung.laien .schwurgericht = 8 ∧
    besetzungVon .schwurgericht .geschworenengericht (muster .lebenslang) false = .besteht ∧
    besetzungVon .schoeffenEinRichter .schoeffengericht (muster (.freiheitsstrafeMonate 0 80)) false = .besteht ∧
    besetzungVon .schoeffenZweiRichter .schoeffengericht (muster (.freiheitsstrafeMonate 0 80)) false = .ausgeschlossen ∧
    besetzungVon .schoeffenZweiRichter .schoeffengericht (muster (.freiheitsstrafeMonate 0 80)) true = .besteht ∧
    besetzungVon .schoeffenZweiRichter .schoeffengericht { muster (.freiheitsstrafeMonate 0 120) with tatbestand := ⟨76, 0, none, none, none⟩ } false = .besteht ∧
    besetzungVon .schoeffenZweiRichter .schoeffengericht { muster (.freiheitsstrafeMonate 60 180) with tatbestand := ⟨143, 0, none, none, none⟩ } false = .besteht ∧
    besetzungVon .schoeffenZweiRichter .schoeffengericht { muster (.freiheitsstrafeMonate 0 80) with finanzvergehen := true, betragCent := eineMillionEuro } false = .ausgeschlossen ∧
    besetzungVon .schoeffenZweiRichter .schoeffengericht { muster (.freiheitsstrafeMonate 0 80) with finanzvergehen := true, betragCent := eineMillionEuro + 1 } false = .besteht ∧
    besetzungVon .einzelrichter .bezirksgericht (muster (.freiheitsstrafeMonate 0 6)) false = .besteht ∧
    besetzungVon .einzelrichter .schoeffengericht (muster (.freiheitsstrafeMonate 0 80)) false = .ausgeschlossen := by
  decide

/-- § 32 Abs 1b Satz 1: Ein Besetzungsmangel nach Abs 1a kann **nur** geltend gemacht werden, wenn das Verlangen rechtzeitig gestellt wurde: ohne Verlangen ausgeschlossen, mit Verlangen
    ist der Mangel nicht allein dadurch geltend zu machen (nicht geregelt: es kommt auf den Mangel selbst an).
    * @key p32/abs1b/satz1 -/
def besetzungsmangelGeltendmachbar (verlangtRechtzeitig : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool verlangtRechtzeitig)

/-- Ohne rechtzeitiges Verlangen ist der Besetzungsmangel nicht geltend zu machen; mit Verlangen sagt Satz 1 allein noch nichts. -/
theorem besetzungsmangel_nur_bei_verlangen :
    besetzungsmangelGeltendmachbar false = .ausgeschlossen ∧ besetzungsmangelGeltendmachbar true = .nichtGeregelt := by
  decide

/-- Das Verlangen ist rechtzeitig: von der Staatsanwaltschaft in der Anklageschrift, vom Angeklagten nur innerhalb der Einspruchsfrist. -/
theorem verlangen_beispiele :
    verlangenRechtzeitig true false false = true ∧ verlangenRechtzeitig false true true = true ∧ verlangenRechtzeitig false true false = false ∧
    verlangenRechtzeitig false false true = false := by
  decide

/-- Wie viele der Personen haben dasselbe Geschlecht `g`? (Der Text zählt die Geschlechter nicht auf; das Modell vergleicht nur auf Gleichheit.) -/
def Gerichtsbesetzung.anzahlGleichenGeschlechts {G : Type} [DecidableEq G] (g : G) (personen : List G) : Nat :=
  (personen.filter (fun p => decide (p = g))).length

/-- § 32 Abs 2: Bei Straftaten nach §§ 201 bis 207 StGB müssen dem Geschworenengericht mindestens zwei Geschworene, dem Schöffengericht mindestens ein Richter oder Schöffen des
    Geschlechts des Angeklagten und ebenso des Geschlechts der Person angehören, die in ihrer Geschlechtssphäre verletzt worden sein könnte. Beim Bezirksgericht und beim Einzelrichter gibt
    es keine solche Anforderung.
    * @key p32/abs2 -/
def geschlechterregelErfuellt {G : Type} [DecidableEq G] (s : Hauptverfahrensgericht) (t : Straftatbestand) (angeklagter verletzte : G)
    (geschworene richterUndSchoeffen : List G) : Wertung :=
  nachWertung (katalogTrifft [bereich 201 207] t)
    (match s with
     | .geschworenengericht =>
       decide (2 ≤ Gerichtsbesetzung.anzahlGleichenGeschlechts angeklagter geschworene) && decide (2 ≤ Gerichtsbesetzung.anzahlGleichenGeschlechts verletzte geschworene)
     | .schoeffengericht =>
       decide (1 ≤ Gerichtsbesetzung.anzahlGleichenGeschlechts angeklagter richterUndSchoeffen) && decide (1 ≤ Gerichtsbesetzung.anzahlGleichenGeschlechts verletzte richterUndSchoeffen)
     | _ => true)
    true

/-- Beispiele zu § 32 Abs 2 (Geschlecht als Wahrheitswert): Bei einer Vergewaltigung (§ 201) brauchen die Geschworenen je zwei des Geschlechts von Angeklagtem und Verletztem; bei
    einem Diebstahl (§ 127) gibt es keine Anforderung. -/
theorem geschlechterregel_beispiele :
    geschlechterregelErfuellt .geschworenengericht ⟨201, 0, none, none, none⟩ true false [true, true, false, false, true, false, true, false] [] = .ja ∧
    geschlechterregelErfuellt .geschworenengericht ⟨201, 0, none, none, none⟩ true false [true, true, true, true, true, true, true, false] [] = .nein ∧
    geschlechterregelErfuellt .schoeffengericht ⟨201, 0, none, none, none⟩ true false [] [true, true, true, true] = .nein ∧
    geschlechterregelErfuellt .schoeffengericht ⟨201, 0, none, none, none⟩ true false [] [true, false, true, true] = .ja ∧
    geschlechterregelErfuellt .geschworenengericht ⟨127, 0, none, none, none⟩ true false [true, true, true, true, true, true, true, true] [] = .ja := by
  decide

/-- § 32 Abs 3: Außerhalb der Hauptverhandlung entscheidet der Vorsitzende allein, soweit dieses Gesetz nichts anderes bestimmt. Gilt eine andere Bestimmung oder liegt eine
    Hauptverhandlung vor, sagt Abs 3 nichts.
    * @key p32/abs3 -/
def vorsitzenderAllein (inHauptverhandlung andereBestimmung : Bool) : Ausgang :=
  vonWertungHinreichend (Wertung.ofBool (!inHauptverhandlung && !andereBestimmung))

/-- § 32 Abs 4 Satz 1: Die Schöffen üben in der Hauptverhandlung das Richteramt im vollen Umfang aus (außerhalb der Hauptverhandlung sagt die Vorschrift nichts). Der Umfang der Tätigkeit
    der Geschworenen richtet sich nach dem 15. Hauptstück (späteres Paket).
    * @key p32/abs4/satz1 -/
def schoeffenRichteramt (inHauptverhandlung : Bool) : Ausgang :=
  vonWertungHinreichend (Wertung.ofBool inHauptverhandlung)

/-- § 32 Abs 4 Satz 2: Soweit nichts anderes bestimmt wird, gelten die für Richter geltenden Vorschriften auch für Geschworene und Schöffen.
    * @key p32/abs4/satz2 -/
def richtervorschriftenAuchFuerLaien (andereBestimmung : Bool) : Ausgang :=
  vonWertungHinreichend (Wertung.ofBool !andereBestimmung)

/-- Beispiele zu § 32 Abs 3 und 4. -/
theorem abs3_abs4_beispiele :
    vorsitzenderAllein false false = .besteht ∧ vorsitzenderAllein true false = .nichtGeregelt ∧ vorsitzenderAllein false true = .nichtGeregelt ∧
    schoeffenRichteramt true = .besteht ∧ schoeffenRichteramt false = .nichtGeregelt ∧
    richtervorschriftenAuchFuerLaien false = .besteht ∧ richtervorschriftenAuchFuerLaien true = .nichtGeregelt := by
  decide

/-- **Brücke zu § 11 Abs 1:** Geschworene und Schöffen wirken an Hauptverhandlung und Urteilsfindung genau in den Spruchkörpern mit, in deren Besetzung sie vorgesehen sind: im
    Schöffengericht und im Geschworenengericht, nie beim Bezirksgericht und beim Einzelrichter des Landesgerichts.
    * @key p11/abs1 -/
theorem laienrichter_wirken_wo_besetzt (b : Gerichtsbesetzung) (s : Hauptverfahrensgericht) (t : Anklagetat) (v : Bool)
    (h : besetzungVon b s t v = .besteht) :
    0 < b.laien ↔ (s = .schoeffengericht ∨ s = .geschworenengericht) := by
  cases s <;> cases b <;> simp_all [besetzungVon, Gerichtsbesetzung.laien]

/-! ## § 32a: Besondere Gerichtsabteilungen für Wirtschaftsstrafsachen in Wien -/

/-- § 32a Abs 1: Den besonderen Gerichtsabteilungen beim Landesgericht für Strafsachen Wien obliegt für das gesamte Bundesgebiet das Hauptverfahren auf Grund von Anklagen wegen der
    in § 20a genannten Straftaten (`genannt20a`: Ergebnis von `Wirtschaftsstaatsanwaltschaft.zustaendigAbs1`), soweit die Delegierung nach § 39 Abs 1a erfolgt ist.
    * @key p32a/abs1 -/
def gerichtsabteilungWien (genannt20a : Ausgang) (delegiertNach39Abs1a : Bool) : Ausgang :=
  if delegiertNach39Abs1a then
    match genannt20a with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt
  else .ausgeschlossen

/-- § 32a Abs 2 Satz 1: Die besonderen Gerichtsabteilungen entscheiden nach §§ 31 und 32 durch Einzelrichter oder als Geschworenen- und Schöffengericht; das Bezirksgericht ist ausgeschlossen
    (auch für Taten, für die sonst das Bezirksgericht zuständig wäre: dann entscheidet der Einzelrichter).
    * @key p32a/abs2/satz1 -/
def zustaendigkeitWienerAbteilung (s : Hauptverfahrensgericht) (t : Anklagetat) : Ausgang :=
  match t.drohung with
  | .straflos => .nichtGeregelt
  | _ =>
    match s with
    | .bezirksgericht => .ausgeschlossen
    | .landesgerichtEinzelrichter => vonWertungAusloesend (Wertung.und (Wertung.nicht (geschworenenKriterium t)) (Wertung.nicht (schoeffenKriterium t)))
    | .schoeffengericht => zustaendigkeit .schoeffengericht t
    | .geschworenengericht => zustaendigkeit .geschworenengericht t

/-- Beispiele zu § 32a: Eine Tat mit einem Jahr Höchstmaß ginge sonst an das Bezirksgericht; in der Wiener Abteilung entscheidet der Einzelrichter des Landesgerichts. Bei Schöffen- und
    Geschworenengericht bleibt es bei §§ 31, 32. Die Abteilung wirkt nur bei Delegierung. -/
theorem wiener_abteilung_beispiele :
    zustaendigkeitWienerAbteilung .bezirksgericht (muster (.freiheitsstrafeMonate 0 12)) = .ausgeschlossen ∧
    zustaendigkeitWienerAbteilung .landesgerichtEinzelrichter (muster (.freiheitsstrafeMonate 0 12)) = .besteht ∧
    zustaendigkeitWienerAbteilung .schoeffengericht (muster (.freiheitsstrafeMonate 0 80)) = .besteht ∧
    zustaendigkeitWienerAbteilung .landesgerichtEinzelrichter (muster (.freiheitsstrafeMonate 0 80)) = .ausgeschlossen ∧
    gerichtsabteilungWien .besteht true = .besteht ∧ gerichtsabteilungWien .besteht false = .ausgeschlossen ∧
    gerichtsabteilungWien .nichtGeregelt true = .nichtGeregelt := by
  decide

/-! ## Zeilenproben der Kataloge und Rechenproben -/

/-- Eine Tat mit niedriger Strafdrohung (zwölf Monate Höchstmaß) und gegebenem Straftatbestand, sonst wie `muster`: Für die Proben der Katalogzeilen, damit nur der Katalog entscheidet. -/
def mitTatbestand (tb : Straftatbestand) : Anklagetat := { muster (.freiheitsstrafeMonate 0 12) with tatbestand := tb }

/-- Rechenproben zu § 29 Abs 2: Straflose und lebenslang bedrohte Taten, die Grenzen der Überschreitung nach § 313 StGB (um die Hälfte, höchstens 20 Jahre) und die Untergrenze. -/
theorem strafdrohung_proben :
    obergrenzeUeber .straflos 0 false = false ∧ obergrenzeUeber .straflos 0 true = false ∧ obergrenzeUeber .lebenslang 9999 false = true ∧ obergrenzeUeber .lebenslang 9999 true = true ∧
    obergrenzeUeber (.freiheitsstrafeMonate 0 200) 239 true = true ∧ obergrenzeUeber (.freiheitsstrafeMonate 0 100) 149 true = true ∧
    obergrenzeUeber (.freiheitsstrafeMonate 0 100) 150 true = false ∧ untergrenzeUeber .lebenslang 0 = false ∧ untergrenzeUeber .straflos 0 = false ∧
    untergrenzeUeber (.freiheitsstrafeMonate 13 20) 12 = true ∧ untergrenzeUeber (.freiheitsstrafeMonate 12 20) 12 = false := by
  decide

/-- Zeilenproben: Jede Zeile der Kataloge des § 30 Abs 1, § 31 Abs 2 und 3 trifft die Tat, die sie nennt (Absatz, Ziffer und Fall wie in der Zeile), und die Grenzen der Bereiche
    gelten; Paragraphen daneben, mit anderem Absatz, anderer Ziffer oder anderem Fall nicht. -/
theorem katalog_zeilen_proben :
    (∀ t ∈ [(⟨105, 0, none, none, none⟩ : Straftatbestand), ⟨107, 0, none, none, none⟩, ⟨107, 1, none, none, none⟩, ⟨107, 3, none, none, none⟩, ⟨153, 1, none, none, none⟩,
        ⟨153, 3, none, none, none⟩, ⟨159, 0, none, none, none⟩, ⟨177, 3, none, none, none⟩, ⟨177, 4, none, none, none⟩, ⟨177, 5, none, none, none⟩, ⟨181, 0, none, none, none⟩,
        ⟨181, 2, some 3, none, none⟩, ⟨181, 3, none, none, none⟩, ⟨181, 5, none, none, none⟩, ⟨181, 7, none, none, none⟩, ⟨181, 9, none, none, none⟩, ⟨247, 1, some 2, none, none⟩,
        ⟨283, 0, some 4, none, none⟩, ⟨247, 2, some 2, none, none⟩], katalogTrifft katalogBezirksgerichtAusnahmen t = .ja) ∧
    (∀ t ∈ [(⟨103, 0, none, none, none⟩ : Straftatbestand), ⟨242, 0, none, none, none⟩, ⟨244, 0, none, none, none⟩, ⟨246, 0, none, none, none⟩, ⟨248, 0, none, none, none⟩,
        ⟨249, 0, none, none, none⟩, ⟨251, 0, none, none, none⟩, ⟨252, 0, none, none, none⟩, ⟨258, 0, none, none, none⟩, ⟨279, 0, none, none, none⟩, ⟨280, 0, none, none, none⟩,
        ⟨316, 0, none, none, none⟩, ⟨320, 0, none, none, none⟩, ⟨321, 11, none, none, none⟩], katalogTrifft katalogGeschworenengericht t = .ja) ∧
    (∀ t ∈ [(⟨102, 0, none, none, none⟩ : Straftatbestand), ⟨104, 0, none, none, none⟩, ⟨241, 0, none, none, none⟩, ⟨243, 0, none, none, none⟩, ⟨245, 0, none, none, none⟩, ⟨247, 0, none, none, none⟩,
        ⟨259, 0, none, none, none⟩, ⟨278, 0, none, none, none⟩, ⟨281, 0, none, none, none⟩, ⟨315, 0, none, none, none⟩, ⟨321, 0, none, none, none⟩, ⟨321, 10, none, none, none⟩, ⟨249, 1, none, none, none⟩],
        katalogTrifft katalogGeschworenengericht t = .nein) ∧
    (∀ t ∈ [(⟨77, 0, none, none, none⟩ : Straftatbestand), ⟨78, 0, none, none, none⟩, ⟨79, 0, none, none, none⟩, ⟨131, 0, none, none, none⟩, ⟨140, 0, none, none, none⟩,
        ⟨142, 0, some 2, none, none⟩, ⟨202, 0, none, none, none⟩, ⟨205, 0, none, none, none⟩, ⟨207, 0, none, none, none⟩, ⟨274, 0, none, none, none⟩, ⟨275, 0, none, none, none⟩,
        ⟨302, 0, none, none, none⟩], katalogTrifft katalogSchoeffengericht t = .ja) ∧
    (∀ t ∈ [(⟨76, 0, none, none, none⟩ : Straftatbestand), ⟨80, 0, none, none, none⟩, ⟨130, 0, none, none, none⟩, ⟨141, 0, none, none, none⟩, ⟨142, 0, some 1, none, none⟩, ⟨203, 0, none, none, none⟩,
        ⟨204, 0, none, none, none⟩, ⟨206, 0, none, none, none⟩, ⟨273, 0, none, none, none⟩, ⟨276, 0, none, none, none⟩, ⟨301, 0, none, none, none⟩, ⟨303, 0, none, none, none⟩],
        katalogTrifft katalogSchoeffengericht t = .nein) ∧
    (∀ t ∈ [(⟨128, 0, some 1, some 5, none⟩ : Straftatbestand), ⟨130, 0, some 2, none, some 1⟩, ⟨132, 0, some 2, none, some 1⟩, ⟨133, 0, some 2, none, some 1⟩, ⟨147, 0, some 2, none, none⟩,
        ⟨148, 1, some 2, none, some 2⟩, ⟨153, 0, some 3, none, some 1⟩, ⟨156, 0, some 1, none, none⟩, ⟨157, 0, none, none, none⟩], katalogTrifft katalogSchoeffengerichtBetrag t = .ja) ∧
    (∀ t ∈ [(⟨127, 0, none, none, none⟩ : Straftatbestand), ⟨128, 0, some 1, some 4, none⟩, ⟨128, 0, some 2, some 5, none⟩, ⟨130, 0, some 2, none, some 2⟩, ⟨130, 0, some 1, none, some 1⟩,
        ⟨132, 0, some 2, none, some 2⟩, ⟨133, 0, some 2, none, some 2⟩, ⟨147, 0, some 1, none, none⟩, ⟨148, 0, some 2, none, some 2⟩, ⟨148, 1, some 2, none, some 1⟩,
        ⟨153, 0, some 3, none, some 2⟩, ⟨153, 0, some 2, none, some 1⟩, ⟨156, 0, some 2, none, none⟩, ⟨155, 0, none, none, none⟩, ⟨158, 0, none, none, none⟩],
        katalogTrifft katalogSchoeffengerichtBetrag t = .nein) := by
  decide

/-- Proben zur Zuständigkeit des Geschworenen- und Schöffengerichts nach Katalog: Die Katalogtat allein genügt beim Geschworenengericht; die Betragskatalogtat nur über 100 000 Euro (nicht bei genau
    100 000 Euro); Staatsschutzbezug nur mit Bezug auf eine Katalogtat; besondere Bestimmung nur für den genannten Spruchkörper. -/
theorem kriterium_proben :
    geschworenenKriterium (mitTatbestand ⟨103, 0, none, none, none⟩) = .ja ∧ geschworenenKriterium (mitTatbestand ⟨999, 0, none, none, none⟩) = .nein ∧
    geschworenenKriterium { mitTatbestand ⟨282, 0, none, none, none⟩ with bezugAufStaatsschutz := .ja } = .ja ∧
    geschworenenKriterium { mitTatbestand ⟨282, 0, none, none, none⟩ with bezugAufStaatsschutz := .nein } = .nein ∧
    geschworenenKriterium { mitTatbestand ⟨999, 0, none, none, none⟩ with bezugAufStaatsschutz := .ja } = .nein ∧
    geschworenenKriterium { mitTatbestand ⟨999, 0, none, none, none⟩ with besondereBestimmung := some .geschworenengericht } = .ja ∧
    geschworenenKriterium { mitTatbestand ⟨999, 0, none, none, none⟩ with besondereBestimmung := some .bezirksgericht } = .nein ∧
    schoeffenKriterium (mitTatbestand ⟨77, 0, none, none, none⟩) = .ja ∧ schoeffenKriterium (mitTatbestand ⟨999, 0, none, none, none⟩) = .nein ∧
    schoeffenKriterium { mitTatbestand ⟨157, 0, none, none, none⟩ with betragCent := 10000001 } = .ja ∧
    schoeffenKriterium { mitTatbestand ⟨157, 0, none, none, none⟩ with betragCent := 10000000 } = .nein ∧
    schoeffenKriterium { mitTatbestand ⟨157, 0, none, none, none⟩ with vorsatzBetragCent := 10000001 } = .ja ∧
    schoeffenKriterium { mitTatbestand ⟨105, 0, none, none, none⟩ with betragCent := 20000000 } = .nein ∧
    schoeffenKriterium { mitTatbestand ⟨999, 0, none, none, none⟩ with betragCent := 20000000 } = .nein ∧
    schoeffenKriterium { mitTatbestand ⟨999, 0, none, none, none⟩ with besondereBestimmung := some .schoeffengericht } = .ja ∧
    schoeffenKriterium { mitTatbestand ⟨999, 0, none, none, none⟩ with besondereBestimmung := some .geschworenengericht } = .nein ∧
    einzelrichterKriterium { mitTatbestand ⟨999, 0, none, none, none⟩ with besondereBestimmung := some .landesgerichtEinzelrichter } = .ja ∧
    einzelrichterKriterium { mitTatbestand ⟨999, 0, none, none, none⟩ with besondereBestimmung := some .schoeffengericht } = .nein ∧
    schoeffengerichtZustaendig (mitTatbestand ⟨77, 0, none, none, none⟩) = .ja ∧ schoeffengerichtZustaendig (mitTatbestand ⟨103, 0, none, none, none⟩) = .nein ∧
    schoeffengerichtZustaendig (mitTatbestand ⟨999, 0, none, none, none⟩) = .nein := by
  decide

/-- Proben zu den Katalogzeilen mit Absatz, Ziffer und Fall: Stimmt die Ziffer oder der Fall nicht, trifft die Zeile nicht; sie trifft nur, wenn alle drei übereinstimmen. -/
theorem katalogzeile_proben :
    katalogTrifft [par 128 0 (some 1) (some 5)] ⟨128, 0, some 1, some 4, none⟩ = .nein ∧ katalogTrifft [par 128 0 (some 1) (some 5)] ⟨128, 0, some 1, some 5, none⟩ = .ja ∧
    katalogTrifft [par 128 0 (some 1) (some 5)] ⟨128, 0, some 1, none, none⟩ = .offen ∧
    katalogTrifft [par 130 0 (some 2) none (some 1)] ⟨130, 0, some 2, none, some 2⟩ = .nein ∧ katalogTrifft [par 130 0 (some 2) none (some 1)] ⟨130, 0, some 2, some 7, some 1⟩ = .ja ∧
    katalogTrifft [par 130 0 (some 2) none (some 1)] ⟨130, 0, some 1, none, some 1⟩ = .nein := by
  decide

/-- Zeilenproben zu den Katalogen des § 32 Abs 1a (zwei Richter im Schöffengericht): Jede Zeile trifft die Tat, die sie nennt; die Beträge gelten nur, wenn sie überschritten sind (100 000
    Euro bei Z 5, eine Million Euro bei Z 2 und 6); Nachbarparagraphen treffen nicht. -/
theorem zwei_richter_proben :
    (∀ n ∈ [76, 143, 169, 171, 173, 176, 201, 202, 205, 206, 207, 278], zweiRichterKatalog (mitTatbestand ⟨n, if n = 278 then 2 else 0, none, none, none⟩) = .ja) ∧
    zweiRichterKatalog (mitTatbestand ⟨177, 1, none, none, none⟩) = .ja ∧
    (∀ n ∈ [75, 77, 142, 144, 168, 170, 172, 174, 175, 177, 200, 203, 204, 208, 277, 279], zweiRichterKatalog (mitTatbestand ⟨n, 0, none, none, none⟩) = .nein) ∧
    zweiRichterKatalog (mitTatbestand ⟨177, 2, none, none, none⟩) = .nein ∧ zweiRichterKatalog (mitTatbestand ⟨278, 1, none, none, none⟩) = .nein ∧
    zweiRichterKatalog (mitTatbestand ⟨278, 3, none, none, none⟩) = .nein ∧
    zweiRichterKatalog { mitTatbestand ⟨304, 0, none, none, none⟩ with betragCent := 10000001 } = .ja ∧ zweiRichterKatalog { mitTatbestand ⟨307, 0, none, none, none⟩ with betragCent := 10000001 } = .ja ∧
    zweiRichterKatalog { mitTatbestand ⟨302, 0, some 2, none, some 2⟩ with betragCent := 10000001 } = .ja ∧
    zweiRichterKatalog { mitTatbestand ⟨304, 0, none, none, none⟩ with betragCent := 10000000 } = .nein ∧ zweiRichterKatalog { mitTatbestand ⟨305, 0, none, none, none⟩ with betragCent := 10000001 } = .nein ∧
    zweiRichterKatalog { mitTatbestand ⟨303, 0, none, none, none⟩ with betragCent := 10000001 } = .nein ∧ zweiRichterKatalog { mitTatbestand ⟨306, 0, none, none, none⟩ with betragCent := 10000001 } = .nein ∧
    zweiRichterKatalog { mitTatbestand ⟨302, 0, some 2, none, some 1⟩ with betragCent := 10000001 } = .nein ∧
    zweiRichterKatalog { mitTatbestand ⟨302, 1, some 2, none, some 2⟩ with betragCent := 10000001 } = .nein ∧
    zweiRichterKatalog { mitTatbestand ⟨302, 0, some 1, none, some 2⟩ with betragCent := 10000001 } = .nein ∧
    zweiRichterKatalog { mitTatbestand ⟨302, 0, some 3, none, some 2⟩ with betragCent := 10000001 } = .nein ∧
    zweiRichterKatalog { mitTatbestand ⟨302, 0, some 2, none, some 3⟩ with betragCent := 10000001 } = .nein ∧
    zweiRichterKatalog { mitTatbestand ⟨999, 0, none, none, none⟩ with wertabhaengigesVermoegensdelikt := .ja, betragCent := 100000001 } = .ja ∧
    zweiRichterKatalog { mitTatbestand ⟨999, 0, none, none, none⟩ with wertabhaengigesVermoegensdelikt := .ja, betragCent := 100000000 } = .nein ∧
    zweiRichterKatalog { mitTatbestand ⟨999, 0, none, none, none⟩ with wertabhaengigesVermoegensdelikt := .nein, betragCent := 100000001 } = .nein ∧
    zweiRichterKatalog { mitTatbestand ⟨999, 0, none, none, none⟩ with finanzvergehen := true, betragCent := 100000001 } = .ja ∧
    zweiRichterKatalog { mitTatbestand ⟨999, 0, none, none, none⟩ with finanzvergehen := true, betragCent := 100000000 } = .nein ∧
    zweiRichterKatalog { mitTatbestand ⟨999, 0, none, none, none⟩ with finanzvergehen := false, betragCent := 100000001 } = .nein ∧
    zweiRichterKatalog (mitTatbestand ⟨321, 0, none, none, none⟩) = .nein ∧ zweiRichterKatalog (mitTatbestand ⟨320, 0, none, none, none⟩) = .nein ∧
    zweiRichterKriterium (mitTatbestand ⟨999, 0, none, none, none⟩) true = .ja ∧ zweiRichterKriterium (mitTatbestand ⟨999, 0, none, none, none⟩) false = .nein ∧
    zweiRichterKriterium (mitTatbestand ⟨76, 0, none, none, none⟩) false = .ja := by
  decide

/-- Rechenproben zu den Beträgen und zum Abschnitt: 100 000 Euro und eine Million Euro in Cent; der 25. Abschnitt des Besonderen Teils (§ 321 ff) wird an § 321 erkannt. -/
theorem betrag_und_abschnitt_proben :
    betragUeber { muster (.freiheitsstrafeMonate 0 12) with betragCent := 10000001 } hunderttausendEuro = true ∧
    betragUeber { muster (.freiheitsstrafeMonate 0 12) with betragCent := 10000000 } hunderttausendEuro = false ∧
    betragUeber { muster (.freiheitsstrafeMonate 0 12) with betragCent := 100000001 } eineMillionEuro = true ∧
    betragUeber { muster (.freiheitsstrafeMonate 0 12) with betragCent := 100000000 } eineMillionEuro = false ∧
    abschnitt25 ⟨321, 0, none, none, none⟩ = true ∧ abschnitt25 ⟨320, 0, none, none, none⟩ = false ∧ abschnitt25 ⟨322, 0, none, none, none⟩ = false := by
  decide

/-- Proben zu den Aufgaben des Ermittlungsverfahrens und zur Besetzung: Genau die sechs Aufgaben des Abs 1 (Z 1 bis 4, 6 und 7; Z 5 ist aufgehoben); die Zahl der Richter und Laien je Besetzung. -/
theorem aufgaben_besetzung_proben :
    ermittlungsaufgaben.length = 6 ∧ Landesgerichtsaufgabe.beweisaufnahme.besetzung = .einzelrichter ∧
    (∀ a ∈ [Landesgerichtsaufgabe.beweisaufnahme, .zwangsmittelantraege, .einspruchSubjektivesRecht, .einstellungsantrag, .ausforschungBeschuldigter, .verteidigungskostenbeitrag], a ∈ ermittlungsaufgaben) ∧
    Gerichtsbesetzung.einzelrichter.richter = 1 ∧ Gerichtsbesetzung.schoeffenEinRichter.richter = 1 ∧ Gerichtsbesetzung.schoeffenZweiRichter.richter = 2 ∧ Gerichtsbesetzung.schwurgericht.richter = 3 ∧
    Gerichtsbesetzung.einzelrichter.laien = 0 ∧ Gerichtsbesetzung.schoeffenEinRichter.laien = 2 ∧ Gerichtsbesetzung.schoeffenZweiRichter.laien = 2 ∧ Gerichtsbesetzung.schwurgericht.laien = 8 := by
  decide

/-- Grenzproben zu § 32 Abs 2: Genau zwei Geschworene des Geschlechts genügen, einer nicht; beim Schöffengericht genügt einer; die Paragraphen 201 und 207 gehören zur Regel, 200 und 208 nicht;
    beim Bezirksgericht gibt es keine Anforderung. -/
theorem geschlechterregel_grenzen :
    geschlechterregelErfuellt .geschworenengericht ⟨201, 0, none, none, none⟩ true false [true, true, false, false, false, false, false, false] [] = .ja ∧
    geschlechterregelErfuellt .geschworenengericht ⟨201, 0, none, none, none⟩ true false [true, false, false, false, false, false, false, false] [] = .nein ∧
    geschlechterregelErfuellt .geschworenengericht ⟨201, 0, none, none, none⟩ true false [true, true, true, true, true, true, false, false] [] = .ja ∧
    geschlechterregelErfuellt .geschworenengericht ⟨201, 0, none, none, none⟩ true false [true, true, true, true, true, true, true, false] [] = .nein ∧
    geschlechterregelErfuellt .geschworenengericht ⟨207, 0, none, none, none⟩ true false [true, true, true, true, true, true, true, true] [] = .nein ∧
    geschlechterregelErfuellt .geschworenengericht ⟨200, 0, none, none, none⟩ true false [true, true, true, true, true, true, true, true] [] = .ja ∧
    geschlechterregelErfuellt .geschworenengericht ⟨208, 0, none, none, none⟩ true false [true, true, true, true, true, true, true, true] [] = .ja ∧
    geschlechterregelErfuellt .schoeffengericht ⟨201, 0, none, none, none⟩ true false [] [true, false] = .ja ∧
    geschlechterregelErfuellt .schoeffengericht ⟨201, 0, none, none, none⟩ true false [] [true, true] = .nein ∧
    geschlechterregelErfuellt .schoeffengericht ⟨201, 0, none, none, none⟩ true false [] [false, false] = .nein ∧
    geschlechterregelErfuellt .bezirksgericht ⟨201, 0, none, none, none⟩ true false [] [] = .ja ∧
    geschlechterregelErfuellt .landesgerichtEinzelrichter ⟨201, 0, none, none, none⟩ true false [] [] = .ja := by
  decide

/-- Weitere Proben zur Wiener Abteilung: Der Einzelrichter ist ausgeschlossen, wenn Schöffen- oder Geschworenengericht zuständig wäre; das Geschworenengericht bleibt bei § 31 Abs 2. -/
theorem wiener_abteilung_proben :
    zustaendigkeitWienerAbteilung .landesgerichtEinzelrichter (mitTatbestand ⟨103, 0, none, none, none⟩) = .ausgeschlossen ∧
    zustaendigkeitWienerAbteilung .landesgerichtEinzelrichter (mitTatbestand ⟨77, 0, none, none, none⟩) = .ausgeschlossen ∧
    zustaendigkeitWienerAbteilung .landesgerichtEinzelrichter (mitTatbestand ⟨999, 0, none, none, none⟩) = .besteht ∧
    zustaendigkeitWienerAbteilung .geschworenengericht (muster .lebenslang) = .besteht ∧
    zustaendigkeitWienerAbteilung .geschworenengericht (mitTatbestand ⟨999, 0, none, none, none⟩) = .ausgeschlossen := by
  decide

/-- Gegenproben zu Zeilen mit Absatz: Bei anderem Absatz trifft die Zeile nicht (die Angabe in der Zeile ist wesentlich, nicht beliebig). -/
theorem katalog_absatz_gegenproben :
    katalogTrifft katalogBezirksgerichtAusnahmen ⟨247, 1, some 3, none, none⟩ = .nein ∧ katalogTrifft katalogBezirksgerichtAusnahmen ⟨247, 2, some 3, none, none⟩ = .nein ∧
    katalogTrifft katalogBezirksgerichtAusnahmen ⟨181, 2, some 4, none, none⟩ = .nein ∧ katalogTrifft katalogBezirksgerichtAusnahmen ⟨247, 1, none, none, none⟩ = .offen ∧
    katalogTrifft katalogBezirksgerichtAusnahmen ⟨247, 2, none, none, none⟩ = .offen ∧
    katalogTrifft katalogSchoeffengerichtBetrag ⟨132, 0, some 3, none, some 1⟩ = .nein ∧ katalogTrifft katalogSchoeffengerichtBetrag ⟨148, 1, some 3, none, some 2⟩ = .nein ∧
    katalogTrifft katalogSchoeffengerichtBetrag ⟨132, 0, none, none, some 1⟩ = .offen ∧ katalogTrifft katalogSchoeffengerichtBetrag ⟨148, 1, none, none, some 2⟩ = .offen ∧
    katalogTrifft katalogSchoeffengerichtBetrag ⟨133, 0, some 3, none, some 1⟩ = .nein ∧ katalogTrifft katalogSchoeffengerichtBetrag ⟨133, 0, none, none, some 1⟩ = .offen ∧
    katalogTrifft katalogSchoeffengerichtBetrag ⟨153, 0, none, none, some 1⟩ = .offen := by
  decide

end AustrianLawLean.StPO.SachlicheZustaendigkeit
