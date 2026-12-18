# Fristende an freien Tagen: Lagergeschäft (§§ 420, 422 UGB)

Recherche für austrian-law-lean, Stand 18. 12. 2026. Im Repo wurde nichts geändert. Rechtsauskunft ist es nicht.
Gelesen: die zwei Module (`UGB/Lagergeschaeft.lean`, `UGB/RuecknahmeGutes.lean`), UGB §§ 416 bis 424 (RIS-Zwischenspeicher `.ris-cache/NOR40070040` bis `…48`), ABGB §§ 902, 903 (`NOR12018626`, `NOR12018627`), Art 5 EuFrÜb (`NOR12010626`), der Erläuternde Bericht ETS 76 im Volltext (https://rm.coe.int/16800c96c6, selbst gelesen), die Rechtssätze zu ABGB § 903 (RIS-Abfrage 18. 12. 2026) und die Volltexte 10 ObS 90/20p, 10 ObS 160/20g, 7 Ob 157/07z, 1 Ob 55/13i, 4 Ob 18/75.

## 1. Kurzantwort

Der Maintainer hat **für keine der drei Fristen Recht, die das Modell als reinen Zeitablauf führt**, wenn man die Quellen so liest, wie sie gemeint sind. Die Verschiebung nach Art 5 EuFrÜb und § 903 Satz 3 ABGB schützt den, der **vor dem Ende einer Frist etwas tun muss**. In § 420 Abs 2 Satz 2 und § 422 Abs 1 muss niemand vor dem Ende handeln. Das Ende ist die Stelle, **ab der** etwas gilt oder verlangt werden darf. Eine Verschiebung würde dort nur die Sperre verlängern, zu Lasten des Lagerhalters.

| Frist (Modul, Funktion, Norm) | Empfehlung | Sicherheit |
|---|---|---|
| `Lagergeschaeft.zeitraumEnde`, `dreimonatsEnde`, `sonstigeKostenFaellig`: Fälligkeit der sonstigen Lagerkosten „nach dem Ablaufe von je drei Monaten“, § 420 Abs 2 Satz 2 | `zeitablauf` | mittel bis hoch |
| `RuecknahmeGutes.sperreAbgelaufen` (Fall bedungene Lagerzeit), § 422 Abs 1 Satz 1 Halbsatz 1 | `zeitablauf` | hoch (Vertragsdauer) |
| `RuecknahmeGutes.sperreAbgelaufen` (Fall drei Monate nach Einlieferung), § 422 Abs 1 Satz 1 Halbsatz 2 | `zeitablauf` | mittel bis hoch |
| `RuecknahmeGutes.kuendigungsfristAbgelaufen`: Kündigungsfrist von einem Monat ab Kündigung, § 422 Abs 1 Satz 2 | `zeitablauf` | mittel bis hoch |
| Ein vertraglicher **Kündigungstermin** (kommt in § 422 nicht vor, Modell kennt ihn nicht): spätester Zugang der Kündigung vor dem Termin | `rueckwaerts`, in Wahrheit `offen` | niedrig (strittig) |
| Verjährung nach § 423 mit § 414 (nicht gefragt, zur Vollständigkeit) | `handlung`, schon so modelliert | sehr hoch |

Wo es ein ausdrücklich vereinbartes Fristende **mit** Handlungspflicht gibt („Rücknahme bis spätestens 30. 6.“), ist es dagegen eine Frist mit Handlung (`handlung`). Das Modell hat diese Eingabe nicht (siehe 4).

## 2. Der Maßstab, den die Quellen hergeben

**Gesetzestext (RIS).**
* § 903 ABGB, Satz 2 und 3: „Die Rechtsfolgen der Nichterfüllung einer Verbindlichkeit oder eines Versäumnisses treten erst mit dem Ablauf des letzten Tages der Frist ein. Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“ (NOR12018627). Bestimmt wird also ein **letzter** Tag für eine Erklärung oder Leistung.
* Art 5 EuFrÜb (BGBl 1983/254, NOR12010626): „Fällt jedoch der dies ad quem einer Frist, **vor deren Ablauf eine Handlung vorzunehmen ist**, auf einen Samstag, Sonntag, gesetzlichen Feiertag … so wird die Frist dahin verlängert, daß sie den nächstfolgenden Werktag einschließt.“

**Erläuternder Bericht ETS 76 (selbst gelesen; „does not constitute an instrument providing an authoritative interpretation“, Punkt II; vom OGH in 10 ObS 160/20g Rn 18 aber als „wichtige Auslegungshilfe“ herangezogen):**
* Nr 30: „Article 5 second sentence only applies to such provisions as require that a certain act must be performed within a given period of time, e.g. the bringing of an action in order to interrupt a period of extinctive prescription, submission of appeal against a judgment, or payment of taxes. It is not applicable with regard to other provisions stipulating, for instance, that the mere passing of a certain period of time entails certain legal effects.“
* Nr 10: Verträge auf bestimmte Dauer („a lease for a period of one month from 1 March. Such a contract would terminate on 31 March“, ebenso Mietvertrag über zehn Tage, Dienstvertrag über ein Jahr): „the committee of experts agreed that these periods clearly did not constitute time-limits within the meaning of the Convention.“ Nr 9 ebenso für Unterhalts- und andere Dauerleistungen, Nr 11 für Sozialleistungsdauern.
* Nr 17: Zurückberechnete Fristen sind ausgenommen, ausdrücklich „the giving of notice within a particular period before the termination of a lease, of a contract of hiring or of a contract of employment where the period must be calculated backwards from a given date“.
* Nr 25 und 26: Art 3 Abs 2 EuFrÜb (Handlung nur in Geschäftsstunden des letzten Tages) – das ist die Antwort des Übereinkommens auf Ruhetage und geschlossene Betriebe, nicht die Verschiebung.

**Zweck der Verschiebung, vom OGH ausgesprochen.** 10 ObS 90/20p (1. 9. 2020) Rn 17: § 903 Satz 3 „normiert eine Ablaufhemmung für materiell-rechtliche (vorwärtsberechnete) Fristen des Privatrechts … Derjenige, der fristgebunden handeln muss, soll davor bewahrt werden, entweder an einem Ruhetag tätig werden zu müssen oder die Frist nicht vollständig ausnützen zu können (Kolmasch, Zak 2014/452, 246 [248])“. Dieselbe Entscheidung Rn 9 (Wiedergabe der Lehre): Rückwärtsfristen dienen dem Schutz des Erklärungsgegners; „Für den Handelnden selbst läuft keine Frist.“
Das ist der Prüfstein, den ich für jede Frist unten anlege: **Wer muss vor dem Ende handeln? Wen schützt die Verschiebung? Wer trägt sie?**

**Was der OGH zur Abgrenzung sonst sagt.**
* 7 Ob 157/07z (26. 9. 2007): „Demnach wird eine Frist, vor deren Ablauf eine Handlung vorzunehmen ist und deren letzter Tag auf einen Samstag, Sonntag gesetzlichen Feiertag oder einen Tag fällt, der wie ein gesetzlicher Feiertag behandelt wird, dahin verlängert, dass sie den nächstfolgenden Werktag einschließt.“ (JJT_20070926_OGH0002_0070OB00157_07Z0000_000.) Wörtlich dasselbe Merkmal „Handlung vorzunehmen“ in 1 Ob 55/13i (JJT_20130411_OGH0002_0010OB00055_13I0000_000).
* RS0017541: „Fällt der für die Abgabe einer Erklärung bestimmte letzte Tag auf einen Sonntag oder Feiertag, so tritt an dessen Stelle der nächstfolgende Werktag.“ RS0017537: gilt für „Erklärungsfristen und Erklärungstermine“.
* 10 ObS 160/20g (26. 2. 2021) Rn 15: „Fristen des materiellen Rechts sind Zeiträume, an deren Beachtung das Gesetz bestimmte materielle Rechtsfolgen knüpft“. Rn 17 f: Alter ist keine „Frist“ im Sinn des Übereinkommens (Bericht Nr 8). **Die Entscheidung sagt nichts zu Mindestdauern oder Sperren**; das trägt allein der Bericht (Nr 9 bis 11, 30). Das steht in der älteren Recherche (`recherche-fristende-verjaehrung.md`, Abschnitt 3.2) etwas weiter, als der OGH-Text geht.
* OLG Wien 33 R 165/25i (22. 1. 2026), MSchG-Benutzungsschonfrist: „keine Frist im Sinne des EuFrÜb […], innerhalb derer ein prozessualer oder materiell-rechtlicher Schritt vorzunehmen wäre. Vielmehr handelt es sich um eine […] Zeitdauer.“ (zitiert nach der älteren Recherche, hier **nicht** nochmals im Volltext geprüft).
* Zeitablauf-Termin bei Kündigung: RS0024393 (2 Ob 39/55, 4. 2. 1955): „Der Kündigungstermin wird nicht dadurch um einen Tag verschoben, daß der Fünfzehnte auf einen Sonntag oder Feiertag fällt.“ Alte Entscheidung (vor dem Hemmungsgesetz 1961 und vor dem Übereinkommen), der Volltext steht nicht im RIS; nur als Rechtssatz belegt.

## 3. Einzelprüfung

### 3.1 `zeitraumEnde` (§ 420 Abs 2 Satz 2: Fälligkeit der sonstigen Lagerkosten nach je drei Monaten)

Wortlaut (NOR40070044): „Die sonstigen Lagerkosten sind nach dem Ablaufe von je drei Monaten seit der Einlieferung oder, wenn das Gut in der Zwischenzeit zurückgenommen wird, bei der Rücknahme zu erstatten“.

* **Art der Frist.** Es ist eine **Fälligkeitsfrist** (Stundung kraft Gesetzes): Nach dem Ablauf wird der Anspruch fällig. Niemand muss vor dem Ende etwas tun. Die Zahlung ist erst **danach** geschuldet und hat keinen eigenen letzten Tag. Das ist „the mere passing of a certain period of time entails certain legal effects“ (Bericht Nr 30). § 903 Satz 3 greift schon dem Wortlaut nach nicht, denn es gibt keinen „für eine Leistung bestimmten **letzten** Tag“.
* **Wer handelt, wer trägt?** Der Einlagerer zahlt, der Lagerhalter ist Gläubiger. Eine Verschiebung würde die Fälligkeit hinausschieben: zu Lasten des Lagerhalters, zugunsten des Einlagerers, der vor dem Ende nichts zu tun hat. Der Schutzzweck der Verschiebung (10 ObS 90/20p Rn 17) ist nicht berührt. Dass die Zahlung an einem Samstag im Büro nicht möglich wäre, ist ohne Belang: Wer erst nach Ablauf zahlen muss, kann am nächsten Werktag zahlen, ohne dass das Fristende wandert.
* **Zwischenzeit / Rücknahme.** Die Zeit „in der Zwischenzeit“ ist der noch nicht abgelaufene Zeitraum; die Rücknahme ist keine Handlung „vor Ablauf einer Frist“, sondern ein Ereignis darin. Das Modell ist stimmig.
* **Gegenansicht.** Man könnte § 902/§ 903 Satz 2 und 3 als allgemeine Regel zu „Leistungsterminen“ lesen (OLG Wien 15 R 157/24d, 11. 2. 2025: Zinsen „bis zum letzten Tag des Februar“, Sonntag, nächster Werktag) und die Dreimonatsfrist als Zahlungstermin ansehen. Der Unterschied: Dort ist ein **Zahlungstag** („bis“) bestimmt, hier ein **Fälligkeitsbeginn** („nach dem Ablaufe“). Eine Entscheidung zu „nach Ablauf von … fällig“ habe ich nicht gefunden.
* **Auswirkung.** Die Wahl entscheidet nur über den Tag der Fälligkeit (Verzug, Beginn der Verjährung), nicht über das Bestehen.
* **Empfehlung: `zeitablauf`.** Karfreitag und 24. 12. spielen dann keine Rolle (Regel `keine`). Die Beispiele `faelligkeit_wochenende` und `faelligkeit_karfreitag` können als Vergleichsrechnung bleiben.

### 3.2 `sperreAbgelaufen`, erster Fall: bedungene Lagerzeit (§ 422 Abs 1 Satz 1)

Wortlaut: „Der Lagerhalter kann nicht verlangen, daß der Einlagerer das Gut vor dem Ablaufe der bedungenen Lagerzeit … zurücknehme.“

* **Art der Frist.** Die „bedungene Lagerzeit“ ist die **Vertragsdauer** (Laufzeit) des Lagervertrags. Genau dafür sagt der Bericht (Nr 10): Ein Vertrag auf bestimmte Zeit, nach Tagen, Wochen, Monaten oder Jahren ab einem Tag berechnet, „clearly did not constitute time-limits within the meaning of the Convention“. Die Lagerzeit endet, wie die Beispiele des Berichts, am rechnerischen Tag, auch wenn der ein Samstag ist. Das ist die stärkste Stelle für `zeitablauf`.
* **Wer handelt, wer trägt?** Der Lagerhalter ist **gesperrt**; sein Verlangen ist eine Handlung **nach** dem Ende, nicht vor dessen Ablauf. Art 5 setzt eine Handlung „vor Ablauf“ voraus; hier gibt es keine. Eine Verschiebung würde die Sperre des Lagerhalters verlängern. Der Einlagerer, den die Sperre schützt, muss vor dem Ende nichts tun.
* **Was am Ende ansteht (Herausgabe, Rücknahme).** § 422 regelt nur das **Verlangen** des Lagerhalters. Die Rücknahme selbst ist Leistung des Einlagerers, und zwar erst auf das Verlangen hin, ohne gesetzlichen letzten Tag. Auch der Anspruch des Einlagerers auf Herausgabe (nicht in § 422 geregelt, nicht modelliert) hat keinen letzten Tag. Für die Frage, wann der Einlagerer ab dem Verlangen **leisten muss** (angemessene Zeit, Geschäftsstunden, § 418 für Besichtigung), hilft das Fristende nicht; dafür gibt es Art 3 Abs 2 EuFrÜb (Bericht Nr 25) und die Auslegung des Vertrags.
* **Gegenansicht.** (a) Man kann sagen, das Lagerzeitende sei die „durch Vertrag bestimmte Frist“ im Sinn des § 902 Abs 1 ABGB und damit § 903 Satz 2 und 3 unterworfen. Satz 2 (Rechtsfolgen erst mit Ablauf des letzten Tages) ist **mit dem Modell vereinbar** (Verlangen erst am Tag danach). Satz 3 verschiebt nur den „für die Abgabe einer Erklärung oder für eine Leistung bestimmten letzten Tag“; das Ende der Lagerzeit ist kein solcher. (b) Haben die Parteien eine Rücknahme „bis zum 30. 6.“ vereinbart, ist das ein Leistungstermin mit Handlung (RS0017537 „Erklärungstermine“; 15 R 157/24d für Zahlung). Das ist eine andere Tatsache als die bedungene Lagerzeit; wenn der Aufrufer sie so einordnet, soll er `handlung` wählen können.
* **Empfehlung: `zeitablauf`.**

### 3.3 `sperreAbgelaufen`, zweiter Fall: drei Monate nach der Einlieferung (§ 422 Abs 1 Satz 1)

* Die gesetzliche Mindestlagerzeit, wenn keine Lagerzeit bedungen ist, ist dasselbe wie 3.2 (gesetzlich unterstellte Vertragsdauer). Gleiche Gründe (Bericht Nr 10, Nr 30), gleiche Lastenverteilung. Etwas schwächer, weil es nicht eine vereinbarte Dauer, sondern eine gesetzliche Sperre ist; Nr 30 („mere passing of a certain period of time“) deckt sie aber ausdrücklich.
* **Empfehlung: `zeitablauf`.** Es ist **dieselbe Rechnung** wie 3.1 (drei Monate nach Einlieferung); die Modelle sollen sie einheitlich führen.

### 3.4 `kuendigungsfristAbgelaufen` (§ 422 Abs 1 Satz 2: „nach vorgängiger Kündigung unter Einhaltung einer Kündigungsfrist von einem Monate“)

Hier muss man **zwei Dinge** trennen, die im Alltag beide „Kündigungsfrist“ heißen.

1. **Die Kündigungsfrist als Zeitraum zwischen Kündigung und Wirkung** (so modelliert: Monatsfrist ab der Kündigung, danach darf der Lagerhalter die Rücknahme verlangen). Das ist eine **Mindestdauer / Sperre** ab dem auslösenden Ereignis. Wer gekündigt hat, hat nichts mehr zu tun, wer gekündigt wurde, muss nicht vor dem Ende handeln. Sie entspricht der Restlaufzeit im Bericht Nr 10 (b) (Mietvertrag über einen Monat endet am rechnerischen Tag). Der Fall 4 Ob 18/75 (SZ 48/48) bestätigt die Einordnung ausdrücklich: „Der Tag der Kündigungserklärung ist somit nicht der letzte Tag der Frist, sondern jener, der den Lauf der Frist auslöst“; für die Berechnung ist § 902 ABGB maßgeblich, Abs 2 „sinngemäß“. Eine Verschiebung des **Endes** dieses Zeitraums kennt weder die Entscheidung noch die Rechtssätze dazu.
2. **Der späteste Zugang der Kündigung** für einen **Kündigungstermin** (z. B. „zum Quartalsende, Frist ein Monat“). Das ist zurückberechnet; der Tag, bis zu dem die Erklärung zugehen muss, liegt vor dem Termin. Das kommt in § 422 nicht vor und im Modell auch nicht, kann aber in Lagerverträgen (AÖSp, Allgemeine Lagerbedingungen) vorkommen.
   * Art 5 gilt hier **nicht** (Art 1 Abs 1 letzter Satz; Bericht Nr 17; RS0116194 „für rückzurechnende materiellrechtliche Fristen des Privatrechts [gelten] die Zivilkomputationsregeln der §§ 902 bis 904 ABGB“).
   * Ob § 903 Satz 3 spiegelbildlich auf den **vorangehenden** Werktag wirkt, ist **strittig**. 10 ObS 90/20p Rn 23 nennt die „überwiegende Lehre“ (Reischauer, Kietaibl, Binder/Kolmasch, Aichberger-Beig: vorangehender Werktag) und die Gegenansicht Kolmasch (Zak 2014/452: Ruhetage wirken weder verlängernd noch verkürzend); Rn 24 f lässt es offen. 4 Ob 18/75 und 4 Ob 26/75 verneinen im AngG die Verschiebung auf den **nächsten** Werktag, weil die zwingende Mindestfrist sonst verkürzt würde (RS0028167, RS0028862, RS0028899 über 8 ObA 286/94). Das ist eine **gesetzliche** Abweichung im Arbeitsrecht, nicht auf § 422 übertragbar, zeigt aber die Wirkrichtung: **ein späterer Zugang verkürzt die Mindestfrist des Empfängers** und ist nie das Ergebnis.
   * Für § 422 selbst gilt: Die Mindestfrist soll dem Einlagerer **ungekürzt** bleiben. Eine Verschiebung des **Fristendes nach hinten** kürzt sie nicht (sie verlängert), eine Verschiebung der **Kündigungserklärung nach hinten** würde sie kürzen.
* **Wer handelt, wer trägt?** Beim Zeitraum (1): Der Lagerhalter erklärt (einmal, jederzeit, auch an einem Samstag, wenn die Erklärung zugeht); danach wartet er. Eine Verschiebung des Endes belastet nur ihn und schützt den Einlagerer, der vor dem Ende nicht handeln muss. Das Schutzbedürfnis der Verschiebung besteht nicht.
* **Gegenansicht.** Man kann die Frist als „durch Vertrag oder Gesetz bestimmte Frist“ nach § 902 Abs 1 ABGB ansehen und das Ende, an dem der Einlagerer das Gut abzuholen hat, mit § 903 Satz 3 verschieben („Leistung“). Dagegen: Das Gesetz knüpft die Rücknahmepflicht an das **Verlangen** nach dem Ende; einen „für die Leistung bestimmten letzten Tag“ gibt es nicht. Falls ein Vertrag die Beendigung auf einen Termin legt und die Rückgabe auf diesen Tag, ist das ein Leistungstermin (3.2 (b)).
* **Empfehlung:** Zeitraum nach Kündigung: `zeitablauf`. Ein zusätzlicher vertraglicher Kündigungstermin: `rueckwaerts`, Ergebnis `offen` zwischen rechnerischem Tag und vorangehendem Werktag (nicht der nächste Werktag).

### 3.5 Zur Vollständigkeit: Verjährung § 423 (mit § 414)

Hier muss der Anspruchsteller vor dem Ende klagen: Frist mit Handlung, Art 5 und § 903 Satz 3 (1 Ob 55/13i, 7 Ob 157/07z, RS0017550). Das Modell rechnet so (`Regel.zivilrecht`, Karfreitag offen). Kein Änderungsbedarf aus dieser Frage.

## 4. Was am Modell nötig wäre

Bei meiner Empfehlung bleibt die Rechnung in beiden Modulen **unverändert**; nötig sind nur Texte:
1. `Lagergeschaeft.zeitraumEnde` und die Köpfe beider Module: Die Begründung auf die Quellen stützen, die wirklich tragen: **Bericht Nr 30 und Nr 9 bis 11 (Vertragsdauer), 10 ObS 90/20p Rn 17 (Zweck der Verschiebung)**. Die ältere Recherche stützt sich für „Zeitablauf“ auch auf 10 ObS 160/20g und 33 R 165/25i; 10 ObS 160/20g ist nur für „Alter ist keine Frist“ ein Beleg (Rn 17 f), nicht für Sperren. Im Kopf ehrlich sagen: Zu §§ 420, 422 UGB gibt es keine Entscheidung (RIS „UGB §422“ und „HGB §422“ liefern nur RS0062432 zu § 417, nichts zum Fristende).
2. Im Kopf von `RuecknahmeGutes` die Kündigung sauber trennen: Zeitraum nach der Kündigung (`zeitablauf`) gegen späteste Kündigung für einen vertraglichen Termin (`rueckwaerts`, nicht modelliert; falls man ihn aufnimmt: `Fristfunktion.rueckwaerts`, Ende `offen` zwischen rechnerisch und vorangehendem Werktag).
3. Optional, wenn der Maintainer die Gegenansicht abbilden will: ein Eingabeparameter, der **Rücknahme bis zu einem vereinbarten Tag** (Leistungstermin) erfasst, mit `Fristfunktion.zivilrecht` (`handlung Regel.zivilrecht`). Im Modell als eigene Eingabe, **nicht** als Lesart von `sperreAbgelaufen`: Es ist ein anderer Sachverhalt.
4. Die Voreinstellung `Regel.keine` und die Eingabe `r` können bleiben; `Regel.zivilrecht` als Vergleich ist unschädlich, solange der Docstring sagt „zum Vergleich, nicht herrschend“.
5. Nicht modelliert und in den Köpfen zu nennen: Zugang der Kündigung, Geschäftsstunden bei Rücknahme (§ 418 und Art 3 Abs 2 EuFrÜb).

## 5. Wo die Quellen nicht reichen

* **Keine Entscheidung** zu Fälligkeits-, Sperr- oder Kündigungsfristen nach §§ 420, 422 UGB. Die Einordnung beruht auf Gesetzestext, Bericht ETS 76 (selbst gelesen; ausdrücklich ohne Authentizität), 10 ObS 90/20p (Zweck) und der Übertragung von Nr 9 bis 11 auf Lagerzeit und Kündigungsfrist.
* Der Bericht nennt Mietverträge und Dienstverträge auf bestimmte Dauer (Nr 10), nicht den Lagervertrag; die Übertragung ist naheliegend, aber meine. Dass **eine Kündigungsfrist** (Zeitraum zwischen Erklärung und Wirkung) in Österreich als Zeitablauf ohne Verschiebung gilt, belegt am deutlichsten 4 Ob 18/75 (AngG, dort durch zwingendes Recht begründet) und, sehr alt, RS0024393 (nur Rechtssatz, Volltext nicht im RIS). Die AngG-Entscheidungen gelten gerade **wegen** des Gesetzes; sie sind keine Aussage zur dispositiven Lage im UGB.
* **Lehre** (Reischauer/Rummel-Lukas § 902, Kolmasch Zak 2014/452, Klang³ Aichberger-Beig, KBB, Schwimann/Kodek) nur über die OGH-Zitate gesehen, nicht eingesehen; eine ausdrückliche Stellungnahme zu Lagerfristen habe ich nicht gefunden. Die Web-Suche ergab nur jusline-Entscheidungstexte und WKO-Hinweise zu Arbeiter-Kündigungsterminen, nichts zum Lagergeschäft.
* 33 R 165/25i und die Rechtssatznummern der älteren Recherche (RS0017550 usw.) habe ich hier nicht neu im Volltext geprüft, soweit sie nicht oben als gelesen genannt sind.
* **Die Gegenmeinung des Maintainers** kann ich nicht widerlegen, wo ein Vertrag oder die AÖSp eine Rücknahme „bis zum Ende der Lagerzeit“ verlangt; dann ist es ein Leistungstermin (siehe 3.2 (b)).

## 6. Quellen

* RIS Bundesrecht: UGB §§ 416–424 (NOR40070040 bis NOR40070048), ABGB § 902 (NOR12018626), § 903 (NOR12018627), Art 5 EuFrÜb (NOR12010626).
* Erläuternder Bericht ETS 76: https://rm.coe.int/16800c96c6 (Nr 8 bis 11, 17, 25, 26, 30 gelesen).
* RIS Justiz: 10 ObS 90/20p (JJT_20200901_OGH0002_010OBS00090_20P0000_000, Rn 17 bis 25); 10 ObS 160/20g (JJT_20210226_OGH0002_010OBS00160_20G0000_000, Rn 15 bis 18); 7 Ob 157/07z (JJT_20070926_OGH0002_0070OB00157_07Z0000_000); 1 Ob 55/13i (JJT_20130411_OGH0002_0010OB00055_13I0000_000); 4 Ob 18/75 (JJT_19750422_OGH0002_0040OB00018_7500000_000); 1 Ob 299/98x (Aufkündigung, Räumungstermin, nicht tragend); Rechtssätze RS0017537, RS0017541, RS0028167, RS0028862, RS0116194, RS0117587, RS0024393 (2 Ob 39/55), RS0062432 (HGB § 417, § 422 Abs 2, nicht zum Fristende).
