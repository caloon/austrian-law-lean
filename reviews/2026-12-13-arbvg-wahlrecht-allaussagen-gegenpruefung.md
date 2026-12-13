# Gegenprüfung: ArbVG Betriebsratswahl, Allaussagen (AustrianLawLean/ArbVG/WahlrechtAllaussagen.lean, Fragen/Betriebsratswahl.lean)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` durch einen unabhängigen Reviewer (zweites Modell, ohne Kenntnis der Begründungen des Autors). Gegenstand: das neue Modul mit 354 Zeilen, die Fragendatei mit 47 Zeilen, und die Definitionen in `AustrianLawLean/ArbVG/Wahlrecht.lean`, `ArbVG/Betriebsrat.lean` und `Grundlagen/Datum.lean`, soweit die Sätze sie verwenden. Es wurde nichts gebaut, nichts geändert und nichts aus dem RIS neu abgerufen; geprüft wurde gegen `.ris-cache` (vorhanden: § 52 `NOR40229115`, § 53 `NOR40123091`, § 55 `NOR40123092`, § 62 `NOR12097030`, § 108 BAO `NOR12043881`, § 33 AVG `NOR40095824`).

## Zählung

| Klasse | Bedeutung | Anzahl |
|---|---|---|
| 1 | Modell falsch gegenüber Gesetz | 0 bestätigt (siehe K2-1, kann bei Bestätigung dorthin wechseln) |
| 2 | Aussage falsch oder irreführend | 1 |
| 3 | Lücke | 4 |
| 4 | Stil | 8 |

## Ergebnis in Kürze

* Die Ungleichungsrichtungen der Sätze zu Unterschriften, Mono­tonie, Wahlvorschlag, § 62-Indiz und Sechsmonatsfrist stimmen mit den Docstrings überein. Die Rundung ist sauber: `n / 2` wirkt nur auf gerade Zahlen `2·m`, Nat-Subtraktion tritt nur mit `soll ≥ 1` auf. Die Beispiele und Fragen-Antworten stimmen mit den Entscheidungsfunktionen überein.
* Die Mitgliederzahl (`mitgliederzahl`: 5–9 → 1, 10–19 → 2, 20–50 → 3, 51–100 → 4) stimmt mit § 50 Abs 1 ArbVG (Auszug in `ArbVG/Betriebsrat.lean`) überein.
* Der Wortlaut von § 52 Abs 1, § 53 Abs 1, 3, 5, § 55 Abs 4 und § 62 stimmt mit den Zitaten im Cache überein.
* Der eine substantielle Befund betrifft die Zählung der Sechsmonatsfrist um einen Tag (K2-1). Er berührt alle Sechsmonats-Sätze und die Antworten der ersten Frage.

## Klasse 2

### K2-1: Sechsmonatsfrist zählt den Ausschreibungstag als erfüllt; die zitierte Fristregel verlangt Ablauf des Tages

* **Ort:** `ArbVG/WahlrechtAllaussagen.lean` Z. 177–184 (`sechsMonate_iff_tage`, Vergleich `≤`), Z. 186–198 (`sechsMonate_unter_181`), Z. 200–207 (`sechsMonate_ab_184`), Beispiele Z. 229–243; `Fragen/Betriebsratswahl.lean` Z. 14–19 (Antwort „ja am 31. Juli“), Befund Z. 85–88 der Fragendatei und Kopf von `ArbVG/Wahlrecht.lean` Z. 139–141; Monatsregel in `Grundlagen/Datum.lean` Z. 252–257.
* **Behauptung:** Ein Kandidat mit Beginn 31. Jänner ist am 31. Juli „seit sechs Monaten“ beschäftigt (181 Tage). Die Untergrenze 181 und die Obergrenze 184 Tage werden als „Monatsregel des § 32 Abs 2 AVG“ bezeichnet.
* **Tatsächlich bewiesen:** `plusMonate(Beginn, 6) ≤ Ausschreibung`, also gilt der Tag „sechs Monate nach Beginn“ schon am selben Tag als erfüllt. Das ist ein inklusiver Vergleich, und die Zählung der Tage ist korrekt (Tageszahlen in `Datum.toTag`).
* **Zitierte Rechtsnorm:** Die Monatsregel in § 108 Abs 2 BAO (im Cache, `NOR12043881`) lautet: „Nach Wochen, Monaten oder Jahren bestimmte Fristen enden mit dem Ablauf desjenigen Tages … der durch seine Benennung oder Zahl dem für den Beginn der Frist maßgebenden Tag entspricht.“ Nach § 108 Abs 1 BAO wird der Anfangstag bei Tagesfristen nicht mitgerechnet. Die Fristende-Regel ist also „Ablauf“, nicht „Beginn des Tages“. Eine Frist ab 31. Jänner endet nach dieser Regel mit Ablauf des 31. Juli. Der Wortlaut „seit mindestens sechs Monaten“ (§ 53 Abs 1 Z 2 ArbVG) entscheidet nicht selbst, welche Regel gilt; der Modul-Kopf sagt das selbst (Lesart).
* **Konsequenz bei Anwendung der Ablauf-Regel:** Wählbar wäre der Kandidat frühestens am 1. August (nicht am 31. Juli); die Schranken für sechs Monate wären 182 und 185 Tage statt 181 und 184. `sechsMonate_unter_181`, `sechsMonate_ab_184`, die Beispiele und die Antworten der Frage 1 (nein am 30. Juli, ja am 31. Juli) verschöben sich entsprechend.
* **Was fehlt:** § 32 AVG ist nicht im Cache, daher ist der Wortlaut von § 32 Abs 1 AVG (Anfangstag nicht mitgerechnet) hier nicht gegengeprüft. Ob § 32 AVG für eine Beschäftigungsdauer überhaupt gilt, ist laut Modul ungeklärt (§ 169 ArbVG); das Modul erwähnt § 32 Abs 1 nicht. Die Lesart ist als Lesart gekennzeichnet, aber die Antwort „ja am 31. Juli“ wird als Ergebnis präsentiert.
* **Vorschlag:** Die Monatsregel an § 32 Abs 1 und 2 AVG im RIS nachlesen. Bis dahin die Antwort der Frage 1 als Lesart mit beiden Ergebnissen ausweisen („nach der Tagesregel ab 31. Juli, nach der Ablauf-Regel ab 1. August“). Entweder einen Äquivalenzsatz für die strikte Variante (`plusMonate 6 < Ausschreibung`) ergänzen oder die Grenzen in den Docstrings als Lesart kennzeichnen. Kann das nach Prüfung im RIS bestätigt werden, wird der Fund Klasse 1.

## Klasse 3

### L3-1: Feldbeschreibung „Organmitglied“ enger als § 53 Abs 3 Z 2

* **Ort:** `ArbVG/Wahlrecht.lean` Z. 132–133 (Feld `angehoerigerEinesOrganmitglieds`, nicht im Diff, aber Grundlage von `wahlbar_ausgeschlossen`, Z. 253–257).
* **Befund:** Die Beschreibung lautet „Ehegatte oder Verwandter ersten Grades eines Organmitglieds“. § 53 Abs 3 Z 2 (Cache `NOR40123091`) nennt Ehegatten **oder eingetragene Partner** von Organmitgliedern sowie Personen, die im ersten Grad **verwandt oder verschwägert** sind. Das Lean-Feld ist ein Bool-Eingabewert, der Satz `wahlbar_ausgeschlossen` ist daher für das Feld richtig. Wer Schwiegereltern oder eingetragene Partner korrekt eintragen soll, erfährt es aus dem Feld nicht.
* **Vorschlag:** Beschreibung an den Wortlaut angleichen. Die Lücke für das Modul hier: Der Satz „Angehöriger … ist nicht wählbar“ im Docstring gilt nur, wenn der Aufrufer das Feld nach dem Wortlaut setzt.

### L3-2: Unterstützungsunterschriften: Wahlberechtigung wird nicht geprüft

* **Ort:** `WahlrechtAllaussagen.lean` Z. 120–123, 124–131, 156–161.
* **Befund:** § 55 Abs 4 Satz 2 verlangt Unterschriften „von mindestens doppelt so vielen wahlberechtigten Arbeitnehmern“. Das Modell kennt nur die Zahl `u` (Unterschriften anderer Arbeitnehmer) und zählt keine Wahlberechtigung. Der Docstring von `wahlvorschlag_iff` sagt „von anderen wahlberechtigten Arbeitnehmern“, als wäre das Modell dafür verantwortlich. Die Sätze gelten nur, wenn der Aufrufer `u` bereits auf Wahlberechtigte beschränkt hat.
* **Vorschlag:** Im Docstring ausweisen, dass `u` die Zahl der gezählten wahlberechtigten Unterschriften ist (Eingabe-Annahme). Die Frage 2 (Z. 29–31) ist davon nicht betroffen, weil dort die Unterschreibenden als wahlberechtigt angenommen werden.

### L3-3: Rechtssatz-Zitate nicht im Cache

* **Ort:** `Fragen/Betriebsratswahl.lean` Z. 39–42 („Der OGH sagt in RS0050976: …“) und Z. 52 (RS0050976), Z. 64–65 in der Spannung der Wahlrecht-Datei; RS0120847 in `Fragen` Z. 49–51 (Quelle in `ArbVG/Wahlrecht.lean`).
* **Befund:** Beide Rechtssätze sind im `.ris-cache` nicht vorhanden (Suche nach RS-Nummer und nach dem Satzanfang ohne Treffer). Die Zitate sind darum hier nicht am Wortlaut geprüft. Das Modell stützt darauf die Antwort „ja bei zwei Mitgliedern“ (Frage 3). Der Befund ist nur gut, wenn der Satz im RIS genauso steht; bei Abweichung wird der Fund Klasse 2.
* **Vorschlag:** RS0050976 und RS0120847 im RIS nachlesen und den Wortlaut an die Quelle anpassen, bevor die Antwort öffentlich bleibt.

### L3-4: Ausgang „nein“ von `endetVorzeitig` ohne Beispiel in diesem Modul

* **Ort:** `WahlrechtAllaussagen.lean` Z. 292–297 (Beispiel zeigt `ja` und `offen`, nicht `nein`).
* **Befund:** `endetVorzeitig_nein_iff` ist nicht leer, aber in diesem Modul wird der Ausgang `nein` nicht vorgeführt. In `Wahlrecht.lean` steht ein `keinGrund`-Fall (`taetigkeitEndet … = nein`), der den Ausgang belegt, aber nicht über dieses Modul.
* **Vorschlag:** Ein Beispiel `endetVorzeitig keinGrund = nein` ergänzen.

## Klasse 4

* **T4-1 (Z. 186–188):** „181 Tage kommen bei einem Beginn am 31. Jänner bis 31. Juli vor“ ist missverständlich. 181 Tage gibt es für den 31. Jänner (Ende 31. Juli), aber für einen Beginn am 31. Juli sind es 184 Tage. Besser: „bei Beginn am 31. Jänner (Monatsende-Klemmung ausgenommen)“ oder ein Beispiel.
* **T4-2 (Z. 238–243):** Der Gegenbeispiel-Kopf sagt „einen Tag später (184 Tage) erfüllt“; das Beispiel selbst beweist nur die 183-Tage-Seite. Die 184-Tage-Seite steht im Beispiel Z. 232–235 (1. September 2027), also im Kopf verweisen oder ergänzen.
* **T4-3 (Z. 348–352 und Z. 339–342):** Der Docstring nennt „Nach der Lesart … liefert das Indiz bei einem Mitglied ja“. Bei einem Sollmitglied folgt `ja` aus dem Wortlaut (2·0 < 1), nicht aus der Lesart. Das Ergebnis ist richtig, die Zuordnung ist unscharf.
* **T4-4 (Z. 26–28, Kopf):** „Alle Sätze betreffen … die dort genannten Lesarten“ ist zu weit. Die Sätze zu Wahlrecht (Z. 48–68), Unterschriften (Z. 78–118) und Ausschluss (Z. 253–257) hängen nicht von einer Lesart ab.
* **T4-5 (Z. 276–290):** `endetVorzeitig_ja_iff` und `endetVorzeitig_nein_iff` sind Entfaltungen der Definition der Verknüpfung und als „Satz (§ 62 Z 1 bis 7)“ bezeichnet. Der Kopf nennt sie zwar „Rechenregel der Verknüpfung“, die Docstrings nicht. Die Zuordnung der Felder zu den Ziffern 1 bis 7 beweist der Satz nicht, sie folgt aus den Feldnamen. Labels angleichen.
* **T4-6 (Z. 120–123, Zitat im Kopf Z. 15–16):** Die Abrundung der Hälftezahl ist Satz 5 des § 55 Abs 4, die Zitate sagen „Satz 2 bis 4“. Die Lean-Definition nutzt `n / 2` (Abrundung), das Zitat deckt sie nicht ab.
* **T4-7 (Fragen Z. 27–28):** „alle drei Kandidaten“ verwendet die Umgangssprache. Das Gesetz (§ 55 Abs 4) spricht von Wahlwerbern; die Antwort ab Z. 29 nennt sie richtig.
* **T4-8 (Fragen Z. 40, „Ja bei zwei Mitgliedern“):** Die Antwort beantwortet „ist er funktionsunfähig?“ mit „Ja“, gemeint ist aber das Indiz `ja` (Lesart). Die Antwort sagt danach selbst, dass die Tätigkeitsdauer damit nicht beendet ist; die Formulierung „Ja“ sollte „Indiz: ja“ lauten.

## Geprüft ohne Fund

* Richtung aller Ungleichungen: `unterschriften_mono` (n ≤ m ⇒ u ≤ v), `wahlvorschlag_mono`, `sechsMonate_mono_beginn` (b' ≤ b ⇒ erfüllt bleibt erfüllt), `sechsMonate_mono_ausschreibung`, `indiz_ja_iff` (2v < soll), `indiz_ab_drei_mitgliedern` (offen ⇔ soll ≤ 2v). Die Hypothese `3 ≤ soll` in `indiz_ab_drei_mitgliedern` ist nötig (bei soll = 2, v = 1 wäre sonst die Aussage falsch) und steht da.
* Wahlvorschlag: `wahlvorschlag_iff` (u ≥ m und u + w ≥ 2m) ist äquivalent zu `2m ≤ u + min(w, m)`. Das Beispiel (20 Arbeitnehmer, 3 Mitglieder) rechnet richtig.
* Mindest- und Höchstwert der Sechsmonatsfrist: 181 (31. Jänner ⇒ 31. Juli) und 184 (31. Juli ⇒ 31. Jänner) gegen `monateUntergrenze`/`monateObergrenze` nachgerechnet; die Schranken sind für sechs Monate scharf.
* Fragen Betriebsratswahl, Antworten: Frage 1 (Nein/Ja) stimmt mit `frage_kandidatur_sechs_monate`; Frage 2 (Nein, Ja, drei weitere Unterschriften) stimmt mit `frage_wahlvorschlag_kandidaten_unterschreiben`; Frage 3 (Ja/offen/ja) stimmt mit `frage_betriebsrat_ein_mitglied_weg`.
* Keine Namen von Privatpersonen in Modul, Fragen oder Bericht.
* Keine `sorry`, `axiom`, `native_decide` in den beiden Dateien; die Beweise sind `decide`, `omega`, `simp`.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Was geschah |
|---|---|
| K2-1 | Kein Modellfehler im neuen Modul: die Zählung (Beginntag zählt mit, Monatsregel wie § 902 Abs 2 ABGB / § 32 Abs 2 AVG) ist die ausdrücklich markierte Lesart von `ArbVG/Wahlrecht.lean`; das Gesetz nennt keine Zählregel. Die Antwort der ersten Frage nennt jetzt die strengere Lesart (Ablauf des Tages: 1. August, Schranken 182/185 Tage) und dass das Modell ihr nicht folgt. Klasse 1 nicht bestätigt. |
| L3-2 | Docstring von `wahlvorschlag_iff`: `u` zählt nur Wahlberechtigte (Eingabe-Annahme). |
| L3-4 | Beispiel `endetVorzeitig keinGrund = nein` ergänzt. |
| T4-8 | Antwort der dritten Frage: „Indiz „ja““. |
| T4-1, T4-3, T4-5, T4-6 | In der Endprüfung nachgezogen (gleich den Funden 4.4, 4.3, 4.2 und 4.1 in `reviews/2026-12-13-arbvg-wahlrecht-allaussagen-pr.md`). |
| L3-1, L3-3, T4-2, T4-4, T4-7 | Nicht geändert: L3-1 betrifft `Wahlrecht.lean` (nicht im Diff), L3-3 die dort schon vorhandenen Rechtssatzzitate (RS-Texte nicht im lokalen Cache, vom ersten Review im RIS gelesen), T4: Prosa. |
