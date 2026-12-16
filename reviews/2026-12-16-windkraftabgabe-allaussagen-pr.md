# Review (Claude-Subagent, Gemini nicht verfügbar): Windkraft-Allaussagen, Lean-Sätze

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, gegen `.ris-cache/LBG40027529.txt` (§ 22e), `LBG40029567` und `LBG40029568`. Nichts gebaut, keine Dateien geändert, kein RIS-Abruf.

Ergebnis: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1, Klasse 4: 3.

Unauffällig, so weit nachgelesen:
- Keine leeren oder unerfüllbaren Voraussetzungen. Jede Hypothese ist durch ein `example` oder eine Frage erfüllt (Staffel ab Jahr 1, Beträge nur 2025 sowie Windkraft 2023 und 2024, `1 ≤ mw`, Monat 1 bis 12).
- Ungleichungsrichtungen stimmen mit der Prosa überein: Staffel ist schwach monoton und "nie höher als der Grundbetrag". Die Altanlage zahlt "nie mehr" (`≤`), und das Land bekommt mehr (`gem < land`).
- Grenzen sind beidseitig abgesichert: `staffel_scharf` (Jahr 4 gegen 5) und `erstfaelligkeit_folgejahr_gdw` (September gegen Oktober).
- Abrunden: `betrag_abgerundet` und `jahresabgabe_abgerundet` beweisen `10000*c ≤ s*(10000+bp) < 10000*(c+1)` bzw. die kW-Variante. Die Richtung (abgerundet, nie darüber) stimmt mit `Nat`-Division überein. Das doppelte Abrunden (Betrag je MW, dann Jahresbetrag) ist in Annahme 1 des Basismoduls offengelegt.
- Die Lesarten Höchstbetrag (Abs 5), Gemeindebeträge (Abs 2) und Fälligkeit (Abs 4) sind in Kopf, Docstring und Frage als Lesart gekennzeichnet.
- Die Antworten der vier Fragen folgen aus den Konjunkten der jeweiligen Frage-Sätze (alle Frage-Sätze sind Konjunktionen aus Allsatz und `decide`-Beispiel).

## Klasse 3 (überzogen oder nicht als Lesart gekennzeichnet)

**F1: Die Rundung "§ 22e Abs 6 letzter Satz" ist als Gesetzesaussage dargestellt, der Satz steht aber im Zusammenhang mit dem EPEX-Preisdurchschnitt.**
- Stelle: `WindkraftAllaussagen.lean` Zeile 19–20 (Kopf, "Rundung (§ 22e Abs 6 letzter Satz)"), Zeile 111 (Abschnittsüberschrift) und Zeile 113 (`betrag_abgerundet`). Ebenso `Windkraft.lean` Zeile 128 und Zeile 38.
- Wortlaut im RIS (`LBG40027529`): "Die jeweilige Ausgangsbasis für die weiteren Erhöhungen sind für die jeweiligen Folgejahre der Preisdurchschnitt des EPEX Österreich Spot Base Monthly für die vorangegangenen zehn Jahre. Dabei sind Beträge auf zwei Kommastellen abzurunden."
- Der Satz folgt unmittelbar auf die Sätze über die Preisdurchschnitte der Ausgangsbasis. Er kann sich auf diese Preisbeträge oder auf die erhöhten Abgabenbeträge beziehen. Dass er die Abgabe je Megawatt auf ganze Cent abrundet, ist eine Lesart.
- Das Basismodul nennt es nur indirekt eine "Annahme" (Annahme 1), `betrag_abgerundet` und die Rundungsbeispiele in der Frage tun so, als stünde die Rundungsrichtung im Gesetz. Die Prozentsätze der Verordnung sind ihrerseits bereits auf zwei Kommastellen gerundet.
- Folge: Das Beispiel "1 844,23 Euro" in `Fragen/Windkraftabgabe.lean` Zeile 17 hängt an dieser Lesart und an Annahme 4 (Erhöhung wirkt auch auf die Staffelbeträge der Altanlagen), beides ist in der Frage nicht als Lesart gekennzeichnet.
- Vorschlag: Im Kopf und im Docstring von `betrag_abgerundet` "Lesart" ergänzen, dass Abs 6 letzter Satz hier auf den Betrag je Megawatt bezogen wird; in Frage 1 einen Hinweis auf Lesart (Abs 6 Rundung, Erhöhung auf Staffel) einfügen.

## Klasse 4 (kleinere Unschärfen)

**F2: Befund "holt ein, nie früher" und "vorher weniger oder gleich viel" beweist nur teilweise, und der Satz steht doppelt.**
- Stelle: `WindkraftAllaussagen.lean` Zeile 35.
- Geführt als Beleg für "nie früher": `staffel_scharf`, das nur die Staffelstufe **vor** der Erhöhung betrifft. `bestand_ab_fuenf_gleich_neu` beweist Gleichheit ab Jahr 5, nicht Ungleichheit davor. Nach der Erhöhung ist für Jahr 1 bis 4 nur `≤` bewiesen (`bestand_nie_mehr_als_neu`), nicht `<`; wahr ist die strikte Aussage (z. B. 184423 gegen 409830), sie ist aber nicht als Satz vorhanden. Der Satz "die Staffelstufe selbst ist vor der Erhöhung in den Jahren 1 bis 4 echt kleiner" steht zweimal im selben Punkt.
- Vorschlag: Doppelung streichen oder einen Satz `bestand_vor_fuenf_kleiner` ergänzen.

**F3: `betrag_nicht_unter_grundbetrag` hat einen irreführenden Namen.**
- Stelle: `WindkraftAllaussagen.lean` Zeile 136.
- Der Satz beweist `s ≤ c` für den Betrag vor der Erhöhung `s` (bei der Altanlage die Staffelstufe, nicht der Grundbetrag). Docstring und Kopf sagen richtig "Betrag vor der Erhöhung", der Name sagt "Grundbetrag".
- Vorschlag: Umbenennen (etwa `betrag_nicht_unter_vor_erhoehung`) und die Texte nachziehen.

**F4: `neu_ueber_hoechstbetrag` folgt fast aus der Definition.**
- Stelle: `WindkraftAllaussagen.lean` Zeile 174–192; Kopf Zeile 21 und Befund Zeile 44.
- Der Satz gilt, weil jeder gelesene Prozentsatz positiv ist und der Höchstbetrag mit `grundCentJeMW` gleichgesetzt wird (3 000 und 1 400 Euro sind zufällig gleich dem Grundbetrag der Verordnung). Er ist ehrlich als Lesart und als "hält nur fest, was das Modell rechnet" gekennzeichnet, ist aber kein Befund über das Recht, und er bleibt auch dann wahr, wenn Abs 5 die erhöhten Beträge begrenzt, dann wäre das Modell zu korrigieren.
- Vorschlag: Im Docstring ausdrücklich sagen, dass die Gleichsetzung Höchstbetrag gleich Grundbetrag (Abs 5 gegen Verordnung § 2 Abs 1) eine Eigenschaft der Zahlen ist.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 (Rundung als Lesart) | Docstring von `betrag_abgerundet` nennt die Lesart; Frage 1 nennt die Lesarten. |
| F2 (Befund „nie früher“) | Neuer Satz `bestand_vor_fuenf_weniger`: In den Jahren 1 bis 4 zahlt die Altanlage je Megawatt auch nach Erhöhung und Abrundung echt weniger (mit Beispiel Photovoltaik, viertes Jahr, 2025). Der Befund stützt „nie früher“ jetzt darauf, die doppelte Nennung von `staffel_scharf` ist entfernt. |
| F3 (Name) | Umbenannt in `betrag_nicht_unter_vor_erhoehung`. |
| F4 (Höchstbetrag) | Docstring sagt, dass es eine Eigenschaft der Zahlen ist, kein Befund über das Recht. |
