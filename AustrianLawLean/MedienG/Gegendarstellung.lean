import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gegendarstellung und nachträgliche Mitteilung (§§ 9, 10, 11, 13 MedienG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (Fristende an einem freien Tag: 13. Dezember 2026, siehe `Grundlagen/Fristende.lean`), CC BY 4.0. MedienG § 9 (`NOR40229346`), § 10
(`NOR40229347`), § 11 (`NOR40229348`), § 13 (`NOR40258273`); ABGB § 902 (`NOR12018626`, siehe
`Grundlagen/Lebensalter.lean`), § 903 (`NOR12018627`, Fassung vom 9. Dezember 2026).

Zitate:
* **§ 9 Abs 1 MedienG:** „Jede durch eine Tatsachenmitteilung, die in einem periodischen Medium
  verbreitet worden ist, nicht bloß allgemein betroffene natürliche oder juristische Person (Behörde)
  hat Anspruch auf unentgeltliche Veröffentlichung einer Gegendarstellung in diesem Medium, es sei
  denn, daß die Gegendarstellung unwahr oder ihre Veröffentlichung aus anderen Gründen ausgeschlossen
  ist.“
* **§ 9 Abs 2 MedienG:** „Einer Gegendarstellung zugängliche Tatsachenmitteilungen sind Angaben, die
  ihrer Art nach einer Prüfung auf ihre Richtigkeit und Vollständigkeit zugänglich sind und deren
  wesentliche Aussage nicht bloß in einer persönlichen Meinungsäußerung, einer Wertung oder einer
  Warnung vor dem zukünftigen Verhalten eines anderen besteht.“
* **§ 10 Abs 1 MedienG:** „Auf Verlangen einer Person, über die in einem periodischen Medium berichtet
  worden ist, sie sei einer gerichtlich strafbaren Handlung verdächtig oder gegen sie werde bei der
  Staatsanwaltschaft oder bei Gericht ein Strafverfahren geführt, ist, wenn 1. die Staatsanwaltschaft
  von der Verfolgung der Straftat abgesehen und das Ermittlungsverfahren eingestellt hat, 2. die
  Staatsanwaltschaft von der Verfolgung der Straftat zurückgetreten ist, 3. das Gericht das
  Strafverfahren eingestellt hat oder 4. der Angeklagte freigesprochen worden ist, eine Mitteilung
  darüber in dem periodischen Medium unentgeltlich zu veröffentlichen.“
* **§ 11 Abs 1 MedienG (Auszug):** „Die Pflicht zur Veröffentlichung einer Gegendarstellung oder
  nachträglichen Mitteilung besteht nicht, 1. wenn die Gegendarstellung oder nachträgliche Mitteilung
  einen wahrheitsgetreuen Bericht über eine Verhandlung in einer öffentlichen Sitzung des
  Nationalrates, des Bundesrates, der Bundesversammlung, eines Landtages oder eines Ausschusses eines
  dieser allgemeinen Vertretungskörper betrifft; 2. wenn die Gegendarstellung eine als solche gehörig
  gekennzeichnete Anzeige, die dem geschäftlichen Verkehr dient, betrifft; 3. wenn die
  Gegendarstellung oder nachträgliche Mitteilung eine Tatsachenmitteilung betrifft, zu deren
  Veröffentlichung eine gesetzliche Pflicht bestanden hat; 4. wenn die begehrte Gegendarstellung, sei
  es auch nur in einzelnen Teilen, ihrem Inhalt nach unwahr ist; 5. wenn die Tatsachenmitteilung für
  den Betroffenen unerheblich ist; 6. wenn die Veröffentlichung, auf die sich die Gegendarstellung
  bezieht, auch die Behauptung des Betroffenen wiedergibt und diese Wiedergabe einer Gegendarstellung
  gleichwertig ist; 7. wenn dem Betroffenen zu einer Stellungnahme in derselben oder einer anderen
  gleichwertigen Veröffentlichung angemessen Gelegenheit geboten worden ist, er davon aber keinen
  Gebrauch gemacht hat; 8. wenn vor Einlangen der Gegendarstellung bereits eine gleichwertige
  redaktionelle Richtigstellung oder Ergänzung veröffentlicht worden ist; 9. wenn, auf wessen
  Verlangen immer, bereits die gleichwertige Veröffentlichung einer im wesentlichen inhaltsgleichen
  gesetzesgemäßen Gegendarstellung erwirkt worden ist, mag die Veröffentlichung auch verspätet
  geschehen sein; oder 10. wenn die Gegendarstellung nicht binnen zwei Monaten nach Ablauf des Tages,
  an dem die Tatsachenmitteilung veröffentlicht oder abrufbar gemacht worden ist, die nachträgliche
  Mitteilung nicht binnen zwei Monaten nach Ablauf des Tages, an dem der Betroffene vom Absehen von
  der Verfolgung oder der Beendigung des Verfahrens Kenntnis erhalten hat, beim Medieninhaber oder in
  der Redaktion des Medienunternehmens eingelangt ist.“
* **§ 11 Abs 2 MedienG:** „Die Veröffentlichung der Gegendarstellung ist zu verweigern, wenn ihre
  Verbreitung den objektiven Tatbestand einer mit gerichtlicher Strafe bedrohten Handlung herstellen
  oder eine Verletzung des höchstpersönlichen Lebensbereiches darstellen würde.“
* **§ 13 Abs 1 Z 1 bis 3 MedienG:** „Die Gegendarstellung oder nachträgliche Mitteilung ist, 1. wenn
  das periodische Medium täglich oder mindestens fünfmal in der Woche erscheint, ausgestrahlt oder
  verbreitet wird oder ständig abrufbar ist (Website), spätestens am fünften Werktag, 2. wenn das
  periodische Medium monatlich oder in längeren Zeitabschnitten erscheint, ausgestrahlt oder
  verbreitet wird und die Gegendarstellung oder nachträgliche Mitteilung mindestens vierzehn Tage vor
  dem Erscheinen, der Ausstrahlung oder der Verbreitung einlangt, in der ersten Nummer oder
  Programmausstrahlung, 3. in allen anderen Fällen spätestens in der zweiten Nummer oder
  Programmausstrahlung nach dem Tag des Einlangens zu veröffentlichen.“
* **§ 902 Abs 2 ABGB:** „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf
  denjenigen Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl
  dem Tage des Ereignisses entspricht, mit dem der Lauf der Frist beginnt, wenn aber dieser Tag in
  dem letzten Monat fehlt, auf den letzten Tag dieses Monats.“
* **§ 903 Satz 3 ABGB:** „Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte
  letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich
  gegenteiliger Vereinbarung, der nächstfolgende Werktag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "MedienG §9" --gericht Justiz` (23 Treffer, fünf gesichtet): Die
Rechtssätze betreffen vor allem Verfahrens- und Menschenrechtsfragen (RS0124740 und RS0124838 zu
§§ 6 bis 10 MedienG und Art 6 MRK, RS0119079 und RS0127376 zu § 9 Abs 3); keine davon ändert das
einfache Prüfschema des Modells.

Zur Berechnung der Fristen (Issue #18; Abfragen `ris.py judikatur "MedienG §11"` und `"MedienG §8a"`,
Volltextsuche in den Entscheidungstexten der Justiz, 9. Dezember 2026):

* **OGH 20. 9. 1995, 13 Os 127/95 (13 Os 128/95)** (Entscheidungstext
  JJT_19950920_OGH0002_0130OS00127_9500000_000, ECLI:AT:OGH0002:1995:0130OS00127.95.0920.000; daraus die
  Rechtssätze RS0091901 und RS0074823) zur Sechsmonatsfrist für den selbständigen Entschädigungsantrag
  (§ 8a Abs 2 MedienG, damals „binnen sechs Monaten nach Beginn der dem Anspruch zugrunde liegenden
  Verbreitung“), nicht zu § 11: „Das Mediengesetz enthält jedoch keine Regelung, wie diese Frist zu
  berechnen ist. Der Beginn einer Frist fällt (sowohl nach den materiellen und formellen Vorschriften des
  Straf- bzw Zivilrechts, vgl § 68 StGB, § 6 Abs 1 StPO; § 902 Abs 1 und 2 ABGB, § 125 Abs 1 ZPO) auf den
  dem fristauslösenden Ereignis nachfolgenden Tag.“ Und: „Fristen des materiellen Rechts enden nach dem
  inhaltlich mit § 902 Abs 1 und 2 ABGB übereinstimmenden § 68 StGB grundsätzlich mit dem Ablauf ihres
  letzten Tages, der Postenlauf wird dabei miteinbezogen“. Der Artikel war am 31. August 1993 erschienen,
  der Antrag am 28. Februar 1994 zur Post gegeben und am 1. März 1994 eingelangt. Er hätte „innerhalb der
  (spätestens, siehe das Vorbringen über den Verbreitungsbeginn S 18 und ON 7, am 1. September 1993 in
  Gang gesetzten und mit Ablauf des 28.Februar 1994, des Postaufgabetages, verstrichenen) Ausschlußfrist
  bereits beim zuständigen Landesgericht für Strafsachen Wien einlangen müssen, um rechtzeitig zu sein.“
  Das Fristende 28. Februar 1994 war in keiner Instanz strittig; schon das Erstgericht meinte, die Frist
  sei „durch die Postaufgabe des Entschädigungsantrages am letzten Tag der Frist gewahrt“. Gestritten
  wurde nur über den Postenlauf. Die Regel für den fehlenden Tag nennt der OGH nicht. Dass der Beginn
  am Folgetag das Ende nicht auf den Ersten des Folgemonats schiebt, ist ein Schluss des Modells aus dem
  Ergebnis (nachgerechnet in `ogh_13_os_127_95`).
  Der OGH unterscheidet: „Eine analoge Anwendung ist allerdings nur für die Berechnung des Ablaufes
  verfahrensrechtlicher Fristen zulässig, nicht aber für solche des materiellen Rechtes“. Die
  Sechswochenfristen des Gegendarstellungsverfahrens nennt er prozessual: „anders als bei der jeweils mit
  sechs Wochen befristeten Ausübung der prozessualen Parteienrechte nach § 46 Abs 1 StPO und nach §§ 14,
  16, 20 und 33 Abs 2 ff MedienG“.
  **Anwendung** auf § 11 Abs 1 Z 10: Die Rechnung nach § 902 ABGB setzt voraus, dass die Zweimonatsfrist
  wie § 8a Abs 2 eine materiellrechtliche Frist ist (Annahme 1). Eine Entscheidung, die das sagt oder das
  Ende gerade dieser Frist bei fehlendem Tag nennt, wurde nicht gefunden (Volltextsuche „§ 11 Abs 1 Z 10
  MedienG“: 12 Entscheidungstexte, keiner nennt ein Fristende bei fehlendem Tag; in den Erläuterungen zur
  Regierungsvorlage des Mediengesetzes, 2 BlgNR XV. GP, „Zu den §§ 16 und 17“, fand sich zur Berechnung
  nichts).

Zum Fristende an einem Sonntag oder Feiertag (§ 903 Satz 3 ABGB, Art 5 des Fristenübereinkommens):

* **OGH RS0017537** (4 Ob 546/92 bis 9 ObA 149/15z, ECLI:AT:OGH0002:1992:RS0017537), Beisatz T1 (9 ObA
  44/08y, 9 ObA 149/15z): „Nach einhelliger Rechtsprechung gilt § 903 dritter Satz ABGB, soferne
  gesetzlich nicht anderes bestimmt ist, für alle materiellrechtlichen Fristen, somit auch für einseitige
  Rechtsgeschäfte und Erklärungen, wie Setzung einer Rücktrittsfrist.“ Der Rechtssatz selbst verbindet
  § 903 Satz 3 mit dem Fristenablauf-Hemmungsgesetz BGBl 1961/37 (Samstag, Karfreitag; seit 1. 1. 2012 aufgehoben).
* **OGH RS0017541** (1 Ob 783/33 bis 9 ObA 44/08y, ECLI:AT:OGH0002:1933:RS0017541): „Fällt der für die
  Abgabe einer Erklärung bestimmte letzte Tag auf einen Sonntag oder Feiertag, so tritt an dessen Stelle
  der nächstfolgende Werktag.“
* **OLG Wien 13. 2. 1998, 19 Bs 472/97** (ECLI:AT:OLG0009:1998:0190BS00472.97.0213.000), beiläufig in
  einer Aufsichtsbeschwerde über die Briefüberwachung eines Untersuchungshäftlings: „das darin enthaltene
  Gegendarstellungsbegehren gemäß § 11 Abs 1 Z 10 MedienG spätestens am 7. September 1997 bei der
  Zeitschrift […] einlangen hätte sollen, um einen Ausschluß der Veröffentlichungspflicht hintanzuhalten“,
  und: „bis zum 7. September 1997 (einem Sonntag)“. Das OLG behandelt den Sonntag als letzten Tag, ohne
  § 903 ABGB zu erörtern; den Tag der Veröffentlichung nennt es nicht.
* Eine Entscheidung, die § 903 Satz 3 ABGB oder Art 5 des Fristenübereinkommens auf § 11 Abs 1 Z 10 anwendet oder ablehnt, wurde
  nicht gefunden (Volltextsuche „Gegendarstellung 903 ABGB“ und „MedienG 903 ABGB“, 9. Dezember 2026; zu Art 5 die Abfragen und gelesenen
  Entscheidungen in `Grundlagen/Fristende.lean`, 13. Dezember 2026). Art 5 verschiebt auch einen Samstag (§ 903 Satz 3 nennt ihn nicht).

## Spannungen

### Fristende am Sonntag oder Samstag: Der OGH wendet § 903 Satz 3 ABGB auf alle materiellrechtlichen Fristen an, das OLG Wien nennt für § 11 Abs 1 Z 10 MedienG einen Sonntag als letzten Tag
**Art:** Gerichte

**Wortlaut:** § 11 Abs 1 Z 10 MedienG: „binnen zwei Monaten nach Ablauf des Tages, an dem die
Tatsachenmitteilung veröffentlicht oder abrufbar gemacht worden ist“ (`NOR40229348`). § 903 Satz 3 ABGB:
„Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag
oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der
nächstfolgende Werktag.“ (`NOR12018627`) Art 5 EuFrÜb (`NOR12010626`): Fällt der letzte Tag einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, „auf einen Samstag, Sonntag, gesetzlichen Feiertag oder
einen Tag, der wie ein gesetzlicher Feiertag behandelt wird“, wird die Frist verlängert, „daß sie den nächstfolgenden Werktag einschließt“.

**Rechtsprechung:** OGH RS0017537, Beisatz T1 (ECLI:AT:OGH0002:1992:RS0017537): „Nach einhelliger
Rechtsprechung gilt § 903 dritter Satz ABGB, soferne gesetzlich nicht anderes bestimmt ist, für alle
materiellrechtlichen Fristen, somit auch für einseitige Rechtsgeschäfte und Erklärungen, wie Setzung einer
Rücktrittsfrist.“ OLG Wien 13. 2. 1998, 19 Bs 472/97 (ECLI:AT:OLG0009:1998:0190BS00472.97.0213.000),
beiläufig: Das Begehren hätte „gemäß § 11 Abs 1 Z 10 MedienG spätestens am 7. September 1997“ einlangen
sollen, „bis zum 7. September 1997 (einem Sonntag)“. Das OLG erörtert § 903 ABGB nicht; ob § 11 Abs 1 Z 10
eine materiellrechtliche Frist ist, hat keine der Entscheidungen entschieden. Zu Art 5 und § 11 Abs 1 Z 10 fand sich nichts.

**Modell:** Das Modell verschiebt nach der Voreinstellung des Zivilrechts (Art 5, Annahme 2): Ein Ende am Sonntag, Samstag oder Feiertag rückt auf den nächsten Werktag, der Karfreitag
macht das Ende wegen der offenen Notifikation `offen` (`Anspruch.offen`). Für Sonntag und Feiertag stimmt das mit § 903 Satz 3 ABGB überein; die Lesart ohne Verschiebung (das OLG Wien nennt den Sonntag beiläufig als letzten Tag, ohne ihn zu verschieben oder die Frage zu erörtern; entschieden hat es das nicht) steht daneben als `rechtzeitigOhneVerschiebung`.
Der Unterschied am Beispiel: Nach einer Veröffentlichung am 31. Dezember 2026 endet die Frist rechnerisch am Sonntag,
28. Februar 2027; ein Begehren, das am Montag, 1. März 2027 einlangt, ist ohne Verschiebung (Lesart nach dem OLG Wien) verspätet, mit § 903
Satz 3 ABGB und mit Art 5 rechtzeitig (`sonntag_annahme_entscheidet`). Für einen Samstag unterscheiden sich § 903 nach seinem Wortlaut und Art 5 (`samstag_karfreitag_beispiele`).

## Annahmen (Lesart)

1. **Materiellrechtliche Frist (Anwendung):** Das Modell rechnet die Zweimonatsfrist wie eine
   materiellrechtliche Frist: Beginn mit Ablauf des Tages der Veröffentlichung, Ende nach § 902 Abs 2 ABGB,
   maßgeblich ist das Einlangen (`fristEnde`, `rechtzeitig`). So rechnet 13 Os 127/95 für § 8a Abs 2;
   eine Entscheidung, die § 11 Abs 1 Z 10 so einordnet, wurde nicht gefunden.
2. **Verschiebung nach Art 5 EuFrÜb, Voreinstellung des Zivilrechts (Anwendung):** `rechtzeitig` rückt ein Fristende am Samstag, Sonntag oder Feiertag nach § 7 Abs 2 ARG auf den
   nächsten Werktag und lässt ein Ende am Karfreitag offen (`Grundlagen.Fristende.Regel.zivilrecht`, `argKalender`). Das folgt dem Wortlaut von Art 1 Abs 1 (Zivil-, Handels- und
   Verwaltungsrecht) und Art 5; dass die Gegendarstellung ein Anspruch des Privatrechts ist und Z 10 eine Frist im Sinn des Art 1, ist Anwendung (keine Entscheidung gefunden).
   Nach RS0017537 T1 gilt § 903 Satz 3 ABGB für alle materiellrechtlichen Fristen; folgt man Annahme 1, rückt das Ende dort ebenfalls auf den nächsten Werktag (Sonntag, Feiertag).
   OLG Wien 19 Bs 472/97 nennt beiläufig den Sonntag als letzten Tag, ohne § 903 ABGB zu erörtern (siehe Spannungen; die Lesart ohne Verschiebung: `rechtzeitigOhneVerschiebung`). Wer ein anderes Gesetz anwenden will, wählt die Regel
   (`rechtzeitigMit`).

## Befunde

* **Zwei Monate ab dem Tag nach der Veröffentlichung (`frist_ende_beispiele`, `frist_monatsende_grenze`):**
  Eine am 4. Dezember 2026 veröffentlichte Tatsachenmitteilung kann bis 4. Februar 2027 beanstandet werden;
  bei einer Veröffentlichung am 31. Dezember 2026 endet die Frist am 28. Februar 2027 (§ 902 Abs 2 ABGB:
  fehlt der Tag im letzten Monat, gilt der letzte Tag des Monats). So rechnet der OGH für die
  Sechsmonatsfrist des § 8a Abs 2 MedienG (13 Os 127/95, siehe oben; `ogh_13_os_127_95`); für § 11 Abs 1
  Z 10 ist das Anwendung (Annahme 1). Die Lesart, nach der die Frist am 1. Jänner beginnt und am Tag
  derselben Zahl endet, ergäbe den 1. März 2027; ihr folgt das Modell nicht.
* **Sonntag, Samstag und Karfreitag entscheiden die Beispiele (`sonntag_annahme_entscheidet`, `samstag_karfreitag_beispiele`):** Der 28. Februar 2027 ist ein
  Sonntag. Ein Begehren, das am 28. Februar 2027 einlangt, ist rechtzeitig; eines vom 1. März 2027 ist rechtzeitig, weil das Ende auf Montag, 1. März 2027, rückt
  (Annahme 2); ohne Verschiebung (Lesart nach dem OLG Wien, `rechtzeitigOhneVerschiebung`) wäre es verspätet. Bei einem Ende am Samstag, 6. Februar 2027, ist ein
  Begehren am Montag, 8. Februar, nach Art 5 rechtzeitig, nach dem bloßen Wortlaut des § 903 Satz 3 verspätet; bei einem Ende am Karfreitag, 26. März 2027, ist
  ein Begehren bis Dienstag, 30. März `offen` (`Anspruch.offen`).
* **Monatsrechnung (`fristEnde_eq_plusMonate`):** Für Monate 1 bis 12 ist `fristEnde` die allgemeine
  Monatsrechnung `Grundlagen.Datum.plusMonate` für zwei Monate (für ungültige Monate gilt das nicht).
* **Fristende nie vor der Veröffentlichung (`fristEnde_nicht_vorher`):** Das berechnete Fristende liegt
  für jedes Datum am oder nach dem Tag der Veröffentlichung.
* **Meinung ist nicht gegendarstellungsfähig (`meinung_kein_anspruch`):** Wertungen und persönliche
  Meinungsäußerungen sind keine Tatsachenmitteilungen im Sinn des § 9 Abs 2.
* **Jeder Ausschlussgrund schlägt durch (`ausschluss_nie_anspruch`):** Liegt einer der Gründe des
  § 11 Abs 1 oder 2 vor, besteht der Anspruch nie. Dass die Gründe tatsächlich vorliegen (Wahrheit,
  Erheblichkeit, Gleichwertigkeit), sind Parameter.
* **Fristen der Veröffentlichung (`termin_*`):** Eine Website oder tägliche Zeitung muss spätestens am
  fünften Werktag veröffentlichen; ein Monatsmagazin nur dann in der ersten Nummer, wenn das Begehren
  mindestens 14 Tage vor dem Erscheinen einlangt, sonst in der zweiten Nummer.

## Nicht modelliert

* Der Inhalt und die Form der Gegendarstellung (§ 9 Abs 3, § 13 Abs 2 bis 8: Länge, Sprache, gleicher
  Veröffentlichungswert, Einschaltungen und Weglassungen, einen Monat abrufbar), das schriftliche
  Veröffentlichungsbegehren (§ 12), das gerichtliche Verfahren bei Verweigerung (§§ 14 ff),
  Wertung, was „Tatsachenmitteilung“ im Einzelfall ist (Parameter) und was „bloß allgemein betroffen“
  heißt, der Werktag (Feiertage, Samstage) und die Ausdehnung auf den nächsten Werktag, die Fristhemmung
  und das Verhältnis zu § 11 Abs 1 Satz 2 (Tag des Erscheinens auf der Nummer).
* Landesfeiertage und die Frage, ob die Notifikation des Karfreitags noch gilt (offen, `Grundlagen/Fristende.lean`); der Kalender der Feiertage ist
  der des § 7 Abs 2 ARG (`argKalender`).
* Welche Veröffentlichung bei „ständig abrufbar“ maßgebend ist (Datum der Abrufbarkeit), und
  die Einstellung des Verfahrens im Sinn des § 10 Abs 1 Z 1 bis 3 im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 10, 11, 13 MedienG, §§ 902, 903 ABGB, OGH 13 Os 127/95, RS0017537, RS0017541, OLG Wien 19 Bs 472/97 | `fristEnde_nicht_vorher`, `frist_ende_beispiele`, `fristEnde_eq_plusMonate`, `ogh_13_os_127_95`, `frist_monatsende_grenze`, `sonntag_annahme_entscheidet`, `meinung_kein_anspruch`, `ausschluss_nie_anspruch`, `anspruch_gdw`, `termin_beispiele`, `termin_mit_vorlauf_nie_spaeter`

namespace AustrianLawLean.MedienG.Gegendarstellung

open AustrianLawLean.Grundlagen

/-- Angaben zur Tatsachenmitteilung und zur Person, die sich dagegen wehrt. -/
structure Mitteilung where
  /-- In einem periodischen Medium verbreitet. -/
  periodischesMedium : Bool
  /-- Angabe, die ihrer Art nach auf Richtigkeit und Vollständigkeit prüfbar ist (§ 9 Abs 2
      Halbsatz 1; Parameter). -/
  pruefbar : Bool
  /-- Die wesentliche Aussage besteht nicht bloß in einer persönlichen Meinungsäußerung, einer
      Wertung oder einer Warnung (§ 9 Abs 2 Halbsatz 2; Parameter). -/
  nichtBlossMeinung : Bool
  /-- Die Person ist „nicht bloß allgemein betroffen“ (§ 9 Abs 1; Parameter). -/
  nichtBlossAllgemeinBetroffen : Bool
  deriving DecidableEq, Repr

/-- Tatsachenmitteilung im Sinn des § 9 Abs 2: prüfbar und nicht bloß Meinung. -/
def istTatsachenmitteilung (m : Mitteilung) : Bool := m.pruefbar && m.nichtBlossMeinung

/-- Die Ausschlussgründe des § 11 MedienG. -/
inductive Ausschluss where
  /-- Abs 1 Z 1: wahrheitsgetreuer Bericht über eine öffentliche Sitzung eines Vertretungskörpers. -/
  | parlamentsbericht
  /-- Abs 1 Z 2: gehörig gekennzeichnete Anzeige des geschäftlichen Verkehrs. -/
  | anzeige
  /-- Abs 1 Z 3: gesetzliche Pflicht zur Veröffentlichung der Tatsachenmitteilung. -/
  | gesetzlichePflicht
  /-- Abs 1 Z 4: Gegendarstellung, auch nur teilweise, ihrem Inhalt nach unwahr. -/
  | unwahr
  /-- Abs 1 Z 5: Tatsachenmitteilung für den Betroffenen unerheblich. -/
  | unerheblich
  /-- Abs 1 Z 6: Veröffentlichung gibt die Behauptung des Betroffenen gleichwertig wieder. -/
  | behauptungWiedergegeben
  /-- Abs 1 Z 7: angemessene Gelegenheit zur Stellungnahme nicht genutzt. -/
  | stellungnahmeNichtGenutzt
  /-- Abs 1 Z 8: bereits gleichwertige redaktionelle Richtigstellung. -/
  | richtigstellungVorher
  /-- Abs 1 Z 9: bereits gleichwertige Gegendarstellung erwirkt. -/
  | bereitsGegendarstellung
  /-- Abs 1 Z 10: nicht binnen zwei Monaten eingelangt. -/
  | verspaetet
  /-- Abs 2: strafbare Handlung oder Verletzung des höchstpersönlichen Lebensbereichs. -/
  | strafbarOderHoechstpersoenlich
  deriving DecidableEq, Repr

/-- Ergebnis zu § 9. -/
inductive Anspruch where
  /-- Anspruch auf unentgeltliche Veröffentlichung einer Gegendarstellung. -/
  | anspruch
  /-- Keine Tatsachenmitteilung in einem periodischen Medium (§ 9 Abs 1 und 2). -/
  | keineTatsachenmitteilung
  /-- Nur allgemein betroffen (§ 9 Abs 1). -/
  | nurAllgemeinBetroffen
  /-- Ausgeschlossen durch den genannten Grund (§ 11). -/
  | ausgeschlossen (grund : Ausschluss)
  /-- Das Modell entscheidet nicht: Das Fristende fällt auf den Karfreitag, und ob der Karfreitag noch als notifizierter Tag das Ende verschiebt, ist offen
      (`Grundlagen.Fristende`, Issue #832). -/
  | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Z 10 MedienG mit § 902 Abs 2 ABGB: Ende der Zweimonatsfrist. Die Frist beginnt mit
    Ablauf des Tages der Veröffentlichung (Tag der Veröffentlichung zählt nicht); sie endet an dem
    Tag im übernächsten Monat, der der Zahl nach dem Tag der Veröffentlichung entspricht, fehlt er,
    am letzten Tag dieses Monats. So rechnet OGH 13 Os 127/95 die Frist des § 8a Abs 2 MedienG
    (Anwendung auf Z 10, Annahme 1). Das ist das **rechnerische** Ende; die Verschiebung von einem Samstag, Sonntag, Feiertag oder Karfreitag
    macht `fristEndeVerschoben` (Annahme 2). -/
def fristEnde (veroeffentlicht : Datum) : Datum :=
  let m := veroeffentlicht.monat + 2
  let j := if m > 12 then veroeffentlicht.jahr + 1 else veroeffentlicht.jahr
  let mm := if m > 12 then m - 12 else m
  ⟨j, mm, min veroeffentlicht.tag (Datum.tageImMonat j mm)⟩

/-- Das Fristende liegt nie vor dem Tag der Veröffentlichung. -/
theorem fristEnde_nicht_vorher (d : Datum) :
    Datum.le d (fristEnde d) = true := by
  unfold fristEnde Datum.le
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  split
  · left; omega
  · right; exact ⟨rfl, Or.inl (by omega)⟩

/-- Beispiele zum Fristende: normaler Tag, Jahreswechsel, kurzer Monat, Schaltjahr. -/
theorem frist_ende_beispiele :
    fristEnde ⟨2026, 12, 4⟩ = ⟨2027, 2, 4⟩ ∧ fristEnde ⟨2026, 12, 31⟩ = ⟨2027, 2, 28⟩ ∧
    fristEnde ⟨2026, 10, 31⟩ = ⟨2026, 12, 31⟩ ∧ fristEnde ⟨2027, 12, 30⟩ = ⟨2028, 2, 29⟩ ∧
    fristEnde ⟨2026, 3, 31⟩ = ⟨2026, 5, 31⟩ := by
  decide

/-- Für Monate 1 bis 12 ist `fristEnde` die allgemeine Monatsrechnung mit Klemmregel
    (`Grundlagen.Datum.plusMonate`, § 902 Abs 2 ABGB) für zwei Monate; mit derselben Rechnung ist
    `ogh_13_os_127_95` nachgerechnet. -/
theorem fristEnde_eq_plusMonate (d : Datum) (h1 : 1 ≤ d.monat) (h2 : d.monat ≤ 12) :
    fristEnde d = Datum.plusMonate d 2 := by
  obtain ⟨j, m, t⟩ := d
  simp only at h1 h2
  simp only [fristEnde, Datum.plusMonate]
  by_cases h : m + 2 > 12
  · have e1 : (m - 1 + 2) / 12 = 1 := by omega
    have e2 : (m - 1 + 2) % 12 + 1 = m + 2 - 12 := by omega
    simp [h, e1, e2]
  · have e1 : (m - 1 + 2) / 12 = 0 := by omega
    have e2 : (m - 1 + 2) % 12 + 1 = m + 2 := by omega
    simp [h, e1, e2]

/-- OGH 13 Os 127/95 nachgerechnet (Sechsmonatsfrist des § 8a Abs 2 MedienG): Der Artikel erschien am
    31. August 1993, die Frist endete mit Ablauf des 28. Februar 1994 (der 31. fehlt im Februar), der
    am 1. März 1994 eingelangte Antrag war verspätet. Die Gegenlesart (Beginn am Folgetag, 1. September
    1993, Ende am Tag derselben Zahl) ergäbe den 1. März 1994, und der Antrag wäre rechtzeitig gewesen;
    so hat der OGH nicht gerechnet. -/
theorem ogh_13_os_127_95 :
    Datum.plusMonate ⟨1993, 8, 31⟩ 6 = ⟨1994, 2, 28⟩ ∧
    Datum.le ⟨1994, 3, 1⟩ (Datum.plusMonate ⟨1993, 8, 31⟩ 6) = false ∧
    Datum.plusMonate (Datum.folgetag ⟨1993, 8, 31⟩) 6 = ⟨1994, 3, 1⟩ := by
  decide

/-- Frist gewahrt in der Lesart **ohne Verschiebung** (so ließe sich das OLG Wien lesen, das den Sonntag beiläufig als letzten Tag nennt): Das Begehren ist spätestens am rechnerischen Fristende beim Medieninhaber eingelangt (OLG Wien 19 Bs 472/97, siehe Spannungen).
    Nicht die Voreinstellung (`rechtzeitig`). -/
def rechtzeitigOhneVerschiebung (veroeffentlicht eingelangt : Datum) : Bool :=
  Datum.le eingelangt (fristEnde veroeffentlicht)

/-- Das Fristende nach der Verschiebung der Regel `r` im Kalender `k` (`Grundlagen.Fristende`): ein Tag oder `Ende.offen`, wenn es vom Karfreitag abhängt und seine Notifikation offen ist. -/
def fristEndeVerschoben (r : Fristende.Regel) (k : Fristende.Fristkalender) (veroeffentlicht : Datum) : Fristende.Ende :=
  r.ende k (fristEnde veroeffentlicht).toTag

/-- Frist gewahrt nach der Regel `r` im Kalender `k`: `ja`, `nein`, oder `offen` (Karfreitag mit offener Notifikation). -/
def rechtzeitigMit (r : Fristende.Regel) (k : Fristende.Fristkalender) (veroeffentlicht eingelangt : Datum) : Wertung.Wertung :=
  (fristEndeVerschoben r k veroeffentlicht).rechtzeitig eingelangt.toTag

/-- Frist gewahrt nach der Voreinstellung des Zivilrechts (Annahme 2): Art 5 EuFrÜb mit den Feiertagen des § 7 Abs 2 ARG und offener Notifikation des Karfreitags
    (`Grundlagen.Fristende.Regel.zivilrecht`, `argKalender`). -/
def rechtzeitig (veroeffentlicht eingelangt : Datum) : Wertung.Wertung :=
  rechtzeitigMit Fristende.Regel.zivilrecht (Fristende.argKalender .offen) veroeffentlicht eingelangt

/-- Eine Handlung bis zum rechnerischen Fristende ist rechtzeitig, auch nach der Verschiebung (für alle Daten). -/
theorem rechtzeitig_bis_rechnerisches_ende (v e : Datum) (h : e.toTag ≤ (fristEnde v).toTag) : rechtzeitig v e = .ja := by
  unfold rechtzeitig rechtzeitigMit fristEndeVerschoben
  apply Fristende.rechtzeitig_ja_wenn_le_frueh
  exact Nat.le_trans h (Fristende.ende_frueh_nie_frueher _ _ _)

/-- Fristende bei fehlendem Tag, beidseitig an der Grenze (§ 11 Abs 1 Z 10 MedienG, § 902 Abs 2 ABGB):
    Veröffentlichung am 31. Dezember 2026, ein Begehren vom 28. Februar 2027 ist rechtzeitig, eines vom
    1. März 2027 rechtzeitig, weil das Ende vom Sonntag auf Montag rückt (Annahme 2, siehe `sonntag_annahme_entscheidet`), eines vom
    2. März 2027 verspätet. Die Gegenlesart (Beginn am 1. Jänner, Ende am Tag derselben Zahl) ergäbe den
    1. März 2027 als rechnerisches Ende; das Modell folgt ihr nicht (`ogh_13_os_127_95`). -/
theorem frist_monatsende_grenze :
    rechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = .ja ∧
    rechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = .ja ∧
    rechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 3, 2⟩ = .nein ∧
    Datum.plusMonate (Datum.folgetag ⟨2026, 12, 31⟩) 2 = ⟨2027, 3, 1⟩ := by
  decide

/-- Annahme 2 entscheidet das Beispiel (Spannung im Dateikopf): Nach einer Veröffentlichung am
    31. Dezember 2026 fällt das rechnerische Fristende auf einen Sonntag (`Grundlagen.Datum.wochentag` 6), der
    nächste Tag ist Montag, 1. März 2027 (Wochentag 0). In der Lesart ohne Verschiebung (nach dem OLG Wien) ist ein Begehren,
    das am 1. März einlangt, verspätet; mit der Verschiebung nach § 903 Satz 3 ABGB (`Regel.abgb903`) und nach Art 5
    (`Regel.art5`, Voreinstellung) liegt es innerhalb der Frist. -/
theorem sonntag_annahme_entscheidet :
    Datum.wochentag (fristEnde ⟨2026, 12, 31⟩) = 6 ∧
    Datum.folgetag (fristEnde ⟨2026, 12, 31⟩) = ⟨2027, 3, 1⟩ ∧
    Datum.wochentag ⟨2027, 3, 1⟩ = 0 ∧
    rechtzeitigOhneVerschiebung ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = true ∧
    rechtzeitigOhneVerschiebung ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = false ∧
    rechtzeitigMit .abgb903 (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = .ja ∧
    rechtzeitigMit .art5 (Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = .ja ∧
    Datum.le ⟨2027, 3, 1⟩ (Datum.folgetag (fristEnde ⟨2026, 12, 31⟩)) = true := by
  decide

/-- **Samstag und Karfreitag, Gegenbeispiele auf beiden Seiten:** Veröffentlichung am 6. Dezember 2026: Das rechnerische Ende ist Samstag, 6. Februar 2027. Ein Begehren am Montag,
    8. Februar 2027, ist nach Art 5 (Voreinstellung) rechtzeitig, nach dem bloßen Wortlaut des § 903 Satz 3 ABGB (`Regel.abgb903`: der Samstag ist Werktag) und nach der Rechnung des
    OLG Wien verspätet; am Dienstag, 9. Februar 2027, nach Art 5 verspätet. Veröffentlichung am 26. Jänner 2027: Das Ende ist der Karfreitag, 26. März 2027; ein Begehren am Montag, 29. März
    (Ostermontag) ist `offen`, am Mittwoch, 31. März verspätet; gilt die Notifikation (`.ja`), ist Dienstag, 30. März noch rechtzeitig, gilt sie nicht (`.nein`), schon Samstag, 27. März verspätet. -/
theorem samstag_karfreitag_beispiele :
    Datum.wochentag (fristEnde ⟨2026, 12, 6⟩) = 5 ∧
    rechtzeitig ⟨2026, 12, 6⟩ ⟨2027, 2, 8⟩ = .ja ∧
    rechtzeitig ⟨2026, 12, 6⟩ ⟨2027, 2, 9⟩ = .nein ∧
    rechtzeitigMit .abgb903 (Fristende.argKalender .offen) ⟨2026, 12, 6⟩ ⟨2027, 2, 8⟩ = .nein ∧
    rechtzeitigOhneVerschiebung ⟨2026, 12, 6⟩ ⟨2027, 2, 8⟩ = false ∧
    fristEnde ⟨2027, 1, 26⟩ = ⟨2027, 3, 26⟩ ∧
    rechtzeitig ⟨2027, 1, 26⟩ ⟨2027, 3, 26⟩ = .ja ∧
    rechtzeitig ⟨2027, 1, 26⟩ ⟨2027, 3, 29⟩ = .offen ∧
    rechtzeitig ⟨2027, 1, 26⟩ ⟨2027, 3, 31⟩ = .nein ∧
    rechtzeitigMit .art5 (Fristende.argKalender .ja) ⟨2027, 1, 26⟩ ⟨2027, 3, 30⟩ = .ja ∧
    rechtzeitigMit .art5 (Fristende.argKalender .nein) ⟨2027, 1, 26⟩ ⟨2027, 3, 27⟩ = .nein := by
  decide

/-- Prüfung des Anspruchs nach § 9 und § 11. `gruende` sind die vorliegenden Ausschlussgründe
    (Parameter; Z 10 wird aus den Daten berechnet, nach der Voreinstellung des Zivilrechts, `rechtzeitig`). -/
def pruefe (m : Mitteilung) (veroeffentlicht eingelangt : Datum) (gruende : List Ausschluss) :
    Anspruch :=
  if !(m.periodischesMedium && istTatsachenmitteilung m) then .keineTatsachenmitteilung
  else if !m.nichtBlossAllgemeinBetroffen then .nurAllgemeinBetroffen
  else
    match gruende.head? with
    | some g => .ausgeschlossen g
    | none =>
        match rechtzeitig veroeffentlicht eingelangt with
        | .ja => .anspruch
        | .nein => .ausgeschlossen .verspaetet
        | .offen => .offen

/-- Meinung (nicht prüfbar oder bloße Wertung) ergibt nie einen Anspruch. -/
theorem meinung_kein_anspruch (m : Mitteilung) (v e : Datum) (g : List Ausschluss)
    (h : istTatsachenmitteilung m = false) : pruefe m v e g = .keineTatsachenmitteilung := by
  simp [pruefe, h]

/-- Ist ein Ausschlussgrund aus § 11 gegeben, besteht nie ein Anspruch. -/
theorem ausschluss_nie_anspruch (m : Mitteilung) (v e : Datum) (a : Ausschluss) (rest : List Ausschluss) :
    pruefe m v e (a :: rest) ≠ .anspruch := by
  unfold pruefe
  split <;> simp
  split <;> simp

/-- Ein Anspruch besteht nur, wenn alle Voraussetzungen vorliegen: periodisches Medium,
    Tatsachenmitteilung, nicht bloß allgemeine Betroffenheit, kein Ausschlussgrund, rechtzeitig. -/
theorem anspruch_gdw (m : Mitteilung) (v e : Datum) (g : List Ausschluss) :
    pruefe m v e g = .anspruch ↔
      (m.periodischesMedium = true ∧ istTatsachenmitteilung m = true ∧
        m.nichtBlossAllgemeinBetroffen = true ∧ g = [] ∧ rechtzeitig v e = .ja) := by
  cases hp : m.periodischesMedium <;> cases ht : istTatsachenmitteilung m <;>
    cases hn : m.nichtBlossAllgemeinBetroffen <;> cases g <;> cases hr : rechtzeitig v e <;>
    simp [pruefe, hp, ht, hn, hr]

/-- Beispielmitteilung: Zeitung behauptet, ein Gastwirt habe sein Lokal ohne Konzession geführt (prüfbar,
    keine Meinung, nicht bloß allgemein betroffen). -/
def zeitungsbericht : Mitteilung :=
  { periodischesMedium := true, pruefbar := true, nichtBlossMeinung := true,
    nichtBlossAllgemeinBetroffen := true }

/-- Nicht-Leerheit: alle Ausgänge kommen vor. -/
example :
    pruefe zeitungsbericht ⟨2026, 12, 4⟩ ⟨2027, 2, 4⟩ [] = .anspruch ∧
    pruefe zeitungsbericht ⟨2026, 12, 4⟩ ⟨2027, 2, 5⟩ [] = .ausgeschlossen .verspaetet ∧
    -- Karfreitag als Fristende (Veröffentlichung 26. 1. 2027, Ende Freitag, 26. 3. 2027): bis dahin Anspruch, bis Dienstag, 30. 3. offen, dann verspätet
    pruefe zeitungsbericht ⟨2027, 1, 26⟩ ⟨2027, 3, 26⟩ [] = .anspruch ∧
    pruefe zeitungsbericht ⟨2027, 1, 26⟩ ⟨2027, 3, 29⟩ [] = .offen ∧
    pruefe zeitungsbericht ⟨2027, 1, 26⟩ ⟨2027, 3, 31⟩ [] = .ausgeschlossen .verspaetet ∧
    pruefe zeitungsbericht ⟨2026, 12, 4⟩ ⟨2026, 12, 10⟩ [.unwahr] = .ausgeschlossen .unwahr ∧
    pruefe { zeitungsbericht with nichtBlossMeinung := false } ⟨2026, 12, 4⟩ ⟨2026, 12, 10⟩ []
      = .keineTatsachenmitteilung ∧
    pruefe { zeitungsbericht with nichtBlossAllgemeinBetroffen := false } ⟨2026, 12, 4⟩ ⟨2026, 12, 10⟩ []
      = .nurAllgemeinBetroffen := by
  decide

/-- Gründe für die Nachträgliche Mitteilung nach § 10 Abs 1: Ausgang des Verfahrens. -/
inductive Ausgang where
  /-- Z 1: Staatsanwaltschaft hat von der Verfolgung abgesehen und das Ermittlungsverfahren
      eingestellt. -/
  | einstellungStaatsanwaltschaft
  /-- Z 2: Staatsanwaltschaft ist von der Verfolgung zurückgetreten. -/
  | ruecktrittStaatsanwaltschaft
  /-- Z 3: Gericht hat das Strafverfahren eingestellt. -/
  | einstellungGericht
  /-- Z 4: Angeklagter freigesprochen. -/
  | freispruch
  /-- Anderer Ausgang (zum Beispiel Verurteilung, Diversion, noch laufend). -/
  | anderer
  deriving DecidableEq, Repr

/-- § 10 Abs 1 MedienG: Anspruch auf nachträgliche Mitteilung, wenn über die Person berichtet wurde, sie
    sei verdächtig oder es werde gegen sie ein Strafverfahren geführt, und das Verfahren auf eine der
    vier Arten geendet hat. Eine Frist von zwei Monaten ab Kenntnis (§ 11 Abs 1 Z 10) bleibt außer
    Betracht. -/
def nachtraeglicheMitteilung (berichtetVerdachtOderVerfahren : Bool) (a : Ausgang) : Bool :=
  berichtetVerdachtOderVerfahren && a != .anderer

/-- Nicht-Leerheit: Freispruch ja, anderer Ausgang oder fehlender Bericht nein. -/
example :
    nachtraeglicheMitteilung true .freispruch = true ∧
    nachtraeglicheMitteilung true .einstellungStaatsanwaltschaft = true ∧
    nachtraeglicheMitteilung true .anderer = false ∧
    nachtraeglicheMitteilung false .freispruch = false := by
  decide

/-- Wie oft das Medium erscheint (für § 13 Abs 1). -/
inductive Erscheinen where
  /-- Täglich, mindestens fünfmal in der Woche, oder ständig abrufbar (Website). -/
  | taeglichOderStaendig
  /-- Monatlich oder in längeren Zeitabschnitten. -/
  | monatlichOderLaenger
  /-- Alle anderen Fälle (zum Beispiel wöchentlich). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Zeitpunkt der Veröffentlichung nach § 13 Abs 1. -/
inductive Termin where
  /-- Spätestens am fünften Werktag (Z 1). -/
  | spaetestensFuenfterWerktag
  /-- In der ersten Nummer oder Programmausstrahlung (Z 2). -/
  | ersteNummer
  /-- Spätestens in der zweiten Nummer nach dem Tag des Einlangens (Z 3). -/
  | zweiteNummer
  deriving DecidableEq, Repr

/-- § 13 Abs 1 Z 1 bis 3 MedienG. `tageVorErscheinen` sind die Tage zwischen Einlangen und dem
    Erscheinen der nächsten Nummer. -/
def termin (e : Erscheinen) (tageVorErscheinen : Nat) : Termin :=
  match e with
  | .taeglichOderStaendig => .spaetestensFuenfterWerktag
  | .monatlichOderLaenger => if 14 ≤ tageVorErscheinen then .ersteNummer else .zweiteNummer
  | .sonstige => .zweiteNummer

/-- Beispiele zu § 13 Abs 1: eine Website, ein Monatsmagazin mit 14 Tagen Vorlauf, mit 13 Tagen
    Vorlauf und eine Wochenzeitung. -/
theorem termin_beispiele :
    termin .taeglichOderStaendig 0 = .spaetestensFuenfterWerktag ∧
    termin .monatlichOderLaenger 14 = .ersteNummer ∧
    termin .monatlichOderLaenger 13 = .zweiteNummer ∧
    termin .sonstige 30 = .zweiteNummer := by
  decide

/-- Ein früheres Einlangen macht den Termin nie später: Bei Monatsmedien rückt die Veröffentlichung
    von der zweiten in die erste Nummer, sobald das Begehren 14 Tage vor dem Erscheinen eingelangt ist. -/
theorem termin_mit_vorlauf_nie_spaeter (t1 t2 : Nat) (h : t1 ≤ t2) :
    termin .monatlichOderLaenger t1 = .ersteNummer →
      termin .monatlichOderLaenger t2 = .ersteNummer := by
  simp only [termin]
  by_cases h1 : 14 ≤ t1 <;> by_cases h2 : 14 ≤ t2 <;> simp [h1, h2] <;> omega

end AustrianLawLean.MedienG.Gegendarstellung
