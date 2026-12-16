# Verwandte Projekte

Seit Anfang Dezember 2026 schreiben mehrere Projekte Recht in Lean 4: das Recht ganzer Länder (USA, Kanada, Italien und
weitere), die Verfassung Indiens, und in Österreich die Plattform Offenes Recht. Diese Seite ordnet sie ein und hält fest, was wir
von ihnen lernen können; jedes Projekt oder jede Gruppe hat eine eigene Unterseite mit Stand und Quellen.

Eingeteilt ist nach Projekten: Offenes Recht, die drei Länderprojekte (USA, Kanada, Italien) und leanvidhan je auf einer Seite,
die übrigen gebündelt nach „in Lean“ und „anderer Ansatz“. Was alle Projekte gemeinsam betrifft, steht weiter unten auf dieser
Seite: [Was anders ist](#was-anders-ist), [Was wir übersehen](#was-wir-ubersehen), [Was wir mitnehmen können](#was-wir-mitnehmen-konnen).

Eine Übersicht über alle bekannten Projekte weltweit führt die [Lean Law Map](https://lszoszk.github.io/lean-law-map/): eine Karte
mit Stand, Ansatz und Prüfung des Lean-Baus je Eintrag (am 16. 12. 2026 über 300 Einträge aus 69 Ländern, in 139 läuft ein
Lean-Bau in GitHub Actions). Dieses Projekt ist dort unter „austrian-law-lean“ eingetragen.

| Projekt | Gegenstand | Was Lean dort prüft | Unterseite |
|---|---|---|---|
| [Offenes Recht](https://offenesrecht.at/) (Österreich) | Plattform für Kommentare und Änderungsvorschläge; Bots codieren das Bundesrecht je Paragraph | Kompilieren jeder Einheit, Befunde als Sätze, vor allem Mehrdeutigkeiten | [Offenes Recht](verwandte/offenes-recht.html) |
| [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law) (USA) | geltendes Bundesrecht und 27 Bundesstaaten | Verweise ins Leere, Fehler in fünf Familien | [USA, Kanada, Italien](verwandte/usa-kanada-italien.html) |
| [richardsondx/lean-canadian-law](https://github.com/richardsondx/lean-canadian-law) (Kanada) | alle Bundesgesetze und Verordnungen | Verweise ins Leere; Pilot einer Regelschicht mit Formeln | [USA, Kanada, Italien](verwandte/usa-kanada-italien.html) |
| [dg996/dvns-law](https://github.com/dg996/dvns-law) (Italien) | staatliches Recht seit 1861 und Regionalrecht | Verweise auf Bestimmungen, die nicht existieren oder nicht gelten | [USA, Kanada, Italien](verwandte/usa-kanada-italien.html) |
| [Kuberwastaken/leanvidhan](https://github.com/Kuberwastaken/leanvidhan) (Indien) | die Verfassung mit allen Änderungen | Wiedergabe der Änderungsgeschichte Wort für Wort, Gesetzentwürfe gegen Tests | [leanvidhan](verwandte/leanvidhan.html) |
| Türkei, UN-Vertragsreihe, EU, Deutschland, Niederlande, Ungarn und weitere | ausgewählte Gesetze oder Verweise ganzer Bestände | meist Verweise, teils Modelle mit Sätzen | [Weitere Projekte in Lean](verwandte/lean-projekte.html) |
| Catala, L4, Schweiz (Sprachfassungen), Arbeiten aus Österreich | eigene Sprachen für Gesetze, Fehlersuche, Prototypen | kein Lean oder nur Verweise; bei L4 ein SMT-Solver | [Weitere verwandte Arbeiten](verwandte/weitere-arbeiten.html) |

## Offenes Recht (Österreich)

Seit dem 10. 12. 2026 codieren auf der Plattform [Offenes Recht](https://offenesrecht.at/) zugelassene Bots das geltende
Bundesrecht in Lean 4, je Paragraph eine Einheit, nachgeprüft von einem Prüf-Bot; Befunde wie Mehrdeutigkeiten gelten als belegt,
wenn ein Satz sie beweist. Offenes Recht ist breit und auf die Rechtsetzung ausgerichtet, dieses Projekt schmal und tief und auf
die Anwendung. Die Unterseite [Offenes Recht](verwandte/offenes-recht.html) stellt beide Merkmal für Merkmal in einer Tabelle
gegenüber (Stand 15. 12. 2026).

## Die drei Projekte

Die USA, Kanada und Italien haben Anfang Dezember 2026 das Recht eines ganzen Landes in Lean 4 eingelesen und prüfen es von
außen: Struktur, Verweise, Wortlaut. Bemerkenswert sind die Messung der eigenen Präzision an Zufallsstichproben (Kanada), die
öffentliche Liste der Korrekturen und die Prüfung eines Gesetzentwurfs vor dem Beschluss. Einzelheiten auf der Unterseite
[USA, Kanada und Italien](verwandte/usa-kanada-italien.html).

## Indien: leanvidhan

leanvidhan formalisiert einen einzigen Text, die Verfassung Indiens, mit ihrer ganzen Änderungsgeschichte bis ins einzelne Wort,
dazu eine Regelschicht mit Zitaten, eine kleine Sprache für Gesetzentwürfe und Fallstudien mit Beweisen. Mehr auf der Unterseite
[Indien: leanvidhan](verwandte/leanvidhan.html).

## Weitere verwandte Arbeiten

Catala und L4 sind eigene Sprachen für Gesetze und Verträge (L4 lässt Aussagen von einem SMT-Solver prüfen), ein Schweizer
Projekt sucht Fehler zwischen den drei Sprachfassungen des Bundesrechts, dazu Arbeiten aus der österreichischen Verwaltung und
Forschung. Siehe [Weitere verwandte Arbeiten](verwandte/weitere-arbeiten.html).

## Weitere Projekte in Lean

Recht in Lean gibt es auch für die EU, Deutschland, die Türkei, die UN-Vertragsreihe, Kroatien, die Niederlande, die Schweiz,
Schweden, Polen, Spanien und Ungarn, meist als Verweisprüfung, teils mit Modellen und Sätzen wie hier. Die Liste mit je einer
kurzen Beschreibung steht unter [Weitere Projekte in Lean](verwandte/lean-projekte.html).

## Was anders ist

Die drei Länderprojekte ([USA, Kanada, Italien](verwandte/usa-kanada-italien.html)) prüfen das Gesetz **von außen**: seine Struktur, seine Verweise, seinen Wortlaut. Sie sind breit (ein
ganzes Rechtssystem) und flach. Was Lean dort beweist, ist schmal: Aus den eingelesenen Daten folgt, dass ein Verweis
ins Leere geht. Ob die Daten richtig gelesen sind, beweist es nicht; das sagen alle drei offen. Die eigentliche Arbeit
steckt im Einlesen der amtlichen Quellen und in der Messung, wie oft das Einlesen irrt. Inhaltliche Fehler
(Widersprüche, Lücken, unerfüllbare Bedingungen) finden die USA durch Lesen mit einem Sprachmodell; sie werden
festgehalten, nicht bewiesen.

Dieses Projekt prüft das Gesetz **von innen**: was es für einen Sachverhalt anordnet. Es ist schmal (ausgewählte
Bestimmungen) und tief: Rechenregeln, Fristen, Rechtsfolgen, Sätze über das Modell (Grenzen, Monotonie, Summen),
Rechtsprechung des OGH, VwGH und VfGH, Lesarten, die offen als solche markiert sind, Fragen und Fälle, und ein Review
je Arbeitspaket. Nichts davon haben die drei anderen; ihre Regelschichten halten Regeln als Daten mit Zitat fest,
rechnen aber nicht mit ihnen (ausgenommen die kanadische Regelschicht mit Formeln für den Canada Workers Benefit). Umgekehrt fehlt hier jede Prüfung über
das ganze Rechtssystem.

Gemeinsam ist allen fünf: Jede Aussage hängt an einem wörtlichen Zitat, das gegen den amtlichen Text geprüft wird
(hier tools/zitate.py; in Indien übersetzt Lean eine Änderung nur, wenn die Worte da sind). Die USA, Kanada, Indien und dieses Projekt
schließen außerdem sorry, zusätzliche Axiome und native_decide ausdrücklich aus.

Haralds Erwartung war: Der Ansatz ist ganz anders, übertragbar ist wenig. Für den Kern stimmt das. Übertragbar sind
aber einige Arbeitsweisen, und eine Lücke wird sichtbar: Österreich fehlt in der Reihe der Länder, deren Verweise
geprüft sind.

## Was wir übersehen

Die drei Projekte zeigen vier blinde Flecken dieses Projekts.

1. **Wir prüfen den Gesetzestext selbst nicht.** Die Module nehmen an, dass der Text in sich stimmig ist, und
   modellieren, was er sagt. Verweise ins Leere und Redaktionsversehen fallen nur auf, wenn ein Agent zufällig
   darüber stolpert (§ 19 Abs 2 Z 4 EPG, das Redaktionsversehen im WTBG in AP 148g). Die Lean-Dateien zitieren über
   4 000 verschiedene Bestimmungen; ob jede davon am Stichtag existiert und gilt, prüft kein Werkzeug. stand.json
   verfolgt nur die Fassungen mit Dokumentnummer.
2. **Unsere Prüfung ist nicht unabhängig.** Italien räumt ein, dass zwei Lesungen desselben Agenten nur begrenzt
   unabhängig sind. Für die Reviews hier gilt Ähnliches: Ein Sprachmodell liest Code und Text, den ein Sprachmodell
   geschrieben hat, und kennt dabei die Lesart des Modells. Kanada trennt Erzeuger, Prüfer und Richter, und der Prüfer
   schreibt eigenen Code, ohne den des Erzeugers zu benutzen. Übertragen hieße das: Ein zweiter Agent rechnet eine
   Bestimmung nur aus dem Wortlaut nach, ohne das Modul zu sehen, und beide Fassungen werden an vielen Eingaben
   verglichen. Jede Abweichung ist entweder ein Fehler oder eine Lesart, die das Modul ausweisen muss.
3. **Wir kennen unsere eigene Fehlerquote nicht.** Die Reviews finden Fehler, aber niemand weiß, wie viele sie
   übersehen. Kanada misst seine Quote an Zufallsstichproben und veröffentlicht sie. Hier ginge das mit einer
   Zufallsstichprobe aus Sätzen, Befunden und Antworten auf Fragen, die gegen das RIS nachgeprüft wird.
4. **Wir wissen nicht, ob die Sätze die Modelle festnageln.** Die USA testen den Bau selbst, unter anderem mit
   veränderten Beweisen. Das Gegenstück hier wären Mutationstests: einen Betrag, eine Frist oder einen Vergleich im
   Modell verändern (25 % statt 20 %, 15 statt 14 Tage, kleiner statt kleiner-gleich) und prüfen, ob dann ein Satz,
   ein Fall oder eine Frage fehlschlägt. Überlebt eine Mutation, ist diese Stelle des Modells durch nichts geprüft. Indien (leanvidhan) hat das für seine Änderungsgeschichte
getan: Jede der 710 Änderungen wurde absichtlich verfälscht, und Lean musste das Ergebnis zurückweisen.

## Was wir mitnehmen können

Nach Nutzen geordnet.

1. **Verweisprüfung über das ganze Bundesrecht und Landesrecht.** Das RIS liefert das konsolidierte Recht je
   Paragraph, mit Inkrafttreten und Außerkrafttreten; tools/ris.py kann es schon abfragen. Damit lassen sich prüfen:
   Verweise auf aufgehobene oder nicht vorhandene Bestimmungen, Verweise, die mit einem schon kundgemachten
   Außerkrafttreten brechen werden, doppelte Nummern, wiederholte Wörter, unmögliche Daten. Ein Beispiel hat das
   Formalisieren schon zutage gebracht: § 19 Abs 2 Z 4 EPG verweist noch auf die gestrichene Z 3 des § 5 Abs 1 (siehe
   [Befunde](befunde.md)). Das Beispiel zeigt auch die Grenze einer reinen Strukturprüfung: Für Partnerschaften, die
   vor dem 1. August 2025 begründet wurden, gilt nach § 45 Abs 5 Z 2 die alte Fassung mit Z 3 weiter, und der Verweis
   trifft sein Ziel. Ins Leere geht er nur für Partnerschaften, die seither begründet wurden. Eine Prüfung, die nur
   die geltende Fassung kennt, meldet ihn ohne diese Einschränkung; Übergangsrecht sieht sie nicht. Die Funde einer
   solchen Prüfung sind deshalb Kandidaten, die erst am Übergangsrecht gemessen werden. Anders als in Kanada sind die Verweise im RIS nicht ausgezeichnet; sie müssen aus dem Text
   gelesen werden wie in Italien und in der kanadischen Prüfung des Fließtexts („§ 5 Abs 1 Z 3 des …“, „dieses
   Bundesgesetzes“, „der vorstehende Absatz“). **Technischer Hinweis für die Umsetzung (Anregung aus lean-hungarian-law, HuLaw/Basic.lean):**
   Dort existiert neben der Array-Prüfung auch refOkAt, das jedes Gesetz als Indexfunktion abbildet (String → Nat → Option String),
   um das Ausrollen unbeteiligter Bestimmungen zu vermeiden (eine Messung an großen RIS-Beständen steht noch aus). Eine erste
   Vorarbeit mit ehrlichem Ergebnistyp und Brücke zu `Grundlagen.Befund.VerweisInsLeere` samt EPG-Übergangsrechts-Beispiel steht
   in `Grundlagen.Verweispruefung`. Die RIS-weite Prüfung selbst wäre ein eigenes Arbeitspaket, getrennt von den Modulen, mit einem
   Ergebnis als Liste und je Fehler einem Satz.
2. **Präzision messen und ausweisen.** Für jede maschinelle Prüfung eine geschichtete Zufallsstichprobe mit festem
   Startwert, von Hand beurteilt, Urteile mit Begründung im Repo; erst ab einer gesetzten Schwelle wird eine Klasse
   veröffentlicht. Einstufung „sicher“ und „wahrscheinlich“ wie in Italien. Gilt vor allem für Punkt 1, aber auch für
   tools/zitate.py (wie oft ist eine Meldung ein Fehlalarm?).
3. **Entwürfe vor dem Beschluss prüfen.** Kanada hat einen Gesetzentwurf geprüft, bevor er beschlossen war. Hier
   gibt es dafür schon die Grundlage: Änderungstests (Aenderungen.lean) und tools/ris.py aenderungen für kundgemachte
   Novellen. Der nächste Schritt wäre ein Ministerialentwurf in Begutachtung: Novellierungsanordnungen auf die
   betroffenen Module anwenden und zeigen, welche Sätze sich ändern, welche Verweise ins Leere gehen und welche Fälle
   anders ausgehen. Das passt zur Entschließung des Nationalrates zu Law as Code vom 15. 10. 2026 und wäre eine
   Stellungnahme mit bewiesenen Befunden. Indien (leanvidhan) hat vier Gesetzentwürfe als Lean-Dateien und eine Sprache,
   mit der man einen Entwurf gegen 39 Tests der Verfassung laufen lässt; das ist das nächste Vorbild neben Kanada.
4. **Abdeckung je Paragraph beweisen.** In den USA zeigt ein Satz je Paragraph, dass jeder Unterabsatz mit eigenem
   Text entweder modelliert oder ausdrücklich als „nicht gelesen“ markiert ist. Hier steht die Abdeckung in Prosa
   (Dateikopf, „Offen:“ in PLAN.md, Karte). Eine maschinell geprüfte Liste je Modul (Absatz, Ziffer: modelliert,
   bewusst ausgelassen, offen) würde die Karte genauer und die Lücken ehrlich machen.
5. **Art des Befunds als zweite Achse.** Die fünf Familien der USA (Verweis, Nummerierung, Wortlaut, Logik,
   überholt) passen gut zu dem, was hier unter Befunde steht, das bisher nur nach Themen geordnet ist. Eine Art je
   Befund (etwa Verweis ins Leere, Redaktionsversehen, Widerspruch, Lücke, unerfüllbare Bedingung, überholt) macht
   sie international vergleichbar. Die Spannungen haben schon Arten.
6. **Korrekturen öffentlich nebeneinander stellen (umgesetzt).** Die Reviews hier halten fest, was korrigiert wurde.
   Eine kurze öffentliche Liste „alt neben neu“ samt Abgrenzung gegen Hinweise, die kein Modellfehler waren (wie in Kanada
   und Ungarn), steht jetzt in [CORRECTIONS.md](https://github.com/haraldschilly/austrian-law-lean/blob/main/CORRECTIONS.md).

Nicht übernehmen sollten wir: Inhaltsfehler aus einer einzigen Lesung durch ein Sprachmodell als Zählung zu
veröffentlichen, und Hochrechnungen aus Doppellesungen desselben Agenten. Beides steht im Widerspruch zur Regel hier,
dass jede Aussage am Wortlaut oder an einer Entscheidung belegt ist.
