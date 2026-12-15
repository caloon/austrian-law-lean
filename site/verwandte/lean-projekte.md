# Weitere Projekte in Lean

[← Verwandte Projekte](verwandte.md)

Stand 10. 12. 2026 (lean-tr-law und lean-treaty-law: 12. 12. 2026), nur nach Beschreibung und README der Repositorien
(bei lean-tr-law auch `WHAT_LEAN_PROVES.md`), nicht im Code gelesen. Die Sammlung stammt zum
Teil aus der README von eu-law-lean.

- [pzauner/eu-law-lean](https://github.com/pzauner/eu-law-lean): EU-Recht in Lean 4, Vorschriften als Definitionen,
  Rechtsfolgen als geprüfte Sätze, Zitate gegen den amtlichen Text aus CELLAR geprüft. Arbeitet nach demselben Muster
  wie dieses Projekt; vom selben Beitragenden wie unsere PRs zu UIG, AbgEO und Fahrgastrechten.
- [lexifina/awesome-formal-law](https://github.com/lexifina/awesome-formal-law): Verzeichnis von Projekten, die Recht
  maschinenprüfbar formalisieren, mit Entwurf gemeinsamer Standards.
- Türkei: [pCwOrM/lean-tr-law](https://github.com/pCwOrM/lean-tr-law) (Apache-2.0, Lean 4 nur Core, entstanden am
  10. 12. 2026; Zahlen unten laut Projekt, nicht nachgeprüft): handgeschriebene Modelle ausgewählter Vorschriften
  (u. a. Verfassung, Datenschutz, Strafgesetzbuch, Arbeits-, Schuld-, Erb- und Handelsrecht), eine sechsstufige
  Normenhierarchie, die Aufhebung durch das Verfassungsgericht mit Aufschubfrist samt Lücke danach und eine vierwertige
  Logik (erfüllt, verletzt, unbestimmt mit drei Gründen, Widerspruch), in der offene Rechtsbegriffe und fehlende Tatsachen
  nie als »verletzt« gelten. Dazu Prüfungen über Textmengen: Verweise zwischen Artikeln von sechs amtlichen
  UN- und Europarat-PDFs gegen den Wortlaut, ein Verweisgraph von 5 144 türkischen Gesetzen mit 1 174 kaputten Verweisen,
  amtliche Textauszüge mit SHA-256-Anker, 27 absichtlich falsche Aussagen, die der Kernel ablehnen muss, und ein
  Vergleich mit unabhängigen Python-Rechnungen. Die Datei `WHAT_LEAN_PROVES.md` trennt, was der Kernel beweist, was nur
  laufend geprüft wird und was Gerichten überlassen bleibt. **Was wir daraus mitnehmen können:** automatische Suche nach
  Verweisen ins Leere in den RIS-Texten (Seite „Fehler“), Textanker für zitierte Fassungen, eine Leserseite »Was Lean hier
  beweist«, dauerhafte Negativkontrollen und Vergleichsrechnungen für Fristen und Beträge.
- [aperswal/lean-treaty-law](https://github.com/aperswal/lean-treaty-law) (Apache-2.0, entstanden am 10. 12. 2026): die
  UN-Vertragsreihe in Lean 4; Lean prüft, welche Verweise von einem Artikel auf einen anderen ins Leere zeigen
  (laut Beschreibung 16 206 Verträge, 8 bestätigte Fehler). Dasselbe Verfahren wie unsere Suche nach Verweisen ins Leere,
  nur für Verträge.
- Deutschland: [lukaskawerau/lean4germanlaw](https://github.com/lukaskawerau/lean4germanlaw), BGB-Normpakete mit
  Quellbindung und Gegenproben; [KarstenKreh/gesetz-lean](https://github.com/KarstenKreh/gesetz-lean), Normen als
  Definitionen, Rechtsfolgen als geprüfte Sätze.
- [MaCeeeee/konflikt-lesarten](https://github.com/MaCeeeee/konflikt-lesarten): AI Act Art. 26 Abs. 6 und DSGVO
  Art. 17 Abs. 1, Lesarten und ihre Kollision.
- Kroatien: [DorianSternVukotic/hr-tax-formal](https://github.com/DorianSternVukotic/hr-tax-formal), Verordnungen
  gegen Gesetz, Verfassung und EU-Recht geprüft.
- Weitere Rechtsordnungen:
  [Niederlande](https://github.com/degrootruben/lean-dutch-law) (alle geltenden Regelungen, Verweise vom Kernel geprüft),
  [Schweiz](https://github.com/swissspidy/lean-ch-law),
  [Schweden](https://github.com/GustavFredrikson/lean-swedish-law),
  [Polen](https://github.com/tajo48/lean-pl-konstytucja) (Verfassung),
  [Spanien](https://github.com/alektebel/boe2lean),
  [Ungarn](https://github.com/szilagyipal/lean-hungarian-law) (2 048 Gesetze, reine Struktur- und Verweisprüfung nach dem Vorbild von Kanada, mit native_decide und ohne Normtexte oder Semantik; README und HuLaw/Basic.lean gelesen, Stand 11. 12. 2026).

[← Verwandte Projekte](verwandte.md)
