# Indien: leanvidhan

[← Verwandte Projekte](verwandte.md)

**Indien: [Kuberwastaken/leanvidhan](https://github.com/Kuberwastaken/leanvidhan)** („The Indian Constitution Lean
Formalisation Project“, Apache-2.0, angelegt am 8. 12. 2026), mit der Seite
[leanvidhan.kuber.studio](https://leanvidhan.kuber.studio). Alle Zahlen in diesem Abschnitt sind Angaben des Projekts
(README), nicht von uns nachgezählt. Gelesen wurden README, Verzeichnisstruktur, Lakefile und NOTICE, nicht die
einzelnen Beweise.

Formalisiert ist **ein** Text, die Verfassung Indiens, dafür mit ihrer ganzen Geschichte: der Text von 1949, alle 106
Änderungsgesetze als 710 genaue Einzeländerungen, und die heutige amtliche Ausgabe. Der Kern ist eine Wiedergabe: Man
beginnt mit dem Text von 1949, wendet die Änderungen der Reihe nach an und muss die amtliche Ausgabe Wort für Wort
erhalten; das steht für alle 507 Bestimmungen als Satz in Lean (mit decide im Kernel). Dazu die Kunstgriffe: Ein Text ist
eine Zahl (seine Bytes zur Basis 256), sodass das Ausschneiden einer Klausel im Kernel eine Division ist; die
Änderungen wurden mutationsgetestet (710 Änderungen absichtlich verfälscht, Lean wies 2 955 von 2 974 Ergebnissen
zurück, die 19 übrigen liegen in inzwischen gestrichenen Artikeln). Lean 4.36 ohne Mathlib, 181 Lean-Dateien, laut
Prüfskript ohne sorry, ohne native_decide und nur mit den Standardaxiomen.

Darauf liegen mehrere Schichten. Erstens eine Regelschicht: Jede Zeile der 472 geltenden Bestimmungen ist von einem
Sprachmodell in „wer muss, darf oder darf nicht was“ gelesen, 2 623 Regeln, jede mit wörtlichem Zitat; Lean prüft, dass
jedes Zitat stimmt und keine Zeile übersprungen ist, nicht aber, dass die Regel bedeutet, was die Zeile sagt (das schreibt
das Projekt selbst unter „Limits“). Zweitens ein Datenbestand über andere Gesetze: Die Texte von 873 Zentralgesetzen sind
eingelesen, 2 321 Stellen, an denen indisches Recht veraltet oder fehlerhaft ist (etwa Verweise auf aufgehobene
Gesetze), sind aufgelistet. Drittens eine kleine Sprache für Gesetzentwürfe: Ein Entwurf (Änderungsklauseln wie
„ersetze diese Worte durch jene“) wird von Lean nur übersetzt, wenn die Worte am Stichtag wirklich im Artikel stehen,
und 39 Tests der Verfassung zeigen, was der Entwurf bricht; eine zweite Fassung der Sprache in JavaScript läuft im Browser.
Viertens Fallstudien mit Beweisen, etwa dass die im 132. Änderungsgesetz-Entwurf vorgesehene Erhöhung der Sitze um
fünfzig Prozent für 19 von 36 Bundesstaaten keine ganze Zahl ergibt, und ein Satz über die Lehre von den Grundstrukturen
der Verfassung. Die vier Entwürfe (129. bis 132.) stehen als Lean-Dateien im Repo.

**Unterschiede zu diesem Projekt.** Gemeinsam ist die Tiefe: Auch leanvidhan beweist Sätze über Modelle und rechnet mit
Fristen, nicht nur mit Verweisen, und prüft Gesetzentwürfe vor dem Beschluss. Anders ist der Zuschnitt. leanvidhan nimmt
einen einzigen Text, die Verfassung, und geht in der Änderungsgeschichte bis ins einzelne Wort; dieses Projekt nimmt viele
Gesetze und geht bei jedem nur so weit, wie ein Modell für einen Sachverhalt es braucht. Eine Rechtsprechungsschicht fehlt
dort noch: Die Entscheidungen des Supreme Court stehen unter „What's next“, nicht im Bestand. Und die 2 623 Regeln sind dort
Daten mit Zitat; die Beweise stehen in von Hand geschriebenen Modellen und Fallstudien daneben, nicht in Regeln, die einen
Sachverhalt beurteilen. Ob und wie weit das Projekt Fassungen anderer Gesetze nach Stichtag führt, haben wir nicht geprüft.

[← Verwandte Projekte](verwandte.md)
