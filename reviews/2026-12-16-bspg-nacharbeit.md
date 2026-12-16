# BSpG-Nacharbeit: Herabsetzung als Wertung, vorrangige Pfandrechte, Zuteilungsmasse (#996, #997)

Branch `bspg/nacharbeit-996`, Stand `origin/main` vom 16. 12. 2026. Grundlage: Issues #996 und #997 samt Kommentaren und `reviews/2026-12-13-pr991-bspg.md`.
Bericht des ausführenden Agenten, kein unabhängiges Review. Inoffiziell, keine Rechtsauskunft.

## Quellen (gelesen am 16. 12. 2026)

* RIS: BSpG §§ 3, 7, 8, 10, 11; BSpkV §§ 1, 5, 6, 7; RS0117365, RS0131384; OGH 3 Ob 45/25a (Rz 29).
* Materialien: ErläutRV 641 BlgNR XXI. GP zu Art VII (§ 7 Abs 3); ErläutRV 1130 BlgNR XVIII. GP zu §§ 8 und 10 (Stammfassung, gescanntes Original mit Textebene, `https://www.parlament.gv.at/dokument/XVIII/I/1130/imfname_262366.pdf`, S. 165 f.); der Text zu ErläutRV 641 wurde bei der Nachprüfung nicht noch einmal gelesen.
* Rechtsprechung zu §§ 7, 8 und 10 BSpG: Normsuche Justiz je 0 Treffer; Volltext „Bausparkassengesetz“: Justiz, VwGH, VfGH je 0, BVwG 9 (die Texte nach Fundstellen zu §§ 7, 8
  und 10 BSpG, „Beleihung“ und „Zuteilungsmasse“ durchsucht, keine gefunden).

Die 70 vH stehen in **§ 8 Abs 4 Satz 2** (Fonds zur bauspartechnischen Absicherung); die Zuteilungsmasse regelt **§ 8 Abs 1**. Beides sind getrennte Punkte (#996 nennt die Zuteilungsmasse nach § 8 Abs 1 und die 70 vH getrennt).

## Was geändert wurde

1. **`herabsetzungVerpflichtend` als `Wertung` (`BSpG/Zinsen.lean`; #996 Punkt 1, #997).** Voreinstellung `offen`. `abs3` rechnet weiter die strenge Lesart und ist für angegebene Werte
   bewiesen unverändert (`abs3_wie_bisher`). Die Umstellung allein lässt die Rechtsfrage aus #997 nicht offen: Wer `nein` angibt, bekommt nach der strengen Lesart `nein`. Neu sind deshalb
   `Lesart`, `abs3Lesart` und `abs3Lesarten` (beide Lesarten, dazwischen `offen`), mit `lesarten_unterscheiden_gdw`, `nur_moegliche_herabsetzung_offen` und `abs3Lesarten_monoton`.
2. **Symmetrie (#996 Punkt 2): nicht eingebaut.** § 6 Abs 1 Z 5 KSchG gilt für den Einlagenzinssatz nicht: RS0131384 (»nur Entgelt, das der Verbraucher dem Unternehmer zu zahlen hat«);
   3 Ob 45/25a lehnt auch die Analogie für Spareinlagen einer Bank ab. Kein Eintrag unter „Spannungen“ (keine Spannung zwischen Wortlaut und Rechtsprechung zu § 7 Abs 3), sondern unter „Offene Auslegungsfrage“; offen bleibt, ob „entsprechenden“ in § 7 Abs 3 BSpG dasselbe verlangt.
3. **Vorrangige Pfandrechte (`BSpG/Sicherstellung.lean`; Punkt 3).** `beleihungMitVorlasten` rechnet die Vorlasten mit der vorhandenen 80-vH-Grenze ein, `beleihung` ist zwischen beiden Lesarten
   `offen` (`beleihung_offen_gdw`). Grenzfälle in Cent: `vorlasten_grenze`, `vorlasten_grenze_ausgeschoepft`, `beleihung_grenzen`.
4. **Zuteilungsmasse und 70 vH (Punkt 4).** `Zuteilungsmasse` mit `summe` und `verfuegbar`. Zur Quote zwei Lesarten (`ZufuehrungLesart`: feste Quote oder Mindestquote), dazwischen `offen`;
   `zufuehrung_lesarten_unterscheiden_gdw`. Weniger als 70 vH ist nach beiden Lesarten `nein`: „ist … zuzuführen“ ist eine Pflicht, und für bloße Höchstgrenzen schreibt das Gesetz
   sonst (Wortlautargument, eigene Folgerung) „bis zu“ (§ 8 Abs 2) oder „höchstens“ (§ 10 Abs 1).
5. **Abnehmer.** `Fragen/Bausparen.lean`: bestehende Antworten unverändert, drei neue Fragen. `stand/BSpG-10004829.json`: Beobachtung „BSpG §7“, „§8“, „§10“ (Justiz).

## Ergebnisänderungen

Keine. Alle bisherigen Funktionen liefern für dieselben Angaben dasselbe Ergebnis (`abs3_wie_bisher`; `beleihungErlaubt` und `zufuehrungKorrekt` sind nicht geändert). Die dreiwertigen Ergebnisse stehen in
neuen Funktionen. Deshalb keine Zeile in `CORRECTIONS.md`. Berichtigt ist eine Einschätzung im Kopf von `Zinsen.lean`: RS0117365 stützt die strenge Lesart der Z 2 nicht, weil er den Verbraucher vor einer fehlenden
Senkung seines Entgelts schützt; beim Einlagenzins ist die Senkung für ihn nachteilig.

## Offene Rechtsfragen

1. **§ 7 Abs 3 Z 2 BSpG (#997):** Genügt eine verpflichtende Erhöhung bei nur möglicher Herabsetzung? Keine Entscheidung, die Materialien schweigen.
2. **„entsprechenden Änderung“ (§ 7 Abs 3 BSpG):** Verlangt das gleiches Ausmaß und gleiche Zeit?
3. **§ 10 Abs 1 Satz 2 BSpG:** Zählen vorrangige Pfandrechte zur „Beleihung“? Der Wortlaut legt es nahe, eine Quelle wurde nicht gefunden.
4. **§ 8 Abs 4 Satz 2 BSpG:** Darf mehr als 70 vH zugeführt werden?

Nicht umgesetzt, nur ein Hinweis: § 5 BSpkV setzt den Betrag für Darlehen ohne Besicherung (§ 10 Abs 4 Z 2 BSpG) mit 45 000 Euro fest; das Modell führt ihn noch unter „Nicht modelliert“.

## Mutationstest (`tools/mutiere.py`)

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| `Zinsen` | 14 | 12 | 2 |
| `Sicherstellung` | 106 | 104 | 2 |

Alle vier Überlebenden sind gleichwertig: vertauschte Argumente von `Wertung.und`; der andere Zweig, obwohl beide Lesarten dort gleich sind; zwei Schranken in `zufuehrungKorrekt`, deren
Grenzwert wegen der Teilbarkeit durch zehn nie vorkommt (schon im Review zu PR #991).

## Gates

Lokal, vor dem Commit, Basis `fd1d210b`.

| Gate | Exit |
|---|---|
| `lake build AustrianLawLean --wfail` | 0 |
| `bash verify/check_sources.sh` | 0 (erster Lauf 2, siehe unten) |
| `lake env lean verify/Axioms.lean` | 0 |
| `python3 verify/kernlogik.py` | 0 |
| `python3 verify/zitate_gate.py` | 0 |
| `python3 tools/hinweise.py --nur-fehler` | 0 |
| `python3 tools/stellen.py` | **1** (siehe unten) |
| `verify/check_snapshots.sh` | 0 |
| `verify/check_negative.sh` | 0 |
| `verify/check_golden.sh` | 0 |
| `tools/dot_export.sh --pruefen` | 0 |
| `verify/check_links.sh` | 0 |
| `verify/check_seitengroesse.sh` | 0 |

* `check_sources.sh` brach im ersten Lauf bei Schritt 17 mit Exit 2 ab (bekannter Fehler bei unvollständigem Zwischenspeicher). Behoben auf `main` mit PR #1144
  (Commit `1f322b67`); nach dem Merge von `origin/main` wiederholt: Exit 0.
* `stellen.py` (nicht verlangt) meldet im lokalen Zwischenspeicher fehlende RIS-Texte anderer Module, keinen zu den hier geänderten.
