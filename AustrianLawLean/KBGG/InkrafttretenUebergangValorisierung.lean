import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KBGG.AuszahlungLeistungen

/-!
# Verweisungen, Vollzug, Inkrafttreten, Übergangsrecht und Aussetzung der Anpassung (§§ 47 bis 51 KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, KBGG (Gesetzesnummer `20001474`): § 47 (`NOR40021498`), § 48 (`NOR40182304`), § 49 (`NOR40226652`), § 50 (`NOR40279733`), § 51 (`NOR40280964`).

Zitate:
* **§ 47 KBGG:**
  * § 47: „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese, soweit nicht ausdrücklich anderes bestimmt ist, in der jeweils geltenden Fassung anzuwenden.“
* **§ 48 KBGG:**
  * § 48 Satz 1: „Mit der Vollziehung dieses Bundesgesetzes sind betraut“
  * § 48 Z 1: „hinsichtlich des § 37 Abs. 1 und 2 der Bundesminister für Finanzen,“
  * § 48 Z 2: „hinsichtlich der übrigen Bestimmungen die Bundesministerin für Familien und Jugend.“
* **§ 49 KBGG:**
  * § 49 Abs 1: „Dieses Bundesgesetz tritt – mit Ausnahme der §§ 24 Abs. 4 und 38 Abs. 3 – am 1. Jänner 2002 in Kraft und ist für Geburten nach dem 31. Dezember 2001 anzuwenden.“
  * § 49 Abs 2: „Auf Geburten zwischen dem 1. Jänner 2002 und 30. Juli 2002 ist § 3 Abs. 2 mit der Maßgabe anzuwenden, dass vom Nachweis der Untersuchungen während der Schwangerschaft abgesehen wird.“
  * § 49 Abs 3: „§ 24 Abs. 4 tritt mit dem der Kundmachung dieses Gesetzes folgenden Tag in Kraft.“
  * § 49 Abs 4: „§ 38 Abs. 3 tritt mit 1. September 2001 in Kraft.“
  * § 49 Abs 5: „§ 2 Abs. 6, § 3a, § 7 Abs. 2 und 3, § 9 Abs. 3, § 33 Abs. 3 und § 36 Abs. 2 Z 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2003 treten mit 1. Jänner 2004 in Kraft.“
  * § 49 Abs 6: „Auf Geburten bis 31. Oktober 2003 ist § 3a Abs. 2 nicht anzuwenden.“
  * § 49 Abs 7: „Die §§ 7 Abs. 3, 8 Abs. 2, 9 Abs. 1 Z 4, 9 Abs. 2, 9 Abs. 4, 31 Abs. 2 erster Satz und 33 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 122/2003 treten mit 1. Jänner 2004 in Kraft.“
  * § 49 Abs 8: „§ 20 in der Fassung des Bundesgesetzes BGBl. I Nr. 34/2004 tritt am 1. Jänner 2002 in Kraft und ist für Geburten nach dem 31. Dezember 2001 anzuwenden.“
  * § 49 Abs 9: „Die §§ 2 Abs. 1 Z 2 bis 5, 2 Abs. 2 bis 5, 5 Abs. 6, 6 und 8 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2005, treten mit 1. Jänner 2006, nach Maßgabe der Übergangsbestimmungen des Niederlassungs- und Aufenthaltsgesetzes (NAG), BGBl. I Nr. 100/2005, sowie des Asylgesetzes 2005 (AsylG 2005), BGBl. I Nr. 100, in Kraft.“
  * § 49 Abs 10 Satz 1: „§ 3a Abs. 2 und 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 97/2006 tritt mit 1. Jänner 2007 in Kraft und ist auf Geburten nach dem 31. Dezember 2006 anzuwenden.“
  * § 49 Abs 10 Satz 2: „§ 33 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 97/2006 tritt mit 1. Juli 2006 in Kraft.“
  * § 49 Abs 11: „§ 2 Abs. 1 Z 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 168/2006 tritt mit 1. Juli 2006 in Kraft.“
  * § 49 Abs 12: „Abweichend von § 4 Abs. 2 können Anträge auf rückwirkende Gewährung des Kinderbetreuungsgeldes in den Fällen des § 2 Abs. 1 Z 5 für Kinder, die nach Ablauf des 31. Dezember 2005 und vor dem 1. Jänner 2007 geboren werden, längstens bis 1. Juli 2007 wirksam gestellt werden.“
  * § 49 Abs 13: „§§ 2 Abs. 1 Z 1 und 3, 2 Abs. 5, 3a Abs. 1 bis 3, 5 Abs. 5, 5a, 5b, 6 Abs. 3, 7 Abs. 3 und 4, 9 Abs. 2 bis 4, 12, 19 Abs. 2, 24 Abs. 1, 26a, 31 Abs. 4, 36 Abs. 2 Z 5, 42, 43 und 45 in der Fassung des Bundesgesetzes BGBl. I Nr. 76/2007 treten mit 1. Jänner 2008 in Kraft.“
  * § 49 Abs 14 Satz 1: „§§ 8 Abs. 1 Z 1, 8a und 31 Abs. 7 treten mit 1. Jänner 2008 in Kraft und sind auf Bezugszeiträume nach dem Jahr 2007 anzuwenden.“
  * § 49 Abs 14 Satz 2: „§ 3 Abs. 2 und 7 Abs. 2 treten mit 1. Jänner 2008 in Kraft und sind auf Geburten nach dem 31. Dezember 2007 anzuwenden.“
  * § 49 Abs 15 Satz 1: „Mit Ablauf des 31. Dezember 2007 tritt die Verordnung des Bundesministers für soziale Sicherheit und Generationen, mit der die Kriterien für Härtefälle nach dem Kinderbetreuungsgeldgesetz festgelegt werden (KBGG-Härtefälle-Verordnung), BGBl. II Nr. 405/2001 idF BGBl. II Nr. 91/2004, außer Kraft.“
  * § 49 Abs 15 Satz 2: „Auf Anspruchsüberprüfungen der Kalenderjahre 2002 bis 2007 ist sie jedoch weiter anzuwenden.“
  * § 49 Abs 16 Satz 1: „Für Geburten vor 2008 kann trotz bereits erfolgter Antragstellung und Bezug des Kinderbetreuungsgeldes ab 1. Jänner 2008 einmalig auf das Kinderbetreuungsgeld als Kurzleistung (§ 5a oder § 5b) umgestiegen werden.“
  * § 49 Abs 16 Satz 2: „Hiezu ist eine gesonderte Antragstellung spätestens bis 30. Juni 2008 nötig.“
  * § 49 Abs 16 Satz 3: „§ 26a zweiter und dritter Satz sowie § 4 Abs. 2 gelten sinngemäß.“
  * § 49 Abs 17: „Das Recht, die Abgabe gemäß Abschnitt 4 festzusetzen, verjährt für die Jahre 2002 und 2003 frühestens Ende 2008.“
  * § 49 Abs 18: „§ 19 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 76/2007 und § 21 in der Fassung des Bundesgesetzes BGBl. I Nr. 24/2009 treten mit 1. Jänner 2002 in Kraft und sind auf Geburten nach dem 31. Dezember 2001 anzuwenden.“
  * § 49 Abs 19: „Die §§ 2 Abs. 1 Z 3, 2 Abs. 6, 3a Abs. 1 erster Satz, 3a Abs. 2, 5 Abs. 2 und 4, 5a Abs. 3, 5b Abs. 3, 8 samt Überschrift, 8a, 8b samt Überschrift, 31 Abs. 2, 31 Abs. 4 Z 2 und 3, 31 Abs. 5 und 7, 32 Abs. 2 und 37 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 116/2009 treten mit 1. Jänner 2010 in Kraft.“
  * § 49 Abs 20: „Die §§ 36 Abs. 2 Z 1, 4 bis 6 und 38 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 116/2009 treten mit 1. Jänner 2010 in Kraft und sind für Zeiträume ab 1. Oktober 2009 anzuwenden.“
  * § 49 Abs 21: „Abschnitt 3 samt Überschrift und § 31 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 116/2009 treten mit 1. Jänner 2010 in Kraft und sind auf Geburten nach dem 31. Dezember 2009 anzuwenden.“
  * § 49 Abs 22: „§ 1, die Überschrift des Abschnitts 2, §§ 3a Abs. 3, §§ 5 Abs. 4a und b, 5c, 7 Abs. 3 und 4, Abschnitt 5 samt Überschrift, die Überschrift des Abschnitts 5a, §§ 25 und 25a, § 26a und 33 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 116/2009 treten mit 1. Jänner 2010 in Kraft und sind auf Geburten nach dem 30. September 2009 anzuwenden, sofern 2009 kein Antrag auf Kinderbetreuungsgeld für Zeiträume nach dem 30. September 2009 und vor dem 1. Jänner 2010 gestellt worden ist; wird 2010 rückwirkend Kinderbetreuungsgeld für Zeiträume zwischen 1. Oktober 2009 und 31. Dezember 2009 beantragt, so besteht kein Anspruch auf Auszahlung von Kinderbetreuungsgeld für diese Zeiträume.“
  * § 49 Abs 23 Satz 1: „Die §§ 1, 8 Abs. 2, 8a, Abschnitt 3 und 4, §§ 24 und 25 jeweils in der Fassung BGBl. I Nr. 24/2009 treten mit Ablauf des 31. Dezember 2009 außer Kraft, sind jedoch auf Geburten bis 31. Dezember 2009 weiter anzuwenden.“
  * § 49 Abs 23 Satz 2: „Letzteres gilt nur, sofern kein Anwendungsfall des Abs. 22 vorliegt.“
  * § 49 Abs 23 Satz 3: „Abgaben im Sinne des § 18 in der Fassung vor dem Bundesgesetz BGBl. I Nr. 116/2009, für die der Abgabenanspruch gemäß § 21 in der Fassung vor dem Bundesgesetz BGBl. I Nr. 116/2009 mit Ablauf des Kalenderjahres 2015 oder 2016 entstanden ist, sind nicht festzusetzen; im Fall der bereits erfolgten Festsetzung ist von Amts wegen der Festsetzungsbescheid aufzuheben und der festgesetzte Betrag zurückzuzahlen.“
  * § 49 Abs 24: „§ 6 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 116/2009 tritt mit 1. Jänner 2010 in Kraft und ist auf Geburten nach dem 30. September 2009 anzuwenden.“
* **§ 50 KBGG:**
  * § 50 Abs 1: „§§ 24a Abs. 1, 25 Abs. 2 und 3, 31 Abs. 4, 32 Abs. 1 und 3, 36 Abs. 2, 37 Abs. 1, 38 Abs. 2 und 3, 42 und 43 samt Überschriften sowie 45 in der Fassung des Bundesgesetzes BGBl. I Nr. 139/2011 treten mit 1. Jänner 2012 in Kraft.“
  * § 50 Abs 2: „§§ 8 Abs. 1 Z 2, 8b Abs. 1 Z 1 und 2, 24 Abs 1 Z 2 und Abs. 2 sowie 24a Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 139/2011 treten mit 1. Jänner 2012 in Kraft und sind für Geburten nach dem 31. Dezember 2011 anzuwenden.“
  * § 50 Abs 3: „§§ 8 Abs. 1 Z 1, 9 Abs. 3 und 24 Abs. 1 Z 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 139/2011 treten mit 1. Jänner 2012 in Kraft und sind auf Bezugszeiträume ab 1. Jänner 2012 anzuwenden.“
  * § 50 Abs 4: „§ 40 samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 11/2011 tritt mit Ablauf des 31. Dezember 2011 außer Kraft, ist jedoch für Geburten bis 31. Dezember 2009 weiter anzuwenden.“
  * § 50 Abs 5: „§ 48 samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 139/2011 tritt mit 1. Jänner 2012 in Kraft, ist jedoch in der Fassung des Bundesgesetzes BGBl. I Nr. 11/2011 für Geburten bis 31. Dezember 2009 weiter anzuwenden.“
  * § 50 Abs 6: „§ 8 Abs. 1 Z 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 117/2013 tritt mit 1. Jänner 2010 in Kraft und ist auf Bezugszeiträume ab 1. Jänner 2010 anzuwenden.“
  * § 50 Abs 7: „§§ 9 Abs. 3 und 24 Abs. 1 Z 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 117/2013 treten mit 1. Jänner 2014 in Kraft und sind auf Bezugszeiträume ab 1. Jänner 2014 anzuwenden.“
  * § 50 Abs 8: „§§ 24d Abs. 2, 26a und 36 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 117/2013 treten mit 1. Jänner 2014 in Kraft und sind auf erstmalige Antragstellungen ab 1. Jänner 2014 anzuwenden.“
  * § 50 Abs 9: „§ 31 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 117/2013 tritt mit 1. Jänner 2013 in Kraft.“
  * § 50 Abs 10: „§ 7 Abs. 1, § 35 Abs. 3a und § 35 Abs. 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 197/2013 treten mit 1. November 2013 in Kraft.“
  * § 50 Abs 11: „§ 2 Abs. 1 Z 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 35/2014 tritt mit 1. Jänner 2014 in Kraft.“
  * § 50 Abs 12: „§ 33 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 35/2014 tritt mit 31. März 2012 in Kraft.“
  * § 50 Abs 13: „§ 9 Abs. 3 und § 24 Abs. 1 Z 3 in der Fassung BGBl. I Nr. 53/2016 treten mit 1. Jänner 2017 in Kraft und gelten für Bezugszeiträume ab 1. Jänner 2017.“
  * § 50 Abs 14: „§ 1, die Überschrift des Abschnittes 2, § 2 Abs. 5, § 2 Abs. 7 und 9, § 3, § 3a, § 4 Abs. 2, § 4a, § 5, § 5a bis § 5d, § 7 Abs. 2 und 3, § 8 Abs. 1, § 8b Abs. 1, § 9 Abs. 2 und 4, § 14, § 24 Abs. 1 Z 2, § 24 Abs. 2, § 24a Abs. 3 und 4, § 24b bis 24d, § 26 Abs. 2, § 26a, § 27 Abs. 2, § 36 Abs. 1 Z 3, § 36 Abs. 2 und 3, § 42, § 43 Abs. 1 in der Fassung BGBl. I Nr. 53/2016 treten mit 1. März 2017 in Kraft und gelten für Geburten nach dem 28. Februar 2017.“
  * § 50 Abs 15: „§ 2 Abs. 1 Z 5 lit. c, § 6, § 7 Abs. 1, § 24 Abs. 3, § 25a, § 27 Abs. 4, § 31 Abs. 1 bis 4, § 32 Abs. 3 und 4, § 35 Abs. 3 und 3a, § 35 Abs. 7 und 8, die Überschrift des Abschnittes 10, § 37 Abs. 1, § 38 Abs. 2, § 43 Abs. 2, § 48 Z 2 in der Fassung BGBl. I Nr. 53/2016 treten mit 1. März 2017 in Kraft.“
  * § 50 Abs 16: „§ 24e in der Fassung BGBl. I Nr. 53/2016 tritt mit 1. März 2017 in Kraft und ist hinsichtlich des § 2 Abs. 6 und 8 für Bezugszeiträume ab 1. Jänner 2017 und hinsichtlich des § 1, § 2 Abs. 7 und 9, § 4, § 4a, § 5b, § 26 Abs. 2, § 26a, § 27 Abs. 2, § 36 Abs. 1 Z 3, § 36 Abs. 2 und 3, § 42 und § 43 Abs. 1 für Geburten nach dem 28. Februar 2017 anzuwenden.“
  * § 50 Abs 17: „§ 24d Abs. 1 in der Fassung BGBl. I Nr. 35/2014 tritt mit 1. März 2017 außer Kraft, ist jedoch hinsichtlich des § 1, § 2 Abs. 2, 3 und 5, § 4, § 5 Abs. 3, 4, 5 und 6, § 26 Abs. 2, § 26a, § 27 Abs. 2, § 36 Abs. 1 Z 3, § 36 Abs. 2, § 42 und § 43 Abs. 1 jeweils in der Fassung BGBl. I Nr. 35/2014 für Geburten bis 28. Februar 2017 weiterhin anzuwenden.“
  * § 50 Abs 18: „§ 7 Abs. 4 und § 24d Abs. 2 in der Fassung BGBl. I Nr. 35/2014 treten mit 1. März 2017 außer Kraft, sind jedoch für Geburten bis 28. Februar 2017 weiterhin anzuwenden.“
  * § 50 Abs 19: „§ 2 Abs. 6 und 8 in der Fassung BGBl. I Nr. 53/2016 tritt mit 1. Jänner 2017 in Kraft und gilt für Bezugszeiträume ab 1. Jänner 2017.“
  * § 50 Abs 20: „§ 38 Abs. 3 zweiter Satz in der Fassung BGBl. I Nr. 35/2014 tritt mit 1. Jänner 2017 außer Kraft.“
  * § 50 Abs 21: „§ 25 Abs. 2, § 36 samt Überschrift, § 37 sowie die §§ 37a und 37b samt Überschriften in der Fassung des Materien-Datenschutz-Anpassungsgesetzes 2018, BGBl. I Nr. 32/2018, treten mit 25. Mai 2018 in Kraft.“
  * § 50 Abs 22: „Die §§ 25 Abs. 2 bis 4, 28 Abs. 1 Z 3, 31 Abs. 2, 35 Abs. 1 Z 3 und Abs. 3, 3a, 4, 5, 8 und 9, 36 Abs. 3, 37 Abs. 2 bis 4, 37a Abs. 2 bis 4, 37b, 38 Abs. 1 bis 3 sowie 39 in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2018 treten mit 1. Jänner 2020 in Kraft.“
  * § 50 Abs 23: „§ 2 Abs. 1 und 6, § 2a und § 32 in der Fassung des Bundesgesetzes BGBl. I Nr. 24/2019 treten mit 1. Juli 2018 in Kraft.“
  * § 50 Abs 24 Satz 1: „Für Geburten von 1. Jänner 2012 bis 28. Februar 2017 kann der Nachweis der Abgrenzung der Einkünfte nach § 8 Abs. 1 Z 2 des Elternteils, der das pauschale Kinderbetreuungsgeld, das Kinderbetreuungsgeld als Ersatz des Erwerbseinkommens und die Beihilfe zum pauschalen Kinderbetreuungsgeld bezogen hat, bis zum 31. Dezember 2025 erbracht werden.“
  * § 50 Abs 24 Satz 2: „Die Krankenversicherungsträger haben in den genannten Fällen, sofern sie im laufenden Prüfverfahren aufgrund der Jahreseinkünfte eine Überschreitung des Grenzbetrages feststellen und andere maßgebliche Einkünfte nach § 8 Abs. 1 Z 2 enthalten sind, den Elternteil individuell auf die Möglichkeit zur Vorlage des Abgrenzungsnachweises hinzuweisen.“
  * § 50 Abs 24 Satz 3: „Der Elternteil hat den Nachweis binnen zwei Monaten vorzulegen, eine spätere Vorlage ist in diesem Fall nicht mehr möglich.“
  * § 50 Abs 24 Satz 4: „Dies gilt sinngemäß auch für Personen im Sinne der §§ 12 und 13.“
  * § 50 Abs 25: „§ 24 Abs. 1 Z 3 in der Fassung der Z 2 und § 9 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 75/2019 treten mit 1. Jänner 2020 in Kraft.“
  * § 50 Abs 26: „Für Geburten ab dem 1. Jänner 2021 bis 31. Dezember 2021 ist § 24a Abs. 3 COVID-19 bedingt ausnahmsweise mit der Maßgabe anzuwenden, dass die maßgeblichen Einkünfte aus dem zum Zeitpunkt der Antragstellung geltenden Einkommensteuerbescheid für das Kalenderjahr 2019 heranzuziehen sind, wenn sich dadurch für den Elternteil ein höherer Tagsatz ergibt.“
  * § 50 Abs 27: „§ 9 Abs. 3 und § 24 Abs. 1 Z 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 221/2021 treten mit 1. Jänner 2022 in Kraft.“
  * § 50 Abs 28 Satz 1: „§ 31 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 61/2022 tritt mit 1. Mai 2022 in Kraft.“
  * § 50 Abs 30: „§ 2 Abs. 1 Z 5 lit. c und d sowie § 50 Abs. 29 und 30 in der Fassung BGBl. I Nr. 154/2022 treten rückwirkend mit 12. März 2022 in Kraft und mit dem Tag der Beendigung des Aufenthaltsrechtes nach § 4 Vertriebenen-VO, spätestens jedoch mit 30. Juni 2026, außer Kraft.“
  * § 50 Abs 31: „§ 3 Abs. 1a, § 24a Abs. 2a und § 24d Abs. 1 in der Fassung BGBl. I Nr. 174/2022 treten mit dem der Kundmachung dieses Bundesgesetzes folgenden Tag in Kraft; die Anpassung hat erstmals für Bezugszeiträume ab 1. Jänner 2023 zu erfolgen.“
  * § 50 Abs 32: „§ 2 Abs. 7 bis 8 und § 24e in der Fassung BGBl. I Nr. 174/2022 treten mit 1. Jänner 2023 in Kraft und sind für Geburten nach dem 31. Dezember 2022 anzuwenden.“
  * § 50 Abs 33: „§ 2 Abs. 7 und § 24e in der Fassung BGBl. I Nr. 61/2022 treten mit 31. Dezember 2022 außer Kraft und sind für Geburten bis 31. Dezember 2022 weiter anzuwenden.“
  * § 50 Abs 34: „§ 33 Abs. 6 in der Fassung BGBl. I Nr. 174/2022 tritt mit 1. November 2022 in Kraft.“
  * § 50 Abs 35: „§ 2 Abs. 1 Z 3 und § 8b Abs. 2 in der Fassung BGBl. I Nr. 174/2022 treten mit 1. Jänner 2023 in Kraft und sind für Bezugszeiträume ab 1. Jänner 2023 anzuwenden.“
  * § 50 Abs 36: „§ 9 Abs. 3, § 12 und § 24 Abs. 1 Z 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 225/2022 treten mit 1. Jänner 2023 in Kraft.“
  * § 50 Abs 37 Satz 1: „§ 3 Abs. 4, § 3a Abs. 2, die Überschrift zu § 7, § 7a samt Überschrift, § 24a Abs. 4, die Überschrift zu § 24c, die Überschrift zu § 35, § 35 Abs. 6, 7, 8 und 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2023 sowie § 7 Abs. 1 in der Fassung des Art. 4 Z 2 und § 24e in der Fassung des Art. 4 Z 8 des genannten Bundesgesetzes treten mit 1. Jänner 2024 in Kraft und sind auch auf alle Personen anzuwenden, die sich mit Stichtag 1. Jänner 2024 im Mutter-Kind-Pass-Untersuchungsprogramm befinden.“
  * § 50 Abs 37 Satz 2: „Mutter-Kind-Pässe behalten ihre Gültigkeit und gelten als Eltern-Kind-Pässe weiter.“
  * § 50 Abs 38 Satz 1: „§ 7 Abs. 4, § 24c Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2023 sowie § 7 Abs. 1 in der Fassung des Art. 4 Z 3 und § 24e in der Fassung des Art. 4 Z 9 des genannten Bundesgesetzes treten mit 1. Oktober 2026 in Kraft und sind auf die nach dem 30. September 2026 ärztlich bestätigten Schwangerschaften und die daraus hervorgehenden Kinder sowie auf alle Geburten ab 1. März 2027 anzuwenden.“
  * § 50 Abs 38 Satz 2: „§ 7a samt Überschrift und Abschnitt 9 treten mit 1. Oktober 2026 außer Kraft.“
  * § 50 Abs 39: „§ 2 Abs. 1 Z 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 115/2023 tritt mit 1. Februar 2023 in Kraft.“
  * § 50 Abs 40: „§ 2 Abs. 6 und 9, § 5b, § 24c Abs. 2, § 24d Abs. 3 sowie § 31 Abs. 3a in der Fassung des Bundesgesetzes BGBl. I Nr. 115/2023 treten mit 1. November 2023 in Kraft und sind auf Geburten nach dem 31. Oktober 2023 anzuwenden.“
  * § 50 Abs 41: „§ 9 Abs. 3 und § 24 Abs. 1 Z 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 183/2023 treten mit 1. Jänner 2024 in Kraft.“
  * § 50 Abs 42: „§ 50 Abs. 30 in der Fassung des Bundesgesetzes BGBl. I Nr. 183/2023 tritt mit dem der Kundmachung des genannten Bundesgesetzes folgenden Tag in Kraft.“
  * § 50 Abs 43: „§ 6 Abs. 1 und § 24a Abs. 1a in der Fassung des Bundesgesetzes BGBl. I Nr. 64/2024 treten rückwirkend mit 1. September 2022 in Kraft.“
  * § 50 Abs 44: „§ 9 Abs. 3 und § 24 Abs. 1 Z 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 11/2025 treten mit 1. Jänner 2025 in Kraft.“
  * § 50 Abs 45: „§ 50 Abs. 30 in der Fassung des Bundesgesetzes BGBl. I Nr. 11/2025 tritt mit 4. März 2025 in Kraft.“
  * § 50 Abs 46 Satz 1: „§ 3 Abs. 1, § 24a Abs. 2 sowie § 24d Abs. 1 in der Fassung des Budgetbegleitgesetzes 2025, BGBl. I Nr. 25/2025, treten mit dem auf die Kundmachung folgenden Tag in Kraft und sind für Bezugszeiträume ab 1. Jänner 2025 anzuwenden.“
  * § 50 Abs 46 Satz 2: „§ 50 Abs. 47 in der Fassung des genannten Bundesgesetzes tritt mit dem auf die Kundmachung folgenden Tag in Kraft.“
  * § 50 Abs 47: „§ 3 Abs. 1a, § 24a Abs. 2a, § 24d Abs. 1 zweiter bis vierter Satz sowie § 33 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 11/2025 kommen für die Kalenderjahre 2026 und 2027 nicht zur Anwendung.“
  * § 50 Abs 48 Satz 1: „§ 2 Abs. 1 Z 5 lit. d, § 6 Abs. 2 und § 50 Abs. 30 in der Fassung des Bundesgesetzes BGBl. I Nr. 64/2025 treten mit 1. November 2025 in Kraft.“
  * § 50 Abs 48 Satz 2: „§ 2 Abs. 1 Z 5 lit. d ist auf Bezugszeiträume ab dem 1. November 2025 anzuwenden.“
  * § 50 Abs 49: „§ 50 Abs. 38 in der Fassung des Bundesgesetzes BGBl. I Nr. 115/2025 tritt mit 1. Jänner 2026 in Kraft.“
  * § 50 Abs 50: „Die Absatzbezeichnung des Abs. 38 in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, tritt rückwirkend mit 1. Jänner 2026 in Kraft.“
* **§ 51 KBGG:**
  * § 51 Abs 1: „§ 3 Abs. 1a, § 24a Abs. 2a und § 33 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 174/2022 sowie § 24d Abs. 1 zweiter bis vierter Satz in der Fassung des Budgetbegleitgesetzes 2025, BGBl. I Nr. 25/2025, kommen für die Kalenderjahre 2026 bis 2028 nicht zur Anwendung.“
  * § 51 Abs 2: „§ 51 Abs. 1 in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, tritt mit dem auf die Kundmachung folgenden Tag in Kraft.“
  * § 51 Abs 3: „Personen, denen aufgrund der Vertriebenen-Verordnung ein vorübergehendes Aufenthaltsrecht zukommt, haben während ihres Aufenthaltes im Bundesgebiet im Sinne der Vertriebenen-Verordnung den Mittelpunkt ihrer Lebensinteressen nach § 2 Abs. 1 Z 4 im Bundesgebiet.“
  * § 51 Abs 4: „§ 2 Abs. 1 Z 5 lit. c in der Fassung des Bundesgesetzes BGBl. I Nr. 84/2026 tritt mit 12. Juni 2026 in Kraft.“
  * § 51 Abs 5: „§ 2 Abs. 1 Z 5 lit. d sowie § 51 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 84/2026 treten mit 1. Juli 2026 in Kraft und mit dem Tag der Beendigung des Aufenthaltsrechtes nach § 4 VertriebenenVO außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 47 und § 48 (je 0 Treffer), § 49 (3 Treffer), § 50 (3 Treffer), § 51 (0 Treffer); 0 Treffer heißt nur, dass unter der Norm nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. Alle sechs Rechtssätze sind gelesen und eingeordnet:
* § 49, OGH **RS0124614** (`ECLI:AT:OGH0002:2009:RS0124614`, 10ObS35/09h; 10ObS19/10g; 10ObS21/17m; 10ObS22/19m; 10ObS35/19y; 10ObS25/19b; 10ObS20/19t; 10ObS15/19g; 10ObS119/21d; 2021-10-19): »Nach § 49 Abs 13 KBGG tritt § 2 Abs 1 Z 1 KBGG in der Fassung BGBl I 2007/76 mit 1.1.2008 in Kraft. Die Anspruchsberechtigung auf Kinderbetreuungsgeld ist nach der Konzeption der §§ 2 - 5 KBGG, die auf die laufende Erfüllung der gesetzlichen Voraussetzungen (also nicht nur zu einem bestimmten Stichtag) abstellen, wie ein Dauerrechtsverhältnis zu behandeln. Mangels anders lautender Übergangsbestimmungen ist für die Anspruchsberechtigung zwischen dem Zeitraum bis 31.12.2007 einerseits und dem Zeitraum ab 1.1.2008 andererseits zu differenzieren.« Einordnung: Die Anspruchsberechtigung ist ein Dauerrechtsverhältnis; mangels anderer Übergangsbestimmungen ist zwischen dem Zeitraum vor und nach dem Inkrafttreten zu unterscheiden. Im Modell die Bezugsregeln (Stichtag je Bezugszeitraum, giltFuerBezug).
* § 49, OGH **RS0126139** (`ECLI:AT:OGH0002:2010:RS0126139`, 10ObS106/10a; 2010-07-27): »Der Umstieg auf Kinderbetreuungsgeld als Kurzleistung (§ 5a oder 5b KBGG) entfaltet für Geburten vor 2008 trotz bereits erfolgter Antragstellung und Bezug des Kinderbetreuungsgeldes seine Wirkung gemäß § 49 Abs 16 KBGG erst mit 1. 1. 2008. Der Umstieg soll weder eine Bezugsverlängerung noch eine Nachzahlung für Zeiträume vor 2008 bewirken.« Einordnung: Der Umstieg wirkt erst ab 1. Jänner 2008 und bringt weder Verlängerung noch Nachzahlung für Zeiträume vor 2008; im Modell die Funktion umstiegMoeglich (nur Zulässigkeit, nicht die Wirkung).
* § 49, OGH **RS0125802** (`ECLI:AT:OGH0002:2010:RS0125802`, 10ObS19/10g; 2010-03-23): »§ 49 Abs 9 KBGG idF BGBl I 2005/100 ist dahingehend auszulegen, dass § 2 Abs 1 Z 5 KBGG idF des Fremdenpraxispakets 2005 (BGBl I 2005/100) für Personen, denen gegenüber gemäß § 75 AsylG 2005 das Asylverfahren noch nach dem Asylgesetz 1997 abgeführt wird, auch für Zeiträume ab 1. 1. 2006 nicht anzuwenden ist (mit Hinweis auf VwGH 15. 1. 2008; Zl 2007/15/0170 zur inhaltsgleichen Bestimmung des § 55 FLAG idF BGBl I 2005/100).« Einordnung: Betrifft § 49 Abs 9 (Fremdenpraxispaket 2005, § 2 Abs 1 Z 5 bei Asylverfahren nach dem Asylgesetz 1997); nicht modelliert, der Absatz ist eine vergangene Übergangsregel (nur zitiert).
* § 50, OGH **RS0106394** (`ECLI:AT:OGH0002:1996:RS0106394`, 10ObS2189/96a; 10ObS2349/96f; 10ObS2396/96t; 10ObS2425/96g; 10ObS2474/96p; 10ObS87/97k; 10ObS43/01y; 10ObS242/01p; 10ObS150/01h; 10ObS211/01d; 10ObS51/02a; 10ObS43/02z; 10ObS307/02a; 10ObS251/03i; 10ObS150/04p; 10ObS210/03k; 10ObS188/04a; 10ObS138/09f; 10ObS57/14a; 10ObS76/20d; 10ObS119/21d; 10ObS124/21i; 10ObS9/22d; 10ObS22/22s; 10ObS186/21g; 10ObS75/22k; 10ObS55/23w; 10ObS60/24g; 10ObS24/25i; 10ObS75/25i; 10ObS94/26k; 2026-10-20): »Dem Grundsatz der sukzessiven Kompetenz entsprechend haben die Arbeitsgerichte und Sozialgerichte nicht die Aufgabe, die von den Trägern der Sozialversicherung erlassenen, von den Versicherten bekämpften Bescheide zu überprüfen; sie haben vielmehr über die mit einer Klage vom Versicherten geltend gemachten sozialversicherungsrechtlichen Ansprüche nach Abschluss des mit einem über die sozialversicherungsrechtlichen Ansprüche des Versicherten absprechenden Bescheid des Versicherungsträgers beendeten Verwaltungsverfahrens in einem eigenen, selbständigen Verfahren zu entscheiden. Dabei kann es durchaus zu vom Verwaltungsverfahren abweichenden Ergebnissen kommen (10 ObS 155/87 = SSV-NF 2/42). Lediglich die reformatio in peius ist seit der ASVGNov 1994 ausgeschlossen; dies aber zufolge der ausdrücklich angeordneten Anerkenntniswirkung des bescheidmäßigen Zuspruches. Das Gericht hat die Sache nach allen Richtungen selbständig zu beurteilen, wobei alle Änderungen (auch Gesetzesänderungen) jedenfalls bis zum Schluss der Verhandlung in erster Instanz zu berücksichtigen sind.« Einordnung: Allgemein zur sukzessiven Kompetenz: Das Gericht berücksichtigt auch Gesetzesänderungen bis zum Schluss der Verhandlung erster Instanz. Das ist für das Übergangsrecht von Belang, wird aber nicht modelliert (Verfahrensrecht).
* § 50, OGH **RS0085839** (`ECLI:AT:OGH0002:1993:RS0085839`, 10ObS33/93; 10ObS43/01y; 10ObS150/01h; 10ObS211/01d; 10ObS119/08k; 10ObS166/10z; 10ObS119/21d; 10ObS124/21i; 10ObS9/22d; 10ObS22/22s; 10ObS186/21g; 10ObS75/22k; 10ObS96/23z; 10ObS143/23m; 10ObS60/24g; 2025-01-14): »Das durch die Klage des Versicherten eingeleitete gerichtliche Verfahren ist kein Rechtsmittelverfahren und hat daher keine kontrollierende Funktion. Das Gericht prüft vielmehr selbständig den durch die Klage geltend gemachten sozialversicherungsrechtlichen Leistungsanspruch.« Einordnung: Das gerichtliche Verfahren ist kein Rechtsmittelverfahren, das Gericht prüft den Anspruch selbständig; Verfahrensrecht, nicht modelliert.
* § 50, OGH **RS0132593** (`ECLI:AT:OGH0002:2018:RS0132593`, 10ObS146/17v; 10ObS13/19p; 10ObS43/19z; 10ObS67/19d; 10ObS22/19m; 10ObS35/19y; 10ObS58/19f; 10ObS25/19b; 10ObS20/19t; 10ObS56/19m; 10ObS21/19i; 10ObS15/19g; 10ObS26/19z; 10ObS71/19t; 10ObS100/19g; 10ObS94/19z; 10ObS84/19d; 10ObS22/22s; 10ObS75/22k; 10ObS96/22y; 2022-12-13): »Aus § 24 KBGG ergibt sich nicht, dass die Unterlassung einer fristgerechten Zuordnungserklärung gemäß § 8 Abs 1 Z 2 Satz 3 KBGG zur Folge hätte, dass es dem Kinderbetreuungsgeldwerber im gerichtlichen Verfahren über eine Rückforderung gemäß § 31 Abs 2 Satz 2 KBGG (nach Verstreichen der Frist) verwehrt sein könnte darzulegen, dass er objektiv die Zuverdienstgrenze während des Bezugs des Kinderbetreuungsgeldes nicht überschritten hat. Die in den Gesetzesmaterialien vertretene Ansicht, dass eine Versäumung der in § 8 Abs 1 Z 2 Satz 3 KBGG genannten Frist dazu führen solle, dass in einem zur Bekämpfung eines Rückforderungsverfahrens gemäß § 31 Abs 2 Satz 2 KBGG eingeleiteten Sozialgerichtsverfahren kein Zuordnungsnachweis erbracht werden könne, findet im Wortlaut des § 24 KBGG keine Deckung. Auf § 8 KBGG, der nicht die Anspruchsberechtigung regelt, kommt es dafür nicht an.« Einordnung: Betrifft die Zuordnungserklärung nach § 8 Abs 1 Z 2 im Rückforderungsverfahren; für § 50 Abs 24 (Abgrenzungsnachweis) bringt der Rechtssatz nichts unmittelbar, er wird im Modul zur Rückforderung eingeordnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 50 Abs 47 setzt die Anpassung für die Kalenderjahre 2026 und 2027 aus, § 51 Abs 1 (idF BGBl I 62/2026) für 2026 bis 2028; beide nennen dieselben Bestimmungen. Das Modell liest die spätere Bestimmung als die weitergehende (Jahr 2028 kommt hinzu) und beweist, dass die ältere in der neueren enthalten ist (aussetzung_grenzen).
* § 51 Abs 1 sagt „für die Kalenderjahre 2026 bis 2028“. Für die Anpassung selbst (Wirksamkeit am 1. Jänner) ist das Jahr der Wirksamkeit gemeint; für die Verordnung nach § 33 Abs 6 (Kundmachung bis 15. November für das Folgejahr) kann das Jahr der Wirksamkeit oder das Jahr der Kundmachung gemeint sein. Die beiden Lesarten weichen in den Jahren 2025 und 2028 ab (lesarten_weichen_2025_und_2028_ab); das Modell entscheidet nicht. In der Lesart des Jahres der Kundmachung wäre die Verordnung im Jahr 2028 nicht zu erlassen, obwohl die Anpassung am 1. Jänner 2029 wieder gilt; in der anderen Lesart entfiele die Verordnung 2025, obwohl die Aussetzung erst später beschlossen wurde. Das Gesetz sagt nicht, wie die Beträge am 1. Jänner 2029 ohne Verordnung kundzumachen wären.
* § 50 Abs 30 lässt die Vertriebenen-Regelung „mit dem Tag der Beendigung des Aufenthaltsrechtes …, spätestens jedoch mit 30. Juni 2026“ außer Kraft treten, § 51 Abs 5 lässt § 51 Abs 3 „mit 1. Juli 2026 in Kraft“ treten. Ob der 30. Juni 2026 noch ein Tag der alten Regel ist, sagt der Text nicht: Bei der Lesart „erster Tag ohne Regel“ gilt am 30. Juni 2026 keine der beiden Regeln, bei der Lesart „letzter Tag mit Regel“ schließen sie nahtlos aneinander (vertriebenenregeln_luecke_oder_nahtlos). Das Modell entscheidet nicht.
* § 50 Abs 24 Satz 1 lässt den Abgrenzungsnachweis bis 31. Dezember 2025 zu, Satz 3 verlangt die Vorlage binnen zwei Monaten nach dem Hinweis; welche Frist gilt, wenn der Hinweis spät ergeht, sagt der Text nicht. Das Modell gibt `ja` oder `nein` nur, wenn beide Grenzen übereinstimmen, sonst `offen`.
* § 49 Abs 12 nennt „längstens bis 1. Juli 2007“, einen Sonntag; ob das Fristende auf den nächsten Werktag rückt, sagt der Text nicht. Das Modell nimmt die Verschiebungsregel als Parameter (Beispiel Art 5 EuFrÜb).
* § 49 Abs 22 verlangt „sofern 2009 kein Antrag … gestellt worden ist“; ob ein Antrag, der nur teilweise Zeiträume des letzten Quartals 2009 betrifft, genügt, sagt der Text nicht (Modell: Eingabe ja oder nein).
* § 50 Abs 20 lässt § 38 Abs 3 zweiter Satz in der Fassung BGBl I Nr. 35/2014 mit 1. Jänner 2017 außer Kraft treten, § 50 Abs 22 setzt § 38 Abs 1 bis 3 in der Fassung BGBl I Nr. 100/2018 mit 1. Jänner 2020 in Kraft. Der heutige Satz 2 steht in der Fassung 2018; ob zwischen 2017 und 2020 eine Lücke bestand, ist eine Frage der Fassungen (nicht modelliert; Modul zu § 38 und § 39).
* § 50 Abs 38 Satz 1 sagt „auf die nach dem 30. September 2026 ärztlich bestätigten Schwangerschaften und die daraus hervorgehenden Kinder sowie auf alle Geburten ab 1. März 2027“. Für Kinder aus davor bestätigten Schwangerschaften, die zwischen 1. Oktober 2026 und 28. Februar 2027 geboren werden, gilt der Absatz nach dem Wortlaut nicht, während die alte Regelung nach Satz 2 außer Kraft ist: Das Modell weist eine Lücke aus (`luecke`); bei unbekannter Bestätigung gibt es `offen`.

## Befunde

* **Verweisungen und Vollzug (§§ 47, 48; verweis_beispiele, vollzug_grenzen):** dynamische Verweise, Vollzug beim Finanzminister nur für § 37 Abs 1 und 2.
* **Stichtage nach der Geburt (§§ 49, 50; geburtsregel_grenzen, fassungen_schliessen_sich_aus):** Zwölf Stichtagsregeln mit beidseitigen Grenzfällen; die alte und die neue Fassung schließen sich 2017 und 2022/2023 genau aus.
* **Stichtage nach dem Bezugszeitraum (§§ 49, 50; bezugsregel_grenzen):** neun Regeln, „ab“ schließt den Stichtag ein.
* **Geburten um den Jahreswechsel 2009/2010 (§ 49 Abs 22, 23; fassung2009_grenzen):** Das letzte Quartal 2009 hängt vom Antrag ab.
* **Umstieg, rückwirkender Antrag, Abgrenzungsnachweis, COVID-Regel (§ 49 Abs 12, 16, § 50 Abs 24, 26; umstieg_grenzen, rueckwirkender_antrag_grenzen, abgrenzungsnachweis_grenzen, covid_grenzen):** Fristen mit Verschiebung auf einen Werktag, Offenheit bei zwei Fristen.
* **Eltern-Kind-Pass (§ 50 Abs 38; abs38_grenzen):** Bestätigung nach dem 30. September 2026 oder Geburt ab 1. März 2027.
* **Aussetzung der Anpassung (§ 50 Abs 47, § 51 Abs 1, § 3 Abs 1a ff; aussetzung_grenzen, betraege_2026_bis_2029, lesarten_weichen_2025_und_2028_ab):** In den Jahren 2026 bis 2028 bleiben 41,14 Euro und 80,12 Euro unverändert; beide Lesarten zur Verordnung weichen 2025 und 2028 ab.
* **Vertriebene (§ 50 Abs 30, § 51 Abs 2 bis 5; mittelpunkt_beispiele, vertriebenenregeln_luecke_oder_nahtlos, inkraft_grenzen):** Fiktion des Mittelpunkts der Lebensinteressen nur bei Aufenthaltsrecht und Aufenthalt, Lücke oder nahtloser Anschluss am 30. Juni 2026.

**Annahmen:** (1) Beträge in Cent; der Betrag von 41,14 Euro (§ 3 Abs 1) und der Höchstbetrag von 80,12 Euro (§ 24a Abs 2) sind die Werte des Gesetzestextes am 16. Dezember 2026; der Anpassungsfaktor nach § 108f ASVG ist Eingabe (Bruch aus Zähler und Nenner). (2) „Nach dem 31. Dezember“ heißt ab dem folgenden 1. Jänner; „bis“ schließt den genannten Tag ein; „ab“ schließt ihn ein. (3) Geburtstage, Bezugsbeginn, Antragstage und Bestätigungstage sind Eingaben. (4) Die Fristverschiebung ist als Parameter gewählt; in den Beispielen Art 5 EuFrÜb. (5) Der Tag der Kundmachung des Budgetbegleitgesetzes 2027-2028 ist nicht im Text und Eingabe. (6) Die Inhalte der alten Fassungen sind nicht modelliert; das Modul sagt nur, welche Fassung wann gilt.

## Mutationstest

`python3 tools/mutiere.py` (368 Mutanten, 364 übersetzbar, 361 getötet, 3 überlebt, 4 nicht übersetzbar). Überlebende: (1) `rueckwirkenderAntragMoeglich`, Frist 2. statt 1. Juli 2007: gleichwertig, weil der 1. Juli 2007 ein Sonntag ist und jede Verschiebungsregel das Ende auf Montag, 2. Juli 2007, setzt; das Mutieren auf den 30. Juni 2007 wird dagegen von den Beispielen mit `.abgb903` getötet (Samstag wird dort nicht verschoben); (2) `vertriebenenregelBis2026Gilt`, Grenze 1. Juli statt 30. Juni 2026 im Minimum: gleichwertig, weil der Wert bei 30. Juni 2026 beide Male 30. Juni 2026 ist; (3) dieselbe Funktion, `≤` statt `<` im Minimum: gleichwertig aus demselben Grund. Satz ohne brechenden Mutanten: `le_eq_nicht_lt` (Hilfssatz über alle Datumspaare); `paragraph51Abs1InKraftAb` hat keinen übersetzbaren Mutanten (`inkraft_grenzen` prüft sie). Definitionen ohne Killer: keine.

## Nicht modelliert

* @nicht-modelliert p49/abs3: Inkrafttreten von § 24 Abs 4 mit dem der Kundmachung folgenden Tag (Datum der Kundmachung des Stammgesetzes 2001); vergangene Anfangsbestimmung ohne Anwendungsregel.
* @nicht-modelliert p49/abs4: Inkrafttreten von § 38 Abs 3 am 1. September 2001; vergangene Anfangsbestimmung ohne Anwendungsregel.
* @nicht-modelliert p49/abs5: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p49/abs7: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p49/abs8: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p49/abs9: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p49/abs10/satz2: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p49/abs11: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p49/abs13: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p49/abs15/satz1: Außerkrafttreten einer Verordnung (KBGG-Härtefälle-Verordnung) mit Ablauf des 31. Dezember 2007; die Verordnung ist nicht Teil des Gesetzes.
* @nicht-modelliert p49/abs15/satz2: Weitergeltung der Härtefälle-Verordnung für Anspruchsüberprüfungen der Jahre 2002 bis 2007: vergangene Übergangsregel, die Verordnung selbst ist nicht Teil des Gesetzes.
* @nicht-modelliert p49/abs16/satz3: Verweisung auf § 26a zweiter und dritter Satz und § 4 Abs 2 (sinngemäß); beide stehen in den Modulen zu § 26a und § 4 (nur genannt).
* @nicht-modelliert p49/abs17: Verjährung des Rechts zur Festsetzung der Abgabe nach Abschnitt 4 für 2002 und 2003 (aufgehobener Abschnitt); vergangener Sonderfall ohne Anwendungsregel für heutige Fälle.
* @nicht-modelliert p49/abs18: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p49/abs19: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p49/abs20: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p49/abs23/satz3: Abgaben nach dem aufgehobenen § 18 mit Abgabenanspruch zum Ablauf 2015 oder 2016 sind nicht festzusetzen (Aufhebung, Rückzahlung): vergangener Sonderfall des aufgehobenen Abschnitts 4 ohne Anwendungsregel für heutige Fälle.
* @nicht-modelliert p49/abs24: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs1: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs4: Außerkrafttreten von § 40 mit Ablauf des 31. Dezember 2011, weiter anzuwenden für Geburten bis 31. Dezember 2009: aufgehobene Bestimmung, vergangener Sonderfall.
* @nicht-modelliert p50/abs5: § 48 in der Fassung 2011 weiter anzuwenden für Geburten bis 31. Dezember 2009: vergangene Übergangsregel zu einer Vollzugsklausel.
* @nicht-modelliert p50/abs9: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs10: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs11: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs15: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs20: Außerkrafttreten von § 38 Abs 3 zweiter Satz idF BGBl I Nr. 35/2014 mit 1. Jänner 2017; der heutige Satz steht in der Fassung BGBl I Nr. 100/2018 (siehe Spannungen).
* @nicht-modelliert p50/abs21: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs22: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs23: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs25: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs27: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs28/satz1: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs28/satz2: Anmerkung des Gesetzgebers im RIS (Abs 29 mit 30. Juni 2026 außer Kraft getreten), keine Rechtsregel.
* @nicht-modelliert p50/abs34: Inkrafttreten von § 33 Abs 6 mit 1. November 2022; die Verordnungsfrist (15. November) steht in der Funktion kundmachungRechtzeitig im Modul zur Auszahlung.
* @nicht-modelliert p50/abs36: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs37/satz2: Fortgeltung der Mutter-Kind-Pässe als Eltern-Kind-Pässe: Gültigkeitsanordnung für Dokumente ohne Frist oder Rechenregel.
* @nicht-modelliert p50/abs38/satz2: Außerkrafttreten von § 7a samt Überschrift und Abschnitt 9 mit 1. Oktober 2026; die aufgehobenen Bestimmungen sind nicht Teil der heutigen Fassung.
* @nicht-modelliert p50/abs39: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs41: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs42: Inkrafttreten einer Änderung von Abs 30 mit dem der Kundmachung folgenden Tag; Datum der Kundmachung nicht im Text.
* @nicht-modelliert p50/abs44: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs45: Inkrafttreten einer Änderung von Abs 30 am 4. März 2025: Datum ohne Anwendungsregel.
* @nicht-modelliert p50/abs46/satz2: Inkrafttreten von Abs 47 mit dem auf die Kundmachung folgenden Tag; Datum der Kundmachung nicht im Text; der Inhalt des Abs 47 steht in der Funktion ausgesetztNachParagraph50Abs47.
* @nicht-modelliert p50/abs48/satz1: Inkrafttretens- oder Außerkrafttretensdatum einer Novelle (Verweis auf das Änderungsgesetz) ohne eigene Anwendungsregel für einen Fall; die genannten Bestimmungen stehen in den Modulen zu diesen Bestimmungen, das Datum nur zitiert.
* @nicht-modelliert p50/abs49: Inkrafttreten der Absatzbezeichnung ohne Anwendungsregel.
* @nicht-modelliert p50/abs50: Rückwirkendes Inkrafttreten (1. Jänner 2026) einer bloßen Absatzbezeichnung ohne Anwendungsregel.
* Die Inhalte der jeweiligen Fassungen (siehe die Module zu den einzelnen Paragraphen), die Vertriebenen-Verordnung und das Asylrecht, die Kundmachungsdaten der Änderungsgesetze und die Folgen vor 2002.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 47 bis 51 KBGG | `geburtsregel_grenzen`, `fassungen_schliessen_sich_aus`, `aussetzung_grenzen`

namespace AustrianLawLean.KBGG.InkrafttretenUebergangValorisierung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Regel Fristkalender argKalender)

/-! ## Verweisungen und Vollzug (§§ 47, 48) -/

/-- Welche Fassung eines Gesetzes gilt, auf das das KBGG verweist. -/
inductive VerweisFassung where
  /-- Die jeweils geltende Fassung. -/
  | jeweilsGeltende
  /-- Die Fassung, die das KBGG ausdrücklich bestimmt. -/
  | ausdruecklichBestimmte
  deriving DecidableEq, Repr

/-- § 47 KBGG: Verweise auf Bestimmungen anderer Bundesgesetze sind, soweit nicht ausdrücklich anderes bestimmt ist, in der jeweils
    geltenden Fassung anzuwenden (dynamischer Verweis).
    @key p47/t1 -/
def anzuwendendeFassung (ausdruecklichAnderesBestimmt : Bool) : VerweisFassung :=
  if ausdruecklichAnderesBestimmt then .ausdruecklichBestimmte else .jeweilsGeltende

/-- Befund: Beide Ausgänge. -/
theorem verweis_beispiele :
    anzuwendendeFassung false = .jeweilsGeltende ∧ anzuwendendeFassung true = .ausdruecklichBestimmte := by decide

/-- Die Bundesminister, die mit der Vollziehung betraut sind. -/
inductive Ressort where
  | bundesministerFuerFinanzen
  | bundesministerinFuerFamilienUndJugend
  deriving DecidableEq, Repr

/-- § 48 KBGG: Mit der Vollziehung sind betraut hinsichtlich des § 37 Abs 1 und 2 der Bundesminister für Finanzen (Z 1), hinsichtlich der
    übrigen Bestimmungen die Bundesministerin für Familien und Jugend (Z 2). `paragraph` und `absatz` bezeichnen die Bestimmung.
    @key p48/t1/satz1
    @key p48/z1
    @key p48/z2 -/
def vollzug (paragraph absatz : Nat) : Ressort :=
  if paragraph = 37 ∧ (absatz = 1 ∨ absatz = 2) then .bundesministerFuerFinanzen else .bundesministerinFuerFamilienUndJugend

/-- Befund: Nur § 37 Abs 1 und 2 gehören zum Finanzministerium (§ 37 Abs 3 und § 36 Abs 1 nicht). -/
theorem vollzug_grenzen :
    vollzug 37 1 = .bundesministerFuerFinanzen ∧ vollzug 37 2 = .bundesministerFuerFinanzen ∧
    vollzug 37 3 = .bundesministerinFuerFamilienUndJugend ∧ vollzug 36 1 = .bundesministerinFuerFamilienUndJugend ∧
    vollzug 38 2 = .bundesministerinFuerFamilienUndJugend := by decide

/-! ## Stichtage der Übergangsbestimmungen (§§ 49, 50) -/

/-- Stichtagsregeln, die an das Geburtsdatum des Kindes anknüpfen („auf Geburten nach dem …“, „bis …“). -/
inductive Geburtsregel where
  /-- Das Gesetz gilt für Geburten nach dem 31. Dezember 2001 (§ 49 Abs 1). -/
  | grundregel2002
  /-- Geburten vom 1. Jänner bis 30. Juli 2002: kein Nachweis der Untersuchungen (§ 49 Abs 2). -/
  | ohneUntersuchungsnachweis2002
  /-- § 3a Abs 2 ist erst auf Geburten nach dem 31. Oktober 2003 anzuwenden (§ 49 Abs 6). -/
  | paragraph3aAbs2Ab2003
  /-- § 3a Abs 2 und 3 idF BGBl I Nr. 97/2006 gelten für Geburten nach dem 31. Dezember 2006 (§ 49 Abs 10 Satz 1). -/
  | paragraph3aAb2007
  /-- § 3 Abs 2 und § 7 Abs 2 gelten für Geburten nach dem 31. Dezember 2007 (§ 49 Abs 14 Satz 2). -/
  | paragraph3Abs2Ab2008
  /-- Abschnitt 3 und § 31 Abs 3 gelten für Geburten nach dem 31. Dezember 2009 (§ 49 Abs 21). -/
  | abschnitt3Ab2010
  /-- § 8 Abs 1 Z 2, § 8b Abs 1 Z 1 und 2, § 24 Abs 1 Z 2 und Abs 2, § 24a Abs 3 gelten für Geburten nach dem 31. Dezember 2011 (§ 50 Abs 2). -/
  | einkuenfteUndErwerbstaetigkeitAb2012
  /-- Die Fassung BGBl I Nr. 53/2016 gilt für Geburten nach dem 28. Februar 2017 (§ 50 Abs 14 und 16). -/
  | fassung2017
  /-- Die Fassung BGBl I Nr. 35/2014 gilt für Geburten bis 28. Februar 2017 weiter (§ 50 Abs 17 und 18). -/
  | alteFassungBis2017
  /-- § 2 Abs 7 bis 8 und § 24e idF BGBl I Nr. 174/2022 gelten für Geburten nach dem 31. Dezember 2022 (§ 50 Abs 32). -/
  | paragraph24eAb2023
  /-- § 2 Abs 7 und § 24e idF BGBl I Nr. 61/2022 gelten für Geburten bis 31. Dezember 2022 weiter (§ 50 Abs 33). -/
  | paragraph24eAlteFassungBis2022
  /-- § 2 Abs 6 und 9, § 5b, § 24c Abs 2, § 24d Abs 3 und § 31 Abs 3a gelten für Geburten nach dem 31. Oktober 2023 (§ 50 Abs 40). -/
  | partnerschaftsbonusUndTodAb2023
  deriving DecidableEq, Repr

/-- Gilt die Regel für ein Kind mit dem Geburtsdatum `geburt`? „Nach dem 31. Dezember 2001“ heißt ab dem 1. Jänner 2002; „bis 31. Dezember“
    schließt diesen Tag ein.
    @key p49/abs1
    @key p49/abs2
    @key p49/abs6
    @key p49/abs10/satz1
    @key p49/abs14/satz2
    @key p49/abs21
    @key p50/abs2
    @key p50/abs14
    @key p50/abs16
    @key p50/abs17
    @key p50/abs18
    @key p50/abs32
    @key p50/abs33
    @key p50/abs40 -/
def giltFuerGeburt (r : Geburtsregel) (geburt : Datum) : Bool :=
  match r with
  | .grundregel2002 => Datum.lt ⟨2001, 12, 31⟩ geburt
  | .ohneUntersuchungsnachweis2002 => Datum.le ⟨2002, 1, 1⟩ geburt && Datum.le geburt ⟨2002, 7, 30⟩
  | .paragraph3aAbs2Ab2003 => Datum.lt ⟨2003, 10, 31⟩ geburt
  | .paragraph3aAb2007 => Datum.lt ⟨2006, 12, 31⟩ geburt
  | .paragraph3Abs2Ab2008 => Datum.lt ⟨2007, 12, 31⟩ geburt
  | .abschnitt3Ab2010 => Datum.lt ⟨2009, 12, 31⟩ geburt
  | .einkuenfteUndErwerbstaetigkeitAb2012 => Datum.lt ⟨2011, 12, 31⟩ geburt
  | .fassung2017 => Datum.lt ⟨2017, 2, 28⟩ geburt
  | .alteFassungBis2017 => Datum.le geburt ⟨2017, 2, 28⟩
  | .paragraph24eAb2023 => Datum.lt ⟨2022, 12, 31⟩ geburt
  | .paragraph24eAlteFassungBis2022 => Datum.le geburt ⟨2022, 12, 31⟩
  | .partnerschaftsbonusUndTodAb2023 => Datum.lt ⟨2023, 10, 31⟩ geburt

/-- Befund: Beidseitige Grenzfälle der Stichtage: der Tag selbst und der Tag danach. Die alte und die neue Fassung schließen sich an den
    Stichtagen 28. Februar 2017 und 31. Dezember 2022 genau aus. -/
theorem geburtsregel_grenzen :
    giltFuerGeburt .grundregel2002 ⟨2001, 12, 31⟩ = false ∧ giltFuerGeburt .grundregel2002 ⟨2002, 1, 1⟩ = true ∧
    giltFuerGeburt .ohneUntersuchungsnachweis2002 ⟨2001, 12, 31⟩ = false ∧ giltFuerGeburt .ohneUntersuchungsnachweis2002 ⟨2002, 1, 1⟩ = true ∧
    giltFuerGeburt .ohneUntersuchungsnachweis2002 ⟨2002, 7, 30⟩ = true ∧ giltFuerGeburt .ohneUntersuchungsnachweis2002 ⟨2002, 7, 31⟩ = false ∧
    giltFuerGeburt .paragraph3aAbs2Ab2003 ⟨2003, 10, 31⟩ = false ∧ giltFuerGeburt .paragraph3aAbs2Ab2003 ⟨2003, 11, 1⟩ = true ∧
    giltFuerGeburt .paragraph3aAb2007 ⟨2006, 12, 31⟩ = false ∧ giltFuerGeburt .paragraph3aAb2007 ⟨2007, 1, 1⟩ = true ∧
    giltFuerGeburt .paragraph3Abs2Ab2008 ⟨2007, 12, 31⟩ = false ∧ giltFuerGeburt .paragraph3Abs2Ab2008 ⟨2008, 1, 1⟩ = true ∧
    giltFuerGeburt .abschnitt3Ab2010 ⟨2009, 12, 31⟩ = false ∧ giltFuerGeburt .abschnitt3Ab2010 ⟨2010, 1, 1⟩ = true ∧
    giltFuerGeburt .einkuenfteUndErwerbstaetigkeitAb2012 ⟨2011, 12, 31⟩ = false ∧
    giltFuerGeburt .einkuenfteUndErwerbstaetigkeitAb2012 ⟨2012, 1, 1⟩ = true ∧
    giltFuerGeburt .fassung2017 ⟨2017, 2, 28⟩ = false ∧ giltFuerGeburt .fassung2017 ⟨2017, 3, 1⟩ = true ∧
    giltFuerGeburt .alteFassungBis2017 ⟨2017, 2, 28⟩ = true ∧ giltFuerGeburt .alteFassungBis2017 ⟨2017, 3, 1⟩ = false ∧
    giltFuerGeburt .paragraph24eAb2023 ⟨2022, 12, 31⟩ = false ∧ giltFuerGeburt .paragraph24eAb2023 ⟨2023, 1, 1⟩ = true ∧
    giltFuerGeburt .paragraph24eAlteFassungBis2022 ⟨2022, 12, 31⟩ = true ∧ giltFuerGeburt .paragraph24eAlteFassungBis2022 ⟨2023, 1, 1⟩ = false ∧
    giltFuerGeburt .partnerschaftsbonusUndTodAb2023 ⟨2023, 10, 31⟩ = false ∧ giltFuerGeburt .partnerschaftsbonusUndTodAb2023 ⟨2023, 11, 1⟩ = true := by
  decide


/-- Hilfssatz: Datum a liegt vor oder gleich b genau dann, wenn b nicht vor a liegt. -/
theorem le_eq_nicht_lt (a b : Datum) : Datum.le a b = !Datum.lt b a := by
  rw [Bool.eq_iff_iff]
  simp only [Datum.le, Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Bool.not_eq_true',
    Bool.or_eq_false_iff, Bool.and_eq_false_imp, decide_eq_false_iff_not]
  omega

/-- Befund: Zu jedem Geburtsdatum gilt genau eine der beiden Fassungen 2017 und genau eine der beiden Fassungen des § 24e 2022/2023. -/
theorem fassungen_schliessen_sich_aus (g : Datum) :
    giltFuerGeburt .fassung2017 g = !giltFuerGeburt .alteFassungBis2017 g ∧
    giltFuerGeburt .paragraph24eAb2023 g = !giltFuerGeburt .paragraph24eAlteFassungBis2022 g := by
  simp [giltFuerGeburt, le_eq_nicht_lt]

/-- Stichtagsregeln, die an den Beginn des Bezugszeitraums oder die erstmalige Antragstellung anknüpfen („auf Bezugszeiträume ab …“). -/
inductive Bezugsregel where
  /-- § 8 Abs 1 Z 1, § 8a und § 31 Abs 7 gelten für Bezugszeiträume nach dem Jahr 2007 (§ 49 Abs 14 Satz 1). -/
  | einkuenfteAb2008
  /-- § 8 Abs 1 Z 1 idF BGBl I Nr. 117/2013 gilt für Bezugszeiträume ab 1. Jänner 2010 (§ 50 Abs 6). -/
  | einkuenfteAb2010
  /-- § 8 Abs 1 Z 1, § 9 Abs 3 und § 24 Abs 1 Z 3 gelten für Bezugszeiträume ab 1. Jänner 2012 (§ 50 Abs 3). -/
  | zuverdienstgrenzeAb2012
  /-- § 9 Abs 3 und § 24 Abs 1 Z 3 gelten für Bezugszeiträume ab 1. Jänner 2014 (§ 50 Abs 7). -/
  | zuverdienstgrenzeAb2014
  /-- § 24d Abs 2, § 26a und § 36 Abs 2 gelten für erstmalige Antragstellungen ab 1. Jänner 2014 (§ 50 Abs 8). -/
  | erstantragAb2014
  /-- § 9 Abs 3 und § 24 Abs 1 Z 3 gelten für Bezugszeiträume ab 1. Jänner 2017 (§ 50 Abs 13), ebenso § 2 Abs 6 und 8 (§ 50 Abs 19). -/
  | bezugAb2017
  /-- § 2 Abs 1 Z 3 und § 8b Abs 2 gelten für Bezugszeiträume ab 1. Jänner 2023 (§ 50 Abs 35). -/
  | grenzbetragAb2023
  /-- § 3 Abs 1, § 24a Abs 2 und § 24d Abs 1 (Budgetbegleitgesetz 2025) gelten für Bezugszeiträume ab 1. Jänner 2025 (§ 50 Abs 46 Satz 1). -/
  | betraegeAb2025
  /-- § 2 Abs 1 Z 5 lit d gilt für Bezugszeiträume ab dem 1. November 2025 (§ 50 Abs 48 Satz 2). -/
  | vertriebeneAb2025
  deriving DecidableEq, Repr

/-- Der erste Tag, ab dem die Regel gilt. -/
def beginnDerRegel : Bezugsregel → Datum
  | .einkuenfteAb2008 => ⟨2008, 1, 1⟩
  | .einkuenfteAb2010 => ⟨2010, 1, 1⟩
  | .zuverdienstgrenzeAb2012 => ⟨2012, 1, 1⟩
  | .zuverdienstgrenzeAb2014 => ⟨2014, 1, 1⟩
  | .erstantragAb2014 => ⟨2014, 1, 1⟩
  | .bezugAb2017 => ⟨2017, 1, 1⟩
  | .grenzbetragAb2023 => ⟨2023, 1, 1⟩
  | .betraegeAb2025 => ⟨2025, 1, 1⟩
  | .vertriebeneAb2025 => ⟨2025, 11, 1⟩

/-- Gilt die Regel für einen Bezugszeitraum, der am Tag `beginn` beginnt (oder für eine erstmalige Antragstellung an diesem Tag)? „Ab“
    schließt den Stichtag ein.
    @key p49/abs14/satz1
    @key p50/abs3
    @key p50/abs6
    @key p50/abs7
    @key p50/abs8
    @key p50/abs13
    @key p50/abs19
    @key p50/abs35
    @key p50/abs46/satz1
    @key p50/abs48/satz2 -/
def giltFuerBezug (r : Bezugsregel) (beginn : Datum) : Bool := Datum.le (beginnDerRegel r) beginn

/-- Befund: Beidseitige Grenzfälle: der Vortag des Stichtags gilt nicht, der Stichtag selbst gilt. -/
theorem bezugsregel_grenzen :
    giltFuerBezug .einkuenfteAb2008 ⟨2007, 12, 31⟩ = false ∧ giltFuerBezug .einkuenfteAb2008 ⟨2008, 1, 1⟩ = true ∧
    giltFuerBezug .einkuenfteAb2010 ⟨2009, 12, 31⟩ = false ∧ giltFuerBezug .einkuenfteAb2010 ⟨2010, 1, 1⟩ = true ∧
    giltFuerBezug .zuverdienstgrenzeAb2012 ⟨2011, 12, 31⟩ = false ∧ giltFuerBezug .zuverdienstgrenzeAb2012 ⟨2012, 1, 1⟩ = true ∧
    giltFuerBezug .zuverdienstgrenzeAb2014 ⟨2013, 12, 31⟩ = false ∧ giltFuerBezug .zuverdienstgrenzeAb2014 ⟨2014, 1, 1⟩ = true ∧
    giltFuerBezug .erstantragAb2014 ⟨2013, 12, 31⟩ = false ∧ giltFuerBezug .erstantragAb2014 ⟨2014, 1, 1⟩ = true ∧
    giltFuerBezug .bezugAb2017 ⟨2016, 12, 31⟩ = false ∧ giltFuerBezug .bezugAb2017 ⟨2017, 1, 1⟩ = true ∧
    giltFuerBezug .grenzbetragAb2023 ⟨2022, 12, 31⟩ = false ∧ giltFuerBezug .grenzbetragAb2023 ⟨2023, 1, 1⟩ = true ∧
    giltFuerBezug .betraegeAb2025 ⟨2024, 12, 31⟩ = false ∧ giltFuerBezug .betraegeAb2025 ⟨2025, 1, 1⟩ = true ∧
    giltFuerBezug .vertriebeneAb2025 ⟨2025, 10, 31⟩ = false ∧ giltFuerBezug .vertriebeneAb2025 ⟨2025, 11, 1⟩ = true := by decide

/-! ## Fassung für Geburten um den Jahreswechsel 2009/2010 (§ 49 Abs 22 und 23) -/

/-- Welche Fassung gilt. -/
inductive Fassung where
  /-- Die Fassung BGBl I Nr. 24/2009 (alte Rechtslage). -/
  | alt
  /-- Die Fassung BGBl I Nr. 116/2009 (neue Rechtslage). -/
  | neu
  deriving DecidableEq, Repr

/-- § 49 Abs 22 und 23 KBGG: Die Fassung BGBl I Nr. 116/2009 gilt für Geburten nach dem 30. September 2009, sofern 2009 kein Antrag auf
    Kinderbetreuungsgeld für Zeiträume nach dem 30. September 2009 und vor dem 1. Jänner 2010 gestellt worden ist (Abs 22). Die alte Fassung
    ist auf Geburten bis 31. Dezember 2009 weiter anzuwenden, aber nur, wenn kein Anwendungsfall des Abs 22 vorliegt (Abs 23 Satz 1 und 2).
    Für Geburten ab 2010 gilt die neue Fassung ohnehin (Abs 21 und Abs 23).
    @key p49/abs23/satz1
    @key p49/abs23/satz2 -/
def fassungFuerGeburt2009 (geburt : Datum) (antragFuerQuartal4Im2009Gestellt : Bool) : Fassung :=
  if Datum.le geburt ⟨2009, 9, 30⟩ then .alt
  else if Datum.lt ⟨2009, 12, 31⟩ geburt then .neu
  else if antragFuerQuartal4Im2009Gestellt then .alt else .neu

/-- § 49 Abs 22 KBGG zweiter Halbsatz: Wird 2010 rückwirkend Kinderbetreuungsgeld für Zeiträume zwischen 1. Oktober 2009 und 31. Dezember 2009
    beantragt, so besteht kein Anspruch auf Auszahlung für diese Zeiträume. `some true`: Der Anspruch auf Auszahlung für den Tag `zeitraumTag`
    ist ausgeschlossen (Antrag im Jahr 2010). Für Anträge in anderen Jahren sagt der Halbsatz nichts (`none`), das ist nicht dasselbe wie
    ein bestehender Anspruch. Eingabe: der Tag der Antragstellung und ein Tag des beantragten Zeitraums.
    @key p49/abs22 -/
def auszahlungAusgeschlossenNachAbs22 (antragstag zeitraumTag : Datum) : Option Bool :=
  if antragstag.jahr = 2010 && Datum.le ⟨2009, 10, 1⟩ zeitraumTag && Datum.le zeitraumTag ⟨2009, 12, 31⟩ then some true else none

/-- Befund: Beidseitige Grenzfälle des Zeitraums (30. September und 1. Oktober 2009, 31. Dezember 2009 und 1. Jänner 2010) und des
    Antragsjahres (31. Dezember 2009, 1. Jänner 2010, 31. Dezember 2010, 1. Jänner 2011). -/
theorem auszahlung_ausgeschlossen_grenzen :
    auszahlungAusgeschlossenNachAbs22 ⟨2010, 6, 1⟩ ⟨2009, 10, 1⟩ = some true ∧
    auszahlungAusgeschlossenNachAbs22 ⟨2010, 6, 1⟩ ⟨2009, 9, 30⟩ = none ∧
    auszahlungAusgeschlossenNachAbs22 ⟨2010, 6, 1⟩ ⟨2009, 12, 31⟩ = some true ∧
    auszahlungAusgeschlossenNachAbs22 ⟨2010, 6, 1⟩ ⟨2010, 1, 1⟩ = none ∧
    auszahlungAusgeschlossenNachAbs22 ⟨2009, 12, 31⟩ ⟨2009, 11, 1⟩ = none ∧
    auszahlungAusgeschlossenNachAbs22 ⟨2010, 1, 1⟩ ⟨2009, 11, 1⟩ = some true ∧
    auszahlungAusgeschlossenNachAbs22 ⟨2010, 12, 31⟩ ⟨2009, 11, 1⟩ = some true ∧
    auszahlungAusgeschlossenNachAbs22 ⟨2011, 1, 1⟩ ⟨2009, 11, 1⟩ = none := by decide

/-- Befund: Geburten bis 30. September 2009 alt; vom 1. Oktober bis 31. Dezember 2009 neu, außer bei einem Antrag im Jahr 2009 für das
    letzte Quartal; ab 1. Jänner 2010 neu. -/
theorem fassung2009_grenzen :
    fassungFuerGeburt2009 ⟨2009, 9, 30⟩ false = .alt ∧ fassungFuerGeburt2009 ⟨2009, 9, 30⟩ true = .alt ∧
    fassungFuerGeburt2009 ⟨2009, 10, 1⟩ false = .neu ∧ fassungFuerGeburt2009 ⟨2009, 10, 1⟩ true = .alt ∧
    fassungFuerGeburt2009 ⟨2009, 12, 31⟩ false = .neu ∧ fassungFuerGeburt2009 ⟨2009, 12, 31⟩ true = .alt ∧
    fassungFuerGeburt2009 ⟨2010, 1, 1⟩ false = .neu ∧ fassungFuerGeburt2009 ⟨2010, 1, 1⟩ true = .neu := by decide

/-! ## Umstieg und rückwirkende Anträge (§ 49 Abs 12 und 16) -/

/-- § 49 Abs 12 KBGG: Abweichend von § 4 Abs 2 können Anträge auf rückwirkende Gewährung in den Fällen des § 2 Abs 1 Z 5 für Kinder, die
    nach Ablauf des 31. Dezember 2005 und vor dem 1. Jänner 2007 geboren werden, längstens bis 1. Juli 2007 wirksam gestellt werden. Der
    1. Juli 2007 war ein Sonntag; das Fristende nach `regel` im Kalender `kal`. `nein` für Kinder außerhalb des Geburtszeitraums.
    @key p49/abs12 -/
def rueckwirkenderAntragMoeglich (regel : Regel) (kal : Fristkalender) (geburt : Datum) (antragTag : Nat) : Wertung :=
  if Datum.lt ⟨2005, 12, 31⟩ geburt && Datum.lt geburt ⟨2007, 1, 1⟩ then
    (regel.ende kal (Datum.toTag ⟨2007, 7, 1⟩)).rechtzeitig antragTag
  else .nein

/-- Befund: Antrag am Sonntag, 1. Juli 2007, ja; am Montag, 2. Juli 2007, ja nach der Verschiebung auf den Werktag (Art 5 EuFrÜb), am
    Dienstag, 3. Juli 2007, nein; Kinder, die am 31. Dezember 2005 oder am 1. Jänner 2007 geboren sind, nein. -/
theorem rueckwirkender_antrag_grenzen :
    rueckwirkenderAntragMoeglich .art5 (argKalender .nein) ⟨2006, 6, 1⟩ (Datum.toTag ⟨2007, 7, 1⟩) = .ja ∧
    rueckwirkenderAntragMoeglich .art5 (argKalender .nein) ⟨2006, 6, 1⟩ (Datum.toTag ⟨2007, 7, 2⟩) = .ja ∧
    rueckwirkenderAntragMoeglich .art5 (argKalender .nein) ⟨2006, 6, 1⟩ (Datum.toTag ⟨2007, 7, 3⟩) = .nein ∧
    rueckwirkenderAntragMoeglich .art5 (argKalender .nein) ⟨2005, 12, 31⟩ (Datum.toTag ⟨2007, 7, 1⟩) = .nein ∧
    rueckwirkenderAntragMoeglich .art5 (argKalender .nein) ⟨2007, 1, 1⟩ (Datum.toTag ⟨2007, 7, 1⟩) = .nein := by
  decide +kernel

/-- § 49 Abs 16 Satz 1 und 2 KBGG: Für Geburten vor 2008 kann trotz bereits erfolgter Antragstellung und Bezug des Kinderbetreuungsgeldes
    ab 1. Jänner 2008 einmalig auf das Kinderbetreuungsgeld als Kurzleistung umgestiegen werden; dazu ist eine gesonderte Antragstellung
    spätestens bis 30. Juni 2008 nötig. Der Umstieg wirkt erst ab 1. Jänner 2008 (Rechtssatz RS0126139). Der 30. Juni 2008 war ein Montag,
    eine Fristverschiebung ist nicht nötig.
    @key p49/abs16/satz1
    @key p49/abs16/satz2 -/
def umstiegMoeglich (geburt antrag : Datum) (schonUmgestiegen : Bool) : Bool :=
  Datum.lt geburt ⟨2008, 1, 1⟩ && Datum.le antrag ⟨2008, 6, 30⟩ && !schonUmgestiegen

/-- Befund: Beidseitige Grenzen: Geburt am 31. Dezember 2007 ja, am 1. Jänner 2008 nein; Antrag am 30. Juni 2008 ja, am 1. Juli nein;
    nur einmal. -/
theorem umstieg_grenzen :
    umstiegMoeglich ⟨2007, 12, 31⟩ ⟨2008, 6, 30⟩ false = true ∧ umstiegMoeglich ⟨2008, 1, 1⟩ ⟨2008, 6, 30⟩ false = false ∧
    umstiegMoeglich ⟨2007, 12, 31⟩ ⟨2008, 7, 1⟩ false = false ∧ umstiegMoeglich ⟨2007, 12, 31⟩ ⟨2008, 6, 30⟩ true = false := by decide

/-! ## Abgrenzungsnachweis (§ 50 Abs 24) -/

/-- § 50 Abs 24 KBGG: Für Geburten von 1. Jänner 2012 bis 28. Februar 2017 kann der Nachweis der Abgrenzung der Einkünfte bis zum
    31. Dezember 2025 erbracht werden (Satz 1). Stellt der Träger im Prüfverfahren eine Überschreitung fest, hat er auf die Möglichkeit
    hinzuweisen (Satz 2); der Elternteil hat den Nachweis binnen zwei Monaten vorzulegen, eine spätere Vorlage ist nicht mehr möglich (Satz 3).
    Der Wortlaut sagt nicht, welche Frist gilt, wenn der Hinweis erst spät im Jahr 2025 oder danach ergeht: Das Ergebnis ist nur dann `ja`
    (`nein`), wenn beide Grenzen es sagen; sonst `offen`. Ohne Hinweis gilt nur Satz 1. Satz 4 (sinngemäß auch für Personen nach §§ 12 und 13)
    ändert die Rechnung nicht; die Personen sind Eingabe (Geburt des Kindes).
    @key p50/abs24/satz1
    @key p50/abs24/satz2
    @key p50/abs24/satz3
    @key p50/abs24/satz4 -/
def abgrenzungsnachweisRechtzeitig (regel : Regel) (kal : Fristkalender) (geburt : Datum) (hinweis : Option Datum) (vorlageTag : Nat) : Wertung :=
  if Datum.le ⟨2012, 1, 1⟩ geburt && Datum.le geburt ⟨2017, 2, 28⟩ then
    let satz1 := (regel.ende kal (Datum.toTag ⟨2025, 12, 31⟩)).rechtzeitig vorlageTag
    match hinweis with
    | none => satz1
    | some h =>
      let satz3 := (regel.ende kal (Datum.toTag (Datum.plusMonate h 2))).rechtzeitig vorlageTag
      if satz1 = .ja && satz3 = .ja then .ja
      else if satz1 = .nein && satz3 = .nein then .nein
      else .offen
  else .nein

/-- Befund: Ohne Hinweis zählt der 31. Dezember 2025 (Mittwoch): ja, am 1. Jänner 2026 nein; mit Hinweis am 1. Oktober 2025 endet die
    Zweimonatsfrist am 1. Dezember 2025 (Montag): am 1. Dezember ja, am 2. Dezember offen (Satz 1 sagt noch ja, Satz 3 nein); mit Hinweis
    am 1. Dezember 2025 reicht die Zweimonatsfrist über den 31. Dezember 2025 hinaus (Ende Sonntag, 1. Februar 2026, verschoben auf Montag,
    2. Februar): die Vorlage am 15. Jänner 2026 ist offen, am 3. Februar 2026 nein; Geburten außerhalb des Zeitraums nein. -/
theorem abgrenzungsnachweis_grenzen :
    abgrenzungsnachweisRechtzeitig .art5 (argKalender .nein) ⟨2014, 5, 1⟩ none (Datum.toTag ⟨2025, 12, 31⟩) = .ja ∧
    abgrenzungsnachweisRechtzeitig .art5 (argKalender .nein) ⟨2014, 5, 1⟩ none (Datum.toTag ⟨2026, 1, 1⟩) = .nein ∧
    abgrenzungsnachweisRechtzeitig .art5 (argKalender .nein) ⟨2014, 5, 1⟩ (some ⟨2025, 10, 1⟩) (Datum.toTag ⟨2025, 12, 1⟩) = .ja ∧
    abgrenzungsnachweisRechtzeitig .art5 (argKalender .nein) ⟨2014, 5, 1⟩ (some ⟨2025, 10, 1⟩) (Datum.toTag ⟨2025, 12, 2⟩) = .offen ∧
    abgrenzungsnachweisRechtzeitig .art5 (argKalender .nein) ⟨2014, 5, 1⟩ (some ⟨2025, 12, 1⟩) (Datum.toTag ⟨2026, 1, 15⟩) = .offen ∧
    abgrenzungsnachweisRechtzeitig .art5 (argKalender .nein) ⟨2014, 5, 1⟩ (some ⟨2025, 12, 1⟩) (Datum.toTag ⟨2026, 2, 3⟩) = .nein ∧
    abgrenzungsnachweisRechtzeitig .art5 (argKalender .nein) ⟨2011, 12, 31⟩ none (Datum.toTag ⟨2025, 1, 1⟩) = .nein ∧
    abgrenzungsnachweisRechtzeitig .art5 (argKalender .nein) ⟨2017, 3, 1⟩ none (Datum.toTag ⟨2025, 1, 1⟩) = .nein := by
  decide +kernel

/-- § 50 Abs 26 KBGG: Für Geburten ab dem 1. Jänner 2021 bis 31. Dezember 2021 ist § 24a Abs 3 COVID-19-bedingt mit der Maßgabe anzuwenden,
    dass die maßgeblichen Einkünfte aus dem zum Zeitpunkt der Antragstellung geltenden Einkommensteuerbescheid für das Kalenderjahr 2019
    herangezogen werden, wenn sich dadurch ein höherer Tagsatz ergibt. Das Ergebnis ist der Tagsatz in Cent.
    @key p50/abs26 -/
def tagsatzCovid2021Cent (geburt : Datum) (tagsatzNachRegelCent tagsatzNachBescheid2019Cent : Nat) : Nat :=
  if Datum.le ⟨2021, 1, 1⟩ geburt && Datum.le geburt ⟨2021, 12, 31⟩ then max tagsatzNachRegelCent tagsatzNachBescheid2019Cent
  else tagsatzNachRegelCent

/-- Befund: Nur für Geburten des Jahres 2021 gilt der höhere der beiden Tagsätze. -/
theorem covid_grenzen :
    tagsatzCovid2021Cent ⟨2021, 1, 1⟩ 5000 6000 = 6000 ∧ tagsatzCovid2021Cent ⟨2021, 12, 31⟩ 7000 6000 = 7000 ∧
    tagsatzCovid2021Cent ⟨2020, 12, 31⟩ 5000 6000 = 5000 ∧ tagsatzCovid2021Cent ⟨2022, 1, 1⟩ 5000 6000 = 5000 := by decide

/-! ## Eltern-Kind-Pass (§ 50 Abs 38) -/

/-- Die ärztliche Bestätigung der Schwangerschaft, soweit bekannt. -/
inductive Bestaetigung where
  /-- Der Tag der Bestätigung ist nicht bekannt. -/
  | unbekannt
  /-- Es gibt keine ärztlich bestätigte Schwangerschaft (etwa Adoption oder Pflegekind). -/
  | keine
  /-- Die Schwangerschaft wurde an diesem Tag ärztlich bestätigt. -/
  | amTag (tag : Datum)
  deriving DecidableEq, Repr

/-- Ergebnis zu § 50 Abs 38. -/
inductive Abs38 where
  /-- Die Fassung 2023 ist anzuwenden. -/
  | anzuwenden
  /-- Die Fassung 2023 ist nicht anzuwenden; es bleibt bei der alten Regelung. -/
  | nichtAnzuwenden
  /-- Satz 1 greift nicht, die alte Regelung ist aber nach Satz 2 mit 1. Oktober 2026 außer Kraft: nicht geregelt. -/
  | luecke
  /-- Es hängt von der unbekannten Bestätigung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 50 Abs 38 Satz 1 KBGG: § 7 Abs 4 und § 24c Abs 3 idF BGBl I Nr. 82/2023 treten mit 1. Oktober 2026 in Kraft und sind auf die nach dem
    30. September 2026 ärztlich bestätigten Schwangerschaften und die daraus hervorgehenden Kinder sowie auf alle Geburten ab 1. März 2027
    anzuwenden. Satz 2: § 7a samt Überschrift und Abschnitt 9 treten mit 1. Oktober 2026 außer Kraft. Für Geburten von 1. Oktober 2026 bis
    28. Februar 2027 aus einer bis 30. September 2026 bestätigten Schwangerschaft (oder ohne Bestätigung) greift Satz 1 nicht, während die
    alte Regelung außer Kraft ist: Ausgang `luecke`. Ist die Bestätigung unbekannt und liegt die Geburt in diesem Zeitraum, ist der Ausgang
    `offen`. Geburten vor dem 1. Oktober 2026 fallen unter die alte Regelung (Annahme: Die Bestätigung liegt vor der Geburt).
    @key p50/abs38/satz1 -/
def abs38Anzuwenden (bestaetigt : Bestaetigung) (geburt : Datum) : Abs38 :=
  if Datum.le ⟨2027, 3, 1⟩ geburt then .anzuwenden
  else if Datum.lt geburt ⟨2026, 10, 1⟩ then .nichtAnzuwenden
  else
    match bestaetigt with
    | .unbekannt => .offen
    | .keine => .luecke
    | .amTag d => if Datum.lt ⟨2026, 9, 30⟩ d then .anzuwenden else .luecke

/-- Befund: Bestätigung am 30. September 2026 und Geburt Ende Februar 2027: Lücke; am 1. Oktober ja; ab 1. März 2027 jede Geburt; vor dem
    1. Oktober 2026 die alte Regelung; unbekannte Bestätigung offen, aber nur im Zwischenzeitraum. -/
theorem abs38_grenzen :
    abs38Anzuwenden (.amTag ⟨2026, 9, 30⟩) ⟨2027, 2, 28⟩ = .luecke ∧ abs38Anzuwenden (.amTag ⟨2026, 10, 1⟩) ⟨2027, 2, 28⟩ = .anzuwenden ∧
    abs38Anzuwenden .keine ⟨2027, 2, 28⟩ = .luecke ∧ abs38Anzuwenden .keine ⟨2027, 3, 1⟩ = .anzuwenden ∧
    abs38Anzuwenden (.amTag ⟨2026, 9, 30⟩) ⟨2027, 3, 1⟩ = .anzuwenden ∧
    abs38Anzuwenden .unbekannt ⟨2027, 2, 28⟩ = .offen ∧ abs38Anzuwenden .unbekannt ⟨2026, 10, 1⟩ = .offen ∧
    abs38Anzuwenden .unbekannt ⟨2026, 9, 30⟩ = .nichtAnzuwenden ∧ abs38Anzuwenden .unbekannt ⟨2027, 3, 1⟩ = .anzuwenden ∧
    abs38Anzuwenden (.amTag ⟨2026, 8, 1⟩) ⟨2026, 9, 30⟩ = .nichtAnzuwenden ∧ abs38Anzuwenden (.amTag ⟨2026, 8, 1⟩) ⟨2026, 10, 1⟩ = .luecke := by decide

/-! ## Heute noch wirkende Stichtage (§ 50 Abs 12, 37 und 43) -/

/-- § 50 Abs 12 KBGG: § 33 Abs 1 idF BGBl I Nr. 35/2014 tritt mit 31. März 2012 in Kraft (rückwirkend). Der erste Tag der Geltung. -/
def abs12InKraftAb : Datum := ⟨2012, 3, 31⟩

/-- § 50 Abs 12 KBGG: Gilt § 33 Abs 1 idF BGBl I Nr. 35/2014 an einem Tag?
    @key p50/abs12 -/
def abs12Gilt (tag : Datum) : Bool := Datum.le abs12InKraftAb tag

/-- § 50 Abs 43 KBGG: § 6 Abs 1 und § 24a Abs 1a idF BGBl I Nr. 64/2024 treten rückwirkend mit 1. September 2022 in Kraft. Gilt die Fassung an
    einem Tag?
    @key p50/abs43 -/
def abs43Gilt (tag : Datum) : Bool := Datum.le ⟨2022, 9, 1⟩ tag

/-- § 50 Abs 37 Satz 1 KBGG: Die Bestimmungen idF BGBl I Nr. 82/2023 treten mit 1. Jänner 2024 in Kraft und sind auch auf alle Personen
    anzuwenden, die sich mit Stichtag 1. Jänner 2024 im Mutter-Kind-Pass-Untersuchungsprogramm befinden. `fallBeginn`: Beginn des Falls (etwa
    Tag der Bestätigung der Schwangerschaft); `imProgrammAmStichtag`: Die Person befand sich am 1. Jänner 2024 im Programm. Annahme: Für Fälle mit
    Beginn ab 1. Jänner 2024 gilt die Fassung ohnehin; für frühere Fälle nur bei Zugehörigkeit zum Programm am Stichtag.
    @key p50/abs37/satz1 -/
def abs37Anzuwenden (fallBeginn : Datum) (imProgrammAmStichtag : Bool) : Bool :=
  Datum.le ⟨2024, 1, 1⟩ fallBeginn || imProgrammAmStichtag

/-- Befund: Beidseitige Grenzfälle der drei Stichtage. -/
theorem stichtage_abs12_37_43 :
    abs12Gilt ⟨2012, 3, 30⟩ = false ∧ abs12Gilt ⟨2012, 3, 31⟩ = true ∧
    abs43Gilt ⟨2022, 8, 31⟩ = false ∧ abs43Gilt ⟨2022, 9, 1⟩ = true ∧
    abs37Anzuwenden ⟨2023, 12, 31⟩ false = false ∧ abs37Anzuwenden ⟨2023, 12, 31⟩ true = true ∧
    abs37Anzuwenden ⟨2024, 1, 1⟩ false = true := by decide

/-! ## Aussetzung der Anpassung (§ 50 Abs 47, § 51 Abs 1, § 33 Abs 6) -/

/-- § 51 Abs 1 KBGG: § 3 Abs 1a, § 24a Abs 2a und § 33 Abs 6 sowie § 24d Abs 1 zweiter bis vierter Satz kommen für die Kalenderjahre 2026 bis
    2028 nicht zur Anwendung. Die Anpassung wirkt ab 1. Jänner eines jeden Jahres (§ 3 Abs 1a Satz 1); die Aussetzung betrifft daher die
    Anpassungen mit Wirksamkeit am 1. Jänner 2026, 2027 und 2028.
    @key p51/abs1 -/
def ausgesetztNachParagraph51 (jahr : Nat) : Bool := decide (2026 ≤ jahr) && decide (jahr ≤ 2028)

/-- § 50 Abs 47 KBGG (BGBl I Nr. 11/2025): dieselben Bestimmungen kommen für die Kalenderjahre 2026 und 2027 nicht zur Anwendung.
    @key p50/abs47 -/
def ausgesetztNachParagraph50Abs47 (jahr : Nat) : Bool := decide (2026 ≤ jahr) && decide (jahr ≤ 2027)

/-- Befund: Die ältere Aussetzung (2026 und 2027) ist in der späteren (2026 bis 2028) enthalten; beide nennen dieselben Bestimmungen, sie
    widersprechen sich nicht, § 51 Abs 1 reicht ein Jahr weiter. Beidseitige Grenzfälle. -/
theorem aussetzung_grenzen :
    (∀ j, ausgesetztNachParagraph50Abs47 j = true → ausgesetztNachParagraph51 j = true) ∧
    ausgesetztNachParagraph51 2025 = false ∧ ausgesetztNachParagraph51 2026 = true ∧ ausgesetztNachParagraph51 2028 = true ∧
    ausgesetztNachParagraph51 2029 = false ∧ ausgesetztNachParagraph50Abs47 2027 = true ∧ ausgesetztNachParagraph50Abs47 2028 = false := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide, by decide⟩
  intro j h
  simp only [ausgesetztNachParagraph50Abs47, ausgesetztNachParagraph51, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- § 3 Abs 1a, § 24a Abs 2a, § 24d Abs 1 KBGG: Der Betrag (Cent) mit Wirksamkeit ab 1. Jänner des Jahres `jahr` ist der am 31. Dezember des
    Vorjahres geltende Betrag `basisCent`, vervielfacht mit dem Anpassungsfaktor (§ 108f ASVG, Bruch aus Zähler und Nenner, Eingabe) und
    kaufmännisch auf Cent gerundet; die Anpassung erfolgt erstmals für Bezugszeiträume ab 1. Jänner 2023 (§ 50 Abs 31), in den Jahren der
    Aussetzung bleibt der Betrag unverändert.
    @key p50/abs31 -/
def betragAb1Jaenner (basisCent jahr faktorZaehler faktorNenner : Nat) : Nat :=
  if jahr < 2023 || ausgesetztNachParagraph51 jahr then basisCent
  else AustrianLawLean.KBGG.AuszahlungLeistungen.rundeKaufmaennisch (basisCent * faktorZaehler) faktorNenner

/-- Befund (Beträge nach der geltenden Fassung am 16. Dezember 2026): In den Jahren 2026 bis 2028 bleiben das Kinderbetreuungsgeld
    (41,14 Euro, 4114 Cent) und der Höchstbetrag nach § 24a Abs 2 (80,12 Euro, 8012 Cent) unverändert, gleichgültig welcher Faktor angegeben
    wird; vor 2023 gab es keine Anpassung, in den anderen Jahren wird mit dem Faktor angepasst (Beispiel 1,030: 4237 und 8252 Cent;
    reine Formelbeispiele: Die Rechnungen für 2022, 2023 und 2025 gehen vom heutigen Betrag 4114 aus und geben keine Gesetzesbeträge wieder;
    der Betrag für 2025 steht nach § 50 Abs 46 im Gesetzestext, ein Gesetzesbetrag für 2023 wird hier nicht behauptet). -/
theorem betraege_2026_bis_2029 :
    betragAb1Jaenner 4114 2026 1030 1000 = 4114 ∧ betragAb1Jaenner 8012 2026 1030 1000 = 8012 ∧
    betragAb1Jaenner 4114 2027 5 1 = 4114 ∧ betragAb1Jaenner 4114 2028 1030 1000 = 4114 ∧ betragAb1Jaenner 8012 2028 7 3 = 8012 ∧
    betragAb1Jaenner 4114 2029 1030 1000 = 4237 ∧ betragAb1Jaenner 8012 2029 1030 1000 = 8252 ∧
    betragAb1Jaenner 4114 2022 1030 1000 = 4114 ∧ betragAb1Jaenner 4114 2023 1030 1000 = 4237 ∧
    betragAb1Jaenner 4114 2025 1030 1000 = 4237 := by decide

/-- Zwei Lesarten dazu, was „für die Kalenderjahre 2026 bis 2028“ bei § 33 Abs 6 meint. -/
inductive Lesart where
  /-- Die Jahre sind die Jahre, für die die Beträge gelten (Wirksamkeit am 1. Jänner): Die Verordnung für das Jahr 2029 ist bis 15. November 2028
      zu erlassen, die für 2026 bis 2028 entfallen. -/
  | jahrDerWirksamkeit
  /-- Die Jahre sind die Jahre, in denen die Verordnungspflicht zu erfüllen wäre (Kundmachung bis 15. November): Die Verordnungen im Jahr 2025
      sind zu erlassen, die in den Jahren 2026 bis 2028 entfallen. -/
  | jahrDerKundmachung
  deriving DecidableEq, Repr

/-- § 33 Abs 6 in Verbindung mit § 51 Abs 1: Besteht im Jahr `kundmachungsjahr` die Pflicht, die vervielfachten Beträge für das folgende Jahr
    bis 15. November kundzumachen? Je nach Lesart ist das Jahr der Wirksamkeit (`kundmachungsjahr + 1`) oder das Jahr der Kundmachung
    maßgeblich. -/
def verordnungspflicht (l : Lesart) (kundmachungsjahr : Nat) : Bool :=
  match l with
  | .jahrDerWirksamkeit => !ausgesetztNachParagraph51 (kundmachungsjahr + 1)
  | .jahrDerKundmachung => !ausgesetztNachParagraph51 kundmachungsjahr

/-- Befund: Die Lesarten weichen genau in den Jahren 2025 und 2028 ab: In der ersten Lesart entfällt die Verordnung 2025 (für 2026) und ist
    2028 (für 2029) zu erlassen, in der zweiten ist es umgekehrt. In den anderen Jahren stimmen sie überein. Das Modell entscheidet nicht. -/
theorem lesarten_weichen_2025_und_2028_ab :
    verordnungspflicht .jahrDerWirksamkeit 2025 = false ∧ verordnungspflicht .jahrDerKundmachung 2025 = true ∧
    verordnungspflicht .jahrDerWirksamkeit 2028 = true ∧ verordnungspflicht .jahrDerKundmachung 2028 = false ∧
    verordnungspflicht .jahrDerWirksamkeit 2026 = false ∧ verordnungspflicht .jahrDerKundmachung 2026 = false ∧
    verordnungspflicht .jahrDerWirksamkeit 2027 = false ∧ verordnungspflicht .jahrDerKundmachung 2027 = false ∧
    verordnungspflicht .jahrDerWirksamkeit 2029 = true ∧ verordnungspflicht .jahrDerKundmachung 2029 = true ∧
    verordnungspflicht .jahrDerWirksamkeit 2024 = true ∧ verordnungspflicht .jahrDerKundmachung 2024 = true := by decide

/-! ## Vertriebene (§ 50 Abs 30, § 51 Abs 2 bis 5) -/

/-- Zwei Lesarten dazu, ob ein genannter Tag der erste Tag ohne die Regel oder noch ein Tag mit ihr ist (Beendigung des Aufenthaltsrechts,
    spätestens jedoch 30. Juni 2026). -/
inductive Ende where
  /-- Mit dem genannten Tag tritt die Regel außer Kraft: Er ist der erste Tag ohne sie. -/
  | ersterTagOhneRegel
  /-- Mit Ablauf des genannten Tages tritt die Regel außer Kraft: Er ist der letzte Tag mit ihr. -/
  | letzterTagMitRegel
  deriving DecidableEq, Repr

/-- § 50 Abs 30 KBGG: § 2 Abs 1 Z 5 lit c und d sowie § 50 Abs 29 und 30 (BGBl I Nr. 154/2022) treten rückwirkend mit 12. März 2022 in Kraft
    und mit dem Tag der Beendigung des Aufenthaltsrechts nach § 4 Vertriebenen-VO, spätestens jedoch mit 30. Juni 2026, außer Kraft. Gilt
    die Regel an einem Tag? `endeAufenthaltsrecht`: Tag der Beendigung (`none`: nicht beendet).
    @key p50/abs30 -/
def vertriebenenregelBis2026Gilt (e : Ende) (endeAufenthaltsrecht : Option Datum) (tag : Datum) : Bool :=
  let grenze : Datum :=
    match endeAufenthaltsrecht with
    | some d => if Datum.lt d ⟨2026, 6, 30⟩ then d else ⟨2026, 6, 30⟩
    | none => ⟨2026, 6, 30⟩
  Datum.le ⟨2022, 3, 12⟩ tag &&
    (match e with
     | .ersterTagOhneRegel => Datum.lt tag grenze
     | .letzterTagMitRegel => Datum.le tag grenze)

/-- § 51 Abs 3 und 5 KBGG: § 51 Abs 3 tritt mit 1. Juli 2026 in Kraft und mit dem Tag der Beendigung des Aufenthaltsrechts nach § 4 VertriebenenVO
    außer Kraft. Gilt die Regel an einem Tag?
    @key p51/abs5 -/
def vertriebenenregelAb2026Gilt (e : Ende) (endeAufenthaltsrecht : Option Datum) (tag : Datum) : Bool :=
  Datum.le ⟨2026, 7, 1⟩ tag &&
    (match endeAufenthaltsrecht with
     | none => true
     | some d =>
       match e with
       | .ersterTagOhneRegel => Datum.lt tag d
       | .letzterTagMitRegel => Datum.le tag d)

/-- § 51 Abs 3 KBGG: Personen, denen aufgrund der Vertriebenen-Verordnung ein vorübergehendes Aufenthaltsrecht zukommt, haben während ihres
    Aufenthaltes im Bundesgebiet im Sinne der Vertriebenen-Verordnung den Mittelpunkt ihrer Lebensinteressen im Bundesgebiet (§ 2 Abs 1
    Z 4). Die Wirkung der Regel hängt vom Tag ab (§ 51 Abs 5). Für andere Personen sagt die Regel nichts; die Wertung kommt von außen.
    @key p51/abs3 -/
def mittelpunktImBundesgebiet (regelGilt aufenthaltsrechtNachVertriebenenVO aufenthaltImBundesgebiet : Bool) (sonst : Wertung) : Wertung :=
  if regelGilt && aufenthaltsrechtNachVertriebenenVO && aufenthaltImBundesgebiet then .ja else sonst

/-- Befund: Die Fiktion setzt Regelgeltung, Aufenthaltsrecht und Aufenthalt voraus; sonst bleibt es bei der anderen Wertung. -/
theorem mittelpunkt_beispiele :
    mittelpunktImBundesgebiet true true true .nein = .ja ∧ mittelpunktImBundesgebiet true true true .offen = .ja ∧
    mittelpunktImBundesgebiet false true true .offen = .offen ∧ mittelpunktImBundesgebiet true false true .nein = .nein ∧
    mittelpunktImBundesgebiet true true false .offen = .offen := by decide

/-- Befund: Je nach Lesart des Außerkrafttretens am 30. Juni 2026 bleibt entweder ein Tag ohne Regel (30. Juni 2026) zwischen der alten Regel
    und § 51 Abs 3, oder die beiden schließen nahtlos an. Das Modell entscheidet nicht. -/
theorem vertriebenenregeln_luecke_oder_nahtlos :
    (vertriebenenregelBis2026Gilt .ersterTagOhneRegel none ⟨2026, 6, 29⟩ = true ∧
      vertriebenenregelBis2026Gilt .ersterTagOhneRegel none ⟨2026, 6, 30⟩ = false ∧
      vertriebenenregelAb2026Gilt .ersterTagOhneRegel none ⟨2026, 6, 30⟩ = false ∧
      vertriebenenregelAb2026Gilt .ersterTagOhneRegel none ⟨2026, 7, 1⟩ = true) ∧
    (vertriebenenregelBis2026Gilt .letzterTagMitRegel none ⟨2026, 6, 30⟩ = true ∧
      vertriebenenregelBis2026Gilt .letzterTagMitRegel none ⟨2026, 7, 1⟩ = false ∧
      vertriebenenregelAb2026Gilt .letzterTagMitRegel none ⟨2026, 7, 1⟩ = true) ∧
    vertriebenenregelBis2026Gilt .ersterTagOhneRegel none ⟨2022, 3, 11⟩ = false ∧
    vertriebenenregelBis2026Gilt .ersterTagOhneRegel none ⟨2022, 3, 12⟩ = true ∧
    vertriebenenregelBis2026Gilt .ersterTagOhneRegel (some ⟨2025, 5, 5⟩) ⟨2025, 5, 4⟩ = true ∧
    vertriebenenregelBis2026Gilt .ersterTagOhneRegel (some ⟨2025, 5, 5⟩) ⟨2025, 5, 5⟩ = false ∧
    vertriebenenregelAb2026Gilt .ersterTagOhneRegel (some ⟨2026, 8, 1⟩) ⟨2026, 7, 31⟩ = true ∧
    vertriebenenregelAb2026Gilt .ersterTagOhneRegel (some ⟨2026, 8, 1⟩) ⟨2026, 8, 1⟩ = false ∧
    vertriebenenregelAb2026Gilt .letzterTagMitRegel (some ⟨2026, 8, 1⟩) ⟨2026, 8, 1⟩ = true := by decide

/-- § 51 Abs 2 und 4 KBGG: Ab wann gilt eine Bestimmung? § 51 Abs 1 idF BGBl I Nr. 62/2026 tritt mit dem auf die Kundmachung folgenden Tag in
    Kraft (Abs 2; der Tag der Kundmachung ist Eingabe), § 2 Abs 1 Z 5 lit c idF BGBl I Nr. 84/2026 mit 12. Juni 2026 (Abs 4).
    @key p51/abs2
    @key p51/abs4 -/
def inKraftAb (beginn tag : Datum) : Bool := Datum.le beginn tag

/-- Der Tag, ab dem § 51 Abs 1 idF BGBl I Nr. 62/2026 gilt: der Tag nach der Kundmachung. -/
def paragraph51Abs1InKraftAb (kundmachung : Datum) : Datum := Datum.folgetag kundmachung

/-- Befund: Beidseitige Grenzfälle: Am Tag der Kundmachung gilt die Bestimmung noch nicht, am Tag danach schon; § 2 Abs 1 Z 5 lit c ab 12. Juni
    2026. -/
theorem inkraft_grenzen :
    inKraftAb (paragraph51Abs1InKraftAb ⟨2026, 7, 31⟩) ⟨2026, 7, 31⟩ = false ∧ inKraftAb (paragraph51Abs1InKraftAb ⟨2026, 7, 31⟩) ⟨2026, 8, 1⟩ = true ∧
    paragraph51Abs1InKraftAb ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ ∧
    inKraftAb ⟨2026, 6, 12⟩ ⟨2026, 6, 11⟩ = false ∧ inKraftAb ⟨2026, 6, 12⟩ ⟨2026, 6, 12⟩ = true := by decide

/-- Befund: Ränder und Mitte der Stichtage in Abs 12, Abs 24, Abs 26 und Abs 47 sowie die Verschränkung mit dem Ende des Aufenthaltsrechts. -/
theorem stichtage_raender :
    rueckwirkenderAntragMoeglich .art5 (argKalender .nein) ⟨2006, 1, 1⟩ (Datum.toTag ⟨2007, 7, 1⟩) = .ja ∧
    rueckwirkenderAntragMoeglich .art5 (argKalender .nein) ⟨2006, 12, 31⟩ (Datum.toTag ⟨2007, 7, 1⟩) = .ja ∧
    rueckwirkenderAntragMoeglich .abgb903 (argKalender .nein) ⟨2006, 6, 1⟩ (Datum.toTag ⟨2007, 7, 2⟩) = .ja ∧
    rueckwirkenderAntragMoeglich .abgb903 (argKalender .nein) ⟨2006, 6, 1⟩ (Datum.toTag ⟨2007, 7, 3⟩) = .nein ∧
    rueckwirkenderAntragMoeglich .zpo126 (argKalender .nein) ⟨2006, 6, 1⟩ (Datum.toTag ⟨2007, 7, 2⟩) = .ja ∧
    rueckwirkenderAntragMoeglich .avg33 (argKalender .nein) ⟨2006, 6, 1⟩ (Datum.toTag ⟨2007, 7, 3⟩) = .nein ∧
    abgrenzungsnachweisRechtzeitig .art5 (argKalender .nein) ⟨2012, 1, 1⟩ none (Datum.toTag ⟨2025, 12, 31⟩) = .ja ∧
    abgrenzungsnachweisRechtzeitig .art5 (argKalender .nein) ⟨2012, 6, 1⟩ none (Datum.toTag ⟨2025, 12, 31⟩) = .ja ∧
    abgrenzungsnachweisRechtzeitig .art5 (argKalender .nein) ⟨2016, 6, 1⟩ none (Datum.toTag ⟨2025, 12, 31⟩) = .ja ∧
    abgrenzungsnachweisRechtzeitig .art5 (argKalender .nein) ⟨2017, 2, 27⟩ none (Datum.toTag ⟨2025, 12, 31⟩) = .ja ∧
    abgrenzungsnachweisRechtzeitig .art5 (argKalender .nein) ⟨2017, 2, 28⟩ none (Datum.toTag ⟨2025, 12, 31⟩) = .ja := by
  decide +kernel

/-- Befund: Weitere Grenzfälle zu Abs 26, Abs 47 und zu den Vertriebenen-Regeln mit Ende des Aufenthaltsrechts. -/
theorem stichtage_weitere :
    tagsatzCovid2021Cent ⟨2021, 12, 31⟩ 5000 6000 = 6000 ∧ tagsatzCovid2021Cent ⟨2021, 1, 1⟩ 5000 6000 = 6000 ∧
    ausgesetztNachParagraph50Abs47 2025 = false ∧ ausgesetztNachParagraph50Abs47 2026 = true ∧
    vertriebenenregelBis2026Gilt .ersterTagOhneRegel (some ⟨2026, 6, 29⟩) ⟨2026, 6, 29⟩ = false ∧
    vertriebenenregelBis2026Gilt .ersterTagOhneRegel (some ⟨2026, 6, 29⟩) ⟨2026, 6, 28⟩ = true ∧
    vertriebenenregelBis2026Gilt .ersterTagOhneRegel (some ⟨2026, 7, 15⟩) ⟨2026, 6, 29⟩ = true ∧
    vertriebenenregelBis2026Gilt .ersterTagOhneRegel (some ⟨2026, 7, 15⟩) ⟨2026, 6, 30⟩ = false ∧
    vertriebenenregelBis2026Gilt .ersterTagOhneRegel (some ⟨2025, 8, 1⟩) ⟨2025, 7, 31⟩ = true ∧
    vertriebenenregelBis2026Gilt .ersterTagOhneRegel (some ⟨2025, 8, 1⟩) ⟨2025, 8, 1⟩ = false ∧
    vertriebenenregelAb2026Gilt .letzterTagMitRegel (some ⟨2026, 8, 1⟩) ⟨2026, 7, 31⟩ = true ∧
    vertriebenenregelAb2026Gilt .letzterTagMitRegel (some ⟨2026, 8, 1⟩) ⟨2026, 8, 2⟩ = false := by
  decide +kernel

end AustrianLawLean.KBGG.InkrafttretenUebergangValorisierung
