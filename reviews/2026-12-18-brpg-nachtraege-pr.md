# Review BRPG-Nachträge (Anerkennung, Wiederholung, Zugang), 18. 12. 2026

Zwei Prüfungen durch Claude-Subagenten (Gemini nicht verfügbar): A Gesetz gegen Modell und Prosa, B nur Lean-Sätze. Keine Funde der Klasse 1.

## A: Gesetz, Modell, Prosa
Geprüft: der Diff gegen `upstream/main`.
Normtexte: `.ris-cache/NOR40275531` (§ 8b), `NOR40192074` (§ 9), `NOR40192072` (§ 7), `NOR40192069` (§ 3), `NOR40275529` (§ 1). Die ErläutRV (368 BlgNR XXVIII. GP, 577 BlgNR XXIII. GP,
975 BlgNR XXII. GP) lagen dem Prüfer nicht vor (der Verfasser hat die tragenden Stellen am 18. 12. 2026 auf parlament.gv.at nachgelesen); der Prüfer prüft nur, ob die Prosa mehr sagt,
als ihre eigenen Zitate tragen. Nicht kompiliert (nur gelesen).

## Gesamtbild

Grenzen, Operatoren und Mengenlogik stimmen mit dem Gesetz überein. Alle neuen Sätze beweisen, was ihr Name und Docstring sagen;
die `_gdw`-Sätze sind echte Äquivalenzen. Die rechnerischen Behauptungen (Abstand k−3 bis k+3, die beiden Grenzbeispiele
181 und 184 Tage, 10. Jänner gegen 31. Jänner 2027) habe ich nachgerechnet; sie stimmen. Keine Klasse-1-Funde.

Nachgeprüft ohne Beanstandung:
* `offen_abschliessend`, `offen_pflichtfach`, `studienberechtigung_ja_gdw`: passen zu `anerkennung` (Pruefung.lean:287-293) und zu
  § 8b Abs 1, 2, 2a (Z 2 und 3 = Mathematik und Fremdsprache; „jedenfalls“ nur Deutsch und Mathematik; Gleichwertigkeit nur im
  Satz 1).
* `lesarten_verschieden_gdw`, `lesart_a_ist_niveau_ja`: richtige Äquivalenz bzw. Sonderfall; Nicht-Leerheit durch das Beispiel
  (AnerkennungAllaussagen.lean:~183).
* `gesamt_unzulaessig_gdw`, `gesamt_bestanden_gdw`, `gesamt_gescheitert_gdw`, `abgelegt_nie_unzulaessig`: stimmen mit
  `gesamt` (Pruefung.lean:507-511), § 8b Abs 4 und § 9 Satz 1 überein.
* `gesamt_lesarten_abstand`: gedanklich neu gerechnet. Beide Lesarten unterscheiden sich nur im Schritt „keine Teilprüfung vor der
  Kommission“. Der Unterschied tritt genau ein, wenn alle entfallen oder anerkannt sind und mindestens eine entfallen ist. Die
  Prosa (Befund Abs 4) stimmt, einschließlich der Einschränkung, dass Lesart B bei entfallenem Deutsch oder entfallener Mathematik
  „Bestanden“ zuließe.
* `fruehesteWiederholung_mono`, `wiederholungZulaessig_mono`, `lesarten_abstand`, `lesarten_verschieden`,
  `lesarten_abstand_grenzen`, `lesarten_beispiel_issue`, `weitererAntritt_antiton`: Richtung und Hypothesen stimmen. „Mehr als drei
  Tage“ entspricht `p + 4 ≤ b`. Die Behauptung „bei bis zu drei Tagen kann es gleich ausgehen“ stützt das Beispiel
  `fruehesteWiederholung_nicht_streng` (30./31. Dezember).
* `Fragen/Berufsreifepruefung.lean` (Ergänzung Z 15): Der Wortlaut „erfolgreicher Abschluss einer Ausbildung in der
  Pflegefachassistenz“ (NOR40275529) nennt keine Mindestdauer; die Antwort stimmt.
* `Fragen/BerufsreifepruefungAnerkennung.lean`, Frage 1: Nein für Deutsch folgt aus dem Wortlaut „Z 2 und 3“; Ja nach Lesart A
  und „offen“ nach Lesart B sind als Lesart gekennzeichnet.

## Klasse 1 (Modell falsch gegen das Gesetz)

Keine.

## Klasse 2 (Aussage sagt mehr als bewiesen oder liest falsch)

**1a. `BRPG/Zugang.lean` Z 3 lit. a: eine offene Lesart ist jetzt fest verdrahtet, ohne Vergleichssatz.**
`genuegt (.mittlereSchule d)` (Zugang.lean, Diff-Zeile 682) liefert nur noch `ja`/`nein`; die frühere Eingabe `berufsberechtigung`
und der Ausgang `offen` sind entfallen. Befund (Diff-Zeilen 615-617) und Annahme 5 (Diff-Zeilen 631-634) führen die Lesart
„Relativsatz nur für lit. b“ als Ergebnis „nach den Materialien“. AGENTS.md 3.2 („Offene Lesarten nicht im Code entscheiden“)
erlaubt eine fest verdrahtete Lesart nur, wenn der Doc-Kommentar sie als Lesart nennt **und ein Satz den Unterschied an einem
Beispiel zeigt**. Für Z 3 lit. a gibt es keinen solchen Satz: Es fehlt ein Vergleich, bei dem eine mittlere Schule ohne
Berufsberechtigung nach der anderen Lesart `nein` bzw. `offen` ist. Die Eingabe dafür wurde entfernt, so dass sich die Gegenlesart
nicht mehr ausdrücken lässt.
Zusätzlich ist die Begründung schwächer als behauptet: Der Befund sagt „gilt nach den Materialien … nur für die Schule nach
Organisationsstatut“. Annahme 5 gibt die Materialien nur „sinngemäß“ wieder (neben den berufsbildenden mittleren Schulen sollten auch
Schulen mit Organisationsstatut mit Berufsberechtigung zugelassen werden). Das sagt, dass lit. b neu hinzukam, nicht, dass der
Relativsatz lit. a nicht erfasst. Der Wortlaut lässt beide Bezüge zu (Relativsatz steht nach lit. b; Mehrdeutigkeit war in der alten
Fassung ausgewiesen und ist jetzt nicht mehr genannt). Ich konnte die Materialien nicht lesen.
Vorschlag: Bezug als Lesart nennen, Wortlaut-Mehrdeutigkeit wieder aussprechen, und wie bei Z 10 einen Vergleichssatz mit der
Gegenlesart (`mittlereSchuleMitBerufsberechtigung`) ergänzen. Alternativ die Eingabe mit Voreinstellung `.offen` zurückführen.

**1b. `BRPG/Zugang.lean` Z 10 zweite Alternative: derselbe Mangel, im Worktree schon behoben.**
In der Patch-Fassung (Diff-Zeilen 659-663, 750-753) gab es für `bhsModule` keinen Satz, der den Unterschied der Lesarten zeigt.
Der Worktree ergänzt `bhsModuleMitTaetigkeit` und `bhs_module_andere_lesart` (Zugang.lean:255-263). Das genügt für Z 10. Auch dort
steht das Zitat „entbehrlich“ aus den Materialien, das ich nicht prüfen konnte (siehe Fund 8).

**2. `Fragen/BerufsreifepruefungAnerkennung.lean:27` (Patch-Fassung): Frage 2 widerspricht dem eigenen Modulkopf. Im Worktree behoben.**
Die Patch-Fassung schrieb „im Modell zählen entfallene Teilprüfungen dabei nicht (Lesart, die Materialien sprechen dafür)“. Der Befund
in `AnerkennungAllaussagen.lean` (Diff-Zeilen 49-53) sagt dagegen, die Materialien sagten „nichts ausdrücklich“ zu entfallenen
Teilprüfungen, die ErläutRV 975 gebe „höchstens ein Zweckargument“. Der Worktree ersetzt das durch „die Materialien sagen dazu nichts
ausdrücklich“. Das ist richtig; Fund bleibt nur zur Nachverfolgung.

## Klasse 3 (klein)

**3. „In dem Maß“ in § 8b Abs 4 wird zu „unzulässig“ verengt.**
`Fragen/BerufsreifepruefungAnerkennung.lean:24-28` antwortet auf „Ist das zulässig?“ mit „die Anerkennung ist hier unzulässig“;
`Gesamt.anerkennungUnzulaessig` (Pruefung.lean:494-504) und `gesamt_unzulaessig_gdw` benennen das ganze Ergebnis so. Der Wortlaut
(NOR40275531 Abs 4) sagt: Anerkennung „nur in dem Maß zulässig, als zumindest eine Teilprüfung … abzulegen ist“. Die Rechtsfolge ist also
eine **Begrenzung** (mindestens eine der anerkannten Prüfungen entfällt als Anerkennung und ist abzulegen), nicht die Unzulässigkeit
jeder Anerkennung, und welche, sagt der Text nicht. Das Modell kennt diesen Zwischenfall nicht. Die Antwort „Nein, nicht in
diesem Umfang“ wäre genauer. Kein Fehler der Beweise; ein Hinweis in Frage und Befund („nicht alle vier Wirkungen zugleich“) wäre
ehrlicher.

**4. Fristberechnung der Wiederholung: Annahme zur Verschiebung fehlt (AGENTS.md 3.2, „Fristen: Rahmen, Beginn, Richtung“).**
`fruehesteWiederholung` (Pruefung.lean:355-357) rechnet mit `Datum.plusMonate` und `folgetag`, ohne die Bausteine aus
`Grundlagen/Fristende.lean`. Das Fristende wird nie auf einen Werktag verschoben. Das ist als „Sperre / nur Zeitablauf“
(`Fristfunktion.zeitablauf`, Fristende.lean:~400-404) vertretbar, doch dort heißt es ausdrücklich, die Einordnung sei „eine Annahme des
Aufrufers“. Weder `WiederholungAllaussagen.lean` (Befund Z. 17-35, „Nicht modelliert“ Z. 37-40) noch Pruefung Annahme 1 (Z. 117-120) nennt
diese Annahme. Die Zahlen „60 bis 63 Tage“ und „59 bis 62“ gelten nur unter ihr. Vorschlag: einen Satz in Annahme 1 und im Kopf des
neuen Moduls („Zeitablauf, keine Verschiebung auf einen Werktag: Fristfunktion.zeitablauf, Annahme“).

**5. `studienberechtigung_je_fach` (Pruefung.lean:312-320) und `studienberechtigung_ja_gdw` (AnerkennungAllaussagen.lean:~75): „nein“ für Eingaben, die der Text nicht kennt.**
Docstring: „ein Studienberechtigungsprüfungsfach Deutsch oder Fachbereich erkennt nichts an (`nein`)“. § 8b Abs 2a nennt nur „Mathematik 3“ und
„Lebende Fremdsprache 2“; eine Studienberechtigungsprüfung in Deutsch oder im Fachbereich ist keine Quelle des Gesetzes (Annahme 5 sagt das:
„niedrigere Stufen sind … keine Quelle“). Das `nein` ist daher Schweigen des Textes, als „nein“ gelesen (AGENTS.md 3.2, Umkehrschluss),
auch wenn es für eine ungültige Eingabe steht. Der Docstring ist als „Beispiele“ ausgewiesen, aber die Formulierung „erkennt nichts an“ und
das „sonst `nein`“ lesen sich wie ein Rechtsergebnis. Vorschlag: „außerhalb des Gesetzes (keine Quelle nach Abs 2a)“ statt `nein`, oder die
Eingabe auf Mathematik und Fremdsprache einschränken.

## Klasse 4 (Prosa)

**6. Zitatform der Materialien.** AGENTS.md 3.2 (Hausstil): wörtliche Rechtsprechung in »…«, Materialien in ‚…‘, „…“ nur für Normtext.
`AnerkennungAllaussagen.lean:17-21, 38-39, 45` setzt Materialien (ErläutRV 368, 975) in »…«, und `Zugang.lean:65` setzt „entbehrlich“
(aus ErläutRV 577) in „…“; das Gate vergleicht „…“ mit dem Normtext.

**7. `AnerkennungAllaussagen.lean:38` (Befund Abs 2a):** „… die Ergänzung betreffe die Pflichtfächer ‚Mathematik‘ und ‚Lebende Fremdsprachen‘ im
Zusammenhang mit den autonomen Prüfungen“. Der Teil „autonomen Prüfungen“ steht in keinem der Zitate im Kopf (Z. 17-21); ohne das Zitat im Kopf
ist die Aussage nicht überprüfbar. Zitat ergänzen oder streichen.

**8. Materialien nicht belegt im Repo.** Alle drei ErläutRV werden als „gelesen am 15. Dezember 2026“ geführt (AnerkennungAllaussagen Kopf;
Zugang Annahmen 5 und 6), liegen aber nicht in `sources/` oder `.ris-cache/`. Der frühere Review (`reviews/2026-12-15-brpg-zugang-1054.md`)
konnte sie ebenfalls nicht prüfen. Wegen Fund 1 empfiehlt sich, den gelesenen Wortlaut der tragenden Stellen (Z 3: ErläutRV 368; Z 10: ErläutRV 577)
im Kopf des Moduls wörtlich in ‚…‘ anzugeben.

**9. `AnerkennungAllaussagen.lean:148-156` `lesarten_abstand`:** Der erste Teil `anerkennungNiveau q t n = anerkennung q t ∨ ∃ f, …` ist schwächer
als der Docstring („stimmen … überein“) und wird von `lesarten_verschieden_gdw` ganz abgedeckt. Kein Fehler; der Satz ist teilweise redundant. Außerdem
heißt ein Satz gleichen Namens in `WiederholungAllaussagen` (anderer Inhalt); in der Modultabelle ist das verwechselbar.

**10. `WiederholungAllaussagen.lean:~109` Docstring `lesarten_abstand`:** „(`p` nicht nach `b`)“ ist keine Hypothese des Satzes (er gilt allgemeiner). Das ist harmlos,
sollte aber so formuliert sein („auch ohne die Voraussetzung `p` vor `b`“); sonst entspricht „k“ nur für `p ≤ b` einer Anzahl von Tagen.

## Zählung

Klasse 1: 0, Klasse 2: 3 (davon 2 im Worktree schon behoben: 1b, 2; offen: 1a), Klasse 3: 3, Klasse 4: 5 (Funde 6 bis 10).

## B: Lean-Sätze
Geprüft: Aussagen und Beispiele der Lean-Dateien (nicht das Recht). Alle Zeilenangaben beziehen sich auf den Stand
im Worktree (`AustrianLawLean/…`). Es wurde nichts verändert und nichts übersetzt, die Mutationsbefunde sind
durch Lesen der Definitionen und Beweise hergeleitet, nicht durch Lauf mit `tools/mutiere.py`.

## (a) Leere oder unerfüllbare Voraussetzungen

Keine Aussage ist leer: Alle Hypothesen sind erfüllbar (Gültigkeit, Jahr ≥ 2000, `w ⊑ w'`, `Datum.le`). Die
Beispiele (`example`) in AnerkennungAllaussagen decken jeden Ausgang ab.

* Klasse 3: `BRPG/WiederholungAllaussagen.lean:513-516, 535-539, 553-561` Die `example`/`theorem` rechnen die Werte
  direkt mit `decide`; kein Beispiel setzt die Sätze `fruehesteWiederholung_mono` (Z. 503), `lesarten_abstand`
  (Z. 545) oder `lesarten_verschieden` (Z. 566) mit ihren Hypothesen `gueltig = true`, `2000 ≤ jahr` tatsächlich
  ein. Die Nicht-Leerheit ist offensichtlich, aber nicht als Instanz geführt.
* Klasse 3: `BRPG/AnerkennungAllaussagen.lean:110, 116, 104` `anerkennung_mono_abschliessend`,
  `anerkennung_mono_pflichtfach` und `anerkennung_nicht_nein_fach` haben kein Beispiel, das die Hypothese
  (`w ⊑ w'` mit `w = offen`, `w' ≠ offen`; `anerkennung ≠ nein`) benutzt. Das `example` Z. 123-129 prüft nur die
  Tabellenwerte.

## (b) Sätze, die nur aus der Definition folgen, aber als Befund geführt werden

* Klasse 2: `BRPG/WiederholungAllaussagen.lean:583-586` und Modultabelle Z. 484: `weitererAntritt_antiton` ist im
  Docstring als „trivial, ausgewiesen“ gekennzeichnet, steht aber in der Modultabellen-Zeile (Beispiele für Sätze)
  und als eigener Spiegelstrich unter `## Befunde` (Z. 472-474). Die Hausregel (AGENTS 3.2, „Namen, Überschriften
  und Befunde“) sagt: nur entfaltende Sätze stehen nicht als Schlüsselsatz in Tabelle oder Befund. Entfernen oder
  durch einen Satz mit Inhalt ersetzen.
* Klasse 2: `BRPG/Zugang.lean:612-617, 750-753, 765-772` Befunde-Spiegelstriche zu Z 10 und Z 3 lit. a stützen
  sich auf `bhs_module_ohne_taetigkeit` (`:= rfl`, Z. 753) und `mittlere_schule_allgemein` (entfaltet `genuegt`).
  Weil das Feld für die Berufstätigkeit bzw. Berufsberechtigung aus `Vorbildung` entfernt wurde (Z. 128, 150),
  ist „braucht keine Berufstätigkeit“ nicht mehr ein Satz, sondern eine Eigenschaft des Typs: Es gibt keinen
  Eingabewert, der die Gegenlesart ausdrücken könnte. Das ist genau die Konstellation der Regel „Offene Lesarten
  nicht im Code entscheiden“: fest verdrahtete Lesart ist nur zulässig, wenn ein Satz den Unterschied an einem
  Beispiel zeigt. Der Docstring räumt ein, dass der Wortlaut es „nicht allein“ entscheidet (Z. 67). Es fehlt der
  Gegenpol (Eingabe mit Voreinstellung `.offen`, oder ein Satz, der zeigt, was bei der anderen Lesart anders
  ausginge). Siehe auch (d).
* Klasse 3: `BRPG/AnerkennungAllaussagen.lean:77-100` `lehrgang_und_studienberechtigung_nie_offen`,
  `studienberechtigung_ja_gdw`, `offen_abschliessend`, `offen_pflichtfach` sind Fallunterscheidungen über die
  Definition von `anerkennung` (`cases … <;> decide`), also eine Tabelle der Definition in Satzform. Sie sind
  nicht als „ausgewiesen“ gekennzeichnet, stehen aber im Befund (Z. 36-38) und in der Modultabelle (Z. 64) als
  Schlüsselsätze. Als Vollständigkeits-/Kontrollsätze nützlich, sollten aber so benannt werden.
* Klasse 3: `AnerkennungAllaussagen.lean:145-150` `lesart_a_ist_niveau_ja` und der erste Teil von
  `lesarten_abstand` (Z. 154-162, `Or.inl rfl` für alle Quellen außer `studienberechtigung`) folgen aus der
  Definition `anerkennungNiveau` (Fallweiche `| _ => anerkennung q t`); der Befund Z. 43 führt „Lesart A ist der
  Sonderfall der Lesart B“ als Ergebnis.
* Klasse 3: `AnerkennungAllaussagen.lean:212-225` `gesamt_gescheitert_gdw` ist nach Entfalten von `gesamt` nur
  „`any`“ als Existenzaussage; die Prosa (Z. 47, „weder erledigt noch weiteren Antritt“) wird im Satz nicht
  bewiesen, der Satz nennt nur `teilergebnis t = .gescheitert`.

## (c) Prosa verspricht mehr als der Satz

* Klasse 2: `AnerkennungAllaussagen.lean:327-331` und Befund Z. 49-50: `gesamt_lesarten_abstand` beweist nur
  `gesamt s ≠ gesamtEntfallZaehlt s ↔ …`. Docstring und Befund behaupten zusätzlich „dort ‚Bestanden‘ statt
  ‚Anerkennung unzulässig‘“; dass Lesart B dort `.bestanden` ist, steht nur im `example` (Z. 400-407, eine
  Instanz). Es stimmt (nachgerechnet: `gescheitert` ist falsch, `vorKommissionB` wahr, alles erledigt), ist aber nicht
  Teil des Satzes. Entweder Konjunkt `∧ (… → gesamt s = .anerkennungUnzulaessig ∧ gesamtEntfallZaehlt s = .bestanden)`
  ergänzen oder Prosa auf „unterscheiden sich“ kürzen.
* Klasse 2: `Fragen/BerufsreifepruefungAnerkennung.lean:843` schreibt, entfallene Teilprüfungen zählten im Modell
  nicht mit, „die Materialien sprechen dafür“. Der Modulkopf (`AnerkennungAllaussagen.lean:50-53`) sagt das
  Gegenteil: die Materialien sagen „nichts ausdrücklich“, die erste Stelle gibt „höchstens ein Zweckargument“.
  Frage und Kopf sind nicht deckungsgleich; Frage abschwächen.
* Klasse 3: `WiederholungAllaussagen.lean:467-469` „Bei einer Korrekturdauer von bis zu drei Tagen kann es
  gleich ausgehen, muss es aber nicht“: nur das „kann“ ist durch `fruehesteWiederholung_nicht_streng` belegt
  (Abstand 1 Tag), ein Beispiel für „muss nicht“ mit k ≤ 3 und Abstand der Wiederholungstage > 0 fehlt (trivial
  zu ergänzen).
* Klasse 4: `AnerkennungAllaussagen.lean:210-211` „‚gescheitert‘ geht allem anderen vor“: Die Reihenfolge der Zweige in
  `gesamt` ist unerheblich (siehe (f), Mutant 3); kein Satz zeigt, dass die Reihenfolge eine Rolle spielt. Die Aussage
  ist nur Prosa.
* Klasse 4: `lesarten_abstand` heißt in `AnerkennungAllaussagen.lean:154` und in `WiederholungAllaussagen.lean:545`
  gleich (verschiedene Namensräume) und steht in beiden Modultabellen. Das Gate verlangt bei Mehrdeutigkeit den
  Modulpräfix im Text (AGENTS 3.2, Namen in Code-Schrift); vorsorglich prüfen, ob `verify/check_links.sh` es
  auflöst.
* Die `_gdw`-Namen (`studienberechtigung_ja_gdw`, `offen_abschliessend`, `offen_pflichtfach`, `lesarten_verschieden_gdw`,
  `gesamt_unzulaessig_gdw`, `gesamt_bestanden_gdw`, `gesamt_gescheitert_gdw`, `gesamt_lesarten_abstand`) sind
  tatsächlich `↔`. `abgelegt_nie_unzulaessig` hat als Hypothese genau das, was es nennt. `lesarten_verschieden`
  („nie gleichgültig“) nennt die Voraussetzung `+4 ≤` im Docstring; die Grenze 4 ist scharf (60..63 Tage Abstand). Keine
  Beanstandung.

## (d) Nie gelesene Parameter, Konstanten, Identitäten

* Klasse 2: `Zugang.lean:150, 183` `Vorbildung.bhsModule` ist nun eine Konstante ohne Parameter, `genuegt .bhsModule = .ja`.
  Das ist per Konstruktion der in (b) beschriebene Fall: Ein Konstruktor ohne Eingabe, dessen Ergebnis konstant
  `.ja` ist, ist keine Modellierung der Tätigkeitsbedingung, sondern ihr Fehlen. `Zugang.lean:128, 174`
  `mittlereSchule` ebenso (Berufsberechtigung gestrichen). Als Entscheidung der Lesart nach Materialien
  dokumentiert, aber nicht als einstellbare Lesart. Im Kopf (Annahmen 5 und 6, Z. 91-95) ist die Lesart genannt;
  es fehlt der Satz mit Beispiel für den Unterschied (siehe Regel „Offene Lesarten“).
* Kein `let _ := p` und kein ungelesener Parameter in den neuen Modulen gefunden. In `lesarten_abstand`
  (Anerkennung, Z. 154) ist `n` im Satz gelesen. `st` bei `anerkennung_mono_abschliessend` wird gelesen.

## (e) `Bool := true/false` in Strukturen

Keine neuen Voreinstellungen. Die neuen Definitionen (`anerkennungNiveau`, `vorKommissionB`, `gesamtEntfallZaehlt`)
sind Funktionen, keine Strukturen; `Teilstand`/`Pruefungsstand` (unverändert) haben Pflichtfelder. `Quelle` hat keine
Voreinstellung. Keine Befunde. Die Warnung für `Bool`-Funktionen, die eine Wertung vergleichen: `vorKommissionB`
bildet auf `Stand` ab, nicht auf `Wertung`; unkritisch.

## (f) Mutationsempfindlichkeit (gelesen, nicht gelaufen)

1. `anerkennung`: `else w` → `else .offen` in `abschliessendePruefung`.
   Bricht `offen_abschliessend` (w = nein, f = t, nicht standardisiert) und das `example` Z. 123. Aber:
   `anerkennung_mono_abschliessend` bleibt grün (konstantes `offen` ist monoton). Überlebender in diesem
   Satz; der Satz allein trägt „ändert nichts Festes“ nur zusammen mit den gdw-Sätzen. Gleiches gilt für
   `ja`/`nein` in `lehrgang`: `anerkennung_mono_*` ist dort konstant und überlebt jeden Konstantentausch.
2. `weitererAntritt`: `≤` → `<` oder `hoechstWiederholungen 3 → 4`.
   Bricht `wiederholung_grenzen` (in Pruefung) und das `example` Z. 589; `weitererAntritt_antiton` bleibt grün
   (bleibt monoton für jede Grenze). Der Satz allein ist ein Überlebender für beide Mutanten (er ist trivial und
   so gekennzeichnet).
3. `gesamt`: Reihenfolge der Zweige tauschen (zuerst `anerkennungUnzulaessig` prüfen, dann `gescheitert`).
   `gesamt_unzulaessig_gdw`, `gesamt_gescheitert_gdw`, `gesamt_bestanden_gdw` bleiben grün, denn „alle
   anerkannt/entfallen“ schließt „gescheitert“ aus (`teilergebnis` ist dann `erledigt`) und „alle erledigt“
   ebenfalls. Gleichwertige Mutation, nicht brechbar; die Prosa „geht vor“ (Z. 210) hat damit keinen Inhalt.
   Dagegen wird `vorKommission` → `| _ => false` (beurteilt zählt nicht mehr als „vor Kommission“) gefangen:
   `vorKommission_false_iff` und damit `gesamt_unzulaessig_gdw` brechen.
4. `fruehesteWiederholung`: `Datum.folgetag` weglassen oder `plusMonate … 2` → `3`/`1`.
   Bricht `wiederholung_abstand` (Pruefung) und damit `lesarten_abstand`/`lesarten_verschieden` (beide hängen
   an ihm, die Beweise ruhen auf `omega` über seine Schranken) sowie `lesarten_abstand_grenzen` und
   `fruehesteWiederholung_toTag_eq` (Beweis nennt `plusMonate … 2`). Gefangen. Überlebender: ein Wechsel auf
   „Tage + 61“ (`plusTage 61` statt `plusMonate 2`) lässt `lesarten_abstand` und `weitererAntritt_antiton` grün,
   bricht aber `fruehesteWiederholung_toTag_eq` und die `example`s (nicht `lesarten_verschieden`, dessen
   Schranke an `wiederholung_abstand` hängt). Die gdw- und Abstandssätze sagen also nur etwas über die Schranke
   60..63, nicht über Monatslogik.
5. `anerkennungNiveau`: `else .nein` → `else .offen` für Fächer außer Mathematik/Fremdsprache: bricht
   `lesarten_verschieden_gdw` und `lesart_a_ist_niveau_ja`; `niveauStud` vertauscht → bricht `lesarten_abstand`.
   Gefangen.

## Zusätzliche Befunde

* Klasse 3: `BRPG/Zugang.lean:110` und `site/module.md:581`: Die Modultabellen-Zeile nennt
  `bhs_module_unter_drei_jahren_offen`, das in diesem Diff gelöscht wurde. Name-Link würde ins Leere laufen;
  durch `bhs_module_ohne_taetigkeit` (ausgewiesen) oder einen Satz mit Inhalt ersetzen, danach
  `python3 tools/module_erzeugen.py`. (`bhs_alternativen_allgemein` ist nur in dieser Datei gelöscht, sonst nicht
  referenziert.)
* Klasse 3: `Zugang.lean:195` Die Docstring-Zeile „Jeder Ausgang von `zugang` und `genuegt` ist erreichbar“ wurde zu
  „Beispiele … (ausgewiesen)“ umformuliert; nach der Änderung kann `genuegt` nie `offen` liefern. Das ist in
  Ordnung, aber `Zugang.lean:309-310, 336, 361-367` (Antritt) halten `zugangErfuellt : Wertung` mit `.offen` aufrecht;
  `zugang`/`genuegt` können es nicht mehr erzeugen, jetzt nur noch von Hand. Der Docstring Z. 289-290 sagt das
  („aus `genuegt` oder von Hand“).

## Erledigung

* A 1a (Z 3 lit. a fest verdrahtet): Vergleichssatz `mittlere_schule_andere_lesart` und `mittlereSchuleMitBerufsberechtigung`; Wortlaut-Mehrdeutigkeit wieder genannt; Wortlaut der ErläutRV 368 (zu Z 3) im Kopf in ‚…‘, am 18. 12. 2026 auf parlament.gv.at gelesen.
* A 1b (Z 10): `bhs_module_andere_lesart`, Wortlaut der ErläutRV 577 im Kopf; Modultabelle von `Zugang` nannte den gelöschten Satz `bhs_module_unter_drei_jahren_offen`, jetzt behoben.
* A 2 (Frage Abs 4, „Materialien sprechen dafür“): Formulierung auf „sagen nichts ausdrücklich“ geändert.
* A 3 („in dem Maß“ als Begrenzung): bleibt offen, steht unter „Offene Fragen“ im PR-Text; das Modell kennt den Zwischenfall nicht.
* A 4 (Zeitablauf, keine Verschiebung des Fristendes): Annahme im Kopf von `WiederholungAllaussagen` genannt.
* A 5 (`nein` für Studienberechtigungsprüfung in Deutsch/Fachbereich): Docstring sagt, dass das keine Aussage des Gesetzes ist.
* A 6, 7: Materialien in ‚…‘ statt »…«; nicht belegte Wendung „autonome Prüfungen“ gestrichen. A 8: tragende Stellen im Kopf. A 9, 10: Hinweise, kein Fehler.
* B: `weitererAntritt_antiton` nicht mehr in der Modultabelle (ausgewiesen trivial); Prosa zu `gesamt_lesarten_abstand` sagt, dass der Satz nur `≠` beweist; `bhsModule` als Konstante ist die Lesart nach den Materialien, mit Vergleichssatz. Überlebende Mutanten (`anerkennung_mono_*`, Antrittsgrenze) sind in den Beispielen und `wiederholung_grenzen` gefangen oder gleichwertig.

## Review und Fix (PR #1169, 18. 12. 2026)

Review: `reviews/2026-12-18-pr1169-review.md` (Urteil: nach Fixes mergen; 1 muss, 7 soll, mehrere kann). Fixes in einem Review-Commit; kein Gate, kein Vollbau.

**Muss**
* **Fundstellen der Materialien (Befund 1):** ErläutRV 577 BlgNR XXIII. GP steht jetzt als „Erläuterungen ‚Zu Z 2 (§ 1 Abs. 1 Z 8, 9 und 10 – Zugang zur Berufsreifeprüfung)‘“ (Novelle BGBl. I Nr. 118/2008) und ist als
  **Materialien zur Fassung von 2008** gekennzeichnet: Wortlaut damals (RIS, Fassung 1. 1. 2009) Abschluss des 4. Semesters; die Fassung vom 1. 6. 2012 fügte die Module hinzu; Materialien zu den späteren Änderungen nicht gelesen. ErläutRV 368 BlgNR XXVIII. GP:
  „Art. 5, zu Z 1 und 2 (§ 1 Abs. 1 Z 2, 3 und 8), Absatz ‚Z 3:‘“ (die Materialien-Zitate im Kopf wörtlich um den Satz zur ‚Unsicherheit über die Reichweite‘ ergänzt).

**Soll**
* **Z 10 zweite Alternative (Befund 2):** wieder `offen` mit beiden Lesarten. `Vorbildung.bhsModule` hat wieder die Eingabe `berufstaetigkeitMonate`; ab 36 Monaten `ja` (beide Lesarten), darunter `offen` (A, Materialien 2008: `ja`; B, Wortlaut: `nein`).
  Sätze `bhs_module_unter_drei_jahren_offen` und `bhs_alternativen_allgemein` (mit den Vergleichsdefinitionen `bhsModuleOhneTaetigkeit` und `bhsModuleMitTaetigkeit`); `bhs_module_ohne_taetigkeit` und `bhs_module_andere_lesart` entfallen. Damit liefert `genuegt` wieder `offen` (Befund 12).
* **Z 3 lit. a (Befund 3):** „die Materialien stützen die Lesart“ statt „gilt nach den Materialien“; Hinweis, dass die Materialien ‚berufsbildende‘ mittlere Schulen nennen, Wortlaut und Modell „mittlere Schule“. Z 3 lit. a bleibt als Lesart nach Materialien mit Vergleichssatz.
* **Rechtsprechung zu § 8b (Befund 4):** statt „Keine“ die beiden BVwG-Entscheidungen (W111 2294156-2, `BVWGT_20240717_W111_2294156_2_00`; W203 2240626-1, `BVWGT_20220126_W203_2240626_1_00`), Einfluss von W111 auf „abzulegen“ benannt
  (Lehrgangsprüfung ist keine vor der Kommission abzulegende Teilprüfung; nichts zu entfallenen Teilprüfungen und Abs 2a); Zitat gegen das RIS gelesen; Modultabelle angepasst; `stand/`: `BRPG §8b` / `Bvwg` für `AnerkennungAllaussagen.lean` (über `tools/integrieren.py`).
* **Abs 4 „in dem Maß“ (Befund 5):** Befund und Frage nennen die Rechtsfolge als Begrenzung; das Modell zeigt nur, dass sie greift, nicht welche Prüfung abzulegen bleibt (Frage: „Nicht in diesem Umfang, im Modell“).
* **Abs 2a, Materialien (Befund 6):** der ausgelassene Satz zu Außerkrafttreten, autonomem Gestaltungsspielraum, Niveaustufen 3 und 2 steht jetzt im Kopf; der Befund sagt, dass das Lesart A naheliegend macht, aber nichts ausdrücklich zum Nachsatz sagt; ‚terminologische Klarstellung‘ ist als Zitat der Materialien gekennzeichnet.
* **Wertetabellen (Befund 7):** `lehrgang_und_studienberechtigung_nie_offen`, `studienberechtigung_ja_gdw`, `offen_abschliessend`, `offen_pflichtfach` als „ausgewiesen: Fallunterscheidung über `anerkennung`“ gekennzeichnet, aus der Modultabelle genommen (dort `lesarten_verschieden_gdw`, `gesamt_*`) und im Befund ans Ende gestellt;
  „sonst `nein`“ nennt jetzt, wo es Schweigen des Textes ist (Studienberechtigungsprüfung in Deutsch oder Fachbereich); „nie offen“ gilt nur unter Lesart A.
* **`site/befunde.md` (Befund 8):** beide Einträge nennen die bewiesenen Sätze, „im Modell“, die Abweichung „höchstens drei Tage vom Abstand … nach beiden Seiten“ (auch in der Modultabelle).

**Kann**
* `lesarten_abstand` heißt jetzt `lesarten_abstand_niveau` (Anerkennung) und `lesarten_abstand_fristbeginn` (Wiederholung); ein dritter Satz gleichen Namens steht in `LAG/UrlaubKarenz.lean`.
* Docstring zu `lesarten_abstand_fristbeginn`: „(`p` nicht nach `b`)“ ist keine Voraussetzung; neuer Satz `lesarten_kurze_korrektur` belegt „kann gleich ausgehen, muss nicht“.
* `genuegt` und `zugang` nennen wieder, dass `offen` nur bei Z 10 zweite Alternative vorkommt; Z 15 in der Frage als Abbildung des Wortlauts, nicht als Satz über beliebige Dauern.
* Nicht geändert (Befund 11): `fruehesteWiederholung` rechnet nicht über `Fristfunktion.ende`; kein Befund dieses PR.

**Mutation** (`tools/mutiere.py`, `-j 2`): `Zugang` 63 Mutanten, 9 überlebten; gefangen durch den neuen Satz `ziffern_ohne_zahl` (Z 1, 2, 6, 7, 8, 13, 14, 15: 7 Überlebende), die Ergänzung `mittlereSchuleMitBerufsberechtigung 35 true = .nein` (Vergleichsdefinition,
Schwelle 30 statt 36) und bleibt einer: Vertauschen der Argumente von `Wertung.und` in `zugang` (gleichwertig, Kleene-`und` ist vertauschbar). `AnerkennungAllaussagen`: 12 Mutanten, 0 überlebt. `WiederholungAllaussagen` hat keine eigene Definition.
Gegen die Sätze der beiden Module mutiert (`--saetze-in`) wurden `anerkennung`, `gesamt`, `teilergebnis`, `vorKommission`, `fruehesteWiederholung`, `weitererAntritt` in `Pruefung`: 47 Mutanten, 1 überlebte (`teilergebnis`, `ausstehend` gegen `wiederholbar`);
gefangen durch ein neues Beispiel zu `teilergebnis` in `AnerkennungAllaussagen`.

## Gate (18. 12. 2026)

Volles Gate auf c6b5fe03 (mit origin/main): build=0 src=0 ax=0 ris=0 richtlinien=0 verweise=0 hoeflich=0 snap=0 links=0 kern=0 size=0 dot=0 neg=0 golden=0 karte=0 stellen=0 hinweise=0 zitate=0 werkzeuge=0, FERTIG.
