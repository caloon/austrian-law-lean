# Plan

*Inoffiziell, keine Rechtsauskunft (siehe [Haftungsausschluss](index.html#haftungsausschluss)).*

Diese Seite gibt einen Überblick: wohin das Projekt will, woran gerade gearbeitet wird und wie man mitmachen kann. Einzelne Aufgaben,
Fehlermeldungen und Vorschläge stehen im [Issue-Tracker](https://github.com/haraldschilly/austrian-law-lean/issues); die Arbeitsregeln
für alle Beteiligten stehen in [`AGENTS.md`](https://github.com/haraldschilly/austrian-law-lean/blob/main/AGENTS.md).

## Ziel

1. **Erklären.** Zeigen, was beim Formalisieren über ein Gesetz sichtbar wird: Verweise, Lücken, versteckte Annahmen, Stellen, an denen ein
   unbestimmter Begriff alles entscheidet.
2. **Law as Code, wo das Recht rechnet.** Ausführbare Modelle mit bewiesenen Eigenschaften, etwa ein Steuertarif mit dem Beweis, dass mehr
   Einkommen nie weniger netto bedeutet.

Nicht-Ziele: keine Rechtsauskunft, kein Rechner für Bürgerinnen und Bürger, kein Anspruch auf Vollständigkeit eines Modells. Vom Unionsrecht
wird nur der Kern modelliert (Rahmen, Vorrang, Auslegung und einzelne Rechtsakte, wo ein österreichisches Modul sie braucht).

## Stand

Aktueller Umfang (Rechtsstand <!-- STAND -->): <!-- KENNZAHLEN -->. Was genau erfasst ist, zeigen die Seiten [Inhalt](inhalt.html),
[Karte](karte.html) und [Gesetze](gesetze.html) (Paragraph für Paragraph).

## Wie ein Modul entsteht

Jedes Modul zitiert den Wortlaut aus dem [RIS](https://www.ris.bka.gv.at) mit Fassungsdatum, nennt ausdrücklich, was **nicht** modelliert ist, und
enthält mindestens einen nicht trivialen bewiesenen Satz, ein Beispiel (auch aus der Rechtsprechung) und einen kurzen Befund: Was hat das
Formalisieren gezeigt? Rechtliche Aussagen werden am Gesetzestext oder an Rechtssätzen belegt. Wo der Wortlaut mehrere Lesarten zulässt, führt
das Modell sie getrennt und beweist, wann sie auseinandergehen. Eine Reihe automatischer Prüfungen sichert das ab (Zitate gegen das RIS,
Hashes der Normtexte, Mutationstests, Seitengrößen, Referenzwerte aus einer unabhängigen Rechnung).

## Was bisher geschah

* **Basis und die ersten fünfzehn Ringe:** Zivilrecht, Familie und Erbe, Strafrecht, Verwaltungsverfahren, Steuern und Abgaben, Sozialversicherung,
  öffentlicher Dienst, Verbraucherschutz, Wohnen, Landesverfassungen und Landesrecht, Vollstreckung und mehr, jeweils von den alltagsnächsten Gesetzen
  nach außen.
* **Ring 16:** Straßenverkehr und Führerschein, Betriebsverfassung, Gewerbe, Polizei, Seuchenrecht, Gas, Entsendung, Barrierefreiheit,
  Handelsvertreter, Gentechnik und die vollständigen Grundrechte.
* **Methodenschicht:** Auslegungsquellen, Wertungen und Abwägung, Befundarten und Register, Lesarten mit Beweis.

## Woran gerade gearbeitet wird

* **Abdeckung der großen, wichtigen Gesetze** (zuerst ABGB, StGB, AVG, ZustG, KSchG, B-VG und MRG): jeder Paragraph wird mindestens
  erfasst, das heißt mit Wortlaut zitiert und gegen das RIS geprüft; wo der Text es hergibt, wird er modelliert. Die Seite [Gesetze](gesetze.html)
  zeigt den Stand Paragraph für Paragraph.
* **Verwaltungspraxis:** BMF-Richtlinien als eigene, gekennzeichnete Ebene neben dem Gesetz ([Richtlinien](richtlinien.html)); überholte Stellen
  sind markiert.
* **Befunde und Fehler im geltenden Recht:** Mehrdeutigkeiten, Verweisfehler und Redaktionsversehen mit Beleg am RIS-Text
  ([Befunde](befunde.html), [Fehler](fehler.html), [Spannungen](spannungen.html)).
* **Qualitätssicherung:** Reviews nach jedem Paket, Mutationstests, Referenzwerte (Golden Vectors) für Datums- und Geldrechnung.

## Wie es weitergeht

* Mehr große Gesetze mit Detailseite (Gliederung und Status je Paragraph), das ABGB zuerst im Vertragsrecht.
* Weitere Richtlinien und Erlässe (im [Stufenbau](diagramme/stufenbau.html) stehen sie ohne Rang neben den Stufen).
* Ausbau der Fälle aus der Praxis ([Fälle](faelle.html), [Praxis](praxisfaelle.html)) und der [Prüfungen](pruefungen.html) von Dokumenten.
* Laufende Aktualisierung gegen das RIS bei Gesetzesänderungen.

## Mitmachen

Im [Schnellstart](mitmachen.html) kannst du deinem KI-Agenten eine Aufgabe geben.
Die [Hall of Fame](hall-of-fame.html) zeigt Beiträge, die ins Projekt eingeflossen sind.

Fehler im Modell oder im Gesetzestext, Wünsche für weitere Gesetze und Fragen gehören in den [Issue-Tracker](https://github.com/haraldschilly/austrian-law-lean/issues).
Wer Code oder Module beisteuern will, liest zuerst [`AGENTS.md`](https://github.com/haraldschilly/austrian-law-lean/blob/main/AGENTS.md)
und das [README](https://github.com/haraldschilly/austrian-law-lean).
