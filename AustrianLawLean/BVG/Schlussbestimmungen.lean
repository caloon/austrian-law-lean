import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Schlussbestimmungen des B-VG: Erlassung neuer Gesetze, Vollziehung und Anlage 1 (Art 150, 152, Anl. 1 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 150 (`NOR12015145`), Art. 152 (`NOR12013625`), Anl. 1 (`NOR40139720`).

Das Modul erfasst die einzige Rechenregel dieser Stellen, die zeitliche Regel für Gesetze, die erst einer neuen Fassung
bundesverfassungsgesetzlicher Bestimmungen entsprechen (Art 150 Abs 2), und die Betrauung der Bundesregierung mit der Vollziehung
(Art 152). Die Anlage 1 ist eine reine Aufzählung von Kollegialbehörden mit richterlichem Einschlag und steht ohne Rechenregel.

Zitate:
* **Art. 150 B-VG:**
  * Art 150 Abs 1: „Der Übergang zu der durch dieses Gesetz eingeführten bundesstaatlichen Verfassung wird durch ein eigenes, zugleich mit diesem Gesetz in Kraft tretendes Verfassungsgesetz geregelt.“
  * Art 150 Abs 2 Satz 1: „Gesetze, die erst einer neuen Fassung bundesverfassungsgesetzlicher Bestimmungen entsprechen, dürfen von der Kundmachung des die Änderung bewirkenden Bundesverfassungsgesetzes an erlassen werden.“
  * Art 150 Abs 2 Satz 2: „Sie dürfen jedoch nicht vor dem Inkrafttreten der neuen bundesverfassungsgesetzlichen Bestimmungen in Kraft treten, soweit sie nicht lediglich Maßnahmen vorsehen, die für ihre mit dem Inkrafttreten der neuen bundesverfassungsgesetzlichen Bestimmungen beginnende Vollziehung erforderlich sind.“
* **Art. 152 B-VG:**
  * Art 152: „Mit der Vollziehung dieses Bundesverfassungsgesetzes ist die Bundesregierung betraut.“
* **Anl. 1 B-VG:**
  * Anl 1 Z 1: „Berufungssenat in Ordnungsstrafsachen gemäß § 168 Abs. 1 der Notariatsordnung (NO), RGBl. Nr. 75/1871;“
  * Anl 1 Z 2: „Kommission gemäß § 7 Abs. 1 des Verfassungsgesetzes vom 8. Mai 1945, über das Verbot der NSDAP (Verbotsgesetz 1947), StGBl. Nr. 13/1945;“
  * Anl 1 Z 3: „Landesagrarsenate gemäß § 5 Abs. 1 des Agrarbehördengesetzes 1950, BGBl. Nr. 1/1951;“
  * Anl 1 Z 4: „Oberster Agrarsenat gemäß § 6 Abs. 1 des Agrarbehördengesetzes 1950, BGBl. Nr. 1/1951;“
  * Anl 1 Z 5: „Landesberufungskommissionen gemäß § 345 Abs. 1 des Bundesgesetzes vom 9. September 1955 über die Allgemeine Sozialversicherung (Allgemeines Sozialversicherungsgesetz – ASVG.), BGBl. Nr. 189;“
  * Anl 1 Z 6: „Bundesschiedskommission gemäß § 346 Abs. 1 des Bundesgesetzes vom 9. September 1955 über die Allgemeine Sozialversicherung (Allgemeines Sozialversicherungsgesetz – ASVG.), BGBl. Nr. 189;“
  * Anl 1 Z 7: „Unabhängige Heilmittelkommission gemäß § 351h Abs. 1 des Bundesgesetzes vom 9. September 1955 über die Allgemeine Sozialversicherung (Allgemeines Sozialversicherungsgesetz – ASVG.), BGBl. Nr. 189;“
  * Anl 1 Z 8: „Schienen-Control Kommission gemäß § 81 Abs. 1 des Bundesgesetzes über Eisenbahnen, Schienenfahrzeuge auf Eisenbahnen und den Verkehr auf Eisenbahnen (Eisenbahngesetz 1957 – EisbG), BGBl. Nr. 60;“
  * Anl 1 Z 9: „Bundesentschädigungskommission gemäß § 20 Abs. 1 des Bundesgesetzes vom 25. Juni 1958 über die Gewährung von Entschädigungen für Schäden, die im Zusammenhang mit der Besetzung Österreichs entstanden sind (Besatzungsschädengesetz), BGBl. Nr. 126;“
  * Anl 1 Z 10: „Kommission zur Abgeltung von Ansprüchen nach dem Siebenten Rückstellungsgesetz gemäß § 7 Abs. 1 des Bundesgesetzes vom 12. Dezember 1963, betreffend die Abgeltung gewisser Ansprüche aus Dienstverhältnissen in der Privatwirtschaft, BGBl. Nr. 319;“
  * Anl 1 Z 11: „Bundesverteilungskommission gemäß § 17 des Bundesgesetzes vom 18. März 1964 über die Verwendung der zufließenden Mittel aus dem Vertrag zwischen der Republik Österreich und der Volksrepublik Bulgarien zur Regelung offener finanzieller Fragen (Verteilungsgesetz Bulgarien), BGBl. Nr. 129;“
  * Anl 1 Z 12: „Personalvertretungs-Aufsichtskommission beim Bundeskanzleramt gemäß § 39 Abs. 1 des Bundesgesetzes vom 10. März 1967 über die Personalvertretung bei den Dienststellen des Bundes (Bundes-Personalvertretungsgesetz – PVG), BGBl. Nr. 133;“
  * Anl 1 Z 13: „Disziplinarsenat gemäß § 49 des Bundesgesetzes vom 7. Juni 1967, mit dem der Patentanwaltsberuf geregelt wird (Patentanwaltsgesetz), BGBl. Nr. 214;“
  * Anl 1 Z 14: „Vollzugskammern gemäß § 11a des Bundesgesetzes vom 26. März 1969 über den Vollzug der Freiheitsstrafen und der mit Freiheitsentziehung verbundenen vorbeugenden Maßnahmen (Strafvollzugsgesetz – StVG), BGBl. Nr. 144;“
  * Anl 1 Z 15: „Berufungskommission gemäß § 13a des Behinderteneinstellungsgesetzes (BEinstG), BGBl. Nr. 22/1970;“
  * Anl 1 Z 16: „Oberster Patent- und Markensenat gemäß § 74 Abs. 1 des Patentgesetzes 1970, BGBl. Nr. 259;“
  * Anl 1 Z 17: „Berufungskommission gemäß § 41a des Bundesgesetzes vom 27. Juni 1979 über das Dienstrecht der Beamten (Beamten-Dienstrechtsgesetz 1979 – BDG 1979), BGBl. Nr. 333;“
  * Anl 1 Z 18: „Disziplinaroberkommission gemäß § 99 Abs. 1 des Bundesgesetzes vom 27. Juni 1979 über das Dienstrecht der Beamten (Beamten-Dienstrechtsgesetz 1979 – BDG 1979), BGBl. Nr. 333;“
  * Anl 1 Z 19: „Zivildienstbeschwerderat gemäß § 43 Abs. 1 des Bundesgesetzes über den Zivildienst (Zivildienstgesetz 1986 – ZDG), BGBl. Nr. 679;“
  * Anl 1 Z 20: „Berufungssenat gemäß § 64 Abs. 2 des Bundesgesetzes vom 8. November 1989 über die Wertpapier- und allgemeinen Warenbörsen und über die Abänderung des Börsesensale-Gesetzes 1949 und der Börsegesetz-Novelle 1903 (Börsegesetz 1989 – BörseG), BGBl. Nr. 555;“
  * Anl 1 Z 21: „Oberste Berufungs- und Disziplinarkommission gemäß § 59 Abs. 1 des Bundesgesetzes vom 28. Juni 1990 über das Disziplinarrecht der Rechtsanwälte und Rechtsanwaltsanwärter (Disziplinarstatut für Rechtsanwälte und Rechtsanwaltsanwärter – DSt) sowie über Änderungen der Rechtsanwaltsordnung, der Zivilprozeßordnung und der Strafprozessordnung, BGBl. Nr. 474;“
  * Anl 1 Z 22: „Berufungskommission in Disziplinarangelegenheiten gemäß § 58 Abs. 1 des Bundesgesetzes über die Kammern der Architekten und Ingenieurkonsulenten (Ziviltechnikerkammergesetz 1993 – ZTKG), BGBl. Nr. 157/1994;“
  * Anl 1 Z 23: „Disziplinarsenat der Österreichischen Ärztekammer beim Bundesministerium für Gesundheit gemäß § 180 Abs. 1 des Bundesgesetzes, mit dem ein Bundesgesetz über die Ausübung des ärztlichen Berufes und die Standesvertretung der Ärzte (Ärztegesetz 1998 – ÄrzteG 1998) erlassen und das Ausbildungsvorbehaltsgesetz geändert wird, BGBl. I Nr. 169;“
  * Anl 1 Z 24: „Disziplinaroberrat der Kammer der Wirtschaftstreuhänder gemäß § 121 des Bundesgesetzes über die Wirtschaftstreuhandberufe (Wirtschaftstreuhandberufsgesetz – WTBG), BGBl. I Nr. 58/1999;“
  * Anl 1 Z 25: „Datenschutzkommission gemäß § 35 Abs. 1 des Bundesgesetzes über den Schutz personenbezogener Daten (Datenschutzgesetz 2000 – DSG 2000), BGBl. I Nr. 165/1999;“
  * Anl 1 Z 26: „Unabhängiger Umweltsenat gemäß § 1 Abs. 1 des Bundesgesetzes über den Umweltsenat (USG 2000), BGBl. I Nr. 114;“
  * Anl 1 Z 27: „Bundeskommunikationssenat gemäß § 1 Abs. 2 des Bundesgesetzes über die Einrichtung einer Kommunikationsbehörde Austria ( … KommAustria … ) und eines Bundeskommunikationssenates (KommAustria-Gesetz – KOG), BGBl. I Nr. 32/2001;“
  * Anl 1 Z 28: „Disziplinarberufungssenat gemäß § 58 Abs. 1 des Bundesgesetzes über die Österreichische Apothekerkammer (Apothekerkammergesetz 2001), BGBl. I Nr. 111;“
  * Anl 1 Z 29: „Disziplinaroberkommission gemäß § 15 Abs. 1 Z 2 des Heeresdisziplinargesetzes 2002 – HDG 2002, BGBl. I Nr. 167;“
  * Anl 1 Z 30: „Einsatzstraforgane gemäß § 82 Abs. 1 des Heeresdisziplinargesetzes 2002 – HDG 2002, BGBl. I Nr. 167;“
  * Anl 1 Z 31: „Qualitätskontrollbehörde gemäß § 20 Abs. 1 des Bundesgesetzes über die Qualitätssicherung bei Abschlussprüfungen (Abschlussprüfungs-Qualitätssicherungsgesetz – A-QSG), BGBl. I Nr. 84/2005;“
  * Anl 1 Z 32: „Disziplinarsenat der Österreichischen Zahnärztekammer gemäß § 65 Abs. 1 Z 1 des Bundesgesetzes über die Standesvertretung der Angehörigen des zahnärztlichen Berufs und des Dentistenberufs (Zahnärztekammergesetz – ZÄKG), BGBl. I Nr. 154/2005;“
  * Anl 1 Z 33: „Urheberrechtssenat gemäß § 30 Abs. 1 des Bundesgesetzes über Verwertungsgesellschaften (Verwertungsgesellschaftengesetz 2006 – VerwGesG 2006), BGBl. I Nr. 9.“
  * Anl 1 Z 1 Satz 1: „Leistungsfeststellungsoberkommission für Landeslehrer für allgemeinbildende Pflichtschulen gemäß § 10 Abs. 1 des Gesetzes über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrerinnen und Landeslehrer für öffentliche Pflichtschulen im Burgenland (Burgenländisches Landeslehrerinnen und -lehrer Diensthoheitsgesetz 1995 – Bgld.“
  * Anl 1 Z 1 Satz 2: „LDHG), LGBl. Nr. 62;“
  * Anl 1 Z 2 Satz 1: „Leistungsfeststellungsoberkommission für Landeslehrer für Berufsschulen gemäß § 11 Abs. 1 des Gesetzes über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrerinnen und Landeslehrer für öffentliche Pflichtschulen im Burgenland (Burgenländisches Landeslehrerinnen und -lehrer Diensthoheitsgesetz 1995 – Bgld.“
  * Anl 1 Z 2 Satz 2: „LDHG), LGBl. Nr. 62;“
  * Anl 1 Z 3 Satz 1: „Disziplinaroberkommission für Landeslehrer für allgemeinbildende Pflichtschulen gemäß § 14 Abs. 1 des Gesetzes über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrerinnen und Landeslehrer für öffentliche Pflichtschulen im Burgenland (Burgenländisches Landeslehrerinnen und -lehrer Diensthoheitsgesetz 1995 – Bgld.“
  * Anl 1 Z 3 Satz 2: „LDHG), LGBl. Nr. 62;“
  * Anl 1 Z 4 Satz 1: „Disziplinaroberkommission für Landeslehrer für Berufsschulen gemäß § 15 Abs. 1 des Gesetzes über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrerinnen und Landeslehrer für öffentliche Pflichtschulen im Burgenland (Burgenländisches Landeslehrerinnen und -lehrer Diensthoheitsgesetz 1995 – Bgld.“
  * Anl 1 Z 4 Satz 2: „LDHG), LGBl. Nr. 62;“
  * Anl 1 Z 5: „Disziplinaroberkommission gemäß § 117 Abs. 1 des Gesetzes vom 20. November 1997 über das Dienstrecht der Landesbeamten (Burgenländisches Landesbeamten-Dienstrechtsgesetz 1997 – LBDG 1997), LGBl. Nr. 17/1998.“
  * Anl 1 Z 1: „Leistungsfeststellungsoberkommission gemäß § 2 Abs. 2 des Gesetzes vom 28. Juni 1968 über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für öffentliche land- und forstwirtschaftliche Berufs- und Fachschulen (Land- und forstwirtschaftliches Landeslehrer-Diensthoheitsgesetz – K-LLDHG), LGBl. Nr. 62;“
  * Anl 1 Z 2: „Disziplinaroberkommission gemäß § 3 Abs. 2 des Gesetzes vom 28. Juni 1968 über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für öffentliche land- und forstwirtschaftliche Berufs- und Fachschulen (Land- und forstwirtschaftliches Landeslehrer-Diensthoheitsgesetz – K-LLDHG), LGBl. Nr. 62;“
  * Anl 1 Z 3: „Leistungsfeststellungsoberkommission gemäß § 16 Abs. 3 des Kärntner Gemeindebedienstetengesetzes 1992 – K-GBG, LGBl. Nr. 56“
  * Anl 1 Z 4: „Disziplinaroberkommission gemäß § 60 Abs. 1 des Kärntner Gemeindebedienstetengesetzes 1992 – K-GBG, LGBl. Nr. 56;“
  * Anl 1 Z 5: „Leistungsfeststellungsoberkommission gemäß § 38 Abs. 1 des Kärntner Stadtbeamtengesetzes 1993 – K-StBG 1993, LGBl. Nr. 115;“
  * Anl 1 Z 6: „Disziplinaroberkommission gemäß § 111 Abs. 1 des Kärntner Stadtbeamtengesetzes 1993 – K-StBG 1993, LGBl. Nr. 115;“
  * Anl 1 Z 7: „Disziplinaroberkommission gemäß § 103 Abs. 1 des Kärntner Dienstrechtsgesetzes 1994 – K-DRG 1994, LGBl. Nr. 71;“
  * Anl 1 Z 8: „Leistungsfeststellungs-Oberkommission gemäß § 10 Abs. 1 des Gesetzes vom 28. September 2000, mit dem Bewerberlisten für die Aufnahme von Landesvertragslehrern vorgesehen, die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für öffentliche Pflichtschulen festgelegt und das Landeslehrer-Dienstrechtsgesetz 1984 ausgeführt wird (Kärntner Landeslehrergesetz – K-LG), LGBl. Nr. 80;“
  * Anl 1 Z 9: „Disziplinar-Oberkommission gemäß § 14 Abs. 1 des Gesetzes vom 28. September 2000, mit dem Bewerberlisten für die Aufnahme von Landesvertragslehrern vorgesehen, die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für öffentliche Pflichtschulen festgelegt und das Landeslehrer-Dienstrechtsgesetz 1984 ausgeführt wird (Kärntner Landeslehrergesetz – K-LG), LGBl. Nr. 80;“
  * Anl 1 Z 10: „Grundverkehrslandeskommission gemäß § 12 Abs. 1 des Gesetzes vom 18. Dezember 2003 zur Regelung des Grundverkehrs (Kärntner Grundverkehrsgesetz 2002 – K-GVG), LGBl. Nr. 9/2004.“
  * Anl 1 Z 1: „Disziplinaroberkommission gemäß § 181 Abs. 1 des NÖ Landes-Bedienstetengesetzes (NÖ LBG), LGBl. 2100;“
  * Anl 1 Z 2: „Beschreibungskommissionen gemäß § 22 Abs. 1 der NÖ Gemeindebeamtendienstordnung 1976 (GBDO), LGBl. 2400;“
  * Anl 1 Z 3: „Disziplinaroberkommission gemäß § 121 Abs. 1 der NÖ Gemeindebeamtendienstordnung 1976 (GBDO), LGBl. 2400;“
  * Anl 1 Z 4: „Leistungsfeststellungsoberkommission gemäß § 15 Abs. 1 des NÖ Landeslehrer-Diensthoheitsgesetzes 1976, LGBl. 2600;“
  * Anl 1 Z 5: „Disziplinaroberkommission gemäß § 18 Abs. 1 des NÖ Landeslehrer-Diensthoheitsgesetzes 1976, LGBl. 2600;“
  * Anl 1 Z 6: „Leistungsfeststellungsoberkommission gemäß § 4 Abs. 1 des NÖ Land- und Forstwirtschaftlichen Landeslehrer-Diensthoheitsgesetzes, LGBl. 2620;“
  * Anl 1 Z 7: „Disziplinaroberkommission gemäß § 7 Abs. 1 des NÖ Land- und Forstwirtschaftlichen Landeslehrer-Diensthoheitsgesetzes, LGBl. 2620;“
  * Anl 1 Z 8: „Landeskommission für Jagd- und Wildschäden gemäß § 118 Abs. 1 des NÖ Jagdgesetzes 1974 (NÖ JG), LGBl. 6500;“
  * Anl 1 Z 9: „Grundverkehrslandeskommission gemäß § 8 des NÖ Grundverkehrsgesetzes 2007 (NÖ GVG 2007), LGBl. 6800;“
  * Anl 1 Z 10: „Grundverkehrskommission für ausländische Personen gemäß § 21 des NÖ Grundverkehrsgesetzes 2007 (NÖ GVG 2007), LGBl. 6800.“
  * Anl 1 Z 1 Satz 1: „Leistungsfeststellungs-Oberkommission für Landeslehrer für allgemeinbildende Pflichtschulen gemäß § 11 Abs. 1 des Gesetzes vom 4. März 1986 betreffend die Zuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für öffentliche Pflichtschulen (Oö.“
  * Anl 1 Z 1 Satz 2: „Landeslehrer-Diensthoheitsgesetz 1986 – Oö.“
  * Anl 1 Z 1 Satz 3: „LDHG 1986), LGBl. Nr. 18;“
  * Anl 1 Z 2 Satz 1: „Leistungsfeststellungs-Oberkommission für Landeslehrer für Berufsschulen gemäß § 12 Abs. 1 des Gesetzes vom 4. März 1986 betreffend die Zuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für öffentliche Pflichtschulen (Oö.“
  * Anl 1 Z 2 Satz 2: „Landeslehrer-Diensthoheitsgesetz 1986 – Oö.“
  * Anl 1 Z 2 Satz 3: „LDHG 1986), LGBl. Nr. 18;“
  * Anl 1 Z 3 Satz 1: „Disziplinaroberkommission für Landeslehrer für allgemeinbildende Pflichtschulen gemäß § 15 Abs. 1 des Gesetzes vom 4. März 1986 betreffend die Zuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für öffentliche Pflichtschulen (Oö.“
  * Anl 1 Z 3 Satz 2: „Landeslehrer-Diensthoheitsgesetz 1986 – Oö.“
  * Anl 1 Z 3 Satz 3: „LDHG 1986), LGBl. Nr. 18;“
  * Anl 1 Z 4 Satz 1: „Disziplinaroberkommission für Landeslehrer für Berufsschulen gemäß § 16 Abs. 1 des Gesetzes vom 4. März 1986 betreffend die Zuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für öffentliche Pflichtschulen (Oö.“
  * Anl 1 Z 4 Satz 2: „Landeslehrer-Diensthoheitsgesetz 1986 – Oö.“
  * Anl 1 Z 4 Satz 3: „LDHG 1986), LGBl. Nr. 18;“
  * Anl 1 Z 5 Satz 1: „Leistungsfeststellungs-Oberkommission gemäß § 3 Abs. 1 des Gesetzes vom 4. März 1988 betreffend die Zuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für öffentliche land- und forstwirtschaftliche Berufs- und Fachschulen (Oö.“
  * Anl 1 Z 5 Satz 2: „Land- und forstwirtschaftliches Landeslehrer-Diensthoheitsgesetz 1988 – Oö.“
  * Anl 1 Z 5 Satz 3: „LLDHG 1988), LGBl. Nr. 32;“
  * Anl 1 Z 6 Satz 1: „Disziplinaroberkommission gemäß § 5 Abs. 1 des Gesetzes vom 4. März 1988 betreffend die Zuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für öffentliche land- und forstwirtschaftliche Berufs- und Fachschulen (Oö.“
  * Anl 1 Z 6 Satz 2: „Land- und forstwirtschaftliches Landeslehrer-Diensthoheitsgesetz 1988 – Oö.“
  * Anl 1 Z 6 Satz 3: „LLDHG 1988), LGBl. Nr. 32;“
  * Anl 1 Z 7 Satz 1: „Disziplinaroberkommission gemäß § 119 Abs. 1 des Landesgesetzes vom 3. Dezember 1993 über das Dienstrecht der Beamten des Landes Oberösterreich (Oö.“
  * Anl 1 Z 7 Satz 2: „Landesbeamtengesetz 1993 – Oö.“
  * Anl 1 Z 7 Satz 3: „LBG), LGBl. Nr. 11/1994;“
  * Anl 1 Z 8 Satz 1: „Landesgrundverkehrskommission gemäß § 25 Abs. 2 des Landesgesetzes vom 7. Juli 1994 über den Verkehr mit Grundstücken (Oö.“
  * Anl 1 Z 8 Satz 2: „Grundverkehrsgesetz 1994 – Oö.“
  * Anl 1 Z 8 Satz 3: „GVG 1994), LGBl. Nr. 88;“
  * Anl 1 Z 9 Satz 1: „Disziplinaroberkommission gemäß § 143 Abs. 1 des Landesgesetzes über das Dienstrecht der Bediensteten der oö.“
  * Anl 1 Z 9 Satz 2: „Gemeinden (mit Ausnahme der Städte mit eigenem Statut) und Gemeindeverbände (Oö.“
  * Anl 1 Z 9 Satz 3: „Gemeindebedienstetengesetz 2001 – Oö.“
  * Anl 1 Z 9 Satz 4: „GBG 2001), LGBl. Nr. 48;“
  * Anl 1 Z 10 Satz 1: „Disziplinaroberkommission gemäß § 106 Abs. 1 des Landesgesetzes über das Dienstrecht der Beamten und Beamtinnen der Städte mit eigenem Statut (Oö.“
  * Anl 1 Z 10 Satz 2: „Statuargemeinden-Beamtengesetz 2002 – Oö.“
  * Anl 1 Z 10 Satz 3: „StGBG 2002), LGBl. Nr. 50;“
  * Anl 1 Z 11 Satz 1: „Disziplinaroberkommission gemäß § 53 Abs. 1 des Landesgesetzes über das Dienst- und Gehaltsrecht der Bediensteten der oö.“
  * Anl 1 Z 11 Satz 2: „Gemeinden (mit Ausnahme der Städte mit eigenem Statut) und Gemeindeverbände (Oö.“
  * Anl 1 Z 11 Satz 3: „Gemeinde-Dienstrechts- und Gehaltsgesetz 2002 – Oö.“
  * Anl 1 Z 11 Satz 4: „GDG 2002), LGBl. Nr. 52.“
  * Anl 1 Z 1: „Disziplinarkommission gemäß § 12 Z 2 des Salzburger Gemeindebeamtengesetzes 1968, LGBl. Nr. 27;“
  * Anl 1 Z 2: „Leistungsfeststellungskommission für land- und forstwirtschaftliche Landeslehrer gemäß § 3 Abs. 1 des Gesetzes vom 8. Juli 1981 über die Zuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für land- und forstwirtschaftliche Berufs- und Fachschulen (Salzburger land- und forstwirtschaftliches Landeslehrerdiensthoheitsgesetz 1981), LGBl. Nr. 80;“
  * Anl 1 Z 3: „Disziplinarkommission für land- und forstwirtschaftliche Landeslehrer gemäß § 5 Abs. 1 des Gesetzes vom 8. Juli 1981 über die Zuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für land- und forstwirtschaftliche Berufs- und Fachschulen (Salzburger land- und forstwirtschaftliches Landeslehrerdiensthoheitsgesetz 1981), LGBl. Nr. 80;“
  * Anl 1 Z 4: „Leistungsfeststellungskommission gemäß § 22 Abs. 1 des Salzburger Landes-Beamtengesetzes 1987 – L-BG, LGBl. Nr. 1;“
  * Anl 1 Z 5: „Disziplinarkommission gemäß § 38 Abs. 2 des Salzburger Landes-Beamtengesetzes 1987 – L-BG, LGBl. Nr. 1;“
  * Anl 1 Z 6: „Leistungsfeststellungsoberkommission gemäß § 4 Abs. 1 des Salzburger Landeslehrer-Diensthoheitsgesetzes 1995 – LDHG 1995, LGBl. Nr. 138;“
  * Anl 1 Z 7: „Disziplinaroberkommission gemäß § 8 Abs. 1 des Salzburger Landeslehrer-Diensthoheitsgesetzes 1995 – LDHG 1995, LGBl. Nr. 138;“
  * Anl 1 Z 8: „Disziplinarkommission gemäß § 105 Abs. 2 des Gesetzes vom 5. Februar 2003 über das Dienstrecht der Beamtinnen und Beamten der Landeshauptstadt Salzburg (Magistrats- Beamtinnen- und Magistrats-Beamtengesetz 2002 – MagBG), LGBl. Nr. 42/2003;“
  * Anl 1 Z 9: „Vergabekontrollsenat gemäß § 2 Abs. 1 des Gesetzes vom 7. Februar 2007 über die Kontrolle der Vergabe von öffentlichen Aufträgen (Salzburger Vergabekontrollgesetz 2007 – S.VKG 2007), LGBl. Nr. 28.“
  * Anl 1 Z 1: „Leistungsfeststellungsoberkommission der Landeslehrer für allgemeinbildende Pflichtschulen gemäß § 9 Abs. 2 des Gesetzes vom 30. Juni 1966 über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für Pflichtschulen in Steiermark (Steiermärkisches Landeslehrer-Diensthoheitsgesetz 1966 – LDHG.1966), LGBl. Nr. 209;“
  * Anl 1 Z 2: „Leistungsfeststellungsoberkommission der Landeslehrer für berufsbildende Pflichtschulen gemäß § 10 Abs. 2 des Gesetzes vom 30. Juni 1966 über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für Pflichtschulen in Steiermark (Steiermärkisches Landeslehrer-Diensthoheitsgesetz 1966 – LDHG.1966), LGBl. Nr. 209;“
  * Anl 1 Z 3: „Disziplinaroberkommission für Landeslehrer für allgemeinbildende Pflichtschulen gemäß § 16 Abs. 2 des Gesetzes vom 30. Juni 1966 über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für Pflichtschulen in Steiermark (Steiermärkisches Landeslehrer-Diensthoheitsgesetz 1966 – LDHG.1966), LGBl. Nr. 209;“
  * Anl 1 Z 4: „Disziplinaroberkommission für Landeslehrer für berufsbildende Pflichtschulen gemäß § 17 Abs. 2 des Gesetzes vom 30. Juni 1966 über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für Pflichtschulen in Steiermark (Steiermärkisches Landeslehrer-Diensthoheitsgesetz 1966 – LDHG.1966), LGBl. Nr. 209;“
  * Anl 1 Z 5: „Leistungsfeststellungsoberkommission der land und forstwirtschaftlichen Landeslehrer gemäß § 3 Abs. 2 des Gesetzes vom 29. Oktober 1969 über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für öffentliche land- und forstwirtschaftliche Berufs- und Fachschulen (Land- und forstwirtschaftliches Landeslehrer-Diensthoheitsgesetz), LGBl. Nr. 9/1970;“
  * Anl 1 Z 6: „Disziplinaroberkommission gemäß § 5 Abs. 1 des Gesetzes vom 29. Oktober 1969 über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für öffentliche land- und forstwirtschaftliche Berufs- und Fachschulen (Land- und forstwirtschaftliches Landeslehrer-Diensthoheitsgesetz), LGBl. Nr. 9/1970;“
  * Anl 1 Z 7: „Berufungssenat der Steirischen Landesjägerschaft gemäß § 5 Abs. 1 des Gesetzes vom 10. November 1992, mit dem eine Disziplinarordnung der Steirischen Landesjägerschaft erlassen wird, LGBl. Nr. 16/1993;“
  * Anl 1 Z 8 Satz 1: „Dienstbeurteilungskommission gemäß § 84 Abs. 1 des Gesetzes über das Dienst- und Besoldungsrecht der Bediensteten des Landes Steiermark (Stmk.“
  * Anl 1 Z 8 Satz 2: „L-DBR), LGBl. Nr. 29/2003;“
  * Anl 1 Z 9 Satz 1: „Disziplinaroberkommission gemäß § 95 Abs. 1 des Gesetzes über das Dienst- und Besoldungsrecht der Bediensteten des Landes Steiermark (Stmk.“
  * Anl 1 Z 9 Satz 2: „L-DBR), LGBl. Nr. 29/2003.“
  * Anl 1 Z 1: „Landeshöfekommission gemäß § 9 Abs. 3 des Gesetzes vom 12. Juni 1900 betreffend die besonderen Rechtsverhältnisse geschlossener Höfe, wirksam für die gefürstete Grafschaft Tirol, LGBl. Nr. 47;“
  * Anl 1 Z 2: „Disziplinaroberkommission gemäß § 74 Abs. 1 des Gemeindebeamtengesetzes 1970, LGBl. Nr. 9;“
  * Anl 1 Z 3: „Dienstbeurteilungskommission der Tiroler Gemeindebeamten gemäß § 16 Abs. 2 des Gemeindebeamtengesetzes 1970, LGBl. Nr. 9;“
  * Anl 1 Z 4: „Disziplinaroberkommission gemäß § 65 Abs. 1 des Innsbrucker Gemeindebeamtengesetzes 1970, LGBl. Nr. 44;“
  * Anl 1 Z 5: „Dienstbeschreibungsausschüsse gemäß § 16 Abs. 9 des Innsbrucker Gemeindebeamtengesetzes 1970, LGBl. Nr. 44;“
  * Anl 1 Z 6: „Leistungsfeststellungsoberkommission für Landeslehrer gemäß § 8 Abs. 1 des Gesetzes vom 1. Juli 1998 über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer (Tiroler Landeslehrer-Diensthoheitsgesetz 1998), LGBl. Nr. 74;“
  * Anl 1 Z 7: „Disziplinaroberkommission für Landeslehrer gemäß § 11 Abs. 1 des Gesetzes vom 1. Juli 1998 über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer (Tiroler Landeslehrer-Diensthoheitsgesetz 1998), LGBl. Nr. 74;“
  * Anl 1 Z 8: „Verwaltungsoberkommission der Kranken- und Unfallfürsorge der Landesbeamten gemäß § 62 des Beamten- und Lehrer-Kranken- und Unfallfürsorgegesetzes 1998, LGBl. Nr. 97;“
  * Anl 1 Z 9: „Verwaltungsoberkommission der Kranken- und Unfallfürsorge der Landeslehrer gemäß § 72 des Beamten- und Lehrer-Kranken- und Unfallfürsorgegesetzes 1998, LGBl. Nr. 97;“
  * Anl 1 Z 10: „Verwaltungsoberkommission der Kranken- und Unfallfürsorge der Tiroler Gemeindebeamten gemäß § 76 des Gemeindebeamten-Kranken- und Unfallfürsorgegesetzes 1998, LGBl. Nr. 98;“
  * Anl 1 Z 11: „Leistungsfeststellungskommission für Landesbeamte gemäß § 2 lit. a des Landesbeamtengesetzes 1998, LGBl. Nr. 65;“
  * Anl 1 Z 12: „Disziplinaroberkommission für Landesbeamte gemäß § 2 lit. a des Landesbeamtengesetzes 1998, LGBl. Nr. 65;“
  * Anl 1 Z 13: „Berufungskommission gemäß § 38 Abs. 3 des Tiroler Tourismusgesetzes 2006, LGBl. Nr. 19;“
  * Anl 1 Z 14: „Berufungskommission in Abgabensachen gemäß § 5 Abs. 1 des Gesetzes vom 30. September 2009 über die Abgabenbehörden des Landes und der Gemeinden sowie über das Strafrecht in Angelegenheiten der landesrechtlich geregelten Abgaben (Tiroler Abgabengesetz – TAbgG), LGBl. Nr. 97;“
  * Anl 1 Z 15: „Umlegungsoberbehörde gemäß § 93 des Tiroler Raumordnungsgesetzes 2011 – TROG 2011, LGBl. Nr. 56.“
  * Anl 1 Satz 1: „Leistungsfeststellungsoberkommission gemäß § 4 Abs. 4 des Gesetzes über die Behördenzuständigkeit zur Ausübung der Diensthoheit über die Landeslehrer für öffentliche Pflichtschulen (Landeslehrer-Diensthoheitsgesetz), LGBl. Nr. 34/1964.“
  * Anl 1 Z 1: „Bauoberbehörde gemäß § 138 des Wiener Stadtentwicklungs-, Stadtplanungs- und Baugesetzbuches (Bauordnung für Wien – BO für Wien), LGBl. Nr. 11/1930;“
  * Anl 1 Z 2: „Oberschiedskommission gemäß § 116 des Gesetzes über die Regelung des Jagdwesens (Wiener Jagdgesetz), LGBl. Nr. 6/1948;“
  * Anl 1 Z 3: „Abgabenberufungskommission gemäß § 203 des Gesetzes über das Wiener Abgabenorganisationsrecht (WAOR), LGBl. Nr. 21/1962;“
  * Anl 1 Z 4: „Berufungssenat gemäß § 48a Abs. 1 der Verfassung der Bundeshauptstadt Wien (Wiener Stadtverfassung – WStV), LGBl. Nr. 28/1968;“
  * Anl 1 Z 5: „Leistungsfeststellungsoberkommission beim Stadtschulrat für Wien gemäß § 4 Abs. 1 lit. b des Gesetzes betreffend die Zuständigkeit zur Ausübung der Diensthoheit über die Wiener Landeslehrer und Landeslehrerinnen für Volks-, Haupt-, Sonderschulen und Polytechnische Schulen sowie für Berufsschulen (Wiener Landeslehrer und Landeslehrerinnen-Diensthoheitsgesetz 1978 – LDHG 1978), LGBl. Nr. 4/1979;“
  * Anl 1 Z 6: „Disziplinaroberkommission beim Stadtschulrat für Wien gemäß § 9 Abs. 1 lit. c des Gesetzes betreffend die Zuständigkeit zur Ausübung der Diensthoheit über die Wiener Landeslehrer und Landeslehrerinnen für Volks-, Haupt-, Sonderschulen und Polytechnische Schulen sowie für Berufsschulen (Wiener Landeslehrer und Landeslehrerinnen-Diensthoheitsgesetz 1978 – LDHG 1978), LGBl. Nr. 4/1979;“
  * Anl 1 Z 7: „Dienstrechtssenat gemäß § 74a des Gesetzes über das Dienstrecht der Beamten der Bundeshauptstadt Wien (Dienstordnung 1994 – DO 1994), LGBl. Nr. 56;“
  * Anl 1 Z 8: „Vergabekontrollsenat gemäß § 3 des Wiener Vergaberechtsschutzgesetzes 2007 (WVRG 2007), LGBl. Nr. 65/2006.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text): Art 150, Art 152 und Anl. 1 ohne Treffer (0 Treffer heißt nur: unter dieser Norm ist im RIS Justiz nichts verzeichnet, nicht, dass es keine Rechtsprechung gibt). VwGH und VfGH nicht abgefragt. Es gibt nichts zu lesen und einzuordnen.

## Spannungen

Keine belegten Spannungen.

## Befunde

* **Vor der Kundmachung gibt der Text nichts her (`erlassungZulaessig`):** Art 150 Abs 2 Satz 1 erlaubt die Erlassung „von der Kundmachung an“; für Tage davor sagt er nichts (`offen`), nicht `nein`.
* **Das Inkrafttreten hat eine Ausnahme (`inkrafttretenZulaessig`):** Vor dem Inkrafttreten der neuen Bestimmungen darf ein Gesetz nur in Kraft treten, wenn es bloß Vorbereitungsmaßnahmen für die Vollziehung vorsieht (Art 150 Abs 2 Satz 2); ob eine Maßnahme dafür „erforderlich“ ist, ist eine Wertung.
* **Die Bundesregierung ist betraut, andere sind nicht genannt (`betrautMitVollziehung`):** für andere Stellen sagt Art 152 nichts (`offen`).

**Annahmen:** Jede Prüfung beantwortet die Frage, ob diese Stelle die Rechtsfolge begründet; wer nicht genannt ist, ist `offen`.

**Mutationstest** (`tools/mutiere.py`): 8 Mutanten, 8 gültig, 8 getötet, 0 überlebt, 0 ungültig; alle Sätze haben einen brechenden Mutanten, keine Definition ohne Killer.

## Nicht modelliert

* @nicht-modelliert art150/abs1: Verweis auf ein gleichzeitig in Kraft tretendes Übergangsverfassungsgesetz; sein Inhalt steht nicht im B-VG
* @nicht-modelliert anl1: Aufzählung der Kollegialbehörden mit richterlichem Einschlag, die nach Art 20 Abs 2 Z 3 und Art 133 Abs 4 bezogenen Regelungen zugrunde liegen, je Gebietskörperschaft in Zeilen (Bund, dann die Länder); es gibt weder Zahl, Frist noch Voraussetzung, sondern nur eine Namensliste, deren Einträge auf andere Gesetze verweisen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 150, 152, Anl. 1 B-VG: Erlassung und Inkrafttreten von Gesetzen, die erst einer neuen Fassung bundesverfassungsgesetzlicher Bestimmungen entsprechen; Vollziehung | `erlassung_grenzen`, `inkrafttreten_grenzen`, `vollziehung_beispiele`

namespace AustrianLawLean.BVG.Schlussbestimmungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Art 150 Abs 2 Satz 1: Gesetze, die erst einer neuen Fassung bundesverfassungsgesetzlicher Bestimmungen entsprechen, dürfen von
    der Kundmachung des die Änderung bewirkenden Bundesverfassungsgesetzes an erlassen werden. Am Tag der Kundmachung und danach `ja`;
    für Tage davor sagt der Text nichts (`offen`).
    @key art150/abs2/satz1 -/
def erlassungZulaessig (kundmachung erlassung : Datum) : Wertung :=
  if kundmachung.le erlassung then .ja else .offen

/-- Beidseitig am Tag der Kundmachung. -/
theorem erlassung_grenzen :
    erlassungZulaessig ⟨2024, 3, 1⟩ ⟨2024, 3, 1⟩ = .ja ∧ erlassungZulaessig ⟨2024, 3, 1⟩ ⟨2024, 3, 2⟩ = .ja ∧
    erlassungZulaessig ⟨2024, 3, 1⟩ ⟨2024, 2, 29⟩ = .offen := by
  decide +kernel

/-- Art 150 Abs 2 Satz 2: Solche Gesetze dürfen nicht vor dem Inkrafttreten der neuen bundesverfassungsgesetzlichen Bestimmungen in
    Kraft treten, soweit sie nicht lediglich Maßnahmen vorsehen, die für ihre mit dem Inkrafttreten der neuen Bestimmungen
    beginnende Vollziehung erforderlich sind. Zulässig ist das Inkrafttreten am oder nach dem Inkrafttreten der Verfassungsbestimmungen;
    davor nur, wenn das Gesetz bloß Vorbereitungsmaßnahmen vorsieht (Wertung).
    @key art150/abs2/satz2 -/
def inkrafttretenZulaessig (inkrafttreten inkrafttretenVerfassung : Datum) (nurErforderlicheVorbereitung : Wertung) : Wertung :=
  if inkrafttretenVerfassung.le inkrafttreten then .ja else nurErforderlicheVorbereitung

/-- Beide Seiten der Grenze, mit und ohne Vorbereitungsmaßnahmen. -/
theorem inkrafttreten_grenzen :
    inkrafttretenZulaessig ⟨2024, 7, 1⟩ ⟨2024, 7, 1⟩ .nein = .ja ∧
    inkrafttretenZulaessig ⟨2024, 7, 2⟩ ⟨2024, 7, 1⟩ .nein = .ja ∧
    inkrafttretenZulaessig ⟨2024, 6, 30⟩ ⟨2024, 7, 1⟩ .nein = .nein ∧
    inkrafttretenZulaessig ⟨2024, 6, 30⟩ ⟨2024, 7, 1⟩ .ja = .ja ∧
    inkrafttretenZulaessig ⟨2024, 6, 30⟩ ⟨2024, 7, 1⟩ .offen = .offen := by
  decide +kernel

/-- Wer mit der Vollziehung betraut sein kann (Art 152). -/
inductive Stelle where
  /-- Die Bundesregierung. -/
  | bundesregierung
  /-- Ein einzelner Bundesminister. -/
  | bundesminister
  /-- Eine andere Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 152: Mit der Vollziehung dieses Bundesverfassungsgesetzes ist die Bundesregierung betraut. Andere Stellen sind nicht genannt
    (`offen`).
    @key art152/t1 -/
def betrautMitVollziehung : Stelle → Wertung
  | .bundesregierung => .ja
  | .bundesminister => .offen
  | .andere => .offen

/-- Alle Stellen. -/
theorem vollziehung_beispiele :
    betrautMitVollziehung .bundesregierung = .ja ∧ betrautMitVollziehung .bundesminister = .offen ∧
    betrautMitVollziehung .andere = .offen := by
  decide

end AustrianLawLean.BVG.Schlussbestimmungen
