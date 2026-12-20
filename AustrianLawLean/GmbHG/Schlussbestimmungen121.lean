import AustrianLawLean.GmbHG.Aufsichtsrat29
import AustrianLawLean.GmbHG.Geschaeftsfuehrer15
import AustrianLawLean.GmbHG.Anmeldung9
import AustrianLawLean.GmbHG.Gesellschaftsvertrag4
import AustrianLawLean.GmbHG.Kapitalherabsetzung54
import AustrianLawLean.GmbHG.Nachschuesse72
import AustrianLawLean.UGB.UeberwachungUebermittlungspflicht

/-!
# Strafbestimmungen und Schlussbestimmung (§§ 121, 125, 127 GmbHG)

Das Modul erfasst die Zwangsstrafen des § 125 mit dem Verweis auf § 24 Abs 2 bis 5 FBG: wer zur Befolgung welcher Pflichten anzuhalten ist, den Höchstbetrag von 3 600 Euro und das Drei- und Sechsfache für mittelgroße und große Gesellschaften ab der dritten Strafe, die weitere Zwangsstrafe nach zwei Monaten ab der Rechtskraft mit offenem Rahmen, die Veröffentlichung ab dem zweiten Vorgehen nach Abs 2, Androhung oder Zwangsstrafverfügung vor der ersten Strafe und die Vollstreckung auch nach Erfüllung. Aus § 127 rechnet es das Inkrafttreten und Außerkrafttreten der Novellen, das Wirksamwerden des Gesetzes drei Monate nach der Kundmachung (Abs 1) und die Übergangsregeln: welche Fassung des § 125 für einen Verstoß gilt (Abs 10, Abs 18 Satz 3), welche Fassung des § 6 Abs 1, § 10 Abs 1 und § 54 Abs 3 für eine Gesellschaft gilt (Abs 12 bis 15, Abs 29), die Geschäftsjahre der Abs 4, 8, 18, 20 und 21, die Verschmelzungen des Abs 11, die vereinfachte Gründung und ihre Verordnungen (Abs 22), das Mindestanteilsgebot im Aufsichtsrat (Abs 24), die Disqualifikation nach § 15 Abs 1a (Abs 28) und die weiter anzuwendende Gründungsprivilegierung (Abs 30). § 121 ist aufgehoben. Die Übergangsregeln rechnen mit `Geschaeftsfuehrer15.disqualifiziert15`, `Aufsichtsrat29.wahlNichtig30` und `Gesellschaftsvertrag4.mindestStammkapital6`; § 125 wird mit `UGB.UeberwachungUebermittlungspflicht` (§ 283 UGB) verglichen.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 121 (`NOR12023119`), § 125 (`NOR40167763`), § 127 (`NOR40275547`); Verweisziel FBG (Gesetzesnummer `10002997`): § 24 (`NOR40124515`).

Zitate:
* **§ 121 GmbHG:**
  * § 121: aufgehoben durch Art. III Z 17 BGBl. Nr. 475/1990.
* **§ 125 GmbHG:**
  * § 125 Satz 1: „Die Geschäftsführer oder die Liquidatoren, im Falle einer inländischen Zweigniederlassung die für diese im Inland vertretungsbefugten Personen, sind, unbeschadet der allgemeinen unternehmensrechtlichen Vorschriften, zur Befolgung der §§ 30d, 30j Abs. 2 und 3, 91 Abs. 1 erster Satz und 93 Abs. 3 dieses Bundesgesetzes vom Gericht durch Zwangsstrafen bis zu 3 600 Euro anzuhalten.“
  * § 125 Satz 2: „§ 24 Abs. 2 bis 5 FBG ist anzuwenden.“
* **§ 127 GmbHG:**
  * § 127 Abs 1: „Mit dem Vollzuge dieses Gesetzes, das drei Monate nach seiner Kundmachung in Wirksamkeit tritt, und mit der Erlassung der zu dessen Durchführung erforderlichen Vorschriften sind Mein Justizminister und Meine Minister des Innern, der Finanzen, des Handels, der Eisenbahnen und des Ackerbaues beauftragt.“
  * § 127 Abs 2: „§ 44 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2000 und der durch dieses Bundesgesetz angeordnete Entfall des § 93 Abs. 2 treten mit 1. Jänner 2002 in Kraft.“
  * § 127 Abs 3: „§ 122 in der Fassung des Bundesgesetzes BGBl. I Nr. 97/2001 tritt mit 1. Jänner 2002 in Kraft.“
  * § 127 Abs 4 Satz 1: „§ 30a, § 30b Abs. 1a, § 30e Abs. 1, § 30g Abs. 3, 4, 4a und 5, § 30h Abs. 1, § 30j Abs. 5 Z 10 und § 30k Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 59/2005 treten mit 1. Jänner 2006 in Kraft.“
  * § 127 Abs 4 Satz 2: „§ 30a ist nur auf nach diesem Zeitpunkt gewählte oder entsandte Aufsichtsräte anzuwenden.“
  * § 127 Abs 4 Satz 3: „§ 30k Abs. 1 gilt für den Konzernabschluss und den Konzernlagebericht von Geschäftsjahren, die nach dem 31. Dezember 2005 beginnen.“
  * § 127 Abs 5 Satz 1: „§ 5, § 6a Abs. 4, § 16 Abs. 2, § 18 Abs. 3, § 23, § 30a Abs. 2 und 3, § 30e Abs. 1, § 30j Abs. 5 Z 1 und 10, § 90 Abs. 1, § 107 Abs. 4, 5 und 7, § 122 Abs. 1 Z 4 und § 125 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, treten mit 1. Jänner 2007 in Kraft.“
  * § 127 Abs 5 Satz 2: „§ 61 Abs. 3 tritt mit Ablauf des 31. Dezember 2006 außer Kraft.“
  * § 127 Abs 6: „§§ 9, 10, 30f, 53, 56, 89, 122 und 125 in der Fassung des Bundesgesetzes, BGBl. I Nr. 103/2006, treten mit 1. Juli 2006 in Kraft.“
  * § 127 Abs 7: „§§ 29 und 81 in der Fassung des Bundesgesetzes BGBl. I Nr. 72/2007 treten mit 15. Dezember 2007 in Kraft.“
  * § 127 Abs 8 Satz 1: „Die §§ 6a, 30g und 30j in der Fassung des Bundesgesetzes BGBl. I Nr. 70/2008 treten mit 1. Juni 2008 in Kraft.“
  * § 127 Abs 8 Satz 2: „§ 6a Abs. 4 ist anzuwenden, wenn die Bestellung zum Prüfer nach dem 31. Mai 2008 erfolgt.“
  * § 127 Abs 8 Satz 3: „§ 30g Abs. 4a ist auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2008 beginnen; bis dorthin ist § 30g Abs. 4a in der bisher geltenden Fassung anzuwenden.“
  * § 127 Abs 8 Satz 4: „§ 30j Abs. 5 Z 11 ist auf Verträge anzuwenden, die nach dem 31. Mai 2008 geschlossen werden.“
  * § 127 Abs 9: „Die §§ 25 Abs. 3 Z 2 und 84 Abs. 1 Z 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2010 treten mit 1. August 2010 in Kraft.“
  * § 127 Abs 10: „§ 125 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, ist auf Verstöße gegen die in § 125 genannten Pflichten anzuwenden, die nach dem 1. Jänner 2011 gesetzt werden.“
  * § 127 Abs 11 Satz 1: „§ 100 Abs. 1 in der Fassung des Gesellschaftsrechts-Änderungsgesetzes 2011, BGBl. I Nr. 53/2011, tritt mit 1. August 2011 in Kraft.“
  * § 127 Abs 11 Satz 2: „Auf Verschmelzungen, bei denen vor diesem Zeitpunkt die Übersendung der Unterlagen (§ 97 Abs. 1) erfolgte oder ein Verzicht darauf wirksam wurde, sind die bis dahin geltenden Bestimmungen weiter anzuwenden.“
  * § 127 Abs 12: „§ 4 Abs. 3, § 6 Abs. 1, § 10 Abs. 1, § 12, § 36, § 51 Abs. 2, § 52 Abs. 4 und § 54 Abs. 3 in der Fassung des Gesellschaftsrechts-Änderungsgesetzes 2013, BGBl. I Nr. 109/2013, treten mit 1. Juli 2013 in Kraft.“
  * § 127 Abs 13: „§ 6 Abs. 1, § 10 Abs. 1, § 10b, § 11 und § 54 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 13/2014 treten mit 1. März 2014 in Kraft.“
  * § 127 Abs 14: „Auf Gesellschaften, die vor dem 1. März 2014 zur Eintragung in das Firmenbuch angemeldet wurden (§ 9 Abs. 1), sind § 6 Abs. 1 und § 10 Abs. 1 in der Fassung des GesRÄG 2013, BGBl. I Nr. 109/2013, weiter anzuwenden.“
  * § 127 Abs 15 Satz 1: „Auf Gesellschaften, die vor dem 1. März 2014 eine beabsichtigte Herabsetzung des Stammkapitals zum Firmenbuch angemeldet haben (§ 55 Abs. 1), ist § 54 Abs. 3 in der Fassung des GesRÄG 2013, BGBl. I Nr. 109/2013, weiter anzuwenden.“
  * § 127 Abs 15 Satz 2: Anmerkung des RIS (Abs. 16 und 17 aufgehoben durch Art. 2 Z 7, BGBl. I Nr. 179/2023).
  * § 127 Abs 18 Satz 1: „§ 30a Abs. 2 und 3, § 30e Abs. 1, § 30j Abs. 5 und § 125 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2015 treten mit 20. Juli 2015 in Kraft und sind erstmalig auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2015 beginnen.“
  * § 127 Abs 18 Satz 2: „Auf Geschäftsjahre, die vor dem 1. Jänner 2016 begonnen haben, sind die Bestimmungen in der Fassung vor dem Bundesgesetzes BGBl. I Nr. 22/2015 weiterhin anzuwenden.“
  * § 127 Abs 18 Satz 3: „§ 125 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2015 ist auf Verstöße gegen die in § 125 genannten Pflichten anzuwenden, die nach dem 19. Juli 2015 gesetzt werden oder fortdauern.“
  * § 127 Abs 19 Satz 1: „§ 25 in der Fassung des Bundesgesetzes BGB.“
  * § 127 Abs 19 Satz 2: „I Nr. 112/2015 … tritt mit 1. Jänner 2016 in Kraft; § 122 tritt mit Ablauf des 31. Dezember 2015 außer Kraft.“
  * § 127 Abs 20: „§ 29 Abs. 1 und § 30g Abs. 4a in der Fassung des Bundesgesetzes BGBl. I Nr. 43/2016 treten mit 17. Juni 2016 in Kraft; der zusätzliche Bericht (Z 2 erster Satz) ist erstmals über die Prüfung von Geschäftsjahren zu erstellen, die nach dem 16. Juni 2016 beginnen.“
  * § 127 Abs 21: „§ 30k in der Fassung des Bundesgesetzes BGBl. I Nr. 20/2017 tritt mit 6. Dezember 2016 in Kraft und ist erstmalig auf Unterlagen für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2016 beginnen.“
  * § 127 Abs 22 Satz 1: „§ 9a sowie § 10 Abs. 2 und 3 in der Fassung des Deregulierungsgesetzes 2017, BGBl. I Nr. 40/2017, treten mit 1. Jänner 2018 in Kraft und sind auf Gesellschaften anzuwenden, die nach dem 31. Dezember 2017 zur Eintragung in das Firmenbuch angemeldet werden.“
  * § 127 Abs 22 Satz 2: „Die Verordnungen nach § 9a Abs. 4, 5 und 7 dürfen bereits vor dem 1. Jänner 2018 erlassen, jedoch frühestens mit diesem Tag in Kraft gesetzt werden.“
  * § 127 Abs 22 Satz 3: Anmerkung des RIS (Abs. 23 aufgehoben durch Art. 2, BGBl. I Nr. 157/2020).
  * § 127 Abs 24 Satz 1: „§ 30 dritter Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2017 tritt mit 1. Jänner 2018 in Kraft und ist auf Wahlen und Entsendungen in den Aufsichtsrat anzuwenden, die nach dem 31. Dezember 2017 erfolgen.“
  * § 127 Abs 24 Satz 2: „Bestehende Aufsichtsratsmandate bleiben davon unberührt; das Mindestanteilsgebot ist bei einem Nachrücken von vor dem 1. Jänner 2018 gewählten oder entsandten Ersatzmitgliedern zu beachten.“
  * § 127 Abs 25: „§ 4 Abs. 3 in der Fassung des Elektronische Notariatsform-Gründungsgesetzes, BGBl. I Nr. 71/2018, tritt mit 1. Jänner 2019 in Kraft.“
  * § 127 Abs 26: „§ 76 Abs. 4 in der Fassung vor der Gesamtreform des Exekutionsrechts – GREx, BGBl. I Nr. 86/2021 tritt mit Ablauf des 30. Juni 2021 außer Kraft.“
  * § 127 Abs 27: „§ 10 Abs. 2 in der Fassung des Gesellschaftsrechtlichen Digitalisierungsgesetzes 2022, BGBl. I Nr. 186/2022, tritt mit 1. Dezember 2022 in Kraft.“
  * § 127 Abs 28: „§ 15 Abs. 1a und 1b sowie § 16a Abs. 3 treten mit 1. Jänner 2024 in Kraft und sind auf Verurteilungen anzuwenden, deren Rechtskraft nach dem 31. Dezember 2023 eingetreten ist.“
  * § 127 Abs 29 Satz 1: „§ 6 Abs. 1, § 9a Abs. 2 und 3, § 10 Abs. 1 und § 54 Abs. 3 in der Fassung des Gesellschaftsrechts-Änderungsgesetzes 2023, BGBl. I Nr. 179/2023, treten mit 1. Jänner 2024 in Kraft.“
  * § 127 Abs 29 Satz 2: „§ 10b samt Überschrift sowie § 127 Abs. 16 und 17 treten mit Ablauf des 31. Dezember 2023 außer Kraft.“
  * § 127 Abs 30 Satz 1: „Auf Gesellschaften, bei denen die Inanspruchnahme der Gründungsprivilegierung am 1. Jänner 2024 im Firmenbuch eingetragen ist, ist § 10b mit der Maßgabe weiter anzuwenden, dass es abweichend von § 10b Abs. 5 zweiter Satz zu keiner Beendigung der Gründungsprivilegierung durch Zeitablauf kommt.“
  * § 127 Abs 30 Satz 2: „In einer solchen Gesellschaft kann eine Abänderung des Gesellschaftsvertrags, die nach dem 31. Dezember 2024 zum Firmenbuch angemeldet wird, nur eingetragen werden, wenn im abgeänderten Gesellschaftsvertrag die Bestimmungen über die Gründungsprivilegierung beseitigt wurden.“
  * § 127 Abs 30 Satz 3: „Wenn die von den einzelnen Gesellschaftern laut abgeändertem Gesellschaftsvertrag übernommenen Stammeinlagen zumindest gleich hoch sind wie ihre bisherigen gründungsprivilegierten Stammeinlagen, ist für die Anmeldung einer solchen Abänderung des Gesellschaftsvertrags zum Firmenbuch ein Gläubigeraufruf nicht erforderlich.“
  * § 127 Abs 31: „§ 30g, § 30h Abs. 1 und § 30k in der Fassung des Nachhaltigkeitsberichtsgesetzes, BGBl. I Nr. 6/2026, treten mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft.“
* **Verweisziel des § 125 Satz 2 (FBG, Gesetzesnummer `10002997`, `NOR40124515`):**
  * § 24 Abs 1 FBG: „Wer verpflichtet ist, eine Anmeldung, eine Zeichnung der Namensunterschrift oder eine Einreichung von Schriftstücken zum Firmenbuch vorzunehmen, oder wer eine ihm nicht zustehende Firma gebraucht, ist vom Gericht durch Zwangsstrafen bis zu 3 600 Euro anzuhalten, seine Verpflichtung zu erfüllen bzw. den Gebrauch der Firma zu unterlassen.“
  * § 24 Abs 2 Satz 1 FBG: „Kommt der Betroffene einer gerichtlichen Anordnung nach Abs. 1 innerhalb von zwei Monaten nach Eintritt der Rechtskraft des Beschlusses über die Verhängung der Zwangsstrafe nicht nach, so ist eine weitere Zwangsstrafe bis zu 3 600 Euro zu verhängen und – wurde zuvor bereits einmal nach diesem Absatz vorgegangen – der Beschluss über die verhängte Zwangsstrafe zu veröffentlichen.“
  * § 24 Abs 2 Satz 2 FBG: „Eine wiederholte Verhängung von Zwangsstrafen ist zulässig.“
  * § 24 Abs 3 Satz 1 FBG: „Vor Verhängung der ersten Zwangsstrafe ist der Betroffene aufzufordern, die Verpflichtung zu erfüllen bzw. den Gebrauch der Firma zu unterlassen oder darzutun, dass die Verpflichtung nicht besteht bzw. der Gebrauch der Firma rechtmäßig ist, und eine konkrete Zwangsstrafe für den Fall der Nichtbefolgung anzudrohen.“
  * § 24 Abs 3 Satz 2 FBG: „Diese Aufforderung ist wie eine Klage zuzustellen.“
  * § 24 Abs 4 FBG: „Das Gericht kann anstelle der Androhung einer Zwangsstrafe (Abs. 3) mit Zwangsstrafverfügung im Bereich des für den Pflichtverstoß vorgesehenen Strafrahmens vorgehen, wenn der Pflichtverstoß anhand der Umstände naheliegt; diesfalls sind die Bestimmungen des § 283 Abs. 2 und 3 UGB sinngemäß anzuwenden.“
  * § 24 Abs 5 Satz 1 FBG: „Kommen die gesetzlichen Vertreter einer mittelgroßen (§ 221 Abs. 2 UGB) Kapitalgesellschaft ihren Verpflichtungen auch nach Verhängung einer weiteren Zwangsstrafe nicht nach, so beträgt der Höchstbetrag nach Abs. 2 das Dreifache, kommen die gesetzlichen Vertreter einer großen (§ 221 Abs. 3 UGB) Kapitalgesellschaft ihren Verpflichtungen auch nach Verhängung einer weiteren Zwangsstrafe nicht nach, beträgt dieser Höchstbetrag das Sechsfache.“
  * § 24 Abs 5 Satz 2 FBG: „Als Grundlage für die Größenklasse kann der zuletzt vorgelegte Jahresabschluss herangezogen werden.“
  * § 24 Abs 5 Satz 3 FBG: „Eine verhängte Zwangsstrafe ist auch dann zu vollstrecken, wenn der gerichtlichen Anordnung nachgekommen wurde oder deren Erfüllung unmöglich geworden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 121 (0 Treffer), § 125 (2 Treffer, beide gelesen), § 127 (1 Treffer, gelesen). 0 Treffer zu § 121 heißt nur, dass unter „GmbHG §121“ nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 125, OGH **RS0112094** (`ECLI:AT:OGH0002:1999:RS0112094`, 6Ob101/99t; 6Ob214/00i; 6Ob124/05m; 6Ob209/05m (6Ob210/05h); 6Ob207/05t; 4Ob229/08t; 2009-03-24): »Die Gesellschaft ist gegen die über ihren Geschäftsführer verhängte Zwangsstrafe rechtsmittellegitimiert.« Einordnung: Über den Wortlaut hinaus; `rechtsmittelDerGesellschaft125` rechnet beide Sichten (siehe Spannungen).
* § 125, OGH **RS0060240** (`ECLI:AT:OGH0002:1994:RS0060240`, 6Ob9/94; 6Ob212/99s; 6Ob215/99g; 6Ob43/05z; 2005-04-21): »Die Zwangsstrafe nach § 125 GmbHG ist unabhängig davon verwirkt, ob eine wiederholte Begehung der zum Anlaß genommenen Rechtswidrigkeit möglich ist. Der Zwangsstrafe nach § 125 GmbHG kommt durchaus auch repressiver Charakter zu.« Einordnung: Bestätigt § 24 Abs 5 Satz 3 FBG, auf den § 125 Satz 2 verweist: `vollstreckung125` hängt nicht davon ab, ob die Pflicht noch erfüllt werden kann.
* § 127, OGH **RS0130284** (`ECLI:AT:OGH0002:2015:RS0130284`, 6Ob147/15h; 6Ob74/16z; 6Ob65/17b; 2017-04-19): »GmbHG; § 54 Abs 3 GmbHG; § 10b GmbHG; § 127 GmbHG: Der Oberste Gerichtshof stellt gemäß Art 89 Abs 2 B‑VG (Art 140 B‑VG) an den Verfassungsgerichtshof den Antrag, a) in § 6 Abs 1 zweiter Satz GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) die Wortfolge „muss mindestens 35.000 Euro erreichen und“, b) § 10 Abs 1 zweiter Satz und § 54 Abs 3 erster Satz GmbHG jeweils in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13), c) § 10b GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) und d) § 127 Abs 13 bis Abs 16 GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) als verfassungswidrig aufzuheben.« Einordnung: Antrag auf Gesetzesprüfung, keine Auslegung; nicht modelliert. Wie der Verfassungsgerichtshof entschied, ist nicht abgefragt; das Modell rechnet mit den Fassungen, die das RIS ausweist (`fassungKapitalNach127`, 35 000 Euro nach dem AbgÄG 2014).

## Spannungen

### Die Gesellschaft kann die Zwangsstrafe gegen ihren Geschäftsführer anfechten
**Art:** Ergänzung

**Wortlaut:** § 125 Satz 1 GmbHG: „Die Geschäftsführer oder die Liquidatoren, im Falle einer inländischen Zweigniederlassung die für diese im Inland vertretungsbefugten Personen, sind, unbeschadet der allgemeinen unternehmensrechtlichen Vorschriften, zur Befolgung der §§ 30d, 30j Abs. 2 und 3, 91 Abs. 1 erster Satz und 93 Abs. 3 dieses Bundesgesetzes vom Gericht durch Zwangsstrafen bis zu 3 600 Euro anzuhalten.“ (`NOR40167763`)

**Rechtsprechung:** OGH RS0112094, 6Ob101/99t (1999), zuletzt 4Ob229/08t vom 24. 3. 2009: »Die Gesellschaft ist gegen die über ihren Geschäftsführer verhängte Zwangsstrafe rechtsmittellegitimiert.«

**Modell:** Der Text richtet die Zwangsstrafe gegen die Organpersonen und sagt nichts über ein Rechtsmittel der Gesellschaft (‚nicht geregelt‘). Nach der Rechtsprechung `besteht` es. `rechtsmittelDerGesellschaft125` rechnet beide Sichten, `rechtsmittel125_sichten` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Verstoß bis zum 1. Jänner 2011 (§ 127 Abs 10):** Die Fassung des Budgetbegleitgesetzes 2011 gilt für Verstöße ‚nach dem 1. Jänner 2011‘. Für frühere Verstöße und einen Verstoß an diesem Tag selbst ordnet § 127 keine Fassung an; dass die frühere gilt, wäre ein Umkehrschluss: `fassungAnzuwenden125` gibt ‚nicht geregelt‘.
* **§ 125 in Abs 18 Satz 1 und Satz 3:** Satz 1 wendet § 125 in der Fassung BGBl. I Nr. 22/2015 erstmals auf Geschäftsjahre ab 2016 an, Satz 3 auf Verstöße nach dem 19. Juli 2015. Das Modell nimmt Satz 3 als besondere Regel für § 125 (Annahme): `fassungAnzuwenden125` rechnet nach dem Verstoß, `geschaeftsjahrRAEG127` gilt für die übrigen Bestimmungen des Satzes 1.
* **‚nach diesem Zeitpunkt‘ (§ 127 Abs 4 Satz 2):** Der Zeitpunkt ist das Inkrafttreten mit 1. Jänner 2006. Ob eine Wahl an diesem Tag ‚nach‘ ihm liegt, sagt der Text nicht: `p30aAnzuwenden127` gibt an diesem Tag `offen`.
* **Abs 14 gegen Abs 29 (Fassung des § 6 Abs 1 und § 10 Abs 1):** Für Gesellschaften, die vor dem 1. März 2014 angemeldet wurden, ordnet Abs 14 die Fassung des GesRÄG 2013 ‚weiter‘ an; Abs 29 setzt mit 1. Jänner 2024 die Fassung des GesRÄG 2023 in Kraft, ohne Abs 14 zu nennen. Welche ab 2024 gilt, sagt der Text nicht: `LesartAltfall127`, beide rechnen (`fassungKapitalNach127`); `altfall127_lesarten` zeigt, dass die Fassungen abweichen, der Mindestbetrag von 10 000 Euro aber gleich ist. Für Abs 15 (§ 54 Abs 3) gilt dasselbe.
* **Inanspruchnahme am 1. Jänner 2024 eingetragen (§ 127 Abs 30 Satz 1):** § 10b ist mit Ablauf des 31. Dezember 2023 außer Kraft. Ob eine Eintragung an diesem Tag selbst noch erfasst ist, sagt der Text nicht: `solcheGesellschaft127` gibt `offen`. Ebenso für eine Eintragung vor dem 1. März 2014, an dem § 10b in Kraft trat (Abs 13): Der Text sieht sie nicht vor, sagt aber auch nicht, dass sie nicht erfasst ist (`offen`).
* **Verurteilungen mit Rechtskraft vor dem 1. Jänner 2024 (§ 127 Abs 28):** Abs 28 ordnet die Anwendung des § 15 Abs 1a und 1b für spätere Rechtskraft an, ohne ‚nur‘. Ob frühere Verurteilungen ausgenommen sind, sagt der Text nicht: `LesartAbs28_127`, beide rechnen (`abs28Anzuwenden127`, `disqualifiziert127`); `disqualifiziert127_abweichung` zeigt die Abweichung.
* **Abs 19 Satz 1 und 2:** Das RIS teilt den Satz nach ‚BGB.‘ (Anmerkung: richtig BGBl. I Nr. 112/2015). Das Modell liest beide Teile als einen Satz: § 25 in dieser Fassung tritt mit 1. Jänner 2016 in Kraft.
* **Kundmachung des Gesetzes (§ 127 Abs 1):** Ob das Gesetz am Tag, der drei Monate nach der Kundmachung der Zahl nach entspricht, oder am Tag danach wirksam wird, sagt der Text nicht: `wirksamkeit127` gibt an diesem Tag `offen`. Der Tag der Kundmachung ist Eingabe.

## Befunde

Das Modul `Schlussbestimmungen121` bildet §§ 125 und 127 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Abgleich mit `UGB.UeberwachungUebermittlungspflicht` (§ 283 UGB; `zwangsstrafe125_und_283`):** Gleich: der Faktor drei für mittelgroße und sechs für große Gesellschaften (`UGB.UeberwachungUebermittlungspflicht.faktorAbAbs4`) und die Obergrenze von 3 600 Euro. Abweichend: § 125 kennt keine Untergrenze (§ 283 Abs 1: 700 Euro), für Kleinstgesellschaften gilt keine geringere Obergrenze (§ 283: 1 800 Euro), und der Faktor gilt erst, wenn die Pflicht auch nach einer weiteren Zwangsstrafe nicht befolgt wird (nach § 283 Abs 5 schon im ordentlichen Verfahren).
* **Abgleich mit `GmbHG.Geschaeftsfuehrer15` (`disqualifiziert127_abweichung`, `disqualifiziert127_wie_15`):** `disqualifiziert15` rechnet die Disqualifikation auch für Verurteilungen, die vor dem 1. Jänner 2024 rechtskräftig wurden. Für eine Rechtskraft am 1. Juni 2023 und den Stichtag 15. Jänner 2024 gibt es `ja`; nach § 127 Abs 28 in der Gegenlesart (nur spätere Rechtskraft) `nein`, nach dem Wortlaut `offen`. Für Rechtskraft nach dem 31. Dezember 2023 rechnen beide in beiden Lesarten gleich.
* **Abgleich mit `GmbHG.Aufsichtsrat29` (`wahlNichtig127_und_30`):** `wahlNichtig30` rechnet die Nichtigkeit ohne Zeitpunkt der Wahl. Nach § 127 Abs 24 gilt das Mindestanteilsgebot nur für Wahlen und Entsendungen nach dem 31. Dezember 2017; für eine Wahl im Jahr 2017 weichen beide ab.
* **Abgleich mit `GmbHG.Anmeldung9` (`privilegierung127_und_11`):** Der erste Tag ohne § 10b (`Anmeldung9.ersterTagOhneParagraph10b`) ist der Tag nach dem 31. Dezember 2023 (§ 127 Abs 29 Satz 2). Für eine Gesellschaft, deren Inanspruchnahme erst am 2. Jänner 2024 eingetragen wurde, gibt `Anmeldung9.gruendungsprivilegierungEinzutragen11` `offen`; nach § 127 Abs 29 und 30 ist § 10b auf sie nicht mehr anzuwenden (`ausgeschlossen`). § 127 könnte die dort offene Wortlautfrage schließen; das Modul ändert `Anmeldung9` nicht.
* **Abgleich mit `GmbHG.Gesellschaftsvertrag4` (`mindestStammkapital127_wie_6`):** Nach der geltenden Fassung rechnen beide Module 10 000 Euro, in beiden Lesarten des Abs 14.

**Annahmen:**

* Kodierung: Pflicht, Befugnis oder Geltung = `besteht`; ausdrücklich ausgeschlossen, nicht (mehr) in Kraft oder ‚erstmals‘ später anzuwenden = `ausgeschlossen`; Norm schweigt = ‚nicht geregelt‘. ‚tritt mit … in Kraft‘ gilt ab Beginn dieses Tages, ‚mit Ablauf des …‘ bis zum Ende dieses Tages. ‚ist anzuwenden, wenn …‘ und ‚gilt für …‘ ohne ‚nur‘ oder ‚erstmals‘ geben für frühere Fälle ‚nicht geregelt‘.
* Beträge in Cent. Die Größenklasse (§ 24 Abs 5 FBG) ist Eingabe; die Zählung der Zwangsstrafen beginnt bei 1 (die erste Strafe nach § 125 Satz 1, die zweite die weitere nach § 24 Abs 2 FBG, ab der dritten gilt § 24 Abs 5 FBG). Ermessen in der Höhe innerhalb des Rahmens rechnet das Modell nicht.
* Die Frist von zwei Monaten nach § 24 Abs 2 FBG: ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht; offener Rahmen zwischen keiner Verschiebung und Art 5 EuFrÜb (`Kapitalherabsetzung54.rahmenOffen54`). Tage als `KalenderTag`.
* Die Fassung des § 6 Abs 1 vor dem GesRÄG 2013 nimmt das Modell mit 35 000 Euro (RIS, Fassung vom 1. Jänner 2013, Dokument NOR12040497); frühere Fassungen (Schilling) erfasst es nicht. Der Tag der Kundmachung des Nachhaltigkeitsberichtsgesetzes (Abs 31) ist Eingabe.
* `fassungAnzuwenden125`: Ordnet § 127 für einen Verstoß eine neuere Fassung an, ist eine ältere für ihn `ausgeschlossen` (je Verstoß eine Fassung, Annahme). Den Inhalt der früheren Fassungen des § 125 rechnet das Modell nicht.

## Mutationstest

`tools/mutiere.py` mit `-j 1` (voller Lauf, ohne das Beispiel `musterAlt127`): 400 Mutanten, 373 gültig, 328 getötet, 45 überlebt, 27 ungültig.

Getötet mit neuen Teilsätzen (Nachlauf mit `-j 1` über `inKraftAb127`, `fassungAnzuwenden125`, `fassungKapitalNach127`, `geschaeftsjahrRAEG127`, `quoteZeitlich127`, `wahlNichtig127`, `solcheGesellschaft127`, `p10bAnzuwenden127` und `eintragungAenderung127`: 204 Mutanten, 199 gültig, 197 getötet, 2 überlebt, 5 ungültig): verschobene Tage des Inkrafttretens der Abs 6, 7, 18 und 21 (`inKraft127_beispiele`), die Grenzen 28. Februar 2014, 1. Juli 2013 und 31. Dezember 2023 (`fassungKapital127_beispiele`), der 31. Dezember 2015 (`uebergang127_beispiele`), ein Nachrücken am Tag der Wahl (`quoteZeitlich127_beispiele`), die Wahl am 31. Dezember 2017 und 1. Jänner 2018 (`wahlNichtig127_und_30`), Eintragungen am 1. März 2014 und 31. Dezember 2023 und der Stichtag 1. Jänner 2024 (`p10bAnzuwenden127_beispiele`), die Anmeldung am 1. Jänner 2025 (`abs30_127_beispiele`). Vier Überlebende in `fassungAnzuwenden125` zeigten eine wirkungslose Prüfung des 19. Juli 2015 für die frühere Fassung (jeder spätere Verstoß liegt nach dem 1. Jänner 2011); sie ist gestrichen.

Gleichwertig und deshalb überlebend: ein anderes Ziel desselben Zweigs von `verweis125` (Abs 2 bis 5) in `betrag125`, `weitereZwangsstrafe125`, `veroeffentlichung125` und `ersteZwangsstrafe125`; vertauschte Argumente von `Nachschuesse72.anwenden73` in `veroeffentlichung125` und `vollstreckung125` (der Verweis ist `besteht`, das Ziel nie `ausgeschlossen`); vertauschte Glieder des Kleene-‚und‘ in `weitereZwangsstrafe125`; `≤` statt `<` beim Tag der Erfüllung in `weitereZwangsstrafe125` (an diesem Tag ist die Erfüllung so rechtzeitig, wie die Frist noch läuft; beide Glieder ergeben dasselbe); die Lesarten und `fassung54_127` statt `fassung6_127` in `mindestStammkapitalAm127` (gleiche Beträge, `altfall127_lesarten`; gleiche Definition); `p127Abs16und17` statt `p10b` in `p10bAnzuwenden127` (gleicher letzter Tag, auch im Nachlauf).

Handmutanten für Definitionen ohne gültigen Werkzeug-Mutanten (Kopien unter `~/scratch/gmbhg/tmp-Schlussbestimmungen121/`), alle getötet: `anzuhalten125` mit `besteht` für eine andere Pflicht (`anzuhalten125_beispiele`), `verweis125` mit `besteht` für Abs 1 (`verweis125_umfang`), `rechtsmittelDerGesellschaft125` mit `besteht` nach dem Wortlaut (`rechtsmittel125_sichten`), `beendigungDurchZeitablauf127` mit ‚nicht geregelt‘ bei Weitergeltung (`p10bAnzuwenden127_beispiele`).

Nachlauf nach dem Review mit `-j 1` über die geänderten Definitionen `ersteZwangsstrafe125`, `fassungAnzuwenden125`, `abs28Anzuwenden127`, `disqualifiziert127`, `solcheGesellschaft127`, `p10bAnzuwenden127`, `beendigungDurchZeitablauf127`, `eintragungAenderung127`, `glaeubigeraufruf127` und `inKraftAb127` (dessen früherer Satz ‚alle Tage‘ ist gestrichen; die Tage prüft jetzt `inKraft127_beispiele` je Absatz am Tag des Inkrafttretens und am Tag davor): 162 Mutanten, 153 gültig, 148 getötet, 5 überlebt, 9 ungültig. Überlebend und gleichwertig: drei andere Ziele desselben Zweigs von `verweis125` in `ersteZwangsstrafe125` und zweimal `p127Abs16und17` statt `p10b` in `p10bAnzuwenden127` (gleicher letzter Tag). `beendigungDurchZeitablauf127` hat wieder keinen gültigen Werkzeug-Mutanten; der Handmutant mit ‚nicht geregelt‘ bei Weitergeltung ist getötet (`p10bAnzuwenden127_beispiele`).

## Nicht modelliert

Nicht abgebildet sind die Vollzugsklausel des § 127 Abs 1 (wer mit dem Vollzug beauftragt ist; gerechnet ist nur das Wirksamwerden), der Inhalt der früheren Fassungen der in § 127 genannten Bestimmungen, die sinngemäße Anwendung des § 283 Abs 2 und 3 UGB bei der Zwangsstrafverfügung (§ 24 Abs 4 FBG, gerechnet ist nur, ob das Gericht so vorgehen kann), die Befugnis zur Erlassung der Verordnungen vor dem 1. Jänner 2018 (§ 127 Abs 22 Satz 2, gerechnet ist das Inkraftsetzen) und der Antrag RS0130284. 
* @nicht-modelliert 10001720/p121/t1: aufgehoben durch Art. III Z 17 BGBl. Nr. 475/1990; kein geltender Text.
* @nicht-modelliert 10001720/p127/abs15/satz2: Anmerkung des RIS (Abs. 16 und 17 aufgehoben durch Art. 2 Z 7, BGBl. I Nr. 179/2023), keine geltende Regel.
* @nicht-modelliert 10001720/p127/abs22/satz3: Anmerkung des RIS (Abs. 23 aufgehoben durch Art. 2, BGBl. I Nr. 157/2020), keine geltende Regel.
* @nicht-modelliert 10002997/p24/abs1: Vom Verweis des § 125 Satz 2 nicht erfasst (er nennt Abs 2 bis 5); Pflichten und Höchstbetrag stehen in § 125 Satz 1 (`verweis125_umfang`).
* @nicht-modelliert 10002997/p24/abs3/satz2: Form der Zustellung (wie eine Klage); der Text nennt keine Folge eines Mangels, und das Modell rechnet keine Zustellung.
* @nicht-modelliert 10002997/p24/abs5/satz2: Beweisgrundlage der Größenklasse (‚kann‘); die Klasse ist Eingabe von `betrag125`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 121, 125, 127 GmbHG, § 24 FBG, OGH RS0112094, RS0060240 | `zwangsstrafe125_und_283`, `weitereZwangsstrafe125_feiertag`, `disqualifiziert127_abweichung`, `wahlNichtig127_und_30`, `altfall127_lesarten`, `privilegierung127_und_11`

namespace AustrianLawLean.GmbHG.Schlussbestimmungen121

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)

/-! ## Zwangsstrafen (§ 125) -/

/-- Eine Pflicht, zu deren Befolgung angehalten werden könnte. -/
inductive Pflicht125 where
  /-- § 30d. -/
  | p30d
  /-- § 30j Abs 2. -/
  | p30jAbs2
  /-- § 30j Abs 3. -/
  | p30jAbs3
  /-- § 91 Abs 1 erster Satz. -/
  | p91Abs1Satz1
  /-- § 93 Abs 3. -/
  | p93Abs3
  /-- Eine andere Pflicht. -/
  | andere
  deriving DecidableEq, Repr

/-- Wer angehalten werden könnte. -/
inductive Verpflichteter125 where
  | geschaeftsfuehrer
  | liquidator
  /-- Bei einer inländischen Zweigniederlassung die für sie im Inland vertretungsbefugte Person. -/
  | vertreterDerZweigniederlassung
  | andere
  deriving DecidableEq, Repr

/-- **§ 125 Satz 1:** Ist die Person vom Gericht durch Zwangsstrafen zur Befolgung der Pflicht anzuhalten? Geschäftsführer, Liquidatoren und die im Inland vertretungsbefugten Personen einer Zweigniederlassung zu den §§ 30d, 30j Abs 2 und 3, 91 Abs 1 erster Satz und 93 Abs 3: `besteht`. Andere Pflichten oder Personen nennt § 125 nicht (‚unbeschadet der allgemeinen unternehmensrechtlichen Vorschriften‘): ‚nicht geregelt‘.
    * @key 10001720/p125/t1/satz1 -/
def anzuhalten125 (p : Pflicht125) (v : Verpflichteter125) : Ausgang :=
  match p, v with
  | .andere, _ => .nichtGeregelt
  | _, .andere => .nichtGeregelt
  | _, _ => .besteht

/-- Ein Absatz des § 24 FBG, auf den § 125 Satz 2 verweisen könnte. -/
inductive Ziel125 where
  | abs1
  | abs2
  | abs3
  | abs4
  | abs5
  deriving DecidableEq, Repr

/-- **§ 125 Satz 2 (Verweis):** Ist der Absatz des § 24 FBG anzuwenden? Abs 2 bis 5: `besteht`; Abs 1 nennt der Satz nicht (‚nicht geregelt‘).
    * @key 10001720/p125/t1/satz2 -/
def verweis125 : Ziel125 → Ausgang
  | .abs1 => .nichtGeregelt
  | _ => .besteht

/-- Der Höchstbetrag des § 125 Satz 1 und des § 24 Abs 2 FBG: 3 600 Euro, in Cent.
    * @key 10001720/p125/t1/satz1 -/
def grenze125 : Nat := 360000

/-- **§ 125 Satz 1 mit § 24 Abs 2 und 5 FBG:** Darf die `nr`-te Zwangsstrafe (ab 1) mit `betrag` Cent verhängt werden?
    * Die erste: bis 3 600 Euro (§ 125 Satz 1).
    * Die zweite, weitere: bis 3 600 Euro (§ 24 Abs 2 Satz 1 FBG); wiederholt zulässig (Satz 2).
    * Ab der dritten (‚auch nach Verhängung einer weiteren Zwangsstrafe nicht nach‘): bei mittelgroßen Gesellschaften das Dreifache, bei großen das Sechsfache (§ 24 Abs 5 Satz 1 FBG).
    * Bis zur Grenze `besteht` die Befugnis, darüber `ausgeschlossen`. Die Verweise rechnen über `verweis125` und `Nachschuesse72.anwenden73`.
    * Keine Strafe (`nr = 0`) oder kein Betrag: `none`.
    * @key 10001720/p125/t1/satz1
    * @key 10002997/p24/abs2/satz1
    * @key 10002997/p24/abs2/satz2
    * @key 10002997/p24/abs5/satz1 -/
def betrag125 (klasse : Klasse) (nr betrag : Nat) : Option Ausgang :=
  if nr = 0 ∨ betrag = 0 then none
  else if nr = 1 then some (if betrag ≤ grenze125 then .besteht else .ausgeschlossen)
  else if nr = 2 then
    some (Nachschuesse72.anwenden73 (verweis125 .abs2) (if betrag ≤ grenze125 then .besteht else .ausgeschlossen))
  else
    some (Nachschuesse72.anwenden73 (verweis125 .abs5)
      (if betrag ≤ UGB.UeberwachungUebermittlungspflicht.faktorAbAbs4 klasse * grenze125 then .besteht else .ausgeschlossen))

/-- **§ 24 Abs 2 Satz 1 FBG (Frist, offener Rahmen):** zwei Monate nach Eintritt der Rechtskraft des Beschlusses über die Verhängung (`Datum.plusMonate`); ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht: zwischen keiner Verschiebung und Art 5 EuFrÜb (`Kapitalherabsetzung54.rahmenOffen54`).
    * @key 10002997/p24/abs2/satz1 -/
def befolgungsfristEnde125 (k : Fristkalender) (rechtskraft : KalenderTag) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .keine .art5 k (Datum.plusMonate rechtskraft.val 2).toTag

/-- **§ 125 Satz 2 mit § 24 Abs 2 Satz 1 FBG:** Ist am Tag `tag` eine weitere Zwangsstrafe zu verhängen? Wenn die Frist von zwei Monaten nach der Rechtskraft abgelaufen ist und der Betroffene der Anordnung nicht rechtzeitig nachgekommen ist (`befolgung`, der Tag der Erfüllung; eine Erfüllung nach `tag` zählt am Tag `tag` nicht): `besteht`; sonst ‚nicht geregelt‘; im Rahmen `offen`. Ein Tag vor der Rechtskraft: `none`. Am Tag der Rechtskraft ist die Frist nicht abgelaufen.
    * @key 10002997/p24/abs2/satz1 -/
def weitereZwangsstrafe125 (k : Fristkalender) (rechtskraft tag : KalenderTag) (befolgung : Option KalenderTag) : Option Ausgang :=
  if tag.val.toTag < rechtskraft.val.toTag then none
  else
    let e := befolgungsfristEnde125 k rechtskraft
    let abgelaufen := Wertung.nicht (e.rechtzeitig tag.val.toTag)
    let befolgtRechtzeitig : Wertung :=
      match befolgung with
      | none => .nein
      | some b => if tag.val.toTag < b.val.toTag then .nein else e.rechtzeitig b.val.toTag
    some (Nachschuesse72.anwenden73 (verweis125 .abs2)
      (folgeWenn (Wertung.und abgelaufen (Wertung.nicht befolgtRechtzeitig))))

/-- **§ 125 Satz 2 mit § 24 Abs 2 Satz 1 FBG:** Ist der Beschluss über die `nr`-te Zwangsstrafe (ab 1) zu veröffentlichen? ‚wurde zuvor bereits einmal nach diesem Absatz vorgegangen‘: Die zweite Strafe ist das erste Vorgehen nach Abs 2; ab der dritten `besteht` die Pflicht, davor ‚nicht geregelt‘. Keine Strafe: `none`.
    * @key 10002997/p24/abs2/satz1 -/
def veroeffentlichung125 (nr : Nat) : Option Ausgang :=
  if nr = 0 then none
  else some (Nachschuesse72.anwenden73 (verweis125 .abs2) (if 3 ≤ nr then .besteht else .nichtGeregelt))

/-- **§ 125 Satz 2 mit § 24 Abs 3 Satz 1 und Abs 4 FBG:** Darf die erste Zwangsstrafe verhängt werden? Nach Aufforderung und Androhung einer konkreten Strafe `besteht` die Befugnis (Abs 3). Ohne sie nur mit Zwangsstrafverfügung, wenn der Pflichtverstoß anhand der Umstände naheliegt (Abs 4, Wertung): naheliegend `besteht`, offen `offen`. Nicht naheliegend oder ganz ohne Androhung und Zwangsstrafverfügung: ‚nicht geregelt‘. Abs 3 (‚ist … aufzufordern‘) ist eine Ordnungsvorschrift ohne genannte Rechtsfolge, und Abs 4 (‚kann …, wenn‘) nennt keine notwendige Bedingung; ein Verbot wäre ein Umkehrschluss.
    * @key 10002997/p24/abs3/satz1
    * @key 10002997/p24/abs4 -/
def ersteZwangsstrafe125 (aufgefordertUndAngedroht zwangsstrafverfuegung : Bool) (naheliegend : Wertung) : Ausgang :=
  if aufgefordertUndAngedroht then Nachschuesse72.anwenden73 (verweis125 .abs3) .besteht
  else if zwangsstrafverfuegung then
    Nachschuesse72.anwenden73 (verweis125 .abs4)
      (folgeWenn naheliegend)
  else Nachschuesse72.anwenden73 (verweis125 .abs3) .nichtGeregelt

/-- **§ 125 Satz 2 mit § 24 Abs 5 Satz 3 FBG (OGH RS0060240):** Ist eine Zwangsstrafe zu vollstrecken? Eine verhängte `besteht`, auch wenn der Anordnung nachgekommen wurde oder ihre Erfüllung unmöglich geworden ist; deshalb hat die Funktion für beides keine Eingabe. Ohne Verhängung ‚nicht geregelt‘.
    * @key 10002997/p24/abs5/satz3 -/
def vollstreckung125 (verhaengt : Bool) : Ausgang :=
  Nachschuesse72.anwenden73 (verweis125 .abs5) (if verhaengt then .besteht else .nichtGeregelt)

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht125 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **OGH RS0112094:** Kann die Gesellschaft gegen die über ihren Geschäftsführer verhängte Zwangsstrafe ein Rechtsmittel erheben? Nach dem Wortlaut sagt § 125 nichts (‚nicht geregelt‘), nach der Rechtsprechung `besteht` die Legitimation. Siehe Spannungen.
    * @key 10001720/p125/t1/satz1 -/
def rechtsmittelDerGesellschaft125 : Sicht125 → Ausgang
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => .besteht

/-! ## Inkrafttreten und Außerkrafttreten (§ 127) -/

/-- **Liegt `tag` nach dem `stichtag`?** Kalendarisch, ohne den Stichtag selbst.
    * Keine Stelle des Gesetzes; Baustein für ‚nach dem …‘ in § 127. -/
def nachDem127 (stichtag tag : Datum) : Bool := Datum.lt stichtag tag

/-- **§ 127 Abs 1:** Ist das Gesetz am Tag `tag` wirksam? ‚drei Monate nach seiner Kundmachung‘ (`Datum.plusMonate`): davor `ausgeschlossen`, danach `besteht`; am Tag, der der Zahl nach drei Monate später liegt, sagt der Text nicht, ob die Wirksamkeit an ihm oder am Tag danach beginnt: `offen`.
    * @key 10001720/p127/abs1 -/
def wirksamkeit127 (kundmachung tag : Datum) : Ausgang :=
  let e := (Datum.plusMonate kundmachung 3).toTag
  if tag.toTag < e then .ausgeschlossen else if tag.toTag = e then .offen else .besteht

/-- Eine Novelle, deren Inkrafttreten § 127 regelt (nach dem Absatz). -/
inductive Novelle127 where
  | abs2 | abs3 | abs4 | abs5 | abs6 | abs7 | abs8 | abs9 | abs11 | abs12 | abs13 | abs18 | abs19 | abs20
  | abs21 | abs22 | abs24 | abs25 | abs27 | abs28 | abs29 | abs31
  deriving DecidableEq, Repr

/-- **§ 127 Abs 2 bis 31 (Inkrafttreten):** Der Tag, mit dem die Bestimmungen der Novelle in Kraft treten. Abs 31: ‚mit Ablauf des Tages der Kundmachung‘, also am Tag nach der Kundmachung des Nachhaltigkeitsberichtsgesetzes (Eingabe).
    * @key 10001720/p127/abs2
    * @key 10001720/p127/abs3
    * @key 10001720/p127/abs4/satz1
    * @key 10001720/p127/abs5/satz1
    * @key 10001720/p127/abs6
    * @key 10001720/p127/abs7
    * @key 10001720/p127/abs8/satz1
    * @key 10001720/p127/abs9
    * @key 10001720/p127/abs11/satz1
    * @key 10001720/p127/abs12
    * @key 10001720/p127/abs13
    * @key 10001720/p127/abs18/satz1
    * @key 10001720/p127/abs19/satz1
    * @key 10001720/p127/abs19/satz2
    * @key 10001720/p127/abs20
    * @key 10001720/p127/abs21
    * @key 10001720/p127/abs22/satz1
    * @key 10001720/p127/abs24/satz1
    * @key 10001720/p127/abs25
    * @key 10001720/p127/abs27
    * @key 10001720/p127/abs28
    * @key 10001720/p127/abs29/satz1
    * @key 10001720/p127/abs31 -/
def inKraftAb127 (kundmachungNaBeG : Datum) : Novelle127 → Datum
  | .abs2 | .abs3 => ⟨2002, 1, 1⟩
  | .abs4 => ⟨2006, 1, 1⟩
  | .abs5 => ⟨2007, 1, 1⟩
  | .abs6 => ⟨2006, 7, 1⟩
  | .abs7 => ⟨2007, 12, 15⟩
  | .abs8 => ⟨2008, 6, 1⟩
  | .abs9 => ⟨2010, 8, 1⟩
  | .abs11 => ⟨2011, 8, 1⟩
  | .abs12 => ⟨2013, 7, 1⟩
  | .abs13 => ⟨2014, 3, 1⟩
  | .abs18 => ⟨2015, 7, 20⟩
  | .abs19 => ⟨2016, 1, 1⟩
  | .abs20 => ⟨2016, 6, 17⟩
  | .abs21 => ⟨2016, 12, 6⟩
  | .abs22 | .abs24 => ⟨2018, 1, 1⟩
  | .abs25 => ⟨2019, 1, 1⟩
  | .abs27 => ⟨2022, 12, 1⟩
  | .abs28 | .abs29 => ⟨2024, 1, 1⟩
  | .abs31 => Datum.folgetag kundmachungNaBeG

/-- **§ 127 Abs 2 bis 31:** Ist die Novelle am Tag `tag` in Kraft? Ab dem Tag des Inkrafttretens `besteht`, davor `ausgeschlossen`.
    * @key 10001720/p127/abs2 -/
def inKraft127 (kundmachungNaBeG : Datum) (n : Novelle127) (tag : Datum) : Ausgang :=
  if Datum.lt tag (inKraftAb127 kundmachungNaBeG n) then .ausgeschlossen else .besteht

/-- Eine Bestimmung, deren Außerkrafttreten § 127 regelt. -/
inductive Aufhebung127 where
  /-- § 61 Abs 3 (Abs 5 Satz 2). -/
  | p61Abs3
  /-- § 122 (Abs 19 Satz 2). -/
  | p122
  /-- § 76 Abs 4 in der Fassung vor der GREx (Abs 26). -/
  | p76Abs4
  /-- § 10b samt Überschrift (Abs 29 Satz 2). -/
  | p10b
  /-- § 127 Abs 16 und 17 (Abs 29 Satz 2). -/
  | p127Abs16und17
  deriving DecidableEq, Repr

/-- **§ 127 Abs 5 Satz 2, Abs 19 Satz 2, Abs 26, Abs 29 Satz 2:** Der letzte Tag, an dem die Bestimmung in Kraft ist (‚mit Ablauf des …‘).
    * @key 10001720/p127/abs5/satz2
    * @key 10001720/p127/abs19/satz2
    * @key 10001720/p127/abs26
    * @key 10001720/p127/abs29/satz2 -/
def letzterTag127 : Aufhebung127 → Datum
  | .p61Abs3 => ⟨2006, 12, 31⟩
  | .p122 => ⟨2015, 12, 31⟩
  | .p76Abs4 => ⟨2021, 6, 30⟩
  | .p10b | .p127Abs16und17 => ⟨2023, 12, 31⟩

/-- **§ 127 Abs 5 Satz 2, Abs 19 Satz 2, Abs 26, Abs 29 Satz 2:** Ist die Bestimmung am Tag `tag` außer Kraft? Nach dem letzten Tag `ausgeschlossen` (nicht mehr in Kraft); bis dahin sagt § 127 nichts (‚nicht geregelt‘). Die Weitergeltung des § 10b nach Abs 30 rechnet `p10bAnzuwenden127`.
    * @key 10001720/p127/abs29/satz2 -/
def nochInKraft127 (a : Aufhebung127) (tag : Datum) : Ausgang :=
  if nachDem127 (letzterTag127 a) tag then .ausgeschlossen else .nichtGeregelt

/-! ## Übergangsregeln (§ 127) -/

/-- **§ 127 Abs 4 Satz 2:** Ist § 30a auf den am Tag `wahl` gewählten oder entsandten Aufsichtsrat anzuwenden? ‚nur auf nach diesem Zeitpunkt‘ (1. Jänner 2006): notwendige Bedingung; vor diesem Tag `ausgeschlossen`, danach ‚nicht geregelt‘; am 1. Jänner 2006 selbst `offen` (siehe Wortlautfragen).
    * @key 10001720/p127/abs4/satz2 -/
def p30aAnzuwenden127 (wahl : Datum) : Ausgang :=
  let z : Datum := ⟨2006, 1, 1⟩
  notwendigeBedingung (if Datum.lt wahl z then .nein else if wahl = z then .offen else .ja)

/-- **§ 127 Abs 4 Satz 3:** Gilt § 30k Abs 1 in der Fassung BGBl. I Nr. 59/2005 für das Geschäftsjahr, das am Tag `beginn` beginnt? Nach dem 31. Dezember 2005 `besteht`, sonst ‚nicht geregelt‘.
    * @key 10001720/p127/abs4/satz3 -/
def konzernabschluss127 (beginn : Datum) : Ausgang :=
  if nachDem127 ⟨2005, 12, 31⟩ beginn then .besteht else .nichtGeregelt

/-- **§ 127 Abs 8 Satz 2:** Ist § 6a Abs 4 auf die Bestellung zum Prüfer am Tag `bestellung` anzuwenden? Nach dem 31. Mai 2008 `besteht`, sonst ‚nicht geregelt‘.
    * @key 10001720/p127/abs8/satz2 -/
def pruefer127 (bestellung : Datum) : Ausgang :=
  if nachDem127 ⟨2008, 5, 31⟩ bestellung then .besteht else .nichtGeregelt

/-- Welche Fassung des § 30g Abs 4a. -/
inductive Fassung30g127 where
  /-- Die bisher geltende Fassung. -/
  | bisher
  /-- Die Fassung BGBl. I Nr. 70/2008. -/
  | bgbl70_2008
  deriving DecidableEq, Repr

/-- **§ 127 Abs 8 Satz 3:** Welche Fassung des § 30g Abs 4a gilt für das Geschäftsjahr, das am Tag `beginn` beginnt? Nach dem 31. Dezember 2008 die neue, ‚bis dorthin‘ die bisher geltende.
    * @key 10001720/p127/abs8/satz3 -/
def fassung30g127 (beginn : Datum) : Fassung30g127 :=
  if nachDem127 ⟨2008, 12, 31⟩ beginn then .bgbl70_2008 else .bisher

/-- **§ 127 Abs 8 Satz 4:** Ist § 30j Abs 5 Z 11 auf den am Tag `abschluss` geschlossenen Vertrag anzuwenden? Nach dem 31. Mai 2008 `besteht`, sonst ‚nicht geregelt‘.
    * @key 10001720/p127/abs8/satz4 -/
def vertrag127 (abschluss : Datum) : Ausgang :=
  if nachDem127 ⟨2008, 5, 31⟩ abschluss then .besteht else .nichtGeregelt

/-- Eine Fassung des § 125. -/
inductive Fassung125 where
  /-- Die Fassung vor dem Budgetbegleitgesetz 2011. -/
  | vorBBG2011
  /-- Die Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010. -/
  | bbg2011
  /-- Die Fassung BGBl. I Nr. 22/2015. -/
  | bgbl22_2015
  deriving DecidableEq, Repr

/-- **§ 127 Abs 10 und Abs 18 Satz 3:** Ist die Fassung des § 125 auf einen Verstoß anzuwenden, der am Tag `verstoss` gesetzt wurde (`dauertNach19Juli2015Fort`: er dauert nach dem 19. Juli 2015 fort)?
    * BGBl. I Nr. 22/2015: für Verstöße nach dem 19. Juli 2015 oder fortdauernde `besteht`, sonst ‚nicht geregelt‘ (Abs 18 Satz 3 sagt nicht ‚nur‘).
    * Budgetbegleitgesetz 2011: ordnet Abs 18 Satz 3 die neuere Fassung an, `ausgeschlossen` (für einen Verstoß gilt eine Fassung); sonst für Verstöße nach dem 1. Jänner 2011 `besteht`, davor ‚nicht geregelt‘.
    * Die frühere Fassung: ordnet Abs 10 oder Abs 18 Satz 3 eine neuere an, `ausgeschlossen`; sonst ‚nicht geregelt‘: § 127 sagt nicht, dass sie für frühere Verstöße gilt (kein Umkehrschluss).
    * @key 10001720/p127/abs10
    * @key 10001720/p127/abs18/satz3 -/
def fassungAnzuwenden125 (verstoss : Datum) (dauertNach19Juli2015Fort : Bool) : Fassung125 → Ausgang
  | .bgbl22_2015 => if nachDem127 ⟨2015, 7, 19⟩ verstoss || dauertNach19Juli2015Fort then .besteht else .nichtGeregelt
  | .bbg2011 =>
    if nachDem127 ⟨2015, 7, 19⟩ verstoss || dauertNach19Juli2015Fort then .ausgeschlossen
    else if nachDem127 ⟨2011, 1, 1⟩ verstoss then .besteht else .nichtGeregelt
  | .vorBBG2011 =>
    if dauertNach19Juli2015Fort || nachDem127 ⟨2011, 1, 1⟩ verstoss then .ausgeschlossen else .nichtGeregelt

/-- Welche Bestimmungen für eine Verschmelzung gelten. -/
inductive Fassung100_127 where
  /-- Die bis zum 31. Juli 2011 geltenden Bestimmungen. -/
  | bisher
  /-- § 100 Abs 1 in der Fassung des GesRÄG 2011. -/
  | gesRAEG2011
  deriving DecidableEq, Repr

/-- **§ 127 Abs 11 Satz 2:** Welche Bestimmungen gelten für eine Verschmelzung, bei der die Unterlagen (§ 97 Abs 1) am Tag `uebersendungOderVerzicht` übersandt wurden oder ein Verzicht darauf wirksam wurde? Vor dem 1. August 2011 die bisherigen, sonst (auch ohne Übersendung) die neuen.
    * @key 10001720/p127/abs11/satz2 -/
def fassung100_127 (uebersendungOderVerzicht : Option Datum) : Fassung100_127 :=
  match uebersendungOderVerzicht with
  | some d => if Datum.lt d ⟨2011, 8, 1⟩ then .bisher else .gesRAEG2011
  | none => .gesRAEG2011

/-- Eine Fassung des § 6 Abs 1, § 10 Abs 1 und § 54 Abs 3. -/
inductive FassungKapital127 where
  /-- Vor dem GesRÄG 2013. -/
  | vorGesRAEG2013
  /-- GesRÄG 2013, BGBl. I Nr. 109/2013 (Abs 12). -/
  | gesRAEG2013
  /-- BGBl. I Nr. 13/2014 (AbgÄG 2014, Abs 13). -/
  | abgAEG2014
  /-- GesRÄG 2023, BGBl. I Nr. 179/2023 (Abs 29). -/
  | gesRAEG2023
  deriving DecidableEq, Repr

/-- Wie Abs 14 und 15 neben Abs 29 zu lesen sind (Lesart, keine Voreinstellung). -/
inductive LesartAltfall127 where
  /-- Die Fassung des GesRÄG 2013 gilt für Altfälle auch nach dem 31. Dezember 2023 ‚weiter‘. -/
  | weiterNachAbs14
  /-- Ab dem 1. Jänner 2024 gilt auch für Altfälle die Fassung des GesRÄG 2023. -/
  | neuNachAbs29
  deriving DecidableEq, Repr

/-- **§ 127 Abs 12 bis 15 und Abs 29 Satz 1 (eine Lesart):** Welche Fassung gilt am Tag `tag` für eine Gesellschaft? `altfall`: die Anmeldung (der Gesellschaft nach § 9 Abs 1 für § 6 Abs 1 und § 10 Abs 1, der Herabsetzung nach § 55 Abs 1 für § 54 Abs 3) erfolgte vor dem 1. März 2014. Vor dem 1. Juli 2013 die frühere, bis zum 28. Februar 2014 die des GesRÄG 2013, bis zum 31. Dezember 2023 für Altfälle weiter die des GesRÄG 2013, sonst die des AbgÄG 2014; ab dem 1. Jänner 2024 die des GesRÄG 2023, für Altfälle nach der Lesart.
    * @key 10001720/p127/abs12
    * @key 10001720/p127/abs13
    * @key 10001720/p127/abs14
    * @key 10001720/p127/abs15/satz1
    * @key 10001720/p127/abs29/satz1 -/
def fassungKapitalNach127 (l : LesartAltfall127) (altfall : Bool) (tag : Datum) : FassungKapital127 :=
  if Datum.lt tag ⟨2013, 7, 1⟩ then .vorGesRAEG2013
  else if Datum.lt tag ⟨2014, 3, 1⟩ then .gesRAEG2013
  else if Datum.lt tag ⟨2024, 1, 1⟩ then (if altfall then .gesRAEG2013 else .abgAEG2014)
  else match l, altfall with
    | .weiterNachAbs14, true => .gesRAEG2013
    | _, _ => .gesRAEG2023

/-- **§ 127 Abs 14 (eine Lesart):** Welche Fassung des § 6 Abs 1 und § 10 Abs 1 gilt am Tag `tag` für eine Gesellschaft, die am Tag `anmeldung` zur Eintragung angemeldet wurde?
    * @key 10001720/p127/abs14 -/
def fassung6_127 (l : LesartAltfall127) (anmeldung tag : Datum) : FassungKapital127 :=
  fassungKapitalNach127 l (Datum.lt anmeldung ⟨2014, 3, 1⟩) tag

/-- **§ 127 Abs 15 Satz 1 (eine Lesart):** Welche Fassung des § 54 Abs 3 gilt am Tag `tag` für eine Gesellschaft, die die beabsichtigte Herabsetzung am Tag `anmeldung` angemeldet hat?
    * @key 10001720/p127/abs15/satz1 -/
def fassung54_127 (l : LesartAltfall127) (anmeldung tag : Datum) : FassungKapital127 :=
  fassungKapitalNach127 l (Datum.lt anmeldung ⟨2014, 3, 1⟩) tag

/-- **§ 6 Abs 1 in der Fassung:** das Mindeststammkapital in Cent. Vor dem GesRÄG 2013 35 000 Euro (RIS, Fassung vom 1. Jänner 2013), GesRÄG 2013 10 000 Euro, AbgÄG 2014 35 000 Euro, GesRÄG 2023 10 000 Euro.
    * @key 10001720/p127/abs12
    * @key 10001720/p127/abs13
    * @key 10001720/p127/abs29/satz1 -/
def mindestStammkapital127 : FassungKapital127 → Nat
  | .vorGesRAEG2013 => 3500000
  | .gesRAEG2013 => 1000000
  | .abgAEG2014 => 3500000
  | .gesRAEG2023 => 1000000

/-- **§ 127 Abs 14 (beide Lesarten):** Das Mindeststammkapital am Tag `tag` für eine Gesellschaft, die am Tag `anmeldung` angemeldet wurde: gleich in beiden Lesarten, dann dieser Betrag; sonst `none`.
    * @key 10001720/p127/abs14 -/
def mindestStammkapitalAm127 (anmeldung tag : Datum) : Option Nat :=
  let a := mindestStammkapital127 (fassung6_127 .weiterNachAbs14 anmeldung tag)
  let b := mindestStammkapital127 (fassung6_127 .neuNachAbs29 anmeldung tag)
  if a = b then some a else none

/-- **§ 127 Abs 18 Satz 1 und 2:** Sind § 30a Abs 2 und 3, § 30e Abs 1 und § 30j Abs 5 in der Fassung BGBl. I Nr. 22/2015 auf das Geschäftsjahr anzuwenden, das am Tag `beginn` beginnt? ‚erstmalig‘ nach dem 31. Dezember 2015 `besteht`; auf frühere ist die frühere Fassung ‚weiterhin‘ anzuwenden: `ausgeschlossen`. § 125 rechnet `fassungAnzuwenden125` (Abs 18 Satz 3).
    * @key 10001720/p127/abs18/satz1
    * @key 10001720/p127/abs18/satz2 -/
def geschaeftsjahrRAEG127 (beginn : Datum) : Ausgang :=
  if nachDem127 ⟨2015, 12, 31⟩ beginn then .besteht else .ausgeschlossen

/-- **§ 127 Abs 20:** Ist der zusätzliche Bericht über die Prüfung des Geschäftsjahres zu erstellen, das am Tag `beginn` beginnt? ‚erstmals‘ nach dem 16. Juni 2016 `besteht`, davor `ausgeschlossen`.
    * @key 10001720/p127/abs20 -/
def zusaetzlicherBericht127 (beginn : Datum) : Ausgang :=
  if nachDem127 ⟨2016, 6, 16⟩ beginn then .besteht else .ausgeschlossen

/-- **§ 127 Abs 21:** Ist § 30k in der Fassung BGBl. I Nr. 20/2017 auf die Unterlagen des Geschäftsjahres anzuwenden, das am Tag `beginn` beginnt? ‚erstmalig‘ nach dem 31. Dezember 2016 `besteht`, davor `ausgeschlossen`.
    * @key 10001720/p127/abs21 -/
def unterlagen30k127 (beginn : Datum) : Ausgang :=
  if nachDem127 ⟨2016, 12, 31⟩ beginn then .besteht else .ausgeschlossen

/-- **§ 127 Abs 22 Satz 1:** Sind § 9a und § 10 Abs 2 und 3 in der Fassung des Deregulierungsgesetzes 2017 auf die Gesellschaft anzuwenden, die am Tag `anmeldung` zur Eintragung angemeldet wird? Nach dem 31. Dezember 2017 `besteht`, sonst ‚nicht geregelt‘.
    * @key 10001720/p127/abs22/satz1 -/
def vereinfachteGruendung127 (anmeldung : Datum) : Ausgang :=
  if nachDem127 ⟨2017, 12, 31⟩ anmeldung then .besteht else .nichtGeregelt

/-- **§ 127 Abs 22 Satz 2:** Darf eine Verordnung nach § 9a Abs 4, 5 und 7 mit dem Tag `inKraftsetzung` in Kraft gesetzt werden? ‚frühestens mit diesem Tag‘ (1. Jänner 2018): davor `ausgeschlossen`, sonst ‚nicht geregelt‘.
    * @key 10001720/p127/abs22/satz2 -/
def verordnung127 (inKraftsetzung : Datum) : Ausgang :=
  if Datum.lt inKraftsetzung ⟨2018, 1, 1⟩ then .ausgeschlossen else .nichtGeregelt

/-- **§ 127 Abs 24:** Ist das Mindestanteilsgebot (§ 30 Satz 3) bei der Wahl oder Entsendung am Tag `wahl` zu beachten? Für Wahlen und Entsendungen nach dem 31. Dezember 2017 `ja`; bestehende Mandate bleiben unberührt (`nein`); rückt ein vor dem 1. Jänner 2018 gewähltes oder entsandtes Ersatzmitglied am Tag `nachruecken` nach, ist das Gebot ab dem 1. Jänner 2018 zu beachten. Ein Nachrücken vor der Wahl: `none`.
    * @key 10001720/p127/abs24/satz1
    * @key 10001720/p127/abs24/satz2 -/
def quoteZeitlich127 (wahl : Datum) (nachruecken : Option Datum) : Option Wertung :=
  let neu := nachDem127 ⟨2017, 12, 31⟩ wahl
  match nachruecken with
  | none => some (Wertung.ofBool neu)
  | some n => if Datum.lt n wahl then none else some (Wertung.ofBool (neu || nachDem127 ⟨2017, 12, 31⟩ n))

/-- **§ 127 Abs 24 Satz 1 mit § 30 Satz 3:** Ist die Wahl oder Entsendung am Tag `wahl` nichtig? Wie `Aufsichtsrat29.wahlNichtig30`, wobei die Anwendbarkeit (`anwendbar`, `Aufsichtsrat29.quoteAnwendbar30`) zusätzlich eine Wahl nach dem 31. Dezember 2017 verlangt.
    * @key 10001720/p127/abs24/satz1 -/
def wahlNichtig127 (wahl : Datum) (anwendbar erfuellt : Wertung) : Ausgang :=
  Aufsichtsrat29.wahlNichtig30 (Wertung.und (Wertung.ofBool (nachDem127 ⟨2017, 12, 31⟩ wahl)) anwendbar) erfuellt

/-- Wie § 127 Abs 28 für Verurteilungen zu lesen ist, die vor dem 1. Jänner 2024 rechtskräftig wurden (Lesart, keine Voreinstellung). -/
inductive LesartAbs28_127 where
  /-- Wörtlich: Abs 28 ordnet die Anwendung für spätere Rechtskraft an und sagt über frühere nichts (‚nicht geregelt‘). -/
  | wortlaut
  /-- Gegenlesart (Umkehrschluss): auf frühere Verurteilungen sind § 15 Abs 1a und 1b nicht anzuwenden. -/
  | nurSpaetereRechtskraft
  deriving DecidableEq, Repr

/-- **§ 127 Abs 28 (eine Lesart):** Sind § 15 Abs 1a und 1b auf eine Verurteilung anzuwenden, die am Tag `rechtskraft` rechtskräftig wurde? Nach dem 31. Dezember 2023 `besteht`. Davor nach dem Wortlaut ‚nicht geregelt‘ (Abs 28 sagt nicht ‚nur‘), nach der Gegenlesart `ausgeschlossen`.
    * @key 10001720/p127/abs28 -/
def abs28Anzuwenden127 (l : LesartAbs28_127) (rechtskraft : Datum) : Ausgang :=
  if nachDem127 ⟨2023, 12, 31⟩ rechtskraft then .besteht
  else match l with
    | .wortlaut => .nichtGeregelt
    | .nurSpaetereRechtskraft => .ausgeschlossen

/-- **§ 127 Abs 28 mit § 15 Abs 1a und 1b (eine Lesart):** Ist die Person am Stichtag durch diese Verurteilung disqualifiziert? Ist Abs 28 anzuwenden (`abs28Anzuwenden127`), wie `Geschaeftsfuehrer15.disqualifiziert15`; ist er ausgeschlossen, `nein`; sagt § 127 nichts, `offen`, außer § 15 ist schon dem Tatbestand nach nicht erfüllt (`nein`).
    * @key 10001720/p127/abs28 -/
def disqualifiziert127 (l : LesartAbs28_127) (v : Geschaeftsfuehrer15.Verurteilung15) (stichtag : Datum) : Wertung :=
  match abs28Anzuwenden127 l v.rechtskraft with
  | .besteht => Geschaeftsfuehrer15.disqualifiziert15 v stichtag
  | .ausgeschlossen => .nein
  | _ => Wertung.und (Geschaeftsfuehrer15.disqualifiziert15 v stichtag) .offen

/-- **§ 127 Abs 30 Satz 1 (‚solche Gesellschaft‘):** Ist die Inanspruchnahme der Gründungsprivilegierung, eingetragen am Tag `eintragung`, ‚am 1. Jänner 2024 im Firmenbuch eingetragen‘? Ohne Eintragung `nein`; vor dem 1. Jänner 2024 `ja`; an diesem Tag `offen` (siehe Wortlautfragen); danach `nein`. Eine Eintragung vor dem 1. März 2014: § 10b trat erst mit diesem Tag in Kraft (Abs 13); ob eine frühere Eintragung erfasst ist, sagt der Text nicht: `offen`.
    * @key 10001720/p127/abs30/satz1 -/
def solcheGesellschaft127 (eintragung : Option Datum) : Wertung :=
  match eintragung with
  | none => .nein
  | some e =>
    if Datum.lt e ⟨2014, 3, 1⟩ then .offen
    else if Datum.lt e ⟨2024, 1, 1⟩ then .ja
    else if e = ⟨2024, 1, 1⟩ then .offen
    else .nein

/-- **§ 127 Abs 29 Satz 2 und Abs 30 Satz 1:** Ist § 10b am Tag `tag` auf die Gesellschaft anzuwenden? Bis zum 31. Dezember 2023 sagt § 127 nichts (‚nicht geregelt‘, § 10b ist in Kraft). Ab dem 1. Jänner 2024: für eine solche Gesellschaft `besteht` die Weitergeltung, sonst ist § 10b außer Kraft (`ausgeschlossen`), offen `offen`.
    * @key 10001720/p127/abs29/satz2
    * @key 10001720/p127/abs30/satz1 -/
def p10bAnzuwenden127 (eintragung : Option Datum) (tag : Datum) : Ausgang :=
    if Datum.lt tag ⟨2024, 1, 1⟩ then nochInKraft127 .p10b tag
    else match solcheGesellschaft127 eintragung with
      | .ja => .besteht
      | .nein => nochInKraft127 .p10b tag
      | .offen => .offen

/-- **§ 127 Abs 30 Satz 1 (Maßgabe):** Endet die Gründungsprivilegierung am Tag `tag` durch Zeitablauf (§ 10b Abs 5 Satz 2)? Gilt § 10b nach Abs 30 weiter, kommt es ‚zu keiner Beendigung … durch Zeitablauf‘: `ausgeschlossen`; offen `offen`; sonst sagt Abs 30 nichts.
    * @key 10001720/p127/abs30/satz1 -/
def beendigungDurchZeitablauf127 (eintragung : Option Datum) (tag : Datum) : Ausgang :=
    match p10bAnzuwenden127 eintragung tag with
    | .besteht => .ausgeschlossen
    | .offen => .offen
    | _ => .nichtGeregelt

/-- **§ 127 Abs 30 Satz 2:** Kann die Abänderung des Gesellschaftsvertrags, angemeldet am Tag `anmeldung`, eingetragen werden? In einer solchen Gesellschaft bei Anmeldung nach dem 31. Dezember 2024 ‚nur …, wenn‘ die Bestimmungen über die Gründungsprivilegierung beseitigt wurden: notwendige Bedingung (sonst `ausgeschlossen`); im Übrigen ‚nicht geregelt‘.
    * @key 10001720/p127/abs30/satz2 -/
def eintragungAenderung127 (eintragung : Option Datum) (anmeldung : Datum) (bestimmungenBeseitigt : Bool) : Ausgang :=
    ausschlussWenn (Wertung.und (solcheGesellschaft127 eintragung) (Wertung.ofBool (nachDem127 ⟨2024, 12, 31⟩ anmeldung && !bestimmungenBeseitigt)))

/-- **§ 127 Abs 30 Satz 3:** Ist für die Anmeldung einer solchen Abänderung ein Gläubigeraufruf erforderlich? Sind die neuen Stammeinlagen (`neu`) je Gesellschafter mindestens so hoch wie die bisherigen gründungsprivilegierten (`bisher`, gleiche Reihenfolge), ist er ‚nicht erforderlich‘ (`ausgeschlossen`); sonst sagt Satz 3 nichts. Ungleich lange oder leere Listen: `none`.
    * @key 10001720/p127/abs30/satz3 -/
def glaeubigeraufruf127 (eintragung : Option Datum) (neu bisher : List Nat) : Option Ausgang :=
  if neu.length ≠ bisher.length ∨ neu = [] then none
  else some (
    ausschlussWenn (Wertung.und (solcheGesellschaft127 eintragung) (Wertung.ofBool ((neu.zip bisher).all fun p => decide (p.2 ≤ p.1)))))

/-! ## Sätze: § 125 -/

/-- **Umfang des Verweises (§ 125 Satz 2):** § 24 Abs 2 bis 5 FBG, nicht Abs 1. -/
theorem verweis125_umfang :
    verweis125 .abs1 = .nichtGeregelt ∧ ∀ z, z ≠ .abs1 → verweis125 z = .besteht := by
  refine ⟨rfl, ?_⟩
  intro z h
  cases z <;> simp_all [verweis125]

/-- **§ 125 Satz 1:** Geschäftsführer zu § 30d, Liquidator zu § 93 Abs 3, Vertreter der Zweigniederlassung zu § 91 Abs 1: anzuhalten; eine andere Pflicht oder Person: ‚nicht geregelt‘. -/
theorem anzuhalten125_beispiele :
    anzuhalten125 .p30d .geschaeftsfuehrer = .besteht ∧ anzuhalten125 .p93Abs3 .liquidator = .besteht ∧
    anzuhalten125 .p91Abs1Satz1 .vertreterDerZweigniederlassung = .besteht ∧ anzuhalten125 .p30jAbs2 .geschaeftsfuehrer = .besteht ∧
    anzuhalten125 .p30jAbs3 .liquidator = .besteht ∧
    anzuhalten125 .andere .geschaeftsfuehrer = .nichtGeregelt ∧ anzuhalten125 .p30d .andere = .nichtGeregelt := by decide

/-- **Höchstbeträge:** erste und zweite Strafe bis 3 600 Euro; ab der dritten bei großen Gesellschaften bis 21 600 Euro, bei mittelgroßen bis 10 800 Euro, bei kleinen weiter 3 600 Euro. Kein Betrag oder keine Strafe: `none`. -/
theorem betrag125_beispiele :
    betrag125 .gross 1 360000 = some .besteht ∧ betrag125 .gross 1 360001 = some .ausgeschlossen ∧
    betrag125 .gross 2 360000 = some .besteht ∧ betrag125 .gross 2 360001 = some .ausgeschlossen ∧
    betrag125 .gross 3 2160000 = some .besteht ∧ betrag125 .gross 3 2160001 = some .ausgeschlossen ∧
    betrag125 .mittel 3 1080000 = some .besteht ∧ betrag125 .mittel 3 1080001 = some .ausgeschlossen ∧
    betrag125 .mittel 7 1080000 = some .besteht ∧
    betrag125 .klein 3 360000 = some .besteht ∧ betrag125 .klein 3 360001 = some .ausgeschlossen ∧
    betrag125 .kleinst 3 360001 = some .ausgeschlossen ∧
    betrag125 .klein 1 1 = some .besteht ∧
    betrag125 .klein 0 100 = none ∧ betrag125 .klein 1 0 = none := by decide

/-- **Abgleich mit § 283 UGB:** Gleich ist der Faktor ab der dritten Strafe (`faktorAbAbs4`) und die Obergrenze. Abweichend: § 283 hat eine Untergrenze von 700 Euro (§ 125 keine), für Kleinstgesellschaften eine Obergrenze von 1 800 Euro (§ 125: 3 600 Euro), und den Faktor schon für die erste Strafe im ordentlichen Verfahren. -/
theorem zwangsstrafe125_und_283 :
    (∀ k : Klasse, (UGB.UeberwachungUebermittlungspflicht.ordentlichRahmen k).obergrenze =
      (if k = .kleinst then 180000 else UGB.UeberwachungUebermittlungspflicht.faktorAbAbs4 k * grenze125)) ∧
    betrag125 .gross 3 2160000 = some .besteht ∧ UGB.UeberwachungUebermittlungspflicht.ordentlichZulaessig .gross 2160000 false = true ∧
    betrag125 .klein 1 10000 = some .besteht ∧ UGB.UeberwachungUebermittlungspflicht.ordentlichZulaessig .klein 10000 false = false ∧
    betrag125 .kleinst 1 360000 = some .besteht ∧ UGB.UeberwachungUebermittlungspflicht.ordentlichZulaessig .kleinst 360000 false = false ∧
    betrag125 .gross 1 2160000 = some .ausgeschlossen ∧ UGB.UeberwachungUebermittlungspflicht.ordentlichZulaessig .gross 2160000 false = true := by
  refine ⟨?_, by decide⟩
  intro k
  cases k <;> decide

/-- **§ 24 Abs 2 Satz 1 FBG, Fristende am Feiertag:** Rechtskraft am Donnerstag, 8. 10. 2026; die zwei Monate enden rechnerisch am Feiertag, Dienstag, 8. 12. 2026 (Rahmen bis 9. 12.). Ohne Erfüllung am 8. 12. noch keine weitere Strafe, am 9. 12. `offen`, am 10. 12. `besteht`. Eine Erfüllung am 8. 12. ist rechtzeitig, am 9. 12. `offen`; eine Erfüllung vor der Rechtskraft zählt; eine nach dem Tag der Entscheidung nicht. Am Tag der Rechtskraft ‚nicht geregelt‘, davor `none`. -/
theorem weitereZwangsstrafe125_feiertag :
    befolgungsfristEnde125 (argKalender .offen) (kt 2026 10 8) = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    weitereZwangsstrafe125 (argKalender .offen) (kt 2026 10 8) (kt 2026 12 8) none = some .nichtGeregelt ∧
    weitereZwangsstrafe125 (argKalender .offen) (kt 2026 10 8) (kt 2026 12 9) none = some .offen ∧
    weitereZwangsstrafe125 (argKalender .offen) (kt 2026 10 8) (kt 2026 12 10) none = some .besteht ∧
    weitereZwangsstrafe125 (argKalender .offen) (kt 2026 10 8) (kt 2026 12 15) (some (kt 2026 12 8)) = some .nichtGeregelt ∧
    weitereZwangsstrafe125 (argKalender .offen) (kt 2026 10 8) (kt 2026 12 15) (some (kt 2026 12 9)) = some .offen ∧
    weitereZwangsstrafe125 (argKalender .offen) (kt 2026 10 8) (kt 2026 12 15) (some (kt 2026 12 10)) = some .besteht ∧
    weitereZwangsstrafe125 (argKalender .offen) (kt 2026 10 8) (kt 2026 12 15) (some (kt 2026 10 1)) = some .nichtGeregelt ∧
    weitereZwangsstrafe125 (argKalender .offen) (kt 2026 10 8) (kt 2026 12 15) (some (kt 2026 12 20)) = some .besteht ∧
    weitereZwangsstrafe125 (argKalender .offen) (kt 2026 10 8) (kt 2026 10 8) none = some .nichtGeregelt ∧
    weitereZwangsstrafe125 (argKalender .offen) (kt 2026 10 8) (kt 2026 10 7) none = none := by
  decide +kernel

/-- **Veröffentlichung:** erst ab der dritten Strafe (zweites Vorgehen nach Abs 2). -/
theorem veroeffentlichung125_beispiele :
    veroeffentlichung125 0 = none ∧ veroeffentlichung125 1 = some .nichtGeregelt ∧
    veroeffentlichung125 2 = some .nichtGeregelt ∧ veroeffentlichung125 3 = some .besteht ∧
    veroeffentlichung125 5 = some .besteht := by decide

/-- **Erste Zwangsstrafe:** mit Androhung zulässig; ohne mit Zwangsstrafverfügung bei naheliegendem Verstoß; sonst sagt § 24 FBG nichts (kein Verbot). -/
theorem ersteZwangsstrafe125_beispiele :
    ersteZwangsstrafe125 true false .nein = .besteht ∧ ersteZwangsstrafe125 false true .ja = .besteht ∧
    ersteZwangsstrafe125 false true .nein = .nichtGeregelt ∧ ersteZwangsstrafe125 false true .offen = .offen ∧
    ersteZwangsstrafe125 false false .ja = .nichtGeregelt := by decide

/-- **Vollstreckung (RS0060240):** eine verhängte Strafe ist zu vollstrecken. -/
theorem vollstreckung125_beispiele :
    vollstreckung125 true = .besteht ∧ vollstreckung125 false = .nichtGeregelt := by decide

/-- **RS0112094:** Wortlaut ‚nicht geregelt‘, Rechtsprechung `besteht`. -/
theorem rechtsmittel125_sichten :
    rechtsmittelDerGesellschaft125 .wortlaut = .nichtGeregelt ∧ rechtsmittelDerGesellschaft125 .rechtsprechung = .besteht := by
  decide

/-! ## Sätze: § 127 -/

/-- **§ 127 Abs 1:** Kundmachung am 15. 3. (Beispiel): bis 14. 6. nicht wirksam, am 15. 6. `offen`, ab 16. 6. wirksam. -/
theorem wirksamkeit127_beispiele :
    wirksamkeit127 ⟨1906, 3, 15⟩ ⟨1906, 6, 14⟩ = .ausgeschlossen ∧ wirksamkeit127 ⟨1906, 3, 15⟩ ⟨1906, 6, 15⟩ = .offen ∧
    wirksamkeit127 ⟨1906, 3, 15⟩ ⟨1906, 6, 16⟩ = .besteht := by decide +kernel

/-- **Inkrafttreten:** für jeden Absatz am Tag des Inkrafttretens in Kraft, am Tag davor nicht; Abs 31 am Tag nach der Kundmachung. -/
theorem inKraft127_beispiele :
    inKraft127 ⟨2026, 3, 5⟩ .abs2 ⟨2002, 1, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs2 ⟨2001, 12, 31⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs3 ⟨2002, 1, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs3 ⟨2001, 12, 31⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs4 ⟨2006, 1, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs4 ⟨2005, 12, 31⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs5 ⟨2007, 1, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs5 ⟨2006, 12, 31⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs6 ⟨2006, 7, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs6 ⟨2006, 6, 30⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs7 ⟨2007, 12, 15⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs7 ⟨2007, 12, 14⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs8 ⟨2008, 6, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs8 ⟨2008, 5, 31⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs9 ⟨2010, 8, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs9 ⟨2010, 7, 31⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs11 ⟨2011, 8, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs11 ⟨2011, 7, 31⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs12 ⟨2013, 7, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs12 ⟨2013, 6, 30⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs13 ⟨2014, 3, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs13 ⟨2014, 2, 28⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs18 ⟨2015, 7, 20⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs18 ⟨2015, 7, 19⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs19 ⟨2016, 1, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs19 ⟨2015, 12, 31⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs20 ⟨2016, 6, 17⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs20 ⟨2016, 6, 16⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs21 ⟨2016, 12, 6⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs21 ⟨2016, 12, 5⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs22 ⟨2018, 1, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs22 ⟨2017, 12, 31⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs24 ⟨2018, 1, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs24 ⟨2017, 12, 31⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs25 ⟨2019, 1, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs25 ⟨2018, 12, 31⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs27 ⟨2022, 12, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs27 ⟨2022, 11, 30⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs28 ⟨2024, 1, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs28 ⟨2023, 12, 31⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs29 ⟨2024, 1, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 3, 5⟩ .abs29 ⟨2023, 12, 31⟩ = .ausgeschlossen ∧
    inKraft127 ⟨2026, 3, 5⟩ .abs31 ⟨2026, 3, 5⟩ = .ausgeschlossen ∧ inKraft127 ⟨2026, 3, 5⟩ .abs31 ⟨2026, 3, 6⟩ = .besteht ∧
    inKraft127 ⟨2026, 12, 31⟩ .abs31 ⟨2027, 1, 1⟩ = .besteht ∧ inKraft127 ⟨2026, 12, 31⟩ .abs31 ⟨2026, 12, 31⟩ = .ausgeschlossen := by
  decide +kernel

/-- **Außerkrafttreten:** am letzten Tag ‚nicht geregelt‘, am Tag danach `ausgeschlossen`. -/
theorem nochInKraft127_beispiele :
    nochInKraft127 .p61Abs3 ⟨2006, 12, 31⟩ = .nichtGeregelt ∧ nochInKraft127 .p61Abs3 ⟨2007, 1, 1⟩ = .ausgeschlossen ∧
    nochInKraft127 .p122 ⟨2015, 12, 31⟩ = .nichtGeregelt ∧ nochInKraft127 .p122 ⟨2016, 1, 1⟩ = .ausgeschlossen ∧
    nochInKraft127 .p76Abs4 ⟨2021, 6, 30⟩ = .nichtGeregelt ∧ nochInKraft127 .p76Abs4 ⟨2021, 7, 1⟩ = .ausgeschlossen ∧
    nochInKraft127 .p10b ⟨2023, 12, 31⟩ = .nichtGeregelt ∧ nochInKraft127 .p10b ⟨2024, 1, 1⟩ = .ausgeschlossen ∧
    nochInKraft127 .p127Abs16und17 ⟨2024, 1, 1⟩ = .ausgeschlossen := by decide

/-- **Abs 4, 8, 18, 20, 21, 22:** Stichtage der Übergangsregeln. -/
theorem uebergang127_beispiele :
    p30aAnzuwenden127 ⟨2005, 12, 31⟩ = .ausgeschlossen ∧ p30aAnzuwenden127 ⟨2006, 1, 1⟩ = .offen ∧
    p30aAnzuwenden127 ⟨2006, 1, 2⟩ = .nichtGeregelt ∧
    konzernabschluss127 ⟨2005, 12, 31⟩ = .nichtGeregelt ∧ konzernabschluss127 ⟨2006, 1, 1⟩ = .besteht ∧
    pruefer127 ⟨2008, 5, 31⟩ = .nichtGeregelt ∧ pruefer127 ⟨2008, 6, 1⟩ = .besteht ∧
    fassung30g127 ⟨2008, 12, 31⟩ = .bisher ∧ fassung30g127 ⟨2009, 1, 1⟩ = .bgbl70_2008 ∧
    vertrag127 ⟨2008, 5, 31⟩ = .nichtGeregelt ∧ vertrag127 ⟨2008, 6, 1⟩ = .besteht ∧
    geschaeftsjahrRAEG127 ⟨2015, 7, 1⟩ = .ausgeschlossen ∧ geschaeftsjahrRAEG127 ⟨2015, 12, 31⟩ = .ausgeschlossen ∧ geschaeftsjahrRAEG127 ⟨2016, 1, 1⟩ = .besteht ∧
    zusaetzlicherBericht127 ⟨2016, 6, 16⟩ = .ausgeschlossen ∧ zusaetzlicherBericht127 ⟨2016, 6, 17⟩ = .besteht ∧
    unterlagen30k127 ⟨2016, 12, 31⟩ = .ausgeschlossen ∧ unterlagen30k127 ⟨2017, 1, 1⟩ = .besteht ∧
    vereinfachteGruendung127 ⟨2017, 12, 31⟩ = .nichtGeregelt ∧ vereinfachteGruendung127 ⟨2018, 1, 1⟩ = .besteht ∧
    verordnung127 ⟨2017, 12, 31⟩ = .ausgeschlossen ∧ verordnung127 ⟨2018, 1, 1⟩ = .nichtGeregelt := by decide

/-- **Abs 11 Satz 2:** Übersendung am 31. 7. 2011: bisherige Bestimmungen; am 1. 8. 2011 oder ohne Übersendung: neue. -/
theorem fassung100_127_beispiele :
    fassung100_127 (some ⟨2011, 7, 31⟩) = .bisher ∧ fassung100_127 (some ⟨2011, 8, 1⟩) = .gesRAEG2011 ∧
    fassung100_127 none = .gesRAEG2011 := by decide

/-- **Abs 10 und Abs 18 Satz 3:** Verstoß am 31. 12. 2010 und am 1. 1. 2011: § 127 ordnet keine Fassung an; am 2. 1. 2011: BBG 2011, die frühere nicht; am 20. 7. 2015 oder fortdauernd: BGBl. I Nr. 22/2015, BBG 2011 nicht. -/
theorem fassungAnzuwenden125_beispiele :
    fassungAnzuwenden125 ⟨2010, 12, 31⟩ false .vorBBG2011 = .nichtGeregelt ∧ fassungAnzuwenden125 ⟨2010, 12, 31⟩ false .bbg2011 = .nichtGeregelt ∧
    fassungAnzuwenden125 ⟨2011, 1, 1⟩ false .vorBBG2011 = .nichtGeregelt ∧ fassungAnzuwenden125 ⟨2011, 1, 1⟩ false .bbg2011 = .nichtGeregelt ∧
    fassungAnzuwenden125 ⟨2011, 1, 2⟩ false .bbg2011 = .besteht ∧ fassungAnzuwenden125 ⟨2011, 1, 2⟩ false .vorBBG2011 = .ausgeschlossen ∧
    fassungAnzuwenden125 ⟨2015, 7, 19⟩ false .bbg2011 = .besteht ∧ fassungAnzuwenden125 ⟨2015, 7, 19⟩ false .bgbl22_2015 = .nichtGeregelt ∧
    fassungAnzuwenden125 ⟨2015, 7, 20⟩ false .bgbl22_2015 = .besteht ∧ fassungAnzuwenden125 ⟨2015, 7, 20⟩ false .bbg2011 = .ausgeschlossen ∧
    fassungAnzuwenden125 ⟨2014, 1, 1⟩ true .bgbl22_2015 = .besteht ∧ fassungAnzuwenden125 ⟨2014, 1, 1⟩ true .bbg2011 = .ausgeschlossen ∧
    fassungAnzuwenden125 ⟨2010, 1, 1⟩ true .vorBBG2011 = .ausgeschlossen := by decide

/-- **Abs 12 bis 15 und 29:** Gesellschaft angemeldet am 1. 2. 2014 (Altfall) und am 1. 4. 2014. -/
theorem fassungKapital127_beispiele :
    fassung6_127 .neuNachAbs29 ⟨2014, 2, 1⟩ ⟨2013, 6, 30⟩ = .vorGesRAEG2013 ∧
    fassung6_127 .neuNachAbs29 ⟨2014, 2, 1⟩ ⟨2013, 7, 1⟩ = .gesRAEG2013 ∧
    fassung6_127 .neuNachAbs29 ⟨2014, 2, 1⟩ ⟨2015, 1, 1⟩ = .gesRAEG2013 ∧
    fassung6_127 .neuNachAbs29 ⟨2014, 4, 1⟩ ⟨2015, 1, 1⟩ = .abgAEG2014 ∧
    fassung6_127 .neuNachAbs29 ⟨2014, 3, 1⟩ ⟨2015, 1, 1⟩ = .abgAEG2014 ∧
    fassung6_127 .neuNachAbs29 ⟨2014, 4, 1⟩ ⟨2024, 1, 1⟩ = .gesRAEG2023 ∧
    fassung54_127 .neuNachAbs29 ⟨2014, 2, 28⟩ ⟨2014, 3, 1⟩ = .gesRAEG2013 ∧
    fassung6_127 .neuNachAbs29 ⟨2014, 4, 1⟩ ⟨2013, 7, 1⟩ = .gesRAEG2013 ∧
    fassung6_127 .neuNachAbs29 ⟨2014, 4, 1⟩ ⟨2014, 2, 28⟩ = .gesRAEG2013 ∧
    fassung6_127 .neuNachAbs29 ⟨2014, 4, 1⟩ ⟨2023, 12, 31⟩ = .abgAEG2014 ∧
    fassung54_127 .neuNachAbs29 ⟨2014, 3, 1⟩ ⟨2014, 3, 1⟩ = .abgAEG2014 ∧
    mindestStammkapitalAm127 ⟨2014, 4, 1⟩ ⟨2015, 1, 1⟩ = some 3500000 ∧
    mindestStammkapitalAm127 ⟨2014, 2, 1⟩ ⟨2015, 1, 1⟩ = some 1000000 ∧
    mindestStammkapitalAm127 ⟨2014, 2, 1⟩ ⟨2026, 12, 20⟩ = some 1000000 ∧
    mindestStammkapitalAm127 ⟨2012, 2, 1⟩ ⟨2013, 1, 1⟩ = some 3500000 := by decide

/-- **Lesarten des Abs 14 neben Abs 29:** Für einen Altfall weichen die Fassungen ab 2024 ab, der Mindestbetrag nicht; für alle Anmelde- und Stichtage sind beide Beträge gleich, `mindestStammkapitalAm127` ist also nie `none`. -/
theorem altfall127_lesarten :
    fassung6_127 .weiterNachAbs14 ⟨2014, 2, 1⟩ ⟨2026, 12, 20⟩ = .gesRAEG2013 ∧
    fassung6_127 .neuNachAbs29 ⟨2014, 2, 1⟩ ⟨2026, 12, 20⟩ = .gesRAEG2023 ∧
    ∀ a t : Datum, mindestStammkapital127 (fassung6_127 .weiterNachAbs14 a t) =
      mindestStammkapital127 (fassung6_127 .neuNachAbs29 a t) := by
  refine ⟨by decide, by decide, ?_⟩
  intro a t
  simp only [fassung6_127, fassungKapitalNach127]
  split <;> (try rfl) <;> split <;> (try rfl) <;> split <;> (try rfl) <;>
    (cases Datum.lt a ⟨2014, 3, 1⟩ <;> rfl)

/-- **Abgleich mit `GmbHG.Gesellschaftsvertrag4`:** Nach der geltenden Fassung, in beiden Lesarten, 10 000 Euro wie `mindestStammkapital6`. -/
theorem mindestStammkapital127_wie_6 (l : LesartAltfall127) (a : Datum) :
    mindestStammkapital127 (fassung6_127 l a ⟨2026, 12, 20⟩) = Gesellschaftsvertrag4.mindestStammkapital6 := by
  cases l <;> cases h : Datum.lt a ⟨2014, 3, 1⟩ <;> simp [fassung6_127, fassungKapitalNach127, h, mindestStammkapital127,
    Gesellschaftsvertrag4.mindestStammkapital6] <;> decide

/-- **Abs 24:** Wahl 2017: Gebot nicht zu beachten; Wahl 2018: zu beachten; Ersatzmitglied aus 2017 rückt 2018 nach: zu beachten, 2017: nicht. Nachrücken vor der Wahl: `none`. -/
theorem quoteZeitlich127_beispiele :
    quoteZeitlich127 ⟨2017, 12, 31⟩ none = some .nein ∧ quoteZeitlich127 ⟨2018, 1, 1⟩ none = some .ja ∧
    quoteZeitlich127 ⟨2017, 6, 1⟩ (some ⟨2018, 1, 1⟩) = some .ja ∧
    quoteZeitlich127 ⟨2017, 6, 1⟩ (some ⟨2017, 12, 31⟩) = some .nein ∧
    quoteZeitlich127 ⟨2017, 6, 1⟩ (some ⟨2017, 6, 1⟩) = some .nein ∧
    quoteZeitlich127 ⟨2017, 6, 1⟩ (some ⟨2017, 5, 31⟩) = none := by decide

/-- **Abgleich mit `GmbHG.Aufsichtsrat29`:** Für eine Wahl im Jahr 2018 rechnet § 127 Abs 24 für alle Wertungen wie `wahlNichtig30`. Für eine Wahl am 31. 12. 2017 (Gebot anwendbar, nicht erfüllt) wäre die Wahl ohne § 127 Abs 24 nichtig (`wahlNichtig30`); mit ihm ist sie ‚nicht geregelt‘. Bei einer Wahl am 1. 1. 2018 ist sie auch nach § 127 Abs 24 nichtig. -/
theorem wahlNichtig127_und_30 :
    (∀ a e : Wertung, wahlNichtig127 ⟨2018, 3, 1⟩ a e = Aufsichtsrat29.wahlNichtig30 a e) ∧
    wahlNichtig127 ⟨2017, 12, 31⟩ .ja .nein = .nichtGeregelt ∧ wahlNichtig127 ⟨2018, 1, 1⟩ .ja .nein = .besteht ∧
    Aufsichtsrat29.wahlNichtig30 .ja .nein = .besteht := by
  refine ⟨?_, by decide, by decide, by decide⟩
  intro a e
  cases a <;> cases e <;> decide

/-- Musterverurteilung mit Rechtskraft am 1. Juni 2023 (sonst wie `Geschaeftsfuehrer15.musterVerurteilung15`, zwölf Monate). -/
def musterAlt127 : Geschaeftsfuehrer15.Verurteilung15 :=
  { Geschaeftsfuehrer15.musterVerurteilung15 12 0 with rechtskraft := ⟨2023, 6, 1⟩ }

/-- **Abgleich mit `GmbHG.Geschaeftsfuehrer15` (Abweichung unter der Gegenlesart):** Rechtskraft am 1. 6. 2023, Stichtag 15. 1. 2024: nach `disqualifiziert15` disqualifiziert; nach § 127 Abs 28 in der Gegenlesart nicht, nach dem Wortlaut `offen`. Die Lesarten weichen also voneinander und von `disqualifiziert15` ab. Am 31. 12. 2023 rechtskräftig: Abs 28 sagt nichts; am 1. 1. 2024: anzuwenden. -/
theorem disqualifiziert127_abweichung :
    Geschaeftsfuehrer15.disqualifiziert15 musterAlt127 ⟨2024, 1, 15⟩ = .ja ∧
    disqualifiziert127 .nurSpaetereRechtskraft musterAlt127 ⟨2024, 1, 15⟩ = .nein ∧
    disqualifiziert127 .wortlaut musterAlt127 ⟨2024, 1, 15⟩ = .offen ∧
    disqualifiziert127 .wortlaut musterAlt127 ⟨2027, 1, 15⟩ = .nein ∧
    abs28Anzuwenden127 .wortlaut ⟨2023, 12, 31⟩ = .nichtGeregelt ∧ abs28Anzuwenden127 .nurSpaetereRechtskraft ⟨2023, 12, 31⟩ = .ausgeschlossen ∧
    abs28Anzuwenden127 .wortlaut ⟨2024, 1, 1⟩ = .besteht ∧ abs28Anzuwenden127 .nurSpaetereRechtskraft ⟨2024, 1, 1⟩ = .besteht := by
  decide +kernel

/-- **Abgleich mit `GmbHG.Geschaeftsfuehrer15`:** Bei Rechtskraft nach dem 31. Dezember 2023 rechnen beide in beiden Lesarten für jeden Stichtag gleich. -/
theorem disqualifiziert127_wie_15 (l : LesartAbs28_127) (v : Geschaeftsfuehrer15.Verurteilung15) (s : Datum)
    (h : nachDem127 ⟨2023, 12, 31⟩ v.rechtskraft = true) :
    disqualifiziert127 l v s = Geschaeftsfuehrer15.disqualifiziert15 v s := by
  simp [disqualifiziert127, abs28Anzuwenden127, h]

/-- **Abs 29 und 30:** Inanspruchnahme eingetragen am 1. 6. 2020: § 10b gilt 2026 weiter, ohne Beendigung durch Zeitablauf; eingetragen am 1. 1. 2024: `offen`; am 2. 1. 2024 oder nie: außer Kraft. Vor 2024 sagt § 127 nichts. Eintragung vor dem 1. 3. 2014: `offen`. -/
theorem p10bAnzuwenden127_beispiele :
    p10bAnzuwenden127 (some ⟨2020, 6, 1⟩) ⟨2026, 12, 20⟩ = .besteht ∧
    p10bAnzuwenden127 (some ⟨2020, 6, 1⟩) ⟨2023, 12, 31⟩ = .nichtGeregelt ∧
    p10bAnzuwenden127 (some ⟨2020, 6, 1⟩) ⟨2024, 1, 1⟩ = .besteht ∧
    p10bAnzuwenden127 (some ⟨2014, 3, 1⟩) ⟨2026, 12, 20⟩ = .besteht ∧
    p10bAnzuwenden127 (some ⟨2023, 12, 31⟩) ⟨2026, 12, 20⟩ = .besteht ∧
    p10bAnzuwenden127 (some ⟨2024, 1, 1⟩) ⟨2026, 12, 20⟩ = .offen ∧
    p10bAnzuwenden127 (some ⟨2024, 1, 2⟩) ⟨2026, 12, 20⟩ = .ausgeschlossen ∧
    p10bAnzuwenden127 none ⟨2026, 12, 20⟩ = .ausgeschlossen ∧
    p10bAnzuwenden127 (some ⟨2014, 2, 28⟩) ⟨2026, 12, 20⟩ = .offen ∧
    beendigungDurchZeitablauf127 (some ⟨2020, 6, 1⟩) ⟨2026, 12, 20⟩ = .ausgeschlossen ∧
    beendigungDurchZeitablauf127 (some ⟨2024, 1, 1⟩) ⟨2026, 12, 20⟩ = .offen ∧
    beendigungDurchZeitablauf127 (some ⟨2020, 6, 1⟩) ⟨2023, 12, 31⟩ = .nichtGeregelt ∧
    beendigungDurchZeitablauf127 none ⟨2026, 12, 20⟩ = .nichtGeregelt := by decide

/-- **Abs 30 Satz 2 und 3:** Anmeldung am 2. 1. 2025 ohne Beseitigung: nicht eintragbar; mit: ‚nicht geregelt‘; am 31. 12. 2024: ‚nicht geregelt‘. Gläubigeraufruf nicht erforderlich, wenn jede neue Einlage mindestens die bisherige erreicht. -/
theorem abs30_127_beispiele :
    eintragungAenderung127 (some ⟨2020, 6, 1⟩) ⟨2025, 1, 2⟩ false = .ausgeschlossen ∧
    eintragungAenderung127 (some ⟨2020, 6, 1⟩) ⟨2025, 1, 2⟩ true = .nichtGeregelt ∧
    eintragungAenderung127 (some ⟨2020, 6, 1⟩) ⟨2024, 12, 31⟩ false = .nichtGeregelt ∧
    eintragungAenderung127 (some ⟨2020, 6, 1⟩) ⟨2025, 1, 1⟩ false = .ausgeschlossen ∧
    eintragungAenderung127 (some ⟨2024, 1, 1⟩) ⟨2025, 1, 2⟩ false = .offen ∧
    eintragungAenderung127 none ⟨2025, 1, 2⟩ false = .nichtGeregelt ∧
    glaeubigeraufruf127 (some ⟨2020, 6, 1⟩) [500000, 500000] [500000, 500000] = some .ausgeschlossen ∧
    glaeubigeraufruf127 (some ⟨2020, 6, 1⟩) [500000, 400000] [500000, 500000] = some .nichtGeregelt ∧
    glaeubigeraufruf127 (some ⟨2020, 6, 1⟩) [400000, 600000] [500000, 500000] = some .nichtGeregelt ∧
    glaeubigeraufruf127 none [500000] [500000] = some .nichtGeregelt ∧
    glaeubigeraufruf127 (some ⟨2020, 6, 1⟩) [500000] [500000, 500000] = none ∧
    glaeubigeraufruf127 (some ⟨2020, 6, 1⟩) [] [] = none := by decide

/-- **Abgleich mit `GmbHG.Anmeldung9`:** Der erste Tag ohne § 10b ist der Tag nach dem letzten Tag nach Abs 29 Satz 2. Für eine Eintragung am 2. 1. 2024 gibt `gruendungsprivilegierungEinzutragen11` `offen`, § 127 Abs 29 und 30: § 10b ist nicht mehr anzuwenden. Vor 2024 rechnet § 11 Satz 4 die Pflicht, § 127 sagt nichts. -/
theorem privilegierung127_und_11 :
    Datum.folgetag (letzterTag127 .p10b) = Anmeldung9.ersterTagOhneParagraph10b ∧
    Anmeldung9.gruendungsprivilegierungEinzutragen11 ⟨2024, 1, 2⟩ true = .offen ∧
    p10bAnzuwenden127 (some ⟨2024, 1, 2⟩) ⟨2024, 1, 2⟩ = .ausgeschlossen ∧
    Anmeldung9.gruendungsprivilegierungEinzutragen11 ⟨2023, 6, 1⟩ true = .besteht ∧
    p10bAnzuwenden127 (some ⟨2023, 6, 1⟩) ⟨2023, 6, 1⟩ = .nichtGeregelt := by decide

end AustrianLawLean.GmbHG.Schlussbestimmungen121
