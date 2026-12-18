Gemini nicht verfügbar; Review durch einen Claude-Subagenten.

# Review: Allaussagen K-JSG, § 15 KSchG und LAG § 162 (Diff gegen upstream/main)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, ohne Build und ohne Netz (Normtexte aus `.ris-cache/`):
`AustrianLawLean/KJSG/Allaussagen.lean`, `AustrianLawLean/KSchG/WiederkehrendAllaussagen.lean`,
`AustrianLawLean/LAG/Ruhezeit.lean` (Satz `ruhepause_keine_zusammenzaehlung`, Abschnitt zur Suche),
`AustrianLawLean/Fragen/KaerntnerJugendschutz.lean`, `AustrianLawLean/Fragen/KuendigungDauerschuld.lean`,
`AustrianLawLean/Fragen/LandarbeitsG.lean`, dazu die neuen Zeilen in `site/befunde.md`.

Ergebnis: keine Klasse-1-Funde. Alle Satzaussagen stimmen mit ihren Definitionen überein (Richtung der Ungleichungen,
Grenzen, Hypothesen von Hand nachgerechnet; Gegenbeispiele und Beispiele rechnen). Vier Funde der Klasse 2, fünf der
Klasse 3, zwei der Klasse 4.

Zu den Aufgaben (a) bis (f) im Überblick: (a) `wirksamZum_ist_frueheste`, `rechtzeitig_gdw`, `verspaetung_hoechstens_fuenf`,
`verspaetung_fuenf_erreicht` (für `r.frist ≤ r.ersterTermin + 1` ist `e = ersterTermin + 1 − frist` ein gültiger Zeuge),
`abs1_raster_nicht_schlechter` (Rasterbedingung trägt: `(T−12)+(12−et)` ist durch 6 teilbar), `wirksamZum_mono_frist`,
`erlaubteZeit_gdw`, `aufenthaltErlaubt_gdw`, `promille_gdw`, `ausnahmeAufsicht_gdw` sind richtig formuliert und ihre
Voraussetzungen nicht leer (`regelAbs1` erfüllt die Hypothesen von `abs1_raster_nicht_schlechter`).
(b) Reine Entfaltungen (`erlaubteZeit_gdw`, `aufenthaltErlaubt_gdw`, `ausnahmeAufsicht_gdw`, `abgabeVerboten_gdw_stoffVerboten`)
sind im Docstring größtenteils als Hilfssatz gekennzeichnet; Ausnahme siehe Fund 4.
(e) Die Wiedergabe von RS0102995 stimmt mit dem gespeicherten Rechtssatz überein (Kette 8 ObA 2216/96g bis 9 ObA 53/25x,
ECLI, Norm AZG § 11) und ist als Analogie gekennzeichnet.

## Klasse 2

**1. `site/befunde.md`, Eintrag „Verspätete Kündigung eines Abos (§ 15 Abs 4 KSchG) für alle Monate“: Schranke ohne Hypothese.**
Der Eintrag sagt, die Kündigung wirke „nie später als fünf Monate nach Fristablauf (scharf …)“. Bewiesen ist das nur unter der
Hypothese `r.ersterTermin ≤ e + r.frist` (`verspaetung_hoechstens_fuenf`), also für verspätete Kündigungen. Eine rechtzeitige
Kündigung im Monat 0 (`wirksamZum regelAbs1 0 = 12`) wirkt zehn Monate nach Fristablauf (Monat 2). „Nie“ ohne die Einschränkung
„bei nicht rechtzeitiger Kündigung“ verspricht mehr als der Satz. Die Fragen (`frage_hoechstens_fuenf_monate`) tragen die
Hypothese `12 ≤ e + 2` und sind in Ordnung.

**2. `heilzweck_nur_rauschmittel` und Befund zur Abgabe: eine fest verdrahtete Lesart gegen die naheliegendere.**
§ 12 Abs 5 K-JSG: „Rausch- und Suchtmittel … sowie sonstige Waren, die Kinder oder Jugendliche nach dieser Bestimmung nicht
erwerben, besitzen und konsumieren dürfen, dürfen diesen von niemandem angeboten, überlassen oder verkauft werden.“ Wer nach
Abs 4 Satz 2 (ärztliche Anordnung zu Heilzwecken) Rauschmittel erwerben darf, fällt nach dem Wortlaut nicht unter „nicht
erwerben … dürfen“. Der Docstring und der Befund sagen, der Wortlaut „sage nicht“, ob die Abgabe verboten bleibt, und das Modell
lasse sie verboten (`abgabeVerboten` hat keinen Heilzweck-Parameter; der Satz `heilzweck_nur_rauschmittel` zweiter Teil entfaltet
nur diese Definition). Der Verweis „nach dieser Bestimmung“ spricht eher für das Gegenteil; das Modell wählt also gerade die
Lesart, die der Satzbau weniger stützt, und stellt sie als Lücke des Wortlauts dar. Nach der Regel zu offenen Lesarten wäre
`.offen` oder ein Eingabeparameter richtig, mindestens ist der Satzbau von Abs 5 im Docstring zu nennen. Der Name „…_nur_rauschmittel“
bezieht sich nur auf das Konsum- und Besitzverbot, nicht auf die Abgabe; das sollte der Name oder der Docstring trennen.

**3. Atemluftgrenze: „bei 0,5 Promille ist das Bier verboten“ ohne Vorbehalt auf die Alternative.**
§ 12 Abs 2 Satz 2 K-JSG verbindet Blut- und Atemluftwert mit „oder“. Das Modell rechnet nur den Blutwert
(`bierWeinKonsumMitPromilleErlaubt`). Der Befund sagt bei `promille_luecke_stoffVerboten`, ein 16-Jähriger mit 0,5 Promille
verstoße „obwohl Abs 2 Satz 2 es verbietet“, und `frage_bier_mit_16` antwortet „bei 0,5 Promille ist das Bier verboten“. Die
Annahme (Atemluft alternativ, nicht modelliert) steht nur als Nebensatz in der Frage; wörtlich gelesen genügt ein Atemluftwert
unter 0,25 mg/l, auch bei Blutwert 0,5. Das ist eine Lesart (beide Grenzen kumulativ), die dort stehen muss, wo der Leser das
Ergebnis liest: im Befund und im Satz „…verbietet es“, nicht nur in der Frage.

**4. `LAG.Ruhezeit.ruhepause_keine_zusammenzaehlung`: Satz entfaltet die Definition, der Name geht darüber hinaus; „nur“ als Umkehrschluss.**
Der Satz folgt unmittelbar aus `ruhepauseGenuegt` (Simp nach Entfaltung); die Lesart „keine Zusammenzählung“ steckt in der
Definition (`pausen.any (30 ≤ p)`), nicht im Satz. Der Docstring nennt das nicht als Entfaltung (Regel „Namen halten, was
bewiesen ist“; sonst wirkt der Satz wie eine Aussage über das Gesetz). Zusätzlich behauptet der Abschnitt zur Suche, Satz 3
lasse eine andere Teilung „nur“ durch Kollektivvertrag oder Betriebsvereinbarung zu, und die Frage `frage_ruhepause_zwanzig_zehn`
schreibt, jede andere Teilung sei dem Kollektivvertrag „vorbehalten“ und Satz 2 lasse „nur“ zwei Viertelstunden zu. Der Text
von Satz 3 lautet „kann eine andere Teilung der Ruhepause zugelassen werden“, eine Befugnis; „nur“ ist ein Umkehrschluss
(plausibel wegen der Systematik, aber Lesart). Die Frage kennzeichnet das Ergebnis als Lesart, der Docstring des Satzes und der
Abschnitt zur Suche nicht ausreichend; dort sollte stehen, dass „nur“ ein Schluss aus Satz 2 und 3 ist.

## Klasse 3

**5. `Fragen/KaerntnerJugendschutz.lean`: Prosa über den Beweis hinaus.**
`frage_ausgehzeit_16` sagt, ein 15-Jähriger dürfe um 3 Uhr „nur mit Aufsichtsperson (oder triftigem Grund an einem allgemein
zugänglichen Ort)“; der Satz beweist nur `erlaubteZeit 15 (Uhrzeit.um 3 0) = false`. Dieser Teil folgt aus
`aufenthaltErlaubt_gdw`, steht aber nicht im Satz der Frage. `frage_schnaps_mit_17` schreibt „(für jedes Alter 0 bis 17 …)“;
das beweist `spirituose_nikotin_verbot_gdw_unter_18` für `stoffVerboten`, nicht für `abgabeVerboten`, das die Frage beweist
(nur 17 und 18). Entweder in den Satz aufnehmen oder auf den Satz im Modul verweisen.

**6. LAG: Quellenangaben nicht offline prüfbar, Trefferliste uneinheitlich.**
In `.ris-cache/` liegt nur der Haupttext von RS0102995; der Beisatz T1 (8 ObA 167/02w, Zitat »vom Arbeitnehmer innerhalb eines
vorgegebenen Zeitraums frei gewählt werden«), der VwGH-Rechtssatz zu 93/18/0025 und der Wortlaut von § 11 AZG (Zitat „drei
Ruhepausen von je zehn Minuten“, wörtliche Übereinstimmung von Abs 1 Satz 1 mit § 162 Satz 1 LAG) sind im Zwischenspeicher nicht
vorhanden; ich konnte sie nicht gegen den Text prüfen (das Review `reviews/2026-12-16-lag-ruhepause-analogie-927.md` nennt für
T1 eine Prüfung gegen die gespeicherte Seite). Außerdem fehlt 93/18/0025 in der Liste der VwGH-Treffer
(„2011/02/0227, 94/11/0108, 88/08/0114“) im Abschnitt „Stand der Suche“; woher der Rechtssatz stammt (andere Abfrage?), steht
nicht da. Vor dem Push `python3 tools/hinweise.py --nur-fehler` mit gefülltem Zwischenspeicher laufen lassen.

**7. Monotonie im Alter trägt § 4 Abs 2 nicht.**
`aufenthaltErlaubt_alter_monoton` hält die Begleitung fest; die Ausnahme minderjähriger Aufsichtspersonen (§ 4 Abs 2) hängt aber
selbst vom Alter des Kindes ab (`ausnahmeAufsicht_gdw`: `k < 14`), würde die Monotonie also brechen, sobald sie in
`aufenthaltErlaubt` einginge. Unter „Nicht modelliert“ steht § 4 Abs 2 nur im Zusammenhang mit der scharfen Grenze, nicht als
Vorbehalt der Befunde „Mit dem Alter wird nichts strenger“. Ein Satz dort würde den Befund ehrlich begrenzen.

**8. „Genau bis 15 / genau bis 17“ ohne § 3 Abs 1.**
`bierWein_verbot_gdw_unter_16`, `spirituose_nikotin_verbot_gdw_unter_18` und der Eintrag „Kärnten, Jugendschutz“ in
`site/befunde.md` sprechen von „genau bis 17 verboten“; verheiratete Jugendliche und Präsenzdiener sind nach § 3 Abs 1
Volljährigen gleichgestellt (im Modul unter „Nicht modelliert“, aber nicht bei den scharfen Grenzen). Der Eintrag sagt zwar
„Grundregeln“, benennt die Ausnahme aber nicht.

**9. LAG: Der Unterschied der Lesarten wird am Beispiel nicht gezeigt.**
Die Regel verlangt bei einer fest verdrahteten Lesart ein Beispiel, das den Unterschied zeigt. `ruhepause_keine_zusammenzaehlung`
und das `example` zeigen nur das Ergebnis der gewählten Lesart (20 + 10 genügt nicht); dass bei Zusammenzählen 30 Minuten
herauskämen, steht nur in der Prosa. Ein Satz oder Beispiel mit der Summe (`20 + 10 = 30`) wäre der geforderte Gegenpol.

## Klasse 4

**10.** `erlaubteZeit_alter_monoton`: „Schachtelung der Zeiträume lit a in lit b“ hat die Richtung vertauscht; der Zeitraum
von lit b (1 bis 5 Uhr) liegt in dem von lit a (23 bis 5 Uhr).

**11.** Formulierungen: `vereinbarung_raster_verschoben` nennt sich „Gegenbeispiel zu einer Umkehrung von
`abs1_raster_nicht_schlechter` ohne die Rasterbedingung“; es ist ein Gegenbeispiel zum Satz ohne die Voraussetzung `h2`, keine
Umkehrung. Der Docstring von `abs1_raster_nicht_schlechter` („ist die Frist höchstens zwei Monate (also erster Termin 0, 6 oder
12)“) vermischt die Frist mit dem ersten Termin. Der Docstring von `ruhepause_keine_zusammenzaehlung` („weder eine Pause unter
30 Minuten noch eine einzige Pause von mindestens 15 Minuten, solange nicht …“) ist schwer lesbar. Die Grenzminuten-Prosa sagt „der
Wortlaut verbietet nach seinem Sinn schon 23:00 Uhr“ (Wortlaut und Sinn sind hier zweierlei).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `site/befunde.md`: „nie später als fünf Monate“ jetzt mit der Hypothese (nicht rechtzeitige Kündigung). |
| 2 | `KJSG/Allaussagen.lean` (Kopf und Docstring von `heilzweck_nur_rauschmittel`): Satzbau von Abs 5 genannt, strengere Lesart ausdrücklich als feste Lesart gegen den Satzbau gekennzeichnet, Name erklärt. Definition unverändert. |
| 3 | `Fragen/KaerntnerJugendschutz.lean`: Antwort nennt die Lesart (Blutwert, Atemluftgrenze nicht modelliert) dort, wo das Ergebnis steht. |
| 4 | `LAG/Ruhezeit.lean` und `Fragen/LandarbeitsG.lean`: Satz als Entfaltung von `ruhepauseGenuegt` ausgewiesen; „nur“/„vorbehalten“ zu Satz 3 als Befugnis und Lesart formuliert. |
| 5 bis 11 | Klasse 3 und 4: nicht geändert. Die Fragen verweisen auf die Sätze des Moduls; die Beispiele und Sätze sind unverändert richtig (Fund 6: Beisatz T1 und VwGH-Rechtssatz stehen auf den gespeicherten Seiten der RIS-Website, Zitat »…« gegen sie gelesen). |

Nachtrag bei der Endprüfung (18. 12. 2026, Claude):

* Fund 2: Der Kopf nennt jetzt den Relativsatz von § 12 Abs 5 wörtlich und beide Bezüge (alle Waren oder nur ‚sonstige Waren‘);
  die frühere Aussage, der Satzbau spreche eher für die Erlaubnis, ist gestrichen, denn der Bezug ist nicht eindeutig.
* Fund 3: Auch Befund, Docstring von `promille_luecke_stoffVerboten` und `site/befunde.md` nennen jetzt den Blutwert und die nicht
  modellierte Atemluftgrenze; die Frage `frage_bier_mit_16` sprach widersprüchlich von ‚kumulativ‘ und ‚alternativ‘ und nennt jetzt
  nur, was das Modell rechnet.
* Fund 7 und 8: Befund „Mit dem Alter wird nichts strenger“ nennt § 4 Abs 2 und § 3 Abs 1 als Vorbehalt.
* Fund 10 und 11: Richtung der Schachtelung berichtigt; Docstrings von `abs1_raster_nicht_schlechter`, `vereinbarung_raster_verschoben`,
  `rechtzeitig_gdw` (Verweis auf `wirksam_zum_ist_termin` für ‚sonst danach‘) und die Grenzminuten-Prosa (Wortlaut statt ‚Sinn‘)
  umformuliert.
* Hausstil: eigene Wörter (‚nicht verboten‘, ‚immer erlaubt‘) nicht mehr in „…“.

## Review und Fix (18. 12. 2026, Review zu PR #1165)

Review: `reviews/2026-12-18-pr1165-review.md` (Urteil: nach Fixes mergen; kein Fund der Klasse 1). Die Fixes wurden ohne Lean-Bau
eingearbeitet (kleine, syntaktisch einfache Änderungen); das lokale Gate mit Bau läuft danach. Lokal geprüft: `tools/zitate.py --offline`
(nur das Bestandszitat in `LAG/Ruhezeit.lean`), `verify/zitate_gate.py`, `tools/module_erzeugen.py --pruefen`, `verify/check_sources.sh`,
`tools/stand_daten.py pruefen`. Hinweis zum Gate: In der CI fehlt der Zwischenspeicher, dort werden Dateien mit fehlenden Texten übersprungen;
die Aussage „Gate grün“ gilt für die CI nur mit dieser Einschränkung.

| Fund | Erledigung |
|---|---|
| M1 | `LAG/Ruhezeit.lean`: `NOR40196082` steht hinter „§ 11 Abs 1 Satz 2 AZG“, das Zitat wird gegen den AZG-Text geprüft. |
| S1 | `KSchG/WiederkehrendAllaussagen.lean` („Nicht modelliert“): Abs 1 ist zurückgerechnet (`Fristfunktion.rueckwaerts`), Abs 4 reiner Zeitablauf (`Fristfunktion.zeitablauf`), Verweis auf `Grundlagen.Fristende` und `reviews/2026-12-18-fristende-verjaehrung.md`. Frage 1 (`frage_abo_monat_10_und_11`) mit Vorbehalt zu Sonn- und Feiertagen. `site/befunde.md` nennt die Monatsrechnung ohne Kalender. |
| S2 | `Fragen/KaerntnerJugendschutz.lean`: `frage_bier_mit_16` und `frage_schnaps_mit_17` tragen jetzt den Allsatz (`bierWein_verbot_gdw_unter_16`, neu `abgabeVerboten_spirituose_gdw_unter_18`); die Prosa zu `frage_ausgehzeit_16` behauptet für 15-Jährige nur noch, was `erlaubteZeit` zeigt. |
| S3 | `KJSG/Allaussagen.lean`: Entfaltungssätze im Docstring als ausgewiesen gekennzeichnet; Absatz im Kopf. |
| S4 | Kopf von `KJSG/Allaussagen.lean` nennt die Überschneidung mit `Jugendschutz.Allaussagen` (PR #1162); der Befund in `site/befunde.md` wiederholt „älter ist nie strenger“ nicht mehr. |
| S5 | Neu `abgabeVerbotenAlleWaren` (andere Lesart von § 12 Abs 5), `abgabe_lesarten_gleich_ohne_anordnung`, `abgabe_lesart_unterschied` (Gegenbeispiel: 15-Jährige mit ärztlicher Anordnung). |
| S6 | Neu `ruhepauseGenuegtSumme` und `ruhepause_lesart_summe_unterschied` in `LAG/Ruhezeit.lean`; die Frage `frage_ruhepause_zwanzig_zehn` nennt die andere Lesart und trägt das Beispiel. |
| K1, K2 | `site/befunde.md`: Schranke als ganzzahlige Fassung von `hoechstens_halbes_jahr_nach_fristablauf`, Schärfe neu; Bedingung „Fristablauf nicht vor dem ersten Termin“. |
| K3 | Kopf des KSchG-Moduls: Lesart (b) folgt zum Teil schon aus Abs 1 (Grenzfall). |
| K4 | `stand/K-JSG-10000260.json` (§ 4: `Allaussagen`; §§ 8, 12: Fragenmodul) und `stand/AZG-10008238.json` (`LAG/Ruhezeit.lean`). |
| K5 | `LAG/Ruhezeit.lean`: vierter VwGH-Treffer (Ra 2015/12/0051), 93/18/0025 stammt aus einer zweiten Abfrage. |
| K6 | `LAG/Ruhezeit.lean`: AZG § 11 Abs 1 Satz 4 und Abs 5 regeln die Teilung dichter, das LAG nicht. |
| K7 | Docstring von `privat_aufenthalt_immer_erlaubt` nennt die Grenze (Vereinslokal, Gastgewerbebetrieb). |

Nicht geändert: die Modultabelle von `KJSG/Allaussagen.lean` (die ersten beiden Schlüsselsätze sind Sonderfälle der Sätze aus PR #1162).
Nicht geprüft (kein Bau): die neuen Beweise (`abgabeVerboten_spirituose_gdw_unter_18`, `abgabe_lesart_unterschied`, `ruhepause_lesart_summe_unterschied`)
und die geänderten Fragen-Theoreme; sie müssen im Gate übersetzen.

## Gate (18. 12. 2026)

Volles Gate nach dem Review-Commit grün (19 Spalten 0, mit Zwischenspeicher; die neuen Beweise übersetzen).
