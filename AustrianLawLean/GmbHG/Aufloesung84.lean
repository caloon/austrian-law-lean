import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Errichtung1
import AustrianLawLean.GmbHG.Generalversammlung34
import AustrianLawLean.GmbHG.Vertragsaenderung49
import AustrianLawLean.GmbHG.Kapitalherabsetzung54
import AustrianLawLean.UGB.OGAufloesung
import AustrianLawLean.UmgrStG.Gesellschaftsrecht
import AustrianLawLean.GmbHG.Verschmelzung96

/-!
# Auflösung der GmbH, Auflösung durch die Verwaltungsbehörde, Anmeldung und Eintragung (§§ 84, 86, 88 GmbHG)

Das Modul erfasst die Gründe, aus denen die GmbH aufgelöst wird (§ 84 Abs 1 Z 1 bis 6: Ablauf der Zeit, Beschluss der Gesellschafter mit notarieller Beurkundung, Beschluss auf Fusion, Konkurseröffnung und rechtskräftige Nichteröffnung oder Aufhebung des Insolvenzverfahrens mangels kostendeckenden Vermögens, Verfügung der Verwaltungsbehörde, Beschluss des Handelsgerichts) und die weiteren Gründe des Gesellschaftsvertrags (Abs 2); die Auflösung durch die Verwaltungsbehörde mit ihren zwei Gründen (§ 86 Abs 1), der Zuständigkeit (Abs 2) und der Berufungsfrist von zwei Wochen (Abs 3); die Anmeldung durch die Geschäftsführer, die Mitteilung der Behörde, die Eintragung von Amts wegen und das Verfahren bei säumigen Geschäftsführern (§ 88). Die Mehrheit für den Auflösungsbeschluss rechnet über `GmbHG.Generalversammlung34` (§ 39 Abs 1) und `GmbHG.Vertragsaenderung49` (§ 49 Abs 2, § 50 Abs 1), der Fusionsbeschluss über `UmgrStG.Gesellschaftsrecht` (§ 98), die Insolvenzereignisse über `UGB.OGAufloesung` (§ 131 UGB), die Grenzen des Wirkungskreises über `GmbHG.Errichtung1` (§ 1 Abs 2), die Fristen über `Kapitalherabsetzung54.rahmenOffen54` und `Grundlagen.Fristende`. Die Liquidation (§§ 89 bis 95) steht in `GmbHG.Liquidation89`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 84 (`NOR40119918`), § 86 (`NOR12023084`), § 88 (`NOR12023086`).

Zitate:
* **§ 84 GmbHG:**
  * § 84 Abs 1 Satz 1: „Die Gesellschaft mit beschränkter Haftung wird aufgelöst:“
  * § 84 Abs 1 Z 1: „durch Ablauf der im Gesellschaftsvertrage bestimmten Zeit;“
  * § 84 Abs 1 Z 2: „durch Beschluß der Gesellschafter, welcher der notariellen Beurkundung bedarf;“
  * § 84 Abs 1 Z 3: „durch Beschluß auf Fusion mit einer Aktiengesellschaft oder einer anderen Gesellschaft mit beschränkter Haftung (§ 96);“
  * § 84 Abs 1 Z 4: „durch die Eröffnung des Konkursverfahrens oder mit der Rechtskraft eines Beschlusses, durch den das Insolvenzverfahren mangels kostendeckenden Vermögens nicht eröffnet oder aufgehoben wird;“
  * § 84 Abs 1 Z 5: „durch Verfügung der Verwaltungsbehörde;“
  * § 84 Abs 1 Z 6: „durch Beschluß des Handelsgerichtes.“
  * § 84 Abs 2: „Im Gesellschaftsvertrage können weitere Auflösungsgründe festgesetzt sein.“
* **§ 86 GmbHG:**
  * § 86 Abs 1 Satz 1: „Die Auflösung einer Gesellschaft mit beschränkter Haftung kann von der Verwaltungsbehörde verfügt werden:“
  * § 86 Abs 1 Z 1: „wenn die Gesellschaft die durch die Bestimmungen dieses Gesetzes (§ 1 Abs. 2) gezogenen Grenzen ihres Wirkungskreises überschreitet;“
  * § 86 Abs 1 Z 2: „wenn die Geschäftsführer im Betrieb des gesellschaftlichen Unternehmens sich einer gerichtlich strafbaren Handlung schuldig machen und nach der Art der begangenen strafbaren Handlung im Zusammenhalt mit dem Charakter des gesellschaftlichen Unternehmens von dem weiteren Betrieb desselben Mißbrauch zu besorgen wäre.“
  * § 86 Abs 2 Satz 1: „Die Auflösung zu verfügen ist berufen:“
  * § 86 Abs 2 Z 1: „wenn es sich um den Betrieb von Versicherungsgeschäften handelt, der Bundesminister für Finanzen;“
  * § 86 Abs 2 Z 2: „bei anderen Gesellschaften der für den Sitz der Gesellschaft zuständige Landeshauptmann.“
  * § 86 Abs 3: „Gegen die Entscheidung des Landeshauptmannes kann binnen zwei Wochen die Berufung an den Bundesminister für Inneres ergriffen werden.“
  * § 86 Abs 4 Satz 1: „§ 6 Abs. 3 des Kreditwesengesetzes, BGBl. Nr. 63/1979 … , bleibt unberührt.“
  * § 86 Abs 4 Satz 2: „(_____________________ Anm. 1: Gemäß § 105 Abs. 2 Bankwesengesetz, BGBl. Nr. 532/1993, treten bei Verweisungen auf Bestimmungen des Kreditwesengesetzes an deren Stelle die entsprechenden Bestimmungen des Bankwesengesetzes.)“
* **§ 88 GmbHG:**
  * § 88 Abs 1 Satz 1: „Die Auflösung der Gesellschaft durch Zeitablauf oder Beschluß der Gesellschafter muß durch die Geschäftsführer sofort zum Firmenbuch angemeldet werden.“
  * § 88 Abs 1 Satz 2: „Die von der Verwaltungsbehörde rechtskräftig verfügte Auflösung ist dem Handelsgerichte von Amts wegen mitzuteilen.“
  * § 88 Abs 2: „Das Gericht hat die Auflösung in allen Fällen, und zwar wenn sie durch gerichtliches Erkenntnis rechtskräftig ausgesprochen, oder wenn sie durch Konkurseröffnung erfolgt ist, von Amts wegen ungesäumt unter Ersichtlichmachung der Art der Auflösung in das Firmenbuch einzutragen.“
  * § 88 Abs 3 Satz 1: „Kommen die Geschäftsführer einer an sie ergangenen Aufforderung des Gerichtes zur Erstattung der ihnen obliegenden Anmeldung der Auflösung nicht nach, so ist die Aufforderung unter Bestimmung einer Frist mit dem Beisatze zu wiederholen, daß nach Ablauf der Frist die Auflösung unter gleichzeitiger Ernennung der Liquidatoren durch das Gericht von Amts wegen eingetragen würde.“
  * § 88 Abs 3 Satz 2: „Vor Eintragung der Auflösung und Ernennung der Liquidatoren hat das Gericht die Geschäftsführer und nach Ermessen auch einen oder mehrere der mit der Geschäftsführung nicht betrauten Gesellschafter zu vernehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 84 (47 Treffer), § 86 (0 Treffer), § 88 (2 Treffer). Zu § 84 sind nur die ersten zehn Treffer gelesen, die übrigen 37 nicht. 0 Treffer zu § 86 heißt nur, dass unter der Norm „GmbHG §86“ nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 84, OGH **RS0114677** (`ECLI:AT:OGH0002:2001:RS0114677`, 3Ob57/00d; 6Ob170/24d; 2025-06-04): »Für eine analoge Anwendung des § 133 HGB beziehungsweise für eine Rechtsanalogie durch Einordnung der GmbH in die jederzeit aus wichtigen Gründen lösbaren Dauerschuldverhältnisse besteht mangels Vorliegens einer Gesetzeslücke keine Möglichkeit.« Einordnung: Über den Wortlaut hinaus (der Text schweigt zur Auflösung aus wichtigem Grund ohne Vertragsbestimmung); `sonstigerGrund84` mit `Sicht84.rechtsprechung`, siehe Spannungen.
* § 84, OLG Wien **RW0001042** (Gericht zweiter Instanz; `ECLI:AT:OLG0009:2023:RW0001042`, 6R244/23f; 2023-10-24): »Für die Eintragung der Fortsetzung einer durch Insolvenzeröffnung aufgelösten Kapitalgesellschaft ist bei Aufhebung nach Bestätigung eines Sanierungsplans ein Nachweis, dass kein Insolvenzgrund mehr vorliegt oder die Gesellschaft über hinreichendes Vermögen verfügt, nicht erforderlich. Ob die widerlegbare Vermutung nach § 40 Abs 1 zweiter Fall FBG zum Tragen käme, kann dahinstehen.« Einordnung: Fortsetzung der aufgelösten Gesellschaft; nicht modelliert.
* § 84, OGH **RS0133941** (`ECLI:AT:OGH0002:2022:RS0133941`, 8Ob9/22i; 2022-02-22): »Als „Eröffnung des Konkursverfahrens" iSd § 84 Abs 1 Z 4 GmbHG ist auch die Änderung der Bezeichnung von „Sanierungsverfahren“ auf „Konkursverfahren“ anzusehen.« Einordnung: Über den Wortlaut hinaus; `insolvenz84` mit `Sicht84.rechtsprechung`, siehe Spannungen.
* § 84, OGH **RS0059934** (`ECLI:AT:OGH0002:1933:RS0059934`, 1Ob1172/32; 5Ob161/69; 1Ob2014/96z; 6Ob131/98b; 8Ob277/00v; 6Ob152/02z; 8Ob197/02g; 6Ob87/04v; 6Ob187/04z; 6Ob11/05v; 6Ob216/05s; 6Ob261/09i; 6Ob62/21t; 2021-04-15): »Noch nach Auflösung durch Konkurs kann eine GmbH fortgesetzt werden.« Einordnung: Fortsetzung; nicht modelliert.
* § 84, OGH **RS0059745** (`ECLI:AT:OGH0002:1974:RS0059745`, 4Ob596/73; 6Ob657/95; 4Ob216/01w; 1Ob135/06v; 6Ob80/11z; 6Ob62/21t; 2021-04-15): »Da eine Kündigung nicht die Auflösung der Gesellschaft bewirken muß, kann zB ein Aufgriffsrecht der verbleibenden Gesellschafter vorgesehen sein« Einordnung: Eine vertragliche Kündigung löst nur auf, wenn der Vertrag sie als Auflösungsgrund festsetzt (§ 84 Abs 2, `Sonstig84.vertraglicherGrund` als Eingabe); der Ausschluss eines Gesellschafters (zweiter Teil des Rechtssatzes) ist nicht modelliert.
* § 84, OGH **RS0118023** (`ECLI:AT:OGH0002:2003:RS0118023`, 2Ob189/01k; 6Ob142/05h; 6Ob35/16i; 6Ob96/20s; 2020-11-25): »Sieht der Gesellschaftsvertrag einer GmbH ein vertragliches Kündigungsrecht mit einem Aufgriffsrecht des Anteils des gekündigten Gesellschafters durch den kündigenden Gesellschafter vor und enthält der Gesellschaftsvertrag keine Regelung über die Ermittlung der Abfindung, dann ist gemäß § 306 ABGB der objektive Verkehrswert (Ertragswert) heranzuziehen.« Einordnung: Abfindung beim Aufgriffsrecht; nicht modelliert.
* § 84, OGH **RS0121812** (`ECLI:AT:OGH0002:2007:RS0121812`, 6Ob142/05h; 6Ob35/16i; 6Ob64/20k; 2020-09-16): »Im Grundsatz können die zum Recht der Personengesellschaften entwickelten Schranken der Zulässigkeit von Abfindungsbeschränkungen in Gesellschaftsverträgen auf gesellschaftsvertragliche Beschränkungen des Entgeltanspruchs des ausscheidenden Gesellschafters im Fall der Ausübung eines statutarischen Aufgriffsrechts oder in im Gesellschaftsvertrag vorgesehenen Fällen des Ausscheidens eines Gesellschafters bei einer Gesellschaft mbH übernommen werden.« Einordnung: Abfindung; nicht modelliert.
* § 84, OGH **RS0059984** (`ECLI:AT:OGH0002:1961:RS0059984`, 5Ob64/61; 6Ob19/84; 2Ob611/84; 2Ob610/86; 3Ob40/98y; 6Ob330/98t; 1Ob120/00d; 6Ob19/01i; 9Ob97/04m; 2Ob166/08p; 1Ob254/09y; 6Ob118/20a; 2020-09-15): »Sowohl für den italienischen wie für den deutschen und auch für den österreichischen Rechtsbereich gilt der Grundsatz, dass trotz der Löschung der GmbH im Handelsregister die Gesellschaft solange fortbesteht, als noch ein Gesellschaftsvermögen vorhanden ist. Die Eintragung der Löschung der Gesellschaftsfirma hat nur deklarative Bedeutung.« Einordnung: Betrifft die Löschung nach der Liquidation; gerechnet in `GmbHG.Liquidation89` (§ 93).
* § 84, OGH **RS0118043** (`ECLI:AT:OGH0002:2003:RS0118043`, 11Os76/03; 3Ob51/20a; 2020-05-07): »Trotz Auflösung der GmbH mit Konkurseröffnung (§ 84 Abs 1 Z 4 GmbHG) und dadurch bedingtem Verlust der rechtlichen Verfügungsbefugnis des Geschäftsführers über das Gesellschaftsvermögen, welche auf den Masseverwalter übergeht, behält der Geschäftsführer im Übrigen seine Organstellung« Einordnung: Bestätigt, dass die Konkurseröffnung auflöst (`insolvenz84`); die strafrechtliche Haftung ist nicht modelliert.
* § 84, OGH **RS0059995** (`ECLI:AT:OGH0002:1994:RS0059995`, 1Ob567/94; 8Ob139/98v; 6Ob25/01x; 6Ob152/02z; 6Ob145/02w; 6Ob64/04m; 6Ob154/05y; 6Ob246/07f; 9ObA89/15a; 3Ob51/20a; 2020-05-07): »Die Organisation der durch die Konkurseröffnung gemäß § 84 Z 4 GmbHG aufgelösten GmbH bleibt auch im Konkurs gewahrt; die Organe nehmen weiterhin ihre Funktionen wahr, soweit diese nicht vom Masseverwalter verdrängt werden oder deren Ausübung dem Zweck des Konkurses zuwiderliefe.« Einordnung: Organe im Konkurs; nicht modelliert.
* § 88, OGH **RS0059704** (`ECLI:AT:OGH0002:1991:RS0059704`, 4Ob524/91; 1991-11-19): »Die gemäß § 88 Abs 1 GmbHG erforderliche Eintragung eines mit der durch eine Satzungsänderung festgelegten Mehrheit gefaßten Auflösungsbeschlusses setzt voraus, daß die vorangegangenen, die Beschlußmehrheit betreffende Satzungsänderung bereits ins Firmenbuch eingetragen wurde« Einordnung: Verknüpft § 84 Abs 1 Z 2 und § 88 mit § 49 Abs 2; gerechnet in `vertraglicheMehrheit84` über `Vertragsaenderung49.wirkung49` (`aenderung84_erst_nach_eintragung`). Der Satz ›Eine bloß im Innenverhältnis wirksame Auflösung ist somit nicht denkbar‹ des Rechtssatzes ist im Modell nicht eigens abgebildet.
* § 88, OGH **RS0059349** (`ECLI:AT:OGH0002:1960:RS0059349`, 3Ob6/60; 1960-01-20): »Die Eintragung der Auflösung und der Bestellung eines Liquidators im Handelsregister bedeutet noch nicht das Erlöschen der Gesellschaft.« Einordnung: Bestätigt, dass auf die Auflösung die Liquidation folgt (`GmbHG.Liquidation89`); Quelle, kein eigener Satz.

## Spannungen

### Auch die Abänderung des Sanierungsverfahrens in ein Konkursverfahren löst die GmbH auf
**Art:** Ergänzung

**Wortlaut:** § 84 Abs 1 Z 4 GmbHG: „durch die Eröffnung des Konkursverfahrens oder mit der Rechtskraft eines Beschlusses, durch den das Insolvenzverfahren mangels kostendeckenden Vermögens nicht eröffnet oder aufgehoben wird;“ (`NOR40119918`)

**Rechtsprechung:** OGH RS0133941, 8Ob9/22i, 2022-02-22: »Als „Eröffnung des Konkursverfahrens" iSd § 84 Abs 1 Z 4 GmbHG ist auch die Änderung der Bezeichnung von „Sanierungsverfahren“ auf „Konkursverfahren“ anzusehen.«

**Modell:** `insolvenz84` rechnet beide Sichten: nach dem Wortlaut ist die Abänderung `offen` (Z 4 nennt die Eröffnung, nicht die Abänderung; § 131 Z 3 UGB nennt die Abänderung ausdrücklich), nach der Rechtsprechung `besteht`. `insolvenz84_wortlaut_und_rechtsprechung` zeigt den Unterschied.

### Keine Auflösung aus wichtigem Grund ohne Bestimmung im Gesellschaftsvertrag
**Art:** Ergänzung

**Wortlaut:** § 84 Abs 2 GmbHG: „Im Gesellschaftsvertrage können weitere Auflösungsgründe festgesetzt sein.“ (`NOR40119918`)

**Rechtsprechung:** OGH RS0114677, 3Ob57/00d, 2001: »Für eine analoge Anwendung des § 133 HGB beziehungsweise für eine Rechtsanalogie durch Einordnung der GmbH in die jederzeit aus wichtigen Gründen lösbaren Dauerschuldverhältnisse besteht mangels Vorliegens einer Gesetzeslücke keine Möglichkeit.«

**Modell:** `sonstigerGrund84` gibt für den wichtigen Grund ohne Vertragsbestimmung nach dem Wortlaut ‚nicht geregelt‘ (§ 84 schweigt), nach der Rechtsprechung `ausgeschlossen`. Das ist eine Folgerung: Der Rechtssatz verneint die Analogie zu § 133 HGB, eine Auflösung aus wichtigem Grund ohne Vertragsbestimmung ausdrücklich auszuschließen sagt er nicht. `wichtiger_grund84_und_133` zeigt den Unterschied zur offenen Gesellschaft, bei der § 133 UGB die gerichtliche Auflösung trägt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Mehrheit für den Auflösungsbeschluss (§ 84 Abs 1 Z 2):** Der Text nennt die notarielle Beurkundung, keine Mehrheit. Nach § 39 Abs 1 genügt die einfache Mehrheit, soweit der Vertrag nichts anderes bestimmt; ob der Beschluss wie eine Abänderung des Vertrags drei Viertel der abgegebenen Stimmen braucht (§ 50 Abs 1), sagt § 84 nicht. `beschluss84` rechnet beide Lesarten (`Lesart84`) und gibt `offen`, wo sie auseinandergehen (`beschluss84_lesarten`).
* **Ende der bestimmten Zeit (§ 84 Abs 1 Z 1):** Die Auflösung durch Zeitablauf ist keine Handlung; ob ein Ende an einem Samstag, Sonntag oder Feiertag verschoben wird, sagt der Text nicht: zwischen keiner Verschiebung und Art 5 EuFrÜb (`zeitEnde84`).
* **Wann die Verfügung oder der Beschluss auflöst (§ 84 Abs 1 Z 5 und 6):** Z 5 und 6 nennen die Rechtskraft nicht, § 88 Abs 1 Satz 2 und Abs 2 sprechen von der rechtskräftig verfügten oder ausgesprochenen Auflösung. Vor der Rechtskraft gibt `hoheitlich84` `offen`.
* **Wer bei anderen Gründen einträgt (§ 88 Abs 2):** ‚in allen Fällen‘ ist einzutragen, ‚von Amts wegen‘ nennt der Text für das gerichtliche Erkenntnis und die Konkurseröffnung. Ob die rechtskräftige Nichteröffnung oder Aufhebung mangels Vermögens ein gerichtliches Erkenntnis ist, das die Auflösung ausspricht, und wer bei der Fusion und bei vertraglichen Gründen anmeldet, sagt § 88 nicht (`eintragungsweg88`: `none`).
* **Berufung an den Bundesminister für Inneres (§ 86 Abs 3):** Der Text der geltenden Fassung nennt diesen Rechtszug. Ob er neben der Verwaltungsgerichtsbarkeit noch besteht, ist hier nicht geprüft. Die zwei Wochen beginnen nach der Annahme des Modells mit der Zustellung der Entscheidung; welche Regel ein Ende an einem freien Tag verschiebt, ist Eingabe (`berufungsfristEnde86`).
* **Frist der wiederholten Aufforderung (§ 88 Abs 3):** Ihre Länge bestimmt das Gericht (Eingabe in Tagen). Ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht: zwischen § 903 Satz 3 ABGB und Art 5 EuFrÜb (`nachfristEnde88`).

## Befunde

Das Modul `Aufloesung84` bildet §§ 84, 86 und 88 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Abgleich mit `UGB.OGAufloesung` (`insolvenz84_und_131`, `insolvenz84_wortlaut_und_rechtsprechung`):** Für alle Insolvenzereignisse außer der noch nicht rechtskräftigen Konkurseröffnung löst die GmbH nach der Rechtsprechung genau dann auf, wenn die offene Gesellschaft nach § 131 Z 3 UGB aufgelöst wird. Abweichung: § 84 Abs 1 Z 4 knüpft an die Eröffnung des Konkursverfahrens, § 131 Z 3 UGB an die rechtskräftige Eröffnung.
* **Abgleich mit `UGB.OGAufloesung` bei der gerichtlichen Auflösung (`wichtiger_grund84_und_133`):** Bei der offenen Gesellschaft löst die gerichtliche Entscheidung nach § 133 UGB auf; bei der GmbH ist die Auflösung aus wichtigem Grund ohne Vertragsbestimmung nach RS0114677 `ausgeschlossen`.
* **Abgleich mit `GmbHG.Generalversammlung34` und `GmbHG.Vertragsaenderung49` (`beschluss84_lesarten`, `beschluss84_dreiviertel_wie_50`, `aenderung84_erst_nach_eintragung`):** In der Lesart des § 50 erreicht der Auflösungsbeschluss ohne Vertragsbestimmung die Mehrheit für alle Stimmenzahlen genau wie eine Abänderung des Vertrags (`Vertragsaenderung49.mehrheitErreicht50`). Eine durch Satzungsänderung festgelegte Mehrheit zählt erst ab dem Tag ihrer Eintragung (§ 49 Abs 2, RS0059704); `GmbHG.Generalversammlung34` führt RS0059704 als nicht modelliert.
* **Abgleich mit `GmbHG.Verschmelzung96` und `UmgrStG.Gesellschaftsrecht` (`fusion84_beispiele`, `fusion84_null_und_98`):** Der Beschluss auf Fusion löst auf, wenn er die drei Viertel des § 98 (`Verschmelzung96.mehrheit98`) erreicht und notariell beurkundet ist. Ohne jede Stimme kommt kein Beschluss zustande: `fusion84` ‚nicht geregelt‘, `UmgrStG.Gesellschaftsrecht.beschlussGmbH` gesetzliche Mehrheit verfehlt (dort seit f6bf60c7 berichtigt).
* **Abgleich mit `GmbHG.Errichtung1` (`grenzen86_wie_1`):** Steht fest, dass die Gesellschaft Versicherungsgeschäfte betreibt oder als politischer Verein tätig ist, schließt § 1 Abs 2 die Errichtung aus, und die Behörde ist für alle übrigen Wertungen zur Verfügung der Auflösung berufen (§ 86 Abs 1 Z 1).
* **Fristen (`zeitablauf84_grenze`, `zeitablauf84_feiertag`, `berufung86_feiertag`, `amtswegig88_feiertag`):** Vertragszeit bis Montag, 7. 12. 2026: am 7. 12. nicht aufgelöst, am 8. 12. aufgelöst. Zeit bis zum Feiertag 8. 12. 2026: am 9. 12. `offen`, am 10. 12. aufgelöst. Berufung gegen eine am 24. 11. 2026 zugestellte Entscheidung des Landeshauptmanns: nach § 33 AVG bis 9. 12. (der 8. 12. ist Feiertag).

**Annahmen:**

* Kodierung: Rechtsfolge, Pflicht oder Befugnis = `besteht`, ausdrücklich ausgeschlossen (‚bedarf‘ ohne Beurkundung, Fristversäumnis) = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘, offene Wertung oder Lesart = `offen`.
* Tage als `KalenderTag`. Eine Vertragszeit ‚auf n Jahre ab‘ einem Tag endet am Tag vor dem Jahrestag (`Datum.plusJahre`, Klemmregel am Monatsende); aufgelöst ist die Gesellschaft ab dem Tag nach dem Ende. Die zwei Wochen des § 86 Abs 3 enden am Tag mit derselben Benennung zwei Wochen nach der Zustellung.
* ‚binnen zwei Wochen‘ ist eine Fallfrist: eine verspätete Berufung ist `ausgeschlossen`.
* Die Vernehmung nach § 88 Abs 3 Satz 2 ist eine Pflicht des Gerichts ohne genannte Rechtsfolge; sie ist keine Bedingung der amtswegigen Eintragung (`amtswegig88`).

## Mutationstest

Voller Lauf (`tools/mutiere.py`, `-j 2`): 91 Mutanten, 65 gültig, 59 getötet, 6 überlebt, 26 ungültig. Behandlung der Überlebenden:

* `amtswegig88`, `<` gegen `≤` am Tag der Wiederholung: getötet durch einen neuen Teilsatz in `amtswegig88_feiertag` (am Tag der Wiederholung `some …`).
* `vertraglicheMehrheit84`, `true` gegen `false` im Argument von `Vertragsaenderung49.wirkung49`: gleichwertig, weil `wirkung49` das Argument der Beurkundung bei `.formelleAenderung` nicht liest.
* `insolvenzBeide84`, Konstruktor- und Argumenttausch: Die Definition ist gestrichen. Sie war gleich `insolvenz84 .wortlaut`, weil die Sichten nur dort auseinandergehen, wo der Wortlaut `offen` gibt. Der Satz `insolvenz84_wortlaut_und_rechtsprechung` rechnet jetzt direkt mit `insolvenz84`.
* `verfuegungsgrund86`: Tausch der Glieder von `Wertung.oder`. `verfuegung86`: Tausch der zwei Wertungen in `Wertung.und`. Beides ist gleichwertig, weil Kleenes ‚oder‘ und ‚und‘ kommutativ sind.

Nachlauf mit `-j 1 --def amtswegig88`: 13 Mutanten, 9 gültig, 9 getötet, 0 überlebt, 4 ungültig. Handmutanten (Kopien unter `~/scratch/gmbhg/tmp-Aufloesung84/hand_*.lean`), alle getötet:

* `zeitEnde84`: Rahmen ohne Art 5.
* `hoheitlich84`: ergangen gibt `besteht`.
* `sonstigerGrund84`: die Sicht der Rechtsprechung gibt ‚nicht geregelt‘.
* `anmeldepflicht88`: ohne den Beschluss.


Nachlauf nach dem Review mit `-j 1 --def fusion84 amtswegig88`: 18 Mutanten, 12 gültig, 12 getötet, 0 überlebt, 6 ungültig.
## Nicht modelliert

Nicht abgebildet sind die Fortsetzung der aufgelösten Gesellschaft (RS0059934, RW0001042), der Ausschluss eines Gesellschafters und die Abfindung (RS0059745, RS0118023, RS0121812), die Organe im Konkurs (RS0059995, RS0118043) und die Voraussetzungen der Verfügung nach anderen Gesetzen.

* @nicht-modelliert p86/abs4/satz1: ‚bleibt unberührt‘ ordnet im GmbHG keine eigene Rechtsfolge an, sondern lässt § 6 Abs 3 KWG (heute die entsprechende Bestimmung des BWG) gelten; das Verweisziel ist im Projekt nicht modelliert, und welche Bestimmung des BWG entspricht, ist nicht geprüft.
* @nicht-modelliert p86/abs4/satz2: Anmerkung des RIS zur Fußnote (Verweis des § 105 Abs 2 BWG); keine eigene Regel des GmbHG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 84, 86, 88 GmbHG, OGH RS0133941, RS0114677, RS0059704 | `insolvenz84_wortlaut_und_rechtsprechung`, `insolvenz84_und_131`, `beschluss84_dreiviertel_wie_50`, `aenderung84_erst_nach_eintragung`, `grenzen86_wie_1`, `zeitablauf84_feiertag`

namespace AustrianLawLean.GmbHG.Aufloesung84

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.GmbHG.Gesellschafter (Mehrheit)

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht84 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Der Grund, aus dem die Gesellschaft aufgelöst ist (für § 88 und §§ 89 bis 95). -/
inductive Grund84 where
  /-- Z 1: Ablauf der im Vertrag bestimmten Zeit. -/
  | zeitablauf
  /-- Z 2: Beschluss der Gesellschafter. -/
  | beschluss
  /-- Z 3: Beschluss auf Fusion. -/
  | fusion
  /-- Z 4: Eröffnung des Konkursverfahrens. -/
  | konkurseroeffnung
  /-- Z 4: rechtskräftige Nichteröffnung oder Aufhebung des Insolvenzverfahrens mangels kostendeckenden Vermögens. -/
  | mangelsVermoegens
  /-- Z 5: Verfügung der Verwaltungsbehörde. -/
  | verwaltungsbehoerde
  /-- Z 6: Beschluss des Handelsgerichts. -/
  | handelsgericht
  /-- Abs 2: ein im Gesellschaftsvertrag festgesetzter Grund. -/
  | vertraglich
  deriving DecidableEq, Repr

/-! ## Ablauf der Zeit (§ 84 Abs 1 Z 1) -/

/-- Die im Gesellschaftsvertrag bestimmte Zeit. -/
inductive Zeit84 where
  /-- Der Vertrag bestimmt keine Zeit. -/
  | keine
  /-- Bis zu einem bestimmten Tag (einschließlich). -/
  | bisTag (letzterTag : KalenderTag)
  /-- Auf `jahre` Jahre ab dem Tag `beginn`. -/
  | jahreAb (beginn : KalenderTag) (jahre : Nat)
  deriving DecidableEq

/-- **§ 84 Abs 1 Z 1 (letzter Tag der Zeit):** Bei ‚bis‘ der genannte Tag; bei `jahre` Jahren ab einem Tag der Tag vor dem Jahrestag (`Datum.plusJahre`). Keine Zeit oder null Jahre: `none`.
    * @key p84/abs1/z1 -/
def letzterTag84 : Zeit84 → Option Datum
  | .keine => none
  | .bisTag t => some t.val
  | .jahreAb _ 0 => none
  | .jahreAb b n => some (Datum.ofTag ((Datum.plusJahre b.val n).toTag - 1))

/-- **§ 84 Abs 1 Z 1 (Ende, offener Rahmen):** Das Ende der Zeit; ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht: zwischen `Regel.keine` und `Regel.art5` (`Kapitalherabsetzung54.rahmenOffen54`). Keine Zeit oder null Jahre: `none`.
    * @key p84/abs1/z1 -/
def zeitEnde84 (k : Fristkalender) (z : Zeit84) : Option Ende :=
  (letzterTag84 z).map fun d => Kapitalherabsetzung54.rahmenOffen54 .keine .art5 k d.toTag

/-- **§ 84 Abs 1 Satz 1 und Z 1:** Ist die Gesellschaft am Tag `tag` durch Ablauf der im Vertrag bestimmten Zeit aufgelöst? Nach dem Ende `besteht`, bis zum frühesten Ende ‚nicht geregelt‘ (noch nicht abgelaufen), dazwischen `offen`. Bestimmt der Vertrag keine Zeit, sagt Z 1 nichts (‚nicht geregelt‘). Null Jahre: unmögliche Eingabe, `none`.
    * @key p84/abs1/satz1
    * @key p84/abs1/z1 -/
def zeitablauf84 (k : Fristkalender) (z : Zeit84) (tag : KalenderTag) : Option Ausgang :=
  match z with
  | .keine => some .nichtGeregelt
  | _ => (zeitEnde84 k z).map fun e => folgeWenn (Wertung.nicht (e.rechtzeitig tag.val.toTag))

/-! ## Beschluss der Gesellschafter (§ 84 Abs 1 Z 2) -/

/-- Welche Mehrheit der Auflösungsbeschluss braucht (Lesart, keine Voreinstellung). -/
inductive Lesart84 where
  /-- § 39 Abs 1: die einfache Mehrheit, soweit der Vertrag nichts anderes bestimmt. -/
  | einfacheMehrheit39
  /-- Wie eine Abänderung des Vertrags (§ 50 Abs 1): drei Viertel der abgegebenen Stimmen; verlangt der Vertrag Einstimmigkeit, diese. -/
  | wieVertragsaenderung50
  deriving DecidableEq, Repr

/-- **§ 84 Abs 1 Z 2 (Mehrheit, eine Lesart):** Die erforderliche Mehrheit bei der vertraglichen Bestimmung `vertraglich` (`none`: keine). -/
def mehrheitNach84 (l : Lesart84) (vertraglich : Option Mehrheit) : Mehrheit :=
  match l with
  | .einfacheMehrheit39 => Generalversammlung34.erforderlicheMehrheit39 vertraglich
  | .wieVertragsaenderung50 => if vertraglich = some .einstimmig then .einstimmig else .dreiViertel

/-- **§ 84 Abs 1 Z 2 mit § 49 Abs 2 und OGH RS0059704:** Die vertragliche Mehrheit, die am Tag `stichtag` für den Auflösungsbeschluss gilt. Hat eine Satzungsänderung die Mehrheit geändert (`aenderung`: die neue Bestimmung und der Tag ihrer Eintragung), zählt sie erst ab dem Tag ihrer Eintragung (`Vertragsaenderung49.wirkung49`); vorher gilt die ursprüngliche Bestimmung.
    * @key p84/abs1/z2 -/
def vertraglicheMehrheit84 (urspruenglich : Option Mehrheit) (aenderung : Option (Option Mehrheit × Option KalenderTag))
    (stichtag : KalenderTag) : Option Mehrheit :=
  match aenderung with
  | none => urspruenglich
  | some (neu, eintragung) =>
    if Vertragsaenderung49.wirkung49 .formelleAenderung true (eintragung.map (·.val)) stichtag.val = .ausgeschlossen
    then urspruenglich else neu

/-- **§ 84 Abs 1 Z 2 (Mehrheit erreicht, eine Lesart):** gerechnet mit `Generalversammlung34.angenommen39` (Enthaltungen als offene Lesart des § 39 Abs 1). -/
def angenommenNach84 (l : Lesart84) (vertraglich : Option Mehrheit) (ja nein enthaltungen : Nat) : Wertung :=
  Generalversammlung34.angenommen39 (mehrheitNach84 l vertraglich) ja nein enthaltungen

/-- **§ 84 Abs 1 Satz 1 und Z 2:** Ist die Gesellschaft durch Beschluss der Gesellschafter aufgelöst? Der Beschluss ‚bedarf‘ der notariellen Beurkundung (notwendige Bedingung: ohne sie `ausgeschlossen`). Mit ihr `besteht` die Auflösung, wenn der Beschluss nach beiden Lesarten der Mehrheit angenommen ist; nach keiner ‚nicht geregelt‘; sonst `offen`. Die vertragliche Mehrheit nach `vertraglicheMehrheit84`.
    * @key p84/abs1/satz1
    * @key p84/abs1/z2 -/
def beschluss84 (urspruenglich : Option Mehrheit) (aenderung : Option (Option Mehrheit × Option KalenderTag)) (stichtag : KalenderTag)
    (ja nein enthaltungen : Nat) (notariellBeurkundet : Bool) : Ausgang :=
  if !notariellBeurkundet then .ausgeschlossen
  else
    let m := vertraglicheMehrheit84 urspruenglich aenderung stichtag
    let x := angenommenNach84 .einfacheMehrheit39 m ja nein enthaltungen
    let y := angenommenNach84 .wieVertragsaenderung50 m ja nein enthaltungen
    folgeWenn (if x = y then x else .offen)

/-! ## Fusion (§ 84 Abs 1 Z 3) -/

/-- **§ 84 Abs 1 Z 3 mit § 98 (`Verschmelzung96.mehrheit98`):** Ist die Gesellschaft durch Beschluss auf Fusion aufgelöst? Der Beschluss braucht drei Viertel der abgegebenen Stimmen (`Verschmelzung96.mehrheit98`, Enthaltungen als offene Lesart des § 39; ohne Ja-Stimme nicht erreicht) und die notarielle Beurkundung. Beides erfüllt: `besteht`; Mehrheit offen: `offen`; sonst ist kein Beschluss auf Fusion gefasst (‚nicht geregelt‘).
    * @key p84/abs1/z3 -/
def fusion84 (ja nein enthaltungen : Nat) (beurkundet : Bool) : Ausgang :=
  if !beurkundet then .nichtGeregelt
  else match Verschmelzung96.mehrheit98 ja nein enthaltungen with
    | .nichtGeregelt => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-! ## Insolvenz (§ 84 Abs 1 Z 4) -/

/-- **§ 84 Abs 1 Satz 1 und Z 4 (eine Sicht):** Löst das Insolvenzereignis (`UGB.OGAufloesung.Insolvenzereignis`) die Gesellschaft auf?
    * Eröffnung des Konkursverfahrens: `besteht`, rechtskräftig oder nicht (‚durch die Eröffnung‘).
    * Nichteröffnung oder Aufhebung mangels kostendeckenden Vermögens: ‚mit der Rechtskraft‘ `besteht`, vorher ‚nicht geregelt‘.
    * Abänderung des Sanierungsverfahrens in ein Konkursverfahren: nach dem Wortlaut `offen`, nach OGH RS0133941 `besteht`.
    * Andere Ereignisse (etwa die Eröffnung eines Sanierungsverfahrens): ‚nicht geregelt‘.
    * @key p84/abs1/satz1
    * @key p84/abs1/z4 -/
def insolvenz84 (s : Sicht84) : UGB.OGAufloesung.Insolvenzereignis → Ausgang
  | .konkurseroeffnung _ => .besteht
  | .abaenderungSanierungInKonkurs => match s with
    | .wortlaut => .offen
    | .rechtsprechung => .besteht
  | .nichteroeffnungMangelsVermoegen r => if r then .besteht else .nichtGeregelt
  | .aufhebungMangelsVermoegen r => if r then .besteht else .nichtGeregelt
  | .andere => .nichtGeregelt

/-! ## Verfügung der Verwaltungsbehörde und Beschluss des Handelsgerichts (§ 84 Abs 1 Z 5 und 6) -/

/-- Stand der Verfügung oder des Beschlusses. -/
inductive Stand84 where
  /-- Nicht ergangen. -/
  | keine
  /-- Ergangen, noch nicht rechtskräftig. -/
  | ergangen
  /-- Rechtskräftig. -/
  | rechtskraeftig
  deriving DecidableEq, Repr

/-- **§ 84 Abs 1 Satz 1, Z 5 und 6:** Ist die Gesellschaft durch die Verfügung der Verwaltungsbehörde (Z 5) oder den Beschluss des Handelsgerichts (Z 6) aufgelöst? Rechtskräftig `besteht`; ergangen, aber nicht rechtskräftig `offen` (Z 5 und 6 nennen die Rechtskraft nicht, § 88 spricht von der rechtskräftigen Auflösung); nicht ergangen ‚nicht geregelt‘.
    * @key p84/abs1/satz1
    * @key p84/abs1/z5
    * @key p84/abs1/z6 -/
def hoheitlich84 : Stand84 → Ausgang
  | .keine => .nichtGeregelt
  | .ergangen => .offen
  | .rechtskraeftig => .besteht

/-! ## Weitere Gründe im Gesellschaftsvertrag (§ 84 Abs 2) -/

/-- Ein Grund, den § 84 Abs 1 nicht nennt. -/
inductive Sonstig84 where
  /-- Ein im Gesellschaftsvertrag festgesetzter Auflösungsgrund (etwa eine Kündigung, wenn der Vertrag sie als Auflösungsgrund festsetzt, OGH RS0059745); die Wertung sagt, ob er eingetreten ist. -/
  | vertraglicherGrund (eingetreten : Wertung)
  /-- Ein wichtiger Grund ohne Bestimmung im Vertrag (Auflösung durch das Gericht wie § 133 UGB). -/
  | wichtigerGrundOhneVertrag
  /-- Ein anderer Grund. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 84 Abs 2 (eine Sicht):** Ein im Vertrag festgesetzter Grund löst auf, wenn er eingetreten ist (`folgeWenn`). Für den wichtigen Grund ohne Vertragsbestimmung schweigt der Text (‚nicht geregelt‘); nach OGH RS0114677 ist eine analoge Anwendung des § 133 HGB nicht möglich. Daraus folgert das Modell für die Sicht der Rechtsprechung `ausgeschlossen`: Der Rechtssatz verneint die Analogie, die eine Auflösung aus wichtigem Grund tragen könnte; dass diese Auflösung ausgeschlossen ist, sagt er nicht ausdrücklich (Folgerung). Andere Gründe: ‚nicht geregelt‘.
    * @key p84/abs2 -/
def sonstigerGrund84 (s : Sicht84) : Sonstig84 → Ausgang
  | .vertraglicherGrund w => folgeWenn w
  | .wichtigerGrundOhneVertrag => match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen
  | .anderer => .nichtGeregelt

/-! ## Auflösung durch die Verwaltungsbehörde (§ 86) -/

/-- **§ 86 Abs 1 Satz 1, Z 1 und 2 (Grund):** Liegt ein Grund vor, aus dem die Behörde die Auflösung verfügen kann? Z 1: Die Gesellschaft überschreitet die Grenzen ihres Wirkungskreises nach § 1 Abs 2 (Betrieb von Versicherungsgeschäften oder Tätigkeit als politischer Verein, je eine Wertung wie in `GmbHG.Errichtung1`). Z 2: Die Geschäftsführer machen sich im Betrieb einer gerichtlich strafbaren Handlung schuldig, und nach deren Art im Zusammenhalt mit dem Charakter des Unternehmens wäre Missbrauch zu besorgen (zwei Wertungen). Kleene-‚oder‘ der Ziffern, Kleene-‚und‘ in Z 2.
    * @key p86/abs1/satz1
    * @key p86/abs1/z1
    * @key p86/abs1/z2 -/
def verfuegungsgrund86 (versicherungsgeschaefte politischerVerein strafbareHandlung missbrauchZuBesorgen : Wertung) : Wertung :=
  Wertung.oder (Wertung.oder versicherungsgeschaefte politischerVerein) (Wertung.und strafbareHandlung missbrauchZuBesorgen)

/-- **§ 86 Abs 1:** Kann die Behörde die Auflösung verfügen? Befugnis (‚kann … verfügt werden‘): mit Grund `besteht`; ohne Grund sagt § 86 nichts (‚nicht geregelt‘).
    * @key p86/abs1/satz1
    * @key p86/abs1/z1
    * @key p86/abs1/z2 -/
def verfuegung86 (versicherungsgeschaefte politischerVerein strafbareHandlung missbrauchZuBesorgen : Wertung) : Ausgang :=
  folgeWenn (verfuegungsgrund86 versicherungsgeschaefte politischerVerein strafbareHandlung missbrauchZuBesorgen)

/-- Die zur Verfügung berufene Behörde (§ 86 Abs 2). -/
inductive Behoerde86 where
  /-- Z 1: der Bundesminister für Finanzen. -/
  | bundesministerFuerFinanzen
  /-- Z 2: der für den Sitz zuständige Landeshauptmann. -/
  | landeshauptmannDesSitzes
  deriving DecidableEq, Repr

/-- **§ 86 Abs 2:** Beim Betrieb von Versicherungsgeschäften der Bundesminister für Finanzen, bei anderen Gesellschaften der Landeshauptmann des Sitzes. Ob es sich um den Betrieb von Versicherungsgeschäften handelt, ist eine Tatfrage.
    * @key p86/abs2/satz1
    * @key p86/abs2/z1
    * @key p86/abs2/z2 -/
def zustaendig86 (betriebVonVersicherungsgeschaeften : Bool) : Behoerde86 :=
  if betriebVonVersicherungsgeschaeften then .bundesministerFuerFinanzen else .landeshauptmannDesSitzes

/-- **§ 86 Abs 3 (Ende der zwei Wochen, ein Rahmen):** Zwei Wochen nach der Zustellung der Entscheidung (Tag derselben Benennung); ein Ende an einem freien Tag verschiebt der Rahmen `r` (Eingabe, im Verwaltungsverfahren etwa `Regel.avg33`).
    * @key p86/abs3 -/
def berufungsfristEnde86 (r : Regel) (k : Fristkalender) (zustellung : KalenderTag) : Ende :=
  r.ende k (zustellung.val.toTag + 14)

/-- **§ 86 Abs 3:** Kann am Tag `berufung` gegen die Entscheidung Berufung an den Bundesminister für Inneres ergriffen werden? Nur gegen die Entscheidung des Landeshauptmanns; gegen die des Bundesministers für Finanzen sagt Abs 3 nichts (‚nicht geregelt‘). Binnen zwei Wochen `besteht`, danach `ausgeschlossen` (Fallfrist), dazwischen `offen`. Eine Berufung vor der Zustellung: `none`.
    * @key p86/abs3 -/
def berufung86 (r : Regel) (k : Fristkalender) (b : Behoerde86) (zustellung berufung : KalenderTag) : Option Ausgang :=
  if berufung.val.toTag < zustellung.val.toTag then none
  else match b with
    | .bundesministerFuerFinanzen => some .nichtGeregelt
    | .landeshauptmannDesSitzes =>
      some (match (berufungsfristEnde86 r k zustellung).rechtzeitig berufung.val.toTag with
        | .ja => .besteht
        | .nein => .ausgeschlossen
        | .offen => .offen)

/-! ## Anmeldung, Mitteilung und Eintragung (§ 88) -/

/-- **§ 88 Abs 1 Satz 1:** Müssen die Geschäftsführer die Auflösung anmelden? Bei Zeitablauf und Beschluss der Gesellschafter `besteht` die Pflicht; für die übrigen Gründe sagt Satz 1 nichts (‚nicht geregelt‘).
    * @key p88/abs1/satz1 -/
def anmeldepflicht88 : Grund84 → Ausgang
  | .zeitablauf | .beschluss => .besteht
  | _ => .nichtGeregelt

/-- **§ 88 Abs 1 Satz 1 (‚sofort‘):** Sind die Geschäftsführer mit der Anmeldung säumig? Ohne Pflicht ‚nicht geregelt‘; mit Pflicht und ohne Anmeldung `besteht` die Säumnis; mit Anmeldung, wenn sie nicht ‚sofort‘ erfolgt ist (Wertung).
    * @key p88/abs1/satz1 -/
def saeumnis88 (g : Grund84) (angemeldet : Bool) (sofort : Wertung) : Ausgang :=
  if anmeldepflicht88 g ≠ .besteht then .nichtGeregelt
  else if !angemeldet then .besteht
  else folgeWenn (Wertung.nicht sofort)

/-- **§ 88 Abs 1 Satz 2:** Ist die Auflösung dem Handelsgericht von Amts wegen mitzuteilen? Bei der rechtskräftig verfügten Auflösung durch die Verwaltungsbehörde `besteht` die Pflicht; sonst ‚nicht geregelt‘.
    * @key p88/abs1/satz2 -/
def mitteilung88 (g : Grund84) (s : Stand84) : Ausgang :=
  if g = .verwaltungsbehoerde ∧ s = .rechtskraeftig then .besteht else .nichtGeregelt

/-- Wie die Auflösung in das Firmenbuch kommt (§ 88). -/
inductive Eintragungsweg88 where
  /-- Auf Anmeldung der Geschäftsführer (Abs 1 Satz 1; bei Säumnis Abs 3). -/
  | aufAnmeldung
  /-- Von Amts wegen ungesäumt (Abs 2). -/
  | vonAmtsWegen
  /-- Nach der Mitteilung der Verwaltungsbehörde (Abs 1 Satz 2). -/
  | nachMitteilung
  deriving DecidableEq, Repr

/-- **§ 88 Abs 1 und 2:** Wie die Auflösung eingetragen wird. Zeitablauf und Beschluss: auf Anmeldung; Konkurseröffnung und gerichtliches Erkenntnis (Z 6): von Amts wegen; Verfügung der Verwaltungsbehörde: nach der Mitteilung. Für die Nichteröffnung oder Aufhebung mangels Vermögens, die Fusion und vertragliche Gründe sagt § 88 es nicht ausdrücklich (`none`, Wortlautfrage).
    * @key p88/abs2 -/
def eintragungsweg88 : Grund84 → Option Eintragungsweg88
  | .zeitablauf | .beschluss => some .aufAnmeldung
  | .konkurseroeffnung | .handelsgericht => some .vonAmtsWegen
  | .verwaltungsbehoerde => some .nachMitteilung
  | .mangelsVermoegens | .fusion | .vertraglich => none

/-- **§ 88 Abs 2 (‚unter Ersichtlichmachung der Art der Auflösung‘):** Macht die Eintragung die Art der Auflösung ersichtlich? Tatfrage: der eingetragene Grund ist der Grund der Auflösung.
    * @key p88/abs2 -/
def artErsichtlich88 (g : Grund84) (eingetragen : Option Grund84) : Bool :=
  eingetragen == some g

/-- **§ 88 Abs 3 Satz 1 (Ende der Frist, offener Rahmen):** `tage` Tage nach der wiederholten Aufforderung (die Länge bestimmt das Gericht); die Anmeldung ist eine Erklärung der Geschäftsführer: zwischen `Regel.abgb903` und `Regel.art5`.
    * @key p88/abs3/satz1 -/
def nachfristEnde88 (k : Fristkalender) (wiederholung : KalenderTag) (tage : Nat) : Ende :=
  Kapitalherabsetzung54.rahmenOffen54 .abgb903 .art5 k (wiederholung.val.toTag + tage)

/-- **§ 88 Abs 3 Satz 1:** Trägt das Gericht am Tag `tag` die Auflösung unter gleichzeitiger Ernennung der Liquidatoren von Amts wegen ein?
    * Für die den Geschäftsführern ‚obliegende Anmeldung‘ (`anmeldepflicht88`), wenn sie einer Aufforderung nicht nachgekommen und noch nicht angemeldet haben; sonst ‚nicht geregelt‘.
    * Die Aufforderung ist ‚unter Bestimmung einer Frist mit dem Beisatze zu wiederholen‘; der Satz ordnet die Eintragung für die Zeit ‚nach Ablauf der Frist‘ an. Ohne Wiederholung mit Frist und Beisatz und vor Ablauf der Frist sagt er nichts (‚nicht geregelt‘; ein ‚nur‘ oder ‚erst‘ steht nicht im Text).
    * Nach Ablauf der Frist (`nachfristEnde88`) `besteht`, bis zum frühesten Ende ‚nicht geregelt‘, dazwischen `offen`.
    * Die Vernehmung nach Satz 2 ist keine Bedingung (Ordnungsvorschrift ohne genannte Rechtsfolge, `vernehmung88`).
    * Ein Tag vor der Wiederholung: `none`.
    * @key p88/abs3/satz1 -/
def amtswegig88 (k : Fristkalender) (g : Grund84) (aufforderungNichtBefolgt angemeldet : Bool)
    (wiederholung : Option (KalenderTag × Nat)) (mitBeisatz : Bool) (tag : KalenderTag) : Option Ausgang :=
  if anmeldepflicht88 g ≠ .besteht || !aufforderungNichtBefolgt || angemeldet then some .nichtGeregelt
  else match wiederholung with
    | none => some .nichtGeregelt
    | some (w, tage) =>
      if tag.val.toTag < w.val.toTag then none
      else if !mitBeisatz then some .nichtGeregelt
      else
        some (match (nachfristEnde88 k w tage).rechtzeitig tag.val.toTag with
          | .ja => .nichtGeregelt
          | .nein => .besteht
          | .offen => .offen)

/-- Wer vor der Eintragung nach § 88 Abs 3 zu vernehmen ist. -/
inductive Person88 where
  | geschaeftsfuehrer
  | gesellschafterOhneGeschaeftsfuehrung
  | andere
  deriving DecidableEq, Repr

/-- Art der Vernehmung. -/
inductive Vernehmung88 where
  /-- Das Gericht hat zu vernehmen. -/
  | pflicht
  /-- Nach Ermessen des Gerichts. -/
  | ermessen
  /-- Satz 2 nennt die Person nicht. -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- **§ 88 Abs 3 Satz 2:** Vor der Eintragung und Ernennung hat das Gericht die Geschäftsführer zu vernehmen (Pflicht), nach Ermessen auch einen oder mehrere der mit der Geschäftsführung nicht betrauten Gesellschafter; andere Personen nennt der Satz nicht.
    * @key p88/abs3/satz2 -/
def vernehmung88 : Person88 → Vernehmung88
  | .geschaeftsfuehrer => .pflicht
  | .gesellschafterOhneGeschaeftsfuehrung => .ermessen
  | .andere => .nichtGenannt

/-! ## Sätze -/

/-- **§ 84 Abs 1 Z 1, Grenze an einem Werktag:** Vertragszeit bis Montag, 7. 12. 2026: am 7. 12. nicht aufgelöst, am 8. 12. aufgelöst; ebenso zehn Jahre ab dem 8. 12. 2016 (letzter Tag 7. 12. 2026). Ohne Zeit ‚nicht geregelt‘, null Jahre `none`. -/
theorem zeitablauf84_grenze :
    zeitablauf84 (argKalender .offen) (.bisTag (kt 2026 12 7)) (kt 2026 12 7) = some .nichtGeregelt ∧
    zeitablauf84 (argKalender .offen) (.bisTag (kt 2026 12 7)) (kt 2026 12 8) = some .besteht ∧
    letzterTag84 (.jahreAb (kt 2016 12 8) 10) = some ⟨2026, 12, 7⟩ ∧
    zeitablauf84 (argKalender .offen) (.jahreAb (kt 2016 12 8) 10) (kt 2026 12 7) = some .nichtGeregelt ∧
    zeitablauf84 (argKalender .offen) (.jahreAb (kt 2016 12 8) 10) (kt 2026 12 8) = some .besteht ∧
    zeitablauf84 (argKalender .offen) .keine (kt 2026 12 8) = some .nichtGeregelt ∧
    zeitablauf84 (argKalender .offen) (.jahreAb (kt 2016 12 8) 0) (kt 2026 12 8) = none := by
  decide +kernel

/-- **§ 84 Abs 1 Z 1, Ende am Feiertag und am Samstag (offener Rahmen):** Zeit bis Dienstag, 8. 12. 2026 (Feiertag): am 8. 12. nicht aufgelöst, am 9. 12. `offen`, am 10. 12. aufgelöst. Zeit bis Samstag, 5. 12. 2026: am 6. und 7. 12. `offen`, am 8. 12. aufgelöst. -/
theorem zeitablauf84_feiertag :
    zeitEnde84 (argKalender .offen) (.bisTag (kt 2026 12 8)) = some (.offen (tagNr 2026 12 8) (tagNr 2026 12 9)) ∧
    zeitablauf84 (argKalender .offen) (.bisTag (kt 2026 12 8)) (kt 2026 12 8) = some .nichtGeregelt ∧
    zeitablauf84 (argKalender .offen) (.bisTag (kt 2026 12 8)) (kt 2026 12 9) = some .offen ∧
    zeitablauf84 (argKalender .offen) (.bisTag (kt 2026 12 8)) (kt 2026 12 10) = some .besteht ∧
    zeitablauf84 (argKalender .offen) (.bisTag (kt 2026 12 5)) (kt 2026 12 5) = some .nichtGeregelt ∧
    zeitablauf84 (argKalender .offen) (.bisTag (kt 2026 12 5)) (kt 2026 12 6) = some .offen ∧
    zeitablauf84 (argKalender .offen) (.bisTag (kt 2026 12 5)) (kt 2026 12 7) = some .offen ∧
    zeitablauf84 (argKalender .offen) (.bisTag (kt 2026 12 5)) (kt 2026 12 8) = some .besteht := by
  decide +kernel

/-- **§ 84 Abs 1 Z 2, Lesarten der Mehrheit:** Ohne Vertragsbestimmung und ohne Enthaltungen: 6 zu 4 nach § 39 angenommen, nach § 50 nicht (`offen`); 3 zu 1 (genau drei Viertel) und 8 zu 2 nach beiden (`besteht`); 5 zu 5 nach keiner (‚nicht geregelt‘). Ohne notarielle Beurkundung `ausgeschlossen`. Verlangt der Vertrag Einstimmigkeit, löst 9 zu 1 nicht auf. -/
theorem beschluss84_lesarten :
    beschluss84 none none (kt 2026 12 10) 6 4 0 true = .offen ∧
    beschluss84 none none (kt 2026 12 10) 3 1 0 true = .besteht ∧
    beschluss84 none none (kt 2026 12 10) 74 26 0 true = .offen ∧
    beschluss84 none none (kt 2026 12 10) 8 2 0 true = .besteht ∧
    beschluss84 none none (kt 2026 12 10) 5 5 0 true = .nichtGeregelt ∧
    beschluss84 none none (kt 2026 12 10) 8 2 0 false = .ausgeschlossen ∧
    beschluss84 (some .einstimmig) none (kt 2026 12 10) 9 1 0 true = .nichtGeregelt ∧
    beschluss84 (some .einstimmig) none (kt 2026 12 10) 10 0 0 true = .besteht ∧
    beschluss84 none none (kt 2026 12 10) 3 2 2 true = .offen := by
  decide +kernel

/-- **Abgleich mit `GmbHG.Vertragsaenderung49` (§ 84 Abs 1 Z 2 in der Lesart des § 50 Abs 1, für alle Stimmenzahlen):** Ohne Vertragsbestimmung erreicht der Auflösungsbeschluss die Mehrheit genau wie eine Abänderung des Vertrags. -/
theorem beschluss84_dreiviertel_wie_50 (ja nein enthaltungen : Nat) :
    angenommenNach84 .wieVertragsaenderung50 none ja nein enthaltungen =
      Vertragsaenderung49.mehrheitErreicht50 .sonstige none ja nein enthaltungen := by
  simp [angenommenNach84, mehrheitNach84, Vertragsaenderung49.mehrheitErreicht50, Vertragsaenderung49.erforderlicheMehrheitNach50]

/-- **§ 84 Abs 1 Z 2 mit § 49 Abs 2 (Rechtssatz zu § 88, siehe oben):** Der ursprüngliche Vertrag verlangt Einstimmigkeit, eine Satzungsänderung (eingetragen am 10. 12. 2026) streicht das. Beschluss 8 zu 2: am 9. 12. gilt noch die Einstimmigkeit (‚nicht geregelt‘), ab dem 10. 12. die gesetzliche Mehrheit (`besteht`); ohne Eintragung nie. -/
theorem aenderung84_erst_nach_eintragung :
    beschluss84 (some .einstimmig) (some (none, some (kt 2026 12 10))) (kt 2026 12 9) 8 2 0 true = .nichtGeregelt ∧
    beschluss84 (some .einstimmig) (some (none, some (kt 2026 12 10))) (kt 2026 12 10) 8 2 0 true = .besteht ∧
    beschluss84 (some .einstimmig) (some (none, none)) (kt 2026 12 10) 8 2 0 true = .nichtGeregelt ∧
    vertraglicheMehrheit84 (some .einstimmig) (some (none, some (kt 2026 12 10))) (kt 2026 12 9) = some .einstimmig ∧
    vertraglicheMehrheit84 (some .einstimmig) (some (none, some (kt 2026 12 10))) (kt 2026 12 10) = none := by
  decide +kernel

/-- **§ 84 Abs 1 Z 3 mit § 98:** 3 zu 1 und beurkundet: aufgelöst; ohne Beurkundung, mit 2 zu 1 oder ohne jede Stimme kein Beschluss auf Fusion; 3 zu 1 mit einer Enthaltung `offen` (Lesart der Enthaltungen). -/
theorem fusion84_beispiele :
    fusion84 3 1 0 true = .besteht ∧ fusion84 3 1 0 false = .nichtGeregelt ∧ fusion84 2 1 0 true = .nichtGeregelt ∧
    fusion84 0 0 0 true = .nichtGeregelt ∧ fusion84 3 1 1 true = .offen := by decide

/-- **Abgleich mit `UmgrStG.Gesellschaftsrecht.beschlussGmbH` (§ 98):** Ohne eine Stimme gibt `beschlussGmbH` keinen Beschluss (seit f6bf60c7; vorher ‚zustande‘, weil `(0 + 0) · 3 > 0 · 4` falsch ist); nach `fusion84` (wie `Verschmelzung96.mehrheit98`) ist ohne Ja-Stimme kein Beschluss auf Fusion gefasst. -/
theorem fusion84_null_und_98 :
    fusion84 0 0 0 true = .nichtGeregelt ∧
    UmgrStG.Gesellschaftsrecht.beschlussGmbH 0 0 true = .gesetzlicheMehrheitVerfehlt ∧
    Verschmelzung96.mehrheit98 0 0 0 = .ausgeschlossen := by decide

/-- **Spannung (RS0133941):** Die Abänderung des Sanierungsverfahrens in ein Konkursverfahren: nach dem Wortlaut `offen`, nach der Rechtsprechung aufgelöst. Konkurseröffnung auch ohne Rechtskraft aufgelöst; Nichteröffnung mangels Vermögens erst mit der Rechtskraft; Sanierungsverfahren ‚nicht geregelt‘. -/
theorem insolvenz84_wortlaut_und_rechtsprechung :
    insolvenz84 .wortlaut .abaenderungSanierungInKonkurs = .offen ∧
    insolvenz84 .rechtsprechung .abaenderungSanierungInKonkurs = .besteht ∧
    insolvenz84 .wortlaut (.konkurseroeffnung false) = .besteht ∧
    insolvenz84 .wortlaut (.nichteroeffnungMangelsVermoegen true) = .besteht ∧
    insolvenz84 .wortlaut (.nichteroeffnungMangelsVermoegen false) = .nichtGeregelt ∧
    insolvenz84 .wortlaut (.aufhebungMangelsVermoegen true) = .besteht ∧
    insolvenz84 .wortlaut (.aufhebungMangelsVermoegen false) = .nichtGeregelt ∧
    insolvenz84 .wortlaut .andere = .nichtGeregelt := by decide

/-- **Abgleich mit `UGB.OGAufloesung` (§ 84 Abs 1 Z 4 und § 131 Z 3 UGB, für alle Insolvenzereignisse außer der nicht rechtskräftigen Konkurseröffnung):** Nach der Rechtsprechung löst das Ereignis die GmbH genau dann auf, wenn es die offene Gesellschaft auflöst. Abweichung: Die noch nicht rechtskräftige Konkurseröffnung löst die GmbH auf, die offene Gesellschaft nicht. -/
theorem insolvenz84_und_131 (e : UGB.OGAufloesung.Insolvenzereignis) (h : e ≠ .konkurseroeffnung false) :
    (insolvenz84 .rechtsprechung e = .besteht ↔
      UGB.OGAufloesung.aufloesung (.insolvenzGesellschaft e) = .aufgeloest) ∧
    insolvenz84 .rechtsprechung (.konkurseroeffnung false) = .besteht ∧
    UGB.OGAufloesung.aufloesung (.insolvenzGesellschaft (.konkurseroeffnung false)) = .keinGrundNachP131 := by
  refine ⟨?_, rfl, rfl⟩
  cases e with
  | konkurseroeffnung r => cases r <;> simp_all [insolvenz84, UGB.OGAufloesung.aufloesung, UGB.OGAufloesung.Insolvenzereignis.istGrund, UGB.OGAufloesung.Ausgang.ofBool]
  | nichteroeffnungMangelsVermoegen r => cases r <;> decide
  | aufhebungMangelsVermoegen r => cases r <;> decide
  | abaenderungSanierungInKonkurs => decide
  | andere => decide

/-- **§ 84 Abs 1 Z 5 und 6:** rechtskräftig aufgelöst, ergangen `offen`, nicht ergangen ‚nicht geregelt‘. -/
theorem hoheitlich84_beispiele :
    hoheitlich84 .rechtskraeftig = .besteht ∧ hoheitlich84 .ergangen = .offen ∧ hoheitlich84 .keine = .nichtGeregelt := by decide

/-- **Spannung (RS0114677) und Abgleich mit `UGB.OGAufloesung` (§ 133 UGB):** Der wichtige Grund ohne Vertragsbestimmung: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`; bei der offenen Gesellschaft löst die gerichtliche Entscheidung auf. Ein eingetretener vertraglicher Grund löst auf, ein nicht eingetretener nicht, ein offener bleibt `offen`. -/
theorem wichtiger_grund84_und_133 :
    sonstigerGrund84 .wortlaut .wichtigerGrundOhneVertrag = .nichtGeregelt ∧
    sonstigerGrund84 .rechtsprechung .wichtigerGrundOhneVertrag = .ausgeschlossen ∧
    UGB.OGAufloesung.aufloesung (.gerichtlicheEntscheidung true) = .aufgeloest ∧
    sonstigerGrund84 .wortlaut (.vertraglicherGrund .ja) = .besteht ∧
    sonstigerGrund84 .rechtsprechung (.vertraglicherGrund .nein) = .nichtGeregelt ∧
    sonstigerGrund84 .rechtsprechung (.vertraglicherGrund .offen) = .offen ∧
    sonstigerGrund84 .rechtsprechung .anderer = .nichtGeregelt := by decide

/-- **§ 86 Abs 1 und 2:** Versicherungsgeschäfte: Grund, der Bundesminister für Finanzen ist berufen. Strafbare Handlung und Missbrauch zu besorgen: Grund; ohne Missbrauch kein Grund (‚nicht geregelt‘); offener Missbrauch `offen`. Andere Gesellschaften: der Landeshauptmann. -/
theorem verfuegung86_beispiele :
    verfuegung86 .ja .nein .nein .nein = .besteht ∧ verfuegung86 .nein .ja .nein .nein = .besteht ∧
    verfuegung86 .nein .nein .ja .ja = .besteht ∧
    verfuegung86 .nein .nein .ja .nein = .nichtGeregelt ∧ verfuegung86 .nein .nein .ja .offen = .offen ∧
    verfuegung86 .nein .nein .nein .ja = .nichtGeregelt ∧
    zustaendig86 true = .bundesministerFuerFinanzen ∧ zustaendig86 false = .landeshauptmannDesSitzes := by decide

/-- **Abgleich mit `GmbHG.Errichtung1` (§ 86 Abs 1 Z 1 und § 1 Abs 2, für alle Wertungen):** Steht fest, dass die Gesellschaft Versicherungsgeschäfte betreibt, schließt § 1 Abs 2 die Errichtung aus, und die Behörde ist zur Verfügung der Auflösung befugt. -/
theorem grenzen86_wie_1 (n : Nat) (hn : 0 < n) (z p s m : Wertung) :
    Errichtung1.errichtung1 .wortlaut n z .ja p = .ausgeschlossen ∧ verfuegung86 .ja p s m = .besteht := by
  have h : n ≠ 0 := by omega
  constructor
  · simp [Errichtung1.errichtung1, h, Wertung.oder]
  · cases p <;> cases s <;> cases m <;> decide

/-- **§ 86 Abs 3, Fristende am Feiertag:** Zustellung am Dienstag, 24. 11. 2026; die zwei Wochen enden rechnerisch am Feiertag 8. 12., nach § 33 AVG am 9. 12. Berufung am Tag der Zustellung und am 9. 12. möglich, am 10. 12. verspätet; ohne Verschiebung endet die Frist am 8. 12. Gegen den Bundesminister für Finanzen sagt Abs 3 nichts; vor der Zustellung `none`. -/
theorem berufung86_feiertag :
    berufungsfristEnde86 .avg33 (argKalender .offen) (kt 2026 11 24) = .am (tagNr 2026 12 9) ∧
    berufungsfristEnde86 .keine (argKalender .offen) (kt 2026 11 24) = .am (tagNr 2026 12 8) ∧
    berufung86 .avg33 (argKalender .offen) .landeshauptmannDesSitzes (kt 2026 11 24) (kt 2026 11 24) = some .besteht ∧
    berufung86 .avg33 (argKalender .offen) .landeshauptmannDesSitzes (kt 2026 11 24) (kt 2026 12 9) = some .besteht ∧
    berufung86 .avg33 (argKalender .offen) .landeshauptmannDesSitzes (kt 2026 11 24) (kt 2026 12 10) = some .ausgeschlossen ∧
    berufung86 .keine (argKalender .offen) .landeshauptmannDesSitzes (kt 2026 11 24) (kt 2026 12 9) = some .ausgeschlossen ∧
    berufung86 .avg33 (argKalender .offen) .bundesministerFuerFinanzen (kt 2026 11 24) (kt 2026 12 9) = some .nichtGeregelt ∧
    berufung86 .avg33 (argKalender .offen) .landeshauptmannDesSitzes (kt 2026 11 24) (kt 2026 11 23) = none := by
  decide +kernel

/-- **§ 88 Abs 1 und 2:** Anmeldepflicht bei Zeitablauf und Beschluss, nicht bei Konkurs; säumig ohne Anmeldung oder bei nicht sofortiger, nicht bei sofortiger; Mitteilung bei rechtskräftiger Verfügung der Verwaltungsbehörde; Eintragungswege; Art ersichtlich. -/
theorem anmeldung88_beispiele :
    anmeldepflicht88 .zeitablauf = .besteht ∧ anmeldepflicht88 .beschluss = .besteht ∧ anmeldepflicht88 .konkurseroeffnung = .nichtGeregelt ∧
    saeumnis88 .beschluss false .ja = .besteht ∧ saeumnis88 .beschluss true .nein = .besteht ∧
    saeumnis88 .beschluss true .ja = .nichtGeregelt ∧ saeumnis88 .beschluss true .offen = .offen ∧
    saeumnis88 .konkurseroeffnung false .nein = .nichtGeregelt ∧
    mitteilung88 .verwaltungsbehoerde .rechtskraeftig = .besteht ∧ mitteilung88 .verwaltungsbehoerde .ergangen = .nichtGeregelt ∧
    mitteilung88 .handelsgericht .rechtskraeftig = .nichtGeregelt ∧
    eintragungsweg88 .zeitablauf = some .aufAnmeldung ∧ eintragungsweg88 .konkurseroeffnung = some .vonAmtsWegen ∧
    eintragungsweg88 .handelsgericht = some .vonAmtsWegen ∧ eintragungsweg88 .verwaltungsbehoerde = some .nachMitteilung ∧
    eintragungsweg88 .mangelsVermoegens = none ∧ eintragungsweg88 .fusion = none ∧
    artErsichtlich88 .beschluss (some .beschluss) = true ∧ artErsichtlich88 .beschluss (some .zeitablauf) = false ∧
    artErsichtlich88 .beschluss none = false := by decide

/-- **§ 88 Abs 3, Fristende am Feiertag:** Wiederholte Aufforderung am 24. 11. 2026 mit 14 Tagen Frist (Ende rechnerisch am Feiertag 8. 12., nach beiden Rahmen am 9. 12.): amtswegige Eintragung am 9. 12. ‚nicht geregelt‘, am 10. 12. `besteht`. Ohne Wiederholung oder ohne Beisatz, nach Anmeldung, ohne nicht befolgte Aufforderung oder bei Konkurs ‚nicht geregelt‘; ein Tag vor der Wiederholung `none`, am Tag der Wiederholung ‚nicht geregelt‘. Mit 11 Tagen (Ende Samstag, 5. 12., Rahmen bis Montag, 7. 12.): am 5. 12. ‚nicht geregelt‘, am 7. 12. `offen`, am 8. 12. `besteht`. -/
theorem amtswegig88_feiertag :
    nachfristEnde88 (argKalender .offen) (kt 2026 11 24) 14 = .am (tagNr 2026 12 9) ∧
    amtswegig88 (argKalender .offen) .beschluss true false (some (kt 2026 11 24, 14)) true (kt 2026 12 9) = some .nichtGeregelt ∧
    amtswegig88 (argKalender .offen) .beschluss true false (some (kt 2026 11 24, 14)) true (kt 2026 12 10) = some .besteht ∧
    amtswegig88 (argKalender .offen) .beschluss true false none true (kt 2026 12 10) = some .nichtGeregelt ∧
    amtswegig88 (argKalender .offen) .beschluss true false (some (kt 2026 11 24, 14)) false (kt 2026 12 10) = some .nichtGeregelt ∧
    amtswegig88 (argKalender .offen) .beschluss true true (some (kt 2026 11 24, 14)) true (kt 2026 12 10) = some .nichtGeregelt ∧
    amtswegig88 (argKalender .offen) .beschluss false false (some (kt 2026 11 24, 14)) true (kt 2026 12 10) = some .nichtGeregelt ∧
    amtswegig88 (argKalender .offen) .konkurseroeffnung true false (some (kt 2026 11 24, 14)) true (kt 2026 12 10) = some .nichtGeregelt ∧
    amtswegig88 (argKalender .offen) .beschluss true false (some (kt 2026 11 24, 14)) true (kt 2026 11 23) = none ∧
    amtswegig88 (argKalender .offen) .beschluss true false (some (kt 2026 11 24, 14)) true (kt 2026 11 24) = some .nichtGeregelt ∧
    nachfristEnde88 (argKalender .offen) (kt 2026 11 24) 11 = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    amtswegig88 (argKalender .offen) .zeitablauf true false (some (kt 2026 11 24, 11)) true (kt 2026 12 5) = some .nichtGeregelt ∧
    amtswegig88 (argKalender .offen) .zeitablauf true false (some (kt 2026 11 24, 11)) true (kt 2026 12 7) = some .offen ∧
    amtswegig88 (argKalender .offen) .zeitablauf true false (some (kt 2026 11 24, 11)) true (kt 2026 12 8) = some .besteht := by
  decide +kernel

/-- **§ 88 Abs 3 Satz 2:** Geschäftsführer sind zu vernehmen, nicht geschäftsführende Gesellschafter nach Ermessen, andere nennt der Satz nicht. -/
theorem vernehmung88_beispiele :
    vernehmung88 .geschaeftsfuehrer = .pflicht ∧ vernehmung88 .gesellschafterOhneGeschaeftsfuehrung = .ermessen ∧
    vernehmung88 .andere = .nichtGenannt := by decide

end AustrianLawLean.GmbHG.Aufloesung84
