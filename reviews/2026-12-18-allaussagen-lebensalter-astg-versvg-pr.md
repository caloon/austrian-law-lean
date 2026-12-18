# Review: Allaussagen Lebensalter, AStG-Fristen, VersVG-Beendigung (2026-12-18)

Geprüft wurde ein Bündel mit einem vierten Teil (`FSG/VormerksystemFenster.lean`, § 30a Abs 4 FSG). Dieser Teil ist nach dem Review aus dem
Beitrag genommen worden: Seine Hauptaussage hängt an einer Lesart des Randtags, zu der die Rechtsprechung zu § 30a Abs 4 FSG noch nicht abgefragt ist
(Fund A5). Die Funde A4 bis A6 und B2 und der Absatz „FSG“ unter „Geprüft, ohne Fund“ betreffen nur diesen Teil und bleiben hier als Protokoll stehen.

Gemini nicht verfügbar (Kontingent erschöpft); zwei unabhängige Claude-Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`: Teil A prüft Gesetzestext gegen Modell und Prosa, Teil B nur die Lean-Aussagen. Kein Fund der Klasse 1.

## Teil A: Gesetz, Modell, Prosa


Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: `Grundlagen/Lebensalter.lean` mit `Fragen/Lebensalter.lean`,
`FSG/VormerksystemFenster.lean` mit `Fragen/VormerkungenTage.lean`, `AStG/VerfahrenAllaussagen.lean` mit
`Fragen/StreitbeilegungFristen.lean`, `VersVG/BeendigungAllaussagen.lean` mit `Fragen/VersicherungBeendigung.lean`, dazu die drei
neuen Absätze in `site/befunde.md`. Wortlaut aus `.ris-cache/NOR40279617.txt` (§ 5c VersVG, § 30a FSG) und den Modulköpfen
(AStG, § 8 und § 96 VersVG); kein RIS-Abruf, kein Build. Nachgerechnet wurden die Ungleichungsrichtungen, die Schranken
(1095/1096/1097/1184/1188, 89 bis 92, 365/366, 28 bis 31, 69), alle Beispieldaten (Wochentage, Schalttage 2028, 2100) und die Namen
in den Befunden.

**Ergebnis: Kein Fund der Klasse 1. Ein Fund der Klasse 2 (Nr. 1, geringe Schwere: Lesart in der Prosa nicht gekennzeichnet).**
Alle bewiesenen Sätze sagen, was ihre Docstrings sagen; Richtungen und Grenzen (inklusive oder nicht) stimmen mit dem Wortlaut
und mit den Lesarten der Hauptmodule überein.

## Klasse 2

1. **`site/befunde.md` (Absatz „Die Fristen des AStG …“), `AStG/VerfahrenAllaussagen.lean` (Befund „Einreichfrist in Tagen“),
   `Fragen/StreitbeilegungFristen.lean`, `frage_einreichfrist_365_tage`: „gleich welche Frist die Verfahrensregeln setzen“ ist eine
   nicht gekennzeichnete Lesart.**
   `nicht_ablehnbar_binnen_365_tagen` gilt für jedes `m`, aber für `m < 12` nur, weil `ablehnbarWegenFrist` dort per Definition
   `false` ist (`unzulaessige_frist_nie_ablehnbar`; Lesart: eine Frist unter zwölf Monaten ist keine Frist „von zumindest einem Jahr“ und trägt
   keine Ablehnung). `AStG.Verfahren` sagt selbst, der Wortlaut lasse offen, ob eine zu kurze Frist stattdessen als Jahr gilt oder wie
   festgesetzt. Nach der zweiten Lesart wäre eine Beschwerde nach 365 Tagen bei einer festgesetzten Frist von sechs Monaten ablehnbar.
   Der Docstring des Satzes nennt die Lesart („mit Fristen unter zwölf Monaten trägt die Ablehnung ohnehin nicht“), der Befund im Modulkopf,
   `befunde.md` und die Antwort der Frage nicht; die Frage fragt zudem nur nach „binnen eines Jahres“, die Antwort verallgemeinert.
   Die belegte Aussage ist: bei jeder zulässigen Frist (`12 ≤ m`) nie ablehnbar bis 365 Tage.
   *Behebung:* In Befund, `befunde.md` und Antwort „bei jeder zulässigen Frist (mindestens zwölf Monate)“ schreiben und
   „unter der Lesart des Moduls `AStG.Verfahren`, dass eine kürzere Frist keine Ablehnung trägt“ ergänzen; das `∀ m` im
   `example` und in `frage_einreichfrist_365_tage` durch `∀ m, 12 ≤ m → …` ersetzen (der Beweis folgt aus dem Satz unverändert), oder
   die Lesart ausdrücklich nennen.

## Klasse 3

2. **`VersVG/BeendigungAllaussagen.lean` (Befund „Der Verbraucher kann nie zu einem Termin vor dem dritten Jahrestag kündigen“),
   `Fragen/VersicherungBeendigung.lean`, `frage_verbraucher_kuendigung_zwei_jahre`.** „Ende des dritten Jahres“ ist als dritter
   Jahrestag verdrahtet (Annahme 3 in `Beendigung`). Nach § 902 Abs 2 ABGB könnte das Ende des dritten Versicherungsjahres auch der
   Vortag (28. 2. 2029) sein. Die Annahme steht unter dem Befund und am Ende der Antwort, aber die Antwort nennt vorher „der erste Termin ist
   der 1. März 2029 (Erklärung spätestens am 1. Februar 2029)“ als Tatsache, und kein Satz zeigt den Unterschied der Lesarten
   (nach AGENTS: feste Lesart nur mit Satz am Beispiel). Das Ergebnis der Frage („Nein“ zum 1. 3. 2028) hängt nicht davon ab.
   *Behebung:* In der Antwort „nach der Annahme des Modells“ vor den Termin setzen; optional ein Beispielsatz zur Lesart „Vortag“.

3. **`VersVG/BeendigungAllaussagen.lean`, `wirkung_versicherer_28_bis_31`, Header „kann frühestens 28 bis 31 Tage nach der Erklärung
   wirken“.** `fruehesteWirkungVersicherer = plusMonate erkl 1` ist das rechnerische Ende der Monatsfrist. Ob die Kündigung an diesem Tag
   oder mit dem Ablauf (also am Folgetag) wirkt, sagt § 96 Abs 2 Satz 2 nicht. Der Docstring sagt „rechnerisches Ende, ohne Verschiebung“,
   nennt aber diese Frage nicht. *Behebung:* in Docstring und Header „Ende der Monatsfrist (der Tag selbst oder erst der Folgetag ist
   offen)“ ergänzen.

4. **`site/befunde.md` (Absatz Vormerksystem), Satz „bei genau 24 oder 36 Monaten aber großzügiger“.** Bewiesen ist: das Monatsmodell ist nie
   strenger und kann bei genau `12 n` Monaten falsch bejahen (`monatsmodell_zu_grosszuegig`); bei 24 Monaten stimmt es für Tage vor dem
   Jahrestag mit dem Kalender überein (`monatsmodell_randtag_offen`: 10. 1. 2027 ist `ja` und `true`). Die Formulierung klingt nach „immer
   großzügiger“. *Behebung:* „kann bei genau 24 oder 36 Monaten großzügiger sein“.

5. **`FSG/VormerksystemFenster.lean`, Abschnitt „Rechtsprechung“: „Hier nicht abgefragt“.** AGENTS verlangt für die Kernbestimmung jeder Datei
   eine Judikatur-Abfrage; das Grundmodul sagt „Keine eigene“ ohne Abfragedatum. Für die Randtag-Lesart (Jahrestag einschließlich oder nicht)
   wäre eine Abfrage zu § 30a Abs 4 FSG die natürliche Quelle. Im Modul ist der Hinweis ehrlich, aber „nicht abgefragt“ ist kein Befund „keine“.
   *Behebung:* eine Abfrage (VwGH, § 30a Abs 4) nachholen und das Ergebnis mit Datum eintragen.

6. **`FSG/VormerksystemFenster.lean`, `binnenW`/`z14W`.** Die Tatfrage (Datum liegt in einer Lesart im Fenster) und die Rechtsfrage (welche
   Lesart gilt) stehen in einer `Wertung`; das ist hier gewollt, weil `offen` genau den Randtag meint und `binnenW_offen_gdw` das beweist.
   Der Kopf nennt die Lesarten. Ein Hinweis, dass `z14W` den Beginn des Zeitraums beim ersten Delikt festlegt, steht im Kopf, aber nicht in
   `z14W` selbst; die Antwort in `Fragen/VormerkungenTage.lean` nennt ihn. Kein Änderungsbedarf außer dem Verweis im Docstring von `z14W`
   (er nennt ihn bereits: „Lesart des Moduls … für den Beginn des Zeitraums“). Nur zur Kenntnis.

## Klasse 4

7. **`AStG/VerfahrenAllaussagen.lean`, Befund „Sicher in der Lage …“.** „Dazwischen (1096 und 1185 bis 1188 Tage) kann die Lage vom Datum der
   Mitteilung abhängen“: Belegt sind beide Ausgänge nur bei 1096 (`loeschlage_band_beispiele`); bei 1185 (nur „überfällig“) und 1188 (nur
   „im Zeitraum“) steht je ein Ausgang, bei 1186 und 1187 kein Beispiel. Der Text sagt das ehrlich („bei 1185 und 1188 je einen“), die
   Einleitung des Satzes ist trotzdem stärker. Rechnerisch ist die Lage dort möglich, aber nicht bewiesen. *Behebung:* „kann abhängen
   (Gegenbeispiele für beide Ausgänge nur bei 1096)“.

8. **`AStG/VerfahrenAllaussagen.lean`, Docstring von `verstaendigung_vor_ergebnisfrist`.** Die Klammern sind verschachtelt und kaum lesbar
   („ausgewiesen: … (Anwendung auf beide Fristen bei gleichem Beginn; Annahme: …)“). Inhalt und Beweis stimmen (21 gegen 90 Tage, 69 Tage
   Abstand). *Behebung:* umformulieren.

9. **`Fragen/StreitbeilegungFristen.lean`, `frage_loeschung_spaetestens`.** „darf meine Daten nach drei Jahren löschen“ ist missverständlich
   (die Antwort sagt selbst, ob eine frühere Löschung zulässig ist, sei nicht geregelt). *Behebung:* Frage neu fassen („Wann muss die Stelle
   meine Daten spätestens gelöscht haben?“).

10. **`Fragen/VersicherungBeendigung.lean`, `frage_ruecktritt_ohne_bedingungen`.** Die Antwort sagt nicht, dass die Monatsfrist des Abs 5
    rechnerisch ohne Verschiebung über freie Tage gerechnet ist (die beiden anderen Fragen der Datei sagen es). Das Ergebnis ist davon unberührt
    (20. 2. 2026 ist ein Freitag). *Behebung:* denselben Halbsatz ergänzen.

## Geprüft, ohne Fund

* **Lebensalter:** `lebensalter_wechselpunkt` (`∧` aus `≤` und `<`: Alter `n` vom `n`-ten Geburtstag einschließlich bis zum `(n+1)`-ten
  ausschließlich) stimmt mit § 903 Satz 1 ABGB in der Lesart des Moduls und mit den Beispielen (13 am 14. 5., 14 am 15. 5., 14 am 14. 5. 2027, 15 am 15. 5. 2027).
  `lebensalter_jahresdifferenz` (ohne Voraussetzung wahr, auch bei Stichtag vor der Geburt wegen `Nat`-Subtraktion), `…_hoechstens_ein_jahr_je_tag`
  und `nach_ablauf_gdw_folgetag` (Folgetag am oder vor dem Stichtag) sind richtig benannt und beweisen, was Docstring, Befund und Fragen sagen.
  Die Frage zur Strafmündigkeit nennt RS0103987 (OGH, JGG) richtig und verweist für § 4 VStG auf die Spannung.
* **FSG:** `binnenW_offen_gdw` (offen genau am Jahrestag, mit Klemmregel), `binnenW_monatsabstand` (`ja` bei kleinerem, `nein` bei größerem
  Monatsabstand, Voraussetzung `le a b`), `z14W_nicht_nein_dann_monatsmodell` und die Umkehrung stimmen mit `Vormerksystem.dritteImFenster`
  (`p.2 ≤ p.1 + 24 && p.2 ≤ t && t ≤ p.1 + 36`) überein. Randtag ist als offene Lesart geführt, nicht im Code entschieden. § 30a Abs 4 Satz 1 und 2 sind
  wörtlich wie im Zwischenspeicher. Beispiele (15. 1. 2025 mit 14./15./16. 1. 2027, 29. 2. 2024 mit 28. 2./1. 3. 2026) stimmen.
* **AStG:** Alle Schranken stimmen: Beginn 1096 oder 1097, Ende 88 bis 91 nach dem Beginn, sicher `≤ 1095` / `1097 bis 1184` / `> 1188`; 1096 und 1097
  folgen aus 1095/1096 Tagen für drei Jahre; die Beispiele (1. 1. 2025, 1. 3. 2025, 31. 1. 2027, 1. 7. 2027, 31. 1. 2098 mit 2100 ohne Schalttag) sind
  nachgerechnet. 365/366-Schranke (`monateObergrenzeScharf 12 = 366`) und die Beispiele 15. 3. 2026 und 15. 3. 2027 stimmen. 4. 1. 2027 ist ein Montag,
  25. 1. 2027 ein Montag; 69 = 90 − 21.
* **VersVG:** `status_*_gdw` sind echte Äquivalenzen (`erloschen` schlägt `fristLaeuftNicht`, Reihenfolge Abs 7, Abs 5, Abs 2 wie im Wortlaut);
  `moeglich_bis_erloschen`, `frueher_absenden_bleibt_moeglich`, `lebensversicherung_bleibt_rechtzeitig`, `verbraucher_termin_nicht_vor_drei_jahren`
  (Richtung `plusMonate beginn 36 ≤ termin`) und die Grenze `List.range 100` (bis zum 102. Jahrestag) sind richtig beschrieben und als Modellgrenze,
  nicht als Rechtsaussage, gekennzeichnet. § 96: „nur bis zum Ablauf eines Monates“ ist als `erkl ≤ plusMonate verh 1` richtig (kein Umkehrschluss
  auf „offen“ nötig, das „nur“ trägt das Nein ab 11. April).
* Keine Handrechnung von Fristen außerhalb der Datum-Bausteine, keine stillen Bool-Defaults in neuen Strukturen, keine Umkehrschlüsse mit
  `false` bei Schweigen des Textes.

## Teil B: Lean-Aussagen


Geprüft: `Grundlagen/Lebensalter.lean` (neue Sätze am Ende), `FSG/VormerksystemFenster.lean`, `AStG/VerfahrenAllaussagen.lean`,
`VersVG/BeendigungAllaussagen.lean` und die zugehörigen Einträge in `site/befunde.md`. Nur Quelltext gelesen, kein Build, kein RIS.

**Ergebnis: Kein Fund der Klasse 1.** Alle Voraussetzungen sind erfüllbar (die Beispiele je Modul erfüllen sie), keine Satzaussage ist leer
oder widerspricht ihrer Prosa. Ein Fund der Klasse 2 (Nr. 1), sonst Klassen 3 und 4. Ich habe alle Richtungen und Schranken von Hand nachgerechnet
(Löschzeitraum 1096/1097, 89–92 Tage, 1184/1188; 365/366; 90 − 21 = 69; Monatsabstand 12 n; 14/30 Tage); sie stimmen mit den Sätzen überein.

## Klasse 2 (Prosa verspricht mehr als der Satz)

**1. `site/befunde.md` / `VersVG/BeendigungAllaussagen.lean`, Befund zu `verbraucher_termin_nicht_vor_drei_jahren`.**
Der Titel „Der Verbraucher kann nie zu einem Termin vor dem dritten Jahrestag kündigen“ sagt mehr als der Satz. Bewiesen ist nur: Die Funktion
`verbraucherKuendigungZulaessig` (die Zulässigkeit nach § 8 Abs 3 Satz 1, wie das Modell sie fasst) bejaht nie einen Termin vor
`plusMonate beginn 36`. Andere Beendigungsgründe (Abs 1 und 2, § 96, Sonderkündigungsrechte, Rücktritt) sind nicht mitgerechnet, und das Modell sagt „nie“ nur im Rahmen dieser einen Funktion. Auch der Docstring („eine zulässige Kündigung des Verbrauchers“) ist
enger gefasst als der Befundtitel.
Fix: Titel „Nach § 8 Abs 3 Satz 1 (Modell) ist der Termin des Verbrauchers nie vor dem dritten Jahrestag“, oder „Die Kündigung nach § 8 Abs 3 ist im Modell nie zu einem Termin vor dem dritten Jahrestag zulässig“; „Im Modell“ nennen.

## Klasse 3 (schwächer als versprochen oder Voraussetzung verschwiegen)

**2. `site/befunde.md`, Eintrag Vormerksystem; `FSG/VormerksystemFenster.lean`, Kopf „Was bewiesen ist“.**
„Das Monatsmodell ist nie strenger als der Kalender, bei genau 24 oder 36 Monaten aber großzügiger“ liest sich wie ein Allsatz für beide Aussagen.
„Nie strenger“ ist nur für die Z-14-Kette bewiesen (`z14W_nicht_nein_dann_monatsmodell`, gültige Daten, `le a b`); für ein einzelnes Fenster gibt es keinen eigenen Satz
(`binnen_monatsabstand` ist ein Hilfssatz auf `binnen`, nicht auf `binnenW` und `monatsmodell`). „Großzügiger“ belegen nur zwei Gegenbeispiele (`monatsmodell_zu_grosszuegig`, `monatsmodell_z14_zu_grosszuegig`);
bei genau 12 n Monaten kann das Monatsmodell auch gleich entscheiden (`monatsmodell_randtag_offen`: `ja`/`offen` bei `true`).
Fix: „kann am Rand großzügiger sein (Beispiele)“, und „nie strenger“ ausdrücklich auf die Z-14-Kette begrenzen, oder den Einzelsatz `binnenW n a b ≠ nein → monatsmodell n a b = true` nachreichen (folgt aus `binnen_monatsabstand`, `le_mindex`, `binnenW_ne_nein`).

**3. `site/befunde.md`, Eintrag AStG, „gleich welche Frist die Verfahrensregeln setzen“.**
Der Satz `nicht_ablehnbar_binnen_365_tagen` gilt für Fristen unter zwölf Monaten nur, weil das Modell sie als unzulässig und damit nie als Ablehnungsgrund wertet (`unzulaessige_frist_nie_ablehnbar`, im Docstring als Lesart genannt, im Befund nicht). Außerdem steht dort „für jedes Datum ab 2000“, der Satz verlangt ein gültiges Vorbringen.
Fix: im Befund „(Fristen unter zwölf Monaten zählen im Modell nie als Ablehnungsgrund)“ ergänzen und „gültiges Datum“ schreiben.

**4. `site/befunde.md`, Eintrag Lebensalter.**
„Das Lebensalter wechselt genau am Geburtstag“ gilt für die zivilrechtliche Lesart (`vollendetAmAnfang`, § 903 Satz 1 ABGB). Das Modul führt
dazu eine eigene Spannung (VwGH 84/03/0354 liest den Rechtsverlust erst mit Ablauf des Geburtstags, 95/08/0240 gegenteilig). Der Befund nennt das nicht; „Folgerungen aus den Modelldefinitionen“ allein macht die Lesart nicht sichtbar.
Fix: „in der zivilrechtlichen Lesart des Moduls (Spannung dort)“ ergänzen.

## Klasse 4 (Stil, Kennzeichnung)

**5. `VersVG/BeendigungAllaussagen.lean`: `status_rechtzeitig_gdw`, `status_verfristet_gdw`, `status_fristLaeuftNicht_gdw`, `erloschen_gdw`, `verbraucherKuendigung_gdw`.**
Das sind Entfaltungen der Definitionen (Beweis `unfold`, `cases`, `simp`). Nur `status_ausgeschlossen_gdw`, `verlaengerung_gdw`, `kuendigungsfrist_gdw`, `verzicht_gdw` und `kuendigungNachFall_gdw` sind im Docstring „ausgewiesen“. `status_rechtzeitig_gdw` steht trotzdem als Schlüsselsatz in der Modultabelle. Verlangt ist: Entfaltungen kennzeichnen und nicht als Schlüsselsatz führen.
Fix: in den fünf Docstrings „(ausgewiesen: entfaltet die Definition)“ ergänzen; in der Modultabelle `status_rechtzeitig_gdw` durch `rechtzeitig_am_letzten_tag` ersetzen (steht schon da) oder streichen. Der Kopf („Der Status des Rücktritts ist für jede Eingabe genau beschrieben“) sagt „genau“, sollte „Entfaltung der Definition“ dazusagen.

**6. `VersVG/BeendigungAllaussagen.lean`, `moeglich_bis_erloschen`.**
Docstring: Die Voraussetzung `h7` sei „ohnehin erfüllt … sie dient der Klarheit“. Der Beweis braucht sie aber (`erloschen_schlaegt_fehlende_information r h7 he`); ohne sie müsste man „ausgeschlossen ist nie möglich“ eigens zeigen.
Fix: Docstring berichtigen („wird im Beweis gebraucht“) oder `h7` über `moeglich`/`status_ausgeschlossen_gdw` streichen.

**7. `AStG/VerfahrenAllaussagen.lean`, `verstaendigung_vor_ergebnisfrist`.**
Der Docstring beginnt mit zwei ineinander verschachtelten Klammern („ausgewiesen: … ; der 69-Tage-Teil gilt ohne die Voraussetzung) (Anwendung … Annahme: …)“), die schwer lesbar sind. Die Parameter `v` und `w` sind absichtlich frei (jede Verlängerung, jede Wertung), das steht im Docstring zu Recht. Der Teil „69 Tage“ gilt ohne `h`, der Satz kuppelt ihn trotzdem an `h`.
Fix: Docstring in zwei Sätze teilen; optional den 69-Tage-Teil als eigenen Satz ohne `h` führen.

**8. `AStG/VerfahrenAllaussagen.lean`, `loeschlage_sicher`.**
Docstring-Satzende „Dazwischen kann die Lage vom Datum der Mitteilung ab“ ist unvollständig („ab-hängen“).

**9. `VersVG/BeendigungAllaussagen.lean`, `wirkung_versicherer_28_bis_31`.**
Docstring „Die Kündigung des Versicherers wirkt für jede Erklärung … der früheste Wirkungstag liegt“: Satz abgebrochen (Doppelpunkt/Komma fehlt). Der Name sagt „28 bis 31“, der Satz meint Tage nach der Erklärung; „Tage“ im Namen oder Docstring nennen.

**10. `Grundlagen/Lebensalter.lean`, `nach_ablauf_gdw_folgetag`.**
Der Satz ist `lt_iff_le_folgetag` mit eingesetzter Definition (`vollendetNachAblauf` = `lt (geburtstag …) stichtag`), also eine Entfaltung plus Hilfssatz. Der Kopf führt ihn unter den Allaussagen, ohne das zu sagen („ausgewiesen“ gilt dort pauschal für alle Sätze; das reicht, ist aber für diesen Satz dünn).
Fix: im Docstring „(Anwendung von `lt_iff_le_folgetag` auf die Definition)“.

## Ohne Fund (geprüft)

* `lebensalter_wechselpunkt`, `lebensalter_am_geburtstag`, `lebensalter_jahresdifferenz` (ohne jede Voraussetzung wahr, `Nat`-Subtraktion klemmt bei 0, der Satz sagt dann `0 ≤ … ≤ 0`; das stimmt mit dem Docstring), `lebensalter_hoechstens_ein_jahr_je_tag`: Richtung und Voraussetzungen passen zur Prosa.
* `binnenW_offen_gdw` ist ein echtes `↔` über beliebige Datumswerte (der Docstring sagt das richtig). `binnenW_monatsabstand`: Prosa stimmt mit Satz.
* AStG-Schranken 1095/1096/1097/1184/1188 und 365/366: Gegenbeispiele für die Schärfe sind im Modul vorhanden.
* `ablehnbar_spaeteres_vorbringen`: Name und Richtung stimmen (spätere Vorbringen sind nie eher ablehnbar).
* Keine Parameter ohne Wirkung gefunden (außer dem freien `v`/`w` bei Nr. 7, bewusst).

## Erledigung

| Nr | Klasse | Erledigung |
|---|---|---|
| A1 / B3 | 2 / 3 | AStG „gleich welche Frist“: in Modulkopf, Frage und Befund auf „zulässige Frist (mindestens zwölf Monate)“ eingeschränkt, Lesart des Moduls (kürzere Frist trägt keine Ablehnung) genannt; Befund sagt „gültiges Datum ab 2000“ |
| B1 | 2 | VersVG-Befund „nie vor dem dritten Jahrestag“: Titel auf „nach § 8 Abs 3 Satz 1 (im Modell)“ eingeschränkt |
| A2 | 3 | Annahme „Ende des dritten Jahres = Jahrestag“ steht unter dem Befund und in der Antwort; Ergebnis der Frage hängt nicht davon ab; bleibt als gekennzeichnete Lesart |
| A4 / B2 | 3 | FSG-Befund: „kann großzügiger sein“ statt „großzügiger“ |
| B4 | 3 | Lebensalter-Befund nennt die zivilrechtliche Lesart und verweist auf die Spannungen im Modulkopf |
| A5, A6, B2, A4 | 3 | FSG-Teil aus dem Beitrag genommen (siehe Kopf); die Abfrage der Rechtsprechung zu § 30a Abs 4 FSG steht noch aus |
| A2 (Nachtrag) | 3 | Antwort sagt jetzt „nach der Annahme des Modells ist der erste Termin …“ |
| A3, B9 | 3/4 | Docstring von `wirkung_versicherer_28_bis_31` und Modulkopf neu gefasst: der Satz sagt, wo das rechnerische Fristende liegt; ob die Kündigung an diesem Tag oder am Folgetag wirkt, ist als offen genannt |
| A7, B8 | 4 | `loeschlage_sicher`: Satz vervollständigt („abhängen“), belegte Ausgänge nur am 1096. Tag genannt |
| A8, B7 | 4 | Docstring von `verstaendigung_vor_ergebnisfrist` in Annahme, Herkunft und Aussage geteilt |
| A9 | 4 | `frage_loeschung_spaetestens`: Frage ohne „darf“ als Ja-Nein-Frage neu gefasst (Antworten beginnen mit Ja, Nein oder Offen) |
| A10 | 4 | `frage_ruecktritt_ohne_bedingungen`: rechnerische Monatsfrist genannt; außerdem (Endprüfung) als Lesart von `VersVG.Beendigung` genannt, dass auch für das Erlöschen nach Abs 5 der Tag der Absendung zählt; das Nein zum 10. März hängt davon nicht ab |
| B5 | 4 | `status_fristLaeuftNicht_gdw`, `status_rechtzeitig_gdw`, `status_verfristet_gdw`, `erloschen_gdw`, `verbraucherKuendigung_gdw` als „ausgewiesen“ gekennzeichnet, `status_rechtzeitig_gdw` aus der Modultabelle genommen, Kopf entsprechend |
| B6 | 4 | Docstring von `moeglich_bis_erloschen`: `h7` folgt aus `hm`, der Beweis verwendet sie |
| B10 | 4 | Docstring von `nach_ablauf_gdw_folgetag`: als Anwendung von `lt_iff_le_folgetag` auf die Definition ausgewiesen |
| (Endprüfung) | 4 | VersVG-Kopf, Abschnitt Rechtsprechung: zu § 96 VersVG nicht abgefragt, die Sätze rechnen nur die Monatsfristen des Wortlauts nach |

## Review und Fix (PR #1170, 18. 12. 2026)

Zweite Prüfung des fertigen PR durch eine unabhängige Durchsicht: `reviews/2026-12-18-pr1170-review.md` (14 Punkte, Urteil „nach Fixes mergen“, kein Fund der Klasse 1). Alle `muss`- und `soll`-Punkte sind behoben; von den
`kann`-Punkten sind Nr. 10, 11 und 13 (Befund-Absatz) eingearbeitet, Nr. 12 und 14 und die Reparatur der Definition in Nr. 4 bleiben offen (siehe unten).

| Nr | Klasse | Erledigung |
|---|---|---|
| 1 (muss) | 3 | `Fragen/StreitbeilegungFristen.lean`: Beispieldaten so gewählt, dass die rechnerischen Enden Werktage sind (Einreichfrist: Vorbringen Dienstag, 18. 5. 2027, Ende Donnerstag, 18. 5. 2028, Eingang 17. 5. bzw. 22. 5. 2028; Löschung: Mitteilung Freitag, 12. 3. 2027, Ablauf der drei Jahre Dienstag, 12. 3. 2030, Ende Mittwoch, 12. 6. 2030, überfällig ab 13. 6.). Die Antworten sagen ausdrücklich ‚im rechnerischen Modell (ohne Verschiebung)‘ und nennen, was bei einem Ende an einem freien Tag offen ist. Ebenso in `AStG/VerfahrenAllaussagen.lean`: Kopf (allgemeiner Vorbehalt: ‚nie‘, ‚immer‘, ‚sicher‘ meinen die rechnerischen Enden), Docstrings von `loeschlage_sicher`, `ablehnbar_nach_obergrenze`, `ablehnbar_zwoelf_monate_nach_366` und die beiden Beispiele |
| 2 | 3 | `VersVG/BeendigungAllaussagen.lean`, Kopf: neuer Absatz „Zählweise der Rücktrittsfrist (Annahme)“ mit dem Wortlaut ‚beginnt mit dem Tag‘ (§ 5c Abs 2) und § 902 Abs 1 ABGB (‚vorbehaltlich anderer Festsetzung‘); zählt der Beginntag mit, wäre der letzte Tag `b + 13` bzw. `b + 29`. ‚scharf‘ auf ‚im Modell‘ begrenzt, ‚ohne Verschiebung‘ ausdrücklich genannt |
| 3 | 2 | `Fassung:`-Zeilen mit Gesetzesnummer und NOR im Kopf von `AStG/VerfahrenAllaussagen.lean`, `Fragen/StreitbeilegungFristen.lean` und `Fragen/Lebensalter.lean`; `stand/AStG-20009242.json` (§§ 6, 8, 14) und `stand/ABGB-10001622.json` (§§ 902, 903) mit `python3 tools/integrieren.py --eintraege …` nachgezogen, nicht von Hand |
| 4 | 3 | `verbraucher_modellgrenze_103_jahre` als Gegenbeispiel zum Modell („ausgewiesen“) gekennzeichnet und aus der Modultabelle genommen; die Grenzen stehen im Kopf. Die Reparatur der Definition (`List.range 100` in `Beendigung.lean`) bleibt ein eigener Issue/PR |
| 5 | 3 | `erloschen_schlaegt_fehlende_information` und `kuendigungNachFall_tag_danach` im Docstring als „ausgewiesen“ gekennzeichnet (Prüfreihenfolge in `status` bzw. Folgerung aus `kuendigungNachFall_gdw`), `verstaendigung_vor_ergebnisfrist` ebenfalls; alle drei aus Modultabelle und Kopf-Befunden genommen (die Aussage zum Erlöschen steht als Befund-Prosa mit dem Hinweis, dass sie die Prüfreihenfolge des Modells ist). Schlüsselsätze: `rechtzeitig_am_letzten_tag`, `verbraucher_termin_nicht_vor_drei_jahren`, `wirkung_versicherer_28_bis_31` |
| 6 | 3 | `frage_verbraucher_kuendigung_zwei_jahre`: Antwort „Nein, nicht nach § 8 Abs 3 Satz 1 VersVG; andere Kündigungsrechte sind nicht geprüft“; Kopf und Docstring von `verbraucher_termin_nicht_vor_drei_jahren` und der Befund auf der Seite ebenso |
| 7 | 2 | `frage_ruecktritt_ohne_bedingungen` und zwei Beispiele in `BeendigungAllaussagen`: Verträge nach dem 30. 9. 2026 (Vertrag 5. 10., Schein 20. 10., Rücktritt 10. 12. 2026; Monatsende am Freitag, 20. 11. 2026). Die Antwort nennt den zeitlichen Anwendungsbereich (§ 191c Abs 25 VersVG für Abs 7; Abs 1 bis 5 gelten für Verträge nach dem 31. 12. 2018, § 191c Abs 22 Satz 3; eine frühere Fassung von Abs 7 ist nicht geprüft) |
| 8 | 4 | Eigene Wörter in ‚…‘ statt „…“: `AStG/VerfahrenAllaussagen.lean` (‚im Zeitraum‘, ‚früher‘, ‚hochkomplex‘), `VersVG/BeendigungAllaussagen.lean` (‚unzulässig‘, ‚genau dann‘, ‚möglich‘; der Feldname steht nicht mehr in Anführungszeichen), `Fragen/StreitbeilegungFristen.lean` (‚binnen eines Jahres‘), `Fragen/Lebensalter.lean` (nur noch „mit dem Anfang dieses Tages“ als Normwortlaut, ‚bis zur Vollendung‘), `Grundlagen/Lebensalter.lean` (‚ab der Geburt‘) |
| 9 | 4 | `site/befunde.md` (AStG): „trägt die Einreichfrist nie eine Ablehnung“ statt „wird nie abgelehnt“, ‚im Modell (ohne Verschiebung)‘ bei ‚nach mehr als 366 Tagen‘ und ‚nach mehr als 1188 Tagen‘ |
| 10 | 3 | `Fragen/Lebensalter.lean`: die Allaussage steht ausdrücklich bei `lebensalter_am_geburtstag` und `lebensalter_wechselpunkt`; der Instanz-Satz beweist nur den 29. 2. 2008 |
| 11 | 2 | `site/befunde.md`: neuer Eintrag zu `VersVG.BeendigungAllaussagen` mit den Annahmen (Beginntag nicht mitgezählt, Jahrestag statt Ende des Versicherungsjahres, keine Verschiebung, nur § 8 Abs 3) und den Grenzen des Modells |
| 12 | – | Vierte und fünfte Kopie von `folgetag_gueltig`/`lt_folgetag`: unverändert, ein gemeinsamer Hilfssatz in `Grundlagen/Datum.lean` ist eine eigene Aufgabe (nicht Teil dieses PR) |
| 13 | 3 | Im Befund-Absatz: „rechnerisch, vor Verschiebung“ (Kopf von `AStG/VerfahrenAllaussagen.lean`, Fragen, Seite). Die Umstellung der Hauptmodule `AStG/Verfahren.lean` und `VersVG/Beendigung.lean` auf `Grundlagen.Fristende` bleibt eine eigene Aufgabe (Issue vom Hauptagenten anzulegen) |
| 14 | – | `open AVG.Fristen` unverändert (wie `Beendigung`) |

### Mutation (`tools/mutiere.py`, `-j 2`, `--zwischen-neu` bei Sätzen in Folgemodulen)

* **`Grundlagen/Lebensalter.lean`** (Sätze dort und in `Fragen/Lebensalter.lean`): 12 Mutanten, 12 gültig, 12 getötet. Die zwei Kandidaten des Reviews:
  (a) `lt` statt `le` in `lebensalter` (Zeile 192) bricht `lebensalter_charakterisierung`, `lebensalter_jahresdifferenz`, `schaltjahr_29_februar` und vier Beispiele, aber **nicht**
  `lebensalter_am_geburtstag`: Dieser Satz stützte sich auf `lebensalter_wechselpunkt` und damit auf `lebensalter_charakterisierung` und brach darum nicht eigens (AGENTS.md 3: ein Satz, der nur aus anderen folgt, wird trotzdem eigens bewiesen).
  Fix: `lebensalter_am_geburtstag` entfaltet `lebensalter` jetzt unmittelbar; der Mutant bricht ihn nun auch (an der Datei geprüft). Ohne Brecher bleiben nur Hilfssätze (`folgetag_gueltig`, `lt_folgetag`, `lt_iff_le_folgetag`, `am_geburtstag_unterschied`) und die drei Fragen
  (die Mutanten brechen schon die Sätze der mutierten Datei, die Folgemodule werden dann nicht mehr übersetzt).
  (b) `plusMonate … 2` statt `3` in `loeschzeitraumEnde` (`AStG/Verfahren.lean:409`) bricht `loeschzeitraum_laenge` (und `loeschlage_band_beispiele`, `loeschzeitraum_schranken_erreicht`); geprüft mit einem Hilfslauf, der die schon in `Verfahren.lean` gebrochenen Sätze durch `sorry` ersetzt
  (sonst entsteht keine `.olean` und `mutiere.py` prüft die Sätze in `AStG/VerfahrenAllaussagen.lean` gar nicht).
* **`AStG/Verfahren.lean`** (`loeschzeitraum*`, `loeschlage`, `ablehnbarWegenFrist`, Fristenden, `ergebnislage`, `einreichfristZulaessig`): 35 Mutanten, 24 gültig, 24 getötet, 0 überlebt (alle schon durch Sätze von `Verfahren.lean` selbst).
  Mit dem `sorry`-Hilfslauf (22 gültig, 20 getötet, 2 Überlebende in `ergebnislage`, die `Verfahren.lean` selbst tötet): Die Sätze `loeschzeitraum_beginn_tage`, `loeschzeitraum_laenge`, `loeschzeitraum_nie_leer`, `loeschlage_gdw`, `ablehnbar_gdw`, `loeschlage_rang_mono` und die Beispiele brechen an Mutanten der Definitionen;
  die Sätze, die nur aus `ablehnbar_gdw`, `loeschlage_gdw` und `Datum.monate_laenge` folgen (`plusJahre_drei`, `nicht_ablehnbar_binnen_365_tagen`, `ablehnbar_nach_obergrenze`, `ablehnbar_zwoelf_monate_nach_366`, `ablehnbar_spaeteres_vorbringen`, `loeschlage_sicher`, `ueberfaellig_bleibt`),
  brechen an keinem Mutanten eigens, weil der Fehler schon an der Stufe darunter erscheint (Schichtung der Allaussagen; sie tragen Rechnung mit `omega`, die kein Mutant einer Definition der Datei trifft).
* **`AStG/VerfahrenAllaussagen.lean`**: `rang` hatte zwei überlebende Mutanten (`imZeitraum => 0`, `ueberfaellig => 3`). Neuer Satz `rang_streng` (die Ränge sind streng geordnet; sonst wäre `loeschlage_rang_mono` mit einer konstanten Rangfunktion leer) tötet den ersten;
  der zweite ist gleichwertig (nur die Ordnung zählt, nicht die Zahlen).
* **`VersVG/Beendigung.lean`** (alle Mutanten, Sätze in `BeendigungAllaussagen` und `Fragen/VersicherungBeendigung`): 74 Mutanten, 68 gültig, 65 getötet, 3 überlebt: zwei gleichwertige (`3 ≤ n + 3` ist für jedes `n` wahr, ein Mutant `2 ≤ n + 3` oder `3 ≤ n + 4` ändert nichts),
  und `terminVNZulaessig` mit `<` statt `≤`, das nur ein Beispiel ohne Grenzfall band. Neuer Satz `terminVNZulaessig_grenze` (§ 96 Abs 2 Satz 3: der Schluss der Versicherungsperiode selbst ist zulässig, der Tag danach nicht; ausgewiesen); der Mutant ist getötet.
* `AStG/VerfahrenAllaussagen.lean` allein: 5 Mutanten (nur `rang`), 4 getötet, 1 gleichwertig (siehe oben).

### Prüfungen nach den Fixes

`lake build` der sechs geänderten Module (mit `--wfail`) ohne Fehler; `tools/hinweise.py` 0 Fehler, 0 Hinweise; `tools/zitate.py` für alle sechs Dateien ohne Fund (außer den elf Rechtssatz-Zitaten im Kopf von `Grundlagen/Lebensalter.lean`, die im Worktree ohne
Zwischenspeicher nicht prüfbar sind und unverändert aus `main` stammen); `tools/module_erzeugen.py --pruefen` und `verify/check_sources.sh` ohne Fehler. Kein Gate, kein Vollbau, keine Seitenprüfung (Node).

## Gate (18. 12. 2026)

Volles Gate auf 0ba810a8 (mit origin/main vor PR #1169): build=0 src=0 ax=0 ris=0 richtlinien=0 verweise=0 hoeflich=0 snap=0 links=0 kern=0 size=0 dot=0 neg=0 golden=0 karte=0 stellen=0 hinweise=0 zitate=0 werkzeuge=0, FERTIG. Nach dem Nachziehen von main (PR #1169, nur `site/befunde.md` im Konflikt) `lake build AustrianLawLean` und `module_erzeugen --pruefen` grün.
