# Was Lean hier beweist (und was nicht)

<div class="warnung">
<b>Kurzfassung:</b> Ein Lean-Beweis zeigt, dass eine Aussage <i>im Modell</i> aus den aufgeschriebenen
Definitionen folgt — nicht, dass das Modell das echte Gesetz richtig wiedergibt. Offene Rechtsfragen
bleiben im Modell ausdrücklich <b>offen</b>: <i>Offen ist nie erlaubt, wirksam oder ein Anspruch.</i>
Den vollständigen Haftungsausschluss finden Sie auf der <a href="index.html#haftungsausschluss">Startseite</a>
und oben im <a href="README.md">README auf GitHub</a>.
</div>

Diese Seite trennt in drei Ebenen, was in diesem Projekt mathematisch bewiesen ist, was laufend
automatisch oder redaktionell geprüft wird und was bewusst den Gerichten, Behörden und der
juristischen Praxis überlassen bleibt. (Anregung: `WHAT_LEAN_PROVES.md` aus
[pCwOrM/lean-tr-law](https://github.com/pCwOrM/lean-tr-law), siehe auch
[Verwandte Projekte](verwandte.html#weitere-projekte-in-lean).)

## 1. Vom Lean-Kernel bewiesen

Alles auf dieser Ebene prüft der Kern (Kernel) von Lean 4 beim Bau der Bibliothek Schritt für Schritt.
Einen fehlerhaften Beweis nimmt der Kernel nicht an.

* **Typprüfung:** Jede Definition ist wohlgetypt, jede Rechnung endet, und die Querverweise zwischen den
  Modulen (Gesetzesverweise sind Importe) lösen sich auf. Das heißt nicht, dass die Regeln rechtlich
  widerspruchsfrei sind; es heißt nur, dass das Programm in sich stimmig ist.
* **Sätze und `decide`-Prüfungen:** Jeder `theorem`-Satz und jedes `example`-Beispiel wird vom Kernel
  vollständig geprüft — ob eine allgemeine Aussage für alle denkbaren Zahlen oder ein konkretes
  Zahlenbeispiel.
* **Keine Lücken, keine eigenen Axiome:** Die CI führt [verify/Axioms.lean](verify/Axioms.lean) über
  sämtliche Deklarationen der Bibliothek aus. Erlaubt sind ausschließlich die drei Standardaxiome von
  Lean (`propext`, `Classical.choice`, `Quot.sound`). Unbewiesene Lücken (`sorry`), eigene Axiome
  (`axiom`) und Rechnen am Kernel vorbei (`native_decide`) sind verboten und lassen den Bau scheitern.
* **Eigenschaften der dreiwertigen Logik:** Wo Module an
  `Grundlagen.WertungSchnittstelle` angeschlossen sind (bisher ein Teil der Module, ältere ziehen bei
  Gelegenheit nach), beweist der Kernel
  `Grundlagen.WertungSchnittstelle.Monoton` (was schon feststeht, kippt bei weiteren Wertungen nicht,
  `Grundlagen.WertungSchnittstelle.Monoton.bestimmt_bleibt`),
  `Grundlagen.WertungSchnittstelle.Exakt` (ein offener Ausgang bedeutet tatsächlich, dass zwei
  verschiedene Entscheidungen offener Wertungen zu verschiedenen Ergebnissen führen,
  `Grundlagen.WertungSchnittstelle.offen_gdw`) und
  `Grundlagen.WertungSchnittstelle.Vollstaendig` (sind alle Wertungen entschieden, ist auch das
  Ergebnis entschieden).

**Grenze dieser Ebene:** Der Kernel kennt weder das Bundesgesetzblatt noch die Rechtsprechung. Wenn eine
Definition eine Gesetzesbestimmung falsch wiedergibt, beweist der Kernel trotzdem fehlerfrei, was aus
der falschen Definition folgt.

## 2. Laufend geprüft, aber nicht vom Kernel bewiesen

Zwischen dem echten Gesetzestext und dem Lean-Modell liegen Prüfungen, die Fehler früh finden sollen,
aber keinen mathematischen Beweis der inhaltlichen Richtigkeit liefern:

* **Quellen- und Kernlogik-Prüfung ([verify/check_sources.sh](verify/check_sources.sh) und
  [verify/kernlogik.py](verify/kernlogik.py)):** Prüft vor jedem Commit und bei jedem Push in der CI, dass kein `sorry`, `axiom` oder
  `native_decide` vorkommt, dass jede zitierte RIS-Dokumentnummer in [`stand.json`](stand.json)
  verzeichnet ist, dass Literatur-Module nicht in Normmodule importiert werden und dass keine neuen
  stillen Voreinstellungen auf `Bool`- oder `Wertung`-Feldern entstehen (Altbestands-Liste in
  [verify/bool_defaults.json](verify/bool_defaults.json), die nur schrumpfen darf).
* **Wortlaut- und Stand-Abgleich gegen das RIS ([tools/zitate.py](tools/zitate.py) und
  [tools/ris.py](tools/ris.py)):** Gleicht Gesetzeszitate gegen den Text aus dem Rechtsinformationssystem
  des Bundes (RIS) ab und meldet geänderte oder künftige Gesetzesfassungen sowie neue
  Höchstgerichts-Rechtsprechung. Diese Abgleiche werden bei der Arbeit an einem Modul und vor Aktualisierungen
  angestoßen; sie laufen nicht bei jedem Push, und die Stichtage stehen in [`stand.json`](stand.json).
* **Schnappschüsse der Prüfungsseiten und Webseite
  ([verify/check_snapshots.sh](verify/check_snapshots.sh),
  [verify/check_links.sh](verify/check_links.sh),
  [verify/check_seitengroesse.sh](verify/check_seitengroesse.sh),
  [tools/dot_export.sh](tools/dot_export.sh)):** Prüft, dass die ausgegebenen Prüfberichte unter
  [Ausprobieren](ausprobieren.html) unverändert zur echten Lean-Ausgabe passen, jeder Name in Code-Schrift
  in der API existiert, die Ablaufdiagramme mit Lean übereinstimmen und Seiten überschaubar bleiben.
* **Negativkontrollen ([verify/check_negative.sh](verify/check_negative.sh)):** Absichtlich falsche Aussagen, die Lean und
  die Prüfungen ablehnen müssen (`NegativeControls/`: falsche Fristen, Beträge und Fallunterscheidungen, „offen“ als „ja“,
  falsche Monotonie; dazu ein erfundenes Zitat, ein Verweis ins Leere und verbotene Quellen). Das Gate verlangt, dass jede
  davon scheitert und die erwartete Meldung gibt. Das belegt nur, dass `decide` und diese Prüfungen nicht leer laufen und
  bei einer aufgeweichten Prüfung anschlagen; dass das Modell das Recht richtig abbildet, belegt es nicht.
* **Semantische Reviews und Mutationstests ([`reviews/`](https://github.com/haraldschilly/austrian-law-lean/tree/main/reviews)):** Inhaltliche Gegenprüfungen lesen
  RIS-Text, Rechtsprechung, Docstrings und Lean-Code gegeneinander und prüfen mit gezielten
  Code-Änderungen (Mutanten), ob die Sätze und Beispiele Fehler in den Definitionen tatsächlich
  abfangen.
* **Praxisfälle ([Praxisfälle](praxisfaelle.html)):** Entschiedene Fälle von OGH, VwGH und VfGH werden
  mit dem festgestellten Sachverhalt im Modell nachgerechnet und mit dem Spruch verglichen. Der Kernel prüft
  die Rechnung; ob Sachverhalt und Wertungen richtig aus der Entscheidung übernommen sind, prüft ein
  Mensch oder ein zweites Modell im Review. Geht ein Fall nicht auf, wird nicht der Fall angepasst, sondern
  das Modell korrigiert oder die Abweichung als Spannung festgehalten.

## 3. Bewusst offen gelassen

Was ein formales Modell nicht entscheiden kann — und auch nicht entscheiden soll —, bleibt ausdrücklich
offen:

* **Tatsachen und Beweislast:** Ob ein Ereignis stattgefunden hat oder vor Gericht bewiesen werden kann,
  ist Eingabe des Modells, kein Ergebnis von Lean.
* **Unbestimmte Rechtsbegriffe und Ermessen:** Bewertungen wie „wichtiges Interesse“, „zumutbar“,
  „sittenwidrig“ oder „schwerwiegend“ werden nicht erfunden, sondern als dreiwertige
  `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit Voreinstellung `offen` geführt. **Offen ist
  nie erlaubt, wirksam oder ein Anspruch:** Fehlt eine Wertung, liefert die Prüfung einen eigenen
  Offen-Ausgang; ebenso soll Nicht-Geregeltes oder Nicht-Modelliertes nie als „erlaubt“ ausgegeben
  werden. So lautet die Regel für neue und überarbeitete Module. Ältere Module haben noch stille
  Ja/Nein-Voreinstellungen in Eingabefeldern; wie viele, zeigt die Tabelle unten, und die Zahl darf
  nur sinken.
* **Lesarten, Rechtsprechung und Spannungen:** Wo Wortlaut, Materialien und Höchstgerichte
  auseinandergehen oder eine Auslegungsfrage unentschieden ist, weist das Modell seine Lesart aus und
  dokumentiert den Unterschied unter [Spannungen](spannungen.html), ohne vorwegzunehmen, wie ein
  Gericht im Einzelfall entscheidet. Ausgewählte Entscheidungen (OGH, VwGH, VfGH, EGMR) sind mit
  Fundstelle zitiert, ersetzen aber keine vollständige Judikatur-Datenbank.
* **Bewusste Lücken und Korrekturen:** Fast jedes Normmodul nennt im Kopf unter „Nicht modelliert“, was es
  weglässt (Ausnahmen sind einzelne Beispiel- und Sammeldateien). Inhaltliche Korrekturen an bereits veröffentlichten Modellen stehen offen in
  [CORRECTIONS.md](CORRECTIONS.md); mutmaßliche Fehler im geltenden Gesetzestext selbst werden auf der
  Seite [Fehler](fehler.html) gesammelt.

## Zahlen aus dem aktuellen Stand

Die folgende Tabelle wird beim Bau dieser Webseite automatisch aus dem Repository erzeugt (Rechtsstand
<!-- STAND -->):

<!-- WAS_LEAN_BEWEIST_ZAHLEN -->

Das sind Zählungen im Repository, kein Maß für Richtigkeit: Viele bewiesene Sätze heißen nicht, dass das Modell das Gesetz
trifft (siehe Ebene 3).

## Haftungsausschluss

Verbindlich sind ausschließlich die im Bundesgesetzblatt und in den Landesgesetzblättern kundgemachten
Texte. Dieses Projekt ist inoffiziell und bietet keine Rechtsauskunft — siehe den vollständigen
[Haftungsausschluss auf der Startseite](index.html#haftungsausschluss) sowie oben im
[README auf GitHub](README.md).
