Gemini nicht verfügbar; Prüfung durch einen Claude-Subagenten.

# Review: Jugendschutz-Allaussagen (Länder, Ausgehzeiten, Oö. JSchG)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: `Jugendschutz/Allaussagen.lean`, `Jugendschutz/Ausgehzeiten.lean`, `OoeJSchG/QuerschnittAllaussagen.lean` und die Fragen `JugendschutzLaender`, `JugendschutzAusgehzeiten`, `OoeJugendschutzAllaussagen`. Die Gesetzestexte stammen aus den Köpfen der Querschnitte (`OoeJSchG.Querschnitt`, `StJG.Querschnitt` u. a.); das RIS wurde nicht abgefragt. Die Module wurden nicht neu gebaut; geprüft wurde der Quelltext. `sorry`, `axiom` und `native_decide` kommen nicht vor.

## Gesamtbild

Die Sätze sind überwiegend sauber gerichtet. Alle `gdw` sind echte Äquivalenzen, und jedes "nie" und "immer" hat einen Allquantor. Alle Behauptungen sind ausdrücklich auf "im Modell" beschränkt. Die Grenzen 22:00, 23:00, 1:00 und 5:00 und die Altersgrenzen 14, 16 und 18 stehen beidseitig in Beispielen, soweit unten nicht anders vermerkt. Die Grenzminute ist im Kopf von `Ausgehzeiten.lean` und von `QuerschnittAllaussagen.lean` als Modellentscheidung gekennzeichnet. Der Wortlaut der Länder wird dort richtig wiedergegeben: Wien, Burgenland, Niederösterreich, Steiermark und Oberösterreich beschreiben die erlaubte Zeit; Kärnten, Salzburg, Tirol und Vorarlberg beschreiben die verbotene Zeit.

Die Aussagen zu Oberösterreich stimmen mit § 5 und § 8 Oö. JSchG im Kopf von `OoeJSchG.Querschnitt` überein. Die Minutenzählungen sind richtig: 1021 für unter 14 und 1141 für 14 bis 15. Das Alter 14 gehört ab "vollendeten 14." zur nächsten Stufe, und die Verbotsgrenzen 16 und 18 stimmen.

## Klasse 1 (falsche Aussage über das Gesetz)

Keine Funde. Die Zweifelsfälle sind unter Klasse 2 und 3 geführt, weil die Texte sie als Modell oder Lesart kennzeichnen.

## Klasse 2 (Satz oder Docstring sagt nicht, was bewiesen ist)

1. `Jugendschutz/Ausgehzeiten.lean`, Kopf (Absatz "Lesart der Grenzen"): Der Kopf behauptet, bei einheitlich verbotener Grenzminute blieben "Ordnung und Monotonie dieselben". Das ist nirgends bewiesen. Alle Sätze des Moduls gelten nur für die Lesart "Grenzminute erlaubt". Der Satz sollte als "plausibel, nicht bewiesen" gekennzeichnet oder gestrichen werden. Die länderweise Lesart ist dagegen ehrlich als "beweist dieses Modul nicht" bezeichnet.
2. `Jugendschutz/Allaussagen.lean`, `eltern_begleitung_nie_verboten`: Der Name sagt "nie verboten", der Satz setzt aber `behoerdlichBeschraenkt = false` und einen Erziehungsberechtigten voraus. Der Docstring nennt die Voraussetzungen, und der Kopf sagt "machen ihn im Modell überall erlaubt", aber ohne den Vorbehalt der behördlichen Beschränkung. Besser wäre ein Name wie `eltern_begleitung_erlaubt_im_modell`, und der Kopf sollte den Vorbehalt nennen.
3. `Jugendschutz/Allaussagen.lean`, `alkoholfrei_immer_erlaubt`: Der Docstring ("Stoffstufe 2: Wer Bier und Wein darf, darf Alkoholfreies") beschreibt eine Implikation. Der Satz ist aber unbedingt und nur die Entfaltung von `stoffVerboten … .alkoholfrei = false`. Das sollte als "ausgewiesen, Entfaltung der Definitionen" gekennzeichnet werden. Der Kopf führt ihn zudem als "Stoffstufe" unter den Sätzen auf.
4. `OoeJSchG/QuerschnittAllaussagen.lean`, `mitBeruf_hoechstens` (Modultabelle: Schlüsselsatz) und `mitBeruf_gdw`: Beide entfalten nur `stoffVerbotenMitBeruf` (`simp [stoffVerbotenMitBeruf]`). Sie sind als Beispiele für Schlüsselsätze in der Modultabelle zu schwach und sollten als ausgewiesen gekennzeichnet werden. `mitBeruf_gdw` ist außerdem eine Gleichung von `Bool`, keine Äquivalenz, und heißt dennoch `_gdw`. Besser wäre `mitBeruf_eq`.
5. `OoeJSchG/QuerschnittAllaussagen.lean`, `abgabeVerboten_anti` und `abgabeVerboten_gdw`: Der Docstring von `abgabeVerboten_anti` sagt "für alle Alter, Stoffe, Handlungen". Für sonstige Rauschmittel ist `abgabeVerboten` aber ein Platzhalter `false` ("nicht erfasst"), die Aussage ist dort leer. `abgabeVerboten_gdw` nennt das, `abgabeVerboten_anti` nicht. Ergänzen: "ohne sonstige Rauschmittel (dort nicht modelliert)".
6. `Fragen/JugendschutzLaender.lean`, `frage_aelter_strenger`: Die Antwort "Nein" ist allgemein formuliert (Konsum und Ausgehzeiten, jedes Alter). Der Beweis zeigt nur Bier und Wein auf der Straße von 16 auf 17, und der Text sagt das selbst ("der Beweis unten zeigt …"). Besser wäre es, den allgemeinen Satz (`darf_aelter_nie_strenger`) als zweiten Teil der Aussage mitzuliefern oder die Frage auf den Beispielfall zu beschränken.
7. `Fragen/JugendschutzLaender.lean`, `frage_heimweg_nachts`: Der Satz beweist nur "erlaubt genau in den sieben Ländern". Die Aussagen "ohne diesen Grund in allen neun Ländern verboten" und "Begleitung durch die Eltern erlaubt es überall" stehen nur in der Antwort, nicht im Satz (sie stehen in `ohne_grund_beispiel_nirgends` und `eltern_begleitung_nie_verboten`). Sie sollten entweder in die Aussage aufgenommen oder mit Verweis auf diese Sätze belegt werden.

## Klasse 3 (Lesart nicht gekennzeichnet, fehlendes Beispiel)

1. Begleitung (Offene Lesart im Code, AGENTS 3.2): Die Bedingung "sofern vereinbar mit den Zielen / Wohl nicht gefährdet" (§ 5 Abs 1 Z 2 Oö. JSchG, § 15 Abs 2 Z 2 StJG) ist in den Querschnitten still als erfüllt modelliert. Die Allaussagen (`begleitet_erziehungsberechtigt_erlaubt`, `eltern_begleitung_nie_verboten`) kennzeichnen das im Docstring, aber die Fragen beantworten mit einem flachen "Ja" (`frage_fuenfzehn_halb_eins`, `frage_heimweg_nachts`). Die Antworten sollten das Wort "im Modell; nach dem Gesetz hängt es von Zielen und Wohl ab" an der Stelle der Antwort tragen. In `frage_heimweg_nachts` nennt die Antwort die einschränkende Bedingung nur für Oberösterreich und die Steiermark. Ob andere Länder ähnliche Bedingungen haben, wurde hier nicht geprüft.
2. Rechtfertigender Grund (Wertung): `grund_beispiel_gdw` und `frage_heimweg_nachts` setzen `rechtfertigenderGrund := true` für "Heimweg". Das ist eine Wertung, die in der Frage als Annahme steht. Gut gekennzeichnet ist die Lesart zu Oberösterreich und der Steiermark ("kein allgemeiner Heimweg-Tatbestand"). Für die Steiermark nennt der Kopf von `StJG.Querschnitt` aber zwei konkrete Ausnahmen (beaufsichtigter Bereich, Arbeitsweg vor 5 Uhr). `grund_ooe_stmk_ohne_wirkung` und `grund_auf_der_strasse` erwähnen das nicht; nur der Docstring von `grund_beispiel_gdw` tut es. Das gehört auch in `grund_ooe_stmk_ohne_wirkung` und `frage_heimweg_nachts`, damit "wirkt dort nie" nicht zu weit gelesen wird.
3. Grenzminute in den Fragen: `OoeJugendschutzAllaussagen.frage_dreizehn_um_halb_elf` antwortet "Ja um 22:00". Der Wortlaut "von 5.00 bis 22.00 Uhr" lässt die Grenzminute offen, und der Text sagt das nur im Nachsatz ("im Modell zählt die Minute 22:00 noch dazu"). Die Antwort sollte "Im Modell ja; der Wortlaut lässt es offen" lauten. Dasselbe gilt für `JugendschutzAusgehzeiten`: Dort steht die Lesart im Dateikopf, aber nicht in der Antwort.
4. Beispiele: Für Salzburg fehlen beidseitige Beispiele an den Stufen 14 und 15 (1:00/1:01) und 16 sowie an der Untergrenze 5:00. `grenze_salzburg` deckt nur die Stufen unter 14 ab. Für Oberösterreich fehlt in `Ausgehzeiten.lean` (`grenze_ooe`) die Untergrenze 5:00 (sie steht in `QuerschnittAllaussagen.lean`). Für Oberösterreich fehlt außerdem ein Beispiel der Grenzminute für einen Jugendlichen unter 18 mit behördlicher Beschränkung.
5. `Jugendschutz/Allaussagen.lean`, Kopf und `strasse_erlaubt_gdw`: Die Aussage "genau ab 16/18" gilt nur für Ort.strasse im Modell, nicht für die Schwellen mit Vorbehalten (0,5 Vol-% in Burgenland, Kärnten, Salzburg). Das steht im Kopf, aber `JugendschutzLaender.frage_bier_schnaps_ueberall` antwortet mit "Ja" auf "Gilt das überall gleich?". Der Satz "im Modell" steht dort richtig, die Antwort sollte aber die Vorbehalte unmittelbar nach dem "Ja" nennen (sie stehen erst im Nachsatz "Annahmen").
6. Nicht-Leerheit: Die Voraussetzungen der Hauptsätze sind in den Beispielen erfüllt (`darf_ab_18`: Tirol mit 18; `ort_egal_ausserhalb_ostregion`: Tirol, Kärnten; `aufenthalt_aelter_nie_strenger`: Wien 13 gegen 14). Für `abgabe_ort_egal_ausserhalb_ostregion` und `ort_egal_ausserhalb_ostregion` steht aber kein eigenes Beispiel (nur `privat_ostregion_vs_rest` im Altmodul). Ein `decide`-Beispiel für Salzburg, Spirituosen, Straße gegen Privat wäre nützlich.

## Klasse 4 (Prosa)

1. `Jugendschutz/Allaussagen.lean`, Kopf: "Ab 18 überall alles" ist zu stark. Der Satz schließt sonstige Rauschmittel aus und gilt nur im Modell. Der Titel `darf_ab_18` ist in Ordnung, die Überschrift im Kopf sollte "für Alkohol und Tabak" tragen.
2. `Jugendschutz/Allaussagen.lean`, Kopf, Stichwort Ostregion: "in der Privatwohnung jedes Alter für Alkohol und Nikotin erlaubt" sollte "im Modell" tragen.
3. `Fragen/JugendschutzAusgehzeiten.lean`, `frage_ooe_oder_salzburg`: Die Frage "Gibt es ein Land, in dem alles, was in Oberösterreich erlaubt ist, auch in Salzburg erlaubt ist (oder umgekehrt)?" ist unglücklich formuliert. Gemeint ist, ob eines der beiden Länder durchgehend strenger ist als das andere.
4. `Jugendschutz/Ausgehzeiten.lean`, Kopf: "Was fehlte" nennt nur Wien als Vorbild. Die Behauptung "für die übrigen acht Länder fehlte diese Monotonie" stimmt für `erlaubteZeit`, aber `OoeJSchG` hat jetzt `erlaubteZeit_mono` in einem anderen Modul des Diffs. Ein Verweis genügt.
5. `OoeJSchG/QuerschnittAllaussagen.lean`: Der Kopf gliedert "Befunde" mit Zahlen wie "17 Stunden und eine Minute". Das sind Folgen der Grenzminute-Lesart; sie ist genannt, kann aber in der Überschrift des Befundes stehen.

## Zusammenfassung der Antworten auf die Aufgabenpunkte

* Punkt 1 (nicht mehr behaupten als bewiesen): Verstöße nur unter Klasse 2 (Nr. 1 bis 7), keine falsche Gesetzesaussage.
* Punkt 2 (Grenzen): Lesart gekennzeichnet und mit Gesetzestext vereinbar. Beispiele auf beiden Seiten fehlen bei Salzburg (Klasse 3 Nr. 4).
* Punkt 3 (offene Lesarten): Begleitung, rechtfertigender Grund und Grenzminute sind im Code vom Querschnitt vorentschieden. Die neuen Texte kennzeichnen das meist, aber die Antworten der Fragen übernehmen die Lesart zu glatt (Klasse 3 Nr. 1 bis 3).
* Punkt 4 (Entfaltungssätze, Nicht-Leerheit, Fragen): `alkoholfrei_immer_erlaubt`, `mitBeruf_hoechstens` und `mitBeruf_gdw` entfalten nur Definitionen. Die Fragen sind nicht alle "Nein": Die Antworten sind gemischt (Ja, Nein, es hängt vom Land ab).

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2: Behauptung zur Grenzminute in `Jugendschutz/Ausgehzeiten.lean` | Kopf: „ist zu erwarten … (nicht bewiesen)“ |
| Klasse 2: `eltern_begleitung_nie_verboten` | Docstring nennt die Voraussetzungen des Satzes |
| Klasse 2: `alkoholfrei_immer_erlaubt` | als ausgewiesene Entfaltung gekennzeichnet |
| Klasse 2: `mitBeruf_hoechstens`, `mitBeruf_gdw` | als ausgewiesen gekennzeichnet; aus der Modultabelle genommen |
| Klasse 2: `abgabeVerboten_gdw`, `abgabeVerboten_anti` | Platzhalter für sonstige Rauschmittel genannt, „für alle Stoffe“ dort leer |
| Klasse 2: Fragen `frage_aelter_strenger`, `frage_heimweg_nachts` | Antworten sagen, was der Beweis zeigt und wo die Allaussage steht |
| Klasse 3 und 4 | nicht geändert; stehen als Hinweise für spätere Nachträge (Begleitungsklausel, Grenzminute in den Fragen, weitere Grenzbeispiele Salzburg/Oö.) |

## Nachträge der Schlussprüfung

| Fund | Erledigung |
|---|---|
| Klasse 2 Nr. 7: `frage_heimweg_nachts` | Der Satz beweist jetzt beide Teile (mit und ohne Grund, `grund_beispiel_gdw` und `ohne_grund_beispiel_nirgends`); die Antwort nennt die richtigen Sätze. |
| Klasse 2 Nr. 2: Kopf zu `eltern_begleitung_nie_verboten` | Kopf von `Jugendschutz/Allaussagen.lean` nennt den Vorbehalt der behördlichen Beschränkung und die nicht modellierten Ziel- und Wohlklauseln; der Name bleibt, beide Voraussetzungen stehen ausdrücklich im Satz. |
| Klasse 3 Nr. 1 und 3: Antworten der Oö.-Fragen | „im Modell Ja“ bei Begleitung; bei 22:00 Uhr sagt die Antwort, dass der Wortlaut die Grenzminute offen lässt. |
| Klasse 3 Nr. 2: steirische Ausnahmen | Docstring von `grund_ooe_stmk_ohne_wirkung` nennt die zwei nicht modellierten Ausnahmen des § 15 Abs 2 Z 1 StJG. |
| Klasse 4 Nr. 1 und 2 | Kopf: „Ab 18 Alkohol und Tabak überall frei“, Ostregion „im Modell“. |
| Klasse 3 Nr. 6: Beispiel zu `ort_egal_ausserhalb_ostregion` | Beispiel ergänzt (Salzburg, Spirituosen, 17 Jahre: Wohnung wie Straße, beide Sätze angewandt; Wien als Gegenstück). |
| Befund zu den Ausgehzeiten (`site/befunde.md`) | nennt die Lesart der Grenzminute, unter der die Gleichheit der sieben Länder gilt. |
| Frage `frage_dreizehn_um_2230` | Fachbegriff „bis zum vollendeten 14. Lebensjahr“ statt „bis 14 Jahre“. |
| `site/build.py` | Die Fragen-Seite `OoeJugendschutzAllaussagen` war unter einem Titel statt unter dem Dateinamen eingetragen und landete unter „Weitere“; jetzt unter dem Dateinamen in Gruppe 2. |

## Review und Fix (PR #1162, 17. 12. 2026)

Zweites Review des PR durch einen unabhängigen Claude-Subagenten: `reviews/2026-12-17-pr1162-review.md` (Urteil: nach Fix mergen; keine Funde der Klassen 1 und 2, vier der Klasse 3, fünf der Klasse 4). Alle neun Befunde sind in einem Review-Commit behoben; es sind nur Namen und Texte geändert, kein Beweis.

| Befund | Erledigung |
|---|---|
| 1 (Klasse 3): `eltern_begleitung_nie_verboten` verspricht zu viel | umbenannt in `eltern_begleitung_ausgehzeit_erlaubt`; Docstring und Kopf von `Jugendschutz/Allaussagen.lean`: „im Sinn der Ausgehzeiten, nicht an jedem Ort“, Lokalverbote (K-JSG § 8 Abs 3 und 4, Oö. JSchG § 5 Abs 2, NÖ JG § 16 Abs 1) und in „Nicht modelliert“ genannt; Verweise im Kopf, im Beispiel und in `frage_heimweg_nachts` nachgezogen (in `site/` kam der Name nicht vor) |
| 2 (Klasse 3): Vorbehalte bei den Altersschwellen | Docstrings von `strasse_erlaubt_gdw` und `strasse_abgabe_gdw`, Kopf, Liste „Nicht modelliert“ (Vorarlberg § 16 Abs 2 lit b, Steiermark wesentliche Beeinträchtigung), Frage `frage_bier_schnaps_ueberall`, `frage_wein_zu_hause` und der Befund in `site/befunde.md` nennen die Promille-, Berauschungs- und Alkoholisierungsgrenzen (K-JSG § 12 Abs 2, S.JG § 36 Abs 1, StJG § 18 Abs 2 Z 2, Vbg. KJG § 16 Abs 2 lit b); „erlaubt“ steht als „im Sinn des Modells“ |
| 3 (Klasse 3): Heimweg | Antwort von `frage_heimweg_nachts`, Docstring von `grund_beispiel_gdw` und Befund: Heimweg ausdrücklich nur in Burgenland, Wien, Niederösterreich und Salzburg; in Kärnten, Tirol und Vorarlberg eine Wertung |
| 4 (Klasse 3): Mutation | Absatz unten; Kopf von `Jugendschutz/Ausgehzeiten.lean` und die Docstrings der `grenze_*`-, `ooe_echt_strenger`- und `salzburg_echt_strenger`-Sätze kennzeichnen die Redundanz zu `erlaubteZeit_minuten` |
| 5 (Klasse 4): Grenzminute bei 1021 und 1141 | Befund in `site/befunde.md` und Kopf von `OoeJSchG/QuerschnittAllaussagen.lean` nennen die Lesart |
| 6 (Klasse 4): Kopf der Fragen | `Fragen/JugendschutzLaender.lean` nennt Verheiratete, Zivildiener, Bundesheer, Alkoholisierung und Lokalverbote |
| 7 (Klasse 4): `mitBeruf_gdw` | umbenannt in `mitBeruf_eq` (Gleichung, keine Äquivalenz; kein weiterer Verweis außerhalb älterer Berichte) |
| 8 (Klasse 4): Doppelungen | Docstrings von `OoeJSchG.erlaubteZeit_mono` und `OoeJSchG.aufenthaltErlaubt_mono` verweisen auf `Jugendschutz.erlaubteZeit_monoton` und `Jugendschutz.aufenthalt_aelter_nie_strenger`; Kopf von `Ausgehzeiten.lean` nennt `OoeJSchG.erlaubteZeit_mono` |
| 9 (Klasse 4): `stoffVerboten_gdw`, Rauschmittel | Docstring: Die Zeile `med = false` ist eine Lesart; § 8 Abs 4 nennt nur „missbräuchlich“ und keine ärztliche Ausnahme |

Ältere Berichte (`2026-12-16-jugendschutz-laender-allaussagen.md`, dieser Bericht oben) nennen noch den alten Namen `eltern_begleitung_nie_verboten`; sie bleiben als Verlauf unverändert.

**Mutation (Review, 17. 12. 2026).** `tools/mutiere.py AustrianLawLean/Jugendschutz/Ausgehzeiten.lean` ergab 11 Mutanten (2 gültig, 2 getötet, 0 überlebt, 9 ungültig; „9/14 Sätze ohne brechenden Mutanten“, weil das Werkzeug nur das eigene Modul mutiert, die Zahlen aber in den Länderdefinitionen liegen). Deshalb hat das Review 22 eigene Mutanten auf Kopien der Länderdefinitionen gebildet (Skripte und Ergebnisse unter `/home/hsy/scratch/mut/p1162/`, lokal, nicht im Repo): 9 übersetzen nicht, weil ein Satz des Bestands bricht; 13 übersetzen und werden von den neuen Modulen getötet, **keiner überlebt**. Die Zahlenmutanten (Uhrzeiten, Altersstufen der Ausgehzeiten) brechen alle an `erlaubteZeit_minuten` (Zeile 99, `omega`), die Altersgrenzen der Stoffe an den `_gdw`-Sätzen von `Allaussagen.lean` und `QuerschnittAllaussagen.lean`, der Grund und die Begleitung an `grund_beispiel_gdw`, `grund_ooe_stmk_ohne_wirkung` und `begleitet_erziehungsberechtigt_erlaubt`. Die `grenze_*`-Sätze, `ooe_echt_strenger` und `salzburg_echt_strenger` sind für die Mutation redundant zu `erlaubteZeit_minuten`; sie zeigen den Wortlaut beidseitig und bleiben als Beispiele, in den Docstrings so gekennzeichnet.

## Gate (17. 12. 2026)

Nach Review-Commit und Merge von `origin/main` grün: alle 19 Prüfungen 0.
