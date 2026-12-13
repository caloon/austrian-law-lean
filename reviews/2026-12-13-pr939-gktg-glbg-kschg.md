# Review PR #939 (caterpillr): Nachtrag zu #920 (GKTG: Rundung der Bemessungsgrundlage), GlBG § 12 (Rahmen und Beweislast) und KSchG § 3 Abs 1 Satz 4 als Allaussagen

Datum: 13. 12. 2026. Methode: `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 und 2), unabhängig von den drei Reviews des Autors
(`reviews/2026-12-13-gktg-viertel-summe.md`, `…-glbg-rahmen-allaussagen.md`, `…-kschg-reihenfolge-allaussagen.md`; zur Kenntnis genommen, nicht übernommen).
Anders als die bisherigen Allaussagen-PRs (#931, #938) **ändert dieser PR zwei bestehende Definitionen** (`GKTG.Amtshandlungen.bemessungsgrundlage`, `GlBG.Rechtsfolgen.beweislast`) und trägt zwei Zeilen in `CORRECTIONS.md` ein; der Schwerpunkt liegt deshalb auf der vollständigen Liste der Ergebnisänderungen.
Stand: Branch `pr939` (Merge von `main`), Unterschied `git diff main...pr939`: `GKTG/Amtshandlungen.lean` (neue Rechnung, vier Sätze, Beispiel), `Fragen/Notargebuehren.lean` (`frage_viertel_summe`), `GlBG/RahmenAllgemein.lean` neu, `GlBG/Rechtsfolgen.lean` (`beweislast`),
`Fragen/GleichbehandlungRahmen.lean` neu (fünf Fragen), `KSchG/Reihenfolge.lean` neu, `KSchG/Ruecktritt.lean` (nur Prosa), `Fragen/Konsumentenschutz.lean`, `AustrianLawLean.lean`, `site/build.py`, `site/module.md`, `stand.json` (Eintrag KSchG § 3 mit `KSchG/Reihenfolge.lean`; `FristenÜbk Art 11` nur verschoben),
`CORRECTIONS.md` (zwei Zeilen), drei Reviews des Autors. In `AustrianLawLean/` sind nur drei Codezeilen entfernt: der alte Rumpf von `bemessungsgrundlage`, `| .ja, .ja => .nichtFestgestellt` in `beweislast` und ein Konjunkt von `beweislast_ausgaenge`; alles übrige Entfernte ist Prosa.
Gesetzestext frisch aus dem RIS (Fassung 13. 12. 2026, `tools/ris.py`): GKTG § 3, § 7, § 11, § 13 (`gktg3.txt` im Scratchpad); GlBG § 12 (Abs 1, 5, 11, 12), § 26 Abs 12; KSchG § 3 Abs 1. Rechtsprechung: `ris.py judikatur "GlBG §12"` (die Rechtssätze des Moduls `GlBG/Rechtsfolgen`), zu GKTG § 3 eine Abfrage (nur RS0006785, ohne Bezug zur Rundung),
und der Entscheidungstext **OGH 9 ObA 177/07f** (9. 7. 2008, Rechtssatz RS0123960) vom RIS gelesen (siehe 4.4; Entscheidungstext ohne ECLI im Text, daher keine ECLI zitiert).

## Gesamturteil

**Committen: ja**, mit den unten genannten Änderungen im Arbeitsbaum (kein Fund der Klasse 1 oder 2, ein Fund der Klasse 3, vier der Klasse 4, alle bearbeitet außer dem CORRECTIONS-Zusatz der Klasse 3, den die Sitzung selbst einträgt; ganzes Gate grün).
Die neuen Sätze sind echte Allaussagen (Beweise durch `omega`, `cases`, `simp`; `decide` nur in `example`, Fragen und Rechenhilfen), `Monoton` und `Exakt` sind nicht leer bewiesen, keine Bool-Voreinstellung (Ratchet 1 460 von 1 460), kein `sorry`, `axiom`, `native_decide`.
Beide Definitionsänderungen sind gewollt, als Lesart gekennzeichnet und in `CORRECTIONS.md` eingetragen. **Die Ergebnisänderungen sind vollständig bestimmt (siehe unten) und decken sich mit dem, was der PR behauptet, sind aber enger bzw. weiter beschrieben, als es die Einträge sagen:**
GKTG ändert nur Verlassenschaften mit **mindestens zwei Unternehmen**, nie nach oben, und kippt dabei auch den Entfall nach § 7 bei 40 Euro (nicht im PR erwähnt); GlBG ändert **genau eine** der neun Eingabepaare (`offen`, `ja`). Der PR enthält keine unberichtete Ergebnisänderung: weder ein Fall noch ein Schnappschuss ändert sich.

| Klasse | Zahl | Stand |
|---|---|---|
| 1 Verdrehte Ungleichung / falsche Rundungsrichtung | 0 | |
| 2 Sachlicher Widerspruch | 0 | |
| 3 Überzogene Behauptung / nicht mitbewiesen | 1 | CORRECTIONS-Zusatz als Kandidat (die Sitzung trägt ein) |
| 4 Kleinere Unschärfe | 4 | behoben |

## Vollständige Ergebnisänderungen

Methode: der Stand von `main` (Definitionen von `bemessungsgrundlage`, `beweislast`) als Geschwistermodul im Scratchpad (`Alt.lean`, `Alt2.lean`, `Bw.lean`, `Ex.lean`), `#eval`-Vergleich alt gegen neu; nichts davon liegt im Arbeitsbaum.

### GKTG `bemessungsgrundlage` (§ 3 Abs 1 Satz 3 GKTG)

* **Neue Rechnung:** `bemessungViertelcent v = 4 · aktiven + Σ max(4 · (Wert − Schulden), Wert)` (Viertelcent), `bemessungsgrundlage v = (bemessungViertelcent v + 3) / 4` (einmal aufgerundet). Alt: `aktiven + Σ unternehmenswert` mit je Unternehmen aufgerundetem Wert (`unternehmenswert` selbst ist **unverändert**).
* **Beweisbar (Sätze im Modul, danach von mir ergänzt):** neu ≤ alt für jede Verlassenschaft (`bemessungsgrundlage_hoechstens_einzeln`); Abstand höchstens drei Viertel Cent je Unternehmen (`bemessungsgrundlage_einzeln_abstand`), bei zwei Unternehmen also höchstens ein Cent; **bei höchstens einem Unternehmen identisch** (`bemessungsgrundlage_hoechstens_ein_unternehmen`, neu, 4.2). Folglich ändert sich das Ergebnis nur bei **zwei oder mehr Unternehmen** und nur, wenn die Summe der Viertel nicht auf ganze Cent aufgeht, und **nie nach oben**.
* **Messung:** 335 Unternehmenskonfigurationen (0 bis 3 Unternehmen, darunter alle Grenzwerte um 70, 110, 150, 360 usw.), je gegen 621 verschiedene Stufengrenzen (sämtliche Z 1 bis 14 in Cent plus Nachbarwerte; mit Dubletten 834), insgesamt **1 088 839 Verlassenschaften**; Beobachtet: neu > alt in **0** Fällen; abweichende Bemessungsgrundlage in **306 595** Fällen; abweichende Gebühr in **50 902** Fällen in mindestens einer der Größen `gebuehr13`, `gebuehr13Lw`, `gebuehr14`, `gebuehr14Lw`, `gebuehr13Mit7`, `tarif13`, `tarif14`, `einzelgebuehr` (alle Akte), `zuschlag21` (alle drei Stände, mit und ohne Hof).
  Die Gebühr unterscheidet sich an **551 verschiedenen Stufengrenzen**, von 40 Euro (§ 7, 4 000/4 001 Cent) über 70, 110, 150, 360 Euro, 7 000 Euro, … bis 3 627 590 Euro (362 759 000 Cent); es gibt keine Stufe unter diesen, an der alt und neu immer übereinstimmen, außer jenen, bei denen die Rundung nicht über die Grenze trägt (z. B. 10 000 000 Cent: Gebühr 2 810,80 Euro in beiden).
* **Belegte Beispiele (`vo2023`, Cent; Verlassenschaft `⟨Aktiven, [Unternehmen …], 0⟩`, Unternehmen `⟨Wert, Schulden⟩`):**

| Verlassenschaft | alt: Bemessungsgrundlage → Gebühr | neu: Bemessungsgrundlage → Gebühr |
|---|---|---|
| `⟨3501, [⟨6997,6997⟩, ⟨6997,6997⟩], 0⟩` (Beispiel des PR) | 7 001 → Z 2: 25,70 Euro | 7 000 → Z 1: 17,10 Euro |
| `⟨10999, [⟨1,1⟩, ⟨1,1⟩], 0⟩` | 11 001 → 34,10 Euro | 11 000 → 25,70 Euro |
| `⟨14999, [⟨1,1⟩, ⟨1,1⟩], 0⟩` | 15 001 → 47,00 Euro | 15 000 → 34,10 Euro |
| `⟨3999, [⟨1,1⟩, ⟨1,1⟩], 0⟩` (**nicht im PR erwähnt**) | 4 001 (über 40 Euro) → `tarif13` 17,10 Euro | 4 000 (genau 40 Euro, § 7 Entfall) → `tarif13` 0 |
| `⟨9999999, [⟨1,1⟩, ⟨1,1⟩], 0⟩` | 10 000 001 → 2 810,80 Euro | 10 000 000 → 2 810,80 Euro (Bemessungsgrundlage ändert sich, Gebühr nicht) |

* **Fälle und Schnappschüsse:** `Faelle/Verlassenschaftsgebuehr` (ein Unternehmen) unverändert (jetzt durch den Satz oben allgemein gedeckt, nicht nur durch `decide`); kein Schnappschuss unter `verify/` oder `site/` ändert sich (`verify/check_snapshots.sh` 0); `frage_viertel_summe` ist neu, keine bestehende Frage ändert die Antwort.
* **Ist die Änderung richtig?** Siehe Achse 1: Das Gesetz sagt nichts über eine Rundung der Bemessungsgrundlage; § 11 rundet nur Gebührenbeträge. Eine Rundung je Unternehmen (alt) ist durch den Wortlaut so wenig gedeckt wie eine Summenrundung, aber die exakte Summe der Viertel (ungerundet) ist dem Text am nächsten; **nur Aufrunden der Summe** erhält jeden Vergleich `≤ n` mit ganzen Cent (`bemessungsgrundlage_vergleich`). Abrunden oder kaufmännisch Runden würde z. B. 70,004 Euro (über 70 Euro, exakt) auf 70,00 Euro bringen und damit eine Grenze verfehlen. Als **Lesart** gekennzeichnet (Docstring, Frage, CORRECTIONS-Zeile).

### GlBG `beweislast` (§ 12 Abs 12 Satz 1 und 2, § 26 Abs 12 GlBG)

Neun Eingabepaare (Glaubhaftmachung × Gegenbeweis, je `ja`/`nein`/`offen`), alt gegen neu, Ergebnis `festgestellt` / `nichtFestgestellt` / `offen`:

| Glaubhaftmachung | Gegenbeweis | alt | neu | Änderung |
|---|---|---|---|---|
| nein | nein | nichtFestgestellt | nichtFestgestellt | nein |
| nein | ja | nichtFestgestellt | nichtFestgestellt | nein |
| nein | offen | nichtFestgestellt | nichtFestgestellt | nein |
| ja | nein | festgestellt | festgestellt | nein |
| ja | ja | nichtFestgestellt | nichtFestgestellt | nein (Zweig `_, .ja` fängt es ab) |
| ja | offen | offen | offen | nein |
| offen | nein | offen | offen | nein |
| **offen** | **ja** | **offen** | **nichtFestgestellt** | **ja, die einzige** |
| offen | offen | offen | offen | nein |

* **Aufrufer:** `GlBG.Rechtsfolgen` (Sätze), `GlBG/GueterRechtsfolgen.guetter_beweislast_ausgaenge` (Fall (offen, ja) kommt nicht vor), `Faelle/WohnungLokalBelaestigung.jovan_beweislast`, `Faelle/BewerbungBetriebBeendigung`, `Praxisfaelle/GlBGAlter55`, `Fragen/GlBG.frage_beweislast`, `Fragen/GleichbehandlungRahmen`: **keiner** verwendet das Paar (offen, ja) außer den neuen Sätzen. Kein Fall, keine Frage, kein Schnappschuss ändert die Antwort. Die Bool-Geschwister (`Beendigung.diskriminierungFestgestellt`, `BEinstG.festgestellt`) sind nicht berührt.
* **Ist die Änderung richtig?** Nach der Struktur »Satz 1 Glaubhaftmachung, dann Satz 2 Gegenbeweis« gibt der gelungene Gegenbeweis `nichtFestgestellt`, **gleichgültig wie die Glaubhaftmachung ausfällt** (`nein`: nie festgestellt; `ja`: Gegenbeweis entkräftet; `offen`: beide Verfeinerungen ergeben dasselbe): »Feststehend schlägt offen«. Die Struktur selbst trägt OGH 9 ObA 177/07f (4.4). Ob ein Gericht den Gegenbeweis ohne gelungene Glaubhaftmachung überhaupt prüft, ist nicht belegt: **Lesart**, ausgewiesen.

### KSchG

Keine Definition geändert (`KSchG/Ruecktritt.lean`: nur Prosa; `KSchG/Reihenfolge.lean` neu, nutzt `Grundlagen.Datum`). Kein Ergebnis ändert sich.

## Achse 1: Normtext und Zahlen gegen das RIS

* **GKTG § 3 Abs 1:** Satz 2 (Schulden mindern nicht), Satz 3 (Unternehmen: der Wert nach Abzug der Schulden, **mindestens ein Viertel** des Werts) wie im Modell (`unternehmenswertViertelcent = max (4 · (Wert − Schulden)) Wert`, Wert in Cent, Viertel im Viertelcent: Faktor 4). Einen Rundungssatz gibt es nicht. § 11 rundet nur den **Gebührenbetrag** („auf 10 Cent aufgerundet“), nicht die Bemessungsgrundlage. Dass die Grundlage in ganzen Cent geführt wird, ist Modellkonvention. Rechtsprechung: eine Abfrage zu GKTG § 3, nur RS0006785 (ohne Bezug): keine Rechtsprechung zur Rundung. Die Rundung ist als Lesart gekennzeichnet (Docstring `bemessungsgrundlage`, `frage_viertel_summe`, CORRECTIONS-Zeile).
* **GKTG § 13 Abs 1 Z 1 bis 14:** alle Stufengrenzen sind ganze Euro, daher ganze Cent; Z 1 »bis einschließlich 70 Euro« (17,10 Euro seit 2023), Z 2 »über 70 Euro« (25,70 Euro): das Beispiel `bemessung_summe_beispiel` (35,01 Euro + 2 · 17,4925 Euro = 69,995 Euro, aufgerundet 70,00 Euro, Z 1; alt 70,01 Euro, Z 2) rechnet richtig; die andere Seite (35,02 Euro, genau 70,005 Euro, aufgerundet 70,01 Euro, Z 2, 25,70 Euro) ist von mir ergänzt (4.3). § 7 (Entfall bis 40 Euro): die Grenze 4 000 Cent ist im Beispiel oben berührt, siehe 3.1.
* **GlBG § 12:** Abs 1 Z 1 »mindestens zwei Monatsentgelte«, Z 2 »bis 500 Euro«; Abs 5 Z 1 »mindestens … drei Monatsdifferenzen«, Z 2 »bis 500 Euro«; Abs 11 Belästigung »mindestens 1 000 Euro«; Abs 12 Satz 1 (Glaubhaftmachung) und Satz 2 (Gegenbeweis); § 26 Abs 12 entsprechend: wie im Modell. **Zahlen nachgerechnet:** Überschneidung Z 1 und Z 2 bis 250 Euro Monatsentgelt (2 · 25 000 = 50 000 Cent, 2 · 25 001 > 50 000 Cent), Aufstieg: `16 666` Cent (3 · 16 666 = 49 998 ≤ 50 000, 3 · 16 667 = 50 001 > 50 000; genau 500/3 Euro, daher »in ganzen Cent«); Beispiel `frage_bewerbung_mindestens`: 2 · 2 000 Euro = 4 000 Euro, 3 999,99 Euro reicht nicht; Aufstieg 300 Euro: 3 · 300 = 900 Euro, 899,99 Euro reicht nicht; Belästigung: 999,99 Euro angemessen ergibt 1 000 Euro. ✓
* **KSchG § 3 Abs 1 Satz 4:** »zwölf Monate und 14 Tage« (Issue #400: Reihenfolge der Fristberechnung ist offen; die zwei Lesarten sind `monateZuerst` und `tageZuerst`). Nachgerechnet am Beispiel: Beginn 17. 2. 2023: `monateZuerst` 2. 3. 2024 (17. 2. 2024 + 14 Tage = 2. 3. 2024, Schaltjahr 2024), `tageZuerst` 3. 3. 2024 (3. 3. 2023 + 12 Monate). Der Unterschied ist **höchstens ein Tag** und tritt nur auf, wenn der Beginn auf den 15. bis 28. Februar fällt **und** ein Schaltjahr im Beginn- oder im Folgejahr liegt; die Zählung 97 Schaltjahre je 400 Jahre · 2 · 14 = 2 716 Tage stimmt (97 · 2 · 14 = 2 716). Der Befund nennt Issue #400 richtig als offen; `KSchG/Reihenfolge.lean` behauptet nicht, welche Lesart gilt.
* **`stand.json`:** KSchG § 3 trägt jetzt `KSchG/Reihenfolge.lean`: richtig; `FristenÜbk Art 11` nur an andere Stelle der Liste gerückt, Inhalt gleich. `GlBG/RahmenAllgemein.lean` ist in `stand.json` nicht eingetragen: das Modul zitiert keinen neuen Normtext (der Kopf sagt es), die Normen stehen bei `GlBG/Rechtsfolgen`; kein Mangel.
* **Zitate:** `python3 tools/zitate.py` auf den neuen und geänderten Dateien (`KSchG/Reihenfolge.lean`, `GlBG/RahmenAllgemein.lean`, `Fragen/GleichbehandlungRahmen.lean`, `Fragen/Konsumentenschutz.lean`, `Fragen/Notargebuehren.lean`): Ausgang 0 im Arbeitsbaum. Über alle Quelldateien meldet das Programm 22 nicht gefundene Zitate: dieselben 22 in `main` und in `pr939` (bestehende Rechtssatz-Zitate, kein Beitrag dieses PR). Anführungszeichen: „…“ sollen Normwortlaut oder Rechtssätze sein, Modellbegriffe stehen in »…« (siehe 4.1).

## Achse 2: Allaussagen, Annahmen, Lesarten

* **Echte Allaussagen:** `bemessungsgrundlage_vergleich` (für jede Verlassenschaft und jede Grenze in ganzen Cent: `bemessungsgrundlage v ≤ n ↔ bemessungViertelcent v ≤ 4 · n`), `bemessungsgrundlage_hoechstens_einzeln`, `bemessungsgrundlage_einzeln_abstand`, `einstellung_z1_gdw`, `einstellung_z2_gdw`, `aufstieg_z1_gdw`, `aufstieg_z2_gdw`, `z1_z2_ueberschneiden_gdw`, `belaestigung_gdw_angemessen`, `belaestigung_monoton`, `beweislast_offen_gdw`, `abweichung_hoechstens_ein_tag` u. a. quantifizieren über beliebige `Nat`-Werte, `Wertung` und `Datum` und sind bewiesen; `decide` steht nur in den Beispielen und Fragen. Ausgewiesene Entfaltungen (`imRahmen_mindestens`, `einstellung_z1_vor`, `belaestigung_nur_vermoegen_offen`) sind als solche bezeichnet.
* **`Monoton` und `Exakt`:** `beweislast_monoton` und `beweislast_exakt` sind nicht leer: `Exakt` verlangt bei nicht entschiedenem Ergebnis **zwei entschiedene Verfeinerungen mit verschiedenem Ergebnis**; die Zeugen sind für alle Paare vorhanden, in denen `beweislast` `offen` bleibt (`ja`/`offen`, `offen`/`nein`, `offen`/`offen`), und von mir nachgeprüft. Wäre `(offen, ja) = offen` geblieben, wäre `Exakt` unbeweisbar (beide Verfeinerungen ergeben `nichtFestgestellt`): das ist der Auslöser der Korrektur, und die Korrektur ist logisch notwendig, nicht nur Geschmack.
* **Keine Bool-Voreinstellung:** kein neues `structure`, keine Voreinstellung `: Bool := …` (Ratchet 1 460 von 1 460, `python3 verify/kernlogik.py` Ausgang 0, eine bekannte Warnung `KMG/Prospektverfahren.lean`). Kein `sorry`, `axiom`, `native_decide`.
* **Richtungstest:** `belaestigung_monoton` (höherer angemessener Betrag senkt nie die Entschädigung; unter 1 000 Euro gleich), `einstellung_z1_gdw` (höheres Entgelt: Z 1 strenger), `z1_z2_ueberschneiden_gdw` (Überschneidung genau bis 250 Euro), `reihenfolge_*` (Tag früher oder gleich): alle in der richtigen Richtung, mit Zahlenbeispiel in beide Richtungen.
* **Größenwächter:** `site/befunde.md`, `site/faelle.md` und andere Ausnahmeseiten nicht angefasst; `site/module.md` plus Zeilen (keine Ausnahmeseite); `verify/check_seitengroesse.sh` Ausgang 0 (1 212 Seiten, 43 Ausnahmen, eine wachsende, wie vorher).

## Klasse 3

**3.1 `CORRECTIONS.md`, beide neue Zeilen beschreiben die Reichweite der Änderung nicht** (Zeilen mit `GKTG/Amtshandlungen.lean (bemessungsgrundlage …)` und `GlBG/Rechtsfolgen (beweislast …)`).
(a) GKTG: Die Zeile nennt nur das Beispiel mit 70,01 / 70,00 Euro. Nicht gesagt: **die Änderung betrifft nur Verlassenschaften mit mindestens zwei Unternehmen** (ein Unternehmen: kein Unterschied, jetzt mit `bemessungsgrundlage_hoechstens_ein_unternehmen` bewiesen), sie führt **nie zu einer höheren Grundlage**, und sie wirkt an **jeder** Stufengrenze, auch am Entfall nach § 7 (bis 40 Euro): `⟨3999, [⟨1,1⟩, ⟨1,1⟩], 0⟩` hatte vorher 40,01 Euro und 17,10 Euro Gebühr nach `tarif13`, jetzt 40,00 Euro und Entfall (0). Die Gebühr ändert sich nur, wenn die Rundung eine Stufengrenze überquert (551 Stufengrenzen betroffen, 50 902 von 1 088 839 Gittern).
(b) GlBG: Die Zeile nennt nur (offen, ja); nicht gesagt, dass die **übrigen acht Paare unverändert** sind und kein Fall oder Schnappschuss die Änderung bemerkt. Die Quelle »Prüfung beim Ausbau der Sätze zu Allaussagen« verweist auf kein Review; richtig wäre `reviews/2026-12-13-glbg-rahmen-allaussagen.md` (und OGH 9 ObA 177/07f als Beleg der zwei Stufen).
**Folge:** Eine Leserin der Liste hielte die GKTG-Änderung für eine Randfrage der 70-Euro-Stufe und könnte den Entfall bei 40 Euro und die oberen Stufen übersehen. Die Änderungen selbst sind richtig und nicht Klasse 2; die Beschreibung ist zu eng. **Nicht im Arbeitsbaum geändert** (Verbot für `CORRECTIONS.md`); Ersatzzeilen stehen unten.

## Klasse 4

**4.1 Anführungszeichen für Modellbegriffe** (`GlBG/RahmenAllgemein.lean`, `Fragen/GleichbehandlungRahmen.lean`): „nicht im Rahmen“, „Feststehend schlägt offen“, „Stelle erhalten“, „wäre aufgestiegen“, „im Rahmen“/„außerhalb“, „mindestens `m`“, „höchstens `h`“ und „Offen“ sind Modellbegriffe oder Antwortwerte, kein Gesetzestext (die Norm sagt »Monatsentgelt« und ähnliches; die Anführungszeichen „…“ bleiben dem Normwortlaut). **Behoben:** auf »…« umgestellt; „Monatsentgelt“ (Normbegriff) bleibt in „…“. Außerdem in `GlBG/Rechtsfolgen.lean` „festgestellt“ → `festgestellt` im geänderten Befundtext (Wertungsergebnis, kein Normtext).

**4.2 »unberührt« nur durch `decide` am Einzelfall belegt** (`GKTG/Amtshandlungen.lean`, Docstring `bemessung_summe_beispiel`, Fall `Faelle/Verlassenschaftsgebuehr`): Dass sich bei einem Unternehmen nichts ändert, folgt aus den beiden Sätzen davor, war aber nirgends als Satz ausgesprochen; der PR sagt es nur über den Fall. **Behoben:** neuer Satz `bemessungsgrundlage_hoechstens_ein_unternehmen` (Beweis `omega` aus `…_hoechstens_einzeln` und `…_einzeln_abstand`; Länge der Unternehmensliste ≤ 1 ⇒ Gleichheit mit dem früheren Verfahren, für jede Verlassenschaft), im Kopfkommentar erwähnt.

**4.3 Grenzbeispiel nur auf einer Seite** (`bemessung_summe_beispiel`): Das Beispiel zeigte nur 69,995 Euro (Z 1). **Behoben:** zwei Konjunkte ergänzt: mit 35,02 Euro Aktiven (genau 70,005 Euro) ist die Grundlage 70,01 Euro und die Gebühr 25,70 Euro (Z 2). Das fängt Mutanten, bei denen die Rundung die Grenze nicht mehr trifft.

**4.4 Rechtsprechung zur Beweislast nicht gelesen** (`GlBG/Rechtsfolgen.lean`, `GlBG/RahmenAllgemein.lean`): Der PR sagt, die Rechtsprechung sei zur Struktur der Beweislast in zwei Stufen nicht gelesen. Der Entscheidungstext **OGH 9 ObA 177/07f** (9. 7. 2008; Rechtssatz RS0123960) ist im RIS lesbar: Beweislast geht erst nach gelungener Glaubhaftmachung auf den Arbeitgeber über (»Erst wenn der klagenden Partei die Glaubhaftmachung von Umständen, die einen Zusammenhang zwischen Ablehnung der Bewerbung und dem Geschlecht oder dem Alter indizieren, gelungen ist, verlagert sich die [Beweislast] auf den Arbeitgeber.«). Das stützt die zwei Stufen; über den Gegenbeweis bei offener Glaubhaftmachung sagt die Entscheidung nichts. **Behoben:** Stichpunkt unter »Rechtsprechung« in `GlBG/Rechtsfolgen.lean` und Verweis in der Annahme des Befunds in `GlBG/RahmenAllgemein.lean`; die Lesart bleibt als Lesart (siehe Issue-Kandidaten).

## Mutationstest

Arbeitskopien nur im Scratchpad `/tmp/claude-1000/-home-hsy-p-austrian-law-lean/27ecc629-fd1a-4d6b-8c31-00359541f4a5/scratchpad/pr939` (keine Datei im Arbeitsbaum): `GK.lean` = `GKTG/Tarif.lean` (Abhängigkeit) + `GKTG/Amtshandlungen.lean` + `Fragen/Notargebuehren.lean` (Frage) in einer Datei, `GK2.lean` = dasselbe nach meinen Ergänzungen, `GL.lean` = `GlBG/Rechtsfolgen.lean` + `GlBG/RahmenAllgemein.lean` + `Fragen/GleichbehandlungRahmen.lean`, `KS.lean` = `KSchG/Reihenfolge.lean` + `KSchG/Ruecktritt.lean` + die neuen Teile von `Fragen/Konsumentenschutz.lean`; Skripte `mech.py` (mechanisch), `hand.py`, `hand_GK.py`, `hand_GL.py` (von Hand), `dep_datum.py` (Abhängigkeit `Grundlagen/Datum.lean`).
Lean nur über `tools/begrenzt.sh lake env lean -M 3072` (`BEGRENZT_MAX=5G`); **Kontrolllauf** ohne Mutation: `GK.lean`, `GK2.lean`, `GL.lean`, `KS.lean`: Ausgang 0. Mutiert wurde nur Code außerhalb von Kommentaren und Beweisen: jede Zahl um ± 1, `≤`/`<`/`≥`/`>`, `∧`/`∨`, `&&`/`||`, `+`/`-`, `min`/`max`, `true`/`false`, einzeln; dazu von Hand je Definition und Satz (Zweige vertauscht, Bedingung gestrichen, Konstanten vertauscht, Schwellen und Richtungen der Sätze).

| Bereich | getötet / gesamt |
|---|---|
| GKTG, Abhängigkeiten (`sockel`, Zeile `vo2023`) mechanisch | 99 / 101 |
| GKTG, Neues in `Amtshandlungen` (Zeilen 923 bis 1070) mechanisch | 110 / 173 |
| GKTG, `Fragen/Notargebuehren` Ende und Beispiele mechanisch | 31 / 90 |
| GKTG, von Hand (`hand_GK.py`) | 25 / 25 |
| GlBG, `Rechtsfolgen` (Definitionen, `beweislast`) mechanisch | 43 / 43 |
| GlBG, `RahmenAllgemein` + Fragen mechanisch | 97 / 155 |
| GlBG, von Hand (`hand_GL.py`) | 26 / 27 |
| KSchG, `Reihenfolge` + neue Fragen mechanisch | 335 / 339 |
| KSchG, `Ruecktritt` (bestehende Beispiele) mechanisch | 154 / 213 |
| KSchG, `Grundlagen/Datum.lean` (Mutanten der Abhängigkeit, gegen `Reihenfolge` + Frage) | 14 / 14 |
| **Zusammen (Stand des PR, ohne den Arbeitsbaum)** | **934 / 1 180 (79 %)** |

Der Arbeitsbaum nach meinen Ergänzungen: der neue Satz und das erweiterte Beispiel (Zeilen 1048 bis 1077 in `GK2.lean`) sind **28 von 80** mechanische Mutanten getötet; alle Überlebenden sind unten erklärt (Plateau, schwächere Aussage).

* **Überlebende, erklärt:**
  (a) **Abschwächungen von Sätzen** (kein Mangel, die schärfere Fassung wird getötet): `≤` → `<` in Voraussetzungen, `length ≤ 0` statt `≤ 1` in `bemessungsgrundlage_hoechstens_ein_unternehmen` (bleibt wahr, schwächer), `+2` statt `+1` als Schranke in `abweichung_hoechstens_ein_tag`, `<` statt `≤` in `belaestigung_monoton`.
  (b) **Plateau in Beispielen:** Zahlenwerte im selben `example`, die eine zweite Auswertung festlegt (6 997 ± 1 als Wert der Unternehmen in `bemessung_summe_beispiel`: 3 501 + 2 · 17,4925 Euro bleibt unter 70,005 Euro; Datumsplateaus in `reihenfolge_grenzen*`; Beträge in den Grenzbeispielen der Fragen). Die Grenzen selbst sind durch die Allaussagen (`bemessungsgrundlage_vergleich`, `einstellung_z1_gdw` usw.) getötet; alle Schwellen 250/166,66/500/1 000 Euro, 4 000/7 000/11 000 usw. wurden mutiert und getötet.
  (c) `∧` → `∨` in `example`-Konjunktionen über wahre Glieder und in Frage-Konjunktionen.
  (d) **Von Hand:** ein Überlebender in `GlBG`: Umstellung der Reihenfolge der Fälle in `beweislast` (`| _, .ja` vor `| .ja, .nein`): gleichwertig, kein Fehler.
  (e) **Abhängigkeit `GKTG/Tarif.lean`:** `obergrenze13` ± 1 (3 633 640 Euro) überlebt (zwei von 101): **außerhalb des PR** (kein neuer Satz und kein Beispiel des PR liegt an dieser Grenze, auch die Gebührenstufen oben sind im PR nicht neu). Kein Fund; Hinweis für einen künftigen Review der Tarifdatei.
  (f) `differenzmethode_beide_richtungen` (bestehende Frage in `Fragen/Notargebuehren.lean`) trägt einen Teil der 59 Überlebenden der Frage-Region: bestehend, nicht PR.
* **Keine echte Lücke** in den Definitionen des PR (`unternehmenswertViertelcent`, `bemessungViertelcent`, `bemessungsgrundlage`, `beweislast`): alle mechanischen und die von Hand gesetzten Mutanten der Definitionen (Aufrundungskonstante 3 → 2 oder 4, Faktor 4 → 3 oder 5, `max` → `min`, Zweige vertauscht oder gestrichen; je Zweig von `beweislast`) wurden getötet (25 von 25 und 43 von 43). Die Lücken, die sich zeigten (4.2, 4.3), sind geschlossen.

## Gate (Arbeitsbaum nach meinen Änderungen)

`tools/begrenzt.sh lake build AustrianLawLean --wfail`: 0 (2 961 Jobs); `verify/check_sources.sh`: 0 (Kernlogik 1 460 von 1 460, 0 harte Verstöße, eine bekannte Warnung `KMG/Prospektverfahren.lean:169`); `tools/begrenzt.sh lake env lean verify/Axioms.lean`: 0 (204 326 Deklarationen, Axiome nur `propext`, `Classical.choice`, `Quot.sound`);
`python3 verify/test_ris.py`: 0 (19 Tests); `verify/check_snapshots.sh`: 0; `verify/check_links.sh`: 0 (182 611 Index-Einträge); `python3 verify/kernlogik.py`: 0; `verify/check_seitengroesse.sh`: 0 (1 212 Seiten, 43 Ausnahmen und eine wachsende wie vorher); `python3 tools/zitate.py` auf den neuen und geänderten Dateien: 0.

## Geänderte Dateien (Arbeitsbaum, nicht committet)

* `AustrianLawLean/GKTG/Amtshandlungen.lean`: Satz `bemessungsgrundlage_hoechstens_ein_unternehmen`, Beispiel `bemessung_summe_beispiel` um die andere Seite der Grenze erweitert, Kopfkommentar (4.2, 4.3).
* `AustrianLawLean/GlBG/Rechtsfolgen.lean`: OGH 9 ObA 177/07f unter Rechtsprechung, `festgestellt` im Befundtext (4.4, 4.1).
* `AustrianLawLean/GlBG/RahmenAllgemein.lean`: OGH-Verweis in der Annahme, Anführungszeichen (4.4, 4.1).
* `AustrianLawLean/Fragen/GleichbehandlungRahmen.lean`: Anführungszeichen (4.1).
* `reviews/2026-12-13-pr939-gktg-glbg-kschg.md`: diese Berichtsdatei.
Nicht angefasst: `CORRECTIONS.md`, `PLAN.md`, `paper/`, `site/befunde.md`, `site/faelle.md`, `stand.json`.

## Issue-Kandidaten

1. **GlBG § 12 Abs 12: Gegenbeweis bei noch offener Glaubhaftmachung.** Das Modell lässt den gelungenen Gegenbeweis `nichtFestgestellt` ergeben, auch wenn die Glaubhaftmachung offen ist (Lesart). OGH 9 ObA 177/07f (RS0123960) stützt die Reihenfolge (zuerst Glaubhaftmachung, danach Beweislast beim Arbeitgeber), sagt aber nichts über einen Gegenbeweis ohne gelungene Glaubhaftmachung. Weitere Rechtsprechung zu § 12 Abs 12 und § 26 Abs 12 (insbesondere zur Frage, ob das Gericht beide Stufen gemeinsam prüft) abfragen; erst bei einer Fundstelle zu einer anderen Lesart ein Eintrag in `CORRECTIONS.md`.
2. **GKTG § 3 Abs 1 Satz 3: Rundung der Bemessungsgrundlage bei mehreren Unternehmen.** Das Gesetz sagt nichts; die Lesart (Summe exakt, einmal aufrunden) ist die dem Text nächste, aber die Gerichts- und Notarspraxis bei Cent-Bruchteilen ist nicht belegt. Eine Fundstelle (Verlassenschaftsgebühr, Gerichtskommissär-Rechnungen, Kommentar) zur Rundung vor dem ersten Cent der Gebühr wäre nötig; Auswirkung: 50 902 von 1 088 839 Gitterfällen (Verlassenschaften mit null bis drei Unternehmen), höchstens ein Cent Unterschied in der Grundlage, aber ein Stufensprung der Gebühr (z. B. 17,10 gegen 25,70 Euro).
3. **KSchG § 3 Abs 1 Satz 4: #400 bleibt offen.** `monateZuerst` und `tageZuerst` unterscheiden sich um höchstens einen Tag (2 716 von 146 097 Tagen in 400 Jahren sind betroffen); der PR beantwortet das nicht, er macht die Reichweite sichtbar. Kein neues Issue, #400 verweist auf `KSchG/Reihenfolge.lean`.
4. **Hinweis `GKTG/Tarif.lean`:** `obergrenze13` (3 633 640 Euro, Z 14) hat im PR-Bereich keinen Test (Mutant ± 1 überlebt). Bei einer künftigen Prüfung der Tarifdatei mit einem Grenzbeispiel absichern.

## CORRECTIONS.md-Kandidat

Zwei Zeilen des PR sind in der Sache richtig, beschreiben aber die Reichweite zu eng (Klasse 3, 3.1). Vorschlag: die beiden Zeilen vom 13. 12. 2026 durch diese ersetzen (Datum und Commit ergänzt die Sitzung):

| Datum | Modul / Norm | Vorher | Nachher | Quelle / Commit |
| --- | --- | --- | --- | --- |
| 13. 12. 2026 | `GlBG/Rechtsfolgen` (`beweislast`, § 12 Abs 12 Satz 1 und 2, § 26 Abs 12 GlBG) | `beweislast .offen .ja = .offen`, obwohl beide Verfeinerungen der offenen Glaubhaftmachung `nichtFestgestellt` ergeben (»Feststehend schlägt offen«). Von den neun Paaren (Glaubhaftmachung, Gegenbeweis) war nur dieses betroffen. | `beweislast .offen .ja = .nichtFestgestellt` (Lesart: der gelungene Gegenbeweis entscheidet in der zweistufigen Prüfung auch bei offener Glaubhaftmachung; OGH 9 ObA 177/07f, RS0123960, stützt die zwei Stufen, aber nicht diesen Schritt); die übrigen acht Paare sind unverändert, kein Fall, keine Frage und kein Schnappschuss ändert die Antwort; `GlBG/RahmenAllgemein.lean`: `beweislast_exakt`, `beweislast_offen_gdw` | `reviews/2026-12-13-glbg-rahmen-allaussagen.md`, `reviews/2026-12-13-pr939-gktg-glbg-kschg.md`, `<Commit>` |
| 13. 12. 2026 | `GKTG/Amtshandlungen.lean` (`bemessungsgrundlage`, § 3 Abs 1 Satz 3 GKTG, § 13 Abs 1 Z 1 und 2, § 7) | Jedes Unternehmen wurde einzeln auf den Cent aufgerundet (`unternehmenswert`) und danach summiert: 35,01 Euro Aktiven und zwei Unternehmen mit je 69,97 Euro Wert (Schulden gleich hoch) ergaben 70,01 Euro, also Z 2 des § 13 Abs 1; ebenso bei 39,995 Euro: 40,01 Euro statt 40,00 Euro und damit Gebühr statt Entfall nach § 7. | Die Viertel werden in Viertelcent exakt summiert und erst die Summe aufgerundet: genau 69,995 Euro, also 70,00 Euro und Z 1 (`bemessungsgrundlage_vergleich`: gegen jede Stufengrenze in ganzen Cent entscheidet die Summe wie der exakte Wert). Als Lesart ausgewiesen (das Gesetz nennt keine Rundung der Bemessungsgrundlage). Wirkt nur bei zwei oder mehr Unternehmen (bei höchstens einem Unternehmen unverändert, `bemessungsgrundlage_hoechstens_ein_unternehmen`) und nie nach oben (höchstens ein Cent weniger bei zwei Unternehmen); die Gebühr ändert sich, wo die Rundung eine Stufengrenze überquert (Beispiele: 70 Euro 25,70 → 17,10 Euro, 110 Euro 34,10 → 25,70 Euro, 150 Euro 47,00 → 34,10 Euro, 40 Euro 17,10 Euro → 0). Kein veröffentlichter Fall und kein Schnappschuss ändert sich. | `reviews/2026-12-13-gktg-viertel-summe.md`, `reviews/2026-12-13-pr939-gktg-glbg-kschg.md`, `<Commit>` |
