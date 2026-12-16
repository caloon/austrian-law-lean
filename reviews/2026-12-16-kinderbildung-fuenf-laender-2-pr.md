Gemini nicht verfügbar (Kontingent erschöpft); zwei Prüfungen durch frische Subagenten (eine nach der Skill-Vorlage gegen die Gesamtfassungen, eine nur für die Lean-Aussagen) und eine blinde Neuberechnung.

# Zweite Prüfung: Kinderbildungsgesetze Kärnten, Tirol, Vorarlberg

Geprüft: `KKBBG/Gruppen`, `KKBBG/Besuchspflicht`, `TKBG/Gruppen`, `TKBG/Besuchspflicht`, `VbgKBBG/Besuchspflicht`, `Fragen/Kinderbildung`.

## Ergebnis

Klasse 1 (falsche Gesetzesaussage): keine. Alle Zahlen und Grenzen stimmen mit K-KBBG §§ 10, 21, 23, TKBG §§ 10, 26, 40 und Vbg. KBBG §§ 26, 27 überein.

## Blinde Neuberechnung (zwölf Fragen, nur Gesetzestext)

Elf Antworten stimmen mit dem Modell überein. Abweichung bei der Krippengruppe mit sechs Kindern in Tirol: Die Neuberechnung liest „abweichend davon“ als Ersatz der ganzen Spanne (Ja), das Modell liest den Wortlaut so, dass nur die Obergrenze ersetzt wird (Nein). Beide Lesarten stehen im Modul `TKBG/Gruppen` und in der Frage; keine Änderung am Ergebnis, die Frage nennt jetzt auch § 10 Abs 7.

## Erledigung

| Fund | Erledigung |
|---|---|
| Frage Kärnten 2029/30 nennt die Fassung bis 2026 als Beleg | Antwort nennt die Fassung ab 1. 1. 2027 (LKT40020078) mit derselben Staffel |
| Krippe: Lesart ohne Abs 7; Eingabe `krippeObergrenze 3 0 false` widersprüchlich | Lesart und Frage nennen die Genehmigung nach Abs 7 als nicht modelliert; Eingabe `3 3 false`; Lesart zum Bezug von „ohne Stützstunden“ ergänzt |
| Vorarlberg: `Kind` mit zwei unabhängigen Alters-Bools | ersetzt durch `vollendeteJahre : Nat`; Beispiele und Sätze angepasst |
| `entgelt_vor_pflicht` isoliert die Altersschwelle nicht | Beispiel auf ein Kind mit Schulpflicht im Folgejahr, aber ohne fünf Jahre umgestellt; Docstring angepasst |
| Docstring `entgeltfrei_grenze` („mit vier Jahren nicht mehr“) | „mit vier Jahren schon“ |
| Docstring `krippe_grenzen` (erster/letzter Wert vertauscht) | berichtigt |
| Fragen `false` für „nicht geregelt“ | Fragen auf „folgt aus § …“ umgestellt; Antworten sagen, was die Bestimmung offen lässt; der Ergebnistyp bleibt `Bool` (siehe PR-Text, offene Punkte) |
| Befund Kärnten „Zwei Tatbestände … Lebensalter“ ohne Satz | Befund auf das umformuliert, was `pflicht_nur_ohne_ausnahme` zeigt |
| Ausnahmen nach K-KBBG § 21 Abs 2 als Bescheid beschrieben | Prosa und Feldkommentar: Ausnahme kraft Gesetzes, Bescheid nach Abs 3 nur auf Antrag |
| `vergleich_tirol_entgeltfrei`: „in Vorarlberg nicht“ zu stark | auf „folgt aus § 27 Abs 1 keine Entgeltfreiheit“ abgeschwächt |
| Listen „Nicht modelliert“ unvollständig oder mit nicht vorhandenen Absätzen | Kärnten § 10 Abs 4 Satz 2, Abs 5, 6; Tirol § 10 Abs 7, § 26 Abs 2 Satz 2, Abs 8, § 40 Abs 1 Satz 2; Vorarlberg § 26 Abs 2, 5, 6, § 27 Abs 1 Satz 2 |
| Kopf Kärnten: lit c als Staffel bezeichnet, Abs 4 der Nachfolgefassung | getrennt; geänderter Abs 4 der Nachfolgefassung als nicht modelliert genannt |
| `zulaessig` (Kärnten) für lit c und d ohne Hinweis | Docstring weist die Teilgrenzen aus |
| Typos (`**`, „stand.json“, „Nicht-Abnahme“) | behoben |
| Fragen ohne Vorbehalt (Tirol Entgelt, Vorarlberg Pflicht) | Vorbehalte ergänzt |
| Satz `krippe_ausnahme_unter_untergrenze` ist Arithmetik über die Konstante 8 | bleibt; im Docstring als Folgerung aus der Lesart gekennzeichnet, kein Befund |
| `elternbeitragFrei`, `entgeltfreiImAusmass` mit `Bool` statt Offen-Ausgang | nicht geändert: Docstrings und Fragen sagen, dass `false` nur „nicht nach dieser Bestimmung“ heißt; als offener Punkt im PR-Text |
| `kleinkindZulaessig` ohne `u3 ≤ n` | nicht geändert (Eingabe mit u3 > n ist unsinnig, kein falsches Ergebnis für sinnvolle Eingaben) |
