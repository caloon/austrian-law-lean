Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen Claude-Subagenten.

Hinweis: Der Bericht prüfte zuerst auch ein drittes Modul zum AStG. Es gehört nicht zu diesem Beitrag; die Funde dazu sind aus diesem Bericht entfernt.

Geprüft: TEG/VerschollenheitAllaussagen.lean, FSG/VormerksystemAllaussagen.lean und die Fragen-Dateien Verschollenheitsfristen und Vormerkungen, gelesen gegen die Grundmodule (Kopf und Definitionen). Es wurde nichts gebaut und nichts geändert. Alle Tagezahlen, Grenzen und Beispiele wurden von Hand nachgerechnet.

Ergebnis der Zahlenprüfung: Ohne Befund sind die TEG-Grenzen 90/93, 182/185, 366/367 (aus `monateUntergrenze`/`monateObergrenze` 89/92, 181/184, 365/366) sowie die FSG-Grenzen 24, 36 und 37 samt den Beispielen in `dritte_drei_fruehere`. Die Richtungen der Ungleichungen stimmen mit den Docstrings überein.

## Klasse 2 (direkter sachlicher Widerspruch Prosa gegen Satz)

* **TEG/VerschollenheitAllaussagen.lean, Modulkopf, erster Punkt (§ 3), zu `frist3_nie_vor_sechs_jahren`:** Der Kopf behauptet „nie im sechsten Jahr nach der letzten Nachricht oder davor“. Der Satz hat aber die Voraussetzung `tag.jahr ≤ y + 5`. Das ist das fünfte Jahr nach der Nachricht (y+1 ist das erste). Im sechsten Jahr (`tag.jahr = y + 6`) kann die Frist abgelaufen sein. Das zeigt das eigene Beispiel `frist3_nie_vor_sechs_jahren_ueber_achtzig`: Nachricht 2018, am 1. 1. 2024 gilt `frist3 = true`, und 2024 ist das sechste Jahr. Der Docstring des Satzes („höchstens fünf Jahre nach dem Jahr der letzten Nachricht“) und die Frage stimmen. Falsch ist nur die Kopfprosa. Richtig wäre „nie im fünften Jahr nach der letzten Nachricht oder davor“ oder „frühestens im sechsten Jahr“.

## Klasse 3 (überzogene oder nicht passende Behauptung)

* **Fragen/Verschollenheitsfristen.lean, `frage_soldat_vermisst`:** Die Frage ist offen gestellt („Ab wann ist die Frist des § 4 TEG abgelaufen?“), die Antwort beginnt aber mit „Nein, kein Nachteil gegenüber dem Kriegsende als Beginn“. Ein „Nein“ passt zu keiner Ja/Nein-Frage. Inhaltlich stimmen die Daten (4. 5. 2026 nach Abs 2, 1. 1. 2027 nach Abs 1, beides vom Beispiel bewiesen), nur die Einleitung ist irreführend. Der allgemeine Satz `frist4_abs2_nie_spaeter` braucht zudem `hv` (Vermisstwerden nicht nach dem Jahr der Beendigung) und ein gültiges Datum. Die Antwort nennt das nur als „wurde er während des Krieges vermisst“. Vorschlag: Frage als „Ist die Frist früher abgelaufen als nach Abs 1?“ stellen und mit „Ja“ beantworten.

## Klasse 4 (kleinere Unschärfen)

* **FSG/VormerksystemAllaussagen.lean, `fruehere_nach_neuem_ohne_wirkung`:** Der Docstring beruft sich auf „Annahme (2) im Kopf von `FSG/Vormerksystem.lean`“ für die zeitliche Reihenfolge der Liste `fruehere`. Annahme (2) dort sagt nur, dass die Liste noch zu berücksichtigende Vormerkungen enthält, nichts zur Reihenfolge. Der Modulkopf nennt die Ordnung zu Recht „eigene Annahme dieses Moduls“. Der Verweis im Docstring sollte entfallen oder auf den Modulkopf zeigen.
* **Sätze, die nur eine Definition entfalten, ohne „ausgewiesen“ (Regel Abschnitt 2.6 des Prüfskills):** FSG: `zweite_gdw`, `ein_fruehere_folge`, `dritte_zwei_gdw`, `folge_z14_gdw`, `folge_z15_gdw`, `folge_nur_vormerkung_gdw`, `folge_massnahme_gdw`, `dritte_braucht_zwei`. TEG: `frist3_iff` (reines `simp only` der Definition). Der Wert der FSG-Sätze liegt in der Lesbarkeit, sie sind aber nicht mehr als die Definition und sollten so gekennzeichnet sein.
* **Fragen/Verschollenheitsfristen.lean, `frage_vorlauf_verkuerzt`:** Die Antwort sagt, mit zwölf Monaten sei die Frist „erst am 11. 7. 2026“ abgelaufen. Bewiesen ist nur, dass sie am 11. 7. 2026 abgelaufen ist und am 11. 10. 2025 nicht. Dass der 10. 7. 2026 noch nicht reicht, steht nicht im Beweis, und es stimmt nach der Rechnung (Ende 10. 7. 2026, verstrichen ab Folgetag).

## Prüfungen ohne Befund (Ergebnis der Fragen 1 bis 5)

* Die Voraussetzungen der Sätze stehen im Docstring oder im Kopf (gültig, ab 2000, `hv`, `hne`, `hab`/`hb`). Für die Sätze mit schwacher Voraussetzung (`loeschlage_gdw` ohne die Voraussetzung, `frist4_abs2_ohne_hv`) gibt es Gegenbeispiele.
* Lesarten sind gekennzeichnet: Monatsraster beim FSG, Klemmregel, 31. Dezember als Fristende und Nachschulung beim TEG. Das Fehlen des Zeitfensters bei Z 15 und das längere Fenster bei Z 14 sind ausdrücklich als Modellgrenze beziehungsweise Lesart festgehalten.
* Die Antworten Ja/Nein stimmen in den übrigen Fragen mit Satz und Gesetz überein (`frage_fuenf_jahre_nie` Nein, `frage_zweites_delikt` Ja, `frage_drittes_delikt`, `frage_nachschulung_bei_z15` Nein).

Funde (ohne den AStG-Teil): Klasse 1: 0, Klasse 2: 1, Klasse 3: 1, Klasse 4: 3

## Erledigung

* Klasse 2 (Kopf `TEG/VerschollenheitAllaussagen.lean`, „sechsten Jahr“): behoben; der Kopf nennt jetzt „nie im Jahr `y + 5` oder davor“ und sagt, dass im sechsten Jahr die Frist schon abgelaufen sein kann.
* Klasse 3 (`frage_soldat_vermisst`): behoben; die Antwort beginnt mit dem Datum statt mit „Nein“.
* Klasse 4: Verweis auf „Annahme (2)“ in `fruehere_nach_neuem_ohne_wirkung` behoben (eigene Annahme dieses Moduls).
* Klasse 4 (entfaltende Sätze): behoben. Alle genannten Sätze tragen im Docstring den Hinweis „ausgewiesen“; die Modultabellen nennen sie nicht mehr als Schlüsselsätze (TEG: `frist3_spaetestens_nach_elf_jahren` statt `frist3_iff`; FSG: `zweite_grenzen`, `dritte_grenzen`, `nach_fenster_nur_vormerkung` statt `zweite_gdw`, `dritte_zwei_gdw`), und der Befund zum dritten Fenster stützt sich auf `dritte_grenzen` (für alle `a ≤ b ≤ a + 24`).
* Klasse 4 (`frage_vorlauf_verkuerzt`, „erst am 11. 7. 2026“): behoben; der Satz zeigt jetzt auch, dass die Frist am 10. 10. 2025 (drei Monate) und am 10. 7. 2026 (zwölf Monate) noch nicht abgelaufen ist. Ebenso zeigt `frage_soldat_vermisst` beide Grenzen (3. und 4. 5. 2026 nach Abs 2, 31. 12. 2026 und 1. 1. 2027 nach Abs 1).
* Bei der Schlussprüfung zusätzlich behoben: In `frage_drittes_delikt` hieß es, für frühere Delikte in den Monaten 0 und 24 gelte „dasselbe“; im Monat 37 folgt dort aber die besondere Maßnahme (`dritte_drei_fruehere`). Die Antwort sagt das jetzt. In `frage_nachschulung_bei_z15` steht jetzt, dass das Modell das Zeitfenster des § 30a Abs 4 bei Z 15 nicht prüft (`z15_ohne_fenster`).
