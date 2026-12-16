# Review Prüfung 7 „Rechnung“ und § 14 UGB (15. 12. 2026)

Die Prüfung prüft die Pflichtangaben einer Rechnung. Neu sind:

* `Pruefungen/Rechnung.lean` enthält jetzt eine Checkliste aller Pflichtangaben nach § 11 UStG 1994 und § 14 UGB. Jede Zeile nennt die Angabe, ihre Fundstelle und ihre Folge. Wo eine Ausnahme greift, steht eine Gegenprobe dabei, etwa bei Reverse Charge, Kleinbetragsrechnungen und Leistenden im Ausland.
* `UGB/Geschaeftsbriefe.lean` ist neu und modelliert § 14 UGB: Angaben auf Geschäftsbriefen, Bestellscheinen und Webseiten, die Ausnahme für Vordrucke, Zweigniederlassungen und Zwangsstrafen.
* Die Seite `site/pruefungen/rechnung.md` erklärt die Prüfung. Den Snapshot der Berichte nagelt `verify/check_snapshots.sh` fest.

## Ablauf der Prüfung
1. **Review** durch einen zweiten Agenten. Er hat nur gelesen und keine Befunde der Klasse 1 gefunden. Befunde der Klasse 2:
   * Die Vordruck-Ausnahme (§ 14 Abs 4 UGB) galt im Modell auch für Webseiten, das Gesetz nimmt aber nur Mitteilungen und Berichte aus.
   * Die Rechtsform „sonstige“ ergab bei Kapitalangaben still „vollständig“.
   * Unbestimmte Merkmale (an einen bestimmten Empfänger, Vordruck) waren `Bool` statt Wertung.

   Klasse 3: die Lesarten zu Zweigniederlassung und Eintragung, Abs 5 Satz 3 (Zwangsstrafe gegen den Vertreter der Zweigniederlassung), Gegenproben in der Checkliste, § 11 Abs 6 UStG (Kleinbetrag nur im Inland), „Rechtsprechung nicht abgefragt“ statt „keine gefunden“.
2. **Korrekturrunde:** Alle Befunde sind umgesetzt.
   * Die Ausnahme gilt nur für Geschäftsbriefe.
   * „sonstige“ mit Kapitalangabe ergibt jetzt `offen`.
   * Die beiden Merkmale sind Wertungen ohne Voreinstellung.
   * Die Lesarten stehen im Kopf, jeweils mit einem eigenen Satz.
   * Die Checkliste hat Gegenproben, die `Pflicht.stimmt` mitprüft.
   * Teil B jedes Berichts nennt seine Lesart.

## Eigene Prüfung
* Gate nach dem Merge von `origin/main`: 18 von 19 Spalten sind 0. `zitate` meldet nur Befunde in `FMedG/Verfahren.lean` und `FMedG/Zulaessigkeit.lean`, beide Dateien hat dieser Zweig nicht geändert. Die Meldung erscheint nur, wenn deren RIS-Text im Zwischenspeicher liegt; sie wird eigens behoben.
* `stellen --streng` (§ 14 UGB): 5 von 5 Absätzen und 10 von 10 Sätzen sind zugeordnet. `hinweise`: 0.
* Mutation:
  * `UGB/Geschaeftsbriefe`: 148 gültige Mutanten, alle getötet.
  * `Pruefungen/Rechnung`: 115 gültig, 84 getötet. Die Überlebenden sind Beispielbeträge (±1 an Stellen ohne Grenze), Umstände ohne Wirkung auf die Bedingung und Daten der Gegenproben, die mangelfrei bleiben.
* `check_snapshots.sh rechnung`: OK.

## Offen
* Nicht abgefragt ist, welche Rechtsformen unter „sonstige“ Kapitalgesellschaften sind (etwa die SE).
* Die Rechtsprechung zu § 14 UGB ist nicht abgefragt.
