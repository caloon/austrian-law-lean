Gemini nicht verfügbar (Claude-Subagenten)

# Review: Allaussagen KHVG §§ 9, 10, AuslBG Anlagen A bis C, WFBG Beitrag, WaffG § 23 (18. 12. 2026)

Zwei unabhängige Durchsichten nach `.agents/skills/semantische-pruefung/SKILL.md` (A: Rechtstext gegen Modell, B: nur die Lean-Aussagen) und eine Nachrechnung der neuen Fragen aus dem Gesetzestext. Beide Prüfer fanden keinen Fund der Klasse 1.

## Durchsicht A (Rechtstext gegen Modell): Klasse 1: 0, Klasse 2: 1, Klasse 3: 3, Klasse 4: 5
* K2 WFBG, Kopf „Wiener Mehrbelastung“: „höchstens ein Viertel Prozent“ ist stärker als der Satz `wien_mehrbelastung_hoechstens` (bgl / 400 + 1 Cent). Erledigt: Kopf auf die bewiesene Schranke verkürzt.
* K3 WaffG, Annahme 1: die Gegenlesart („etwa fünfzehn Jahre“) war nicht belegt. Erledigt: Zahl gestrichen, „nicht ausgeführt und nicht bewiesen“; `frage_zehn_waffen_stufen` nennt, dass das Gesetz schweigt.
* K3 `frage_wien_tirol`: „in jedem Fall“ nur an Beispielen. Erledigt: Antwort verweist auf den Allsatz `wien_ab_267_mehr` und sagt, dass die Frage nur Beispiele zeigt.
* K4 `frage_zwei_stellen` missverständlich. Erledigt: Antwort nennt Deckel je Dienstverhältnis und die Abrundung.
* Nicht geändert (K3/K4, Prosa oder Zusatz ohne Folge für die Aussagen): Anker der „zwanzig Jahre“ bei Probephase (§ 44c), Erhöhung immer um das Höchstmaß zwei (Annahme steht in `WaffG.Anzahl`), Beispielpaar 692999/693000 beim WFBG-Deckel (Abrundung macht beide gleich), fehlende Kennzeichnung „ausgewiesen“ bei `fachkraft_ohne_ausbildung_nie_zugelassen`.

## Durchsicht B (nur Lean-Aussagen): Klasse 1: 0, Klasse 2: 3, Klasse 3: 11, Klasse 4: 3
* K2 AuslBG `anlageA_ohne_qualifikation_nie_70`: Prosa „höchstens 60“ stärker als der Satz. Erledigt: Satz `anlageA_ohne_qualifikation_hoechstens_60` ergänzt, `…_nie_70` folgt daraus.
* K2 AuslBG-Befund auf der Webseite: „ungerade Höchstbeitragsgrundlage“ (im Modell nicht vorkommend) und fehlende Annahme „ohne Sonderzahlungen“. Erledigt: Befund neu gefasst.
* K2 WaffG: Gegenlesart ohne Satz (wie oben). Erledigt.
* Erledigt außerdem: „nie schwerer“ nur bei sonst gleichen Eingaben; „Alter schließt nicht aus“ meint die Mindestpunkte; WFBG-Befund „ab 267 Cent in jedem Fall“ sagt nun genau, wann die Beträge gleich sind, mit Tarifstand.
* Nicht geändert (K3/K4): fehlende Kennzeichnung „ausgewiesen“ bei mehreren Entfaltungs-Sätzen (`alterA_stufen`, `spracheBC_gedeckelt`, …), Beispiele zu `zulassungFachkraft_mono_punkte` und `zulassungSchluesselkraft_mono_punkte`, Benennung einzelner Beispiel-Sätze (`nach_drei_schritten_nur_neun`). Für ein Nachfolge-Paket vorgemerkt.

## Nachrechnung der neun neuen Fragen aus dem Gesetzestext
Die Prüferin hat die Antworten vor dem Ableiten gesehen (nicht blind). Alle neun Antworten stimmen mit ihrer Ableitung aus dem Gesetzeswortlaut überein; Vorbehalte (Lesart des Abs 4 KHVG; die Zeile „1 / 10“ der Anlage A; Rundung beim WFBG) stehen schon in den Fragen.

## Endprüfung (18. 12. 2026, Claude Opus)
Neu auf den aktuellen Stand von `main` gesetzt (nur die gemeinsamen Dateien `site/befunde.md` und `site/build.py` hatten Konflikte), jede neue Aussage gegen ihren Docstring gelesen, die Tabellen der Anlagen A bis C und § 9 Abs 3 und 4 KHVG gegen den RIS-Text verglichen, den Rechtssatz VwGH Ra 2024/03/0112 im RIS nachgelesen. Geändert:
* `frage_zwei_stellen` (WFBG): Die Antwort begann mit „Ja, die beiden Entgelte werden zusammengezählt“ und sagte damit das Gegenteil dessen, was sie zeigte. Frage und Antwort neu gefasst (der Deckel gilt je Dienstverhältnis, keine Kürzung auf die Höchstbeitragsgrundlage); der Satz rechnet jetzt den Beitrag je Stelle statt aus der Summe.
* `frage_wien_tirol` (WFBG): „in jedem Fall“ stand nur als Verweis da; der Allsatz `wien_ab_267_mehr` ist jetzt Teil des Satzes der Frage.
* KHVG, Kopf zu `omnibus_lkw`: § 2 Abs 1 Z 7 KFG 1967 (Omnibus: mehr als acht Plätze außer dem Lenkerplatz) im RIS gelesen und genannt; offen bleibt, ob dieser Begriff für das KHVG gilt.
* WaffG, Kopf: der ausgelassene Einschub des Rechtssatzes (»in Schritten von jeweils einer um zwei höheren Anzahl nach jeweils fünf Jahren«) wörtlich ergänzt, mit der Einordnung, dass er die Fassung 2018 und nur den Weg über Abs 2b betrifft.
