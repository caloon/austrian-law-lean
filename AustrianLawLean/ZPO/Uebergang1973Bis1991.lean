import AustrianLawLean.ZPO.UebergangRegel

/-!
# Übergangsbestimmungen der Änderungsgesetze 1973, 1983, 1986 und 1991 (Art. 8 § 2, Art. 8 § 4, Art. 17 § 2 und Art. 34 ZPO)

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): Art. 8 § 4 (`NOR40141377`), Art. 17 § 2 (`NOR12160147`), Art. 8 § 2 (`NOR12160148`), Art. 34 (`NOR12160150`).

Zitate:
* **Art. 8 § 4 ZPO (BGBl. I Nr. 569/1973):**
  * Art 8 § 4: „Hat eine Partei vor Inkrafttreten dieses Bundesgesetzes die Bewilligung des Armenrechts beantragt, ist aber in diesem Zeitpunkt darüber noch nicht rechtkräftig entschieden, so ist das von ihr vorgelegte Armenrechtszeugnis als Vermögensbekenntnis nach § 66 ZPO in der Fassung des Art. II dieses Bundesgesetzes anzusehen.“
* **Art. 17 § 2 ZPO (BGBl. Nr. 135/1983):**
  * Art 17 § 2 Abs 1 Satz 1: „Es sind anzuwenden“
  * Art 17 § 2 Abs 1 Z 1: „betrifft die JN, RGBl. Nr. 111/1895;“
  * Art 17 § 2 Abs 1 Z 2: „Art. II Z 8 bis 10, Art. III Z 2 und 3, Art. IV Z 3, 49, 52, 53, 56, 57, 59 bis 63 und 64 lit. a sowie Art. V Z 14 auf Vorgänge, die nach dem 30. April 1983 vorzunehmen sind beziehungsweise vorgenommen werden;“
  * Art 17 § 2 Abs 1 Z 3: „Art. IV Z 12 bis 16 und 39 sowie Art. X Z 3 auf Anträge beziehungsweise Begehren, die nach dem 30. April 1983 gestellt werden;“
  * Art 17 § 2 Abs 1 Z 4: „Art. IV Z 18 auf Schriftsätze, die nach dem 30. April 1983 eingebracht werden;“
  * Art 17 § 2 Abs 1 Z 5: „Art. IV Z 17, 20, 55, 70 lit. a, 88 und 118 sowie Art. V Z 8, 9 und 11 auf Fristen, die vor dem 1. Mai 1983 noch nicht zu laufen begonnen haben;“
  * Art 17 § 2 Abs 1 Z 6: „Art. II Z 13 und 54 lit. a, Art IV Z 38, 54, 58, 72 lit. b, 106 und 112 sowie Art. VIII Z 1, wenn der betreffende Beschluß nach dem 30. April 1983 gefaßt wird (§ 416 Abs. 2 ZPO);“
  * Art 17 § 2 Abs 1 Z 7: „Art. IV Z 19, 24, 25, 77 bis 81, 83 lit. b, 84 bis 87, 90 bis 93, 95, 107, 109 bis 111 und 120, Art. V Z 22, Art. VI Z 4 lit. b und 7, Art. IX Z 5 und 6 sowie Art. XII Z 5, wenn die Frist zur Einbringung des Rechtsmittels beziehungsweise des Rechtsbehelfs, im Fall des Art. IV Z 19 lit. b auch des sonstigen Schriftsatzes, nach dem 30. April 1983 zu laufen beginnt;“
  * Art 17 § 2 Abs 1 Z 8 Satz 1: „Art. IV Z 94, 96 bis 102, 108 und 113 bis 116, Art. V Z 5 und 6, Art. VII, Art. IX Z 4, 7 und 8 sowie Art. XII Z 6, wenn die Entscheidung der II.“
  * Art 17 § 2 Abs 1 Z 8 Satz 2: „Instanz nach dem 30. April 1983 gefällt wird (§ 416 Abs. 2 ZPO);“
  * Art 17 § 2 Abs 1 Z 9: „Art. IV Z 103 und 117, wenn die Entscheidung des Obersten Gerichtshofs nach dem 30. April 1983 gefällt wird (§ 416 Abs. 2 ZPO);“
  * Art 17 § 2 Abs 1 Z 10: „Art. III Z 4, Art. IV Z 126 und 128 bis 132, wenn der Schiedsspruch nach dem 30. April 1983 gefällt wird;“
  * Art 17 § 2 Abs 1 Z 11: „betrifft die EO, RGBl. Nr. 79/1896;“
  * Art 17 § 2 Abs 1 Z 12: „betrifft die JN, RGBl. Nr. 111/1895;“
  * Art 17 § 2 Abs 1 Z 13: „betrifft die JN, RGBl. Nr. 111/1895;“
  * Art 17 § 2 Abs 2 Satz 1: „Art. II Z 51 bis 53 und 54 lit. b sowie Art. IV Z 32 bis 35 sind nach dem 30. April 1983 auch auf Verfahren anzuwenden, die vorher anhängig geworden sind.“
  * Art 17 § 2 Abs 2 Satz 2: „Verfügungen, mit denen vor dem 1. Mai 1983 Sachen zu Ferialsachen erklärt worden sind, verlieren mit dem 1. Mai 1983 ihre Wirksamkeit.“
  * Art 17 § 2 Abs 3: „Die §§ 448 bis 453a ZPO in der Fassung des Art. IV Z 75 dieses Bundesgesetzes sind, wenn die Klage vor dem 1. Jänner 1986 bei Gericht eingelangt ist, nur dann anzuwenden, wenn der Kläger in der Klage die Erlassung eines bedingten Zahlungsbefehls beantragt.“
  * Art 17 § 2 Abs 4 Satz 1: „Auf Verfahren, die über den 30. April 1983 hinaus als Bagatellverfahren (§§ 448 ff. ZPO in der geltenden Fassung) zu führen sind, sind die §§ 464 Abs. 2, 501 und 521 Abs. 2 ZPO weiterhin in der geltenden Fassung anzuwenden.“
  * Art 17 § 2 Abs 4 Satz 2: „Soweit Art. II EGZPO auf die Bestimmungen über das Bagatellverfahren verweist, sind diese weiterhin in der geltenden Fassung anzuwenden.“
  * Art 17 § 2 Abs 5 Satz 1: „Betrifft die EO, RGBl. Nr. 79/1896.“
  * Art 17 § 2 Abs 5 Satz 2: „Aufkündigungen, die am 1. Mai 1983 noch als Exekutionstitel wirksam sind, nicht anzuwenden.“
  * Art 17 § 2 Abs 6: „Im übrigen ist dieses Bundesgesetz auf Verfahren anzuwenden, in denen die Klage beziehungsweise der Antrag auf Einleitung des Verfahrens nach dem 30. April 1983 bei Gerichte eingelangt ist.“
* **Art. 8 § 2 ZPO (BGBl. Nr. 71/1986):**
  * Art 8 § 2 Satz 1: „Es sind anzuwenden“
  * Art 8 § 2 Z 1: „betrifft die JN, RGBl. Nr. 111/1895;“
  * Art 8 § 2 Z 2: „der Art. II Z 5 bis 7, der Art. III Z 2 und 4 sowie der Art. V, wenn die Frist zur Einbringung des Rechtsmittels nach dem 28. Feber 1986 zu laufen beginnt;“
  * Art 8 § 2 Z 3: „betrifft die EO, RGBl. Nr. 79/1896;“
  * Art 8 § 2 Z 4: „betrifft das ASVG, BGBl. Nr. 189/1955.“
* **Art. 34 ZPO (BGBl. Nr. 628/1991):**
  * Art 34 Abs 12 Satz 1: „Art. XXXI Z 1 ist auf Verfahren anzuwenden, in denen die Klage nach dem 29. Februar 1992 bei Gericht angebracht wird.“
  * Art 34 Abs 12 Satz 2: „Art. XXXI Z 2 ist anzuwenden, wenn das Datum der Entscheidung über das Rechtsmittel nach dem 29. Februar 1992 liegt.“
  * Art 34 Abs 13: „Soweit in anderen Bundesgesetzen und Verordnungen auf Bestimmungen verwiesen wird, die durch dieses Bundesgesetz geändert oder aufgehoben werden, erhält die Verweisung ihren Inhalt aus den entsprechenden Bestimmungen dieses Bundesgesetzes.“
  * Art 34 Abs 14: „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
  * Art 34 Abs 15 Satz 1: „Verordnungen nach diesem Bundesgesetz können bereits ab dem auf seine Kundmachung folgenden Tag erlassen werden.“
  * Art 34 Abs 15 Satz 2: „Sie dürfen jedoch frühestens mit diesem Bundesgesetz in Kraft treten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026 im RIS (Judikatur, Justiz). Normabfragen „ZPO Art8“, „ZPO Art17“, „ZPO Art34“ und „ZPO ArtXVII“ ergaben 0 Treffer, weil das RIS Rechtsprechung zu Übergangsbestimmungen unter der Norm des Änderungsgesetzes führt (‚ZVN 1983 ArtXVII §2 …‘); gefunden wurde sie mit den Volltextsuchen „ZVN 1983“ und „Art XVII“ (15 Treffer, Normangaben durchgesehen, die einschlägigen gelesen), „ZVN 1983“ und „Art XVII § 2 Abs 1 Z 8“ (5 Treffer), „ZVN 1986“ (2 Treffer) und „Art VIII“ mit „RATG“ (1 Treffer). Zu BGBl. I Nr. 569/1973 (Art. 8 § 4) ergab „BGBl 1973/569“ 17 Treffer (Normangaben durchgesehen, RS0041632, RS0044213 und RS0036151 gelesen: sie betreffen § 464 Abs 3 ZPO und Rechtsmittel in Verfahrenshilfesachen, nichts zur Übergangsregel des Art. 8 § 4); zu BGBl. Nr. 628/1991 (Art. 34) ergab „BGBl 1991/628“ 1 Treffer (ABGB § 140, nicht einschlägig). Einschlägig sind die folgenden Rechtssätze (alle OGH, im Zwischenspeicher abgelegt):

* Art. 17 § 2 Abs 1 Z 8, OGH **RS0041612** (`ECLI:AT:OGH0002:1983:RS0041612`, 1Ob26/83; 1Ob716/83; 1983-11-30): »Das der Entscheidung beigesetzte Datum ist daher, wenn es den Tag der Beschlußfassung im Senat richtig bezeichnet, auch das der Fällung des Urteiles im Sinne des Art XVII § 2 Abs 1 Z 8 ZVN 1983.« Einordnung: Für ‚Entscheidung der II. Instanz nach dem 30. April 1983 gefällt‘ zählt der Tag der Beschlussfassung im Senat; das ist die Eingabe des Ereignisses `entscheidungZweiterInstanz` in `art17p2Abs1Z8`.
* Art. 17 § 2 Abs 1 Z 8, OGH **RS0041546** (`ECLI:AT:OGH0002:1983:RS0041546`, 8Ob218/83; 1Ob687/83; 1984-02-22): »Bei einem nach § 415 ZPO vorbehaltenen Urteil des Berufungsgerichtes kommt es für die Beurteilung der Frage, ob bei Prüfung der Zulässigkeit der Revision von der Rechtslage vor oder nach dem Inkrafttreten der ZVN 1983 auszugehen ist, auf den Tag an, an dem die Entscheidung tatsächlich gefällt wurde.« Einordnung: Auch beim vorbehaltenen Urteil ist der Tag der tatsächlichen Fällung einzugeben, nicht der der Ausfertigung.
* Art. 17 § 2 Abs 1 Z 8, OGH **RS0041775** (`ECLI:AT:OGH0002:1983:RS0041775`, 4Ob90/83; 4Ob95/83; 1985-02-05): »Das Klammerzitat des § 416 Abs 2 ZPO ist in dem Sinn einschränkend auszulegen, daß die Abgabe der Entscheidung in schriftlicher Abfassung an die Geschäftsabteilung nur für die Beurteilung der Frage maßgebend ist, ob eine bis 30.04.1983 gefällte Entscheidung infolge Bindung des Gerichtes überhaupt wirksam geworden ist.« Einordnung: Die Klammer ‚(§ 416 Abs 2 ZPO)‘ in Z 8 verschiebt den Tag nicht; ob eine bis zum 30. April 1983 gefällte Entscheidung wirksam wurde, prüft das Modell nicht (siehe Spannungen).
* Art. 17 § 2 Abs 1 Z 8, OGH **RS0008691** (`ECLI:AT:OGH0002:1983:RS0008691`, 6Ob742/83; 6Ob803/83; 1983-11-17): »Die Übergangsbestimmung des Art XVII § 2 Abs 1 Z 8 ordnet die Anwendung des neuen Rechtes für alle Fälle an, in denen das Gericht II. Instanz seine Entscheidung der neuen Regelung noch anpassen kann.« Einordnung: Zweck der Z 8; bestätigt die Anknüpfung an die Entscheidung zweiter Instanz.
* Art. 17 § 2 Abs 1 Z 3, OGH **RS0039411** (`ECLI:AT:OGH0002:1984:RS0039411`, 4Ob365/84; 6Ob516/86; 2024-11-06): »gemäß Art XVII § 2 Abs1 Z 3 der ZVN 1983 auf alle nach dem 30.04.1983 gestellten Anträgen bzw Begehren Berichtigungsantrag anzuwenden ist« Einordnung: bestätigt für Z 3 die Anknüpfung an den Tag, an dem der Antrag gestellt wird (Ereignis `antragGestellt`, ‚nach dem 30. April 1983‘).
* Art. 17 § 2 Abs 6, OGH **RS0036529** (`ECLI:AT:OGH0002:1984:RS0036529`, 3Ob22/84; 1984-04-11): »§ 575 Abs2 idF der ZVN 1983 ist nach der allgemeinen Übergangsvorschrift des Art XVII § 2 Abs 6 der ZVN 1983 erst auf Verfahren anzuwenden, in denen die Klage bzw die Kündigung nach dem 30.04.1983 bei Gericht eingelangt ist.« Einordnung: Abs 6 knüpft an das Einlangen bei Gericht (Ereignis `klageEingelangt` in `art17p2Abs6`); die Kündigung zählt dort wie die Klage als verfahrenseinleitender Antrag (Annahme, ein Ereignis).
* Art. 17 § 2 Abs 2 Satz 1, OGH **RS0036541** (`ECLI:AT:OGH0002:1985:RS0036541`, 6Ob553/85; 4Nd506/88; 1988-11-15): »Aus diesem Grund kann eine Änderung des gesetzlichen Zuständigkeitstatbestandes (Art II Z 51 ZVN 1983), auch wenn die Übergangsbestimmung (Art XVII § 2 Abs 2 Satz 1 ZVN 1983) ausdrücklich die Anwendung auf bereits anhängige Verfahren vorschreibt, keinen Einfluß auf die örtliche Zuständigkeit zur Pflegschaftsführung nehmen.« Einordnung: eine Grenze der Wirkung von Abs 2 Satz 1 für die JN (siehe Spannungen).
* Art. 8 § 2 Z 1 (BGBl. Nr. 71/1986), OGH **RS0042434** (`ECLI:AT:OGH0002:1988:RS0042434`, 4Ob501/88; 8Ob608/91; 2024-05-23): »Diese durch Art I Z 2 ZVN 1986 BGBl 1986/71 eingeführte Bestimmung ist auf nach dem 28.02.1986 angebrachte Klagen anzuwenden (Art VIII § 2 Z 1 Nov 1986).« Einordnung: Z 1 ist eine Regel zur JN (RIS-Verweis, nicht modelliert); der Rechtssatz bestätigt für Art. 8 § 2 die Anknüpfung an die angebrachte Klage ‚nach dem 28. Februar 1986‘ (Ereignis `klageAngebracht`, der 28. Februar zählt nicht).

Nicht abgefragt: VwGH und VfGH. Das Fehlen weiterer Treffer heißt nicht, dass es keine weitere Rechtsprechung gibt.

## Spannungen

Keine Spannung zwischen Wortlaut und den gelesenen Rechtssätzen zu Art. 17 § 2 ZVN 1983; zwei Grenzen des Modells, die sie zeigen:

* **Art. 17 § 2 Abs 1 Z 8, „Entscheidung der II. Instanz … gefällt“ und die Klammer „(§ 416 Abs 2 ZPO)“:** Eingabe ist der Tag der Beschlussfassung (RS0041612) beziehungsweise der tatsächlichen Fällung (RS0041546); ob eine bis zum 30. April 1983 gefällte Entscheidung durch Abgabe an die Geschäftsabteilung überhaupt wirksam wurde (RS0041775), prüft das Modell nicht.
* **Art. 17 § 2 Abs 2 Satz 1, ‚auch auf Verfahren, die vorher anhängig geworden sind‘:** Das Modell sagt `besteht` für Tage nach dem 30. 4. 1983; die Wirkung auf die Zuständigkeit (JN) ist nicht modelliert. Die Änderung der Zuständigkeitstatbestände (Art. II Z 51, JN) lässt nach RS0036541 eine nach § 111 JN bereits getroffene Zuständigkeitsbestimmung unberührt, auch wenn Abs 2 Satz 1 die Anwendung auf anhängige Verfahren vorschreibt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nach dem …‘, ‚in Kraft mit …‘, ‚vor dem …‘:** Der Text unterscheidet die Stichtage (‚nach dem 30. April 1983‘: der 30. April zählt nicht; ‚mit dem 1. August 1989‘: der Tag zählt; ‚vor dem 1. Mai 1983 noch nicht zu laufen begonnen‘: Beginn am oder nach dem 1. Mai 1983). Das Modell rechnet jede Grenze in beide Richtungen (Sätze mit dem Zusatz ‚Grenzen‘ im Namen).
* **Art. 17 § 2 Abs 1 Z 5:** ‚Fristen, die vor dem 1. Mai 1983 noch nicht zu laufen begonnen haben‘ liest das Modell als Fristen, die am oder nach dem 1. Mai 1983 zu laufen beginnen (ein Fristbeginn am 30. April 1983 fällt nicht darunter, einer am 1. Mai 1983 schon).
* **Art. 17 § 2 Abs 6 „Im übrigen“:** Dass Abs 6 nur den Rest erfasst, steht im Text nicht als Rechenregel; das Modell rechnet den Vorrang in `art17p2Abs6Anwendung` (‚nicht geregelt‘, wenn eine Regel der Absätze 1 bis 4 die Bestimmung nennt); `art17p2Abs6.geltung` allein rechnet keinen Vorrang.
* **Art. 17 § 2 Abs 2 Satz 1 ‚auch auf Verfahren, die vorher anhängig geworden sind‘:** Die Anwendung hängt am Tag, nicht an der Anhängigkeit; das Modell hat dafür keine Eingabe.
* **Art. 17 § 2 Abs 3 ‚nur dann anzuwenden, wenn‘:** notwendige Bedingung: ohne den Antrag auf bedingten Zahlungsbefehl bei einer Klage vor dem 1. Jänner 1986 `ausgeschlossen`, mit dem Antrag folgt daraus allein nichts (‚nicht geregelt‘); für Klagen ab dem 1. Jänner 1986 sagt die Bestimmung nichts.
* **Art. 17 § 2 Abs 4 ‚weiterhin in der geltenden Fassung‘:** Gemeint ist die Fassung vor dem Änderungsgesetz (Stand 30. April 1983); die Bestimmungen selbst stehen in der Fassung vor 1983 nicht in diesem Modul. Ob ein Verfahren ‚über den 30. April 1983 hinaus als Bagatellverfahren zu führen ist‘, ist eine Wertung.
* **Art. 8 § 4 aus BGBl. I Nr. 569/1973 (so im RIS):** Der Artikel nennt das Datum des Inkrafttretens nicht; es ist Eingabe. Der Tag des Inkrafttretens selbst gilt nicht als ‚davor‘; die Entscheidung an diesem Tag lässt das Modell `offen`.
* **Art. 34 Abs 15:** Kundmachungstag und Inkrafttreten stehen im Text nicht und sind Eingaben; die Verordnung darf erst ‚ab dem auf die Kundmachung folgenden Tag‘ erlassen werden (der Kundmachungstag selbst zählt nicht).

## Befunde

Das Modul `Uebergang1973Bis1991` bildet die Inkrafttretens- und Anwendungsregeln von vier alten Änderungsgesetzen zur ZPO (1973, 1983, 1986, 1991) mit dem Schema aus `UebergangRegel` ab; alle Sätze sind vollständig bewiesen. Zu jeder Regel zeigt ein Satz mit dem Namensteil ‚grenzen‘ den Stichtag beidseitig, jede genannte Bestimmung (bei Paragraphenbereichen beide Grenzen und die Nachbarn außerhalb), das Ereignis und eine fremde Bestimmung.

* **Anwendung nach Stichtag:** ‚nach dem 30. April 1983‘ (Art. 17 § 2 Abs 1 Z 2 bis 10, Abs 2 Satz 1, Abs 6), ‚nach dem 28. Februar 1986‘ (Art. 8 § 2) und ‚nach dem 29. Februar 1992‘ (Art. 34 Abs 12, Schaltjahr); Fristbeginn ‚am oder nach dem 1. Mai 1983‘ (Art. 17 § 2 Abs 1 Z 5) gegen ‚nach dem 30. April 1983‘ (Z 7).
* **Notwendige Bedingungen:** Art. 17 § 2 Abs 3 (bedingter Zahlungsbefehl, `bedingterZahlungsbefehl1983_beispiele`) und Art. 34 Abs 15 Satz 2 (nicht vor dem Inkrafttreten).
* **Zwei Daten:** Art. 17 § 2 Abs 2 Satz 2 (Ferialsachen, `ferialsachen1983_beispiele`) und Art. 8 § 4 (Armenrechtszeugnis, `armenrechtszeugnis1973_beispiele`).

**Annahmen:**

* Kodierung: Die Rechtsfolge der Regel tritt ein = `besteht`; die Regel sagt nichts = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘ und ‚frühestens‘ sind notwendige Bedingungen (`ausgeschlossen`, wenn sie fehlen).
* Die Daten sind gregorianische Kalendertage (Eingaben `KalenderTag`); die Daten vor dem Jahr 2000 vergleicht die kalendarische Ordnung `Datum.lt` und `Datum.le`.
* Die Ziffern des Art. IV (BGBl. Nr. 135/1983), des Art. II (BGBl. Nr. 71/1986) und des Art. XXXI (BGBl. Nr. 628/1991) sind nach dem Text des Änderungsgesetzes (PDF des RIS, abgerufen am 19. Dezember 2026) in die ZPO-Paragraphen aufgelöst, die sie ändern; die übrigen Artikel und Ziffern (JN, EO, ASGG …) stehen als Wortlaut der Angabe (`Bereich.stelle`). Ziffern und Sätze unterhalb des Absatzes stehen im Doc-Kommentar, die Regel deckt den ganzen Absatz (Obermenge); eine Anfrage ohne Absatz (`zpo 500`) erfasst eine Absatz-Regel nicht.
* ‚Klage‘ steht auch für ‚verfahrenseinleitender Antrag‘ (ein Ereignis); ‚angebracht‘ (`klageAngebracht`), ‚eingebracht‘ (`klageEingebracht`) und ‚eingelangt‘ (`klageEingelangt`) sind getrennte Ereignisse und folgen je dem Wortlaut der Regel.
* Rechtsprechung: Rechtssätze zu Art. 17 § 2 ZVN 1983 gelesen und eingeordnet, zu den übrigen Artikeln keine einschlägigen gefunden (Suchbegriffe und Datum unter Rechtsprechung).

## Mutationstest

Lauf am 19. Dezember 2026 nach dem Review (`-j 2`, Verzeichnis `~/scratch/mut/z18b/`), Endstand: 807 Mutanten, 805 gültig, 800 getötet, 5 überlebt, 2 ungültig (Fehler in einer Definition); die vielen Zahlenmutanten kommen von den Ziffern des Art. IV (BGBl. Nr. 135/1983), die jetzt als Paragraphen aufgelöst sind. Im ersten Lauf (vor der Auflösung der Ziffern) überlebten 6 Mutanten, die Grenzen von Paragraphenbereichen um eins verschoben, weil Überschneidungen mit anderen Angaben derselben Regel die Nachbarn verdeckten; seither prüft jeder Satz `…_grenzen`, dass jede Angabe in `Regel.bereiche` steht (über den Inhalt der Liste, nicht über die Position; ein Umsortieren fällt nicht auf, ein Wechsel der Angabe schon), und alle diese Mutanten werden getötet. Die fünf Überlebenden sind gleichwertig: `Datum.lt` statt `Datum.le` in `nochNichtRechtskraeftigEntschieden1973` (der Fall gleicher Tage wird vorher als `offen` abgefangen) und vier Mutanten in `art17p2VorrangRegeln`, die die Regel Abs 1 Z 4, Abs 1 Z 9, Abs 3 oder Abs 4 Satz 1 durch ihre Nachbarin ersetzen: diese Regeln nennen nur Paragraphen der ZPO, die `art17p2Abs6` ohnehin nicht erfasst, ihre Aufnahme in die Liste ändert keine Antwort (der Satz `art17p2_vorrang_je_stelle_beispiele` sagt das und tötet die sieben Mutanten an Regeln, die eine Stelle des Änderungsgesetzes nennen). Definitionen ohne Killer: keine. Sätze ohne brechenden Werkzeug-Mutanten: `u7391_art17p2Abs4Satz2_grenzen`, `u7391_art34Abs15Satz1_grenzen`, `u7391_art34Abs15Satz2_grenzen`, `art34_abs15_beispiele` (die Definitionen `art17p2Abs4Satz2`, `art34Abs15Satz1` und `art34Abs15Satz2` haben keinen gültigen Werkzeug-Mutanten) und `u7391_stichtage_gueltig` (prüft nur die Gültigkeit der aufgezählten Kalendertage, keine Definition des Moduls). Für die drei Definitionen und `art17p2Abs6Anwendung` zwölf Handmutanten (Zusatz, Wirkung, Ereignis, Fenster `nach`, `ab` und `vor`, Regelart, Vorrang entfernt, `all` statt `any`); elf getötet, der zwölfte (andere Wirkung bei `art34Abs15Satz2`) gleichwertig, weil `Regel.folge` bei einer notwendigen Bedingung nie eine Wirkung liefert. Handmutanten laufen über ein Skript außerhalb des Repositorys (`~/scratch/z18/handmut.py`, Kopien in `~/scratch/mut/z18/hand/`), ohne Protokoll im Repository.

## Nicht modelliert

Nicht abgebildet sind die Übergangsregeln, die ein anderes Gesetz betreffen (JN, EO, ASVG: RIS-Verweise), die Satzreste zur EO und die Verweisungsanpassungen des Art. 34 Abs 13 und 14.
* @nicht-modelliert art8p2/z1: RIS-Verweis ‚betrifft die JN, RGBl. Nr. 111/1895‘: Übergangsregel zu einem anderen Gesetz; der Text nennt in diesem Artikel keine Bestimmung der ZPO (die Regel liegt im Zielgesetz).
* @nicht-modelliert art8p2/z3: RIS-Verweis ‚betrifft die EO, RGBl. Nr. 79/1896‘: Übergangsregel zu einem anderen Gesetz, keine Bestimmung der ZPO genannt.
* @nicht-modelliert art8p2/z4: RIS-Verweis ‚betrifft das ASVG, BGBl. Nr. 189/1955‘: Übergangsregel zu einem anderen Gesetz, keine Bestimmung der ZPO genannt.
* @nicht-modelliert art17p2/abs1/z1: RIS-Verweis ‚betrifft die JN, RGBl. Nr. 111/1895‘: Übergangsregel zu einem anderen Gesetz, keine Bestimmung der ZPO genannt.
* @nicht-modelliert art17p2/abs1/z11: RIS-Verweis ‚betrifft die EO, RGBl. Nr. 79/1896‘: Übergangsregel zu einem anderen Gesetz, keine Bestimmung der ZPO genannt.
* @nicht-modelliert art17p2/abs1/z12: RIS-Verweis ‚betrifft die JN, RGBl. Nr. 111/1895‘: Übergangsregel zu einem anderen Gesetz, keine Bestimmung der ZPO genannt.
* @nicht-modelliert art17p2/abs1/z13: RIS-Verweis ‚betrifft die JN, RGBl. Nr. 111/1895‘: Übergangsregel zu einem anderen Gesetz, keine Bestimmung der ZPO genannt.
* @nicht-modelliert art17p2/abs5: Satz 1 ist der RIS-Verweis ‚Betrifft die EO‘, Satz 2 ein Satzrest zu einem Exekutionstitel der EO (‚Aufkündigungen … nicht anzuwenden‘) ohne genannte Bestimmung und ohne Stichtagsregel; Übergangsrecht der EO, nicht der ZPO.
* @nicht-modelliert art34/t1/satz1: Anmerkung des RIS: Die Absätze 1 bis 11 betreffen die EO, die Ausgleichsordnung, die Konkursordnung und das Rechtspflegergesetz; keine Bestimmung der ZPO.
* @nicht-modelliert art34/abs13: Verweisungsanpassung ohne Stichtag, Frist oder Betrag: Verweisungen in anderen Bundesgesetzen erhalten ihren Inhalt aus den entsprechenden neuen Bestimmungen; welche Bestimmung ‚entsprechend‘ ist, ist eine Wertung je Verweis (Gegenstand sind Verweise in anderen Gesetzen, nicht die ZPO).
* @nicht-modelliert art34/abs14: Dynamische Verweisung: Verweisungen des Änderungsgesetzes auf Bestimmungen anderer Bundesgesetze gelten in der jeweils geltenden Fassung; keine Zahl, Frist oder Voraussetzung, aus der sich ein Ergebnis berechnen ließe.
* @nicht-modelliert art34/abs15/satz3: Anmerkung des RIS: Abs. 16 betrifft die EO; keine Bestimmung der ZPO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 8 § 2, 8 § 4, 17 § 2 und 34 ZPO (Übergangsbestimmungen 1973 bis 1991) | `u7391_art17p2Abs1Z7_grenzen`, `u7391_art8p2Z2_grenzen`, `u7391_art17p2Abs1Z5_grenzen`, `ferialsachen1983_beispiele`, `bedingterZahlungsbefehl1983_beispiele`, `armenrechtszeugnis1973_beispiele`

namespace AustrianLawLean.ZPO.Uebergang1973Bis1991

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel

/-! ## Regeln -/

/-- **Art 8 § 2 Z 2 (BGBl. Nr. 71/1986):** Art. II Z 5 bis 7 (ZPO: § 517, § 518 Abs. 3 und § 521 Abs. 2 nach dem Text des Änderungsgesetzes), Art. III Z 2 und 4 (EO) sowie Art. V (RATG) des Änderungsgesetzes sind anzuwenden, wenn die Frist zur Einbringung des Rechtsmittels nach dem 28. Februar 1986 zu laufen beginnt: `besteht` für den Beginn der Frist nach dem 28. 2. 1986 (der 28. 2. selbst zählt nicht); sonst ‚nicht geregelt‘. Der Einleitungssatz (Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art8p2/t1/satz1, art8p2/z2 -/
def art8p2Z2 : Regel :=
  { novelle := "BGBl. Nr. 71/1986", ereignis := .fristBeginntZuLaufen, fenster := .nach ⟨1986, 2, 28⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 517,
      Bereich.pars "ZPO" ⟨518, ""⟩ ⟨518, ""⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨521, ""⟩ ⟨521, ""⟩ (some ⟨2, ""⟩),
      Bereich.stelle "BGBl. Nr. 71/1986" "Art. III Z 2 und 4",
      Bereich.stelle "BGBl. Nr. 71/1986" "Art. V"] }

/-- **Art 17 § 2 Abs 1 Z 2 (BGBl. Nr. 135/1983):** Art. II Z 8 bis 10, Art. III Z 2 und 3, Art. IV Z 3, 49, 52, 53, 56, 57, 59 bis 63 und 64 lit. a sowie Art. V Z 14 sind auf Vorgänge anzuwenden, die nach dem 30. April 1983 vorzunehmen sind beziehungsweise vorgenommen werden: `besteht` für Vorgänge nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z2 -/
def art17p2Abs1Z2 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .vorgangVorzunehmen, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. III Z 2 und 3",
      Bereich.pars "ZPO" ⟨28, ""⟩ ⟨28, ""⟩ (some ⟨1, ""⟩),
      Bereich.pars "ZPO" ⟨261, ""⟩ ⟨261, ""⟩ (some ⟨6, ""⟩),
      Bereich.pz "ZPO" 281 "a",
      Bereich.pars "ZPO" ⟨321, ""⟩ ⟨321, ""⟩ (some ⟨1, ""⟩),
      Bereich.pars "ZPO" ⟨336, ""⟩ ⟨336, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨340, ""⟩ ⟨340, ""⟩ (some ⟨1, ""⟩),
      Bereich.p "ZPO" 354,
      Bereich.p "ZPO" 364,
      Bereich.p "ZPO" 371,
      Bereich.p "ZPO" 372,
      Bereich.pars "ZPO" ⟨375, ""⟩ ⟨375, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨377, ""⟩ ⟨377, ""⟩ (some ⟨1, ""⟩),
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. V Z 14"] }

/-- **Art 17 § 2 Abs 1 Z 3 (BGBl. Nr. 135/1983):** Art. IV Z 12 bis 16 und 39 sowie Art. X Z 3 sind auf Anträge beziehungsweise Begehren anzuwenden, die nach dem 30. April 1983 gestellt werden: `besteht` für Anträge nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z3 -/
def art17p2Abs1Z3 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .antragGestellt, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.pars "ZPO" ⟨63, ""⟩ ⟨63, ""⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨64, ""⟩ ⟨64, ""⟩ (some ⟨1, ""⟩),
      Bereich.pars "ZPO" ⟨64, ""⟩ ⟨64, ""⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨65, ""⟩ ⟨65, ""⟩ (some ⟨1, ""⟩),
      Bereich.pars "ZPO" ⟨66, ""⟩ ⟨66, ""⟩ (some ⟨1, ""⟩),
      Bereich.p "ZPO" 67,
      Bereich.p "ZPO" 235,
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. X Z 3"] }

/-- **Art 17 § 2 Abs 1 Z 4 (BGBl. Nr. 135/1983):** Art. IV Z 18 ist auf Schriftsätze anzuwenden, die nach dem 30. April 1983 eingebracht werden: `besteht` für Schriftsätze nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z4 -/
def art17p2Abs1Z4 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .schriftsatzEingebracht, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 78] }

/-- **Art 17 § 2 Abs 1 Z 5 (BGBl. Nr. 135/1983):** Art. IV Z 17, 20, 55, 70 lit. a, 88 und 118 sowie Art. V Z 8, 9 und 11 sind auf Fristen anzuwenden, die vor dem 1. Mai 1983 noch nicht zu laufen begonnen haben, also auf Fristen, die am oder nach dem 1. Mai 1983 zu laufen beginnen: `besteht` für den Beginn der Frist am oder nach dem 1. 5. 1983 (der 30. 4. 1983 zählt nicht, der 1. 5. 1983 zählt); sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z5 -/
def art17p2Abs1Z5 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .fristBeginntZuLaufen, fenster := .ab ⟨1983, 5, 1⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.pars "ZPO" ⟨73, ""⟩ ⟨73, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨85, ""⟩ ⟨85, ""⟩ (some ⟨2, ""⟩),
      Bereich.p "ZPO" 334,
      Bereich.pars "ZPO" ⟨423, ""⟩ ⟨423, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨484, ""⟩ ⟨484, ""⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨534, ""⟩ ⟨534, ""⟩ (some ⟨1, ""⟩),
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. V Z 8, 9 und 11"] }

/-- **Art 17 § 2 Abs 1 Z 6 (BGBl. Nr. 135/1983):** Art. II Z 13 und 54 lit. a, Art. IV Z 38, 54, 58, 72 lit. b, 106 und 112 sowie Art. VIII Z 1 sind anzuwenden, wenn der betreffende Beschluss nach dem 30. April 1983 gefasst wird (§ 416 Abs 2 ZPO): `besteht` für Beschlüsse nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z6 -/
def art17p2Abs1Z6 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .beschlussGefasst, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a",
      Bereich.pz "ZPO" 230 "a",
      Bereich.pars "ZPO" ⟨332, ""⟩ ⟨332, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨349, ""⟩ ⟨349, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨440, ""⟩ ⟨440, ""⟩ (some ⟨6, ""⟩),
      Bereich.p "ZPO" 516,
      Bereich.p "ZPO" 522,
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. VIII Z 1"] }

/-- **Art 17 § 2 Abs 1 Z 7 (BGBl. Nr. 135/1983):** Art. IV Z 19, 24, 25, 77 bis 81, 83 lit. b, 84 bis 87, 90 bis 93, 95, 107, 109 bis 111 und 120, Art. V Z 22, Art. VI Z 4 lit. b und 7, Art. IX Z 5 und 6 sowie Art. XII Z 5 sind anzuwenden, wenn die Frist zur Einbringung des Rechtsmittels beziehungsweise des Rechtsbehelfs (im Fall des Art. IV Z 19 lit. b auch des sonstigen Schriftsatzes) nach dem 30. April 1983 zu laufen beginnt: `besteht` für den Fristbeginn nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z7 -/
def art17p2Abs1Z7 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .fristBeginntZuLaufen, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 84,
      Bereich.pars "ZPO" ⟨146, ""⟩ ⟨146, ""⟩ (some ⟨1, ""⟩),
      Bereich.p "ZPO" 151,
      Bereich.p "ZPO" 460,
      Bereich.pars "ZPO" ⟨464, ""⟩ ⟨464, ""⟩ (some ⟨1, ""⟩),
      Bereich.pars "ZPO" ⟨464, ""⟩ ⟨464, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨468, ""⟩ ⟨468, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨468, ""⟩ ⟨468, ""⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨468, ""⟩ ⟨468, ""⟩ (some ⟨4, ""⟩),
      Bereich.pars "ZPO" ⟨469, ""⟩ ⟨469, ""⟩ (some ⟨1, ""⟩),
      Bereich.pars "ZPO" ⟨474, ""⟩ ⟨474, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨477, ""⟩ ⟨477, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨478, ""⟩ ⟨478, ""⟩ (some ⟨4, ""⟩),
      Bereich.pars "ZPO" ⟨479, "a"⟩ ⟨479, "a"⟩ (some ⟨1, ""⟩),
      Bereich.pars "ZPO" ⟨482, ""⟩ ⟨482, ""⟩ (some ⟨2, ""⟩),
      Bereich.p "ZPO" 483,
      Bereich.p "ZPO" 491,
      Bereich.pars "ZPO" ⟨492, ""⟩ ⟨492, ""⟩ (some ⟨1, ""⟩),
      Bereich.p "ZPO" 495,
      Bereich.pars "ZPO" ⟨496, ""⟩ ⟨496, ""⟩ (some ⟨3, ""⟩),
      Bereich.p "ZPO" 501,
      Bereich.p "ZPO" 517,
      Bereich.pars "ZPO" ⟨520, ""⟩ ⟨520, ""⟩ (some ⟨2, ""⟩),
      Bereich.p "ZPO" 521,
      Bereich.pz "ZPO" 521 "a",
      Bereich.pars "ZPO" ⟨550, ""⟩ ⟨550, ""⟩ (some ⟨2, ""⟩),
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. V Z 22",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. VI Z 4 lit. b und 7",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. IX Z 5 und 6",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. XII Z 5"] }

/-- **Art 17 § 2 Abs 1 Z 8 (BGBl. Nr. 135/1983):** Art. IV Z 94, 96 bis 102, 108 und 113 bis 116, Art. V Z 5 und 6, Art. VII, Art. IX Z 4, 7 und 8 sowie Art. XII Z 6 sind anzuwenden, wenn die Entscheidung der II. Instanz nach dem 30. April 1983 gefällt wird (§ 416 Abs 2 ZPO): `besteht` für Entscheidungen zweiter Instanz nach dem 30. 4. 1983; sonst ‚nicht geregelt‘ (das RIS trennt den Satz mitten in ‚der II. Instanz‘: Satz 1 und Satz 2). Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z8/satz1, art17p2/abs1/z8/satz2 -/
def art17p2Abs1Z8 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .entscheidungZweiterInstanz, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.pars "ZPO" ⟨500, ""⟩ ⟨500, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨500, ""⟩ ⟨500, ""⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨500, ""⟩ ⟨500, ""⟩ (some ⟨4, ""⟩),
      Bereich.pars "ZPO" ⟨502, ""⟩ ⟨502, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨502, ""⟩ ⟨502, ""⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨502, ""⟩ ⟨502, ""⟩ (some ⟨4, ""⟩),
      Bereich.pars "ZPO" ⟨502, ""⟩ ⟨502, ""⟩ (some ⟨5, ""⟩),
      Bereich.p "ZPO" 503,
      Bereich.p "ZPO" 505,
      Bereich.p "ZPO" 506,
      Bereich.pars "ZPO" ⟨507, ""⟩ ⟨507, ""⟩ (some ⟨1, ""⟩),
      Bereich.pars "ZPO" ⟨507, ""⟩ ⟨507, ""⟩ (some ⟨2, ""⟩),
      Bereich.p "ZPO" 508,
      Bereich.pz "ZPO" 508 "a",
      Bereich.p "ZPO" 519,
      Bereich.p "ZPO" 523,
      Bereich.pars "ZPO" ⟨526, ""⟩ ⟨526, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨526, ""⟩ ⟨526, ""⟩ (some ⟨3, ""⟩),
      Bereich.p "ZPO" 527,
      Bereich.p "ZPO" 528,
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. V Z 5 und 6",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. VII",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. IX Z 4, 7 und 8",
      Bereich.stelle "BGBl. Nr. 135/1983" "Art. XII Z 6"] }

/-- **Art 17 § 2 Abs 1 Z 9 (BGBl. Nr. 135/1983):** Art. IV Z 103 und 117 sind anzuwenden, wenn die Entscheidung des Obersten Gerichtshofs nach dem 30. April 1983 gefällt wird (§ 416 Abs 2 ZPO): `besteht` für Entscheidungen des OGH nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z9 -/
def art17p2Abs1Z9 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .entscheidungObersterGerichtshof, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 510,
      Bereich.pz "ZPO" 528 "a"] }

/-- **Art 17 § 2 Abs 1 Z 10 (BGBl. Nr. 135/1983):** Art. III Z 4, Art. IV Z 126 und 128 bis 132 sind anzuwenden, wenn der Schiedsspruch nach dem 30. April 1983 gefällt wird: `besteht` für Schiedssprüche nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. Der Einleitungssatz (Abs 1 Satz 1, ‚Es sind anzuwenden‘) gilt für jede Ziffer.
    * @key art17p2/abs1/satz1, art17p2/abs1/z10 -/
def art17p2Abs1Z10 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .schiedsspruchGefaellt, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 135/1983" "Art. III Z 4",
      Bereich.pars "ZPO" ⟨577, ""⟩ ⟨577, ""⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨592, ""⟩ ⟨592, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨594, ""⟩ ⟨594, ""⟩ (some ⟨2, ""⟩),
      Bereich.p "ZPO" 595,
      Bereich.p "ZPO" 596,
      Bereich.p "ZPO" 598] }

/-- **Art 17 § 2 Abs 2 Satz 1 (BGBl. Nr. 135/1983):** Art. II Z 51 bis 53 und 54 lit. b sowie Art. IV Z 32 bis 35 sind nach dem 30. April 1983 auch auf Verfahren anzuwenden, die vorher anhängig geworden sind: `besteht` für Tage nach dem 30. 4. 1983, gleichgültig, wann das Verfahren anhängig wurde (die Regel knüpft nicht an die Anhängigkeit an, das Modell hat dafür keine Eingabe); sonst ‚nicht geregelt‘.
    * @key art17p2/abs2/satz1 -/
def art17p2Abs2Satz1 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .stichtag, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b",
      Bereich.p "ZPO" 222,
      Bereich.p "ZPO" 223,
      Bereich.p "ZPO" 224,
      Bereich.pars "ZPO" ⟨225, ""⟩ ⟨225, ""⟩ (some ⟨2, ""⟩)] }

/-- **Art 17 § 2 Abs 3 (BGBl. Nr. 135/1983):** Die §§ 448 bis 453a ZPO in der Fassung des Art. IV Z 75 sind, wenn die Klage vor dem 1. Jänner 1986 bei Gericht eingelangt ist, nur dann anzuwenden, wenn der Kläger in der Klage die Erlassung eines bedingten Zahlungsbefehls beantragt (notwendige Bedingung): bei einer Klage vor dem 1. 1. 1986 ohne diesen Antrag `ausgeschlossen`, mit dem Antrag folgt allein nichts (‚nicht geregelt‘); bei einer Klage am oder nach dem 1. 1. 1986 sagt die Bestimmung nichts. Die Voraussetzung (Antrag auf bedingten Zahlungsbefehl) ist die Wertung.
    * @key art17p2/abs3 -/
def art17p2Abs3 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .klageEingelangt, fenster := .vor ⟨1986, 1, 1⟩,
    art := .zusatzNotwendig, zusatz := .voraussetzung, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.von "ZPO" 448 "" 453 "a"] }

/-- **Art 17 § 2 Abs 4 Satz 1 (BGBl. Nr. 135/1983):** Auf Verfahren, die über den 30. April 1983 hinaus als Bagatellverfahren (§§ 448 ff. ZPO in der geltenden Fassung) zu führen sind, sind die §§ 464 Abs. 2, 501 und 521 Abs. 2 ZPO weiterhin in der geltenden Fassung anzuwenden: `besteht` (die bisherige Fassung bleibt anzuwenden), wenn das Verfahren über den 30. 4. 1983 hinaus als Bagatellverfahren zu führen ist (Wertung `ja`); `nein`: ‚nicht geregelt‘; `offen`: `offen`.
    * @key art17p2/abs4/satz1 -/
def art17p2Abs4Satz1 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .stichtag, fenster := .ohneStichtag,
    art := .anordnung, zusatz := .voraussetzung, wirkung := .bisherigesRechtAnzuwenden,
    bereiche :=
      [Bereich.pars "ZPO" ⟨464, ""⟩ ⟨464, ""⟩ (some ⟨2, ""⟩),
      Bereich.p "ZPO" 501,
      Bereich.pars "ZPO" ⟨521, ""⟩ ⟨521, ""⟩ (some ⟨2, ""⟩)] }

/-- **Art 17 § 2 Abs 4 Satz 2 (BGBl. Nr. 135/1983):** Soweit Art. II EGZPO auf die Bestimmungen über das Bagatellverfahren verweist, sind diese weiterhin in der geltenden Fassung anzuwenden: `besteht` (bisherige Fassung), wenn die Verweisung des Art. II EGZPO auf die Bestimmungen über das Bagatellverfahren vorliegt (Wertung `ja`); sonst ‚nicht geregelt‘. Die Bestimmungen über das Bagatellverfahren sind die §§ 448 ff. ZPO (so Satz 1); Satz 2 nennt sie nicht einzeln, das Modell führt sie als Stelle.
    * @key art17p2/abs4/satz2 -/
def art17p2Abs4Satz2 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .stichtag, fenster := .ohneStichtag,
    art := .anordnung, zusatz := .voraussetzung, wirkung := .bisherigesRechtAnzuwenden,
    bereiche :=
      [Bereich.stelle "ZPO" "Bestimmungen über das Bagatellverfahren (§§ 448 ff.)"] }

/-- **Art 17 § 2 Abs 6 (BGBl. Nr. 135/1983):** Im Übrigen ist das Bundesgesetz auf Verfahren anzuwenden, in denen die Klage beziehungsweise der Antrag auf Einleitung des Verfahrens nach dem 30. April 1983 bei Gericht eingelangt ist: `besteht` für Klagen oder Anträge nach dem 30. 4. 1983; sonst ‚nicht geregelt‘. ‚Im Übrigen‘ ist der Rest, den die Ziffern des Abs 1 und die Absätze 2 bis 5 nicht anders regeln; den Vorrang rechnet `art17p2Abs6Anwendung`: nennt eine Regel der Absätze 1 bis 4 die Bestimmung, ist Abs 6 für sie ‚nicht geregelt‘ (`Bereich`: das ganze Änderungsgesetz und die ZPO-Paragraphen, die Art. IV ändert und keine dieser Regeln nennt).
    * @key art17p2/abs6 -/
def art17p2Abs6 : Regel :=
  { novelle := "BGBl. Nr. 135/1983", ereignis := .klageEingelangt, fenster := .nach ⟨1983, 4, 30⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.ganz "BGBl. Nr. 135/1983",
      Bereich.p "ZPO" 11,
      Bereich.pars "ZPO" ⟨27, ""⟩ ⟨27, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨29, ""⟩ ⟨29, ""⟩ (some ⟨1, ""⟩),
      Bereich.pars "ZPO" ⟨30, ""⟩ ⟨30, ""⟩ (some ⟨1, ""⟩),
      Bereich.pars "ZPO" ⟨30, ""⟩ ⟨30, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨37, ""⟩ ⟨37, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨48, ""⟩ ⟨48, ""⟩ (some ⟨1, ""⟩),
      Bereich.p "ZPO" 49,
      Bereich.pars "ZPO" ⟨51, ""⟩ ⟨51, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨54, ""⟩ ⟨54, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨57, ""⟩ ⟨57, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨57, ""⟩ ⟨57, ""⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨86, ""⟩ ⟨86, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨117, ""⟩ ⟨117, ""⟩ (some ⟨3, ""⟩),
      Bereich.p "ZPO" 127,
      Bereich.pars "ZPO" ⟨160, ""⟩ ⟨160, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨182, ""⟩ ⟨182, ""⟩ (some ⟨2, ""⟩),
      Bereich.p "ZPO" 199,
      Bereich.p "ZPO" 200,
      Bereich.pars "ZPO" ⟨210, ""⟩ ⟨210, ""⟩ (some ⟨1, ""⟩),
      Bereich.p "ZPO" 220,
      Bereich.pars "ZPO" ⟨226, ""⟩ ⟨226, ""⟩ (some ⟨2, ""⟩),
      Bereich.p "ZPO" 227,
      Bereich.p "ZPO" 237,
      Bereich.pars "ZPO" ⟨240, ""⟩ ⟨240, ""⟩ (some ⟨2, ""⟩),
      Bereich.p "ZPO" 243,
      Bereich.p "ZPO" 244,
      Bereich.von "ZPO" 245 "" 256 "",
      Bereich.pars "ZPO" ⟨257, ""⟩ ⟨257, ""⟩ (some ⟨2, ""⟩),
      Bereich.p "ZPO" 258,
      Bereich.pars "ZPO" ⟨259, ""⟩ ⟨259, ""⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨260, ""⟩ ⟨260, ""⟩ (some ⟨4, ""⟩),
      Bereich.von "ZPO" 262 "" 264 "",
      Bereich.pars "ZPO" ⟨276, ""⟩ ⟨276, ""⟩ (some ⟨1, ""⟩),
      Bereich.pars "ZPO" ⟨377, ""⟩ ⟨377, ""⟩ (some ⟨2, ""⟩),
      Bereich.p "ZPO" 378,
      Bereich.pars "ZPO" ⟨397, "a"⟩ ⟨397, "a"⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨398, ""⟩ ⟨398, ""⟩ (some ⟨1, ""⟩),
      Bereich.pars "ZPO" ⟨408, ""⟩ ⟨408, ""⟩ (some ⟨3, ""⟩),
      Bereich.p "ZPO" 417,
      Bereich.pars "ZPO" ⟨423, ""⟩ ⟨423, ""⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨434, ""⟩ ⟨434, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨440, ""⟩ ⟨440, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨440, ""⟩ ⟨440, ""⟩ (some ⟨3, ""⟩),
      Bereich.p "ZPO" 445,
      Bereich.p "ZPO" 446,
      Bereich.pars "ZPO" ⟨457, ""⟩ ⟨457, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨475, ""⟩ ⟨475, ""⟩ (some ⟨2, ""⟩),
      Bereich.pars "ZPO" ⟨477, ""⟩ ⟨477, ""⟩ (some ⟨1, ""⟩),
      Bereich.pars "ZPO" ⟨477, ""⟩ ⟨477, ""⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨489, ""⟩ ⟨489, ""⟩ (some ⟨1, ""⟩),
      Bereich.p "ZPO" 512,
      Bereich.pars "ZPO" ⟨514, ""⟩ ⟨514, ""⟩ (some ⟨3, ""⟩),
      Bereich.pars "ZPO" ⟨549, ""⟩ ⟨549, ""⟩ (some ⟨2, ""⟩),
      Bereich.p "ZPO" 561,
      Bereich.pars "ZPO" ⟨562, ""⟩ ⟨562, ""⟩ (some ⟨2, ""⟩),
      Bereich.p "ZPO" 565,
      Bereich.p "ZPO" 566,
      Bereich.pars "ZPO" ⟨573, ""⟩ ⟨573, ""⟩ (some ⟨2, ""⟩),
      Bereich.p "ZPO" 575,
      Bereich.pars "ZPO" ⟨582, ""⟩ ⟨582, ""⟩ (some ⟨1, ""⟩)] }

/-- **Art 34 Abs 12 Satz 1 (BGBl. Nr. 628/1991):** Art. XXXI Z 1 (ZPO § 27 Abs. 2 nach dem Text des Änderungsgesetzes) ist auf Verfahren anzuwenden, in denen die Klage nach dem 29. Februar 1992 bei Gericht angebracht wird: `besteht` für Klagen nach dem 29. 2. 1992 (der 29. 2. 1992 selbst zählt nicht, 1992 ist ein Schaltjahr); sonst ‚nicht geregelt‘.
    * @key art34/abs12/satz1 -/
def art34Abs12Satz1 : Regel :=
  { novelle := "BGBl. Nr. 628/1991", ereignis := .klageAngebracht, fenster := .nach ⟨1992, 2, 29⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.pars "ZPO" ⟨27, ""⟩ ⟨27, ""⟩ (some ⟨2, ""⟩)] }

/-- **Art 34 Abs 12 Satz 2 (BGBl. Nr. 628/1991):** Art. XXXI Z 2 (ZPO § 50, Abs. 1 und 2 nach dem Text des Änderungsgesetzes) ist anzuwenden, wenn das Datum der Entscheidung über das Rechtsmittel nach dem 29. Februar 1992 liegt: `besteht` für Entscheidungen über das Rechtsmittel nach dem 29. 2. 1992; sonst ‚nicht geregelt‘.
    * @key art34/abs12/satz2 -/
def art34Abs12Satz2 : Regel :=
  { novelle := "BGBl. Nr. 628/1991", ereignis := .entscheidungAufRechtsmittel, fenster := .nach ⟨1992, 2, 29⟩,
    art := .anordnung, zusatz := .keiner, wirkung := .neueFassungAnzuwenden,
    bereiche :=
      [Bereich.p "ZPO" 50] }

/-- **Art 34 Abs 15 Satz 1 (BGBl. Nr. 628/1991):** Verordnungen nach dem Bundesgesetz können bereits ab dem auf seine Kundmachung folgenden Tag erlassen werden: `besteht` die Befugnis für Verordnungen, die nach dem Kundmachungstag erlassen werden (der Kundmachungstag selbst zählt nicht); sonst ‚nicht geregelt‘. Der Kundmachungstag steht nicht im Text und ist Eingabe (Parameter `kundmachungAm`). Die Verordnungen nach diesem Bundesgesetz sind die der EO (Art. I: § 54a Abs. 2, §§ 292f und 292g EO), keine Bestimmung der ZPO; die Regel nennt deshalb das ganze Änderungsgesetz.
    * @key art34/abs15/satz1 -/
def art34Abs15Satz1 (kundmachungAm : KalenderTag) : Regel :=
  { novelle := "BGBl. Nr. 628/1991", ereignis := .verordnungErlassenOderMassnahmeGetroffen, fenster := .nach kundmachungAm.1,
    art := .anordnung, zusatz := .keiner, wirkung := .befugnis,
    bereiche :=
      [Bereich.ganz "BGBl. Nr. 628/1991"] }

/-- **Art 34 Abs 15 Satz 2 (BGBl. Nr. 628/1991):** Die Verordnungen dürfen jedoch frühestens mit diesem Bundesgesetz in Kraft treten (notwendige Bedingung): Eine Verordnung, die vor dem Inkrafttreten des Bundesgesetzes in Kraft tritt, ist `ausgeschlossen`; am oder nach dem Inkrafttreten folgt allein nichts (‚nicht geregelt‘). Das Inkrafttreten steht nicht in diesem Artikel und ist Eingabe (Parameter `inkrafttretenAm`).
    * @key art34/abs15/satz2 -/
def art34Abs15Satz2 (inkrafttretenAm : KalenderTag) : Regel :=
  { novelle := "BGBl. Nr. 628/1991", ereignis := .wirksamkeitGesetzt, fenster := .ab inkrafttretenAm.1,
    art := .notwendig, zusatz := .keiner, wirkung := .wirksamAb,
    bereiche :=
      [Bereich.ganz "BGBl. Nr. 628/1991"] }

/-- **Art 8 § 4 (BGBl. I Nr. 569/1973):** Hat eine Partei vor dem Inkrafttreten des Bundesgesetzes die Bewilligung des Armenrechts beantragt und ist darüber in diesem Zeitpunkt noch nicht rechtskräftig entschieden, so ist das vorgelegte Armenrechtszeugnis als Vermögensbekenntnis nach § 66 ZPO in der Fassung des Art. II anzusehen: `besteht` für einen Antrag vor dem Inkrafttreten (der Tag des Inkrafttretens zählt nicht), wenn zu diesem Zeitpunkt noch nicht rechtskräftig entschieden war (Wertung); sonst ‚nicht geregelt‘. Das Inkrafttreten steht nicht in diesem Artikel und ist Eingabe (Parameter `inkrafttretenAm`); die Wertung bildet `nochNichtRechtskraeftigEntschieden1973`.
    * @key art8p4/t1 -/
def art8p4Regel (inkrafttretenAm : KalenderTag) : Regel :=
  { novelle := "BGBl. I Nr. 569/1973", ereignis := .antragGestellt, fenster := .vor inkrafttretenAm.1,
    art := .anordnung, zusatz := .voraussetzung, wirkung := .alsVermoegensbekenntnisAnzusehen,
    bereiche :=
      [Bereich.p "ZPO" 66] }

/-! ## Besondere Funktionen -/

/-- Ob zum Zeitpunkt des Inkrafttretens noch nicht rechtskräftig über den Antrag entschieden war (Art 8 § 4): `ja`, wenn keine rechtskräftige Entscheidung vorliegt oder sie erst nach dem Inkrafttreten liegt; `nein`, wenn sie davor liegt; `offen` am Tag des Inkrafttretens selbst (der Text sagt nicht, ob die Entscheidung an diesem Tag vor oder nach dem Zeitpunkt liegt).
    * @key art8p4/t1 -/
def nochNichtRechtskraeftigEntschieden1973 (inkrafttretenAm : KalenderTag) (rechtskraeftigEntschiedenAm : Option KalenderTag) : Wertung :=
  match rechtskraeftigEntschiedenAm with
  | none => .ja
  | some d => if d.1 = inkrafttretenAm.1 then .offen else Wertung.ofBool (Datum.lt inkrafttretenAm.1 d.1)

/-- **Art 8 § 4 (BGBl. I Nr. 569/1973):** Das vorgelegte Armenrechtszeugnis ist als Vermögensbekenntnis nach § 66 ZPO anzusehen, wenn der Antrag vor dem Inkrafttreten gestellt wurde und zu diesem Zeitpunkt noch nicht rechtskräftig entschieden war: `besteht`, wenn beides gilt; ‚nicht geregelt‘, wenn der Antrag nicht davor gestellt wurde oder schon entschieden war; `offen` am Tag des Inkrafttretens als Tag der Entscheidung. Das Inkrafttreten ist Eingabe.
    * @key art8p4/t1 -/
def armenrechtszeugnisAlsVermoegensbekenntnis1973 (inkrafttretenAm antragGestelltAm : KalenderTag) (rechtskraeftigEntschiedenAm : Option KalenderTag) : Ausgang :=
  (art8p4Regel inkrafttretenAm).geltung (zpo 66) .antragGestellt antragGestelltAm
    (nochNichtRechtskraeftigEntschieden1973 inkrafttretenAm rechtskraeftigEntschiedenAm)

/-- **Art 17 § 2 Abs 2 Satz 2 (BGBl. Nr. 135/1983):** Verfügungen, mit denen vor dem 1. Mai 1983 Sachen zu Ferialsachen erklärt worden sind, verlieren mit dem 1. Mai 1983 ihre Wirksamkeit: `besteht` (Wirksamkeit verloren) für eine Verfügung vor dem 1. 5. 1983 am oder nach dem 1. 5. 1983; davor und für Verfügungen am oder nach dem 1. 5. 1983 ‚nicht geregelt‘ (der Text sagt nur, wann die früheren Verfügungen enden).
    * @key art17p2/abs2/satz2 -/
def ferialsacheVerfuegungVerliertWirksamkeit1983 (verfuegtAm t : KalenderTag) : Ausgang :=
  folgeWenn (Wertung.ofBool (Datum.lt verfuegtAm.1 ⟨1983, 5, 1⟩ && Datum.le ⟨1983, 5, 1⟩ t.1))

/-- Die Regeln des Art. 17 § 2 Abs 1 bis 4 (BGBl. Nr. 135/1983), denen das ‚im übrigen‘ des Abs 6 nachgeht.
    * Keine Stelle des Gesetzes; Zusammenstellung für `art17p2Abs6Anwendung`. -/
def art17p2VorrangRegeln : List Regel :=
  [art17p2Abs1Z2, art17p2Abs1Z3, art17p2Abs1Z4, art17p2Abs1Z5, art17p2Abs1Z6, art17p2Abs1Z7, art17p2Abs1Z8, art17p2Abs1Z9,
   art17p2Abs1Z10, art17p2Abs2Satz1, art17p2Abs3, art17p2Abs4Satz1, art17p2Abs4Satz2]

/-- **Art 17 § 2 Abs 6 (BGBl. Nr. 135/1983), nachrangig:** ‚Im übrigen‘ ist das Bundesgesetz auf Verfahren anzuwenden, in denen die Klage oder der Antrag nach dem 30. April 1983 eingelangt ist: `besteht` nur für Bestimmungen, die keine Regel der Absätze 1 bis 4 nennt (der Rest); nennt eine solche Regel die Bestimmung, geht sie vor und Abs 6 sagt dazu nichts (‚nicht geregelt‘), gleichgültig, an welches Ereignis die andere Regel anknüpft. Für Paragraphen der ZPO folgt der Rest aus der Zuordnung der Ziffern des Art. IV zu den Paragraphen (im Text des Änderungsgesetzes nachgelesen).
    * @key art17p2/abs6 -/
def art17p2Abs6Anwendung (z : Ziel) (e : Ereignis) (t : KalenderTag) (zusatz : Wertung) : Ausgang :=
  if art17p2VorrangRegeln.any (fun r => r.nennt z) then .nichtGeregelt else art17p2Abs6.geltung z e t zusatz

/-! ## Beispiele und Sätze -/

/-- Grenzfälle zu Art 8 § 2 Z 2 (BGBl. Nr. 71/1986): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art8p2Z2_grenzen :
    art8p2Z2.geltung (zpo 517) .fristBeginntZuLaufen (kt 1986 2 28) .nein = .nichtGeregelt ∧
    art8p2Z2.geltung (zpo 517) .fristBeginntZuLaufen (kt 1986 3 1) .nein = .besteht ∧
    art8p2Z2.folge (zpo 517) .fristBeginntZuLaufen (kt 1986 3 1) .nein = some .neueFassungAnzuwenden ∧
    art8p2Z2.folge (zpo 517) .fristBeginntZuLaufen (kt 1986 2 28) .nein = none ∧
    ([(zpoAbs 518 3), (zpoAbs 521 2), (.stelle "BGBl. Nr. 71/1986" "Art. III Z 2 und 4"), (.stelle "BGBl. Nr. 71/1986" "Art. V")] : List Ziel).all (fun z => art8p2Z2.geltung z .fristBeginntZuLaufen (kt 1986 3 1) .nein == .besteht) = true ∧
    ([(zpoAbs 518 4), (zpo 518), (zpoAbs 521 3), (zpo 521)] : List Ziel).all (fun z => art8p2Z2.geltung z .fristBeginntZuLaufen (kt 1986 3 1) .nein == .nichtGeregelt) = true ∧
    art8p2Z2.geltung (zpo 517) .klageEingelangt (kt 1986 3 1) .nein = .nichtGeregelt ∧
    ([Bereich.p "ZPO" 517, Bereich.pars "ZPO" ⟨518, ""⟩ ⟨518, ""⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨521, ""⟩ ⟨521, ""⟩ (some ⟨2, ""⟩)] : List Bereich).all (fun b => art8p2Z2.bereiche.contains b) = true ∧
    art8p2Z2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .fristBeginntZuLaufen (kt 1986 3 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 2 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z2_grenzen :
    art17p2Abs1Z2.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .vorgangVorzunehmen (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z2.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .vorgangVorzunehmen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z2.folge (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .vorgangVorzunehmen (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z2.folge (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .vorgangVorzunehmen (kt 1983 4 30) .nein = none ∧
    ([(.stelle "BGBl. Nr. 135/1983" "Art. III Z 2 und 3"), (zpoAbs 28 1), (zpoAbs 261 6), (zpoZ 281 "a"), (zpoAbs 321 1), (zpoAbs 336 2), (zpoAbs 340 1), (zpo 354), (zpo 364), (zpo 371), (zpo 372), (zpoAbs 375 2), (zpoAbs 377 1), (.stelle "BGBl. Nr. 135/1983" "Art. V Z 14")] : List Ziel).all (fun z => art17p2Abs1Z2.geltung z .vorgangVorzunehmen (kt 1983 5 1) .nein == .besteht) = true ∧
    ([(zpoAbs 28 2), (zpo 28), (zpoAbs 261 7), (zpo 261), (zpoAbs 321 2), (zpo 321), (zpoAbs 336 3), (zpo 336), (zpoAbs 340 2), (zpo 340), (zpoAbs 375 3), (zpo 375), (zpoAbs 377 2), (zpo 377)] : List Ziel).all (fun z => art17p2Abs1Z2.geltung z .vorgangVorzunehmen (kt 1983 5 1) .nein == .nichtGeregelt) = true ∧
    art17p2Abs1Z2.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    ([Bereich.pars "ZPO" ⟨28, ""⟩ ⟨28, ""⟩ (some ⟨1, ""⟩), Bereich.pars "ZPO" ⟨261, ""⟩ ⟨261, ""⟩ (some ⟨6, ""⟩), Bereich.pz "ZPO" 281 "a", Bereich.pars "ZPO" ⟨321, ""⟩ ⟨321, ""⟩ (some ⟨1, ""⟩), Bereich.pars "ZPO" ⟨336, ""⟩ ⟨336, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨340, ""⟩ ⟨340, ""⟩ (some ⟨1, ""⟩), Bereich.p "ZPO" 354, Bereich.p "ZPO" 364, Bereich.p "ZPO" 371, Bereich.p "ZPO" 372, Bereich.pars "ZPO" ⟨375, ""⟩ ⟨375, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨377, ""⟩ ⟨377, ""⟩ (some ⟨1, ""⟩)] : List Bereich).all (fun b => art17p2Abs1Z2.bereiche.contains b) = true ∧
    art17p2Abs1Z2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .vorgangVorzunehmen (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 3 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z3_grenzen :
    art17p2Abs1Z3.geltung (zpoAbs 63 3) .antragGestellt (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z3.geltung (zpoAbs 63 3) .antragGestellt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z3.folge (zpoAbs 63 3) .antragGestellt (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z3.folge (zpoAbs 63 3) .antragGestellt (kt 1983 4 30) .nein = none ∧
    ([(zpoAbs 64 1), (zpoAbs 64 3), (zpoAbs 65 1), (zpoAbs 66 1), (zpo 67), (zpo 235), (.stelle "BGBl. Nr. 135/1983" "Art. X Z 3")] : List Ziel).all (fun z => art17p2Abs1Z3.geltung z .antragGestellt (kt 1983 5 1) .nein == .besteht) = true ∧
    ([(zpoAbs 63 4), (zpo 63), (zpoAbs 64 2), (zpo 64), (zpoAbs 64 4), (zpoAbs 65 2), (zpo 65), (zpoAbs 66 2), (zpo 66)] : List Ziel).all (fun z => art17p2Abs1Z3.geltung z .antragGestellt (kt 1983 5 1) .nein == .nichtGeregelt) = true ∧
    art17p2Abs1Z3.geltung (zpoAbs 63 3) .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    ([Bereich.pars "ZPO" ⟨63, ""⟩ ⟨63, ""⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨64, ""⟩ ⟨64, ""⟩ (some ⟨1, ""⟩), Bereich.pars "ZPO" ⟨64, ""⟩ ⟨64, ""⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨65, ""⟩ ⟨65, ""⟩ (some ⟨1, ""⟩), Bereich.pars "ZPO" ⟨66, ""⟩ ⟨66, ""⟩ (some ⟨1, ""⟩), Bereich.p "ZPO" 67, Bereich.p "ZPO" 235] : List Bereich).all (fun b => art17p2Abs1Z3.bereiche.contains b) = true ∧
    art17p2Abs1Z3.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .antragGestellt (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 4 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z4_grenzen :
    art17p2Abs1Z4.geltung (zpo 78) .schriftsatzEingebracht (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z4.geltung (zpo 78) .schriftsatzEingebracht (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z4.folge (zpo 78) .schriftsatzEingebracht (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z4.folge (zpo 78) .schriftsatzEingebracht (kt 1983 4 30) .nein = none ∧
    art17p2Abs1Z4.geltung (zpo 78) .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    ([Bereich.p "ZPO" 78] : List Bereich).all (fun b => art17p2Abs1Z4.bereiche.contains b) = true ∧
    art17p2Abs1Z4.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .schriftsatzEingebracht (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 5 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z5_grenzen :
    art17p2Abs1Z5.geltung (zpoAbs 73 2) .fristBeginntZuLaufen (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z5.geltung (zpoAbs 73 2) .fristBeginntZuLaufen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z5.folge (zpoAbs 73 2) .fristBeginntZuLaufen (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z5.folge (zpoAbs 73 2) .fristBeginntZuLaufen (kt 1983 4 30) .nein = none ∧
    ([(zpoAbs 85 2), (zpo 334), (zpoAbs 423 2), (zpoAbs 484 3), (zpoAbs 534 1), (.stelle "BGBl. Nr. 135/1983" "Art. V Z 8, 9 und 11")] : List Ziel).all (fun z => art17p2Abs1Z5.geltung z .fristBeginntZuLaufen (kt 1983 5 1) .nein == .besteht) = true ∧
    ([(zpoAbs 73 3), (zpo 73), (zpoAbs 85 3), (zpo 85), (zpoAbs 423 3), (zpo 423), (zpoAbs 484 4), (zpo 484), (zpoAbs 534 2), (zpo 534)] : List Ziel).all (fun z => art17p2Abs1Z5.geltung z .fristBeginntZuLaufen (kt 1983 5 1) .nein == .nichtGeregelt) = true ∧
    art17p2Abs1Z5.geltung (zpoAbs 73 2) .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    ([Bereich.pars "ZPO" ⟨73, ""⟩ ⟨73, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨85, ""⟩ ⟨85, ""⟩ (some ⟨2, ""⟩), Bereich.p "ZPO" 334, Bereich.pars "ZPO" ⟨423, ""⟩ ⟨423, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨484, ""⟩ ⟨484, ""⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨534, ""⟩ ⟨534, ""⟩ (some ⟨1, ""⟩)] : List Bereich).all (fun b => art17p2Abs1Z5.bereiche.contains b) = true ∧
    art17p2Abs1Z5.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .fristBeginntZuLaufen (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 6 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z6_grenzen :
    art17p2Abs1Z6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a") .beschlussGefasst (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a") .beschlussGefasst (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z6.folge (.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a") .beschlussGefasst (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z6.folge (.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a") .beschlussGefasst (kt 1983 4 30) .nein = none ∧
    ([(zpoZ 230 "a"), (zpoAbs 332 2), (zpoAbs 349 2), (zpoAbs 440 6), (zpo 516), (zpo 522), (.stelle "BGBl. Nr. 135/1983" "Art. VIII Z 1")] : List Ziel).all (fun z => art17p2Abs1Z6.geltung z .beschlussGefasst (kt 1983 5 1) .nein == .besteht) = true ∧
    ([(zpoAbs 332 3), (zpo 332), (zpoAbs 349 3), (zpo 349), (zpoAbs 440 7), (zpo 440)] : List Ziel).all (fun z => art17p2Abs1Z6.geltung z .beschlussGefasst (kt 1983 5 1) .nein == .nichtGeregelt) = true ∧
    art17p2Abs1Z6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    ([Bereich.pz "ZPO" 230 "a", Bereich.pars "ZPO" ⟨332, ""⟩ ⟨332, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨349, ""⟩ ⟨349, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨440, ""⟩ ⟨440, ""⟩ (some ⟨6, ""⟩), Bereich.p "ZPO" 516, Bereich.p "ZPO" 522] : List Bereich).all (fun b => art17p2Abs1Z6.bereiche.contains b) = true ∧
    art17p2Abs1Z6.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .beschlussGefasst (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 7 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z7_grenzen :
    art17p2Abs1Z7.geltung (zpo 84) .fristBeginntZuLaufen (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z7.geltung (zpo 84) .fristBeginntZuLaufen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z7.folge (zpo 84) .fristBeginntZuLaufen (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z7.folge (zpo 84) .fristBeginntZuLaufen (kt 1983 4 30) .nein = none ∧
    ([(zpoAbs 146 1), (zpo 151), (zpo 460), (zpoAbs 464 1), (zpoAbs 464 2), (zpoAbs 468 2), (zpoAbs 468 3), (zpoAbs 468 4), (zpoAbs 469 1), (zpoAbs 474 2), (zpoAbs 477 2), (zpoAbs 478 4), (.par "ZPO" ⟨479, "a"⟩ (some ⟨1, ""⟩)), (zpoAbs 482 2), (zpo 483), (zpo 491), (zpoAbs 492 1), (zpo 495), (zpoAbs 496 3), (zpo 501), (zpo 517), (zpoAbs 520 2), (zpo 521), (zpoZ 521 "a"), (zpoAbs 550 2), (.stelle "BGBl. Nr. 135/1983" "Art. V Z 22"), (.stelle "BGBl. Nr. 135/1983" "Art. VI Z 4 lit. b und 7"), (.stelle "BGBl. Nr. 135/1983" "Art. IX Z 5 und 6"), (.stelle "BGBl. Nr. 135/1983" "Art. XII Z 5")] : List Ziel).all (fun z => art17p2Abs1Z7.geltung z .fristBeginntZuLaufen (kt 1983 5 1) .nein == .besteht) = true ∧
    ([(zpoAbs 146 2), (zpo 146), (zpo 464), (zpoAbs 464 3), (zpo 468), (zpoAbs 468 5), (zpoAbs 469 2), (zpo 469), (zpoAbs 474 3), (zpo 474), (zpoAbs 477 3), (zpo 477), (zpoAbs 478 5), (zpo 478), (.par "ZPO" ⟨479, "a"⟩ (some ⟨2, ""⟩)), (zpoZ 479 "a"), (zpoAbs 482 3), (zpo 482), (zpoAbs 492 2), (zpo 492), (zpoAbs 496 4), (zpo 496), (zpoAbs 520 3), (zpo 520), (zpoAbs 550 3), (zpo 550)] : List Ziel).all (fun z => art17p2Abs1Z7.geltung z .fristBeginntZuLaufen (kt 1983 5 1) .nein == .nichtGeregelt) = true ∧
    art17p2Abs1Z7.geltung (zpo 84) .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    ([Bereich.p "ZPO" 84, Bereich.pars "ZPO" ⟨146, ""⟩ ⟨146, ""⟩ (some ⟨1, ""⟩), Bereich.p "ZPO" 151, Bereich.p "ZPO" 460, Bereich.pars "ZPO" ⟨464, ""⟩ ⟨464, ""⟩ (some ⟨1, ""⟩), Bereich.pars "ZPO" ⟨464, ""⟩ ⟨464, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨468, ""⟩ ⟨468, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨468, ""⟩ ⟨468, ""⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨468, ""⟩ ⟨468, ""⟩ (some ⟨4, ""⟩), Bereich.pars "ZPO" ⟨469, ""⟩ ⟨469, ""⟩ (some ⟨1, ""⟩), Bereich.pars "ZPO" ⟨474, ""⟩ ⟨474, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨477, ""⟩ ⟨477, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨478, ""⟩ ⟨478, ""⟩ (some ⟨4, ""⟩), Bereich.pars "ZPO" ⟨479, "a"⟩ ⟨479, "a"⟩ (some ⟨1, ""⟩), Bereich.pars "ZPO" ⟨482, ""⟩ ⟨482, ""⟩ (some ⟨2, ""⟩), Bereich.p "ZPO" 483, Bereich.p "ZPO" 491, Bereich.pars "ZPO" ⟨492, ""⟩ ⟨492, ""⟩ (some ⟨1, ""⟩), Bereich.p "ZPO" 495, Bereich.pars "ZPO" ⟨496, ""⟩ ⟨496, ""⟩ (some ⟨3, ""⟩), Bereich.p "ZPO" 501, Bereich.p "ZPO" 517, Bereich.pars "ZPO" ⟨520, ""⟩ ⟨520, ""⟩ (some ⟨2, ""⟩), Bereich.p "ZPO" 521, Bereich.pz "ZPO" 521 "a", Bereich.pars "ZPO" ⟨550, ""⟩ ⟨550, ""⟩ (some ⟨2, ""⟩)] : List Bereich).all (fun b => art17p2Abs1Z7.bereiche.contains b) = true ∧
    art17p2Abs1Z7.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .fristBeginntZuLaufen (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 8 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z8_grenzen :
    art17p2Abs1Z8.geltung (zpoAbs 500 2) .entscheidungZweiterInstanz (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z8.geltung (zpoAbs 500 2) .entscheidungZweiterInstanz (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z8.folge (zpoAbs 500 2) .entscheidungZweiterInstanz (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z8.folge (zpoAbs 500 2) .entscheidungZweiterInstanz (kt 1983 4 30) .nein = none ∧
    ([(zpoAbs 500 3), (zpoAbs 500 4), (zpoAbs 502 2), (zpoAbs 502 3), (zpoAbs 502 4), (zpoAbs 502 5), (zpo 503), (zpo 505), (zpo 506), (zpoAbs 507 1), (zpoAbs 507 2), (zpo 508), (zpoZ 508 "a"), (zpo 519), (zpo 523), (zpoAbs 526 2), (zpoAbs 526 3), (zpo 527), (zpo 528), (.stelle "BGBl. Nr. 135/1983" "Art. V Z 5 und 6"), (.stelle "BGBl. Nr. 135/1983" "Art. VII"), (.stelle "BGBl. Nr. 135/1983" "Art. IX Z 4, 7 und 8"), (.stelle "BGBl. Nr. 135/1983" "Art. XII Z 6")] : List Ziel).all (fun z => art17p2Abs1Z8.geltung z .entscheidungZweiterInstanz (kt 1983 5 1) .nein == .besteht) = true ∧
    ([(zpo 500), (zpoAbs 500 5), (zpo 502), (zpoAbs 502 6), (zpo 507), (zpoAbs 507 3), (zpo 526), (zpoAbs 526 4)] : List Ziel).all (fun z => art17p2Abs1Z8.geltung z .entscheidungZweiterInstanz (kt 1983 5 1) .nein == .nichtGeregelt) = true ∧
    art17p2Abs1Z8.geltung (zpoAbs 500 2) .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    ([Bereich.pars "ZPO" ⟨500, ""⟩ ⟨500, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨500, ""⟩ ⟨500, ""⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨500, ""⟩ ⟨500, ""⟩ (some ⟨4, ""⟩), Bereich.pars "ZPO" ⟨502, ""⟩ ⟨502, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨502, ""⟩ ⟨502, ""⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨502, ""⟩ ⟨502, ""⟩ (some ⟨4, ""⟩), Bereich.pars "ZPO" ⟨502, ""⟩ ⟨502, ""⟩ (some ⟨5, ""⟩), Bereich.p "ZPO" 503, Bereich.p "ZPO" 505, Bereich.p "ZPO" 506, Bereich.pars "ZPO" ⟨507, ""⟩ ⟨507, ""⟩ (some ⟨1, ""⟩), Bereich.pars "ZPO" ⟨507, ""⟩ ⟨507, ""⟩ (some ⟨2, ""⟩), Bereich.p "ZPO" 508, Bereich.pz "ZPO" 508 "a", Bereich.p "ZPO" 519, Bereich.p "ZPO" 523, Bereich.pars "ZPO" ⟨526, ""⟩ ⟨526, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨526, ""⟩ ⟨526, ""⟩ (some ⟨3, ""⟩), Bereich.p "ZPO" 527, Bereich.p "ZPO" 528] : List Bereich).all (fun b => art17p2Abs1Z8.bereiche.contains b) = true ∧
    art17p2Abs1Z8.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungZweiterInstanz (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 9 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z9_grenzen :
    art17p2Abs1Z9.geltung (zpo 510) .entscheidungObersterGerichtshof (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z9.geltung (zpo 510) .entscheidungObersterGerichtshof (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z9.folge (zpo 510) .entscheidungObersterGerichtshof (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z9.folge (zpo 510) .entscheidungObersterGerichtshof (kt 1983 4 30) .nein = none ∧
    ([(zpoZ 528 "a")] : List Ziel).all (fun z => art17p2Abs1Z9.geltung z .entscheidungObersterGerichtshof (kt 1983 5 1) .nein == .besteht) = true ∧
    art17p2Abs1Z9.geltung (zpo 510) .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    ([Bereich.p "ZPO" 510, Bereich.pz "ZPO" 528 "a"] : List Bereich).all (fun b => art17p2Abs1Z9.bereiche.contains b) = true ∧
    art17p2Abs1Z9.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungObersterGerichtshof (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 1 Z 10 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs1Z10_grenzen :
    art17p2Abs1Z10.geltung (.stelle "BGBl. Nr. 135/1983" "Art. III Z 4") .schiedsspruchGefaellt (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z10.geltung (.stelle "BGBl. Nr. 135/1983" "Art. III Z 4") .schiedsspruchGefaellt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z10.folge (.stelle "BGBl. Nr. 135/1983" "Art. III Z 4") .schiedsspruchGefaellt (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs1Z10.folge (.stelle "BGBl. Nr. 135/1983" "Art. III Z 4") .schiedsspruchGefaellt (kt 1983 4 30) .nein = none ∧
    ([(zpoAbs 577 3), (zpoAbs 592 2), (zpoAbs 594 2), (zpo 595), (zpo 596), (zpo 598)] : List Ziel).all (fun z => art17p2Abs1Z10.geltung z .schiedsspruchGefaellt (kt 1983 5 1) .nein == .besteht) = true ∧
    ([(zpoAbs 577 4), (zpo 577), (zpoAbs 592 3), (zpo 592), (zpoAbs 594 3), (zpo 594)] : List Ziel).all (fun z => art17p2Abs1Z10.geltung z .schiedsspruchGefaellt (kt 1983 5 1) .nein == .nichtGeregelt) = true ∧
    art17p2Abs1Z10.geltung (.stelle "BGBl. Nr. 135/1983" "Art. III Z 4") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    ([Bereich.pars "ZPO" ⟨577, ""⟩ ⟨577, ""⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨592, ""⟩ ⟨592, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨594, ""⟩ ⟨594, ""⟩ (some ⟨2, ""⟩), Bereich.p "ZPO" 595, Bereich.p "ZPO" 596, Bereich.p "ZPO" 598] : List Bereich).all (fun b => art17p2Abs1Z10.bereiche.contains b) = true ∧
    art17p2Abs1Z10.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .schiedsspruchGefaellt (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 2 Satz 1 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs2Satz1_grenzen :
    art17p2Abs2Satz1.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b") .stichtag (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs2Satz1.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b") .stichtag (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs2Satz1.folge (.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b") .stichtag (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs2Satz1.folge (.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b") .stichtag (kt 1983 4 30) .nein = none ∧
    ([(zpo 222), (zpo 223), (zpo 224), (zpoAbs 225 2)] : List Ziel).all (fun z => art17p2Abs2Satz1.geltung z .stichtag (kt 1983 5 1) .nein == .besteht) = true ∧
    ([(zpoAbs 225 3), (zpo 225)] : List Ziel).all (fun z => art17p2Abs2Satz1.geltung z .stichtag (kt 1983 5 1) .nein == .nichtGeregelt) = true ∧
    art17p2Abs2Satz1.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    ([Bereich.p "ZPO" 222, Bereich.p "ZPO" 223, Bereich.p "ZPO" 224, Bereich.pars "ZPO" ⟨225, ""⟩ ⟨225, ""⟩ (some ⟨2, ""⟩)] : List Bereich).all (fun b => art17p2Abs2Satz1.bereiche.contains b) = true ∧
    art17p2Abs2Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 3 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs3_grenzen :
    art17p2Abs3.geltung (zpo 448) .klageEingelangt (kt 1985 12 31) .ja = .nichtGeregelt ∧
    art17p2Abs3.geltung (zpo 448) .klageEingelangt (kt 1986 1 1) .ja = .nichtGeregelt ∧
    art17p2Abs3.folge (zpo 448) .klageEingelangt (kt 1985 12 31) .ja = none ∧
    art17p2Abs3.folge (zpo 448) .klageEingelangt (kt 1986 1 1) .ja = none ∧
    ([(zpoZ 453 "a")] : List Ziel).all (fun z => art17p2Abs3.geltung z .klageEingelangt (kt 1985 12 31) .ja == .nichtGeregelt) = true ∧
    ([(zpo 447), (zpo 454)] : List Ziel).all (fun z => art17p2Abs3.geltung z .klageEingelangt (kt 1985 12 31) .ja == .nichtGeregelt) = true ∧
    art17p2Abs3.geltung (zpo 448) .klageAngebracht (kt 1985 12 31) .ja = .nichtGeregelt ∧
    art17p2Abs3.geltung (zpo 448) .klageEingelangt (kt 1985 12 31) .nein = .ausgeschlossen ∧
    art17p2Abs3.geltung (zpo 448) .klageEingelangt (kt 1985 12 31) .offen = .offen ∧
    ([Bereich.von "ZPO" 448 "" 453 "a"] : List Bereich).all (fun b => art17p2Abs3.bereiche.contains b) = true ∧
    art17p2Abs3.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageEingelangt (kt 1986 1 1) .ja = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 4 Satz 1 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs4Satz1_grenzen :
    art17p2Abs4Satz1.geltung (zpoAbs 464 2) .stichtag (kt 2020 1 1) .ja = .besteht ∧
    art17p2Abs4Satz1.folge (zpoAbs 464 2) .stichtag (kt 2020 1 1) .ja = some .bisherigesRechtAnzuwenden ∧
    ([(zpo 501), (zpoAbs 521 2)] : List Ziel).all (fun z => art17p2Abs4Satz1.geltung z .stichtag (kt 2020 1 1) .ja == .besteht) = true ∧
    ([(zpoAbs 464 3), (zpo 464), (zpoAbs 521 3), (zpo 521)] : List Ziel).all (fun z => art17p2Abs4Satz1.geltung z .stichtag (kt 2020 1 1) .ja == .nichtGeregelt) = true ∧
    art17p2Abs4Satz1.geltung (zpoAbs 464 2) .klageEingelangt (kt 2020 1 1) .ja = .nichtGeregelt ∧
    art17p2Abs4Satz1.geltung (zpoAbs 464 2) .stichtag (kt 2020 1 1) .nein = .nichtGeregelt ∧
    art17p2Abs4Satz1.geltung (zpoAbs 464 2) .stichtag (kt 2020 1 1) .offen = .offen ∧
    ([Bereich.pars "ZPO" ⟨464, ""⟩ ⟨464, ""⟩ (some ⟨2, ""⟩), Bereich.p "ZPO" 501, Bereich.pars "ZPO" ⟨521, ""⟩ ⟨521, ""⟩ (some ⟨2, ""⟩)] : List Bereich).all (fun b => art17p2Abs4Satz1.bereiche.contains b) = true ∧
    art17p2Abs4Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2020 1 1) .ja = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 4 Satz 2 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs4Satz2_grenzen :
    art17p2Abs4Satz2.geltung (.stelle "ZPO" "Bestimmungen über das Bagatellverfahren (§§ 448 ff.)") .stichtag (kt 2020 1 1) .ja = .besteht ∧
    art17p2Abs4Satz2.folge (.stelle "ZPO" "Bestimmungen über das Bagatellverfahren (§§ 448 ff.)") .stichtag (kt 2020 1 1) .ja = some .bisherigesRechtAnzuwenden ∧
    art17p2Abs4Satz2.geltung (.stelle "ZPO" "Bestimmungen über das Bagatellverfahren (§§ 448 ff.)") .klageEingelangt (kt 2020 1 1) .ja = .nichtGeregelt ∧
    art17p2Abs4Satz2.geltung (.stelle "ZPO" "Bestimmungen über das Bagatellverfahren (§§ 448 ff.)") .stichtag (kt 2020 1 1) .nein = .nichtGeregelt ∧
    art17p2Abs4Satz2.geltung (.stelle "ZPO" "Bestimmungen über das Bagatellverfahren (§§ 448 ff.)") .stichtag (kt 2020 1 1) .offen = .offen ∧
    art17p2Abs4Satz2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .stichtag (kt 2020 1 1) .ja = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 17 § 2 Abs 6 (BGBl. Nr. 135/1983): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art17p2Abs6_grenzen :
    art17p2Abs6.geltung (.par "BGBl. Nr. 135/1983" ⟨1, ""⟩ none) .klageEingelangt (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs6.geltung (.par "BGBl. Nr. 135/1983" ⟨1, ""⟩ none) .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6.folge (.par "BGBl. Nr. 135/1983" ⟨1, ""⟩ none) .klageEingelangt (kt 1983 5 1) .nein = some .neueFassungAnzuwenden ∧
    art17p2Abs6.folge (.par "BGBl. Nr. 135/1983" ⟨1, ""⟩ none) .klageEingelangt (kt 1983 4 30) .nein = none ∧
    ([(zpo 11), (zpoAbs 27 2), (zpoAbs 29 1), (zpoAbs 30 1), (zpoAbs 30 2), (zpoAbs 37 2), (zpoAbs 48 1), (zpo 49), (zpoAbs 51 2), (zpoAbs 54 2), (zpoAbs 57 2), (zpoAbs 57 3), (zpoAbs 86 2), (zpoAbs 117 3), (zpo 127), (zpoAbs 160 2), (zpoAbs 182 2), (zpo 199), (zpo 200), (zpoAbs 210 1), (zpo 220), (zpoAbs 226 2), (zpo 227), (zpo 237), (zpoAbs 240 2), (zpo 243), (zpo 244), (zpo 245), (zpo 256), (zpoAbs 257 2), (zpo 258), (zpoAbs 259 3), (zpoAbs 260 4), (zpo 262), (zpo 264), (zpoAbs 276 1), (zpoAbs 377 2), (zpo 378), (.par "ZPO" ⟨397, "a"⟩ (some ⟨3, ""⟩)), (zpoAbs 398 1), (zpoAbs 408 3), (zpo 417), (zpoAbs 423 3), (zpoAbs 434 2), (zpoAbs 440 2), (zpoAbs 440 3), (zpo 445), (zpo 446), (zpoAbs 457 2), (zpoAbs 475 2), (zpoAbs 477 1), (zpoAbs 477 3), (zpoAbs 489 1), (zpo 512), (zpoAbs 514 3), (zpoAbs 549 2), (zpo 561), (zpoAbs 562 2), (zpo 565), (zpo 566), (zpoAbs 573 2), (zpo 575), (zpoAbs 582 1)] : List Ziel).all (fun z => art17p2Abs6.geltung z .klageEingelangt (kt 1983 5 1) .nein == .besteht) = true ∧
    ([(zpoAbs 27 3), (zpo 27), (zpoAbs 29 2), (zpo 29), (zpo 30), (zpoAbs 30 3), (zpoAbs 37 3), (zpo 37), (zpoAbs 48 2), (zpo 48), (zpoAbs 51 3), (zpo 51), (zpoAbs 54 3), (zpo 54), (zpo 57), (zpoAbs 57 4), (zpoAbs 86 3), (zpo 86), (zpoAbs 117 4), (zpo 117), (zpoAbs 160 3), (zpo 160), (zpoAbs 182 3), (zpo 182), (zpoAbs 210 2), (zpo 210), (zpoAbs 226 3), (zpo 226), (zpoAbs 240 3), (zpo 240), (zpo 257), (zpoAbs 257 3), (zpoAbs 259 4), (zpo 259), (zpoAbs 260 5), (zpo 260), (zpo 261), (zpo 265), (zpoAbs 276 2), (zpo 276), (zpoAbs 377 3), (zpo 377), (.par "ZPO" ⟨397, "a"⟩ (some ⟨4, ""⟩)), (zpoZ 397 "a"), (zpoAbs 398 2), (zpo 398), (zpoAbs 408 4), (zpo 408), (zpoAbs 423 4), (zpo 423), (zpoAbs 434 3), (zpo 434), (zpo 440), (zpoAbs 440 4), (zpoAbs 457 3), (zpo 457), (zpoAbs 475 3), (zpo 475), (zpoAbs 477 2), (zpo 477), (zpoAbs 477 4), (zpoAbs 489 2), (zpo 489), (zpoAbs 514 4), (zpo 514), (zpoAbs 549 3), (zpo 549), (zpoAbs 562 3), (zpo 562), (zpoAbs 573 3), (zpo 573), (zpoAbs 582 2), (zpo 582)] : List Ziel).all (fun z => art17p2Abs6.geltung z .klageEingelangt (kt 1983 5 1) .nein == .nichtGeregelt) = true ∧
    art17p2Abs6.geltung (.par "BGBl. Nr. 135/1983" ⟨1, ""⟩ none) .klageAngebracht (kt 1983 5 1) .nein = .nichtGeregelt ∧
    ([Bereich.p "ZPO" 11, Bereich.pars "ZPO" ⟨27, ""⟩ ⟨27, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨29, ""⟩ ⟨29, ""⟩ (some ⟨1, ""⟩), Bereich.pars "ZPO" ⟨30, ""⟩ ⟨30, ""⟩ (some ⟨1, ""⟩), Bereich.pars "ZPO" ⟨30, ""⟩ ⟨30, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨37, ""⟩ ⟨37, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨48, ""⟩ ⟨48, ""⟩ (some ⟨1, ""⟩), Bereich.p "ZPO" 49, Bereich.pars "ZPO" ⟨51, ""⟩ ⟨51, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨54, ""⟩ ⟨54, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨57, ""⟩ ⟨57, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨57, ""⟩ ⟨57, ""⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨86, ""⟩ ⟨86, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨117, ""⟩ ⟨117, ""⟩ (some ⟨3, ""⟩), Bereich.p "ZPO" 127, Bereich.pars "ZPO" ⟨160, ""⟩ ⟨160, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨182, ""⟩ ⟨182, ""⟩ (some ⟨2, ""⟩), Bereich.p "ZPO" 199, Bereich.p "ZPO" 200, Bereich.pars "ZPO" ⟨210, ""⟩ ⟨210, ""⟩ (some ⟨1, ""⟩), Bereich.p "ZPO" 220, Bereich.pars "ZPO" ⟨226, ""⟩ ⟨226, ""⟩ (some ⟨2, ""⟩), Bereich.p "ZPO" 227, Bereich.p "ZPO" 237, Bereich.pars "ZPO" ⟨240, ""⟩ ⟨240, ""⟩ (some ⟨2, ""⟩), Bereich.p "ZPO" 243, Bereich.p "ZPO" 244, Bereich.von "ZPO" 245 "" 256 "", Bereich.pars "ZPO" ⟨257, ""⟩ ⟨257, ""⟩ (some ⟨2, ""⟩), Bereich.p "ZPO" 258, Bereich.pars "ZPO" ⟨259, ""⟩ ⟨259, ""⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨260, ""⟩ ⟨260, ""⟩ (some ⟨4, ""⟩), Bereich.von "ZPO" 262 "" 264 "", Bereich.pars "ZPO" ⟨276, ""⟩ ⟨276, ""⟩ (some ⟨1, ""⟩), Bereich.pars "ZPO" ⟨377, ""⟩ ⟨377, ""⟩ (some ⟨2, ""⟩), Bereich.p "ZPO" 378, Bereich.pars "ZPO" ⟨397, "a"⟩ ⟨397, "a"⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨398, ""⟩ ⟨398, ""⟩ (some ⟨1, ""⟩), Bereich.pars "ZPO" ⟨408, ""⟩ ⟨408, ""⟩ (some ⟨3, ""⟩), Bereich.p "ZPO" 417, Bereich.pars "ZPO" ⟨423, ""⟩ ⟨423, ""⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨434, ""⟩ ⟨434, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨440, ""⟩ ⟨440, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨440, ""⟩ ⟨440, ""⟩ (some ⟨3, ""⟩), Bereich.p "ZPO" 445, Bereich.p "ZPO" 446, Bereich.pars "ZPO" ⟨457, ""⟩ ⟨457, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨475, ""⟩ ⟨475, ""⟩ (some ⟨2, ""⟩), Bereich.pars "ZPO" ⟨477, ""⟩ ⟨477, ""⟩ (some ⟨1, ""⟩), Bereich.pars "ZPO" ⟨477, ""⟩ ⟨477, ""⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨489, ""⟩ ⟨489, ""⟩ (some ⟨1, ""⟩), Bereich.p "ZPO" 512, Bereich.pars "ZPO" ⟨514, ""⟩ ⟨514, ""⟩ (some ⟨3, ""⟩), Bereich.pars "ZPO" ⟨549, ""⟩ ⟨549, ""⟩ (some ⟨2, ""⟩), Bereich.p "ZPO" 561, Bereich.pars "ZPO" ⟨562, ""⟩ ⟨562, ""⟩ (some ⟨2, ""⟩), Bereich.p "ZPO" 565, Bereich.p "ZPO" 566, Bereich.pars "ZPO" ⟨573, ""⟩ ⟨573, ""⟩ (some ⟨2, ""⟩), Bereich.p "ZPO" 575, Bereich.pars "ZPO" ⟨582, ""⟩ ⟨582, ""⟩ (some ⟨1, ""⟩)] : List Bereich).all (fun b => art17p2Abs6.bereiche.contains b) = true ∧
    art17p2Abs6.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 34 Abs 12 Satz 1 (BGBl. Nr. 628/1991): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art34Abs12Satz1_grenzen :
    art34Abs12Satz1.geltung (zpoAbs 27 2) .klageAngebracht (kt 1992 2 29) .nein = .nichtGeregelt ∧
    art34Abs12Satz1.geltung (zpoAbs 27 2) .klageAngebracht (kt 1992 3 1) .nein = .besteht ∧
    art34Abs12Satz1.folge (zpoAbs 27 2) .klageAngebracht (kt 1992 3 1) .nein = some .neueFassungAnzuwenden ∧
    art34Abs12Satz1.folge (zpoAbs 27 2) .klageAngebracht (kt 1992 2 29) .nein = none ∧
    ([(zpoAbs 27 3), (zpo 27)] : List Ziel).all (fun z => art34Abs12Satz1.geltung z .klageAngebracht (kt 1992 3 1) .nein == .nichtGeregelt) = true ∧
    art34Abs12Satz1.geltung (zpoAbs 27 2) .klageEingelangt (kt 1992 3 1) .nein = .nichtGeregelt ∧
    ([Bereich.pars "ZPO" ⟨27, ""⟩ ⟨27, ""⟩ (some ⟨2, ""⟩)] : List Bereich).all (fun b => art34Abs12Satz1.bereiche.contains b) = true ∧
    art34Abs12Satz1.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .klageAngebracht (kt 1992 3 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 34 Abs 12 Satz 2 (BGBl. Nr. 628/1991): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art34Abs12Satz2_grenzen :
    art34Abs12Satz2.geltung (zpo 50) .entscheidungAufRechtsmittel (kt 1992 2 29) .nein = .nichtGeregelt ∧
    art34Abs12Satz2.geltung (zpo 50) .entscheidungAufRechtsmittel (kt 1992 3 1) .nein = .besteht ∧
    art34Abs12Satz2.folge (zpo 50) .entscheidungAufRechtsmittel (kt 1992 3 1) .nein = some .neueFassungAnzuwenden ∧
    art34Abs12Satz2.folge (zpo 50) .entscheidungAufRechtsmittel (kt 1992 2 29) .nein = none ∧
    art34Abs12Satz2.geltung (zpo 50) .klageEingelangt (kt 1992 3 1) .nein = .nichtGeregelt ∧
    ([Bereich.p "ZPO" 50] : List Bereich).all (fun b => art34Abs12Satz2.bereiche.contains b) = true ∧
    art34Abs12Satz2.geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .entscheidungAufRechtsmittel (kt 1992 3 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 34 Abs 15 Satz 1 (BGBl. Nr. 628/1991): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art34Abs15Satz1_grenzen :
    (art34Abs15Satz1 (kt 1991 12 31)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1991 12 31) .nein = .nichtGeregelt ∧
    (art34Abs15Satz1 (kt 1991 12 31)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1992 1 1) .nein = .besteht ∧
    (art34Abs15Satz1 (kt 1991 12 31)).folge (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1992 1 1) .nein = some .befugnis ∧
    (art34Abs15Satz1 (kt 1991 12 31)).folge (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1991 12 31) .nein = none ∧
    (art34Abs15Satz1 (kt 1991 12 31)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .klageEingelangt (kt 1992 1 1) .nein = .nichtGeregelt ∧
    (art34Abs15Satz1 (kt 1991 12 31)).geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1992 1 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 34 Abs 15 Satz 2 (BGBl. Nr. 628/1991): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art34Abs15Satz2_grenzen :
    (art34Abs15Satz2 (kt 1992 3 1)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 2 29) .nein = .ausgeschlossen ∧
    (art34Abs15Satz2 (kt 1992 3 1)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 3 1) .nein = .nichtGeregelt ∧
    (art34Abs15Satz2 (kt 1992 3 1)).folge (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 3 1) .nein = none ∧
    (art34Abs15Satz2 (kt 1992 3 1)).folge (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 2 29) .nein = none ∧
    (art34Abs15Satz2 (kt 1992 3 1)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .klageEingelangt (kt 1992 3 1) .nein = .nichtGeregelt ∧
    (art34Abs15Satz2 (kt 1992 3 1)).geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .wirksamkeitGesetzt (kt 1992 3 1) .nein = .nichtGeregelt := by decide

/-- Grenzfälle zu Art 8 § 4 (BGBl. I Nr. 569/1973): Stichtag beidseitig, jede genannte Bestimmung (bei Bereichen beide Grenzen und die Nachbarn außerhalb), anderes Ereignis und fremde Bestimmung. -/
theorem u7391_art8p4Regel_grenzen :
    (art8p4Regel (kt 1974 1 1)).geltung (zpo 66) .antragGestellt (kt 1973 12 31) .ja = .besteht ∧
    (art8p4Regel (kt 1974 1 1)).geltung (zpo 66) .antragGestellt (kt 1974 1 1) .ja = .nichtGeregelt ∧
    (art8p4Regel (kt 1974 1 1)).folge (zpo 66) .antragGestellt (kt 1973 12 31) .ja = some .alsVermoegensbekenntnisAnzusehen ∧
    (art8p4Regel (kt 1974 1 1)).folge (zpo 66) .antragGestellt (kt 1974 1 1) .ja = none ∧
    (art8p4Regel (kt 1974 1 1)).geltung (zpo 66) .klageEingelangt (kt 1973 12 31) .ja = .nichtGeregelt ∧
    (art8p4Regel (kt 1974 1 1)).geltung (zpo 66) .antragGestellt (kt 1973 12 31) .nein = .nichtGeregelt ∧
    (art8p4Regel (kt 1974 1 1)).geltung (zpo 66) .antragGestellt (kt 1973 12 31) .offen = .offen ∧
    ([Bereich.p "ZPO" 66] : List Bereich).all (fun b => (art8p4Regel (kt 1974 1 1)).bereiche.contains b) = true ∧
    (art8p4Regel (kt 1974 1 1)).geltung (.par "Fremdgesetz" ⟨1, ""⟩ none) .antragGestellt (kt 1974 1 1) .ja = .nichtGeregelt := by decide

/-- Art 8 § 4: Antrag vor dem Inkrafttreten (hier angenommen: 1. 1. 1974), noch nicht entschieden: `besteht`; Antrag am Tag des Inkrafttretens oder danach: ‚nicht geregelt‘; Entscheidung vor dem Inkrafttreten: ‚nicht geregelt‘; Entscheidung am Tag des Inkrafttretens: `offen`; Entscheidung danach: `besteht`. -/
theorem armenrechtszeugnis1973_beispiele :
    armenrechtszeugnisAlsVermoegensbekenntnis1973 (kt 1974 1 1) (kt 1973 12 31) none = .besteht ∧
    armenrechtszeugnisAlsVermoegensbekenntnis1973 (kt 1974 1 1) (kt 1974 1 1) none = .nichtGeregelt ∧
    armenrechtszeugnisAlsVermoegensbekenntnis1973 (kt 1974 1 1) (kt 1973 6 1) (some (kt 1973 12 31)) = .nichtGeregelt ∧
    armenrechtszeugnisAlsVermoegensbekenntnis1973 (kt 1974 1 1) (kt 1973 6 1) (some (kt 1974 1 1)) = .offen ∧
    armenrechtszeugnisAlsVermoegensbekenntnis1973 (kt 1974 1 1) (kt 1973 6 1) (some (kt 1974 1 2)) = .besteht ∧
    nochNichtRechtskraeftigEntschieden1973 (kt 1974 1 1) none = .ja := by decide

/-- Art 17 § 2 Abs 2 Satz 2: Eine Verfügung vom 30. 4. 1983 verliert ihre Wirksamkeit am 1. 5. 1983 (nicht am 30. 4.); eine Verfügung vom 1. 5. 1983 ist nicht erfasst. -/
theorem ferialsachen1983_beispiele :
    ferialsacheVerfuegungVerliertWirksamkeit1983 (kt 1983 4 30) (kt 1983 5 1) = .besteht ∧
    ferialsacheVerfuegungVerliertWirksamkeit1983 (kt 1983 4 30) (kt 1983 4 30) = .nichtGeregelt ∧
    ferialsacheVerfuegungVerliertWirksamkeit1983 (kt 1983 5 1) (kt 1983 5 2) = .nichtGeregelt ∧
    ferialsacheVerfuegungVerliertWirksamkeit1983 (kt 1982 1 1) (kt 1990 1 1) = .besteht := by decide

/-- Art 17 § 2 Abs 3: Eine Klage vom 31. 12. 1985 ohne bedingten Zahlungsbefehl schließt die §§ 448 bis 453a aus, mit dem Antrag folgt allein nichts; eine Klage vom 1. 1. 1986 ohne den Antrag ist nicht betroffen; eine offene Voraussetzung bleibt `offen`. -/
theorem bedingterZahlungsbefehl1983_beispiele :
    art17p2Abs3.geltung (zpo 450) .klageEingelangt (kt 1985 12 31) .nein = .ausgeschlossen ∧
    art17p2Abs3.geltung (zpo 450) .klageEingelangt (kt 1985 12 31) .ja = .nichtGeregelt ∧
    art17p2Abs3.geltung (zpo 450) .klageEingelangt (kt 1986 1 1) .nein = .nichtGeregelt ∧
    art17p2Abs3.geltung (zpo 450) .klageEingelangt (kt 1985 12 31) .offen = .offen ∧
    art17p2Abs3.geltung (zpo 447) .klageEingelangt (kt 1985 12 31) .nein = .nichtGeregelt := by decide

/-- Art 34 Abs 15 Satz 1: der Kundmachungstag selbst zählt nicht (hier als Beispiel der 31. 12. 1991 angenommen), der folgende Tag ja. -/
theorem art34_abs15_beispiele :
    (art34Abs15Satz1 (kt 1991 12 31)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1991 12 31) .nein = .nichtGeregelt ∧
    (art34Abs15Satz1 (kt 1991 12 31)).geltung (.par "BGBl. Nr. 628/1991" ⟨1, ""⟩ none) .verordnungErlassenOderMassnahmeGetroffen (kt 1992 1 1) .nein = .besteht := by decide

/-- Art 17 § 2 Abs 6 ‚im übrigen‘ ist nachrangig: Für Paragraphen der ZPO, die Art. IV des Änderungsgesetzes ändert und keine Regel der Absätze 1 bis 3 nennt (§ 11, § 27 Abs. 2), gilt bei einer Klage nach dem 30. 4. 1983 Abs 6; die Paragraphen, die Abs 1 Z 7 (§ 521) und Abs 3 (§ 450) nennen, erfasst die Regel des Abs 6 gar nicht erst. Bei den Stellen des Änderungsgesetzes, die die Angabe ‚ganz‘ umfasst, wirkt der Vorrang in der Prüfung: `art17p2Abs6.geltung` liefert für ‚Art. II Z 8 bis 10‘ (genannt in Abs 1 Z 2) für sich genommen `besteht`, `art17p2Abs6Anwendung` ‚nicht geregelt‘. -/
theorem art17p2Abs6_nachrangig :
    art17p2Abs6Anwendung (zpo 11) .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6Anwendung (zpoAbs 27 2) .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6Anwendung (zpoAbs 27 2) .klageEingelangt (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs6.geltung (zpoAbs 521 2) .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs6Anwendung (zpoAbs 521 2) .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs6Anwendung (zpoAbs 28 1) .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs6Anwendung (zpoAbs 450 1) .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6Anwendung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs6Anwendung (.stelle "BGBl. Nr. 135/1983" "Art. VI Z 1") .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6Anwendung (.par "EO" ⟨1, ""⟩ none) .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Jede Vorrangregel in `art17p2VorrangRegeln`, die eine Stelle des Änderungsgesetzes nennt, wirkt für diese Stelle: Abs 6 allein ‚besteht‘, mit dem Vorrang ‚nicht geregelt‘ (Abs 1 Z 2 bis 8 und 10, Abs 2 Satz 1). Die Regeln Abs 1 Z 4 und Z 9 und Abs 3 und 4 nennen nur Paragraphen der ZPO, die `art17p2Abs6` ohnehin nicht erfasst: ihre Aufnahme in die Liste ändert keine Antwort. -/
theorem art17p2_vorrang_je_stelle_beispiele :
    art17p2Abs6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6Anwendung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 8 bis 10") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. X Z 3") .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6Anwendung (.stelle "BGBl. Nr. 135/1983" "Art. X Z 3") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. V Z 8, 9 und 11") .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6Anwendung (.stelle "BGBl. Nr. 135/1983" "Art. V Z 8, 9 und 11") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a") .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6Anwendung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 13 und 54 lit. a") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. V Z 22") .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6Anwendung (.stelle "BGBl. Nr. 135/1983" "Art. V Z 22") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. V Z 5 und 6") .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6Anwendung (.stelle "BGBl. Nr. 135/1983" "Art. V Z 5 und 6") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. III Z 4") .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6Anwendung (.stelle "BGBl. Nr. 135/1983" "Art. III Z 4") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs6.geltung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b") .klageEingelangt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs6Anwendung (.stelle "BGBl. Nr. 135/1983" "Art. II Z 51 bis 53 und 54 lit. b") .klageEingelangt (kt 1983 5 1) .nein = .nichtGeregelt := by decide

/-- Die Paragraphen der ZPO, die die Änderungsgesetze von 1983, 1986 und 1991 ändern, sind als Anfrage erreichbar (Zuordnung nach dem Text des Änderungsgesetzes): § 64 Abs. 1 und 3 (Art. IV Z 13, Antrag gestellt nach dem 30. 4. 1983), § 377 Abs. 1 (Art. IV Z 64 lit. a, Vorgang nach dem 30. 4. 1983), nicht aber § 377 Abs. 2 (lit. b); § 517, § 518 Abs. 3 und § 521 Abs. 2 (Art. II Z 5 bis 7 der Zivilverfahrens-Novelle 1986, Fristbeginn nach dem 28. 2. 1986); § 27 Abs. 2 (Art. XXXI Z 1, Klage nach dem 29. 2. 1992) und § 50 (Z 2, Entscheidung nach dem 29. 2. 1992). -/
theorem uebergang_zpo_anfragen_beispiele :
    art17p2Abs1Z3.geltung (zpoAbs 64 3) .antragGestellt (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z3.geltung (zpoAbs 64 2) .antragGestellt (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art17p2Abs1Z3.geltung (zpoAbs 64 3) .antragGestellt (kt 1983 4 30) .nein = .nichtGeregelt ∧
    art17p2Abs1Z2.geltung (zpoAbs 377 1) .vorgangVorzunehmen (kt 1983 5 1) .nein = .besteht ∧
    art17p2Abs1Z2.geltung (zpoAbs 377 2) .vorgangVorzunehmen (kt 1983 5 1) .nein = .nichtGeregelt ∧
    art8p2Z2.geltung (zpo 517) .fristBeginntZuLaufen (kt 1986 3 1) .nein = .besteht ∧
    art8p2Z2.geltung (zpoAbs 518 3) .fristBeginntZuLaufen (kt 1986 3 1) .nein = .besteht ∧
    art8p2Z2.geltung (zpoAbs 521 2) .fristBeginntZuLaufen (kt 1986 3 1) .nein = .besteht ∧
    art8p2Z2.geltung (zpoAbs 521 2) .fristBeginntZuLaufen (kt 1986 2 28) .nein = .nichtGeregelt ∧
    art8p2Z2.geltung (zpoAbs 521 1) .fristBeginntZuLaufen (kt 1986 3 1) .nein = .nichtGeregelt ∧
    art34Abs12Satz1.geltung (zpoAbs 27 2) .klageAngebracht (kt 1992 3 1) .nein = .besteht ∧
    art34Abs12Satz1.geltung (zpoAbs 27 2) .klageAngebracht (kt 1992 2 29) .nein = .nichtGeregelt ∧
    art34Abs12Satz2.geltung (zpoAbs 50 2) .entscheidungAufRechtsmittel (kt 1992 3 1) .nein = .besteht ∧
    art34Abs12Satz2.geltung (zpo 49) .entscheidungAufRechtsmittel (kt 1992 3 1) .nein = .nichtGeregelt := by decide

/-- Alle Stichtage der Regeln dieses Moduls sind gültige Kalendertage (5 verschiedene). -/
theorem u7391_stichtage_gueltig :
    (Datum.gueltig ⟨1983, 4, 30⟩ = true) ∧
    (Datum.gueltig ⟨1983, 5, 1⟩ = true) ∧
    (Datum.gueltig ⟨1986, 1, 1⟩ = true) ∧
    (Datum.gueltig ⟨1986, 2, 28⟩ = true) ∧
    (Datum.gueltig ⟨1992, 2, 29⟩ = true) := by decide

end AustrianLawLean.ZPO.Uebergang1973Bis1991
