# Review EO Paket 3 (PR #1201, Head 641eb5d5)

Quelle: https://github.com/haraldschilly/austrian-law-lean/pull/1201#issuecomment-7884501263

## Review EO Paket 3

Danke! Das unabhängige Review hat 6 Befunde gefunden: Klasse 1 keinen, Klasse 2 einen, Klasse 3 vier, Klasse 4 einen. Das frühe Gate läuft noch, sein Ergebnis kommt nach.

1. **Klasse 2, § 35 Abs 1 Satz 2 und Abs 2 Satz 5** (`Einwendungen35.lean:209`, `:211`, `:214`, `:274`–`:280`): `gerichtlich35` gibt für `Akt1.verwaltungsakt` (Z 12) und `Akt1.verwaltungsstrafe` (Z 14) fest `nein`.
   - Diese Konstruktoren umfassen auch Entscheidungen der Verwaltungsgerichte, des VwGH und des VfGH (`Exekutionstitel1.lean:194`, `:200`). Richtig wäre `offen`.
   - Ebenso bei `behoerdentitel35`: Ein Verwaltungsgericht ist nicht ohne Weiteres die „Behörde, von der der Titel ausgegangen ist“.
2. **Klasse 3, § 44 Abs 1 mit RS0103123** (`Aufschiebung42.lean:376`–`:378`, Beispiel bei `:581`): `unterhaltSichergestellt44` macht aus der notwendigen Bedingung („nur dann sichergestellt, wenn …“) ein hinreichendes `ja`.
   - Richtig wäre `offen` ab dem Richtsatz und `nein` darunter.
3. **Klasse 3, § 40 Abs 1 gegen § 39 Abs 1 Z 6** (`Einstellung39.lean:247`–`:251`, `:143`): Der Bezugstag der „einstweilen noch nicht abgelaufenen Frist“ ist fest verdrahtet (Tag der Bewilligung), ohne Eingabe und ohne Beispielsatz.
   - Er sollte eine Eingabe sein oder als Lesart gerechnet werden.
4. **Klasse 3, § 49a Abs 4 („erst bei Vollzügen“)** (`anwendbar49a`): Das `besteht` nach den drei Jahren und bei „kein fortgesetztes Verfahren“ geht über die notwendige Bedingung hinaus. Richtig wäre `nichtGeregelt`.
5. **Klasse 3, § 48 Abs 2 Satz 3** (`Vermoegensverzeichnis47.lean:270`–`:274`): `hoechstTage48` kürzt eine unmögliche Eingabe (`fruehereTage` über sechs Monate) per Nat-Subtraktion still auf 0. Richtig wäre `none`.
6. **Klasse 4** (`Einstellung39.lean:143`): Der Kopf nennt einen Parameternamen in Code-Schrift („Eingabe `tag`“).

Außerdem: Teil A hatte nach den neuen Sätzen keinen vollen Mutationsnachlauf. Bitte für die geänderten Definitionen einen Lauf mit `-j 2` machen und die Endstände in die Modulköpfe schreiben.

Bitte alle Befunde als Fix-Commit auf diesem Branch beheben. Den Review-Bericht bitte als `reviews/2026-12-20-eo-paket-3-review.md` mitcommitten.

<details><summary>Vollständiger Review-Bericht</summary>

# Review EO Paket 3 (PR #1201, Head 641eb5d5), §§ 35 bis 49a EO

Gelesen: alle sechs Module vollständig im Code (ohne Beispielsätze im Einzelnen), Gesetzestext je Paragraph über `tools/saetze.py`, Berichte der Werkzeuge. Keine RIS-Abfrage, kein Gate, nichts im Repo geändert. Pfade relativ zu `/home/hsy/p/austrian-law-lean-p1201`.

## Befunde

1. **Klasse 2 (unehrlicher Ergebnistyp), § 35 Abs 1 Satz 2 (`p35/abs1/satz2`), `AustrianLawLean/EO/Einwendungen35.lean:209` und `:211`, `:214`.** `gerichtlich35` gibt für `Akt1.verwaltungsakt` (Z 12) und `Akt1.verwaltungsstrafe` (Z 14) sicher `nein`. Diese Konstruktoren umfassen laut `Exekutionstitel1.lean:194` und `:200` auch Erkenntnisse und Beschlüsse der Verwaltungsgerichte, des VwGH und des VfGH sowie Entscheidungen von „Gerichten“ (Z 14). Ob das „gerichtliche Entscheidungen“ im Sinn des Satzes 2 sind, sagt der Text nicht. Richtig wäre `offen` (wie bei Aufkündigung und Schiedsspruch); der Docstring (Z. 194) und `gerichtlich35_einteilung` (Z. 531 ff) nennen nur „Akte der Verwaltungsbehörden“. Dasselbe gilt für die Stelle nach § 35 Abs 2 Satz 5 (`behoerdentitel35`, Z. 274 bis 280): „Behörde, von der der Titel ausgegangen ist“ trifft auf ein Verwaltungsgericht nicht ohne Weiteres zu.

2. **Klasse 3 (Hausregel „nur wenn“/notwendige Bedingung), § 44 Abs 1 mit RS0103123 (`p44/abs1`), `AustrianLawLean/EO/Aufschiebung42.lean:376` bis `:378`.** `unterhaltSichergestellt44` macht aus der notwendigen Bedingung des Rechtssatzes („nur dann sichergestellt, wenn Einkünfte in Höhe des Ausgleichszulagenrichtsatzes“) ein hinreichendes `ja` (`ausgleichszulagenrichtsatz ≤ einkuenfte`). Der Docstring räumt „Folgerung“ ein. Richtig: Unterschreitung `nein`, Erreichen `offen`. Wirkung: `bewilligungNach44 .rechtsprechung` lässt bei laufendem Unterhalt und Einkünften am Richtsatz den Ausschluss entfallen, obwohl der Rechtssatz das nicht trägt. Auch der Beispielsatz bei Z. 581 (1 200 Euro `ja`) legt das Ergebnis fest.

3. **Klasse 3 (Lesart fest verdrahtet, uneinheitlich), § 40 Abs 1 Satz 1 gegen § 39 Abs 1 Z 6 und § 36 Abs 1 Z 3, `AustrianLawLean/EO/Einstellung39.lean:247` bis `:251` (`grund40` mit `bewilligung`), `:143` (Annahme).** „Für eine einstweilen noch nicht abgelaufene Frist“ misst § 40 am Tag der Bewilligung, § 39 Z 6 am Entscheidungstag (`tag`), § 36 Z 3 wieder an der Bewilligung. Der Text nennt den Bezugstag nicht; der Paketbericht führt das selbst als zu prüfende Annahme. Nach Haus- und AGENTS-Regel (Lesarten als Eingabe, keine stille Entscheidung) müsste der Bezugstag Eingabe sein oder beide Tage müssten als Lesart (beide Enden, dazwischen `offen`) gerechnet werden. Für § 40 spricht sachlich einiges dafür, den Entscheidungs- oder Antragstag zu nehmen: Ein längst abgelaufener Verzicht rechtfertigt keine Einstellung. Auch kein Beispielsatz zeigt den Unterschied (`verzichtWirkt35`-Sätze testen nur die Feiertagsverschiebung).

4. **Klasse 3 (Hausregel „erst/nur“, § 49a Abs 4 `p49a/abs4`), `AustrianLawLean/EO/Zahlungsunfaehigkeit49a.lean` `anwendbar49a`.** „Abs 1 und 2 sind erst bei Vollzügen anzuwenden, die nach mehr als drei Jahren stattfinden“ ist eine notwendige Bedingung. Das Ergebnis `besteht` nach den drei Jahren und bei „kein fortgesetztes Verfahren“ sagt mehr, als der Text trägt (richtig: `nichtGeregelt`; der Wert `besteht` wird in `innehalten49a` und `feststellung49a` nur als „nicht blockiert“ gelesen, die Wirkung ist also folgenlos, die Kodierung aber hausregelwidrig). Nur der Ausschluss ist belegt.

5. **Klasse 3 (unmögliche Eingabe), § 48 Abs 2 Satz 3 (`p48/abs2/satz3`), `AustrianLawLean/EO/Vermoegensverzeichnis47.lean:270` bis `:274` (`hoechstTage48`).** `fruehereTage` größer als die sechs Monate wird durch die Nat-Subtraktion still zu 0 Tagen gekürzt statt mit `none` abgefangen (Hausregel: unmögliche Eingaben → `none`). Geringe Wirkung.

6. **Klasse 4 (Prosa), `AustrianLawLean/EO/Einstellung39.lean:143`.** Im Kopf (Abschnitt „Annahmen“) steht der Parametername in Code-Schrift („Eingabe `tag`“). Hausregel: keine Backticks um Parameternamen in Kopftexten. Richtig: „Eingabe: der Entscheidungstag“.

Geprüft ohne Befund unter den Hausregeln: „Fassung:“-Zeilen enthalten nur eigene NOR (alle sechs); alle Satznamen der `-- Modultabelle`-Zeilen stehen im Projekt genau einmal und sind genau einmal deklariert; Schlusssatz „Keine Rechtsauskunft. Siehe README.“ in allen sechs Köpfen; Gerichte bei Nicht-OGH-Rechtssätzen in den Spannungen genannt (LG Feldkirch, LG Leoben, LG Salzburg, LG für ZRS Wien, LG für ZRS Graz); keine reinen Zählsätze und keine `rfl` über wirkungslose Parameter bemerkt (nur gelesen, nicht maschinell geprüft).

## Werkzeuge

* **stellen** (`python3 tools/stellen.py <6 Module> --streng`): 56/56 Absätze, 137/137 Sätze zugeordnet; 0 Fehler, 0 Warnungen. Keine `@nicht-modelliert`-Stelle, also keine Begründung zu prüfen.
* **hinweise** (`python3 tools/hinweise.py <6 Module>`): 0 Fehler, 0 Hinweise, 157 Rechtssatz-Zitate geprüft, 0 nicht prüfbar. Kein Hinweis zu bewerten. Die 157 Rechtssätze sind damit nur zitatseitig geprüft. Inhaltlich gelesen: Spannungen sind überwiegend als Sicht (`Sicht5b`) oder Lesart gerechnet (RS0000598, RS0106417, RS0001493, RS0000938, RS0001979, RS0001590, RS0001630, RS0107714, RS0001705, RS0113235, RS0001758 gegen RS0001684, RWZ0000215, RGZ0000100). Rechtssätze zu älteren Fassungen sind erkannt: RS0107714 („frühere Gliederung als § 47 Abs 2“, Z. 57 in `Vermoegensverzeichnis47`), RS0001726 (frühere dreijährige Frist, § 49), RS0001705 (Offenbarungseid, Strafsenat). Einzige Ausnahme zur Sicht-Trennung: RGZ0000100 in `zahlungsunfaehig49a` (Lesart eines Landesgerichts ist fest verdrahtet, ohne Wortlautsicht; die EO definiert den Begriff nicht, § 66 IO ist die naheliegende Lesart; kein Befund, nur Hinweis).
* **mutiere**: Kein MUTBERICHT vorgegeben; Endstände aus den Modulköpfen gelesen (Einwendungen35 108 gültig/88 getötet/20 überlebt, davon 17 danach durch neue Sätze getötet, 3 gleichwertig; Einstellung39 89/74/15, 10 danach getötet, 5 gleichwertig; Zahlungsvereinbarung45a 49/40/9, 3 danach getötet, 6 gleichwertig; Aufschiebung42 87/80/7, alle 7 gleichwertig; Vermoegensverzeichnis47 127/106/21 und Nachlauf 17/15/2, 14 gleichwertig; Zahlungsunfaehigkeit49a 65/53/12 und Nachlauf 27/25/2, 6 gleichwertig). Alle Überlebenden sind je Modul behandelt (gleichwertig begründet oder durch Satz getötet). Teil A (Einwendungen35, Einstellung39, Zahlungsvereinbarung45a) hatte nach den neuen Sätzen keinen vollen zweiten Lauf; die Tötungen stützen sich auf Handmutanten, die ich nicht nachvollziehen konnte (Kopien unter `~/scratch/eo/` nicht geprüft). Eigener Stichprobenlauf: `tools/mutiere.py AustrianLawLean/EO/Einstellung39.lean --mut ~/scratch/mut/p1201-review -j 2 --def einstellung39 --def einstellung40 --def tatbestand39 --def erklaerung39`: 34 Mutanten, 28 gültig, 25 getötet, 3 überlebt, 6 ungültig. Die drei Überlebenden sind die im Kopf genannten kommutativen Vertauschungen (`tatbestand39` Z 3 und Z 10, `einstellung40` `Wertung.und`). „Definitionen ohne Killer“: keine. Die Zeile „Sätze ohne brechenden Mutanten (13/20)“ gilt nur für die vier gewählten Definitionen und ist deshalb ohne Aussagekraft (die übrigen Sätze betreffen andere Definitionen).

## Satz für Satz

Gesetzestext gegen den Code gelesen (Bedingung, Richtung, Verknüpfung, Ergebnis bei Schweigen):

* § 35: in Ordnung bis auf Befund 1 (Abs 1 Satz 2 und Abs 2 Satz 5). Abs 1 Satz 1 (notwendige Bedingung), Abs 3 Satz 1 und 2 (`imstande35`, `gleichzeitig35`), Abs 4 (nur ganze Stattgebung) in Ordnung.
* § 36: in Ordnung (Z 1 bis 3 über `genannt36`; Rekurs-Vorbehalt als Sicht; Z 3 Bezugstag siehe Befund 3).
* § 37: in Ordnung (Abs 1 bis 4, Streitgenossen, `gericht37` mit Tag des Vollzugsbeginns `offen`, Gericht nur bei Tag-Gleichheit offen).
* § 38: in Ordnung (Abs 1 Bezirksgericht; Abs 2 und 3 über JN-Bausteine).
* § 39: in Ordnung; Z 8 (`ertrag ≤ kosten`) und Z 10 (`oder` der Negationen) stimmen mit dem Text überein; Abs 2 Satz 1 (Z 1, 6, 7 „nur auf Antrag“) als notwendige Bedingung; Z 6 siehe Befund 3 (Bezugstag). Abs 2 Satz 3: der Redaktionsfehler „Abs. 1 Abs. 1 Z 6“ als Z 6 gelesen, im Kopf genannt.
* § 40: Befund 3 (Bezugstag); sonst in Ordnung (Abs 1 Satz 2 und 3: Einvernehmung, unbedenkliche Urkunden `nichtGeregelt`; Abs 2: Rechtsweg).
* § 41, § 41a: in Ordnung.
* § 42: in Ordnung (Z 3 mit Auswahl der Ziffern des § 39 Abs 1 `z3Grund42`: Z 2 bis 4, 6, 8, 10 und § 40 stimmt; Abs 2 und 3 mit Verweis auf § 7 Abs 3 und 4, Wiederverwendung von `Bewilligung7`).
* § 43: in Ordnung (Abs 2 „nur dann“ notwendige Bedingung, Abs 3 Teilbeträge).
* § 44: Befund 2 (RS0103123). Abs 2 Z 1 bis 3, Abs 3, 4, 5 sonst in Ordnung; 14 Tage über `rahmen7` mit `vollzug.val.toTag + 14` gleich wie in `Bewilligung7.lean:389`/`:393`.
* § 45: in Ordnung (Abs 2 Zuständigkeit nach Vollzugsbeginn mit `Vollzug16.begonnen16`; Abs 3 Einvernehmung).
* § 45a: in Ordnung (Abs 1 Satz 2 „erst nach“ als notwendige Bedingung, Satz 3 mit Lesart `Lesart45a` ohne Voreinstellung, Abs 2 Satz 2 ohne „erst“ ohne Umkehrschluss). Zum Zweifel des Berichts: Antrag oder Zustimmung bleiben Voraussetzung, ist als Annahme ausgewiesen und vertretbar.
* § 46: in Ordnung (Befriedigung „nach Erlassung“ am selben Tag `offen`; „nur dann“ als notwendige Bedingung; RS0118550 als Sicht).
* § 47: in Ordnung (Z 1 Lesart des „zumindest“ ausgewiesen; Z 2; Abs 2 Mindestliste „insbesondere“; Abs 3 und 4). Hinweis: Z 1 Satz 2 endet im amtlichen Text mit „oder wenn“ vor Z 2; das Modell liest Z 1 und Z 2 als Alternativen, wie vom Satzbau der Ziffern vorgegeben; keine Abweichung.
* § 48: in Ordnung bis auf Befund 5 (Abs 2 Satz 3: sechs Monate, `Lesart48` für § 361, Zählung offen; Abs 1 Satz 3 „zwei weitere Versuche“; Abs 4 Wirksamkeit mit Lesart des Beginns nach RWZ0000215).
* § 49: in Ordnung (Abs 1 Satz 1 und 2 „nur dann“ als notwendige Bedingung, Satz 3 über `Exekutionspaket19.mehrAlsEinJahr49`; Abs 2).
* § 49a: Befund 4 (Abs 4); Abs 1, 2, 3 (Z 1 bis 4 Kleene-„oder“) und 5 (Lesart `jedeZiffer`/`kumulativ`) in Ordnung; Bewilligung nach Abs 2 Satz 3 ohne Parameter „bewegliches Vermögen“ (liegt beim Aufrufer, kein Scheinparameter).

Konsistenz: Wiederverwendung statt doppelter Begriffe ist durchgehend gegeben (`Zustaendigkeit5b.Sicht5b`/`beide5b`, `Bewilligung7.rahmen7`/`eingetreten7`/`verbindung7`/`wahlrecht12`/`Erklaerung15`, `Vollzug16.begonnen16`/`fortsetzungOhneSicherheit16`/`alsWertung18`/`unter18`, `Exekutionspaket19.mehrAlsEinJahr49`, `Mitwirkung27a.alsOrgan27a`, `Unterhaltsexekution.unterschiedsbetrag`, `ZPO.Sicherheitsleistung56.zulaessig56`, `IO.Insolvenzgruende.zahlungsunfaehig`, `JN.Zustaendigkeit.*`). `Grund39` wird von `Aufschiebung42` als einziger Typ der Einstellungsgründe benutzt. `nachTag35` ist ein neuer Baustein; ein gleichwertiger Baustein in `AustrianLawLean/EO` oder `Grundlagen` fand sich nicht (`Grundlagen/Stufenbau.lean:610` `vorTag` ist `Bool` mit anderem Datumstyp). AbgEO wird über `Exekutionstitel1` (Rückstandsausweis) erreicht, nicht neu modelliert. Die Abweichungs- und Abgleichssätze (`weiterleitung39_und_7`, `abs3_42_wie_7`, `neuerlicheAbgabe49_wie_20`, `fortsetzung49a_und_18`) wurden nicht einzeln neu bewiesen, sondern nur auf Vollständigkeit der Aussage gelesen.

## Eigene Mutanten

* Stichprobenlauf mit dem Werkzeug (siehe oben, `Einstellung39.lean`, vier Definitionen): 3 Überlebende, alle gleichwertig (`Einstellung39.lean:302`, `:309`, `:429`).
* Keine eigenen Handmutanten gebaut.

## Gegenprobe Offenes Recht

Nicht gemacht (Auftrag: keine RIS-Abfragen; keine externe Quelle).

## Nicht geprüft

* Beispielsätze und Beweise im Einzelnen (nur gelesen, soweit sie Befunde berührten); alle Sätze wurden vom Build des Branches erzeugt (`.lake` vorhanden), aber ich habe nichts neu gebaut.
* Die in den Köpfen genannten Handmutanten der Teil-Agenten unter `~/scratch/eo/` und die Zahlen des Berichts `reviews/2026-12-20-eo-paket-3.md` zu Gate, `lake build`, Linkprüfung, Stand (`stand/EO-10001700.json`): nicht nachgeprüft (kein Gate, kein Vollbau).
* Der Inhalt der übrigen Rechtssätze außerhalb der Spannungen (`nicht modelliert`) und RIS-Wortlaut selbst (nur über `saetze.py` aus dem Zwischenspeicher).
* Das Einzelrecht der Annahmen aus dem Paketbericht: § 36 Abs 1 Z 3 (Bezugstag, hier als Befund 3 geführt), § 38 Abs 1 (nur Bezirksgericht-Fall), § 32 IO als Eingabe, Ausgleichszulagenrichtsatz 1 200 Euro als Beispielwert (hier nur im Zusammenhang mit Befund 2 bewertet), § 361 als Lesart.

</details>


