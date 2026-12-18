# Fristende an einem freien Tag bei Verjährungs-, Präklusiv- und Erklärungsfristen

Recherche für austrian-law-lean, Stand 17. 12. 2026 (Grundlage der Änderungen vom 18. 12. 2026, siehe `reviews/2026-12-18-fristende-verjaehrung.md`; der Text ist der Recherchestand vor der Umsetzung, Abschnitt 6 beschreibt den damaligen Vorschlag). Alles Folgende ist Ergebnis von RIS-Abfragen
(OGD-API v2.6, höchstens 1 Abruf/s, Entscheidungstexte im RIS selbst gelesen), dem Erläuternden Bericht des Europarats (ETS 76) und
dem Lesen des Repos (`main` und der damals offene Pull Request #1161). Rechtsauskunft ist es nicht.

## 1. Kurzantwort

| Fall | Rückt das Ende auf den nächsten Werktag? | Sicherheit |
|---|---|---|
| (a) Verjährung, Klage bei Gericht, Ende **Sonntag / Feiertag** (ARG) | **Ja.** § 903 Satz 3 ABGB (ausdehnend, ständige Rechtsprechung) und Art 5 EuFrÜb (unmittelbar anwendbar). | sehr hoch |
| (a) dasselbe, Ende **Samstag** | **Ja**, nach Art 5 EuFrÜb. § 903 Satz 3 allein nennt den Samstag nicht. | hoch, aber keine OGH-Entscheidung zum Samstag-Ende einer Verjährung **nach** 2012 gefunden |
| (b) materielle Frist, bis zu deren Ende eine Erklärung **zugehen** oder eine **Zahlung/Leistung** erfolgen muss | **Ja** (Wortlaut § 903 Satz 3: „Abgabe einer Erklärung oder … eine Leistung“; Art 5: „Handlung“). Samstag wieder nur über Art 5. | sehr hoch (Sonntag/Feiertag), hoch (Samstag) |
| (c) Frist für eine Erklärung gegenüber Privaten (Rücktritt, Kündigung vorwärts, Widerspruch, Mahnfrist) | **Ja**, wie (b); die Erklärung muss am verschobenen Tag **zugehen** (Absendung genügt nicht). Abdingbar. | sehr hoch / hoch |
| Karfreitag als Ende | **offen**: Österreich hat ihn 1983 zu Art 5 notifiziert, seit 2019 ist er kein Feiertag nach ARG mehr; keine Entscheidung, keine gefundene Änderungs-Notifikation | offen |
| 24. Dezember als Ende | **Nein**: weder Feiertag nach § 7 ARG noch notifiziert | hoch |
| Frist, deren Rechtsfolge bloß durch **Zeitablauf** eintritt (Sperre, Mindestdauer, Wartefrist) | **Nein**, Art 5 gilt dort nicht (Erläuternder Bericht Nr 30) | mittel bis hoch |
| **zurückberechnete** Frist („mindestens X vor“) | Art 5 gilt nicht (Art 1 Abs 1 letzter Satz); die verschobene Richtung ist **nicht** der nächste Werktag, sondern strittig zwischen „keine Wirkung“ und „vorangehender Werktag“ | strittig |

Die Repo-Voreinstellung `Regel.zivilrecht = Regel.art5` ist damit durch Rechtsprechung gedeckt. Die Aussage in `Grundlagen/Fristende.lean` und
`ABGB/VerjaehrungHemmung.lean`, es gebe keine Entscheidung, die Art 5 auf eine Verjährungsfrist anwendet, ist überholt (siehe 3.1).

## 2. Gesetzestext (RIS, Fassung vom 17. 12. 2026)

**§ 903 ABGB** (NOR12018627): „Ein Recht, dessen Erwerbung an einen bestimmten Tag gebunden ist, wird mit dem Anfang dieses Tages erworben.
Die Rechtsfolgen der Nichterfüllung einer Verbindlichkeit oder eines Versäumnisses treten erst mit dem Ablauf des letzten Tages der Frist ein.
Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen
Stelle, vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“ (https://www.ris.bka.gv.at/eli/jgs/1811/946/P903/NOR12018627)

**Art 5 EuFrÜb** (BGBl. Nr. 254/1983, NOR12010626): „Samstage, Sonntage und gesetzliche Feiertage werden bei der Berechnung einer Frist mitgezählt.
Fällt jedoch der dies ad quem einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen Samstag, Sonntag, gesetzlichen Feiertag oder
einen Tag, der wie ein gesetzlicher Feiertag behandelt wird, so wird die Frist dahin verlängert, daß sie den nächstfolgenden Werktag einschließt.“
(https://www.ris.bka.gv.at/eli/bgbl/1983/254/A5/NOR12010626)

**Art 1 Abs 1 EuFrÜb** (NOR12010622): „Dieses Übereinkommen ist auf die Berechnung von Fristen auf dem Gebiet des Zivil-, Handels- und
Verwaltungsrechts einschließlich des diese Gebiete betreffenden Verfahrensrechts anzuwenden, soweit diese Fristen festgesetzt worden sind a) durch
Gesetz, von einem Gericht oder einer Verwaltungsbehörde, b) von einem Schiedsorgan […], c) von den Parteien, wenn die Berechnungsart von ihnen nicht
ausdrücklich oder stillschweigend vereinbart worden ist […]. Das Übereinkommen ist jedoch nicht auf Fristen anzuwenden, die zurückberechnet werden.“
Art 6: „Vorbehalte zu diesem Übereinkommen sind nicht zulässig.“

**Notifikation Österreichs** (nach Art 11, im RIS-Dokument NOR40232557, nach dem Repo): 1. 1., 6. 1., Karfreitag, Ostermontag, 1. 5., Christi Himmelfahrt,
Pfingstmontag, Fronleichnam, 15. 8., 26. 10., 1. 11., 8. 12., 25. 12., 26. 12. Der 24. Dezember ist nicht dabei; Landesfeiertage auch nicht
(Art 11 erlaubt Teile des Hoheitsgebiets, die Notifikation nennt keine).

**Erläuternder Bericht ETS 76** (Europarat, https://rm.coe.int/16800c96c6, „does not constitute an instrument providing an authoritative interpretation“
(Punkt II), von OGH 10 ObS 160/20g Rn 18 und 10 ObS 148/14h aber als „wichtige Auslegungshilfe“ herangezogen):
* Nr 15: „There is no restriction regarding the nature of the time-limit. For example, it may be a prescription period, a time-limit for acceptance of an offer or a time-limit relating to court procedure.“
* Nr 29: „… Thus a time-limit which would expire on 31 March 1972 (being „Good Friday“) will be extended until midnight on Tuesday 4 April 1972 in countries where both Good Friday and Easter Monday are official holidays.“
* Nr 30: „Article 5 second sentence only applies to such provisions as require that a certain act must be performed within a given period of time, e.g. the bringing of an action in order to interrupt a period of extinctive prescription, submission of appeal against a judgment, or payment of taxes. It is not applicable with regard to other provisions stipulating, for instance, that the mere passing of a certain period of time entails certain legal effects.“

Nr 15 und Nr 30 sind die stärksten Belege für (a): Verjährung ist ausdrücklich genannt, und die Klage zur Unterbrechung ist das Musterbeispiel einer
„Handlung vor Ablauf“.

## 3. Rechtsprechung

### 3.1 Verjährung: gelesene Entscheidungen (RIS, Volltext)

* **OGH 1 Ob 55/13i, 11. 4. 2013** (`JJT_20130411_OGH0002_0010OB00055_13I0000_000`), Punkt 4, **ausdrücklich zur dreijährigen Verjährung des § 1489 ABGB**:
  „Die Verjährungsfristen des bürgerlichen Rechts sind materiell-rechtliche Fristen. […] Für alle materiell-rechtlichen Fristen des Privatrechts gilt nach
  § 903 dritter Satz ABGB, der also auch auf Verjährungsfristen Anwendung findet (4 Ob 546/92; 1 Ob 37/93, jeweils mwN), und Art 5 des Europäischen
  Übereinkommens über die Berechnung von Fristen, BGBl 1983/254 (EuFrÜb), das innerstaatlich unmittelbar wirksam ist, eine Ablaufhemmung. Demnach wird eine
  Frist, vor deren Ablauf eine Handlung vorzunehmen ist und deren letzter Tag unter anderem auf einen Sonntag fällt, dahin verlängert, dass sie den
  nächstfolgenden Werktag einschließt (7 Ob 157/07z mwN = EF-Z 2008/44, 73 [Beck]). Da das Ende der dreijährigen Verjährungsfrist des § 1489 ABGB auf einen
  Sonntag (19. 8. 2012) fällt, ist das Einlangen der Klage am Montag, dem 20. 8. 2012, noch rechtzeitig und daher der Anspruch […] nicht verjährt.“
  Das ist die Entscheidung, die das Repo bisher nicht gefunden hat. Sie trägt (das Rekursgericht wird korrigiert), nennt beide Rechtsgrundlagen nebeneinander
  und „unter anderem“ erfasst den Samstag. Das Ende war aber ein Sonntag, kein Samstag.
* **OGH 7 Ob 157/07z, 26. 9. 2007** (`JJT_20070926_OGH0002_0070OB00157_07Z0000_000`; Beisätze T4 in RS0122645, RS0017541, RS0038572), § 382b Abs 4 EO (befristete einstweilige
  Verfügung, materiell-rechtliche Frist): „… dass (ebenso wie nach § 126 Abs 2 ZPO im Bereich der verfahrensrechtlichen Fristen) auch für alle
  materiell-rechtlichen Fristen des Privatrechts nach § 903 Satz 3 ABGB und Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen,
  BGBl 1983/254 (EuFrÜb), das innerstaatlich unmittelbar wirksam ist (Bollenberger in KBB² § 902 Rz 1) eine Ablaufhemmung gilt (Bollenberger aaO § 903 Rz 3 mwN).
  Demnach wird eine Frist, vor deren Ablauf eine Handlung vorzunehmen ist und deren letzter Tag auf einen **Samstag, Sonntag gesetzlichen Feiertag oder
  einen Tag fällt, der wie ein gesetzlicher Feiertag behandelt wird**, dahin verlängert, dass sie den nächstfolgenden Werktag einschließt (Reischauer in
  Rummel³ § 903 ABGB Rz 6; Bollenberger aaO).“ Hier nennt der OGH den **Samstag** im Grundsatz. Der entschiedene Fall war ein Sonntag (die Entscheidung nennt
  „4. 12. 2007“, gemeint ist offenbar der 4. 3. 2007).
* **OGH 1 Ob 41/99g, 27. 4. 1999** (`JJT_19990427_OGH0002_0010OB00041_99G0000_000`), Amtshaftung, **Verjährung endet am Samstag, 28. 3. 1998**: „Der 28. März 1998 war aber ein Samstag, sodaß die
  Verjährungsfrist nicht schon an diesem Tag, sondern erst am nächstfolgenden Werktag, nämlich am Montag, dem 30. März 1998, ablaufen konnte, bezieht sich doch
  die dafür maßgebliche Fristenregelung auch auf materiellrechtliche Fristen (Näheres dazu unter Berufung auf das Europäische Übereinkommen zur
  Fristenberechnung bei Binder in Schwimann, ABGB² Rz 1-3 zu § 902).“ (Damals trug das Hemmungsgesetz BGBl 1961/37 den Samstag; das Übereinkommen wird nur über
  Binder zitiert.)
* **OGH 7 Ob 596/87, 4. 6. 1987** (`JJT_19870604_OGH0002_0070OB00596_8700000_000`): „Die Bestimmung des § 903, letzter Satz, ABGB ist analog auch auf Verjährungsfristen anzuwenden (SZ 38/54, EvBl. 1967/263, ZVR 1974/14). […] der letzte
  Tag der Verjährungsfrist der 17. November 1984 […] ein Samstag. An seine Stelle tritt daher […] Montag, der 19. November 1984.“ (Hemmungsgesetz.)
* **OGH 4 Ob 546/92, 10. 11. 1992** (JBl 1993, 583; RS0017537, RS0017527, RS0017532): „… nach nunmehr ständiger Rechtsprechung des Obersten Gerichtshofes (Reischauer in Rummel, ABGB² Rz 1 zu §§ 902 und 903;
  Schwimann/Binder, ABGB, IV/1 § 902 Rz 1 und § 903 Rz 8; SZ 38/54; ZVR 1974/14; JBl 1988, 389; 8 Ob 16/84; 7 Ob 596/87) § 903 Satz 3 ABGB auf alle materiellrechtlichen Fristen
  des Privatrechts, also auch die Verjährungsfristen, Anwendung findet.“ Verzicht auf die Verjährungseinrede bis Samstag, 30. 6. 1990: „… § 903 Satz 3 ABGB in Verbindung mit dem Fristenablauf-HemmungsG BGBl 1961/37 heranzuziehen“.
* **OGH 1 Ob 37/93, 16. 2. 1994** (RS0017550, RS0038007; Samstag 30. 1. / Sonntag 31. 1. 1988): „§ 903 dritter Satz ABGB findet nach herrschender Auffassung […] auf alle materiellrechtlichen Fristen des Privatrechts, also auch auf Verjährungsfristen“
  Anwendung; das Übersehen sei „unvertretbar“ im Sinn des AHG (RS0038007).
* **OGH 2 Ob 15/65, 1. 4. 1965** (SZ 38/54, RZ 1965, 99; Grundsatzentscheidung): Abkehr von 3 Ob 348/58. RS0017550: „Die Bestimmung des § 903 letzter Satz ABGB ist ausdehnend auch auf Verjährungsfristen anzuwenden
  (abweichend von 3 Ob 348/58 = JBl 1959,101 = VersR 1960,115)“.
* **OGH 10 Ob 13/15g, 30. 6. 2015**: Verzicht auf die Verjährungseinrede bis Sonntag, 30. 6. 2013; Berufungsgericht und OGH gehen vom „auch auf Verjährungsfristen anwendbaren § 903 letzter Satz ABGB“ aus. Die datumsmäßige Fixierung schließt die
  Ablaufhemmung nicht schon aus (RS0017527, 9 ObA 149/15z).
* **OLG Wien 16 R 83/24d, 30. 1. 2025** (`JJT_20250130_OLG0009_01600R00083_24D0000_000`), **Verjährung nach § 1489 ABGB endet Samstag, 19. 3. 2022**: „Fällt der letzte Tag der Frist (auch einer Verjährungsfrist: vgl RS0017550) auf einen Samstag,
  Sonntag oder anerkannten Feiertag so tritt gemäß § 903 3. Satz ABGB an dessen Stelle der nächstfolgende Werktag (RS0017541; Bollenberger/P.Bydlinski in KBB 7 § 903 Rz 3), hier also Montag, der 21.3.2022.“
  Das ist die einzige gefundene Entscheidung (zweitinstanzlich) zum Samstag-Ende einer Verjährung nach 2012. Sie stützt den Samstag auf § 903, dessen Wortlaut ihn nicht nennt; Art 5 wird dort nicht erwähnt. Als Beleg nur für das Ergebnis brauchbar.
* **OGH 8 Ob 74/21x, 3. 8. 2021**: Wechselverjährung (Art 70, 72 WG); es geht um den Verfalltag als Beginn, nicht um das Ende; kein Widerspruch.

### 3.2 Art 5 EuFrÜb im Zivilrecht allgemein, Samstag

* **OGH RS0060996** (5 Ob 100/90 bis 5 Ob 135/18s, GBG): „Samstage, Sonntage und gesetzliche Feiertage werden zwar grundsätzlich bei der Berechnung der Frist mitgezählt. Fällt aber der letzte Tag einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen solchen Tag, so wird die Frist dahin verlängert, dass sie den nächstfolgenden Werktag einschließt.“
* **OGH 5 Ob 147/98y** (9. 6. 1998): Das Übereinkommen gilt im Zivilrecht „unmittelbar, unter Verdrängung entgegenstehender oder regelungsgleicher Vorschriften“; ebenso VwGH RS 88/08/0089 (4. 7. 1989: „unmittelbar anwendbar“), VwGH RS 97/02/0113 (27. 6. 1997: materiellrechtliche Frist, auf die das Übereinkommen samt Erklärung Österreichs anzuwenden ist).
* **OGH 10 ObS 121/20x, 13. 10. 2020** (Rn 13): Das EuFrÜb „ist auch auf Sachverhalte ohne Auslandsbezug anwendbar; sondergesetzliche Abweichungen sind unzulässig (5 Ob 147/98y; Kietaibl in ABGB-ON 1.05 § 902 Rz 7; Reischauer in Rummel/Lukas ABGB 4 § 902 Rz 1)“.
* **OLG Wien 8 Rs 110/25t, 27. 11. 2025** (`JJT_20251127_OLG0009_0080RS00110_25T0000_000`), materiellrechtliche oder verfahrensrechtliche Frist des FamZeitbG, **Ende Samstag, 14. 10. 2023**: „Das EuFrÜb derogiert gesetzliche Abweichungen und verdrängt damit regelungsgleiche Vorschriften […]. Das EuFrÜb erstreckt sich sowohl auf materiell-rechtliche als auch auf verfahrensrechtliche Fristen (Kolmasch in Schwimann/Kodek, ABGB-PK §§ 902–903 Rz 4). […] Art 5 2.Satz EuFrÜb sieht in einem solchen Fall vor,
  dass die Frist dahin verlängert wird, dass sie den nächstfolgenden Werktag einschließt“ (Montag, 16. 10. 2023). Samstag also unter Art 5 verschoben; § 903 Satz 3 ABGB hätte ihn nicht verschoben (so die Beklagte).
* **OGH 10 ObS 160/20g, 26. 2. 2021** (Rn 15 bis 18) und **OLG Wien 23 Rs 6/23p, 25. 4. 2023**: Fristen des materiellen Rechts sind Zeiträume, an deren Beachtung das Gesetz materielle Rechtsfolgen knüpft; das EuFrÜb ist anwendbar, aber (Explanatory Report Nr 8, 10, 11) nicht auf Altersstufen, Sozialleistungsdauern, Vertragsdauer und Deckungszeiträume („Laufzeit“ statt „Frist“; Aichberger-Beig in Klang³ § 902 Rz 21, 22).
* **OLG Wien 33 R 165/25i, 22. 1. 2026** (MSchG-Benutzungsschonfrist): „keine Frist im Sinne des EuFrÜb […], innerhalb derer ein prozessualer oder materiell-rechtlicher Schritt vorzunehmen wäre. Vielmehr handelt es sich um eine […] Zeitdauer.“

### 3.3 Erklärungs- und Zahlungsfristen, Zugang, Abbedingung

* **RS0017541** (1 Ob 783/33, 4 Ob 18/75 u. a., 9 ObA 44/08y): „Fällt der für die Abgabe einer Erklärung bestimmte letzte Tag auf einen Sonntag oder Feiertag, so tritt an dessen Stelle der nächstfolgende Werktag.“
* **RS0017537** (4 Ob 546/92, 1 Ob 37/93, 9 ObA 44/08y, 9 ObA 149/15z): § 903 Satz 3 „bezieht sich gleichermaßen auf Erklärungsfristen und Erklärungstermine (materiellrechtlicher Art)“. Beisatz T1 (9 ObA 44/08y, 9 ObA 149/15z): „Nach einhelliger Rechtsprechung gilt § 903 dritter Satz ABGB, soferne gesetzlich nicht anderes bestimmt ist, für alle materiellrechtlichen Fristen, somit auch für einseitige Rechtsgeschäfte und Erklärungen, wie Setzung einer Rücktrittsfrist.“
* **Zahlungstermin:** OLG Wien 15 R 157/24d, 11. 2. 2025: Zinsen „bis zum letzten Tag des Februar“, 28. 2. 2021 ein Sonntag: „trat gemäß § 903 Satz 3 ABGB an die Stelle dieses für die Leistung bestimmten letzten Tages der nächstfolgende Werktag“.
* **Zugang statt Absendung:** RS0122645 (7 Ob 157/07z, 6 Ob 277/07i, 10 ObS 160/20g): „Zwar müssen Erklärungen innerhalb materiell-rechtlicher Fristen zugehen, sodass die Absendung im Gegensatz zu prozessualen Fristen nicht genügt.“ (Telefax: Einlangen am letzten Tag genügt.) 7 Ob 596/87: § 89 GOG gilt für Verjährungsfristen nicht.
* **Abbedingung:** § 903 Satz 3 ist dispositiv. RS0017527 (4 Ob 546/92): datumsmäßige Fixierung allein ist keine Abbedingung (gegen Schwimann/Binder), „konkludente gegenteilige Parteiendisposition“ aber möglich; RS0017532: Auslegung; 9 ObA 149/15z: Mahnschreiben „bis 9. 11. 2014“ konkludent abbedungen (Auslegung im Einzelfall).
  Gesetzliche Abweichungen: RS0028167 (4 Ob 18/75; 10 ObS 184/21p): „Nicht nur gegenteilige Vereinbarung, sondern auch das Gesetz […] kann etwas von der Bestimmung des § 903 Satz 3 ABGB Abweichendes bestimmen“ (AngG §§ 20, 40).
* **Rückwärtsfristen:** RS0116194 (5 Ob 137/01k): Art 1 Abs 1 letzter Satz nimmt zurückberechnete Fristen aus, „für rückzurechnende materiellrechtliche Fristen des Privatrechts [gelten] die Zivilkomputationsregeln der §§ 902 bis 904 ABGB“. **OGH 10 ObS 90/20p, 1. 9. 2020** (Rn 17 bis 25): § 903 Satz 3 „normiert eine Ablaufhemmung für materiell-rechtliche (vorwärtsberechnete) Fristen“; bei Rückwärtsfristen „nach überwiegender Lehre … spiegelbildlich“ der **vorangehende** Werktag (Reischauer § 902 Rz 33 f; Kietaibl ABGB-ON § 903 Rz 12; Binder/Kolmasch § 903 Rz 27; Aichberger-Beig Klang³ § 903 Rz 20),
  Kolmasch (Zak 2014/452) aber: Sonn- und Feiertagsruhe wirke sich bei Rückwärtsfristen weder verlängernd noch verkürzend aus; der OGH ließ es offen (Rn 25). OGH 1 Ob 9/03k Punkt 4. 4. nennt die Frage „strittig“.

## 4. Gegenstimmen

1. **RS0017546** (3 Ob 348/58, 11. 9. 1958, JBl 1959, 101 mit ablehnender Kritik von Wahle): „§ 903 Satz 3 ABGB gilt nur für rechtsgeschäftliche Fristen oder Termine, nicht aber für Verjährungsfristen und Klagsausschlußfristen.“ Der Rechtssatztext
   steht noch im RIS, aber die Entscheidungsliste markiert 2 Ob 15/65, 7 Ob 206/66, 2 Ob 138/72, 2 Ob 173/72, 7 Ob 596/87, 7 Ob 718/87 (auch Anfechtungsfristen, JBl 1988, 389) und 4 Ob 546/92 als „ausdrücklich gegenteilig“ / „gegenteilig“. Die Ansicht ist seit 1965 aufgegeben.
   Ich fand keine Entscheidung nach 1992, die zu ihr zurückkehrt. Das Repo führt sie in `GlBG/Fristen.lean`, `GlBG/GueterRechtsfolgen.lean` und `VersVG/Praemienverzug.lean` als Gegenlesart; das ist veraltet (siehe Vorschlag).
2. **Keine Verschiebung bei Samstag unter § 903 allein:** Der Wortlaut nennt den Samstag nicht; das Hemmungsgesetz BGBl 1961/37 (Samstag, Karfreitag) ist seit 31. 12. 2011 aufgehoben (BGBl. I Nr. 100/2011). Diese Gegenmeinung ist nur für **§ 903 isoliert** haltbar. Weil der OGH Art 5 daneben („und“) anwendet,
   bleibt der Samstag nicht liegen. Eine Entscheidung, die den Samstag-Fall ausdrücklich verneint, habe ich nicht gefunden.
3. **Gesetzliche Sonderregeln** (AngG §§ 20, 40: RS0028167, 4 Ob 26/75, 8 ObA 286/94 = RS0028899) und **Zeitablauf-Fristen** (Erläuternder Bericht Nr 30) sind keine Gegenmeinung, sondern Gegenstand der Anwendungsgrenze.
4. **Karfreitag:** keine Entscheidung. Erläuternder Bericht Nr 29 zeigt, dass der Karfreitag vom Übereinkommen gerade als Beispiel gedacht war, wenn der Staat ihn als Feiertag behandelt.

Hinweis zur Recherche: Die RIS-Volltextsuche der API liefert bei mehreren Suchworten oft 0 Treffer; gefunden habe ich die Entscheidungen über die Einzelwörter „Fristenübk“, „EuFrÜb“, „Fristenübereinkommens“, „Fristenberechnungsübereinkommen“,
„§ 903 dritter Satz ABGB“, „Verjährungsfrist Samstag“. Kommentarliteratur (KBB, Klang, Schwimann/Kodek, ABGB-ON, Rummel/Lukas) ist nicht frei zugänglich und nur über die OGH-Zitate belegt; die Web-Suche ergab dazu keine frei lesbare Stelle.

## 5. Welche Tage zählen

* **§ 903 Satz 3:** Sonntag und „anerkannter Feiertag“. Das sind die Feiertage des § 7 Abs 2 ARG (so rechnet das Repo). **Samstag nicht** (Wortlaut), Karfreitag nicht, 24. 12. nicht.
* **Art 5:** zusätzlich Samstag; „gesetzlicher Feiertag“ plus die zu Art 11 notifizierten Tage, also Karfreitag.
* **Karfreitag nach 2019:** Notifiziert 1983. § 7 Abs 3 ARG (Karfreitag nur für Angehörige bestimmter Kirchen) ist aufgehoben (BGBl. I Nr. 22/2019); Art 11 Satz 2 verlangt, Änderungen zu notifizieren.
  Ob das geschehen ist, konnte ich nicht klären: Die Notifikationsliste des Europarats (Treaty Office) lässt sich nicht automatisiert abrufen, das RIS-Dokument NOR40232557 nennt keine Änderung, die Web-Suche fand nichts.
  Ohne Änderungsnotifikation spricht der Wortlaut für „weiter ein notifizierter Tag“; dagegen spricht, dass der Tag in Österreich seit 2019 für niemanden mehr gesetzlicher Feiertag ist. **Das bleibt `offen`**, bis jemand beim Europarat (Treaty Office, Vertrag Nr. 76) oder beim BMEIA nachfragt.
  Für ZPO § 126 und AVG § 33 ist der Karfreitag dagegen ausdrücklich genannt und nie offen.
* **24. Dezember:** nur § 33 Abs 2 AVG nennt ihn (VwGH-Verfahrensfristen); weder ZPO § 126 noch § 903 noch Art 5. Für Verjährung, Erklärungs- und Zahlungsfristen keine Verschiebung.
* **Landesfeiertage** (z. B. 19. 3., 4. 5., 24. 9.): weder ARG noch notifiziert; nicht modelliert, keine Verschiebung.

## 6. Vorschlag für `Grundlagen/Fristende.lean`

### 6.1 Grundsatz

`Regel.zivilrecht := Regel.art5` bleibt die Voreinstellung und ist jetzt belegt. Ein Fristende auf einem Sonntag oder Feiertag ist bei Verjährung, Erklärungs- und Zahlungsfristen
**nicht mehr als Lesart zu führen**, die „ohne Verschiebung“-Seite ist keine ernst zu nehmende Lesart (ständige Rechtsprechung; Gesetzeswortlaut). Für den Samstag ist `art5` die Rechtsprechungslinie (7 Ob 157/07z, 8 Rs 110/25t, Konvention);
`abgb903` bleibt als wählbare Minderheitsrechnung (Wortlaut, ohne Art 5), nicht als Voreinstellung.

### 6.2 Was zu ändern ist (Vorschlag, noch nicht umgesetzt)

1. **Text im Kopf korrigieren:** Abschnitt „Rechtsprechung“ und „Anwendung (Wortlaut)“: Die Aussage „Eine Entscheidung, die Art 5 auf die Verjährungsfrist des ABGB … anwendet, fand sich nicht“ ersetzen durch 1 Ob 55/13i, 7 Ob 157/07z, 1 Ob 41/99g, 7 Ob 596/87, 4 Ob 546/92, 1 Ob 37/93, 8 Rs 110/25t, 16 R 83/24d (Zitate in 3.1 und 3.2); Spannung „Samstag“ umschreiben: Rechtsprechung stützt Art 5 neben § 903; offen bleibt nur eine
   ausdrückliche Samstag-Entscheidung zur Verjährung nach 2012. Der Karfreitag bleibt die zweite Spannung.
2. **Neuer Parameter `Fristfunktion`** (statt der Lesarten-Sichten mit „W“):
   * `handlung`: bis zum Ende ist eine Handlung vorzunehmen (Klage, Zugang einer Erklärung, Zahlung/Leistung, Antrag). Ende = `Regel.ende` nach der Regel (Voreinstellung `Regel.zivilrecht`). Hier gehören Verjährung, Präklusiv-/Verfallsfristen, Rücktritts- und Widerspruchsfristen, Zahlungs- und Abrechnungstermine.
   * `zeitablauf`: nur der Zeitablauf hat die Rechtsfolge (Sperre „nicht vor Ablauf“, Mindestdauer, Wartefrist, Laufzeit, Alter): Ende = `Ende.am t` ohne Verschiebung (Erläuternder Bericht Nr 30; 10 ObS 160/20g; 33 R 165/25i). Darunter fielen etwa `UGB.RuecknahmeGutes` (Sperre), `UGB.Lagergeschaeft.zeitraumEnde`, die Wartefristen im `TEG`-Verschollenheitsmodul. Aus welcher Perspektive die Frist gemessen wird, bleibt Modellierung des Fachmoduls.
   * `rueckwaerts`: zurückberechnet. Art 5 gilt nicht (Art 1 Abs 1 letzter Satz). Zwei Lesarten (nicht „nächster Werktag“!): (i) keine Wirkung (Kolmasch), (ii) vorangehender Werktag (überwiegende Lehre laut 10 ObS 90/20p). Ergebnis `Ende.aus vorangehenderWerktag rechnerisch`; dazwischen `offen`. Das braucht eine kleine Funktion
     `vorangehenderWerktag` (Gegenstück zu `verschiebeP`, gleiche Eigenschaften beweisbar: nie später, idempotent, monoton).
3. **Neues Regel-Konstrukt `Regel.keine`:** Ende = rechnerisches Ende, für „vorbehaltlich gegenteiliger Vereinbarung“ (§ 903 Satz 3, Art 1 Abs 1 lit c) und gesetzliche Abweichung (AngG §§ 20, 40: RS0028167). Die Kette `keine ≤ abgb903 ≤ art5 ≤ zpo126 ≤ avg33` bleibt monoton und kann um ein Glied beweisen.
4. **`Fristfunktion.ende`** als einziger Einstieg für die Fachmodule: `ende (f : Fristfunktion) (r : Regel) (k : Fristkalender) (t : Tag) : Ende`. Die vorhandenen Bausteine (`rechtzeitig`, `Ende.aus`, Verfeinerbarkeit) bleiben.
5. **Was `offen` bleibt:** (i) der Karfreitag (Wertung `karfreitagNotifiziert`, unverändert), (ii) die Wahl zwischen den zwei Lesarten bei `rueckwaerts`, (iii) bei einem Termin ohne ausdrückliche Frist („spätestens zum 30. Juni“) die Frage, ob er „Frist“ im Sinn von Art 5 ist: RS0017537 („Erklärungstermine“) und Erläuternder Bericht Nr 1 („contract provisions on the time-limit for payment of a debt“) sprechen dafür, eine
   Entscheidung für den Samstag-Termin fand ich nicht; Vorschlag: wie `handlung` rechnen und die Annahme im Kopf nennen, nicht als Lesart führen. (iv) Ob die Verfahrens- oder die materiellrechtliche Natur einer gesetzlichen Frist im Einzelfall vorliegt (`avg33`/`zpo126` oder `art5`; VwGH 95/18/0786): Aufrufer wählt wie bisher.
6. **Hinweise im Kopf zu Zugang und Geschäftsstunden:** Die Verschiebung ändert nur den letzten Tag; eine Erklärung muss an ihm zugehen (RS0122645), Art 3 Abs 2 EuFrÜb (gewöhnliche Amts-/Geschäftsstunden) ist weiter nicht modelliert.

### 6.3 Module, die heute beide Enden zeigen

Gefunden mit `grep` auf „ohne Verschiebung“, `…W`-Sichten und `Lesarten` in `main` und im Pull Request #1161; die folgende Einteilung ist **meine Zuordnung aus dem Kopf und den Docstrings**, die Module selbst habe ich nicht geändert und nicht übersetzt.

**A. Vorwärts, Handlung bis zum Ende, Privatrecht (Umstellung auf eine Sicht mit `Regel.zivilrecht`, nur Karfreitag bleibt offen):**

| Modul | Sicht / Stelle |
|---|---|
| `KlGG/Pachtzins` (damals nur im Pull Request #1161) | `rueckforderungInFristW` (§ 5 Abs 4, § 11 Abs 5 und 6: Verjährung und Jahresfrist), `abrechnungRechtzeitigW` (§ 11a Abs 1, Termin 30. Juni, Samstag-Fall: Art 5), `vorausschauRechtzeitigW`; Beispiele `rueckforderung_lesarten`, `abrechnung_lesarten`, `vorausschau_lesarten`. `beideLesarten` fällt danach weg. Die Sichten ohne `W` (`rueckforderungInFrist`, `abrechnungRechtzeitig`) werden die einzigen. |
| `KlGG/Kuendigung` (Pull Request #1161) | `rueckstandUeberFristW` (die Lesart zum Fristbeginn bleibt; die Verschiebungs-Lesart ist erst nach Klärung zu streichen, weil „Rückstand länger als“ ein Zustand ist, also eher `zeitablauf`), `bebauungInnerhalbEinesJahresW` (ebenso prüfen) |
| `UGB/ZeitlicheBegrenzungHaftung` | `endeDerVerjaehrung`, `verjaehrt` (Verjährung nach § 159 UGB), Zeilen zu „Lesarten zum Fristende“ und dem Grenzfall 15. 3. 2031 |
| `UGB/OGGesellschafterpflichten` | `verjaehrungsende`, `fristAbgelaufen` (§ 113 Abs 3 UGB; die Kopfzeile sagt ausdrücklich „für Verjährungsfristen nicht entschieden“: das ist zu ändern) |
| `UGB/SpeditionFesteSpesenVerjaehrung` | `endeDerVerjaehrung`, `aufrechnungAusgeschlossen` (§ 414 UGB); davon abhängig `UGB/RuecknahmeGutes` (§ 423) und `UGB/Ablieferungshindernisse` (§ 439), die „das Fristende des Spediteurs“ übernehmen |
| `UGB/UnternehmensuebergangHaftung` | Widerspruch § 38 Abs 2 (`widerspruch_fristgrenzen`) und § 40 Abs 2 (`erbeEinstellungRechtzeitig`): Erklärung, vorwärts |
| `UGB/FirmenbuchFuehrung` | `endeBeiderLesarten` (§ 10 Abs 2, „tunlichst innerhalb von zwei Monaten“): Ordnungsfrist; vorher prüfen, ob Art 5 überhaupt gilt (Frist des Gerichts?) |
| `ZivMediatG/Hemmung`, `AStG/Verjaehrungshemmung` | `zivilEnde`, `spanne`, `Mediation.verjaehrungsende`: laufen schon über `ABGB.VerjaehrungHemmung.endeZivil`; der Kopf („zwei Lesarten, Ende an freien Tagen“) ist anzupassen |
| `LiegTeilG/Aufforderung` | Einspruchsfrist `einspruchRechtzeitig` rechnet bereits mit Art 5; die Verjährungsrechnung des Moduls (Review nennt 13. 12. 2029 / 1. 6. 2030 als Enden) auf `Regel.zivilrecht` prüfen |
| `UGB/Frachtgeschaeft`, `Ablieferungshindernisse`, `Investitionsersatz`, `OffenlegungJahresabschluss` | rechnen schon mit `Regel.zivilrecht`, Karfreitag offen; nur die Köpfe zur Rechtsprechung nachziehen |
| `ABGB/VerjaehrungHemmung` | `endeMitFeiertag` (nur Wortlaut) und `rechtzeitigWortlaut` bleiben als Vergleichsrechnung, der Kopf zur Rechtsprechung („Eine Entscheidung … fand sich nicht“) muss ergänzt werden |
| `GlBG/Fristen`, `GlBG/GueterRechtsfolgen` | Parameter `Verschiebung` ohne Voreinstellung; Spannung „RS0017546 gegen RS0017550“ als erledigt kennzeichnen, Voreinstellung `Regel.zivilrecht` |
| `VersVG/Praemienverzug` | Rechtssatz RS0017546 ist die überholte Linie; Klagefrist § 38 VersVG: Ende rückt (2 Ob 15/65 ff.) |
| `BTVG/Ruecktritt`, `Faelle/Wanderblog` (Rücktritt, Zugang), `AHG/Haftung`, `Faelle/Wasserschaden`, `Fragen/Streitbeilegung`, `Fragen/Grundstuecksteilung`, `Fragen/Verjaehrungsfristen` | Texte, die „offene Rechtsfrage“ oder „nach der Rechtsprechung RS0017550“ sagen, vereinheitlichen |

**B. Zeitablauf (keine Verschiebung; heute teils als Lesart geführt):** `UGB/RuecknahmeGutes` (§ 422 Sperre und Kündigungsfrist), `UGB/Lagergeschaeft.zeitraumEnde`, `ZPO/RuhenVerfahren168` (dort ZPO § 126, nicht Art 5, hier anders zu beurteilen: Verfahrensrecht), `TEG/VerschollenheitAllaussagen` und `Fragen/Verschollenheitsfristen`
(„Wartefrist ohne Verschiebung“), `KlGG/Kuendigung.laengerAlsEinJahrNichtVerwendet` (steht schon so da: „Ein Zustand, keine Handlung vor Fristablauf“).

**C. Rückwärts (bleiben Lesarten, aber mit den **richtigen** zwei Enden):** `UGB/OGAufloesung` (§ 132), `UGB/UmladungVerdeckLadezeit` (Dreitagesfrist rückwärts), `UGB/RechnungslegungFristen` (`fruehesterTag`, `nichtFrueherAls_beidseitig`), `UGB/LiegegeldLadezeitBerechnung` (Hinweis), `KlGG/Kuendigung` (`fristGewahrtW`, `unterpachtTerminW`, `generalpachtTerminW`: „mindestens drei Monate vor Termin“),
`KlGG/Pachtzins.bekanntmachungRechtzeitigW` (zwei Wochen vor Beginn), `ZivMediatG/Eintragung` (Fenster). Heute lautet die Gegenseite dort „mit Verschiebung auf den **nächsten** Werktag“; die gelesenen Quellen stützen das nicht: 10 ObS 90/20p nennt als Alternativen nur „keine Wirkung“ und „vorangehender Werktag“, RS0116194 und 1 Ob 9/03k
sagen nur „§§ 902 bis 904 ABGB“ beziehungsweise „strittig“. Das ist ein **Nebenbefund**, der nicht Gegenstand der Frage war: Die zwei Enden müssten `rechnerisch` und `vorangehender Werktag` sein, wobei bei einem Ende auf einem freien Tag der Zugang am nächsten Werktag **jedenfalls verspätet** wäre.

**D. Öffentliches Recht, Verfahrensrecht und Strafrecht (nicht Gegenstand dieser Frage):** `VfGG/*`, `ZPO/*`, `AVG/*`, `VStG/Verjaehrung`, `WRG/Strafen`, `StGB/Verjaehrungsablauf`, `UIG/Zugang`, `AlVG/*`, `BFAVG/*`, `LMSVG/*`, `KBGG/*` (Verjährung nach § 31 Abs 7 KBGG: Verwaltungsrecht, materiellrechtliche Frist; VwGH 95/18/0786 und 97/02/0113 wenden Art 5 an, `Regel.art5` statt `avg33`; Gegenstand einer eigenen Prüfung), `MedienG/Gegendarstellung` (Frist des § 14 MedienG; OLG Wien-Lesart), `TourismusAbg/*` (Abgaberecht, nicht Zivilrecht).

## 7. Offene Punkte und was ich nicht geprüft habe

* **Samstag und Verjährung nach 2012:** Es gibt keine OGH-Entscheidung zum Samstag-Ende einer **Verjährung** nach Aufhebung des Hemmungsgesetzes; die Linie ruht auf 7 Ob 157/07z (Grundsatz mit Samstag), 1 Ob 55/13i (Sonntag, Art 5 neben § 903), 8 Rs 110/25t (Samstag, Art 5, kein Verjährungsfall) und OLG Wien 16 R 83/24d (Samstag, Verjährung, Ergebnis Montag).
  Ich schätze das Risiko, dass der OGH Art 5 für die Verjährung nicht auf den Samstag anwendet, als klein; **ausgeschlossen ist es nicht**, es bleibt eine Annahme (nicht `offen` im Modell, aber im Kopf zu nennen).
* **Karfreitag:** Notifikationsstand beim Europarat nicht erreichbar (die Seite des Treaty Office braucht JavaScript). Offene Wertung bleibt.
* **Literatur** (Reischauer/Rummel-Lukas § 902 Rz 1, 2, 9, 18, 33 f; § 903 Rz 6, 12; Bollenberger/P. Bydlinski KBB § 902 Rz 1, § 903 Rz 1, 3; Aichberger-Beig in Klang³ § 902 Rz 19, 21, 22, § 903 Rz 9, 12, 20; Kolmasch in Schwimann/Kodek §§ 902 f Rz 4, 13, 14, 21, 43; Kietaibl ABGB-ON § 902 Rz 2, 7, 13, § 903 Rz 12; Binder in Schwimann² § 902 Rz 1 bis 3, § 903 Rz 8, 12) nur aus den OGH-Zitaten, nicht eingesehen.
  Eine abweichende neuere Lehrmeinung zu (a) habe ich in den Zitaten nicht gefunden.
* **Nicht gelesen:** ob die Karfreitagsfrage in der Literatur nach 2019 behandelt wird; VwGH-Entscheidungen nach 2019 zu Art 5 (die Volltextsuche für Vwgh lieferte nur die zwei Rechtssätze von 1989 und 1997).
* **Schreibversehen im RIS-Text von 7 Ob 157/07z** („4. 12. 2007“ bei einer Entscheidung vom 26. 9. 2007): wahrscheinlich 4. 3. 2007, ein Sonntag; im Bericht so genannt, in die Modelle nicht zu übernehmen.

## 8. Quellenverzeichnis (Auswahl)

* RIS Bundesrecht: ABGB § 903 (NOR12018627); EuFrÜb Art 1 (NOR12010622), Art 5 (NOR12010626), Art 6 (NOR12010627), Notifikation (NOR40232557, aus dem Repo).
* Europarat, Erläuternder Bericht ETS 76: https://rm.coe.int/16800c96c6; Vertragstext (amtliche österreichische Übersetzung): https://rm.coe.int/168007311f
* RIS Justiz (alle Dokumentnummern als `JJT_…` beziehungsweise `JJR_…`): 1 Ob 55/13i, 7 Ob 157/07z, 1 Ob 41/99g, 7 Ob 596/87, 4 Ob 546/92, 1 Ob 37/93, 2 Ob 15/65 (RS0017550), 10 Ob 13/15g, 9 ObA 44/08y, 9 ObA 149/15z, 10 ObS 90/20p, 10 ObS 121/20x, 10 ObS 148/14h, 10 ObS 160/20g, 10 ObS 184/21p, OLG Wien 16 R 83/24d, 8 Rs 110/25t, 23 Rs 6/23p, 15 R 157/24d, 33 R 165/25i; RS0017541, RS0017537, RS0017527, RS0017532, RS0017546, RS0017550, RS0028167, RS0038007, RS0038572, RS0060996, RS0116194, RS0117587, RS0122645.
* RIS Vwgh: RS 88/08/0089, RS 97/02/0113.
