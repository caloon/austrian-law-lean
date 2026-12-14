# Richtlinien

*Inoffiziell, keine Rechtsauskunft (siehe [Haftungsausschluss](index.html#haftungsausschluss)).*

Neben Gesetzen und Verordnungen spielen in der Praxis Verwaltungsrichtlinien und Erlässe eine große Rolle — im
Steuerrecht vor allem die Richtlinien des Bundesministeriums für Finanzen (Findok). Diese Seite macht sichtbar,
welche Richtlinienstellen das Projekt heranzieht (unten: Rechtsstatus und Prüfung).

## Hier geht es weiter: die Richtlinien nach Herausgeber

Die einzelnen Richtlinienstellen (Randzahl, Fassung, Link zum Original, verweisende Lean-Module) stehen auf den
Gruppenseiten, nicht auf dieser Übersicht. Zum Öffnen eine Karte anklicken:

<!-- RICHTLINIEN_GRUPPEN -->

Die Karten werden beim Bau der Webseite aus [`quellen/richtlinien/gruppen.json`](quellen/richtlinien/gruppen.json) und
den Gruppenregistern erzeugt. Weitere Gruppen (etwa andere Ministerien) lassen sich später über einen Eintrag in
`gruppen.json`, eine Registerdatei und eine eigene Gruppenseite ohne Umbau ergänzen.

## Rechtsstatus

Richtlinien und Erlässe sind Auslegungsbehelfe der Verwaltung. Sie binden die Gerichte nicht und begründen keine
Rechte oder Pflichten über das Gesetz hinaus (so die Richtlinien selbst). Sie zeigen, wie die Finanzverwaltung ein
Gesetz anwendet; deshalb steht hier, was sie sagen, immer getrennt von dem, was das Gesetz sagt. Unter bestimmten
Voraussetzungen kann auf eine Äußerung der Verwaltung vertraut werden (Auskunftsbescheid, Amtliche Veröffentlichung);
für Richtlinien allgemein gilt das nach der Rechtsprechung des VwGH nicht in gleicher Weise.

Im Einzelnen (nur Belegtes):

* **Selbstverständnis der Richtlinien:** Die Einkommensteuerrichtlinien 2000 (EStR 2000, Einleitung) bezeichnen sich
  selbst als Auslegungsbehelf zum EStG 1988; über die gesetzlichen Bestimmungen hinausgehende Rechte und Pflichten
  können daraus nicht abgeleitet werden, und bei Erledigungen haben Zitierungen mit Hinweisen auf die Richtlinien zu
  unterbleiben.
* **Keine Bindung der Gerichte:** Erlässe und Richtlinien ohne Außenwirkung sind verwaltungsinterne Weisungen
  (Art 20 Abs 1 B-VG) und keine für Gerichte verbindliche Rechtsquelle (siehe `Grundlagen.Auslegungsquellen`;
  OGH RS0109975, 9 ObA 96/22s; VwGH 97/15/0005, 2003/14/0053, 2005/14/0093; VfGH V 95/2021 und V 27/2024 zur
  Abgrenzung von Erlass und Verordnung).
* **Treu und Glauben:** Nach der Rechtsprechung des VwGH (etwa 87/14/0091, VwSlg 6707 F/1992; 2005/15/0012;
  2007/15/0253) stellen Richtlinien keine maßgebende Rechtsquelle dar; ihnen kommt unter dem Gesichtspunkt von Treu
  und Glauben nicht dieselbe Wirkung zu wie einer verbindlichen Zusage oder Auskunft für den Einzelfall.
* **Vertrauensschutz im Einzelfall:** Ein Rechtsanspruch auf Bindung besteht beim Auskunftsbescheid (§ 118 BAO,
  `NOR40254848`, für die dort genannten Bereiche). Bei der Nachsicht wegen Unbilligkeit (§ 236 BAO; § 3 Z 2 lit b der
  Unbilligkeitsverordnung, BGBl. II Nr. 435/2005 idF II Nr. 236/2019, `NOR40216988`) sind nicht offensichtlich
  unrichtige Rechtsauslegungen erfasst, die als *Amtliche Veröffentlichung* in der Findok (oder im Amtsblatt der
  österreichischen Finanzverwaltung) erschienen sind; ob allgemeine Richtlinien ohne diese Kennzeichnung darunter
  fallen, ist hier nicht geprüft.
* **Fassungsdatum ist kein Anwendungszeitraum:** Das in der Quelle angegebene Fassungsdatum nennt den Stand der
  Richtlinie, nicht den Zeitraum, ab dem ihr Inhalt für einen einzelnen Sachverhalt angewendet wird.

## Kennzeichnung im Projekt

Gesetz und Verwaltungspraxis bleiben im Projekt streng getrennt: Eine Richtlinie tritt nie an die Stelle des Gesetzes,
sondern steht als eigene Ebene daneben (**„nach Gesetz / nach Richtlinie“**). Der Ausbau dieser Trennung im Lean-Modell
ist Gegenstand von Paket R3 (ein erster Baustein mit `Grundlagen.Richtlinie` und `EStG.GeerbteWohnung` liegt bereits
vor; die übrigen Module mit Richtlinienzitaten folgen schrittweise und kennzeichnen die Verwaltungspraxis bis dahin
ausdrücklich im Dateikopf). Wo der Wortlaut des Gesetzes und die Verwaltungspraxis auseinandergehen, hält das Projekt
den Unterschied zusätzlich unter [Spannungen](spannungen.html) fest.

## Abrufdatum, Hash und Prüfung

Jede im Projekt verwendete Richtlinienstelle wird mit Fassung, **Abrufdatum** und dem **SHA-256-Hash** ihres
normalisierten Textes im maschinenlesbaren Register unter
[`quellen/richtlinien/gruppen.json`](quellen/richtlinien/gruppen.json) und den jeweiligen Gruppendateien geführt.

* Das **Abrufdatum** zeigt, wann die Stelle zuletzt im Original gelesen wurde; es steht auf den Unterseiten je Richtlinie und im Register (in der Gruppentabelle nicht, weil es fast überall gleich ist).
* Der **Hash** macht spätere Textänderungen (einschließlich nachträglicher Korrekturen innerhalb derselben Fassung)
  bei einer gezielten Prüfung mit [`tools/richtlinien.py`](tools/richtlinien.py) sichtbar.
* Das Offline-Gate ([`verify/check_sources.sh`](verify/check_sources.sh)) prüft Pflichtfelder, existierende
  Moduldateien und die Übereinstimmung von Lean-Zitaten mit dem Register, fragt aber nie das Netz ab. Das Abrufdatum
  ist daher der Stand der letzten Prüfung am Original; ein „aktuell“ behauptet die Seite nie.

## Haftung und Lizenz

Dieses Projekt ist ein privates Hobbyprojekt, **inoffiziell und keine Rechtsauskunft** (vollständiger
[Haftungsausschluss](index.html#haftungsausschluss)). Verbindlich sind ausschließlich die im Bundesgesetzblatt bzw. in
den Landesgesetzblättern kundgemachten Gesetze und Verordnungen.

* **BMF-Richtlinien (Findok):** Lizenz [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) laut Datensatz
  „Finanzdokumentation (Findok)“ auf
  [data.gv.at](https://www.data.gv.at/katalog/dataset/0a05c52d-f896-4eaf-a475-b914ab29c33a) (alle sechs Verteilungen
  CC0 1.0, geprüft am 12. 12. 2026). Unabhängig davon wird stets die Namensnennung **„Quelle: Bundesministerium für
  Finanzen, Findok“** angegeben.
* Die Nennung der Quelle begründet keinerlei Verbindung zum Bundesministerium für Finanzen und keinen Eindruck einer
  Unterstützung oder Billigung durch das BMF.
